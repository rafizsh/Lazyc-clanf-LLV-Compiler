/*
 * codegen_llvm.c — LLVM IR backend for the lazyc reference compiler.
 *
 * Replaces codegen.c (NASM) with an emission of LLVM IR (.ll text).
 * The IR is then compiled and linked by clang:
 *
 *   clang -o prog prog.ml.ll build/runtime.o
 *
 * Strategy
 * --------
 * Each local variable (including parameters) becomes an `alloca` in the
 * function entry block.  Every expression returns an SSA value (an
 * unsigned 64-bit integer, i64, used as the universal value type on the
 * stack) except for sub-aggregate (struct/array) lvalues which are
 * accessed only via byte-pointer arithmetic.  This mirrors the original
 * stack-machine approach closely: simple to generate, no register
 * allocator needed.
 *
 * LLVM types used
 * ---------------
 *   Boolean, Char, Byte          -> i8
 *   Integer, uInteger            -> i16
 *   Whole, uWhole                -> i32
 *   Long, uLong, String, Ptr<T>  -> i64 (pointers are integer-typed in IR)
 *   Struct S                     -> [N x i8]  (opaque byte blob on stack)
 *   Array T[N]                   -> [N*size x i8]
 *
 * All arithmetic is done in i64 with truncation before stores.
 * All loads sign- or zero-extend to i64.
 * Pointers into the stack are represented as i64 (via ptrtoint/inttoptr).
 *
 * Runtime calls mirror the original: same extern names, same sysv arg
 * passing (the first argument in the usual call position).
 */

#include "codegen_llvm.h"
#include "symtab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>

/* ------------------------------------------------------------------ */
/* Helpers                                                             */
/* ------------------------------------------------------------------ */

static void emit(FILE *o, const char *fmt, ...) {
    va_list ap; va_start(ap, fmt);
    vfprintf(o, fmt, ap);
    va_end(ap);
    fputc('\n', o);
}

static void cg_error(const char *msg, int line) {
    fprintf(stderr, "codegen error at line %d: %s\n", line, msg);
    exit(1);
}

/* Global SSA counter — gives each instruction a unique %t<N> name. */
static int reg_counter = 0;
static int new_reg(void) { return reg_counter++; }

/* Global label counter — unique block labels across the whole module. */
static int lbl_counter = 0;
static int new_label(void) { return lbl_counter++; }

/* Loop stack for break/continue. */
typedef struct { int break_lbl; int continue_lbl; } LoopFrame;
static LoopFrame loop_stack[64];
static int loop_depth = 0;
static void loop_push(int b, int c) {
    if (loop_depth >= 64) { fprintf(stderr,"loop too deep\n"); exit(1); }
    loop_stack[loop_depth].break_lbl = b;
    loop_stack[loop_depth].continue_lbl = c;
    loop_depth++;
}
static void loop_pop(void) { loop_depth--; }
static int loop_break_lbl(void)    { return loop_stack[loop_depth-1].break_lbl; }
static int loop_continue_lbl(void) { return loop_stack[loop_depth-1].continue_lbl; }

/* ------------------------------------------------------------------ */
/* Type helpers                                                        */
/* ------------------------------------------------------------------ */

static int type_size(TypeKind k) {
    switch (k) {
        case TY_BOOLEAN: case TY_CHAR: case TY_BYTE:   return 1;
        case TY_INTEGER: case TY_UINTEGER:             return 2;
        case TY_WHOLE:   case TY_UWHOLE:               return 4;
        case TY_LONG:    case TY_ULONG:
        case TY_STRING:  case TY_PTR:                  return 8;
        default:                                        return 8;
    }
}

static int is_signed_ty(TypeKind k) {
    return k == TY_INTEGER || k == TY_WHOLE || k == TY_LONG;
}

static int type_total_bytes(Type ty) {
    switch (ty.kind) {
        case TY_BOOLEAN: case TY_CHAR: case TY_BYTE:   return 1;
        case TY_INTEGER: case TY_UINTEGER:             return 2;
        case TY_WHOLE:   case TY_UWHOLE:               return 4;
        case TY_LONG:    case TY_ULONG:
        case TY_STRING:  case TY_PTR:                  return 8;
        case TY_STRUCT:  return ty.sdef ? ty.sdef->size : 0;
        case TY_ARRAY:   return ty.elem ? type_total_bytes(*ty.elem) * ty.nelems : 0;
        default: return 0;
    }
}

/* LLVM IR type string for scalar types. */
static const char *ll_scalar(TypeKind k) {
    switch (k) {
        case TY_BOOLEAN: case TY_CHAR: case TY_BYTE:   return "i8";
        case TY_INTEGER: case TY_UINTEGER:             return "i16";
        case TY_WHOLE:   case TY_UWHOLE:               return "i32";
        default:                                        return "i64";
    }
}

/* ------------------------------------------------------------------ */
/* String literal tables                                               */
/* ------------------------------------------------------------------ */

typedef struct { int id; const char *data; size_t len; } StrLit;
static StrLit *strlits = NULL;
static size_t strlits_count = 0, strlits_cap = 0;

static int intern_strlit(const char *data, size_t len) {
    if (strlits_count == strlits_cap) {
        strlits_cap = strlits_cap ? strlits_cap * 2 : 8;
        strlits = realloc(strlits, strlits_cap * sizeof(StrLit));
    }
    int id = (int)strlits_count;
    StrLit s = { id, data, len };
    strlits[strlits_count++] = s;
    return id;
}

typedef struct { int id; char *bytes; size_t len; } CookedStr;
static CookedStr *cooked = NULL;
static size_t cooked_count = 0, cooked_cap = 0;

static int intern_cooked(const char *src, size_t len) {
    char *buf = malloc(len + 1);
    size_t out = 0;
    for (size_t i = 0; i < len; i++) {
        char c = src[i];
        if (c == '\\' && i + 1 < len) {
            char esc = src[++i];
            switch (esc) {
                case 'n':  c = '\n'; break;
                case 't':  c = '\t'; break;
                case 'r':  c = '\r'; break;
                case '0':  c = '\0'; break;
                case '\\': c = '\\'; break;
                case '\'': c = '\''; break;
                case '"':  c = '"';  break;
                case 'x': {
                    if (i + 2 >= len) { c = 'x'; break; }
                    char h1 = src[i+1], h2 = src[i+2];
                    int d1 = -1, d2 = -1;
                    if      (h1>='0'&&h1<='9') d1=h1-'0';
                    else if (h1>='a'&&h1<='f') d1=h1-'a'+10;
                    else if (h1>='A'&&h1<='F') d1=h1-'A'+10;
                    if      (h2>='0'&&h2<='9') d2=h2-'0';
                    else if (h2>='a'&&h2<='f') d2=h2-'a'+10;
                    else if (h2>='A'&&h2<='F') d2=h2-'A'+10;
                    if (d1<0||d2<0) { c='x'; break; }
                    c = (char)(d1*16+d2); i += 2; break;
                }
                default: c = esc; break;
            }
        }
        buf[out++] = c;
    }
    buf[out] = 0;
    if (cooked_count == cooked_cap) {
        cooked_cap = cooked_cap ? cooked_cap * 2 : 8;
        cooked = realloc(cooked, cooked_cap * sizeof(CookedStr));
    }
    int id = (int)cooked_count;
    CookedStr cs = { id, buf, out };
    cooked[cooked_count++] = cs;
    return id;
}

/* ------------------------------------------------------------------ */
/* Alloca name mapping                                                 */
/* A variable "x" in function scope becomes %lv_x (local variable).   */
/* For disambiguation with ident names, we track the symtab slot id.  */
/* ------------------------------------------------------------------ */

/* Emit a load from a stack alloca, extending to i64. */
static int emit_load_var(FILE *o, Type ty, const char *alloca_name) {
    int sz = type_size(ty.kind);
    int sgn = is_signed_ty(ty.kind);
    const char *sty = ll_scalar(ty.kind);
    int r = new_reg();
    if (sz == 8) {
        emit(o, "  %%t%d = load i64, i64* %s", r, alloca_name);
    } else {
        int r2 = new_reg();
        emit(o, "  %%t%d = load %s, %s* %s", r2, sty, sty, alloca_name);
        if (sgn)
            emit(o, "  %%t%d = sext %s %%t%d to i64", r, sty, r2);
        else
            emit(o, "  %%t%d = zext %s %%t%d to i64", r, sty, r2);
    }
    return r;
}

/* Emit a store to a stack alloca, truncating from i64. */
static void emit_store_var(FILE *o, Type ty, int val_reg, const char *alloca_name) {
    int sz = type_size(ty.kind);
    const char *sty = ll_scalar(ty.kind);
    if (sz == 8) {
        emit(o, "  store i64 %%t%d, i64* %s", val_reg, alloca_name);
    } else {
        int r2 = new_reg();
        emit(o, "  %%t%d = trunc i64 %%t%d to %s", r2, val_reg, sty);
        emit(o, "  store %s %%t%d, %s* %s", sty, r2, sty, alloca_name);
    }
}

/* Emit a load through a raw pointer (stored as i64), extending to i64. */
static int emit_load_ptr(FILE *o, Type pointee_ty, int addr_reg) {
    int sz = type_size(pointee_ty.kind);
    int sgn = is_signed_ty(pointee_ty.kind);
    const char *sty = ll_scalar(pointee_ty.kind);
    int ptr_r = new_reg();
    if (sz == 8) {
        emit(o, "  %%t%d = inttoptr i64 %%t%d to i64*", ptr_r, addr_reg);
        int r = new_reg();
        emit(o, "  %%t%d = load i64, i64* %%t%d", r, ptr_r);
        return r;
    } else {
        emit(o, "  %%t%d = inttoptr i64 %%t%d to %s*", ptr_r, addr_reg, sty);
        int r2 = new_reg();
        emit(o, "  %%t%d = load %s, %s* %%t%d", r2, sty, sty, ptr_r);
        int r3 = new_reg();
        if (sgn)
            emit(o, "  %%t%d = sext %s %%t%d to i64", r3, sty, r2);
        else
            emit(o, "  %%t%d = zext %s %%t%d to i64", r3, sty, r2);
        return r3;
    }
}

/* Emit a store through a raw pointer (i64), truncating from i64. */
static void emit_store_ptr(FILE *o, Type pointee_ty, int val_reg, int addr_reg) {
    int sz = type_size(pointee_ty.kind);
    const char *sty = ll_scalar(pointee_ty.kind);
    int ptr_r = new_reg();
    if (sz == 8) {
        emit(o, "  %%t%d = inttoptr i64 %%t%d to i64*", ptr_r, addr_reg);
        emit(o, "  store i64 %%t%d, i64* %%t%d", val_reg, ptr_r);
    } else {
        emit(o, "  %%t%d = inttoptr i64 %%t%d to %s*", ptr_r, addr_reg, sty);
        int r2 = new_reg();
        emit(o, "  %%t%d = trunc i64 %%t%d to %s", r2, val_reg, sty);
        emit(o, "  store %s %%t%d, %s* %%t%d", sty, r2, sty, ptr_r);
    }
}

/* ------------------------------------------------------------------ */
/* Alloca helper: get the name of a local's alloca slot.              */
/* Format: %lv_<name>_<slot_index_in_symtab>                          */
/* ------------------------------------------------------------------ */
static void alloca_name(char *buf, size_t bufsz,
                        const char *name, size_t name_len, int idx) {
    snprintf(buf, bufsz, "%%lv_%.*s_%d", (int)name_len, name, idx);
}

static int name_eq_str(const char *a, size_t an, const char *b) {
    size_t bn = strlen(b);
    return an == bn && memcmp(a, b, an) == 0;
}

/* ------------------------------------------------------------------ */
/* Expression code generation                                          */
/* All gen_* functions return an i64 SSA register number.             */
/* ------------------------------------------------------------------ */

static int gen_expr(Expr *e, FILE *o, SymTab *st);

/* Compute the byte address (as i64) of an lvalue expression. */
static int gen_lvalue_addr(Expr *e, FILE *o, SymTab *st);

static int gen_binary(Expr *e, FILE *o, SymTab *st) {
    Type Lt = e->bin.lhs->type;
    Type Rt = e->bin.rhs->type;
    int lhs_is_ptr = (Lt.kind == TY_PTR);
    int rhs_is_ptr = (Rt.kind == TY_PTR);

    /* Pointer arithmetic */
    if ((lhs_is_ptr || rhs_is_ptr) &&
        (e->bin.op == OP_ADD || e->bin.op == OP_SUB)) {
        Type ptr_ty = lhs_is_ptr ? Lt : Rt;
        int sz = type_total_bytes(*ptr_ty.pointee);

        int lv = gen_expr(e->bin.lhs, o, st);
        int rv = gen_expr(e->bin.rhs, o, st);

        if (e->bin.op == OP_ADD) {
            int long_r = lhs_is_ptr ? rv : lv;
            int ptr_r  = lhs_is_ptr ? lv : rv;
            int scaled = long_r;
            if (sz != 1) {
                scaled = new_reg();
                emit(o, "  %%t%d = mul i64 %%t%d, %d", scaled, long_r, sz);
            }
            int r = new_reg();
            emit(o, "  %%t%d = add i64 %%t%d, %%t%d", r, ptr_r, scaled);
            return r;
        } else { /* OP_SUB */
            if (lhs_is_ptr && rhs_is_ptr) {
                int diff = new_reg();
                emit(o, "  %%t%d = sub i64 %%t%d, %%t%d", diff, lv, rv);
                if (sz == 1) return diff;
                int r = new_reg();
                emit(o, "  %%t%d = sdiv i64 %%t%d, %d", r, diff, sz);
                return r;
            }
            /* ptr - Long */
            int scaled = rv;
            if (sz != 1) {
                scaled = new_reg();
                emit(o, "  %%t%d = mul i64 %%t%d, %d", scaled, rv, sz);
            }
            int r = new_reg();
            emit(o, "  %%t%d = sub i64 %%t%d, %%t%d", r, lv, scaled);
            return r;
        }
    }

    /* Default numeric path */
    int lv = gen_expr(e->bin.lhs, o, st);
    int rv = gen_expr(e->bin.rhs, o, st);
    int r = new_reg();

    switch (e->bin.op) {
        case OP_ADD:
            emit(o, "  %%t%d = add i64 %%t%d, %%t%d", r, lv, rv);
            break;
        case OP_SUB:
            emit(o, "  %%t%d = sub i64 %%t%d, %%t%d", r, lv, rv);
            break;
        case OP_MUL:
            emit(o, "  %%t%d = mul i64 %%t%d, %%t%d", r, lv, rv);
            break;
        case OP_DIV:
            if (is_signed_ty(e->bin.lhs->type.kind))
                emit(o, "  %%t%d = sdiv i64 %%t%d, %%t%d", r, lv, rv);
            else
                emit(o, "  %%t%d = udiv i64 %%t%d, %%t%d", r, lv, rv);
            break;
        case OP_MOD:
            if (is_signed_ty(e->bin.lhs->type.kind))
                emit(o, "  %%t%d = srem i64 %%t%d, %%t%d", r, lv, rv);
            else
                emit(o, "  %%t%d = urem i64 %%t%d, %%t%d", r, lv, rv);
            break;
        case OP_EQ: case OP_NEQ:
        case OP_LT: case OP_GT: case OP_LE: case OP_GE: {
            int unsigned_cmp = (lhs_is_ptr || rhs_is_ptr)
                ? 1 : !is_signed_ty(e->bin.lhs->type.kind);
            const char *pred;
            switch (e->bin.op) {
                case OP_EQ:  pred = "eq";                      break;
                case OP_NEQ: pred = "ne";                      break;
                case OP_LT:  pred = unsigned_cmp ? "ult":"slt"; break;
                case OP_GT:  pred = unsigned_cmp ? "ugt":"sgt"; break;
                case OP_LE:  pred = unsigned_cmp ? "ule":"sle"; break;
                case OP_GE:  pred = unsigned_cmp ? "uge":"sge"; break;
                default: pred = "eq";
            }
            int cmp = new_reg();
            emit(o, "  %%t%d = icmp %s i64 %%t%d, %%t%d", cmp, pred, lv, rv);
            emit(o, "  %%t%d = zext i1 %%t%d to i64", r, cmp);
            break;
        }
        default: cg_error("unknown binary op", e->line);
    }
    return r;
}

static int gen_unary(Expr *e, FILE *o, SymTab *st) {
    int v = gen_expr(e->un.operand, o, st);
    int r = new_reg();
    switch (e->un.op) {
        case OP_NEG:
            emit(o, "  %%t%d = sub i64 0, %%t%d", r, v);
            break;
        case OP_NOT: {
            int cmp = new_reg();
            emit(o, "  %%t%d = icmp eq i64 %%t%d, 0", cmp, v);
            emit(o, "  %%t%d = zext i1 %%t%d to i64", r, cmp);
            break;
        }
        default: cg_error("unknown unary op", e->line);
    }
    return r;
}

static int gen_cast(Expr *e, FILE *o, SymTab *st) {
    int v = gen_expr(e->cast.operand, o, st);
    Type from = e->cast.operand->type;
    Type to   = e->cast.target;

    if (to.kind == TY_BOOLEAN) {
        int cmp = new_reg();
        int r   = new_reg();
        emit(o, "  %%t%d = icmp ne i64 %%t%d, 0", cmp, v);
        emit(o, "  %%t%d = zext i1 %%t%d to i64", r, cmp);
        return r;
    }

    int from_sz  = type_size(from.kind);
    int to_sz    = type_size(to.kind);
    int from_sgn = is_signed_ty(from.kind);
    if (from.kind == TY_BOOLEAN || from.kind == TY_CHAR || from.kind == TY_BYTE)
        from_sgn = 0;

    if (to_sz == from_sz) return v;  /* no-op */

    int r = new_reg();
    if (to_sz > from_sz) {
        /* Extending: truncate to from-size, then extend to i64. */
        const char *fsty = ll_scalar(from.kind);
        int tmp = new_reg();
        emit(o, "  %%t%d = trunc i64 %%t%d to %s", tmp, v, fsty);
        if (from_sgn)
            emit(o, "  %%t%d = sext %s %%t%d to i64", r, fsty, tmp);
        else
            emit(o, "  %%t%d = zext %s %%t%d to i64", r, fsty, tmp);
    } else {
        /* Narrowing: truncate to dest size, re-extend (matching C behaviour). */
        const char *tsty = ll_scalar(to.kind);
        int tmp = new_reg();
        emit(o, "  %%t%d = trunc i64 %%t%d to %s", tmp, v, tsty);
        if (is_signed_ty(to.kind))
            emit(o, "  %%t%d = sext %s %%t%d to i64", r, tsty, tmp);
        else
            emit(o, "  %%t%d = zext %s %%t%d to i64", r, tsty, tmp);
    }
    return r;
}

/* Emit a format-string (print/println) call. */
static void gen_format_call(Expr *e, FILE *o, SymTab *st, int append_newline) {
    Expr *fmt = e->call.args[0];
    const char *src = fmt->str.data;
    size_t len = fmt->str.len;
    size_t i = 0, arg_idx = 1;

    while (i < len) {
        size_t start = i;
        while (i < len && src[i] != '%') i++;
        if (i > start) {
            int id = intern_cooked(src + start, i - start);
            size_t clen = cooked[cooked_count - 1].len;
            int ptr_r = new_reg();
            emit(o, "  %%t%d = ptrtoint [%zu x i8]* @Lcstr_%d to i64", ptr_r, clen ? clen : 1, id);
            emit(o, "  call void @lazyc_write_bytes(i64 %%t%d, i64 %zu)", ptr_r, clen);
        }
        if (i >= len) break;
        i++;
        char spec = src[i++];
        if (spec == '%') {
            int id = intern_cooked("%", 1);
            int ptr_r = new_reg();
            emit(o, "  %%t%d = ptrtoint [1 x i8]* @Lcstr_%d to i64", ptr_r, id);
            emit(o, "  call void @lazyc_write_bytes(i64 %%t%d, i64 1)", ptr_r);
            continue;
        }
        int av = gen_expr(e->call.args[arg_idx++], o, st);
        switch (spec) {
            case 'c': emit(o, "  call void @lazyc_print_char(i64 %%t%d)", av);   break;
            case 'i': emit(o, "  call void @lazyc_print_int16(i64 %%t%d)", av);  break;
            case 'l': emit(o, "  call void @lazyc_print_long(i64 %%t%d)", av);   break;
            case 's': emit(o, "  call void @lazyc_print_string(i64 %%t%d)", av); break;
            default:  cg_error("unknown format specifier", e->line);
        }
    }
    if (append_newline)
        emit(o, "  call void @lazyc_print_newline()");
}

static int gen_call(Expr *e, FILE *o, SymTab *st) {
    int is_print   = name_eq_str(e->call.name, e->call.name_len, "print");
    int is_println = name_eq_str(e->call.name, e->call.name_len, "println");
    if (is_print || is_println) {
        gen_format_call(e, o, st, is_println);
        return 0; /* void result */
    }

    int is_alloc = name_eq_str(e->call.name, e->call.name_len, "alloc");
    int is_free  = name_eq_str(e->call.name, e->call.name_len, "free");
    int is_exit  = name_eq_str(e->call.name, e->call.name_len, "exit");
    if (is_alloc || is_free || is_exit) {
        int av = gen_expr(e->call.args[0], o, st);
        int r = new_reg();
        if (is_alloc)
            emit(o, "  %%t%d = call i64 @lazyc_alloc(i64 %%t%d)", r, av);
        else if (is_free)
            emit(o, "  %%t%d = call i64 @lazyc_free(i64 %%t%d)", r, av);
        else
            emit(o, "  %%t%d = call i64 @lazyc_exit(i64 %%t%d)", r, av);
        return r;
    }

    int is_readf  = name_eq_str(e->call.name, e->call.name_len, "readf");
    int is_writef = name_eq_str(e->call.name, e->call.name_len, "writef");
    if (is_readf) {
        int av = gen_expr(e->call.args[0], o, st);
        int r = new_reg();
        emit(o, "  %%t%d = call i64 @lazyc_readf(i64 %%t%d)", r, av);
        return r;
    }
    if (is_writef) {
        int av0 = gen_expr(e->call.args[0], o, st);
        int av1 = gen_expr(e->call.args[1], o, st);
        int r = new_reg();
        emit(o, "  %%t%d = call i64 @lazyc_writef(i64 %%t%d, i64 %%t%d)", r, av0, av1);
        return r;
    }

    int is_argc = name_eq_str(e->call.name, e->call.name_len, "argc");
    int is_argv = name_eq_str(e->call.name, e->call.name_len, "argv");
    if (is_argc) {
        int r = new_reg();
        emit(o, "  %%t%d = call i64 @lazyc_argc()", r);
        return r;
    }
    if (is_argv) {
        int av = gen_expr(e->call.args[0], o, st);
        int r = new_reg();
        emit(o, "  %%t%d = call i64 @lazyc_argv(i64 %%t%d)", r, av);
        return r;
    }

    /* User-defined function call */
    if (e->call.nargs > 6)
        cg_error("calls with more than 6 arguments not supported", e->line);

    /* Collect arg registers */
    int arg_regs[6];
    for (size_t i = 0; i < e->call.nargs; i++)
        arg_regs[i] = gen_expr(e->call.args[i], o, st);

    /* Build the arg list string */
    char argbuf[512]; argbuf[0] = 0;
    for (size_t i = 0; i < e->call.nargs; i++) {
        char tmp[64];
        snprintf(tmp, sizeof(tmp), "%si64 %%t%d",
                 i ? ", " : "", arg_regs[i]);
        strncat(argbuf, tmp, sizeof(argbuf) - strlen(argbuf) - 1);
    }

    /* Rename user main -> lazyc_user_main (matches runtime_c.c extern). */
    const char *callee = e->call.name;
    int callee_len = (int)e->call.name_len;
    if (callee_len == 4 && memcmp(callee, "main", 4) == 0) {
        callee = "lazyc_user_main";
        callee_len = (int)strlen(callee);
    }

    int r = new_reg();
    emit(o, "  %%t%d = call i64 @%.*s(%s)", r, callee_len, callee, argbuf);
    return r;
}

/* Return the byte address (i64) of an lvalue. */
static int gen_lvalue_addr(Expr *e, FILE *o, SymTab *st) {
    if (e->kind == EX_IDENT) {
        const Symbol *sy = symtab_find(st, e->ident.name, e->ident.len);
        if (!sy) cg_error("internal: addr of unknown var", e->line);
        char aname[128];
        alloca_name(aname, sizeof(aname), sy->name, sy->name_len, sy->slot_id);
        int r = new_reg();
        int total = type_total_bytes(sy->ty);
        if (total == 0) total = 8;
        emit(o, "  %%t%d = ptrtoint [%d x i8]* %s to i64", r, total, aname);
        return r;
    }
    if (e->kind == EX_DEREF) {
        /* The address is just the pointer value. */
        return gen_expr(e->deref.operand, o, st);
    }
    if (e->kind == EX_FIELD) {
        Expr *op = e->field.operand;
        Field *f = e->field.resolved;
        if (!f) cg_error("internal: field not resolved", e->line);
        if (op->kind == EX_IDENT) {
            const Symbol *sy = symtab_find(st, op->ident.name, op->ident.len);
            if (!sy) cg_error("internal: addr-of field on unknown var", e->line);
            char aname[128];
            alloca_name(aname, sizeof(aname), sy->name, sy->name_len, sy->slot_id);
            int total = type_total_bytes(sy->ty); if (total == 0) total = 1;
            int base_r = new_reg();
            emit(o, "  %%t%d = ptrtoint [%d x i8]* %s to i64", base_r, total, aname);
            if (f->offset == 0) return base_r;
            int r = new_reg();
            emit(o, "  %%t%d = add i64 %%t%d, %d", r, base_r, f->offset);
            return r;
        }
        if (op->kind == EX_DEREF) {
            int ptr = gen_expr(op->deref.operand, o, st);
            if (f->offset == 0) return ptr;
            int r = new_reg();
            emit(o, "  %%t%d = add i64 %%t%d, %d", r, ptr, f->offset);
            return r;
        }
        cg_error("internal: addr-of field with unexpected operand", e->line);
    }
    if (e->kind == EX_INDEX) {
        int sz = type_total_bytes(e->type); if (sz == 0) sz = 1;
        Expr *base = e->index.base;
        int base_r;
        if (base->type.kind == TY_ARRAY)
            base_r = gen_lvalue_addr(base, o, st);
        else
            base_r = gen_expr(base, o, st);
        int idx = gen_expr(e->index.index, o, st);
        int scaled = idx;
        if (sz != 1) {
            scaled = new_reg();
            emit(o, "  %%t%d = mul i64 %%t%d, %d", scaled, idx, sz);
        }
        int r = new_reg();
        emit(o, "  %%t%d = add i64 %%t%d, %%t%d", r, base_r, scaled);
        return r;
    }
    cg_error("internal: not an lvalue", e->line);
    return 0;
}

static int gen_expr(Expr *e, FILE *o, SymTab *st) {
    switch (e->kind) {
        case EX_NUMBER: {
            int r = new_reg();
            emit(o, "  %%t%d = add i64 0, %lld", r, e->num);
            return r;
        }
        case EX_BOOL_LIT: {
            int r = new_reg();
            emit(o, "  %%t%d = add i64 0, %d", r, e->boolean ? 1 : 0);
            return r;
        }
        case EX_NULL: {
            int r = new_reg();
            emit(o, "  %%t%d = add i64 0, 0", r);
            return r;
        }
        case EX_CHAR_LIT: {
            int r = new_reg();
            emit(o, "  %%t%d = add i64 0, %d", r, (int)(unsigned char)e->ch);
            return r;
        }
        case EX_STRING_LIT: {
            int id = intern_strlit(e->str.data, e->str.len);
            /* Length: len+1 for NUL terminator in the alloca */
            /* We'll emit the global later; use a forward reference here. */
            int r = new_reg();
            /* String lit storage includes NUL, so total = len+1 */
            emit(o, "  %%t%d = ptrtoint [%zu x i8]* @Lstr_%d to i64",
                 r, e->str.len + 1, id);
            return r;
        }
        case EX_IDENT: {
            const Symbol *sy = symtab_find(st, e->ident.name, e->ident.len);
            if (!sy) cg_error("internal: variable not in symtab", e->line);
            char aname[128];
            alloca_name(aname, sizeof(aname), sy->name, sy->name_len, sy->slot_id);
            return emit_load_var(o, sy->ty, aname);
        }
        case EX_CAST:   return gen_cast(e, o, st);
        case EX_BINARY: return gen_binary(e, o, st);
        case EX_UNARY:  return gen_unary(e, o, st);
        case EX_CALL:   return gen_call(e, o, st);

        case EX_ADDR_OF: {
            Expr *t = e->addr.target;
            return gen_lvalue_addr(t, o, st);
        }

        case EX_DEREF: {
            int addr = gen_expr(e->deref.operand, o, st);
            Type pointee = *e->deref.operand->type.pointee;
            return emit_load_ptr(o, pointee, addr);
        }

        case EX_FIELD: {
            Field *f = e->field.resolved;
            if (!f) cg_error("internal: field not resolved", e->line);
            /* Compute field address, then load */
            int addr_r = gen_lvalue_addr(e, o, st);
            return emit_load_ptr(o, f->ty, addr_r);
        }

        case EX_INDEX: {
            if (e->type.kind == TY_STRUCT || e->type.kind == TY_ARRAY)
                cg_error("internal: indexed read of aggregate element not supported", e->line);
            int addr = gen_lvalue_addr(e, o, st);
            return emit_load_ptr(o, e->type, addr);
        }
    }
    cg_error("internal: unknown expr kind", e->line);
    return 0;
}

/* ------------------------------------------------------------------ */
/* Statement code generation                                           */
/* ------------------------------------------------------------------ */

static void gen_stmt(Stmt *s, FILE *o, SymTab *st);

static void gen_stmt(Stmt *s, FILE *o, SymTab *st) {
    switch (s->kind) {
        case ST_VAR_DECL: {
            const Symbol *sy = symtab_find(st, s->var.name, s->var.name_len);
            if (!sy) cg_error("internal: var not in symtab", s->line);
            char aname[128];
            alloca_name(aname, sizeof(aname), sy->name, sy->name_len, sy->slot_id);
            if (s->var.init) {
                int v = gen_expr(s->var.init, o, st);
                emit_store_var(o, sy->ty, v, aname);
            } else {
                /* Zero-initialize */
                int total = type_total_bytes(sy->ty);
                if (total == 0) total = 8;
                int ptr_r = new_reg();
                emit(o, "  %%t%d = bitcast [%d x i8]* %s to i8*", ptr_r, total, aname);
                emit(o, "  call void @llvm.memset.p0i8.i64(i8* %%t%d, i8 0, i64 %d, i1 false)",
                     ptr_r, total);
            }
            break;
        }
        case ST_ASSIGN: {
            const Symbol *sy = symtab_find(st, s->assign.name, s->assign.name_len);
            if (!sy) cg_error("internal: assignment to unknown var", s->line);
            char aname[128];
            alloca_name(aname, sizeof(aname), sy->name, sy->name_len, sy->slot_id);
            int v = gen_expr(s->assign.value, o, st);
            emit_store_var(o, sy->ty, v, aname);
            break;
        }
        case ST_PTR_STORE: {
            Expr *deref = s->ptr_store.target;
            int addr = gen_expr(deref->deref.operand, o, st);
            int val  = gen_expr(s->ptr_store.value, o, st);
            emit_store_ptr(o, deref->type, val, addr);
            break;
        }
        case ST_FIELD_STORE: {
            Expr *fld = s->field_store.target;
            Field *f = fld->field.resolved;
            if (!f) cg_error("internal: field not resolved", s->line);
            int addr = gen_lvalue_addr(fld, o, st);
            int val  = gen_expr(s->field_store.value, o, st);
            emit_store_ptr(o, f->ty, val, addr);
            break;
        }
        case ST_INDEX_STORE: {
            Expr *idx = s->index_store.target;
            int addr = gen_lvalue_addr(idx, o, st);
            int val  = gen_expr(s->index_store.value, o, st);
            emit_store_ptr(o, idx->type, val, addr);
            break;
        }
        case ST_IF: {
            int cond_v = gen_expr(s->if_s.cond, o, st);
            int cmp = new_reg();
            emit(o, "  %%t%d = icmp ne i64 %%t%d, 0", cmp, cond_v);
            int then_lbl = new_label();
            int else_lbl = new_label();
            int end_lbl  = new_label();
            if (s->if_s.else_b)
                emit(o, "  br i1 %%t%d, label %%L%d, label %%L%d", cmp, then_lbl, else_lbl);
            else
                emit(o, "  br i1 %%t%d, label %%L%d, label %%L%d", cmp, then_lbl, end_lbl);

            emit(o, "L%d:", then_lbl);
            gen_stmt(s->if_s.then_b, o, st);
            emit(o, "  br label %%L%d", end_lbl);

            if (s->if_s.else_b) {
                emit(o, "L%d:", else_lbl);
                gen_stmt(s->if_s.else_b, o, st);
                emit(o, "  br label %%L%d", end_lbl);
            }
            emit(o, "L%d:", end_lbl);
            break;
        }
        case ST_WHILE: {
            int top_lbl = new_label();
            int body_lbl = new_label();
            int end_lbl  = new_label();
            emit(o, "  br label %%L%d", top_lbl);
            emit(o, "L%d:", top_lbl);
            int cv = gen_expr(s->while_s.cond, o, st);
            int cmp = new_reg();
            emit(o, "  %%t%d = icmp ne i64 %%t%d, 0", cmp, cv);
            emit(o, "  br i1 %%t%d, label %%L%d, label %%L%d", cmp, body_lbl, end_lbl);
            emit(o, "L%d:", body_lbl);
            loop_push(end_lbl, top_lbl);
            gen_stmt(s->while_s.body, o, st);
            loop_pop();
            emit(o, "  br label %%L%d", top_lbl);
            emit(o, "L%d:", end_lbl);
            break;
        }
        case ST_FOR: {
            int top_lbl  = new_label();
            int step_lbl = new_label();
            int body_lbl = new_label();
            int end_lbl  = new_label();
            if (s->for_s.init) gen_stmt(s->for_s.init, o, st);
            emit(o, "  br label %%L%d", top_lbl);
            emit(o, "L%d:", top_lbl);
            if (s->for_s.cond) {
                int cv = gen_expr(s->for_s.cond, o, st);
                int cmp = new_reg();
                emit(o, "  %%t%d = icmp ne i64 %%t%d, 0", cmp, cv);
                emit(o, "  br i1 %%t%d, label %%L%d, label %%L%d", cmp, body_lbl, end_lbl);
            } else {
                emit(o, "  br label %%L%d", body_lbl);
            }
            emit(o, "L%d:", body_lbl);
            loop_push(end_lbl, step_lbl);
            gen_stmt(s->for_s.body, o, st);
            loop_pop();
            emit(o, "  br label %%L%d", step_lbl);
            emit(o, "L%d:", step_lbl);
            if (s->for_s.update) gen_stmt(s->for_s.update, o, st);
            emit(o, "  br label %%L%d", top_lbl);
            emit(o, "L%d:", end_lbl);
            break;
        }
        case ST_BREAK:
            emit(o, "  br label %%L%d", loop_break_lbl());
            /* LLVM requires every block to be terminated; emit a dead block. */
            emit(o, "L%d:", new_label());
            break;
        case ST_CONTINUE:
            emit(o, "  br label %%L%d", loop_continue_lbl());
            emit(o, "L%d:", new_label());
            break;
        case ST_RETURN: {
            if (s->ret.value) {
                int v = gen_expr(s->ret.value, o, st);
                emit(o, "  ret i64 %%t%d", v);
            } else {
                emit(o, "  ret i64 0");
            }
            /* Dead block after return */
            emit(o, "L%d:", new_label());
            break;
        }
        case ST_BLOCK:
            for (size_t i = 0; i < s->block.n; i++)
                gen_stmt(s->block.stmts[i], o, st);
            break;
        case ST_EXPR: {
            gen_expr(s->expr_s.expr, o, st);
            break;
        }
        default:
            cg_error("statement not supported", s->line);
    }
}

/* ------------------------------------------------------------------ */
/* First pass: collect locals for alloca emission                      */
/* ------------------------------------------------------------------ */

static void collect_locals_stmt(Stmt *s, SymTab *st) {
    if (!s) return;
    switch (s->kind) {
        case ST_VAR_DECL:
            symtab_add(st, s->var.name, s->var.name_len, s->var.ty, s->line);
            break;
        case ST_BLOCK:
            for (size_t i = 0; i < s->block.n; i++)
                collect_locals_stmt(s->block.stmts[i], st);
            break;
        case ST_IF:
            collect_locals_stmt(s->if_s.then_b, st);
            if (s->if_s.else_b) collect_locals_stmt(s->if_s.else_b, st);
            break;
        case ST_WHILE:
            collect_locals_stmt(s->while_s.body, st);
            break;
        case ST_FOR:
            collect_locals_stmt(s->for_s.init, st);
            collect_locals_stmt(s->for_s.body, st);
            break;
        default: break;
    }
}

/* ------------------------------------------------------------------ */
/* Function codegen                                                    */
/* ------------------------------------------------------------------ */

static void gen_func(FuncDecl *f, FILE *o) {
    if (f->nparams > 6)
        cg_error("functions with more than 6 parameters not supported", f->line);

    loop_depth = 0;

    SymTab st; symtab_init(&st);
    for (size_t i = 0; i < f->nparams; i++)
        symtab_add(&st, f->params[i].name, f->params[i].name_len,
                   f->params[i].ty, f->line);
    collect_locals_stmt(f->body, &st);

    /* Build param list string for LLVM signature. */
    char param_sig[512]; param_sig[0] = 0;
    for (size_t i = 0; i < f->nparams; i++) {
        char tmp[64];
        snprintf(tmp, sizeof(tmp), "%si64 %%arg%zu", i ? ", " : "", i);
        strncat(param_sig, tmp, sizeof(param_sig) - strlen(param_sig) - 1);
    }

    /*
     * Rename the lazyc `main` function to `lazyc_user_main` so the C
     * runtime can define the real `main` that captures argc/argv before
     * delegating to the user code.
     */
    const char *func_name = NULL;
    int        func_name_len;
    char       renamed_buf[64];
    if (f->name_len == 4 && memcmp(f->name, "main", 4) == 0) {
        func_name     = "lazyc_user_main";
        func_name_len = (int)strlen(func_name);
    } else {
        func_name     = f->name;
        func_name_len = (int)f->name_len;
    }
    (void)renamed_buf;

    emit(o, "define i64 @%.*s(%s) {",
         func_name_len, func_name, param_sig);
    emit(o, "entry:");

    /* Emit allocas for all locals + params (in declaration order). */
    for (size_t i = 0; i < st.count; i++) {
        Symbol *sy = &st.items[i];
        char aname[128];
        alloca_name(aname, sizeof(aname), sy->name, sy->name_len, sy->slot_id);
        int total = type_total_bytes(sy->ty);
        if (total == 0) total = 8;
        emit(o, "  %s = alloca [%d x i8], align 8", aname, total);
    }

    /* Spill parameter values (%%arg0..N) into their allocas. */
    for (size_t i = 0; i < f->nparams; i++) {
        const Symbol *sy = symtab_find(&st, f->params[i].name, f->params[i].name_len);
        char aname[128];
        alloca_name(aname, sizeof(aname), sy->name, sy->name_len, sy->slot_id);
        int total = type_total_bytes(sy->ty); if (total == 0) total = 8;
        /* Store via typed pointer for correct truncation. */
        int ptr_r = new_reg();
        emit(o, "  %%t%d = bitcast [%d x i8]* %s to i64*", ptr_r, total, aname);
        emit(o, "  store i64 %%arg%zu, i64* %%t%d", i, ptr_r);
    }

    gen_stmt(f->body, o, &st);

    /* Default return at fall-through. */
    emit(o, "  ret i64 0");
    emit(o, "}");
    emit(o, "");

    symtab_free(&st);
}

/* ------------------------------------------------------------------ */
/* Emit a cooked byte-string global constant as LLVM IR.              */
/* ------------------------------------------------------------------ */
static void emit_byte_array_const(FILE *o, const char *label,
                                  const unsigned char *bytes, size_t len) {
    if (len == 0) {
        /* LLVM doesn't allow zero-size arrays; emit a single zero byte. */
        emit(o, "@%s = private constant [1 x i8] [i8 0]", label);
        return;
    }
    fprintf(o, "@%s = private constant [%zu x i8] [", label, len);
    for (size_t i = 0; i < len; i++) {
        if (i) fprintf(o, ", ");
        fprintf(o, "i8 %d", (int)bytes[i]);
    }
    fprintf(o, "]\n");
}

/* Decode escape sequences from a raw source slice and emit as LLVM constant. */
static void emit_strlit_global(FILE *o, int id, const char *data, size_t len) {
    /* Decode escapes into a temp buffer, then NUL-terminate. */
    char *buf = malloc(len + 2);
    size_t out = 0;
    for (size_t i = 0; i < len; i++) {
        char c = data[i];
        if (c == '\\' && i + 1 < len) {
            char esc = data[++i];
            switch (esc) {
                case 'n':  c = '\n'; break;
                case 't':  c = '\t'; break;
                case 'r':  c = '\r'; break;
                case '0':  c = '\0'; break;
                case '\\': c = '\\'; break;
                case '\'': c = '\''; break;
                case '"':  c = '"';  break;
                case 'x': {
                    if (i + 2 >= len) { c = 'x'; break; }
                    char h1 = data[i+1], h2 = data[i+2];
                    int d1=-1,d2=-1;
                    if(h1>='0'&&h1<='9')d1=h1-'0';
                    else if(h1>='a'&&h1<='f')d1=h1-'a'+10;
                    else if(h1>='A'&&h1<='F')d1=h1-'A'+10;
                    if(h2>='0'&&h2<='9')d2=h2-'0';
                    else if(h2>='a'&&h2<='f')d2=h2-'a'+10;
                    else if(h2>='A'&&h2<='F')d2=h2-'A'+10;
                    if(d1<0||d2<0){c='x';break;}
                    c=(char)(d1*16+d2); i+=2; break;
                }
                default: c = esc; break;
            }
        }
        buf[out++] = c;
    }
    buf[out++] = '\0'; /* NUL terminator */

    char label[32];
    snprintf(label, sizeof(label), "Lstr_%d", id);
    emit_byte_array_const(o, label, (unsigned char *)buf, out);
    free(buf);
}

/* ------------------------------------------------------------------ */
/* Program codegen entry point                                         */
/* ------------------------------------------------------------------ */

void codegen_program_llvm(Program *p, FILE *out) {
    strlits_count = 0;
    cooked_count  = 0;
    reg_counter   = 0;
    lbl_counter   = 0;

    emit(out, "; lazyc LLVM IR — auto-generated");
    /* Emit the host target triple so clang doesn't warn about overrides.
     * We query clang at compile time via a macro set in the Makefile. */
#ifdef LAZYC_TARGET_TRIPLE
    emit(out, "target triple = \"%s\"", LAZYC_TARGET_TRIPLE);
#endif
    emit(out, "");

    /* Declare llvm intrinsic we use for zero-init. */
    emit(out, "declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1)");
    emit(out, "");

    /* Declare runtime externs that user code calls into. */
    static const char *builtin_externs[] = {
        "lazyc_write_bytes",
        "lazyc_print_newline",
        "lazyc_print_char",
        "lazyc_print_int16",
        "lazyc_print_long",
        "lazyc_print_string",
        "lazyc_alloc",
        "lazyc_free",
        "lazyc_exit",
        "lazyc_readf",
        "lazyc_writef",
        "lazyc_argc",
        "lazyc_argv",
        NULL
    };
    for (int bi = 0; builtin_externs[bi]; bi++) {
        const char *name = builtin_externs[bi];
        size_t nlen = strlen(name);
        /* Skip if defined in this translation unit. */
        int local = 0;
        for (size_t i = 0; i < p->nfuncs; i++) {
            if (p->funcs[i]->is_extern) continue;
            if (p->funcs[i]->name_len == (size_t)nlen &&
                memcmp(p->funcs[i]->name, name, nlen) == 0) {
                local = 1; break;
            }
        }
        if (local) continue;
        /* Emit appropriate signature. */
        if (strcmp(name, "lazyc_print_newline") == 0)
            emit(out, "declare void @%s()", name);
        else if (strcmp(name, "lazyc_write_bytes") == 0)
            emit(out, "declare void @%s(i64, i64)", name);
        else if (strcmp(name, "lazyc_print_char")   == 0 ||
                 strcmp(name, "lazyc_print_int16")  == 0 ||
                 strcmp(name, "lazyc_print_long")   == 0 ||
                 strcmp(name, "lazyc_print_string") == 0)
            emit(out, "declare void @%s(i64)", name);
        else if (strcmp(name, "lazyc_alloc") == 0 ||
                 strcmp(name, "lazyc_free")  == 0 ||
                 strcmp(name, "lazyc_exit")  == 0 ||
                 strcmp(name, "lazyc_readf") == 0 ||
                 strcmp(name, "lazyc_argv")  == 0)
            emit(out, "declare i64 @%s(i64)", name);
        else if (strcmp(name, "lazyc_writef") == 0)
            emit(out, "declare i64 @%s(i64, i64)", name);
        else if (strcmp(name, "lazyc_argc") == 0)
            emit(out, "declare i64 @%s()", name);
    }

    /* Declare user-declared `extern` functions. */
    for (size_t i = 0; i < p->nfuncs; i++) {
        if (!p->funcs[i]->is_extern) continue;
        /* Build param sig */
        char psig[256]; psig[0] = 0;
        FuncDecl *f = p->funcs[i];
        for (size_t j = 0; j < f->nparams; j++) {
            strncat(psig, j ? ", i64" : "i64", sizeof(psig)-strlen(psig)-1);
        }
        emit(out, "declare i64 @%.*s(%s)",
             (int)f->name_len, f->name, psig);
    }
    emit(out, "");

    /* Emit functions. */
    for (size_t i = 0; i < p->nfuncs; i++) {
        if (p->funcs[i]->is_extern) continue;
        gen_func(p->funcs[i], out);
    }

    /* Now emit all string literal and cooked-string globals. */
    if (strlits_count > 0 || cooked_count > 0) {
        emit(out, "; --- string constants ---");
        for (size_t i = 0; i < strlits_count; i++) {
            StrLit *s = &strlits[i];
            emit_strlit_global(out, s->id, s->data, s->len);
        }
        for (size_t i = 0; i < cooked_count; i++) {
            CookedStr *cs = &cooked[i];
            char label[32];
            snprintf(label, sizeof(label), "Lcstr_%d", cs->id);
            emit_byte_array_const(out, label,
                                  (unsigned char *)cs->bytes, cs->len);
        }
    }
}

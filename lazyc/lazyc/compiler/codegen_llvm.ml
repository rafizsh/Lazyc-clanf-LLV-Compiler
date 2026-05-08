// lazyc/compiler/codegen_llvm.ml
//
// LLVM IR backend for the bootstrap compiler. Emits textual LLVM IR
// (.ll) instead of NASM assembly. Compiled programs are then built with:
//
//   clang -O0 -o prog prog.ml.ll build/runtime.o
//
// Strategy
// --------
// Each local variable becomes an `alloca [N x i8], align 8` in the
// function entry block. All SSA values are i64. Loads sign/zero-extend
// to i64; stores truncate from i64. Pointers travel as i64 and are
// converted via inttoptr/ptrtoint at use sites.
//
// The context struct (LlCtx) holds the same state as CgCtx (output Buf,
// label counter, loop stack, string pools) plus a monotonic register
// counter for SSA names and a slot counter for alloca naming.
//
// Every gen_ll_expr call appends IR to ctx.out and returns the i64
// register number holding the expression result.
//
// This file depends on (must appear after in the concatenation):
//   lib/strs.ml, lib/buf.ml, lib/ptrvec.ml
//   compiler/types.ml, compiler/token.ml, compiler/error.ml
//   compiler/lex.ml, compiler/ast.ml, compiler/stmt.ml
//   compiler/parse*.ml, compiler/ast_print*.ml
//   compiler/typecheck.ml
// It must appear before compiler/main.ml.

// ---- Context structs ----

struct LlLoopFrame {
    Long break_lbl;
    Long continue_lbl;
}

// A local variable slot: name + slot_id for alloca naming.
struct LlSlot {
    Ptr<Byte> name;
    Long      name_len;
    Long      slot_id;   // monotonic index within function
    Ptr<Type> ty;
}

struct LlSymTab {
    Ptr<PtrVec> items;      // PtrVec of Ptr<LlSlot>
    Long        next_slot;  // monotonic counter
}

struct LlCtx {
    Ptr<Buf>    out;
    Long        reg_counter;    // SSA %t<N> counter
    Long        lbl_counter;    // block label L<N> counter
    Ptr<PtrVec> loop_stack;     // PtrVec of Ptr<LlLoopFrame>
    Ptr<PtrVec> strlits;        // PtrVec of Ptr<StrLit>  (reuse from NASM backend)
    Ptr<PtrVec> cooked;         // PtrVec of Ptr<CookedStr>
    Ptr<LlSymTab> sym;          // current function's slots (null between functions)
}

// ---- LlSymTab ----

Ptr<LlSymTab> ll_symtab_new() {
    Ptr<Byte> raw = alloc(16);
    Ptr<LlSymTab> st = cast<Ptr<LlSymTab>>(raw);
    Ptr<Byte> pv = alloc(24);
    Ptr<PtrVec> items = cast<Ptr<PtrVec>>(pv);
    ptrvec_init(items);
    (*st).items = items;
    (*st).next_slot = 0;
    return st;
}

Ptr<LlSlot> ll_symtab_find(Ptr<LlSymTab> st, Ptr<Byte> name, Long name_len) {
    Ptr<PtrVec> items = (*st).items;
    Long n = (*items).count;
    Long i = 0;
    while (i < n) {
        Ptr<LlSlot> sl = cast<Ptr<LlSlot>>(ptrvec_get(items, i));
        if (lex_slice_eq(name, name_len, (*sl).name)) { return sl; }
        i = i + 1;
    }
    return cast<Ptr<LlSlot>>(null);
}

Long ll_symtab_add(Ptr<LlSymTab> st, Ptr<Byte> name, Long name_len, Ptr<Type> ty, Long line) {
    Ptr<LlSlot> existing = ll_symtab_find(st, name, name_len);
    if (existing != cast<Ptr<LlSlot>>(null)) {
        println("error at line %l: redeclaration of '%s'", line, cast<String>(name));
        exit(1);
    }
    Long sid = (*st).next_slot;
    (*st).next_slot = sid + 1;
    Ptr<Byte> raw = alloc(32);
    Ptr<LlSlot> sl = cast<Ptr<LlSlot>>(raw);
    (*sl).name      = name;
    (*sl).name_len  = name_len;
    (*sl).slot_id   = sid;
    (*sl).ty        = ty;
    ptrvec_push((*st).items, cast<Ptr<Byte>>(sl));
    return sid;
}

// ---- LlCtx ----

Ptr<LlCtx> ll_ctx_new(Ptr<Buf> out) {
    Ptr<Byte> raw = alloc(56);
    Ptr<LlCtx> c = cast<Ptr<LlCtx>>(raw);
    (*c).out          = out;
    (*c).reg_counter  = 0;
    (*c).lbl_counter  = 0;

    Ptr<Byte> r1 = alloc(24);
    Ptr<PtrVec> ls = cast<Ptr<PtrVec>>(r1);
    ptrvec_init(ls);
    (*c).loop_stack = ls;

    Ptr<Byte> r2 = alloc(24);
    Ptr<PtrVec> sl = cast<Ptr<PtrVec>>(r2);
    ptrvec_init(sl);
    (*c).strlits = sl;

    Ptr<Byte> r3 = alloc(24);
    Ptr<PtrVec> ck = cast<Ptr<PtrVec>>(r3);
    ptrvec_init(ck);
    (*c).cooked = ck;

    (*c).sym = cast<Ptr<LlSymTab>>(null);
    return c;
}

Long ll_new_reg(Ptr<LlCtx> ctx) {
    Long id = (*ctx).reg_counter;
    (*ctx).reg_counter = id + 1;
    return id;
}

Long ll_new_label(Ptr<LlCtx> ctx) {
    Long id = (*ctx).lbl_counter;
    (*ctx).lbl_counter = id + 1;
    return id;
}

Long ll_loop_push(Ptr<LlCtx> ctx, Long blk, Long cont) {
    Ptr<Byte> raw = alloc(16);
    Ptr<LlLoopFrame> lf = cast<Ptr<LlLoopFrame>>(raw);
    (*lf).break_lbl    = blk;
    (*lf).continue_lbl = cont;
    ptrvec_push((*ctx).loop_stack, cast<Ptr<Byte>>(lf));
    return 0;
}

Long ll_loop_pop(Ptr<LlCtx> ctx) {
    Ptr<PtrVec> ls = (*ctx).loop_stack;
    (*ls).count = (*ls).count - 1;
    return 0;
}

Long ll_break_lbl(Ptr<LlCtx> ctx) {
    Ptr<PtrVec> ls = (*ctx).loop_stack;
    Ptr<LlLoopFrame> lf = cast<Ptr<LlLoopFrame>>(ptrvec_get(ls, (*ls).count - 1));
    return (*lf).break_lbl;
}

Long ll_continue_lbl(Ptr<LlCtx> ctx) {
    Ptr<PtrVec> ls = (*ctx).loop_stack;
    Ptr<LlLoopFrame> lf = cast<Ptr<LlLoopFrame>>(ptrvec_get(ls, (*ls).count - 1));
    return (*lf).continue_lbl;
}

Long ll_loop_depth(Ptr<LlCtx> ctx) {
    return (*(*ctx).loop_stack).count;
}

// ---- String interning (reuse cook_escapes from NASM backend) ----

Long ll_intern_strlit(Ptr<LlCtx> ctx, Ptr<Byte> data, Long len) {
    Ptr<PtrVec> sl = (*ctx).strlits;
    Long id = (*sl).count;
    Ptr<Byte> raw = alloc(24);
    Ptr<StrLit> s = cast<Ptr<StrLit>>(raw);
    (*s).label_id = id;
    (*s).data     = data;
    (*s).len      = len;
    ptrvec_push(sl, cast<Ptr<Byte>>(s));
    return id;
}

Long ll_intern_cooked(Ptr<LlCtx> ctx, Ptr<Byte> src, Long len) {
    Long out_len = 0;
    Ptr<Byte> bytes = cook_escapes(src, len, &out_len);
    Ptr<PtrVec> ck = (*ctx).cooked;
    Long id = (*ck).count;
    Ptr<Byte> raw = alloc(24);
    Ptr<CookedStr> cs = cast<Ptr<CookedStr>>(raw);
    (*cs).label_id = id;
    (*cs).bytes    = bytes;
    (*cs).len      = out_len;
    ptrvec_push(ck, cast<Ptr<Byte>>(cs));
    return id;
}

// ---- Emit helpers ----

Long ll_emit_str(Ptr<LlCtx> ctx, Ptr<Byte> s) {
    buf_push_str((*ctx).out, s);
    return 0;
}

Long ll_emit_long(Ptr<LlCtx> ctx, Long n) {
    buf_push_long((*ctx).out, n);
    return 0;
}

Long ll_emit_nl(Ptr<LlCtx> ctx) {
    buf_push_byte((*ctx).out, cast<Byte>(10));
    return 0;
}

// Emit `  %t<r> = <op> ...` patterns via building the line in pieces.
// All instructions are emitted as free-standing strings for clarity.

// Emit `  %t<r> = add i64 0, <imm>\n`  (load immediate)
Long ll_emit_imm(Ptr<LlCtx> ctx, Long r, Long imm) {
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = add i64 0, "));
    ll_emit_long(ctx, imm);
    ll_emit_nl(ctx);
    return 0;
}

// Emit a block label: `L<n>:\n`
Long ll_emit_block(Ptr<LlCtx> ctx, Long n) {
    ll_emit_str(ctx, cast<Ptr<Byte>>("L"));
    ll_emit_long(ctx, n);
    ll_emit_str(ctx, cast<Ptr<Byte>>(":\n"));
    return 0;
}

// Emit `  br label %L<n>\n`
Long ll_emit_br(Ptr<LlCtx> ctx, Long n) {
    ll_emit_str(ctx, cast<Ptr<Byte>>("  br label %L"));
    ll_emit_long(ctx, n);
    ll_emit_nl(ctx);
    return 0;
}

// Emit `  br i1 %t<cmp>, label %L<t>, label %L<f>\n`
Long ll_emit_condbr(Ptr<LlCtx> ctx, Long cmp, Long lt, Long lf) {
    ll_emit_str(ctx, cast<Ptr<Byte>>("  br i1 %t"));
    ll_emit_long(ctx, cmp);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" , label %L"));
    ll_emit_long(ctx, lt);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" , label %L"));
    ll_emit_long(ctx, lf);
    ll_emit_nl(ctx);
    return 0;
}

// ---- LLVM type scalar name for a TypeKind ----
// Returns a static string: "i8", "i16", "i32", or "i64".
Ptr<Byte> ll_scalar_ty(Long k) {
    if (k == TY_BOOLEAN()) { return cast<Ptr<Byte>>("i8");  }
    if (k == TY_CHAR())    { return cast<Ptr<Byte>>("i8");  }
    if (k == TY_BYTE())    { return cast<Ptr<Byte>>("i8");  }
    if (k == TY_INTEGER()) { return cast<Ptr<Byte>>("i16"); }
    if (k == TY_UINTEGER()){ return cast<Ptr<Byte>>("i16"); }
    if (k == TY_WHOLE())   { return cast<Ptr<Byte>>("i32"); }
    if (k == TY_UWHOLE())  { return cast<Ptr<Byte>>("i32"); }
    return cast<Ptr<Byte>>("i64");
}

// ---- alloca name: %lv_<name>_<slot_id> ----
// We build it into a fresh heap buffer each call.
Ptr<Byte> ll_alloca_name(Ptr<Byte> name, Long name_len, Long slot_id) {
    // "%lv_" = 4 bytes, name, "_", decimal slot_id (up to 10 digits), NUL
    Long cap = 4 + name_len + 1 + 12;
    Ptr<Byte> buf = alloc(cap);
    Ptr<Byte> p = buf;
    // "%lv_"
    p[0] = cast<Byte>(37);  // '%'
    p[1] = cast<Byte>(108); // 'l'
    p[2] = cast<Byte>(118); // 'v'
    p[3] = cast<Byte>(95);  // '_'
    p = p + 4;
    // name
    Long i = 0;
    while (i < name_len) {
        p[i] = name[i];
        i = i + 1;
    }
    p = p + name_len;
    // "_"
    p[0] = cast<Byte>(95);
    p = p + 1;
    // slot_id as decimal (build digits in reverse)
    Long tmp = slot_id;
    Long dstart = cast<Long>(p - buf);
    Long dlen = 0;
    if (tmp == 0) {
        p[0] = cast<Byte>(48); // '0'
        dlen = 1;
    } else {
        while (tmp > 0) {
            p[dlen] = cast<Byte>(48 + tmp - (tmp / 10) * 10);
            tmp = tmp / 10;
            dlen = dlen + 1;
        }
        // reverse digits
        Long a = 0;
        Long b = dlen - 1;
        while (a < b) {
            Byte t = p[a];
            p[a] = p[b];
            p[b] = t;
            a = a + 1;
            b = b - 1;
        }
    }
    p = p + dlen;
    p[0] = cast<Byte>(0);
    return buf;
}

// ---- Byte-size of a type for alloca sizing ----
// (same as cg_type_size but local, for clarity)
Long ll_type_bytes(Ptr<Type> ty) {
    return cg_type_size(ty);
}

// ---- Emit a load from a named alloca, extending to i64. ----
// Returns the register holding the i64 value.
Long ll_emit_load_var(Ptr<LlCtx> ctx, Ptr<Type> ty, Ptr<Byte> aname) {
    Long k = (*ty).kind;
    Long sz = cg_type_size_kind(k);
    Boolean sgn = cg_is_signed_kind(k);
    Long r = ll_new_reg(ctx);
    if (sz == 8) {
        // %t<r> = load i64, i64* <aname>
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = load i64, i64* "));
        ll_emit_str(ctx, aname);
        ll_emit_nl(ctx);
        return r;
    }
    // Narrow: load <sty> then extend.
    Ptr<Byte> sty = ll_scalar_ty(k);
    Long r2 = ll_new_reg(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r2);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = load "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>("* "));
    ll_emit_str(ctx, aname);
    ll_emit_nl(ctx);
    // extend
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r);
    if (sgn) {
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = sext "));
    } else {
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = zext "));
    }
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" %t"));
    ll_emit_long(ctx, r2);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
    return r;
}

// ---- Emit a store to a named alloca, truncating from i64. ----
Long ll_emit_store_var(Ptr<LlCtx> ctx, Ptr<Type> ty, Long val_reg, Ptr<Byte> aname) {
    Long k = (*ty).kind;
    Long sz = cg_type_size_kind(k);
    if (sz == 8) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("  store i64 %t"));
        ll_emit_long(ctx, val_reg);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", i64* "));
        ll_emit_str(ctx, aname);
        ll_emit_nl(ctx);
        return 0;
    }
    Ptr<Byte> sty = ll_scalar_ty(k);
    Long r2 = ll_new_reg(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r2);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = trunc i64 %t"));
    ll_emit_long(ctx, val_reg);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" to "));
    ll_emit_str(ctx, sty);
    ll_emit_nl(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  store "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" %t"));
    ll_emit_long(ctx, r2);
    ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>("* "));
    ll_emit_str(ctx, aname);
    ll_emit_nl(ctx);
    return 0;
}

// ---- Emit a load through a raw pointer (i64 addr), extending to i64. ----
Long ll_emit_load_ptr(Ptr<LlCtx> ctx, Ptr<Type> pointee, Long addr_reg) {
    Long k = (*pointee).kind;
    Long sz = cg_type_size_kind(k);
    Boolean sgn = cg_is_signed_kind(k);
    Long ptr_r = ll_new_reg(ctx);
    if (sz == 8) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, ptr_r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = inttoptr i64 %t"));
        ll_emit_long(ctx, addr_reg);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64*\n"));
        Long r = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = load i64, i64* %t"));
        ll_emit_long(ctx, ptr_r);
        ll_emit_nl(ctx);
        return r;
    }
    Ptr<Byte> sty = ll_scalar_ty(k);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, ptr_r);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = inttoptr i64 %t"));
    ll_emit_long(ctx, addr_reg);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" to "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>("*\n"));
    Long r2 = ll_new_reg(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r2);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = load "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>("* %t"));
    ll_emit_long(ctx, ptr_r);
    ll_emit_nl(ctx);
    Long r3 = ll_new_reg(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r3);
    if (sgn) {
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = sext "));
    } else {
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = zext "));
    }
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" %t"));
    ll_emit_long(ctx, r2);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
    return r3;
}

// ---- Emit a store through a raw pointer (i64 addr), truncating from i64. ----
Long ll_emit_store_ptr(Ptr<LlCtx> ctx, Ptr<Type> pointee, Long val_reg, Long addr_reg) {
    Long k = (*pointee).kind;
    Long sz = cg_type_size_kind(k);
    Long ptr_r = ll_new_reg(ctx);
    if (sz == 8) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, ptr_r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = inttoptr i64 %t"));
        ll_emit_long(ctx, addr_reg);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64*\n"));
        ll_emit_str(ctx, cast<Ptr<Byte>>("  store i64 %t"));
        ll_emit_long(ctx, val_reg);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", i64* %t"));
        ll_emit_long(ctx, ptr_r);
        ll_emit_nl(ctx);
        return 0;
    }
    Ptr<Byte> sty = ll_scalar_ty(k);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, ptr_r);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = inttoptr i64 %t"));
    ll_emit_long(ctx, addr_reg);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" to "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>("*\n"));
    Long r2 = ll_new_reg(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r2);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = trunc i64 %t"));
    ll_emit_long(ctx, val_reg);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" to "));
    ll_emit_str(ctx, sty);
    ll_emit_nl(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  store "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" %t"));
    ll_emit_long(ctx, r2);
    ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
    ll_emit_str(ctx, sty);
    ll_emit_str(ctx, cast<Ptr<Byte>>("* %t"));
    ll_emit_long(ctx, ptr_r);
    ll_emit_nl(ctx);
    return 0;
}

// ---- Zero-initialize a stack alloca via llvm.memset ----
Long ll_emit_zero_alloca(Ptr<LlCtx> ctx, Ptr<Byte> aname, Long total_bytes) {
    Long r = ll_new_reg(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = bitcast ["));
    ll_emit_long(ctx, total_bytes);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" x i8]* "));
    ll_emit_str(ctx, aname);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" to i8*\n"));
    ll_emit_str(ctx, cast<Ptr<Byte>>("  call void @llvm.memset.p0i8.i64(i8* %t"));
    ll_emit_long(ctx, r);
    ll_emit_str(ctx, cast<Ptr<Byte>>(", i8 0, i64 "));
    ll_emit_long(ctx, total_bytes);
    ll_emit_str(ctx, cast<Ptr<Byte>>(", i1 false)\n"));
    return 0;
}

// ---- Compute byte address (i64) of a variable alloca ----
// Emits a ptrtoint instruction and returns the register.
Long ll_addr_of_alloca(Ptr<LlCtx> ctx, Ptr<Byte> aname, Long total_bytes) {
    Long r = ll_new_reg(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = ptrtoint ["));
    ll_emit_long(ctx, total_bytes);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" x i8]* "));
    ll_emit_str(ctx, aname);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
    return r;
}

// ---- get alloca for a named slot ----
// Looks up the slot, computes aname, returns (aname, total_bytes, slot).
// Caller responsible for freeing aname if needed (it's heap-allocated).
Ptr<LlSlot> ll_lookup_slot(Ptr<LlCtx> ctx, Ptr<Byte> name, Long name_len, Long line) {
    Ptr<LlSlot> sl = ll_symtab_find((*ctx).sym, name, name_len);
    if (sl == cast<Ptr<LlSlot>>(null)) {
        println("codegen error at line %l: variable not in symbol table", line);
        exit(1);
    }
    return sl;
}

// ---- gen_ll_lvalue_addr: compute byte address (i64) of an lvalue ----

Long gen_ll_lvalue_addr(Ptr<Expr> e, Ptr<LlCtx> ctx) {
    Long ek = (*e).kind;

    if (ek == EX_IDENT()) {
        Ptr<LlSlot> id_sl = ll_lookup_slot(ctx, (*e).name, (*e).name_len, (*e).line);
        Long id_total = ll_type_bytes((*id_sl).ty);
        if (id_total == 0) { id_total = 8; }
        Ptr<Byte> id_aname = ll_alloca_name((*id_sl).name, (*id_sl).name_len, (*id_sl).slot_id);
        Long id_r = ll_addr_of_alloca(ctx, id_aname, id_total);
        free(id_aname);
        return id_r;
    }

    if (ek == EX_DEREF()) {
        return gen_ll_expr((*e).child0, ctx);
    }

    if (ek == EX_FIELD()) {
        Ptr<Expr> fld_op = (*e).child0;
        Ptr<Field> fld_f = cast<Ptr<Field>>((*e).field_resolved);
        if (fld_f == cast<Ptr<Field>>(null)) {
            println("codegen error at line %l: field not resolved", (*e).line);
            exit(1);
        }
        Long fld_base = 0;
        if ((*fld_op).kind == EX_IDENT()) {
            Ptr<LlSlot> fld_sl = ll_lookup_slot(ctx, (*fld_op).name, (*fld_op).name_len, (*fld_op).line);
            Long fld_total = ll_type_bytes((*fld_sl).ty);
            if (fld_total == 0) { fld_total = 8; }
            Ptr<Byte> fld_an = ll_alloca_name((*fld_sl).name, (*fld_sl).name_len, (*fld_sl).slot_id);
            fld_base = ll_addr_of_alloca(ctx, fld_an, fld_total);
            free(fld_an);
        } else {
            fld_base = gen_ll_expr((*fld_op).child0, ctx);
        }
        Long fld_off = (*fld_f).offset;
        if (fld_off == 0) { return fld_base; }
        Long fld_r = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, fld_r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = add i64 %t"));
        ll_emit_long(ctx, fld_base);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
        ll_emit_long(ctx, fld_off);
        ll_emit_nl(ctx);
        return fld_r;
    }

    if (ek == EX_INDEX()) {
        Long idx_esz = ll_type_bytes((*e).ety);
        if (idx_esz == 0) { idx_esz = 1; }
        Ptr<Expr> idx_base = (*e).child0;
        Long idx_base_r = 0;
        if ((*(*idx_base).ety).kind == TY_ARRAY()) {
            idx_base_r = gen_ll_lvalue_addr(idx_base, ctx);
        } else {
            idx_base_r = gen_ll_expr(idx_base, ctx);
        }
        Long idx_idx_r = gen_ll_expr((*e).child1, ctx);
        Long idx_scaled = idx_idx_r;
        if (idx_esz != 1) {
            idx_scaled = ll_new_reg(ctx);
            ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
            ll_emit_long(ctx, idx_scaled);
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = mul i64 %t"));
            ll_emit_long(ctx, idx_idx_r);
            ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
            ll_emit_long(ctx, idx_esz);
            ll_emit_nl(ctx);
        }
        Long idx_r = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, idx_r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = add i64 %t"));
        ll_emit_long(ctx, idx_base_r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
        ll_emit_long(ctx, idx_scaled);
        ll_emit_nl(ctx);
        return idx_r;
    }

    println("codegen error at line %l: not an lvalue", (*e).line);
    exit(1);
    return 0;
}

// ---- gen_ll_expr ----

Long gen_ll_expr(Ptr<Expr> e, Ptr<LlCtx> ctx) {
    Long ek = (*e).kind;

Long gen_ll_expr_r = 0;
Long gen_ll_expr_bv = 0;
Long gen_ll_expr_cv = 0;
Long gen_ll_expr_sid = 0;
Long gen_ll_expr_addr = 0;
Long gen_ll_expr_iek = 0;
Ptr<LlSlot> gen_ll_expr_sl = cast<Ptr<LlSlot>>(null);
Ptr<Byte> gen_ll_expr_aname = cast<Ptr<Byte>>(null);
Ptr<Type> gen_ll_expr_pointee = cast<Ptr<Type>>(null);
Ptr<Field> gen_ll_expr_f = cast<Ptr<Field>>(null);

    if (ek == EX_NUMBER()) {
        gen_ll_expr_r = ll_new_reg(ctx);
        ll_emit_imm(ctx, gen_ll_expr_r, (*e).num);
        return gen_ll_expr_r;
    }
    if (ek == EX_BOOL_LIT()) {
        gen_ll_expr_r = ll_new_reg(ctx);
        gen_ll_expr_bv = 0;
        if ((*e).bool_val == 1) { gen_ll_expr_bv = 1; }
        ll_emit_imm(ctx, gen_ll_expr_r, gen_ll_expr_bv);
        return gen_ll_expr_r;
    }
    if (ek == EX_NULL()) {
        gen_ll_expr_r = ll_new_reg(ctx);
        ll_emit_imm(ctx, gen_ll_expr_r, 0);
        return gen_ll_expr_r;
    }
    if (ek == EX_CHAR_LIT()) {
        gen_ll_expr_r = ll_new_reg(ctx);
        gen_ll_expr_cv = (*e).char_val;
        if (gen_ll_expr_cv < 0) { gen_ll_expr_cv = gen_ll_expr_cv + 256; }
        ll_emit_imm(ctx, gen_ll_expr_r, gen_ll_expr_cv);
        return gen_ll_expr_r;
    }
    if (ek == EX_STRING_LIT()) {
        gen_ll_expr_sid = ll_intern_strlit(ctx, (*e).str_data, (*e).str_len);
        gen_ll_expr_r = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, gen_ll_expr_r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = ptrtoint ["));
        ll_emit_long(ctx, (*e).str_len + 1);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" x i8]* @Lstr_"));
        ll_emit_long(ctx, gen_ll_expr_sid);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
        return gen_ll_expr_r;
    }
    if (ek == EX_IDENT()) {
        gen_ll_expr_sl = ll_lookup_slot(ctx, (*e).name, (*e).name_len, (*e).line);
        gen_ll_expr_aname = ll_alloca_name((*gen_ll_expr_sl).name, (*gen_ll_expr_sl).name_len, (*gen_ll_expr_sl).slot_id);
        gen_ll_expr_r = ll_emit_load_var(ctx, (*gen_ll_expr_sl).ty, gen_ll_expr_aname);
        free(gen_ll_expr_aname);
        return gen_ll_expr_r;
    }
    if (ek == EX_CAST())   { return gen_ll_cast(e, ctx);   }
    if (ek == EX_BINARY()) { return gen_ll_binary(e, ctx); }
    if (ek == EX_UNARY())  { return gen_ll_unary(e, ctx);  }
    if (ek == EX_CALL())   { return gen_ll_call(e, ctx);   }

    if (ek == EX_ADDR_OF()) {
        return gen_ll_lvalue_addr((*e).child0, ctx);
    }

    if (ek == EX_DEREF()) {
        gen_ll_expr_addr = gen_ll_expr((*e).child0, ctx);
        gen_ll_expr_pointee = (*(*(*e).child0).ety).pointee;
        return ll_emit_load_ptr(ctx, gen_ll_expr_pointee, gen_ll_expr_addr);
    }

    if (ek == EX_FIELD()) {
        gen_ll_expr_f = cast<Ptr<Field>>((*e).field_resolved);
        if (gen_ll_expr_f == cast<Ptr<Field>>(null)) {
            println("codegen error at line %l: field not resolved", (*e).line);
            exit(1);
        }
        gen_ll_expr_addr = gen_ll_lvalue_addr(e, ctx);
        return ll_emit_load_ptr(ctx, cast<Ptr<Type>>((*gen_ll_expr_f).ty), gen_ll_expr_addr);
    }

    if (ek == EX_INDEX()) {
        gen_ll_expr_iek = (*(*e).ety).kind;
        if (gen_ll_expr_iek == TY_STRUCT()) {
            println("codegen error at line %l: indexed read of struct element not supported", (*e).line);
            exit(1);
        }
        if (gen_ll_expr_iek == TY_ARRAY()) {
            println("codegen error at line %l: indexed read of array element not supported", (*e).line);
            exit(1);
        }
        gen_ll_expr_addr = gen_ll_lvalue_addr(e, ctx);
        return ll_emit_load_ptr(ctx, (*e).ety, gen_ll_expr_addr);
    }

    println("codegen error at line %l: unknown expression kind", (*e).line);
    exit(1);
    return 0;
}

// ---- gen_ll_binary ----

Long gen_ll_binary(Ptr<Expr> e, Ptr<LlCtx> ctx) {
    Ptr<Type> Lt = (*(*e).child0).ety;
    Ptr<Type> Rt = (*(*e).child1).ety;
    Boolean lhs_ptr = false;
    if ((*Lt).kind == TY_PTR()) { lhs_ptr = true; }
    Boolean rhs_ptr = false;
    if ((*Rt).kind == TY_PTR()) { rhs_ptr = true; }
    Long bop = (*e).op;

    Boolean any_ptr = false;
    if (lhs_ptr) { any_ptr = true; }
    if (rhs_ptr) { any_ptr = true; }
    Boolean is_addsub = false;
    if (bop == OP_ADD()) { is_addsub = true; }
    if (bop == OP_SUB()) { is_addsub = true; }

    // Hoist all locals to function scope (lazyc has flat scoping).
    Ptr<Type> ptr_ty = Lt;
    Long psz = 0;
    Long lv  = 0;
    Long rv  = 0;
    Long long_r  = 0;
    Long ptr_r   = 0;
    Long scaled  = 0;
    Long diff    = 0;
    Long r       = 0;
    Long cmp     = 0;
    Boolean sgn         = false;
    Boolean is_cmp      = false;
    Boolean unsigned_cmp = false;
    Ptr<Byte> pred = cast<Ptr<Byte>>("eq");

    if (any_ptr) {
        if (is_addsub) {
            if (!lhs_ptr) { ptr_ty = Rt; }
            psz = cg_type_size((*ptr_ty).pointee);
            lv = gen_ll_expr((*e).child0, ctx);
            rv = gen_ll_expr((*e).child1, ctx);
            if (bop == OP_ADD()) {
                long_r = rv;
                ptr_r  = lv;
                if (!lhs_ptr) {
                    long_r = lv;
                    ptr_r  = rv;
                }
                scaled = long_r;
                if (psz != 1) {
                    scaled = ll_new_reg(ctx);
                    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
                    ll_emit_long(ctx, scaled);
                    ll_emit_str(ctx, cast<Ptr<Byte>>(" = mul i64 %t"));
                    ll_emit_long(ctx, long_r);
                    ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
                    ll_emit_long(ctx, psz);
                    ll_emit_nl(ctx);
                }
                r = ll_new_reg(ctx);
                ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
                ll_emit_long(ctx, r);
                ll_emit_str(ctx, cast<Ptr<Byte>>(" = add i64 %t"));
                ll_emit_long(ctx, ptr_r);
                ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
                ll_emit_long(ctx, scaled);
                ll_emit_nl(ctx);
                return r;
            }
            // OP_SUB
            if (lhs_ptr) {
                if (rhs_ptr) {
                    // ptr - ptr = diff / psz
                    diff = ll_new_reg(ctx);
                    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
                    ll_emit_long(ctx, diff);
                    ll_emit_str(ctx, cast<Ptr<Byte>>(" = sub i64 %t"));
                    ll_emit_long(ctx, lv);
                    ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
                    ll_emit_long(ctx, rv);
                    ll_emit_nl(ctx);
                    if (psz == 1) { return diff; }
                    r = ll_new_reg(ctx);
                    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
                    ll_emit_long(ctx, r);
                    ll_emit_str(ctx, cast<Ptr<Byte>>(" = sdiv i64 %t"));
                    ll_emit_long(ctx, diff);
                    ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
                    ll_emit_long(ctx, psz);
                    ll_emit_nl(ctx);
                    return r;
                }
            }
            // ptr - Long
            scaled = rv;
            if (psz != 1) {
                scaled = ll_new_reg(ctx);
                ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
                ll_emit_long(ctx, scaled);
                ll_emit_str(ctx, cast<Ptr<Byte>>(" = mul i64 %t"));
                ll_emit_long(ctx, rv);
                ll_emit_str(ctx, cast<Ptr<Byte>>(", "));
                ll_emit_long(ctx, psz);
                ll_emit_nl(ctx);
            }
            r = ll_new_reg(ctx);
            ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
            ll_emit_long(ctx, r);
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = sub i64 %t"));
            ll_emit_long(ctx, lv);
            ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
            ll_emit_long(ctx, scaled);
            ll_emit_nl(ctx);
            return r;
        }
    }

    // Default numeric path
    lv = gen_ll_expr((*e).child0, ctx);
    rv = gen_ll_expr((*e).child1, ctx);
    r  = ll_new_reg(ctx);

    if (bop == OP_ADD()) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = add i64 %t"));
        ll_emit_long(ctx, lv);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
        ll_emit_long(ctx, rv);
        ll_emit_nl(ctx);
        return r;
    }
    if (bop == OP_SUB()) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = sub i64 %t"));
        ll_emit_long(ctx, lv);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
        ll_emit_long(ctx, rv);
        ll_emit_nl(ctx);
        return r;
    }
    if (bop == OP_MUL()) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = mul i64 %t"));
        ll_emit_long(ctx, lv);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
        ll_emit_long(ctx, rv);
        ll_emit_nl(ctx);
        return r;
    }
    if (bop == OP_DIV()) {
        // sgn already hoisted to function scope
        sgn = cg_is_signed_kind((*Lt).kind);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        if (sgn) {
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = sdiv i64 %t"));
        } else {
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = udiv i64 %t"));
        }
        ll_emit_long(ctx, lv);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
        ll_emit_long(ctx, rv);
        ll_emit_nl(ctx);
        return r;
    }
    if (bop == OP_MOD()) {
        sgn = cg_is_signed_kind((*Lt).kind);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        if (sgn) {
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = srem i64 %t"));
        } else {
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = urem i64 %t"));
        }
        ll_emit_long(ctx, lv);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
        ll_emit_long(ctx, rv);
        ll_emit_nl(ctx);
        return r;
    }

    // Comparisons
    is_cmp = false;
    if (bop == OP_EQ())  { is_cmp = true; }
    if (bop == OP_NEQ()) { is_cmp = true; }
    if (bop == OP_LT())  { is_cmp = true; }
    if (bop == OP_GT())  { is_cmp = true; }
    if (bop == OP_LE())  { is_cmp = true; }
    if (bop == OP_GE())  { is_cmp = true; }

    if (is_cmp) {
        // unsigned_cmp, pred, cmp all hoisted
        unsigned_cmp = false;
        if (lhs_ptr) { unsigned_cmp = true; }
        if (rhs_ptr) { unsigned_cmp = true; }
        if (!unsigned_cmp) {
            if (!cg_is_signed_kind((*Lt).kind)) { unsigned_cmp = true; }
        }
        pred = cast<Ptr<Byte>>("eq");
        if (bop == OP_EQ())  { pred = cast<Ptr<Byte>>("eq");  }
        if (bop == OP_NEQ()) { pred = cast<Ptr<Byte>>("ne");  }
        if (bop == OP_LT()) {
            if (unsigned_cmp) { pred = cast<Ptr<Byte>>("ult"); }
            else              { pred = cast<Ptr<Byte>>("slt"); }
        }
        if (bop == OP_GT()) {
            if (unsigned_cmp) { pred = cast<Ptr<Byte>>("ugt"); }
            else              { pred = cast<Ptr<Byte>>("sgt"); }
        }
        if (bop == OP_LE()) {
            if (unsigned_cmp) { pred = cast<Ptr<Byte>>("ule"); }
            else              { pred = cast<Ptr<Byte>>("sle"); }
        }
        if (bop == OP_GE()) {
            if (unsigned_cmp) { pred = cast<Ptr<Byte>>("uge"); }
            else              { pred = cast<Ptr<Byte>>("sge"); }
        }
        cmp = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, cmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = icmp "));
        ll_emit_str(ctx, pred);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" i64 %t"));
        ll_emit_long(ctx, lv);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", %t"));
        ll_emit_long(ctx, rv);
        ll_emit_nl(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = zext i1 %t"));
        ll_emit_long(ctx, cmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
        return r;
    }

    println("codegen error at line %l: unknown binary op", (*e).line);
    exit(1);
    return 0;
}

// ---- gen_ll_unary ----

Long gen_ll_unary(Ptr<Expr> e, Ptr<LlCtx> ctx) {
    Long uop = (*e).op;
    Long v = gen_ll_expr((*e).child0, ctx);
    Long r = ll_new_reg(ctx);
    if (uop == OP_NEG()) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = sub i64 0, %t"));
        ll_emit_long(ctx, v);
        ll_emit_nl(ctx);
        return r;
    }
    if (uop == OP_NOT()) {
        Long cmp = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, cmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = icmp eq i64 %t"));
        ll_emit_long(ctx, v);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", 0\n"));
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = zext i1 %t"));
        ll_emit_long(ctx, cmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
        return r;
    }
    println("codegen error at line %l: unknown unary op", (*e).line);
    exit(1);
    return 0;
}

// ---- gen_ll_cast ----

Long gen_ll_cast(Ptr<Expr> e, Ptr<LlCtx> ctx) {
    Long v = gen_ll_expr((*e).child0, ctx);
    Ptr<Type> from = (*(*e).child0).ety;
    Ptr<Type> to   = (*e).cast_target;
    Long cmp      = 0;
    Long r        = 0;
    Long from_sz  = 0;
    Long to_sz    = 0;
    Boolean from_sgn = false;
    Long fk       = 0;
    Ptr<Byte> fsty = cast<Ptr<Byte>>(null);
    Ptr<Byte> tsty = cast<Ptr<Byte>>(null);
    Long tmp      = 0;

    if ((*to).kind == TY_BOOLEAN()) {
        cmp = ll_new_reg(ctx);
        r   = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, cmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = icmp ne i64 %t"));
        ll_emit_long(ctx, v);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", 0\n"));
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = zext i1 %t"));
        ll_emit_long(ctx, cmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
        return r;
    }

    from_sz  = cg_type_size_kind((*from).kind);
    to_sz    = cg_type_size_kind((*to).kind);
    from_sgn = cg_is_signed_kind((*from).kind);
    fk = (*from).kind;
    if (fk == TY_BOOLEAN()) { from_sgn = false; }
    if (fk == TY_CHAR())    { from_sgn = false; }
    if (fk == TY_BYTE())    { from_sgn = false; }

    if (to_sz == from_sz) { return v; }

    r = ll_new_reg(ctx);
    if (to_sz > from_sz) {
        fsty = ll_scalar_ty((*from).kind);
        tmp  = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, tmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = trunc i64 %t"));
        ll_emit_long(ctx, v);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to "));
        ll_emit_str(ctx, fsty);
        ll_emit_nl(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        if (from_sgn) {
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = sext "));
        } else {
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = zext "));
        }
        ll_emit_str(ctx, fsty);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" %t"));
        ll_emit_long(ctx, tmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
    } else {
        tsty = ll_scalar_ty((*to).kind);
        tmp  = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, tmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = trunc i64 %t"));
        ll_emit_long(ctx, v);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to "));
        ll_emit_str(ctx, tsty);
        ll_emit_nl(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        if (cg_is_signed_kind((*to).kind)) {
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = sext "));
        } else {
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = zext "));
        }
        ll_emit_str(ctx, tsty);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" %t"));
        ll_emit_long(ctx, tmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
    }
    return r;
}

// ---- gen_ll_format_call (print/println) ----

Long gen_ll_format_call(Ptr<Expr> e, Ptr<LlCtx> ctx, Boolean append_newline) {
    Ptr<PtrVec> args_f = (*e).call_args;
    Ptr<Expr> fmt = cast<Ptr<Expr>>(ptrvec_get(args_f, 0));
    Ptr<Byte> src = (*fmt).str_data;
    Long len_f = (*fmt).str_len;
    Long i_f     = 0;
    Long arg_idx = 1;
    Long start_f = 0;
    Long cid     = 0;
    Long cid2    = 0;
    Long cooked_len = 0;
    Long ptr_r   = 0;
    Long ptr_r2  = 0;
    Long csz     = 0;
    Long spec    = 0;
    Long av      = 0;
    Ptr<CookedStr> cs  = cast<Ptr<CookedStr>>(null);
    Ptr<Expr>   a_f    = cast<Ptr<Expr>>(null);

    while (i_f < len_f) {
        start_f = i_f;
        // Scan to next '%'
        while (i_f < len_f) {
            if (cast<Long>(src[i_f]) == 37) { break; }
            i_f = i_f + 1;
        }
        // Emit literal run if any
        if (i_f > start_f) {
            cid = ll_intern_cooked(ctx, src + start_f, i_f - start_f);
            cs  = cast<Ptr<CookedStr>>(ptrvec_get((*ctx).cooked, (*(*ctx).cooked).count - 1));
            cooked_len = (*cs).len;
            ptr_r = ll_new_reg(ctx);
            csz = cooked_len;
            if (csz == 0) { csz = 1; }
            ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
            ll_emit_long(ctx, ptr_r);
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = ptrtoint ["));
            ll_emit_long(ctx, csz);
            ll_emit_str(ctx, cast<Ptr<Byte>>(" x i8]* @Lcstr_"));
            ll_emit_long(ctx, cid);
            ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
            ll_emit_str(ctx, cast<Ptr<Byte>>("  call void @lazyc_write_bytes(i64 %t"));
            ll_emit_long(ctx, ptr_r);
            ll_emit_str(ctx, cast<Ptr<Byte>>(", i64 "));
            ll_emit_long(ctx, cooked_len);
            ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
        }
        if (i_f >= len_f) { break; }
        i_f = i_f + 1;    // consume '%'
        spec = cast<Long>(src[i_f]);
        i_f = i_f + 1;

        if (spec == 37) {  // '%%'
            cid2  = ll_intern_cooked(ctx, cast<Ptr<Byte>>("%"), 1);
            ptr_r2 = ll_new_reg(ctx);
            ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
            ll_emit_long(ctx, ptr_r2);
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = ptrtoint [1 x i8]* @Lcstr_"));
            ll_emit_long(ctx, cid2);
            ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64\n"));
            ll_emit_str(ctx, cast<Ptr<Byte>>("  call void @lazyc_write_bytes(i64 %t"));
            ll_emit_long(ctx, ptr_r2);
            ll_emit_str(ctx, cast<Ptr<Byte>>(", i64 1)\n"));
            continue;
        }

        a_f     = cast<Ptr<Expr>>(ptrvec_get(args_f, arg_idx));
        arg_idx = arg_idx + 1;
        av      = gen_ll_expr(a_f, ctx);

        if (spec == 99)  { ll_emit_str(ctx, cast<Ptr<Byte>>("  call void @lazyc_print_char(i64 %t")); }
        if (spec == 105) { ll_emit_str(ctx, cast<Ptr<Byte>>("  call void @lazyc_print_int16(i64 %t")); }
        if (spec == 108) { ll_emit_str(ctx, cast<Ptr<Byte>>("  call void @lazyc_print_long(i64 %t")); }
        if (spec == 115) { ll_emit_str(ctx, cast<Ptr<Byte>>("  call void @lazyc_print_string(i64 %t")); }
        ll_emit_long(ctx, av);
        ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
    }

    if (append_newline) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("  call void @lazyc_print_newline()\n"));
    }
    return 0;
}

// ---- gen_ll_call ----

Long gen_ll_call(Ptr<Expr> e, Ptr<LlCtx> ctx) {
    Ptr<Byte> fname  = (*e).name;
    Long fname_len   = (*e).name_len;
    // Hoist all locals
    Ptr<Expr> a0     = cast<Ptr<Expr>>(null);
    Ptr<Expr> a1     = cast<Ptr<Expr>>(null);
    Long av          = 0;
    Long av0         = 0;
    Long av1         = 0;
    Long r           = 0;
    Ptr<PtrVec> call_args = (*e).call_args;
    Long nargs       = 0;
    Ptr<Long> arg_regs = cast<Ptr<Long>>(null);
    Long ai          = 0;
    Ptr<Byte> callee = fname;
    Long ci          = 0;
    Ptr<Expr> arg_e  = cast<Ptr<Expr>>(null);

    Boolean is_print   = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("print"));
    Boolean is_println = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("println"));
    if (is_print) {
        gen_ll_format_call(e, ctx, false);
        return 0;
    }
    if (is_println) {
        gen_ll_format_call(e, ctx, true);
        return 0;
    }

    Boolean is_alloc = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("alloc"));
    Boolean is_free  = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("free"));
    Boolean is_exit  = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("exit"));
    if (is_alloc) {
        a0 = cast<Ptr<Expr>>(ptrvec_get((*e).call_args, 0));
        av = gen_ll_expr(a0, ctx);
        r  = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = call i64 @lazyc_alloc(i64 %t"));
        ll_emit_long(ctx, av);
        ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
        return r;
    }
    if (is_free) {
        a0 = cast<Ptr<Expr>>(ptrvec_get((*e).call_args, 0));
        av = gen_ll_expr(a0, ctx);
        r  = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = call i64 @lazyc_free(i64 %t"));
        ll_emit_long(ctx, av);
        ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
        return r;
    }
    if (is_exit) {
        a0 = cast<Ptr<Expr>>(ptrvec_get((*e).call_args, 0));
        av = gen_ll_expr(a0, ctx);
        r  = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = call i64 @lazyc_exit(i64 %t"));
        ll_emit_long(ctx, av);
        ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
        return r;
    }

    Boolean is_readf  = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("readf"));
    Boolean is_writef = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("writef"));
    if (is_readf) {
        a0 = cast<Ptr<Expr>>(ptrvec_get((*e).call_args, 0));
        av = gen_ll_expr(a0, ctx);
        r  = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = call i64 @lazyc_readf(i64 %t"));
        ll_emit_long(ctx, av);
        ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
        return r;
    }
    if (is_writef) {
        a0  = cast<Ptr<Expr>>(ptrvec_get((*e).call_args, 0));
        a1  = cast<Ptr<Expr>>(ptrvec_get((*e).call_args, 1));
        av0 = gen_ll_expr(a0, ctx);
        av1 = gen_ll_expr(a1, ctx);
        r   = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = call i64 @lazyc_writef(i64 %t"));
        ll_emit_long(ctx, av0);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", i64 %t"));
        ll_emit_long(ctx, av1);
        ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
        return r;
    }

    Boolean is_argc = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("argc"));
    Boolean is_argv = lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("argv"));
    if (is_argc) {
        r = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = call i64 @lazyc_argc()\n"));
        return r;
    }
    if (is_argv) {
        a0 = cast<Ptr<Expr>>(ptrvec_get((*e).call_args, 0));
        av = gen_ll_expr(a0, ctx);
        r  = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = call i64 @lazyc_argv(i64 %t"));
        ll_emit_long(ctx, av);
        ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
        return r;
    }

    // User function call
    if (call_args != cast<Ptr<PtrVec>>(null)) { nargs = (*call_args).count; }
    arg_regs = cast<Ptr<Long>>(alloc(nargs * 8 + 8));
    ai = 0;
    while (ai < nargs) {
        arg_e = cast<Ptr<Expr>>(ptrvec_get(call_args, ai));
        arg_regs[ai] = gen_ll_expr(arg_e, ctx);
        ai = ai + 1;
    }
    if (lex_slice_eq(fname, fname_len, cast<Ptr<Byte>>("main"))) {
        callee = cast<Ptr<Byte>>("lazyc_user_main");
    }
    r = ll_new_reg(ctx);
    ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
    ll_emit_long(ctx, r);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = call i64 @"));
    ll_emit_str(ctx, callee);
    ll_emit_str(ctx, cast<Ptr<Byte>>("("));
    ci = 0;
    while (ci < nargs) {
        if (ci != 0) { ll_emit_str(ctx, cast<Ptr<Byte>>(", ")); }
        ll_emit_str(ctx, cast<Ptr<Byte>>("i64 %t"));
        ll_emit_long(ctx, arg_regs[ci]);
        ci = ci + 1;
    }
    ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
    free(cast<Ptr<Byte>>(arg_regs));
    return r;
}

// ---- collect_ll_locals: first pass, same structure as NASM backend ----

Long collect_ll_locals(Ptr<Stmt> s, Ptr<LlSymTab> st) {
    if (s == cast<Ptr<Stmt>>(null)) { return 0; }
    Long k = (*s).kind;
    if (k == ST_VAR_DECL()) {
        ll_symtab_add(st, (*s).var_name, (*s).var_name_len, (*s).var_ty, (*s).line);
        return 0;
    }
    if (k == ST_BLOCK()) {
        Ptr<PtrVec> ss = (*s).block_stmts;
        if (ss != cast<Ptr<PtrVec>>(null)) {
            Long n = (*ss).count;
            Long i = 0;
            while (i < n) {
                Ptr<Stmt> child = cast<Ptr<Stmt>>(ptrvec_get(ss, i));
                collect_ll_locals(child, st);
                i = i + 1;
            }
        }
        return 0;
    }
    if (k == ST_IF()) {
        collect_ll_locals((*s).then_b, st);
        if ((*s).else_b != cast<Ptr<Stmt>>(null)) { collect_ll_locals((*s).else_b, st); }
        return 0;
    }
    if (k == ST_WHILE()) {
        collect_ll_locals((*s).body, st);
        return 0;
    }
    if (k == ST_FOR()) {
        if ((*s).for_init != cast<Ptr<Stmt>>(null)) { collect_ll_locals((*s).for_init, st); }
        collect_ll_locals((*s).body, st);
        return 0;
    }
    return 0;
}

// ---- gen_ll_stmt ----

Long gen_ll_stmt(Ptr<Stmt> s, Ptr<LlCtx> ctx) {
    Long sk = (*s).kind;
    // Hoist all locals (lazyc flat scoping)
    Ptr<LlSlot> sl    = cast<Ptr<LlSlot>>(null);
    Ptr<Byte> aname   = cast<Ptr<Byte>>(null);
    Long total        = 0;
    Long v            = 0;
    Long addr         = 0;
    Long val          = 0;
    Ptr<Expr> deref   = cast<Ptr<Expr>>(null);
    Ptr<Expr> fld     = cast<Ptr<Expr>>(null);
    Ptr<Field> f      = cast<Ptr<Field>>(null);
    Ptr<Expr> idx     = cast<Ptr<Expr>>(null);
    Long cv           = 0;
    Long cmp          = 0;
    Long then_lbl     = 0;
    Long else_lbl     = 0;
    Long end_lbl      = 0;
    Long top_lbl      = 0;
    Long body_lbl     = 0;
    Long step_lbl     = 0;
    Boolean has_else  = false;
    Ptr<PtrVec> ss    = cast<Ptr<PtrVec>>(null);
    Long n            = 0;
    Long i            = 0;
    Ptr<Stmt> child   = cast<Ptr<Stmt>>(null);

    if (sk == ST_VAR_DECL()) {
        sl = ll_symtab_find((*ctx).sym, (*s).var_name, (*s).var_name_len);
        if (sl == cast<Ptr<LlSlot>>(null)) {
            println("codegen error at line %l: var not in symtab", (*s).line);
            exit(1);
        }
        aname = ll_alloca_name((*sl).name, (*sl).name_len, (*sl).slot_id);
        total = ll_type_bytes((*sl).ty);
        if (total == 0) { total = 8; }
        if ((*s).var_init != cast<Ptr<Expr>>(null)) {
            v = gen_ll_expr((*s).var_init, ctx);
            ll_emit_store_var(ctx, (*sl).ty, v, aname);
        } else {
            ll_emit_zero_alloca(ctx, aname, total);
        }
        free(aname);
        return 0;
    }

    if (sk == ST_ASSIGN()) {
        sl = ll_symtab_find((*ctx).sym, (*s).var_name, (*s).var_name_len);
        if (sl == cast<Ptr<LlSlot>>(null)) {
            println("codegen error at line %l: assign to unknown var", (*s).line);
            exit(1);
        }
        aname = ll_alloca_name((*sl).name, (*sl).name_len, (*sl).slot_id);
        v = gen_ll_expr((*s).assign_value, ctx);
        ll_emit_store_var(ctx, (*sl).ty, v, aname);
        free(aname);
        return 0;
    }

    if (sk == ST_PTR_STORE()) {
        deref = (*s).store_target;
        addr  = gen_ll_expr((*deref).child0, ctx);
        val   = gen_ll_expr((*s).store_value, ctx);
        ll_emit_store_ptr(ctx, (*deref).ety, val, addr);
        return 0;
    }

    if (sk == ST_FIELD_STORE()) {
        fld = (*s).store_target;
        f   = cast<Ptr<Field>>((*fld).field_resolved);
        if (f == cast<Ptr<Field>>(null)) {
            println("codegen error at line %l: field not resolved", (*s).line);
            exit(1);
        }
        addr = gen_ll_lvalue_addr(fld, ctx);
        val  = gen_ll_expr((*s).store_value, ctx);
        ll_emit_store_ptr(ctx, cast<Ptr<Type>>((*f).ty), val, addr);
        return 0;
    }

    if (sk == ST_INDEX_STORE()) {
        idx  = (*s).store_target;
        addr = gen_ll_lvalue_addr(idx, ctx);
        val  = gen_ll_expr((*s).store_value, ctx);
        ll_emit_store_ptr(ctx, (*idx).ety, val, addr);
        return 0;
    }

    if (sk == ST_RETURN()) {
        if ((*s).ret_value != cast<Ptr<Expr>>(null)) {
            v = gen_ll_expr((*s).ret_value, ctx);
            ll_emit_str(ctx, cast<Ptr<Byte>>("  ret i64 %t"));
            ll_emit_long(ctx, v);
            ll_emit_nl(ctx);
        } else {
            ll_emit_str(ctx, cast<Ptr<Byte>>("  ret i64 0\n"));
        }
        ll_emit_block(ctx, ll_new_label(ctx));
        return 0;
    }

    if (sk == ST_BLOCK()) {
        ss = (*s).block_stmts;
        if (ss != cast<Ptr<PtrVec>>(null)) {
            n = (*ss).count;
            i = 0;
            while (i < n) {
                child = cast<Ptr<Stmt>>(ptrvec_get(ss, i));
                gen_ll_stmt(child, ctx);
                i = i + 1;
            }
        }
        return 0;
    }

    if (sk == ST_EXPR()) {
        gen_ll_expr((*s).expr, ctx);
        return 0;
    }

    if (sk == ST_IF()) {
        cv  = gen_ll_expr((*s).cond, ctx);
        cmp = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, cmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = icmp ne i64 %t"));
        ll_emit_long(ctx, cv);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", 0\n"));
        then_lbl = ll_new_label(ctx);
        else_lbl = ll_new_label(ctx);
        end_lbl  = ll_new_label(ctx);
        has_else = false;
        if ((*s).else_b != cast<Ptr<Stmt>>(null)) { has_else = true; }
        if (has_else) {
            ll_emit_condbr(ctx, cmp, then_lbl, else_lbl);
        } else {
            ll_emit_condbr(ctx, cmp, then_lbl, end_lbl);
        }
        ll_emit_block(ctx, then_lbl);
        gen_ll_stmt((*s).then_b, ctx);
        ll_emit_br(ctx, end_lbl);
        if (has_else) {
            ll_emit_block(ctx, else_lbl);
            gen_ll_stmt((*s).else_b, ctx);
            ll_emit_br(ctx, end_lbl);
        }
        ll_emit_block(ctx, end_lbl);
        return 0;
    }

    if (sk == ST_WHILE()) {
        top_lbl  = ll_new_label(ctx);
        body_lbl = ll_new_label(ctx);
        end_lbl  = ll_new_label(ctx);
        ll_emit_br(ctx, top_lbl);
        ll_emit_block(ctx, top_lbl);
        cv  = gen_ll_expr((*s).cond, ctx);
        cmp = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, cmp);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = icmp ne i64 %t"));
        ll_emit_long(ctx, cv);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", 0\n"));
        ll_emit_condbr(ctx, cmp, body_lbl, end_lbl);
        ll_emit_block(ctx, body_lbl);
        ll_loop_push(ctx, end_lbl, top_lbl);
        gen_ll_stmt((*s).body, ctx);
        ll_loop_pop(ctx);
        ll_emit_br(ctx, top_lbl);
        ll_emit_block(ctx, end_lbl);
        return 0;
    }

    if (sk == ST_FOR()) {
        top_lbl  = ll_new_label(ctx);
        step_lbl = ll_new_label(ctx);
        body_lbl = ll_new_label(ctx);
        end_lbl  = ll_new_label(ctx);
        if ((*s).for_init != cast<Ptr<Stmt>>(null)) { gen_ll_stmt((*s).for_init, ctx); }
        ll_emit_br(ctx, top_lbl);
        ll_emit_block(ctx, top_lbl);
        if ((*s).cond != cast<Ptr<Expr>>(null)) {
            cv  = gen_ll_expr((*s).cond, ctx);
            cmp = ll_new_reg(ctx);
            ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
            ll_emit_long(ctx, cmp);
            ll_emit_str(ctx, cast<Ptr<Byte>>(" = icmp ne i64 %t"));
            ll_emit_long(ctx, cv);
            ll_emit_str(ctx, cast<Ptr<Byte>>(", 0\n"));
            ll_emit_condbr(ctx, cmp, body_lbl, end_lbl);
        } else {
            ll_emit_br(ctx, body_lbl);
        }
        ll_emit_block(ctx, body_lbl);
        ll_loop_push(ctx, end_lbl, step_lbl);
        gen_ll_stmt((*s).body, ctx);
        ll_loop_pop(ctx);
        ll_emit_br(ctx, step_lbl);
        ll_emit_block(ctx, step_lbl);
        if ((*s).for_update != cast<Ptr<Stmt>>(null)) { gen_ll_stmt((*s).for_update, ctx); }
        ll_emit_br(ctx, top_lbl);
        ll_emit_block(ctx, end_lbl);
        return 0;
    }

    if (sk == ST_BREAK()) {
        ll_emit_br(ctx, ll_break_lbl(ctx));
        ll_emit_block(ctx, ll_new_label(ctx));
        return 0;
    }

    if (sk == ST_CONTINUE()) {
        ll_emit_br(ctx, ll_continue_lbl(ctx));
        ll_emit_block(ctx, ll_new_label(ctx));
        return 0;
    }

    println("codegen error at line %l: statement not supported", (*s).line);
    exit(1);
    return 0;
}

// ---- gen_ll_func ----

Long gen_ll_func(Ptr<FuncDecl> f, Ptr<LlCtx> ctx) {
    Ptr<PtrVec> params = (*f).params;
    Long nparams = 0;
    if (params != cast<Ptr<PtrVec>>(null)) { nparams = (*params).count; }

    // Hoist all loop vars
    Ptr<Param>   pa    = cast<Ptr<Param>>(null);
    Ptr<LlSlot>  sl    = cast<Ptr<LlSlot>>(null);
    Long         total = 0;
    Ptr<Byte>    aname = cast<Ptr<Byte>>(null);
    Long         ptr_r = 0;

    // Reset loop stack
    Ptr<PtrVec> ls = (*ctx).loop_stack;
    (*ls).count = 0;

    Ptr<LlSymTab> st = ll_symtab_new();
    (*ctx).sym = st;

    // Add parameters
    Long pi = 0;
    while (pi < nparams) {
        pa = cast<Ptr<Param>>(ptrvec_get(params, pi));
        ll_symtab_add(st, (*pa).name, (*pa).name_len, (*pa).ty, (*f).line);
        pi = pi + 1;
    }
    collect_ll_locals((*f).body, st);

    // Rename 'main' -> 'lazyc_user_main'
    Ptr<Byte> func_name = (*f).name;
    if (ml_streq((*f).name, cast<Ptr<Byte>>("main"))) {
        func_name = cast<Ptr<Byte>>("lazyc_user_main");
    }

    ll_emit_str(ctx, cast<Ptr<Byte>>("define i64 @"));
    ll_emit_str(ctx, func_name);
    ll_emit_str(ctx, cast<Ptr<Byte>>("("));
    Long si = 0;
    while (si < nparams) {
        if (si != 0) { ll_emit_str(ctx, cast<Ptr<Byte>>(", ")); }
        ll_emit_str(ctx, cast<Ptr<Byte>>("i64 %arg"));
        ll_emit_long(ctx, si);
        si = si + 1;
    }
    ll_emit_str(ctx, cast<Ptr<Byte>>(") {\n"));
    ll_emit_str(ctx, cast<Ptr<Byte>>("entry:\n"));

    // Emit allocas for all slots
    Ptr<PtrVec> slots = (*st).items;
    Long nslots = (*slots).count;
    Long sli = 0;
    while (sli < nslots) {
        sl    = cast<Ptr<LlSlot>>(ptrvec_get(slots, sli));
        total = ll_type_bytes((*sl).ty);
        if (total == 0) { total = 8; }
        aname = ll_alloca_name((*sl).name, (*sl).name_len, (*sl).slot_id);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  "));
        ll_emit_str(ctx, aname);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = alloca ["));
        ll_emit_long(ctx, total);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" x i8], align 8\n"));
        free(aname);
        sli = sli + 1;
    }

    // Spill parameter i64 args into their allocas
    Long pi2 = 0;
    while (pi2 < nparams) {
        pa    = cast<Ptr<Param>>(ptrvec_get(params, pi2));
        sl    = ll_symtab_find(st, (*pa).name, (*pa).name_len);
        total = ll_type_bytes((*sl).ty);
        if (total == 0) { total = 8; }
        aname = ll_alloca_name((*sl).name, (*sl).name_len, (*sl).slot_id);
        ptr_r = ll_new_reg(ctx);
        ll_emit_str(ctx, cast<Ptr<Byte>>("  %t"));
        ll_emit_long(ctx, ptr_r);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" = bitcast ["));
        ll_emit_long(ctx, total);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" x i8]* "));
        ll_emit_str(ctx, aname);
        ll_emit_str(ctx, cast<Ptr<Byte>>(" to i64*\n"));
        ll_emit_str(ctx, cast<Ptr<Byte>>("  store i64 %arg"));
        ll_emit_long(ctx, pi2);
        ll_emit_str(ctx, cast<Ptr<Byte>>(", i64* %t"));
        ll_emit_long(ctx, ptr_r);
        ll_emit_nl(ctx);
        free(aname);
        pi2 = pi2 + 1;
    }

    gen_ll_stmt((*f).body, ctx);

    ll_emit_str(ctx, cast<Ptr<Byte>>("  ret i64 0\n"));
    ll_emit_str(ctx, cast<Ptr<Byte>>("}\n\n"));
    return 0;
}

// ---- Emit decoded string literal as LLVM constant ----

Long ll_emit_strlit_global(Ptr<LlCtx> ctx, Ptr<StrLit> s) {
    // Decode escapes to get the final bytes (including NUL).
    Long raw_len = 0;
    Ptr<Byte> decoded = cook_escapes((*s).data, (*s).len, &raw_len);
    Long total = raw_len + 1;  // +1 for NUL terminator

    ll_emit_str(ctx, cast<Ptr<Byte>>("@Lstr_"));
    ll_emit_long(ctx, (*s).label_id);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = private constant ["));
    ll_emit_long(ctx, total);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" x i8] ["));
    Long j = 0;
    while (j < raw_len) {
        if (j != 0) { ll_emit_str(ctx, cast<Ptr<Byte>>(", ")); }
        ll_emit_str(ctx, cast<Ptr<Byte>>("i8 "));
        ll_emit_long(ctx, cast<Long>(decoded[j]));
        j = j + 1;
    }
    // NUL terminator
    if (raw_len > 0) { ll_emit_str(ctx, cast<Ptr<Byte>>(", ")); }
    ll_emit_str(ctx, cast<Ptr<Byte>>("i8 0]\n"));
    free(decoded);
    return 0;
}

Long ll_emit_cooked_global(Ptr<LlCtx> ctx, Ptr<CookedStr> cs) {
    Long clen = (*cs).len;
    ll_emit_str(ctx, cast<Ptr<Byte>>("@Lcstr_"));
    ll_emit_long(ctx, (*cs).label_id);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" = private constant ["));
    Long csz = clen;
    if (csz == 0) { csz = 1; }
    ll_emit_long(ctx, csz);
    ll_emit_str(ctx, cast<Ptr<Byte>>(" x i8] ["));
    if (clen == 0) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("i8 0"));
    } else {
        Long j = 0;
        while (j < clen) {
            if (j != 0) { ll_emit_str(ctx, cast<Ptr<Byte>>(", ")); }
            ll_emit_str(ctx, cast<Ptr<Byte>>("i8 "));
            ll_emit_long(ctx, cast<Long>((*cs).bytes[j]));
            j = j + 1;
        }
    }
    ll_emit_str(ctx, cast<Ptr<Byte>>("]\n"));
    return 0;
}

// ---- codegen_program_llvm: top-level entry point ----

Long codegen_program_llvm(Ptr<Program> pg, Ptr<Buf> out) {
    Ptr<LlCtx> ctx = ll_ctx_new(out);

    ll_emit_str(ctx, cast<Ptr<Byte>>("; lazyc LLVM IR -- auto-generated\n"));
    /* No target triple — clang uses the host triple. */

    // llvm.memset intrinsic
    ll_emit_str(ctx, cast<Ptr<Byte>>("declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1)\n\n"));

    // Builtin runtime externs
    Ptr<PtrVec> pg_funcs = (*pg).funcs;
    Long pg_nf = (*pg_funcs).count;

    Long bi = 0;
    while (bi < 13) {
        Ptr<Byte> bname = cast<Ptr<Byte>>(null);
        if (bi == 0)  { bname = cast<Ptr<Byte>>("lazyc_write_bytes"); }
        if (bi == 1)  { bname = cast<Ptr<Byte>>("lazyc_print_newline"); }
        if (bi == 2)  { bname = cast<Ptr<Byte>>("lazyc_print_char"); }
        if (bi == 3)  { bname = cast<Ptr<Byte>>("lazyc_print_int16"); }
        if (bi == 4)  { bname = cast<Ptr<Byte>>("lazyc_print_long"); }
        if (bi == 5)  { bname = cast<Ptr<Byte>>("lazyc_print_string"); }
        if (bi == 6)  { bname = cast<Ptr<Byte>>("lazyc_alloc"); }
        if (bi == 7)  { bname = cast<Ptr<Byte>>("lazyc_free"); }
        if (bi == 8)  { bname = cast<Ptr<Byte>>("lazyc_exit"); }
        if (bi == 9)  { bname = cast<Ptr<Byte>>("lazyc_readf"); }
        if (bi == 10) { bname = cast<Ptr<Byte>>("lazyc_writef"); }
        if (bi == 11) { bname = cast<Ptr<Byte>>("lazyc_argc"); }
        if (bi == 12) { bname = cast<Ptr<Byte>>("lazyc_argv"); }

        Boolean defined_locally = false;
        Long pi = 0;
        while (pi < pg_nf) {
            Ptr<FuncDecl> pf = cast<Ptr<FuncDecl>>(ptrvec_get(pg_funcs, pi));
            if ((*pf).is_extern == 0) {
                if (ml_streq((*pf).name, bname)) { defined_locally = true; }
            }
            pi = pi + 1;
        }

        if (!defined_locally) {
            if (bi == 0) {
                ll_emit_str(ctx, cast<Ptr<Byte>>("declare void @lazyc_write_bytes(i64, i64)\n"));
            } else {
                if (bi == 1) {
                    ll_emit_str(ctx, cast<Ptr<Byte>>("declare void @lazyc_print_newline()\n"));
                } else {
                    if (bi == 2) {
                        ll_emit_str(ctx, cast<Ptr<Byte>>("declare void @lazyc_print_char(i64)\n"));
                    } else {
                        if (bi == 3) {
                            ll_emit_str(ctx, cast<Ptr<Byte>>("declare void @lazyc_print_int16(i64)\n"));
                        } else {
                            if (bi == 4) {
                                ll_emit_str(ctx, cast<Ptr<Byte>>("declare void @lazyc_print_long(i64)\n"));
                            } else {
                                if (bi == 5) {
                                    ll_emit_str(ctx, cast<Ptr<Byte>>("declare void @lazyc_print_string(i64)\n"));
                                } else {
                                    // bi 6..12: alloc free exit readf writef argc argv
                                    if (bi == 6) {
                                        ll_emit_str(ctx, cast<Ptr<Byte>>("declare i64 @lazyc_alloc(i64)\n"));
                                    } else {
                                        if (bi == 7) {
                                            ll_emit_str(ctx, cast<Ptr<Byte>>("declare i64 @lazyc_free(i64)\n"));
                                        } else {
                                            if (bi == 8) {
                                                ll_emit_str(ctx, cast<Ptr<Byte>>("declare i64 @lazyc_exit(i64)\n"));
                                            } else {
                                                if (bi == 9) {
                                                    ll_emit_str(ctx, cast<Ptr<Byte>>("declare i64 @lazyc_readf(i64)\n"));
                                                } else {
                                                    if (bi == 10) {
                                                        ll_emit_str(ctx, cast<Ptr<Byte>>("declare i64 @lazyc_writef(i64, i64)\n"));
                                                    } else {
                                                        if (bi == 11) {
                                                            ll_emit_str(ctx, cast<Ptr<Byte>>("declare i64 @lazyc_argc()\n"));
                                                        } else {
                                                            ll_emit_str(ctx, cast<Ptr<Byte>>("declare i64 @lazyc_argv(i64)\n"));
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        bi = bi + 1;
    }

    // User extern declarations
    Long fxi = 0;
    while (fxi < pg_nf) {
        Ptr<FuncDecl> fx = cast<Ptr<FuncDecl>>(ptrvec_get(pg_funcs, fxi));
        if ((*fx).is_extern != 0) {
            Ptr<PtrVec> fxp = (*fx).params;
            Long fxnp = 0;
            if (fxp != cast<Ptr<PtrVec>>(null)) { fxnp = (*fxp).count; }
            ll_emit_str(ctx, cast<Ptr<Byte>>("declare i64 @"));
            ll_emit_str(ctx, (*fx).name);
            ll_emit_str(ctx, cast<Ptr<Byte>>("("));
            Long fxpi = 0;
            while (fxpi < fxnp) {
                if (fxpi != 0) { ll_emit_str(ctx, cast<Ptr<Byte>>(", ")); }
                ll_emit_str(ctx, cast<Ptr<Byte>>("i64"));
                fxpi = fxpi + 1;
            }
            ll_emit_str(ctx, cast<Ptr<Byte>>(")\n"));
        }
        fxi = fxi + 1;
    }
    ll_emit_nl(ctx);

    // Emit functions
    Long fi = 0;
    while (fi < pg_nf) {
        Ptr<FuncDecl> fd = cast<Ptr<FuncDecl>>(ptrvec_get(pg_funcs, fi));
        if ((*fd).is_extern == 0) {
            gen_ll_func(fd, ctx);
        }
        fi = fi + 1;
    }

    // Emit string constant globals
    Ptr<PtrVec> sl = (*ctx).strlits;
    Ptr<PtrVec> ck = (*ctx).cooked;
    Boolean has_consts = false;
    if ((*sl).count > 0) { has_consts = true; }
    if ((*ck).count > 0) { has_consts = true; }
    if (has_consts) {
        ll_emit_str(ctx, cast<Ptr<Byte>>("; --- string constants ---\n"));
        Long si2 = 0;
        while (si2 < (*sl).count) {
            Ptr<StrLit> sv = cast<Ptr<StrLit>>(ptrvec_get(sl, si2));
            ll_emit_strlit_global(ctx, sv);
            si2 = si2 + 1;
        }
        Long ci2 = 0;
        while (ci2 < (*ck).count) {
            Ptr<CookedStr> csv = cast<Ptr<CookedStr>>(ptrvec_get(ck, ci2));
            ll_emit_cooked_global(ctx, csv);
            ci2 = ci2 + 1;
        }
    }
    return 0;
}

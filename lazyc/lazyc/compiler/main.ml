// lazyc/compiler/main.ml
//
// Entry point for the bootstrap compiler.
// Default output: LLVM IR (.ll), compiled with clang.
// Legacy flag: --asm emits NASM assembly (.asm) for reference/comparison.

Long usage() {
    println("usage: lazyc [--ll | --asm] <source.ml>");
    println("");
    println("  (default) writes <source.ml.ll>   (LLVM IR, link with clang)");
    println("  --ll      same as default");
    println("  --asm     writes <source.ml.asm>   (NASM x86-64, legacy)");
    return 1;
}

Long main() {
    if (argc() < 2) {
        return usage();
    }

    Boolean emit_ll  = true;    // default: LLVM IR
    Boolean emit_asm = false;   // legacy: NASM
    Ptr<Byte> path   = cast<Ptr<Byte>>(null);

    Long i = 1;
    while (i < argc()) {
        Ptr<Byte> arg = argv(i);
        if (ml_streq(arg, cast<Ptr<Byte>>("--ll"))) {
            emit_ll  = true;
            emit_asm = false;
        } else {
            if (ml_streq(arg, cast<Ptr<Byte>>("--asm"))) {
                emit_asm = true;
                emit_ll  = false;
            } else {
                path = arg;
            }
        }
        i = i + 1;
    }

    if (path == null) {
        return usage();
    }

    Ptr<Byte> source = readf(cast<String>(path));
    if (source == null) {
        println("error: could not read '%s'", cast<String>(path));
        return 1;
    }
    Long src_len = ml_strlen(source);
    println("read %l bytes from %s", src_len, cast<String>(path));

    // ---- Pipeline ----
    Ptr<TokenList> tokens = lex_tokenize(source);
    Long ntokens = tokenlist_count(tokens);
    println("  lex:       %l tokens", ntokens);

    Ptr<Program> ast = parse_program(tokens);
    Long nfuncs = (*(*ast).funcs).count;
    println("  parse:     %l functions", nfuncs);

    Long check_ok = typecheck_program(ast);
    if (check_ok == 0) {
        println("error: typecheck failed");
        free(source);
        return 1;
    }
    println("  typecheck: ok");

    Buf out;
    buf_init(&out);

    if (emit_ll) {
        codegen_program_llvm(ast, &out);
        println("  codegen:   %l bytes of LLVM IR", out.len);

        Buf out_path;
        buf_init(&out_path);
        buf_push_str(&out_path, path);
        buf_push_str(&out_path, cast<Ptr<Byte>>(".ll"));

        Boolean ok = writef(cast<String>(out_path.data), out.data);
        if (!ok) {
            println("error: could not write '%s'", cast<String>(out_path.data));
            buf_free(&out);
            buf_free(&out_path);
            free(source);
            return 1;
        }
        println("wrote %s", cast<String>(out_path.data));
        buf_free(&out);
        buf_free(&out_path);
        free(source);
        return 0;
    }

    // Legacy NASM path
    codegen_program(ast, &out);
    println("  codegen:   %l bytes of asm", out.len);

    Buf out_path2;
    buf_init(&out_path2);
    buf_push_str(&out_path2, path);
    buf_push_str(&out_path2, cast<Ptr<Byte>>(".asm"));

    Boolean ok2 = writef(cast<String>(out_path2.data), out.data);
    if (!ok2) {
        println("error: could not write '%s'", cast<String>(out_path2.data));
        buf_free(&out);
        buf_free(&out_path2);
        free(source);
        return 1;
    }
    println("wrote %s", cast<String>(out_path2.data));

    buf_free(&out);
    buf_free(&out_path2);
    free(source);
    return 0;
}

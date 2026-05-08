#include "parser.h"
#include "desugar.h"
#include "typecheck.h"
#include "codegen_llvm.h"
#include "ast.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static char *read_file(const char *path) {
    FILE *f = fopen(path, "rb");
    if (!f) { perror(path); exit(1); }
    fseek(f, 0, SEEK_END); long n = ftell(f); fseek(f, 0, SEEK_SET);
    char *buf = malloc(n + 1);
    fread(buf, 1, n, f); buf[n] = '\0';
    fclose(f);
    return buf;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "usage: %s [--ast | --ast-raw | --ll] <file.ml>\n", argv[0]);
        return 1;
    }

    int show_ast  = 0;
    int ast_raw   = 0;
    int emit_ll   = 0;   /* --ll: emit .ll only, don't invoke clang */
    const char *path = NULL;

    for (int i = 1; i < argc; i++) {
        if      (strcmp(argv[i], "--ast")     == 0) show_ast = 1;
        else if (strcmp(argv[i], "--ast-raw") == 0) { show_ast = 1; ast_raw = 1; }
        else if (strcmp(argv[i], "--ll")      == 0) emit_ll = 1;
        else path = argv[i];
    }
    if (!path) { fprintf(stderr, "no input file\n"); return 1; }

    char *src = read_file(path);
    Program *prog = parse_program(src);

    if (show_ast && ast_raw) {
        print_program(prog);
        return 0;
    }

    desugar_program(prog);
    typecheck_program(prog);

    if (show_ast) {
        print_program(prog);
        return 0;
    }

    /* Write LLVM IR to <source>.ll */
    char ll_path[512];
    snprintf(ll_path, sizeof(ll_path), "%s.ll", path);

    FILE *o = fopen(ll_path, "w");
    if (!o) { perror(ll_path); return 1; }
    codegen_program_llvm(prog, o);
    fclose(o);

    printf("wrote %s\n", ll_path);

    if (emit_ll) return 0;

    /*
     * Compile + link with clang:
     *   clang -O0 -o <base> <source>.ll build/runtime.o
     *
     * Strip the trailing ".ml" from path to get the output name.
     */
    char out_path[512];
    strncpy(out_path, path, sizeof(out_path) - 1);
    out_path[sizeof(out_path) - 1] = '\0';
    size_t plen = strlen(out_path);
    if (plen > 3 && strcmp(out_path + plen - 3, ".ml") == 0)
        out_path[plen - 3] = '\0';

    char cmd[1024];
    snprintf(cmd, sizeof(cmd),
             "clang -O0 -o %s %s build/runtime.o",
             out_path, ll_path);
    int rc = system(cmd);
    if (rc != 0) {
        fprintf(stderr, "clang failed (exit %d)\n", rc);
        return 1;
    }
    printf("built  %s\n", out_path);
    return 0;
}

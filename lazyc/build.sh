#!/bin/bash
# build.sh — build the lazyc compiler.
# Required: clang (and 'make' already run to build lazyc-ref + runtime.o)

set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
mkdir -p build

CLANG="${CLANG:-clang}"

echo "[1/4] compiling C runtime -> build/runtime.o"
$CLANG -O0 -c runtime/runtime_c.c -o build/runtime.o

echo "[2/4] preparing stage0 IR"
cat lazyc/lib/strs.ml \
    lazyc/lib/buf.ml \
    lazyc/lib/ptrvec.ml \
    lazyc/compiler/types.ml \
    lazyc/compiler/token.ml \
    lazyc/compiler/error.ml \
    lazyc/compiler/lex.ml \
    lazyc/compiler/ast.ml \
    lazyc/compiler/stmt.ml \
    lazyc/compiler/parse.ml \
    lazyc/compiler/parse_struct.ml \
    lazyc/compiler/parse_stmt.ml \
    lazyc/compiler/ast_print.ml \
    lazyc/compiler/ast_print_stmt.ml \
    lazyc/compiler/typecheck.ml \
    lazyc/compiler/codegen.ml \
    lazyc/compiler/codegen_llvm.ml \
    lazyc/compiler/main.ml > build/lazyc.combined.ml

if [ -x ./lazyc-ref ]; then
    echo "  using lazyc-ref to generate stage0 IR"
    ./lazyc-ref --ll build/lazyc.combined.ml
    cp build/lazyc.combined.ml.ll build/lazyc-stage0.ll
else
    echo "  using prebuilt IR"
    cp lazyc/prebuilt/lazyc.combined.ll build/lazyc-stage0.ll
fi

echo "[3/4] building stage0 binary"
$CLANG -O0 -o build/lazyc-stage0 build/lazyc-stage0.ll build/runtime.o

echo "[4/4] stage0 compiling itself -> build/lazyc-stage1.ll"
build/lazyc-stage0 --ll build/lazyc.combined.ml
mv build/lazyc.combined.ml.ll build/lazyc-stage1.ll

echo "     linking -> build/lazyc"
$CLANG -O0 -o build/lazyc build/lazyc-stage1.ll build/runtime.o

echo
echo "done. canonical binary: build/lazyc"
echo "size: $(wc -c < build/lazyc) bytes"

#!/bin/bash
# build-lazyc-llvm.sh — rebuild the bootstrap compiler binary from source.
#
# Requires: clang, build/runtime.o (run make from repo root first)

set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LAZYC_DIR="$ROOT/lazyc"
COMPILER="$ROOT/lazyc-ref"
RUNTIME_O="$ROOT/build/runtime.o"
OUT="$LAZYC_DIR/lazyc-llvm"

if [ ! -x "$COMPILER" ]; then
    echo "C reference compiler not built: $COMPILER"
    echo "  run 'make' from the repo root first."
    exit 1
fi
if [ ! -f "$RUNTIME_O" ]; then
    echo "runtime not built: $RUNTIME_O"
    echo "  run 'make' first."
    exit 1
fi

CLANG="${CLANG:-clang}"
CONCAT="/tmp/lazyc.combined.ml"
LL="/tmp/lazyc.combined.ml.ll"

echo "[1/3] concatenating sources"
cat "$LAZYC_DIR/lib/strs.ml" \
    "$LAZYC_DIR/lib/buf.ml" \
    "$LAZYC_DIR/lib/ptrvec.ml" \
    "$LAZYC_DIR/compiler/types.ml" \
    "$LAZYC_DIR/compiler/token.ml" \
    "$LAZYC_DIR/compiler/error.ml" \
    "$LAZYC_DIR/compiler/lex.ml" \
    "$LAZYC_DIR/compiler/ast.ml" \
    "$LAZYC_DIR/compiler/stmt.ml" \
    "$LAZYC_DIR/compiler/parse.ml" \
    "$LAZYC_DIR/compiler/parse_struct.ml" \
    "$LAZYC_DIR/compiler/parse_stmt.ml" \
    "$LAZYC_DIR/compiler/ast_print.ml" \
    "$LAZYC_DIR/compiler/ast_print_stmt.ml" \
    "$LAZYC_DIR/compiler/typecheck.ml" \
    "$LAZYC_DIR/compiler/codegen.ml" \
    "$LAZYC_DIR/compiler/codegen_llvm.ml" \
    "$LAZYC_DIR/compiler/main.ml" > "$CONCAT"

echo "[2/3] compiling with lazyc-ref -> $LL"
"$COMPILER" --ll "$CONCAT"

echo "[3/3] linking with clang -> $OUT"
$CLANG -O0 -o "$OUT" "$LL" "$RUNTIME_O"

echo
echo "built $OUT"

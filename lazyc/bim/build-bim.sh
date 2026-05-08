#!/bin/bash
# bim/build-bim.sh — build the bim editor.
#
# Requires: clang, and a built lazyc compiler at ../build/lazyc
# (run ../build.sh from the repo root first).
#
# Output: bim/bim — the editor binary.

set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LAZYC="$ROOT/build/lazyc"
RUNTIME_O="$ROOT/build/runtime.o"
BIM_DIR="$ROOT/bim"
OUT="$BIM_DIR/bim"

if [ ! -x "$LAZYC" ]; then
    echo "lazyc not built: $LAZYC"
    echo "  run '../build.sh' from the repo root first."
    exit 1
fi
if [ ! -f "$RUNTIME_O" ]; then
    echo "runtime not built: $RUNTIME_O"
    echo "  run '../build.sh' from the repo root first."
    exit 1
fi

CLANG="${CLANG:-clang}"

echo "[1/2] compiling bim.ml -> bim.ml.ll"
"$LAZYC" --ll "$BIM_DIR/bim.ml"

echo "[2/2] linking -> bim"
$CLANG -O0 -o "$OUT" "$BIM_DIR/bim.ml.ll" "$RUNTIME_O"

echo
echo "built $OUT"
echo "  try: $OUT some-file.txt"

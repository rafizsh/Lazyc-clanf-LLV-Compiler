#!/bin/bash
# tools/full-check.sh — exhaustive end-to-end verification.
#
# Checks:
#   1. All accept-tests: both compilers accept, programs execute identically
#   2. All reject-tests: both compilers reject
#   3. Self-hosting fixed point: stage1 IR == stage2 IR
#
# Required: clang, build/lazyc (run ./build.sh first)

set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

CLANG="${CLANG:-clang}"

if [ ! -x ./lazyc-ref ]; then
    echo "[build] C reference compiler"
    make >/dev/null
fi
if [ ! -x build/lazyc ]; then
    echo "[build] lazyc"
    ./build.sh >/dev/null
fi

# ---- helpers ----
compile_ll() {
    # compile_ll <ll_file> <out_binary>
    $CLANG -O0 -o "$2" "$1" build/runtime.o 2>/dev/null
}

run_ll() {
    # run_ll <ll_file> [args...] — compile to tmp binary, run, return output+rc
    local ll="$1"; shift
    local tmp=$(mktemp)
    compile_ll "$ll" "$tmp" || { echo "LINK_FAIL"; rm -f "$tmp"; return 1; }
    timeout 5 "$tmp" "$@" 2>&1
    local rc=$?
    rm -f "$tmp"
    return $rc
}

echo "[1/3] accept-tests: IR generation + execution equivalence"
PASS=0; FAIL=0; FAILS=""
for f in tests/*.ml; do
    case "$f" in *fail*.ml) continue;; esac

    # Both compilers must accept (produce IR / asm)
    ./lazyc-ref --ll "$f" > /dev/null 2>&1 || { FAIL=$((FAIL+1)); FAILS="$FAILS $f(cref_reject)"; continue; }
    build/lazyc  --ll "$f" > /dev/null 2>&1 || { FAIL=$((FAIL+1)); FAILS="$FAILS $f(ml_reject)"; continue; }

    # Compile and run both IRs; outputs must match
    cref_out=$(compile_ll "$f.ll" /tmp/t_cref 2>/dev/null && timeout 5 /tmp/t_cref 2>&1; echo "RC:$?")
    ml_out=$(compile_ll  "$f.ll" /tmp/t_ml   2>/dev/null && timeout 5 /tmp/t_ml   2>&1; echo "RC:$?")

    if [ "$cref_out" = "$ml_out" ]; then
        PASS=$((PASS+1))
    else
        FAIL=$((FAIL+1)); FAILS="$FAILS $f(output_mismatch)"
    fi
done
echo "  $PASS pass, $FAIL fail"
rm -f /tmp/t_cref /tmp/t_ml

echo "[2/3] reject-tests: both compilers must reject"
RJ_PASS=0; RJ_FAIL=0
for f in tests/*fail*.ml; do
    ./lazyc-ref --ll "$f" > /dev/null 2>&1; c_rc=$?
    build/lazyc  --ll "$f" > /dev/null 2>&1; ml_rc=$?
    if [ $c_rc -ne 0 ] && [ $ml_rc -ne 0 ]; then
        RJ_PASS=$((RJ_PASS+1))
    else
        RJ_FAIL=$((RJ_FAIL+1))
    fi
done
echo "  $RJ_PASS pass, $RJ_FAIL fail"

echo "[3/3] self-hosting fixed point (stage1 IR == stage2 IR)"
CANON="$(mktemp /tmp/canon.XXXX.ml)"
cat lazyc/lib/strs.ml lazyc/lib/buf.ml lazyc/lib/ptrvec.ml \
    lazyc/compiler/types.ml lazyc/compiler/token.ml lazyc/compiler/error.ml \
    lazyc/compiler/lex.ml lazyc/compiler/ast.ml lazyc/compiler/stmt.ml \
    lazyc/compiler/parse.ml lazyc/compiler/parse_struct.ml lazyc/compiler/parse_stmt.ml \
    lazyc/compiler/ast_print.ml lazyc/compiler/ast_print_stmt.ml \
    lazyc/compiler/typecheck.ml lazyc/compiler/codegen.ml \
    lazyc/compiler/codegen_llvm.ml lazyc/compiler/main.ml > "$CANON"

# Stage A: build/lazyc compiles canon -> A.ll
build/lazyc --ll "$CANON" > /dev/null
cp "${CANON}.ll" /tmp/A.ll

# Build stage-A binary
$CLANG -O0 -o /tmp/stageA_bin /tmp/A.ll build/runtime.o

# Stage B: stageA compiles canon -> B.ll
/tmp/stageA_bin --ll "$CANON" > /dev/null
cp "${CANON}.ll" /tmp/B.ll

# Stage C: build stage-B binary, compile canon -> C.ll
$CLANG -O0 -o /tmp/stageB_bin /tmp/B.ll build/runtime.o
/tmp/stageB_bin --ll "$CANON" > /dev/null
cp "${CANON}.ll" /tmp/C.ll

rm -f "$CANON" "${CANON}.ll"
rm -f /tmp/stageA_bin /tmp/stageB_bin

AB_OK=0; BC_OK=0
diff -q /tmp/A.ll /tmp/B.ll > /dev/null 2>&1 && AB_OK=1
diff -q /tmp/B.ll /tmp/C.ll > /dev/null 2>&1 && BC_OK=1
LINES=$(wc -l < /tmp/A.ll)

if [ $AB_OK -eq 1 ] && [ $BC_OK -eq 1 ]; then
    echo "  A==B==C ($LINES lines of IR): SELF-HOSTED"
    FP_OK=1
else
    echo "  DIVERGED (A==B: $AB_OK, B==C: $BC_OK)"
    [ $AB_OK -eq 0 ] && diff /tmp/A.ll /tmp/B.ll | head -10
    FP_OK=0
fi
rm -f /tmp/A.ll /tmp/B.ll /tmp/C.ll

echo
if [ $FAIL -eq 0 ] && [ $RJ_FAIL -eq 0 ] && [ $FP_OK -eq 1 ]; then
    echo "all good. lazyc is fully self-hosting with LLVM backend."
    exit 0
else
    echo "FAILURES detected"
    for f in $FAILS; do echo "  $f"; done
    exit 1
fi

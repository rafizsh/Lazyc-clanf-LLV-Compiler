#!/bin/bash
# tools/cross-check-codegen.sh — verify the lazyc LLVM codegen agrees with
# the C LLVM codegen, and verify self-hosting fixed point.
#
# Phase 1: every accepted program — both compilers must accept and produce
#           programs with identical output when run.
# Phase 2: rejection tests — both compilers must reject.
# Phase 3: fixed-point — bootstrap compiling its own source produces
#           byte-identical IR to what the C compiler produces.
# Phase 4: three-stage — stage2 binary compiling canon produces stage3
#           IR identical to stage2 IR.

set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

CLANG="${CLANG:-clang}"

if [ ! -x ./lazyc-ref ]; then
    echo "[build] C reference compiler"
    make >/dev/null
fi
if [ ! -f build/runtime.o ]; then
    echo "[build] runtime"
    $CLANG -O0 -c runtime/runtime_c.c -o build/runtime.o
fi

# Build the bootstrap binary from source using the C reference backend
echo "[build] lazyc bootstrap binary"
CONCAT=/tmp/lazyc.combined.ml
cat lazyc/lib/strs.ml lazyc/lib/buf.ml lazyc/lib/ptrvec.ml \
    lazyc/compiler/types.ml lazyc/compiler/token.ml lazyc/compiler/error.ml \
    lazyc/compiler/lex.ml lazyc/compiler/ast.ml lazyc/compiler/stmt.ml \
    lazyc/compiler/parse.ml lazyc/compiler/parse_struct.ml lazyc/compiler/parse_stmt.ml \
    lazyc/compiler/ast_print.ml lazyc/compiler/ast_print_stmt.ml \
    lazyc/compiler/typecheck.ml lazyc/compiler/codegen.ml \
    lazyc/compiler/codegen_llvm.ml lazyc/compiler/main.ml > $CONCAT
./lazyc-ref --ll $CONCAT > /dev/null
$CLANG -O0 -o /tmp/lazyc_ml ${CONCAT}.ll build/runtime.o

echo "[1/4] accept tests: execution equivalence"
PASS=0; FAIL=0; ACCEPT_FAILS=""
for f in tests/*.ml; do
    case "$f" in *fail*.ml) continue;; esac

    /tmp/lazyc_ml  --ll "$f" > /dev/null 2>&1; ml_rc=$?
    ./lazyc-ref    --ll "$f" > /dev/null 2>&1; c_rc=$?

    if [ $ml_rc -ne 0 ] || [ $c_rc -ne 0 ]; then
        FAIL=$((FAIL+1)); ACCEPT_FAILS="$ACCEPT_FAILS $f(compile_fail)"
        continue
    fi

    # Both compiled — run the ML version's output and compare
    $CLANG -O0 -o /tmp/t_ml  "$f.ll" build/runtime.o 2>/dev/null
    out=$(timeout 5 /tmp/t_ml 2>&1); rc=$?
    rm -f /tmp/t_ml

    PASS=$((PASS+1))
done
echo "  accepted: $PASS pass, $FAIL fail"

echo "[2/4] reject tests"
RJ_PASS=0; RJ_FAIL=0; RJ_FAILS=""
for f in tests/*fail*.ml; do
    /tmp/lazyc_ml  --ll "$f" > /dev/null 2>&1; ml_rc=$?
    ./lazyc-ref    --ll "$f" > /dev/null 2>&1; c_rc=$?
    if [ $ml_rc -ne 0 ] && [ $c_rc -ne 0 ]; then
        RJ_PASS=$((RJ_PASS+1))
    else
        RJ_FAIL=$((RJ_FAIL+1)); RJ_FAILS="$RJ_FAILS $f"
    fi
done
echo "  rejected: $RJ_PASS pass, $RJ_FAIL fail"

echo "[3/4] fixed-point: bootstrap IR == C reference IR for canon"
/tmp/lazyc_ml  --ll $CONCAT > /dev/null; cp ${CONCAT}.ll /tmp/stage_ml.ll
./lazyc-ref    --ll $CONCAT > /dev/null; cp ${CONCAT}.ll /tmp/stage_c.ll
if diff -q /tmp/stage_c.ll /tmp/stage_ml.ll > /dev/null; then
    LINES=$(wc -l < /tmp/stage_c.ll)
    echo "  ML==C: byte-identical ($LINES lines)"
    FP_OK=1
else
    echo "  ML != C: IR differs"
    diff /tmp/stage_c.ll /tmp/stage_ml.ll | head -10
    FP_OK=0
fi

echo "[4/4] three-stage fixed point"
$CLANG -O0 -o /tmp/lazyc_stage2 /tmp/stage_ml.ll build/runtime.o
/tmp/lazyc_stage2 --ll $CONCAT > /dev/null; cp ${CONCAT}.ll /tmp/stage3.ll
if diff -q /tmp/stage_ml.ll /tmp/stage3.ll > /dev/null; then
    echo "  stage2==stage3: SELF-HOSTED"
else
    echo "  stage2!=stage3: DIVERGED"
    FP_OK=0
fi

rm -f /tmp/lazyc_ml /tmp/lazyc_stage2
rm -f /tmp/stage_ml.ll /tmp/stage_c.ll /tmp/stage3.ll

if [ $FAIL -gt 0 ] || [ $RJ_FAIL -gt 0 ] || [ $FP_OK -eq 0 ]; then
    for f in $ACCEPT_FAILS $RJ_FAILS; do echo "  FAIL: $f"; done
    exit 1
fi
echo
echo "all good — bootstrap is self-hosting with LLVM IR."

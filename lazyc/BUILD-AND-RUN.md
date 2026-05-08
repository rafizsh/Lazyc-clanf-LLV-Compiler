# Build and Run

## Prerequisites

- `clang` (any recent version, 14+)
- `gcc` (only needed to build the C reference compiler for development)

No NASM or `ld` required.

## Quick start

```sh
make                        # builds lazyc-ref (C reference compiler) + runtime
./build.sh                  # builds build/lazyc from prebuilt IR
build/lazyc your.ml         # compiles your.ml -> your.ml.ll
clang -O0 -o your build/lazyc your.ml.ll build/runtime.o
./your
```

Or using the reference compiler directly:

```sh
./lazyc-ref --ll tests/text_stats.ml
clang -O0 -o tests/text_stats tests/text_stats.ml.ll build/runtime.o
./tests/text_stats some-file.txt
```

## Pipeline

```
source.ml
  → lazyc (or lazyc-ref)   [parse → typecheck → codegen_llvm → .ll]
  → clang                   [compile + link with runtime.o]
  → ELF binary
```

## Tools required

- `clang`: compile LLVM IR to native ELF. Any version that accepts `-O0`.
- `gcc` (optional): only needed to build `lazyc-ref` (the C reference compiler).

## Build from scratch (no prebuilts)

```sh
make              # builds lazyc-ref + build/runtime.o
./build.sh        # bootstraps build/lazyc from prebuilt IR
```

## Full verification

```sh
tools/full-check.sh
```

Runs: accept-test execution equivalence, reject-test agreement, and
three-stage self-hosting fixed point (A==B==C).

CC     = clang
CFLAGS = -Wall -Wextra -g -std=c11

# Query clang for the host target triple and embed it in the codegen.
TARGET_TRIPLE := $(shell clang -print-target-triple 2>/dev/null || echo "")
ifneq ($(TARGET_TRIPLE),)
    CFLAGS += -DLAZYC_TARGET_TRIPLE='"$(TARGET_TRIPLE)"'
endif

SRC = src/main_llvm.c   \
      src/lexer.c        \
      src/parser.c       \
      src/ast_print.c    \
      src/codegen_llvm.c \
      src/symtab.c       \
      src/typecheck.c    \
      src/desugar.c      \
      src/funcs.c        \
      src/types.c

.PHONY: all run ll clean

all: lazyc-ref build/runtime.o

lazyc-ref: $(SRC)
	$(CC) $(CFLAGS) -o $@ $^

build/runtime.o: runtime/runtime_c.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build:
	mkdir -p build

run: lazyc-ref build/runtime.o
	./lazyc-ref $(PROG).ml

ll: lazyc-ref build/runtime.o
	./lazyc-ref --ll $(PROG).ml

clean:
	rm -f lazyc-ref tests/*.o tests/*.ll tests/*.asm
	rm -rf build
	@find tests -maxdepth 1 -type f ! -name "*.ml" ! -name "*.txt" -exec rm -f {} +

/*
 * runtime/runtime_c.c — C implementation of the lazyc runtime.
 *
 * Replaces runtime/syscall.asm + runtime/runtime.ml for the clang/LLVM
 * backend.  Compiled with:
 *
 *   clang -O0 -c runtime/runtime_c.c -o build/runtime.o
 *
 * All lazyc runtime functions take/return i64 (long long) to match the
 * LLVM IR signatures emitted by codegen_llvm.c.  Pointers are passed as
 * integer (uintptr_t) values; they are cast to real C pointers inside.
 *
 * Implements:
 *   _start equivalent — via main() wrapping (clang links with libc on Linux
 *   unless -nostdlib is used; for a truly bare-metal build swap the argv
 *   capture to use __attribute__((constructor)) / the linker script trick).
 *
 *   lazyc_argc, lazyc_argv
 *   lazyc_alloc, lazyc_free
 *   lazyc_exit
 *   lazyc_write_bytes, lazyc_print_newline, lazyc_print_char,
 *   lazyc_print_string, lazyc_print_int16, lazyc_print_long
 *   lazyc_readf, lazyc_writef
 */

#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <sys/types.h>

/* ------------------------------------------------------------------ */
/* argc / argv state                                                   */
/* ------------------------------------------------------------------ */

static long long  saved_argc = 0;
static char     **saved_argv = NULL;

long long lazyc_argc(void) {
    return saved_argc;
}

/* argv(i) -> Ptr<Byte> as i64 — null (0) if out of range. */
long long lazyc_argv(long long i) {
    if (i < 0 || i >= saved_argc) return 0;
    return (long long)(uintptr_t)saved_argv[(int)i];
}

/* ------------------------------------------------------------------ */
/* Real entry point                                                    */
/* ------------------------------------------------------------------ */

/* We use a constructor so the real C `main` can be called by the
 * CRT normally, but we capture argc/argv first via __libc_start_main
 * interception trick.  Simpler: rename our wrapper as the real main.
 *
 * Strategy: define our own `main` in C that saves argc/argv then calls
 * the lazyc `main` (renamed to lazyc_user_main via a weak alias trick).
 * We achieve this by having the Makefile/build compile this file with
 *   -Dlazyc_user_main=main
 * so the user's `main` gets symbol lazyc_user_main.
 *
 * Actually, the cleanest approach for clang on Linux: have the compiler
 * emit a function named `lazyc_main` for the user's `main`, and define
 * the real `main` here.  We do that via the --entry-rename flag or by
 * having the user rename in codegen.  Instead, we simply use a linker
 * --defsym trick in the Makefile.
 *
 * SIMPLEST: rename the user's `main` to `lazyc_user_main` during IR
 * generation (in codegen_llvm.c), then define the real `main` here.
 */

extern long long lazyc_user_main(void);   /* renamed by codegen */

int main(int argc, char **argv) {
    saved_argc = (long long)argc;
    saved_argv = argv;
    long long ret = lazyc_user_main();
    return (int)ret;
}

/* ------------------------------------------------------------------ */
/* Output helpers                                                      */
/* ------------------------------------------------------------------ */

/* Write exactly n bytes from buf (as pointer-integer) to stdout. */
void lazyc_write_bytes(long long buf_as_int, long long n) {
    const char *buf = (const char *)(uintptr_t)buf_as_int;
    ssize_t total = 0;
    while (total < (ssize_t)n) {
        ssize_t rc = write(STDOUT_FILENO, buf + total, (size_t)(n - total));
        if (rc <= 0) return;
        total += rc;
    }
}

void lazyc_print_newline(void) {
    char c = '\n';
    write(STDOUT_FILENO, &c, 1);
}

void lazyc_print_char(long long c) {
    char ch = (char)(unsigned char)c;
    write(STDOUT_FILENO, &ch, 1);
}

/* Print a NUL-terminated string (pointer as i64). */
void lazyc_print_string(long long ptr) {
    const char *s = (const char *)(uintptr_t)ptr;
    if (!s) return;
    size_t len = strlen(s);
    write(STDOUT_FILENO, s, len);
}

/* Print a signed 16-bit integer (passed as sign-extended i64). */
void lazyc_print_int16(long long v) {
    short sv = (short)v;
    /* Convert to decimal. */
    char buf[8];
    int neg = (sv < 0);
    unsigned short uv = neg ? (unsigned short)(-(int)sv) : (unsigned short)sv;
    int i = 0;
    if (uv == 0) { buf[i++] = '0'; }
    else { while (uv) { buf[i++] = '0' + uv % 10; uv /= 10; } }
    if (neg) buf[i++] = '-';
    /* Reverse */
    for (int a = 0, b = i-1; a < b; a++, b--) {
        char t = buf[a]; buf[a] = buf[b]; buf[b] = t;
    }
    write(STDOUT_FILENO, buf, i);
}

/* Print a signed 64-bit integer. */
void lazyc_print_long(long long v) {
    char buf[24];
    int neg = (v < 0);
    unsigned long long uv;
    if (v == (long long)0x8000000000000000ULL)
        uv = (unsigned long long)0x8000000000000000ULL;
    else
        uv = neg ? (unsigned long long)(-v) : (unsigned long long)v;
    int i = 0;
    if (uv == 0) { buf[i++] = '0'; }
    else { while (uv) { buf[i++] = '0' + (int)(uv % 10); uv /= 10; } }
    if (neg) buf[i++] = '-';
    for (int a = 0, b = i-1; a < b; a++, b--) {
        char t = buf[a]; buf[a] = buf[b]; buf[b] = t;
    }
    write(STDOUT_FILENO, buf, i);
}

/* ------------------------------------------------------------------ */
/* Heap                                                                */
/* ------------------------------------------------------------------ */

/*




 */
long long lazyc_alloc(long long n) {
    /* Use malloc for performance — mmap per-allocation is too slow on macOS.
     * Store the size in the 8-byte header so lazyc_free can call free(). */
    long long total = n + 8;
    void *region = malloc((size_t)total);
    if (!region) return 0;
    *(long long *)region = total;
    return (long long)(uintptr_t)((char *)region + 8);
}

long long lazyc_free(long long p) {
    if (!p) return 0;
    void *region = (void *)(uintptr_t)((char *)(uintptr_t)p - 8);
    free(region);
    return 0;
}

/* ------------------------------------------------------------------ */
/* Process control                                                     */
/* ------------------------------------------------------------------ */

long long lazyc_exit(long long code) {
    _exit((int)code);
    return 0; /* unreachable */
}

/* ------------------------------------------------------------------ */
/* File I/O                                                            */
/* ------------------------------------------------------------------ */

/*
 * lazyc_readf(path_ptr) -> Ptr<Byte>
 *   Reads an entire file into a freshly mmap'd buffer (NUL-terminated).
 *   Returns pointer-as-i64, or 0 on error.
 */
long long lazyc_readf(long long path_ptr) {
    const char *path = (const char *)(uintptr_t)path_ptr;
    int fd = open(path, O_RDONLY);
    if (fd < 0) return 0;

    struct stat st;
    if (fstat(fd, &st) < 0) { close(fd); return 0; }
    long long sz = (long long)st.st_size;

    /* Allocate via lazyc_alloc so lazyc_free works on the result. */
    long long buf_ptr = lazyc_alloc(sz + 1);
    if (!buf_ptr) { close(fd); return 0; }

    char *buf = (char *)(uintptr_t)buf_ptr;
    ssize_t total = 0;
    while (total < (ssize_t)sz) {
        ssize_t rc = read(fd, buf + total, (size_t)(sz - total));
        if (rc <= 0) break;
        total += rc;
    }
    buf[sz] = '\0';
    close(fd);
    return buf_ptr;
}

/*
 * lazyc_writef(path_ptr, contents_ptr) -> Long (0 on success, -1 on error)
 *   Writes NUL-terminated string to the given file (truncate/create).
 */
long long lazyc_writef(long long path_ptr, long long contents_ptr) {
    const char *path     = (const char *)(uintptr_t)path_ptr;
    const char *contents = (const char *)(uintptr_t)contents_ptr;
    if (!path || !contents) return 0;

    int fd = open(path, O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (fd < 0) return 0;

    size_t len = strlen(contents);
    ssize_t total = 0;
    while ((size_t)total < len) {
        ssize_t rc = write(fd, contents + total, len - (size_t)total);
        if (rc <= 0) { close(fd); return 0; }
        total += rc;
    }
    close(fd);
    return 1;  /* success = true (Boolean) */
}

; lazyc LLVM IR — auto-generated
target triple = "x86_64-pc-linux-gnu"

declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1)

declare void @lazyc_write_bytes(i64, i64)
declare void @lazyc_print_newline()
declare void @lazyc_print_char(i64)
declare void @lazyc_print_int16(i64)
declare void @lazyc_print_long(i64)
declare void @lazyc_print_string(i64)
declare i64 @lazyc_alloc(i64)
declare i64 @lazyc_free(i64)
declare i64 @lazyc_exit(i64)
declare i64 @lazyc_readf(i64)
declare i64 @lazyc_writef(i64, i64)
declare i64 @lazyc_argc()
declare i64 @lazyc_argv(i64)

define i64 @lazyc_user_main() {
entry:
  %t0 = add i64 0, 5
  %t1 = add i64 0, 0
  %t3 = icmp eq i64 %t1, 0
  %t2 = zext i1 %t3 to i64
  %t5 = trunc i64 %t2 to i8
  %t4 = zext i8 %t5 to i64
  %t6 = add i64 %t0, %t4
  ret i64 %t6
L0:
  ret i64 0
}


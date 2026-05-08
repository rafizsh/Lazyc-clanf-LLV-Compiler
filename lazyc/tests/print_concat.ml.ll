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
  %t0 = add i64 0, 1
  call void @lazyc_print_long(i64 %t0)
  %t1 = add i64 0, 2
  call void @lazyc_print_long(i64 %t1)
  %t2 = add i64 0, 3
  call void @lazyc_print_long(i64 %t2)
  %t3 = add i64 0, 4
  call void @lazyc_print_long(i64 %t3)
  %t4 = add i64 0, 5
  call void @lazyc_print_long(i64 %t4)
  %t5 = add i64 0, 0
  ret i64 %t5
L0:
  ret i64 0
}


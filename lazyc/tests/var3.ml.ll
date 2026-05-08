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
  %lv_x_0 = alloca [8 x i8], align 8
  %t0 = add i64 0, 5
  store i64 %t0, i64* %lv_x_0
  %t1 = load i64, i64* %lv_x_0
  %t2 = add i64 0, 100
  %t3 = add i64 %t1, %t2
  store i64 %t3, i64* %lv_x_0
  %t4 = load i64, i64* %lv_x_0
  %t5 = add i64 0, 2
  %t6 = mul i64 %t4, %t5
  store i64 %t6, i64* %lv_x_0
  %t7 = load i64, i64* %lv_x_0
  ret i64 %t7
L0:
  ret i64 0
}


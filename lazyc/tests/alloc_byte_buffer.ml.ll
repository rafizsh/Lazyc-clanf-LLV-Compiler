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
  %lv_buf_0 = alloca [8 x i8], align 8
  %lv_p_1 = alloca [8 x i8], align 8
  %lv_val_2 = alloca [8 x i8], align 8
  %t0 = add i64 0, 16
  %t1 = call i64 @lazyc_alloc(i64 %t0)
  store i64 %t1, i64* %lv_buf_0
  %t2 = load i64, i64* %lv_buf_0
  store i64 %t2, i64* %lv_p_1
  %t3 = load i64, i64* %lv_p_1
  %t4 = add i64 0, 45
  %t5 = inttoptr i64 %t3 to i64*
  store i64 %t4, i64* %t5
  %t6 = load i64, i64* %lv_p_1
  %t7 = inttoptr i64 %t6 to i64*
  %t8 = load i64, i64* %t7
  store i64 %t8, i64* %lv_val_2
  %t9 = load i64, i64* %lv_buf_0
  %t10 = call i64 @lazyc_free(i64 %t9)
  %t11 = load i64, i64* %lv_val_2
  ret i64 %t11
L0:
  ret i64 0
}


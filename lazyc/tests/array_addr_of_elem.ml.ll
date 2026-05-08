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
  %lv_buf_0 = alloca [40 x i8], align 8
  %lv_p0_1 = alloca [8 x i8], align 8
  %lv_p1_2 = alloca [8 x i8], align 8
  %lv_diff_3 = alloca [8 x i8], align 8
  %t0 = bitcast [40 x i8]* %lv_buf_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 40, i1 false)
  %t1 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t2 = add i64 0, 0
  %t3 = mul i64 %t2, 8
  %t4 = add i64 %t1, %t3
  %t5 = add i64 0, 0
  %t6 = inttoptr i64 %t4 to i64*
  store i64 %t5, i64* %t6
  %t7 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t8 = add i64 0, 1
  %t9 = mul i64 %t8, 8
  %t10 = add i64 %t7, %t9
  %t11 = add i64 0, 0
  %t12 = inttoptr i64 %t10 to i64*
  store i64 %t11, i64* %t12
  %t13 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t14 = add i64 0, 0
  %t15 = mul i64 %t14, 8
  %t16 = add i64 %t13, %t15
  store i64 %t16, i64* %lv_p0_1
  %t17 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t18 = add i64 0, 1
  %t19 = mul i64 %t18, 8
  %t20 = add i64 %t17, %t19
  store i64 %t20, i64* %lv_p1_2
  %t21 = load i64, i64* %lv_p1_2
  %t22 = load i64, i64* %lv_p0_1
  %t23 = sub i64 %t21, %t22
  %t24 = sdiv i64 %t23, 8
  store i64 %t24, i64* %lv_diff_3
  %t25 = load i64, i64* %lv_diff_3
  ret i64 %t25
L0:
  ret i64 0
}


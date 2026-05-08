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
  %lv_raw_0 = alloca [8 x i8], align 8
  %lv_p_1 = alloca [8 x i8], align 8
  %lv_first_2 = alloca [1 x i8], align 8
  %t0 = add i64 0, 8
  %t1 = call i64 @lazyc_alloc(i64 %t0)
  store i64 %t1, i64* %lv_raw_0
  %t2 = load i64, i64* %lv_raw_0
  store i64 %t2, i64* %lv_p_1
  %t3 = load i64, i64* %lv_p_1
  %t4 = add i64 0, 5
  %t6 = trunc i64 %t4 to i8
  %t5 = zext i8 %t6 to i64
  %t7 = inttoptr i64 %t3 to i8*
  %t8 = trunc i64 %t5 to i8
  store i8 %t8, i8* %t7
  %t9 = load i64, i64* %lv_p_1
  %t10 = add i64 0, 1
  %t11 = add i64 %t9, %t10
  store i64 %t11, i64* %lv_p_1
  %t12 = load i64, i64* %lv_p_1
  %t13 = add i64 0, 99
  %t15 = trunc i64 %t13 to i8
  %t14 = zext i8 %t15 to i64
  %t16 = inttoptr i64 %t12 to i8*
  %t17 = trunc i64 %t14 to i8
  store i8 %t17, i8* %t16
  %t18 = load i64, i64* %lv_raw_0
  %t19 = inttoptr i64 %t18 to i8*
  %t20 = load i8, i8* %t19
  %t21 = zext i8 %t20 to i64
  %t22 = trunc i64 %t21 to i8
  store i8 %t22, i8* %lv_first_2
  %t23 = load i64, i64* %lv_raw_0
  %t24 = call i64 @lazyc_free(i64 %t23)
  %t26 = load i8, i8* %lv_first_2
  %t25 = zext i8 %t26 to i64
  %t28 = trunc i64 %t25 to i8
  %t27 = zext i8 %t28 to i64
  ret i64 %t27
L0:
  ret i64 0
}


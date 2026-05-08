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
  %lv_total_2 = alloca [8 x i8], align 8
  %t0 = add i64 0, 40
  %t1 = call i64 @lazyc_alloc(i64 %t0)
  store i64 %t1, i64* %lv_raw_0
  %t2 = load i64, i64* %lv_raw_0
  store i64 %t2, i64* %lv_p_1
  %t3 = load i64, i64* %lv_p_1
  %t4 = add i64 0, 0
  %t5 = mul i64 %t4, 8
  %t6 = add i64 %t3, %t5
  %t7 = add i64 0, 1
  %t8 = inttoptr i64 %t6 to i64*
  store i64 %t7, i64* %t8
  %t9 = load i64, i64* %lv_p_1
  %t10 = add i64 0, 1
  %t11 = mul i64 %t10, 8
  %t12 = add i64 %t9, %t11
  %t13 = add i64 0, 10
  %t14 = inttoptr i64 %t12 to i64*
  store i64 %t13, i64* %t14
  %t15 = load i64, i64* %lv_p_1
  %t16 = add i64 0, 2
  %t17 = mul i64 %t16, 8
  %t18 = add i64 %t15, %t17
  %t19 = add i64 0, 100
  %t20 = inttoptr i64 %t18 to i64*
  store i64 %t19, i64* %t20
  %t21 = load i64, i64* %lv_p_1
  %t22 = add i64 0, 0
  %t23 = mul i64 %t22, 8
  %t24 = add i64 %t21, %t23
  %t25 = inttoptr i64 %t24 to i64*
  %t26 = load i64, i64* %t25
  %t27 = load i64, i64* %lv_p_1
  %t28 = add i64 0, 1
  %t29 = mul i64 %t28, 8
  %t30 = add i64 %t27, %t29
  %t31 = inttoptr i64 %t30 to i64*
  %t32 = load i64, i64* %t31
  %t33 = add i64 %t26, %t32
  %t34 = load i64, i64* %lv_p_1
  %t35 = add i64 0, 2
  %t36 = mul i64 %t35, 8
  %t37 = add i64 %t34, %t36
  %t38 = inttoptr i64 %t37 to i64*
  %t39 = load i64, i64* %t38
  %t40 = add i64 %t33, %t39
  store i64 %t40, i64* %lv_total_2
  %t41 = load i64, i64* %lv_raw_0
  %t42 = call i64 @lazyc_free(i64 %t41)
  %t43 = load i64, i64* %lv_total_2
  ret i64 %t43
L0:
  ret i64 0
}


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
  %lv_i_2 = alloca [8 x i8], align 8
  %lv_total_3 = alloca [8 x i8], align 8
  %lv_j_4 = alloca [8 x i8], align 8
  %t0 = add i64 0, 16
  %t1 = call i64 @lazyc_alloc(i64 %t0)
  store i64 %t1, i64* %lv_buf_0
  %t2 = load i64, i64* %lv_buf_0
  store i64 %t2, i64* %lv_p_1
  %t3 = add i64 0, 0
  store i64 %t3, i64* %lv_i_2
  br label %L0
L0:
  %t4 = load i64, i64* %lv_i_2
  %t5 = add i64 0, 10
  %t7 = icmp slt i64 %t4, %t5
  %t6 = zext i1 %t7 to i64
  %t8 = icmp ne i64 %t6, 0
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load i64, i64* %lv_p_1
  %t10 = load i64, i64* %lv_i_2
  %t12 = trunc i64 %t10 to i8
  %t11 = zext i8 %t12 to i64
  %t13 = inttoptr i64 %t9 to i8*
  %t14 = trunc i64 %t11 to i8
  store i8 %t14, i8* %t13
  %t15 = load i64, i64* %lv_p_1
  %t16 = add i64 0, 1
  %t17 = add i64 %t15, %t16
  store i64 %t17, i64* %lv_p_1
  %t18 = load i64, i64* %lv_i_2
  %t19 = add i64 0, 1
  %t20 = add i64 %t18, %t19
  store i64 %t20, i64* %lv_i_2
  br label %L0
L2:
  %t21 = add i64 0, 0
  store i64 %t21, i64* %lv_total_3
  %t22 = load i64, i64* %lv_buf_0
  store i64 %t22, i64* %lv_p_1
  %t23 = add i64 0, 0
  store i64 %t23, i64* %lv_j_4
  br label %L3
L3:
  %t24 = load i64, i64* %lv_j_4
  %t25 = add i64 0, 10
  %t27 = icmp slt i64 %t24, %t25
  %t26 = zext i1 %t27 to i64
  %t28 = icmp ne i64 %t26, 0
  br i1 %t28, label %L4, label %L5
L4:
  %t29 = load i64, i64* %lv_total_3
  %t30 = load i64, i64* %lv_p_1
  %t31 = inttoptr i64 %t30 to i8*
  %t32 = load i8, i8* %t31
  %t33 = zext i8 %t32 to i64
  %t35 = trunc i64 %t33 to i8
  %t34 = zext i8 %t35 to i64
  %t36 = add i64 %t29, %t34
  store i64 %t36, i64* %lv_total_3
  %t37 = load i64, i64* %lv_p_1
  %t38 = add i64 0, 1
  %t39 = add i64 %t37, %t38
  store i64 %t39, i64* %lv_p_1
  %t40 = load i64, i64* %lv_j_4
  %t41 = add i64 0, 1
  %t42 = add i64 %t40, %t41
  store i64 %t42, i64* %lv_j_4
  br label %L3
L5:
  %t43 = load i64, i64* %lv_buf_0
  %t44 = call i64 @lazyc_free(i64 %t43)
  %t45 = load i64, i64* %lv_total_3
  ret i64 %t45
L6:
  ret i64 0
}


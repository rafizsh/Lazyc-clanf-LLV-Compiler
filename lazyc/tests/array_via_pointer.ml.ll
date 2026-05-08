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

define i64 @sum_first_n(i64 %arg0, i64 %arg1) {
entry:
  %lv_p_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %lv_total_2 = alloca [8 x i8], align 8
  %lv_i_3 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_p_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = bitcast [8 x i8]* %lv_n_1 to i64*
  store i64 %arg1, i64* %t1
  %t2 = add i64 0, 0
  store i64 %t2, i64* %lv_total_2
  %t3 = add i64 0, 0
  store i64 %t3, i64* %lv_i_3
  br label %L0
L0:
  %t4 = load i64, i64* %lv_i_3
  %t5 = load i64, i64* %lv_n_1
  %t7 = icmp slt i64 %t4, %t5
  %t6 = zext i1 %t7 to i64
  %t8 = icmp ne i64 %t6, 0
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load i64, i64* %lv_total_2
  %t10 = load i64, i64* %lv_p_0
  %t11 = load i64, i64* %lv_i_3
  %t12 = mul i64 %t11, 8
  %t13 = add i64 %t10, %t12
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14
  %t16 = add i64 %t9, %t15
  store i64 %t16, i64* %lv_total_2
  %t17 = load i64, i64* %lv_i_3
  %t18 = add i64 0, 1
  %t19 = add i64 %t17, %t18
  store i64 %t19, i64* %lv_i_3
  br label %L0
L2:
  %t20 = load i64, i64* %lv_total_2
  ret i64 %t20
L3:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_arr_0 = alloca [40 x i8], align 8
  %t21 = bitcast [40 x i8]* %lv_arr_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t21, i8 0, i64 40, i1 false)
  %t22 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t23 = add i64 0, 0
  %t24 = mul i64 %t23, 8
  %t25 = add i64 %t22, %t24
  %t26 = add i64 0, 1
  %t27 = inttoptr i64 %t25 to i64*
  store i64 %t26, i64* %t27
  %t28 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t29 = add i64 0, 1
  %t30 = mul i64 %t29, 8
  %t31 = add i64 %t28, %t30
  %t32 = add i64 0, 1
  %t33 = inttoptr i64 %t31 to i64*
  store i64 %t32, i64* %t33
  %t34 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t35 = add i64 0, 2
  %t36 = mul i64 %t35, 8
  %t37 = add i64 %t34, %t36
  %t38 = add i64 0, 1
  %t39 = inttoptr i64 %t37 to i64*
  store i64 %t38, i64* %t39
  %t40 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t41 = add i64 0, 3
  %t42 = mul i64 %t41, 8
  %t43 = add i64 %t40, %t42
  %t44 = add i64 0, 1
  %t45 = inttoptr i64 %t43 to i64*
  store i64 %t44, i64* %t45
  %t46 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t47 = add i64 0, 4
  %t48 = mul i64 %t47, 8
  %t49 = add i64 %t46, %t48
  %t50 = add i64 0, 1
  %t51 = inttoptr i64 %t49 to i64*
  store i64 %t50, i64* %t51
  %t52 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t53 = add i64 0, 0
  %t54 = mul i64 %t53, 8
  %t55 = add i64 %t52, %t54
  %t56 = add i64 0, 5
  %t57 = call i64 @sum_first_n(i64 %t55, i64 %t56)
  ret i64 %t57
L4:
  ret i64 0
}


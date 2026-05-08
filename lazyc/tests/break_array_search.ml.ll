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

define i64 @find(i64 %arg0, i64 %arg1, i64 %arg2) {
entry:
  %lv_arr_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %lv_target_2 = alloca [8 x i8], align 8
  %lv_i_3 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_arr_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = bitcast [8 x i8]* %lv_n_1 to i64*
  store i64 %arg1, i64* %t1
  %t2 = bitcast [8 x i8]* %lv_target_2 to i64*
  store i64 %arg2, i64* %t2
  %t3 = add i64 0, 0
  store i64 %t3, i64* %lv_i_3
  br label %L0
L0:
  %t4 = load i64, i64* %lv_i_3
  %t5 = load i64, i64* %lv_n_1
  %t7 = icmp slt i64 %t4, %t5
  %t6 = zext i1 %t7 to i64
  %t8 = icmp ne i64 %t6, 0
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load i64, i64* %lv_arr_0
  %t10 = load i64, i64* %lv_i_3
  %t11 = mul i64 %t10, 8
  %t12 = add i64 %t9, %t11
  %t13 = inttoptr i64 %t12 to i64*
  %t14 = load i64, i64* %t13
  %t15 = load i64, i64* %lv_target_2
  %t17 = icmp eq i64 %t14, %t15
  %t16 = zext i1 %t17 to i64
  %t18 = icmp ne i64 %t16, 0
  br i1 %t18, label %L4, label %L6
L4:
  %t19 = load i64, i64* %lv_i_3
  ret i64 %t19
L7:
  br label %L6
L6:
  br label %L1
L1:
  %t20 = load i64, i64* %lv_i_3
  %t21 = add i64 0, 1
  %t22 = add i64 %t20, %t21
  store i64 %t22, i64* %lv_i_3
  br label %L0
L3:
  %t23 = add i64 0, -1
  ret i64 %t23
L8:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_arr_0 = alloca [40 x i8], align 8
  %t24 = bitcast [40 x i8]* %lv_arr_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t24, i8 0, i64 40, i1 false)
  %t25 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t26 = add i64 0, 0
  %t27 = mul i64 %t26, 8
  %t28 = add i64 %t25, %t27
  %t29 = add i64 0, 10
  %t30 = inttoptr i64 %t28 to i64*
  store i64 %t29, i64* %t30
  %t31 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t32 = add i64 0, 1
  %t33 = mul i64 %t32, 8
  %t34 = add i64 %t31, %t33
  %t35 = add i64 0, 20
  %t36 = inttoptr i64 %t34 to i64*
  store i64 %t35, i64* %t36
  %t37 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t38 = add i64 0, 2
  %t39 = mul i64 %t38, 8
  %t40 = add i64 %t37, %t39
  %t41 = add i64 0, 30
  %t42 = inttoptr i64 %t40 to i64*
  store i64 %t41, i64* %t42
  %t43 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t44 = add i64 0, 3
  %t45 = mul i64 %t44, 8
  %t46 = add i64 %t43, %t45
  %t47 = add i64 0, 40
  %t48 = inttoptr i64 %t46 to i64*
  store i64 %t47, i64* %t48
  %t49 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t50 = add i64 0, 4
  %t51 = mul i64 %t50, 8
  %t52 = add i64 %t49, %t51
  %t53 = add i64 0, 50
  %t54 = inttoptr i64 %t52 to i64*
  store i64 %t53, i64* %t54
  %t55 = ptrtoint [40 x i8]* %lv_arr_0 to i64
  %t56 = add i64 0, 0
  %t57 = mul i64 %t56, 8
  %t58 = add i64 %t55, %t57
  %t59 = add i64 0, 5
  %t60 = add i64 0, 50
  %t61 = call i64 @find(i64 %t58, i64 %t59, i64 %t60)
  ret i64 %t61
L9:
  ret i64 0
}


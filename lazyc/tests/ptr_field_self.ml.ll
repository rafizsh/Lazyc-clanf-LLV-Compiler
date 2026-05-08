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

define i64 @sum_list(i64 %arg0) {
entry:
  %lv_head_0 = alloca [8 x i8], align 8
  %lv_total_1 = alloca [8 x i8], align 8
  %lv_cur_2 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_head_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = add i64 0, 0
  store i64 %t1, i64* %lv_total_1
  %t2 = load i64, i64* %lv_head_0
  store i64 %t2, i64* %lv_cur_2
  br label %L0
L0:
  %t3 = load i64, i64* %lv_cur_2
  %t4 = add i64 0, 0
  %t6 = icmp ne i64 %t3, %t4
  %t5 = zext i1 %t6 to i64
  %t7 = icmp ne i64 %t5, 0
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load i64, i64* %lv_total_1
  %t9 = load i64, i64* %lv_cur_2
  %t10 = inttoptr i64 %t9 to i64*
  %t11 = load i64, i64* %t10
  %t12 = add i64 %t8, %t11
  store i64 %t12, i64* %lv_total_1
  %t13 = load i64, i64* %lv_cur_2
  %t14 = add i64 %t13, 8
  %t15 = inttoptr i64 %t14 to i64*
  %t16 = load i64, i64* %t15
  store i64 %t16, i64* %lv_cur_2
  br label %L0
L2:
  %t17 = load i64, i64* %lv_total_1
  ret i64 %t17
L3:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_a_0 = alloca [16 x i8], align 8
  %lv_b_1 = alloca [16 x i8], align 8
  %lv_c_2 = alloca [16 x i8], align 8
  %t18 = bitcast [16 x i8]* %lv_a_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t18, i8 0, i64 16, i1 false)
  %t19 = bitcast [16 x i8]* %lv_b_1 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t19, i8 0, i64 16, i1 false)
  %t20 = bitcast [16 x i8]* %lv_c_2 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t20, i8 0, i64 16, i1 false)
  %t21 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t22 = add i64 0, 1
  %t23 = inttoptr i64 %t21 to i64*
  store i64 %t22, i64* %t23
  %t24 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t25 = add i64 %t24, 8
  %t26 = ptrtoint [16 x i8]* %lv_b_1 to i64
  %t27 = inttoptr i64 %t25 to i64*
  store i64 %t26, i64* %t27
  %t28 = ptrtoint [16 x i8]* %lv_b_1 to i64
  %t29 = add i64 0, 10
  %t30 = inttoptr i64 %t28 to i64*
  store i64 %t29, i64* %t30
  %t31 = ptrtoint [16 x i8]* %lv_b_1 to i64
  %t32 = add i64 %t31, 8
  %t33 = ptrtoint [16 x i8]* %lv_c_2 to i64
  %t34 = inttoptr i64 %t32 to i64*
  store i64 %t33, i64* %t34
  %t35 = ptrtoint [16 x i8]* %lv_c_2 to i64
  %t36 = add i64 0, 100
  %t37 = inttoptr i64 %t35 to i64*
  store i64 %t36, i64* %t37
  %t38 = ptrtoint [16 x i8]* %lv_c_2 to i64
  %t39 = add i64 %t38, 8
  %t40 = add i64 0, 0
  %t41 = inttoptr i64 %t39 to i64*
  store i64 %t40, i64* %t41
  %t42 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t43 = call i64 @sum_list(i64 %t42)
  ret i64 %t43
L4:
  ret i64 0
}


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
  %lv_v_0 = alloca [32 x i8], align 8
  %lv_total_1 = alloca [8 x i8], align 8
  %lv_i_2 = alloca [8 x i8], align 8
  %t0 = bitcast [32 x i8]* %lv_v_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 32, i1 false)
  %t1 = ptrtoint [32 x i8]* %lv_v_0 to i64
  %t2 = add i64 %t1, 24
  %t3 = add i64 0, 3
  %t4 = inttoptr i64 %t2 to i64*
  store i64 %t3, i64* %t4
  %t5 = ptrtoint [32 x i8]* %lv_v_0 to i64
  %t6 = add i64 0, 0
  %t7 = mul i64 %t6, 8
  %t8 = add i64 %t5, %t7
  %t9 = add i64 0, 1
  %t10 = inttoptr i64 %t8 to i64*
  store i64 %t9, i64* %t10
  %t11 = ptrtoint [32 x i8]* %lv_v_0 to i64
  %t12 = add i64 0, 1
  %t13 = mul i64 %t12, 8
  %t14 = add i64 %t11, %t13
  %t15 = add i64 0, 2
  %t16 = inttoptr i64 %t14 to i64*
  store i64 %t15, i64* %t16
  %t17 = ptrtoint [32 x i8]* %lv_v_0 to i64
  %t18 = add i64 0, 2
  %t19 = mul i64 %t18, 8
  %t20 = add i64 %t17, %t19
  %t21 = add i64 0, 3
  %t22 = inttoptr i64 %t20 to i64*
  store i64 %t21, i64* %t22
  %t23 = add i64 0, 0
  store i64 %t23, i64* %lv_total_1
  %t24 = add i64 0, 0
  store i64 %t24, i64* %lv_i_2
  br label %L0
L0:
  %t25 = load i64, i64* %lv_i_2
  %t26 = ptrtoint [32 x i8]* %lv_v_0 to i64
  %t27 = add i64 %t26, 24
  %t28 = inttoptr i64 %t27 to i64*
  %t29 = load i64, i64* %t28
  %t31 = icmp slt i64 %t25, %t29
  %t30 = zext i1 %t31 to i64
  %t32 = icmp ne i64 %t30, 0
  br i1 %t32, label %L1, label %L2
L1:
  %t33 = load i64, i64* %lv_total_1
  %t34 = ptrtoint [32 x i8]* %lv_v_0 to i64
  %t35 = load i64, i64* %lv_i_2
  %t36 = mul i64 %t35, 8
  %t37 = add i64 %t34, %t36
  %t38 = inttoptr i64 %t37 to i64*
  %t39 = load i64, i64* %t38
  %t40 = add i64 %t33, %t39
  store i64 %t40, i64* %lv_total_1
  %t41 = load i64, i64* %lv_i_2
  %t42 = add i64 0, 1
  %t43 = add i64 %t41, %t42
  store i64 %t43, i64* %lv_i_2
  br label %L0
L2:
  %t44 = load i64, i64* %lv_total_1
  ret i64 %t44
L3:
  ret i64 0
}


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

define i64 @inc(i64 %arg0) {
entry:
  %lv_p_0 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_p_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = load i64, i64* %lv_p_0
  %t2 = load i64, i64* %lv_p_0
  %t3 = inttoptr i64 %t2 to i64*
  %t4 = load i64, i64* %t3
  %t5 = add i64 0, 1
  %t6 = add i64 %t4, %t5
  %t7 = inttoptr i64 %t1 to i64*
  store i64 %t6, i64* %t7
  %t8 = add i64 0, 0
  ret i64 %t8
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_c_0 = alloca [8 x i8], align 8
  %lv_pn_1 = alloca [8 x i8], align 8
  %lv_i_2 = alloca [8 x i8], align 8
  %t9 = bitcast [8 x i8]* %lv_c_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t9, i8 0, i64 8, i1 false)
  %t10 = ptrtoint [8 x i8]* %lv_c_0 to i64
  %t11 = add i64 0, 0
  %t12 = inttoptr i64 %t10 to i64*
  store i64 %t11, i64* %t12
  %t13 = ptrtoint [8 x i8]* %lv_c_0 to i64
  store i64 %t13, i64* %lv_pn_1
  %t14 = add i64 0, 1
  store i64 %t14, i64* %lv_i_2
  br label %L1
L1:
  %t15 = load i64, i64* %lv_i_2
  %t16 = add i64 0, 10
  %t18 = icmp sle i64 %t15, %t16
  %t17 = zext i1 %t18 to i64
  %t19 = icmp ne i64 %t17, 0
  br i1 %t19, label %L2, label %L3
L2:
  %t20 = load i64, i64* %lv_pn_1
  %t21 = load i64, i64* %lv_pn_1
  %t22 = inttoptr i64 %t21 to i64*
  %t23 = load i64, i64* %t22
  %t24 = load i64, i64* %lv_i_2
  %t25 = add i64 %t23, %t24
  %t26 = inttoptr i64 %t20 to i64*
  store i64 %t25, i64* %t26
  %t27 = load i64, i64* %lv_i_2
  %t28 = add i64 0, 1
  %t29 = add i64 %t27, %t28
  store i64 %t29, i64* %lv_i_2
  br label %L1
L3:
  %t30 = ptrtoint [8 x i8]* %lv_c_0 to i64
  %t31 = inttoptr i64 %t30 to i64*
  %t32 = load i64, i64* %t31
  ret i64 %t32
L4:
  ret i64 0
}


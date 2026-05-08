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
  %lv_a_0 = alloca [16 x i8], align 8
  %lv_b_1 = alloca [16 x i8], align 8
  %lv_total_2 = alloca [8 x i8], align 8
  %t0 = bitcast [16 x i8]* %lv_a_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 16, i1 false)
  %t1 = bitcast [16 x i8]* %lv_b_1 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t1, i8 0, i64 16, i1 false)
  %t2 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t3 = add i64 0, 5
  %t4 = inttoptr i64 %t2 to i64*
  store i64 %t3, i64* %t4
  %t5 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t6 = add i64 %t5, 8
  %t7 = ptrtoint [16 x i8]* %lv_b_1 to i64
  %t8 = inttoptr i64 %t6 to i64*
  store i64 %t7, i64* %t8
  %t9 = ptrtoint [16 x i8]* %lv_b_1 to i64
  %t10 = add i64 0, 7
  %t11 = inttoptr i64 %t9 to i64*
  store i64 %t10, i64* %t11
  %t12 = ptrtoint [16 x i8]* %lv_b_1 to i64
  %t13 = add i64 %t12, 8
  %t14 = add i64 0, 0
  %t15 = inttoptr i64 %t13 to i64*
  store i64 %t14, i64* %t15
  %t16 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t17 = inttoptr i64 %t16 to i64*
  %t18 = load i64, i64* %t17
  store i64 %t18, i64* %lv_total_2
  %t19 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t20 = add i64 %t19, 8
  %t21 = inttoptr i64 %t20 to i64*
  %t22 = load i64, i64* %t21
  %t23 = add i64 0, 0
  %t25 = icmp ne i64 %t22, %t23
  %t24 = zext i1 %t25 to i64
  %t26 = icmp ne i64 %t24, 0
  br i1 %t26, label %L0, label %L2
L0:
  %t27 = load i64, i64* %lv_total_2
  %t28 = ptrtoint [16 x i8]* %lv_b_1 to i64
  %t29 = inttoptr i64 %t28 to i64*
  %t30 = load i64, i64* %t29
  %t31 = add i64 %t27, %t30
  store i64 %t31, i64* %lv_total_2
  br label %L2
L2:
  %t32 = load i64, i64* %lv_total_2
  ret i64 %t32
L3:
  ret i64 0
}


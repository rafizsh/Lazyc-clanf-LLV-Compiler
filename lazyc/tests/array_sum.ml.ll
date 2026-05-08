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
  %lv_arr_0 = alloca [80 x i8], align 8
  %lv_i_1 = alloca [8 x i8], align 8
  %lv_total_2 = alloca [8 x i8], align 8
  %lv_j_3 = alloca [8 x i8], align 8
  %t0 = bitcast [80 x i8]* %lv_arr_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 80, i1 false)
  %t1 = add i64 0, 0
  store i64 %t1, i64* %lv_i_1
  br label %L0
L0:
  %t2 = load i64, i64* %lv_i_1
  %t3 = add i64 0, 10
  %t5 = icmp slt i64 %t2, %t3
  %t4 = zext i1 %t5 to i64
  %t6 = icmp ne i64 %t4, 0
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = ptrtoint [80 x i8]* %lv_arr_0 to i64
  %t8 = load i64, i64* %lv_i_1
  %t9 = mul i64 %t8, 8
  %t10 = add i64 %t7, %t9
  %t11 = load i64, i64* %lv_i_1
  %t12 = inttoptr i64 %t10 to i64*
  store i64 %t11, i64* %t12
  %t13 = load i64, i64* %lv_i_1
  %t14 = add i64 0, 1
  %t15 = add i64 %t13, %t14
  store i64 %t15, i64* %lv_i_1
  br label %L0
L2:
  %t16 = add i64 0, 0
  store i64 %t16, i64* %lv_total_2
  %t17 = add i64 0, 0
  store i64 %t17, i64* %lv_j_3
  br label %L3
L3:
  %t18 = load i64, i64* %lv_j_3
  %t19 = add i64 0, 10
  %t21 = icmp slt i64 %t18, %t19
  %t20 = zext i1 %t21 to i64
  %t22 = icmp ne i64 %t20, 0
  br i1 %t22, label %L4, label %L5
L4:
  %t23 = load i64, i64* %lv_total_2
  %t24 = ptrtoint [80 x i8]* %lv_arr_0 to i64
  %t25 = load i64, i64* %lv_j_3
  %t26 = mul i64 %t25, 8
  %t27 = add i64 %t24, %t26
  %t28 = inttoptr i64 %t27 to i64*
  %t29 = load i64, i64* %t28
  %t30 = add i64 %t23, %t29
  store i64 %t30, i64* %lv_total_2
  %t31 = load i64, i64* %lv_j_3
  %t32 = add i64 0, 1
  %t33 = add i64 %t31, %t32
  store i64 %t33, i64* %lv_j_3
  br label %L3
L5:
  %t34 = load i64, i64* %lv_total_2
  ret i64 %t34
L6:
  ret i64 0
}


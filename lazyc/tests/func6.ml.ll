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

define i64 @sum6(i64 %arg0, i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5) {
entry:
  %lv_a_0 = alloca [8 x i8], align 8
  %lv_b_1 = alloca [8 x i8], align 8
  %lv_c_2 = alloca [8 x i8], align 8
  %lv_d_3 = alloca [8 x i8], align 8
  %lv_e_4 = alloca [8 x i8], align 8
  %lv_f_5 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_a_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = bitcast [8 x i8]* %lv_b_1 to i64*
  store i64 %arg1, i64* %t1
  %t2 = bitcast [8 x i8]* %lv_c_2 to i64*
  store i64 %arg2, i64* %t2
  %t3 = bitcast [8 x i8]* %lv_d_3 to i64*
  store i64 %arg3, i64* %t3
  %t4 = bitcast [8 x i8]* %lv_e_4 to i64*
  store i64 %arg4, i64* %t4
  %t5 = bitcast [8 x i8]* %lv_f_5 to i64*
  store i64 %arg5, i64* %t5
  %t6 = load i64, i64* %lv_a_0
  %t7 = load i64, i64* %lv_b_1
  %t8 = add i64 %t6, %t7
  %t9 = load i64, i64* %lv_c_2
  %t10 = add i64 %t8, %t9
  %t11 = load i64, i64* %lv_d_3
  %t12 = add i64 %t10, %t11
  %t13 = load i64, i64* %lv_e_4
  %t14 = add i64 %t12, %t13
  %t15 = load i64, i64* %lv_f_5
  %t16 = add i64 %t14, %t15
  ret i64 %t16
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %t17 = add i64 0, 1
  %t18 = add i64 0, 2
  %t19 = add i64 0, 3
  %t20 = add i64 0, 4
  %t21 = add i64 0, 5
  %t22 = add i64 0, 6
  %t23 = call i64 @sum6(i64 %t17, i64 %t18, i64 %t19, i64 %t20, i64 %t21, i64 %t22)
  ret i64 %t23
L1:
  ret i64 0
}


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
  %lv_a_0 = alloca [8 x i8], align 8
  %lv_b_1 = alloca [8 x i8], align 8
  %lv_pa_2 = alloca [8 x i8], align 8
  %lv_pb_3 = alloca [8 x i8], align 8
  %lv_sum_4 = alloca [8 x i8], align 8
  %t0 = add i64 0, 64
  %t1 = call i64 @lazyc_alloc(i64 %t0)
  store i64 %t1, i64* %lv_a_0
  %t2 = add i64 0, 64
  %t3 = call i64 @lazyc_alloc(i64 %t2)
  store i64 %t3, i64* %lv_b_1
  %t4 = load i64, i64* %lv_a_0
  store i64 %t4, i64* %lv_pa_2
  %t5 = load i64, i64* %lv_b_1
  store i64 %t5, i64* %lv_pb_3
  %t6 = load i64, i64* %lv_pa_2
  %t7 = add i64 0, 10
  %t8 = inttoptr i64 %t6 to i64*
  store i64 %t7, i64* %t8
  %t9 = load i64, i64* %lv_pb_3
  %t10 = add i64 0, 50
  %t11 = inttoptr i64 %t9 to i64*
  store i64 %t10, i64* %t11
  %t12 = load i64, i64* %lv_pa_2
  %t13 = inttoptr i64 %t12 to i64*
  %t14 = load i64, i64* %t13
  %t15 = load i64, i64* %lv_pb_3
  %t16 = inttoptr i64 %t15 to i64*
  %t17 = load i64, i64* %t16
  %t18 = add i64 %t14, %t17
  store i64 %t18, i64* %lv_sum_4
  %t19 = load i64, i64* %lv_a_0
  %t20 = call i64 @lazyc_free(i64 %t19)
  %t21 = load i64, i64* %lv_b_1
  %t22 = call i64 @lazyc_free(i64 %t21)
  %t23 = load i64, i64* %lv_sum_4
  ret i64 %t23
L0:
  ret i64 0
}


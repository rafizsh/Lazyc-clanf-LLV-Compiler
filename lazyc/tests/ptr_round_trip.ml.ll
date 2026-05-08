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
  %lv_sum_0 = alloca [8 x i8], align 8
  %lv_p_1 = alloca [8 x i8], align 8
  %t0 = add i64 0, 0
  store i64 %t0, i64* %lv_sum_0
  %t1 = ptrtoint [8 x i8]* %lv_sum_0 to i64
  store i64 %t1, i64* %lv_p_1
  %t2 = load i64, i64* %lv_p_1
  %t3 = add i64 0, 10
  %t4 = inttoptr i64 %t2 to i64*
  store i64 %t3, i64* %t4
  %t5 = load i64, i64* %lv_p_1
  %t6 = load i64, i64* %lv_p_1
  %t7 = inttoptr i64 %t6 to i64*
  %t8 = load i64, i64* %t7
  %t9 = add i64 0, 5
  %t10 = add i64 %t8, %t9
  %t11 = inttoptr i64 %t5 to i64*
  store i64 %t10, i64* %t11
  %t12 = load i64, i64* %lv_p_1
  %t13 = load i64, i64* %lv_p_1
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14
  %t16 = add i64 0, 15
  %t17 = add i64 %t15, %t16
  %t18 = inttoptr i64 %t12 to i64*
  store i64 %t17, i64* %t18
  %t19 = load i64, i64* %lv_sum_0
  ret i64 %t19
L0:
  ret i64 0
}


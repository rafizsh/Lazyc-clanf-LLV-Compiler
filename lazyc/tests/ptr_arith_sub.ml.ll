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
  %lv_raw_0 = alloca [8 x i8], align 8
  %lv_p_1 = alloca [8 x i8], align 8
  %lv_q_2 = alloca [8 x i8], align 8
  %lv_back_3 = alloca [8 x i8], align 8
  %lv_val_4 = alloca [8 x i8], align 8
  %t0 = add i64 0, 64
  %t1 = call i64 @lazyc_alloc(i64 %t0)
  store i64 %t1, i64* %lv_raw_0
  %t2 = load i64, i64* %lv_raw_0
  store i64 %t2, i64* %lv_p_1
  %t3 = load i64, i64* %lv_p_1
  %t4 = add i64 0, 100
  %t5 = inttoptr i64 %t3 to i64*
  store i64 %t4, i64* %t5
  %t6 = load i64, i64* %lv_p_1
  %t7 = add i64 0, 3
  %t8 = mul i64 %t7, 8
  %t9 = add i64 %t6, %t8
  store i64 %t9, i64* %lv_q_2
  %t10 = load i64, i64* %lv_q_2
  %t11 = add i64 0, 3
  %t12 = mul i64 %t11, 8
  %t13 = sub i64 %t10, %t12
  store i64 %t13, i64* %lv_back_3
  %t14 = load i64, i64* %lv_back_3
  %t15 = inttoptr i64 %t14 to i64*
  %t16 = load i64, i64* %t15
  store i64 %t16, i64* %lv_val_4
  %t17 = load i64, i64* %lv_raw_0
  %t18 = call i64 @lazyc_free(i64 %t17)
  %t19 = load i64, i64* %lv_val_4
  ret i64 %t19
L0:
  ret i64 0
}


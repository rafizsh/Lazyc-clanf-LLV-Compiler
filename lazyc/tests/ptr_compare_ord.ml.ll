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
  %lv_a_1 = alloca [8 x i8], align 8
  %lv_b_2 = alloca [8 x i8], align 8
  %t0 = add i64 0, 64
  %t1 = call i64 @lazyc_alloc(i64 %t0)
  store i64 %t1, i64* %lv_raw_0
  %t2 = load i64, i64* %lv_raw_0
  store i64 %t2, i64* %lv_a_1
  %t3 = load i64, i64* %lv_a_1
  %t4 = add i64 0, 5
  %t5 = mul i64 %t4, 8
  %t6 = add i64 %t3, %t5
  store i64 %t6, i64* %lv_b_2
  %t7 = load i64, i64* %lv_b_2
  %t8 = load i64, i64* %lv_a_1
  %t10 = icmp ugt i64 %t7, %t8
  %t9 = zext i1 %t10 to i64
  %t11 = icmp ne i64 %t9, 0
  br i1 %t11, label %L0, label %L2
L0:
  %t12 = load i64, i64* %lv_a_1
  %t13 = load i64, i64* %lv_b_2
  %t15 = icmp ult i64 %t12, %t13
  %t14 = zext i1 %t15 to i64
  %t16 = icmp ne i64 %t14, 0
  br i1 %t16, label %L3, label %L5
L3:
  %t17 = load i64, i64* %lv_raw_0
  %t18 = call i64 @lazyc_free(i64 %t17)
  %t19 = add i64 0, 1
  ret i64 %t19
L6:
  br label %L5
L5:
  br label %L2
L2:
  %t20 = load i64, i64* %lv_raw_0
  %t21 = call i64 @lazyc_free(i64 %t20)
  %t22 = add i64 0, 0
  ret i64 %t22
L7:
  ret i64 0
}


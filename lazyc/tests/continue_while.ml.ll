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
  %lv_total_0 = alloca [8 x i8], align 8
  %lv_i_1 = alloca [8 x i8], align 8
  %t0 = add i64 0, 0
  store i64 %t0, i64* %lv_total_0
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
  %t7 = load i64, i64* %lv_i_1
  %t8 = add i64 0, 1
  %t9 = add i64 %t7, %t8
  store i64 %t9, i64* %lv_i_1
  %t10 = load i64, i64* %lv_i_1
  %t11 = add i64 0, 4
  %t13 = icmp eq i64 %t10, %t11
  %t12 = zext i1 %t13 to i64
  %t14 = icmp ne i64 %t12, 0
  br i1 %t14, label %L3, label %L5
L3:
  br label %L0
L6:
  br label %L5
L5:
  %t15 = load i64, i64* %lv_i_1
  %t16 = add i64 0, 6
  %t18 = icmp eq i64 %t15, %t16
  %t17 = zext i1 %t18 to i64
  %t19 = icmp ne i64 %t17, 0
  br i1 %t19, label %L7, label %L9
L7:
  br label %L0
L10:
  br label %L9
L9:
  %t20 = load i64, i64* %lv_total_0
  %t21 = load i64, i64* %lv_i_1
  %t22 = add i64 %t20, %t21
  store i64 %t22, i64* %lv_total_0
  br label %L0
L2:
  %t23 = load i64, i64* %lv_total_0
  ret i64 %t23
L11:
  ret i64 0
}


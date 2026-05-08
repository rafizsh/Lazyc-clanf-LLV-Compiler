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
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i64, i64* %lv_i_1
  %t8 = add i64 0, 3
  %t10 = icmp eq i64 %t7, %t8
  %t9 = zext i1 %t10 to i64
  %t11 = icmp ne i64 %t9, 0
  br i1 %t11, label %L4, label %L6
L4:
  br label %L1
L7:
  br label %L6
L6:
  %t12 = load i64, i64* %lv_i_1
  %t13 = add i64 0, 7
  %t15 = icmp eq i64 %t12, %t13
  %t14 = zext i1 %t15 to i64
  %t16 = icmp ne i64 %t14, 0
  br i1 %t16, label %L8, label %L10
L8:
  br label %L1
L11:
  br label %L10
L10:
  %t17 = load i64, i64* %lv_total_0
  %t18 = load i64, i64* %lv_i_1
  %t19 = add i64 %t17, %t18
  store i64 %t19, i64* %lv_total_0
  br label %L1
L1:
  %t20 = load i64, i64* %lv_i_1
  %t21 = add i64 0, 1
  %t22 = add i64 %t20, %t21
  store i64 %t22, i64* %lv_i_1
  br label %L0
L3:
  %t23 = load i64, i64* %lv_total_0
  ret i64 %t23
L12:
  ret i64 0
}


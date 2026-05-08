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
  %lv_j_2 = alloca [8 x i8], align 8
  %t0 = add i64 0, 0
  store i64 %t0, i64* %lv_total_0
  %t1 = add i64 0, 0
  store i64 %t1, i64* %lv_i_1
  br label %L0
L0:
  %t2 = load i64, i64* %lv_i_1
  %t3 = add i64 0, 5
  %t5 = icmp slt i64 %t2, %t3
  %t4 = zext i1 %t5 to i64
  %t6 = icmp ne i64 %t4, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = add i64 0, 0
  store i64 %t7, i64* %lv_j_2
  br label %L4
L4:
  %t8 = load i64, i64* %lv_j_2
  %t9 = add i64 0, 5
  %t11 = icmp slt i64 %t8, %t9
  %t10 = zext i1 %t11 to i64
  %t12 = icmp ne i64 %t10, 0
  br i1 %t12, label %L6, label %L7
L6:
  %t13 = load i64, i64* %lv_j_2
  %t14 = add i64 0, 2
  %t16 = icmp eq i64 %t13, %t14
  %t15 = zext i1 %t16 to i64
  %t17 = icmp ne i64 %t15, 0
  br i1 %t17, label %L8, label %L10
L8:
  br label %L7
L11:
  br label %L10
L10:
  %t18 = load i64, i64* %lv_total_0
  %t19 = add i64 0, 1
  %t20 = add i64 %t18, %t19
  store i64 %t20, i64* %lv_total_0
  br label %L5
L5:
  %t21 = load i64, i64* %lv_j_2
  %t22 = add i64 0, 1
  %t23 = add i64 %t21, %t22
  store i64 %t23, i64* %lv_j_2
  br label %L4
L7:
  br label %L1
L1:
  %t24 = load i64, i64* %lv_i_1
  %t25 = add i64 0, 1
  %t26 = add i64 %t24, %t25
  store i64 %t26, i64* %lv_i_1
  br label %L0
L3:
  %t27 = load i64, i64* %lv_total_0
  ret i64 %t27
L12:
  ret i64 0
}


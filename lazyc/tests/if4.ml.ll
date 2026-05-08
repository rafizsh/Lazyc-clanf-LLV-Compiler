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
  %lv_r_2 = alloca [8 x i8], align 8
  %t0 = add i64 0, 5
  store i64 %t0, i64* %lv_a_0
  %t1 = add i64 0, 10
  store i64 %t1, i64* %lv_b_1
  %t2 = bitcast [8 x i8]* %lv_r_2 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t2, i8 0, i64 8, i1 false)
  %t3 = load i64, i64* %lv_a_0
  %t4 = load i64, i64* %lv_b_1
  %t6 = icmp slt i64 %t3, %t4
  %t5 = zext i1 %t6 to i64
  %t7 = icmp ne i64 %t5, 0
  br i1 %t7, label %L0, label %L1
L0:
  %t8 = load i64, i64* %lv_a_0
  %t9 = add i64 0, 0
  %t11 = icmp sgt i64 %t8, %t9
  %t10 = zext i1 %t11 to i64
  %t12 = icmp ne i64 %t10, 0
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = add i64 0, 3
  store i64 %t13, i64* %lv_r_2
  br label %L5
L4:
  %t14 = add i64 0, 2
  store i64 %t14, i64* %lv_r_2
  br label %L5
L5:
  br label %L2
L1:
  %t15 = add i64 0, 1
  store i64 %t15, i64* %lv_r_2
  br label %L2
L2:
  %t16 = load i64, i64* %lv_r_2
  ret i64 %t16
L6:
  ret i64 0
}


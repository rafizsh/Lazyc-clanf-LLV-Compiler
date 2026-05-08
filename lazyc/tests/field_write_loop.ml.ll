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
  %lv_c_0 = alloca [8 x i8], align 8
  %lv_i_1 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_c_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 8, i1 false)
  %t1 = ptrtoint [8 x i8]* %lv_c_0 to i64
  %t2 = add i64 0, 0
  %t3 = inttoptr i64 %t1 to i64*
  store i64 %t2, i64* %t3
  %t4 = add i64 0, 1
  store i64 %t4, i64* %lv_i_1
  br label %L0
L0:
  %t5 = load i64, i64* %lv_i_1
  %t6 = add i64 0, 10
  %t8 = icmp sle i64 %t5, %t6
  %t7 = zext i1 %t8 to i64
  %t9 = icmp ne i64 %t7, 0
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = ptrtoint [8 x i8]* %lv_c_0 to i64
  %t11 = ptrtoint [8 x i8]* %lv_c_0 to i64
  %t12 = inttoptr i64 %t11 to i64*
  %t13 = load i64, i64* %t12
  %t14 = load i64, i64* %lv_i_1
  %t15 = add i64 %t13, %t14
  %t16 = inttoptr i64 %t10 to i64*
  store i64 %t15, i64* %t16
  %t17 = load i64, i64* %lv_i_1
  %t18 = add i64 0, 1
  %t19 = add i64 %t17, %t18
  store i64 %t19, i64* %lv_i_1
  br label %L0
L2:
  %t20 = ptrtoint [8 x i8]* %lv_c_0 to i64
  %t21 = inttoptr i64 %t20 to i64*
  %t22 = load i64, i64* %t21
  ret i64 %t22
L3:
  ret i64 0
}


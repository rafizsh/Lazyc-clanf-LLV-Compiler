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
  %lv_buf_0 = alloca [80 x i8], align 8
  %lv_i_1 = alloca [8 x i8], align 8
  %t0 = bitcast [80 x i8]* %lv_buf_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 80, i1 false)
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
  %t7 = ptrtoint [80 x i8]* %lv_buf_0 to i64
  %t8 = load i64, i64* %lv_i_1
  %t9 = mul i64 %t8, 8
  %t10 = add i64 %t7, %t9
  %t11 = load i64, i64* %lv_i_1
  %t12 = load i64, i64* %lv_i_1
  %t13 = mul i64 %t11, %t12
  %t14 = inttoptr i64 %t10 to i64*
  store i64 %t13, i64* %t14
  %t15 = load i64, i64* %lv_i_1
  %t16 = add i64 0, 1
  %t17 = add i64 %t15, %t16
  store i64 %t17, i64* %lv_i_1
  br label %L0
L2:
  %t18 = ptrtoint [80 x i8]* %lv_buf_0 to i64
  %t19 = add i64 0, 7
  %t20 = mul i64 %t19, 8
  %t21 = add i64 %t18, %t20
  %t22 = inttoptr i64 %t21 to i64*
  %t23 = load i64, i64* %t22
  ret i64 %t23
L3:
  ret i64 0
}


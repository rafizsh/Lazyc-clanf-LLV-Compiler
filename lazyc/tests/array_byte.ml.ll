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
  %lv_buf_0 = alloca [16 x i8], align 8
  %lv_p_1 = alloca [8 x i8], align 8
  %t0 = bitcast [16 x i8]* %lv_buf_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 16, i1 false)
  %t1 = ptrtoint [16 x i8]* %lv_buf_0 to i64
  %t2 = add i64 0, 0
  %t3 = add i64 %t1, %t2
  %t4 = add i64 0, 104
  %t5 = inttoptr i64 %t3 to i8*
  %t6 = trunc i64 %t4 to i8
  store i8 %t6, i8* %t5
  %t7 = ptrtoint [16 x i8]* %lv_buf_0 to i64
  %t8 = add i64 0, 1
  %t9 = add i64 %t7, %t8
  %t10 = add i64 0, 105
  %t11 = inttoptr i64 %t9 to i8*
  %t12 = trunc i64 %t10 to i8
  store i8 %t12, i8* %t11
  %t13 = ptrtoint [16 x i8]* %lv_buf_0 to i64
  %t14 = add i64 0, 2
  %t15 = add i64 %t13, %t14
  %t16 = add i64 0, 0
  %t18 = trunc i64 %t16 to i8
  %t17 = zext i8 %t18 to i64
  %t19 = inttoptr i64 %t15 to i8*
  %t20 = trunc i64 %t17 to i8
  store i8 %t20, i8* %t19
  %t21 = ptrtoint [16 x i8]* %lv_buf_0 to i64
  %t22 = add i64 0, 0
  %t23 = add i64 %t21, %t22
  store i64 %t23, i64* %lv_p_1
  %t24 = load i64, i64* %lv_p_1
  call void @lazyc_print_string(i64 %t24)
  call void @lazyc_print_newline()
  %t25 = add i64 0, 0
  ret i64 %t25
L0:
  ret i64 0
}


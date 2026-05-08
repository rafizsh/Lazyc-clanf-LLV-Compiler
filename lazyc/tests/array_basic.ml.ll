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
  %lv_buf_0 = alloca [40 x i8], align 8
  %t0 = bitcast [40 x i8]* %lv_buf_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 40, i1 false)
  %t1 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t2 = add i64 0, 0
  %t3 = mul i64 %t2, 8
  %t4 = add i64 %t1, %t3
  %t5 = add i64 0, 10
  %t6 = inttoptr i64 %t4 to i64*
  store i64 %t5, i64* %t6
  %t7 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t8 = add i64 0, 1
  %t9 = mul i64 %t8, 8
  %t10 = add i64 %t7, %t9
  %t11 = add i64 0, 20
  %t12 = inttoptr i64 %t10 to i64*
  store i64 %t11, i64* %t12
  %t13 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t14 = add i64 0, 2
  %t15 = mul i64 %t14, 8
  %t16 = add i64 %t13, %t15
  %t17 = add i64 0, 30
  %t18 = inttoptr i64 %t16 to i64*
  store i64 %t17, i64* %t18
  %t19 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t20 = add i64 0, 0
  %t21 = mul i64 %t20, 8
  %t22 = add i64 %t19, %t21
  %t23 = inttoptr i64 %t22 to i64*
  %t24 = load i64, i64* %t23
  %t25 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t26 = add i64 0, 1
  %t27 = mul i64 %t26, 8
  %t28 = add i64 %t25, %t27
  %t29 = inttoptr i64 %t28 to i64*
  %t30 = load i64, i64* %t29
  %t31 = add i64 %t24, %t30
  %t32 = ptrtoint [40 x i8]* %lv_buf_0 to i64
  %t33 = add i64 0, 2
  %t34 = mul i64 %t33, 8
  %t35 = add i64 %t32, %t34
  %t36 = inttoptr i64 %t35 to i64*
  %t37 = load i64, i64* %t36
  %t38 = add i64 %t31, %t37
  ret i64 %t38
L0:
  ret i64 0
}


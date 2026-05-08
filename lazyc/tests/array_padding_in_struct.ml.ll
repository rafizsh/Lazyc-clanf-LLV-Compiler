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
  %lv_b_0 = alloca [48 x i8], align 8
  %t0 = bitcast [48 x i8]* %lv_b_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 48, i1 false)
  %t1 = ptrtoint [48 x i8]* %lv_b_0 to i64
  %t2 = add i64 0, 97
  %t3 = inttoptr i64 %t1 to i8*
  %t4 = trunc i64 %t2 to i8
  store i8 %t4, i8* %t3
  %t5 = ptrtoint [48 x i8]* %lv_b_0 to i64
  %t6 = add i64 %t5, 8
  %t7 = add i64 0, 0
  %t8 = mul i64 %t7, 8
  %t9 = add i64 %t6, %t8
  %t10 = add i64 0, 1
  %t11 = inttoptr i64 %t9 to i64*
  store i64 %t10, i64* %t11
  %t12 = ptrtoint [48 x i8]* %lv_b_0 to i64
  %t13 = add i64 %t12, 8
  %t14 = add i64 0, 3
  %t15 = mul i64 %t14, 8
  %t16 = add i64 %t13, %t15
  %t17 = add i64 0, 4
  %t18 = inttoptr i64 %t16 to i64*
  store i64 %t17, i64* %t18
  %t19 = ptrtoint [48 x i8]* %lv_b_0 to i64
  %t20 = add i64 %t19, 40
  %t21 = add i64 0, 122
  %t22 = inttoptr i64 %t20 to i8*
  %t23 = trunc i64 %t21 to i8
  store i8 %t23, i8* %t22
  %t24 = add i64 0, 0
  ret i64 %t24
L0:
  ret i64 0
}


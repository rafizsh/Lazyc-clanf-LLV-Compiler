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
  %lv_arr_0 = alloca [12 x i8], align 8
  %t0 = bitcast [12 x i8]* %lv_arr_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 12, i1 false)
  %t1 = ptrtoint [12 x i8]* %lv_arr_0 to i64
  %t2 = add i64 0, 0
  %t3 = mul i64 %t2, 4
  %t4 = add i64 %t1, %t3
  %t5 = add i64 0, 99
  %t6 = inttoptr i64 %t4 to i32*
  %t7 = trunc i64 %t5 to i32
  store i32 %t7, i32* %t6
  %t8 = ptrtoint [12 x i8]* %lv_arr_0 to i64
  %t9 = add i64 0, 1
  %t10 = mul i64 %t9, 4
  %t11 = add i64 %t8, %t10
  %t12 = add i64 0, 200
  %t13 = inttoptr i64 %t11 to i32*
  %t14 = trunc i64 %t12 to i32
  store i32 %t14, i32* %t13
  %t15 = ptrtoint [12 x i8]* %lv_arr_0 to i64
  %t16 = add i64 0, 2
  %t17 = mul i64 %t16, 4
  %t18 = add i64 %t15, %t17
  %t19 = add i64 0, -1
  %t20 = inttoptr i64 %t18 to i32*
  %t21 = trunc i64 %t19 to i32
  store i32 %t21, i32* %t20
  %t22 = ptrtoint [12 x i8]* %lv_arr_0 to i64
  %t23 = add i64 0, 0
  %t24 = mul i64 %t23, 4
  %t25 = add i64 %t22, %t24
  %t26 = inttoptr i64 %t25 to i32*
  %t27 = load i32, i32* %t26
  %t28 = sext i32 %t27 to i64
  %t30 = trunc i64 %t28 to i32
  %t29 = sext i32 %t30 to i64
  ret i64 %t29
L0:
  ret i64 0
}


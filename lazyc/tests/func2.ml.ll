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

define i64 @sum3(i64 %arg0, i64 %arg1, i64 %arg2) {
entry:
  %lv_a_0 = alloca [8 x i8], align 8
  %lv_b_1 = alloca [4 x i8], align 8
  %lv_c_2 = alloca [2 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_a_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = bitcast [4 x i8]* %lv_b_1 to i64*
  store i64 %arg1, i64* %t1
  %t2 = bitcast [2 x i8]* %lv_c_2 to i64*
  store i64 %arg2, i64* %t2
  %t3 = load i64, i64* %lv_a_0
  %t5 = load i32, i32* %lv_b_1
  %t4 = sext i32 %t5 to i64
  %t6 = add i64 %t3, %t4
  %t8 = load i16, i16* %lv_c_2
  %t7 = sext i16 %t8 to i64
  %t9 = add i64 %t6, %t7
  ret i64 %t9
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %t10 = add i64 0, 50
  %t11 = add i64 0, 30
  %t12 = add i64 0, 20
  %t13 = call i64 @sum3(i64 %t10, i64 %t11, i64 %t12)
  ret i64 %t13
L1:
  ret i64 0
}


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
  %lv_w_0 = alloca [4 x i8], align 8
  %lv_l_1 = alloca [8 x i8], align 8
  %lv_i_2 = alloca [2 x i8], align 8
  %t0 = add i64 0, 7
  %t1 = trunc i64 %t0 to i32
  store i32 %t1, i32* %lv_w_0
  %t2 = add i64 0, 13
  store i64 %t2, i64* %lv_l_1
  %t3 = add i64 0, 2
  %t4 = trunc i64 %t3 to i16
  store i16 %t4, i16* %lv_i_2
  %t6 = load i32, i32* %lv_w_0
  %t5 = sext i32 %t6 to i64
  %t7 = load i64, i64* %lv_l_1
  %t8 = add i64 %t5, %t7
  %t10 = load i16, i16* %lv_i_2
  %t9 = sext i16 %t10 to i64
  %t11 = add i64 %t8, %t9
  ret i64 %t11
L0:
  ret i64 0
}


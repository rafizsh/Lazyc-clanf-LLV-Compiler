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
  %lv_c_0 = alloca [1 x i8], align 8
  %lv_i_1 = alloca [2 x i8], align 8
  %t0 = add i64 0, 65
  %t1 = trunc i64 %t0 to i8
  store i8 %t1, i8* %lv_c_0
  %t2 = add i64 0, 35
  %t3 = trunc i64 %t2 to i16
  store i16 %t3, i16* %lv_i_1
  %t5 = load i8, i8* %lv_c_0
  %t4 = zext i8 %t5 to i64
  %t7 = trunc i64 %t4 to i8
  %t6 = zext i8 %t7 to i64
  %t9 = load i16, i16* %lv_i_1
  %t8 = sext i16 %t9 to i64
  %t10 = add i64 %t6, %t8
  ret i64 %t10
L0:
  ret i64 0
}


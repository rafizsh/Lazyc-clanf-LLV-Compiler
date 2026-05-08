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
  %lv_big_0 = alloca [8 x i8], align 8
  %lv_w_1 = alloca [4 x i8], align 8
  %lv_back_2 = alloca [8 x i8], align 8
  %t0 = add i64 0, -1
  store i64 %t0, i64* %lv_big_0
  %t1 = load i64, i64* %lv_big_0
  %t3 = trunc i64 %t1 to i32
  %t2 = sext i32 %t3 to i64
  %t4 = trunc i64 %t2 to i32
  store i32 %t4, i32* %lv_w_1
  %t6 = load i32, i32* %lv_w_1
  %t5 = sext i32 %t6 to i64
  %t8 = trunc i64 %t5 to i32
  %t7 = sext i32 %t8 to i64
  store i64 %t7, i64* %lv_back_2
  %t9 = load i64, i64* %lv_back_2
  call void @lazyc_print_long(i64 %t9)
  call void @lazyc_print_newline()
  %t10 = add i64 0, 0
  ret i64 %t10
L0:
  ret i64 0
}


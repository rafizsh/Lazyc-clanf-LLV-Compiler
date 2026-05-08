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
  %lv_p_1 = alloca [8 x i8], align 8
  %lv_back_2 = alloca [4 x i8], align 8
  %t0 = add i64 0, 100
  %t1 = trunc i64 %t0 to i32
  store i32 %t1, i32* %lv_w_0
  %t2 = ptrtoint [4 x i8]* %lv_w_0 to i64
  store i64 %t2, i64* %lv_p_1
  %t3 = load i64, i64* %lv_p_1
  %t4 = inttoptr i64 %t3 to i32*
  %t5 = load i32, i32* %t4
  %t6 = sext i32 %t5 to i64
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, i32* %lv_back_2
  %t9 = load i32, i32* %lv_back_2
  %t8 = sext i32 %t9 to i64
  %t11 = trunc i64 %t8 to i32
  %t10 = sext i32 %t11 to i64
  ret i64 %t10
L0:
  ret i64 0
}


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
  %lv_n_1 = alloca [8 x i8], align 8
  %t0 = add i64 0, 65
  %t1 = trunc i64 %t0 to i8
  store i8 %t1, i8* %lv_c_0
  %t3 = load i8, i8* %lv_c_0
  %t2 = zext i8 %t3 to i64
  %t5 = trunc i64 %t2 to i8
  %t4 = zext i8 %t5 to i64
  store i64 %t4, i64* %lv_n_1
  %t6 = load i64, i64* %lv_n_1
  ret i64 %t6
L0:
  ret i64 0
}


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

define i64 @size_of_token() {
entry:
  %lv_t_0 = alloca [32 x i8], align 8
  %t0 = bitcast [32 x i8]* %lv_t_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 32, i1 false)
  %t1 = add i64 0, 32
  ret i64 %t1
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_t_0 = alloca [32 x i8], align 8
  %t2 = bitcast [32 x i8]* %lv_t_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t2, i8 0, i64 32, i1 false)
  %t3 = call i64 @size_of_token()
  ret i64 %t3
L1:
  ret i64 0
}


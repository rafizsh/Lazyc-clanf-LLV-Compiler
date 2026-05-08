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
  %lv_n_0 = alloca [8 x i8], align 8
  %t0 = add i64 0, 42
  store i64 %t0, i64* %lv_n_0
  %t1 = ptrtoint [2 x i8]* @Lcstr_0 to i64
  call void @lazyc_write_bytes(i64 %t1, i64 2)
  %t2 = load i64, i64* %lv_n_0
  call void @lazyc_print_long(i64 %t2)
  call void @lazyc_print_newline()
  %t3 = add i64 0, 0
  ret i64 %t3
L0:
  ret i64 0
}

; --- string constants ---
@Lcstr_0 = private constant [2 x i8] [i8 110, i8 61]

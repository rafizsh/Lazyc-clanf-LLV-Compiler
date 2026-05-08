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
  %t0 = ptrtoint [10 x i8]* @Lcstr_0 to i64
  call void @lazyc_write_bytes(i64 %t0, i64 10)
  %t1 = add i64 0, 42
  call void @lazyc_print_long(i64 %t1)
  call void @lazyc_print_newline()
  %t2 = add i64 0, 0
  ret i64 %t2
L0:
  ret i64 0
}

; --- string constants ---
@Lcstr_0 = private constant [10 x i8] [i8 97, i8 110, i8 115, i8 119, i8 101, i8 114, i8 32, i8 105, i8 115, i8 32]

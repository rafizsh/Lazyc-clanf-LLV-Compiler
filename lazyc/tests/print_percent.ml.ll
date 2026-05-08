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
  %t0 = ptrtoint [3 x i8]* @Lcstr_0 to i64
  call void @lazyc_write_bytes(i64 %t0, i64 3)
  %t1 = ptrtoint [1 x i8]* @Lcstr_1 to i64
  call void @lazyc_write_bytes(i64 %t1, i64 1)
  %t2 = ptrtoint [5 x i8]* @Lcstr_2 to i64
  call void @lazyc_write_bytes(i64 %t2, i64 5)
  call void @lazyc_print_newline()
  %t3 = add i64 0, 0
  ret i64 %t3
L0:
  ret i64 0
}

; --- string constants ---
@Lcstr_0 = private constant [3 x i8] [i8 49, i8 48, i8 48]
@Lcstr_1 = private constant [1 x i8] [i8 37]
@Lcstr_2 = private constant [5 x i8] [i8 32, i8 100, i8 111, i8 110, i8 101]

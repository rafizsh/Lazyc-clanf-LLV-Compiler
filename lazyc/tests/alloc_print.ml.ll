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
  %lv_buf_0 = alloca [8 x i8], align 8
  %t0 = add i64 0, 64
  %t1 = call i64 @lazyc_alloc(i64 %t0)
  store i64 %t1, i64* %lv_buf_0
  %t2 = load i64, i64* %lv_buf_0
  %t3 = add i64 0, 0
  %t5 = icmp eq i64 %t2, %t3
  %t4 = zext i1 %t5 to i64
  %t6 = icmp ne i64 %t4, 0
  br i1 %t6, label %L0, label %L2
L0:
  %t7 = ptrtoint [12 x i8]* @Lcstr_0 to i64
  call void @lazyc_write_bytes(i64 %t7, i64 12)
  call void @lazyc_print_newline()
  %t8 = add i64 0, 1
  ret i64 %t8
L3:
  br label %L2
L2:
  %t9 = ptrtoint [2 x i8]* @Lcstr_1 to i64
  call void @lazyc_write_bytes(i64 %t9, i64 2)
  call void @lazyc_print_newline()
  %t10 = load i64, i64* %lv_buf_0
  %t11 = call i64 @lazyc_free(i64 %t10)
  %t12 = add i64 0, 0
  ret i64 %t12
L4:
  ret i64 0
}

; --- string constants ---
@Lcstr_0 = private constant [12 x i8] [i8 97, i8 108, i8 108, i8 111, i8 99, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100]
@Lcstr_1 = private constant [2 x i8] [i8 111, i8 107]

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
  %lv_p_0 = alloca [8 x i8], align 8
  %t0 = ptrtoint [39 x i8]* @Lstr_0 to i64
  %t1 = call i64 @lazyc_readf(i64 %t0)
  store i64 %t1, i64* %lv_p_0
  %t2 = load i64, i64* %lv_p_0
  %t3 = add i64 0, 0
  %t5 = icmp eq i64 %t2, %t3
  %t4 = zext i1 %t5 to i64
  %t6 = icmp ne i64 %t4, 0
  br i1 %t6, label %L0, label %L2
L0:
  %t7 = add i64 0, 0
  ret i64 %t7
L3:
  br label %L2
L2:
  %t8 = add i64 0, 1
  ret i64 %t8
L4:
  ret i64 0
}

; --- string constants ---
@Lstr_0 = private constant [39 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 116, i8 104, i8 105, i8 115, i8 95, i8 100, i8 111, i8 101, i8 115, i8 95, i8 110, i8 111, i8 116, i8 95, i8 101, i8 120, i8 105, i8 115, i8 116, i8 95, i8 122, i8 122, i8 122, i8 95, i8 49, i8 50, i8 51, i8 52, i8 53, i8 46, i8 116, i8 120, i8 116, i8 0]

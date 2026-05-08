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
  %lv_ok_0 = alloca [1 x i8], align 8
  %t0 = ptrtoint [33 x i8]* @Lstr_0 to i64
  %t1 = ptrtoint [33 x i8]* @Lstr_1 to i64
  %t2 = call i64 @lazyc_writef(i64 %t0, i64 %t1)
  %t3 = trunc i64 %t2 to i8
  store i8 %t3, i8* %lv_ok_0
  %t5 = load i8, i8* %lv_ok_0
  %t4 = zext i8 %t5 to i64
  %t6 = icmp ne i64 %t4, 0
  br i1 %t6, label %L0, label %L2
L0:
  %t7 = add i64 0, 1
  ret i64 %t7
L3:
  br label %L2
L2:
  %t8 = add i64 0, 0
  ret i64 %t8
L4:
  ret i64 0
}

; --- string constants ---
@Lstr_0 = private constant [33 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 109, i8 121, i8 108, i8 97, i8 110, i8 103, i8 95, i8 116, i8 101, i8 115, i8 116, i8 95, i8 119, i8 114, i8 105, i8 116, i8 101, i8 102, i8 95, i8 108, i8 111, i8 110, i8 103, i8 46, i8 116, i8 120, i8 116, i8 0]
@Lstr_1 = private constant [30 x i8] [i8 108, i8 105, i8 110, i8 101, i8 32, i8 111, i8 110, i8 101, i8 10, i8 108, i8 105, i8 110, i8 101, i8 32, i8 116, i8 119, i8 111, i8 10, i8 108, i8 105, i8 110, i8 101, i8 32, i8 116, i8 104, i8 114, i8 101, i8 101, i8 10, i8 0]

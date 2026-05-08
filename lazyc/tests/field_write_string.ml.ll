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
  %lv_t_0 = alloca [16 x i8], align 8
  %t0 = bitcast [16 x i8]* %lv_t_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 16, i1 false)
  %t1 = ptrtoint [16 x i8]* %lv_t_0 to i64
  %t2 = add i64 0, 1
  %t3 = inttoptr i64 %t1 to i64*
  store i64 %t2, i64* %t3
  %t4 = ptrtoint [16 x i8]* %lv_t_0 to i64
  %t5 = add i64 %t4, 8
  %t6 = ptrtoint [6 x i8]* @Lstr_0 to i64
  %t7 = inttoptr i64 %t5 to i64*
  store i64 %t6, i64* %t7
  %t8 = ptrtoint [16 x i8]* %lv_t_0 to i64
  %t9 = add i64 %t8, 8
  %t10 = inttoptr i64 %t9 to i64*
  %t11 = load i64, i64* %t10
  call void @lazyc_print_string(i64 %t11)
  call void @lazyc_print_newline()
  %t12 = add i64 0, 0
  ret i64 %t12
L0:
  ret i64 0
}

; --- string constants ---
@Lstr_0 = private constant [6 x i8] [i8 104, i8 101, i8 108, i8 108, i8 111, i8 0]

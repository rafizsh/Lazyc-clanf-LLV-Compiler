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
  %lv_x_0 = alloca [8 x i8], align 8
  %lv_h_1 = alloca [8 x i8], align 8
  %lv_pp_2 = alloca [8 x i8], align 8
  %lv_got_3 = alloca [8 x i8], align 8
  %t0 = add i64 0, 7
  store i64 %t0, i64* %lv_x_0
  %t1 = bitcast [8 x i8]* %lv_h_1 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t1, i8 0, i64 8, i1 false)
  %t2 = ptrtoint [8 x i8]* %lv_h_1 to i64
  %t3 = ptrtoint [8 x i8]* %lv_x_0 to i64
  %t4 = inttoptr i64 %t2 to i64*
  store i64 %t3, i64* %t4
  %t5 = ptrtoint [8 x i8]* %lv_h_1 to i64
  store i64 %t5, i64* %lv_pp_2
  %t6 = load i64, i64* %lv_pp_2
  %t7 = inttoptr i64 %t6 to i64*
  %t8 = load i64, i64* %t7
  store i64 %t8, i64* %lv_got_3
  %t9 = load i64, i64* %lv_got_3
  %t10 = inttoptr i64 %t9 to i64*
  %t11 = load i64, i64* %t10
  ret i64 %t11
L0:
  ret i64 0
}


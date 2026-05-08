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

define i64 @never_called(i64 %arg0, i64 %arg1, i64 %arg2) {
entry:
  %lv_p_0 = alloca [8 x i8], align 8
  %lv_q_1 = alloca [8 x i8], align 8
  %lv_r_2 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_p_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = bitcast [8 x i8]* %lv_q_1 to i64*
  store i64 %arg1, i64* %t1
  %t2 = bitcast [8 x i8]* %lv_r_2 to i64*
  store i64 %arg2, i64* %t2
  %t3 = add i64 0, 0
  ret i64 %t3
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_p_0 = alloca [8 x i8], align 8
  %lv_q_1 = alloca [8 x i8], align 8
  %lv_pp_2 = alloca [8 x i8], align 8
  %t4 = bitcast [8 x i8]* %lv_p_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t4, i8 0, i64 8, i1 false)
  %t5 = bitcast [8 x i8]* %lv_q_1 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t5, i8 0, i64 8, i1 false)
  %t6 = bitcast [8 x i8]* %lv_pp_2 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t6, i8 0, i64 8, i1 false)
  %t7 = add i64 0, 99
  ret i64 %t7
L1:
  ret i64 0
}


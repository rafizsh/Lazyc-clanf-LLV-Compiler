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

define i64 @sum_two_boxes() {
entry:
  %lv_a_0 = alloca [8 x i8], align 8
  %lv_b_1 = alloca [8 x i8], align 8
  %lv_pa_2 = alloca [8 x i8], align 8
  %lv_pb_3 = alloca [8 x i8], align 8
  %lv_pal_4 = alloca [8 x i8], align 8
  %lv_pbl_5 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_a_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 8, i1 false)
  %t1 = bitcast [8 x i8]* %lv_b_1 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t1, i8 0, i64 8, i1 false)
  %t2 = ptrtoint [8 x i8]* %lv_a_0 to i64
  store i64 %t2, i64* %lv_pa_2
  %t3 = ptrtoint [8 x i8]* %lv_b_1 to i64
  store i64 %t3, i64* %lv_pb_3
  %t4 = load i64, i64* %lv_pa_2
  store i64 %t4, i64* %lv_pal_4
  %t5 = load i64, i64* %lv_pb_3
  store i64 %t5, i64* %lv_pbl_5
  %t6 = load i64, i64* %lv_pal_4
  %t7 = add i64 0, 3
  %t8 = inttoptr i64 %t6 to i64*
  store i64 %t7, i64* %t8
  %t9 = load i64, i64* %lv_pbl_5
  %t10 = add i64 0, 4
  %t11 = inttoptr i64 %t9 to i64*
  store i64 %t10, i64* %t11
  %t12 = ptrtoint [8 x i8]* %lv_a_0 to i64
  %t13 = inttoptr i64 %t12 to i64*
  %t14 = load i64, i64* %t13
  %t15 = ptrtoint [8 x i8]* %lv_b_1 to i64
  %t16 = inttoptr i64 %t15 to i64*
  %t17 = load i64, i64* %t16
  %t18 = add i64 %t14, %t17
  ret i64 %t18
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %t19 = call i64 @sum_two_boxes()
  ret i64 %t19
L1:
  ret i64 0
}


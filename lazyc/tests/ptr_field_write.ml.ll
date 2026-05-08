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

define i64 @set_y(i64 %arg0, i64 %arg1) {
entry:
  %lv_p_0 = alloca [8 x i8], align 8
  %lv_v_1 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_p_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = bitcast [8 x i8]* %lv_v_1 to i64*
  store i64 %arg1, i64* %t1
  %t2 = load i64, i64* %lv_p_0
  %t3 = add i64 %t2, 8
  %t4 = load i64, i64* %lv_v_1
  %t5 = inttoptr i64 %t3 to i64*
  store i64 %t4, i64* %t5
  %t6 = add i64 0, 0
  ret i64 %t6
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_pt_0 = alloca [16 x i8], align 8
  %t7 = bitcast [16 x i8]* %lv_pt_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t7, i8 0, i64 16, i1 false)
  %t8 = ptrtoint [16 x i8]* %lv_pt_0 to i64
  %t9 = add i64 0, 1
  %t10 = inttoptr i64 %t8 to i64*
  store i64 %t9, i64* %t10
  %t11 = ptrtoint [16 x i8]* %lv_pt_0 to i64
  %t12 = add i64 %t11, 8
  %t13 = add i64 0, 2
  %t14 = inttoptr i64 %t12 to i64*
  store i64 %t13, i64* %t14
  %t15 = ptrtoint [16 x i8]* %lv_pt_0 to i64
  %t16 = add i64 0, 99
  %t17 = call i64 @set_y(i64 %t15, i64 %t16)
  %t18 = ptrtoint [16 x i8]* %lv_pt_0 to i64
  %t19 = add i64 %t18, 8
  %t20 = inttoptr i64 %t19 to i64*
  %t21 = load i64, i64* %t20
  ret i64 %t21
L1:
  ret i64 0
}


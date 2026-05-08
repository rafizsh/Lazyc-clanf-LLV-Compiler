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

define i64 @add_via(i64 %arg0, i64 %arg1) {
entry:
  %lv_a_0 = alloca [8 x i8], align 8
  %lv_b_1 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_a_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = bitcast [8 x i8]* %lv_b_1 to i64*
  store i64 %arg1, i64* %t1
  %t2 = load i64, i64* %lv_a_0
  %t3 = inttoptr i64 %t2 to i64*
  %t4 = load i64, i64* %t3
  %t5 = load i64, i64* %lv_b_1
  %t6 = inttoptr i64 %t5 to i64*
  %t7 = load i64, i64* %t6
  %t8 = add i64 %t4, %t7
  ret i64 %t8
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_one_0 = alloca [8 x i8], align 8
  %lv_two_1 = alloca [8 x i8], align 8
  %t9 = bitcast [8 x i8]* %lv_one_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t9, i8 0, i64 8, i1 false)
  %t10 = bitcast [8 x i8]* %lv_two_1 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t10, i8 0, i64 8, i1 false)
  %t11 = ptrtoint [8 x i8]* %lv_one_0 to i64
  %t12 = add i64 0, 10
  %t13 = inttoptr i64 %t11 to i64*
  store i64 %t12, i64* %t13
  %t14 = ptrtoint [8 x i8]* %lv_two_1 to i64
  %t15 = add i64 0, 20
  %t16 = inttoptr i64 %t14 to i64*
  store i64 %t15, i64* %t16
  %t17 = ptrtoint [8 x i8]* %lv_one_0 to i64
  %t18 = ptrtoint [8 x i8]* %lv_two_1 to i64
  %t19 = call i64 @add_via(i64 %t17, i64 %t18)
  ret i64 %t19
L1:
  ret i64 0
}


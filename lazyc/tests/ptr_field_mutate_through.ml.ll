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

define i64 @bump(i64 %arg0) {
entry:
  %lv_n_0 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_n_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = load i64, i64* %lv_n_0
  %t2 = load i64, i64* %lv_n_0
  %t3 = inttoptr i64 %t2 to i64*
  %t4 = load i64, i64* %t3
  %t5 = add i64 0, 1
  %t6 = add i64 %t4, %t5
  %t7 = inttoptr i64 %t1 to i64*
  store i64 %t6, i64* %t7
  %t8 = add i64 0, 0
  ret i64 %t8
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_a_0 = alloca [16 x i8], align 8
  %t9 = bitcast [16 x i8]* %lv_a_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t9, i8 0, i64 16, i1 false)
  %t10 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t11 = add i64 0, 5
  %t12 = inttoptr i64 %t10 to i64*
  store i64 %t11, i64* %t12
  %t13 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t14 = add i64 %t13, 8
  %t15 = add i64 0, 0
  %t16 = inttoptr i64 %t14 to i64*
  store i64 %t15, i64* %t16
  %t17 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t18 = call i64 @bump(i64 %t17)
  %t19 = ptrtoint [16 x i8]* %lv_a_0 to i64
  %t20 = inttoptr i64 %t19 to i64*
  %t21 = load i64, i64* %t20
  ret i64 %t21
L1:
  ret i64 0
}


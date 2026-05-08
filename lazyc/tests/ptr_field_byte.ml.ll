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

define i64 @set_b(i64 %arg0, i64 %arg1) {
entry:
  %lv_p_0 = alloca [8 x i8], align 8
  %lv_v_1 = alloca [1 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_p_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = bitcast [1 x i8]* %lv_v_1 to i64*
  store i64 %arg1, i64* %t1
  %t2 = load i64, i64* %lv_p_0
  %t4 = load i8, i8* %lv_v_1
  %t3 = zext i8 %t4 to i64
  %t5 = inttoptr i64 %t2 to i8*
  %t6 = trunc i64 %t3 to i8
  store i8 %t6, i8* %t5
  %t7 = add i64 0, 0
  ret i64 %t7
L0:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_bag_0 = alloca [16 x i8], align 8
  %t8 = bitcast [16 x i8]* %lv_bag_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t8, i8 0, i64 16, i1 false)
  %t9 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t10 = add i64 0, 0
  %t12 = trunc i64 %t10 to i8
  %t11 = zext i8 %t12 to i64
  %t13 = inttoptr i64 %t9 to i8*
  %t14 = trunc i64 %t11 to i8
  store i8 %t14, i8* %t13
  %t15 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t16 = add i64 %t15, 8
  %t17 = add i64 0, 0
  %t18 = inttoptr i64 %t16 to i64*
  store i64 %t17, i64* %t18
  %t19 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t20 = add i64 0, 200
  %t22 = trunc i64 %t20 to i8
  %t21 = zext i8 %t22 to i64
  %t23 = call i64 @set_b(i64 %t19, i64 %t21)
  %t24 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t25 = inttoptr i64 %t24 to i8*
  %t26 = load i8, i8* %t25
  %t27 = zext i8 %t26 to i64
  %t29 = trunc i64 %t27 to i8
  %t28 = zext i8 %t29 to i64
  ret i64 %t28
L1:
  ret i64 0
}


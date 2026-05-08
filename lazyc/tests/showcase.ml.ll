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

define i64 @fact(i64 %arg0) {
entry:
  %lv_n_0 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_n_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = load i64, i64* %lv_n_0
  %t2 = add i64 0, 1
  %t4 = icmp sle i64 %t1, %t2
  %t3 = zext i1 %t4 to i64
  %t5 = icmp ne i64 %t3, 0
  br i1 %t5, label %L0, label %L2
L0:
  %t6 = add i64 0, 1
  ret i64 %t6
L3:
  br label %L2
L2:
  %t7 = load i64, i64* %lv_n_0
  %t8 = load i64, i64* %lv_n_0
  %t9 = add i64 0, 1
  %t10 = sub i64 %t8, %t9
  %t11 = call i64 @fact(i64 %t10)
  %t12 = mul i64 %t7, %t11
  ret i64 %t12
L4:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_i_0 = alloca [8 x i8], align 8
  %t13 = ptrtoint [11 x i8]* @Lcstr_0 to i64
  call void @lazyc_write_bytes(i64 %t13, i64 11)
  call void @lazyc_print_newline()
  %t14 = add i64 0, 1
  store i64 %t14, i64* %lv_i_0
  br label %L5
L5:
  %t15 = load i64, i64* %lv_i_0
  %t16 = add i64 0, 6
  %t18 = icmp sle i64 %t15, %t16
  %t17 = zext i1 %t18 to i64
  %t19 = icmp ne i64 %t17, 0
  br i1 %t19, label %L7, label %L8
L7:
  %t20 = ptrtoint [2 x i8]* @Lcstr_1 to i64
  call void @lazyc_write_bytes(i64 %t20, i64 2)
  %t21 = load i64, i64* %lv_i_0
  call void @lazyc_print_long(i64 %t21)
  %t22 = ptrtoint [4 x i8]* @Lcstr_2 to i64
  call void @lazyc_write_bytes(i64 %t22, i64 4)
  %t23 = load i64, i64* %lv_i_0
  %t24 = call i64 @fact(i64 %t23)
  call void @lazyc_print_long(i64 %t24)
  call void @lazyc_print_newline()
  br label %L6
L6:
  %t25 = load i64, i64* %lv_i_0
  %t26 = add i64 0, 1
  %t27 = add i64 %t25, %t26
  store i64 %t27, i64* %lv_i_0
  br label %L5
L8:
  %t28 = ptrtoint [5 x i8]* @Lcstr_3 to i64
  call void @lazyc_write_bytes(i64 %t28, i64 5)
  call void @lazyc_print_newline()
  %t29 = add i64 0, 0
  ret i64 %t29
L9:
  ret i64 0
}

; --- string constants ---
@Lcstr_0 = private constant [11 x i8] [i8 70, i8 97, i8 99, i8 116, i8 111, i8 114, i8 105, i8 97, i8 108, i8 115, i8 58]
@Lcstr_1 = private constant [2 x i8] [i8 32, i8 32]
@Lcstr_2 = private constant [4 x i8] [i8 33, i8 32, i8 61, i8 32]
@Lcstr_3 = private constant [5 x i8] [i8 100, i8 111, i8 110, i8 101, i8 33]

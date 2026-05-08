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
  %lv_n_0 = alloca [8 x i8], align 8
  %lv_i_1 = alloca [8 x i8], align 8
  %lv_a_2 = alloca [8 x i8], align 8
  %t0 = call i64 @lazyc_argc()
  store i64 %t0, i64* %lv_n_0
  %t1 = add i64 0, 0
  store i64 %t1, i64* %lv_i_1
  br label %L0
L0:
  %t2 = load i64, i64* %lv_i_1
  %t3 = load i64, i64* %lv_n_0
  %t5 = icmp slt i64 %t2, %t3
  %t4 = zext i1 %t5 to i64
  %t6 = icmp ne i64 %t4, 0
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load i64, i64* %lv_i_1
  %t8 = call i64 @lazyc_argv(i64 %t7)
  store i64 %t8, i64* %lv_a_2
  %t9 = load i64, i64* %lv_a_2
  %t10 = add i64 0, 0
  %t12 = icmp eq i64 %t9, %t10
  %t11 = zext i1 %t12 to i64
  %t13 = icmp ne i64 %t11, 0
  br i1 %t13, label %L3, label %L4
L3:
  %t14 = ptrtoint [5 x i8]* @Lcstr_0 to i64
  call void @lazyc_write_bytes(i64 %t14, i64 5)
  %t15 = load i64, i64* %lv_i_1
  call void @lazyc_print_long(i64 %t15)
  %t16 = ptrtoint [10 x i8]* @Lcstr_1 to i64
  call void @lazyc_write_bytes(i64 %t16, i64 10)
  call void @lazyc_print_newline()
  br label %L5
L4:
  %t17 = ptrtoint [5 x i8]* @Lcstr_2 to i64
  call void @lazyc_write_bytes(i64 %t17, i64 5)
  %t18 = load i64, i64* %lv_i_1
  call void @lazyc_print_long(i64 %t18)
  %t19 = ptrtoint [4 x i8]* @Lcstr_3 to i64
  call void @lazyc_write_bytes(i64 %t19, i64 4)
  %t20 = load i64, i64* %lv_a_2
  call void @lazyc_print_string(i64 %t20)
  call void @lazyc_print_newline()
  br label %L5
L5:
  %t21 = load i64, i64* %lv_i_1
  %t22 = add i64 0, 1
  %t23 = add i64 %t21, %t22
  store i64 %t23, i64* %lv_i_1
  br label %L0
L2:
  %t24 = add i64 0, 0
  ret i64 %t24
L6:
  ret i64 0
}

; --- string constants ---
@Lcstr_0 = private constant [5 x i8] [i8 97, i8 114, i8 103, i8 118, i8 91]
@Lcstr_1 = private constant [10 x i8] [i8 93, i8 32, i8 61, i8 32, i8 40, i8 110, i8 117, i8 108, i8 108, i8 41]
@Lcstr_2 = private constant [5 x i8] [i8 97, i8 114, i8 103, i8 118, i8 91]
@Lcstr_3 = private constant [4 x i8] [i8 93, i8 32, i8 61, i8 32]

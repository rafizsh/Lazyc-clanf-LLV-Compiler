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

define i64 @ml_strlen(i64 %arg0) {
entry:
  %lv_s_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %lv_p_2 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_s_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = load i64, i64* %lv_s_0
  %t2 = add i64 0, 0
  %t4 = icmp eq i64 %t1, %t2
  %t3 = zext i1 %t4 to i64
  %t5 = icmp ne i64 %t3, 0
  br i1 %t5, label %L0, label %L2
L0:
  %t6 = add i64 0, 0
  ret i64 %t6
L3:
  br label %L2
L2:
  %t7 = add i64 0, 0
  store i64 %t7, i64* %lv_n_1
  %t8 = load i64, i64* %lv_s_0
  store i64 %t8, i64* %lv_p_2
  br label %L4
L4:
  %t9 = load i64, i64* %lv_p_2
  %t10 = inttoptr i64 %t9 to i8*
  %t11 = load i8, i8* %t10
  %t12 = zext i8 %t11 to i64
  %t13 = add i64 0, 0
  %t15 = trunc i64 %t13 to i8
  %t14 = zext i8 %t15 to i64
  %t17 = icmp ne i64 %t12, %t14
  %t16 = zext i1 %t17 to i64
  %t18 = icmp ne i64 %t16, 0
  br i1 %t18, label %L5, label %L6
L5:
  %t19 = load i64, i64* %lv_n_1
  %t20 = add i64 0, 1
  %t21 = add i64 %t19, %t20
  store i64 %t21, i64* %lv_n_1
  %t22 = load i64, i64* %lv_p_2
  %t23 = add i64 0, 1
  %t24 = add i64 %t22, %t23
  store i64 %t24, i64* %lv_p_2
  br label %L4
L6:
  %t25 = load i64, i64* %lv_n_1
  ret i64 %t25
L7:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_p_0 = alloca [8 x i8], align 8
  %t26 = add i64 0, 0
  %t27 = call i64 @lazyc_argv(i64 %t26)
  store i64 %t27, i64* %lv_p_0
  %t28 = load i64, i64* %lv_p_0
  %t29 = add i64 0, 0
  %t31 = icmp eq i64 %t28, %t29
  %t30 = zext i1 %t31 to i64
  %t32 = icmp ne i64 %t30, 0
  br i1 %t32, label %L8, label %L10
L8:
  %t33 = add i64 0, 1
  ret i64 %t33
L11:
  br label %L10
L10:
  %t34 = load i64, i64* %lv_p_0
  %t35 = call i64 @ml_strlen(i64 %t34)
  %t36 = add i64 0, 0
  %t38 = icmp eq i64 %t35, %t36
  %t37 = zext i1 %t38 to i64
  %t39 = icmp ne i64 %t37, 0
  br i1 %t39, label %L12, label %L14
L12:
  %t40 = add i64 0, 2
  ret i64 %t40
L15:
  br label %L14
L14:
  %t41 = add i64 0, 0
  ret i64 %t41
L16:
  ret i64 0
}


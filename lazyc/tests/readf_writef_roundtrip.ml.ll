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
  %lv_ok1_0 = alloca [1 x i8], align 8
  %lv_contents_1 = alloca [8 x i8], align 8
  %lv_ok2_2 = alloca [1 x i8], align 8
  %lv_again_3 = alloca [8 x i8], align 8
  %t0 = ptrtoint [26 x i8]* @Lstr_0 to i64
  %t1 = ptrtoint [16 x i8]* @Lstr_1 to i64
  %t2 = call i64 @lazyc_writef(i64 %t0, i64 %t1)
  %t3 = trunc i64 %t2 to i8
  store i8 %t3, i8* %lv_ok1_0
  %t5 = load i8, i8* %lv_ok1_0
  %t4 = zext i8 %t5 to i64
  %t7 = icmp eq i64 %t4, 0
  %t6 = zext i1 %t7 to i64
  %t8 = icmp ne i64 %t6, 0
  br i1 %t8, label %L0, label %L2
L0:
  %t9 = add i64 0, 1
  %t10 = call i64 @lazyc_exit(i64 %t9)
  br label %L2
L2:
  %t11 = ptrtoint [26 x i8]* @Lstr_2 to i64
  %t12 = call i64 @lazyc_readf(i64 %t11)
  store i64 %t12, i64* %lv_contents_1
  %t13 = load i64, i64* %lv_contents_1
  %t14 = add i64 0, 0
  %t16 = icmp eq i64 %t13, %t14
  %t15 = zext i1 %t16 to i64
  %t17 = icmp ne i64 %t15, 0
  br i1 %t17, label %L3, label %L5
L3:
  %t18 = add i64 0, 2
  %t19 = call i64 @lazyc_exit(i64 %t18)
  br label %L5
L5:
  %t20 = ptrtoint [26 x i8]* @Lstr_3 to i64
  %t21 = load i64, i64* %lv_contents_1
  %t22 = call i64 @lazyc_writef(i64 %t20, i64 %t21)
  %t23 = trunc i64 %t22 to i8
  store i8 %t23, i8* %lv_ok2_2
  %t25 = load i8, i8* %lv_ok2_2
  %t24 = zext i8 %t25 to i64
  %t27 = icmp eq i64 %t24, 0
  %t26 = zext i1 %t27 to i64
  %t28 = icmp ne i64 %t26, 0
  br i1 %t28, label %L6, label %L8
L6:
  %t29 = add i64 0, 3
  %t30 = call i64 @lazyc_exit(i64 %t29)
  br label %L8
L8:
  %t31 = ptrtoint [26 x i8]* @Lstr_4 to i64
  %t32 = call i64 @lazyc_readf(i64 %t31)
  store i64 %t32, i64* %lv_again_3
  %t33 = load i64, i64* %lv_again_3
  %t34 = add i64 0, 0
  %t36 = icmp eq i64 %t33, %t34
  %t35 = zext i1 %t36 to i64
  %t37 = icmp ne i64 %t35, 0
  br i1 %t37, label %L9, label %L11
L9:
  %t38 = add i64 0, 4
  %t39 = call i64 @lazyc_exit(i64 %t38)
  br label %L11
L11:
  %t40 = load i64, i64* %lv_again_3
  call void @lazyc_print_string(i64 %t40)
  %t41 = load i64, i64* %lv_contents_1
  %t42 = call i64 @lazyc_free(i64 %t41)
  %t43 = load i64, i64* %lv_again_3
  %t44 = call i64 @lazyc_free(i64 %t43)
  %t45 = add i64 0, 0
  ret i64 %t45
L12:
  ret i64 0
}

; --- string constants ---
@Lstr_0 = private constant [26 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 109, i8 121, i8 108, i8 97, i8 110, i8 103, i8 95, i8 116, i8 101, i8 115, i8 116, i8 95, i8 114, i8 116, i8 95, i8 49, i8 46, i8 116, i8 120, i8 116, i8 0]
@Lstr_1 = private constant [15 x i8] [i8 114, i8 111, i8 117, i8 110, i8 100, i8 45, i8 116, i8 114, i8 105, i8 112, i8 32, i8 111, i8 107, i8 10, i8 0]
@Lstr_2 = private constant [26 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 109, i8 121, i8 108, i8 97, i8 110, i8 103, i8 95, i8 116, i8 101, i8 115, i8 116, i8 95, i8 114, i8 116, i8 95, i8 49, i8 46, i8 116, i8 120, i8 116, i8 0]
@Lstr_3 = private constant [26 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 109, i8 121, i8 108, i8 97, i8 110, i8 103, i8 95, i8 116, i8 101, i8 115, i8 116, i8 95, i8 114, i8 116, i8 95, i8 50, i8 46, i8 116, i8 120, i8 116, i8 0]
@Lstr_4 = private constant [26 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 109, i8 121, i8 108, i8 97, i8 110, i8 103, i8 95, i8 116, i8 101, i8 115, i8 116, i8 95, i8 114, i8 116, i8 95, i8 50, i8 46, i8 116, i8 120, i8 116, i8 0]

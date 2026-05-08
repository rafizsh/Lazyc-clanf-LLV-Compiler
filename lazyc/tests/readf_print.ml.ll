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
  %lv_msg_0 = alloca [8 x i8], align 8
  %lv_ok_1 = alloca [1 x i8], align 8
  %lv_got_2 = alloca [8 x i8], align 8
  %t0 = ptrtoint [14 x i8]* @Lstr_0 to i64
  store i64 %t0, i64* %lv_msg_0
  %t1 = ptrtoint [33 x i8]* @Lstr_1 to i64
  %t2 = load i64, i64* %lv_msg_0
  %t3 = call i64 @lazyc_writef(i64 %t1, i64 %t2)
  %t4 = trunc i64 %t3 to i8
  store i8 %t4, i8* %lv_ok_1
  %t6 = load i8, i8* %lv_ok_1
  %t5 = zext i8 %t6 to i64
  %t8 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t8 to i64
  %t9 = icmp ne i64 %t7, 0
  br i1 %t9, label %L0, label %L2
L0:
  %t10 = add i64 0, 1
  %t11 = call i64 @lazyc_exit(i64 %t10)
  br label %L2
L2:
  %t12 = ptrtoint [33 x i8]* @Lstr_2 to i64
  %t13 = call i64 @lazyc_readf(i64 %t12)
  store i64 %t13, i64* %lv_got_2
  %t14 = load i64, i64* %lv_got_2
  %t15 = add i64 0, 0
  %t17 = icmp eq i64 %t14, %t15
  %t16 = zext i1 %t17 to i64
  %t18 = icmp ne i64 %t16, 0
  br i1 %t18, label %L3, label %L5
L3:
  %t19 = add i64 0, 2
  %t20 = call i64 @lazyc_exit(i64 %t19)
  br label %L5
L5:
  %t21 = load i64, i64* %lv_got_2
  call void @lazyc_print_string(i64 %t21)
  %t22 = load i64, i64* %lv_got_2
  %t23 = call i64 @lazyc_free(i64 %t22)
  %t24 = add i64 0, 0
  ret i64 %t24
L6:
  ret i64 0
}

; --- string constants ---
@Lstr_0 = private constant [13 x i8] [i8 104, i8 101, i8 108, i8 108, i8 111, i8 32, i8 119, i8 111, i8 114, i8 108, i8 100, i8 10, i8 0]
@Lstr_1 = private constant [33 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 109, i8 121, i8 108, i8 97, i8 110, i8 103, i8 95, i8 116, i8 101, i8 115, i8 116, i8 95, i8 114, i8 101, i8 97, i8 100, i8 102, i8 95, i8 112, i8 114, i8 105, i8 110, i8 116, i8 46, i8 116, i8 120, i8 116, i8 0]
@Lstr_2 = private constant [33 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 109, i8 121, i8 108, i8 97, i8 110, i8 103, i8 95, i8 116, i8 101, i8 115, i8 116, i8 95, i8 114, i8 101, i8 97, i8 100, i8 102, i8 95, i8 112, i8 114, i8 105, i8 110, i8 116, i8 46, i8 116, i8 120, i8 116, i8 0]

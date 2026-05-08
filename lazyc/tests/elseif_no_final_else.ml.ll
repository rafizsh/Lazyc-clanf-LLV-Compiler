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

define i64 @pick(i64 %arg0) {
entry:
  %lv_x_0 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_x_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = load i64, i64* %lv_x_0
  %t2 = add i64 0, 1
  %t4 = icmp eq i64 %t1, %t2
  %t3 = zext i1 %t4 to i64
  %t5 = icmp ne i64 %t3, 0
  br i1 %t5, label %L0, label %L1
L0:
  %t6 = add i64 0, 100
  ret i64 %t6
L3:
  br label %L2
L1:
  %t7 = load i64, i64* %lv_x_0
  %t8 = add i64 0, 2
  %t10 = icmp eq i64 %t7, %t8
  %t9 = zext i1 %t10 to i64
  %t11 = icmp ne i64 %t9, 0
  br i1 %t11, label %L4, label %L5
L4:
  %t12 = add i64 0, 200
  ret i64 %t12
L7:
  br label %L6
L5:
  %t13 = load i64, i64* %lv_x_0
  %t14 = add i64 0, 3
  %t16 = icmp eq i64 %t13, %t14
  %t15 = zext i1 %t16 to i64
  %t17 = icmp ne i64 %t15, 0
  br i1 %t17, label %L8, label %L10
L8:
  %t18 = add i64 0, 7
  ret i64 %t18
L11:
  br label %L10
L10:
  br label %L6
L6:
  br label %L2
L2:
  %t19 = add i64 0, 0
  ret i64 %t19
L12:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %t20 = add i64 0, 3
  %t21 = call i64 @pick(i64 %t20)
  ret i64 %t21
L13:
  ret i64 0
}


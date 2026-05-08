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

define i64 @fib(i64 %arg0) {
entry:
  %lv_n_0 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_n_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = load i64, i64* %lv_n_0
  %t2 = add i64 0, 2
  %t4 = icmp slt i64 %t1, %t2
  %t3 = zext i1 %t4 to i64
  %t5 = icmp ne i64 %t3, 0
  br i1 %t5, label %L0, label %L2
L0:
  %t6 = load i64, i64* %lv_n_0
  ret i64 %t6
L3:
  br label %L2
L2:
  %t7 = load i64, i64* %lv_n_0
  %t8 = add i64 0, 1
  %t9 = sub i64 %t7, %t8
  %t10 = call i64 @fib(i64 %t9)
  %t11 = load i64, i64* %lv_n_0
  %t12 = add i64 0, 2
  %t13 = sub i64 %t11, %t12
  %t14 = call i64 @fib(i64 %t13)
  %t15 = add i64 %t10, %t14
  ret i64 %t15
L4:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %t16 = add i64 0, 11
  %t17 = call i64 @fib(i64 %t16)
  ret i64 %t17
L5:
  ret i64 0
}


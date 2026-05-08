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

define i64 @double_it(i64 %arg0) {
entry:
  %lv_x_0 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_x_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = load i64, i64* %lv_x_0
  %t2 = load i64, i64* %lv_x_0
  %t3 = add i64 %t1, %t2
  ret i64 %t3
L0:
  ret i64 0
}

define i64 @triple_it(i64 %arg0) {
entry:
  %lv_x_0 = alloca [8 x i8], align 8
  %t4 = bitcast [8 x i8]* %lv_x_0 to i64*
  store i64 %arg0, i64* %t4
  %t5 = load i64, i64* %lv_x_0
  %t6 = load i64, i64* %lv_x_0
  %t7 = add i64 %t5, %t6
  %t8 = load i64, i64* %lv_x_0
  %t9 = add i64 %t7, %t8
  ret i64 %t9
L1:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %t10 = add i64 0, 4
  %t11 = call i64 @triple_it(i64 %t10)
  %t12 = call i64 @double_it(i64 %t11)
  ret i64 %t12
L2:
  ret i64 0
}


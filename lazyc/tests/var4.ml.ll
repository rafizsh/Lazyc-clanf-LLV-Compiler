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
  %lv_acc_0 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_acc_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 8, i1 false)
  %t1 = add i64 0, 1
  store i64 %t1, i64* %lv_acc_0
  %t2 = load i64, i64* %lv_acc_0
  %t3 = add i64 0, 2
  %t4 = add i64 %t2, %t3
  store i64 %t4, i64* %lv_acc_0
  %t5 = load i64, i64* %lv_acc_0
  %t6 = add i64 0, 3
  %t7 = add i64 %t5, %t6
  store i64 %t7, i64* %lv_acc_0
  %t8 = load i64, i64* %lv_acc_0
  %t9 = add i64 0, 4
  %t10 = add i64 %t8, %t9
  store i64 %t10, i64* %lv_acc_0
  %t11 = load i64, i64* %lv_acc_0
  ret i64 %t11
L0:
  ret i64 0
}


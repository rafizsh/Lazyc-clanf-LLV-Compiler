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
  %lv_x_0 = alloca [8 x i8], align 8
  %t0 = add i64 0, 42
  store i64 %t0, i64* %lv_x_0
  br label %L0
L0:
  %t1 = add i64 0, 0
  %t2 = icmp ne i64 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i64, i64* %lv_x_0
  %t4 = add i64 0, 1
  %t5 = add i64 %t3, %t4
  store i64 %t5, i64* %lv_x_0
  br label %L0
L2:
  %t6 = load i64, i64* %lv_x_0
  ret i64 %t6
L3:
  ret i64 0
}


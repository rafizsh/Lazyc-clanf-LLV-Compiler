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
  %lv_small_0 = alloca [8 x i8], align 8
  %lv_big_1 = alloca [8 x i8], align 8
  %t0 = add i64 0, 1
  store i64 %t0, i64* %lv_small_0
  %t1 = add i64 0, 1000000
  store i64 %t1, i64* %lv_big_1
  %t2 = load i64, i64* %lv_small_0
  %t3 = load i64, i64* %lv_big_1
  %t5 = icmp ult i64 %t2, %t3
  %t4 = zext i1 %t5 to i64
  %t6 = icmp ne i64 %t4, 0
  br i1 %t6, label %L0, label %L2
L0:
  %t7 = add i64 0, 1
  ret i64 %t7
L3:
  br label %L2
L2:
  %t8 = add i64 0, 0
  ret i64 %t8
L4:
  ret i64 0
}


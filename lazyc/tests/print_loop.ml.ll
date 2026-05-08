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
  %lv_i_0 = alloca [8 x i8], align 8
  %t0 = add i64 0, 1
  store i64 %t0, i64* %lv_i_0
  br label %L0
L0:
  %t1 = load i64, i64* %lv_i_0
  %t2 = add i64 0, 5
  %t4 = icmp sle i64 %t1, %t2
  %t3 = zext i1 %t4 to i64
  %t5 = icmp ne i64 %t3, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i64, i64* %lv_i_0
  call void @lazyc_print_long(i64 %t6)
  call void @lazyc_print_newline()
  br label %L1
L1:
  %t7 = load i64, i64* %lv_i_0
  %t8 = add i64 0, 1
  %t9 = add i64 %t7, %t8
  store i64 %t9, i64* %lv_i_0
  br label %L0
L3:
  %t10 = add i64 0, 0
  ret i64 %t10
L4:
  ret i64 0
}


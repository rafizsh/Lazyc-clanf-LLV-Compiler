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
  %lv_fact_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %t0 = add i64 0, 1
  store i64 %t0, i64* %lv_fact_0
  %t1 = add i64 0, 5
  store i64 %t1, i64* %lv_n_1
  br label %L0
L0:
  %t2 = load i64, i64* %lv_n_1
  %t3 = add i64 0, 0
  %t5 = icmp sgt i64 %t2, %t3
  %t4 = zext i1 %t5 to i64
  %t6 = icmp ne i64 %t4, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i64, i64* %lv_fact_0
  %t8 = load i64, i64* %lv_n_1
  %t9 = mul i64 %t7, %t8
  store i64 %t9, i64* %lv_fact_0
  br label %L1
L1:
  %t10 = load i64, i64* %lv_n_1
  %t11 = add i64 0, 1
  %t12 = sub i64 %t10, %t11
  store i64 %t12, i64* %lv_n_1
  br label %L0
L3:
  %t13 = load i64, i64* %lv_fact_0
  ret i64 %t13
L4:
  ret i64 0
}


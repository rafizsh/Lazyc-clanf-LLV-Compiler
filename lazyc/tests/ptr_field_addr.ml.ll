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
  %lv_pt_0 = alloca [16 x i8], align 8
  %lv_p_1 = alloca [8 x i8], align 8
  %lv_a_2 = alloca [8 x i8], align 8
  %lv_b_3 = alloca [8 x i8], align 8
  %t0 = bitcast [16 x i8]* %lv_pt_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 16, i1 false)
  %t1 = ptrtoint [16 x i8]* %lv_pt_0 to i64
  store i64 %t1, i64* %lv_p_1
  %t2 = load i64, i64* %lv_p_1
  %t3 = add i64 %t2, 8
  store i64 %t3, i64* %lv_a_2
  %t4 = ptrtoint [16 x i8]* %lv_pt_0 to i64
  %t5 = add i64 %t4, 8
  store i64 %t5, i64* %lv_b_3
  %t6 = load i64, i64* %lv_a_2
  %t7 = load i64, i64* %lv_b_3
  %t9 = icmp eq i64 %t6, %t7
  %t8 = zext i1 %t9 to i64
  %t10 = icmp ne i64 %t8, 0
  br i1 %t10, label %L0, label %L2
L0:
  %t11 = add i64 0, 1
  ret i64 %t11
L3:
  br label %L2
L2:
  %t12 = add i64 0, 0
  ret i64 %t12
L4:
  ret i64 0
}


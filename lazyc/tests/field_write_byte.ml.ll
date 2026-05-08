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
  %lv_bag_0 = alloca [16 x i8], align 8
  %t0 = bitcast [16 x i8]* %lv_bag_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 16, i1 false)
  %t1 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t2 = add i64 0, 200
  %t4 = trunc i64 %t2 to i8
  %t3 = zext i8 %t4 to i64
  %t5 = inttoptr i64 %t1 to i8*
  %t6 = trunc i64 %t3 to i8
  store i8 %t6, i8* %t5
  %t7 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t8 = add i64 %t7, 8
  %t9 = add i64 0, 0
  %t10 = inttoptr i64 %t8 to i64*
  store i64 %t9, i64* %t10
  %t11 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t12 = inttoptr i64 %t11 to i8*
  %t13 = load i8, i8* %t12
  %t14 = zext i8 %t13 to i64
  %t16 = trunc i64 %t14 to i8
  %t15 = zext i8 %t16 to i64
  ret i64 %t15
L0:
  ret i64 0
}


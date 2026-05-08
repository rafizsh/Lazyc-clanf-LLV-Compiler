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
  %lv_pb_1 = alloca [8 x i8], align 8
  %lv_raw_2 = alloca [8 x i8], align 8
  %t0 = bitcast [16 x i8]* %lv_bag_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 16, i1 false)
  %t1 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  store i64 %t1, i64* %lv_pb_1
  %t2 = load i64, i64* %lv_pb_1
  store i64 %t2, i64* %lv_raw_2
  %t3 = load i64, i64* %lv_raw_2
  %t4 = add i64 0, 200
  %t6 = trunc i64 %t4 to i8
  %t5 = zext i8 %t6 to i64
  %t7 = inttoptr i64 %t3 to i8*
  %t8 = trunc i64 %t5 to i8
  store i8 %t8, i8* %t7
  %t9 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t10 = inttoptr i64 %t9 to i8*
  %t11 = load i8, i8* %t10
  %t12 = zext i8 %t11 to i64
  %t14 = trunc i64 %t12 to i8
  %t13 = zext i8 %t14 to i64
  ret i64 %t13
L0:
  ret i64 0
}


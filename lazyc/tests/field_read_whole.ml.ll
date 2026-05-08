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
  %lv_pw_2 = alloca [8 x i8], align 8
  %t0 = bitcast [16 x i8]* %lv_bag_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t0, i8 0, i64 16, i1 false)
  %t1 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  store i64 %t1, i64* %lv_pb_1
  %t2 = load i64, i64* %lv_pb_1
  store i64 %t2, i64* %lv_pw_2
  %t3 = load i64, i64* %lv_pw_2
  %t4 = add i64 0, 99
  %t5 = inttoptr i64 %t3 to i32*
  %t6 = trunc i64 %t4 to i32
  store i32 %t6, i32* %t5
  %t7 = ptrtoint [16 x i8]* %lv_bag_0 to i64
  %t8 = inttoptr i64 %t7 to i32*
  %t9 = load i32, i32* %t8
  %t10 = sext i32 %t9 to i64
  %t12 = trunc i64 %t10 to i32
  %t11 = sext i32 %t12 to i64
  ret i64 %t11
L0:
  ret i64 0
}


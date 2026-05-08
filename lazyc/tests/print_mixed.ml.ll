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
  %lv_c_0 = alloca [1 x i8], align 8
  %lv_i_1 = alloca [2 x i8], align 8
  %lv_l_2 = alloca [8 x i8], align 8
  %lv_s_3 = alloca [8 x i8], align 8
  %t0 = add i64 0, 65
  %t1 = trunc i64 %t0 to i8
  store i8 %t1, i8* %lv_c_0
  %t2 = add i64 0, 300
  %t3 = trunc i64 %t2 to i16
  store i16 %t3, i16* %lv_i_1
  %t4 = add i64 0, 1000000
  store i64 %t4, i64* %lv_l_2
  %t5 = ptrtoint [3 x i8]* @Lstr_0 to i64
  store i64 %t5, i64* %lv_s_3
  %t6 = ptrtoint [5 x i8]* @Lcstr_0 to i64
  call void @lazyc_write_bytes(i64 %t6, i64 5)
  %t8 = load i8, i8* %lv_c_0
  %t7 = zext i8 %t8 to i64
  call void @lazyc_print_char(i64 %t7)
  %t9 = ptrtoint [5 x i8]* @Lcstr_1 to i64
  call void @lazyc_write_bytes(i64 %t9, i64 5)
  %t11 = load i16, i16* %lv_i_1
  %t10 = sext i16 %t11 to i64
  call void @lazyc_print_int16(i64 %t10)
  %t12 = ptrtoint [6 x i8]* @Lcstr_2 to i64
  call void @lazyc_write_bytes(i64 %t12, i64 6)
  %t13 = load i64, i64* %lv_l_2
  call void @lazyc_print_long(i64 %t13)
  %t14 = ptrtoint [5 x i8]* @Lcstr_3 to i64
  call void @lazyc_write_bytes(i64 %t14, i64 5)
  %t15 = load i64, i64* %lv_s_3
  call void @lazyc_print_string(i64 %t15)
  call void @lazyc_print_newline()
  %t16 = add i64 0, 0
  ret i64 %t16
L0:
  ret i64 0
}

; --- string constants ---
@Lstr_0 = private constant [3 x i8] [i8 104, i8 105, i8 0]
@Lcstr_0 = private constant [5 x i8] [i8 99, i8 104, i8 97, i8 114, i8 61]
@Lcstr_1 = private constant [5 x i8] [i8 32, i8 105, i8 110, i8 116, i8 61]
@Lcstr_2 = private constant [6 x i8] [i8 32, i8 108, i8 111, i8 110, i8 103, i8 61]
@Lcstr_3 = private constant [5 x i8] [i8 32, i8 115, i8 116, i8 114, i8 61]

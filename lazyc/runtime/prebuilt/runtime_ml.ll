; lazyc LLVM IR — auto-generated
target triple = "x86_64-pc-linux-gnu"

declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1)

declare i64 @lazyc_argc(...)
declare i64 @lazyc_argv(...)
declare i64 @lazyc_sys_read(i64, i64, i64)
declare i64 @lazyc_sys_write(i64, i64, i64)
declare i64 @lazyc_sys_open(i64, i64, i64)
declare i64 @lazyc_sys_close(i64)
declare i64 @lazyc_sys_stat(i64, i64)
declare i64 @lazyc_sys_mmap(i64, i64, i64, i64, i64, i64)
declare i64 @lazyc_sys_munmap(i64, i64)
declare i64 @lazyc_sys_exit(i64)

define i64 @lazyc_exit(i64 %arg0) {
entry:
  %lv_code_0 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_code_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = load i64, i64* %lv_code_0
  %t2 = call i64 @lazyc_sys_exit(i64 %t1)
  %t3 = add i64 0, 0
  ret i64 %t3
L0:
  ret i64 0
}

define i64 @lazyc_alloc(i64 %arg0) {
entry:
  %lv_n_0 = alloca [8 x i8], align 8
  %lv_total_1 = alloca [8 x i8], align 8
  %lv_region_2 = alloca [8 x i8], align 8
  %lv_region_l_3 = alloca [8 x i8], align 8
  %lv_hdr_4 = alloca [8 x i8], align 8
  %t4 = bitcast [8 x i8]* %lv_n_0 to i64*
  store i64 %arg0, i64* %t4
  %t5 = load i64, i64* %lv_n_0
  %t6 = add i64 0, 8
  %t7 = add i64 %t5, %t6
  %t8 = add i64 0, 4095
  %t9 = add i64 %t7, %t8
  store i64 %t9, i64* %lv_total_1
  %t10 = load i64, i64* %lv_total_1
  %t11 = load i64, i64* %lv_total_1
  %t12 = load i64, i64* %lv_total_1
  %t13 = add i64 0, 4096
  %t14 = sdiv i64 %t12, %t13
  %t15 = add i64 0, 4096
  %t16 = mul i64 %t14, %t15
  %t17 = sub i64 %t11, %t16
  %t18 = sub i64 %t10, %t17
  store i64 %t18, i64* %lv_total_1
  %t19 = add i64 0, 0
  %t20 = load i64, i64* %lv_total_1
  %t21 = add i64 0, 3
  %t22 = add i64 0, 34
  %t23 = add i64 0, -1
  %t24 = add i64 0, 0
  %t25 = call i64 @lazyc_sys_mmap(i64 %t19, i64 %t20, i64 %t21, i64 %t22, i64 %t23, i64 %t24)
  store i64 %t25, i64* %lv_region_2
  %t26 = load i64, i64* %lv_region_2
  store i64 %t26, i64* %lv_region_l_3
  %t27 = load i64, i64* %lv_region_l_3
  %t28 = add i64 0, 0
  %t30 = icmp slt i64 %t27, %t28
  %t29 = zext i1 %t30 to i64
  %t31 = icmp ne i64 %t29, 0
  br i1 %t31, label %L1, label %L3
L1:
  %t32 = load i64, i64* %lv_region_l_3
  %t33 = add i64 0, -4096
  %t35 = icmp sgt i64 %t32, %t33
  %t34 = zext i1 %t35 to i64
  %t36 = icmp ne i64 %t34, 0
  br i1 %t36, label %L4, label %L6
L4:
  %t37 = add i64 0, 0
  ret i64 %t37
L7:
  br label %L6
L6:
  br label %L3
L3:
  %t38 = load i64, i64* %lv_region_2
  store i64 %t38, i64* %lv_hdr_4
  %t39 = load i64, i64* %lv_hdr_4
  %t40 = load i64, i64* %lv_total_1
  %t41 = inttoptr i64 %t39 to i64*
  store i64 %t40, i64* %t41
  %t42 = load i64, i64* %lv_region_2
  %t43 = add i64 0, 8
  %t44 = add i64 %t42, %t43
  ret i64 %t44
L8:
  ret i64 0
}

define i64 @lazyc_free(i64 %arg0) {
entry:
  %lv_p_0 = alloca [8 x i8], align 8
  %lv_region_1 = alloca [8 x i8], align 8
  %lv_hdr_2 = alloca [8 x i8], align 8
  %lv_total_3 = alloca [8 x i8], align 8
  %lv_rc_4 = alloca [8 x i8], align 8
  %t45 = bitcast [8 x i8]* %lv_p_0 to i64*
  store i64 %arg0, i64* %t45
  %t46 = load i64, i64* %lv_p_0
  %t47 = add i64 0, 0
  %t49 = icmp eq i64 %t46, %t47
  %t48 = zext i1 %t49 to i64
  %t50 = icmp ne i64 %t48, 0
  br i1 %t50, label %L9, label %L11
L9:
  %t51 = add i64 0, 0
  ret i64 %t51
L12:
  br label %L11
L11:
  %t52 = load i64, i64* %lv_p_0
  %t53 = add i64 0, 8
  %t54 = sub i64 %t52, %t53
  store i64 %t54, i64* %lv_region_1
  %t55 = load i64, i64* %lv_region_1
  store i64 %t55, i64* %lv_hdr_2
  %t56 = load i64, i64* %lv_hdr_2
  %t57 = inttoptr i64 %t56 to i64*
  %t58 = load i64, i64* %t57
  store i64 %t58, i64* %lv_total_3
  %t59 = load i64, i64* %lv_region_1
  %t60 = load i64, i64* %lv_total_3
  %t61 = call i64 @lazyc_sys_munmap(i64 %t59, i64 %t60)
  store i64 %t61, i64* %lv_rc_4
  %t62 = load i64, i64* %lv_rc_4
  %t63 = add i64 0, 0
  %t65 = icmp ne i64 %t62, %t63
  %t64 = zext i1 %t65 to i64
  %t66 = icmp ne i64 %t64, 0
  br i1 %t66, label %L13, label %L15
L13:
  %t67 = add i64 0, 0
  ret i64 %t67
L16:
  br label %L15
L15:
  %t68 = add i64 0, 1
  ret i64 %t68
L17:
  ret i64 0
}

define i64 @lazyc_write_bytes(i64 %arg0, i64 %arg1) {
entry:
  %lv_buf_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %lv_total_2 = alloca [8 x i8], align 8
  %lv_rc_3 = alloca [8 x i8], align 8
  %t69 = bitcast [8 x i8]* %lv_buf_0 to i64*
  store i64 %arg0, i64* %t69
  %t70 = bitcast [8 x i8]* %lv_n_1 to i64*
  store i64 %arg1, i64* %t70
  %t71 = add i64 0, 0
  store i64 %t71, i64* %lv_total_2
  br label %L18
L18:
  %t72 = load i64, i64* %lv_total_2
  %t73 = load i64, i64* %lv_n_1
  %t75 = icmp slt i64 %t72, %t73
  %t74 = zext i1 %t75 to i64
  %t76 = icmp ne i64 %t74, 0
  br i1 %t76, label %L19, label %L20
L19:
  %t77 = add i64 0, 1
  %t78 = load i64, i64* %lv_buf_0
  %t79 = load i64, i64* %lv_total_2
  %t80 = add i64 %t78, %t79
  %t81 = load i64, i64* %lv_n_1
  %t82 = load i64, i64* %lv_total_2
  %t83 = sub i64 %t81, %t82
  %t84 = call i64 @lazyc_sys_write(i64 %t77, i64 %t80, i64 %t83)
  store i64 %t84, i64* %lv_rc_3
  %t85 = load i64, i64* %lv_rc_3
  %t86 = add i64 0, 0
  %t88 = icmp sle i64 %t85, %t86
  %t87 = zext i1 %t88 to i64
  %t89 = icmp ne i64 %t87, 0
  br i1 %t89, label %L21, label %L23
L21:
  %t90 = add i64 0, 0
  ret i64 %t90
L24:
  br label %L23
L23:
  %t91 = load i64, i64* %lv_total_2
  %t92 = load i64, i64* %lv_rc_3
  %t93 = add i64 %t91, %t92
  store i64 %t93, i64* %lv_total_2
  br label %L18
L20:
  %t94 = add i64 0, 0
  ret i64 %t94
L25:
  ret i64 0
}

define i64 @lazyc_print_newline() {
entry:
  %lv_nl_0 = alloca [1 x i8], align 8
  %t95 = bitcast [1 x i8]* %lv_nl_0 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t95, i8 0, i64 1, i1 false)
  %t96 = ptrtoint [1 x i8]* %lv_nl_0 to i64
  %t97 = add i64 0, 0
  %t98 = add i64 %t96, %t97
  %t99 = add i64 0, 10
  %t101 = trunc i64 %t99 to i8
  %t100 = zext i8 %t101 to i64
  %t102 = inttoptr i64 %t98 to i8*
  %t103 = trunc i64 %t100 to i8
  store i8 %t103, i8* %t102
  %t104 = ptrtoint [1 x i8]* %lv_nl_0 to i64
  %t105 = add i64 0, 0
  %t106 = add i64 %t104, %t105
  %t107 = add i64 0, 1
  %t108 = call i64 @lazyc_write_bytes(i64 %t106, i64 %t107)
  %t109 = add i64 0, 0
  ret i64 %t109
L26:
  ret i64 0
}

define i64 @lazyc_print_char(i64 %arg0) {
entry:
  %lv_c_0 = alloca [8 x i8], align 8
  %lv_b_1 = alloca [1 x i8], align 8
  %t110 = bitcast [8 x i8]* %lv_c_0 to i64*
  store i64 %arg0, i64* %t110
  %t111 = bitcast [1 x i8]* %lv_b_1 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t111, i8 0, i64 1, i1 false)
  %t112 = ptrtoint [1 x i8]* %lv_b_1 to i64
  %t113 = add i64 0, 0
  %t114 = add i64 %t112, %t113
  %t115 = load i64, i64* %lv_c_0
  %t117 = trunc i64 %t115 to i8
  %t116 = zext i8 %t117 to i64
  %t118 = inttoptr i64 %t114 to i8*
  %t119 = trunc i64 %t116 to i8
  store i8 %t119, i8* %t118
  %t120 = ptrtoint [1 x i8]* %lv_b_1 to i64
  %t121 = add i64 0, 0
  %t122 = add i64 %t120, %t121
  %t123 = add i64 0, 1
  %t124 = call i64 @lazyc_write_bytes(i64 %t122, i64 %t123)
  %t125 = add i64 0, 0
  ret i64 %t125
L27:
  ret i64 0
}

define i64 @lazyc_print_string(i64 %arg0) {
entry:
  %lv_s_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %t126 = bitcast [8 x i8]* %lv_s_0 to i64*
  store i64 %arg0, i64* %t126
  %t127 = load i64, i64* %lv_s_0
  %t128 = add i64 0, 0
  %t130 = icmp eq i64 %t127, %t128
  %t129 = zext i1 %t130 to i64
  %t131 = icmp ne i64 %t129, 0
  br i1 %t131, label %L28, label %L30
L28:
  %t132 = add i64 0, 0
  ret i64 %t132
L31:
  br label %L30
L30:
  %t133 = add i64 0, 0
  store i64 %t133, i64* %lv_n_1
  br label %L32
L32:
  %t134 = load i64, i64* %lv_s_0
  %t135 = load i64, i64* %lv_n_1
  %t136 = add i64 %t134, %t135
  %t137 = inttoptr i64 %t136 to i8*
  %t138 = load i8, i8* %t137
  %t139 = zext i8 %t138 to i64
  %t141 = trunc i64 %t139 to i8
  %t140 = zext i8 %t141 to i64
  %t142 = add i64 0, 0
  %t144 = icmp ne i64 %t140, %t142
  %t143 = zext i1 %t144 to i64
  %t145 = icmp ne i64 %t143, 0
  br i1 %t145, label %L33, label %L34
L33:
  %t146 = load i64, i64* %lv_n_1
  %t147 = add i64 0, 1
  %t148 = add i64 %t146, %t147
  store i64 %t148, i64* %lv_n_1
  br label %L32
L34:
  %t149 = load i64, i64* %lv_s_0
  %t150 = load i64, i64* %lv_n_1
  %t151 = call i64 @lazyc_write_bytes(i64 %t149, i64 %t150)
  %t152 = add i64 0, 0
  ret i64 %t152
L35:
  ret i64 0
}

define i64 @lazyc_print_long(i64 %arg0) {
entry:
  %lv_n_0 = alloca [8 x i8], align 8
  %lv_z_1 = alloca [1 x i8], align 8
  %lv_lm_2 = alloca [20 x i8], align 8
  %lv_digits_3 = alloca [24 x i8], align 8
  %lv_ndigits_4 = alloca [8 x i8], align 8
  %lv_neg_5 = alloca [1 x i8], align 8
  %lv_v_6 = alloca [8 x i8], align 8
  %lv_out_7 = alloca [32 x i8], align 8
  %lv_pos_8 = alloca [8 x i8], align 8
  %lv_i_9 = alloca [8 x i8], align 8
  %t153 = bitcast [8 x i8]* %lv_n_0 to i64*
  store i64 %arg0, i64* %t153
  %t154 = load i64, i64* %lv_n_0
  %t155 = add i64 0, 0
  %t157 = icmp eq i64 %t154, %t155
  %t156 = zext i1 %t157 to i64
  %t158 = icmp ne i64 %t156, 0
  br i1 %t158, label %L36, label %L38
L36:
  %t159 = bitcast [1 x i8]* %lv_z_1 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t159, i8 0, i64 1, i1 false)
  %t160 = ptrtoint [1 x i8]* %lv_z_1 to i64
  %t161 = add i64 0, 0
  %t162 = add i64 %t160, %t161
  %t163 = add i64 0, 48
  %t165 = trunc i64 %t163 to i8
  %t164 = zext i8 %t165 to i64
  %t166 = inttoptr i64 %t162 to i8*
  %t167 = trunc i64 %t164 to i8
  store i8 %t167, i8* %t166
  %t168 = ptrtoint [1 x i8]* %lv_z_1 to i64
  %t169 = add i64 0, 0
  %t170 = add i64 %t168, %t169
  %t171 = add i64 0, 1
  %t172 = call i64 @lazyc_write_bytes(i64 %t170, i64 %t171)
  %t173 = add i64 0, 0
  ret i64 %t173
L39:
  br label %L38
L38:
  %t174 = load i64, i64* %lv_n_0
  %t175 = add i64 0, -9223372036854775808
  %t177 = icmp eq i64 %t174, %t175
  %t176 = zext i1 %t177 to i64
  %t178 = icmp ne i64 %t176, 0
  br i1 %t178, label %L40, label %L42
L40:
  %t179 = bitcast [20 x i8]* %lv_lm_2 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t179, i8 0, i64 20, i1 false)
  %t180 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t181 = add i64 0, 0
  %t182 = add i64 %t180, %t181
  %t183 = add i64 0, 45
  %t185 = trunc i64 %t183 to i8
  %t184 = zext i8 %t185 to i64
  %t186 = inttoptr i64 %t182 to i8*
  %t187 = trunc i64 %t184 to i8
  store i8 %t187, i8* %t186
  %t188 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t189 = add i64 0, 1
  %t190 = add i64 %t188, %t189
  %t191 = add i64 0, 57
  %t193 = trunc i64 %t191 to i8
  %t192 = zext i8 %t193 to i64
  %t194 = inttoptr i64 %t190 to i8*
  %t195 = trunc i64 %t192 to i8
  store i8 %t195, i8* %t194
  %t196 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t197 = add i64 0, 2
  %t198 = add i64 %t196, %t197
  %t199 = add i64 0, 50
  %t201 = trunc i64 %t199 to i8
  %t200 = zext i8 %t201 to i64
  %t202 = inttoptr i64 %t198 to i8*
  %t203 = trunc i64 %t200 to i8
  store i8 %t203, i8* %t202
  %t204 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t205 = add i64 0, 3
  %t206 = add i64 %t204, %t205
  %t207 = add i64 0, 50
  %t209 = trunc i64 %t207 to i8
  %t208 = zext i8 %t209 to i64
  %t210 = inttoptr i64 %t206 to i8*
  %t211 = trunc i64 %t208 to i8
  store i8 %t211, i8* %t210
  %t212 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t213 = add i64 0, 4
  %t214 = add i64 %t212, %t213
  %t215 = add i64 0, 51
  %t217 = trunc i64 %t215 to i8
  %t216 = zext i8 %t217 to i64
  %t218 = inttoptr i64 %t214 to i8*
  %t219 = trunc i64 %t216 to i8
  store i8 %t219, i8* %t218
  %t220 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t221 = add i64 0, 5
  %t222 = add i64 %t220, %t221
  %t223 = add i64 0, 51
  %t225 = trunc i64 %t223 to i8
  %t224 = zext i8 %t225 to i64
  %t226 = inttoptr i64 %t222 to i8*
  %t227 = trunc i64 %t224 to i8
  store i8 %t227, i8* %t226
  %t228 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t229 = add i64 0, 6
  %t230 = add i64 %t228, %t229
  %t231 = add i64 0, 55
  %t233 = trunc i64 %t231 to i8
  %t232 = zext i8 %t233 to i64
  %t234 = inttoptr i64 %t230 to i8*
  %t235 = trunc i64 %t232 to i8
  store i8 %t235, i8* %t234
  %t236 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t237 = add i64 0, 7
  %t238 = add i64 %t236, %t237
  %t239 = add i64 0, 50
  %t241 = trunc i64 %t239 to i8
  %t240 = zext i8 %t241 to i64
  %t242 = inttoptr i64 %t238 to i8*
  %t243 = trunc i64 %t240 to i8
  store i8 %t243, i8* %t242
  %t244 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t245 = add i64 0, 8
  %t246 = add i64 %t244, %t245
  %t247 = add i64 0, 48
  %t249 = trunc i64 %t247 to i8
  %t248 = zext i8 %t249 to i64
  %t250 = inttoptr i64 %t246 to i8*
  %t251 = trunc i64 %t248 to i8
  store i8 %t251, i8* %t250
  %t252 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t253 = add i64 0, 9
  %t254 = add i64 %t252, %t253
  %t255 = add i64 0, 51
  %t257 = trunc i64 %t255 to i8
  %t256 = zext i8 %t257 to i64
  %t258 = inttoptr i64 %t254 to i8*
  %t259 = trunc i64 %t256 to i8
  store i8 %t259, i8* %t258
  %t260 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t261 = add i64 0, 10
  %t262 = add i64 %t260, %t261
  %t263 = add i64 0, 54
  %t265 = trunc i64 %t263 to i8
  %t264 = zext i8 %t265 to i64
  %t266 = inttoptr i64 %t262 to i8*
  %t267 = trunc i64 %t264 to i8
  store i8 %t267, i8* %t266
  %t268 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t269 = add i64 0, 11
  %t270 = add i64 %t268, %t269
  %t271 = add i64 0, 56
  %t273 = trunc i64 %t271 to i8
  %t272 = zext i8 %t273 to i64
  %t274 = inttoptr i64 %t270 to i8*
  %t275 = trunc i64 %t272 to i8
  store i8 %t275, i8* %t274
  %t276 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t277 = add i64 0, 12
  %t278 = add i64 %t276, %t277
  %t279 = add i64 0, 53
  %t281 = trunc i64 %t279 to i8
  %t280 = zext i8 %t281 to i64
  %t282 = inttoptr i64 %t278 to i8*
  %t283 = trunc i64 %t280 to i8
  store i8 %t283, i8* %t282
  %t284 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t285 = add i64 0, 13
  %t286 = add i64 %t284, %t285
  %t287 = add i64 0, 52
  %t289 = trunc i64 %t287 to i8
  %t288 = zext i8 %t289 to i64
  %t290 = inttoptr i64 %t286 to i8*
  %t291 = trunc i64 %t288 to i8
  store i8 %t291, i8* %t290
  %t292 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t293 = add i64 0, 14
  %t294 = add i64 %t292, %t293
  %t295 = add i64 0, 55
  %t297 = trunc i64 %t295 to i8
  %t296 = zext i8 %t297 to i64
  %t298 = inttoptr i64 %t294 to i8*
  %t299 = trunc i64 %t296 to i8
  store i8 %t299, i8* %t298
  %t300 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t301 = add i64 0, 15
  %t302 = add i64 %t300, %t301
  %t303 = add i64 0, 55
  %t305 = trunc i64 %t303 to i8
  %t304 = zext i8 %t305 to i64
  %t306 = inttoptr i64 %t302 to i8*
  %t307 = trunc i64 %t304 to i8
  store i8 %t307, i8* %t306
  %t308 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t309 = add i64 0, 16
  %t310 = add i64 %t308, %t309
  %t311 = add i64 0, 53
  %t313 = trunc i64 %t311 to i8
  %t312 = zext i8 %t313 to i64
  %t314 = inttoptr i64 %t310 to i8*
  %t315 = trunc i64 %t312 to i8
  store i8 %t315, i8* %t314
  %t316 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t317 = add i64 0, 17
  %t318 = add i64 %t316, %t317
  %t319 = add i64 0, 56
  %t321 = trunc i64 %t319 to i8
  %t320 = zext i8 %t321 to i64
  %t322 = inttoptr i64 %t318 to i8*
  %t323 = trunc i64 %t320 to i8
  store i8 %t323, i8* %t322
  %t324 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t325 = add i64 0, 18
  %t326 = add i64 %t324, %t325
  %t327 = add i64 0, 48
  %t329 = trunc i64 %t327 to i8
  %t328 = zext i8 %t329 to i64
  %t330 = inttoptr i64 %t326 to i8*
  %t331 = trunc i64 %t328 to i8
  store i8 %t331, i8* %t330
  %t332 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t333 = add i64 0, 19
  %t334 = add i64 %t332, %t333
  %t335 = add i64 0, 56
  %t337 = trunc i64 %t335 to i8
  %t336 = zext i8 %t337 to i64
  %t338 = inttoptr i64 %t334 to i8*
  %t339 = trunc i64 %t336 to i8
  store i8 %t339, i8* %t338
  %t340 = ptrtoint [20 x i8]* %lv_lm_2 to i64
  %t341 = add i64 0, 0
  %t342 = add i64 %t340, %t341
  %t343 = add i64 0, 20
  %t344 = call i64 @lazyc_write_bytes(i64 %t342, i64 %t343)
  %t345 = add i64 0, 0
  ret i64 %t345
L43:
  br label %L42
L42:
  %t346 = bitcast [24 x i8]* %lv_digits_3 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t346, i8 0, i64 24, i1 false)
  %t347 = add i64 0, 0
  store i64 %t347, i64* %lv_ndigits_4
  %t348 = add i64 0, 0
  %t349 = trunc i64 %t348 to i8
  store i8 %t349, i8* %lv_neg_5
  %t350 = load i64, i64* %lv_n_0
  store i64 %t350, i64* %lv_v_6
  %t351 = load i64, i64* %lv_v_6
  %t352 = add i64 0, 0
  %t354 = icmp slt i64 %t351, %t352
  %t353 = zext i1 %t354 to i64
  %t355 = icmp ne i64 %t353, 0
  br i1 %t355, label %L44, label %L46
L44:
  %t356 = add i64 0, 1
  %t357 = trunc i64 %t356 to i8
  store i8 %t357, i8* %lv_neg_5
  %t358 = add i64 0, 0
  %t359 = load i64, i64* %lv_v_6
  %t360 = sub i64 %t358, %t359
  store i64 %t360, i64* %lv_v_6
  br label %L46
L46:
  br label %L47
L47:
  %t361 = load i64, i64* %lv_v_6
  %t362 = add i64 0, 0
  %t364 = icmp sgt i64 %t361, %t362
  %t363 = zext i1 %t364 to i64
  %t365 = icmp ne i64 %t363, 0
  br i1 %t365, label %L48, label %L49
L48:
  %t366 = ptrtoint [24 x i8]* %lv_digits_3 to i64
  %t367 = load i64, i64* %lv_ndigits_4
  %t368 = add i64 %t366, %t367
  %t369 = add i64 0, 48
  %t370 = load i64, i64* %lv_v_6
  %t371 = add i64 0, 10
  %t372 = srem i64 %t370, %t371
  %t373 = add i64 %t369, %t372
  %t375 = trunc i64 %t373 to i8
  %t374 = zext i8 %t375 to i64
  %t376 = inttoptr i64 %t368 to i8*
  %t377 = trunc i64 %t374 to i8
  store i8 %t377, i8* %t376
  %t378 = load i64, i64* %lv_ndigits_4
  %t379 = add i64 0, 1
  %t380 = add i64 %t378, %t379
  store i64 %t380, i64* %lv_ndigits_4
  %t381 = load i64, i64* %lv_v_6
  %t382 = add i64 0, 10
  %t383 = sdiv i64 %t381, %t382
  store i64 %t383, i64* %lv_v_6
  br label %L47
L49:
  %t384 = bitcast [32 x i8]* %lv_out_7 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t384, i8 0, i64 32, i1 false)
  %t385 = add i64 0, 0
  store i64 %t385, i64* %lv_pos_8
  %t387 = load i8, i8* %lv_neg_5
  %t386 = zext i8 %t387 to i64
  %t388 = icmp ne i64 %t386, 0
  br i1 %t388, label %L50, label %L52
L50:
  %t389 = ptrtoint [32 x i8]* %lv_out_7 to i64
  %t390 = load i64, i64* %lv_pos_8
  %t391 = add i64 %t389, %t390
  %t392 = add i64 0, 45
  %t394 = trunc i64 %t392 to i8
  %t393 = zext i8 %t394 to i64
  %t395 = inttoptr i64 %t391 to i8*
  %t396 = trunc i64 %t393 to i8
  store i8 %t396, i8* %t395
  %t397 = load i64, i64* %lv_pos_8
  %t398 = add i64 0, 1
  %t399 = add i64 %t397, %t398
  store i64 %t399, i64* %lv_pos_8
  br label %L52
L52:
  %t400 = load i64, i64* %lv_ndigits_4
  %t401 = add i64 0, 1
  %t402 = sub i64 %t400, %t401
  store i64 %t402, i64* %lv_i_9
  br label %L53
L53:
  %t403 = load i64, i64* %lv_i_9
  %t404 = add i64 0, 0
  %t406 = icmp sge i64 %t403, %t404
  %t405 = zext i1 %t406 to i64
  %t407 = icmp ne i64 %t405, 0
  br i1 %t407, label %L54, label %L55
L54:
  %t408 = ptrtoint [32 x i8]* %lv_out_7 to i64
  %t409 = load i64, i64* %lv_pos_8
  %t410 = add i64 %t408, %t409
  %t411 = ptrtoint [24 x i8]* %lv_digits_3 to i64
  %t412 = load i64, i64* %lv_i_9
  %t413 = add i64 %t411, %t412
  %t414 = inttoptr i64 %t413 to i8*
  %t415 = load i8, i8* %t414
  %t416 = zext i8 %t415 to i64
  %t417 = inttoptr i64 %t410 to i8*
  %t418 = trunc i64 %t416 to i8
  store i8 %t418, i8* %t417
  %t419 = load i64, i64* %lv_pos_8
  %t420 = add i64 0, 1
  %t421 = add i64 %t419, %t420
  store i64 %t421, i64* %lv_pos_8
  %t422 = load i64, i64* %lv_i_9
  %t423 = add i64 0, 1
  %t424 = sub i64 %t422, %t423
  store i64 %t424, i64* %lv_i_9
  br label %L53
L55:
  %t425 = ptrtoint [32 x i8]* %lv_out_7 to i64
  %t426 = add i64 0, 0
  %t427 = add i64 %t425, %t426
  %t428 = load i64, i64* %lv_pos_8
  %t429 = call i64 @lazyc_write_bytes(i64 %t427, i64 %t428)
  %t430 = add i64 0, 0
  ret i64 %t430
L56:
  ret i64 0
}

define i64 @lazyc_print_int16(i64 %arg0) {
entry:
  %lv_n_0 = alloca [8 x i8], align 8
  %t431 = bitcast [8 x i8]* %lv_n_0 to i64*
  store i64 %arg0, i64* %t431
  %t432 = load i64, i64* %lv_n_0
  %t433 = call i64 @lazyc_print_long(i64 %t432)
  ret i64 %t433
L57:
  ret i64 0
}

define i64 @lazyc_readf(i64 %arg0) {
entry:
  %lv_path_0 = alloca [8 x i8], align 8
  %lv_statbuf_1 = alloca [8 x i8], align 8
  %lv_sr_2 = alloca [8 x i8], align 8
  %lv_size_p_3 = alloca [8 x i8], align 8
  %lv_size_4 = alloca [8 x i8], align 8
  %lv_buf_5 = alloca [8 x i8], align 8
  %lv_fd_6 = alloca [8 x i8], align 8
  %lv_total_7 = alloca [8 x i8], align 8
  %lv_rc_8 = alloca [8 x i8], align 8
  %t434 = bitcast [8 x i8]* %lv_path_0 to i64*
  store i64 %arg0, i64* %t434
  %t435 = load i64, i64* %lv_path_0
  %t436 = add i64 0, 0
  %t438 = icmp eq i64 %t435, %t436
  %t437 = zext i1 %t438 to i64
  %t439 = icmp ne i64 %t437, 0
  br i1 %t439, label %L58, label %L60
L58:
  %t440 = add i64 0, 0
  ret i64 %t440
L61:
  br label %L60
L60:
  %t441 = add i64 0, 144
  %t442 = call i64 @lazyc_alloc(i64 %t441)
  store i64 %t442, i64* %lv_statbuf_1
  %t443 = load i64, i64* %lv_statbuf_1
  %t444 = add i64 0, 0
  %t446 = icmp eq i64 %t443, %t444
  %t445 = zext i1 %t446 to i64
  %t447 = icmp ne i64 %t445, 0
  br i1 %t447, label %L62, label %L64
L62:
  %t448 = add i64 0, 0
  ret i64 %t448
L65:
  br label %L64
L64:
  %t449 = load i64, i64* %lv_path_0
  %t450 = load i64, i64* %lv_statbuf_1
  %t451 = call i64 @lazyc_sys_stat(i64 %t449, i64 %t450)
  store i64 %t451, i64* %lv_sr_2
  %t452 = load i64, i64* %lv_sr_2
  %t453 = add i64 0, 0
  %t455 = icmp slt i64 %t452, %t453
  %t454 = zext i1 %t455 to i64
  %t456 = icmp ne i64 %t454, 0
  br i1 %t456, label %L66, label %L68
L66:
  %t457 = load i64, i64* %lv_statbuf_1
  %t458 = call i64 @lazyc_free(i64 %t457)
  %t459 = add i64 0, 0
  ret i64 %t459
L69:
  br label %L68
L68:
  %t460 = load i64, i64* %lv_statbuf_1
  %t461 = add i64 0, 48
  %t462 = add i64 %t460, %t461
  store i64 %t462, i64* %lv_size_p_3
  %t463 = load i64, i64* %lv_size_p_3
  %t464 = inttoptr i64 %t463 to i64*
  %t465 = load i64, i64* %t464
  store i64 %t465, i64* %lv_size_4
  %t466 = load i64, i64* %lv_statbuf_1
  %t467 = call i64 @lazyc_free(i64 %t466)
  %t468 = load i64, i64* %lv_size_4
  %t469 = add i64 0, 1
  %t470 = add i64 %t468, %t469
  %t471 = call i64 @lazyc_alloc(i64 %t470)
  store i64 %t471, i64* %lv_buf_5
  %t472 = load i64, i64* %lv_buf_5
  %t473 = add i64 0, 0
  %t475 = icmp eq i64 %t472, %t473
  %t474 = zext i1 %t475 to i64
  %t476 = icmp ne i64 %t474, 0
  br i1 %t476, label %L70, label %L72
L70:
  %t477 = add i64 0, 0
  ret i64 %t477
L73:
  br label %L72
L72:
  %t478 = load i64, i64* %lv_path_0
  %t479 = add i64 0, 0
  %t480 = add i64 0, 0
  %t481 = call i64 @lazyc_sys_open(i64 %t478, i64 %t479, i64 %t480)
  store i64 %t481, i64* %lv_fd_6
  %t482 = load i64, i64* %lv_fd_6
  %t483 = add i64 0, 0
  %t485 = icmp slt i64 %t482, %t483
  %t484 = zext i1 %t485 to i64
  %t486 = icmp ne i64 %t484, 0
  br i1 %t486, label %L74, label %L76
L74:
  %t487 = load i64, i64* %lv_buf_5
  %t488 = call i64 @lazyc_free(i64 %t487)
  %t489 = add i64 0, 0
  ret i64 %t489
L77:
  br label %L76
L76:
  %t490 = add i64 0, 0
  store i64 %t490, i64* %lv_total_7
  br label %L78
L78:
  %t491 = load i64, i64* %lv_total_7
  %t492 = load i64, i64* %lv_size_4
  %t494 = icmp slt i64 %t491, %t492
  %t493 = zext i1 %t494 to i64
  %t495 = icmp ne i64 %t493, 0
  br i1 %t495, label %L79, label %L80
L79:
  %t496 = load i64, i64* %lv_fd_6
  %t497 = load i64, i64* %lv_buf_5
  %t498 = load i64, i64* %lv_total_7
  %t499 = add i64 %t497, %t498
  %t500 = load i64, i64* %lv_size_4
  %t501 = load i64, i64* %lv_total_7
  %t502 = sub i64 %t500, %t501
  %t503 = call i64 @lazyc_sys_read(i64 %t496, i64 %t499, i64 %t502)
  store i64 %t503, i64* %lv_rc_8
  %t504 = load i64, i64* %lv_rc_8
  %t505 = add i64 0, 0
  %t507 = icmp slt i64 %t504, %t505
  %t506 = zext i1 %t507 to i64
  %t508 = icmp ne i64 %t506, 0
  br i1 %t508, label %L81, label %L83
L81:
  %t509 = load i64, i64* %lv_fd_6
  %t510 = call i64 @lazyc_sys_close(i64 %t509)
  %t511 = load i64, i64* %lv_buf_5
  %t512 = call i64 @lazyc_free(i64 %t511)
  %t513 = add i64 0, 0
  ret i64 %t513
L84:
  br label %L83
L83:
  %t514 = load i64, i64* %lv_rc_8
  %t515 = add i64 0, 0
  %t517 = icmp eq i64 %t514, %t515
  %t516 = zext i1 %t517 to i64
  %t518 = icmp ne i64 %t516, 0
  br i1 %t518, label %L85, label %L87
L85:
  br label %L80
L88:
  br label %L87
L87:
  %t519 = load i64, i64* %lv_total_7
  %t520 = load i64, i64* %lv_rc_8
  %t521 = add i64 %t519, %t520
  store i64 %t521, i64* %lv_total_7
  br label %L78
L80:
  %t522 = load i64, i64* %lv_fd_6
  %t523 = call i64 @lazyc_sys_close(i64 %t522)
  %t524 = load i64, i64* %lv_buf_5
  %t525 = load i64, i64* %lv_total_7
  %t526 = add i64 %t524, %t525
  %t527 = add i64 0, 0
  %t529 = trunc i64 %t527 to i8
  %t528 = zext i8 %t529 to i64
  %t530 = inttoptr i64 %t526 to i8*
  %t531 = trunc i64 %t528 to i8
  store i8 %t531, i8* %t530
  %t532 = load i64, i64* %lv_buf_5
  ret i64 %t532
L89:
  ret i64 0
}

define i64 @lazyc_writef(i64 %arg0, i64 %arg1) {
entry:
  %lv_path_0 = alloca [8 x i8], align 8
  %lv_contents_1 = alloca [8 x i8], align 8
  %lv_fd_2 = alloca [8 x i8], align 8
  %lv_n_3 = alloca [8 x i8], align 8
  %lv_total_4 = alloca [8 x i8], align 8
  %lv_rc_5 = alloca [8 x i8], align 8
  %t533 = bitcast [8 x i8]* %lv_path_0 to i64*
  store i64 %arg0, i64* %t533
  %t534 = bitcast [8 x i8]* %lv_contents_1 to i64*
  store i64 %arg1, i64* %t534
  %t535 = load i64, i64* %lv_path_0
  %t536 = add i64 0, 0
  %t538 = icmp eq i64 %t535, %t536
  %t537 = zext i1 %t538 to i64
  %t539 = icmp ne i64 %t537, 0
  br i1 %t539, label %L90, label %L92
L90:
  %t540 = add i64 0, 0
  ret i64 %t540
L93:
  br label %L92
L92:
  %t541 = load i64, i64* %lv_contents_1
  %t542 = add i64 0, 0
  %t544 = icmp eq i64 %t541, %t542
  %t543 = zext i1 %t544 to i64
  %t545 = icmp ne i64 %t543, 0
  br i1 %t545, label %L94, label %L96
L94:
  %t546 = add i64 0, 0
  ret i64 %t546
L97:
  br label %L96
L96:
  %t547 = load i64, i64* %lv_path_0
  %t548 = add i64 0, 577
  %t549 = add i64 0, 420
  %t550 = call i64 @lazyc_sys_open(i64 %t547, i64 %t548, i64 %t549)
  store i64 %t550, i64* %lv_fd_2
  %t551 = load i64, i64* %lv_fd_2
  %t552 = add i64 0, 0
  %t554 = icmp slt i64 %t551, %t552
  %t553 = zext i1 %t554 to i64
  %t555 = icmp ne i64 %t553, 0
  br i1 %t555, label %L98, label %L100
L98:
  %t556 = add i64 0, 0
  ret i64 %t556
L101:
  br label %L100
L100:
  %t557 = add i64 0, 0
  store i64 %t557, i64* %lv_n_3
  br label %L102
L102:
  %t558 = load i64, i64* %lv_contents_1
  %t559 = load i64, i64* %lv_n_3
  %t560 = add i64 %t558, %t559
  %t561 = inttoptr i64 %t560 to i8*
  %t562 = load i8, i8* %t561
  %t563 = zext i8 %t562 to i64
  %t565 = trunc i64 %t563 to i8
  %t564 = zext i8 %t565 to i64
  %t566 = add i64 0, 0
  %t568 = icmp ne i64 %t564, %t566
  %t567 = zext i1 %t568 to i64
  %t569 = icmp ne i64 %t567, 0
  br i1 %t569, label %L103, label %L104
L103:
  %t570 = load i64, i64* %lv_n_3
  %t571 = add i64 0, 1
  %t572 = add i64 %t570, %t571
  store i64 %t572, i64* %lv_n_3
  br label %L102
L104:
  %t573 = add i64 0, 0
  store i64 %t573, i64* %lv_total_4
  br label %L105
L105:
  %t574 = load i64, i64* %lv_total_4
  %t575 = load i64, i64* %lv_n_3
  %t577 = icmp slt i64 %t574, %t575
  %t576 = zext i1 %t577 to i64
  %t578 = icmp ne i64 %t576, 0
  br i1 %t578, label %L106, label %L107
L106:
  %t579 = load i64, i64* %lv_fd_2
  %t580 = load i64, i64* %lv_contents_1
  %t581 = load i64, i64* %lv_total_4
  %t582 = add i64 %t580, %t581
  %t583 = load i64, i64* %lv_n_3
  %t584 = load i64, i64* %lv_total_4
  %t585 = sub i64 %t583, %t584
  %t586 = call i64 @lazyc_sys_write(i64 %t579, i64 %t582, i64 %t585)
  store i64 %t586, i64* %lv_rc_5
  %t587 = load i64, i64* %lv_rc_5
  %t588 = add i64 0, 0
  %t590 = icmp sle i64 %t587, %t588
  %t589 = zext i1 %t590 to i64
  %t591 = icmp ne i64 %t589, 0
  br i1 %t591, label %L108, label %L110
L108:
  %t592 = load i64, i64* %lv_fd_2
  %t593 = call i64 @lazyc_sys_close(i64 %t592)
  %t594 = add i64 0, 0
  ret i64 %t594
L111:
  br label %L110
L110:
  %t595 = load i64, i64* %lv_total_4
  %t596 = load i64, i64* %lv_rc_5
  %t597 = add i64 %t595, %t596
  store i64 %t597, i64* %lv_total_4
  br label %L105
L107:
  %t598 = load i64, i64* %lv_fd_2
  %t599 = call i64 @lazyc_sys_close(i64 %t598)
  %t600 = add i64 0, 1
  ret i64 %t600
L112:
  ret i64 0
}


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

define i64 @strlen_b(i64 %arg0) {
entry:
  %lv_s_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %lv_p_2 = alloca [8 x i8], align 8
  %t0 = bitcast [8 x i8]* %lv_s_0 to i64*
  store i64 %arg0, i64* %t0
  %t1 = add i64 0, 0
  store i64 %t1, i64* %lv_n_1
  %t2 = load i64, i64* %lv_s_0
  store i64 %t2, i64* %lv_p_2
  br label %L0
L0:
  %t3 = load i64, i64* %lv_p_2
  %t4 = inttoptr i64 %t3 to i8*
  %t5 = load i8, i8* %t4
  %t6 = zext i8 %t5 to i64
  %t7 = add i64 0, 0
  %t9 = trunc i64 %t7 to i8
  %t8 = zext i8 %t9 to i64
  %t11 = icmp ne i64 %t6, %t8
  %t10 = zext i1 %t11 to i64
  %t12 = icmp ne i64 %t10, 0
  br i1 %t12, label %L1, label %L2
L1:
  %t13 = load i64, i64* %lv_n_1
  %t14 = add i64 0, 1
  %t15 = add i64 %t13, %t14
  store i64 %t15, i64* %lv_n_1
  %t16 = load i64, i64* %lv_p_2
  %t17 = add i64 0, 1
  %t18 = add i64 %t16, %t17
  store i64 %t18, i64* %lv_p_2
  br label %L0
L2:
  %t19 = load i64, i64* %lv_n_1
  ret i64 %t19
L3:
  ret i64 0
}

define i64 @dup_range(i64 %arg0, i64 %arg1) {
entry:
  %lv_src_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %lv_buf_2 = alloca [8 x i8], align 8
  %lv_i_3 = alloca [8 x i8], align 8
  %t20 = bitcast [8 x i8]* %lv_src_0 to i64*
  store i64 %arg0, i64* %t20
  %t21 = bitcast [8 x i8]* %lv_n_1 to i64*
  store i64 %arg1, i64* %t21
  %t22 = load i64, i64* %lv_n_1
  %t23 = add i64 0, 1
  %t24 = add i64 %t22, %t23
  %t25 = call i64 @lazyc_alloc(i64 %t24)
  store i64 %t25, i64* %lv_buf_2
  %t26 = load i64, i64* %lv_buf_2
  %t27 = add i64 0, 0
  %t29 = icmp eq i64 %t26, %t27
  %t28 = zext i1 %t29 to i64
  %t30 = icmp ne i64 %t28, 0
  br i1 %t30, label %L4, label %L6
L4:
  %t31 = add i64 0, 1
  %t32 = call i64 @lazyc_exit(i64 %t31)
  br label %L6
L6:
  %t33 = add i64 0, 0
  store i64 %t33, i64* %lv_i_3
  br label %L7
L7:
  %t34 = load i64, i64* %lv_i_3
  %t35 = load i64, i64* %lv_n_1
  %t37 = icmp slt i64 %t34, %t35
  %t36 = zext i1 %t37 to i64
  %t38 = icmp ne i64 %t36, 0
  br i1 %t38, label %L8, label %L9
L8:
  %t39 = load i64, i64* %lv_buf_2
  %t40 = load i64, i64* %lv_i_3
  %t41 = add i64 %t39, %t40
  %t42 = load i64, i64* %lv_src_0
  %t43 = load i64, i64* %lv_i_3
  %t44 = add i64 %t42, %t43
  %t45 = inttoptr i64 %t44 to i8*
  %t46 = load i8, i8* %t45
  %t47 = zext i8 %t46 to i64
  %t48 = inttoptr i64 %t41 to i8*
  %t49 = trunc i64 %t47 to i8
  store i8 %t49, i8* %t48
  %t50 = load i64, i64* %lv_i_3
  %t51 = add i64 0, 1
  %t52 = add i64 %t50, %t51
  store i64 %t52, i64* %lv_i_3
  br label %L7
L9:
  %t53 = load i64, i64* %lv_buf_2
  %t54 = load i64, i64* %lv_n_1
  %t55 = add i64 %t53, %t54
  %t56 = add i64 0, 0
  %t58 = trunc i64 %t56 to i8
  %t57 = zext i8 %t58 to i64
  %t59 = inttoptr i64 %t55 to i8*
  %t60 = trunc i64 %t57 to i8
  store i8 %t60, i8* %t59
  %t61 = load i64, i64* %lv_buf_2
  ret i64 %t61
L10:
  ret i64 0
}

define i64 @ipow(i64 %arg0, i64 %arg1) {
entry:
  %lv_base_0 = alloca [8 x i8], align 8
  %lv_exp_1 = alloca [8 x i8], align 8
  %t62 = bitcast [8 x i8]* %lv_base_0 to i64*
  store i64 %arg0, i64* %t62
  %t63 = bitcast [8 x i8]* %lv_exp_1 to i64*
  store i64 %arg1, i64* %t63
  %t64 = load i64, i64* %lv_exp_1
  %t65 = add i64 0, 0
  %t67 = icmp eq i64 %t64, %t65
  %t66 = zext i1 %t67 to i64
  %t68 = icmp ne i64 %t66, 0
  br i1 %t68, label %L11, label %L13
L11:
  %t69 = add i64 0, 1
  ret i64 %t69
L14:
  br label %L13
L13:
  %t70 = load i64, i64* %lv_exp_1
  %t71 = add i64 0, 1
  %t73 = icmp eq i64 %t70, %t71
  %t72 = zext i1 %t73 to i64
  %t74 = icmp ne i64 %t72, 0
  br i1 %t74, label %L15, label %L17
L15:
  %t75 = load i64, i64* %lv_base_0
  ret i64 %t75
L18:
  br label %L17
L17:
  %t76 = load i64, i64* %lv_base_0
  %t77 = load i64, i64* %lv_base_0
  %t78 = load i64, i64* %lv_exp_1
  %t79 = add i64 0, 1
  %t80 = sub i64 %t78, %t79
  %t81 = call i64 @ipow(i64 %t77, i64 %t80)
  %t82 = mul i64 %t76, %t81
  ret i64 %t82
L19:
  ret i64 0
}

define i64 @to_lower(i64 %arg0) {
entry:
  %lv_b_0 = alloca [1 x i8], align 8
  %lv_c_1 = alloca [8 x i8], align 8
  %t83 = bitcast [1 x i8]* %lv_b_0 to i64*
  store i64 %arg0, i64* %t83
  %t85 = load i8, i8* %lv_b_0
  %t84 = zext i8 %t85 to i64
  %t87 = trunc i64 %t84 to i8
  %t86 = zext i8 %t87 to i64
  store i64 %t86, i64* %lv_c_1
  %t88 = load i64, i64* %lv_c_1
  %t89 = add i64 0, 65
  %t91 = icmp sge i64 %t88, %t89
  %t90 = zext i1 %t91 to i64
  %t92 = icmp ne i64 %t90, 0
  br i1 %t92, label %L20, label %L22
L20:
  %t93 = load i64, i64* %lv_c_1
  %t94 = add i64 0, 90
  %t96 = icmp sle i64 %t93, %t94
  %t95 = zext i1 %t96 to i64
  %t97 = icmp ne i64 %t95, 0
  br i1 %t97, label %L23, label %L25
L23:
  %t98 = load i64, i64* %lv_c_1
  %t99 = add i64 0, 32
  %t100 = add i64 %t98, %t99
  %t102 = trunc i64 %t100 to i8
  %t101 = zext i8 %t102 to i64
  ret i64 %t101
L26:
  br label %L25
L25:
  br label %L22
L22:
  %t104 = load i8, i8* %lv_b_0
  %t103 = zext i8 %t104 to i64
  ret i64 %t103
L27:
  ret i64 0
}

define i64 @is_blank_byte(i64 %arg0) {
entry:
  %lv_b_0 = alloca [1 x i8], align 8
  %lv_c_1 = alloca [8 x i8], align 8
  %t105 = bitcast [1 x i8]* %lv_b_0 to i64*
  store i64 %arg0, i64* %t105
  %t107 = load i8, i8* %lv_b_0
  %t106 = zext i8 %t107 to i64
  %t109 = trunc i64 %t106 to i8
  %t108 = zext i8 %t109 to i64
  store i64 %t108, i64* %lv_c_1
  %t110 = load i64, i64* %lv_c_1
  %t111 = add i64 0, 32
  %t113 = icmp eq i64 %t110, %t111
  %t112 = zext i1 %t113 to i64
  %t114 = icmp ne i64 %t112, 0
  br i1 %t114, label %L28, label %L30
L28:
  %t115 = add i64 0, 1
  ret i64 %t115
L31:
  br label %L30
L30:
  %t116 = load i64, i64* %lv_c_1
  %t117 = add i64 0, 9
  %t119 = icmp eq i64 %t116, %t117
  %t118 = zext i1 %t119 to i64
  %t120 = icmp ne i64 %t118, 0
  br i1 %t120, label %L32, label %L34
L32:
  %t121 = add i64 0, 1
  ret i64 %t121
L35:
  br label %L34
L34:
  %t122 = add i64 0, 0
  ret i64 %t122
L36:
  ret i64 0
}

define i64 @make_line() {
entry:
  %lv_raw_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %t123 = add i64 0, 40
  %t124 = call i64 @lazyc_alloc(i64 %t123)
  store i64 %t124, i64* %lv_raw_0
  %t125 = load i64, i64* %lv_raw_0
  store i64 %t125, i64* %lv_n_1
  %t126 = load i64, i64* %lv_n_1
  %t127 = add i64 0, 0
  %t128 = inttoptr i64 %t126 to i64*
  store i64 %t127, i64* %t128
  %t129 = load i64, i64* %lv_n_1
  %t130 = add i64 %t129, 8
  %t131 = add i64 0, 0
  %t132 = inttoptr i64 %t130 to i64*
  store i64 %t131, i64* %t132
  %t133 = load i64, i64* %lv_n_1
  %t134 = add i64 %t133, 16
  %t135 = add i64 0, 0
  %t136 = inttoptr i64 %t134 to i64*
  store i64 %t135, i64* %t136
  %t137 = load i64, i64* %lv_n_1
  %t138 = add i64 %t137, 24
  %t139 = add i64 0, 0
  %t140 = inttoptr i64 %t138 to i64*
  store i64 %t139, i64* %t140
  %t141 = load i64, i64* %lv_n_1
  ret i64 %t141
L37:
  ret i64 0
}

define i64 @split_lines(i64 %arg0) {
entry:
  %lv_text_0 = alloca [8 x i8], align 8
  %lv_head_1 = alloca [8 x i8], align 8
  %lv_tail_2 = alloca [8 x i8], align 8
  %lv_p_3 = alloca [8 x i8], align 8
  %lv_line_start_4 = alloca [8 x i8], align 8
  %lv_b_5 = alloca [1 x i8], align 8
  %lv_c_6 = alloca [8 x i8], align 8
  %lv_at_end_7 = alloca [1 x i8], align 8
  %lv_at_nl_8 = alloca [1 x i8], align 8
  %lv_stop_9 = alloca [1 x i8], align 8
  %lv_n_10 = alloca [8 x i8], align 8
  %lv_node_11 = alloca [8 x i8], align 8
  %lv_fc_12 = alloca [8 x i8], align 8
  %lv_i_13 = alloca [8 x i8], align 8
  %lv_bb_14 = alloca [1 x i8], align 8
  %t142 = bitcast [8 x i8]* %lv_text_0 to i64*
  store i64 %arg0, i64* %t142
  %t143 = add i64 0, 0
  store i64 %t143, i64* %lv_head_1
  %t144 = add i64 0, 0
  store i64 %t144, i64* %lv_tail_2
  %t145 = load i64, i64* %lv_text_0
  store i64 %t145, i64* %lv_p_3
  %t146 = load i64, i64* %lv_p_3
  store i64 %t146, i64* %lv_line_start_4
  br label %L38
L38:
  %t147 = add i64 0, 1
  %t148 = icmp ne i64 %t147, 0
  br i1 %t148, label %L39, label %L40
L39:
  %t149 = load i64, i64* %lv_p_3
  %t150 = inttoptr i64 %t149 to i8*
  %t151 = load i8, i8* %t150
  %t152 = zext i8 %t151 to i64
  %t153 = trunc i64 %t152 to i8
  store i8 %t153, i8* %lv_b_5
  %t155 = load i8, i8* %lv_b_5
  %t154 = zext i8 %t155 to i64
  %t157 = trunc i64 %t154 to i8
  %t156 = zext i8 %t157 to i64
  store i64 %t156, i64* %lv_c_6
  %t158 = load i64, i64* %lv_c_6
  %t159 = add i64 0, 0
  %t161 = icmp eq i64 %t158, %t159
  %t160 = zext i1 %t161 to i64
  %t162 = trunc i64 %t160 to i8
  store i8 %t162, i8* %lv_at_end_7
  %t163 = load i64, i64* %lv_c_6
  %t164 = add i64 0, 10
  %t166 = icmp eq i64 %t163, %t164
  %t165 = zext i1 %t166 to i64
  %t167 = trunc i64 %t165 to i8
  store i8 %t167, i8* %lv_at_nl_8
  %t168 = add i64 0, 0
  %t169 = trunc i64 %t168 to i8
  store i8 %t169, i8* %lv_stop_9
  %t171 = load i8, i8* %lv_at_end_7
  %t170 = zext i8 %t171 to i64
  %t172 = icmp ne i64 %t170, 0
  br i1 %t172, label %L41, label %L43
L41:
  %t173 = add i64 0, 1
  %t174 = trunc i64 %t173 to i8
  store i8 %t174, i8* %lv_stop_9
  br label %L43
L43:
  %t176 = load i8, i8* %lv_at_nl_8
  %t175 = zext i8 %t176 to i64
  %t177 = icmp ne i64 %t175, 0
  br i1 %t177, label %L44, label %L46
L44:
  %t178 = add i64 0, 1
  %t179 = trunc i64 %t178 to i8
  store i8 %t179, i8* %lv_stop_9
  br label %L46
L46:
  %t181 = load i8, i8* %lv_stop_9
  %t180 = zext i8 %t181 to i64
  %t182 = icmp ne i64 %t180, 0
  br i1 %t182, label %L47, label %L49
L47:
  %t183 = load i64, i64* %lv_p_3
  %t184 = load i64, i64* %lv_line_start_4
  %t185 = sub i64 %t183, %t184
  store i64 %t185, i64* %lv_n_10
  %t186 = call i64 @make_line()
  store i64 %t186, i64* %lv_node_11
  %t187 = load i64, i64* %lv_node_11
  %t188 = load i64, i64* %lv_line_start_4
  %t189 = load i64, i64* %lv_n_10
  %t190 = call i64 @dup_range(i64 %t188, i64 %t189)
  %t191 = inttoptr i64 %t187 to i64*
  store i64 %t190, i64* %t191
  %t192 = load i64, i64* %lv_node_11
  %t193 = add i64 %t192, 8
  %t194 = load i64, i64* %lv_n_10
  %t195 = inttoptr i64 %t193 to i64*
  store i64 %t194, i64* %t195
  %t196 = add i64 0, 0
  store i64 %t196, i64* %lv_fc_12
  %t197 = add i64 0, 0
  store i64 %t197, i64* %lv_i_13
  br label %L50
L50:
  %t198 = load i64, i64* %lv_i_13
  %t199 = load i64, i64* %lv_n_10
  %t201 = icmp slt i64 %t198, %t199
  %t200 = zext i1 %t201 to i64
  %t202 = icmp ne i64 %t200, 0
  br i1 %t202, label %L52, label %L53
L52:
  %t203 = load i64, i64* %lv_line_start_4
  %t204 = load i64, i64* %lv_i_13
  %t205 = add i64 %t203, %t204
  %t206 = inttoptr i64 %t205 to i8*
  %t207 = load i8, i8* %t206
  %t208 = zext i8 %t207 to i64
  %t209 = trunc i64 %t208 to i8
  store i8 %t209, i8* %lv_bb_14
  %t211 = load i8, i8* %lv_bb_14
  %t210 = zext i8 %t211 to i64
  %t212 = call i64 @is_blank_byte(i64 %t210)
  %t214 = icmp eq i64 %t212, 0
  %t213 = zext i1 %t214 to i64
  %t215 = icmp ne i64 %t213, 0
  br i1 %t215, label %L54, label %L56
L54:
  %t217 = load i8, i8* %lv_bb_14
  %t216 = zext i8 %t217 to i64
  %t219 = trunc i64 %t216 to i8
  %t218 = zext i8 %t219 to i64
  store i64 %t218, i64* %lv_fc_12
  br label %L53
L57:
  br label %L56
L56:
  br label %L51
L51:
  %t220 = load i64, i64* %lv_i_13
  %t221 = add i64 0, 1
  %t222 = add i64 %t220, %t221
  store i64 %t222, i64* %lv_i_13
  br label %L50
L53:
  %t223 = load i64, i64* %lv_node_11
  %t224 = add i64 %t223, 16
  %t225 = load i64, i64* %lv_fc_12
  %t226 = inttoptr i64 %t224 to i64*
  store i64 %t225, i64* %t226
  %t227 = load i64, i64* %lv_head_1
  %t228 = add i64 0, 0
  %t230 = icmp eq i64 %t227, %t228
  %t229 = zext i1 %t230 to i64
  %t231 = icmp ne i64 %t229, 0
  br i1 %t231, label %L58, label %L59
L58:
  %t232 = load i64, i64* %lv_node_11
  store i64 %t232, i64* %lv_head_1
  %t233 = load i64, i64* %lv_node_11
  store i64 %t233, i64* %lv_tail_2
  br label %L60
L59:
  %t234 = load i64, i64* %lv_tail_2
  %t235 = add i64 %t234, 24
  %t236 = load i64, i64* %lv_node_11
  %t237 = inttoptr i64 %t235 to i64*
  store i64 %t236, i64* %t237
  %t238 = load i64, i64* %lv_node_11
  store i64 %t238, i64* %lv_tail_2
  br label %L60
L60:
  %t240 = load i8, i8* %lv_at_end_7
  %t239 = zext i8 %t240 to i64
  %t241 = icmp ne i64 %t239, 0
  br i1 %t241, label %L61, label %L63
L61:
  br label %L40
L64:
  br label %L63
L63:
  %t242 = load i64, i64* %lv_p_3
  %t243 = add i64 0, 1
  %t244 = add i64 %t242, %t243
  store i64 %t244, i64* %lv_p_3
  %t245 = load i64, i64* %lv_p_3
  store i64 %t245, i64* %lv_line_start_4
  br label %L38
L65:
  br label %L49
L49:
  %t246 = load i64, i64* %lv_p_3
  %t247 = add i64 0, 1
  %t248 = add i64 %t246, %t247
  store i64 %t248, i64* %lv_p_3
  br label %L38
L40:
  %t249 = load i64, i64* %lv_head_1
  ret i64 %t249
L66:
  ret i64 0
}

define i64 @free_list(i64 %arg0) {
entry:
  %lv_head_0 = alloca [8 x i8], align 8
  %lv_cur_1 = alloca [8 x i8], align 8
  %lv_nxt_2 = alloca [8 x i8], align 8
  %t250 = bitcast [8 x i8]* %lv_head_0 to i64*
  store i64 %arg0, i64* %t250
  %t251 = load i64, i64* %lv_head_0
  store i64 %t251, i64* %lv_cur_1
  br label %L67
L67:
  %t252 = load i64, i64* %lv_cur_1
  %t253 = add i64 0, 0
  %t255 = icmp ne i64 %t252, %t253
  %t254 = zext i1 %t255 to i64
  %t256 = icmp ne i64 %t254, 0
  br i1 %t256, label %L68, label %L69
L68:
  %t257 = load i64, i64* %lv_cur_1
  %t258 = add i64 %t257, 24
  %t259 = inttoptr i64 %t258 to i64*
  %t260 = load i64, i64* %t259
  store i64 %t260, i64* %lv_nxt_2
  %t261 = load i64, i64* %lv_cur_1
  %t262 = inttoptr i64 %t261 to i64*
  %t263 = load i64, i64* %t262
  %t264 = add i64 0, 0
  %t266 = icmp ne i64 %t263, %t264
  %t265 = zext i1 %t266 to i64
  %t267 = icmp ne i64 %t265, 0
  br i1 %t267, label %L70, label %L72
L70:
  %t268 = load i64, i64* %lv_cur_1
  %t269 = inttoptr i64 %t268 to i64*
  %t270 = load i64, i64* %t269
  %t271 = call i64 @lazyc_free(i64 %t270)
  br label %L72
L72:
  %t272 = load i64, i64* %lv_cur_1
  %t273 = call i64 @lazyc_free(i64 %t272)
  %t274 = load i64, i64* %lv_nxt_2
  store i64 %t274, i64* %lv_cur_1
  br label %L67
L69:
  %t275 = add i64 0, 0
  ret i64 %t275
L73:
  ret i64 0
}

define i64 @compute_stats(i64 %arg0, i64 %arg1) {
entry:
  %lv_head_0 = alloca [8 x i8], align 8
  %lv_out_1 = alloca [8 x i8], align 8
  %lv_i_2 = alloca [8 x i8], align 8
  %lv_cur_3 = alloca [8 x i8], align 8
  %lv_tp_4 = alloca [8 x i8], align 8
  %lv_lower_5 = alloca [1 x i8], align 8
  %lv_lc_6 = alloca [8 x i8], align 8
  %lv_idx_7 = alloca [8 x i8], align 8
  %t276 = bitcast [8 x i8]* %lv_head_0 to i64*
  store i64 %arg0, i64* %t276
  %t277 = bitcast [8 x i8]* %lv_out_1 to i64*
  store i64 %arg1, i64* %t277
  %t278 = load i64, i64* %lv_out_1
  %t279 = add i64 0, 0
  %t280 = inttoptr i64 %t278 to i64*
  store i64 %t279, i64* %t280
  %t281 = load i64, i64* %lv_out_1
  %t282 = add i64 %t281, 8
  %t283 = add i64 0, 0
  %t284 = inttoptr i64 %t282 to i64*
  store i64 %t283, i64* %t284
  %t285 = load i64, i64* %lv_out_1
  %t286 = add i64 %t285, 16
  %t287 = add i64 0, 0
  %t288 = inttoptr i64 %t286 to i64*
  store i64 %t287, i64* %t288
  %t289 = load i64, i64* %lv_out_1
  %t290 = add i64 %t289, 24
  %t291 = add i64 0, 0
  %t292 = inttoptr i64 %t290 to i64*
  store i64 %t291, i64* %t292
  %t293 = add i64 0, 0
  store i64 %t293, i64* %lv_i_2
  br label %L74
L74:
  %t294 = load i64, i64* %lv_i_2
  %t295 = add i64 0, 26
  %t297 = icmp slt i64 %t294, %t295
  %t296 = zext i1 %t297 to i64
  %t298 = icmp ne i64 %t296, 0
  br i1 %t298, label %L76, label %L77
L76:
  %t299 = load i64, i64* %lv_out_1
  %t300 = add i64 %t299, 32
  %t301 = load i64, i64* %lv_i_2
  %t302 = mul i64 %t301, 8
  %t303 = add i64 %t300, %t302
  %t304 = add i64 0, 0
  %t305 = inttoptr i64 %t303 to i64*
  store i64 %t304, i64* %t305
  br label %L75
L75:
  %t306 = load i64, i64* %lv_i_2
  %t307 = add i64 0, 1
  %t308 = add i64 %t306, %t307
  store i64 %t308, i64* %lv_i_2
  br label %L74
L77:
  %t309 = load i64, i64* %lv_head_0
  store i64 %t309, i64* %lv_cur_3
  br label %L78
L78:
  %t310 = load i64, i64* %lv_cur_3
  %t311 = add i64 0, 0
  %t313 = icmp ne i64 %t310, %t311
  %t312 = zext i1 %t313 to i64
  %t314 = icmp ne i64 %t312, 0
  br i1 %t314, label %L79, label %L80
L79:
  %t315 = load i64, i64* %lv_out_1
  %t316 = load i64, i64* %lv_out_1
  %t317 = inttoptr i64 %t316 to i64*
  %t318 = load i64, i64* %t317
  %t319 = add i64 0, 1
  %t320 = add i64 %t318, %t319
  %t321 = inttoptr i64 %t315 to i64*
  store i64 %t320, i64* %t321
  %t322 = load i64, i64* %lv_out_1
  %t323 = add i64 %t322, 8
  %t324 = load i64, i64* %lv_out_1
  %t325 = add i64 %t324, 8
  %t326 = inttoptr i64 %t325 to i64*
  %t327 = load i64, i64* %t326
  %t328 = load i64, i64* %lv_cur_3
  %t329 = add i64 %t328, 8
  %t330 = inttoptr i64 %t329 to i64*
  %t331 = load i64, i64* %t330
  %t332 = add i64 %t327, %t331
  %t333 = inttoptr i64 %t323 to i64*
  store i64 %t332, i64* %t333
  %t334 = load i64, i64* %lv_cur_3
  %t335 = add i64 %t334, 16
  %t336 = inttoptr i64 %t335 to i64*
  %t337 = load i64, i64* %t336
  %t338 = add i64 0, 0
  %t340 = icmp eq i64 %t337, %t338
  %t339 = zext i1 %t340 to i64
  %t341 = icmp ne i64 %t339, 0
  br i1 %t341, label %L81, label %L83
L81:
  %t342 = load i64, i64* %lv_out_1
  %t343 = add i64 %t342, 16
  %t344 = load i64, i64* %lv_out_1
  %t345 = add i64 %t344, 16
  %t346 = inttoptr i64 %t345 to i64*
  %t347 = load i64, i64* %t346
  %t348 = add i64 0, 1
  %t349 = add i64 %t347, %t348
  %t350 = inttoptr i64 %t343 to i64*
  store i64 %t349, i64* %t350
  br label %L83
L83:
  %t351 = load i64, i64* %lv_cur_3
  %t352 = add i64 %t351, 8
  %t353 = inttoptr i64 %t352 to i64*
  %t354 = load i64, i64* %t353
  %t355 = load i64, i64* %lv_out_1
  %t356 = add i64 %t355, 24
  %t357 = inttoptr i64 %t356 to i64*
  %t358 = load i64, i64* %t357
  %t360 = icmp sgt i64 %t354, %t358
  %t359 = zext i1 %t360 to i64
  %t361 = icmp ne i64 %t359, 0
  br i1 %t361, label %L84, label %L86
L84:
  %t362 = load i64, i64* %lv_out_1
  %t363 = add i64 %t362, 24
  %t364 = load i64, i64* %lv_cur_3
  %t365 = add i64 %t364, 8
  %t366 = inttoptr i64 %t365 to i64*
  %t367 = load i64, i64* %t366
  %t368 = inttoptr i64 %t363 to i64*
  store i64 %t367, i64* %t368
  br label %L86
L86:
  %t369 = load i64, i64* %lv_cur_3
  %t370 = inttoptr i64 %t369 to i64*
  %t371 = load i64, i64* %t370
  store i64 %t371, i64* %lv_tp_4
  %t372 = load i64, i64* %lv_tp_4
  %t373 = add i64 0, 0
  %t375 = icmp ne i64 %t372, %t373
  %t374 = zext i1 %t375 to i64
  %t376 = icmp ne i64 %t374, 0
  br i1 %t376, label %L87, label %L89
L87:
  br label %L90
L90:
  %t377 = load i64, i64* %lv_tp_4
  %t378 = inttoptr i64 %t377 to i8*
  %t379 = load i8, i8* %t378
  %t380 = zext i8 %t379 to i64
  %t381 = add i64 0, 0
  %t383 = trunc i64 %t381 to i8
  %t382 = zext i8 %t383 to i64
  %t385 = icmp ne i64 %t380, %t382
  %t384 = zext i1 %t385 to i64
  %t386 = icmp ne i64 %t384, 0
  br i1 %t386, label %L91, label %L92
L91:
  %t387 = load i64, i64* %lv_tp_4
  %t388 = inttoptr i64 %t387 to i8*
  %t389 = load i8, i8* %t388
  %t390 = zext i8 %t389 to i64
  %t391 = call i64 @to_lower(i64 %t390)
  %t392 = trunc i64 %t391 to i8
  store i8 %t392, i8* %lv_lower_5
  %t394 = load i8, i8* %lv_lower_5
  %t393 = zext i8 %t394 to i64
  %t396 = trunc i64 %t393 to i8
  %t395 = zext i8 %t396 to i64
  store i64 %t395, i64* %lv_lc_6
  %t397 = load i64, i64* %lv_lc_6
  %t398 = add i64 0, 97
  %t400 = icmp sge i64 %t397, %t398
  %t399 = zext i1 %t400 to i64
  %t401 = icmp ne i64 %t399, 0
  br i1 %t401, label %L93, label %L95
L93:
  %t402 = load i64, i64* %lv_lc_6
  %t403 = add i64 0, 122
  %t405 = icmp sle i64 %t402, %t403
  %t404 = zext i1 %t405 to i64
  %t406 = icmp ne i64 %t404, 0
  br i1 %t406, label %L96, label %L98
L96:
  %t407 = load i64, i64* %lv_lc_6
  %t408 = add i64 0, 97
  %t409 = sub i64 %t407, %t408
  store i64 %t409, i64* %lv_idx_7
  %t410 = load i64, i64* %lv_out_1
  %t411 = add i64 %t410, 32
  %t412 = load i64, i64* %lv_idx_7
  %t413 = mul i64 %t412, 8
  %t414 = add i64 %t411, %t413
  %t415 = load i64, i64* %lv_out_1
  %t416 = add i64 %t415, 32
  %t417 = load i64, i64* %lv_idx_7
  %t418 = mul i64 %t417, 8
  %t419 = add i64 %t416, %t418
  %t420 = inttoptr i64 %t419 to i64*
  %t421 = load i64, i64* %t420
  %t422 = add i64 0, 1
  %t423 = add i64 %t421, %t422
  %t424 = inttoptr i64 %t414 to i64*
  store i64 %t423, i64* %t424
  br label %L98
L98:
  br label %L95
L95:
  %t425 = load i64, i64* %lv_tp_4
  %t426 = add i64 0, 1
  %t427 = add i64 %t425, %t426
  store i64 %t427, i64* %lv_tp_4
  br label %L90
L92:
  br label %L89
L89:
  %t428 = load i64, i64* %lv_cur_3
  %t429 = add i64 %t428, 24
  %t430 = inttoptr i64 %t429 to i64*
  %t431 = load i64, i64* %t430
  store i64 %t431, i64* %lv_cur_3
  br label %L78
L80:
  %t432 = add i64 0, 0
  ret i64 %t432
L99:
  ret i64 0
}

define i64 @print_lines(i64 %arg0) {
entry:
  %lv_head_0 = alloca [8 x i8], align 8
  %lv_n_1 = alloca [8 x i8], align 8
  %lv_cur_2 = alloca [8 x i8], align 8
  %t433 = bitcast [8 x i8]* %lv_head_0 to i64*
  store i64 %arg0, i64* %t433
  %t434 = add i64 0, 1
  store i64 %t434, i64* %lv_n_1
  %t435 = load i64, i64* %lv_head_0
  store i64 %t435, i64* %lv_cur_2
  br label %L100
L100:
  %t436 = load i64, i64* %lv_cur_2
  %t437 = add i64 0, 0
  %t439 = icmp ne i64 %t436, %t437
  %t438 = zext i1 %t439 to i64
  %t440 = icmp ne i64 %t438, 0
  br i1 %t440, label %L101, label %L102
L101:
  %t441 = ptrtoint [7 x i8]* @Lcstr_0 to i64
  call void @lazyc_write_bytes(i64 %t441, i64 7)
  %t442 = load i64, i64* %lv_n_1
  call void @lazyc_print_long(i64 %t442)
  %t443 = ptrtoint [6 x i8]* @Lcstr_1 to i64
  call void @lazyc_write_bytes(i64 %t443, i64 6)
  %t444 = load i64, i64* %lv_cur_2
  %t445 = add i64 %t444, 8
  %t446 = inttoptr i64 %t445 to i64*
  %t447 = load i64, i64* %t446
  call void @lazyc_print_long(i64 %t447)
  %t448 = ptrtoint [8 x i8]* @Lcstr_2 to i64
  call void @lazyc_write_bytes(i64 %t448, i64 8)
  %t449 = load i64, i64* %lv_cur_2
  %t450 = add i64 %t449, 16
  %t451 = inttoptr i64 %t450 to i64*
  %t452 = load i64, i64* %t451
  call void @lazyc_print_long(i64 %t452)
  %t453 = ptrtoint [3 x i8]* @Lcstr_3 to i64
  call void @lazyc_write_bytes(i64 %t453, i64 3)
  %t454 = load i64, i64* %lv_cur_2
  %t455 = inttoptr i64 %t454 to i64*
  %t456 = load i64, i64* %t455
  call void @lazyc_print_string(i64 %t456)
  call void @lazyc_print_newline()
  %t457 = load i64, i64* %lv_n_1
  %t458 = add i64 0, 1
  %t459 = add i64 %t457, %t458
  store i64 %t459, i64* %lv_n_1
  %t460 = load i64, i64* %lv_cur_2
  %t461 = add i64 %t460, 24
  %t462 = inttoptr i64 %t461 to i64*
  %t463 = load i64, i64* %t462
  store i64 %t463, i64* %lv_cur_2
  br label %L100
L102:
  %t464 = add i64 0, 0
  ret i64 %t464
L103:
  ret i64 0
}

define i64 @print_stats(i64 %arg0) {
entry:
  %lv_s_0 = alloca [8 x i8], align 8
  %lv_total_letters_1 = alloca [8 x i8], align 8
  %lv_i_2 = alloca [8 x i8], align 8
  %lv_count_3 = alloca [8 x i8], align 8
  %lv_c_4 = alloca [1 x i8], align 8
  %t465 = bitcast [8 x i8]* %lv_s_0 to i64*
  store i64 %arg0, i64* %t465
  %t466 = ptrtoint [13 x i8]* @Lcstr_4 to i64
  call void @lazyc_write_bytes(i64 %t466, i64 13)
  call void @lazyc_print_newline()
  %t467 = ptrtoint [16 x i8]* @Lcstr_5 to i64
  call void @lazyc_write_bytes(i64 %t467, i64 16)
  %t468 = load i64, i64* %lv_s_0
  %t469 = inttoptr i64 %t468 to i64*
  %t470 = load i64, i64* %t469
  call void @lazyc_print_long(i64 %t470)
  call void @lazyc_print_newline()
  %t471 = ptrtoint [16 x i8]* @Lcstr_6 to i64
  call void @lazyc_write_bytes(i64 %t471, i64 16)
  %t472 = load i64, i64* %lv_s_0
  %t473 = add i64 %t472, 8
  %t474 = inttoptr i64 %t473 to i64*
  %t475 = load i64, i64* %t474
  call void @lazyc_print_long(i64 %t475)
  call void @lazyc_print_newline()
  %t476 = ptrtoint [16 x i8]* @Lcstr_7 to i64
  call void @lazyc_write_bytes(i64 %t476, i64 16)
  %t477 = load i64, i64* %lv_s_0
  %t478 = add i64 %t477, 16
  %t479 = inttoptr i64 %t478 to i64*
  %t480 = load i64, i64* %t479
  call void @lazyc_print_long(i64 %t480)
  call void @lazyc_print_newline()
  %t481 = ptrtoint [16 x i8]* @Lcstr_8 to i64
  call void @lazyc_write_bytes(i64 %t481, i64 16)
  %t482 = load i64, i64* %lv_s_0
  %t483 = add i64 %t482, 24
  %t484 = inttoptr i64 %t483 to i64*
  %t485 = load i64, i64* %t484
  call void @lazyc_print_long(i64 %t485)
  %t486 = ptrtoint [6 x i8]* @Lcstr_9 to i64
  call void @lazyc_write_bytes(i64 %t486, i64 6)
  call void @lazyc_print_newline()
  %t487 = ptrtoint [37 x i8]* @Lcstr_10 to i64
  call void @lazyc_write_bytes(i64 %t487, i64 37)
  call void @lazyc_print_newline()
  %t488 = add i64 0, 0
  store i64 %t488, i64* %lv_total_letters_1
  %t489 = add i64 0, 0
  store i64 %t489, i64* %lv_i_2
  br label %L104
L104:
  %t490 = load i64, i64* %lv_i_2
  %t491 = add i64 0, 26
  %t493 = icmp slt i64 %t490, %t491
  %t492 = zext i1 %t493 to i64
  %t494 = icmp ne i64 %t492, 0
  br i1 %t494, label %L106, label %L107
L106:
  %t495 = load i64, i64* %lv_s_0
  %t496 = add i64 %t495, 32
  %t497 = load i64, i64* %lv_i_2
  %t498 = mul i64 %t497, 8
  %t499 = add i64 %t496, %t498
  %t500 = inttoptr i64 %t499 to i64*
  %t501 = load i64, i64* %t500
  store i64 %t501, i64* %lv_count_3
  %t502 = load i64, i64* %lv_total_letters_1
  %t503 = load i64, i64* %lv_count_3
  %t504 = add i64 %t502, %t503
  store i64 %t504, i64* %lv_total_letters_1
  %t505 = load i64, i64* %lv_count_3
  %t506 = add i64 0, 0
  %t508 = icmp sgt i64 %t505, %t506
  %t507 = zext i1 %t508 to i64
  %t509 = icmp ne i64 %t507, 0
  br i1 %t509, label %L108, label %L110
L108:
  %t510 = add i64 0, 97
  %t511 = load i64, i64* %lv_i_2
  %t512 = add i64 %t510, %t511
  %t514 = trunc i64 %t512 to i8
  %t513 = zext i8 %t514 to i64
  %t515 = trunc i64 %t513 to i8
  store i8 %t515, i8* %lv_c_4
  %t516 = ptrtoint [4 x i8]* @Lcstr_11 to i64
  call void @lazyc_write_bytes(i64 %t516, i64 4)
  %t518 = load i8, i8* %lv_c_4
  %t517 = zext i8 %t518 to i64
  call void @lazyc_print_char(i64 %t517)
  %t519 = ptrtoint [3 x i8]* @Lcstr_12 to i64
  call void @lazyc_write_bytes(i64 %t519, i64 3)
  %t520 = load i64, i64* %lv_count_3
  call void @lazyc_print_long(i64 %t520)
  call void @lazyc_print_newline()
  br label %L110
L110:
  br label %L105
L105:
  %t521 = load i64, i64* %lv_i_2
  %t522 = add i64 0, 1
  %t523 = add i64 %t521, %t522
  store i64 %t523, i64* %lv_i_2
  br label %L104
L107:
  %t524 = ptrtoint [17 x i8]* @Lcstr_13 to i64
  call void @lazyc_write_bytes(i64 %t524, i64 17)
  %t525 = load i64, i64* %lv_total_letters_1
  call void @lazyc_print_long(i64 %t525)
  call void @lazyc_print_newline()
  %t526 = add i64 0, 0
  ret i64 %t526
L111:
  ret i64 0
}

define i64 @fib(i64 %arg0) {
entry:
  %lv_n_0 = alloca [8 x i8], align 8
  %t527 = bitcast [8 x i8]* %lv_n_0 to i64*
  store i64 %arg0, i64* %t527
  %t528 = load i64, i64* %lv_n_0
  %t529 = add i64 0, 2
  %t531 = icmp slt i64 %t528, %t529
  %t530 = zext i1 %t531 to i64
  %t532 = icmp ne i64 %t530, 0
  br i1 %t532, label %L112, label %L114
L112:
  %t533 = load i64, i64* %lv_n_0
  ret i64 %t533
L115:
  br label %L114
L114:
  %t534 = load i64, i64* %lv_n_0
  %t535 = add i64 0, 1
  %t536 = sub i64 %t534, %t535
  %t537 = call i64 @fib(i64 %t536)
  %t538 = load i64, i64* %lv_n_0
  %t539 = add i64 0, 2
  %t540 = sub i64 %t538, %t539
  %t541 = call i64 @fib(i64 %t540)
  %t542 = add i64 %t537, %t541
  ret i64 %t542
L116:
  ret i64 0
}

define i64 @lazyc_user_main() {
entry:
  %lv_doc_0 = alloca [8 x i8], align 8
  %lv_ok_1 = alloca [1 x i8], align 8
  %lv_contents_2 = alloca [8 x i8], align 8
  %lv_total_3 = alloca [8 x i8], align 8
  %lv_head_4 = alloca [8 x i8], align 8
  %lv_s_5 = alloca [240 x i8], align 8
  %lv_even_total_6 = alloca [8 x i8], align 8
  %lv_bailed_at_7 = alloca [8 x i8], align 8
  %lv_i_8 = alloca [8 x i8], align 8
  %lv_big_9 = alloca [8 x i8], align 8
  %lv_truncated_10 = alloca [4 x i8], align 8
  %lv_back_11 = alloca [8 x i8], align 8
  %lv_small_12 = alloca [1 x i8], align 8
  %lv_small_back_13 = alloca [8 x i8], align 8
  %t543 = ptrtoint [137 x i8]* @Lstr_0 to i64
  store i64 %t543, i64* %lv_doc_0
  %t544 = ptrtoint [26 x i8]* @Lstr_1 to i64
  %t545 = load i64, i64* %lv_doc_0
  %t546 = call i64 @lazyc_writef(i64 %t544, i64 %t545)
  %t547 = trunc i64 %t546 to i8
  store i8 %t547, i8* %lv_ok_1
  %t549 = load i8, i8* %lv_ok_1
  %t548 = zext i8 %t549 to i64
  %t551 = icmp eq i64 %t548, 0
  %t550 = zext i1 %t551 to i64
  %t552 = icmp ne i64 %t550, 0
  br i1 %t552, label %L117, label %L119
L117:
  %t553 = ptrtoint [33 x i8]* @Lcstr_14 to i64
  call void @lazyc_write_bytes(i64 %t553, i64 33)
  call void @lazyc_print_newline()
  %t554 = add i64 0, 1
  ret i64 %t554
L120:
  br label %L119
L119:
  %t555 = ptrtoint [26 x i8]* @Lstr_2 to i64
  %t556 = call i64 @lazyc_readf(i64 %t555)
  store i64 %t556, i64* %lv_contents_2
  %t557 = load i64, i64* %lv_contents_2
  %t558 = add i64 0, 0
  %t560 = icmp eq i64 %t557, %t558
  %t559 = zext i1 %t560 to i64
  %t561 = icmp ne i64 %t559, 0
  br i1 %t561, label %L121, label %L123
L121:
  %t562 = ptrtoint [37 x i8]* @Lcstr_15 to i64
  call void @lazyc_write_bytes(i64 %t562, i64 37)
  call void @lazyc_print_newline()
  %t563 = add i64 0, 2
  ret i64 %t563
L124:
  br label %L123
L123:
  %t564 = load i64, i64* %lv_contents_2
  %t565 = call i64 @strlen_b(i64 %t564)
  store i64 %t565, i64* %lv_total_3
  %t566 = ptrtoint [9 x i8]* @Lcstr_16 to i64
  call void @lazyc_write_bytes(i64 %t566, i64 9)
  %t567 = load i64, i64* %lv_total_3
  call void @lazyc_print_long(i64 %t567)
  %t568 = ptrtoint [20 x i8]* @Lcstr_17 to i64
  call void @lazyc_write_bytes(i64 %t568, i64 20)
  call void @lazyc_print_newline()
  call void @lazyc_print_newline()
  %t569 = load i64, i64* %lv_contents_2
  %t570 = call i64 @split_lines(i64 %t569)
  store i64 %t570, i64* %lv_head_4
  %t571 = ptrtoint [13 x i8]* @Lcstr_18 to i64
  call void @lazyc_write_bytes(i64 %t571, i64 13)
  call void @lazyc_print_newline()
  %t572 = load i64, i64* %lv_head_4
  %t573 = call i64 @print_lines(i64 %t572)
  call void @lazyc_print_newline()
  %t574 = bitcast [240 x i8]* %lv_s_5 to i8*
  call void @llvm.memset.p0i8.i64(i8* %t574, i8 0, i64 240, i1 false)
  %t575 = load i64, i64* %lv_head_4
  %t576 = ptrtoint [240 x i8]* %lv_s_5 to i64
  %t577 = call i64 @compute_stats(i64 %t575, i64 %t576)
  %t578 = ptrtoint [240 x i8]* %lv_s_5 to i64
  %t579 = call i64 @print_stats(i64 %t578)
  call void @lazyc_print_newline()
  %t580 = ptrtoint [14 x i8]* @Lcstr_19 to i64
  call void @lazyc_write_bytes(i64 %t580, i64 14)
  call void @lazyc_print_newline()
  %t581 = ptrtoint [15 x i8]* @Lcstr_20 to i64
  call void @lazyc_write_bytes(i64 %t581, i64 15)
  %t582 = add i64 0, 10
  %t583 = call i64 @fib(i64 %t582)
  call void @lazyc_print_long(i64 %t583)
  %t584 = ptrtoint [16 x i8]* @Lcstr_21 to i64
  call void @lazyc_write_bytes(i64 %t584, i64 16)
  call void @lazyc_print_newline()
  %t585 = ptrtoint [15 x i8]* @Lcstr_22 to i64
  call void @lazyc_write_bytes(i64 %t585, i64 15)
  %t586 = add i64 0, 15
  %t587 = call i64 @fib(i64 %t586)
  call void @lazyc_print_long(i64 %t587)
  %t588 = ptrtoint [17 x i8]* @Lcstr_23 to i64
  call void @lazyc_write_bytes(i64 %t588, i64 17)
  call void @lazyc_print_newline()
  %t589 = ptrtoint [15 x i8]* @Lcstr_24 to i64
  call void @lazyc_write_bytes(i64 %t589, i64 15)
  %t590 = add i64 0, 2
  %t591 = add i64 0, 10
  %t592 = call i64 @ipow(i64 %t590, i64 %t591)
  call void @lazyc_print_long(i64 %t592)
  %t593 = ptrtoint [18 x i8]* @Lcstr_25 to i64
  call void @lazyc_write_bytes(i64 %t593, i64 18)
  call void @lazyc_print_newline()
  %t594 = ptrtoint [15 x i8]* @Lcstr_26 to i64
  call void @lazyc_write_bytes(i64 %t594, i64 15)
  %t595 = add i64 0, 3
  %t596 = add i64 0, 5
  %t597 = call i64 @ipow(i64 %t595, i64 %t596)
  call void @lazyc_print_long(i64 %t597)
  %t598 = ptrtoint [17 x i8]* @Lcstr_27 to i64
  call void @lazyc_write_bytes(i64 %t598, i64 17)
  call void @lazyc_print_newline()
  %t599 = add i64 0, 0
  store i64 %t599, i64* %lv_even_total_6
  %t600 = add i64 0, -1
  store i64 %t600, i64* %lv_bailed_at_7
  %t601 = add i64 0, 0
  store i64 %t601, i64* %lv_i_8
  br label %L125
L125:
  %t602 = load i64, i64* %lv_i_8
  %t603 = add i64 0, 20
  %t605 = icmp slt i64 %t602, %t603
  %t604 = zext i1 %t605 to i64
  %t606 = icmp ne i64 %t604, 0
  br i1 %t606, label %L127, label %L128
L127:
  %t607 = load i64, i64* %lv_i_8
  %t608 = add i64 0, 2
  %t609 = srem i64 %t607, %t608
  %t610 = add i64 0, 1
  %t612 = icmp eq i64 %t609, %t610
  %t611 = zext i1 %t612 to i64
  %t613 = icmp ne i64 %t611, 0
  br i1 %t613, label %L129, label %L131
L129:
  br label %L126
L132:
  br label %L131
L131:
  %t614 = load i64, i64* %lv_i_8
  %t615 = add i64 0, 14
  %t617 = icmp eq i64 %t614, %t615
  %t616 = zext i1 %t617 to i64
  %t618 = icmp ne i64 %t616, 0
  br i1 %t618, label %L133, label %L135
L133:
  %t619 = load i64, i64* %lv_i_8
  store i64 %t619, i64* %lv_bailed_at_7
  br label %L128
L136:
  br label %L135
L135:
  %t620 = load i64, i64* %lv_even_total_6
  %t621 = load i64, i64* %lv_i_8
  %t622 = add i64 %t620, %t621
  store i64 %t622, i64* %lv_even_total_6
  br label %L126
L126:
  %t623 = load i64, i64* %lv_i_8
  %t624 = add i64 0, 1
  %t625 = add i64 %t623, %t624
  store i64 %t625, i64* %lv_i_8
  br label %L125
L128:
  %t626 = ptrtoint [51 x i8]* @Lcstr_28 to i64
  call void @lazyc_write_bytes(i64 %t626, i64 51)
  %t627 = load i64, i64* %lv_even_total_6
  call void @lazyc_print_long(i64 %t627)
  %t628 = ptrtoint [32 x i8]* @Lcstr_29 to i64
  call void @lazyc_write_bytes(i64 %t628, i64 32)
  call void @lazyc_print_newline()
  %t629 = ptrtoint [14 x i8]* @Lcstr_30 to i64
  call void @lazyc_write_bytes(i64 %t629, i64 14)
  %t630 = load i64, i64* %lv_bailed_at_7
  call void @lazyc_print_long(i64 %t630)
  call void @lazyc_print_newline()
  %t631 = add i64 0, 1000
  store i64 %t631, i64* %lv_big_9
  %t632 = load i64, i64* %lv_big_9
  %t634 = trunc i64 %t632 to i32
  %t633 = sext i32 %t634 to i64
  %t635 = trunc i64 %t633 to i32
  store i32 %t635, i32* %lv_truncated_10
  %t637 = load i32, i32* %lv_truncated_10
  %t636 = sext i32 %t637 to i64
  %t639 = trunc i64 %t636 to i32
  %t638 = sext i32 %t639 to i64
  store i64 %t638, i64* %lv_back_11
  %t640 = load i64, i64* %lv_big_9
  %t642 = trunc i64 %t640 to i8
  %t641 = zext i8 %t642 to i64
  %t643 = trunc i64 %t641 to i8
  store i8 %t643, i8* %lv_small_12
  %t645 = load i8, i8* %lv_small_12
  %t644 = zext i8 %t645 to i64
  %t647 = trunc i64 %t644 to i8
  %t646 = zext i8 %t647 to i64
  store i64 %t646, i64* %lv_small_back_13
  %t648 = ptrtoint [37 x i8]* @Lcstr_31 to i64
  call void @lazyc_write_bytes(i64 %t648, i64 37)
  %t649 = load i64, i64* %lv_big_9
  call void @lazyc_print_long(i64 %t649)
  %t650 = ptrtoint [4 x i8]* @Lcstr_32 to i64
  call void @lazyc_write_bytes(i64 %t650, i64 4)
  %t651 = load i64, i64* %lv_back_11
  call void @lazyc_print_long(i64 %t651)
  %t652 = ptrtoint [24 x i8]* @Lcstr_33 to i64
  call void @lazyc_write_bytes(i64 %t652, i64 24)
  call void @lazyc_print_newline()
  %t653 = ptrtoint [25 x i8]* @Lcstr_34 to i64
  call void @lazyc_write_bytes(i64 %t653, i64 25)
  %t654 = load i64, i64* %lv_big_9
  call void @lazyc_print_long(i64 %t654)
  %t655 = ptrtoint [4 x i8]* @Lcstr_35 to i64
  call void @lazyc_write_bytes(i64 %t655, i64 4)
  %t656 = load i64, i64* %lv_small_back_13
  call void @lazyc_print_long(i64 %t656)
  %t657 = ptrtoint [23 x i8]* @Lcstr_36 to i64
  call void @lazyc_write_bytes(i64 %t657, i64 23)
  call void @lazyc_print_newline()
  %t658 = load i64, i64* %lv_head_4
  %t659 = call i64 @free_list(i64 %t658)
  %t660 = load i64, i64* %lv_contents_2
  %t661 = call i64 @lazyc_free(i64 %t660)
  call void @lazyc_print_newline()
  %t662 = ptrtoint [2 x i8]* @Lcstr_37 to i64
  call void @lazyc_write_bytes(i64 %t662, i64 2)
  call void @lazyc_print_newline()
  %t663 = add i64 0, 0
  ret i64 %t663
L137:
  ret i64 0
}

; --- string constants ---
@Lstr_0 = private constant [132 x i8] [i8 84, i8 104, i8 101, i8 32, i8 113, i8 117, i8 105, i8 99, i8 107, i8 32, i8 98, i8 114, i8 111, i8 119, i8 110, i8 32, i8 102, i8 111, i8 120, i8 10, i8 106, i8 117, i8 109, i8 112, i8 115, i8 32, i8 111, i8 118, i8 101, i8 114, i8 32, i8 116, i8 104, i8 101, i8 32, i8 108, i8 97, i8 122, i8 121, i8 32, i8 100, i8 111, i8 103, i8 46, i8 10, i8 10, i8 77, i8 121, i8 108, i8 97, i8 110, i8 103, i8 32, i8 105, i8 115, i8 32, i8 110, i8 111, i8 119, i8 32, i8 115, i8 101, i8 108, i8 102, i8 45, i8 104, i8 111, i8 115, i8 116, i8 105, i8 110, i8 103, i8 45, i8 114, i8 101, i8 97, i8 100, i8 121, i8 46, i8 10, i8 32, i8 32, i8 105, i8 110, i8 100, i8 101, i8 110, i8 116, i8 101, i8 100, i8 32, i8 108, i8 105, i8 110, i8 101, i8 32, i8 104, i8 101, i8 114, i8 101, i8 10, i8 76, i8 97, i8 115, i8 116, i8 32, i8 108, i8 105, i8 110, i8 101, i8 44, i8 32, i8 110, i8 111, i8 32, i8 116, i8 114, i8 97, i8 105, i8 108, i8 105, i8 110, i8 103, i8 32, i8 110, i8 101, i8 119, i8 108, i8 105, i8 110, i8 101, i8 0]
@Lstr_1 = private constant [26 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 116, i8 101, i8 120, i8 116, i8 45, i8 115, i8 116, i8 97, i8 116, i8 115, i8 45, i8 105, i8 110, i8 112, i8 117, i8 116, i8 46, i8 116, i8 120, i8 116, i8 0]
@Lstr_2 = private constant [26 x i8] [i8 47, i8 116, i8 109, i8 112, i8 47, i8 116, i8 101, i8 120, i8 116, i8 45, i8 115, i8 116, i8 97, i8 116, i8 115, i8 45, i8 105, i8 110, i8 112, i8 117, i8 116, i8 46, i8 116, i8 120, i8 116, i8 0]
@Lcstr_0 = private constant [7 x i8] [i8 32, i8 32, i8 108, i8 105, i8 110, i8 101, i8 32]
@Lcstr_1 = private constant [6 x i8] [i8 32, i8 40, i8 108, i8 101, i8 110, i8 61]
@Lcstr_2 = private constant [8 x i8] [i8 44, i8 32, i8 102, i8 105, i8 114, i8 115, i8 116, i8 61]
@Lcstr_3 = private constant [3 x i8] [i8 41, i8 58, i8 32]
@Lcstr_4 = private constant [13 x i8] [i8 45, i8 45, i8 45, i8 32, i8 115, i8 116, i8 97, i8 116, i8 115, i8 32, i8 45, i8 45, i8 45]
@Lcstr_5 = private constant [16 x i8] [i8 32, i8 32, i8 108, i8 105, i8 110, i8 101, i8 115, i8 58, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32, i8 32]
@Lcstr_6 = private constant [16 x i8] [i8 32, i8 32, i8 116, i8 111, i8 116, i8 97, i8 108, i8 32, i8 98, i8 121, i8 116, i8 101, i8 115, i8 58, i8 32, i8 32]
@Lcstr_7 = private constant [16 x i8] [i8 32, i8 32, i8 98, i8 108, i8 97, i8 110, i8 107, i8 32, i8 108, i8 105, i8 110, i8 101, i8 115, i8 58, i8 32, i8 32]
@Lcstr_8 = private constant [16 x i8] [i8 32, i8 32, i8 108, i8 111, i8 110, i8 103, i8 101, i8 115, i8 116, i8 32, i8 108, i8 105, i8 110, i8 101, i8 58, i8 32]
@Lcstr_9 = private constant [6 x i8] [i8 32, i8 98, i8 121, i8 116, i8 101, i8 115]
@Lcstr_10 = private constant [37 x i8] [i8 32, i8 32, i8 108, i8 101, i8 116, i8 116, i8 101, i8 114, i8 32, i8 99, i8 111, i8 117, i8 110, i8 116, i8 115, i8 32, i8 40, i8 97, i8 46, i8 46, i8 122, i8 44, i8 32, i8 111, i8 110, i8 108, i8 121, i8 32, i8 110, i8 111, i8 110, i8 122, i8 101, i8 114, i8 111, i8 41, i8 58]
@Lcstr_11 = private constant [4 x i8] [i8 32, i8 32, i8 32, i8 32]
@Lcstr_12 = private constant [3 x i8] [i8 32, i8 61, i8 32]
@Lcstr_13 = private constant [17 x i8] [i8 32, i8 32, i8 116, i8 111, i8 116, i8 97, i8 108, i8 32, i8 108, i8 101, i8 116, i8 116, i8 101, i8 114, i8 115, i8 58, i8 32]
@Lcstr_14 = private constant [33 x i8] [i8 101, i8 114, i8 114, i8 111, i8 114, i8 58, i8 32, i8 99, i8 111, i8 117, i8 108, i8 100, i8 32, i8 110, i8 111, i8 116, i8 32, i8 119, i8 114, i8 105, i8 116, i8 101, i8 32, i8 105, i8 110, i8 112, i8 117, i8 116, i8 32, i8 102, i8 105, i8 108, i8 101]
@Lcstr_15 = private constant [37 x i8] [i8 101, i8 114, i8 114, i8 111, i8 114, i8 58, i8 32, i8 99, i8 111, i8 117, i8 108, i8 100, i8 32, i8 110, i8 111, i8 116, i8 32, i8 114, i8 101, i8 97, i8 100, i8 32, i8 98, i8 97, i8 99, i8 107, i8 32, i8 105, i8 110, i8 112, i8 117, i8 116, i8 32, i8 102, i8 105, i8 108, i8 101]
@Lcstr_16 = private constant [9 x i8] [i8 61, i8 61, i8 61, i8 32, i8 114, i8 101, i8 97, i8 100, i8 32]
@Lcstr_17 = private constant [20 x i8] [i8 32, i8 98, i8 121, i8 116, i8 101, i8 115, i8 32, i8 102, i8 114, i8 111, i8 109, i8 32, i8 100, i8 105, i8 115, i8 107, i8 32, i8 61, i8 61, i8 61]
@Lcstr_18 = private constant [13 x i8] [i8 61, i8 61, i8 61, i8 32, i8 108, i8 105, i8 110, i8 101, i8 115, i8 32, i8 61, i8 61, i8 61]
@Lcstr_19 = private constant [14 x i8] [i8 61, i8 61, i8 61, i8 32, i8 115, i8 97, i8 110, i8 105, i8 116, i8 121, i8 32, i8 61, i8 61, i8 61]
@Lcstr_20 = private constant [15 x i8] [i8 32, i8 32, i8 102, i8 105, i8 98, i8 40, i8 49, i8 48, i8 41, i8 32, i8 32, i8 32, i8 32, i8 61, i8 32]
@Lcstr_21 = private constant [16 x i8] [i8 32, i8 32, i8 32, i8 40, i8 101, i8 120, i8 112, i8 101, i8 99, i8 116, i8 101, i8 100, i8 32, i8 53, i8 53, i8 41]
@Lcstr_22 = private constant [15 x i8] [i8 32, i8 32, i8 102, i8 105, i8 98, i8 40, i8 49, i8 53, i8 41, i8 32, i8 32, i8 32, i8 32, i8 61, i8 32]
@Lcstr_23 = private constant [17 x i8] [i8 32, i8 32, i8 32, i8 40, i8 101, i8 120, i8 112, i8 101, i8 99, i8 116, i8 101, i8 100, i8 32, i8 54, i8 49, i8 48, i8 41]
@Lcstr_24 = private constant [15 x i8] [i8 32, i8 32, i8 105, i8 112, i8 111, i8 119, i8 40, i8 50, i8 44, i8 49, i8 48, i8 41, i8 32, i8 61, i8 32]
@Lcstr_25 = private constant [18 x i8] [i8 32, i8 32, i8 32, i8 40, i8 101, i8 120, i8 112, i8 101, i8 99, i8 116, i8 101, i8 100, i8 32, i8 49, i8 48, i8 50, i8 52, i8 41]
@Lcstr_26 = private constant [15 x i8] [i8 32, i8 32, i8 105, i8 112, i8 111, i8 119, i8 40, i8 51, i8 44, i8 32, i8 53, i8 41, i8 32, i8 61, i8 32]
@Lcstr_27 = private constant [17 x i8] [i8 32, i8 32, i8 32, i8 40, i8 101, i8 120, i8 112, i8 101, i8 99, i8 116, i8 101, i8 100, i8 32, i8 50, i8 52, i8 51, i8 41]
@Lcstr_28 = private constant [51 x i8] [i8 32, i8 32, i8 101, i8 118, i8 101, i8 110, i8 45, i8 115, i8 117, i8 109, i8 32, i8 48, i8 46, i8 46, i8 49, i8 52, i8 32, i8 115, i8 116, i8 101, i8 112, i8 32, i8 50, i8 32, i8 40, i8 115, i8 107, i8 105, i8 112, i8 32, i8 111, i8 100, i8 100, i8 115, i8 44, i8 32, i8 98, i8 114, i8 101, i8 97, i8 107, i8 32, i8 97, i8 116, i8 32, i8 49, i8 52, i8 41, i8 32, i8 61, i8 32]
@Lcstr_29 = private constant [32 x i8] [i8 32, i8 40, i8 101, i8 120, i8 112, i8 101, i8 99, i8 116, i8 101, i8 100, i8 32, i8 48, i8 43, i8 50, i8 43, i8 52, i8 43, i8 54, i8 43, i8 56, i8 43, i8 49, i8 48, i8 43, i8 49, i8 50, i8 32, i8 61, i8 32, i8 52, i8 50, i8 41]
@Lcstr_30 = private constant [14 x i8] [i8 32, i8 32, i8 98, i8 97, i8 105, i8 108, i8 101, i8 100, i8 32, i8 97, i8 116, i8 32, i8 61, i8 32]
@Lcstr_31 = private constant [37 x i8] [i8 32, i8 32, i8 99, i8 97, i8 115, i8 116, i8 32, i8 76, i8 111, i8 110, i8 103, i8 45, i8 62, i8 87, i8 104, i8 111, i8 108, i8 101, i8 45, i8 62, i8 76, i8 111, i8 110, i8 103, i8 32, i8 114, i8 111, i8 117, i8 110, i8 100, i8 45, i8 116, i8 114, i8 105, i8 112, i8 58, i8 32]
@Lcstr_32 = private constant [4 x i8] [i8 32, i8 45, i8 62, i8 32]
@Lcstr_33 = private constant [24 x i8] [i8 32, i8 40, i8 101, i8 120, i8 112, i8 101, i8 99, i8 116, i8 101, i8 100, i8 32, i8 49, i8 48, i8 48, i8 48, i8 32, i8 45, i8 62, i8 32, i8 49, i8 48, i8 48, i8 48, i8 41]
@Lcstr_34 = private constant [25 x i8] [i8 32, i8 32, i8 99, i8 97, i8 115, i8 116, i8 32, i8 76, i8 111, i8 110, i8 103, i8 45, i8 62, i8 66, i8 121, i8 116, i8 101, i8 45, i8 62, i8 76, i8 111, i8 110, i8 103, i8 58, i8 32]
@Lcstr_35 = private constant [4 x i8] [i8 32, i8 45, i8 62, i8 32]
@Lcstr_36 = private constant [23 x i8] [i8 32, i8 40, i8 101, i8 120, i8 112, i8 101, i8 99, i8 116, i8 101, i8 100, i8 32, i8 49, i8 48, i8 48, i8 48, i8 32, i8 45, i8 62, i8 32, i8 50, i8 51, i8 50, i8 41]
@Lcstr_37 = private constant [2 x i8] [i8 79, i8 75]

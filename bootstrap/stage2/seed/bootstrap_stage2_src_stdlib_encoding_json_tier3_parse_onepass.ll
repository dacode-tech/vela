; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier3/parse_onepass.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier3/parse_onepass.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @__vela_page_alloc(i64)

declare i64 @__tui_buf_store(i64, i64, i64)

declare i64 @__tui_buf_load(i64, i64)

declare i64 @strlen(i64)

declare i64 @__json_read_byte(i64, i64)

declare i64 @__json_skip_ws(i64, i64, i64)

declare i64 @__json_skip_string(i64, i64, i64)

declare i64 @__json_pool_push(i64, i64, i64)

declare i64 @__json_pool_init(i64, i64, i64)

declare i64 @__json_pool_set_root(i64, i64)

declare i64 @__json_open_container(i64, i64, i64, i64)

declare i64 @__json_close_container(i64, i64, i64, i64)

declare i64 @__json_push_string(i64, i64, i64, i64, i64, i64)

declare i64 @__json_parse_scalar_fast(i64, i64, i64, i64)

declare i64 @__json_depth_load(i64)

declare i64 @__json_depth_store(i64, i64)

declare i64 @__json_ctx_inc_count(i64, i64)

define internal i64 @OP_T_NULL() {
entry:
  ret i64 0
}

define internal i64 @OP_T_BOOL() {
entry:
  ret i64 1
}

define internal i64 @OP_T_NUMBER() {
entry:
  ret i64 2
}

define internal i64 @OP_T_STRING() {
entry:
  ret i64 3
}

define internal i64 @OP_T_ARRAY() {
entry:
  ret i64 4
}

define internal i64 @OP_T_OBJECT() {
entry:
  ret i64 5
}

define internal i64 @OP_T_KEY() {
entry:
  ret i64 6
}

define internal i64 @OP_POOL_HEADER() {
entry:
  ret i64 32
}

define internal i64 @OP_NODE_SIZE() {
entry:
  ret i64 16
}

define internal i64 @OP_STACK_MAX() {
entry:
  ret i64 256
}

define internal i64 @op_find_scalar_end(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %len = alloca i64, align 8
  store i64 %2, ptr %len, align 4
  %p = alloca i64, align 8
  %pos1 = load i64, ptr %pos, align 4
  store i64 %pos1, ptr %p, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge48, %entry
  %p2 = load i64, ptr %p, align 4
  %len3 = load i64, ptr %len, align 4
  %lt = icmp slt i64 %p2, %len3
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input4 = load i64, ptr %input, align 4
  %p5 = load i64, ptr %p, align 4
  %call = call i64 @__json_read_byte(i64 %input4, i64 %p5)
  %eq = icmp eq i64 %call, 44
  %eq.i64 = zext i1 %eq to i64
  %cond6 = trunc i64 %eq.i64 to i1
  br i1 %cond6, label %then, label %else

while.end:                                        ; preds = %while.cond
  %p51 = load i64, ptr %p, align 4
  ret i64 %p51

then:                                             ; preds = %while.body
  %p7 = load i64, ptr %p, align 4
  ret i64 %p7

else:                                             ; preds = %while.body
  br label %merge

merge:                                            ; preds = %else
  %eq8 = icmp eq i64 %call, 125
  %eq.i649 = zext i1 %eq8 to i64
  %cond10 = trunc i64 %eq.i649 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge
  %p14 = load i64, ptr %p, align 4
  ret i64 %p14

else12:                                           ; preds = %merge
  br label %merge13

merge13:                                          ; preds = %else12
  %eq15 = icmp eq i64 %call, 93
  %eq.i6416 = zext i1 %eq15 to i64
  %cond17 = trunc i64 %eq.i6416 to i1
  br i1 %cond17, label %then18, label %else19

then18:                                           ; preds = %merge13
  %p21 = load i64, ptr %p, align 4
  ret i64 %p21

else19:                                           ; preds = %merge13
  br label %merge20

merge20:                                          ; preds = %else19
  %eq22 = icmp eq i64 %call, 32
  %eq.i6423 = zext i1 %eq22 to i64
  %cond24 = trunc i64 %eq.i6423 to i1
  br i1 %cond24, label %then25, label %else26

then25:                                           ; preds = %merge20
  %p28 = load i64, ptr %p, align 4
  ret i64 %p28

else26:                                           ; preds = %merge20
  br label %merge27

merge27:                                          ; preds = %else26
  %eq29 = icmp eq i64 %call, 9
  %eq.i6430 = zext i1 %eq29 to i64
  %cond31 = trunc i64 %eq.i6430 to i1
  br i1 %cond31, label %then32, label %else33

then32:                                           ; preds = %merge27
  %p35 = load i64, ptr %p, align 4
  ret i64 %p35

else33:                                           ; preds = %merge27
  br label %merge34

merge34:                                          ; preds = %else33
  %eq36 = icmp eq i64 %call, 10
  %eq.i6437 = zext i1 %eq36 to i64
  %cond38 = trunc i64 %eq.i6437 to i1
  br i1 %cond38, label %then39, label %else40

then39:                                           ; preds = %merge34
  %p42 = load i64, ptr %p, align 4
  ret i64 %p42

else40:                                           ; preds = %merge34
  br label %merge41

merge41:                                          ; preds = %else40
  %eq43 = icmp eq i64 %call, 13
  %eq.i6444 = zext i1 %eq43 to i64
  %cond45 = trunc i64 %eq.i6444 to i1
  br i1 %cond45, label %then46, label %else47

then46:                                           ; preds = %merge41
  %p49 = load i64, ptr %p, align 4
  ret i64 %p49

else47:                                           ; preds = %merge41
  br label %merge48

merge48:                                          ; preds = %else47
  %p50 = load i64, ptr %p, align 4
  %add = add i64 %p50, 1
  store i64 %add, ptr %p, align 4
  br label %while.cond
}

define i64 @json_pool_parse_onepass(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %pool_cap = alloca i64, align 8
  %add = add i64 %call, 1
  store i64 %add, ptr %pool_cap, align 4
  %pool_cap2 = load i64, ptr %pool_cap, align 4
  %lt = icmp slt i64 %pool_cap2, 64
  %lt.i64 = zext i1 %lt to i64
  %cond = trunc i64 %lt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  store i64 64, ptr %pool_cap, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ]
  %call3 = call i64 @OP_POOL_HEADER()
  %pool_cap4 = load i64, ptr %pool_cap, align 4
  %call5 = call i64 @OP_NODE_SIZE()
  %mul = mul i64 %pool_cap4, %call5
  %add6 = add i64 %call3, %mul
  %call7 = call i64 @OP_STACK_MAX()
  %mul8 = mul i64 %call7, 24
  %add9 = add i64 %add6, %mul8
  %add10 = add i64 %add9, 8
  %call11 = call i64 @__vela_page_alloc(i64 %add10)
  %add12 = add i64 %call11, %add6
  %add13 = add i64 %add12, %mul8
  %pool_cap14 = load i64, ptr %pool_cap, align 4
  %call15 = call i64 @__json_pool_init(i64 %call11, i64 %pool_cap14, i64 %call)
  %call16 = call i64 @__json_depth_store(i64 %add13, i64 0)
  %pos = alloca i64, align 8
  %input17 = load i64, ptr %input, align 4
  %call18 = call i64 @__json_skip_ws(i64 %input17, i64 0, i64 %call)
  store i64 %call18, ptr %pos, align 4
  %pos19 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos19, %call
  %ge.i64 = zext i1 %ge to i64
  %cond20 = trunc i64 %ge.i64 to i1
  br i1 %cond20, label %then21, label %else22

then21:                                           ; preds = %merge
  %call24 = call i64 @OP_T_NULL()
  %call25 = call i64 @__json_pool_push(i64 %call11, i64 %call24, i64 0)
  %call26 = call i64 @__json_pool_set_root(i64 %call11, i64 0)
  ret i64 %call11

else22:                                           ; preds = %merge
  br label %merge23

merge23:                                          ; preds = %else22
  %input27 = load i64, ptr %input, align 4
  %pos28 = load i64, ptr %pos, align 4
  %call29 = call i64 @__json_read_byte(i64 %input27, i64 %pos28)
  %ne = icmp ne i64 %call29, 123
  %ne.i64 = zext i1 %ne to i64
  %cond30 = trunc i64 %ne.i64 to i1
  br i1 %cond30, label %then31, label %else32

then31:                                           ; preds = %merge23
  %ne34 = icmp ne i64 %call29, 91
  %ne.i6435 = zext i1 %ne34 to i64
  %cond36 = trunc i64 %ne.i6435 to i1
  br i1 %cond36, label %then37, label %else38

else32:                                           ; preds = %merge23
  br label %merge33

merge33:                                          ; preds = %else32, %merge39
  %ifval60 = phi i64 [ 0, %merge39 ], [ 0, %else32 ]
  %eq61 = icmp eq i64 %call29, 123
  %eq.i6462 = zext i1 %eq61 to i64
  %cond63 = trunc i64 %eq.i6462 to i1
  br i1 %cond63, label %then64, label %else65

then37:                                           ; preds = %then31
  %eq = icmp eq i64 %call29, 34
  %eq.i64 = zext i1 %eq to i64
  %cond40 = trunc i64 %eq.i64 to i1
  br i1 %cond40, label %then41, label %else42

else38:                                           ; preds = %then31
  br label %merge39

merge39:                                          ; preds = %else38
  br label %merge33

then41:                                           ; preds = %then37
  %input44 = load i64, ptr %input, align 4
  %pos45 = load i64, ptr %pos, align 4
  %call46 = call i64 @__json_skip_string(i64 %input44, i64 %pos45, i64 %call)
  %pos47 = load i64, ptr %pos, align 4
  %add48 = add i64 %pos47, 1
  %pos49 = load i64, ptr %pos, align 4
  %sub = sub i64 %call46, %pos49
  %sub50 = sub i64 %sub, 2
  %call51 = call i64 @__json_push_string(i64 %call11, i64 %add12, i64 %add13, i64 %add48, i64 %sub50, i64 0)
  br label %merge43

else42:                                           ; preds = %then37
  %input52 = load i64, ptr %input, align 4
  %pos53 = load i64, ptr %pos, align 4
  %call54 = call i64 @op_find_scalar_end(i64 %input52, i64 %pos53, i64 %call)
  %input55 = load i64, ptr %input, align 4
  %pos56 = load i64, ptr %pos, align 4
  %call57 = call i64 @__json_parse_scalar_fast(i64 %input55, i64 %call11, i64 %pos56, i64 %call54)
  br label %merge43

merge43:                                          ; preds = %else42, %then41
  %ifval58 = phi i64 [ %call51, %then41 ], [ %call57, %else42 ]
  %call59 = call i64 @__json_pool_set_root(i64 %call11, i64 0)
  ret i64 %call11

then64:                                           ; preds = %merge33
  %call67 = call i64 @OP_T_OBJECT()
  %call68 = call i64 @__json_open_container(i64 %call11, i64 %add12, i64 %add13, i64 %call67)
  br label %merge66

else65:                                           ; preds = %merge33
  %call69 = call i64 @OP_T_ARRAY()
  %call70 = call i64 @__json_open_container(i64 %call11, i64 %add12, i64 %add13, i64 %call69)
  br label %merge66

merge66:                                          ; preds = %else65, %then64
  %ifval71 = phi i64 [ %call68, %then64 ], [ %call70, %else65 ]
  %call72 = call i64 @__json_pool_set_root(i64 %call11, i64 0)
  %pos73 = load i64, ptr %pos, align 4
  %add74 = add i64 %pos73, 1
  store i64 %add74, ptr %pos, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge180, %merge146, %merge112, %merge66
  %pos75 = load i64, ptr %pos, align 4
  %lt76 = icmp slt i64 %pos75, %call
  %lt.i6477 = zext i1 %lt76 to i64
  %cond78 = trunc i64 %lt.i6477 to i1
  br i1 %cond78, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input79 = load i64, ptr %input, align 4
  %pos80 = load i64, ptr %pos, align 4
  %call81 = call i64 @__json_skip_ws(i64 %input79, i64 %pos80, i64 %call)
  store i64 %call81, ptr %pos, align 4
  %pos82 = load i64, ptr %pos, align 4
  %ge83 = icmp sge i64 %pos82, %call
  %ge.i6484 = zext i1 %ge83 to i64
  %cond85 = trunc i64 %ge.i6484 to i1
  br i1 %cond85, label %then86, label %else87

while.end:                                        ; preds = %then226, %then166, %then86, %while.cond
  ret i64 %call11

then86:                                           ; preds = %while.body
  br label %while.end

else87:                                           ; preds = %while.body
  br label %merge88

merge88:                                          ; preds = %else87, %post.break
  %ifval89 = phi i64 [ 0, %post.break ], [ 0, %else87 ]
  %input90 = load i64, ptr %input, align 4
  %pos91 = load i64, ptr %pos, align 4
  %call92 = call i64 @__json_read_byte(i64 %input90, i64 %pos91)
  %eq93 = icmp eq i64 %call92, 125
  %eq.i6494 = zext i1 %eq93 to i64
  %cond95 = trunc i64 %eq.i6494 to i1
  br i1 %cond95, label %then96, label %else97

post.break:                                       ; No predecessors!
  br label %merge88

then96:                                           ; preds = %merge88
  %call99 = call i64 @OP_T_OBJECT()
  %call100 = call i64 @__json_close_container(i64 %call11, i64 %add12, i64 %add13, i64 %call99)
  %pos101 = load i64, ptr %pos, align 4
  %add102 = add i64 %pos101, 1
  store i64 %add102, ptr %pos, align 4
  %input103 = load i64, ptr %input, align 4
  %pos104 = load i64, ptr %pos, align 4
  %call105 = call i64 @__json_skip_ws(i64 %input103, i64 %pos104, i64 %call)
  store i64 %call105, ptr %pos, align 4
  %pos106 = load i64, ptr %pos, align 4
  %lt107 = icmp slt i64 %pos106, %call
  %lt.i64108 = zext i1 %lt107 to i64
  %cond109 = trunc i64 %lt.i64108 to i1
  br i1 %cond109, label %then110, label %else111

else97:                                           ; preds = %merge88
  br label %merge98

merge98:                                          ; preds = %else97, %post.cont
  %ifval126 = phi i64 [ 0, %post.cont ], [ 0, %else97 ]
  %eq127 = icmp eq i64 %call92, 93
  %eq.i64128 = zext i1 %eq127 to i64
  %cond129 = trunc i64 %eq.i64128 to i1
  br i1 %cond129, label %then130, label %else131

then110:                                          ; preds = %then96
  %input113 = load i64, ptr %input, align 4
  %pos114 = load i64, ptr %pos, align 4
  %call115 = call i64 @__json_read_byte(i64 %input113, i64 %pos114)
  %eq116 = icmp eq i64 %call115, 44
  %eq.i64117 = zext i1 %eq116 to i64
  %cond118 = trunc i64 %eq.i64117 to i1
  br i1 %cond118, label %then119, label %else120

else111:                                          ; preds = %then96
  br label %merge112

merge112:                                         ; preds = %else111, %merge121
  %ifval125 = phi i64 [ %ifval124, %merge121 ], [ 0, %else111 ]
  br label %while.cond

then119:                                          ; preds = %then110
  %pos122 = load i64, ptr %pos, align 4
  %add123 = add i64 %pos122, 1
  store i64 %add123, ptr %pos, align 4
  br label %merge121

else120:                                          ; preds = %then110
  br label %merge121

merge121:                                         ; preds = %else120, %then119
  %ifval124 = phi i64 [ %add123, %then119 ], [ 0, %else120 ]
  br label %merge112

post.cont:                                        ; No predecessors!
  br label %merge98

then130:                                          ; preds = %merge98
  %call133 = call i64 @OP_T_ARRAY()
  %call134 = call i64 @__json_close_container(i64 %call11, i64 %add12, i64 %add13, i64 %call133)
  %pos135 = load i64, ptr %pos, align 4
  %add136 = add i64 %pos135, 1
  store i64 %add136, ptr %pos, align 4
  %input137 = load i64, ptr %input, align 4
  %pos138 = load i64, ptr %pos, align 4
  %call139 = call i64 @__json_skip_ws(i64 %input137, i64 %pos138, i64 %call)
  store i64 %call139, ptr %pos, align 4
  %pos140 = load i64, ptr %pos, align 4
  %lt141 = icmp slt i64 %pos140, %call
  %lt.i64142 = zext i1 %lt141 to i64
  %cond143 = trunc i64 %lt.i64142 to i1
  br i1 %cond143, label %then144, label %else145

else131:                                          ; preds = %merge98
  br label %merge132

merge132:                                         ; preds = %else131, %post.cont160
  %ifval161 = phi i64 [ 0, %post.cont160 ], [ 0, %else131 ]
  %call162 = call i64 @__json_depth_load(i64 %add13)
  %eq163 = icmp eq i64 %call162, 0
  %eq.i64164 = zext i1 %eq163 to i64
  %cond165 = trunc i64 %eq.i64164 to i1
  br i1 %cond165, label %then166, label %else167

then144:                                          ; preds = %then130
  %input147 = load i64, ptr %input, align 4
  %pos148 = load i64, ptr %pos, align 4
  %call149 = call i64 @__json_read_byte(i64 %input147, i64 %pos148)
  %eq150 = icmp eq i64 %call149, 44
  %eq.i64151 = zext i1 %eq150 to i64
  %cond152 = trunc i64 %eq.i64151 to i1
  br i1 %cond152, label %then153, label %else154

else145:                                          ; preds = %then130
  br label %merge146

merge146:                                         ; preds = %else145, %merge155
  %ifval159 = phi i64 [ %ifval158, %merge155 ], [ 0, %else145 ]
  br label %while.cond

then153:                                          ; preds = %then144
  %pos156 = load i64, ptr %pos, align 4
  %add157 = add i64 %pos156, 1
  store i64 %add157, ptr %pos, align 4
  br label %merge155

else154:                                          ; preds = %then144
  br label %merge155

merge155:                                         ; preds = %else154, %then153
  %ifval158 = phi i64 [ %add157, %then153 ], [ 0, %else154 ]
  br label %merge146

post.cont160:                                     ; No predecessors!
  br label %merge132

then166:                                          ; preds = %merge132
  br label %while.end

else167:                                          ; preds = %merge132
  br label %merge168

merge168:                                         ; preds = %else167, %post.break169
  %ifval170 = phi i64 [ 0, %post.break169 ], [ 0, %else167 ]
  %sub171 = sub i64 %call162, 1
  %call172 = call i64 @__json_ctx_get_node(i64 %add12, i64 %sub171)
  %call173 = call i64 @__json_pool_get_tag(i64 %call11, i64 %call172)
  %rem = srem i64 %call173, 256
  %call174 = call i64 @OP_T_OBJECT()
  %eq175 = icmp eq i64 %rem, %call174
  %eq.i64176 = zext i1 %eq175 to i64
  %cond177 = trunc i64 %eq.i64176 to i1
  br i1 %cond177, label %then178, label %else179

post.break169:                                    ; No predecessors!
  br label %merge168

then178:                                          ; preds = %merge168
  %eq181 = icmp eq i64 %call92, 34
  %eq.i64182 = zext i1 %eq181 to i64
  %cond183 = trunc i64 %eq.i64182 to i1
  br i1 %cond183, label %then184, label %else185

else179:                                          ; preds = %merge168
  %input263 = load i64, ptr %input, align 4
  %pos264 = load i64, ptr %pos, align 4
  %call265 = call i64 @op_parse_value(i64 %input263, i64 %call, i64 %call11, i64 %add12, i64 %add13, i64 %pos264, i64 %call92)
  store i64 %call265, ptr %pos, align 4
  %input266 = load i64, ptr %input, align 4
  %pos267 = load i64, ptr %pos, align 4
  %call268 = call i64 @__json_skip_ws(i64 %input266, i64 %pos267, i64 %call)
  store i64 %call268, ptr %pos, align 4
  %pos269 = load i64, ptr %pos, align 4
  %lt270 = icmp slt i64 %pos269, %call
  %lt.i64271 = zext i1 %lt270 to i64
  %cond272 = trunc i64 %lt.i64271 to i1
  br i1 %cond272, label %then273, label %else274

merge180:                                         ; preds = %merge275, %merge186
  %ifval289 = phi i64 [ %ifval262, %merge186 ], [ %ifval288, %merge275 ]
  br label %while.cond

then184:                                          ; preds = %then178
  %input187 = load i64, ptr %input, align 4
  %pos188 = load i64, ptr %pos, align 4
  %call189 = call i64 @__json_skip_string(i64 %input187, i64 %pos188, i64 %call)
  %pos190 = load i64, ptr %pos, align 4
  %add191 = add i64 %pos190, 1
  %pos192 = load i64, ptr %pos, align 4
  %sub193 = sub i64 %call189, %pos192
  %sub194 = sub i64 %sub193, 2
  %call195 = call i64 @__json_push_string(i64 %call11, i64 %add12, i64 %add13, i64 %add191, i64 %sub194, i64 1)
  store i64 %call189, ptr %pos, align 4
  %input196 = load i64, ptr %input, align 4
  %pos197 = load i64, ptr %pos, align 4
  %call198 = call i64 @__json_skip_ws(i64 %input196, i64 %pos197, i64 %call)
  store i64 %call198, ptr %pos, align 4
  %pos199 = load i64, ptr %pos, align 4
  %lt200 = icmp slt i64 %pos199, %call
  %lt.i64201 = zext i1 %lt200 to i64
  %cond202 = trunc i64 %lt.i64201 to i1
  br i1 %cond202, label %then203, label %else204

else185:                                          ; preds = %then178
  %pos260 = load i64, ptr %pos, align 4
  %add261 = add i64 %pos260, 1
  store i64 %add261, ptr %pos, align 4
  br label %merge186

merge186:                                         ; preds = %else185, %merge246
  %ifval262 = phi i64 [ %ifval259, %merge246 ], [ %add261, %else185 ]
  br label %merge180

then203:                                          ; preds = %then184
  %input206 = load i64, ptr %input, align 4
  %pos207 = load i64, ptr %pos, align 4
  %call208 = call i64 @__json_read_byte(i64 %input206, i64 %pos207)
  %eq209 = icmp eq i64 %call208, 58
  %eq.i64210 = zext i1 %eq209 to i64
  %cond211 = trunc i64 %eq.i64210 to i1
  br i1 %cond211, label %then212, label %else213

else204:                                          ; preds = %then184
  br label %merge205

merge205:                                         ; preds = %else204, %merge214
  %ifval218 = phi i64 [ %ifval217, %merge214 ], [ 0, %else204 ]
  %input219 = load i64, ptr %input, align 4
  %pos220 = load i64, ptr %pos, align 4
  %call221 = call i64 @__json_skip_ws(i64 %input219, i64 %pos220, i64 %call)
  store i64 %call221, ptr %pos, align 4
  %pos222 = load i64, ptr %pos, align 4
  %ge223 = icmp sge i64 %pos222, %call
  %ge.i64224 = zext i1 %ge223 to i64
  %cond225 = trunc i64 %ge.i64224 to i1
  br i1 %cond225, label %then226, label %else227

then212:                                          ; preds = %then203
  %pos215 = load i64, ptr %pos, align 4
  %add216 = add i64 %pos215, 1
  store i64 %add216, ptr %pos, align 4
  br label %merge214

else213:                                          ; preds = %then203
  br label %merge214

merge214:                                         ; preds = %else213, %then212
  %ifval217 = phi i64 [ %add216, %then212 ], [ 0, %else213 ]
  br label %merge205

then226:                                          ; preds = %merge205
  br label %while.end

else227:                                          ; preds = %merge205
  br label %merge228

merge228:                                         ; preds = %else227, %post.break229
  %ifval230 = phi i64 [ 0, %post.break229 ], [ 0, %else227 ]
  %input231 = load i64, ptr %input, align 4
  %pos232 = load i64, ptr %pos, align 4
  %call233 = call i64 @__json_read_byte(i64 %input231, i64 %pos232)
  %input234 = load i64, ptr %input, align 4
  %pos235 = load i64, ptr %pos, align 4
  %call236 = call i64 @op_parse_value(i64 %input234, i64 %call, i64 %call11, i64 %add12, i64 %add13, i64 %pos235, i64 %call233)
  store i64 %call236, ptr %pos, align 4
  %input237 = load i64, ptr %input, align 4
  %pos238 = load i64, ptr %pos, align 4
  %call239 = call i64 @__json_skip_ws(i64 %input237, i64 %pos238, i64 %call)
  store i64 %call239, ptr %pos, align 4
  %pos240 = load i64, ptr %pos, align 4
  %lt241 = icmp slt i64 %pos240, %call
  %lt.i64242 = zext i1 %lt241 to i64
  %cond243 = trunc i64 %lt.i64242 to i1
  br i1 %cond243, label %then244, label %else245

post.break229:                                    ; No predecessors!
  br label %merge228

then244:                                          ; preds = %merge228
  %input247 = load i64, ptr %input, align 4
  %pos248 = load i64, ptr %pos, align 4
  %call249 = call i64 @__json_read_byte(i64 %input247, i64 %pos248)
  %eq250 = icmp eq i64 %call249, 44
  %eq.i64251 = zext i1 %eq250 to i64
  %cond252 = trunc i64 %eq.i64251 to i1
  br i1 %cond252, label %then253, label %else254

else245:                                          ; preds = %merge228
  br label %merge246

merge246:                                         ; preds = %else245, %merge255
  %ifval259 = phi i64 [ %ifval258, %merge255 ], [ 0, %else245 ]
  br label %merge186

then253:                                          ; preds = %then244
  %pos256 = load i64, ptr %pos, align 4
  %add257 = add i64 %pos256, 1
  store i64 %add257, ptr %pos, align 4
  br label %merge255

else254:                                          ; preds = %then244
  br label %merge255

merge255:                                         ; preds = %else254, %then253
  %ifval258 = phi i64 [ %add257, %then253 ], [ 0, %else254 ]
  br label %merge246

then273:                                          ; preds = %else179
  %input276 = load i64, ptr %input, align 4
  %pos277 = load i64, ptr %pos, align 4
  %call278 = call i64 @__json_read_byte(i64 %input276, i64 %pos277)
  %eq279 = icmp eq i64 %call278, 44
  %eq.i64280 = zext i1 %eq279 to i64
  %cond281 = trunc i64 %eq.i64280 to i1
  br i1 %cond281, label %then282, label %else283

else274:                                          ; preds = %else179
  br label %merge275

merge275:                                         ; preds = %else274, %merge284
  %ifval288 = phi i64 [ %ifval287, %merge284 ], [ 0, %else274 ]
  br label %merge180

then282:                                          ; preds = %then273
  %pos285 = load i64, ptr %pos, align 4
  %add286 = add i64 %pos285, 1
  store i64 %add286, ptr %pos, align 4
  br label %merge284

else283:                                          ; preds = %then273
  br label %merge284

merge284:                                         ; preds = %else283, %then282
  %ifval287 = phi i64 [ %add286, %then282 ], [ 0, %else283 ]
  br label %merge275
}

declare i64 @__json_ctx_get_node(i64, i64)

declare i64 @__json_pool_get_tag(i64, i64)

define internal i64 @op_parse_value(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %len = alloca i64, align 8
  store i64 %1, ptr %len, align 4
  %pool = alloca i64, align 8
  store i64 %2, ptr %pool, align 4
  %ctx = alloca i64, align 8
  store i64 %3, ptr %ctx, align 4
  %depth_ptr = alloca i64, align 8
  store i64 %4, ptr %depth_ptr, align 4
  %pos = alloca i64, align 8
  store i64 %5, ptr %pos, align 4
  %ch = alloca i64, align 8
  store i64 %6, ptr %ch, align 4
  %ch1 = load i64, ptr %ch, align 4
  %eq = icmp eq i64 %ch1, 123
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %pool2 = load i64, ptr %pool, align 4
  %ctx3 = load i64, ptr %ctx, align 4
  %depth_ptr4 = load i64, ptr %depth_ptr, align 4
  %call = call i64 @OP_T_OBJECT()
  %call5 = call i64 @__json_open_container(i64 %pool2, i64 %ctx3, i64 %depth_ptr4, i64 %call)
  %pos6 = load i64, ptr %pos, align 4
  %add = add i64 %pos6, 1
  ret i64 %add

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %ch7 = load i64, ptr %ch, align 4
  %eq8 = icmp eq i64 %ch7, 91
  %eq.i649 = zext i1 %eq8 to i64
  %cond10 = trunc i64 %eq.i649 to i1
  br i1 %cond10, label %then11, label %else12

then11:                                           ; preds = %merge
  %pool14 = load i64, ptr %pool, align 4
  %ctx15 = load i64, ptr %ctx, align 4
  %depth_ptr16 = load i64, ptr %depth_ptr, align 4
  %call17 = call i64 @OP_T_ARRAY()
  %call18 = call i64 @__json_open_container(i64 %pool14, i64 %ctx15, i64 %depth_ptr16, i64 %call17)
  %pos19 = load i64, ptr %pos, align 4
  %add20 = add i64 %pos19, 1
  ret i64 %add20

else12:                                           ; preds = %merge
  br label %merge13

merge13:                                          ; preds = %else12
  %ch21 = load i64, ptr %ch, align 4
  %eq22 = icmp eq i64 %ch21, 34
  %eq.i6423 = zext i1 %eq22 to i64
  %cond24 = trunc i64 %eq.i6423 to i1
  br i1 %cond24, label %then25, label %else26

then25:                                           ; preds = %merge13
  %input28 = load i64, ptr %input, align 4
  %pos29 = load i64, ptr %pos, align 4
  %len30 = load i64, ptr %len, align 4
  %call31 = call i64 @__json_skip_string(i64 %input28, i64 %pos29, i64 %len30)
  %pos32 = load i64, ptr %pos, align 4
  %add33 = add i64 %pos32, 1
  %pos34 = load i64, ptr %pos, align 4
  %sub = sub i64 %call31, %pos34
  %sub35 = sub i64 %sub, 2
  %pool36 = load i64, ptr %pool, align 4
  %ctx37 = load i64, ptr %ctx, align 4
  %depth_ptr38 = load i64, ptr %depth_ptr, align 4
  %call39 = call i64 @__json_push_string(i64 %pool36, i64 %ctx37, i64 %depth_ptr38, i64 %add33, i64 %sub35, i64 0)
  ret i64 %call31

else26:                                           ; preds = %merge13
  br label %merge27

merge27:                                          ; preds = %else26
  %input40 = load i64, ptr %input, align 4
  %pos41 = load i64, ptr %pos, align 4
  %len42 = load i64, ptr %len, align 4
  %call43 = call i64 @op_find_scalar_end(i64 %input40, i64 %pos41, i64 %len42)
  %input44 = load i64, ptr %input, align 4
  %pool45 = load i64, ptr %pool, align 4
  %pos46 = load i64, ptr %pos, align 4
  %call47 = call i64 @__json_parse_scalar_fast(i64 %input44, i64 %pool45, i64 %pos46, i64 %call43)
  %depth_ptr48 = load i64, ptr %depth_ptr, align 4
  %call49 = call i64 @__json_depth_load(i64 %depth_ptr48)
  %gt = icmp sgt i64 %call49, 0
  %gt.i64 = zext i1 %gt to i64
  %cond50 = trunc i64 %gt.i64 to i1
  br i1 %cond50, label %then51, label %else52

then51:                                           ; preds = %merge27
  %ctx54 = load i64, ptr %ctx, align 4
  %sub55 = sub i64 %call49, 1
  %call56 = call i64 @__json_ctx_inc_count(i64 %ctx54, i64 %sub55)
  br label %merge53

else52:                                           ; preds = %merge27
  br label %merge53

merge53:                                          ; preds = %else52, %then51
  %ifval = phi i64 [ %call56, %then51 ], [ 0, %else52 ]
  ret i64 %call43
}

define i64 @json_pool_parse_onepass_ws(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %ws = alloca i64, align 8
  store i64 %1, ptr %ws, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @strlen(i64 %input1)
  %ws2 = load i64, ptr %ws, align 4
  %call3 = call i64 @__tui_buf_load(i64 %ws2, i64 0)
  %gt = icmp sgt i64 %call, %call3
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input4 = load i64, ptr %input, align 4
  %call5 = call i64 @json_pool_parse_onepass(i64 %input4)
  ret i64 %call5

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %ws6 = load i64, ptr %ws, align 4
  %call7 = call i64 @__tui_buf_load(i64 %ws6, i64 16)
  %ws8 = load i64, ptr %ws, align 4
  %call9 = call i64 @__tui_buf_load(i64 %ws8, i64 24)
  %ws10 = load i64, ptr %ws, align 4
  %call11 = call i64 @__tui_buf_load(i64 %ws10, i64 32)
  %ws12 = load i64, ptr %ws, align 4
  %call13 = call i64 @__tui_buf_load(i64 %ws12, i64 40)
  %call14 = call i64 @__json_pool_init(i64 %call7, i64 %call13, i64 %call)
  %call15 = call i64 @__json_depth_store(i64 %call11, i64 0)
  %pos = alloca i64, align 8
  %input16 = load i64, ptr %input, align 4
  %call17 = call i64 @__json_skip_ws(i64 %input16, i64 0, i64 %call)
  store i64 %call17, ptr %pos, align 4
  %pos18 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos18, %call
  %ge.i64 = zext i1 %ge to i64
  %cond19 = trunc i64 %ge.i64 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge
  %call23 = call i64 @OP_T_NULL()
  %call24 = call i64 @__json_pool_push(i64 %call7, i64 %call23, i64 0)
  %call25 = call i64 @__json_pool_set_root(i64 %call7, i64 0)
  ret i64 %call7

else21:                                           ; preds = %merge
  br label %merge22

merge22:                                          ; preds = %else21
  %input26 = load i64, ptr %input, align 4
  %pos27 = load i64, ptr %pos, align 4
  %call28 = call i64 @__json_read_byte(i64 %input26, i64 %pos27)
  %ne = icmp ne i64 %call28, 123
  %ne.i64 = zext i1 %ne to i64
  %cond29 = trunc i64 %ne.i64 to i1
  br i1 %cond29, label %then30, label %else31

then30:                                           ; preds = %merge22
  %ne33 = icmp ne i64 %call28, 91
  %ne.i6434 = zext i1 %ne33 to i64
  %cond35 = trunc i64 %ne.i6434 to i1
  br i1 %cond35, label %then36, label %else37

else31:                                           ; preds = %merge22
  br label %merge32

merge32:                                          ; preds = %else31, %merge38
  %ifval57 = phi i64 [ 0, %merge38 ], [ 0, %else31 ]
  %eq58 = icmp eq i64 %call28, 123
  %eq.i6459 = zext i1 %eq58 to i64
  %cond60 = trunc i64 %eq.i6459 to i1
  br i1 %cond60, label %then61, label %else62

then36:                                           ; preds = %then30
  %eq = icmp eq i64 %call28, 34
  %eq.i64 = zext i1 %eq to i64
  %cond39 = trunc i64 %eq.i64 to i1
  br i1 %cond39, label %then40, label %else41

else37:                                           ; preds = %then30
  br label %merge38

merge38:                                          ; preds = %else37
  br label %merge32

then40:                                           ; preds = %then36
  %input43 = load i64, ptr %input, align 4
  %pos44 = load i64, ptr %pos, align 4
  %call45 = call i64 @__json_skip_string(i64 %input43, i64 %pos44, i64 %call)
  %pos46 = load i64, ptr %pos, align 4
  %add = add i64 %pos46, 1
  %pos47 = load i64, ptr %pos, align 4
  %sub = sub i64 %call45, %pos47
  %sub48 = sub i64 %sub, 2
  %call49 = call i64 @__json_push_string(i64 %call7, i64 %call9, i64 %call11, i64 %add, i64 %sub48, i64 0)
  br label %merge42

else41:                                           ; preds = %then36
  %input50 = load i64, ptr %input, align 4
  %pos51 = load i64, ptr %pos, align 4
  %call52 = call i64 @op_find_scalar_end(i64 %input50, i64 %pos51, i64 %call)
  %input53 = load i64, ptr %input, align 4
  %pos54 = load i64, ptr %pos, align 4
  %call55 = call i64 @__json_parse_scalar_fast(i64 %input53, i64 %call7, i64 %pos54, i64 %call52)
  br label %merge42

merge42:                                          ; preds = %else41, %then40
  %ifval = phi i64 [ %call49, %then40 ], [ %call55, %else41 ]
  %call56 = call i64 @__json_pool_set_root(i64 %call7, i64 0)
  ret i64 %call7

then61:                                           ; preds = %merge32
  %call64 = call i64 @OP_T_OBJECT()
  %call65 = call i64 @__json_open_container(i64 %call7, i64 %call9, i64 %call11, i64 %call64)
  br label %merge63

else62:                                           ; preds = %merge32
  %call66 = call i64 @OP_T_ARRAY()
  %call67 = call i64 @__json_open_container(i64 %call7, i64 %call9, i64 %call11, i64 %call66)
  br label %merge63

merge63:                                          ; preds = %else62, %then61
  %ifval68 = phi i64 [ %call65, %then61 ], [ %call67, %else62 ]
  %call69 = call i64 @__json_pool_set_root(i64 %call7, i64 0)
  %pos70 = load i64, ptr %pos, align 4
  %add71 = add i64 %pos70, 1
  store i64 %add71, ptr %pos, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge175, %merge141, %merge107, %merge63
  %pos72 = load i64, ptr %pos, align 4
  %lt = icmp slt i64 %pos72, %call
  %lt.i64 = zext i1 %lt to i64
  %cond73 = trunc i64 %lt.i64 to i1
  br i1 %cond73, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input74 = load i64, ptr %input, align 4
  %pos75 = load i64, ptr %pos, align 4
  %call76 = call i64 @__json_skip_ws(i64 %input74, i64 %pos75, i64 %call)
  store i64 %call76, ptr %pos, align 4
  %pos77 = load i64, ptr %pos, align 4
  %ge78 = icmp sge i64 %pos77, %call
  %ge.i6479 = zext i1 %ge78 to i64
  %cond80 = trunc i64 %ge.i6479 to i1
  br i1 %cond80, label %then81, label %else82

while.end:                                        ; preds = %then221, %then161, %then81, %while.cond
  ret i64 %call7

then81:                                           ; preds = %while.body
  br label %while.end

else82:                                           ; preds = %while.body
  br label %merge83

merge83:                                          ; preds = %else82, %post.break
  %ifval84 = phi i64 [ 0, %post.break ], [ 0, %else82 ]
  %input85 = load i64, ptr %input, align 4
  %pos86 = load i64, ptr %pos, align 4
  %call87 = call i64 @__json_read_byte(i64 %input85, i64 %pos86)
  %eq88 = icmp eq i64 %call87, 125
  %eq.i6489 = zext i1 %eq88 to i64
  %cond90 = trunc i64 %eq.i6489 to i1
  br i1 %cond90, label %then91, label %else92

post.break:                                       ; No predecessors!
  br label %merge83

then91:                                           ; preds = %merge83
  %call94 = call i64 @OP_T_OBJECT()
  %call95 = call i64 @__json_close_container(i64 %call7, i64 %call9, i64 %call11, i64 %call94)
  %pos96 = load i64, ptr %pos, align 4
  %add97 = add i64 %pos96, 1
  store i64 %add97, ptr %pos, align 4
  %input98 = load i64, ptr %input, align 4
  %pos99 = load i64, ptr %pos, align 4
  %call100 = call i64 @__json_skip_ws(i64 %input98, i64 %pos99, i64 %call)
  store i64 %call100, ptr %pos, align 4
  %pos101 = load i64, ptr %pos, align 4
  %lt102 = icmp slt i64 %pos101, %call
  %lt.i64103 = zext i1 %lt102 to i64
  %cond104 = trunc i64 %lt.i64103 to i1
  br i1 %cond104, label %then105, label %else106

else92:                                           ; preds = %merge83
  br label %merge93

merge93:                                          ; preds = %else92, %post.cont
  %ifval121 = phi i64 [ 0, %post.cont ], [ 0, %else92 ]
  %eq122 = icmp eq i64 %call87, 93
  %eq.i64123 = zext i1 %eq122 to i64
  %cond124 = trunc i64 %eq.i64123 to i1
  br i1 %cond124, label %then125, label %else126

then105:                                          ; preds = %then91
  %input108 = load i64, ptr %input, align 4
  %pos109 = load i64, ptr %pos, align 4
  %call110 = call i64 @__json_read_byte(i64 %input108, i64 %pos109)
  %eq111 = icmp eq i64 %call110, 44
  %eq.i64112 = zext i1 %eq111 to i64
  %cond113 = trunc i64 %eq.i64112 to i1
  br i1 %cond113, label %then114, label %else115

else106:                                          ; preds = %then91
  br label %merge107

merge107:                                         ; preds = %else106, %merge116
  %ifval120 = phi i64 [ %ifval119, %merge116 ], [ 0, %else106 ]
  br label %while.cond

then114:                                          ; preds = %then105
  %pos117 = load i64, ptr %pos, align 4
  %add118 = add i64 %pos117, 1
  store i64 %add118, ptr %pos, align 4
  br label %merge116

else115:                                          ; preds = %then105
  br label %merge116

merge116:                                         ; preds = %else115, %then114
  %ifval119 = phi i64 [ %add118, %then114 ], [ 0, %else115 ]
  br label %merge107

post.cont:                                        ; No predecessors!
  br label %merge93

then125:                                          ; preds = %merge93
  %call128 = call i64 @OP_T_ARRAY()
  %call129 = call i64 @__json_close_container(i64 %call7, i64 %call9, i64 %call11, i64 %call128)
  %pos130 = load i64, ptr %pos, align 4
  %add131 = add i64 %pos130, 1
  store i64 %add131, ptr %pos, align 4
  %input132 = load i64, ptr %input, align 4
  %pos133 = load i64, ptr %pos, align 4
  %call134 = call i64 @__json_skip_ws(i64 %input132, i64 %pos133, i64 %call)
  store i64 %call134, ptr %pos, align 4
  %pos135 = load i64, ptr %pos, align 4
  %lt136 = icmp slt i64 %pos135, %call
  %lt.i64137 = zext i1 %lt136 to i64
  %cond138 = trunc i64 %lt.i64137 to i1
  br i1 %cond138, label %then139, label %else140

else126:                                          ; preds = %merge93
  br label %merge127

merge127:                                         ; preds = %else126, %post.cont155
  %ifval156 = phi i64 [ 0, %post.cont155 ], [ 0, %else126 ]
  %call157 = call i64 @__json_depth_load(i64 %call11)
  %eq158 = icmp eq i64 %call157, 0
  %eq.i64159 = zext i1 %eq158 to i64
  %cond160 = trunc i64 %eq.i64159 to i1
  br i1 %cond160, label %then161, label %else162

then139:                                          ; preds = %then125
  %input142 = load i64, ptr %input, align 4
  %pos143 = load i64, ptr %pos, align 4
  %call144 = call i64 @__json_read_byte(i64 %input142, i64 %pos143)
  %eq145 = icmp eq i64 %call144, 44
  %eq.i64146 = zext i1 %eq145 to i64
  %cond147 = trunc i64 %eq.i64146 to i1
  br i1 %cond147, label %then148, label %else149

else140:                                          ; preds = %then125
  br label %merge141

merge141:                                         ; preds = %else140, %merge150
  %ifval154 = phi i64 [ %ifval153, %merge150 ], [ 0, %else140 ]
  br label %while.cond

then148:                                          ; preds = %then139
  %pos151 = load i64, ptr %pos, align 4
  %add152 = add i64 %pos151, 1
  store i64 %add152, ptr %pos, align 4
  br label %merge150

else149:                                          ; preds = %then139
  br label %merge150

merge150:                                         ; preds = %else149, %then148
  %ifval153 = phi i64 [ %add152, %then148 ], [ 0, %else149 ]
  br label %merge141

post.cont155:                                     ; No predecessors!
  br label %merge127

then161:                                          ; preds = %merge127
  br label %while.end

else162:                                          ; preds = %merge127
  br label %merge163

merge163:                                         ; preds = %else162, %post.break164
  %ifval165 = phi i64 [ 0, %post.break164 ], [ 0, %else162 ]
  %sub166 = sub i64 %call157, 1
  %call167 = call i64 @__json_ctx_get_node(i64 %call9, i64 %sub166)
  %call168 = call i64 @__json_pool_get_tag(i64 %call7, i64 %call167)
  %rem = srem i64 %call168, 256
  %call169 = call i64 @OP_T_OBJECT()
  %eq170 = icmp eq i64 %rem, %call169
  %eq.i64171 = zext i1 %eq170 to i64
  %cond172 = trunc i64 %eq.i64171 to i1
  br i1 %cond172, label %then173, label %else174

post.break164:                                    ; No predecessors!
  br label %merge163

then173:                                          ; preds = %merge163
  %eq176 = icmp eq i64 %call87, 34
  %eq.i64177 = zext i1 %eq176 to i64
  %cond178 = trunc i64 %eq.i64177 to i1
  br i1 %cond178, label %then179, label %else180

else174:                                          ; preds = %merge163
  %input258 = load i64, ptr %input, align 4
  %pos259 = load i64, ptr %pos, align 4
  %call260 = call i64 @op_parse_value(i64 %input258, i64 %call, i64 %call7, i64 %call9, i64 %call11, i64 %pos259, i64 %call87)
  store i64 %call260, ptr %pos, align 4
  %input261 = load i64, ptr %input, align 4
  %pos262 = load i64, ptr %pos, align 4
  %call263 = call i64 @__json_skip_ws(i64 %input261, i64 %pos262, i64 %call)
  store i64 %call263, ptr %pos, align 4
  %pos264 = load i64, ptr %pos, align 4
  %lt265 = icmp slt i64 %pos264, %call
  %lt.i64266 = zext i1 %lt265 to i64
  %cond267 = trunc i64 %lt.i64266 to i1
  br i1 %cond267, label %then268, label %else269

merge175:                                         ; preds = %merge270, %merge181
  %ifval284 = phi i64 [ %ifval257, %merge181 ], [ %ifval283, %merge270 ]
  br label %while.cond

then179:                                          ; preds = %then173
  %input182 = load i64, ptr %input, align 4
  %pos183 = load i64, ptr %pos, align 4
  %call184 = call i64 @__json_skip_string(i64 %input182, i64 %pos183, i64 %call)
  %pos185 = load i64, ptr %pos, align 4
  %add186 = add i64 %pos185, 1
  %pos187 = load i64, ptr %pos, align 4
  %sub188 = sub i64 %call184, %pos187
  %sub189 = sub i64 %sub188, 2
  %call190 = call i64 @__json_push_string(i64 %call7, i64 %call9, i64 %call11, i64 %add186, i64 %sub189, i64 1)
  store i64 %call184, ptr %pos, align 4
  %input191 = load i64, ptr %input, align 4
  %pos192 = load i64, ptr %pos, align 4
  %call193 = call i64 @__json_skip_ws(i64 %input191, i64 %pos192, i64 %call)
  store i64 %call193, ptr %pos, align 4
  %pos194 = load i64, ptr %pos, align 4
  %lt195 = icmp slt i64 %pos194, %call
  %lt.i64196 = zext i1 %lt195 to i64
  %cond197 = trunc i64 %lt.i64196 to i1
  br i1 %cond197, label %then198, label %else199

else180:                                          ; preds = %then173
  %pos255 = load i64, ptr %pos, align 4
  %add256 = add i64 %pos255, 1
  store i64 %add256, ptr %pos, align 4
  br label %merge181

merge181:                                         ; preds = %else180, %merge241
  %ifval257 = phi i64 [ %ifval254, %merge241 ], [ %add256, %else180 ]
  br label %merge175

then198:                                          ; preds = %then179
  %input201 = load i64, ptr %input, align 4
  %pos202 = load i64, ptr %pos, align 4
  %call203 = call i64 @__json_read_byte(i64 %input201, i64 %pos202)
  %eq204 = icmp eq i64 %call203, 58
  %eq.i64205 = zext i1 %eq204 to i64
  %cond206 = trunc i64 %eq.i64205 to i1
  br i1 %cond206, label %then207, label %else208

else199:                                          ; preds = %then179
  br label %merge200

merge200:                                         ; preds = %else199, %merge209
  %ifval213 = phi i64 [ %ifval212, %merge209 ], [ 0, %else199 ]
  %input214 = load i64, ptr %input, align 4
  %pos215 = load i64, ptr %pos, align 4
  %call216 = call i64 @__json_skip_ws(i64 %input214, i64 %pos215, i64 %call)
  store i64 %call216, ptr %pos, align 4
  %pos217 = load i64, ptr %pos, align 4
  %ge218 = icmp sge i64 %pos217, %call
  %ge.i64219 = zext i1 %ge218 to i64
  %cond220 = trunc i64 %ge.i64219 to i1
  br i1 %cond220, label %then221, label %else222

then207:                                          ; preds = %then198
  %pos210 = load i64, ptr %pos, align 4
  %add211 = add i64 %pos210, 1
  store i64 %add211, ptr %pos, align 4
  br label %merge209

else208:                                          ; preds = %then198
  br label %merge209

merge209:                                         ; preds = %else208, %then207
  %ifval212 = phi i64 [ %add211, %then207 ], [ 0, %else208 ]
  br label %merge200

then221:                                          ; preds = %merge200
  br label %while.end

else222:                                          ; preds = %merge200
  br label %merge223

merge223:                                         ; preds = %else222, %post.break224
  %ifval225 = phi i64 [ 0, %post.break224 ], [ 0, %else222 ]
  %input226 = load i64, ptr %input, align 4
  %pos227 = load i64, ptr %pos, align 4
  %call228 = call i64 @__json_read_byte(i64 %input226, i64 %pos227)
  %input229 = load i64, ptr %input, align 4
  %pos230 = load i64, ptr %pos, align 4
  %call231 = call i64 @op_parse_value(i64 %input229, i64 %call, i64 %call7, i64 %call9, i64 %call11, i64 %pos230, i64 %call228)
  store i64 %call231, ptr %pos, align 4
  %input232 = load i64, ptr %input, align 4
  %pos233 = load i64, ptr %pos, align 4
  %call234 = call i64 @__json_skip_ws(i64 %input232, i64 %pos233, i64 %call)
  store i64 %call234, ptr %pos, align 4
  %pos235 = load i64, ptr %pos, align 4
  %lt236 = icmp slt i64 %pos235, %call
  %lt.i64237 = zext i1 %lt236 to i64
  %cond238 = trunc i64 %lt.i64237 to i1
  br i1 %cond238, label %then239, label %else240

post.break224:                                    ; No predecessors!
  br label %merge223

then239:                                          ; preds = %merge223
  %input242 = load i64, ptr %input, align 4
  %pos243 = load i64, ptr %pos, align 4
  %call244 = call i64 @__json_read_byte(i64 %input242, i64 %pos243)
  %eq245 = icmp eq i64 %call244, 44
  %eq.i64246 = zext i1 %eq245 to i64
  %cond247 = trunc i64 %eq.i64246 to i1
  br i1 %cond247, label %then248, label %else249

else240:                                          ; preds = %merge223
  br label %merge241

merge241:                                         ; preds = %else240, %merge250
  %ifval254 = phi i64 [ %ifval253, %merge250 ], [ 0, %else240 ]
  br label %merge181

then248:                                          ; preds = %then239
  %pos251 = load i64, ptr %pos, align 4
  %add252 = add i64 %pos251, 1
  store i64 %add252, ptr %pos, align 4
  br label %merge250

else249:                                          ; preds = %then239
  br label %merge250

merge250:                                         ; preds = %else249, %then248
  %ifval253 = phi i64 [ %add252, %then248 ], [ 0, %else249 ]
  br label %merge241

then268:                                          ; preds = %else174
  %input271 = load i64, ptr %input, align 4
  %pos272 = load i64, ptr %pos, align 4
  %call273 = call i64 @__json_read_byte(i64 %input271, i64 %pos272)
  %eq274 = icmp eq i64 %call273, 44
  %eq.i64275 = zext i1 %eq274 to i64
  %cond276 = trunc i64 %eq.i64275 to i1
  br i1 %cond276, label %then277, label %else278

else269:                                          ; preds = %else174
  br label %merge270

merge270:                                         ; preds = %else269, %merge279
  %ifval283 = phi i64 [ %ifval282, %merge279 ], [ 0, %else269 ]
  br label %merge175

then277:                                          ; preds = %then268
  %pos280 = load i64, ptr %pos, align 4
  %add281 = add i64 %pos280, 1
  store i64 %add281, ptr %pos, align 4
  br label %merge279

else278:                                          ; preds = %then268
  br label %merge279

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %add281, %then277 ], [ 0, %else278 ]
  br label %merge270
}

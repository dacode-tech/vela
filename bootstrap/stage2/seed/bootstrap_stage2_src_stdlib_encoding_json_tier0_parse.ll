; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier0/parse.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier0/parse.vl"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"object\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"number\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"number\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @json_is_whitespace(i64)

declare i64 @json_skip_whitespace(i64, i64)

declare i64 @json_is_valid_escape(i64)

declare i64 @json_dq_char()

declare i64 @json_bs_char()

declare i64 @fmt_newline_str()

declare i64 @fmt_cr_str()

declare i64 @fmt_tab_str()

declare i64 @fmt_backslash_str()

declare i64 @fmt_fslash_str()

declare i64 @json_skip_string(i64, i64)

define i64 @json_parse_string(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @len(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %chr = call i64 @byte_at(i64 %input5, i64 %pos6)
  %ne = icmp ne i64 %chr, 34
  %ne.i64 = zext i1 %ne to i64
  %cond7 = trunc i64 %ne.i64 to i1
  br i1 %cond7, label %then8, label %else9

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)

else9:                                            ; preds = %merge
  br label %merge10

merge10:                                          ; preds = %else9
  %pos11 = load i64, ptr %pos, align 4
  %add = add i64 %pos11, 1
  store i64 %add, ptr %pos, align 4
  %call12 = call i64 @json_dq_char()
  %call13 = call i64 @json_bs_char()
  %result = alloca i64, align 8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %result, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge29, %merge10
  %pos14 = load i64, ptr %pos, align 4
  %lt = icmp slt i64 %pos14, %call
  %lt.i64 = zext i1 %lt to i64
  %cond15 = trunc i64 %lt.i64 to i1
  br i1 %cond15, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input16 = load i64, ptr %input, align 4
  %pos17 = load i64, ptr %pos, align 4
  %chr18 = call i64 @byte_at(i64 %input16, i64 %pos17)
  %eq = icmp eq i64 %chr18, 34
  %eq.i64 = zext i1 %eq to i64
  %cond19 = trunc i64 %eq.i64 to i1
  br i1 %cond19, label %then20, label %else21

while.end:                                        ; preds = %while.cond
  %result127 = load i64, ptr %result, align 4
  ret i64 %result127

then20:                                           ; preds = %while.body
  %result23 = load i64, ptr %result, align 4
  ret i64 %result23

else21:                                           ; preds = %while.body
  br label %merge22

merge22:                                          ; preds = %else21
  %eq24 = icmp eq i64 %chr18, 92
  %eq.i6425 = zext i1 %eq24 to i64
  %cond26 = trunc i64 %eq.i6425 to i1
  br i1 %cond26, label %then27, label %else28

then27:                                           ; preds = %merge22
  %pos30 = load i64, ptr %pos, align 4
  %add31 = add i64 %pos30, 1
  store i64 %add31, ptr %pos, align 4
  %pos32 = load i64, ptr %pos, align 4
  %ge33 = icmp sge i64 %pos32, %call
  %ge.i6434 = zext i1 %ge33 to i64
  %cond35 = trunc i64 %ge.i6434 to i1
  br i1 %cond35, label %then36, label %else37

else28:                                           ; preds = %merge22
  %input119 = load i64, ptr %input, align 4
  %pos120 = load i64, ptr %pos, align 4
  %pos121 = load i64, ptr %pos, align 4
  %add122 = add i64 %pos121, 1
  %call123 = call i64 @slice(i64 %input119, i64 %pos120, i64 %add122)
  store i64 0, ptr %result, align 4
  br label %merge29

merge29:                                          ; preds = %else28, %merge48
  %ifval124 = phi i64 [ %ifval118, %merge48 ], [ 0, %else28 ]
  %pos125 = load i64, ptr %pos, align 4
  %add126 = add i64 %pos125, 1
  store i64 %add126, ptr %pos, align 4
  br label %while.cond

then36:                                           ; preds = %then27
  %result39 = load i64, ptr %result, align 4
  ret i64 %result39

else37:                                           ; preds = %then27
  br label %merge38

merge38:                                          ; preds = %else37
  %input40 = load i64, ptr %input, align 4
  %pos41 = load i64, ptr %pos, align 4
  %chr42 = call i64 @byte_at(i64 %input40, i64 %pos41)
  %eq43 = icmp eq i64 %chr42, 34
  %eq.i6444 = zext i1 %eq43 to i64
  %cond45 = trunc i64 %eq.i6444 to i1
  br i1 %cond45, label %then46, label %else47

then46:                                           ; preds = %merge38
  store i64 0, ptr %result, align 4
  br label %merge48

else47:                                           ; preds = %merge38
  %eq49 = icmp eq i64 %chr42, 92
  %eq.i6450 = zext i1 %eq49 to i64
  %cond51 = trunc i64 %eq.i6450 to i1
  br i1 %cond51, label %then52, label %else53

merge48:                                          ; preds = %merge54, %then46
  %ifval118 = phi i64 [ 0, %then46 ], [ %ifval117, %merge54 ]
  br label %merge29

then52:                                           ; preds = %else47
  %call55 = call i64 @fmt_backslash_str()
  store i64 0, ptr %result, align 4
  br label %merge54

else53:                                           ; preds = %else47
  %eq56 = icmp eq i64 %chr42, 47
  %eq.i6457 = zext i1 %eq56 to i64
  %cond58 = trunc i64 %eq.i6457 to i1
  br i1 %cond58, label %then59, label %else60

merge54:                                          ; preds = %merge61, %then52
  %ifval117 = phi i64 [ 0, %then52 ], [ %ifval116, %merge61 ]
  br label %merge48

then59:                                           ; preds = %else53
  %call62 = call i64 @fmt_fslash_str()
  store i64 0, ptr %result, align 4
  br label %merge61

else60:                                           ; preds = %else53
  %eq63 = icmp eq i64 %chr42, 110
  %eq.i6464 = zext i1 %eq63 to i64
  %cond65 = trunc i64 %eq.i6464 to i1
  br i1 %cond65, label %then66, label %else67

merge61:                                          ; preds = %merge68, %then59
  %ifval116 = phi i64 [ 0, %then59 ], [ %ifval115, %merge68 ]
  br label %merge54

then66:                                           ; preds = %else60
  %call69 = call i64 @fmt_newline_str()
  store i64 0, ptr %result, align 4
  br label %merge68

else67:                                           ; preds = %else60
  %eq70 = icmp eq i64 %chr42, 114
  %eq.i6471 = zext i1 %eq70 to i64
  %cond72 = trunc i64 %eq.i6471 to i1
  br i1 %cond72, label %then73, label %else74

merge68:                                          ; preds = %merge75, %then66
  %ifval115 = phi i64 [ 0, %then66 ], [ %ifval114, %merge75 ]
  br label %merge61

then73:                                           ; preds = %else67
  %call76 = call i64 @fmt_cr_str()
  store i64 0, ptr %result, align 4
  br label %merge75

else74:                                           ; preds = %else67
  %eq77 = icmp eq i64 %chr42, 116
  %eq.i6478 = zext i1 %eq77 to i64
  %cond79 = trunc i64 %eq.i6478 to i1
  br i1 %cond79, label %then80, label %else81

merge75:                                          ; preds = %merge82, %then73
  %ifval114 = phi i64 [ 0, %then73 ], [ %ifval113, %merge82 ]
  br label %merge68

then80:                                           ; preds = %else74
  %call83 = call i64 @fmt_tab_str()
  store i64 0, ptr %result, align 4
  br label %merge82

else81:                                           ; preds = %else74
  %eq84 = icmp eq i64 %chr42, 98
  %eq.i6485 = zext i1 %eq84 to i64
  %cond86 = trunc i64 %eq.i6485 to i1
  br i1 %cond86, label %then87, label %else88

merge82:                                          ; preds = %merge89, %then80
  %ifval113 = phi i64 [ 0, %then80 ], [ %ifval112, %merge89 ]
  br label %merge75

then87:                                           ; preds = %else81
  store i64 0, ptr %result, align 4
  br label %merge89

else88:                                           ; preds = %else81
  %eq90 = icmp eq i64 %chr42, 102
  %eq.i6491 = zext i1 %eq90 to i64
  %cond92 = trunc i64 %eq.i6491 to i1
  br i1 %cond92, label %then93, label %else94

merge89:                                          ; preds = %merge95, %then87
  %ifval112 = phi i64 [ 0, %then87 ], [ %ifval111, %merge95 ]
  br label %merge82

then93:                                           ; preds = %else88
  store i64 0, ptr %result, align 4
  br label %merge95

else94:                                           ; preds = %else88
  %eq96 = icmp eq i64 %chr42, 117
  %eq.i6497 = zext i1 %eq96 to i64
  %cond98 = trunc i64 %eq.i6497 to i1
  br i1 %cond98, label %then99, label %else100

merge95:                                          ; preds = %merge101, %then93
  %ifval111 = phi i64 [ 0, %then93 ], [ %ifval110, %merge101 ]
  br label %merge89

then99:                                           ; preds = %else94
  %pos102 = load i64, ptr %pos, align 4
  %add103 = add i64 %pos102, 4
  %le = icmp sle i64 %add103, %call
  %le.i64 = zext i1 %le to i64
  %cond104 = trunc i64 %le.i64 to i1
  br i1 %cond104, label %then105, label %else106

else100:                                          ; preds = %else94
  br label %merge101

merge101:                                         ; preds = %else100, %merge107
  %ifval110 = phi i64 [ 0, %merge107 ], [ 0, %else100 ]
  br label %merge95

then105:                                          ; preds = %then99
  %pos108 = load i64, ptr %pos, align 4
  %add109 = add i64 %pos108, 4
  store i64 %add109, ptr %pos, align 4
  br label %merge107

else106:                                          ; preds = %then99
  br label %merge107

merge107:                                         ; preds = %else106, %then105
  %ifval = phi i64 [ %add109, %then105 ], [ 0, %else106 ]
  store i64 0, ptr %result, align 4
  br label %merge101
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @json_parse_number(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @len(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %neg = alloca i64, align 8
  store i64 0, ptr %neg, align 4
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %chr = call i64 @byte_at(i64 %input5, i64 %pos6)
  %eq = icmp eq i64 %chr, 45
  %eq.i64 = zext i1 %eq to i64
  %cond7 = trunc i64 %eq.i64 to i1
  br i1 %cond7, label %then8, label %else9

then8:                                            ; preds = %merge
  store i64 1, ptr %neg, align 4
  %pos11 = load i64, ptr %pos, align 4
  %add = add i64 %pos11, 1
  store i64 %add, ptr %pos, align 4
  br label %merge10

else9:                                            ; preds = %merge
  br label %merge10

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %add, %then8 ], [ 0, %else9 ]
  %result = alloca i64, align 8
  store i64 0, ptr %result, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge22, %merge10
  %pos12 = load i64, ptr %pos, align 4
  %lt = icmp slt i64 %pos12, %call
  %lt.i64 = zext i1 %lt to i64
  %cond13 = trunc i64 %lt.i64 to i1
  br i1 %cond13, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input14 = load i64, ptr %input, align 4
  %pos15 = load i64, ptr %pos, align 4
  %chr16 = call i64 @byte_at(i64 %input14, i64 %pos15)
  %ge17 = icmp sge i64 %chr16, 48
  %ge.i6418 = zext i1 %ge17 to i64
  %and.l = trunc i64 %ge.i6418 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

while.end:                                        ; preds = %while.cond
  %neg35 = load i64, ptr %neg, align 4
  %cond36 = trunc i64 %neg35 to i1
  br i1 %cond36, label %then37, label %else38

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %chr16, 57
  %le.i64 = zext i1 %le to i64
  %and.r = trunc i64 %le.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ]
  %cond19 = trunc i64 %and to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %and.merge
  %result23 = load i64, ptr %result, align 4
  %mul = mul i64 %result23, 10
  %sub = sub i64 %chr16, 48
  %add24 = add i64 %mul, %sub
  store i64 %add24, ptr %result, align 4
  %pos25 = load i64, ptr %pos, align 4
  %add26 = add i64 %pos25, 1
  store i64 %add26, ptr %pos, align 4
  br label %merge22

else21:                                           ; preds = %and.merge
  %neg27 = load i64, ptr %neg, align 4
  %cond28 = trunc i64 %neg27 to i1
  br i1 %cond28, label %then29, label %else30

merge22:                                          ; preds = %then20
  br label %while.cond

then29:                                           ; preds = %else21
  %result32 = load i64, ptr %result, align 4
  %sub33 = sub i64 0, %result32
  ret i64 %sub33

else30:                                           ; preds = %else21
  br label %merge31

merge31:                                          ; preds = %else30
  %result34 = load i64, ptr %result, align 4
  ret i64 %result34

then37:                                           ; preds = %while.end
  %result40 = load i64, ptr %result, align 4
  %sub41 = sub i64 0, %result40
  ret i64 %sub41

else38:                                           ; preds = %while.end
  br label %merge39

merge39:                                          ; preds = %else38
  %result42 = load i64, ptr %result, align 4
  ret i64 %result42
}

define i64 @json_parse_bool(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @len(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %add = add i64 %pos4, 4
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %pos7 = load i64, ptr %pos, align 4
  %add8 = add i64 %pos7, 4
  %call9 = call i64 @slice(i64 %input5, i64 %pos6, i64 %add8)
  %streq = call i64 @str_eq(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64))
  %cond10 = trunc i64 %streq to i1
  br i1 %cond10, label %then11, label %else12

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else ]
  ret i64 0

then11:                                           ; preds = %then
  ret i64 1

else12:                                           ; preds = %then
  br label %merge13

merge13:                                          ; preds = %else12
  br label %merge
}

declare i64 @str_eq(i64, i64)

define i64 @json_validate_string(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @len(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %chr = call i64 @byte_at(i64 %input5, i64 %pos6)
  %ne = icmp ne i64 %chr, 34
  %ne.i64 = zext i1 %ne to i64
  %cond7 = trunc i64 %ne.i64 to i1
  br i1 %cond7, label %then8, label %else9

then8:                                            ; preds = %merge
  ret i64 0

else9:                                            ; preds = %merge
  br label %merge10

merge10:                                          ; preds = %else9
  %pos11 = load i64, ptr %pos, align 4
  %add = add i64 %pos11, 1
  store i64 %add, ptr %pos, align 4
  br label %while.cond

while.cond:                                       ; preds = %merge26, %merge10
  %pos12 = load i64, ptr %pos, align 4
  %lt = icmp slt i64 %pos12, %call
  %lt.i64 = zext i1 %lt to i64
  %cond13 = trunc i64 %lt.i64 to i1
  br i1 %cond13, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %input14 = load i64, ptr %input, align 4
  %pos15 = load i64, ptr %pos, align 4
  %chr16 = call i64 @byte_at(i64 %input14, i64 %pos15)
  %eq = icmp eq i64 %chr16, 34
  %eq.i64 = zext i1 %eq to i64
  %cond17 = trunc i64 %eq.i64 to i1
  br i1 %cond17, label %then18, label %else19

while.end:                                        ; preds = %while.cond
  ret i64 0

then18:                                           ; preds = %while.body
  ret i64 1

else19:                                           ; preds = %while.body
  br label %merge20

merge20:                                          ; preds = %else19
  %eq21 = icmp eq i64 %chr16, 92
  %eq.i6422 = zext i1 %eq21 to i64
  %cond23 = trunc i64 %eq.i6422 to i1
  br i1 %cond23, label %then24, label %else25

then24:                                           ; preds = %merge20
  %pos27 = load i64, ptr %pos, align 4
  %add28 = add i64 %pos27, 1
  store i64 %add28, ptr %pos, align 4
  %pos29 = load i64, ptr %pos, align 4
  %ge30 = icmp sge i64 %pos29, %call
  %ge.i6431 = zext i1 %ge30 to i64
  %cond32 = trunc i64 %ge.i6431 to i1
  br i1 %cond32, label %then33, label %else34

else25:                                           ; preds = %merge20
  %lt60 = icmp slt i64 %chr16, 32
  %lt.i6461 = zext i1 %lt60 to i64
  %cond62 = trunc i64 %lt.i6461 to i1
  br i1 %cond62, label %then63, label %else64

merge26:                                          ; preds = %merge65, %merge44
  %ifval66 = phi i64 [ %ifval, %merge44 ], [ 0, %merge65 ]
  %pos67 = load i64, ptr %pos, align 4
  %add68 = add i64 %pos67, 1
  store i64 %add68, ptr %pos, align 4
  br label %while.cond

then33:                                           ; preds = %then24
  ret i64 0

else34:                                           ; preds = %then24
  br label %merge35

merge35:                                          ; preds = %else34
  %input36 = load i64, ptr %input, align 4
  %pos37 = load i64, ptr %pos, align 4
  %chr38 = call i64 @byte_at(i64 %input36, i64 %pos37)
  %eq39 = icmp eq i64 %chr38, 117
  %eq.i6440 = zext i1 %eq39 to i64
  %cond41 = trunc i64 %eq.i6440 to i1
  br i1 %cond41, label %then42, label %else43

then42:                                           ; preds = %merge35
  %pos45 = load i64, ptr %pos, align 4
  %add46 = add i64 %pos45, 4
  %ge47 = icmp sge i64 %add46, %call
  %ge.i6448 = zext i1 %ge47 to i64
  %cond49 = trunc i64 %ge.i6448 to i1
  br i1 %cond49, label %then50, label %else51

else43:                                           ; preds = %merge35
  %call55 = call i64 @json_is_valid_escape(i64 %chr38)
  %not.cmp = icmp eq i64 %call55, 0
  %not = zext i1 %not.cmp to i64
  %cond56 = trunc i64 %not to i1
  br i1 %cond56, label %then57, label %else58

merge44:                                          ; preds = %merge59, %merge52
  %ifval = phi i64 [ %add54, %merge52 ], [ 0, %merge59 ]
  br label %merge26

then50:                                           ; preds = %then42
  ret i64 0

else51:                                           ; preds = %then42
  br label %merge52

merge52:                                          ; preds = %else51
  %pos53 = load i64, ptr %pos, align 4
  %add54 = add i64 %pos53, 4
  store i64 %add54, ptr %pos, align 4
  br label %merge44

then57:                                           ; preds = %else43
  ret i64 0

else58:                                           ; preds = %else43
  br label %merge59

merge59:                                          ; preds = %else58
  br label %merge44

then63:                                           ; preds = %else25
  ret i64 0

else64:                                           ; preds = %else25
  br label %merge65

merge65:                                          ; preds = %else64
  br label %merge26
}

define i64 @json_detect_type(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %input1 = load i64, ptr %input, align 4
  %call = call i64 @len(i64 %input1)
  %pos = alloca i64, align 8
  %input2 = load i64, ptr %input, align 4
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0)
  store i64 %call3, ptr %pos, align 4
  %pos4 = load i64, ptr %pos, align 4
  %ge = icmp sge i64 %pos4, %call
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 4
  %pos6 = load i64, ptr %pos, align 4
  %chr = call i64 @byte_at(i64 %input5, i64 %pos6)
  %eq = icmp eq i64 %chr, 34
  %eq.i64 = zext i1 %eq to i64
  %cond7 = trunc i64 %eq.i64 to i1
  br i1 %cond7, label %then8, label %else9

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)

else9:                                            ; preds = %merge
  br label %merge10

merge10:                                          ; preds = %else9
  %eq11 = icmp eq i64 %chr, 123
  %eq.i6412 = zext i1 %eq11 to i64
  %cond13 = trunc i64 %eq.i6412 to i1
  br i1 %cond13, label %then14, label %else15

then14:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)

else15:                                           ; preds = %merge10
  br label %merge16

merge16:                                          ; preds = %else15
  %eq17 = icmp eq i64 %chr, 91
  %eq.i6418 = zext i1 %eq17 to i64
  %cond19 = trunc i64 %eq.i6418 to i1
  br i1 %cond19, label %then20, label %else21

then20:                                           ; preds = %merge16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)

else21:                                           ; preds = %merge16
  br label %merge22

merge22:                                          ; preds = %else21
  %eq23 = icmp eq i64 %chr, 116
  %eq.i6424 = zext i1 %eq23 to i64
  %cond25 = trunc i64 %eq.i6424 to i1
  br i1 %cond25, label %then26, label %else27

then26:                                           ; preds = %merge22
  %pos29 = load i64, ptr %pos, align 4
  %add = add i64 %pos29, 4
  %le = icmp sle i64 %add, %call
  %le.i64 = zext i1 %le to i64
  %cond30 = trunc i64 %le.i64 to i1
  br i1 %cond30, label %then31, label %else32

else27:                                           ; preds = %merge22
  br label %merge28

merge28:                                          ; preds = %else27, %merge33
  %ifval43 = phi i64 [ %ifval, %merge33 ], [ 0, %else27 ]
  %eq44 = icmp eq i64 %chr, 102
  %eq.i6445 = zext i1 %eq44 to i64
  %cond46 = trunc i64 %eq.i6445 to i1
  br i1 %cond46, label %then47, label %else48

then31:                                           ; preds = %then26
  %input34 = load i64, ptr %input, align 4
  %pos35 = load i64, ptr %pos, align 4
  %pos36 = load i64, ptr %pos, align 4
  %add37 = add i64 %pos36, 4
  %call38 = call i64 @slice(i64 %input34, i64 %pos35, i64 %add37)
  %streq = call i64 @str_eq(i64 %call38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64))
  %cond39 = trunc i64 %streq to i1
  br i1 %cond39, label %then40, label %else41

else32:                                           ; preds = %then26
  br label %merge33

merge33:                                          ; preds = %else32, %merge42
  %ifval = phi i64 [ 0, %merge42 ], [ 0, %else32 ]
  br label %merge28

then40:                                           ; preds = %then31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)

else41:                                           ; preds = %then31
  br label %merge42

merge42:                                          ; preds = %else41
  br label %merge33

then47:                                           ; preds = %merge28
  %pos50 = load i64, ptr %pos, align 4
  %add51 = add i64 %pos50, 5
  %le52 = icmp sle i64 %add51, %call
  %le.i6453 = zext i1 %le52 to i64
  %cond54 = trunc i64 %le.i6453 to i1
  br i1 %cond54, label %then55, label %else56

else48:                                           ; preds = %merge28
  br label %merge49

merge49:                                          ; preds = %else48, %merge57
  %ifval69 = phi i64 [ %ifval68, %merge57 ], [ 0, %else48 ]
  %eq70 = icmp eq i64 %chr, 110
  %eq.i6471 = zext i1 %eq70 to i64
  %cond72 = trunc i64 %eq.i6471 to i1
  br i1 %cond72, label %then73, label %else74

then55:                                           ; preds = %then47
  %input58 = load i64, ptr %input, align 4
  %pos59 = load i64, ptr %pos, align 4
  %pos60 = load i64, ptr %pos, align 4
  %add61 = add i64 %pos60, 5
  %call62 = call i64 @slice(i64 %input58, i64 %pos59, i64 %add61)
  %streq63 = call i64 @str_eq(i64 %call62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64))
  %cond64 = trunc i64 %streq63 to i1
  br i1 %cond64, label %then65, label %else66

else56:                                           ; preds = %then47
  br label %merge57

merge57:                                          ; preds = %else56, %merge67
  %ifval68 = phi i64 [ 0, %merge67 ], [ 0, %else56 ]
  br label %merge49

then65:                                           ; preds = %then55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)

else66:                                           ; preds = %then55
  br label %merge67

merge67:                                          ; preds = %else66
  br label %merge57

then73:                                           ; preds = %merge49
  %pos76 = load i64, ptr %pos, align 4
  %add77 = add i64 %pos76, 4
  %le78 = icmp sle i64 %add77, %call
  %le.i6479 = zext i1 %le78 to i64
  %cond80 = trunc i64 %le.i6479 to i1
  br i1 %cond80, label %then81, label %else82

else74:                                           ; preds = %merge49
  br label %merge75

merge75:                                          ; preds = %else74, %merge83
  %ifval95 = phi i64 [ %ifval94, %merge83 ], [ 0, %else74 ]
  %eq96 = icmp eq i64 %chr, 45
  %eq.i6497 = zext i1 %eq96 to i64
  %cond98 = trunc i64 %eq.i6497 to i1
  br i1 %cond98, label %then99, label %else100

then81:                                           ; preds = %then73
  %input84 = load i64, ptr %input, align 4
  %pos85 = load i64, ptr %pos, align 4
  %pos86 = load i64, ptr %pos, align 4
  %add87 = add i64 %pos86, 4
  %call88 = call i64 @slice(i64 %input84, i64 %pos85, i64 %add87)
  %streq89 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64))
  %cond90 = trunc i64 %streq89 to i1
  br i1 %cond90, label %then91, label %else92

else82:                                           ; preds = %then73
  br label %merge83

merge83:                                          ; preds = %else82, %merge93
  %ifval94 = phi i64 [ 0, %merge93 ], [ 0, %else82 ]
  br label %merge75

then91:                                           ; preds = %then81
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)

else92:                                           ; preds = %then81
  br label %merge93

merge93:                                          ; preds = %else92
  br label %merge83

then99:                                           ; preds = %merge75
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)

else100:                                          ; preds = %merge75
  br label %merge101

merge101:                                         ; preds = %else100
  %ge102 = icmp sge i64 %chr, 48
  %ge.i64103 = zext i1 %ge102 to i64
  %and.l = trunc i64 %ge.i64103 to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %merge101
  %le104 = icmp sle i64 %chr, 57
  %le.i64105 = zext i1 %le104 to i64
  %and.r = trunc i64 %le.i64105 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %merge101
  %and = phi i64 [ 0, %merge101 ], [ %le.i64105, %and.rhs ]
  %cond106 = trunc i64 %and to i1
  br i1 %cond106, label %then107, label %else108

then107:                                          ; preds = %and.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)

else108:                                          ; preds = %and.merge
  br label %merge109

merge109:                                         ; preds = %else108
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)
}

define i64 @json_skip_value(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 4
  %pos1 = load i64, ptr %pos, align 4
  ret i64 %pos1
}

define i64 @json_object_get(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %key = alloca i64, align 8
  store i64 %1, ptr %key, align 4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)
}

define i64 @json_object_count(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  ret i64 0
}

define i64 @json_object_keys(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)
}

define i64 @json_array_get(i64 %0, i64 %1) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)
}

define i64 @json_array_count(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  ret i64 0
}

define i64 @json_validate(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  ret i64 0
}

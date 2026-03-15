; runtime/token_ctor_shims.ll — token data/type shims for strict stage1 bootstrap

; target datalayout removed — LLC infers from host target

%Pos = type { ptr, i32, i32, i32 }
%Token = type { i64, ptr, i64 }

declare ptr @malloc(i64)
declare ptr @__vela_i64_to_string(i64)
declare ptr @__vela_string_concat(ptr, ptr)
declare i64 @List.__index(i64, i64)
declare i64 @List.len(i64)

@.str_colon = private unnamed_addr constant [2 x i8] c":\00"
@.tok_Illegal = private unnamed_addr constant [10 x i8] c"<illegal>\00"
@.tok_EOF = private unnamed_addr constant [4 x i8] c"EOF\00"
@.tok_Newline = private unnamed_addr constant [8 x i8] c"newline\00"
@.tok_Ident = private unnamed_addr constant [11 x i8] c"identifier\00"
@.tok_IntLit = private unnamed_addr constant [7 x i8] c"IntLit\00"
@.tok_FloatLit = private unnamed_addr constant [9 x i8] c"FloatLit\00"
@.tok_StringLit = private unnamed_addr constant [10 x i8] c"StringLit\00"
@.tok_RawStringLit = private unnamed_addr constant [13 x i8] c"RawStringLit\00"
@.tok_MultiLineStringLit = private unnamed_addr constant [19 x i8] c"MultiLineStringLit\00"
@.tok_MultiLineRawStringLit = private unnamed_addr constant [22 x i8] c"MultiLineRawStringLit\00"
@.tok_KwFn = private unnamed_addr constant [3 x i8] c"fn\00"
@.tok_KwConst = private unnamed_addr constant [6 x i8] c"const\00"
@.tok_KwVar = private unnamed_addr constant [4 x i8] c"var\00"
@.tok_KwStruct = private unnamed_addr constant [7 x i8] c"struct\00"
@.tok_KwEnum = private unnamed_addr constant [5 x i8] c"enum\00"
@.tok_KwPub = private unnamed_addr constant [4 x i8] c"pub\00"
@.tok_KwReturn = private unnamed_addr constant [7 x i8] c"return\00"
@.tok_KwIf = private unnamed_addr constant [3 x i8] c"if\00"
@.tok_KwElse = private unnamed_addr constant [7 x i8] c"KwElse\00"
@.tok_KwMatch = private unnamed_addr constant [6 x i8] c"match\00"
@.tok_KwFor = private unnamed_addr constant [4 x i8] c"for\00"
@.tok_KwIn = private unnamed_addr constant [5 x i8] c"KwIn\00"
@.tok_KwBreak = private unnamed_addr constant [6 x i8] c"break\00"
@.tok_KwContinue = private unnamed_addr constant [9 x i8] c"continue\00"
@.tok_KwDefer = private unnamed_addr constant [8 x i8] c"KwDefer\00"
@.tok_KwUse = private unnamed_addr constant [4 x i8] c"use\00"
@.tok_KwAnd = private unnamed_addr constant [6 x i8] c"KwAnd\00"
@.tok_KwOr = private unnamed_addr constant [5 x i8] c"KwOr\00"
@.tok_KwNot = private unnamed_addr constant [6 x i8] c"KwNot\00"
@.tok_KwTrue = private unnamed_addr constant [7 x i8] c"KwTrue\00"
@.tok_KwFalse = private unnamed_addr constant [8 x i8] c"KwFalse\00"
@.tok_KwUndefined = private unnamed_addr constant [12 x i8] c"KwUndefined\00"
@.tok_KwMut = private unnamed_addr constant [6 x i8] c"KwMut\00"
@.tok_KwImpl = private unnamed_addr constant [7 x i8] c"KwImpl\00"
@.tok_KwErrdefer = private unnamed_addr constant [11 x i8] c"KwErrdefer\00"
@.tok_KwTest = private unnamed_addr constant [7 x i8] c"KwTest\00"
@.tok_KwTrait = private unnamed_addr constant [8 x i8] c"KwTrait\00"
@.tok_KwSelf = private unnamed_addr constant [7 x i8] c"KwSelf\00"
@.tok_KwType = private unnamed_addr constant [7 x i8] c"KwType\00"
@.tok_KwWhere = private unnamed_addr constant [8 x i8] c"KwWhere\00"
@.tok_LParen = private unnamed_addr constant [2 x i8] c"(\00"
@.tok_RParen = private unnamed_addr constant [2 x i8] c")\00"
@.tok_LBrace = private unnamed_addr constant [2 x i8] c"{\00"
@.tok_RBrace = private unnamed_addr constant [2 x i8] c"}\00"
@.tok_LBracket = private unnamed_addr constant [2 x i8] c"[\00"
@.tok_RBracket = private unnamed_addr constant [2 x i8] c"]\00"
@.tok_Comma = private unnamed_addr constant [2 x i8] c",\00"
@.tok_Dot = private unnamed_addr constant [2 x i8] c".\00"
@.tok_Colon = private unnamed_addr constant [2 x i8] c":\00"
@.tok_Semicolon = private unnamed_addr constant [10 x i8] c"Semicolon\00"
@.tok_Arrow = private unnamed_addr constant [6 x i8] c"Arrow\00"
@.tok_FatArrow = private unnamed_addr constant [9 x i8] c"FatArrow\00"
@.tok_DotDotDot = private unnamed_addr constant [10 x i8] c"DotDotDot\00"
@.tok_Assign = private unnamed_addr constant [2 x i8] c"=\00"
@.tok_Eq = private unnamed_addr constant [3 x i8] c"==\00"
@.tok_NotEq = private unnamed_addr constant [3 x i8] c"!=\00"
@.tok_Lt = private unnamed_addr constant [2 x i8] c"<\00"
@.tok_Gt = private unnamed_addr constant [2 x i8] c">\00"
@.tok_LtEq = private unnamed_addr constant [3 x i8] c"<=\00"
@.tok_GtEq = private unnamed_addr constant [3 x i8] c">=\00"
@.tok_Plus = private unnamed_addr constant [2 x i8] c"+\00"
@.tok_Minus = private unnamed_addr constant [2 x i8] c"-\00"
@.tok_Star = private unnamed_addr constant [2 x i8] c"*\00"
@.tok_Slash = private unnamed_addr constant [2 x i8] c"/\00"
@.tok_Percent = private unnamed_addr constant [2 x i8] c"%\00"
@.tok_Amp = private unnamed_addr constant [4 x i8] c"Amp\00"
@.tok_Pipe = private unnamed_addr constant [5 x i8] c"Pipe\00"
@.tok_Caret = private unnamed_addr constant [6 x i8] c"Caret\00"
@.tok_Tilde = private unnamed_addr constant [6 x i8] c"Tilde\00"
@.tok_Shl = private unnamed_addr constant [4 x i8] c"Shl\00"
@.tok_Shr = private unnamed_addr constant [4 x i8] c"Shr\00"
@.tok_PlusEq = private unnamed_addr constant [7 x i8] c"PlusEq\00"
@.tok_MinusEq = private unnamed_addr constant [8 x i8] c"MinusEq\00"
@.tok_StarEq = private unnamed_addr constant [7 x i8] c"StarEq\00"
@.tok_SlashEq = private unnamed_addr constant [8 x i8] c"SlashEq\00"
@.tok_PercentEq = private unnamed_addr constant [10 x i8] c"PercentEq\00"
@.tok_AmpEq = private unnamed_addr constant [6 x i8] c"AmpEq\00"
@.tok_PipeEq = private unnamed_addr constant [7 x i8] c"PipeEq\00"
@.tok_CaretEq = private unnamed_addr constant [8 x i8] c"CaretEq\00"
@.tok_ShlEq = private unnamed_addr constant [6 x i8] c"ShlEq\00"
@.tok_ShrEq = private unnamed_addr constant [6 x i8] c"ShrEq\00"
@.tok_Question2 = private unnamed_addr constant [3 x i8] c"??\00"
@.tok_DotDot = private unnamed_addr constant [7 x i8] c"DotDot\00"
@.tok_DotDotEq = private unnamed_addr constant [9 x i8] c"DotDotEq\00"
@.tok_PlusPercent = private unnamed_addr constant [12 x i8] c"PlusPercent\00"
@.tok_MinusPercent = private unnamed_addr constant [13 x i8] c"MinusPercent\00"
@.tok_StarPercent = private unnamed_addr constant [12 x i8] c"StarPercent\00"
@.tok_PlusPipe = private unnamed_addr constant [9 x i8] c"PlusPipe\00"
@.tok_MinusPipe = private unnamed_addr constant [10 x i8] c"MinusPipe\00"
@.tok_StarPipe = private unnamed_addr constant [9 x i8] c"StarPipe\00"
@.tok_KwWhile = private unnamed_addr constant [8 x i8] c"KwWhile\00"

define i64 @Pos.new(ptr %file, i32 %line, i32 %col, i32 %offset) {
entry:
  %p = call ptr @malloc(i64 24)
  %f = getelementptr %Pos, ptr %p, i32 0, i32 0
  store ptr %file, ptr %f
  %l = getelementptr %Pos, ptr %p, i32 0, i32 1
  store i32 %line, ptr %l
  %c = getelementptr %Pos, ptr %p, i32 0, i32 2
  store i32 %col, ptr %c
  %o = getelementptr %Pos, ptr %p, i32 0, i32 3
  store i32 %offset, ptr %o
  %r = ptrtoint ptr %p to i64
  ret i64 %r
}

define i64 @__token_pos_new(ptr %file, i32 %line, i32 %col, i32 %offset) {
entry:
  %r = call i64 @Pos.new(ptr %file, i32 %line, i32 %col, i32 %offset)
  ret i64 %r
}

define i64 @Token.new(i64 %kind, ptr %lexeme, i64 %pos) {
entry:
  %t = call ptr @malloc(i64 24)
  %k = getelementptr %Token, ptr %t, i32 0, i32 0
  store i64 %kind, ptr %k
  %x = getelementptr %Token, ptr %t, i32 0, i32 1
  store ptr %lexeme, ptr %x
  %p = getelementptr %Token, ptr %t, i32 0, i32 2
  store i64 %pos, ptr %p
  %r = ptrtoint ptr %t to i64
  ret i64 %r
}

define i64 @__token_new(i64 %kind, ptr %lexeme, i64 %pos) {
entry:
  %r = call i64 @Token.new(i64 %kind, ptr %lexeme, i64 %pos)
  ret i64 %r
}

define i64 @Token.__field_get_kind(i64 %self) {
entry:
  %p = inttoptr i64 %self to ptr
  %k = getelementptr %Token, ptr %p, i32 0, i32 0
  %v = load i64, ptr %k
  ret i64 %v
}

define i64 @Token.__field_get_lexeme(i64 %self) {
entry:
  %p = inttoptr i64 %self to ptr
  %x = getelementptr %Token, ptr %p, i32 0, i32 1
  %v = load ptr, ptr %x
  %r = ptrtoint ptr %v to i64
  ret i64 %r
}

define i64 @Token.__field_get_pos(i64 %self) {
entry:
  %p = inttoptr i64 %self to ptr
  %x = getelementptr %Token, ptr %p, i32 0, i32 2
  %v = load i64, ptr %x
  ret i64 %v
}

define i64 @__token_kind(i64 %t) {
entry:
  %k = call i64 @Token.__field_get_kind(i64 %t)
  ret i64 %k
}

define i64 @__list_token_kind_at(i64 %tokens, i64 %i) {
entry:
  %tok_i64 = call i64 @List.__index(i64 %tokens, i64 %i)
  %k = call i64 @Token.__field_get_kind(i64 %tok_i64)
  ret i64 %k
}

define i64 @__token_list_len(i64 %tokens) {
entry:
  %n = call i64 @List.len(i64 %tokens)
  ret i64 %n
}

define i64 @Pos.format(i64 %self) {
entry:
  %p = inttoptr i64 %self to ptr
  %lp = getelementptr %Pos, ptr %p, i32 0, i32 1
  %cp = getelementptr %Pos, ptr %p, i32 0, i32 2
  %line = load i32, ptr %lp
  %col = load i32, ptr %cp
  %line64 = zext i32 %line to i64
  %col64 = zext i32 %col to i64
  %line_s = call ptr @__vela_i64_to_string(i64 %line64)
  %tmp = call ptr @__vela_string_concat(ptr %line_s, ptr @.str_colon)
  %col_s = call ptr @__vela_i64_to_string(i64 %col64)
  %full = call ptr @__vela_string_concat(ptr %tmp, ptr %col_s)
  %r = ptrtoint ptr %full to i64
  ret i64 %r
}

define i64 @token_name(i64 %kind) {
entry:
  %is_0 = icmp eq i64 %kind, 0
  br i1 %is_0, label %ret_0, label %next_0
ret_0:
  %r_0 = ptrtoint ptr @.tok_Illegal to i64
  ret i64 %r_0
next_0:
  %is_1 = icmp eq i64 %kind, 1
  br i1 %is_1, label %ret_1, label %next_1
ret_1:
  %r_1 = ptrtoint ptr @.tok_EOF to i64
  ret i64 %r_1
next_1:
  %is_2 = icmp eq i64 %kind, 2
  br i1 %is_2, label %ret_2, label %next_2
ret_2:
  %r_2 = ptrtoint ptr @.tok_Newline to i64
  ret i64 %r_2
next_2:
  %is_3 = icmp eq i64 %kind, 3
  br i1 %is_3, label %ret_3, label %next_3
ret_3:
  %r_3 = ptrtoint ptr @.tok_Ident to i64
  ret i64 %r_3
next_3:
  %is_4 = icmp eq i64 %kind, 4
  br i1 %is_4, label %ret_4, label %next_4
ret_4:
  %r_4 = ptrtoint ptr @.tok_IntLit to i64
  ret i64 %r_4
next_4:
  %is_5 = icmp eq i64 %kind, 5
  br i1 %is_5, label %ret_5, label %next_5
ret_5:
  %r_5 = ptrtoint ptr @.tok_FloatLit to i64
  ret i64 %r_5
next_5:
  %is_6 = icmp eq i64 %kind, 6
  br i1 %is_6, label %ret_6, label %next_6
ret_6:
  %r_6 = ptrtoint ptr @.tok_StringLit to i64
  ret i64 %r_6
next_6:
  %is_7 = icmp eq i64 %kind, 7
  br i1 %is_7, label %ret_7, label %next_7
ret_7:
  %r_7 = ptrtoint ptr @.tok_RawStringLit to i64
  ret i64 %r_7
next_7:
  %is_8 = icmp eq i64 %kind, 8
  br i1 %is_8, label %ret_8, label %next_8
ret_8:
  %r_8 = ptrtoint ptr @.tok_MultiLineStringLit to i64
  ret i64 %r_8
next_8:
  %is_9 = icmp eq i64 %kind, 9
  br i1 %is_9, label %ret_9, label %next_9
ret_9:
  %r_9 = ptrtoint ptr @.tok_MultiLineRawStringLit to i64
  ret i64 %r_9
next_9:
  %is_10 = icmp eq i64 %kind, 10
  br i1 %is_10, label %ret_10, label %next_10
ret_10:
  %r_10 = ptrtoint ptr @.tok_KwFn to i64
  ret i64 %r_10
next_10:
  %is_11 = icmp eq i64 %kind, 11
  br i1 %is_11, label %ret_11, label %next_11
ret_11:
  %r_11 = ptrtoint ptr @.tok_KwConst to i64
  ret i64 %r_11
next_11:
  %is_12 = icmp eq i64 %kind, 12
  br i1 %is_12, label %ret_12, label %next_12
ret_12:
  %r_12 = ptrtoint ptr @.tok_KwVar to i64
  ret i64 %r_12
next_12:
  %is_13 = icmp eq i64 %kind, 13
  br i1 %is_13, label %ret_13, label %next_13
ret_13:
  %r_13 = ptrtoint ptr @.tok_KwStruct to i64
  ret i64 %r_13
next_13:
  %is_14 = icmp eq i64 %kind, 14
  br i1 %is_14, label %ret_14, label %next_14
ret_14:
  %r_14 = ptrtoint ptr @.tok_KwEnum to i64
  ret i64 %r_14
next_14:
  %is_15 = icmp eq i64 %kind, 15
  br i1 %is_15, label %ret_15, label %next_15
ret_15:
  %r_15 = ptrtoint ptr @.tok_KwPub to i64
  ret i64 %r_15
next_15:
  %is_16 = icmp eq i64 %kind, 16
  br i1 %is_16, label %ret_16, label %next_16
ret_16:
  %r_16 = ptrtoint ptr @.tok_KwReturn to i64
  ret i64 %r_16
next_16:
  %is_17 = icmp eq i64 %kind, 17
  br i1 %is_17, label %ret_17, label %next_17
ret_17:
  %r_17 = ptrtoint ptr @.tok_KwIf to i64
  ret i64 %r_17
next_17:
  %is_18 = icmp eq i64 %kind, 18
  br i1 %is_18, label %ret_18, label %next_18
ret_18:
  %r_18 = ptrtoint ptr @.tok_KwElse to i64
  ret i64 %r_18
next_18:
  %is_19 = icmp eq i64 %kind, 19
  br i1 %is_19, label %ret_19, label %next_19
ret_19:
  %r_19 = ptrtoint ptr @.tok_KwMatch to i64
  ret i64 %r_19
next_19:
  %is_20 = icmp eq i64 %kind, 20
  br i1 %is_20, label %ret_20, label %next_20
ret_20:
  %r_20 = ptrtoint ptr @.tok_KwFor to i64
  ret i64 %r_20
next_20:
  %is_21 = icmp eq i64 %kind, 21
  br i1 %is_21, label %ret_21, label %next_21
ret_21:
  %r_21 = ptrtoint ptr @.tok_KwIn to i64
  ret i64 %r_21
next_21:
  %is_22 = icmp eq i64 %kind, 22
  br i1 %is_22, label %ret_22, label %next_22
ret_22:
  %r_22 = ptrtoint ptr @.tok_KwBreak to i64
  ret i64 %r_22
next_22:
  %is_23 = icmp eq i64 %kind, 23
  br i1 %is_23, label %ret_23, label %next_23
ret_23:
  %r_23 = ptrtoint ptr @.tok_KwContinue to i64
  ret i64 %r_23
next_23:
  %is_24 = icmp eq i64 %kind, 24
  br i1 %is_24, label %ret_24, label %next_24
ret_24:
  %r_24 = ptrtoint ptr @.tok_KwDefer to i64
  ret i64 %r_24
next_24:
  %is_25 = icmp eq i64 %kind, 25
  br i1 %is_25, label %ret_25, label %next_25
ret_25:
  %r_25 = ptrtoint ptr @.tok_KwUse to i64
  ret i64 %r_25
next_25:
  %is_26 = icmp eq i64 %kind, 26
  br i1 %is_26, label %ret_26, label %next_26
ret_26:
  %r_26 = ptrtoint ptr @.tok_KwAnd to i64
  ret i64 %r_26
next_26:
  %is_27 = icmp eq i64 %kind, 27
  br i1 %is_27, label %ret_27, label %next_27
ret_27:
  %r_27 = ptrtoint ptr @.tok_KwOr to i64
  ret i64 %r_27
next_27:
  %is_28 = icmp eq i64 %kind, 28
  br i1 %is_28, label %ret_28, label %next_28
ret_28:
  %r_28 = ptrtoint ptr @.tok_KwNot to i64
  ret i64 %r_28
next_28:
  %is_29 = icmp eq i64 %kind, 29
  br i1 %is_29, label %ret_29, label %next_29
ret_29:
  %r_29 = ptrtoint ptr @.tok_KwTrue to i64
  ret i64 %r_29
next_29:
  %is_30 = icmp eq i64 %kind, 30
  br i1 %is_30, label %ret_30, label %next_30
ret_30:
  %r_30 = ptrtoint ptr @.tok_KwFalse to i64
  ret i64 %r_30
next_30:
  %is_31 = icmp eq i64 %kind, 31
  br i1 %is_31, label %ret_31, label %next_31
ret_31:
  %r_31 = ptrtoint ptr @.tok_KwUndefined to i64
  ret i64 %r_31
next_31:
  %is_32 = icmp eq i64 %kind, 32
  br i1 %is_32, label %ret_32, label %next_32
ret_32:
  %r_32 = ptrtoint ptr @.tok_KwMut to i64
  ret i64 %r_32
next_32:
  %is_33 = icmp eq i64 %kind, 33
  br i1 %is_33, label %ret_33, label %next_33
ret_33:
  %r_33 = ptrtoint ptr @.tok_KwImpl to i64
  ret i64 %r_33
next_33:
  %is_34 = icmp eq i64 %kind, 34
  br i1 %is_34, label %ret_34, label %next_34
ret_34:
  %r_34 = ptrtoint ptr @.tok_KwErrdefer to i64
  ret i64 %r_34
next_34:
  %is_35 = icmp eq i64 %kind, 35
  br i1 %is_35, label %ret_35, label %next_35
ret_35:
  %r_35 = ptrtoint ptr @.tok_KwTest to i64
  ret i64 %r_35
next_35:
  %is_36 = icmp eq i64 %kind, 36
  br i1 %is_36, label %ret_36, label %next_36
ret_36:
  %r_36 = ptrtoint ptr @.tok_KwTrait to i64
  ret i64 %r_36
next_36:
  %is_37 = icmp eq i64 %kind, 37
  br i1 %is_37, label %ret_37, label %next_37
ret_37:
  %r_37 = ptrtoint ptr @.tok_KwSelf to i64
  ret i64 %r_37
next_37:
  %is_38 = icmp eq i64 %kind, 38
  br i1 %is_38, label %ret_38, label %next_38
ret_38:
  %r_38 = ptrtoint ptr @.tok_KwType to i64
  ret i64 %r_38
next_38:
  %is_39 = icmp eq i64 %kind, 39
  br i1 %is_39, label %ret_39, label %next_39
ret_39:
  %r_39 = ptrtoint ptr @.tok_KwWhere to i64
  ret i64 %r_39
next_39:
  %is_40 = icmp eq i64 %kind, 40
  br i1 %is_40, label %ret_40, label %next_40
ret_40:
  %r_40 = ptrtoint ptr @.tok_LParen to i64
  ret i64 %r_40
next_40:
  %is_41 = icmp eq i64 %kind, 41
  br i1 %is_41, label %ret_41, label %next_41
ret_41:
  %r_41 = ptrtoint ptr @.tok_RParen to i64
  ret i64 %r_41
next_41:
  %is_42 = icmp eq i64 %kind, 42
  br i1 %is_42, label %ret_42, label %next_42
ret_42:
  %r_42 = ptrtoint ptr @.tok_LBrace to i64
  ret i64 %r_42
next_42:
  %is_43 = icmp eq i64 %kind, 43
  br i1 %is_43, label %ret_43, label %next_43
ret_43:
  %r_43 = ptrtoint ptr @.tok_RBrace to i64
  ret i64 %r_43
next_43:
  %is_44 = icmp eq i64 %kind, 44
  br i1 %is_44, label %ret_44, label %next_44
ret_44:
  %r_44 = ptrtoint ptr @.tok_LBracket to i64
  ret i64 %r_44
next_44:
  %is_45 = icmp eq i64 %kind, 45
  br i1 %is_45, label %ret_45, label %next_45
ret_45:
  %r_45 = ptrtoint ptr @.tok_RBracket to i64
  ret i64 %r_45
next_45:
  %is_46 = icmp eq i64 %kind, 46
  br i1 %is_46, label %ret_46, label %next_46
ret_46:
  %r_46 = ptrtoint ptr @.tok_Comma to i64
  ret i64 %r_46
next_46:
  %is_47 = icmp eq i64 %kind, 47
  br i1 %is_47, label %ret_47, label %next_47
ret_47:
  %r_47 = ptrtoint ptr @.tok_Dot to i64
  ret i64 %r_47
next_47:
  %is_48 = icmp eq i64 %kind, 48
  br i1 %is_48, label %ret_48, label %next_48
ret_48:
  %r_48 = ptrtoint ptr @.tok_Colon to i64
  ret i64 %r_48
next_48:
  %is_49 = icmp eq i64 %kind, 49
  br i1 %is_49, label %ret_49, label %next_49
ret_49:
  %r_49 = ptrtoint ptr @.tok_Semicolon to i64
  ret i64 %r_49
next_49:
  %is_50 = icmp eq i64 %kind, 50
  br i1 %is_50, label %ret_50, label %next_50
ret_50:
  %r_50 = ptrtoint ptr @.tok_Arrow to i64
  ret i64 %r_50
next_50:
  %is_51 = icmp eq i64 %kind, 51
  br i1 %is_51, label %ret_51, label %next_51
ret_51:
  %r_51 = ptrtoint ptr @.tok_FatArrow to i64
  ret i64 %r_51
next_51:
  %is_52 = icmp eq i64 %kind, 52
  br i1 %is_52, label %ret_52, label %next_52
ret_52:
  %r_52 = ptrtoint ptr @.tok_DotDotDot to i64
  ret i64 %r_52
next_52:
  %is_53 = icmp eq i64 %kind, 53
  br i1 %is_53, label %ret_53, label %next_53
ret_53:
  %r_53 = ptrtoint ptr @.tok_Assign to i64
  ret i64 %r_53
next_53:
  %is_54 = icmp eq i64 %kind, 54
  br i1 %is_54, label %ret_54, label %next_54
ret_54:
  %r_54 = ptrtoint ptr @.tok_Eq to i64
  ret i64 %r_54
next_54:
  %is_55 = icmp eq i64 %kind, 55
  br i1 %is_55, label %ret_55, label %next_55
ret_55:
  %r_55 = ptrtoint ptr @.tok_NotEq to i64
  ret i64 %r_55
next_55:
  %is_56 = icmp eq i64 %kind, 56
  br i1 %is_56, label %ret_56, label %next_56
ret_56:
  %r_56 = ptrtoint ptr @.tok_Lt to i64
  ret i64 %r_56
next_56:
  %is_57 = icmp eq i64 %kind, 57
  br i1 %is_57, label %ret_57, label %next_57
ret_57:
  %r_57 = ptrtoint ptr @.tok_Gt to i64
  ret i64 %r_57
next_57:
  %is_58 = icmp eq i64 %kind, 58
  br i1 %is_58, label %ret_58, label %next_58
ret_58:
  %r_58 = ptrtoint ptr @.tok_LtEq to i64
  ret i64 %r_58
next_58:
  %is_59 = icmp eq i64 %kind, 59
  br i1 %is_59, label %ret_59, label %next_59
ret_59:
  %r_59 = ptrtoint ptr @.tok_GtEq to i64
  ret i64 %r_59
next_59:
  %is_60 = icmp eq i64 %kind, 60
  br i1 %is_60, label %ret_60, label %next_60
ret_60:
  %r_60 = ptrtoint ptr @.tok_Plus to i64
  ret i64 %r_60
next_60:
  %is_61 = icmp eq i64 %kind, 61
  br i1 %is_61, label %ret_61, label %next_61
ret_61:
  %r_61 = ptrtoint ptr @.tok_Minus to i64
  ret i64 %r_61
next_61:
  %is_62 = icmp eq i64 %kind, 62
  br i1 %is_62, label %ret_62, label %next_62
ret_62:
  %r_62 = ptrtoint ptr @.tok_Star to i64
  ret i64 %r_62
next_62:
  %is_63 = icmp eq i64 %kind, 63
  br i1 %is_63, label %ret_63, label %next_63
ret_63:
  %r_63 = ptrtoint ptr @.tok_Slash to i64
  ret i64 %r_63
next_63:
  %is_64 = icmp eq i64 %kind, 64
  br i1 %is_64, label %ret_64, label %next_64
ret_64:
  %r_64 = ptrtoint ptr @.tok_Percent to i64
  ret i64 %r_64
next_64:
  %is_65 = icmp eq i64 %kind, 65
  br i1 %is_65, label %ret_65, label %next_65
ret_65:
  %r_65 = ptrtoint ptr @.tok_Amp to i64
  ret i64 %r_65
next_65:
  %is_66 = icmp eq i64 %kind, 66
  br i1 %is_66, label %ret_66, label %next_66
ret_66:
  %r_66 = ptrtoint ptr @.tok_Pipe to i64
  ret i64 %r_66
next_66:
  %is_67 = icmp eq i64 %kind, 67
  br i1 %is_67, label %ret_67, label %next_67
ret_67:
  %r_67 = ptrtoint ptr @.tok_Caret to i64
  ret i64 %r_67
next_67:
  %is_68 = icmp eq i64 %kind, 68
  br i1 %is_68, label %ret_68, label %next_68
ret_68:
  %r_68 = ptrtoint ptr @.tok_Tilde to i64
  ret i64 %r_68
next_68:
  %is_69 = icmp eq i64 %kind, 69
  br i1 %is_69, label %ret_69, label %next_69
ret_69:
  %r_69 = ptrtoint ptr @.tok_Shl to i64
  ret i64 %r_69
next_69:
  %is_70 = icmp eq i64 %kind, 70
  br i1 %is_70, label %ret_70, label %next_70
ret_70:
  %r_70 = ptrtoint ptr @.tok_Shr to i64
  ret i64 %r_70
next_70:
  %is_71 = icmp eq i64 %kind, 71
  br i1 %is_71, label %ret_71, label %next_71
ret_71:
  %r_71 = ptrtoint ptr @.tok_PlusEq to i64
  ret i64 %r_71
next_71:
  %is_72 = icmp eq i64 %kind, 72
  br i1 %is_72, label %ret_72, label %next_72
ret_72:
  %r_72 = ptrtoint ptr @.tok_MinusEq to i64
  ret i64 %r_72
next_72:
  %is_73 = icmp eq i64 %kind, 73
  br i1 %is_73, label %ret_73, label %next_73
ret_73:
  %r_73 = ptrtoint ptr @.tok_StarEq to i64
  ret i64 %r_73
next_73:
  %is_74 = icmp eq i64 %kind, 74
  br i1 %is_74, label %ret_74, label %next_74
ret_74:
  %r_74 = ptrtoint ptr @.tok_SlashEq to i64
  ret i64 %r_74
next_74:
  %is_75 = icmp eq i64 %kind, 75
  br i1 %is_75, label %ret_75, label %next_75
ret_75:
  %r_75 = ptrtoint ptr @.tok_PercentEq to i64
  ret i64 %r_75
next_75:
  %is_76 = icmp eq i64 %kind, 76
  br i1 %is_76, label %ret_76, label %next_76
ret_76:
  %r_76 = ptrtoint ptr @.tok_AmpEq to i64
  ret i64 %r_76
next_76:
  %is_77 = icmp eq i64 %kind, 77
  br i1 %is_77, label %ret_77, label %next_77
ret_77:
  %r_77 = ptrtoint ptr @.tok_PipeEq to i64
  ret i64 %r_77
next_77:
  %is_78 = icmp eq i64 %kind, 78
  br i1 %is_78, label %ret_78, label %next_78
ret_78:
  %r_78 = ptrtoint ptr @.tok_CaretEq to i64
  ret i64 %r_78
next_78:
  %is_79 = icmp eq i64 %kind, 79
  br i1 %is_79, label %ret_79, label %next_79
ret_79:
  %r_79 = ptrtoint ptr @.tok_ShlEq to i64
  ret i64 %r_79
next_79:
  %is_80 = icmp eq i64 %kind, 80
  br i1 %is_80, label %ret_80, label %next_80
ret_80:
  %r_80 = ptrtoint ptr @.tok_ShrEq to i64
  ret i64 %r_80
next_80:
  %is_81 = icmp eq i64 %kind, 81
  br i1 %is_81, label %ret_81, label %next_81
ret_81:
  %r_81 = ptrtoint ptr @.tok_Question2 to i64
  ret i64 %r_81
next_81:
  %is_82 = icmp eq i64 %kind, 82
  br i1 %is_82, label %ret_82, label %next_82
ret_82:
  %r_82 = ptrtoint ptr @.tok_DotDot to i64
  ret i64 %r_82
next_82:
  %is_83 = icmp eq i64 %kind, 83
  br i1 %is_83, label %ret_83, label %next_83
ret_83:
  %r_83 = ptrtoint ptr @.tok_DotDotEq to i64
  ret i64 %r_83
next_83:
  %is_84 = icmp eq i64 %kind, 84
  br i1 %is_84, label %ret_84, label %next_84
ret_84:
  %r_84 = ptrtoint ptr @.tok_PlusPercent to i64
  ret i64 %r_84
next_84:
  %is_85 = icmp eq i64 %kind, 85
  br i1 %is_85, label %ret_85, label %next_85
ret_85:
  %r_85 = ptrtoint ptr @.tok_MinusPercent to i64
  ret i64 %r_85
next_85:
  %is_86 = icmp eq i64 %kind, 86
  br i1 %is_86, label %ret_86, label %next_86
ret_86:
  %r_86 = ptrtoint ptr @.tok_StarPercent to i64
  ret i64 %r_86
next_86:
  %is_87 = icmp eq i64 %kind, 87
  br i1 %is_87, label %ret_87, label %next_87
ret_87:
  %r_87 = ptrtoint ptr @.tok_PlusPipe to i64
  ret i64 %r_87
next_87:
  %is_88 = icmp eq i64 %kind, 88
  br i1 %is_88, label %ret_88, label %next_88
ret_88:
  %r_88 = ptrtoint ptr @.tok_MinusPipe to i64
  ret i64 %r_88
next_88:
  %is_89 = icmp eq i64 %kind, 89
  br i1 %is_89, label %ret_89, label %next_89
ret_89:
  %r_89 = ptrtoint ptr @.tok_StarPipe to i64
  ret i64 %r_89
next_89:
  %is_90 = icmp eq i64 %kind, 90
  br i1 %is_90, label %ret_90, label %next_90
ret_90:
  %r_90 = ptrtoint ptr @.tok_KwWhile to i64
  ret i64 %r_90
next_90:
  %ru = ptrtoint ptr @.tok_Illegal to i64
  ret i64 %ru
}

define i64 @ends_stmt(i64 %kind) {
entry:
  %e0 = icmp eq i64 %kind, 3
  %e1 = icmp eq i64 %kind, 4
  %o1 = or i1 %e0, %e1
  %e2 = icmp eq i64 %kind, 5
  %o2 = or i1 %o1, %e2
  %e3 = icmp eq i64 %kind, 6
  %o3 = or i1 %o2, %e3
  %e4 = icmp eq i64 %kind, 7
  %o4 = or i1 %o3, %e4
  %e5 = icmp eq i64 %kind, 8
  %o5 = or i1 %o4, %e5
  %e6 = icmp eq i64 %kind, 9
  %o6 = or i1 %o5, %e6
  %e7 = icmp eq i64 %kind, 16
  %o7 = or i1 %o6, %e7
  %e8 = icmp eq i64 %kind, 22
  %o8 = or i1 %o7, %e8
  %e9 = icmp eq i64 %kind, 23
  %o9 = or i1 %o8, %e9
  %e10 = icmp eq i64 %kind, 29
  %o10 = or i1 %o9, %e10
  %e11 = icmp eq i64 %kind, 30
  %o11 = or i1 %o10, %e11
  %e12 = icmp eq i64 %kind, 31
  %o12 = or i1 %o11, %e12
  %e13 = icmp eq i64 %kind, 37
  %o13 = or i1 %o12, %e13
  %e14 = icmp eq i64 %kind, 41
  %o14 = or i1 %o13, %e14
  %e15 = icmp eq i64 %kind, 43
  %o15 = or i1 %o14, %e15
  %e16 = icmp eq i64 %kind, 45
  %o16 = or i1 %o15, %e16
  %e17 = icmp eq i64 %kind, 57
  %o17 = or i1 %o16, %e17
  %e18 = icmp eq i64 %kind, 70
  %o18 = or i1 %o17, %e18
  %e19 = icmp eq i64 %kind, 81
  %o19 = or i1 %o18, %e19
  %b = zext i1 %o19 to i64
  ret i64 %b
}

define i64 @TokenKind.Illegal() {
entry:
  ret i64 0
}

define i64 @TokenKind.EOF() {
entry:
  ret i64 1
}

define i64 @TokenKind.Newline() {
entry:
  ret i64 2
}

define i64 @TokenKind.Ident() {
entry:
  ret i64 3
}

define i64 @TokenKind.IntLit() {
entry:
  ret i64 4
}

define i64 @TokenKind.FloatLit() {
entry:
  ret i64 5
}

define i64 @TokenKind.StringLit() {
entry:
  ret i64 6
}

define i64 @TokenKind.RawStringLit() {
entry:
  ret i64 7
}

define i64 @TokenKind.MultiLineStringLit() {
entry:
  ret i64 8
}

define i64 @TokenKind.MultiLineRawStringLit() {
entry:
  ret i64 9
}

define i64 @TokenKind.KwFn() {
entry:
  ret i64 10
}

define i64 @TokenKind.KwConst() {
entry:
  ret i64 11
}

define i64 @TokenKind.KwVar() {
entry:
  ret i64 12
}

define i64 @TokenKind.KwStruct() {
entry:
  ret i64 13
}

define i64 @TokenKind.KwEnum() {
entry:
  ret i64 14
}

define i64 @TokenKind.KwPub() {
entry:
  ret i64 15
}

define i64 @TokenKind.KwReturn() {
entry:
  ret i64 16
}

define i64 @TokenKind.KwIf() {
entry:
  ret i64 17
}

define i64 @TokenKind.KwElse() {
entry:
  ret i64 18
}

define i64 @TokenKind.KwMatch() {
entry:
  ret i64 19
}

define i64 @TokenKind.KwFor() {
entry:
  ret i64 20
}

define i64 @TokenKind.KwIn() {
entry:
  ret i64 21
}

define i64 @TokenKind.KwBreak() {
entry:
  ret i64 22
}

define i64 @TokenKind.KwContinue() {
entry:
  ret i64 23
}

define i64 @TokenKind.KwDefer() {
entry:
  ret i64 24
}

define i64 @TokenKind.KwUse() {
entry:
  ret i64 25
}

define i64 @TokenKind.KwAnd() {
entry:
  ret i64 26
}

define i64 @TokenKind.KwOr() {
entry:
  ret i64 27
}

define i64 @TokenKind.KwNot() {
entry:
  ret i64 28
}

define i64 @TokenKind.KwTrue() {
entry:
  ret i64 29
}

define i64 @TokenKind.KwFalse() {
entry:
  ret i64 30
}

define i64 @TokenKind.KwUndefined() {
entry:
  ret i64 31
}

define i64 @TokenKind.KwMut() {
entry:
  ret i64 32
}

define i64 @TokenKind.KwImpl() {
entry:
  ret i64 33
}

define i64 @TokenKind.KwErrdefer() {
entry:
  ret i64 34
}

define i64 @TokenKind.KwTest() {
entry:
  ret i64 35
}

define i64 @TokenKind.KwTrait() {
entry:
  ret i64 36
}

define i64 @TokenKind.KwSelf() {
entry:
  ret i64 37
}

define i64 @TokenKind.KwType() {
entry:
  ret i64 38
}

define i64 @TokenKind.KwWhere() {
entry:
  ret i64 39
}

define i64 @TokenKind.LParen() {
entry:
  ret i64 40
}

define i64 @TokenKind.RParen() {
entry:
  ret i64 41
}

define i64 @TokenKind.LBrace() {
entry:
  ret i64 42
}

define i64 @TokenKind.RBrace() {
entry:
  ret i64 43
}

define i64 @TokenKind.LBracket() {
entry:
  ret i64 44
}

define i64 @TokenKind.RBracket() {
entry:
  ret i64 45
}

define i64 @TokenKind.Comma() {
entry:
  ret i64 46
}

define i64 @TokenKind.Dot() {
entry:
  ret i64 47
}

define i64 @TokenKind.Colon() {
entry:
  ret i64 48
}

define i64 @TokenKind.Semicolon() {
entry:
  ret i64 49
}

define i64 @TokenKind.Arrow() {
entry:
  ret i64 50
}

define i64 @TokenKind.FatArrow() {
entry:
  ret i64 51
}

define i64 @TokenKind.DotDotDot() {
entry:
  ret i64 52
}

define i64 @TokenKind.Assign() {
entry:
  ret i64 53
}

define i64 @TokenKind.Eq() {
entry:
  ret i64 54
}

define i64 @TokenKind.NotEq() {
entry:
  ret i64 55
}

define i64 @TokenKind.Lt() {
entry:
  ret i64 56
}

define i64 @TokenKind.Gt() {
entry:
  ret i64 57
}

define i64 @TokenKind.LtEq() {
entry:
  ret i64 58
}

define i64 @TokenKind.GtEq() {
entry:
  ret i64 59
}

define i64 @TokenKind.Plus() {
entry:
  ret i64 60
}

define i64 @TokenKind.Minus() {
entry:
  ret i64 61
}

define i64 @TokenKind.Star() {
entry:
  ret i64 62
}

define i64 @TokenKind.Slash() {
entry:
  ret i64 63
}

define i64 @TokenKind.Percent() {
entry:
  ret i64 64
}

define i64 @TokenKind.Amp() {
entry:
  ret i64 65
}

define i64 @TokenKind.Pipe() {
entry:
  ret i64 66
}

define i64 @TokenKind.Caret() {
entry:
  ret i64 67
}

define i64 @TokenKind.Tilde() {
entry:
  ret i64 68
}

define i64 @TokenKind.Shl() {
entry:
  ret i64 69
}

define i64 @TokenKind.Shr() {
entry:
  ret i64 70
}

define i64 @TokenKind.PlusEq() {
entry:
  ret i64 71
}

define i64 @TokenKind.MinusEq() {
entry:
  ret i64 72
}

define i64 @TokenKind.StarEq() {
entry:
  ret i64 73
}

define i64 @TokenKind.SlashEq() {
entry:
  ret i64 74
}

define i64 @TokenKind.PercentEq() {
entry:
  ret i64 75
}

define i64 @TokenKind.AmpEq() {
entry:
  ret i64 76
}

define i64 @TokenKind.PipeEq() {
entry:
  ret i64 77
}

define i64 @TokenKind.CaretEq() {
entry:
  ret i64 78
}

define i64 @TokenKind.ShlEq() {
entry:
  ret i64 79
}

define i64 @TokenKind.ShrEq() {
entry:
  ret i64 80
}

define i64 @TokenKind.Question2() {
entry:
  ret i64 81
}

define i64 @TokenKind.DotDot() {
entry:
  ret i64 82
}

define i64 @TokenKind.DotDotEq() {
entry:
  ret i64 83
}

define i64 @TokenKind.PlusPercent() {
entry:
  ret i64 84
}

define i64 @TokenKind.MinusPercent() {
entry:
  ret i64 85
}

define i64 @TokenKind.StarPercent() {
entry:
  ret i64 86
}

define i64 @TokenKind.PlusPipe() {
entry:
  ret i64 87
}

define i64 @TokenKind.MinusPipe() {
entry:
  ret i64 88
}

define i64 @TokenKind.StarPipe() {
entry:
  ret i64 89
}

define i64 @TokenKind.KwWhile() {
entry:
  ret i64 90
}

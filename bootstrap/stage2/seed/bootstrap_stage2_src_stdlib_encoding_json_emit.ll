; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/emit.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/emit.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"0|\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>

declare i64 @println(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_f64_to_string(i64)

declare i64 @json_dq_char()

declare i64 @json_bs_char()

declare i64 @json_escape_string(i64)

declare i64 @json_format_string(i64)

declare i64 @json_format_number(i64)

declare i64 @json_format_bool(i64)

declare i64 @json_format_null()

declare i64 @json_is_whitespace(i64)

declare i64 @json_skip_whitespace(i64, i64)

define internal i64 @json_emit_indent(i64 %0, i64 %1) !dbg !2 {
entry:
  %depth = alloca i64, align 8
  store i64 %0, ptr %depth, align 8
  %size = alloca i64, align 8
  store i64 %1, ptr %size, align 8
  %depth1 = load i64, ptr %depth, align 8, !dbg !10, !tbaa !11
  %size2 = load i64, ptr %size, align 8, !dbg !10, !tbaa !11
  %mul = mul i64 %depth1, %size2, !dbg !10
  %total = alloca i64, align 8, !dbg !10
  store i64 %mul, ptr %total, align 8, !dbg !10
    #dbg_declare(ptr %total, !6, !DIExpression(), !15)
  %result = alloca i64, align 8, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !16, !tbaa !11
    #dbg_declare(ptr %result, !8, !DIExpression(), !17)
  %i = alloca i64, align 8, !dbg !18
  store i64 0, ptr %i, align 8, !dbg !18, !tbaa !11
    #dbg_declare(ptr %i, !9, !DIExpression(), !19)
  br label %while.cond, !dbg !20

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !20, !tbaa !11
  %lt = icmp slt i64 %i3, %mul, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond, label %while.body, label %while.end, !dbg !20

while.body:                                       ; preds = %while.cond
  %result4 = load i64, ptr %result, align 8, !dbg !21, !tbaa !11
  %call = call i64 @__vela_string_concat(i64 %result4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !21
  store i64 %call, ptr %result, align 8, !dbg !21, !tbaa !11
  %i5 = load i64, ptr %i, align 8, !dbg !22, !tbaa !11
  %add = add i64 %i5, 1, !dbg !22
  store i64 %add, ptr %i, align 8, !dbg !22, !tbaa !11
  br label %while.cond, !dbg !22

while.end:                                        ; preds = %while.cond
  %result6 = load i64, ptr %result, align 8, !dbg !23, !tbaa !11
  ret i64 %result6, !dbg !23
}

define i64 @json_emit_pretty(i64 %0, i64 %1) !dbg !24 {
entry:
  %input = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %input, align 8, !dbg !23
  %indent_size = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %indent_size, align 8, !dbg !23
  %input1 = load i64, ptr %input, align 8, !dbg !36, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !36
  %len = alloca i64, align 8, !dbg !36
  store i64 %call, ptr %len, align 8, !dbg !36
    #dbg_declare(ptr %len, !26, !DIExpression(), !37)
  %result = alloca i64, align 8, !dbg !38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !38, !tbaa !11
    #dbg_declare(ptr %result, !27, !DIExpression(), !39)
  %depth = alloca i64, align 8, !dbg !40
  store i64 0, ptr %depth, align 8, !dbg !40, !tbaa !11
    #dbg_declare(ptr %depth, !28, !DIExpression(), !41)
  %i = alloca i64, align 8, !dbg !42
  store i64 0, ptr %i, align 8, !dbg !42, !tbaa !11
    #dbg_declare(ptr %i, !29, !DIExpression(), !43)
  %in_string = alloca i64, align 8, !dbg !44
  store i64 0, ptr %in_string, align 8, !dbg !44, !tbaa !11
    #dbg_declare(ptr %in_string, !30, !DIExpression(), !45)
  %escaped = alloca i64, align 8, !dbg !46
  store i64 0, ptr %escaped, align 8, !dbg !46, !tbaa !11
    #dbg_declare(ptr %escaped, !31, !DIExpression(), !47)
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !48, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond, label %while.body, label %while.end, !dbg !48

while.body:                                       ; preds = %while.cond
  %input3 = load i64, ptr %input, align 8, !dbg !49, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !49, !tbaa !11
  %chr = call i64 @byte_at(i64 %input3, i64 %i4), !dbg !49
  %b = alloca i64, align 8, !dbg !49
  store i64 %chr, ptr %b, align 8, !dbg !49
    #dbg_declare(ptr %b, !32, !DIExpression(), !50)
  %in_string5 = load i64, ptr %in_string, align 8, !dbg !49, !tbaa !11
  %cond6 = trunc i64 %in_string5 to i1, !dbg !49
  br i1 %cond6, label %then, label %else, !dbg !49

while.end:                                        ; preds = %while.cond
  %result229 = load i64, ptr %result, align 8, !dbg !51, !tbaa !11
  ret i64 %result229, !dbg !51

then:                                             ; preds = %while.body
  %escaped7 = load i64, ptr %escaped, align 8, !dbg !49, !tbaa !11
  %cond8 = trunc i64 %escaped7 to i1, !dbg !49
  br i1 %cond8, label %then9, label %else10, !dbg !49

else:                                             ; preds = %while.body
  %eq59 = icmp eq i64 %chr, 34, !dbg !52
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !52
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !52
  br i1 %cond61, label %then62, label %else63, !dbg !52

merge:                                            ; preds = %merge64, %merge11
  %ifval228 = phi i64 [ %ifval58, %merge11 ], [ %ifval227, %merge64 ], !dbg !53
  br label %while.cond, !dbg !53

then9:                                            ; preds = %then
  store i64 0, ptr %escaped, align 8, !dbg !54, !tbaa !11
  %input12 = load i64, ptr %input, align 8, !dbg !55, !tbaa !11
  %i13 = load i64, ptr %i, align 8, !dbg !55, !tbaa !11
  %i14 = load i64, ptr %i, align 8, !dbg !55, !tbaa !11
  %add = add i64 %i14, 1, !dbg !55
  %call15 = call i64 @slice(i64 %input12, i64 %i13, i64 %add), !dbg !55
  %ch = alloca i64, align 8, !dbg !55
  store i64 %call15, ptr %ch, align 8, !dbg !55
    #dbg_declare(ptr %ch, !33, !DIExpression(), !56)
  %result16 = load i64, ptr %result, align 8, !dbg !57, !tbaa !11
  %call17 = call i64 @__vela_string_concat(i64 %result16, i64 %call15), !dbg !57
  store i64 %call17, ptr %result, align 8, !dbg !57, !tbaa !11
  %i18 = load i64, ptr %i, align 8, !dbg !58, !tbaa !11
  %add19 = add i64 %i18, 1, !dbg !58
  store i64 %add19, ptr %i, align 8, !dbg !58, !tbaa !11
  br label %merge11, !dbg !58

else10:                                           ; preds = %then
  %eq = icmp eq i64 %chr, 92, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond20, label %then21, label %else22, !dbg !58

merge11:                                          ; preds = %merge23, %then9
  %ifval58 = phi i64 [ %add19, %then9 ], [ %ifval57, %merge23 ], !dbg !52
  br label %merge, !dbg !52

then21:                                           ; preds = %else10
  store i64 1, ptr %escaped, align 8, !dbg !59, !tbaa !11
  %result24 = load i64, ptr %result, align 8, !dbg !60, !tbaa !11
  %input25 = load i64, ptr %input, align 8, !dbg !60, !tbaa !11
  %i26 = load i64, ptr %i, align 8, !dbg !60, !tbaa !11
  %i27 = load i64, ptr %i, align 8, !dbg !60, !tbaa !11
  %add28 = add i64 %i27, 1, !dbg !60
  %call29 = call i64 @slice(i64 %input25, i64 %i26, i64 %add28), !dbg !60
  %call30 = call i64 @__vela_string_concat(i64 %result24, i64 %call29), !dbg !60
  store i64 %call30, ptr %result, align 8, !dbg !60, !tbaa !11
  %i31 = load i64, ptr %i, align 8, !dbg !61, !tbaa !11
  %add32 = add i64 %i31, 1, !dbg !61
  store i64 %add32, ptr %i, align 8, !dbg !61, !tbaa !11
  br label %merge23, !dbg !61

else22:                                           ; preds = %else10
  %eq33 = icmp eq i64 %chr, 34, !dbg !61
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !61
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !61
  br i1 %cond35, label %then36, label %else37, !dbg !61

merge23:                                          ; preds = %merge38, %then21
  %ifval57 = phi i64 [ %add32, %then21 ], [ %ifval, %merge38 ], !dbg !52
  br label %merge11, !dbg !52

then36:                                           ; preds = %else22
  store i64 0, ptr %in_string, align 8, !dbg !62, !tbaa !11
  %result39 = load i64, ptr %result, align 8, !dbg !63, !tbaa !11
  %input40 = load i64, ptr %input, align 8, !dbg !63, !tbaa !11
  %i41 = load i64, ptr %i, align 8, !dbg !63, !tbaa !11
  %i42 = load i64, ptr %i, align 8, !dbg !63, !tbaa !11
  %add43 = add i64 %i42, 1, !dbg !63
  %call44 = call i64 @slice(i64 %input40, i64 %i41, i64 %add43), !dbg !63
  %call45 = call i64 @__vela_string_concat(i64 %result39, i64 %call44), !dbg !63
  store i64 %call45, ptr %result, align 8, !dbg !63, !tbaa !11
  %i46 = load i64, ptr %i, align 8, !dbg !64, !tbaa !11
  %add47 = add i64 %i46, 1, !dbg !64
  store i64 %add47, ptr %i, align 8, !dbg !64, !tbaa !11
  br label %merge38, !dbg !64

else37:                                           ; preds = %else22
  %result48 = load i64, ptr %result, align 8, !dbg !65, !tbaa !11
  %input49 = load i64, ptr %input, align 8, !dbg !65, !tbaa !11
  %i50 = load i64, ptr %i, align 8, !dbg !65, !tbaa !11
  %i51 = load i64, ptr %i, align 8, !dbg !65, !tbaa !11
  %add52 = add i64 %i51, 1, !dbg !65
  %call53 = call i64 @slice(i64 %input49, i64 %i50, i64 %add52), !dbg !65
  %call54 = call i64 @__vela_string_concat(i64 %result48, i64 %call53), !dbg !65
  store i64 %call54, ptr %result, align 8, !dbg !65, !tbaa !11
  %i55 = load i64, ptr %i, align 8, !dbg !52, !tbaa !11
  %add56 = add i64 %i55, 1, !dbg !52
  store i64 %add56, ptr %i, align 8, !dbg !52, !tbaa !11
  br label %merge38, !dbg !52

merge38:                                          ; preds = %else37, %then36
  %ifval = phi i64 [ %add47, %then36 ], [ %add56, %else37 ], !dbg !52
  br label %merge23, !dbg !52

then62:                                           ; preds = %else
  store i64 1, ptr %in_string, align 8, !dbg !66, !tbaa !11
  %result65 = load i64, ptr %result, align 8, !dbg !67, !tbaa !11
  %input66 = load i64, ptr %input, align 8, !dbg !67, !tbaa !11
  %i67 = load i64, ptr %i, align 8, !dbg !67, !tbaa !11
  %i68 = load i64, ptr %i, align 8, !dbg !67, !tbaa !11
  %add69 = add i64 %i68, 1, !dbg !67
  %call70 = call i64 @slice(i64 %input66, i64 %i67, i64 %add69), !dbg !67
  %call71 = call i64 @__vela_string_concat(i64 %result65, i64 %call70), !dbg !67
  store i64 %call71, ptr %result, align 8, !dbg !67, !tbaa !11
  %i72 = load i64, ptr %i, align 8, !dbg !68, !tbaa !11
  %add73 = add i64 %i72, 1, !dbg !68
  store i64 %add73, ptr %i, align 8, !dbg !68, !tbaa !11
  br label %merge64, !dbg !68

else63:                                           ; preds = %else
  %eq74 = icmp eq i64 %chr, 123, !dbg !68
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !68
  %or.l = trunc i64 %eq.i6475 to i1, !dbg !68
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !68

merge64:                                          ; preds = %merge81, %then62
  %ifval227 = phi i64 [ %add73, %then62 ], [ %ifval226, %merge81 ], !dbg !53
  br label %merge, !dbg !53

or.rhs:                                           ; preds = %else63
  %eq76 = icmp eq i64 %chr, 91, !dbg !68
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !68
  br label %or.merge, !dbg !68

or.merge:                                         ; preds = %or.rhs, %else63
  %or = phi i64 [ 1, %else63 ], [ %eq.i6477, %or.rhs ], !dbg !68
  %cond78 = trunc i64 %or to i1, !dbg !68
  br i1 %cond78, label %then79, label %else80, !dbg !68

then79:                                           ; preds = %or.merge
  %add82 = add i64 %chr, 2, !dbg !69
  %close_char = alloca i64, align 8, !dbg !69
  store i64 %add82, ptr %close_char, align 8, !dbg !69
    #dbg_declare(ptr %close_char, !34, !DIExpression(), !70)
  %input83 = load i64, ptr %input, align 8, !dbg !71, !tbaa !11
  %i84 = load i64, ptr %i, align 8, !dbg !71, !tbaa !11
  %add85 = add i64 %i84, 1, !dbg !71
  %call86 = call i64 @json_skip_whitespace(i64 %input83, i64 %add85), !dbg !71
  %peek = alloca i64, align 8, !dbg !71
  store i64 %call86, ptr %peek, align 8, !dbg !71
    #dbg_declare(ptr %peek, !35, !DIExpression(), !72)
  %lt87 = icmp slt i64 %call86, %call, !dbg !71
  %lt.i6488 = zext i1 %lt87 to i64, !dbg !71
  %cond89 = trunc i64 %lt.i6488 to i1, !dbg !71
  br i1 %cond89, label %then90, label %else91, !dbg !71

else80:                                           ; preds = %or.merge
  %eq152 = icmp eq i64 %chr, 125, !dbg !73
  %eq.i64153 = zext i1 %eq152 to i64, !dbg !73
  %or.l154 = trunc i64 %eq.i64153 to i1, !dbg !73
  br i1 %or.l154, label %or.merge156, label %or.rhs155, !dbg !73

merge81:                                          ; preds = %merge163, %merge92
  %ifval226 = phi i64 [ %ifval151, %merge92 ], [ %ifval225, %merge163 ], !dbg !53
  br label %merge64, !dbg !53

then90:                                           ; preds = %then79
  %input93 = load i64, ptr %input, align 8, !dbg !71, !tbaa !11
  %chr94 = call i64 @byte_at(i64 %input93, i64 %call86), !dbg !71
  %eq95 = icmp eq i64 %chr94, %add82, !dbg !71
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !71
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !71
  br i1 %cond97, label %then98, label %else99, !dbg !71

else91:                                           ; preds = %then79
  %depth133 = load i64, ptr %depth, align 8, !dbg !74, !tbaa !11
  %add134 = add i64 %depth133, 1, !dbg !74
  store i64 %add134, ptr %depth, align 8, !dbg !74, !tbaa !11
  %result135 = load i64, ptr %result, align 8, !dbg !75, !tbaa !11
  %input136 = load i64, ptr %input, align 8, !dbg !75, !tbaa !11
  %i137 = load i64, ptr %i, align 8, !dbg !75, !tbaa !11
  %i138 = load i64, ptr %i, align 8, !dbg !75, !tbaa !11
  %add139 = add i64 %i138, 1, !dbg !75
  %call140 = call i64 @slice(i64 %input136, i64 %i137, i64 %add139), !dbg !75
  %call141 = call i64 @__vela_string_concat(i64 %result135, i64 %call140), !dbg !75
  store i64 %call141, ptr %result, align 8, !dbg !75, !tbaa !11
  %result142 = load i64, ptr %result, align 8, !dbg !76, !tbaa !11
  %call143 = call i64 @__vela_string_concat(i64 %result142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !76
  store i64 %call143, ptr %result, align 8, !dbg !76, !tbaa !11
  %result144 = load i64, ptr %result, align 8, !dbg !77, !tbaa !11
  %depth145 = load i64, ptr %depth, align 8, !dbg !77, !tbaa !11
  %indent_size146 = load i64, ptr %indent_size, align 8, !dbg !77, !tbaa !11
  %call147 = call i64 @json_emit_indent(i64 %depth145, i64 %indent_size146), !dbg !77
  %call148 = call i64 @__vela_string_concat(i64 %result144, i64 %call147), !dbg !77
  store i64 %call148, ptr %result, align 8, !dbg !77, !tbaa !11
  %i149 = load i64, ptr %i, align 8, !dbg !73, !tbaa !11
  %add150 = add i64 %i149, 1, !dbg !73
  store i64 %add150, ptr %i, align 8, !dbg !73, !tbaa !11
  br label %merge92, !dbg !73

merge92:                                          ; preds = %else91, %merge100
  %ifval151 = phi i64 [ %ifval132, %merge100 ], [ %add150, %else91 ], !dbg !73
  br label %merge81, !dbg !73

then98:                                           ; preds = %then90
  %result101 = load i64, ptr %result, align 8, !dbg !78, !tbaa !11
  %input102 = load i64, ptr %input, align 8, !dbg !78, !tbaa !11
  %i103 = load i64, ptr %i, align 8, !dbg !78, !tbaa !11
  %i104 = load i64, ptr %i, align 8, !dbg !78, !tbaa !11
  %add105 = add i64 %i104, 1, !dbg !78
  %call106 = call i64 @slice(i64 %input102, i64 %i103, i64 %add105), !dbg !78
  %call107 = call i64 @__vela_string_concat(i64 %result101, i64 %call106), !dbg !78
  store i64 %call107, ptr %result, align 8, !dbg !78, !tbaa !11
  %result108 = load i64, ptr %result, align 8, !dbg !79, !tbaa !11
  %input109 = load i64, ptr %input, align 8, !dbg !79, !tbaa !11
  %add110 = add i64 %call86, 1, !dbg !79
  %call111 = call i64 @slice(i64 %input109, i64 %call86, i64 %add110), !dbg !79
  %call112 = call i64 @__vela_string_concat(i64 %result108, i64 %call111), !dbg !79
  store i64 %call112, ptr %result, align 8, !dbg !79, !tbaa !11
  %add113 = add i64 %call86, 1, !dbg !80
  store i64 %add113, ptr %i, align 8, !dbg !80, !tbaa !11
  br label %merge100, !dbg !80

else99:                                           ; preds = %then90
  %depth114 = load i64, ptr %depth, align 8, !dbg !81, !tbaa !11
  %add115 = add i64 %depth114, 1, !dbg !81
  store i64 %add115, ptr %depth, align 8, !dbg !81, !tbaa !11
  %result116 = load i64, ptr %result, align 8, !dbg !82, !tbaa !11
  %input117 = load i64, ptr %input, align 8, !dbg !82, !tbaa !11
  %i118 = load i64, ptr %i, align 8, !dbg !82, !tbaa !11
  %i119 = load i64, ptr %i, align 8, !dbg !82, !tbaa !11
  %add120 = add i64 %i119, 1, !dbg !82
  %call121 = call i64 @slice(i64 %input117, i64 %i118, i64 %add120), !dbg !82
  %call122 = call i64 @__vela_string_concat(i64 %result116, i64 %call121), !dbg !82
  store i64 %call122, ptr %result, align 8, !dbg !82, !tbaa !11
  %result123 = load i64, ptr %result, align 8, !dbg !83, !tbaa !11
  %call124 = call i64 @__vela_string_concat(i64 %result123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !83
  store i64 %call124, ptr %result, align 8, !dbg !83, !tbaa !11
  %result125 = load i64, ptr %result, align 8, !dbg !84, !tbaa !11
  %depth126 = load i64, ptr %depth, align 8, !dbg !84, !tbaa !11
  %indent_size127 = load i64, ptr %indent_size, align 8, !dbg !84, !tbaa !11
  %call128 = call i64 @json_emit_indent(i64 %depth126, i64 %indent_size127), !dbg !84
  %call129 = call i64 @__vela_string_concat(i64 %result125, i64 %call128), !dbg !84
  store i64 %call129, ptr %result, align 8, !dbg !84, !tbaa !11
  %i130 = load i64, ptr %i, align 8, !dbg !85, !tbaa !11
  %add131 = add i64 %i130, 1, !dbg !85
  store i64 %add131, ptr %i, align 8, !dbg !85, !tbaa !11
  br label %merge100, !dbg !85

merge100:                                         ; preds = %else99, %then98
  %ifval132 = phi i64 [ %add113, %then98 ], [ %add131, %else99 ], !dbg !85
  br label %merge92, !dbg !85

or.rhs155:                                        ; preds = %else80
  %eq157 = icmp eq i64 %chr, 93, !dbg !73
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !73
  br label %or.merge156, !dbg !73

or.merge156:                                      ; preds = %or.rhs155, %else80
  %or159 = phi i64 [ 1, %else80 ], [ %eq.i64158, %or.rhs155 ], !dbg !73
  %cond160 = trunc i64 %or159 to i1, !dbg !73
  br i1 %cond160, label %then161, label %else162, !dbg !73

then161:                                          ; preds = %or.merge156
  %depth164 = load i64, ptr %depth, align 8, !dbg !86, !tbaa !11
  %sub = sub i64 %depth164, 1, !dbg !86
  store i64 %sub, ptr %depth, align 8, !dbg !86, !tbaa !11
  %result165 = load i64, ptr %result, align 8, !dbg !87, !tbaa !11
  %call166 = call i64 @__vela_string_concat(i64 %result165, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !87
  store i64 %call166, ptr %result, align 8, !dbg !87, !tbaa !11
  %result167 = load i64, ptr %result, align 8, !dbg !88, !tbaa !11
  %depth168 = load i64, ptr %depth, align 8, !dbg !88, !tbaa !11
  %indent_size169 = load i64, ptr %indent_size, align 8, !dbg !88, !tbaa !11
  %call170 = call i64 @json_emit_indent(i64 %depth168, i64 %indent_size169), !dbg !88
  %call171 = call i64 @__vela_string_concat(i64 %result167, i64 %call170), !dbg !88
  store i64 %call171, ptr %result, align 8, !dbg !88, !tbaa !11
  %result172 = load i64, ptr %result, align 8, !dbg !89, !tbaa !11
  %input173 = load i64, ptr %input, align 8, !dbg !89, !tbaa !11
  %i174 = load i64, ptr %i, align 8, !dbg !89, !tbaa !11
  %i175 = load i64, ptr %i, align 8, !dbg !89, !tbaa !11
  %add176 = add i64 %i175, 1, !dbg !89
  %call177 = call i64 @slice(i64 %input173, i64 %i174, i64 %add176), !dbg !89
  %call178 = call i64 @__vela_string_concat(i64 %result172, i64 %call177), !dbg !89
  store i64 %call178, ptr %result, align 8, !dbg !89, !tbaa !11
  %i179 = load i64, ptr %i, align 8, !dbg !90, !tbaa !11
  %add180 = add i64 %i179, 1, !dbg !90
  store i64 %add180, ptr %i, align 8, !dbg !90, !tbaa !11
  br label %merge163, !dbg !90

else162:                                          ; preds = %or.merge156
  %eq181 = icmp eq i64 %chr, 44, !dbg !90
  %eq.i64182 = zext i1 %eq181 to i64, !dbg !90
  %cond183 = trunc i64 %eq.i64182 to i1, !dbg !90
  br i1 %cond183, label %then184, label %else185, !dbg !90

merge163:                                         ; preds = %merge186, %then161
  %ifval225 = phi i64 [ %add180, %then161 ], [ %ifval224, %merge186 ], !dbg !53
  br label %merge81, !dbg !53

then184:                                          ; preds = %else162
  %result187 = load i64, ptr %result, align 8, !dbg !91, !tbaa !11
  %call188 = call i64 @__vela_string_concat(i64 %result187, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !91
  store i64 %call188, ptr %result, align 8, !dbg !91, !tbaa !11
  %result189 = load i64, ptr %result, align 8, !dbg !92, !tbaa !11
  %depth190 = load i64, ptr %depth, align 8, !dbg !92, !tbaa !11
  %indent_size191 = load i64, ptr %indent_size, align 8, !dbg !92, !tbaa !11
  %call192 = call i64 @json_emit_indent(i64 %depth190, i64 %indent_size191), !dbg !92
  %call193 = call i64 @__vela_string_concat(i64 %result189, i64 %call192), !dbg !92
  store i64 %call193, ptr %result, align 8, !dbg !92, !tbaa !11
  %i194 = load i64, ptr %i, align 8, !dbg !93, !tbaa !11
  %add195 = add i64 %i194, 1, !dbg !93
  store i64 %add195, ptr %i, align 8, !dbg !93, !tbaa !11
  br label %merge186, !dbg !93

else185:                                          ; preds = %else162
  %eq196 = icmp eq i64 %chr, 58, !dbg !93
  %eq.i64197 = zext i1 %eq196 to i64, !dbg !93
  %cond198 = trunc i64 %eq.i64197 to i1, !dbg !93
  br i1 %cond198, label %then199, label %else200, !dbg !93

merge186:                                         ; preds = %merge201, %then184
  %ifval224 = phi i64 [ %add195, %then184 ], [ %ifval223, %merge201 ], !dbg !53
  br label %merge163, !dbg !53

then199:                                          ; preds = %else185
  %result202 = load i64, ptr %result, align 8, !dbg !94, !tbaa !11
  %call203 = call i64 @__vela_string_concat(i64 %result202, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !94
  store i64 %call203, ptr %result, align 8, !dbg !94, !tbaa !11
  %i204 = load i64, ptr %i, align 8, !dbg !95, !tbaa !11
  %add205 = add i64 %i204, 1, !dbg !95
  store i64 %add205, ptr %i, align 8, !dbg !95, !tbaa !11
  br label %merge201, !dbg !95

else200:                                          ; preds = %else185
  %call206 = call i64 @json_is_whitespace(i64 %chr), !dbg !95
  %cond207 = trunc i64 %call206 to i1, !dbg !95
  br i1 %cond207, label %then208, label %else209, !dbg !95

merge201:                                         ; preds = %merge210, %then199
  %ifval223 = phi i64 [ %add205, %then199 ], [ %ifval222, %merge210 ], !dbg !53
  br label %merge186, !dbg !53

then208:                                          ; preds = %else200
  %i211 = load i64, ptr %i, align 8, !dbg !96, !tbaa !11
  %add212 = add i64 %i211, 1, !dbg !96
  store i64 %add212, ptr %i, align 8, !dbg !96, !tbaa !11
  br label %merge210, !dbg !96

else209:                                          ; preds = %else200
  %result213 = load i64, ptr %result, align 8, !dbg !97, !tbaa !11
  %input214 = load i64, ptr %input, align 8, !dbg !97, !tbaa !11
  %i215 = load i64, ptr %i, align 8, !dbg !97, !tbaa !11
  %i216 = load i64, ptr %i, align 8, !dbg !97, !tbaa !11
  %add217 = add i64 %i216, 1, !dbg !97
  %call218 = call i64 @slice(i64 %input214, i64 %i215, i64 %add217), !dbg !97
  %call219 = call i64 @__vela_string_concat(i64 %result213, i64 %call218), !dbg !97
  store i64 %call219, ptr %result, align 8, !dbg !97, !tbaa !11
  %i220 = load i64, ptr %i, align 8, !dbg !53, !tbaa !11
  %add221 = add i64 %i220, 1, !dbg !53
  store i64 %add221, ptr %i, align 8, !dbg !53, !tbaa !11
  br label %merge210, !dbg !53

merge210:                                         ; preds = %else209, %then208
  %ifval222 = phi i64 [ %add212, %then208 ], [ %add221, %else209 ], !dbg !53
  br label %merge201, !dbg !53
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @json_emit_compact(i64 %0) !dbg !98 {
entry:
  %input = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %input, align 8, !dbg !51
  %input1 = load i64, ptr %input, align 8, !dbg !106, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !106
  %len = alloca i64, align 8, !dbg !106
  store i64 %call, ptr %len, align 8, !dbg !106
    #dbg_declare(ptr %len, !100, !DIExpression(), !107)
  %result = alloca i64, align 8, !dbg !108
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !108, !tbaa !11
    #dbg_declare(ptr %result, !101, !DIExpression(), !109)
  %i = alloca i64, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !110, !tbaa !11
    #dbg_declare(ptr %i, !102, !DIExpression(), !111)
  %in_string = alloca i64, align 8, !dbg !112
  store i64 0, ptr %in_string, align 8, !dbg !112, !tbaa !11
    #dbg_declare(ptr %in_string, !103, !DIExpression(), !113)
  %escaped = alloca i64, align 8, !dbg !114
  store i64 0, ptr %escaped, align 8, !dbg !114, !tbaa !11
    #dbg_declare(ptr %escaped, !104, !DIExpression(), !115)
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !116, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %input3 = load i64, ptr %input, align 8, !dbg !117, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !117, !tbaa !11
  %chr = call i64 @byte_at(i64 %input3, i64 %i4), !dbg !117
  %b = alloca i64, align 8, !dbg !117
  store i64 %chr, ptr %b, align 8, !dbg !117
    #dbg_declare(ptr %b, !105, !DIExpression(), !118)
  %in_string5 = load i64, ptr %in_string, align 8, !dbg !117, !tbaa !11
  %cond6 = trunc i64 %in_string5 to i1, !dbg !117
  br i1 %cond6, label %then, label %else, !dbg !117

while.end:                                        ; preds = %while.cond
  %result93 = load i64, ptr %result, align 8, !dbg !119, !tbaa !11
  ret i64 %result93, !dbg !119

then:                                             ; preds = %while.body
  %escaped7 = load i64, ptr %escaped, align 8, !dbg !117, !tbaa !11
  %cond8 = trunc i64 %escaped7 to i1, !dbg !117
  br i1 %cond8, label %then9, label %else10, !dbg !117

else:                                             ; preds = %while.body
  %eq59 = icmp eq i64 %chr, 34, !dbg !120
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !120
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !120
  br i1 %cond61, label %then62, label %else63, !dbg !120

merge:                                            ; preds = %merge64, %merge11
  %ifval92 = phi i64 [ %ifval58, %merge11 ], [ %ifval91, %merge64 ], !dbg !121
  br label %while.cond, !dbg !121

then9:                                            ; preds = %then
  store i64 0, ptr %escaped, align 8, !dbg !122, !tbaa !11
  %result12 = load i64, ptr %result, align 8, !dbg !123, !tbaa !11
  %input13 = load i64, ptr %input, align 8, !dbg !123, !tbaa !11
  %i14 = load i64, ptr %i, align 8, !dbg !123, !tbaa !11
  %i15 = load i64, ptr %i, align 8, !dbg !123, !tbaa !11
  %add = add i64 %i15, 1, !dbg !123
  %call16 = call i64 @slice(i64 %input13, i64 %i14, i64 %add), !dbg !123
  %call17 = call i64 @__vela_string_concat(i64 %result12, i64 %call16), !dbg !123
  store i64 %call17, ptr %result, align 8, !dbg !123, !tbaa !11
  %i18 = load i64, ptr %i, align 8, !dbg !124, !tbaa !11
  %add19 = add i64 %i18, 1, !dbg !124
  store i64 %add19, ptr %i, align 8, !dbg !124, !tbaa !11
  br label %merge11, !dbg !124

else10:                                           ; preds = %then
  %eq = icmp eq i64 %chr, 92, !dbg !124
  %eq.i64 = zext i1 %eq to i64, !dbg !124
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !124
  br i1 %cond20, label %then21, label %else22, !dbg !124

merge11:                                          ; preds = %merge23, %then9
  %ifval58 = phi i64 [ %add19, %then9 ], [ %ifval57, %merge23 ], !dbg !120
  br label %merge, !dbg !120

then21:                                           ; preds = %else10
  store i64 1, ptr %escaped, align 8, !dbg !125, !tbaa !11
  %result24 = load i64, ptr %result, align 8, !dbg !126, !tbaa !11
  %input25 = load i64, ptr %input, align 8, !dbg !126, !tbaa !11
  %i26 = load i64, ptr %i, align 8, !dbg !126, !tbaa !11
  %i27 = load i64, ptr %i, align 8, !dbg !126, !tbaa !11
  %add28 = add i64 %i27, 1, !dbg !126
  %call29 = call i64 @slice(i64 %input25, i64 %i26, i64 %add28), !dbg !126
  %call30 = call i64 @__vela_string_concat(i64 %result24, i64 %call29), !dbg !126
  store i64 %call30, ptr %result, align 8, !dbg !126, !tbaa !11
  %i31 = load i64, ptr %i, align 8, !dbg !127, !tbaa !11
  %add32 = add i64 %i31, 1, !dbg !127
  store i64 %add32, ptr %i, align 8, !dbg !127, !tbaa !11
  br label %merge23, !dbg !127

else22:                                           ; preds = %else10
  %eq33 = icmp eq i64 %chr, 34, !dbg !127
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !127
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !127
  br i1 %cond35, label %then36, label %else37, !dbg !127

merge23:                                          ; preds = %merge38, %then21
  %ifval57 = phi i64 [ %add32, %then21 ], [ %ifval, %merge38 ], !dbg !120
  br label %merge11, !dbg !120

then36:                                           ; preds = %else22
  store i64 0, ptr %in_string, align 8, !dbg !128, !tbaa !11
  %result39 = load i64, ptr %result, align 8, !dbg !129, !tbaa !11
  %input40 = load i64, ptr %input, align 8, !dbg !129, !tbaa !11
  %i41 = load i64, ptr %i, align 8, !dbg !129, !tbaa !11
  %i42 = load i64, ptr %i, align 8, !dbg !129, !tbaa !11
  %add43 = add i64 %i42, 1, !dbg !129
  %call44 = call i64 @slice(i64 %input40, i64 %i41, i64 %add43), !dbg !129
  %call45 = call i64 @__vela_string_concat(i64 %result39, i64 %call44), !dbg !129
  store i64 %call45, ptr %result, align 8, !dbg !129, !tbaa !11
  %i46 = load i64, ptr %i, align 8, !dbg !130, !tbaa !11
  %add47 = add i64 %i46, 1, !dbg !130
  store i64 %add47, ptr %i, align 8, !dbg !130, !tbaa !11
  br label %merge38, !dbg !130

else37:                                           ; preds = %else22
  %result48 = load i64, ptr %result, align 8, !dbg !131, !tbaa !11
  %input49 = load i64, ptr %input, align 8, !dbg !131, !tbaa !11
  %i50 = load i64, ptr %i, align 8, !dbg !131, !tbaa !11
  %i51 = load i64, ptr %i, align 8, !dbg !131, !tbaa !11
  %add52 = add i64 %i51, 1, !dbg !131
  %call53 = call i64 @slice(i64 %input49, i64 %i50, i64 %add52), !dbg !131
  %call54 = call i64 @__vela_string_concat(i64 %result48, i64 %call53), !dbg !131
  store i64 %call54, ptr %result, align 8, !dbg !131, !tbaa !11
  %i55 = load i64, ptr %i, align 8, !dbg !120, !tbaa !11
  %add56 = add i64 %i55, 1, !dbg !120
  store i64 %add56, ptr %i, align 8, !dbg !120, !tbaa !11
  br label %merge38, !dbg !120

merge38:                                          ; preds = %else37, %then36
  %ifval = phi i64 [ %add47, %then36 ], [ %add56, %else37 ], !dbg !120
  br label %merge23, !dbg !120

then62:                                           ; preds = %else
  store i64 1, ptr %in_string, align 8, !dbg !132, !tbaa !11
  %result65 = load i64, ptr %result, align 8, !dbg !133, !tbaa !11
  %input66 = load i64, ptr %input, align 8, !dbg !133, !tbaa !11
  %i67 = load i64, ptr %i, align 8, !dbg !133, !tbaa !11
  %i68 = load i64, ptr %i, align 8, !dbg !133, !tbaa !11
  %add69 = add i64 %i68, 1, !dbg !133
  %call70 = call i64 @slice(i64 %input66, i64 %i67, i64 %add69), !dbg !133
  %call71 = call i64 @__vela_string_concat(i64 %result65, i64 %call70), !dbg !133
  store i64 %call71, ptr %result, align 8, !dbg !133, !tbaa !11
  %i72 = load i64, ptr %i, align 8, !dbg !134, !tbaa !11
  %add73 = add i64 %i72, 1, !dbg !134
  store i64 %add73, ptr %i, align 8, !dbg !134, !tbaa !11
  br label %merge64, !dbg !134

else63:                                           ; preds = %else
  %call74 = call i64 @json_is_whitespace(i64 %chr), !dbg !134
  %cond75 = trunc i64 %call74 to i1, !dbg !134
  br i1 %cond75, label %then76, label %else77, !dbg !134

merge64:                                          ; preds = %merge78, %then62
  %ifval91 = phi i64 [ %add73, %then62 ], [ %ifval90, %merge78 ], !dbg !121
  br label %merge, !dbg !121

then76:                                           ; preds = %else63
  %i79 = load i64, ptr %i, align 8, !dbg !135, !tbaa !11
  %add80 = add i64 %i79, 1, !dbg !135
  store i64 %add80, ptr %i, align 8, !dbg !135, !tbaa !11
  br label %merge78, !dbg !135

else77:                                           ; preds = %else63
  %result81 = load i64, ptr %result, align 8, !dbg !136, !tbaa !11
  %input82 = load i64, ptr %input, align 8, !dbg !136, !tbaa !11
  %i83 = load i64, ptr %i, align 8, !dbg !136, !tbaa !11
  %i84 = load i64, ptr %i, align 8, !dbg !136, !tbaa !11
  %add85 = add i64 %i84, 1, !dbg !136
  %call86 = call i64 @slice(i64 %input82, i64 %i83, i64 %add85), !dbg !136
  %call87 = call i64 @__vela_string_concat(i64 %result81, i64 %call86), !dbg !136
  store i64 %call87, ptr %result, align 8, !dbg !136, !tbaa !11
  %i88 = load i64, ptr %i, align 8, !dbg !121, !tbaa !11
  %add89 = add i64 %i88, 1, !dbg !121
  store i64 %add89, ptr %i, align 8, !dbg !121, !tbaa !11
  br label %merge78, !dbg !121

merge78:                                          ; preds = %else77, %then76
  %ifval90 = phi i64 [ %add80, %then76 ], [ %add89, %else77 ], !dbg !121
  br label %merge64, !dbg !121
}

define internal i64 @json_build_prefix(i64 %0) !dbg !137 {
entry:
  %state = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %state, align 8, !dbg !119
  %state1 = load i64, ptr %state, align 8, !dbg !141, !tbaa !11
  %call = call i64 @len(i64 %state1), !dbg !141
  %len = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %len, align 8, !dbg !141
    #dbg_declare(ptr %len, !139, !DIExpression(), !142)
  %i = alloca i64, align 8, !dbg !143
  store i64 0, ptr %i, align 8, !dbg !143, !tbaa !11
    #dbg_declare(ptr %i, !140, !DIExpression(), !144)
  br label %while.cond, !dbg !145

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !145, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !145
  %lt.i64 = zext i1 %lt to i64, !dbg !145
  %cond = trunc i64 %lt.i64 to i1, !dbg !145
  br i1 %cond, label %while.body, label %while.end, !dbg !145

while.body:                                       ; preds = %while.cond
  %state3 = load i64, ptr %state, align 8, !dbg !145, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !145, !tbaa !11
  %chr = call i64 @byte_at(i64 %state3, i64 %i4), !dbg !145
  %eq = icmp eq i64 %chr, 124, !dbg !145
  %eq.i64 = zext i1 %eq to i64, !dbg !145
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !145
  br i1 %cond5, label %then, label %else, !dbg !145

while.end:                                        ; preds = %while.cond
  %state10 = load i64, ptr %state, align 8, !dbg !146, !tbaa !11
  ret i64 %state10, !dbg !146

then:                                             ; preds = %while.body
  %state6 = load i64, ptr %state, align 8, !dbg !147, !tbaa !11
  %i7 = load i64, ptr %i, align 8, !dbg !147, !tbaa !11
  %call8 = call i64 @slice(i64 %state6, i64 0, i64 %i7), !dbg !147
  ret i64 %call8, !dbg !147

else:                                             ; preds = %while.body
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !148, !tbaa !11
  %add = add i64 %i9, 1, !dbg !148
  store i64 %add, ptr %i, align 8, !dbg !148, !tbaa !11
  br label %while.cond, !dbg !148
}

define internal i64 @json_build_output(i64 %0) !dbg !149 {
entry:
  %state = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %state, align 8, !dbg !146
  %state1 = load i64, ptr %state, align 8, !dbg !153, !tbaa !11
  %call = call i64 @len(i64 %state1), !dbg !153
  %len = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %len, align 8, !dbg !153
    #dbg_declare(ptr %len, !151, !DIExpression(), !154)
  %i = alloca i64, align 8, !dbg !155
  store i64 0, ptr %i, align 8, !dbg !155, !tbaa !11
    #dbg_declare(ptr %i, !152, !DIExpression(), !156)
  br label %while.cond, !dbg !157

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !157, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond, label %while.body, label %while.end, !dbg !157

while.body:                                       ; preds = %while.cond
  %state3 = load i64, ptr %state, align 8, !dbg !157, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !157, !tbaa !11
  %chr = call i64 @byte_at(i64 %state3, i64 %i4), !dbg !157
  %eq = icmp eq i64 %chr, 124, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond5, label %then, label %else, !dbg !157

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !158

then:                                             ; preds = %while.body
  %state6 = load i64, ptr %state, align 8, !dbg !159, !tbaa !11
  %i7 = load i64, ptr %i, align 8, !dbg !159, !tbaa !11
  %add = add i64 %i7, 1, !dbg !159
  %call8 = call i64 @slice(i64 %state6, i64 %add, i64 %call), !dbg !159
  ret i64 %call8, !dbg !159

else:                                             ; preds = %while.body
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !160, !tbaa !11
  %add10 = add i64 %i9, 1, !dbg !160
  store i64 %add10, ptr %i, align 8, !dbg !160, !tbaa !11
  br label %while.cond, !dbg !160
}

define internal i64 @json_build_make(i64 %0, i64 %1) !dbg !161 {
entry:
  %prefix = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %prefix, align 8, !dbg !158
  %output = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %output, align 8, !dbg !158
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !162, !tbaa !11
  %call = call i64 @__vela_string_concat(i64 %prefix1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !162
  %output2 = load i64, ptr %output, align 8, !dbg !162, !tbaa !11
  %call3 = call i64 @__vela_string_concat(i64 %call, i64 %output2), !dbg !162
  ret i64 %call3, !dbg !162
}

define internal i64 @json_build_comma_flag(i64 %0) !dbg !163 {
entry:
  %prefix = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %prefix, align 8, !dbg !162
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !166, !tbaa !11
  %call = call i64 @len(i64 %prefix1), !dbg !166
  %plen = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %plen, align 8, !dbg !166
    #dbg_declare(ptr %plen, !165, !DIExpression(), !167)
  %eq = icmp eq i64 %call, 0, !dbg !166
  %eq.i64 = zext i1 %eq to i64, !dbg !166
  %cond = trunc i64 %eq.i64 to i1, !dbg !166
  br i1 %cond, label %then, label %else, !dbg !166

then:                                             ; preds = %entry
  ret i64 0, !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !169, !tbaa !11
  %sub = sub i64 %call, 1, !dbg !169
  %chr = call i64 @byte_at(i64 %prefix2, i64 %sub), !dbg !169
  %sub3 = sub i64 %chr, 48, !dbg !169
  ret i64 %sub3, !dbg !169
}

define internal i64 @json_build_set_flag(i64 %0, i64 %1) !dbg !170 {
entry:
  %prefix = alloca i64, align 8, !dbg !169
  store i64 %0, ptr %prefix, align 8, !dbg !169
  %flag = alloca i64, align 8, !dbg !169
  store i64 %1, ptr %flag, align 8, !dbg !169
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !174, !tbaa !11
  %call = call i64 @len(i64 %prefix1), !dbg !174
  %plen = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %plen, align 8, !dbg !174
    #dbg_declare(ptr %plen, !172, !DIExpression(), !175)
  %eq = icmp eq i64 %call, 0, !dbg !174
  %eq.i64 = zext i1 %eq to i64, !dbg !174
  %cond = trunc i64 %eq.i64 to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !176

merge:                                            ; preds = %else
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !177, !tbaa !11
  %sub = sub i64 %call, 1, !dbg !177
  %call3 = call i64 @slice(i64 %prefix2, i64 0, i64 %sub), !dbg !177
  %base = alloca i64, align 8, !dbg !177
  store i64 %call3, ptr %base, align 8, !dbg !177
    #dbg_declare(ptr %base, !173, !DIExpression(), !178)
  %flag4 = load i64, ptr %flag, align 8, !dbg !177, !tbaa !11
  %eq5 = icmp eq i64 %flag4, 1, !dbg !177
  %eq.i646 = zext i1 %eq5 to i64, !dbg !177
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !177
  br i1 %cond7, label %then8, label %else9, !dbg !177

then8:                                            ; preds = %merge
  %call11 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !179
  ret i64 %call11, !dbg !179

else9:                                            ; preds = %merge
  br label %merge10, !dbg !179

merge10:                                          ; preds = %else9
  %call12 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !180
  ret i64 %call12, !dbg !180
}

define i64 @json_build_new() !dbg !181 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !182
}

define i64 @json_build_object_open(i64 %0) !dbg !183 {
entry:
  %state = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %state, align 8, !dbg !182
  %state1 = load i64, ptr %state, align 8, !dbg !190, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !190
  %prefix = alloca i64, align 8, !dbg !190
  store i64 %call, ptr %prefix, align 8, !dbg !190
    #dbg_declare(ptr %prefix, !185, !DIExpression(), !191)
  %state2 = load i64, ptr %state, align 8, !dbg !192, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !192
  %output = alloca i64, align 8, !dbg !192
  store i64 %call3, ptr %output, align 8, !dbg !192
    #dbg_declare(ptr %output, !186, !DIExpression(), !193)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !194
  %flag = alloca i64, align 8, !dbg !194
  store i64 %call4, ptr %flag, align 8, !dbg !194
    #dbg_declare(ptr %flag, !187, !DIExpression(), !195)
  %out = alloca i64, align 8, !dbg !196
  store i64 %call3, ptr %out, align 8, !dbg !196, !tbaa !11
    #dbg_declare(ptr %out, !188, !DIExpression(), !197)
  %eq = icmp eq i64 %call4, 1, !dbg !196
  %eq.i64 = zext i1 %eq to i64, !dbg !196
  %cond = trunc i64 %eq.i64 to i1, !dbg !196
  br i1 %cond, label %then, label %else, !dbg !196

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !198, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !198
  store i64 %call6, ptr %out, align 8, !dbg !198, !tbaa !11
  br label %merge, !dbg !198

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !198
  %out7 = load i64, ptr %out, align 8, !dbg !199, !tbaa !11
  %call8 = call i64 @__vela_string_concat(i64 %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !199
  store i64 %call8, ptr %out, align 8, !dbg !199, !tbaa !11
  %call9 = call i64 @json_build_set_flag(i64 %call, i64 1), !dbg !200
  %call10 = call i64 @__vela_string_concat(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !200
  %new_prefix = alloca i64, align 8, !dbg !200
  store i64 %call10, ptr %new_prefix, align 8, !dbg !200
    #dbg_declare(ptr %new_prefix, !189, !DIExpression(), !201)
  %out11 = load i64, ptr %out, align 8, !dbg !202, !tbaa !11
  %call12 = call i64 @json_build_make(i64 %call10, i64 %out11), !dbg !202
  ret i64 %call12, !dbg !202
}

define i64 @json_build_object_close(i64 %0) !dbg !203 {
entry:
  %state = alloca i64, align 8, !dbg !202
  store i64 %0, ptr %state, align 8, !dbg !202
  %state1 = load i64, ptr %state, align 8, !dbg !210, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !210
  %prefix = alloca i64, align 8, !dbg !210
  store i64 %call, ptr %prefix, align 8, !dbg !210
    #dbg_declare(ptr %prefix, !205, !DIExpression(), !211)
  %state2 = load i64, ptr %state, align 8, !dbg !212, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !212
  %output = alloca i64, align 8, !dbg !212
  store i64 %call3, ptr %output, align 8, !dbg !212
    #dbg_declare(ptr %output, !206, !DIExpression(), !213)
  %call4 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !214
  %out = alloca i64, align 8, !dbg !214
  store i64 %call4, ptr %out, align 8, !dbg !214
    #dbg_declare(ptr %out, !207, !DIExpression(), !215)
  %call5 = call i64 @len(i64 %call), !dbg !216
  %plen = alloca i64, align 8, !dbg !216
  store i64 %call5, ptr %plen, align 8, !dbg !216
    #dbg_declare(ptr %plen, !208, !DIExpression(), !217)
  %sub = sub i64 %call5, 1, !dbg !218
  %call6 = call i64 @slice(i64 %call, i64 0, i64 %sub), !dbg !218
  %new_prefix = alloca i64, align 8, !dbg !218
  store i64 %call6, ptr %new_prefix, align 8, !dbg !218
    #dbg_declare(ptr %new_prefix, !209, !DIExpression(), !219)
  %call7 = call i64 @json_build_make(i64 %call6, i64 %call4), !dbg !220
  ret i64 %call7, !dbg !220
}

define i64 @json_build_array_open(i64 %0) !dbg !221 {
entry:
  %state = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %state, align 8, !dbg !220
  %state1 = load i64, ptr %state, align 8, !dbg !228, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !228
  %prefix = alloca i64, align 8, !dbg !228
  store i64 %call, ptr %prefix, align 8, !dbg !228
    #dbg_declare(ptr %prefix, !223, !DIExpression(), !229)
  %state2 = load i64, ptr %state, align 8, !dbg !230, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !230
  %output = alloca i64, align 8, !dbg !230
  store i64 %call3, ptr %output, align 8, !dbg !230
    #dbg_declare(ptr %output, !224, !DIExpression(), !231)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !232
  %flag = alloca i64, align 8, !dbg !232
  store i64 %call4, ptr %flag, align 8, !dbg !232
    #dbg_declare(ptr %flag, !225, !DIExpression(), !233)
  %out = alloca i64, align 8, !dbg !234
  store i64 %call3, ptr %out, align 8, !dbg !234, !tbaa !11
    #dbg_declare(ptr %out, !226, !DIExpression(), !235)
  %eq = icmp eq i64 %call4, 1, !dbg !234
  %eq.i64 = zext i1 %eq to i64, !dbg !234
  %cond = trunc i64 %eq.i64 to i1, !dbg !234
  br i1 %cond, label %then, label %else, !dbg !234

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !236, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !236
  store i64 %call6, ptr %out, align 8, !dbg !236, !tbaa !11
  br label %merge, !dbg !236

else:                                             ; preds = %entry
  br label %merge, !dbg !236

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !236
  %out7 = load i64, ptr %out, align 8, !dbg !237, !tbaa !11
  %call8 = call i64 @__vela_string_concat(i64 %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !237
  store i64 %call8, ptr %out, align 8, !dbg !237, !tbaa !11
  %call9 = call i64 @json_build_set_flag(i64 %call, i64 1), !dbg !238
  %call10 = call i64 @__vela_string_concat(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !238
  %new_prefix = alloca i64, align 8, !dbg !238
  store i64 %call10, ptr %new_prefix, align 8, !dbg !238
    #dbg_declare(ptr %new_prefix, !227, !DIExpression(), !239)
  %out11 = load i64, ptr %out, align 8, !dbg !240, !tbaa !11
  %call12 = call i64 @json_build_make(i64 %call10, i64 %out11), !dbg !240
  ret i64 %call12, !dbg !240
}

define i64 @json_build_array_close(i64 %0) !dbg !241 {
entry:
  %state = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %state, align 8, !dbg !240
  %state1 = load i64, ptr %state, align 8, !dbg !248, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !248
  %prefix = alloca i64, align 8, !dbg !248
  store i64 %call, ptr %prefix, align 8, !dbg !248
    #dbg_declare(ptr %prefix, !243, !DIExpression(), !249)
  %state2 = load i64, ptr %state, align 8, !dbg !250, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !250
  %output = alloca i64, align 8, !dbg !250
  store i64 %call3, ptr %output, align 8, !dbg !250
    #dbg_declare(ptr %output, !244, !DIExpression(), !251)
  %call4 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !252
  %out = alloca i64, align 8, !dbg !252
  store i64 %call4, ptr %out, align 8, !dbg !252
    #dbg_declare(ptr %out, !245, !DIExpression(), !253)
  %call5 = call i64 @len(i64 %call), !dbg !254
  %plen = alloca i64, align 8, !dbg !254
  store i64 %call5, ptr %plen, align 8, !dbg !254
    #dbg_declare(ptr %plen, !246, !DIExpression(), !255)
  %sub = sub i64 %call5, 1, !dbg !256
  %call6 = call i64 @slice(i64 %call, i64 0, i64 %sub), !dbg !256
  %new_prefix = alloca i64, align 8, !dbg !256
  store i64 %call6, ptr %new_prefix, align 8, !dbg !256
    #dbg_declare(ptr %new_prefix, !247, !DIExpression(), !257)
  %call7 = call i64 @json_build_make(i64 %call6, i64 %call4), !dbg !258
  ret i64 %call7, !dbg !258
}

define i64 @json_build_key(i64 %0, i64 %1) !dbg !259 {
entry:
  %state = alloca i64, align 8, !dbg !258
  store i64 %0, ptr %state, align 8, !dbg !258
  %key = alloca i64, align 8, !dbg !258
  store i64 %1, ptr %key, align 8, !dbg !258
  %state1 = load i64, ptr %state, align 8, !dbg !267, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !267
  %prefix = alloca i64, align 8, !dbg !267
  store i64 %call, ptr %prefix, align 8, !dbg !267
    #dbg_declare(ptr %prefix, !261, !DIExpression(), !268)
  %state2 = load i64, ptr %state, align 8, !dbg !269, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !269
  %output = alloca i64, align 8, !dbg !269
  store i64 %call3, ptr %output, align 8, !dbg !269
    #dbg_declare(ptr %output, !262, !DIExpression(), !270)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !271
  %flag = alloca i64, align 8, !dbg !271
  store i64 %call4, ptr %flag, align 8, !dbg !271
    #dbg_declare(ptr %flag, !263, !DIExpression(), !272)
  %out = alloca i64, align 8, !dbg !273
  store i64 %call3, ptr %out, align 8, !dbg !273, !tbaa !11
    #dbg_declare(ptr %out, !264, !DIExpression(), !274)
  %eq = icmp eq i64 %call4, 1, !dbg !273
  %eq.i64 = zext i1 %eq to i64, !dbg !273
  %cond = trunc i64 %eq.i64 to i1, !dbg !273
  br i1 %cond, label %then, label %else, !dbg !273

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !275, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !275
  store i64 %call6, ptr %out, align 8, !dbg !275, !tbaa !11
  br label %merge, !dbg !275

else:                                             ; preds = %entry
  br label %merge, !dbg !275

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !275
  %key7 = load i64, ptr %key, align 8, !dbg !276, !tbaa !11
  %call8 = call i64 @json_format_string(i64 %key7), !dbg !276
  %formatted_key = alloca i64, align 8, !dbg !276
  store i64 %call8, ptr %formatted_key, align 8, !dbg !276
    #dbg_declare(ptr %formatted_key, !265, !DIExpression(), !277)
  %out9 = load i64, ptr %out, align 8, !dbg !278, !tbaa !11
  %call10 = call i64 @__vela_string_concat(i64 %out9, i64 %call8), !dbg !278
  store i64 %call10, ptr %out, align 8, !dbg !278, !tbaa !11
  %out11 = load i64, ptr %out, align 8, !dbg !279, !tbaa !11
  %call12 = call i64 @__vela_string_concat(i64 %out11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !279
  store i64 %call12, ptr %out, align 8, !dbg !279, !tbaa !11
  %call13 = call i64 @json_build_set_flag(i64 %call, i64 0), !dbg !280
  %new_prefix = alloca i64, align 8, !dbg !280
  store i64 %call13, ptr %new_prefix, align 8, !dbg !280
    #dbg_declare(ptr %new_prefix, !266, !DIExpression(), !281)
  %out14 = load i64, ptr %out, align 8, !dbg !282, !tbaa !11
  %call15 = call i64 @json_build_make(i64 %call13, i64 %out14), !dbg !282
  ret i64 %call15, !dbg !282
}

define i64 @json_build_string(i64 %0, i64 %1) !dbg !283 {
entry:
  %state = alloca i64, align 8, !dbg !282
  store i64 %0, ptr %state, align 8, !dbg !282
  %val = alloca i64, align 8, !dbg !282
  store i64 %1, ptr %val, align 8, !dbg !282
  %state1 = load i64, ptr %state, align 8, !dbg !291, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !291
  %prefix = alloca i64, align 8, !dbg !291
  store i64 %call, ptr %prefix, align 8, !dbg !291
    #dbg_declare(ptr %prefix, !285, !DIExpression(), !292)
  %state2 = load i64, ptr %state, align 8, !dbg !293, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !293
  %output = alloca i64, align 8, !dbg !293
  store i64 %call3, ptr %output, align 8, !dbg !293
    #dbg_declare(ptr %output, !286, !DIExpression(), !294)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !295
  %flag = alloca i64, align 8, !dbg !295
  store i64 %call4, ptr %flag, align 8, !dbg !295
    #dbg_declare(ptr %flag, !287, !DIExpression(), !296)
  %out = alloca i64, align 8, !dbg !297
  store i64 %call3, ptr %out, align 8, !dbg !297, !tbaa !11
    #dbg_declare(ptr %out, !288, !DIExpression(), !298)
  %eq = icmp eq i64 %call4, 1, !dbg !297
  %eq.i64 = zext i1 %eq to i64, !dbg !297
  %cond = trunc i64 %eq.i64 to i1, !dbg !297
  br i1 %cond, label %then, label %else, !dbg !297

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !299, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !299
  store i64 %call6, ptr %out, align 8, !dbg !299, !tbaa !11
  br label %merge, !dbg !299

else:                                             ; preds = %entry
  br label %merge, !dbg !299

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !299
  %val7 = load i64, ptr %val, align 8, !dbg !300, !tbaa !11
  %call8 = call i64 @json_format_string(i64 %val7), !dbg !300
  %formatted = alloca i64, align 8, !dbg !300
  store i64 %call8, ptr %formatted, align 8, !dbg !300
    #dbg_declare(ptr %formatted, !289, !DIExpression(), !301)
  %out9 = load i64, ptr %out, align 8, !dbg !302, !tbaa !11
  %call10 = call i64 @__vela_string_concat(i64 %out9, i64 %call8), !dbg !302
  store i64 %call10, ptr %out, align 8, !dbg !302, !tbaa !11
  %call11 = call i64 @json_build_set_flag(i64 %call, i64 1), !dbg !303
  %new_prefix = alloca i64, align 8, !dbg !303
  store i64 %call11, ptr %new_prefix, align 8, !dbg !303
    #dbg_declare(ptr %new_prefix, !290, !DIExpression(), !304)
  %out12 = load i64, ptr %out, align 8, !dbg !305, !tbaa !11
  %call13 = call i64 @json_build_make(i64 %call11, i64 %out12), !dbg !305
  ret i64 %call13, !dbg !305
}

define i64 @json_build_number(i64 %0, i64 %1) !dbg !306 {
entry:
  %state = alloca i64, align 8, !dbg !305
  store i64 %0, ptr %state, align 8, !dbg !305
  %val = alloca i64, align 8, !dbg !305
  store i64 %1, ptr %val, align 8, !dbg !305
  %state1 = load i64, ptr %state, align 8, !dbg !314, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !314
  %prefix = alloca i64, align 8, !dbg !314
  store i64 %call, ptr %prefix, align 8, !dbg !314
    #dbg_declare(ptr %prefix, !308, !DIExpression(), !315)
  %state2 = load i64, ptr %state, align 8, !dbg !316, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !316
  %output = alloca i64, align 8, !dbg !316
  store i64 %call3, ptr %output, align 8, !dbg !316
    #dbg_declare(ptr %output, !309, !DIExpression(), !317)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !318
  %flag = alloca i64, align 8, !dbg !318
  store i64 %call4, ptr %flag, align 8, !dbg !318
    #dbg_declare(ptr %flag, !310, !DIExpression(), !319)
  %out = alloca i64, align 8, !dbg !320
  store i64 %call3, ptr %out, align 8, !dbg !320, !tbaa !11
    #dbg_declare(ptr %out, !311, !DIExpression(), !321)
  %eq = icmp eq i64 %call4, 1, !dbg !320
  %eq.i64 = zext i1 %eq to i64, !dbg !320
  %cond = trunc i64 %eq.i64 to i1, !dbg !320
  br i1 %cond, label %then, label %else, !dbg !320

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !322, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !322
  store i64 %call6, ptr %out, align 8, !dbg !322, !tbaa !11
  br label %merge, !dbg !322

else:                                             ; preds = %entry
  br label %merge, !dbg !322

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !322
  %val7 = load i64, ptr %val, align 8, !dbg !323, !tbaa !11
  %call8 = call i64 @json_format_number(i64 %val7), !dbg !323
  %formatted = alloca i64, align 8, !dbg !323
  store i64 %call8, ptr %formatted, align 8, !dbg !323
    #dbg_declare(ptr %formatted, !312, !DIExpression(), !324)
  %out9 = load i64, ptr %out, align 8, !dbg !325, !tbaa !11
  %call10 = call i64 @__vela_string_concat(i64 %out9, i64 %call8), !dbg !325
  store i64 %call10, ptr %out, align 8, !dbg !325, !tbaa !11
  %call11 = call i64 @json_build_set_flag(i64 %call, i64 1), !dbg !326
  %new_prefix = alloca i64, align 8, !dbg !326
  store i64 %call11, ptr %new_prefix, align 8, !dbg !326
    #dbg_declare(ptr %new_prefix, !313, !DIExpression(), !327)
  %out12 = load i64, ptr %out, align 8, !dbg !328, !tbaa !11
  %call13 = call i64 @json_build_make(i64 %call11, i64 %out12), !dbg !328
  ret i64 %call13, !dbg !328
}

define i64 @json_build_bool(i64 %0, i64 %1) !dbg !329 {
entry:
  %state = alloca i64, align 8, !dbg !328
  store i64 %0, ptr %state, align 8, !dbg !328
  %val = alloca i64, align 8, !dbg !328
  store i64 %1, ptr %val, align 8, !dbg !328
  %state1 = load i64, ptr %state, align 8, !dbg !337, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !337
  %prefix = alloca i64, align 8, !dbg !337
  store i64 %call, ptr %prefix, align 8, !dbg !337
    #dbg_declare(ptr %prefix, !331, !DIExpression(), !338)
  %state2 = load i64, ptr %state, align 8, !dbg !339, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !339
  %output = alloca i64, align 8, !dbg !339
  store i64 %call3, ptr %output, align 8, !dbg !339
    #dbg_declare(ptr %output, !332, !DIExpression(), !340)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !341
  %flag = alloca i64, align 8, !dbg !341
  store i64 %call4, ptr %flag, align 8, !dbg !341
    #dbg_declare(ptr %flag, !333, !DIExpression(), !342)
  %out = alloca i64, align 8, !dbg !343
  store i64 %call3, ptr %out, align 8, !dbg !343, !tbaa !11
    #dbg_declare(ptr %out, !334, !DIExpression(), !344)
  %eq = icmp eq i64 %call4, 1, !dbg !343
  %eq.i64 = zext i1 %eq to i64, !dbg !343
  %cond = trunc i64 %eq.i64 to i1, !dbg !343
  br i1 %cond, label %then, label %else, !dbg !343

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !345, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !345
  store i64 %call6, ptr %out, align 8, !dbg !345, !tbaa !11
  br label %merge, !dbg !345

else:                                             ; preds = %entry
  br label %merge, !dbg !345

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !345
  %val7 = load i64, ptr %val, align 8, !dbg !346, !tbaa !11
  %call8 = call i64 @json_format_bool(i64 %val7), !dbg !346
  %formatted = alloca i64, align 8, !dbg !346
  store i64 %call8, ptr %formatted, align 8, !dbg !346
    #dbg_declare(ptr %formatted, !335, !DIExpression(), !347)
  %out9 = load i64, ptr %out, align 8, !dbg !348, !tbaa !11
  %call10 = call i64 @__vela_string_concat(i64 %out9, i64 %call8), !dbg !348
  store i64 %call10, ptr %out, align 8, !dbg !348, !tbaa !11
  %call11 = call i64 @json_build_set_flag(i64 %call, i64 1), !dbg !349
  %new_prefix = alloca i64, align 8, !dbg !349
  store i64 %call11, ptr %new_prefix, align 8, !dbg !349
    #dbg_declare(ptr %new_prefix, !336, !DIExpression(), !350)
  %out12 = load i64, ptr %out, align 8, !dbg !351, !tbaa !11
  %call13 = call i64 @json_build_make(i64 %call11, i64 %out12), !dbg !351
  ret i64 %call13, !dbg !351
}

define i64 @json_build_null(i64 %0) !dbg !352 {
entry:
  %state = alloca i64, align 8, !dbg !351
  store i64 %0, ptr %state, align 8, !dbg !351
  %state1 = load i64, ptr %state, align 8, !dbg !359, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !359
  %prefix = alloca i64, align 8, !dbg !359
  store i64 %call, ptr %prefix, align 8, !dbg !359
    #dbg_declare(ptr %prefix, !354, !DIExpression(), !360)
  %state2 = load i64, ptr %state, align 8, !dbg !361, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !361
  %output = alloca i64, align 8, !dbg !361
  store i64 %call3, ptr %output, align 8, !dbg !361
    #dbg_declare(ptr %output, !355, !DIExpression(), !362)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !363
  %flag = alloca i64, align 8, !dbg !363
  store i64 %call4, ptr %flag, align 8, !dbg !363
    #dbg_declare(ptr %flag, !356, !DIExpression(), !364)
  %out = alloca i64, align 8, !dbg !365
  store i64 %call3, ptr %out, align 8, !dbg !365, !tbaa !11
    #dbg_declare(ptr %out, !357, !DIExpression(), !366)
  %eq = icmp eq i64 %call4, 1, !dbg !365
  %eq.i64 = zext i1 %eq to i64, !dbg !365
  %cond = trunc i64 %eq.i64 to i1, !dbg !365
  br i1 %cond, label %then, label %else, !dbg !365

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !367, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !367
  store i64 %call6, ptr %out, align 8, !dbg !367, !tbaa !11
  br label %merge, !dbg !367

else:                                             ; preds = %entry
  br label %merge, !dbg !367

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !367
  %out7 = load i64, ptr %out, align 8, !dbg !368, !tbaa !11
  %call8 = call i64 @__vela_string_concat(i64 %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !368
  store i64 %call8, ptr %out, align 8, !dbg !368, !tbaa !11
  %call9 = call i64 @json_build_set_flag(i64 %call, i64 1), !dbg !369
  %new_prefix = alloca i64, align 8, !dbg !369
  store i64 %call9, ptr %new_prefix, align 8, !dbg !369
    #dbg_declare(ptr %new_prefix, !358, !DIExpression(), !370)
  %out10 = load i64, ptr %out, align 8, !dbg !371, !tbaa !11
  %call11 = call i64 @json_build_make(i64 %call9, i64 %out10), !dbg !371
  ret i64 %call11, !dbg !371
}

define i64 @json_build_raw(i64 %0, i64 %1) !dbg !372 {
entry:
  %state = alloca i64, align 8, !dbg !371
  store i64 %0, ptr %state, align 8, !dbg !371
  %json = alloca i64, align 8, !dbg !371
  store i64 %1, ptr %json, align 8, !dbg !371
  %state1 = load i64, ptr %state, align 8, !dbg !379, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !379
  %prefix = alloca i64, align 8, !dbg !379
  store i64 %call, ptr %prefix, align 8, !dbg !379
    #dbg_declare(ptr %prefix, !374, !DIExpression(), !380)
  %state2 = load i64, ptr %state, align 8, !dbg !381, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !381
  %output = alloca i64, align 8, !dbg !381
  store i64 %call3, ptr %output, align 8, !dbg !381
    #dbg_declare(ptr %output, !375, !DIExpression(), !382)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !383
  %flag = alloca i64, align 8, !dbg !383
  store i64 %call4, ptr %flag, align 8, !dbg !383
    #dbg_declare(ptr %flag, !376, !DIExpression(), !384)
  %out = alloca i64, align 8, !dbg !385
  store i64 %call3, ptr %out, align 8, !dbg !385, !tbaa !11
    #dbg_declare(ptr %out, !377, !DIExpression(), !386)
  %eq = icmp eq i64 %call4, 1, !dbg !385
  %eq.i64 = zext i1 %eq to i64, !dbg !385
  %cond = trunc i64 %eq.i64 to i1, !dbg !385
  br i1 %cond, label %then, label %else, !dbg !385

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !387, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !387
  store i64 %call6, ptr %out, align 8, !dbg !387, !tbaa !11
  br label %merge, !dbg !387

else:                                             ; preds = %entry
  br label %merge, !dbg !387

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !387
  %out7 = load i64, ptr %out, align 8, !dbg !388, !tbaa !11
  %json8 = load i64, ptr %json, align 8, !dbg !388, !tbaa !11
  %call9 = call i64 @__vela_string_concat(i64 %out7, i64 %json8), !dbg !388
  store i64 %call9, ptr %out, align 8, !dbg !388, !tbaa !11
  %call10 = call i64 @json_build_set_flag(i64 %call, i64 1), !dbg !389
  %new_prefix = alloca i64, align 8, !dbg !389
  store i64 %call10, ptr %new_prefix, align 8, !dbg !389
    #dbg_declare(ptr %new_prefix, !378, !DIExpression(), !390)
  %out11 = load i64, ptr %out, align 8, !dbg !391, !tbaa !11
  %call12 = call i64 @json_build_make(i64 %call10, i64 %out11), !dbg !391
  ret i64 %call12, !dbg !391
}

define i64 @json_build_float(i64 %0, i64 %1) !dbg !392 {
entry:
  %state = alloca i64, align 8, !dbg !391
  store i64 %0, ptr %state, align 8, !dbg !391
  %val = alloca i64, align 8, !dbg !391
  store i64 %1, ptr %val, align 8, !dbg !391
  %state1 = load i64, ptr %state, align 8, !dbg !400, !tbaa !11
  %call = call i64 @json_build_prefix(i64 %state1), !dbg !400
  %prefix = alloca i64, align 8, !dbg !400
  store i64 %call, ptr %prefix, align 8, !dbg !400
    #dbg_declare(ptr %prefix, !394, !DIExpression(), !401)
  %state2 = load i64, ptr %state, align 8, !dbg !402, !tbaa !11
  %call3 = call i64 @json_build_output(i64 %state2), !dbg !402
  %output = alloca i64, align 8, !dbg !402
  store i64 %call3, ptr %output, align 8, !dbg !402
    #dbg_declare(ptr %output, !395, !DIExpression(), !403)
  %call4 = call i64 @json_build_comma_flag(i64 %call), !dbg !404
  %flag = alloca i64, align 8, !dbg !404
  store i64 %call4, ptr %flag, align 8, !dbg !404
    #dbg_declare(ptr %flag, !396, !DIExpression(), !405)
  %out = alloca i64, align 8, !dbg !406
  store i64 %call3, ptr %out, align 8, !dbg !406, !tbaa !11
    #dbg_declare(ptr %out, !397, !DIExpression(), !407)
  %eq = icmp eq i64 %call4, 1, !dbg !406
  %eq.i64 = zext i1 %eq to i64, !dbg !406
  %cond = trunc i64 %eq.i64 to i1, !dbg !406
  br i1 %cond, label %then, label %else, !dbg !406

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !408, !tbaa !11
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !408
  store i64 %call6, ptr %out, align 8, !dbg !408, !tbaa !11
  br label %merge, !dbg !408

else:                                             ; preds = %entry
  br label %merge, !dbg !408

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !408
  %val7 = load i64, ptr %val, align 8, !dbg !409, !tbaa !11
  %call8 = call i64 @__vela_f64_to_string(i64 %val7), !dbg !409
  %formatted = alloca i64, align 8, !dbg !409
  store i64 %call8, ptr %formatted, align 8, !dbg !409
    #dbg_declare(ptr %formatted, !398, !DIExpression(), !410)
  %out9 = load i64, ptr %out, align 8, !dbg !411, !tbaa !11
  %call10 = call i64 @__vela_string_concat(i64 %out9, i64 %call8), !dbg !411
  store i64 %call10, ptr %out, align 8, !dbg !411, !tbaa !11
  %call11 = call i64 @json_build_set_flag(i64 %call, i64 1), !dbg !412
  %new_prefix = alloca i64, align 8, !dbg !412
  store i64 %call11, ptr %new_prefix, align 8, !dbg !412
    #dbg_declare(ptr %new_prefix, !399, !DIExpression(), !413)
  %out12 = load i64, ptr %out, align 8, !dbg !414, !tbaa !11
  %call13 = call i64 @json_build_make(i64 %call11, i64 %out12), !dbg !414
  ret i64 %call13, !dbg !414
}

define i64 @json_build_finish(i64 %0) !dbg !415 {
entry:
  %state = alloca i64, align 8, !dbg !414
  store i64 %0, ptr %state, align 8, !dbg !414
  %state1 = load i64, ptr %state, align 8, !dbg !416, !tbaa !11
  %call = call i64 @json_build_output(i64 %state1), !dbg !416
  ret i64 %call, !dbg !416
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/json/emit.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_emit_indent", linkageName: "json_emit_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "total", scope: !2, file: !1, line: 21, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "result", scope: !2, file: !1, line: 22, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 23, type: !7)
!10 = !DILocation(line: 21, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 21, scope: !2)
!16 = !DILocation(line: 22, column: 5, scope: !2)
!17 = !DILocation(line: 22, scope: !2)
!18 = !DILocation(line: 23, column: 5, scope: !2)
!19 = !DILocation(line: 23, scope: !2)
!20 = !DILocation(line: 24, column: 5, scope: !2)
!21 = !DILocation(line: 25, column: 16, scope: !2)
!22 = !DILocation(line: 26, column: 11, scope: !2)
!23 = !DILocation(line: 28, column: 5, scope: !2)
!24 = distinct !DISubprogram(name: "json_emit_pretty", linkageName: "json_emit_pretty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28, !29, !30, !31, !32, !33, !34, !35}
!26 = !DILocalVariable(name: "len", scope: !24, file: !1, line: 32, type: !7)
!27 = !DILocalVariable(name: "result", scope: !24, file: !1, line: 33, type: !7)
!28 = !DILocalVariable(name: "depth", scope: !24, file: !1, line: 34, type: !7)
!29 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 35, type: !7)
!30 = !DILocalVariable(name: "in_string", scope: !24, file: !1, line: 36, type: !7)
!31 = !DILocalVariable(name: "escaped", scope: !24, file: !1, line: 37, type: !7)
!32 = !DILocalVariable(name: "b", scope: !24, file: !1, line: 40, type: !7)
!33 = !DILocalVariable(name: "ch", scope: !24, file: !1, line: 45, type: !7)
!34 = !DILocalVariable(name: "close_char", scope: !24, file: !1, line: 66, type: !7)
!35 = !DILocalVariable(name: "peek", scope: !24, file: !1, line: 67, type: !7)
!36 = !DILocation(line: 32, column: 5, scope: !24)
!37 = !DILocation(line: 32, scope: !24)
!38 = !DILocation(line: 33, column: 5, scope: !24)
!39 = !DILocation(line: 33, scope: !24)
!40 = !DILocation(line: 34, column: 5, scope: !24)
!41 = !DILocation(line: 34, scope: !24)
!42 = !DILocation(line: 35, column: 5, scope: !24)
!43 = !DILocation(line: 35, scope: !24)
!44 = !DILocation(line: 36, column: 5, scope: !24)
!45 = !DILocation(line: 36, scope: !24)
!46 = !DILocation(line: 37, column: 5, scope: !24)
!47 = !DILocation(line: 37, scope: !24)
!48 = !DILocation(line: 39, column: 5, scope: !24)
!49 = !DILocation(line: 40, column: 9, scope: !24)
!50 = !DILocation(line: 40, scope: !24)
!51 = !DILocation(line: 111, column: 5, scope: !24)
!52 = !DILocation(line: 58, column: 19, scope: !24)
!53 = !DILocation(line: 108, column: 15, scope: !24)
!54 = !DILocation(line: 44, column: 25, scope: !24)
!55 = !DILocation(line: 45, column: 17, scope: !24)
!56 = !DILocation(line: 45, scope: !24)
!57 = !DILocation(line: 46, column: 24, scope: !24)
!58 = !DILocation(line: 47, column: 19, scope: !24)
!59 = !DILocation(line: 49, column: 25, scope: !24)
!60 = !DILocation(line: 50, column: 24, scope: !24)
!61 = !DILocation(line: 51, column: 19, scope: !24)
!62 = !DILocation(line: 53, column: 27, scope: !24)
!63 = !DILocation(line: 54, column: 24, scope: !24)
!64 = !DILocation(line: 55, column: 19, scope: !24)
!65 = !DILocation(line: 57, column: 24, scope: !24)
!66 = !DILocation(line: 61, column: 23, scope: !24)
!67 = !DILocation(line: 62, column: 20, scope: !24)
!68 = !DILocation(line: 63, column: 15, scope: !24)
!69 = !DILocation(line: 66, column: 13, scope: !24)
!70 = !DILocation(line: 66, scope: !24)
!71 = !DILocation(line: 67, column: 13, scope: !24)
!72 = !DILocation(line: 67, scope: !24)
!73 = !DILocation(line: 85, column: 19, scope: !24)
!74 = !DILocation(line: 81, column: 23, scope: !24)
!75 = !DILocation(line: 82, column: 24, scope: !24)
!76 = !DILocation(line: 83, column: 24, scope: !24)
!77 = !DILocation(line: 84, column: 24, scope: !24)
!78 = !DILocation(line: 70, column: 28, scope: !24)
!79 = !DILocation(line: 71, column: 28, scope: !24)
!80 = !DILocation(line: 72, column: 23, scope: !24)
!81 = !DILocation(line: 74, column: 27, scope: !24)
!82 = !DILocation(line: 75, column: 28, scope: !24)
!83 = !DILocation(line: 76, column: 28, scope: !24)
!84 = !DILocation(line: 77, column: 28, scope: !24)
!85 = !DILocation(line: 78, column: 23, scope: !24)
!86 = !DILocation(line: 89, column: 19, scope: !24)
!87 = !DILocation(line: 90, column: 20, scope: !24)
!88 = !DILocation(line: 91, column: 20, scope: !24)
!89 = !DILocation(line: 92, column: 20, scope: !24)
!90 = !DILocation(line: 93, column: 15, scope: !24)
!91 = !DILocation(line: 96, column: 20, scope: !24)
!92 = !DILocation(line: 97, column: 20, scope: !24)
!93 = !DILocation(line: 98, column: 15, scope: !24)
!94 = !DILocation(line: 101, column: 20, scope: !24)
!95 = !DILocation(line: 102, column: 15, scope: !24)
!96 = !DILocation(line: 105, column: 15, scope: !24)
!97 = !DILocation(line: 107, column: 20, scope: !24)
!98 = distinct !DISubprogram(name: "json_emit_compact", linkageName: "json_emit_compact", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100, !101, !102, !103, !104, !105}
!100 = !DILocalVariable(name: "len", scope: !98, file: !1, line: 117, type: !7)
!101 = !DILocalVariable(name: "result", scope: !98, file: !1, line: 118, type: !7)
!102 = !DILocalVariable(name: "i", scope: !98, file: !1, line: 119, type: !7)
!103 = !DILocalVariable(name: "in_string", scope: !98, file: !1, line: 120, type: !7)
!104 = !DILocalVariable(name: "escaped", scope: !98, file: !1, line: 121, type: !7)
!105 = !DILocalVariable(name: "b", scope: !98, file: !1, line: 124, type: !7)
!106 = !DILocation(line: 117, column: 5, scope: !98)
!107 = !DILocation(line: 117, scope: !98)
!108 = !DILocation(line: 118, column: 5, scope: !98)
!109 = !DILocation(line: 118, scope: !98)
!110 = !DILocation(line: 119, column: 5, scope: !98)
!111 = !DILocation(line: 119, scope: !98)
!112 = !DILocation(line: 120, column: 5, scope: !98)
!113 = !DILocation(line: 120, scope: !98)
!114 = !DILocation(line: 121, column: 5, scope: !98)
!115 = !DILocation(line: 121, scope: !98)
!116 = !DILocation(line: 123, column: 5, scope: !98)
!117 = !DILocation(line: 124, column: 9, scope: !98)
!118 = !DILocation(line: 124, scope: !98)
!119 = !DILocation(line: 154, column: 5, scope: !98)
!120 = !DILocation(line: 141, column: 19, scope: !98)
!121 = !DILocation(line: 151, column: 15, scope: !98)
!122 = !DILocation(line: 128, column: 25, scope: !98)
!123 = !DILocation(line: 129, column: 24, scope: !98)
!124 = !DILocation(line: 130, column: 19, scope: !98)
!125 = !DILocation(line: 132, column: 25, scope: !98)
!126 = !DILocation(line: 133, column: 24, scope: !98)
!127 = !DILocation(line: 134, column: 19, scope: !98)
!128 = !DILocation(line: 136, column: 27, scope: !98)
!129 = !DILocation(line: 137, column: 24, scope: !98)
!130 = !DILocation(line: 138, column: 19, scope: !98)
!131 = !DILocation(line: 140, column: 24, scope: !98)
!132 = !DILocation(line: 144, column: 23, scope: !98)
!133 = !DILocation(line: 145, column: 20, scope: !98)
!134 = !DILocation(line: 146, column: 15, scope: !98)
!135 = !DILocation(line: 148, column: 15, scope: !98)
!136 = !DILocation(line: 150, column: 20, scope: !98)
!137 = distinct !DISubprogram(name: "json_build_prefix", linkageName: "json_build_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140}
!139 = !DILocalVariable(name: "len", scope: !137, file: !1, line: 168, type: !7)
!140 = !DILocalVariable(name: "i", scope: !137, file: !1, line: 169, type: !7)
!141 = !DILocation(line: 168, column: 5, scope: !137)
!142 = !DILocation(line: 168, scope: !137)
!143 = !DILocation(line: 169, column: 5, scope: !137)
!144 = !DILocation(line: 169, scope: !137)
!145 = !DILocation(line: 170, column: 5, scope: !137)
!146 = !DILocation(line: 176, column: 5, scope: !137)
!147 = !DILocation(line: 172, column: 13, scope: !137)
!148 = !DILocation(line: 174, column: 11, scope: !137)
!149 = distinct !DISubprogram(name: "json_build_output", linkageName: "json_build_output", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151, !152}
!151 = !DILocalVariable(name: "len", scope: !149, file: !1, line: 181, type: !7)
!152 = !DILocalVariable(name: "i", scope: !149, file: !1, line: 182, type: !7)
!153 = !DILocation(line: 181, column: 5, scope: !149)
!154 = !DILocation(line: 181, scope: !149)
!155 = !DILocation(line: 182, column: 5, scope: !149)
!156 = !DILocation(line: 182, scope: !149)
!157 = !DILocation(line: 183, column: 5, scope: !149)
!158 = !DILocation(line: 189, column: 5, scope: !149)
!159 = !DILocation(line: 185, column: 13, scope: !149)
!160 = !DILocation(line: 187, column: 11, scope: !149)
!161 = distinct !DISubprogram(name: "json_build_make", linkageName: "json_build_make", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 193, column: 5, scope: !161)
!163 = distinct !DISubprogram(name: "json_build_comma_flag", linkageName: "json_build_comma_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165}
!165 = !DILocalVariable(name: "plen", scope: !163, file: !1, line: 197, type: !7)
!166 = !DILocation(line: 197, column: 5, scope: !163)
!167 = !DILocation(line: 197, scope: !163)
!168 = !DILocation(line: 198, column: 20, scope: !163)
!169 = !DILocation(line: 199, column: 5, scope: !163)
!170 = distinct !DISubprogram(name: "json_build_set_flag", linkageName: "json_build_set_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173}
!172 = !DILocalVariable(name: "plen", scope: !170, file: !1, line: 203, type: !7)
!173 = !DILocalVariable(name: "base", scope: !170, file: !1, line: 205, type: !7)
!174 = !DILocation(line: 203, column: 5, scope: !170)
!175 = !DILocation(line: 203, scope: !170)
!176 = !DILocation(line: 204, column: 20, scope: !170)
!177 = !DILocation(line: 205, column: 5, scope: !170)
!178 = !DILocation(line: 205, scope: !170)
!179 = !DILocation(line: 207, column: 9, scope: !170)
!180 = !DILocation(line: 209, column: 5, scope: !170)
!181 = distinct !DISubprogram(name: "json_build_new", linkageName: "json_build_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!182 = !DILocation(line: 213, column: 5, scope: !181)
!183 = distinct !DISubprogram(name: "json_build_object_open", linkageName: "json_build_object_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !184)
!184 = !{!185, !186, !187, !188, !189}
!185 = !DILocalVariable(name: "prefix", scope: !183, file: !1, line: 217, type: !7)
!186 = !DILocalVariable(name: "output", scope: !183, file: !1, line: 218, type: !7)
!187 = !DILocalVariable(name: "flag", scope: !183, file: !1, line: 219, type: !7)
!188 = !DILocalVariable(name: "out", scope: !183, file: !1, line: 220, type: !7)
!189 = !DILocalVariable(name: "new_prefix", scope: !183, file: !1, line: 226, type: !7)
!190 = !DILocation(line: 217, column: 5, scope: !183)
!191 = !DILocation(line: 217, scope: !183)
!192 = !DILocation(line: 218, column: 5, scope: !183)
!193 = !DILocation(line: 218, scope: !183)
!194 = !DILocation(line: 219, column: 5, scope: !183)
!195 = !DILocation(line: 219, scope: !183)
!196 = !DILocation(line: 220, column: 5, scope: !183)
!197 = !DILocation(line: 220, scope: !183)
!198 = !DILocation(line: 222, column: 13, scope: !183)
!199 = !DILocation(line: 224, column: 9, scope: !183)
!200 = !DILocation(line: 226, column: 5, scope: !183)
!201 = !DILocation(line: 226, scope: !183)
!202 = !DILocation(line: 227, column: 5, scope: !183)
!203 = distinct !DISubprogram(name: "json_build_object_close", linkageName: "json_build_object_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !204)
!204 = !{!205, !206, !207, !208, !209}
!205 = !DILocalVariable(name: "prefix", scope: !203, file: !1, line: 231, type: !7)
!206 = !DILocalVariable(name: "output", scope: !203, file: !1, line: 232, type: !7)
!207 = !DILocalVariable(name: "out", scope: !203, file: !1, line: 233, type: !7)
!208 = !DILocalVariable(name: "plen", scope: !203, file: !1, line: 235, type: !7)
!209 = !DILocalVariable(name: "new_prefix", scope: !203, file: !1, line: 236, type: !7)
!210 = !DILocation(line: 231, column: 5, scope: !203)
!211 = !DILocation(line: 231, scope: !203)
!212 = !DILocation(line: 232, column: 5, scope: !203)
!213 = !DILocation(line: 232, scope: !203)
!214 = !DILocation(line: 233, column: 5, scope: !203)
!215 = !DILocation(line: 233, scope: !203)
!216 = !DILocation(line: 235, column: 5, scope: !203)
!217 = !DILocation(line: 235, scope: !203)
!218 = !DILocation(line: 236, column: 5, scope: !203)
!219 = !DILocation(line: 236, scope: !203)
!220 = !DILocation(line: 237, column: 5, scope: !203)
!221 = distinct !DISubprogram(name: "json_build_array_open", linkageName: "json_build_array_open", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223, !224, !225, !226, !227}
!223 = !DILocalVariable(name: "prefix", scope: !221, file: !1, line: 241, type: !7)
!224 = !DILocalVariable(name: "output", scope: !221, file: !1, line: 242, type: !7)
!225 = !DILocalVariable(name: "flag", scope: !221, file: !1, line: 243, type: !7)
!226 = !DILocalVariable(name: "out", scope: !221, file: !1, line: 244, type: !7)
!227 = !DILocalVariable(name: "new_prefix", scope: !221, file: !1, line: 249, type: !7)
!228 = !DILocation(line: 241, column: 5, scope: !221)
!229 = !DILocation(line: 241, scope: !221)
!230 = !DILocation(line: 242, column: 5, scope: !221)
!231 = !DILocation(line: 242, scope: !221)
!232 = !DILocation(line: 243, column: 5, scope: !221)
!233 = !DILocation(line: 243, scope: !221)
!234 = !DILocation(line: 244, column: 5, scope: !221)
!235 = !DILocation(line: 244, scope: !221)
!236 = !DILocation(line: 246, column: 13, scope: !221)
!237 = !DILocation(line: 248, column: 9, scope: !221)
!238 = !DILocation(line: 249, column: 5, scope: !221)
!239 = !DILocation(line: 249, scope: !221)
!240 = !DILocation(line: 250, column: 5, scope: !221)
!241 = distinct !DISubprogram(name: "json_build_array_close", linkageName: "json_build_array_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243, !244, !245, !246, !247}
!243 = !DILocalVariable(name: "prefix", scope: !241, file: !1, line: 254, type: !7)
!244 = !DILocalVariable(name: "output", scope: !241, file: !1, line: 255, type: !7)
!245 = !DILocalVariable(name: "out", scope: !241, file: !1, line: 256, type: !7)
!246 = !DILocalVariable(name: "plen", scope: !241, file: !1, line: 257, type: !7)
!247 = !DILocalVariable(name: "new_prefix", scope: !241, file: !1, line: 258, type: !7)
!248 = !DILocation(line: 254, column: 5, scope: !241)
!249 = !DILocation(line: 254, scope: !241)
!250 = !DILocation(line: 255, column: 5, scope: !241)
!251 = !DILocation(line: 255, scope: !241)
!252 = !DILocation(line: 256, column: 5, scope: !241)
!253 = !DILocation(line: 256, scope: !241)
!254 = !DILocation(line: 257, column: 5, scope: !241)
!255 = !DILocation(line: 257, scope: !241)
!256 = !DILocation(line: 258, column: 5, scope: !241)
!257 = !DILocation(line: 258, scope: !241)
!258 = !DILocation(line: 259, column: 5, scope: !241)
!259 = distinct !DISubprogram(name: "json_build_key", linkageName: "json_build_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261, !262, !263, !264, !265, !266}
!261 = !DILocalVariable(name: "prefix", scope: !259, file: !1, line: 263, type: !7)
!262 = !DILocalVariable(name: "output", scope: !259, file: !1, line: 264, type: !7)
!263 = !DILocalVariable(name: "flag", scope: !259, file: !1, line: 265, type: !7)
!264 = !DILocalVariable(name: "out", scope: !259, file: !1, line: 266, type: !7)
!265 = !DILocalVariable(name: "formatted_key", scope: !259, file: !1, line: 270, type: !7)
!266 = !DILocalVariable(name: "new_prefix", scope: !259, file: !1, line: 274, type: !7)
!267 = !DILocation(line: 263, column: 5, scope: !259)
!268 = !DILocation(line: 263, scope: !259)
!269 = !DILocation(line: 264, column: 5, scope: !259)
!270 = !DILocation(line: 264, scope: !259)
!271 = !DILocation(line: 265, column: 5, scope: !259)
!272 = !DILocation(line: 265, scope: !259)
!273 = !DILocation(line: 266, column: 5, scope: !259)
!274 = !DILocation(line: 266, scope: !259)
!275 = !DILocation(line: 268, column: 13, scope: !259)
!276 = !DILocation(line: 270, column: 5, scope: !259)
!277 = !DILocation(line: 270, scope: !259)
!278 = !DILocation(line: 271, column: 9, scope: !259)
!279 = !DILocation(line: 272, column: 9, scope: !259)
!280 = !DILocation(line: 274, column: 5, scope: !259)
!281 = !DILocation(line: 274, scope: !259)
!282 = !DILocation(line: 275, column: 5, scope: !259)
!283 = distinct !DISubprogram(name: "json_build_string", linkageName: "json_build_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285, !286, !287, !288, !289, !290}
!285 = !DILocalVariable(name: "prefix", scope: !283, file: !1, line: 279, type: !7)
!286 = !DILocalVariable(name: "output", scope: !283, file: !1, line: 280, type: !7)
!287 = !DILocalVariable(name: "flag", scope: !283, file: !1, line: 281, type: !7)
!288 = !DILocalVariable(name: "out", scope: !283, file: !1, line: 282, type: !7)
!289 = !DILocalVariable(name: "formatted", scope: !283, file: !1, line: 286, type: !7)
!290 = !DILocalVariable(name: "new_prefix", scope: !283, file: !1, line: 288, type: !7)
!291 = !DILocation(line: 279, column: 5, scope: !283)
!292 = !DILocation(line: 279, scope: !283)
!293 = !DILocation(line: 280, column: 5, scope: !283)
!294 = !DILocation(line: 280, scope: !283)
!295 = !DILocation(line: 281, column: 5, scope: !283)
!296 = !DILocation(line: 281, scope: !283)
!297 = !DILocation(line: 282, column: 5, scope: !283)
!298 = !DILocation(line: 282, scope: !283)
!299 = !DILocation(line: 284, column: 13, scope: !283)
!300 = !DILocation(line: 286, column: 5, scope: !283)
!301 = !DILocation(line: 286, scope: !283)
!302 = !DILocation(line: 287, column: 9, scope: !283)
!303 = !DILocation(line: 288, column: 5, scope: !283)
!304 = !DILocation(line: 288, scope: !283)
!305 = !DILocation(line: 289, column: 5, scope: !283)
!306 = distinct !DISubprogram(name: "json_build_number", linkageName: "json_build_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !307)
!307 = !{!308, !309, !310, !311, !312, !313}
!308 = !DILocalVariable(name: "prefix", scope: !306, file: !1, line: 293, type: !7)
!309 = !DILocalVariable(name: "output", scope: !306, file: !1, line: 294, type: !7)
!310 = !DILocalVariable(name: "flag", scope: !306, file: !1, line: 295, type: !7)
!311 = !DILocalVariable(name: "out", scope: !306, file: !1, line: 296, type: !7)
!312 = !DILocalVariable(name: "formatted", scope: !306, file: !1, line: 300, type: !7)
!313 = !DILocalVariable(name: "new_prefix", scope: !306, file: !1, line: 302, type: !7)
!314 = !DILocation(line: 293, column: 5, scope: !306)
!315 = !DILocation(line: 293, scope: !306)
!316 = !DILocation(line: 294, column: 5, scope: !306)
!317 = !DILocation(line: 294, scope: !306)
!318 = !DILocation(line: 295, column: 5, scope: !306)
!319 = !DILocation(line: 295, scope: !306)
!320 = !DILocation(line: 296, column: 5, scope: !306)
!321 = !DILocation(line: 296, scope: !306)
!322 = !DILocation(line: 298, column: 13, scope: !306)
!323 = !DILocation(line: 300, column: 5, scope: !306)
!324 = !DILocation(line: 300, scope: !306)
!325 = !DILocation(line: 301, column: 9, scope: !306)
!326 = !DILocation(line: 302, column: 5, scope: !306)
!327 = !DILocation(line: 302, scope: !306)
!328 = !DILocation(line: 303, column: 5, scope: !306)
!329 = distinct !DISubprogram(name: "json_build_bool", linkageName: "json_build_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !330)
!330 = !{!331, !332, !333, !334, !335, !336}
!331 = !DILocalVariable(name: "prefix", scope: !329, file: !1, line: 307, type: !7)
!332 = !DILocalVariable(name: "output", scope: !329, file: !1, line: 308, type: !7)
!333 = !DILocalVariable(name: "flag", scope: !329, file: !1, line: 309, type: !7)
!334 = !DILocalVariable(name: "out", scope: !329, file: !1, line: 310, type: !7)
!335 = !DILocalVariable(name: "formatted", scope: !329, file: !1, line: 314, type: !7)
!336 = !DILocalVariable(name: "new_prefix", scope: !329, file: !1, line: 316, type: !7)
!337 = !DILocation(line: 307, column: 5, scope: !329)
!338 = !DILocation(line: 307, scope: !329)
!339 = !DILocation(line: 308, column: 5, scope: !329)
!340 = !DILocation(line: 308, scope: !329)
!341 = !DILocation(line: 309, column: 5, scope: !329)
!342 = !DILocation(line: 309, scope: !329)
!343 = !DILocation(line: 310, column: 5, scope: !329)
!344 = !DILocation(line: 310, scope: !329)
!345 = !DILocation(line: 312, column: 13, scope: !329)
!346 = !DILocation(line: 314, column: 5, scope: !329)
!347 = !DILocation(line: 314, scope: !329)
!348 = !DILocation(line: 315, column: 9, scope: !329)
!349 = !DILocation(line: 316, column: 5, scope: !329)
!350 = !DILocation(line: 316, scope: !329)
!351 = !DILocation(line: 317, column: 5, scope: !329)
!352 = distinct !DISubprogram(name: "json_build_null", linkageName: "json_build_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !353)
!353 = !{!354, !355, !356, !357, !358}
!354 = !DILocalVariable(name: "prefix", scope: !352, file: !1, line: 321, type: !7)
!355 = !DILocalVariable(name: "output", scope: !352, file: !1, line: 322, type: !7)
!356 = !DILocalVariable(name: "flag", scope: !352, file: !1, line: 323, type: !7)
!357 = !DILocalVariable(name: "out", scope: !352, file: !1, line: 324, type: !7)
!358 = !DILocalVariable(name: "new_prefix", scope: !352, file: !1, line: 329, type: !7)
!359 = !DILocation(line: 321, column: 5, scope: !352)
!360 = !DILocation(line: 321, scope: !352)
!361 = !DILocation(line: 322, column: 5, scope: !352)
!362 = !DILocation(line: 322, scope: !352)
!363 = !DILocation(line: 323, column: 5, scope: !352)
!364 = !DILocation(line: 323, scope: !352)
!365 = !DILocation(line: 324, column: 5, scope: !352)
!366 = !DILocation(line: 324, scope: !352)
!367 = !DILocation(line: 326, column: 13, scope: !352)
!368 = !DILocation(line: 328, column: 9, scope: !352)
!369 = !DILocation(line: 329, column: 5, scope: !352)
!370 = !DILocation(line: 329, scope: !352)
!371 = !DILocation(line: 330, column: 5, scope: !352)
!372 = distinct !DISubprogram(name: "json_build_raw", linkageName: "json_build_raw", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !373)
!373 = !{!374, !375, !376, !377, !378}
!374 = !DILocalVariable(name: "prefix", scope: !372, file: !1, line: 334, type: !7)
!375 = !DILocalVariable(name: "output", scope: !372, file: !1, line: 335, type: !7)
!376 = !DILocalVariable(name: "flag", scope: !372, file: !1, line: 336, type: !7)
!377 = !DILocalVariable(name: "out", scope: !372, file: !1, line: 337, type: !7)
!378 = !DILocalVariable(name: "new_prefix", scope: !372, file: !1, line: 342, type: !7)
!379 = !DILocation(line: 334, column: 5, scope: !372)
!380 = !DILocation(line: 334, scope: !372)
!381 = !DILocation(line: 335, column: 5, scope: !372)
!382 = !DILocation(line: 335, scope: !372)
!383 = !DILocation(line: 336, column: 5, scope: !372)
!384 = !DILocation(line: 336, scope: !372)
!385 = !DILocation(line: 337, column: 5, scope: !372)
!386 = !DILocation(line: 337, scope: !372)
!387 = !DILocation(line: 339, column: 13, scope: !372)
!388 = !DILocation(line: 341, column: 9, scope: !372)
!389 = !DILocation(line: 342, column: 5, scope: !372)
!390 = !DILocation(line: 342, scope: !372)
!391 = !DILocation(line: 343, column: 5, scope: !372)
!392 = distinct !DISubprogram(name: "json_build_float", linkageName: "json_build_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !393)
!393 = !{!394, !395, !396, !397, !398, !399}
!394 = !DILocalVariable(name: "prefix", scope: !392, file: !1, line: 347, type: !7)
!395 = !DILocalVariable(name: "output", scope: !392, file: !1, line: 348, type: !7)
!396 = !DILocalVariable(name: "flag", scope: !392, file: !1, line: 349, type: !7)
!397 = !DILocalVariable(name: "out", scope: !392, file: !1, line: 350, type: !7)
!398 = !DILocalVariable(name: "formatted", scope: !392, file: !1, line: 354, type: !7)
!399 = !DILocalVariable(name: "new_prefix", scope: !392, file: !1, line: 356, type: !7)
!400 = !DILocation(line: 347, column: 5, scope: !392)
!401 = !DILocation(line: 347, scope: !392)
!402 = !DILocation(line: 348, column: 5, scope: !392)
!403 = !DILocation(line: 348, scope: !392)
!404 = !DILocation(line: 349, column: 5, scope: !392)
!405 = !DILocation(line: 349, scope: !392)
!406 = !DILocation(line: 350, column: 5, scope: !392)
!407 = !DILocation(line: 350, scope: !392)
!408 = !DILocation(line: 352, column: 13, scope: !392)
!409 = !DILocation(line: 354, column: 5, scope: !392)
!410 = !DILocation(line: 354, scope: !392)
!411 = !DILocation(line: 355, column: 9, scope: !392)
!412 = !DILocation(line: 356, column: 5, scope: !392)
!413 = !DILocation(line: 356, scope: !392)
!414 = !DILocation(line: 357, column: 5, scope: !392)
!415 = distinct !DISubprogram(name: "json_build_finish", linkageName: "json_build_finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!416 = !DILocation(line: 361, column: 5, scope: !415)

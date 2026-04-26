; ModuleID = 'bootstrap/stage2/src/checker/precedence.vl'
source_filename = "bootstrap/stage2/src/checker/precedence.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@CAT_NONE = constant i64 0
@CAT_ARITHMETIC = constant i64 1
@CAT_BITWISE = constant i64 2
@CAT_COMPARISON = constant i64 3
@CAT_LOGICAL = constant i64 4
@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+%\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-%\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*%\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+|\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-|\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*|\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<<\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">>\00" }>
@.vstr.17 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.18 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"and\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"or\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"not\00" }>
@.vstr.26 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.28 = internal constant <{ i64, [100 x i8] }> <{ i64 99, [100 x i8] c"ambiguous precedence: mixing arithmetic and bitwise operators; use intermediate variable to clarify\00" }>
@.vstr.29 = internal constant <{ i64, [100 x i8] }> <{ i64 99, [100 x i8] c"ambiguous precedence: mixing bitwise and comparison operators; use intermediate variable to clarify\00" }>
@.vstr.30 = internal constant <{ i64, [97 x i8] }> <{ i64 96, [97 x i8] c"ambiguous precedence: mixing bitwise and logical operators; use intermediate variable to clarify\00" }>
@.vstr.31 = internal constant <{ i64, [103 x i8] }> <{ i64 102, [103 x i8] c"ambiguous precedence: mixing operators from different categories; use intermediate variable to clarify\00" }>

define i64 @operator_category(i64 %0) !dbg !2 {
entry:
  %op = alloca i64, align 8
  store i64 %0, ptr %op, align 8
  %op1 = load i64, ptr %op, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %op1, 255
  %tag.val = call i64 @TokenKind.Plus()
  %match.cmp = icmp eq i64 %tag, %tag.val
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 0, !dbg !6

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !7

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @TokenKind.Minus(), !dbg !7
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !7
  br i1 %match.cmp4, label %match.arm2, label %match.next5, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !8

match.next5:                                      ; preds = %match.next
  %tag.val7 = call i64 @TokenKind.Star(), !dbg !8
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !8
  br i1 %match.cmp8, label %match.arm6, label %match.next9, !dbg !8

match.arm6:                                       ; preds = %match.next5
  ret i64 1, !dbg !9

match.next9:                                      ; preds = %match.next5
  %tag.val11 = call i64 @TokenKind.Slash(), !dbg !9
  %match.cmp12 = icmp eq i64 %tag, %tag.val11, !dbg !9
  br i1 %match.cmp12, label %match.arm10, label %match.next13, !dbg !9

match.arm10:                                      ; preds = %match.next9
  ret i64 1, !dbg !10

match.next13:                                     ; preds = %match.next9
  %tag.val15 = call i64 @TokenKind.Percent(), !dbg !10
  %match.cmp16 = icmp eq i64 %tag, %tag.val15, !dbg !10
  br i1 %match.cmp16, label %match.arm14, label %match.next17, !dbg !10

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !11

match.next17:                                     ; preds = %match.next13
  %tag.val19 = call i64 @TokenKind.PlusPercent(), !dbg !11
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !11
  br i1 %match.cmp20, label %match.arm18, label %match.next21, !dbg !11

match.arm18:                                      ; preds = %match.next17
  ret i64 1, !dbg !12

match.next21:                                     ; preds = %match.next17
  %tag.val23 = call i64 @TokenKind.MinusPercent(), !dbg !12
  %match.cmp24 = icmp eq i64 %tag, %tag.val23, !dbg !12
  br i1 %match.cmp24, label %match.arm22, label %match.next25, !dbg !12

match.arm22:                                      ; preds = %match.next21
  ret i64 1, !dbg !13

match.next25:                                     ; preds = %match.next21
  %tag.val27 = call i64 @TokenKind.StarPercent(), !dbg !13
  %match.cmp28 = icmp eq i64 %tag, %tag.val27, !dbg !13
  br i1 %match.cmp28, label %match.arm26, label %match.next29, !dbg !13

match.arm26:                                      ; preds = %match.next25
  ret i64 1, !dbg !14

match.next29:                                     ; preds = %match.next25
  %tag.val31 = call i64 @TokenKind.PlusPipe(), !dbg !14
  %match.cmp32 = icmp eq i64 %tag, %tag.val31, !dbg !14
  br i1 %match.cmp32, label %match.arm30, label %match.next33, !dbg !14

match.arm30:                                      ; preds = %match.next29
  ret i64 1, !dbg !15

match.next33:                                     ; preds = %match.next29
  %tag.val35 = call i64 @TokenKind.MinusPipe(), !dbg !15
  %match.cmp36 = icmp eq i64 %tag, %tag.val35, !dbg !15
  br i1 %match.cmp36, label %match.arm34, label %match.next37, !dbg !15

match.arm34:                                      ; preds = %match.next33
  ret i64 1, !dbg !16

match.next37:                                     ; preds = %match.next33
  %tag.val39 = call i64 @TokenKind.StarPipe(), !dbg !16
  %match.cmp40 = icmp eq i64 %tag, %tag.val39, !dbg !16
  br i1 %match.cmp40, label %match.arm38, label %match.next41, !dbg !16

match.arm38:                                      ; preds = %match.next37
  ret i64 1, !dbg !17

match.next41:                                     ; preds = %match.next37
  %tag.val43 = call i64 @TokenKind.Amp(), !dbg !17
  %match.cmp44 = icmp eq i64 %tag, %tag.val43, !dbg !17
  br i1 %match.cmp44, label %match.arm42, label %match.next45, !dbg !17

match.arm42:                                      ; preds = %match.next41
  ret i64 2, !dbg !18

match.next45:                                     ; preds = %match.next41
  %tag.val47 = call i64 @TokenKind.Pipe(), !dbg !18
  %match.cmp48 = icmp eq i64 %tag, %tag.val47, !dbg !18
  br i1 %match.cmp48, label %match.arm46, label %match.next49, !dbg !18

match.arm46:                                      ; preds = %match.next45
  ret i64 2, !dbg !19

match.next49:                                     ; preds = %match.next45
  %tag.val51 = call i64 @TokenKind.Caret(), !dbg !19
  %match.cmp52 = icmp eq i64 %tag, %tag.val51, !dbg !19
  br i1 %match.cmp52, label %match.arm50, label %match.next53, !dbg !19

match.arm50:                                      ; preds = %match.next49
  ret i64 2, !dbg !20

match.next53:                                     ; preds = %match.next49
  %tag.val55 = call i64 @TokenKind.Shl(), !dbg !20
  %match.cmp56 = icmp eq i64 %tag, %tag.val55, !dbg !20
  br i1 %match.cmp56, label %match.arm54, label %match.next57, !dbg !20

match.arm54:                                      ; preds = %match.next53
  ret i64 2, !dbg !21

match.next57:                                     ; preds = %match.next53
  %tag.val59 = call i64 @TokenKind.Shr(), !dbg !21
  %match.cmp60 = icmp eq i64 %tag, %tag.val59, !dbg !21
  br i1 %match.cmp60, label %match.arm58, label %match.next61, !dbg !21

match.arm58:                                      ; preds = %match.next57
  ret i64 2, !dbg !22

match.next61:                                     ; preds = %match.next57
  %tag.val63 = call i64 @TokenKind.Tilde(), !dbg !22
  %match.cmp64 = icmp eq i64 %tag, %tag.val63, !dbg !22
  br i1 %match.cmp64, label %match.arm62, label %match.next65, !dbg !22

match.arm62:                                      ; preds = %match.next61
  ret i64 2, !dbg !23

match.next65:                                     ; preds = %match.next61
  %tag.val67 = call i64 @TokenKind.Eq(), !dbg !23
  %match.cmp68 = icmp eq i64 %tag, %tag.val67, !dbg !23
  br i1 %match.cmp68, label %match.arm66, label %match.next69, !dbg !23

match.arm66:                                      ; preds = %match.next65
  ret i64 3, !dbg !24

match.next69:                                     ; preds = %match.next65
  %tag.val71 = call i64 @TokenKind.NotEq(), !dbg !24
  %match.cmp72 = icmp eq i64 %tag, %tag.val71, !dbg !24
  br i1 %match.cmp72, label %match.arm70, label %match.next73, !dbg !24

match.arm70:                                      ; preds = %match.next69
  ret i64 3, !dbg !25

match.next73:                                     ; preds = %match.next69
  %tag.val75 = call i64 @TokenKind.Lt(), !dbg !25
  %match.cmp76 = icmp eq i64 %tag, %tag.val75, !dbg !25
  br i1 %match.cmp76, label %match.arm74, label %match.next77, !dbg !25

match.arm74:                                      ; preds = %match.next73
  ret i64 3, !dbg !26

match.next77:                                     ; preds = %match.next73
  %tag.val79 = call i64 @TokenKind.Gt(), !dbg !26
  %match.cmp80 = icmp eq i64 %tag, %tag.val79, !dbg !26
  br i1 %match.cmp80, label %match.arm78, label %match.next81, !dbg !26

match.arm78:                                      ; preds = %match.next77
  ret i64 3, !dbg !27

match.next81:                                     ; preds = %match.next77
  %tag.val83 = call i64 @TokenKind.LtEq(), !dbg !27
  %match.cmp84 = icmp eq i64 %tag, %tag.val83, !dbg !27
  br i1 %match.cmp84, label %match.arm82, label %match.next85, !dbg !27

match.arm82:                                      ; preds = %match.next81
  ret i64 3, !dbg !28

match.next85:                                     ; preds = %match.next81
  %tag.val87 = call i64 @TokenKind.GtEq(), !dbg !28
  %match.cmp88 = icmp eq i64 %tag, %tag.val87, !dbg !28
  br i1 %match.cmp88, label %match.arm86, label %match.next89, !dbg !28

match.arm86:                                      ; preds = %match.next85
  ret i64 3, !dbg !29

match.next89:                                     ; preds = %match.next85
  %tag.val91 = call i64 @TokenKind.KwAnd(), !dbg !29
  %match.cmp92 = icmp eq i64 %tag, %tag.val91, !dbg !29
  br i1 %match.cmp92, label %match.arm90, label %match.next93, !dbg !29

match.arm90:                                      ; preds = %match.next89
  ret i64 4, !dbg !30

match.next93:                                     ; preds = %match.next89
  %tag.val95 = call i64 @TokenKind.KwOr(), !dbg !30
  %match.cmp96 = icmp eq i64 %tag, %tag.val95, !dbg !30
  br i1 %match.cmp96, label %match.arm94, label %match.next97, !dbg !30

match.arm94:                                      ; preds = %match.next93
  ret i64 4, !dbg !31

match.next97:                                     ; preds = %match.next93
  %tag.val99 = call i64 @TokenKind.KwNot(), !dbg !31
  %match.cmp100 = icmp eq i64 %tag, %tag.val99, !dbg !31
  br i1 %match.cmp100, label %match.arm98, label %match.next101, !dbg !31

match.arm98:                                      ; preds = %match.next97
  ret i64 4, !dbg !32

match.next101:                                    ; preds = %match.next97
  br label %match.arm102, !dbg !32

match.arm102:                                     ; preds = %match.next101
  ret i64 0, !dbg !5
}

declare i64 @TokenKind.Plus()

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.Star()

declare i64 @TokenKind.Slash()

declare i64 @TokenKind.Percent()

declare i64 @TokenKind.PlusPercent()

declare i64 @TokenKind.MinusPercent()

declare i64 @TokenKind.StarPercent()

declare i64 @TokenKind.PlusPipe()

declare i64 @TokenKind.MinusPipe()

declare i64 @TokenKind.StarPipe()

declare i64 @TokenKind.Amp()

declare i64 @TokenKind.Pipe()

declare i64 @TokenKind.Caret()

declare i64 @TokenKind.Shl()

declare i64 @TokenKind.Shr()

declare i64 @TokenKind.Tilde()

declare i64 @TokenKind.Eq()

declare i64 @TokenKind.NotEq()

declare i64 @TokenKind.Lt()

declare i64 @TokenKind.Gt()

declare i64 @TokenKind.LtEq()

declare i64 @TokenKind.GtEq()

declare i64 @TokenKind.KwAnd()

declare i64 @TokenKind.KwOr()

declare i64 @TokenKind.KwNot()

define ptr @op_name(i64 %0) !dbg !33 {
entry:
  %op = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %op, align 8, !dbg !6
  %op1 = load i64, ptr %op, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %op1, 255, !dbg !6
  %tag.val = call i64 @TokenKind.Plus(), !dbg !6
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !35

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !36

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @TokenKind.Minus(), !dbg !36
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !36
  br i1 %match.cmp4, label %match.arm2, label %match.next5, !dbg !36

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !37

match.next5:                                      ; preds = %match.next
  %tag.val7 = call i64 @TokenKind.Star(), !dbg !37
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !37
  br i1 %match.cmp8, label %match.arm6, label %match.next9, !dbg !37

match.arm6:                                       ; preds = %match.next5
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !38

match.next9:                                      ; preds = %match.next5
  %tag.val11 = call i64 @TokenKind.Slash(), !dbg !38
  %match.cmp12 = icmp eq i64 %tag, %tag.val11, !dbg !38
  br i1 %match.cmp12, label %match.arm10, label %match.next13, !dbg !38

match.arm10:                                      ; preds = %match.next9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next13:                                     ; preds = %match.next9
  %tag.val15 = call i64 @TokenKind.Percent(), !dbg !39
  %match.cmp16 = icmp eq i64 %tag, %tag.val15, !dbg !39
  br i1 %match.cmp16, label %match.arm14, label %match.next17, !dbg !39

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !40

match.next17:                                     ; preds = %match.next13
  %tag.val19 = call i64 @TokenKind.PlusPercent(), !dbg !40
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !40
  br i1 %match.cmp20, label %match.arm18, label %match.next21, !dbg !40

match.arm18:                                      ; preds = %match.next17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !41

match.next21:                                     ; preds = %match.next17
  %tag.val23 = call i64 @TokenKind.MinusPercent(), !dbg !41
  %match.cmp24 = icmp eq i64 %tag, %tag.val23, !dbg !41
  br i1 %match.cmp24, label %match.arm22, label %match.next25, !dbg !41

match.arm22:                                      ; preds = %match.next21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !42

match.next25:                                     ; preds = %match.next21
  %tag.val27 = call i64 @TokenKind.StarPercent(), !dbg !42
  %match.cmp28 = icmp eq i64 %tag, %tag.val27, !dbg !42
  br i1 %match.cmp28, label %match.arm26, label %match.next29, !dbg !42

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !43

match.next29:                                     ; preds = %match.next25
  %tag.val31 = call i64 @TokenKind.PlusPipe(), !dbg !43
  %match.cmp32 = icmp eq i64 %tag, %tag.val31, !dbg !43
  br i1 %match.cmp32, label %match.arm30, label %match.next33, !dbg !43

match.arm30:                                      ; preds = %match.next29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !44

match.next33:                                     ; preds = %match.next29
  %tag.val35 = call i64 @TokenKind.MinusPipe(), !dbg !44
  %match.cmp36 = icmp eq i64 %tag, %tag.val35, !dbg !44
  br i1 %match.cmp36, label %match.arm34, label %match.next37, !dbg !44

match.arm34:                                      ; preds = %match.next33
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !45

match.next37:                                     ; preds = %match.next33
  %tag.val39 = call i64 @TokenKind.StarPipe(), !dbg !45
  %match.cmp40 = icmp eq i64 %tag, %tag.val39, !dbg !45
  br i1 %match.cmp40, label %match.arm38, label %match.next41, !dbg !45

match.arm38:                                      ; preds = %match.next37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !46

match.next41:                                     ; preds = %match.next37
  %tag.val43 = call i64 @TokenKind.Amp(), !dbg !46
  %match.cmp44 = icmp eq i64 %tag, %tag.val43, !dbg !46
  br i1 %match.cmp44, label %match.arm42, label %match.next45, !dbg !46

match.arm42:                                      ; preds = %match.next41
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !47

match.next45:                                     ; preds = %match.next41
  %tag.val47 = call i64 @TokenKind.Pipe(), !dbg !47
  %match.cmp48 = icmp eq i64 %tag, %tag.val47, !dbg !47
  br i1 %match.cmp48, label %match.arm46, label %match.next49, !dbg !47

match.arm46:                                      ; preds = %match.next45
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !48

match.next49:                                     ; preds = %match.next45
  %tag.val51 = call i64 @TokenKind.Caret(), !dbg !48
  %match.cmp52 = icmp eq i64 %tag, %tag.val51, !dbg !48
  br i1 %match.cmp52, label %match.arm50, label %match.next53, !dbg !48

match.arm50:                                      ; preds = %match.next49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !49

match.next53:                                     ; preds = %match.next49
  %tag.val55 = call i64 @TokenKind.Tilde(), !dbg !49
  %match.cmp56 = icmp eq i64 %tag, %tag.val55, !dbg !49
  br i1 %match.cmp56, label %match.arm54, label %match.next57, !dbg !49

match.arm54:                                      ; preds = %match.next53
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !50

match.next57:                                     ; preds = %match.next53
  %tag.val59 = call i64 @TokenKind.Shl(), !dbg !50
  %match.cmp60 = icmp eq i64 %tag, %tag.val59, !dbg !50
  br i1 %match.cmp60, label %match.arm58, label %match.next61, !dbg !50

match.arm58:                                      ; preds = %match.next57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !51

match.next61:                                     ; preds = %match.next57
  %tag.val63 = call i64 @TokenKind.Shr(), !dbg !51
  %match.cmp64 = icmp eq i64 %tag, %tag.val63, !dbg !51
  br i1 %match.cmp64, label %match.arm62, label %match.next65, !dbg !51

match.arm62:                                      ; preds = %match.next61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !52

match.next65:                                     ; preds = %match.next61
  %tag.val67 = call i64 @TokenKind.Eq(), !dbg !52
  %match.cmp68 = icmp eq i64 %tag, %tag.val67, !dbg !52
  br i1 %match.cmp68, label %match.arm66, label %match.next69, !dbg !52

match.arm66:                                      ; preds = %match.next65
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !53

match.next69:                                     ; preds = %match.next65
  %tag.val71 = call i64 @TokenKind.NotEq(), !dbg !53
  %match.cmp72 = icmp eq i64 %tag, %tag.val71, !dbg !53
  br i1 %match.cmp72, label %match.arm70, label %match.next73, !dbg !53

match.arm70:                                      ; preds = %match.next69
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !54

match.next73:                                     ; preds = %match.next69
  %tag.val75 = call i64 @TokenKind.Lt(), !dbg !54
  %match.cmp76 = icmp eq i64 %tag, %tag.val75, !dbg !54
  br i1 %match.cmp76, label %match.arm74, label %match.next77, !dbg !54

match.arm74:                                      ; preds = %match.next73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !55

match.next77:                                     ; preds = %match.next73
  %tag.val79 = call i64 @TokenKind.Gt(), !dbg !55
  %match.cmp80 = icmp eq i64 %tag, %tag.val79, !dbg !55
  br i1 %match.cmp80, label %match.arm78, label %match.next81, !dbg !55

match.arm78:                                      ; preds = %match.next77
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !56

match.next81:                                     ; preds = %match.next77
  %tag.val83 = call i64 @TokenKind.LtEq(), !dbg !56
  %match.cmp84 = icmp eq i64 %tag, %tag.val83, !dbg !56
  br i1 %match.cmp84, label %match.arm82, label %match.next85, !dbg !56

match.arm82:                                      ; preds = %match.next81
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !57

match.next85:                                     ; preds = %match.next81
  %tag.val87 = call i64 @TokenKind.GtEq(), !dbg !57
  %match.cmp88 = icmp eq i64 %tag, %tag.val87, !dbg !57
  br i1 %match.cmp88, label %match.arm86, label %match.next89, !dbg !57

match.arm86:                                      ; preds = %match.next85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !58

match.next89:                                     ; preds = %match.next85
  %tag.val91 = call i64 @TokenKind.KwAnd(), !dbg !58
  %match.cmp92 = icmp eq i64 %tag, %tag.val91, !dbg !58
  br i1 %match.cmp92, label %match.arm90, label %match.next93, !dbg !58

match.arm90:                                      ; preds = %match.next89
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !59

match.next93:                                     ; preds = %match.next89
  %tag.val95 = call i64 @TokenKind.KwOr(), !dbg !59
  %match.cmp96 = icmp eq i64 %tag, %tag.val95, !dbg !59
  br i1 %match.cmp96, label %match.arm94, label %match.next97, !dbg !59

match.arm94:                                      ; preds = %match.next93
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !60

match.next97:                                     ; preds = %match.next93
  %tag.val99 = call i64 @TokenKind.KwNot(), !dbg !60
  %match.cmp100 = icmp eq i64 %tag, %tag.val99, !dbg !60
  br i1 %match.cmp100, label %match.arm98, label %match.next101, !dbg !60

match.arm98:                                      ; preds = %match.next97
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !61

match.next101:                                    ; preds = %match.next97
  br label %match.arm102, !dbg !61

match.arm102:                                     ; preds = %match.next101
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !34
}

define internal i1 @is_arithmetic_bitwise_mix(i64 %0, i64 %1) !dbg !62 {
entry:
  %a = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %a, align 8, !dbg !35
  %b = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %b, align 8, !dbg !35
  %a1 = load i64, ptr %a, align 8, !dbg !35
  %eq = icmp eq i64 %a1, 1, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %and.l = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !35

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !35
  %eq3 = icmp eq i64 %b2, 2, !dbg !35
  %eq.i644 = zext i1 %eq3 to i64, !dbg !35
  %and.r = trunc i64 %eq.i644 to i1, !dbg !35
  br label %and.merge, !dbg !35

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i644, %and.rhs ], !dbg !35
  %cond = trunc i64 %and to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !63

else:                                             ; preds = %and.merge
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %a5 = load i64, ptr %a, align 8, !dbg !63
  %eq6 = icmp eq i64 %a5, 2, !dbg !63
  %eq.i647 = zext i1 %eq6 to i64, !dbg !63
  %and.l8 = trunc i64 %eq.i647 to i1, !dbg !63
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !63

and.rhs9:                                         ; preds = %merge
  %b11 = load i64, ptr %b, align 8, !dbg !63
  %eq12 = icmp eq i64 %b11, 1, !dbg !63
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !63
  %and.r14 = trunc i64 %eq.i6413 to i1, !dbg !63
  br label %and.merge10, !dbg !63

and.merge10:                                      ; preds = %and.rhs9, %merge
  %and15 = phi i64 [ 0, %merge ], [ %eq.i6413, %and.rhs9 ], !dbg !63
  %cond16 = trunc i64 %and15 to i1, !dbg !63
  br i1 %cond16, label %then17, label %else18, !dbg !63

then17:                                           ; preds = %and.merge10
  ret i1 true, !dbg !64

else18:                                           ; preds = %and.merge10
  br label %merge19, !dbg !64

merge19:                                          ; preds = %else18
  ret i1 false, !dbg !65
}

define internal i1 @is_bitwise_comparison_mix(i64 %0, i64 %1) !dbg !66 {
entry:
  %a = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %a, align 8, !dbg !65
  %b = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %b, align 8, !dbg !65
  %a1 = load i64, ptr %a, align 8, !dbg !65
  %eq = icmp eq i64 %a1, 2, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %and.l = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !65

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !65
  %eq3 = icmp eq i64 %b2, 3, !dbg !65
  %eq.i644 = zext i1 %eq3 to i64, !dbg !65
  %and.r = trunc i64 %eq.i644 to i1, !dbg !65
  br label %and.merge, !dbg !65

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i644, %and.rhs ], !dbg !65
  %cond = trunc i64 %and to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !67

else:                                             ; preds = %and.merge
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %a5 = load i64, ptr %a, align 8, !dbg !67
  %eq6 = icmp eq i64 %a5, 3, !dbg !67
  %eq.i647 = zext i1 %eq6 to i64, !dbg !67
  %and.l8 = trunc i64 %eq.i647 to i1, !dbg !67
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !67

and.rhs9:                                         ; preds = %merge
  %b11 = load i64, ptr %b, align 8, !dbg !67
  %eq12 = icmp eq i64 %b11, 2, !dbg !67
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !67
  %and.r14 = trunc i64 %eq.i6413 to i1, !dbg !67
  br label %and.merge10, !dbg !67

and.merge10:                                      ; preds = %and.rhs9, %merge
  %and15 = phi i64 [ 0, %merge ], [ %eq.i6413, %and.rhs9 ], !dbg !67
  %cond16 = trunc i64 %and15 to i1, !dbg !67
  br i1 %cond16, label %then17, label %else18, !dbg !67

then17:                                           ; preds = %and.merge10
  ret i1 true, !dbg !68

else18:                                           ; preds = %and.merge10
  br label %merge19, !dbg !68

merge19:                                          ; preds = %else18
  ret i1 false, !dbg !69
}

define internal i1 @is_bitwise_logical_mix(i64 %0, i64 %1) !dbg !70 {
entry:
  %a = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %a, align 8, !dbg !69
  %b = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %b, align 8, !dbg !69
  %a1 = load i64, ptr %a, align 8, !dbg !69
  %eq = icmp eq i64 %a1, 2, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %and.l = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !69

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !69
  %eq3 = icmp eq i64 %b2, 4, !dbg !69
  %eq.i644 = zext i1 %eq3 to i64, !dbg !69
  %and.r = trunc i64 %eq.i644 to i1, !dbg !69
  br label %and.merge, !dbg !69

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i644, %and.rhs ], !dbg !69
  %cond = trunc i64 %and to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !71

else:                                             ; preds = %and.merge
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %a5 = load i64, ptr %a, align 8, !dbg !71
  %eq6 = icmp eq i64 %a5, 4, !dbg !71
  %eq.i647 = zext i1 %eq6 to i64, !dbg !71
  %and.l8 = trunc i64 %eq.i647 to i1, !dbg !71
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !71

and.rhs9:                                         ; preds = %merge
  %b11 = load i64, ptr %b, align 8, !dbg !71
  %eq12 = icmp eq i64 %b11, 2, !dbg !71
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !71
  %and.r14 = trunc i64 %eq.i6413 to i1, !dbg !71
  br label %and.merge10, !dbg !71

and.merge10:                                      ; preds = %and.rhs9, %merge
  %and15 = phi i64 [ 0, %merge ], [ %eq.i6413, %and.rhs9 ], !dbg !71
  %cond16 = trunc i64 %and15 to i1, !dbg !71
  br i1 %cond16, label %then17, label %else18, !dbg !71

then17:                                           ; preds = %and.merge10
  ret i1 true, !dbg !72

else18:                                           ; preds = %and.merge10
  br label %merge19, !dbg !72

merge19:                                          ; preds = %else18
  ret i1 false, !dbg !73
}

define internal i1 @is_forbidden_mix(i64 %0, i64 %1) !dbg !74 {
entry:
  %a = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %a, align 8, !dbg !73
  %b = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %b, align 8, !dbg !73
  %a1 = load i64, ptr %a, align 8, !dbg !73
  %b2 = load i64, ptr %b, align 8, !dbg !73
  %call = call i1 @is_arithmetic_bitwise_mix(i64 %a1, i64 %b2), !dbg !73
  %p.nat = zext i1 %call to i64, !dbg !73
  %cond = trunc i64 %p.nat to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i1 true, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %a3 = load i64, ptr %a, align 8, !dbg !75
  %b4 = load i64, ptr %b, align 8, !dbg !75
  %call5 = call i1 @is_bitwise_comparison_mix(i64 %a3, i64 %b4), !dbg !75
  %p.nat6 = zext i1 %call5 to i64, !dbg !75
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !75
  br i1 %cond7, label %then8, label %else9, !dbg !75

then8:                                            ; preds = %merge
  ret i1 true, !dbg !76

else9:                                            ; preds = %merge
  br label %merge10, !dbg !76

merge10:                                          ; preds = %else9
  %a11 = load i64, ptr %a, align 8, !dbg !76
  %b12 = load i64, ptr %b, align 8, !dbg !76
  %call13 = call i1 @is_bitwise_logical_mix(i64 %a11, i64 %b12), !dbg !76
  %p.nat14 = zext i1 %call13 to i64, !dbg !76
  %cond15 = trunc i64 %p.nat14 to i1, !dbg !76
  br i1 %cond15, label %then16, label %else17, !dbg !76

then16:                                           ; preds = %merge10
  ret i1 true, !dbg !77

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !77

merge18:                                          ; preds = %else17
  ret i1 false, !dbg !78
}

define internal ptr @mixed_precedence_message(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !79 {
entry:
  %parent_op = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %parent_op, align 8, !dbg !78
  %parent_cat = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %parent_cat, align 8, !dbg !78
  %child_op = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %child_op, align 8, !dbg !78
  %child_cat = alloca i64, align 8, !dbg !78
  store i64 %3, ptr %child_cat, align 8, !dbg !78
  %parent_cat1 = load i64, ptr %parent_cat, align 8, !dbg !78
  %child_cat2 = load i64, ptr %child_cat, align 8, !dbg !78
  %call = call i1 @is_arithmetic_bitwise_mix(i64 %parent_cat1, i64 %child_cat2), !dbg !78
  %p.nat = zext i1 %call to i64, !dbg !78
  %cond = trunc i64 %p.nat to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [100 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %parent_cat3 = load i64, ptr %parent_cat, align 8, !dbg !80
  %child_cat4 = load i64, ptr %child_cat, align 8, !dbg !80
  %call5 = call i1 @is_bitwise_comparison_mix(i64 %parent_cat3, i64 %child_cat4), !dbg !80
  %p.nat6 = zext i1 %call5 to i64, !dbg !80
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !80
  br i1 %cond7, label %then8, label %else9, !dbg !80

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [100 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !81

else9:                                            ; preds = %merge
  br label %merge10, !dbg !81

merge10:                                          ; preds = %else9
  %parent_cat11 = load i64, ptr %parent_cat, align 8, !dbg !81
  %child_cat12 = load i64, ptr %child_cat, align 8, !dbg !81
  %call13 = call i1 @is_bitwise_logical_mix(i64 %parent_cat11, i64 %child_cat12), !dbg !81
  %p.nat14 = zext i1 %call13 to i64, !dbg !81
  %cond15 = trunc i64 %p.nat14 to i1, !dbg !81
  br i1 %cond15, label %then16, label %else17, !dbg !81

then16:                                           ; preds = %merge10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [97 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !82

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !82

merge18:                                          ; preds = %else17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [103 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !83
}

define void @Checker.check_mixed_precedence(ptr %0, ptr %1) !dbg !84 {
entry:
  %self = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %self, align 8, !dbg !83
  %b = alloca ptr, align 8, !dbg !83
  store ptr %1, ptr %b, align 8, !dbg !83
  %b1 = load i64, ptr %b, align 8, !dbg !88
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !88
  %fget = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr), !dbg !88
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !88
  %call = call i64 @operator_category(ptr %a.ptr), !dbg !88
  %parent_cat = alloca i64, align 8, !dbg !88
  store i64 %call, ptr %parent_cat, align 8, !dbg !88
    #dbg_declare(ptr %parent_cat, !86, !DIExpression(), !89)
  %eq = icmp eq i64 %call, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  ret void, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !90
  %b3 = load i64, ptr %b, align 8, !dbg !90
  %xm.ptr4 = inttoptr i64 %b3 to ptr, !dbg !90
  %fget5 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr4), !dbg !90
  %b6 = load i64, ptr %b, align 8, !dbg !90
  %xm.ptr7 = inttoptr i64 %b6 to ptr, !dbg !90
  %fget8 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr7), !dbg !90
  %b9 = load i64, ptr %b, align 8, !dbg !90
  %xm.ptr10 = inttoptr i64 %b9 to ptr, !dbg !90
  %fget11 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr10), !dbg !90
  %a.ptr12 = inttoptr i64 %self2 to ptr, !dbg !90
  %a.ptr13 = inttoptr i64 %fget5 to ptr, !dbg !90
  %a.ptr14 = inttoptr i64 %fget8 to ptr, !dbg !90
  %a.ptr15 = inttoptr i64 %fget11 to ptr, !dbg !90
  call void @Checker.check_mixed_precedence_child(ptr %a.ptr12, ptr %a.ptr13, ptr %a.ptr14, i64 %call, ptr %a.ptr15), !dbg !90
  %self16 = load i64, ptr %self, align 8, !dbg !90
  %b17 = load i64, ptr %b, align 8, !dbg !90
  %xm.ptr18 = inttoptr i64 %b17 to ptr, !dbg !90
  %fget19 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr18), !dbg !90
  %b20 = load i64, ptr %b, align 8, !dbg !90
  %xm.ptr21 = inttoptr i64 %b20 to ptr, !dbg !90
  %fget22 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr21), !dbg !90
  %b23 = load i64, ptr %b, align 8, !dbg !90
  %xm.ptr24 = inttoptr i64 %b23 to ptr, !dbg !90
  %fget25 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr24), !dbg !90
  %a.ptr26 = inttoptr i64 %self16 to ptr, !dbg !90
  %a.ptr27 = inttoptr i64 %fget19 to ptr, !dbg !90
  %a.ptr28 = inttoptr i64 %fget22 to ptr, !dbg !90
  %a.ptr29 = inttoptr i64 %fget25 to ptr, !dbg !90
  call void @Checker.check_mixed_precedence_child(ptr %a.ptr26, ptr %a.ptr27, ptr %a.ptr28, i64 %call, ptr %a.ptr29), !dbg !90
  ret void, !dbg !90
}

declare i64 @BinaryExpr.__field_get_op(i64)

define void @Checker.check_mixed_precedence_child(ptr %0, i64 %1, i64 %2, i64 %3, ptr %4) !dbg !91 {
entry:
  %self = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %self, align 8, !dbg !90
  %pos = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %pos, align 8, !dbg !90
  %parent_op = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %parent_op, align 8, !dbg !90
  %parent_cat = alloca i64, align 8, !dbg !90
  store i64 %3, ptr %parent_cat, align 8, !dbg !90
  %child_expr = alloca ptr, align 8, !dbg !90
  store ptr %4, ptr %child_expr, align 8, !dbg !90
  %child_expr1 = load ptr, ptr %child_expr, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %child_expr1 to i64, !dbg !90
  %match.res = alloca i64, align 8, !dbg !90
  store i64 0, ptr %match.res, align 8, !dbg !90
  %is.null = icmp eq i64 %v.i64, 0, !dbg !90
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !90

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !90
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !90
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !90
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !90
  br label %tag.done, !dbg !90

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !90
  br label %tag.done, !dbg !90

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !90
  %ctor.ptr = call ptr @Expr.Binary(), !dbg !90
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !90
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !90
  %ctag = zext i8 %ctag.i8 to i64, !dbg !90
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !90
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !90

match.end:                                        ; preds = %match.arm25, %merge14
  %match.val = load i64, ptr %match.res, align 8, !dbg !94
  ret void, !dbg !94

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !90
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !90
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !90
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !95
  %fget = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr), !dbg !95
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !95
  %call = call i64 @operator_category(ptr %a.ptr), !dbg !95
  %child_cat = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %child_cat, align 8, !dbg !95
    #dbg_declare(ptr %child_cat, !93, !DIExpression(), !96)
  %eq = icmp eq i64 %call, 0, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

match.next:                                       ; preds = %tag.done
  br label %match.arm25, !dbg !94

then:                                             ; preds = %match.arm
  ret void, !dbg !97

else:                                             ; preds = %match.arm
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %parent_cat2 = load i64, ptr %parent_cat, align 8, !dbg !97
  %eq3 = icmp eq i64 %call, %parent_cat2, !dbg !97
  %eq.i644 = zext i1 %eq3 to i64, !dbg !97
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !97
  br i1 %cond5, label %then6, label %else7, !dbg !97

then6:                                            ; preds = %merge
  ret void, !dbg !98

else7:                                            ; preds = %merge
  br label %merge8, !dbg !98

merge8:                                           ; preds = %else7
  %parent_cat9 = load i64, ptr %parent_cat, align 8, !dbg !98
  %call10 = call i1 @is_forbidden_mix(i64 %parent_cat9, i64 %call), !dbg !98
  %p.nat = zext i1 %call10 to i64, !dbg !98
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !98
  %not = zext i1 %not.cmp to i64, !dbg !98
  %cond11 = trunc i64 %not to i1, !dbg !98
  br i1 %cond11, label %then12, label %else13, !dbg !98

then12:                                           ; preds = %merge8
  ret void, !dbg !94

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !94

merge14:                                          ; preds = %else13
  %self15 = load i64, ptr %self, align 8, !dbg !94
  %pos16 = load i64, ptr %pos, align 8, !dbg !94
  %parent_op17 = load i64, ptr %parent_op, align 8, !dbg !94
  %parent_cat18 = load i64, ptr %parent_cat, align 8, !dbg !94
  %xm.ptr19 = inttoptr i64 %payload to ptr, !dbg !94
  %fget20 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr19), !dbg !94
  %a.ptr21 = inttoptr i64 %parent_op17 to ptr, !dbg !94
  %a.ptr22 = inttoptr i64 %fget20 to ptr, !dbg !94
  %call23 = call ptr @mixed_precedence_message(ptr %a.ptr21, i64 %parent_cat18, ptr %a.ptr22, i64 %call), !dbg !94
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !94
  %call24 = call i64 @Checker.error(i64 %self15, i64 %pos16, i64 %r.nat), !dbg !94
  store i64 %call24, ptr %match.res, align 8, !dbg !94
  br label %match.end, !dbg !94

match.arm25:                                      ; preds = %match.next
  br label %match.end, !dbg !94
}

declare i64 @BinaryExpr.__field_get_op_pos(i64)

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare ptr @Expr.Binary(i64)

declare i64 @Checker.error(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/precedence.vl", directory: ".")
!2 = distinct !DISubprogram(name: "operator_category", linkageName: "operator_category", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 42, column: 16, scope: !2)
!6 = !DILocation(line: 44, column: 5, scope: !2)
!7 = !DILocation(line: 16, column: 29, scope: !2)
!8 = !DILocation(line: 17, column: 30, scope: !2)
!9 = !DILocation(line: 18, column: 29, scope: !2)
!10 = !DILocation(line: 19, column: 30, scope: !2)
!11 = !DILocation(line: 20, column: 32, scope: !2)
!12 = !DILocation(line: 21, column: 36, scope: !2)
!13 = !DILocation(line: 22, column: 37, scope: !2)
!14 = !DILocation(line: 23, column: 36, scope: !2)
!15 = !DILocation(line: 24, column: 33, scope: !2)
!16 = !DILocation(line: 25, column: 34, scope: !2)
!17 = !DILocation(line: 26, column: 33, scope: !2)
!18 = !DILocation(line: 27, column: 28, scope: !2)
!19 = !DILocation(line: 28, column: 29, scope: !2)
!20 = !DILocation(line: 29, column: 30, scope: !2)
!21 = !DILocation(line: 30, column: 28, scope: !2)
!22 = !DILocation(line: 31, column: 28, scope: !2)
!23 = !DILocation(line: 32, column: 30, scope: !2)
!24 = !DILocation(line: 33, column: 27, scope: !2)
!25 = !DILocation(line: 34, column: 30, scope: !2)
!26 = !DILocation(line: 35, column: 27, scope: !2)
!27 = !DILocation(line: 36, column: 27, scope: !2)
!28 = !DILocation(line: 37, column: 29, scope: !2)
!29 = !DILocation(line: 38, column: 29, scope: !2)
!30 = !DILocation(line: 39, column: 30, scope: !2)
!31 = !DILocation(line: 40, column: 29, scope: !2)
!32 = !DILocation(line: 41, column: 30, scope: !2)
!33 = distinct !DISubprogram(name: "op_name", linkageName: "op_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 75, column: 16, scope: !33)
!35 = !DILocation(line: 77, column: 5, scope: !33)
!36 = !DILocation(line: 49, column: 29, scope: !33)
!37 = !DILocation(line: 50, column: 30, scope: !33)
!38 = !DILocation(line: 51, column: 29, scope: !33)
!39 = !DILocation(line: 52, column: 30, scope: !33)
!40 = !DILocation(line: 53, column: 32, scope: !33)
!41 = !DILocation(line: 54, column: 36, scope: !33)
!42 = !DILocation(line: 55, column: 37, scope: !33)
!43 = !DILocation(line: 56, column: 36, scope: !33)
!44 = !DILocation(line: 57, column: 33, scope: !33)
!45 = !DILocation(line: 58, column: 34, scope: !33)
!46 = !DILocation(line: 59, column: 33, scope: !33)
!47 = !DILocation(line: 60, column: 28, scope: !33)
!48 = !DILocation(line: 61, column: 29, scope: !33)
!49 = !DILocation(line: 62, column: 30, scope: !33)
!50 = !DILocation(line: 63, column: 30, scope: !33)
!51 = !DILocation(line: 64, column: 28, scope: !33)
!52 = !DILocation(line: 65, column: 28, scope: !33)
!53 = !DILocation(line: 66, column: 27, scope: !33)
!54 = !DILocation(line: 67, column: 30, scope: !33)
!55 = !DILocation(line: 68, column: 27, scope: !33)
!56 = !DILocation(line: 69, column: 27, scope: !33)
!57 = !DILocation(line: 70, column: 29, scope: !33)
!58 = !DILocation(line: 71, column: 29, scope: !33)
!59 = !DILocation(line: 72, column: 30, scope: !33)
!60 = !DILocation(line: 73, column: 29, scope: !33)
!61 = !DILocation(line: 74, column: 30, scope: !33)
!62 = distinct !DISubprogram(name: "is_arithmetic_bitwise_mix", linkageName: "is_arithmetic_bitwise_mix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 81, column: 51, scope: !62)
!64 = !DILocation(line: 82, column: 51, scope: !62)
!65 = !DILocation(line: 83, column: 5, scope: !62)
!66 = distinct !DISubprogram(name: "is_bitwise_comparison_mix", linkageName: "is_bitwise_comparison_mix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 87, column: 51, scope: !66)
!68 = !DILocation(line: 88, column: 51, scope: !66)
!69 = !DILocation(line: 89, column: 5, scope: !66)
!70 = distinct !DISubprogram(name: "is_bitwise_logical_mix", linkageName: "is_bitwise_logical_mix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 93, column: 48, scope: !70)
!72 = !DILocation(line: 94, column: 48, scope: !70)
!73 = !DILocation(line: 95, column: 5, scope: !70)
!74 = distinct !DISubprogram(name: "is_forbidden_mix", linkageName: "is_forbidden_mix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 99, column: 42, scope: !74)
!76 = !DILocation(line: 100, column: 42, scope: !74)
!77 = !DILocation(line: 101, column: 39, scope: !74)
!78 = !DILocation(line: 102, column: 5, scope: !74)
!79 = distinct !DISubprogram(name: "mixed_precedence_message", linkageName: "mixed_precedence_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 109, column: 9, scope: !79)
!81 = !DILocation(line: 113, column: 9, scope: !79)
!82 = !DILocation(line: 117, column: 9, scope: !79)
!83 = !DILocation(line: 120, column: 5, scope: !79)
!84 = distinct !DISubprogram(name: "Checker.check_mixed_precedence", linkageName: "Checker.check_mixed_precedence", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86}
!86 = !DILocalVariable(name: "parent_cat", scope: !84, file: !1, line: 125, type: !87)
!87 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!88 = !DILocation(line: 125, column: 9, scope: !84)
!89 = !DILocation(line: 125, scope: !84)
!90 = !DILocation(line: 127, column: 13, scope: !84)
!91 = distinct !DISubprogram(name: "Checker.check_mixed_precedence_child", linkageName: "Checker.check_mixed_precedence_child", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93}
!93 = !DILocalVariable(name: "child_cat", scope: !91, file: !1, line: 143, type: !87)
!94 = !DILocation(line: 151, column: 21, scope: !91)
!95 = !DILocation(line: 143, column: 17, scope: !91)
!96 = !DILocation(line: 143, scope: !91)
!97 = !DILocation(line: 145, column: 21, scope: !91)
!98 = !DILocation(line: 148, column: 21, scope: !91)

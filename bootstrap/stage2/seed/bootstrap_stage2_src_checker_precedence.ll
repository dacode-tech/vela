; ModuleID = 'bootstrap/stage2/src/checker/precedence.vl'
source_filename = "bootstrap/stage2/src/checker/precedence.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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
  %op1 = load i64, ptr %op, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %op1, 255
  %match.cmp = icmp eq i64 %tag, 73
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 0, !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 74, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 75, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 76, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 77, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !15

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 98, !dbg !15
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !16

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 99, !dbg !16
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !16

match.arm17:                                      ; preds = %match.next16
  ret i64 1, !dbg !17

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 100, !dbg !17
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !17

match.arm20:                                      ; preds = %match.next19
  ret i64 1, !dbg !18

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 101, !dbg !18
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !18

match.arm23:                                      ; preds = %match.next22
  ret i64 1, !dbg !19

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 102, !dbg !19
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !19

match.arm26:                                      ; preds = %match.next25
  ret i64 1, !dbg !20

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 103, !dbg !20
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !20

match.arm29:                                      ; preds = %match.next28
  ret i64 1, !dbg !21

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 78, !dbg !21
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !21

match.arm32:                                      ; preds = %match.next31
  ret i64 2, !dbg !22

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 79, !dbg !22
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !22

match.arm35:                                      ; preds = %match.next34
  ret i64 2, !dbg !23

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 80, !dbg !23
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !23

match.arm38:                                      ; preds = %match.next37
  ret i64 2, !dbg !24

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 82, !dbg !24
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !24

match.arm41:                                      ; preds = %match.next40
  ret i64 2, !dbg !25

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 83, !dbg !25
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !25

match.arm44:                                      ; preds = %match.next43
  ret i64 2, !dbg !26

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 81, !dbg !26
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !26

match.arm47:                                      ; preds = %match.next46
  ret i64 2, !dbg !27

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 67, !dbg !27
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !27

match.arm50:                                      ; preds = %match.next49
  ret i64 3, !dbg !28

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 68, !dbg !28
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !28

match.arm53:                                      ; preds = %match.next52
  ret i64 3, !dbg !29

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 69, !dbg !29
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !29

match.arm56:                                      ; preds = %match.next55
  ret i64 3, !dbg !30

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 70, !dbg !30
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !30

match.arm59:                                      ; preds = %match.next58
  ret i64 3, !dbg !31

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 71, !dbg !31
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !31

match.arm62:                                      ; preds = %match.next61
  ret i64 3, !dbg !32

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 72, !dbg !32
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !32

match.arm65:                                      ; preds = %match.next64
  ret i64 3, !dbg !33

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 30, !dbg !33
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !33

match.arm68:                                      ; preds = %match.next67
  ret i64 4, !dbg !34

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 31, !dbg !34
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !34

match.arm71:                                      ; preds = %match.next70
  ret i64 4, !dbg !35

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 32, !dbg !35
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !35

match.arm74:                                      ; preds = %match.next73
  ret i64 4, !dbg !36

match.next76:                                     ; preds = %match.next73
  br label %match.arm77, !dbg !36

match.arm77:                                      ; preds = %match.next76
  ret i64 0, !dbg !9
}

define i64 @op_name(i64 %0) !dbg !37 {
entry:
  %op = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %op, align 8, !dbg !10
  %op1 = load i64, ptr %op, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %op1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 73, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !39

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !40

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 74, !dbg !40
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !40

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !41

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 75, !dbg !41
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !41

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !42

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 76, !dbg !42
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !42

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !43

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 77, !dbg !43
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !43

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !44

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 98, !dbg !44
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !44

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !45

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 99, !dbg !45
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !45

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !46

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 100, !dbg !46
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !46

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !47

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 101, !dbg !47
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !47

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !48

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 102, !dbg !48
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !48

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !49

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 103, !dbg !49
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !49

match.arm29:                                      ; preds = %match.next28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !50

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 78, !dbg !50
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !50

match.arm32:                                      ; preds = %match.next31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !51

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 79, !dbg !51
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !51

match.arm35:                                      ; preds = %match.next34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !52

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 80, !dbg !52
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !52

match.arm38:                                      ; preds = %match.next37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !53

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 81, !dbg !53
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !53

match.arm41:                                      ; preds = %match.next40
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !54

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 82, !dbg !54
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !54

match.arm44:                                      ; preds = %match.next43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !55

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 83, !dbg !55
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !55

match.arm47:                                      ; preds = %match.next46
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !56

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 67, !dbg !56
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !56

match.arm50:                                      ; preds = %match.next49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !57

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 68, !dbg !57
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !57

match.arm53:                                      ; preds = %match.next52
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !58

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 69, !dbg !58
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !58

match.arm56:                                      ; preds = %match.next55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !59

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 70, !dbg !59
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !59

match.arm59:                                      ; preds = %match.next58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !60

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 71, !dbg !60
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !60

match.arm62:                                      ; preds = %match.next61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !61

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 72, !dbg !61
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !61

match.arm65:                                      ; preds = %match.next64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !62

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 30, !dbg !62
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !62

match.arm68:                                      ; preds = %match.next67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !63

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 31, !dbg !63
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !63

match.arm71:                                      ; preds = %match.next70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !64

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 32, !dbg !64
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !64

match.arm74:                                      ; preds = %match.next73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !65

match.next76:                                     ; preds = %match.next73
  br label %match.arm77, !dbg !65

match.arm77:                                      ; preds = %match.next76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !38
}

define internal i64 @is_arithmetic_bitwise_mix(i64 %0, i64 %1) !dbg !66 {
entry:
  %a = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %a, align 8, !dbg !39
  %b = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %b, align 8, !dbg !39
  %a1 = load i64, ptr %a, align 8, !dbg !39, !tbaa !5
  %eq = icmp eq i64 %a1, 1, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %and.l = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !39

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !39, !tbaa !5
  %eq3 = icmp eq i64 %b2, 2, !dbg !39
  %eq.i644 = zext i1 %eq3 to i64, !dbg !39
  %and.r = trunc i64 %eq.i644 to i1, !dbg !39
  br label %and.merge, !dbg !39

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i644, %and.rhs ], !dbg !39
  %cond = trunc i64 %and to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !67

else:                                             ; preds = %and.merge
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %a5 = load i64, ptr %a, align 8, !dbg !67, !tbaa !5
  %eq6 = icmp eq i64 %a5, 2, !dbg !67
  %eq.i647 = zext i1 %eq6 to i64, !dbg !67
  %and.l8 = trunc i64 %eq.i647 to i1, !dbg !67
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !67

and.rhs9:                                         ; preds = %merge
  %b11 = load i64, ptr %b, align 8, !dbg !67, !tbaa !5
  %eq12 = icmp eq i64 %b11, 1, !dbg !67
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !67
  %and.r14 = trunc i64 %eq.i6413 to i1, !dbg !67
  br label %and.merge10, !dbg !67

and.merge10:                                      ; preds = %and.rhs9, %merge
  %and15 = phi i64 [ 0, %merge ], [ %eq.i6413, %and.rhs9 ], !dbg !67
  %cond16 = trunc i64 %and15 to i1, !dbg !67
  br i1 %cond16, label %then17, label %else18, !dbg !67

then17:                                           ; preds = %and.merge10
  ret i64 1, !dbg !68

else18:                                           ; preds = %and.merge10
  br label %merge19, !dbg !68

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !69
}

define internal i64 @is_bitwise_comparison_mix(i64 %0, i64 %1) !dbg !70 {
entry:
  %a = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %a, align 8, !dbg !69
  %b = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %b, align 8, !dbg !69
  %a1 = load i64, ptr %a, align 8, !dbg !69, !tbaa !5
  %eq = icmp eq i64 %a1, 2, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %and.l = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !69

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !69, !tbaa !5
  %eq3 = icmp eq i64 %b2, 3, !dbg !69
  %eq.i644 = zext i1 %eq3 to i64, !dbg !69
  %and.r = trunc i64 %eq.i644 to i1, !dbg !69
  br label %and.merge, !dbg !69

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i644, %and.rhs ], !dbg !69
  %cond = trunc i64 %and to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !71

else:                                             ; preds = %and.merge
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %a5 = load i64, ptr %a, align 8, !dbg !71, !tbaa !5
  %eq6 = icmp eq i64 %a5, 3, !dbg !71
  %eq.i647 = zext i1 %eq6 to i64, !dbg !71
  %and.l8 = trunc i64 %eq.i647 to i1, !dbg !71
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !71

and.rhs9:                                         ; preds = %merge
  %b11 = load i64, ptr %b, align 8, !dbg !71, !tbaa !5
  %eq12 = icmp eq i64 %b11, 2, !dbg !71
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !71
  %and.r14 = trunc i64 %eq.i6413 to i1, !dbg !71
  br label %and.merge10, !dbg !71

and.merge10:                                      ; preds = %and.rhs9, %merge
  %and15 = phi i64 [ 0, %merge ], [ %eq.i6413, %and.rhs9 ], !dbg !71
  %cond16 = trunc i64 %and15 to i1, !dbg !71
  br i1 %cond16, label %then17, label %else18, !dbg !71

then17:                                           ; preds = %and.merge10
  ret i64 1, !dbg !72

else18:                                           ; preds = %and.merge10
  br label %merge19, !dbg !72

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !73
}

define internal i64 @is_bitwise_logical_mix(i64 %0, i64 %1) !dbg !74 {
entry:
  %a = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %a, align 8, !dbg !73
  %b = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %b, align 8, !dbg !73
  %a1 = load i64, ptr %a, align 8, !dbg !73, !tbaa !5
  %eq = icmp eq i64 %a1, 2, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %and.l = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !73

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !73, !tbaa !5
  %eq3 = icmp eq i64 %b2, 4, !dbg !73
  %eq.i644 = zext i1 %eq3 to i64, !dbg !73
  %and.r = trunc i64 %eq.i644 to i1, !dbg !73
  br label %and.merge, !dbg !73

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i644, %and.rhs ], !dbg !73
  %cond = trunc i64 %and to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !75

else:                                             ; preds = %and.merge
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %a5 = load i64, ptr %a, align 8, !dbg !75, !tbaa !5
  %eq6 = icmp eq i64 %a5, 4, !dbg !75
  %eq.i647 = zext i1 %eq6 to i64, !dbg !75
  %and.l8 = trunc i64 %eq.i647 to i1, !dbg !75
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !75

and.rhs9:                                         ; preds = %merge
  %b11 = load i64, ptr %b, align 8, !dbg !75, !tbaa !5
  %eq12 = icmp eq i64 %b11, 2, !dbg !75
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !75
  %and.r14 = trunc i64 %eq.i6413 to i1, !dbg !75
  br label %and.merge10, !dbg !75

and.merge10:                                      ; preds = %and.rhs9, %merge
  %and15 = phi i64 [ 0, %merge ], [ %eq.i6413, %and.rhs9 ], !dbg !75
  %cond16 = trunc i64 %and15 to i1, !dbg !75
  br i1 %cond16, label %then17, label %else18, !dbg !75

then17:                                           ; preds = %and.merge10
  ret i64 1, !dbg !76

else18:                                           ; preds = %and.merge10
  br label %merge19, !dbg !76

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !77
}

define internal i64 @is_forbidden_mix(i64 %0, i64 %1) !dbg !78 {
entry:
  %a = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %a, align 8, !dbg !77
  %b = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %b, align 8, !dbg !77
  %a1 = load i64, ptr %a, align 8, !dbg !77, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !77, !tbaa !5
  %call = call i64 @is_arithmetic_bitwise_mix(i64 %a1, i64 %b2), !dbg !77
  %cond = trunc i64 %call to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i64 1, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %a3 = load i64, ptr %a, align 8, !dbg !79, !tbaa !5
  %b4 = load i64, ptr %b, align 8, !dbg !79, !tbaa !5
  %call5 = call i64 @is_bitwise_comparison_mix(i64 %a3, i64 %b4), !dbg !79
  %cond6 = trunc i64 %call5 to i1, !dbg !79
  br i1 %cond6, label %then7, label %else8, !dbg !79

then7:                                            ; preds = %merge
  ret i64 1, !dbg !80

else8:                                            ; preds = %merge
  br label %merge9, !dbg !80

merge9:                                           ; preds = %else8
  %a10 = load i64, ptr %a, align 8, !dbg !80, !tbaa !5
  %b11 = load i64, ptr %b, align 8, !dbg !80, !tbaa !5
  %call12 = call i64 @is_bitwise_logical_mix(i64 %a10, i64 %b11), !dbg !80
  %cond13 = trunc i64 %call12 to i1, !dbg !80
  br i1 %cond13, label %then14, label %else15, !dbg !80

then14:                                           ; preds = %merge9
  ret i64 1, !dbg !81

else15:                                           ; preds = %merge9
  br label %merge16, !dbg !81

merge16:                                          ; preds = %else15
  ret i64 0, !dbg !82
}

define internal i64 @mixed_precedence_message(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !83 {
entry:
  %parent_op = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %parent_op, align 8, !dbg !82
  %parent_cat = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %parent_cat, align 8, !dbg !82
  %child_op = alloca i64, align 8, !dbg !82
  store i64 %2, ptr %child_op, align 8, !dbg !82
  %child_cat = alloca i64, align 8, !dbg !82
  store i64 %3, ptr %child_cat, align 8, !dbg !82
  %parent_cat1 = load i64, ptr %parent_cat, align 8, !dbg !82, !tbaa !5
  %child_cat2 = load i64, ptr %child_cat, align 8, !dbg !82, !tbaa !5
  %call = call i64 @is_arithmetic_bitwise_mix(i64 %parent_cat1, i64 %child_cat2), !dbg !82
  %cond = trunc i64 %call to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [100 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %parent_cat3 = load i64, ptr %parent_cat, align 8, !dbg !84, !tbaa !5
  %child_cat4 = load i64, ptr %child_cat, align 8, !dbg !84, !tbaa !5
  %call5 = call i64 @is_bitwise_comparison_mix(i64 %parent_cat3, i64 %child_cat4), !dbg !84
  %cond6 = trunc i64 %call5 to i1, !dbg !84
  br i1 %cond6, label %then7, label %else8, !dbg !84

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [100 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !85

else8:                                            ; preds = %merge
  br label %merge9, !dbg !85

merge9:                                           ; preds = %else8
  %parent_cat10 = load i64, ptr %parent_cat, align 8, !dbg !85, !tbaa !5
  %child_cat11 = load i64, ptr %child_cat, align 8, !dbg !85, !tbaa !5
  %call12 = call i64 @is_bitwise_logical_mix(i64 %parent_cat10, i64 %child_cat11), !dbg !85
  %cond13 = trunc i64 %call12 to i1, !dbg !85
  br i1 %cond13, label %then14, label %else15, !dbg !85

then14:                                           ; preds = %merge9
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [97 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !86

else15:                                           ; preds = %merge9
  br label %merge16, !dbg !86

merge16:                                          ; preds = %else15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [103 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !87
}

define i64 @Checker.check_mixed_precedence(i64 %0, i64 %1) !dbg !88 {
entry:
  %self = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %self, align 8, !dbg !87
  %b = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %b, align 8, !dbg !87
  %b1 = load i64, ptr %b, align 8, !dbg !92, !tbaa !5
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !92
  %op = load i64, ptr %field, align 8, !dbg !92
  %call = call i64 @operator_category(i64 %op), !dbg !92
  %parent_cat = alloca i64, align 8, !dbg !92
  store i64 %call, ptr %parent_cat, align 8, !dbg !92
    #dbg_declare(ptr %parent_cat, !90, !DIExpression(), !93)
  %eq = icmp eq i64 %call, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret i64 0, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !94, !tbaa !5
  %b3 = load i64, ptr %b, align 8, !dbg !94, !tbaa !5
  %s.ptr4 = inttoptr i64 %b3 to ptr, !dbg !94
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !94
  %op_pos = load i64, ptr %field5, align 8, !dbg !94
  %b6 = load i64, ptr %b, align 8, !dbg !94, !tbaa !5
  %s.ptr7 = inttoptr i64 %b6 to ptr, !dbg !94
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !94
  %op9 = load i64, ptr %field8, align 8, !dbg !94
  %b10 = load i64, ptr %b, align 8, !dbg !94, !tbaa !5
  %s.ptr11 = inttoptr i64 %b10 to ptr, !dbg !94
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !94
  %left = load i64, ptr %field12, align 8, !dbg !94
  %call13 = call i64 @Checker.check_mixed_precedence_child(i64 %self2, i64 %op_pos, i64 %op9, i64 %call, i64 %left), !dbg !94
  %self14 = load i64, ptr %self, align 8, !dbg !94, !tbaa !5
  %b15 = load i64, ptr %b, align 8, !dbg !94, !tbaa !5
  %s.ptr16 = inttoptr i64 %b15 to ptr, !dbg !94
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !94
  %op_pos18 = load i64, ptr %field17, align 8, !dbg !94
  %b19 = load i64, ptr %b, align 8, !dbg !94, !tbaa !5
  %s.ptr20 = inttoptr i64 %b19 to ptr, !dbg !94
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !94
  %op22 = load i64, ptr %field21, align 8, !dbg !94
  %b23 = load i64, ptr %b, align 8, !dbg !94, !tbaa !5
  %s.ptr24 = inttoptr i64 %b23 to ptr, !dbg !94
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !94
  %right = load i64, ptr %field25, align 8, !dbg !94
  %call26 = call i64 @Checker.check_mixed_precedence_child(i64 %self14, i64 %op_pos18, i64 %op22, i64 %call, i64 %right), !dbg !94
  ret i64 %call26, !dbg !94
}

define i64 @Checker.check_mixed_precedence_child(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !95 {
entry:
  %self = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %self, align 8, !dbg !94
  %pos = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %pos, align 8, !dbg !94
  %parent_op = alloca i64, align 8, !dbg !94
  store i64 %2, ptr %parent_op, align 8, !dbg !94
  %parent_cat = alloca i64, align 8, !dbg !94
  store i64 %3, ptr %parent_cat, align 8, !dbg !94
  %child_expr = alloca i64, align 8, !dbg !94
  store i64 %4, ptr %child_expr, align 8, !dbg !94
  %child_expr1 = load i64, ptr %child_expr, align 8, !dbg !94, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !94
  store i64 0, ptr %match.res, align 8, !dbg !94
  %tag = and i64 %child_expr1, 255, !dbg !94
  %match.cmp = icmp eq i64 %tag, 5, !dbg !94
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !94

match.end:                                        ; preds = %match.arm24, %merge14
  %match.val = load i64, ptr %match.res, align 8, !dbg !98
  ret i64 %match.val, !dbg !98

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %child_expr1, 8, !dbg !94
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !99
  %op = load i64, ptr %field, align 8, !dbg !99
  %call = call i64 @operator_category(i64 %op), !dbg !99
  %child_cat = alloca i64, align 8, !dbg !99
  store i64 %call, ptr %child_cat, align 8, !dbg !99
    #dbg_declare(ptr %child_cat, !97, !DIExpression(), !100)
  %eq = icmp eq i64 %call, 0, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

match.next:                                       ; preds = %entry
  br label %match.arm24, !dbg !98

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !101

else:                                             ; preds = %match.arm
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %parent_cat2 = load i64, ptr %parent_cat, align 8, !dbg !101, !tbaa !5
  %eq3 = icmp eq i64 %call, %parent_cat2, !dbg !101
  %eq.i644 = zext i1 %eq3 to i64, !dbg !101
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !101
  br i1 %cond5, label %then6, label %else7, !dbg !101

then6:                                            ; preds = %merge
  ret i64 0, !dbg !102

else7:                                            ; preds = %merge
  br label %merge8, !dbg !102

merge8:                                           ; preds = %else7
  %parent_cat9 = load i64, ptr %parent_cat, align 8, !dbg !102, !tbaa !5
  %call10 = call i64 @is_forbidden_mix(i64 %parent_cat9, i64 %call), !dbg !102
  %not.cmp = icmp eq i64 %call10, 0, !dbg !102
  %not = zext i1 %not.cmp to i64, !dbg !102
  %cond11 = trunc i64 %not to i1, !dbg !102
  br i1 %cond11, label %then12, label %else13, !dbg !102

then12:                                           ; preds = %merge8
  ret i64 0, !dbg !98

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !98

merge14:                                          ; preds = %else13
  %self15 = load i64, ptr %self, align 8, !dbg !98, !tbaa !5
  %pos16 = load i64, ptr %pos, align 8, !dbg !98, !tbaa !5
  %parent_op17 = load i64, ptr %parent_op, align 8, !dbg !98, !tbaa !5
  %parent_cat18 = load i64, ptr %parent_cat, align 8, !dbg !98, !tbaa !5
  %s.ptr19 = inttoptr i64 %payload to ptr, !dbg !98
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !98
  %op21 = load i64, ptr %field20, align 8, !dbg !98
  %call22 = call i64 @mixed_precedence_message(i64 %parent_op17, i64 %parent_cat18, i64 %op21, i64 %call), !dbg !98
  %call23 = call i64 @Checker.error(i64 %self15, i64 %pos16, i64 %call22), !dbg !98
  store i64 %call23, ptr %match.res, align 8, !dbg !98
  br label %match.end, !dbg !98

match.arm24:                                      ; preds = %match.next
  br label %match.end, !dbg !98
}

declare i64 @Checker.error(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/precedence.vl", directory: ".")
!2 = distinct !DISubprogram(name: "operator_category", linkageName: "operator_category", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 42, column: 16, scope: !2)
!10 = !DILocation(line: 44, column: 5, scope: !2)
!11 = !DILocation(line: 16, column: 29, scope: !2)
!12 = !DILocation(line: 17, column: 30, scope: !2)
!13 = !DILocation(line: 18, column: 29, scope: !2)
!14 = !DILocation(line: 19, column: 30, scope: !2)
!15 = !DILocation(line: 20, column: 32, scope: !2)
!16 = !DILocation(line: 21, column: 36, scope: !2)
!17 = !DILocation(line: 22, column: 37, scope: !2)
!18 = !DILocation(line: 23, column: 36, scope: !2)
!19 = !DILocation(line: 24, column: 33, scope: !2)
!20 = !DILocation(line: 25, column: 34, scope: !2)
!21 = !DILocation(line: 26, column: 33, scope: !2)
!22 = !DILocation(line: 27, column: 28, scope: !2)
!23 = !DILocation(line: 28, column: 29, scope: !2)
!24 = !DILocation(line: 29, column: 30, scope: !2)
!25 = !DILocation(line: 30, column: 28, scope: !2)
!26 = !DILocation(line: 31, column: 28, scope: !2)
!27 = !DILocation(line: 32, column: 30, scope: !2)
!28 = !DILocation(line: 33, column: 27, scope: !2)
!29 = !DILocation(line: 34, column: 30, scope: !2)
!30 = !DILocation(line: 35, column: 27, scope: !2)
!31 = !DILocation(line: 36, column: 27, scope: !2)
!32 = !DILocation(line: 37, column: 29, scope: !2)
!33 = !DILocation(line: 38, column: 29, scope: !2)
!34 = !DILocation(line: 39, column: 30, scope: !2)
!35 = !DILocation(line: 40, column: 29, scope: !2)
!36 = !DILocation(line: 41, column: 30, scope: !2)
!37 = distinct !DISubprogram(name: "op_name", linkageName: "op_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 75, column: 16, scope: !37)
!39 = !DILocation(line: 77, column: 5, scope: !37)
!40 = !DILocation(line: 49, column: 29, scope: !37)
!41 = !DILocation(line: 50, column: 30, scope: !37)
!42 = !DILocation(line: 51, column: 29, scope: !37)
!43 = !DILocation(line: 52, column: 30, scope: !37)
!44 = !DILocation(line: 53, column: 32, scope: !37)
!45 = !DILocation(line: 54, column: 36, scope: !37)
!46 = !DILocation(line: 55, column: 37, scope: !37)
!47 = !DILocation(line: 56, column: 36, scope: !37)
!48 = !DILocation(line: 57, column: 33, scope: !37)
!49 = !DILocation(line: 58, column: 34, scope: !37)
!50 = !DILocation(line: 59, column: 33, scope: !37)
!51 = !DILocation(line: 60, column: 28, scope: !37)
!52 = !DILocation(line: 61, column: 29, scope: !37)
!53 = !DILocation(line: 62, column: 30, scope: !37)
!54 = !DILocation(line: 63, column: 30, scope: !37)
!55 = !DILocation(line: 64, column: 28, scope: !37)
!56 = !DILocation(line: 65, column: 28, scope: !37)
!57 = !DILocation(line: 66, column: 27, scope: !37)
!58 = !DILocation(line: 67, column: 30, scope: !37)
!59 = !DILocation(line: 68, column: 27, scope: !37)
!60 = !DILocation(line: 69, column: 27, scope: !37)
!61 = !DILocation(line: 70, column: 29, scope: !37)
!62 = !DILocation(line: 71, column: 29, scope: !37)
!63 = !DILocation(line: 72, column: 30, scope: !37)
!64 = !DILocation(line: 73, column: 29, scope: !37)
!65 = !DILocation(line: 74, column: 30, scope: !37)
!66 = distinct !DISubprogram(name: "is_arithmetic_bitwise_mix", linkageName: "is_arithmetic_bitwise_mix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 81, column: 51, scope: !66)
!68 = !DILocation(line: 82, column: 51, scope: !66)
!69 = !DILocation(line: 83, column: 5, scope: !66)
!70 = distinct !DISubprogram(name: "is_bitwise_comparison_mix", linkageName: "is_bitwise_comparison_mix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 87, column: 51, scope: !70)
!72 = !DILocation(line: 88, column: 51, scope: !70)
!73 = !DILocation(line: 89, column: 5, scope: !70)
!74 = distinct !DISubprogram(name: "is_bitwise_logical_mix", linkageName: "is_bitwise_logical_mix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 93, column: 48, scope: !74)
!76 = !DILocation(line: 94, column: 48, scope: !74)
!77 = !DILocation(line: 95, column: 5, scope: !74)
!78 = distinct !DISubprogram(name: "is_forbidden_mix", linkageName: "is_forbidden_mix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 99, column: 42, scope: !78)
!80 = !DILocation(line: 100, column: 42, scope: !78)
!81 = !DILocation(line: 101, column: 39, scope: !78)
!82 = !DILocation(line: 102, column: 5, scope: !78)
!83 = distinct !DISubprogram(name: "mixed_precedence_message", linkageName: "mixed_precedence_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 109, column: 9, scope: !83)
!85 = !DILocation(line: 113, column: 9, scope: !83)
!86 = !DILocation(line: 117, column: 9, scope: !83)
!87 = !DILocation(line: 120, column: 5, scope: !83)
!88 = distinct !DISubprogram(name: "Checker.check_mixed_precedence", linkageName: "Checker.check_mixed_precedence", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90}
!90 = !DILocalVariable(name: "parent_cat", scope: !88, file: !1, line: 125, type: !91)
!91 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!92 = !DILocation(line: 125, column: 9, scope: !88)
!93 = !DILocation(line: 125, scope: !88)
!94 = !DILocation(line: 127, column: 13, scope: !88)
!95 = distinct !DISubprogram(name: "Checker.check_mixed_precedence_child", linkageName: "Checker.check_mixed_precedence_child", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97}
!97 = !DILocalVariable(name: "child_cat", scope: !95, file: !1, line: 143, type: !91)
!98 = !DILocation(line: 151, column: 21, scope: !95)
!99 = !DILocation(line: 143, column: 17, scope: !95)
!100 = !DILocation(line: 143, scope: !95)
!101 = !DILocation(line: 145, column: 21, scope: !95)
!102 = !DILocation(line: 148, column: 21, scope: !95)

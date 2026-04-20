; ModuleID = 'bootstrap/stage2/src/checker/init.vl'
source_filename = "bootstrap/stage2/src/checker/init.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }
%Stmt = type { i8, i64 }

@INIT_UNINITIALIZED = constant i64 0
@INIT_MAYBE = constant i64 1
@INIT_INITIALIZED = constant i64 2
@INIT_UNDEFINED = constant i64 3
@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"undefined\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"undefined\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"variable '\00" }>
@.vstr.3 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"' may be used before initialization\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"variable '\00" }>
@.vstr.5 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"' may be uninitialized: not assigned in all branches\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"variable '\00" }>
@.vstr.7 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"' contains undefined memory and must be assigned before use\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>

define i64 @InitTracker.__field_get_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %names = load i64, ptr %f.ptr, align 8
  ret i64 %names
}

define i64 @InitTracker.__field_set_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InitTracker.__field_get_states(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %states = load i64, ptr %f.ptr, align 8
  ret i64 %states
}

define i64 @InitTracker.__field_set_states(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @InitTracker.new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %call1 = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call1, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @InitTracker.find_index(ptr %0, ptr %1) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %name = alloca ptr, align 8, !dbg !5
  store ptr %1, ptr %name, align 8, !dbg !5
  %i = alloca i64, align 8, !dbg !11
  store i64 0, ptr %i, align 8, !dbg !11
    #dbg_declare(ptr %i, !8, !DIExpression(), !12)
  %self1 = load ptr, ptr %self, align 8, !dbg !13
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !13
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %names = load i64, ptr %field, align 8, !dbg !13
  %call = call i64 @List.len(i64 %names), !dbg !13
  %len = alloca i64, align 8, !dbg !13
  store i64 %call, ptr %len, align 8, !dbg !13
    #dbg_declare(ptr %len, !10, !DIExpression(), !14)
  br label %while.cond, !dbg !15

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !15
  %lt = icmp slt i64 %i2, %call, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond, label %while.body, label %while.end, !dbg !15

while.body:                                       ; preds = %while.cond
  %self3 = load ptr, ptr %self, align 8, !dbg !15
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !15
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !15
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !15
  %names7 = load i64, ptr %field6, align 8, !dbg !15
  %i8 = load i64, ptr %i, align 8, !dbg !15
  %idx = call i64 @List.__index(i64 %names7, i64 %i8), !dbg !15
  %name9 = load ptr, ptr %name, align 8, !dbg !15
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !15
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !15
  %cond11 = trunc i64 %streq to i1, !dbg !15
  br i1 %cond11, label %then, label %else, !dbg !15

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !16

then:                                             ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !17
  ret i64 %i12, !dbg !17

else:                                             ; preds = %while.body
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !18
  %add = add i64 %i13, 1, !dbg !18
  store i64 %add, ptr %i, align 8, !dbg !18
  br label %while.cond, !dbg !18
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define void @InitTracker.set_state(ptr %0, ptr %1, i64 %2) !dbg !19 {
entry:
  %self = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %self, align 8, !dbg !16
  %name = alloca ptr, align 8, !dbg !16
  store ptr %1, ptr %name, align 8, !dbg !16
  %state = alloca i64, align 8, !dbg !16
  store i64 %2, ptr %state, align 8, !dbg !16
  %self1 = load ptr, ptr %self, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !26
  %name2 = load ptr, ptr %name, align 8, !dbg !26
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !26
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !26
  %call = call i64 @InitTracker.find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !26
  %idx = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %idx, align 8, !dbg !26
    #dbg_declare(ptr %idx, !21, !DIExpression(), !27)
  %ge = icmp sge i64 %call, 0, !dbg !26
  %ge.i64 = zext i1 %ge to i64, !dbg !26
  %cond = trunc i64 %ge.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %new_names = alloca i64, align 8, !dbg !28
  %call5 = call i64 @List.new(), !dbg !28
  store i64 %call5, ptr %new_names, align 8, !dbg !28
    #dbg_declare(ptr %new_names, !22, !DIExpression(), !29)
  %new_states = alloca i64, align 8, !dbg !30
  %call6 = call i64 @List.new(), !dbg !30
  store i64 %call6, ptr %new_states, align 8, !dbg !30
    #dbg_declare(ptr %new_states, !23, !DIExpression(), !31)
  %i = alloca i64, align 8, !dbg !32
  store i64 0, ptr %i, align 8, !dbg !32
    #dbg_declare(ptr %i, !24, !DIExpression(), !33)
  %self7 = load ptr, ptr %self, align 8, !dbg !34
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !34
  %names = load i64, ptr %field, align 8, !dbg !34
  %call9 = call i64 @List.len(i64 %names), !dbg !34
  %len = alloca i64, align 8, !dbg !34
  store i64 %call9, ptr %len, align 8, !dbg !34
    #dbg_declare(ptr %len, !25, !DIExpression(), !35)
  br label %while.cond, !dbg !36

else:                                             ; preds = %entry
  %self48 = load ptr, ptr %self, align 8, !dbg !37
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !37
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !37
  %field51 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !37
  %names52 = load i64, ptr %field51, align 8, !dbg !37
  %name53 = load ptr, ptr %name, align 8, !dbg !37
  %v.i6454 = ptrtoint ptr %name53 to i64, !dbg !37
  %call55 = call i64 @List.push(i64 %names52, i64 %v.i6454), !dbg !37
  %self56 = load ptr, ptr %self, align 8, !dbg !37
  %v.i6457 = ptrtoint ptr %self56 to i64, !dbg !37
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !37
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !37
  %states60 = load i64, ptr %field59, align 8, !dbg !37
  %state61 = load i64, ptr %state, align 8, !dbg !37
  %call62 = call i64 @List.push(i64 %states60, i64 %state61), !dbg !37
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %while.end
  %ifval63 = phi i64 [ %new_states43, %while.end ], [ %call62, %else ], !dbg !37
  ret void, !dbg !37

while.cond:                                       ; preds = %merge25, %then
  %i10 = load i64, ptr %i, align 8, !dbg !36
  %lt = icmp slt i64 %i10, %call9, !dbg !36
  %lt.i64 = zext i1 %lt to i64, !dbg !36
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !36
  br i1 %cond11, label %while.body, label %while.end, !dbg !36

while.body:                                       ; preds = %while.cond
  %new_names12 = load i64, ptr %new_names, align 8, !dbg !36
  %self13 = load ptr, ptr %self, align 8, !dbg !36
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !36
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !36
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !36
  %names17 = load i64, ptr %field16, align 8, !dbg !36
  %i18 = load i64, ptr %i, align 8, !dbg !36
  %idx19 = call i64 @List.__index(i64 %names17, i64 %i18), !dbg !36
  %call20 = call i64 @List.push(i64 %new_names12, i64 %idx19), !dbg !36
  %i21 = load i64, ptr %i, align 8, !dbg !36
  %eq = icmp eq i64 %i21, %call, !dbg !36
  %eq.i64 = zext i1 %eq to i64, !dbg !36
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !36
  br i1 %cond22, label %then23, label %else24, !dbg !36

while.end:                                        ; preds = %while.cond
  %new_names38 = load i64, ptr %new_names, align 8, !dbg !38
  %self39 = load ptr, ptr %self, align 8, !dbg !38
  %v.i6440 = ptrtoint ptr %self39 to i64, !dbg !38
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !38
  %field42 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !38
  store i64 %new_names38, ptr %field42, align 8, !dbg !38
  %new_states43 = load i64, ptr %new_states, align 8, !dbg !37
  %self44 = load ptr, ptr %self, align 8, !dbg !37
  %v.i6445 = ptrtoint ptr %self44 to i64, !dbg !37
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !37
  %field47 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr46, i32 0, i32 1, !dbg !37
  store i64 %new_states43, ptr %field47, align 8, !dbg !37
  br label %merge, !dbg !37

then23:                                           ; preds = %while.body
  %new_states26 = load i64, ptr %new_states, align 8, !dbg !36
  %state27 = load i64, ptr %state, align 8, !dbg !36
  %call28 = call i64 @List.push(i64 %new_states26, i64 %state27), !dbg !36
  br label %merge25, !dbg !36

else24:                                           ; preds = %while.body
  %new_states29 = load i64, ptr %new_states, align 8, !dbg !36
  %self30 = load ptr, ptr %self, align 8, !dbg !36
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !36
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !36
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !36
  %states = load i64, ptr %field33, align 8, !dbg !36
  %i34 = load i64, ptr %i, align 8, !dbg !36
  %idx35 = call i64 @List.__index(i64 %states, i64 %i34), !dbg !36
  %call36 = call i64 @List.push(i64 %new_states29, i64 %idx35), !dbg !36
  br label %merge25, !dbg !36

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call28, %then23 ], [ %call36, %else24 ], !dbg !36
  %i37 = load i64, ptr %i, align 8, !dbg !39
  %add = add i64 %i37, 1, !dbg !39
  store i64 %add, ptr %i, align 8, !dbg !39
  br label %while.cond, !dbg !39
}

declare i64 @List.push(i64, i64)

define i64 @InitTracker.get_state(ptr %0, ptr %1) !dbg !40 {
entry:
  %self = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %self, align 8, !dbg !37
  %name = alloca ptr, align 8, !dbg !37
  store ptr %1, ptr %name, align 8, !dbg !37
  %self1 = load ptr, ptr %self, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !43
  %name2 = load ptr, ptr %name, align 8, !dbg !43
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !43
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !43
  %call = call i64 @InitTracker.find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !43
  %idx = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %idx, align 8, !dbg !43
    #dbg_declare(ptr %idx, !42, !DIExpression(), !44)
  %ge = icmp sge i64 %call, 0, !dbg !43
  %ge.i64 = zext i1 %ge to i64, !dbg !43
  %cond = trunc i64 %ge.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  %self5 = load ptr, ptr %self, align 8, !dbg !45
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !45
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %states = load i64, ptr %field, align 8, !dbg !45
  %idx7 = call i64 @List.__index(i64 %states, i64 %call), !dbg !45
  ret i64 %idx7, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  ret i64 2, !dbg !46
}

define ptr @InitTracker.snapshot_names(ptr %0) !dbg !47 {
entry:
  %self = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %self, align 8, !dbg !46
  %copy = alloca i64, align 8, !dbg !52
  %call = call i64 @List.new(), !dbg !52
  store i64 %call, ptr %copy, align 8, !dbg !52
    #dbg_declare(ptr %copy, !49, !DIExpression(), !53)
  %i = alloca i64, align 8, !dbg !54
  store i64 0, ptr %i, align 8, !dbg !54
    #dbg_declare(ptr %i, !50, !DIExpression(), !55)
  %self1 = load ptr, ptr %self, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !56
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !56
  %names = load i64, ptr %field, align 8, !dbg !56
  %call2 = call i64 @List.len(i64 %names), !dbg !56
  %len = alloca i64, align 8, !dbg !56
  store i64 %call2, ptr %len, align 8, !dbg !56
    #dbg_declare(ptr %len, !51, !DIExpression(), !57)
  br label %while.cond, !dbg !58

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !58
  %lt = icmp slt i64 %i3, %call2, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond, label %while.body, label %while.end, !dbg !58

while.body:                                       ; preds = %while.cond
  %copy4 = load i64, ptr %copy, align 8, !dbg !58
  %self5 = load ptr, ptr %self, align 8, !dbg !58
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !58
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !58
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !58
  %names9 = load i64, ptr %field8, align 8, !dbg !58
  %i10 = load i64, ptr %i, align 8, !dbg !58
  %idx = call i64 @List.__index(i64 %names9, i64 %i10), !dbg !58
  %call11 = call i64 @List.push(i64 %copy4, i64 %idx), !dbg !58
  %i12 = load i64, ptr %i, align 8, !dbg !59
  %add = add i64 %i12, 1, !dbg !59
  store i64 %add, ptr %i, align 8, !dbg !59
  br label %while.cond, !dbg !59

while.end:                                        ; preds = %while.cond
  %copy13 = load i64, ptr %copy, align 8, !dbg !60
  %ret.ptr = inttoptr i64 %copy13 to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60
}

define ptr @InitTracker.snapshot_states(ptr %0) !dbg !61 {
entry:
  %self = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %self, align 8, !dbg !60
  %copy = alloca i64, align 8, !dbg !66
  %call = call i64 @List.new(), !dbg !66
  store i64 %call, ptr %copy, align 8, !dbg !66
    #dbg_declare(ptr %copy, !63, !DIExpression(), !67)
  %i = alloca i64, align 8, !dbg !68
  store i64 0, ptr %i, align 8, !dbg !68
    #dbg_declare(ptr %i, !64, !DIExpression(), !69)
  %self1 = load ptr, ptr %self, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !70
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !70
  %states = load i64, ptr %field, align 8, !dbg !70
  %call2 = call i64 @List.len(i64 %states), !dbg !70
  %len = alloca i64, align 8, !dbg !70
  store i64 %call2, ptr %len, align 8, !dbg !70
    #dbg_declare(ptr %len, !65, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !72
  %lt = icmp slt i64 %i3, %call2, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %copy4 = load i64, ptr %copy, align 8, !dbg !72
  %self5 = load ptr, ptr %self, align 8, !dbg !72
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !72
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !72
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !72
  %states9 = load i64, ptr %field8, align 8, !dbg !72
  %i10 = load i64, ptr %i, align 8, !dbg !72
  %idx = call i64 @List.__index(i64 %states9, i64 %i10), !dbg !72
  %call11 = call i64 @List.push(i64 %copy4, i64 %idx), !dbg !72
  %i12 = load i64, ptr %i, align 8, !dbg !73
  %add = add i64 %i12, 1, !dbg !73
  store i64 %add, ptr %i, align 8, !dbg !73
  br label %while.cond, !dbg !73

while.end:                                        ; preds = %while.cond
  %copy13 = load i64, ptr %copy, align 8, !dbg !74
  %ret.ptr = inttoptr i64 %copy13 to ptr, !dbg !74
  ret ptr %ret.ptr, !dbg !74
}

define void @InitTracker.restore(ptr %0, ptr %1, ptr %2) !dbg !75 {
entry:
  %self = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %self, align 8, !dbg !74
  %saved_names = alloca ptr, align 8, !dbg !74
  store ptr %1, ptr %saved_names, align 8, !dbg !74
  %saved_states = alloca ptr, align 8, !dbg !74
  store ptr %2, ptr %saved_states, align 8, !dbg !74
  %call = call i64 @List.new(), !dbg !79
  %self1 = load ptr, ptr %self, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %call, ptr %field, align 8, !dbg !79
  %call2 = call i64 @List.new(), !dbg !80
  %self3 = load ptr, ptr %self, align 8, !dbg !80
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !80
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !80
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !80
  store i64 %call2, ptr %field6, align 8, !dbg !80
  %i = alloca i64, align 8, !dbg !81
  store i64 0, ptr %i, align 8, !dbg !81
    #dbg_declare(ptr %i, !77, !DIExpression(), !82)
  %saved_names7 = load i64, ptr %saved_names, align 8, !dbg !83
  %call8 = call i64 @List.len(i64 %saved_names7), !dbg !83
  %len = alloca i64, align 8, !dbg !83
  store i64 %call8, ptr %len, align 8, !dbg !83
    #dbg_declare(ptr %len, !78, !DIExpression(), !84)
  br label %while.cond, !dbg !85

while.cond:                                       ; preds = %while.body, %entry
  %i9 = load i64, ptr %i, align 8, !dbg !85
  %lt = icmp slt i64 %i9, %call8, !dbg !85
  %lt.i64 = zext i1 %lt to i64, !dbg !85
  %cond = trunc i64 %lt.i64 to i1, !dbg !85
  br i1 %cond, label %while.body, label %while.end, !dbg !85

while.body:                                       ; preds = %while.cond
  %self10 = load ptr, ptr %self, align 8, !dbg !85
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !85
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !85
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !85
  %names = load i64, ptr %field13, align 8, !dbg !85
  %saved_names14 = load i64, ptr %saved_names, align 8, !dbg !85
  %i15 = load i64, ptr %i, align 8, !dbg !85
  %idx = call i64 @List.__index(i64 %saved_names14, i64 %i15), !dbg !85
  %call16 = call i64 @List.push(i64 %names, i64 %idx), !dbg !85
  %self17 = load ptr, ptr %self, align 8, !dbg !85
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !85
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !85
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !85
  %states = load i64, ptr %field20, align 8, !dbg !85
  %saved_states21 = load i64, ptr %saved_states, align 8, !dbg !85
  %i22 = load i64, ptr %i, align 8, !dbg !85
  %idx23 = call i64 @List.__index(i64 %saved_states21, i64 %i22), !dbg !85
  %call24 = call i64 @List.push(i64 %states, i64 %idx23), !dbg !85
  %i25 = load i64, ptr %i, align 8, !dbg !86
  %add = add i64 %i25, 1, !dbg !86
  store i64 %add, ptr %i, align 8, !dbg !86
  br label %while.cond, !dbg !86

while.end:                                        ; preds = %while.cond
  ret void, !dbg !86
}

define void @InitTracker.merge(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4) !dbg !87 {
entry:
  %self = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %self, align 8, !dbg !86
  %then_names = alloca ptr, align 8, !dbg !86
  store ptr %1, ptr %then_names, align 8, !dbg !86
  %then_states = alloca ptr, align 8, !dbg !86
  store ptr %2, ptr %then_states, align 8, !dbg !86
  %else_names = alloca ptr, align 8, !dbg !86
  store ptr %3, ptr %else_names, align 8, !dbg !86
  %else_states = alloca ptr, align 8, !dbg !86
  store ptr %4, ptr %else_states, align 8, !dbg !86
  %all_names = alloca i64, align 8, !dbg !97
  %call = call i64 @List.new(), !dbg !97
  store i64 %call, ptr %all_names, align 8, !dbg !97
    #dbg_declare(ptr %all_names, !89, !DIExpression(), !98)
  %i = alloca i64, align 8, !dbg !99
  store i64 0, ptr %i, align 8, !dbg !99
    #dbg_declare(ptr %i, !90, !DIExpression(), !100)
  %then_names1 = load i64, ptr %then_names, align 8, !dbg !101
  %call2 = call i64 @List.len(i64 %then_names1), !dbg !101
  %then_len = alloca i64, align 8, !dbg !101
  store i64 %call2, ptr %then_len, align 8, !dbg !101
    #dbg_declare(ptr %then_len, !91, !DIExpression(), !102)
  br label %while.cond, !dbg !103

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !103
  %lt = icmp slt i64 %i3, %call2, !dbg !103
  %lt.i64 = zext i1 %lt to i64, !dbg !103
  %cond = trunc i64 %lt.i64 to i1, !dbg !103
  br i1 %cond, label %while.body, label %while.end, !dbg !103

while.body:                                       ; preds = %while.cond
  %all_names4 = load i64, ptr %all_names, align 8, !dbg !103
  %then_names5 = load i64, ptr %then_names, align 8, !dbg !103
  %i6 = load i64, ptr %i, align 8, !dbg !103
  %idx = call i64 @List.__index(i64 %then_names5, i64 %i6), !dbg !103
  %call7 = call i64 @List.push(i64 %all_names4, i64 %idx), !dbg !103
  %i8 = load i64, ptr %i, align 8, !dbg !104
  %add = add i64 %i8, 1, !dbg !104
  store i64 %add, ptr %i, align 8, !dbg !104
  br label %while.cond, !dbg !104

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !105
  %else_names9 = load i64, ptr %else_names, align 8, !dbg !106
  %call10 = call i64 @List.len(i64 %else_names9), !dbg !106
  %else_len = alloca i64, align 8, !dbg !106
  store i64 %call10, ptr %else_len, align 8, !dbg !106
    #dbg_declare(ptr %else_len, !92, !DIExpression(), !107)
  br label %while.cond11, !dbg !108

while.cond11:                                     ; preds = %merge, %while.end
  %i14 = load i64, ptr %i, align 8, !dbg !108
  %lt15 = icmp slt i64 %i14, %call10, !dbg !108
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !108
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !108
  br i1 %cond17, label %while.body12, label %while.end13, !dbg !108

while.body12:                                     ; preds = %while.cond11
  %all_names18 = load i64, ptr %all_names, align 8, !dbg !108
  %else_names19 = load i64, ptr %else_names, align 8, !dbg !108
  %i20 = load i64, ptr %i, align 8, !dbg !108
  %idx21 = call i64 @List.__index(i64 %else_names19, i64 %i20), !dbg !108
  %a.ptr = inttoptr i64 %all_names18 to ptr, !dbg !108
  %a.ptr22 = inttoptr i64 %idx21 to ptr, !dbg !108
  %call23 = call i1 @contains_name(ptr %a.ptr, ptr %a.ptr22), !dbg !108
  %p.nat = zext i1 %call23 to i64, !dbg !108
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !108
  %not = zext i1 %not.cmp to i64, !dbg !108
  %cond24 = trunc i64 %not to i1, !dbg !108
  br i1 %cond24, label %then, label %else, !dbg !108

while.end13:                                      ; preds = %while.cond11
  %call32 = call i64 @List.new(), !dbg !109
  %self33 = load ptr, ptr %self, align 8, !dbg !109
  %v.i64 = ptrtoint ptr %self33 to i64, !dbg !109
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !109
  store i64 %call32, ptr %field, align 8, !dbg !109
  %call34 = call i64 @List.new(), !dbg !110
  %self35 = load ptr, ptr %self, align 8, !dbg !110
  %v.i6436 = ptrtoint ptr %self35 to i64, !dbg !110
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !110
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !110
  store i64 %call34, ptr %field38, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !111
  %all_names39 = load i64, ptr %all_names, align 8, !dbg !112
  %call40 = call i64 @List.len(i64 %all_names39), !dbg !112
  %total = alloca i64, align 8, !dbg !112
  store i64 %call40, ptr %total, align 8, !dbg !112
    #dbg_declare(ptr %total, !93, !DIExpression(), !113)
  br label %while.cond41, !dbg !114

then:                                             ; preds = %while.body12
  %all_names25 = load i64, ptr %all_names, align 8, !dbg !108
  %else_names26 = load i64, ptr %else_names, align 8, !dbg !108
  %i27 = load i64, ptr %i, align 8, !dbg !108
  %idx28 = call i64 @List.__index(i64 %else_names26, i64 %i27), !dbg !108
  %call29 = call i64 @List.push(i64 %all_names25, i64 %idx28), !dbg !108
  br label %merge, !dbg !108

else:                                             ; preds = %while.body12
  br label %merge, !dbg !108

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call29, %then ], [ 0, %else ], !dbg !108
  %i30 = load i64, ptr %i, align 8, !dbg !115
  %add31 = add i64 %i30, 1, !dbg !115
  store i64 %add31, ptr %i, align 8, !dbg !115
  br label %while.cond11, !dbg !115

while.cond41:                                     ; preds = %while.body42, %while.end13
  %i44 = load i64, ptr %i, align 8, !dbg !114
  %lt45 = icmp slt i64 %i44, %call40, !dbg !114
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !114
  %cond47 = trunc i64 %lt.i6446 to i1, !dbg !114
  br i1 %cond47, label %while.body42, label %while.end43, !dbg !114

while.body42:                                     ; preds = %while.cond41
  %all_names48 = load i64, ptr %all_names, align 8, !dbg !116
  %i49 = load i64, ptr %i, align 8, !dbg !116
  %idx50 = call i64 @List.__index(i64 %all_names48, i64 %i49), !dbg !116
  %name = alloca i64, align 8, !dbg !116
  store i64 %idx50, ptr %name, align 8, !dbg !116
    #dbg_declare(ptr %name, !94, !DIExpression(), !117)
  %then_names51 = load i64, ptr %then_names, align 8, !dbg !118
  %then_states52 = load i64, ptr %then_states, align 8, !dbg !118
  %a.ptr53 = inttoptr i64 %then_names51 to ptr, !dbg !118
  %a.ptr54 = inttoptr i64 %then_states52 to ptr, !dbg !118
  %a.ptr55 = inttoptr i64 %idx50 to ptr, !dbg !118
  %call56 = call i64 @lookup_state(ptr %a.ptr53, ptr %a.ptr54, ptr %a.ptr55), !dbg !118
  %then_val = alloca i64, align 8, !dbg !118
  store i64 %call56, ptr %then_val, align 8, !dbg !118
    #dbg_declare(ptr %then_val, !95, !DIExpression(), !119)
  %else_names57 = load i64, ptr %else_names, align 8, !dbg !120
  %else_states58 = load i64, ptr %else_states, align 8, !dbg !120
  %a.ptr59 = inttoptr i64 %else_names57 to ptr, !dbg !120
  %a.ptr60 = inttoptr i64 %else_states58 to ptr, !dbg !120
  %a.ptr61 = inttoptr i64 %idx50 to ptr, !dbg !120
  %call62 = call i64 @lookup_state(ptr %a.ptr59, ptr %a.ptr60, ptr %a.ptr61), !dbg !120
  %else_val = alloca i64, align 8, !dbg !120
  store i64 %call62, ptr %else_val, align 8, !dbg !120
    #dbg_declare(ptr %else_val, !96, !DIExpression(), !121)
  %self63 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6464 = ptrtoint ptr %self63 to i64, !dbg !120
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !120
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !120
  %names = load i64, ptr %field66, align 8, !dbg !120
  %call67 = call i64 @List.push(i64 %names, i64 %idx50), !dbg !120
  %self68 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !120
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !120
  %field71 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr70, i32 0, i32 1, !dbg !120
  %states = load i64, ptr %field71, align 8, !dbg !120
  %call72 = call i64 @merge_two_states(i64 %call56, i64 %call62), !dbg !120
  %call73 = call i64 @List.push(i64 %states, i64 %call72), !dbg !120
  %i74 = load i64, ptr %i, align 8, !dbg !122
  %add75 = add i64 %i74, 1, !dbg !122
  store i64 %add75, ptr %i, align 8, !dbg !122
  br label %while.cond41, !dbg !122

while.end43:                                      ; preds = %while.cond41
  ret void, !dbg !122
}

define internal i1 @contains_name(ptr %0, ptr %1) !dbg !123 {
entry:
  %names = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %names, align 8, !dbg !127
  %name = alloca ptr, align 8, !dbg !127
  store ptr %1, ptr %name, align 8, !dbg !127
  %i = alloca i64, align 8, !dbg !132
  store i64 0, ptr %i, align 8, !dbg !132
    #dbg_declare(ptr %i, !125, !DIExpression(), !133)
  %names1 = load i64, ptr %names, align 8, !dbg !134
  %call = call i64 @List.len(i64 %names1), !dbg !134
  %len = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %len, align 8, !dbg !134
    #dbg_declare(ptr %len, !126, !DIExpression(), !135)
  br label %while.cond, !dbg !136

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !136
  %lt = icmp slt i64 %i2, %call, !dbg !136
  %lt.i64 = zext i1 %lt to i64, !dbg !136
  %cond = trunc i64 %lt.i64 to i1, !dbg !136
  br i1 %cond, label %while.body, label %while.end, !dbg !136

while.body:                                       ; preds = %while.cond
  %names3 = load i64, ptr %names, align 8, !dbg !136
  %i4 = load i64, ptr %i, align 8, !dbg !136
  %idx = call i64 @List.__index(i64 %names3, i64 %i4), !dbg !136
  %name5 = load ptr, ptr %name, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !136
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !136
  %cond6 = trunc i64 %streq to i1, !dbg !136
  br i1 %cond6, label %then, label %else, !dbg !136

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !137

then:                                             ; preds = %while.body
  ret i1 true, !dbg !138

else:                                             ; preds = %while.body
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !139
  %add = add i64 %i7, 1, !dbg !139
  store i64 %add, ptr %i, align 8, !dbg !139
  br label %while.cond, !dbg !139
}

define internal i64 @lookup_state(ptr %0, ptr %1, ptr %2) !dbg !140 {
entry:
  %names = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %names, align 8, !dbg !137
  %states = alloca ptr, align 8, !dbg !137
  store ptr %1, ptr %states, align 8, !dbg !137
  %name = alloca ptr, align 8, !dbg !137
  store ptr %2, ptr %name, align 8, !dbg !137
  %i = alloca i64, align 8, !dbg !144
  store i64 0, ptr %i, align 8, !dbg !144
    #dbg_declare(ptr %i, !142, !DIExpression(), !145)
  %names1 = load i64, ptr %names, align 8, !dbg !146
  %call = call i64 @List.len(i64 %names1), !dbg !146
  %len = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %len, align 8, !dbg !146
    #dbg_declare(ptr %len, !143, !DIExpression(), !147)
  br label %while.cond, !dbg !148

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !148
  %lt = icmp slt i64 %i2, %call, !dbg !148
  %lt.i64 = zext i1 %lt to i64, !dbg !148
  %cond = trunc i64 %lt.i64 to i1, !dbg !148
  br i1 %cond, label %while.body, label %while.end, !dbg !148

while.body:                                       ; preds = %while.cond
  %names3 = load i64, ptr %names, align 8, !dbg !148
  %i4 = load i64, ptr %i, align 8, !dbg !148
  %idx = call i64 @List.__index(i64 %names3, i64 %i4), !dbg !148
  %name5 = load ptr, ptr %name, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !148
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !148
  %cond6 = trunc i64 %streq to i1, !dbg !148
  br i1 %cond6, label %then, label %else, !dbg !148

while.end:                                        ; preds = %while.cond
  ret i64 2, !dbg !149

then:                                             ; preds = %while.body
  %states7 = load i64, ptr %states, align 8, !dbg !150
  %i8 = load i64, ptr %i, align 8, !dbg !150
  %idx9 = call i64 @List.__index(i64 %states7, i64 %i8), !dbg !150
  ret i64 %idx9, !dbg !150

else:                                             ; preds = %while.body
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !151
  %add = add i64 %i10, 1, !dbg !151
  store i64 %add, ptr %i, align 8, !dbg !151
  br label %while.cond, !dbg !151
}

define internal i64 @merge_two_states(i64 %0, i64 %1) !dbg !152 {
entry:
  %a = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %a, align 8, !dbg !149
  %b = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %b, align 8, !dbg !149
  %a1 = load i64, ptr %a, align 8, !dbg !149
  %eq = icmp eq i64 %a1, 2, !dbg !149
  %eq.i64 = zext i1 %eq to i64, !dbg !149
  %cond = trunc i64 %eq.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !149
  %eq3 = icmp eq i64 %b2, 2, !dbg !149
  %eq.i644 = zext i1 %eq3 to i64, !dbg !149
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !149
  br i1 %cond5, label %then6, label %else7, !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %a9 = load i64, ptr %a, align 8, !dbg !153
  %eq10 = icmp eq i64 %a9, 1, !dbg !153
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !153
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !153
  br i1 %cond12, label %then13, label %else14, !dbg !153

then6:                                            ; preds = %then
  ret i64 2, !dbg !154

else7:                                            ; preds = %then
  br label %merge8, !dbg !154

merge8:                                           ; preds = %else7
  ret i64 1, !dbg !153

then13:                                           ; preds = %merge
  ret i64 1, !dbg !155

else14:                                           ; preds = %merge
  br label %merge15, !dbg !155

merge15:                                          ; preds = %else14
  %a16 = load i64, ptr %a, align 8, !dbg !155
  %eq17 = icmp eq i64 %a16, 0, !dbg !155
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !155
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !155
  br i1 %cond19, label %then20, label %else21, !dbg !155

then20:                                           ; preds = %merge15
  %b23 = load i64, ptr %b, align 8, !dbg !155
  %eq24 = icmp eq i64 %b23, 2, !dbg !155
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !155
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !155
  br i1 %cond26, label %then27, label %else28, !dbg !155

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !156

merge22:                                          ; preds = %else21
  %b44 = load i64, ptr %b, align 8, !dbg !156
  %eq45 = icmp eq i64 %b44, 2, !dbg !156
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !156
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !156
  br i1 %cond47, label %then48, label %else49, !dbg !156

then27:                                           ; preds = %then20
  ret i64 1, !dbg !157

else28:                                           ; preds = %then20
  br label %merge29, !dbg !157

merge29:                                          ; preds = %else28
  %b30 = load i64, ptr %b, align 8, !dbg !157
  %eq31 = icmp eq i64 %b30, 1, !dbg !157
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !157
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !157
  br i1 %cond33, label %then34, label %else35, !dbg !157

then34:                                           ; preds = %merge29
  ret i64 1, !dbg !158

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !158

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !158
  %eq38 = icmp eq i64 %b37, 0, !dbg !158
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !158
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !158
  br i1 %cond40, label %then41, label %else42, !dbg !158

then41:                                           ; preds = %merge36
  ret i64 0, !dbg !159

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !159

merge43:                                          ; preds = %else42
  ret i64 0, !dbg !156

then48:                                           ; preds = %merge22
  ret i64 1, !dbg !160

else49:                                           ; preds = %merge22
  br label %merge50, !dbg !160

merge50:                                          ; preds = %else49
  %b51 = load i64, ptr %b, align 8, !dbg !160
  %eq52 = icmp eq i64 %b51, 1, !dbg !160
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !160
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !160
  br i1 %cond54, label %then55, label %else56, !dbg !160

then55:                                           ; preds = %merge50
  ret i64 1, !dbg !161

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !161

merge57:                                          ; preds = %else56
  %b58 = load i64, ptr %b, align 8, !dbg !161
  %eq59 = icmp eq i64 %b58, 0, !dbg !161
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !161
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !161
  br i1 %cond61, label %then62, label %else63, !dbg !161

then62:                                           ; preds = %merge57
  ret i64 0, !dbg !162

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !162

merge64:                                          ; preds = %else63
  ret i64 3, !dbg !163
}

define void @InitTracker.merge_branch(ptr %0, ptr %1, ptr %2) !dbg !128 {
entry:
  %self = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %self, align 8, !dbg !122
  %branch_names = alloca ptr, align 8, !dbg !122
  store ptr %1, ptr %branch_names, align 8, !dbg !122
  %branch_states = alloca ptr, align 8, !dbg !122
  store ptr %2, ptr %branch_states, align 8, !dbg !122
  %self1 = load ptr, ptr %self, align 8, !dbg !164
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !164
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !164
  %call = call ptr @InitTracker.snapshot_names(ptr %a.ptr), !dbg !164
  %r.nat = ptrtoint ptr %call to i64, !dbg !164
  %cur_names = alloca i64, align 8, !dbg !164
  store i64 %r.nat, ptr %cur_names, align 8, !dbg !164
    #dbg_declare(ptr %cur_names, !130, !DIExpression(), !165)
  %self2 = load ptr, ptr %self, align 8, !dbg !127
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !127
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !127
  %call5 = call ptr @InitTracker.snapshot_states(ptr %a.ptr4), !dbg !127
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !127
  %cur_states = alloca i64, align 8, !dbg !127
  store i64 %r.nat6, ptr %cur_states, align 8, !dbg !127
    #dbg_declare(ptr %cur_states, !131, !DIExpression(), !166)
  %self7 = load ptr, ptr %self, align 8, !dbg !127
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !127
  %branch_names9 = load i64, ptr %branch_names, align 8, !dbg !127
  %branch_states10 = load i64, ptr %branch_states, align 8, !dbg !127
  %a.ptr11 = inttoptr i64 %v.i648 to ptr, !dbg !127
  %a.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !127
  %a.ptr13 = inttoptr i64 %r.nat6 to ptr, !dbg !127
  %a.ptr14 = inttoptr i64 %branch_names9 to ptr, !dbg !127
  %a.ptr15 = inttoptr i64 %branch_states10 to ptr, !dbg !127
  call void @InitTracker.merge(ptr %a.ptr11, ptr %a.ptr12, ptr %a.ptr13, ptr %a.ptr14, ptr %a.ptr15), !dbg !127
  ret void, !dbg !127
}

define internal i1 @is_undefined_expr(ptr %0) !dbg !167 {
entry:
  %e = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %e, align 8, !dbg !163
  %e1 = load ptr, ptr %e, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !163
  %match.res = alloca i64, align 8, !dbg !163
  store i64 0, ptr %match.res, align 8, !dbg !163
  %is.null = icmp eq i64 %v.i64, 0, !dbg !163
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !163

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !163
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !163
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !163
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !163
  br label %tag.done, !dbg !163

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !163
  br label %tag.done, !dbg !163

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !163
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !163
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !163
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !163
  %ctag = zext i8 %ctag.i8 to i64, !dbg !163
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !163
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !163

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !168
  %r.i13 = trunc i64 %match.val to i1, !dbg !168
  ret i1 %r.i13, !dbg !168

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !163
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !163
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !163
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !169
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !169
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !169
  %r.i1 = trunc i64 %streq to i1, !dbg !169
  ret i1 %r.i1, !dbg !169

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !169

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !168
}

declare i64 @Expr.Ident()

declare i64 @IdentExpr.__field_get_name(i64)

define void @Checker.check_init(ptr %0, ptr %1) !dbg !170 {
entry:
  %self = alloca ptr, align 8, !dbg !168
  store ptr %0, ptr %self, align 8, !dbg !168
  %block = alloca ptr, align 8, !dbg !168
  store ptr %1, ptr %block, align 8, !dbg !168
  %tracker = alloca ptr, align 8, !dbg !173
  %call = call ptr @InitTracker.new(), !dbg !173
  %r.nat = ptrtoint ptr %call to i64, !dbg !173
  store i64 %r.nat, ptr %tracker, align 8, !dbg !173
    #dbg_declare(ptr %tracker, !172, !DIExpression(), !174)
  %self1 = load i64, ptr %self, align 8, !dbg !173
  %tracker2 = load ptr, ptr %tracker, align 8, !dbg !173
  %v.i64 = ptrtoint ptr %tracker2 to i64, !dbg !173
  %block3 = load i64, ptr %block, align 8, !dbg !173
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !173
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !173
  %a.ptr5 = inttoptr i64 %block3 to ptr, !dbg !173
  call void @Checker.check_init_block(ptr %a.ptr, ptr %a.ptr4, ptr %a.ptr5), !dbg !173
  ret void, !dbg !173
}

define void @Checker.check_init_block(ptr %0, ptr %1, ptr %2) !dbg !175 {
entry:
  %self = alloca ptr, align 8, !dbg !173
  store ptr %0, ptr %self, align 8, !dbg !173
  %tracker = alloca ptr, align 8, !dbg !173
  store ptr %1, ptr %tracker, align 8, !dbg !173
  %block = alloca ptr, align 8, !dbg !173
  store ptr %2, ptr %block, align 8, !dbg !173
  %block1 = load i64, ptr %block, align 8, !dbg !176
  %xm.ptr = inttoptr i64 %block1 to ptr, !dbg !176
  %fget = call i64 @Block.__field_get_stmts(ptr %xm.ptr), !dbg !176
  %len = call i64 @List.len(i64 %fget), !dbg !176
  %__iter_i = alloca i64, align 8, !dbg !176
  %s = alloca i64, align 8, !dbg !176
  store i64 0, ptr %__iter_i, align 8, !dbg !176
  br label %iter.cond, !dbg !176

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !176
  %cmp = icmp slt i64 %i, %len, !dbg !176
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !176

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !176
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !176
  store i64 %elem, ptr %s, align 8, !dbg !176
  %self2 = load i64, ptr %self, align 8, !dbg !176
  %tracker3 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %tracker3 to i64, !dbg !176
  %s4 = load i64, ptr %s, align 8, !dbg !176
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !176
  %a.ptr5 = inttoptr i64 %v.i64 to ptr, !dbg !176
  %a.ptr6 = inttoptr i64 %s4 to ptr, !dbg !176
  call void @Checker.check_init_stmt(ptr %a.ptr, ptr %a.ptr5, ptr %a.ptr6), !dbg !176
  br label %iter.inc, !dbg !176

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !176
  %i.next = add i64 %i.inc, 1, !dbg !176
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !176
  br label %iter.cond, !dbg !176

iter.end:                                         ; preds = %iter.cond
  ret void, !dbg !176
}

declare i64 @Block.__field_get_stmts(i64)

define void @Checker.check_init_stmt(ptr %0, ptr %1, ptr %2) !dbg !177 {
entry:
  %self = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %self, align 8, !dbg !176
  %tracker = alloca ptr, align 8, !dbg !176
  store ptr %1, ptr %tracker, align 8, !dbg !176
  %s = alloca ptr, align 8, !dbg !176
  store ptr %2, ptr %s, align 8, !dbg !176
  %s1 = load ptr, ptr %s, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !176
  %match.res = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res, align 8, !dbg !176
  %is.null = icmp eq i64 %v.i64, 0, !dbg !176
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !176

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %tag.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr, i32 0, i32 0, !dbg !176
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !176
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !176
  br label %tag.done, !dbg !176

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !176
  br label %tag.done, !dbg !176

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !176
  %ctor.ptr = call ptr @Stmt.VarDecl(), !dbg !176
  %ctag.ptr = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !176
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !176
  %ctag = zext i8 %ctag.i8 to i64, !dbg !176
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !176
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !176

match.end:                                        ; preds = %match.arm310, %match.next306, %match.arm300, %match.arm282, %match.arm264, %match.end226, %match.arm148, %match.end132, %match.end91, %match.arm36, %match.end4
  %match.val319 = load i64, ptr %match.res, align 8, !dbg !181
  ret void, !dbg !181

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !176
  %pay.ptr = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !176
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !176
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !176
  %fget = call i64 @VarDeclStmt.__field_get_value(ptr %xm.ptr), !dbg !176
  %match.res2 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res2, align 8, !dbg !176
  %tag3 = and i64 %fget, 255, !dbg !176
  %tag.val = call i64 @Option.Some(), !dbg !176
  %match.cmp6 = icmp eq i64 %tag3, %tag.val, !dbg !176
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !176

match.next:                                       ; preds = %tag.done
  %ctor.ptr37 = call ptr @Stmt.ConstDecl(), !dbg !176
  %ctag.ptr38 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr37, i32 0, i32 0, !dbg !176
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !176
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !176
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !176
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !176

match.end4:                                       ; preds = %match.arm27, %match.next7, %merge
  %match.val = load i64, ptr %match.res2, align 8, !dbg !176
  store i64 %match.val, ptr %match.res, align 8, !dbg !176
  br label %match.end, !dbg !176

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %fget, 8, !dbg !176
  %a.ptr = inttoptr i64 %payload8 to ptr, !dbg !176
  %call = call i1 @is_undefined_expr(ptr %a.ptr), !dbg !176
  %p.nat = zext i1 %call to i64, !dbg !176
  %cond = trunc i64 %p.nat to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

match.next7:                                      ; preds = %match.arm
  %tag.val28 = call i64 @Option.None(), !dbg !176
  %match.cmp29 = icmp eq i64 %tag3, %tag.val28, !dbg !176
  br i1 %match.cmp29, label %match.arm27, label %match.end4, !dbg !176

then:                                             ; preds = %match.arm5
  %tracker9 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i6410 = ptrtoint ptr %tracker9 to i64, !dbg !176
  %xm.ptr11 = inttoptr i64 %payload to ptr, !dbg !176
  %fget12 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr11), !dbg !176
  %a.ptr13 = inttoptr i64 %v.i6410 to ptr, !dbg !176
  %a.ptr14 = inttoptr i64 %fget12 to ptr, !dbg !176
  call void @InitTracker.set_state(ptr %a.ptr13, ptr %a.ptr14, i64 3), !dbg !176
  br label %merge, !dbg !176

else:                                             ; preds = %match.arm5
  %self15 = load i64, ptr %self, align 8, !dbg !176
  %tracker16 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i6417 = ptrtoint ptr %tracker16 to i64, !dbg !176
  %a.ptr18 = inttoptr i64 %self15 to ptr, !dbg !176
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !176
  %a.ptr20 = inttoptr i64 %payload8 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr18, ptr %a.ptr19, ptr %a.ptr20), !dbg !176
  %tracker21 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i6422 = ptrtoint ptr %tracker21 to i64, !dbg !176
  %xm.ptr23 = inttoptr i64 %payload to ptr, !dbg !176
  %fget24 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr23), !dbg !176
  %a.ptr25 = inttoptr i64 %v.i6422 to ptr, !dbg !176
  %a.ptr26 = inttoptr i64 %fget24 to ptr, !dbg !176
  call void @InitTracker.set_state(ptr %a.ptr25, ptr %a.ptr26, i64 2), !dbg !176
  br label %merge, !dbg !176

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !176
  store i64 %ifval, ptr %match.res2, align 8, !dbg !176
  br label %match.end4, !dbg !176

match.arm27:                                      ; preds = %match.next7
  %tracker30 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i6431 = ptrtoint ptr %tracker30 to i64, !dbg !176
  %xm.ptr32 = inttoptr i64 %payload to ptr, !dbg !176
  %fget33 = call i64 @VarDeclStmt.__field_get_name(ptr %xm.ptr32), !dbg !176
  %a.ptr34 = inttoptr i64 %v.i6431 to ptr, !dbg !176
  %a.ptr35 = inttoptr i64 %fget33 to ptr, !dbg !176
  call void @InitTracker.set_state(ptr %a.ptr34, ptr %a.ptr35, i64 0), !dbg !176
  store i64 0, ptr %match.res2, align 8, !dbg !176
  br label %match.end4, !dbg !176

match.arm36:                                      ; preds = %match.next
  %subj.ptr243 = inttoptr i64 %v.i64 to ptr, !dbg !176
  %pay.ptr44 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr243, i32 0, i32 1, !dbg !176
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !176
  %self46 = load i64, ptr %self, align 8, !dbg !176
  %tracker47 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i6448 = ptrtoint ptr %tracker47 to i64, !dbg !176
  %xm.ptr49 = inttoptr i64 %payload45 to ptr, !dbg !176
  %fget50 = call i64 @ConstDeclStmt.__field_get_value(ptr %xm.ptr49), !dbg !176
  %a.ptr51 = inttoptr i64 %self46 to ptr, !dbg !176
  %a.ptr52 = inttoptr i64 %v.i6448 to ptr, !dbg !176
  %a.ptr53 = inttoptr i64 %fget50 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr51, ptr %a.ptr52, ptr %a.ptr53), !dbg !176
  %tracker54 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i6455 = ptrtoint ptr %tracker54 to i64, !dbg !176
  %xm.ptr56 = inttoptr i64 %payload45 to ptr, !dbg !176
  %fget57 = call i64 @ConstDeclStmt.__field_get_name(ptr %xm.ptr56), !dbg !176
  %a.ptr58 = inttoptr i64 %v.i6455 to ptr, !dbg !176
  %a.ptr59 = inttoptr i64 %fget57 to ptr, !dbg !176
  call void @InitTracker.set_state(ptr %a.ptr58, ptr %a.ptr59, i64 2), !dbg !176
  store i64 0, ptr %match.res, align 8, !dbg !176
  br label %match.end, !dbg !176

match.next42:                                     ; preds = %match.next
  %ctor.ptr61 = call ptr @Stmt.Assign(), !dbg !176
  %ctag.ptr62 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr61, i32 0, i32 0, !dbg !176
  %ctag.i863 = load i8, ptr %ctag.ptr62, align 1, !dbg !176
  %ctag64 = zext i8 %ctag.i863 to i64, !dbg !176
  %match.cmp65 = icmp eq i64 %tag, %ctag64, !dbg !176
  br i1 %match.cmp65, label %match.arm60, label %match.next66, !dbg !176

match.arm60:                                      ; preds = %match.next42
  %subj.ptr267 = inttoptr i64 %v.i64 to ptr, !dbg !176
  %pay.ptr68 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr267, i32 0, i32 1, !dbg !176
  %payload69 = load i64, ptr %pay.ptr68, align 8, !dbg !176
  %self70 = load i64, ptr %self, align 8, !dbg !176
  %tracker71 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i6472 = ptrtoint ptr %tracker71 to i64, !dbg !176
  %xm.ptr73 = inttoptr i64 %payload69 to ptr, !dbg !176
  %fget74 = call i64 @AssignStmt.__field_get_value(ptr %xm.ptr73), !dbg !176
  %a.ptr75 = inttoptr i64 %self70 to ptr, !dbg !176
  %a.ptr76 = inttoptr i64 %v.i6472 to ptr, !dbg !176
  %a.ptr77 = inttoptr i64 %fget74 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr75, ptr %a.ptr76, ptr %a.ptr77), !dbg !176
  %xm.ptr78 = inttoptr i64 %payload69 to ptr, !dbg !176
  %fget79 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr78), !dbg !176
  %match.res80 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res80, align 8, !dbg !176
  %is.null81 = icmp eq i64 %fget79, 0, !dbg !176
  br i1 %is.null81, label %tag.null83, label %tag.gep82, !dbg !176

match.next66:                                     ; preds = %match.next42
  %ctor.ptr119 = call ptr @Stmt.Return(), !dbg !176
  %ctag.ptr120 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr119, i32 0, i32 0, !dbg !176
  %ctag.i8121 = load i8, ptr %ctag.ptr120, align 1, !dbg !176
  %ctag122 = zext i8 %ctag.i8121 to i64, !dbg !176
  %match.cmp123 = icmp eq i64 %tag, %ctag122, !dbg !176
  br i1 %match.cmp123, label %match.arm118, label %match.next124, !dbg !176

tag.gep82:                                        ; preds = %match.arm60
  %subj.ptr85 = inttoptr i64 %fget79 to ptr, !dbg !176
  %tag.ptr86 = getelementptr inbounds nuw %Expr, ptr %subj.ptr85, i32 0, i32 0, !dbg !176
  %tag.i887 = load i8, ptr %tag.ptr86, align 1, !dbg !176
  %tag.ext88 = zext i8 %tag.i887 to i64, !dbg !176
  br label %tag.done84, !dbg !176

tag.null83:                                       ; preds = %match.arm60
  %tag.mask89 = and i64 %fget79, 255, !dbg !176
  br label %tag.done84, !dbg !176

tag.done84:                                       ; preds = %tag.null83, %tag.gep82
  %tag90 = phi i64 [ %tag.ext88, %tag.gep82 ], [ %tag.mask89, %tag.null83 ], !dbg !176
  %ctor.ptr93 = call ptr @Expr.Ident(), !dbg !176
  %ctag.ptr94 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr93, i32 0, i32 0, !dbg !176
  %ctag.i895 = load i8, ptr %ctag.ptr94, align 1, !dbg !176
  %ctag96 = zext i8 %ctag.i895 to i64, !dbg !176
  %match.cmp97 = icmp eq i64 %tag90, %ctag96, !dbg !176
  br i1 %match.cmp97, label %match.arm92, label %match.next98, !dbg !176

match.end91:                                      ; preds = %match.arm108, %match.arm92
  %match.val117 = load i64, ptr %match.res80, align 8, !dbg !176
  store i64 %match.val117, ptr %match.res, align 8, !dbg !176
  br label %match.end, !dbg !176

match.arm92:                                      ; preds = %tag.done84
  %subj.ptr299 = inttoptr i64 %fget79 to ptr, !dbg !176
  %pay.ptr100 = getelementptr inbounds nuw %Expr, ptr %subj.ptr299, i32 0, i32 1, !dbg !176
  %payload101 = load i64, ptr %pay.ptr100, align 8, !dbg !176
  %tracker102 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64103 = ptrtoint ptr %tracker102 to i64, !dbg !176
  %xm.ptr104 = inttoptr i64 %payload101 to ptr, !dbg !176
  %fget105 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr104), !dbg !176
  %a.ptr106 = inttoptr i64 %v.i64103 to ptr, !dbg !176
  %a.ptr107 = inttoptr i64 %fget105 to ptr, !dbg !176
  call void @InitTracker.set_state(ptr %a.ptr106, ptr %a.ptr107, i64 2), !dbg !176
  store i64 0, ptr %match.res80, align 8, !dbg !176
  br label %match.end91, !dbg !176

match.next98:                                     ; preds = %tag.done84
  br label %match.arm108, !dbg !176

match.arm108:                                     ; preds = %match.next98
  %self109 = load i64, ptr %self, align 8, !dbg !176
  %tracker110 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64111 = ptrtoint ptr %tracker110 to i64, !dbg !176
  %xm.ptr112 = inttoptr i64 %payload69 to ptr, !dbg !176
  %fget113 = call i64 @AssignStmt.__field_get_target(ptr %xm.ptr112), !dbg !176
  %a.ptr114 = inttoptr i64 %self109 to ptr, !dbg !176
  %a.ptr115 = inttoptr i64 %v.i64111 to ptr, !dbg !176
  %a.ptr116 = inttoptr i64 %fget113 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr114, ptr %a.ptr115, ptr %a.ptr116), !dbg !176
  store i64 0, ptr %match.res80, align 8, !dbg !176
  br label %match.end91, !dbg !176

match.arm118:                                     ; preds = %match.next66
  %subj.ptr2125 = inttoptr i64 %v.i64 to ptr, !dbg !176
  %pay.ptr126 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2125, i32 0, i32 1, !dbg !176
  %payload127 = load i64, ptr %pay.ptr126, align 8, !dbg !176
  %xm.ptr128 = inttoptr i64 %payload127 to ptr, !dbg !176
  %fget129 = call i64 @ReturnStmt.__field_get_value(ptr %xm.ptr128), !dbg !176
  %match.res130 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res130, align 8, !dbg !176
  %tag131 = and i64 %fget129, 255, !dbg !176
  %tag.val134 = call i64 @Option.Some(), !dbg !176
  %match.cmp135 = icmp eq i64 %tag131, %tag.val134, !dbg !176
  br i1 %match.cmp135, label %match.arm133, label %match.next136, !dbg !176

match.next124:                                    ; preds = %match.next66
  %ctor.ptr149 = call ptr @Stmt.Expr(), !dbg !176
  %ctag.ptr150 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr149, i32 0, i32 0, !dbg !176
  %ctag.i8151 = load i8, ptr %ctag.ptr150, align 1, !dbg !176
  %ctag152 = zext i8 %ctag.i8151 to i64, !dbg !176
  %match.cmp153 = icmp eq i64 %tag, %ctag152, !dbg !176
  br i1 %match.cmp153, label %match.arm148, label %match.next154, !dbg !176

match.end132:                                     ; preds = %match.arm144, %match.next136, %match.arm133
  %match.val147 = load i64, ptr %match.res130, align 8, !dbg !176
  store i64 %match.val147, ptr %match.res, align 8, !dbg !176
  br label %match.end, !dbg !176

match.arm133:                                     ; preds = %match.arm118
  %payload137 = ashr i64 %fget129, 8, !dbg !176
  %self138 = load i64, ptr %self, align 8, !dbg !176
  %tracker139 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64140 = ptrtoint ptr %tracker139 to i64, !dbg !176
  %a.ptr141 = inttoptr i64 %self138 to ptr, !dbg !176
  %a.ptr142 = inttoptr i64 %v.i64140 to ptr, !dbg !176
  %a.ptr143 = inttoptr i64 %payload137 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr141, ptr %a.ptr142, ptr %a.ptr143), !dbg !176
  store i64 0, ptr %match.res130, align 8, !dbg !176
  br label %match.end132, !dbg !176

match.next136:                                    ; preds = %match.arm118
  %tag.val145 = call i64 @Option.None(), !dbg !176
  %match.cmp146 = icmp eq i64 %tag131, %tag.val145, !dbg !176
  br i1 %match.cmp146, label %match.arm144, label %match.end132, !dbg !176

match.arm144:                                     ; preds = %match.next136
  br label %match.end132, !dbg !176

match.arm148:                                     ; preds = %match.next124
  %subj.ptr2155 = inttoptr i64 %v.i64 to ptr, !dbg !176
  %pay.ptr156 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2155, i32 0, i32 1, !dbg !176
  %payload157 = load i64, ptr %pay.ptr156, align 8, !dbg !176
  %self158 = load i64, ptr %self, align 8, !dbg !176
  %tracker159 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64160 = ptrtoint ptr %tracker159 to i64, !dbg !176
  %xm.ptr161 = inttoptr i64 %payload157 to ptr, !dbg !176
  %fget162 = call i64 @ExprStmt.__field_get_expr(ptr %xm.ptr161), !dbg !176
  %a.ptr163 = inttoptr i64 %self158 to ptr, !dbg !176
  %a.ptr164 = inttoptr i64 %v.i64160 to ptr, !dbg !176
  %a.ptr165 = inttoptr i64 %fget162 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr163, ptr %a.ptr164, ptr %a.ptr165), !dbg !176
  store i64 0, ptr %match.res, align 8, !dbg !176
  br label %match.end, !dbg !176

match.next154:                                    ; preds = %match.next124
  %ctor.ptr167 = call ptr @Stmt.For(), !dbg !176
  %ctag.ptr168 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr167, i32 0, i32 0, !dbg !176
  %ctag.i8169 = load i8, ptr %ctag.ptr168, align 1, !dbg !176
  %ctag170 = zext i8 %ctag.i8169 to i64, !dbg !176
  %match.cmp171 = icmp eq i64 %tag, %ctag170, !dbg !176
  br i1 %match.cmp171, label %match.arm166, label %match.next172, !dbg !176

match.arm166:                                     ; preds = %match.next154
  %subj.ptr2173 = inttoptr i64 %v.i64 to ptr, !dbg !176
  %pay.ptr174 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2173, i32 0, i32 1, !dbg !176
  %payload175 = load i64, ptr %pay.ptr174, align 8, !dbg !176
  %xm.ptr176 = inttoptr i64 %payload175 to ptr, !dbg !176
  %fget177 = call i64 @ForStmt.__field_get_iter(ptr %xm.ptr176), !dbg !176
  %match.res178 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res178, align 8, !dbg !176
  %tag179 = and i64 %fget177, 255, !dbg !176
  %tag.val182 = call i64 @Option.Some(), !dbg !176
  %match.cmp183 = icmp eq i64 %tag179, %tag.val182, !dbg !176
  br i1 %match.cmp183, label %match.arm181, label %match.next184, !dbg !176

match.next172:                                    ; preds = %match.next154
  %ctor.ptr265 = call ptr @Stmt.Defer(), !dbg !181
  %ctag.ptr266 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr265, i32 0, i32 0, !dbg !181
  %ctag.i8267 = load i8, ptr %ctag.ptr266, align 1, !dbg !181
  %ctag268 = zext i8 %ctag.i8267 to i64, !dbg !181
  %match.cmp269 = icmp eq i64 %tag, %ctag268, !dbg !181
  br i1 %match.cmp269, label %match.arm264, label %match.next270, !dbg !181

match.end180:                                     ; preds = %match.arm192, %match.next184, %match.arm181
  %match.val195 = load i64, ptr %match.res178, align 8, !dbg !176
  %xm.ptr196 = inttoptr i64 %payload175 to ptr, !dbg !176
  %fget197 = call i64 @ForStmt.__field_get_range(ptr %xm.ptr196), !dbg !176
  %match.res198 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res198, align 8, !dbg !176
  %tag199 = and i64 %fget197, 255, !dbg !176
  %tag.val202 = call i64 @Option.Some(), !dbg !176
  %match.cmp203 = icmp eq i64 %tag199, %tag.val202, !dbg !176
  br i1 %match.cmp203, label %match.arm201, label %match.next204, !dbg !176

match.arm181:                                     ; preds = %match.arm166
  %payload185 = ashr i64 %fget177, 8, !dbg !176
  %self186 = load i64, ptr %self, align 8, !dbg !176
  %tracker187 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64188 = ptrtoint ptr %tracker187 to i64, !dbg !176
  %a.ptr189 = inttoptr i64 %self186 to ptr, !dbg !176
  %a.ptr190 = inttoptr i64 %v.i64188 to ptr, !dbg !176
  %a.ptr191 = inttoptr i64 %payload185 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr189, ptr %a.ptr190, ptr %a.ptr191), !dbg !176
  store i64 0, ptr %match.res178, align 8, !dbg !176
  br label %match.end180, !dbg !176

match.next184:                                    ; preds = %match.arm166
  %tag.val193 = call i64 @Option.None(), !dbg !176
  %match.cmp194 = icmp eq i64 %tag179, %tag.val193, !dbg !176
  br i1 %match.cmp194, label %match.arm192, label %match.end180, !dbg !176

match.arm192:                                     ; preds = %match.next184
  br label %match.end180, !dbg !176

match.end200:                                     ; preds = %match.arm218, %match.next204, %match.arm201
  %match.val221 = load i64, ptr %match.res198, align 8, !dbg !176
  %xm.ptr222 = inttoptr i64 %payload175 to ptr, !dbg !176
  %fget223 = call i64 @ForStmt.__field_get_cond(ptr %xm.ptr222), !dbg !176
  %match.res224 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res224, align 8, !dbg !176
  %tag225 = and i64 %fget223, 255, !dbg !176
  %tag.val228 = call i64 @Option.Some(), !dbg !176
  %match.cmp229 = icmp eq i64 %tag225, %tag.val228, !dbg !176
  br i1 %match.cmp229, label %match.arm227, label %match.next230, !dbg !176

match.arm201:                                     ; preds = %match.end180
  %payload205 = ashr i64 %fget197, 8, !dbg !176
  %self206 = load i64, ptr %self, align 8, !dbg !176
  %tracker207 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64208 = ptrtoint ptr %tracker207 to i64, !dbg !176
  %a.ptr209 = inttoptr i64 %self206 to ptr, !dbg !176
  %a.ptr210 = inttoptr i64 %v.i64208 to ptr, !dbg !176
  %a.ptr211 = inttoptr i64 %payload205 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr209, ptr %a.ptr210, ptr %a.ptr211), !dbg !176
  %self212 = load i64, ptr %self, align 8, !dbg !176
  %tracker213 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64214 = ptrtoint ptr %tracker213 to i64, !dbg !176
  %a.ptr215 = inttoptr i64 %self212 to ptr, !dbg !176
  %a.ptr216 = inttoptr i64 %v.i64214 to ptr, !dbg !176
  %a.ptr217 = inttoptr i64 %payload205 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr215, ptr %a.ptr216, ptr %a.ptr217), !dbg !176
  store i64 0, ptr %match.res198, align 8, !dbg !176
  br label %match.end200, !dbg !176

match.next204:                                    ; preds = %match.end180
  %tag.val219 = call i64 @Option.None(), !dbg !176
  %match.cmp220 = icmp eq i64 %tag199, %tag.val219, !dbg !176
  br i1 %match.cmp220, label %match.arm218, label %match.end200, !dbg !176

match.arm218:                                     ; preds = %match.next204
  br label %match.end200, !dbg !176

match.end226:                                     ; preds = %match.arm238, %match.next230, %match.arm227
  %match.val241 = load i64, ptr %match.res224, align 8, !dbg !176
  %tracker242 = load ptr, ptr %tracker, align 8, !dbg !182
  %v.i64243 = ptrtoint ptr %tracker242 to i64, !dbg !182
  %a.ptr244 = inttoptr i64 %v.i64243 to ptr, !dbg !182
  %call245 = call ptr @InitTracker.snapshot_names(ptr %a.ptr244), !dbg !182
  %r.nat = ptrtoint ptr %call245 to i64, !dbg !182
  %saved_names = alloca i64, align 8, !dbg !182
  store i64 %r.nat, ptr %saved_names, align 8, !dbg !182
    #dbg_declare(ptr %saved_names, !179, !DIExpression(), !183)
  %tracker246 = load ptr, ptr %tracker, align 8, !dbg !181
  %v.i64247 = ptrtoint ptr %tracker246 to i64, !dbg !181
  %a.ptr248 = inttoptr i64 %v.i64247 to ptr, !dbg !181
  %call249 = call ptr @InitTracker.snapshot_states(ptr %a.ptr248), !dbg !181
  %r.nat250 = ptrtoint ptr %call249 to i64, !dbg !181
  %saved_states = alloca i64, align 8, !dbg !181
  store i64 %r.nat250, ptr %saved_states, align 8, !dbg !181
    #dbg_declare(ptr %saved_states, !180, !DIExpression(), !184)
  %self251 = load i64, ptr %self, align 8, !dbg !181
  %tracker252 = load ptr, ptr %tracker, align 8, !dbg !181
  %v.i64253 = ptrtoint ptr %tracker252 to i64, !dbg !181
  %xm.ptr254 = inttoptr i64 %payload175 to ptr, !dbg !181
  %fget255 = call i64 @ForStmt.__field_get_body(ptr %xm.ptr254), !dbg !181
  %a.ptr256 = inttoptr i64 %self251 to ptr, !dbg !181
  %a.ptr257 = inttoptr i64 %v.i64253 to ptr, !dbg !181
  %a.ptr258 = inttoptr i64 %fget255 to ptr, !dbg !181
  call void @Checker.check_init_block(ptr %a.ptr256, ptr %a.ptr257, ptr %a.ptr258), !dbg !181
  %tracker259 = load ptr, ptr %tracker, align 8, !dbg !181
  %v.i64260 = ptrtoint ptr %tracker259 to i64, !dbg !181
  %a.ptr261 = inttoptr i64 %v.i64260 to ptr, !dbg !181
  %a.ptr262 = inttoptr i64 %r.nat to ptr, !dbg !181
  %a.ptr263 = inttoptr i64 %r.nat250 to ptr, !dbg !181
  call void @InitTracker.restore(ptr %a.ptr261, ptr %a.ptr262, ptr %a.ptr263), !dbg !181
  store i64 0, ptr %match.res, align 8, !dbg !181
  br label %match.end, !dbg !181

match.arm227:                                     ; preds = %match.end200
  %payload231 = ashr i64 %fget223, 8, !dbg !176
  %self232 = load i64, ptr %self, align 8, !dbg !176
  %tracker233 = load ptr, ptr %tracker, align 8, !dbg !176
  %v.i64234 = ptrtoint ptr %tracker233 to i64, !dbg !176
  %a.ptr235 = inttoptr i64 %self232 to ptr, !dbg !176
  %a.ptr236 = inttoptr i64 %v.i64234 to ptr, !dbg !176
  %a.ptr237 = inttoptr i64 %payload231 to ptr, !dbg !176
  call void @Checker.check_init_expr(ptr %a.ptr235, ptr %a.ptr236, ptr %a.ptr237), !dbg !176
  store i64 0, ptr %match.res224, align 8, !dbg !176
  br label %match.end226, !dbg !176

match.next230:                                    ; preds = %match.end200
  %tag.val239 = call i64 @Option.None(), !dbg !176
  %match.cmp240 = icmp eq i64 %tag225, %tag.val239, !dbg !176
  br i1 %match.cmp240, label %match.arm238, label %match.end226, !dbg !176

match.arm238:                                     ; preds = %match.next230
  br label %match.end226, !dbg !176

match.arm264:                                     ; preds = %match.next172
  %subj.ptr2271 = inttoptr i64 %v.i64 to ptr, !dbg !181
  %pay.ptr272 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2271, i32 0, i32 1, !dbg !181
  %payload273 = load i64, ptr %pay.ptr272, align 8, !dbg !181
  %self274 = load i64, ptr %self, align 8, !dbg !181
  %tracker275 = load ptr, ptr %tracker, align 8, !dbg !181
  %v.i64276 = ptrtoint ptr %tracker275 to i64, !dbg !181
  %xm.ptr277 = inttoptr i64 %payload273 to ptr, !dbg !181
  %fget278 = call i64 @DeferStmt.__field_get_call(ptr %xm.ptr277), !dbg !181
  %a.ptr279 = inttoptr i64 %self274 to ptr, !dbg !181
  %a.ptr280 = inttoptr i64 %v.i64276 to ptr, !dbg !181
  %a.ptr281 = inttoptr i64 %fget278 to ptr, !dbg !181
  call void @Checker.check_init_expr(ptr %a.ptr279, ptr %a.ptr280, ptr %a.ptr281), !dbg !181
  store i64 0, ptr %match.res, align 8, !dbg !181
  br label %match.end, !dbg !181

match.next270:                                    ; preds = %match.next172
  %ctor.ptr283 = call ptr @Stmt.Errdefer(), !dbg !181
  %ctag.ptr284 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr283, i32 0, i32 0, !dbg !181
  %ctag.i8285 = load i8, ptr %ctag.ptr284, align 1, !dbg !181
  %ctag286 = zext i8 %ctag.i8285 to i64, !dbg !181
  %match.cmp287 = icmp eq i64 %tag, %ctag286, !dbg !181
  br i1 %match.cmp287, label %match.arm282, label %match.next288, !dbg !181

match.arm282:                                     ; preds = %match.next270
  %subj.ptr2289 = inttoptr i64 %v.i64 to ptr, !dbg !181
  %pay.ptr290 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2289, i32 0, i32 1, !dbg !181
  %payload291 = load i64, ptr %pay.ptr290, align 8, !dbg !181
  %self292 = load i64, ptr %self, align 8, !dbg !181
  %tracker293 = load ptr, ptr %tracker, align 8, !dbg !181
  %v.i64294 = ptrtoint ptr %tracker293 to i64, !dbg !181
  %xm.ptr295 = inttoptr i64 %payload291 to ptr, !dbg !181
  %fget296 = call i64 @ErrdeferStmt.__field_get_call(ptr %xm.ptr295), !dbg !181
  %a.ptr297 = inttoptr i64 %self292 to ptr, !dbg !181
  %a.ptr298 = inttoptr i64 %v.i64294 to ptr, !dbg !181
  %a.ptr299 = inttoptr i64 %fget296 to ptr, !dbg !181
  call void @Checker.check_init_expr(ptr %a.ptr297, ptr %a.ptr298, ptr %a.ptr299), !dbg !181
  store i64 0, ptr %match.res, align 8, !dbg !181
  br label %match.end, !dbg !181

match.next288:                                    ; preds = %match.next270
  %ctor.ptr301 = call ptr @Stmt.Break(), !dbg !181
  %ctag.ptr302 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr301, i32 0, i32 0, !dbg !181
  %ctag.i8303 = load i8, ptr %ctag.ptr302, align 1, !dbg !181
  %ctag304 = zext i8 %ctag.i8303 to i64, !dbg !181
  %match.cmp305 = icmp eq i64 %tag, %ctag304, !dbg !181
  br i1 %match.cmp305, label %match.arm300, label %match.next306, !dbg !181

match.arm300:                                     ; preds = %match.next288
  %subj.ptr2307 = inttoptr i64 %v.i64 to ptr, !dbg !181
  %pay.ptr308 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2307, i32 0, i32 1, !dbg !181
  %payload309 = load i64, ptr %pay.ptr308, align 8, !dbg !181
  br label %match.end, !dbg !181

match.next306:                                    ; preds = %match.next288
  %ctor.ptr311 = call ptr @Stmt.Continue(), !dbg !181
  %ctag.ptr312 = getelementptr inbounds nuw %Stmt, ptr %ctor.ptr311, i32 0, i32 0, !dbg !181
  %ctag.i8313 = load i8, ptr %ctag.ptr312, align 1, !dbg !181
  %ctag314 = zext i8 %ctag.i8313 to i64, !dbg !181
  %match.cmp315 = icmp eq i64 %tag, %ctag314, !dbg !181
  br i1 %match.cmp315, label %match.arm310, label %match.end, !dbg !181

match.arm310:                                     ; preds = %match.next306
  %subj.ptr2316 = inttoptr i64 %v.i64 to ptr, !dbg !181
  %pay.ptr317 = getelementptr inbounds nuw %Stmt, ptr %subj.ptr2316, i32 0, i32 1, !dbg !181
  %payload318 = load i64, ptr %pay.ptr317, align 8, !dbg !181
  br label %match.end, !dbg !181
}

declare i64 @Stmt.VarDecl()

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @Option.Some()

declare i64 @VarDeclStmt.__field_get_name(i64)

define void @Checker.check_init_expr(ptr %0, ptr %1, ptr %2) !dbg !185 {
entry:
  %self = alloca ptr, align 8, !dbg !181
  store ptr %0, ptr %self, align 8, !dbg !181
  %tracker = alloca ptr, align 8, !dbg !181
  store ptr %1, ptr %tracker, align 8, !dbg !181
  %e = alloca ptr, align 8, !dbg !181
  store ptr %2, ptr %e, align 8, !dbg !181
  %e1 = load ptr, ptr %e, align 8, !dbg !181
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !181
  %match.res = alloca i64, align 8, !dbg !181
  store i64 0, ptr %match.res, align 8, !dbg !181
  %is.null = icmp eq i64 %v.i64, 0, !dbg !181
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !181

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !181
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !181
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !181
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !181
  br label %tag.done, !dbg !181

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !181
  br label %tag.done, !dbg !181

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !181
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !181
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !181
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !181
  %ctag = zext i8 %ctag.i8 to i64, !dbg !181
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !181
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !181

match.end:                                        ; preds = %match.arm814, %match.next786, %match.arm780, %match.arm762, %match.arm744, %iter.end730, %match.end696, %match.arm633, %match.arm615, %match.arm589, %match.arm572, %match.arm556, %merge514, %match.end309, %match.end244, %match.arm178, %match.arm160, %iter.end, %match.arm115, %match.arm89, %match.arm79, %match.arm69, %match.arm59, %match.arm49, %merge38
  %match.val830 = load i64, ptr %match.res, align 8, !dbg !208
  ret void, !dbg !208

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !181
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !181
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !181
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !181
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !181
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !181
  %cond = trunc i64 %streq to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

match.next:                                       ; preds = %tag.done
  %ctor.ptr50 = call ptr @Expr.IntLit(), !dbg !209
  %ctag.ptr51 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr50, i32 0, i32 0, !dbg !209
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !209
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !209
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !209
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !209

then:                                             ; preds = %match.arm
  ret void, !dbg !210

else:                                             ; preds = %match.arm
  br label %merge, !dbg !210

merge:                                            ; preds = %else
  %tracker2 = load ptr, ptr %tracker, align 8, !dbg !209
  %v.i643 = ptrtoint ptr %tracker2 to i64, !dbg !209
  %xm.ptr4 = inttoptr i64 %payload to ptr, !dbg !209
  %fget5 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr4), !dbg !209
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !209
  %a.ptr6 = inttoptr i64 %fget5 to ptr, !dbg !209
  %call = call i64 @InitTracker.get_state(ptr %a.ptr, ptr %a.ptr6), !dbg !209
  %state = alloca i64, align 8, !dbg !209
  store i64 %call, ptr %state, align 8, !dbg !209
    #dbg_declare(ptr %state, !187, !DIExpression(), !211)
  %eq = icmp eq i64 %call, 0, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !209
  br i1 %cond7, label %then8, label %else9, !dbg !209

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !209
  %xm.ptr12 = inttoptr i64 %payload to ptr, !dbg !209
  %fget13 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr12), !dbg !209
  %field = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !209
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %field), !dbg !209
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !209
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !209
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !209
  %call16 = call i64 @Checker.error(i64 %self11, i64 %fget13, i64 %concat.i6415), !dbg !209
  br label %merge10, !dbg !209

else9:                                            ; preds = %merge
  br label %merge10, !dbg !209

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %call16, %then8 ], [ 0, %else9 ], !dbg !209
  %eq17 = icmp eq i64 %call, 1, !dbg !209
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !209
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !209
  br i1 %cond19, label %then20, label %else21, !dbg !209

then20:                                           ; preds = %merge10
  %self23 = load i64, ptr %self, align 8, !dbg !209
  %xm.ptr24 = inttoptr i64 %payload to ptr, !dbg !209
  %fget25 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr24), !dbg !209
  %field26 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !209
  %concat27 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %field26), !dbg !209
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !209
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !209
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !209
  %call31 = call i64 @Checker.error(i64 %self23, i64 %fget25, i64 %concat.i6430), !dbg !209
  br label %merge22, !dbg !209

else21:                                           ; preds = %merge10
  br label %merge22, !dbg !209

merge22:                                          ; preds = %else21, %then20
  %ifval32 = phi i64 [ %call31, %then20 ], [ 0, %else21 ], !dbg !209
  %eq33 = icmp eq i64 %call, 3, !dbg !209
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !209
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !209
  br i1 %cond35, label %then36, label %else37, !dbg !209

then36:                                           ; preds = %merge22
  %self39 = load i64, ptr %self, align 8, !dbg !209
  %xm.ptr40 = inttoptr i64 %payload to ptr, !dbg !209
  %fget41 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr40), !dbg !209
  %field42 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !209
  %concat43 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %field42), !dbg !209
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !209
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !209
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !209
  %call47 = call i64 @Checker.error(i64 %self39, i64 %fget41, i64 %concat.i6446), !dbg !209
  br label %merge38, !dbg !209

else37:                                           ; preds = %merge22
  br label %merge38, !dbg !209

merge38:                                          ; preds = %else37, %then36
  %ifval48 = phi i64 [ %call47, %then36 ], [ 0, %else37 ], !dbg !209
  store i64 %ifval48, ptr %match.res, align 8, !dbg !209
  br label %match.end, !dbg !209

match.arm49:                                      ; preds = %match.next
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %pay.ptr57 = getelementptr inbounds nuw %Expr, ptr %subj.ptr256, i32 0, i32 1, !dbg !209
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !209
  br label %match.end, !dbg !209

match.next55:                                     ; preds = %match.next
  %ctor.ptr60 = call ptr @Expr.FloatLit(), !dbg !209
  %ctag.ptr61 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr60, i32 0, i32 0, !dbg !209
  %ctag.i862 = load i8, ptr %ctag.ptr61, align 1, !dbg !209
  %ctag63 = zext i8 %ctag.i862 to i64, !dbg !209
  %match.cmp64 = icmp eq i64 %tag, %ctag63, !dbg !209
  br i1 %match.cmp64, label %match.arm59, label %match.next65, !dbg !209

match.arm59:                                      ; preds = %match.next55
  %subj.ptr266 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %pay.ptr67 = getelementptr inbounds nuw %Expr, ptr %subj.ptr266, i32 0, i32 1, !dbg !209
  %payload68 = load i64, ptr %pay.ptr67, align 8, !dbg !209
  br label %match.end, !dbg !209

match.next65:                                     ; preds = %match.next55
  %ctor.ptr70 = call ptr @Expr.StringLit(), !dbg !209
  %ctag.ptr71 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr70, i32 0, i32 0, !dbg !209
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !209
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !209
  %match.cmp74 = icmp eq i64 %tag, %ctag73, !dbg !209
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !209

match.arm69:                                      ; preds = %match.next65
  %subj.ptr276 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %pay.ptr77 = getelementptr inbounds nuw %Expr, ptr %subj.ptr276, i32 0, i32 1, !dbg !209
  %payload78 = load i64, ptr %pay.ptr77, align 8, !dbg !209
  br label %match.end, !dbg !209

match.next75:                                     ; preds = %match.next65
  %ctor.ptr80 = call ptr @Expr.BoolLit(), !dbg !209
  %ctag.ptr81 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr80, i32 0, i32 0, !dbg !209
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !209
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !209
  %match.cmp84 = icmp eq i64 %tag, %ctag83, !dbg !209
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !209

match.arm79:                                      ; preds = %match.next75
  %subj.ptr286 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %pay.ptr87 = getelementptr inbounds nuw %Expr, ptr %subj.ptr286, i32 0, i32 1, !dbg !209
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !209
  br label %match.end, !dbg !209

match.next85:                                     ; preds = %match.next75
  %ctor.ptr90 = call ptr @Expr.Binary(), !dbg !209
  %ctag.ptr91 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr90, i32 0, i32 0, !dbg !209
  %ctag.i892 = load i8, ptr %ctag.ptr91, align 1, !dbg !209
  %ctag93 = zext i8 %ctag.i892 to i64, !dbg !209
  %match.cmp94 = icmp eq i64 %tag, %ctag93, !dbg !209
  br i1 %match.cmp94, label %match.arm89, label %match.next95, !dbg !209

match.arm89:                                      ; preds = %match.next85
  %subj.ptr296 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %pay.ptr97 = getelementptr inbounds nuw %Expr, ptr %subj.ptr296, i32 0, i32 1, !dbg !209
  %payload98 = load i64, ptr %pay.ptr97, align 8, !dbg !209
  %self99 = load i64, ptr %self, align 8, !dbg !209
  %tracker100 = load ptr, ptr %tracker, align 8, !dbg !209
  %v.i64101 = ptrtoint ptr %tracker100 to i64, !dbg !209
  %xm.ptr102 = inttoptr i64 %payload98 to ptr, !dbg !209
  %fget103 = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr102), !dbg !209
  %a.ptr104 = inttoptr i64 %self99 to ptr, !dbg !209
  %a.ptr105 = inttoptr i64 %v.i64101 to ptr, !dbg !209
  %a.ptr106 = inttoptr i64 %fget103 to ptr, !dbg !209
  call void @Checker.check_init_expr(ptr %a.ptr104, ptr %a.ptr105, ptr %a.ptr106), !dbg !209
  %self107 = load i64, ptr %self, align 8, !dbg !209
  %tracker108 = load ptr, ptr %tracker, align 8, !dbg !209
  %v.i64109 = ptrtoint ptr %tracker108 to i64, !dbg !209
  %xm.ptr110 = inttoptr i64 %payload98 to ptr, !dbg !209
  %fget111 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr110), !dbg !209
  %a.ptr112 = inttoptr i64 %self107 to ptr, !dbg !209
  %a.ptr113 = inttoptr i64 %v.i64109 to ptr, !dbg !209
  %a.ptr114 = inttoptr i64 %fget111 to ptr, !dbg !209
  call void @Checker.check_init_expr(ptr %a.ptr112, ptr %a.ptr113, ptr %a.ptr114), !dbg !209
  store i64 0, ptr %match.res, align 8, !dbg !209
  br label %match.end, !dbg !209

match.next95:                                     ; preds = %match.next85
  %ctor.ptr116 = call ptr @Expr.Unary(), !dbg !209
  %ctag.ptr117 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr116, i32 0, i32 0, !dbg !209
  %ctag.i8118 = load i8, ptr %ctag.ptr117, align 1, !dbg !209
  %ctag119 = zext i8 %ctag.i8118 to i64, !dbg !209
  %match.cmp120 = icmp eq i64 %tag, %ctag119, !dbg !209
  br i1 %match.cmp120, label %match.arm115, label %match.next121, !dbg !209

match.arm115:                                     ; preds = %match.next95
  %subj.ptr2122 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %pay.ptr123 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2122, i32 0, i32 1, !dbg !209
  %payload124 = load i64, ptr %pay.ptr123, align 8, !dbg !209
  %self125 = load i64, ptr %self, align 8, !dbg !209
  %tracker126 = load ptr, ptr %tracker, align 8, !dbg !209
  %v.i64127 = ptrtoint ptr %tracker126 to i64, !dbg !209
  %xm.ptr128 = inttoptr i64 %payload124 to ptr, !dbg !209
  %fget129 = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr128), !dbg !209
  %a.ptr130 = inttoptr i64 %self125 to ptr, !dbg !209
  %a.ptr131 = inttoptr i64 %v.i64127 to ptr, !dbg !209
  %a.ptr132 = inttoptr i64 %fget129 to ptr, !dbg !209
  call void @Checker.check_init_expr(ptr %a.ptr130, ptr %a.ptr131, ptr %a.ptr132), !dbg !209
  store i64 0, ptr %match.res, align 8, !dbg !209
  br label %match.end, !dbg !209

match.next121:                                    ; preds = %match.next95
  %ctor.ptr134 = call ptr @Expr.Call(), !dbg !209
  %ctag.ptr135 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr134, i32 0, i32 0, !dbg !209
  %ctag.i8136 = load i8, ptr %ctag.ptr135, align 1, !dbg !209
  %ctag137 = zext i8 %ctag.i8136 to i64, !dbg !209
  %match.cmp138 = icmp eq i64 %tag, %ctag137, !dbg !209
  br i1 %match.cmp138, label %match.arm133, label %match.next139, !dbg !209

match.arm133:                                     ; preds = %match.next121
  %subj.ptr2140 = inttoptr i64 %v.i64 to ptr, !dbg !209
  %pay.ptr141 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2140, i32 0, i32 1, !dbg !209
  %payload142 = load i64, ptr %pay.ptr141, align 8, !dbg !209
  %self143 = load i64, ptr %self, align 8, !dbg !209
  %tracker144 = load ptr, ptr %tracker, align 8, !dbg !209
  %v.i64145 = ptrtoint ptr %tracker144 to i64, !dbg !209
  %xm.ptr146 = inttoptr i64 %payload142 to ptr, !dbg !209
  %fget147 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr146), !dbg !209
  %a.ptr148 = inttoptr i64 %self143 to ptr, !dbg !209
  %a.ptr149 = inttoptr i64 %v.i64145 to ptr, !dbg !209
  %a.ptr150 = inttoptr i64 %fget147 to ptr, !dbg !209
  call void @Checker.check_init_expr(ptr %a.ptr148, ptr %a.ptr149, ptr %a.ptr150), !dbg !209
  %xm.ptr151 = inttoptr i64 %payload142 to ptr, !dbg !212
  %fget152 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr151), !dbg !212
  %len = call i64 @List.len(i64 %fget152), !dbg !212
  %__iter_i = alloca i64, align 8, !dbg !212
  %arg = alloca i64, align 8, !dbg !212
  store i64 0, ptr %__iter_i, align 8, !dbg !212
  br label %iter.cond, !dbg !212

match.next139:                                    ; preds = %match.next121
  %ctor.ptr161 = call ptr @Expr.Field(), !dbg !212
  %ctag.ptr162 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr161, i32 0, i32 0, !dbg !212
  %ctag.i8163 = load i8, ptr %ctag.ptr162, align 1, !dbg !212
  %ctag164 = zext i8 %ctag.i8163 to i64, !dbg !212
  %match.cmp165 = icmp eq i64 %tag, %ctag164, !dbg !212
  br i1 %match.cmp165, label %match.arm160, label %match.next166, !dbg !212

iter.cond:                                        ; preds = %iter.inc, %match.arm133
  %i = load i64, ptr %__iter_i, align 8, !dbg !212
  %cmp = icmp slt i64 %i, %len, !dbg !212
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !212

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !212
  %elem = call i64 @List.__index(i64 %fget152, i64 %i.cur), !dbg !212
  store i64 %elem, ptr %arg, align 8, !dbg !212
  %self153 = load i64, ptr %self, align 8, !dbg !212
  %tracker154 = load ptr, ptr %tracker, align 8, !dbg !212
  %v.i64155 = ptrtoint ptr %tracker154 to i64, !dbg !212
  %arg156 = load i64, ptr %arg, align 8, !dbg !212
  %a.ptr157 = inttoptr i64 %self153 to ptr, !dbg !212
  %a.ptr158 = inttoptr i64 %v.i64155 to ptr, !dbg !212
  %a.ptr159 = inttoptr i64 %arg156 to ptr, !dbg !212
  call void @Checker.check_init_expr(ptr %a.ptr157, ptr %a.ptr158, ptr %a.ptr159), !dbg !212
  br label %iter.inc, !dbg !212

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !212
  %i.next = add i64 %i.inc, 1, !dbg !212
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !212
  br label %iter.cond, !dbg !212

iter.end:                                         ; preds = %iter.cond
  br label %match.end, !dbg !212

match.arm160:                                     ; preds = %match.next139
  %subj.ptr2167 = inttoptr i64 %v.i64 to ptr, !dbg !212
  %pay.ptr168 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2167, i32 0, i32 1, !dbg !212
  %payload169 = load i64, ptr %pay.ptr168, align 8, !dbg !212
  %self170 = load i64, ptr %self, align 8, !dbg !212
  %tracker171 = load ptr, ptr %tracker, align 8, !dbg !212
  %v.i64172 = ptrtoint ptr %tracker171 to i64, !dbg !212
  %xm.ptr173 = inttoptr i64 %payload169 to ptr, !dbg !212
  %fget174 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr173), !dbg !212
  %a.ptr175 = inttoptr i64 %self170 to ptr, !dbg !212
  %a.ptr176 = inttoptr i64 %v.i64172 to ptr, !dbg !212
  %a.ptr177 = inttoptr i64 %fget174 to ptr, !dbg !212
  call void @Checker.check_init_expr(ptr %a.ptr175, ptr %a.ptr176, ptr %a.ptr177), !dbg !212
  store i64 0, ptr %match.res, align 8, !dbg !212
  br label %match.end, !dbg !212

match.next166:                                    ; preds = %match.next139
  %ctor.ptr179 = call ptr @Expr.Index(), !dbg !212
  %ctag.ptr180 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr179, i32 0, i32 0, !dbg !212
  %ctag.i8181 = load i8, ptr %ctag.ptr180, align 1, !dbg !212
  %ctag182 = zext i8 %ctag.i8181 to i64, !dbg !212
  %match.cmp183 = icmp eq i64 %tag, %ctag182, !dbg !212
  br i1 %match.cmp183, label %match.arm178, label %match.next184, !dbg !212

match.arm178:                                     ; preds = %match.next166
  %subj.ptr2185 = inttoptr i64 %v.i64 to ptr, !dbg !212
  %pay.ptr186 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2185, i32 0, i32 1, !dbg !212
  %payload187 = load i64, ptr %pay.ptr186, align 8, !dbg !212
  %self188 = load i64, ptr %self, align 8, !dbg !212
  %tracker189 = load ptr, ptr %tracker, align 8, !dbg !212
  %v.i64190 = ptrtoint ptr %tracker189 to i64, !dbg !212
  %xm.ptr191 = inttoptr i64 %payload187 to ptr, !dbg !212
  %fget192 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr191), !dbg !212
  %a.ptr193 = inttoptr i64 %self188 to ptr, !dbg !212
  %a.ptr194 = inttoptr i64 %v.i64190 to ptr, !dbg !212
  %a.ptr195 = inttoptr i64 %fget192 to ptr, !dbg !212
  call void @Checker.check_init_expr(ptr %a.ptr193, ptr %a.ptr194, ptr %a.ptr195), !dbg !212
  %self196 = load i64, ptr %self, align 8, !dbg !212
  %tracker197 = load ptr, ptr %tracker, align 8, !dbg !212
  %v.i64198 = ptrtoint ptr %tracker197 to i64, !dbg !212
  %xm.ptr199 = inttoptr i64 %payload187 to ptr, !dbg !212
  %fget200 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr199), !dbg !212
  %a.ptr201 = inttoptr i64 %self196 to ptr, !dbg !212
  %a.ptr202 = inttoptr i64 %v.i64198 to ptr, !dbg !212
  %a.ptr203 = inttoptr i64 %fget200 to ptr, !dbg !212
  call void @Checker.check_init_expr(ptr %a.ptr201, ptr %a.ptr202, ptr %a.ptr203), !dbg !212
  store i64 0, ptr %match.res, align 8, !dbg !212
  br label %match.end, !dbg !212

match.next184:                                    ; preds = %match.next166
  %ctor.ptr205 = call ptr @Expr.Slice(), !dbg !212
  %ctag.ptr206 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr205, i32 0, i32 0, !dbg !212
  %ctag.i8207 = load i8, ptr %ctag.ptr206, align 1, !dbg !212
  %ctag208 = zext i8 %ctag.i8207 to i64, !dbg !212
  %match.cmp209 = icmp eq i64 %tag, %ctag208, !dbg !212
  br i1 %match.cmp209, label %match.arm204, label %match.next210, !dbg !212

match.arm204:                                     ; preds = %match.next184
  %subj.ptr2211 = inttoptr i64 %v.i64 to ptr, !dbg !212
  %pay.ptr212 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2211, i32 0, i32 1, !dbg !212
  %payload213 = load i64, ptr %pay.ptr212, align 8, !dbg !212
  %self214 = load i64, ptr %self, align 8, !dbg !212
  %tracker215 = load ptr, ptr %tracker, align 8, !dbg !212
  %v.i64216 = ptrtoint ptr %tracker215 to i64, !dbg !212
  %xm.ptr217 = inttoptr i64 %payload213 to ptr, !dbg !212
  %fget218 = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr217), !dbg !212
  %a.ptr219 = inttoptr i64 %self214 to ptr, !dbg !212
  %a.ptr220 = inttoptr i64 %v.i64216 to ptr, !dbg !212
  %a.ptr221 = inttoptr i64 %fget218 to ptr, !dbg !212
  call void @Checker.check_init_expr(ptr %a.ptr219, ptr %a.ptr220, ptr %a.ptr221), !dbg !212
  %xm.ptr222 = inttoptr i64 %payload213 to ptr, !dbg !212
  %fget223 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr222), !dbg !212
  %match.res224 = alloca i64, align 8, !dbg !212
  store i64 0, ptr %match.res224, align 8, !dbg !212
  %tag225 = and i64 %fget223, 255, !dbg !212
  %tag.val = call i64 @Option.Some(), !dbg !212
  %match.cmp228 = icmp eq i64 %tag225, %tag.val, !dbg !212
  br i1 %match.cmp228, label %match.arm227, label %match.next229, !dbg !212

match.next210:                                    ; preds = %match.next184
  %ctor.ptr261 = call ptr @Expr.If(), !dbg !212
  %ctag.ptr262 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr261, i32 0, i32 0, !dbg !212
  %ctag.i8263 = load i8, ptr %ctag.ptr262, align 1, !dbg !212
  %ctag264 = zext i8 %ctag.i8263 to i64, !dbg !212
  %match.cmp265 = icmp eq i64 %tag, %ctag264, !dbg !212
  br i1 %match.cmp265, label %match.arm260, label %match.next266, !dbg !212

match.end226:                                     ; preds = %match.arm237, %match.next229, %match.arm227
  %match.val = load i64, ptr %match.res224, align 8, !dbg !212
  %xm.ptr240 = inttoptr i64 %payload213 to ptr, !dbg !212
  %fget241 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr240), !dbg !212
  %match.res242 = alloca i64, align 8, !dbg !212
  store i64 0, ptr %match.res242, align 8, !dbg !212
  %tag243 = and i64 %fget241, 255, !dbg !212
  %tag.val246 = call i64 @Option.Some(), !dbg !212
  %match.cmp247 = icmp eq i64 %tag243, %tag.val246, !dbg !212
  br i1 %match.cmp247, label %match.arm245, label %match.next248, !dbg !212

match.arm227:                                     ; preds = %match.arm204
  %payload230 = ashr i64 %fget223, 8, !dbg !212
  %self231 = load i64, ptr %self, align 8, !dbg !212
  %tracker232 = load ptr, ptr %tracker, align 8, !dbg !212
  %v.i64233 = ptrtoint ptr %tracker232 to i64, !dbg !212
  %a.ptr234 = inttoptr i64 %self231 to ptr, !dbg !212
  %a.ptr235 = inttoptr i64 %v.i64233 to ptr, !dbg !212
  %a.ptr236 = inttoptr i64 %payload230 to ptr, !dbg !212
  call void @Checker.check_init_expr(ptr %a.ptr234, ptr %a.ptr235, ptr %a.ptr236), !dbg !212
  store i64 0, ptr %match.res224, align 8, !dbg !212
  br label %match.end226, !dbg !212

match.next229:                                    ; preds = %match.arm204
  %tag.val238 = call i64 @Option.None(), !dbg !212
  %match.cmp239 = icmp eq i64 %tag225, %tag.val238, !dbg !212
  br i1 %match.cmp239, label %match.arm237, label %match.end226, !dbg !212

match.arm237:                                     ; preds = %match.next229
  br label %match.end226, !dbg !212

match.end244:                                     ; preds = %match.arm256, %match.next248, %match.arm245
  %match.val259 = load i64, ptr %match.res242, align 8, !dbg !212
  store i64 %match.val259, ptr %match.res, align 8, !dbg !212
  br label %match.end, !dbg !212

match.arm245:                                     ; preds = %match.end226
  %payload249 = ashr i64 %fget241, 8, !dbg !212
  %self250 = load i64, ptr %self, align 8, !dbg !212
  %tracker251 = load ptr, ptr %tracker, align 8, !dbg !212
  %v.i64252 = ptrtoint ptr %tracker251 to i64, !dbg !212
  %a.ptr253 = inttoptr i64 %self250 to ptr, !dbg !212
  %a.ptr254 = inttoptr i64 %v.i64252 to ptr, !dbg !212
  %a.ptr255 = inttoptr i64 %payload249 to ptr, !dbg !212
  call void @Checker.check_init_expr(ptr %a.ptr253, ptr %a.ptr254, ptr %a.ptr255), !dbg !212
  store i64 0, ptr %match.res242, align 8, !dbg !212
  br label %match.end244, !dbg !212

match.next248:                                    ; preds = %match.end226
  %tag.val257 = call i64 @Option.None(), !dbg !212
  %match.cmp258 = icmp eq i64 %tag243, %tag.val257, !dbg !212
  br i1 %match.cmp258, label %match.arm256, label %match.end244, !dbg !212

match.arm256:                                     ; preds = %match.next248
  br label %match.end244, !dbg !212

match.arm260:                                     ; preds = %match.next210
  %subj.ptr2267 = inttoptr i64 %v.i64 to ptr, !dbg !212
  %pay.ptr268 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2267, i32 0, i32 1, !dbg !212
  %payload269 = load i64, ptr %pay.ptr268, align 8, !dbg !212
  %self270 = load i64, ptr %self, align 8, !dbg !212
  %tracker271 = load ptr, ptr %tracker, align 8, !dbg !212
  %v.i64272 = ptrtoint ptr %tracker271 to i64, !dbg !212
  %xm.ptr273 = inttoptr i64 %payload269 to ptr, !dbg !212
  %fget274 = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr273), !dbg !212
  %a.ptr275 = inttoptr i64 %self270 to ptr, !dbg !212
  %a.ptr276 = inttoptr i64 %v.i64272 to ptr, !dbg !212
  %a.ptr277 = inttoptr i64 %fget274 to ptr, !dbg !212
  call void @Checker.check_init_expr(ptr %a.ptr275, ptr %a.ptr276, ptr %a.ptr277), !dbg !212
  %tracker278 = load ptr, ptr %tracker, align 8, !dbg !213
  %v.i64279 = ptrtoint ptr %tracker278 to i64, !dbg !213
  %a.ptr280 = inttoptr i64 %v.i64279 to ptr, !dbg !213
  %call281 = call ptr @InitTracker.snapshot_names(ptr %a.ptr280), !dbg !213
  %r.nat = ptrtoint ptr %call281 to i64, !dbg !213
  %pre_names = alloca i64, align 8, !dbg !213
  store i64 %r.nat, ptr %pre_names, align 8, !dbg !213
    #dbg_declare(ptr %pre_names, !188, !DIExpression(), !214)
  %tracker282 = load ptr, ptr %tracker, align 8, !dbg !215
  %v.i64283 = ptrtoint ptr %tracker282 to i64, !dbg !215
  %a.ptr284 = inttoptr i64 %v.i64283 to ptr, !dbg !215
  %call285 = call ptr @InitTracker.snapshot_states(ptr %a.ptr284), !dbg !215
  %r.nat286 = ptrtoint ptr %call285 to i64, !dbg !215
  %pre_states = alloca i64, align 8, !dbg !215
  store i64 %r.nat286, ptr %pre_states, align 8, !dbg !215
    #dbg_declare(ptr %pre_states, !189, !DIExpression(), !216)
  %self287 = load i64, ptr %self, align 8, !dbg !215
  %tracker288 = load ptr, ptr %tracker, align 8, !dbg !215
  %v.i64289 = ptrtoint ptr %tracker288 to i64, !dbg !215
  %xm.ptr290 = inttoptr i64 %payload269 to ptr, !dbg !215
  %fget291 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr290), !dbg !215
  %a.ptr292 = inttoptr i64 %self287 to ptr, !dbg !215
  %a.ptr293 = inttoptr i64 %v.i64289 to ptr, !dbg !215
  %a.ptr294 = inttoptr i64 %fget291 to ptr, !dbg !215
  call void @Checker.check_init_block(ptr %a.ptr292, ptr %a.ptr293, ptr %a.ptr294), !dbg !215
  %tracker295 = load ptr, ptr %tracker, align 8, !dbg !217
  %v.i64296 = ptrtoint ptr %tracker295 to i64, !dbg !217
  %a.ptr297 = inttoptr i64 %v.i64296 to ptr, !dbg !217
  %call298 = call ptr @InitTracker.snapshot_names(ptr %a.ptr297), !dbg !217
  %r.nat299 = ptrtoint ptr %call298 to i64, !dbg !217
  %then_names = alloca i64, align 8, !dbg !217
  store i64 %r.nat299, ptr %then_names, align 8, !dbg !217
    #dbg_declare(ptr %then_names, !190, !DIExpression(), !218)
  %tracker300 = load ptr, ptr %tracker, align 8, !dbg !219
  %v.i64301 = ptrtoint ptr %tracker300 to i64, !dbg !219
  %a.ptr302 = inttoptr i64 %v.i64301 to ptr, !dbg !219
  %call303 = call ptr @InitTracker.snapshot_states(ptr %a.ptr302), !dbg !219
  %r.nat304 = ptrtoint ptr %call303 to i64, !dbg !219
  %then_states = alloca i64, align 8, !dbg !219
  store i64 %r.nat304, ptr %then_states, align 8, !dbg !219
    #dbg_declare(ptr %then_states, !191, !DIExpression(), !220)
  %xm.ptr305 = inttoptr i64 %payload269 to ptr, !dbg !219
  %fget306 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr305), !dbg !219
  %match.res307 = alloca i64, align 8, !dbg !219
  store i64 0, ptr %match.res307, align 8, !dbg !219
  %tag308 = and i64 %fget306, 255, !dbg !219
  %tag.val311 = call i64 @Option.Some(), !dbg !219
  %match.cmp312 = icmp eq i64 %tag308, %tag.val311, !dbg !219
  br i1 %match.cmp312, label %match.arm310, label %match.next313, !dbg !219

match.next266:                                    ; preds = %match.next210
  %ctor.ptr353 = call ptr @Expr.Match(), !dbg !221
  %ctag.ptr354 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr353, i32 0, i32 0, !dbg !221
  %ctag.i8355 = load i8, ptr %ctag.ptr354, align 1, !dbg !221
  %ctag356 = zext i8 %ctag.i8355 to i64, !dbg !221
  %match.cmp357 = icmp eq i64 %tag, %ctag356, !dbg !221
  br i1 %match.cmp357, label %match.arm352, label %match.next358, !dbg !221

match.end309:                                     ; preds = %match.arm326, %match.next313, %match.arm310
  %match.val334 = load i64, ptr %match.res307, align 8, !dbg !219
  %tracker335 = load ptr, ptr %tracker, align 8, !dbg !222
  %v.i64336 = ptrtoint ptr %tracker335 to i64, !dbg !222
  %a.ptr337 = inttoptr i64 %v.i64336 to ptr, !dbg !222
  %call338 = call ptr @InitTracker.snapshot_names(ptr %a.ptr337), !dbg !222
  %r.nat339 = ptrtoint ptr %call338 to i64, !dbg !222
  %else_names = alloca i64, align 8, !dbg !222
  store i64 %r.nat339, ptr %else_names, align 8, !dbg !222
    #dbg_declare(ptr %else_names, !192, !DIExpression(), !223)
  %tracker340 = load ptr, ptr %tracker, align 8, !dbg !221
  %v.i64341 = ptrtoint ptr %tracker340 to i64, !dbg !221
  %a.ptr342 = inttoptr i64 %v.i64341 to ptr, !dbg !221
  %call343 = call ptr @InitTracker.snapshot_states(ptr %a.ptr342), !dbg !221
  %r.nat344 = ptrtoint ptr %call343 to i64, !dbg !221
  %else_states = alloca i64, align 8, !dbg !221
  store i64 %r.nat344, ptr %else_states, align 8, !dbg !221
    #dbg_declare(ptr %else_states, !193, !DIExpression(), !224)
  %tracker345 = load ptr, ptr %tracker, align 8, !dbg !221
  %v.i64346 = ptrtoint ptr %tracker345 to i64, !dbg !221
  %a.ptr347 = inttoptr i64 %v.i64346 to ptr, !dbg !221
  %a.ptr348 = inttoptr i64 %r.nat299 to ptr, !dbg !221
  %a.ptr349 = inttoptr i64 %r.nat304 to ptr, !dbg !221
  %a.ptr350 = inttoptr i64 %r.nat339 to ptr, !dbg !221
  %a.ptr351 = inttoptr i64 %r.nat344 to ptr, !dbg !221
  call void @InitTracker.merge(ptr %a.ptr347, ptr %a.ptr348, ptr %a.ptr349, ptr %a.ptr350, ptr %a.ptr351), !dbg !221
  store i64 0, ptr %match.res, align 8, !dbg !221
  br label %match.end, !dbg !221

match.arm310:                                     ; preds = %match.arm260
  %payload314 = ashr i64 %fget306, 8, !dbg !219
  %tracker315 = load ptr, ptr %tracker, align 8, !dbg !219
  %v.i64316 = ptrtoint ptr %tracker315 to i64, !dbg !219
  %a.ptr317 = inttoptr i64 %v.i64316 to ptr, !dbg !219
  %a.ptr318 = inttoptr i64 %r.nat to ptr, !dbg !219
  %a.ptr319 = inttoptr i64 %r.nat286 to ptr, !dbg !219
  call void @InitTracker.restore(ptr %a.ptr317, ptr %a.ptr318, ptr %a.ptr319), !dbg !219
  %self320 = load i64, ptr %self, align 8, !dbg !219
  %tracker321 = load ptr, ptr %tracker, align 8, !dbg !219
  %v.i64322 = ptrtoint ptr %tracker321 to i64, !dbg !219
  %a.ptr323 = inttoptr i64 %self320 to ptr, !dbg !219
  %a.ptr324 = inttoptr i64 %v.i64322 to ptr, !dbg !219
  %a.ptr325 = inttoptr i64 %payload314 to ptr, !dbg !219
  call void @Checker.check_init_expr(ptr %a.ptr323, ptr %a.ptr324, ptr %a.ptr325), !dbg !219
  store i64 0, ptr %match.res307, align 8, !dbg !219
  br label %match.end309, !dbg !219

match.next313:                                    ; preds = %match.arm260
  %tag.val327 = call i64 @Option.None(), !dbg !219
  %match.cmp328 = icmp eq i64 %tag308, %tag.val327, !dbg !219
  br i1 %match.cmp328, label %match.arm326, label %match.end309, !dbg !219

match.arm326:                                     ; preds = %match.next313
  %tracker329 = load ptr, ptr %tracker, align 8, !dbg !219
  %v.i64330 = ptrtoint ptr %tracker329 to i64, !dbg !219
  %a.ptr331 = inttoptr i64 %v.i64330 to ptr, !dbg !219
  %a.ptr332 = inttoptr i64 %r.nat to ptr, !dbg !219
  %a.ptr333 = inttoptr i64 %r.nat286 to ptr, !dbg !219
  call void @InitTracker.restore(ptr %a.ptr331, ptr %a.ptr332, ptr %a.ptr333), !dbg !219
  store i64 0, ptr %match.res307, align 8, !dbg !219
  br label %match.end309, !dbg !219

match.arm352:                                     ; preds = %match.next266
  %subj.ptr2359 = inttoptr i64 %v.i64 to ptr, !dbg !221
  %pay.ptr360 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2359, i32 0, i32 1, !dbg !221
  %payload361 = load i64, ptr %pay.ptr360, align 8, !dbg !221
  %self362 = load i64, ptr %self, align 8, !dbg !221
  %tracker363 = load ptr, ptr %tracker, align 8, !dbg !221
  %v.i64364 = ptrtoint ptr %tracker363 to i64, !dbg !221
  %xm.ptr365 = inttoptr i64 %payload361 to ptr, !dbg !221
  %fget366 = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr365), !dbg !221
  %a.ptr367 = inttoptr i64 %self362 to ptr, !dbg !221
  %a.ptr368 = inttoptr i64 %v.i64364 to ptr, !dbg !221
  %a.ptr369 = inttoptr i64 %fget366 to ptr, !dbg !221
  call void @Checker.check_init_expr(ptr %a.ptr367, ptr %a.ptr368, ptr %a.ptr369), !dbg !221
  %tracker370 = load ptr, ptr %tracker, align 8, !dbg !225
  %v.i64371 = ptrtoint ptr %tracker370 to i64, !dbg !225
  %a.ptr372 = inttoptr i64 %v.i64371 to ptr, !dbg !225
  %call373 = call ptr @InitTracker.snapshot_names(ptr %a.ptr372), !dbg !225
  %r.nat374 = ptrtoint ptr %call373 to i64, !dbg !225
  %pre_names375 = alloca i64, align 8, !dbg !225
  store i64 %r.nat374, ptr %pre_names375, align 8, !dbg !225
    #dbg_declare(ptr %pre_names375, !194, !DIExpression(), !226)
  %tracker376 = load ptr, ptr %tracker, align 8, !dbg !227
  %v.i64377 = ptrtoint ptr %tracker376 to i64, !dbg !227
  %a.ptr378 = inttoptr i64 %v.i64377 to ptr, !dbg !227
  %call379 = call ptr @InitTracker.snapshot_states(ptr %a.ptr378), !dbg !227
  %r.nat380 = ptrtoint ptr %call379 to i64, !dbg !227
  %pre_states381 = alloca i64, align 8, !dbg !227
  store i64 %r.nat380, ptr %pre_states381, align 8, !dbg !227
    #dbg_declare(ptr %pre_states381, !195, !DIExpression(), !228)
  %arm_count = alloca i64, align 8, !dbg !229
  store i64 0, ptr %arm_count, align 8, !dbg !229
    #dbg_declare(ptr %arm_count, !196, !DIExpression(), !230)
  %accum_names = alloca i64, align 8, !dbg !231
  %call382 = call i64 @List.new(), !dbg !231
  store i64 %call382, ptr %accum_names, align 8, !dbg !231
    #dbg_declare(ptr %accum_names, !197, !DIExpression(), !232)
  %accum_states = alloca i64, align 8, !dbg !233
  %call383 = call i64 @List.new(), !dbg !233
  store i64 %call383, ptr %accum_states, align 8, !dbg !233
    #dbg_declare(ptr %accum_states, !198, !DIExpression(), !234)
  %xm.ptr384 = inttoptr i64 %payload361 to ptr, !dbg !235
  %fget385 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr384), !dbg !235
  %len386 = call i64 @List.len(i64 %fget385), !dbg !235
  %__iter_i387 = alloca i64, align 8, !dbg !235
  %arm = alloca i64, align 8, !dbg !235
  store i64 0, ptr %__iter_i387, align 8, !dbg !235
  br label %iter.cond388, !dbg !235

match.next358:                                    ; preds = %match.next266
  %ctor.ptr557 = call ptr @Expr.Block(), !dbg !236
  %ctag.ptr558 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr557, i32 0, i32 0, !dbg !236
  %ctag.i8559 = load i8, ptr %ctag.ptr558, align 1, !dbg !236
  %ctag560 = zext i8 %ctag.i8559 to i64, !dbg !236
  %match.cmp561 = icmp eq i64 %tag, %ctag560, !dbg !236
  br i1 %match.cmp561, label %match.arm556, label %match.next562, !dbg !236

iter.cond388:                                     ; preds = %iter.inc390, %match.arm352
  %i392 = load i64, ptr %__iter_i387, align 8, !dbg !235
  %cmp393 = icmp slt i64 %i392, %len386, !dbg !235
  br i1 %cmp393, label %iter.body389, label %iter.end391, !dbg !235

iter.body389:                                     ; preds = %iter.cond388
  %i.cur394 = load i64, ptr %__iter_i387, align 8, !dbg !235
  %elem395 = call i64 @List.__index(i64 %fget385, i64 %i.cur394), !dbg !235
  store i64 %elem395, ptr %arm, align 8, !dbg !235
  %tracker396 = load ptr, ptr %tracker, align 8, !dbg !235
  %v.i64397 = ptrtoint ptr %tracker396 to i64, !dbg !235
  %a.ptr398 = inttoptr i64 %v.i64397 to ptr, !dbg !235
  %a.ptr399 = inttoptr i64 %r.nat374 to ptr, !dbg !235
  %a.ptr400 = inttoptr i64 %r.nat380 to ptr, !dbg !235
  call void @InitTracker.restore(ptr %a.ptr398, ptr %a.ptr399, ptr %a.ptr400), !dbg !235
  %arm401 = load i64, ptr %arm, align 8, !dbg !237
  %call402 = call i64 @MatchArm.__field_get_pattern(i64 %arm401), !dbg !237
  %arm_pat = alloca i64, align 8, !dbg !237
  store i64 %call402, ptr %arm_pat, align 8, !dbg !237
    #dbg_declare(ptr %arm_pat, !199, !DIExpression(), !238)
  %arm403 = load i64, ptr %arm, align 8, !dbg !239
  %call404 = call i64 @MatchArm.__field_get_body(i64 %arm403), !dbg !239
  %arm_body = alloca i64, align 8, !dbg !239
  store i64 %call404, ptr %arm_body, align 8, !dbg !239
    #dbg_declare(ptr %arm_body, !200, !DIExpression(), !240)
  %self405 = load i64, ptr %self, align 8, !dbg !239
  %tracker406 = load ptr, ptr %tracker, align 8, !dbg !239
  %v.i64407 = ptrtoint ptr %tracker406 to i64, !dbg !239
  %a.ptr408 = inttoptr i64 %self405 to ptr, !dbg !239
  %a.ptr409 = inttoptr i64 %v.i64407 to ptr, !dbg !239
  %a.ptr410 = inttoptr i64 %call402 to ptr, !dbg !239
  call void @Checker.check_init_expr(ptr %a.ptr408, ptr %a.ptr409, ptr %a.ptr410), !dbg !239
  %self411 = load i64, ptr %self, align 8, !dbg !239
  %tracker412 = load ptr, ptr %tracker, align 8, !dbg !239
  %v.i64413 = ptrtoint ptr %tracker412 to i64, !dbg !239
  %a.ptr414 = inttoptr i64 %self411 to ptr, !dbg !239
  %a.ptr415 = inttoptr i64 %v.i64413 to ptr, !dbg !239
  %a.ptr416 = inttoptr i64 %call404 to ptr, !dbg !239
  call void @Checker.check_init_expr(ptr %a.ptr414, ptr %a.ptr415, ptr %a.ptr416), !dbg !239
  %tracker417 = load ptr, ptr %tracker, align 8, !dbg !241
  %v.i64418 = ptrtoint ptr %tracker417 to i64, !dbg !241
  %a.ptr419 = inttoptr i64 %v.i64418 to ptr, !dbg !241
  %call420 = call ptr @InitTracker.snapshot_names(ptr %a.ptr419), !dbg !241
  %r.nat421 = ptrtoint ptr %call420 to i64, !dbg !241
  %arm_names = alloca i64, align 8, !dbg !241
  store i64 %r.nat421, ptr %arm_names, align 8, !dbg !241
    #dbg_declare(ptr %arm_names, !201, !DIExpression(), !242)
  %tracker422 = load ptr, ptr %tracker, align 8, !dbg !243
  %v.i64423 = ptrtoint ptr %tracker422 to i64, !dbg !243
  %a.ptr424 = inttoptr i64 %v.i64423 to ptr, !dbg !243
  %call425 = call ptr @InitTracker.snapshot_states(ptr %a.ptr424), !dbg !243
  %r.nat426 = ptrtoint ptr %call425 to i64, !dbg !243
  %arm_states = alloca i64, align 8, !dbg !243
  store i64 %r.nat426, ptr %arm_states, align 8, !dbg !243
    #dbg_declare(ptr %arm_states, !202, !DIExpression(), !244)
  %arm_count427 = load i64, ptr %arm_count, align 8, !dbg !243
  %eq428 = icmp eq i64 %arm_count427, 0, !dbg !243
  %eq.i64429 = zext i1 %eq428 to i64, !dbg !243
  %cond430 = trunc i64 %eq.i64429 to i1, !dbg !243
  br i1 %cond430, label %then431, label %else432, !dbg !243

iter.inc390:                                      ; preds = %merge433
  %i.inc458 = load i64, ptr %__iter_i387, align 8, !dbg !245
  %i.next459 = add i64 %i.inc458, 1, !dbg !245
  store i64 %i.next459, ptr %__iter_i387, align 8, !dbg !245
  br label %iter.cond388, !dbg !245

iter.end391:                                      ; preds = %iter.cond388
  %has_wildcard = alloca i64, align 8, !dbg !246
  store i64 0, ptr %has_wildcard, align 8, !dbg !246
    #dbg_declare(ptr %has_wildcard, !203, !DIExpression(), !247)
  %xm.ptr460 = inttoptr i64 %payload361 to ptr, !dbg !248
  %fget461 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr460), !dbg !248
  %len462 = call i64 @List.len(i64 %fget461), !dbg !248
  %__iter_i463 = alloca i64, align 8, !dbg !248
  %arm464 = alloca i64, align 8, !dbg !248
  store i64 0, ptr %__iter_i463, align 8, !dbg !248
  br label %iter.cond465, !dbg !248

then431:                                          ; preds = %iter.body389
  store i64 %r.nat421, ptr %accum_names, align 8, !dbg !249
  store i64 %r.nat426, ptr %accum_states, align 8, !dbg !250
  br label %merge433, !dbg !250

else432:                                          ; preds = %iter.body389
  %tracker434 = load ptr, ptr %tracker, align 8, !dbg !250
  %v.i64435 = ptrtoint ptr %tracker434 to i64, !dbg !250
  %accum_names436 = load i64, ptr %accum_names, align 8, !dbg !250
  %accum_states437 = load i64, ptr %accum_states, align 8, !dbg !250
  %a.ptr438 = inttoptr i64 %v.i64435 to ptr, !dbg !250
  %a.ptr439 = inttoptr i64 %accum_names436 to ptr, !dbg !250
  %a.ptr440 = inttoptr i64 %accum_states437 to ptr, !dbg !250
  call void @InitTracker.restore(ptr %a.ptr438, ptr %a.ptr439, ptr %a.ptr440), !dbg !250
  %tracker441 = load ptr, ptr %tracker, align 8, !dbg !250
  %v.i64442 = ptrtoint ptr %tracker441 to i64, !dbg !250
  %a.ptr443 = inttoptr i64 %v.i64442 to ptr, !dbg !250
  %a.ptr444 = inttoptr i64 %r.nat421 to ptr, !dbg !250
  %a.ptr445 = inttoptr i64 %r.nat426 to ptr, !dbg !250
  call void @InitTracker.merge_branch(ptr %a.ptr443, ptr %a.ptr444, ptr %a.ptr445), !dbg !250
  %tracker446 = load ptr, ptr %tracker, align 8, !dbg !251
  %v.i64447 = ptrtoint ptr %tracker446 to i64, !dbg !251
  %a.ptr448 = inttoptr i64 %v.i64447 to ptr, !dbg !251
  %call449 = call ptr @InitTracker.snapshot_names(ptr %a.ptr448), !dbg !251
  %r.nat450 = ptrtoint ptr %call449 to i64, !dbg !251
  store i64 %r.nat450, ptr %accum_names, align 8, !dbg !251
  %tracker451 = load ptr, ptr %tracker, align 8, !dbg !252
  %v.i64452 = ptrtoint ptr %tracker451 to i64, !dbg !252
  %a.ptr453 = inttoptr i64 %v.i64452 to ptr, !dbg !252
  %call454 = call ptr @InitTracker.snapshot_states(ptr %a.ptr453), !dbg !252
  %r.nat455 = ptrtoint ptr %call454 to i64, !dbg !252
  store i64 %r.nat455, ptr %accum_states, align 8, !dbg !252
  br label %merge433, !dbg !252

merge433:                                         ; preds = %else432, %then431
  %ifval456 = phi i64 [ %r.nat426, %then431 ], [ %r.nat455, %else432 ], !dbg !252
  %arm_count457 = load i64, ptr %arm_count, align 8, !dbg !245
  %add = add i64 %arm_count457, 1, !dbg !245
  store i64 %add, ptr %arm_count, align 8, !dbg !245
  br label %iter.inc390, !dbg !245

iter.cond465:                                     ; preds = %iter.inc467, %iter.end391
  %i469 = load i64, ptr %__iter_i463, align 8, !dbg !248
  %cmp470 = icmp slt i64 %i469, %len462, !dbg !248
  br i1 %cmp470, label %iter.body466, label %iter.end468, !dbg !248

iter.body466:                                     ; preds = %iter.cond465
  %i.cur471 = load i64, ptr %__iter_i463, align 8, !dbg !248
  %elem472 = call i64 @List.__index(i64 %fget461, i64 %i.cur471), !dbg !248
  store i64 %elem472, ptr %arm464, align 8, !dbg !248
  %arm473 = load i64, ptr %arm464, align 8, !dbg !253
  %call474 = call i64 @MatchArm.__field_get_pattern(i64 %arm473), !dbg !253
  %arm_pat475 = alloca i64, align 8, !dbg !253
  store i64 %call474, ptr %arm_pat475, align 8, !dbg !253
    #dbg_declare(ptr %arm_pat475, !204, !DIExpression(), !254)
  %match.res476 = alloca i64, align 8, !dbg !253
  store i64 0, ptr %match.res476, align 8, !dbg !253
  %is.null477 = icmp eq i64 %call474, 0, !dbg !253
  br i1 %is.null477, label %tag.null479, label %tag.gep478, !dbg !253

iter.inc467:                                      ; preds = %match.end487
  %i.inc508 = load i64, ptr %__iter_i463, align 8, !dbg !255
  %i.next509 = add i64 %i.inc508, 1, !dbg !255
  store i64 %i.next509, ptr %__iter_i463, align 8, !dbg !255
  br label %iter.cond465, !dbg !255

iter.end468:                                      ; preds = %iter.cond465
  %arm_count510 = load i64, ptr %arm_count, align 8, !dbg !255
  %gt = icmp sgt i64 %arm_count510, 0, !dbg !255
  %gt.i64 = zext i1 %gt to i64, !dbg !255
  %cond511 = trunc i64 %gt.i64 to i1, !dbg !255
  br i1 %cond511, label %then512, label %else513, !dbg !255

tag.gep478:                                       ; preds = %iter.body466
  %subj.ptr481 = inttoptr i64 %call474 to ptr, !dbg !253
  %tag.ptr482 = getelementptr inbounds nuw %Expr, ptr %subj.ptr481, i32 0, i32 0, !dbg !253
  %tag.i8483 = load i8, ptr %tag.ptr482, align 1, !dbg !253
  %tag.ext484 = zext i8 %tag.i8483 to i64, !dbg !253
  br label %tag.done480, !dbg !253

tag.null479:                                      ; preds = %iter.body466
  %tag.mask485 = and i64 %call474, 255, !dbg !253
  br label %tag.done480, !dbg !253

tag.done480:                                      ; preds = %tag.null479, %tag.gep478
  %tag486 = phi i64 [ %tag.ext484, %tag.gep478 ], [ %tag.mask485, %tag.null479 ], !dbg !253
  %ctor.ptr489 = call ptr @Expr.Ident(), !dbg !253
  %ctag.ptr490 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr489, i32 0, i32 0, !dbg !253
  %ctag.i8491 = load i8, ptr %ctag.ptr490, align 1, !dbg !253
  %ctag492 = zext i8 %ctag.i8491 to i64, !dbg !253
  %match.cmp493 = icmp eq i64 %tag486, %ctag492, !dbg !253
  br i1 %match.cmp493, label %match.arm488, label %match.next494, !dbg !253

match.end487:                                     ; preds = %match.arm506, %merge504
  %match.val507 = load i64, ptr %match.res476, align 8, !dbg !255
  br label %iter.inc467, !dbg !255

match.arm488:                                     ; preds = %tag.done480
  %subj.ptr2495 = inttoptr i64 %call474 to ptr, !dbg !253
  %pay.ptr496 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2495, i32 0, i32 1, !dbg !253
  %payload497 = load i64, ptr %pay.ptr496, align 8, !dbg !253
  %xm.ptr498 = inttoptr i64 %payload497 to ptr, !dbg !253
  %fget499 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr498), !dbg !253
  %streq500 = call i64 @str_eq(i64 %fget499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !253
  %cond501 = trunc i64 %streq500 to i1, !dbg !253
  br i1 %cond501, label %then502, label %else503, !dbg !253

match.next494:                                    ; preds = %tag.done480
  br label %match.arm506, !dbg !255

then502:                                          ; preds = %match.arm488
  store i64 1, ptr %has_wildcard, align 8, !dbg !255
  br label %merge504, !dbg !255

else503:                                          ; preds = %match.arm488
  br label %merge504, !dbg !255

merge504:                                         ; preds = %else503, %then502
  %ifval505 = phi i64 [ 1, %then502 ], [ 0, %else503 ], !dbg !255
  store i64 %ifval505, ptr %match.res476, align 8, !dbg !255
  br label %match.end487, !dbg !255

match.arm506:                                     ; preds = %match.next494
  br label %match.end487, !dbg !255

then512:                                          ; preds = %iter.end468
  %has_wildcard515 = load i64, ptr %has_wildcard, align 8, !dbg !255
  %not.cmp = icmp eq i64 %has_wildcard515, 0, !dbg !255
  %not = zext i1 %not.cmp to i64, !dbg !255
  %cond516 = trunc i64 %not to i1, !dbg !255
  br i1 %cond516, label %then517, label %else518, !dbg !255

else513:                                          ; preds = %iter.end468
  %tracker550 = load ptr, ptr %tracker, align 8, !dbg !236
  %v.i64551 = ptrtoint ptr %tracker550 to i64, !dbg !236
  %a.ptr552 = inttoptr i64 %v.i64551 to ptr, !dbg !236
  %a.ptr553 = inttoptr i64 %r.nat374 to ptr, !dbg !236
  %a.ptr554 = inttoptr i64 %r.nat380 to ptr, !dbg !236
  call void @InitTracker.restore(ptr %a.ptr552, ptr %a.ptr553, ptr %a.ptr554), !dbg !236
  br label %merge514, !dbg !236

merge514:                                         ; preds = %else513, %merge519
  %ifval555 = phi i64 [ 0, %merge519 ], [ 0, %else513 ], !dbg !236
  store i64 %ifval555, ptr %match.res, align 8, !dbg !236
  br label %match.end, !dbg !236

then517:                                          ; preds = %then512
  %tracker520 = load ptr, ptr %tracker, align 8, !dbg !255
  %v.i64521 = ptrtoint ptr %tracker520 to i64, !dbg !255
  %accum_names522 = load i64, ptr %accum_names, align 8, !dbg !255
  %accum_states523 = load i64, ptr %accum_states, align 8, !dbg !255
  %a.ptr524 = inttoptr i64 %v.i64521 to ptr, !dbg !255
  %a.ptr525 = inttoptr i64 %accum_names522 to ptr, !dbg !255
  %a.ptr526 = inttoptr i64 %accum_states523 to ptr, !dbg !255
  call void @InitTracker.restore(ptr %a.ptr524, ptr %a.ptr525, ptr %a.ptr526), !dbg !255
  %tracker527 = load ptr, ptr %tracker, align 8, !dbg !255
  %v.i64528 = ptrtoint ptr %tracker527 to i64, !dbg !255
  %a.ptr529 = inttoptr i64 %v.i64528 to ptr, !dbg !255
  %a.ptr530 = inttoptr i64 %r.nat374 to ptr, !dbg !255
  %a.ptr531 = inttoptr i64 %r.nat380 to ptr, !dbg !255
  call void @InitTracker.merge_branch(ptr %a.ptr529, ptr %a.ptr530, ptr %a.ptr531), !dbg !255
  %tracker532 = load ptr, ptr %tracker, align 8, !dbg !256
  %v.i64533 = ptrtoint ptr %tracker532 to i64, !dbg !256
  %a.ptr534 = inttoptr i64 %v.i64533 to ptr, !dbg !256
  %call535 = call ptr @InitTracker.snapshot_names(ptr %a.ptr534), !dbg !256
  %r.nat536 = ptrtoint ptr %call535 to i64, !dbg !256
  store i64 %r.nat536, ptr %accum_names, align 8, !dbg !256
  %tracker537 = load ptr, ptr %tracker, align 8, !dbg !236
  %v.i64538 = ptrtoint ptr %tracker537 to i64, !dbg !236
  %a.ptr539 = inttoptr i64 %v.i64538 to ptr, !dbg !236
  %call540 = call ptr @InitTracker.snapshot_states(ptr %a.ptr539), !dbg !236
  %r.nat541 = ptrtoint ptr %call540 to i64, !dbg !236
  store i64 %r.nat541, ptr %accum_states, align 8, !dbg !236
  br label %merge519, !dbg !236

else518:                                          ; preds = %then512
  br label %merge519, !dbg !236

merge519:                                         ; preds = %else518, %then517
  %ifval542 = phi i64 [ %r.nat541, %then517 ], [ 0, %else518 ], !dbg !236
  %tracker543 = load ptr, ptr %tracker, align 8, !dbg !236
  %v.i64544 = ptrtoint ptr %tracker543 to i64, !dbg !236
  %accum_names545 = load i64, ptr %accum_names, align 8, !dbg !236
  %accum_states546 = load i64, ptr %accum_states, align 8, !dbg !236
  %a.ptr547 = inttoptr i64 %v.i64544 to ptr, !dbg !236
  %a.ptr548 = inttoptr i64 %accum_names545 to ptr, !dbg !236
  %a.ptr549 = inttoptr i64 %accum_states546 to ptr, !dbg !236
  call void @InitTracker.restore(ptr %a.ptr547, ptr %a.ptr548, ptr %a.ptr549), !dbg !236
  br label %merge514, !dbg !236

match.arm556:                                     ; preds = %match.next358
  %subj.ptr2563 = inttoptr i64 %v.i64 to ptr, !dbg !236
  %pay.ptr564 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2563, i32 0, i32 1, !dbg !236
  %payload565 = load i64, ptr %pay.ptr564, align 8, !dbg !236
  %self566 = load i64, ptr %self, align 8, !dbg !236
  %tracker567 = load ptr, ptr %tracker, align 8, !dbg !236
  %v.i64568 = ptrtoint ptr %tracker567 to i64, !dbg !236
  %a.ptr569 = inttoptr i64 %self566 to ptr, !dbg !236
  %a.ptr570 = inttoptr i64 %v.i64568 to ptr, !dbg !236
  %a.ptr571 = inttoptr i64 %payload565 to ptr, !dbg !236
  call void @Checker.check_init_block(ptr %a.ptr569, ptr %a.ptr570, ptr %a.ptr571), !dbg !236
  store i64 0, ptr %match.res, align 8, !dbg !236
  br label %match.end, !dbg !236

match.next562:                                    ; preds = %match.next358
  %ctor.ptr573 = call ptr @Expr.Unsafe(), !dbg !236
  %ctag.ptr574 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr573, i32 0, i32 0, !dbg !236
  %ctag.i8575 = load i8, ptr %ctag.ptr574, align 1, !dbg !236
  %ctag576 = zext i8 %ctag.i8575 to i64, !dbg !236
  %match.cmp577 = icmp eq i64 %tag, %ctag576, !dbg !236
  br i1 %match.cmp577, label %match.arm572, label %match.next578, !dbg !236

match.arm572:                                     ; preds = %match.next562
  %subj.ptr2579 = inttoptr i64 %v.i64 to ptr, !dbg !236
  %pay.ptr580 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2579, i32 0, i32 1, !dbg !236
  %payload581 = load i64, ptr %pay.ptr580, align 8, !dbg !236
  %call582 = call i64 @UnsafeExpr.__field_get_body(i64 %payload581), !dbg !257
  %body = alloca i64, align 8, !dbg !257
  store i64 %call582, ptr %body, align 8, !dbg !257
    #dbg_declare(ptr %body, !205, !DIExpression(), !258)
  %self583 = load i64, ptr %self, align 8, !dbg !257
  %tracker584 = load ptr, ptr %tracker, align 8, !dbg !257
  %v.i64585 = ptrtoint ptr %tracker584 to i64, !dbg !257
  %a.ptr586 = inttoptr i64 %self583 to ptr, !dbg !257
  %a.ptr587 = inttoptr i64 %v.i64585 to ptr, !dbg !257
  %a.ptr588 = inttoptr i64 %call582 to ptr, !dbg !257
  call void @Checker.check_init_block(ptr %a.ptr586, ptr %a.ptr587, ptr %a.ptr588), !dbg !257
  store i64 0, ptr %match.res, align 8, !dbg !257
  br label %match.end, !dbg !257

match.next578:                                    ; preds = %match.next562
  %ctor.ptr590 = call ptr @Expr.Range(), !dbg !257
  %ctag.ptr591 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr590, i32 0, i32 0, !dbg !257
  %ctag.i8592 = load i8, ptr %ctag.ptr591, align 1, !dbg !257
  %ctag593 = zext i8 %ctag.i8592 to i64, !dbg !257
  %match.cmp594 = icmp eq i64 %tag, %ctag593, !dbg !257
  br i1 %match.cmp594, label %match.arm589, label %match.next595, !dbg !257

match.arm589:                                     ; preds = %match.next578
  %subj.ptr2596 = inttoptr i64 %v.i64 to ptr, !dbg !257
  %pay.ptr597 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2596, i32 0, i32 1, !dbg !257
  %payload598 = load i64, ptr %pay.ptr597, align 8, !dbg !257
  %self599 = load i64, ptr %self, align 8, !dbg !257
  %tracker600 = load ptr, ptr %tracker, align 8, !dbg !257
  %v.i64601 = ptrtoint ptr %tracker600 to i64, !dbg !257
  %xm.ptr602 = inttoptr i64 %payload598 to ptr, !dbg !257
  %fget603 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr602), !dbg !257
  %a.ptr604 = inttoptr i64 %self599 to ptr, !dbg !257
  %a.ptr605 = inttoptr i64 %v.i64601 to ptr, !dbg !257
  %a.ptr606 = inttoptr i64 %fget603 to ptr, !dbg !257
  call void @Checker.check_init_expr(ptr %a.ptr604, ptr %a.ptr605, ptr %a.ptr606), !dbg !257
  %self607 = load i64, ptr %self, align 8, !dbg !257
  %tracker608 = load ptr, ptr %tracker, align 8, !dbg !257
  %v.i64609 = ptrtoint ptr %tracker608 to i64, !dbg !257
  %xm.ptr610 = inttoptr i64 %payload598 to ptr, !dbg !257
  %fget611 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr610), !dbg !257
  %a.ptr612 = inttoptr i64 %self607 to ptr, !dbg !257
  %a.ptr613 = inttoptr i64 %v.i64609 to ptr, !dbg !257
  %a.ptr614 = inttoptr i64 %fget611 to ptr, !dbg !257
  call void @Checker.check_init_expr(ptr %a.ptr612, ptr %a.ptr613, ptr %a.ptr614), !dbg !257
  store i64 0, ptr %match.res, align 8, !dbg !257
  br label %match.end, !dbg !257

match.next595:                                    ; preds = %match.next578
  %ctor.ptr616 = call ptr @Expr.Propagate(), !dbg !257
  %ctag.ptr617 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr616, i32 0, i32 0, !dbg !257
  %ctag.i8618 = load i8, ptr %ctag.ptr617, align 1, !dbg !257
  %ctag619 = zext i8 %ctag.i8618 to i64, !dbg !257
  %match.cmp620 = icmp eq i64 %tag, %ctag619, !dbg !257
  br i1 %match.cmp620, label %match.arm615, label %match.next621, !dbg !257

match.arm615:                                     ; preds = %match.next595
  %subj.ptr2622 = inttoptr i64 %v.i64 to ptr, !dbg !257
  %pay.ptr623 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2622, i32 0, i32 1, !dbg !257
  %payload624 = load i64, ptr %pay.ptr623, align 8, !dbg !257
  %self625 = load i64, ptr %self, align 8, !dbg !257
  %tracker626 = load ptr, ptr %tracker, align 8, !dbg !257
  %v.i64627 = ptrtoint ptr %tracker626 to i64, !dbg !257
  %xm.ptr628 = inttoptr i64 %payload624 to ptr, !dbg !257
  %fget629 = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr628), !dbg !257
  %a.ptr630 = inttoptr i64 %self625 to ptr, !dbg !257
  %a.ptr631 = inttoptr i64 %v.i64627 to ptr, !dbg !257
  %a.ptr632 = inttoptr i64 %fget629 to ptr, !dbg !257
  call void @Checker.check_init_expr(ptr %a.ptr630, ptr %a.ptr631, ptr %a.ptr632), !dbg !257
  store i64 0, ptr %match.res, align 8, !dbg !257
  br label %match.end, !dbg !257

match.next621:                                    ; preds = %match.next595
  %ctor.ptr634 = call ptr @Expr.Fallback(), !dbg !257
  %ctag.ptr635 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr634, i32 0, i32 0, !dbg !257
  %ctag.i8636 = load i8, ptr %ctag.ptr635, align 1, !dbg !257
  %ctag637 = zext i8 %ctag.i8636 to i64, !dbg !257
  %match.cmp638 = icmp eq i64 %tag, %ctag637, !dbg !257
  br i1 %match.cmp638, label %match.arm633, label %match.next639, !dbg !257

match.arm633:                                     ; preds = %match.next621
  %subj.ptr2640 = inttoptr i64 %v.i64 to ptr, !dbg !257
  %pay.ptr641 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2640, i32 0, i32 1, !dbg !257
  %payload642 = load i64, ptr %pay.ptr641, align 8, !dbg !257
  %self643 = load i64, ptr %self, align 8, !dbg !257
  %tracker644 = load ptr, ptr %tracker, align 8, !dbg !257
  %v.i64645 = ptrtoint ptr %tracker644 to i64, !dbg !257
  %xm.ptr646 = inttoptr i64 %payload642 to ptr, !dbg !257
  %fget647 = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr646), !dbg !257
  %a.ptr648 = inttoptr i64 %self643 to ptr, !dbg !257
  %a.ptr649 = inttoptr i64 %v.i64645 to ptr, !dbg !257
  %a.ptr650 = inttoptr i64 %fget647 to ptr, !dbg !257
  call void @Checker.check_init_expr(ptr %a.ptr648, ptr %a.ptr649, ptr %a.ptr650), !dbg !257
  %self651 = load i64, ptr %self, align 8, !dbg !257
  %tracker652 = load ptr, ptr %tracker, align 8, !dbg !257
  %v.i64653 = ptrtoint ptr %tracker652 to i64, !dbg !257
  %xm.ptr654 = inttoptr i64 %payload642 to ptr, !dbg !257
  %fget655 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr654), !dbg !257
  %a.ptr656 = inttoptr i64 %self651 to ptr, !dbg !257
  %a.ptr657 = inttoptr i64 %v.i64653 to ptr, !dbg !257
  %a.ptr658 = inttoptr i64 %fget655 to ptr, !dbg !257
  call void @Checker.check_init_expr(ptr %a.ptr656, ptr %a.ptr657, ptr %a.ptr658), !dbg !257
  store i64 0, ptr %match.res, align 8, !dbg !257
  br label %match.end, !dbg !257

match.next639:                                    ; preds = %match.next621
  %ctor.ptr660 = call ptr @Expr.StructLiteral(), !dbg !257
  %ctag.ptr661 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr660, i32 0, i32 0, !dbg !257
  %ctag.i8662 = load i8, ptr %ctag.ptr661, align 1, !dbg !257
  %ctag663 = zext i8 %ctag.i8662 to i64, !dbg !257
  %match.cmp664 = icmp eq i64 %tag, %ctag663, !dbg !257
  br i1 %match.cmp664, label %match.arm659, label %match.next665, !dbg !257

match.arm659:                                     ; preds = %match.next639
  %subj.ptr2666 = inttoptr i64 %v.i64 to ptr, !dbg !257
  %pay.ptr667 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2666, i32 0, i32 1, !dbg !257
  %payload668 = load i64, ptr %pay.ptr667, align 8, !dbg !257
  %xm.ptr669 = inttoptr i64 %payload668 to ptr, !dbg !259
  %fget670 = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr669), !dbg !259
  %len671 = call i64 @List.len(i64 %fget670), !dbg !259
  %__iter_i672 = alloca i64, align 8, !dbg !259
  %field673 = alloca i64, align 8, !dbg !259
  store i64 0, ptr %__iter_i672, align 8, !dbg !259
  br label %iter.cond674, !dbg !259

match.next665:                                    ; preds = %match.next639
  %ctor.ptr713 = call ptr @Expr.ArrayLiteral(), !dbg !260
  %ctag.ptr714 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr713, i32 0, i32 0, !dbg !260
  %ctag.i8715 = load i8, ptr %ctag.ptr714, align 1, !dbg !260
  %ctag716 = zext i8 %ctag.i8715 to i64, !dbg !260
  %match.cmp717 = icmp eq i64 %tag, %ctag716, !dbg !260
  br i1 %match.cmp717, label %match.arm712, label %match.next718, !dbg !260

iter.cond674:                                     ; preds = %iter.inc676, %match.arm659
  %i678 = load i64, ptr %__iter_i672, align 8, !dbg !259
  %cmp679 = icmp slt i64 %i678, %len671, !dbg !259
  br i1 %cmp679, label %iter.body675, label %iter.end677, !dbg !259

iter.body675:                                     ; preds = %iter.cond674
  %i.cur680 = load i64, ptr %__iter_i672, align 8, !dbg !259
  %elem681 = call i64 @List.__index(i64 %fget670, i64 %i.cur680), !dbg !259
  store i64 %elem681, ptr %field673, align 8, !dbg !259
  %field682 = load i64, ptr %field673, align 8, !dbg !260
  %call683 = call i64 @FieldInit.__field_get_value(i64 %field682), !dbg !260
  %fval = alloca i64, align 8, !dbg !260
  store i64 %call683, ptr %fval, align 8, !dbg !260
    #dbg_declare(ptr %fval, !206, !DIExpression(), !261)
  %self684 = load i64, ptr %self, align 8, !dbg !260
  %tracker685 = load ptr, ptr %tracker, align 8, !dbg !260
  %v.i64686 = ptrtoint ptr %tracker685 to i64, !dbg !260
  %a.ptr687 = inttoptr i64 %self684 to ptr, !dbg !260
  %a.ptr688 = inttoptr i64 %v.i64686 to ptr, !dbg !260
  %a.ptr689 = inttoptr i64 %call683 to ptr, !dbg !260
  call void @Checker.check_init_expr(ptr %a.ptr687, ptr %a.ptr688, ptr %a.ptr689), !dbg !260
  br label %iter.inc676, !dbg !260

iter.inc676:                                      ; preds = %iter.body675
  %i.inc690 = load i64, ptr %__iter_i672, align 8, !dbg !260
  %i.next691 = add i64 %i.inc690, 1, !dbg !260
  store i64 %i.next691, ptr %__iter_i672, align 8, !dbg !260
  br label %iter.cond674, !dbg !260

iter.end677:                                      ; preds = %iter.cond674
  %xm.ptr692 = inttoptr i64 %payload668 to ptr, !dbg !260
  %fget693 = call i64 @StructLitExpr.__field_get_spread(ptr %xm.ptr692), !dbg !260
  %match.res694 = alloca i64, align 8, !dbg !260
  store i64 0, ptr %match.res694, align 8, !dbg !260
  %tag695 = and i64 %fget693, 255, !dbg !260
  %tag.val698 = call i64 @Option.Some(), !dbg !260
  %match.cmp699 = icmp eq i64 %tag695, %tag.val698, !dbg !260
  br i1 %match.cmp699, label %match.arm697, label %match.next700, !dbg !260

match.end696:                                     ; preds = %match.arm708, %match.next700, %match.arm697
  %match.val711 = load i64, ptr %match.res694, align 8, !dbg !260
  store i64 %match.val711, ptr %match.res, align 8, !dbg !260
  br label %match.end, !dbg !260

match.arm697:                                     ; preds = %iter.end677
  %payload701 = ashr i64 %fget693, 8, !dbg !260
  %self702 = load i64, ptr %self, align 8, !dbg !260
  %tracker703 = load ptr, ptr %tracker, align 8, !dbg !260
  %v.i64704 = ptrtoint ptr %tracker703 to i64, !dbg !260
  %a.ptr705 = inttoptr i64 %self702 to ptr, !dbg !260
  %a.ptr706 = inttoptr i64 %v.i64704 to ptr, !dbg !260
  %a.ptr707 = inttoptr i64 %payload701 to ptr, !dbg !260
  call void @Checker.check_init_expr(ptr %a.ptr705, ptr %a.ptr706, ptr %a.ptr707), !dbg !260
  store i64 0, ptr %match.res694, align 8, !dbg !260
  br label %match.end696, !dbg !260

match.next700:                                    ; preds = %iter.end677
  %tag.val709 = call i64 @Option.None(), !dbg !260
  %match.cmp710 = icmp eq i64 %tag695, %tag.val709, !dbg !260
  br i1 %match.cmp710, label %match.arm708, label %match.end696, !dbg !260

match.arm708:                                     ; preds = %match.next700
  br label %match.end696, !dbg !260

match.arm712:                                     ; preds = %match.next665
  %subj.ptr2719 = inttoptr i64 %v.i64 to ptr, !dbg !260
  %pay.ptr720 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2719, i32 0, i32 1, !dbg !260
  %payload721 = load i64, ptr %pay.ptr720, align 8, !dbg !260
  %xm.ptr722 = inttoptr i64 %payload721 to ptr, !dbg !262
  %fget723 = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr722), !dbg !262
  %len724 = call i64 @List.len(i64 %fget723), !dbg !262
  %__iter_i725 = alloca i64, align 8, !dbg !262
  %elem726 = alloca i64, align 8, !dbg !262
  store i64 0, ptr %__iter_i725, align 8, !dbg !262
  br label %iter.cond727, !dbg !262

match.next718:                                    ; preds = %match.next665
  %ctor.ptr745 = call ptr @Expr.Closure(), !dbg !262
  %ctag.ptr746 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr745, i32 0, i32 0, !dbg !262
  %ctag.i8747 = load i8, ptr %ctag.ptr746, align 1, !dbg !262
  %ctag748 = zext i8 %ctag.i8747 to i64, !dbg !262
  %match.cmp749 = icmp eq i64 %tag, %ctag748, !dbg !262
  br i1 %match.cmp749, label %match.arm744, label %match.next750, !dbg !262

iter.cond727:                                     ; preds = %iter.inc729, %match.arm712
  %i731 = load i64, ptr %__iter_i725, align 8, !dbg !262
  %cmp732 = icmp slt i64 %i731, %len724, !dbg !262
  br i1 %cmp732, label %iter.body728, label %iter.end730, !dbg !262

iter.body728:                                     ; preds = %iter.cond727
  %i.cur733 = load i64, ptr %__iter_i725, align 8, !dbg !262
  %elem734 = call i64 @List.__index(i64 %fget723, i64 %i.cur733), !dbg !262
  store i64 %elem734, ptr %elem726, align 8, !dbg !262
  %self735 = load i64, ptr %self, align 8, !dbg !262
  %tracker736 = load ptr, ptr %tracker, align 8, !dbg !262
  %v.i64737 = ptrtoint ptr %tracker736 to i64, !dbg !262
  %elem738 = load i64, ptr %elem726, align 8, !dbg !262
  %a.ptr739 = inttoptr i64 %self735 to ptr, !dbg !262
  %a.ptr740 = inttoptr i64 %v.i64737 to ptr, !dbg !262
  %a.ptr741 = inttoptr i64 %elem738 to ptr, !dbg !262
  call void @Checker.check_init_expr(ptr %a.ptr739, ptr %a.ptr740, ptr %a.ptr741), !dbg !262
  br label %iter.inc729, !dbg !262

iter.inc729:                                      ; preds = %iter.body728
  %i.inc742 = load i64, ptr %__iter_i725, align 8, !dbg !262
  %i.next743 = add i64 %i.inc742, 1, !dbg !262
  store i64 %i.next743, ptr %__iter_i725, align 8, !dbg !262
  br label %iter.cond727, !dbg !262

iter.end730:                                      ; preds = %iter.cond727
  br label %match.end, !dbg !262

match.arm744:                                     ; preds = %match.next718
  %subj.ptr2751 = inttoptr i64 %v.i64 to ptr, !dbg !262
  %pay.ptr752 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2751, i32 0, i32 1, !dbg !262
  %payload753 = load i64, ptr %pay.ptr752, align 8, !dbg !262
  %self754 = load i64, ptr %self, align 8, !dbg !262
  %tracker755 = load ptr, ptr %tracker, align 8, !dbg !262
  %v.i64756 = ptrtoint ptr %tracker755 to i64, !dbg !262
  %xm.ptr757 = inttoptr i64 %payload753 to ptr, !dbg !262
  %fget758 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr757), !dbg !262
  %a.ptr759 = inttoptr i64 %self754 to ptr, !dbg !262
  %a.ptr760 = inttoptr i64 %v.i64756 to ptr, !dbg !262
  %a.ptr761 = inttoptr i64 %fget758 to ptr, !dbg !262
  call void @Checker.check_init_expr(ptr %a.ptr759, ptr %a.ptr760, ptr %a.ptr761), !dbg !262
  store i64 0, ptr %match.res, align 8, !dbg !262
  br label %match.end, !dbg !262

match.next750:                                    ; preds = %match.next718
  %ctor.ptr763 = call ptr @Expr.Spread(), !dbg !262
  %ctag.ptr764 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr763, i32 0, i32 0, !dbg !262
  %ctag.i8765 = load i8, ptr %ctag.ptr764, align 1, !dbg !262
  %ctag766 = zext i8 %ctag.i8765 to i64, !dbg !262
  %match.cmp767 = icmp eq i64 %tag, %ctag766, !dbg !262
  br i1 %match.cmp767, label %match.arm762, label %match.next768, !dbg !262

match.arm762:                                     ; preds = %match.next750
  %subj.ptr2769 = inttoptr i64 %v.i64 to ptr, !dbg !262
  %pay.ptr770 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2769, i32 0, i32 1, !dbg !262
  %payload771 = load i64, ptr %pay.ptr770, align 8, !dbg !262
  %self772 = load i64, ptr %self, align 8, !dbg !262
  %tracker773 = load ptr, ptr %tracker, align 8, !dbg !262
  %v.i64774 = ptrtoint ptr %tracker773 to i64, !dbg !262
  %xm.ptr775 = inttoptr i64 %payload771 to ptr, !dbg !262
  %fget776 = call i64 @SpreadExpr.__field_get_x(ptr %xm.ptr775), !dbg !262
  %a.ptr777 = inttoptr i64 %self772 to ptr, !dbg !262
  %a.ptr778 = inttoptr i64 %v.i64774 to ptr, !dbg !262
  %a.ptr779 = inttoptr i64 %fget776 to ptr, !dbg !262
  call void @Checker.check_init_expr(ptr %a.ptr777, ptr %a.ptr778, ptr %a.ptr779), !dbg !262
  store i64 0, ptr %match.res, align 8, !dbg !262
  br label %match.end, !dbg !262

match.next768:                                    ; preds = %match.next750
  %ctor.ptr781 = call ptr @Expr.BitSlice(), !dbg !262
  %ctag.ptr782 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr781, i32 0, i32 0, !dbg !262
  %ctag.i8783 = load i8, ptr %ctag.ptr782, align 1, !dbg !262
  %ctag784 = zext i8 %ctag.i8783 to i64, !dbg !262
  %match.cmp785 = icmp eq i64 %tag, %ctag784, !dbg !262
  br i1 %match.cmp785, label %match.arm780, label %match.next786, !dbg !262

match.arm780:                                     ; preds = %match.next768
  %subj.ptr2787 = inttoptr i64 %v.i64 to ptr, !dbg !262
  %pay.ptr788 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2787, i32 0, i32 1, !dbg !262
  %payload789 = load i64, ptr %pay.ptr788, align 8, !dbg !262
  %self790 = load i64, ptr %self, align 8, !dbg !262
  %tracker791 = load ptr, ptr %tracker, align 8, !dbg !262
  %v.i64792 = ptrtoint ptr %tracker791 to i64, !dbg !262
  %xm.ptr793 = inttoptr i64 %payload789 to ptr, !dbg !262
  %fget794 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr793), !dbg !262
  %a.ptr795 = inttoptr i64 %self790 to ptr, !dbg !262
  %a.ptr796 = inttoptr i64 %v.i64792 to ptr, !dbg !262
  %a.ptr797 = inttoptr i64 %fget794 to ptr, !dbg !262
  call void @Checker.check_init_expr(ptr %a.ptr795, ptr %a.ptr796, ptr %a.ptr797), !dbg !262
  %self798 = load i64, ptr %self, align 8, !dbg !262
  %tracker799 = load ptr, ptr %tracker, align 8, !dbg !262
  %v.i64800 = ptrtoint ptr %tracker799 to i64, !dbg !262
  %xm.ptr801 = inttoptr i64 %payload789 to ptr, !dbg !262
  %fget802 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr801), !dbg !262
  %a.ptr803 = inttoptr i64 %self798 to ptr, !dbg !262
  %a.ptr804 = inttoptr i64 %v.i64800 to ptr, !dbg !262
  %a.ptr805 = inttoptr i64 %fget802 to ptr, !dbg !262
  call void @Checker.check_init_expr(ptr %a.ptr803, ptr %a.ptr804, ptr %a.ptr805), !dbg !262
  %self806 = load i64, ptr %self, align 8, !dbg !262
  %tracker807 = load ptr, ptr %tracker, align 8, !dbg !262
  %v.i64808 = ptrtoint ptr %tracker807 to i64, !dbg !262
  %xm.ptr809 = inttoptr i64 %payload789 to ptr, !dbg !262
  %fget810 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr809), !dbg !262
  %a.ptr811 = inttoptr i64 %self806 to ptr, !dbg !262
  %a.ptr812 = inttoptr i64 %v.i64808 to ptr, !dbg !262
  %a.ptr813 = inttoptr i64 %fget810 to ptr, !dbg !262
  call void @Checker.check_init_expr(ptr %a.ptr811, ptr %a.ptr812, ptr %a.ptr813), !dbg !262
  store i64 0, ptr %match.res, align 8, !dbg !262
  br label %match.end, !dbg !262

match.next786:                                    ; preds = %match.next768
  %ctor.ptr815 = call ptr @Expr.Await(), !dbg !262
  %ctag.ptr816 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr815, i32 0, i32 0, !dbg !262
  %ctag.i8817 = load i8, ptr %ctag.ptr816, align 1, !dbg !262
  %ctag818 = zext i8 %ctag.i8817 to i64, !dbg !262
  %match.cmp819 = icmp eq i64 %tag, %ctag818, !dbg !262
  br i1 %match.cmp819, label %match.arm814, label %match.end, !dbg !262

match.arm814:                                     ; preds = %match.next786
  %subj.ptr2820 = inttoptr i64 %v.i64 to ptr, !dbg !262
  %pay.ptr821 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2820, i32 0, i32 1, !dbg !262
  %payload822 = load i64, ptr %pay.ptr821, align 8, !dbg !262
  %call823 = call i64 @AwaitExpr.__field_get_inner(i64 %payload822), !dbg !208
  %inner = alloca i64, align 8, !dbg !208
  store i64 %call823, ptr %inner, align 8, !dbg !208
    #dbg_declare(ptr %inner, !207, !DIExpression(), !263)
  %self824 = load i64, ptr %self, align 8, !dbg !208
  %tracker825 = load ptr, ptr %tracker, align 8, !dbg !208
  %v.i64826 = ptrtoint ptr %tracker825 to i64, !dbg !208
  %a.ptr827 = inttoptr i64 %self824 to ptr, !dbg !208
  %a.ptr828 = inttoptr i64 %v.i64826 to ptr, !dbg !208
  %a.ptr829 = inttoptr i64 %call823 to ptr, !dbg !208
  call void @Checker.check_init_expr(ptr %a.ptr827, ptr %a.ptr828, ptr %a.ptr829), !dbg !208
  store i64 0, ptr %match.res, align 8, !dbg !208
  br label %match.end, !dbg !208
}

declare i64 @Option.None()

declare i64 @Stmt.ConstDecl()

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @Stmt.Assign()

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @Stmt.Return()

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @Stmt.Expr()

declare i64 @ExprStmt.__field_get_expr(i64)

declare i64 @Stmt.For()

declare i64 @ForStmt.__field_get_iter(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @Stmt.Defer()

declare i64 @DeferStmt.__field_get_call(i64)

declare i64 @Stmt.Errdefer()

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @Stmt.Break()

declare i64 @Stmt.Continue()

declare i64 @Checker.error(i64, i64, i64)

declare i64 @IdentExpr.__field_get_pos(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @Expr.IntLit()

declare i64 @Expr.FloatLit()

declare i64 @Expr.StringLit()

declare i64 @Expr.BoolLit()

declare i64 @Expr.Binary()

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @Expr.Unary()

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @Expr.Call()

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @Expr.Index()

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare i64 @Expr.Slice()

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

declare i64 @Expr.If()

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare i64 @Expr.Match()

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @Expr.Block()

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @Expr.Range()

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @Expr.Propagate()

declare i64 @PropagateExpr.__field_get_x(i64)

declare i64 @Expr.Fallback()

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare i64 @Expr.StructLiteral()

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @StructLitExpr.__field_get_spread(i64)

declare i64 @Expr.ArrayLiteral()

declare i64 @ArrayLitExpr.__field_get_elems(i64)

declare i64 @Expr.Closure()

declare i64 @ClosureExpr.__field_get_body(i64)

declare i64 @Expr.Spread()

declare i64 @SpreadExpr.__field_get_x(i64)

declare i64 @Expr.BitSlice()

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare i64 @Expr.Await()

declare i64 @AwaitExpr.__field_get_inner(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/init.vl", directory: ".")
!2 = distinct !DISubprogram(name: "InitTracker.new", linkageName: "InitTracker.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 28, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "InitTracker.find_index", linkageName: "InitTracker.find_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 32, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "len", scope: !6, file: !1, line: 33, type: !9)
!11 = !DILocation(line: 32, column: 9, scope: !6)
!12 = !DILocation(line: 32, scope: !6)
!13 = !DILocation(line: 33, column: 9, scope: !6)
!14 = !DILocation(line: 33, scope: !6)
!15 = !DILocation(line: 34, column: 9, scope: !6)
!16 = !DILocation(line: 40, column: 9, scope: !6)
!17 = !DILocation(line: 36, column: 17, scope: !6)
!18 = !DILocation(line: 38, column: 15, scope: !6)
!19 = distinct !DISubprogram(name: "InitTracker.set_state", linkageName: "InitTracker.set_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21, !22, !23, !24, !25}
!21 = !DILocalVariable(name: "idx", scope: !19, file: !1, line: 44, type: !9)
!22 = !DILocalVariable(name: "new_names", scope: !19, file: !1, line: 47, type: !9)
!23 = !DILocalVariable(name: "new_states", scope: !19, file: !1, line: 48, type: !9)
!24 = !DILocalVariable(name: "i", scope: !19, file: !1, line: 49, type: !9)
!25 = !DILocalVariable(name: "len", scope: !19, file: !1, line: 50, type: !9)
!26 = !DILocation(line: 44, column: 9, scope: !19)
!27 = !DILocation(line: 44, scope: !19)
!28 = !DILocation(line: 47, column: 13, scope: !19)
!29 = !DILocation(line: 47, scope: !19)
!30 = !DILocation(line: 48, column: 13, scope: !19)
!31 = !DILocation(line: 48, scope: !19)
!32 = !DILocation(line: 49, column: 13, scope: !19)
!33 = !DILocation(line: 49, scope: !19)
!34 = !DILocation(line: 50, column: 13, scope: !19)
!35 = !DILocation(line: 50, scope: !19)
!36 = !DILocation(line: 51, column: 13, scope: !19)
!37 = !DILocation(line: 61, column: 25, scope: !19)
!38 = !DILocation(line: 60, column: 24, scope: !19)
!39 = !DILocation(line: 58, column: 19, scope: !19)
!40 = distinct !DISubprogram(name: "InitTracker.get_state", linkageName: "InitTracker.get_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42}
!42 = !DILocalVariable(name: "idx", scope: !40, file: !1, line: 69, type: !9)
!43 = !DILocation(line: 69, column: 9, scope: !40)
!44 = !DILocation(line: 69, scope: !40)
!45 = !DILocation(line: 71, column: 13, scope: !40)
!46 = !DILocation(line: 74, column: 9, scope: !40)
!47 = distinct !DISubprogram(name: "InitTracker.snapshot_names", linkageName: "InitTracker.snapshot_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51}
!49 = !DILocalVariable(name: "copy", scope: !47, file: !1, line: 78, type: !9)
!50 = !DILocalVariable(name: "i", scope: !47, file: !1, line: 79, type: !9)
!51 = !DILocalVariable(name: "len", scope: !47, file: !1, line: 80, type: !9)
!52 = !DILocation(line: 78, column: 9, scope: !47)
!53 = !DILocation(line: 78, scope: !47)
!54 = !DILocation(line: 79, column: 9, scope: !47)
!55 = !DILocation(line: 79, scope: !47)
!56 = !DILocation(line: 80, column: 9, scope: !47)
!57 = !DILocation(line: 80, scope: !47)
!58 = !DILocation(line: 81, column: 9, scope: !47)
!59 = !DILocation(line: 83, column: 15, scope: !47)
!60 = !DILocation(line: 85, column: 9, scope: !47)
!61 = distinct !DISubprogram(name: "InitTracker.snapshot_states", linkageName: "InitTracker.snapshot_states", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65}
!63 = !DILocalVariable(name: "copy", scope: !61, file: !1, line: 89, type: !9)
!64 = !DILocalVariable(name: "i", scope: !61, file: !1, line: 90, type: !9)
!65 = !DILocalVariable(name: "len", scope: !61, file: !1, line: 91, type: !9)
!66 = !DILocation(line: 89, column: 9, scope: !61)
!67 = !DILocation(line: 89, scope: !61)
!68 = !DILocation(line: 90, column: 9, scope: !61)
!69 = !DILocation(line: 90, scope: !61)
!70 = !DILocation(line: 91, column: 9, scope: !61)
!71 = !DILocation(line: 91, scope: !61)
!72 = !DILocation(line: 92, column: 9, scope: !61)
!73 = !DILocation(line: 94, column: 15, scope: !61)
!74 = !DILocation(line: 96, column: 9, scope: !61)
!75 = distinct !DISubprogram(name: "InitTracker.restore", linkageName: "InitTracker.restore", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "i", scope: !75, file: !1, line: 102, type: !9)
!78 = !DILocalVariable(name: "len", scope: !75, file: !1, line: 103, type: !9)
!79 = !DILocation(line: 100, column: 20, scope: !75)
!80 = !DILocation(line: 101, column: 21, scope: !75)
!81 = !DILocation(line: 102, column: 9, scope: !75)
!82 = !DILocation(line: 102, scope: !75)
!83 = !DILocation(line: 103, column: 9, scope: !75)
!84 = !DILocation(line: 103, scope: !75)
!85 = !DILocation(line: 104, column: 9, scope: !75)
!86 = !DILocation(line: 107, column: 15, scope: !75)
!87 = distinct !DISubprogram(name: "InitTracker.merge", linkageName: "InitTracker.merge", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92, !93, !94, !95, !96}
!89 = !DILocalVariable(name: "all_names", scope: !87, file: !1, line: 112, type: !9)
!90 = !DILocalVariable(name: "i", scope: !87, file: !1, line: 113, type: !9)
!91 = !DILocalVariable(name: "then_len", scope: !87, file: !1, line: 114, type: !9)
!92 = !DILocalVariable(name: "else_len", scope: !87, file: !1, line: 120, type: !9)
!93 = !DILocalVariable(name: "total", scope: !87, file: !1, line: 131, type: !9)
!94 = !DILocalVariable(name: "name", scope: !87, file: !1, line: 133, type: !9)
!95 = !DILocalVariable(name: "then_val", scope: !87, file: !1, line: 134, type: !9)
!96 = !DILocalVariable(name: "else_val", scope: !87, file: !1, line: 135, type: !9)
!97 = !DILocation(line: 112, column: 9, scope: !87)
!98 = !DILocation(line: 112, scope: !87)
!99 = !DILocation(line: 113, column: 9, scope: !87)
!100 = !DILocation(line: 113, scope: !87)
!101 = !DILocation(line: 114, column: 9, scope: !87)
!102 = !DILocation(line: 114, scope: !87)
!103 = !DILocation(line: 115, column: 9, scope: !87)
!104 = !DILocation(line: 117, column: 15, scope: !87)
!105 = !DILocation(line: 119, column: 11, scope: !87)
!106 = !DILocation(line: 120, column: 9, scope: !87)
!107 = !DILocation(line: 120, scope: !87)
!108 = !DILocation(line: 121, column: 9, scope: !87)
!109 = !DILocation(line: 128, column: 20, scope: !87)
!110 = !DILocation(line: 129, column: 21, scope: !87)
!111 = !DILocation(line: 130, column: 11, scope: !87)
!112 = !DILocation(line: 131, column: 9, scope: !87)
!113 = !DILocation(line: 131, scope: !87)
!114 = !DILocation(line: 132, column: 9, scope: !87)
!115 = !DILocation(line: 125, column: 15, scope: !87)
!116 = !DILocation(line: 133, column: 13, scope: !87)
!117 = !DILocation(line: 133, scope: !87)
!118 = !DILocation(line: 134, column: 13, scope: !87)
!119 = !DILocation(line: 134, scope: !87)
!120 = !DILocation(line: 135, column: 13, scope: !87)
!121 = !DILocation(line: 135, scope: !87)
!122 = !DILocation(line: 138, column: 15, scope: !87)
!123 = distinct !DISubprogram(name: "contains_name", linkageName: "contains_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126}
!125 = !DILocalVariable(name: "i", scope: !123, file: !1, line: 150, type: !9)
!126 = !DILocalVariable(name: "len", scope: !123, file: !1, line: 151, type: !9)
!127 = !DILocation(line: 144, column: 9, scope: !128)
!128 = distinct !DISubprogram(name: "InitTracker.merge_branch", linkageName: "InitTracker.merge_branch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131}
!130 = !DILocalVariable(name: "cur_names", scope: !128, file: !1, line: 143, type: !9)
!131 = !DILocalVariable(name: "cur_states", scope: !128, file: !1, line: 144, type: !9)
!132 = !DILocation(line: 150, column: 5, scope: !123)
!133 = !DILocation(line: 150, scope: !123)
!134 = !DILocation(line: 151, column: 5, scope: !123)
!135 = !DILocation(line: 151, scope: !123)
!136 = !DILocation(line: 152, column: 5, scope: !123)
!137 = !DILocation(line: 158, column: 5, scope: !123)
!138 = !DILocation(line: 154, column: 13, scope: !123)
!139 = !DILocation(line: 156, column: 11, scope: !123)
!140 = distinct !DISubprogram(name: "lookup_state", linkageName: "lookup_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143}
!142 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 162, type: !9)
!143 = !DILocalVariable(name: "len", scope: !140, file: !1, line: 163, type: !9)
!144 = !DILocation(line: 162, column: 5, scope: !140)
!145 = !DILocation(line: 162, scope: !140)
!146 = !DILocation(line: 163, column: 5, scope: !140)
!147 = !DILocation(line: 163, scope: !140)
!148 = !DILocation(line: 164, column: 5, scope: !140)
!149 = !DILocation(line: 170, column: 5, scope: !140)
!150 = !DILocation(line: 166, column: 13, scope: !140)
!151 = !DILocation(line: 168, column: 11, scope: !140)
!152 = distinct !DISubprogram(name: "merge_two_states", linkageName: "merge_two_states", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 176, column: 9, scope: !152)
!154 = !DILocation(line: 175, column: 36, scope: !152)
!155 = !DILocation(line: 179, column: 9, scope: !152)
!156 = !DILocation(line: 185, column: 9, scope: !152)
!157 = !DILocation(line: 182, column: 36, scope: !152)
!158 = !DILocation(line: 183, column: 30, scope: !152)
!159 = !DILocation(line: 184, column: 38, scope: !152)
!160 = !DILocation(line: 188, column: 32, scope: !152)
!161 = !DILocation(line: 189, column: 26, scope: !152)
!162 = !DILocation(line: 190, column: 34, scope: !152)
!163 = !DILocation(line: 191, column: 5, scope: !152)
!164 = !DILocation(line: 143, column: 9, scope: !128)
!165 = !DILocation(line: 143, scope: !128)
!166 = !DILocation(line: 144, scope: !128)
!167 = distinct !DISubprogram(name: "is_undefined_expr", linkageName: "is_undefined_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!168 = !DILocation(line: 199, column: 16, scope: !167)
!169 = !DILocation(line: 197, column: 13, scope: !167)
!170 = distinct !DISubprogram(name: "Checker.check_init", linkageName: "Checker.check_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172}
!172 = !DILocalVariable(name: "tracker", scope: !170, file: !1, line: 206, type: !9)
!173 = !DILocation(line: 206, column: 9, scope: !170)
!174 = !DILocation(line: 206, scope: !170)
!175 = distinct !DISubprogram(name: "Checker.check_init_block", linkageName: "Checker.check_init_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = !DILocation(line: 211, column: 9, scope: !175)
!177 = distinct !DISubprogram(name: "Checker.check_init_stmt", linkageName: "Checker.check_init_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179, !180}
!179 = !DILocalVariable(name: "saved_names", scope: !177, file: !1, line: 274, type: !9)
!180 = !DILocalVariable(name: "saved_states", scope: !177, file: !1, line: 275, type: !9)
!181 = !DILocation(line: 275, column: 17, scope: !177)
!182 = !DILocation(line: 274, column: 17, scope: !177)
!183 = !DILocation(line: 274, scope: !177)
!184 = !DILocation(line: 275, scope: !177)
!185 = distinct !DISubprogram(name: "Checker.check_init_expr", linkageName: "Checker.check_init_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207}
!187 = !DILocalVariable(name: "state", scope: !185, file: !1, line: 290, type: !9)
!188 = !DILocalVariable(name: "pre_names", scope: !185, file: !1, line: 338, type: !9)
!189 = !DILocalVariable(name: "pre_states", scope: !185, file: !1, line: 339, type: !9)
!190 = !DILocalVariable(name: "then_names", scope: !185, file: !1, line: 342, type: !9)
!191 = !DILocalVariable(name: "then_states", scope: !185, file: !1, line: 343, type: !9)
!192 = !DILocalVariable(name: "else_names", scope: !185, file: !1, line: 354, type: !9)
!193 = !DILocalVariable(name: "else_states", scope: !185, file: !1, line: 355, type: !9)
!194 = !DILocalVariable(name: "pre_names", scope: !185, file: !1, line: 360, type: !9)
!195 = !DILocalVariable(name: "pre_states", scope: !185, file: !1, line: 361, type: !9)
!196 = !DILocalVariable(name: "arm_count", scope: !185, file: !1, line: 362, type: !9)
!197 = !DILocalVariable(name: "accum_names", scope: !185, file: !1, line: 363, type: !9)
!198 = !DILocalVariable(name: "accum_states", scope: !185, file: !1, line: 364, type: !9)
!199 = !DILocalVariable(name: "arm_pat", scope: !185, file: !1, line: 369, type: !9)
!200 = !DILocalVariable(name: "arm_body", scope: !185, file: !1, line: 370, type: !9)
!201 = !DILocalVariable(name: "arm_names", scope: !185, file: !1, line: 373, type: !9)
!202 = !DILocalVariable(name: "arm_states", scope: !185, file: !1, line: 374, type: !9)
!203 = !DILocalVariable(name: "has_wildcard", scope: !185, file: !1, line: 389, type: !9)
!204 = !DILocalVariable(name: "arm_pat", scope: !185, file: !1, line: 391, type: !9)
!205 = !DILocalVariable(name: "body", scope: !185, file: !1, line: 419, type: !9)
!206 = !DILocalVariable(name: "fval", scope: !185, file: !1, line: 435, type: !9)
!207 = !DILocalVariable(name: "inner", scope: !185, file: !1, line: 460, type: !9)
!208 = !DILocation(line: 460, column: 17, scope: !185)
!209 = !DILocation(line: 290, column: 17, scope: !185)
!210 = !DILocation(line: 289, column: 45, scope: !185)
!211 = !DILocation(line: 290, scope: !185)
!212 = !DILocation(line: 314, column: 17, scope: !185)
!213 = !DILocation(line: 338, column: 17, scope: !185)
!214 = !DILocation(line: 338, scope: !185)
!215 = !DILocation(line: 339, column: 17, scope: !185)
!216 = !DILocation(line: 339, scope: !185)
!217 = !DILocation(line: 342, column: 17, scope: !185)
!218 = !DILocation(line: 342, scope: !185)
!219 = !DILocation(line: 343, column: 17, scope: !185)
!220 = !DILocation(line: 343, scope: !185)
!221 = !DILocation(line: 355, column: 17, scope: !185)
!222 = !DILocation(line: 354, column: 17, scope: !185)
!223 = !DILocation(line: 354, scope: !185)
!224 = !DILocation(line: 355, scope: !185)
!225 = !DILocation(line: 360, column: 17, scope: !185)
!226 = !DILocation(line: 360, scope: !185)
!227 = !DILocation(line: 361, column: 17, scope: !185)
!228 = !DILocation(line: 361, scope: !185)
!229 = !DILocation(line: 362, column: 17, scope: !185)
!230 = !DILocation(line: 362, scope: !185)
!231 = !DILocation(line: 363, column: 17, scope: !185)
!232 = !DILocation(line: 363, scope: !185)
!233 = !DILocation(line: 364, column: 17, scope: !185)
!234 = !DILocation(line: 364, scope: !185)
!235 = !DILocation(line: 366, column: 17, scope: !185)
!236 = !DILocation(line: 408, column: 38, scope: !185)
!237 = !DILocation(line: 369, column: 21, scope: !185)
!238 = !DILocation(line: 369, scope: !185)
!239 = !DILocation(line: 370, column: 21, scope: !185)
!240 = !DILocation(line: 370, scope: !185)
!241 = !DILocation(line: 373, column: 21, scope: !185)
!242 = !DILocation(line: 373, scope: !185)
!243 = !DILocation(line: 374, column: 21, scope: !185)
!244 = !DILocation(line: 374, scope: !185)
!245 = !DILocation(line: 384, column: 31, scope: !185)
!246 = !DILocation(line: 389, column: 17, scope: !185)
!247 = !DILocation(line: 389, scope: !185)
!248 = !DILocation(line: 390, column: 17, scope: !185)
!249 = !DILocation(line: 376, column: 37, scope: !185)
!250 = !DILocation(line: 377, column: 38, scope: !185)
!251 = !DILocation(line: 381, column: 37, scope: !185)
!252 = !DILocation(line: 382, column: 38, scope: !185)
!253 = !DILocation(line: 391, column: 21, scope: !185)
!254 = !DILocation(line: 391, scope: !185)
!255 = !DILocation(line: 395, column: 46, scope: !185)
!256 = !DILocation(line: 407, column: 37, scope: !185)
!257 = !DILocation(line: 419, column: 17, scope: !185)
!258 = !DILocation(line: 419, scope: !185)
!259 = !DILocation(line: 434, column: 17, scope: !185)
!260 = !DILocation(line: 435, column: 21, scope: !185)
!261 = !DILocation(line: 435, scope: !185)
!262 = !DILocation(line: 444, column: 17, scope: !185)
!263 = !DILocation(line: 460, scope: !185)

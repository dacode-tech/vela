; ModuleID = 'bootstrap/stage2/src/checker/init.vl'
source_filename = "bootstrap/stage2/src/checker/init.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

define i64 @InitTracker.__field_get_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %names = load i64, ptr %f.ptr, align 8
  ret i64 %names
}

define i64 @InitTracker.__field_set_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InitTracker.__field_get_states(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %states = load i64, ptr %f.ptr, align 8
  ret i64 %states
}

define i64 @InitTracker.__field_set_states(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InitTracker.new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %call1 = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call1, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @InitTracker.find_index(i64 %0, i64 %1) !dbg !6 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %name = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %name, align 8, !dbg !5
  %i = alloca i64, align 8, !dbg !11
  store i64 0, ptr %i, align 8, !dbg !11, !tbaa !12
    #dbg_declare(ptr %i, !8, !DIExpression(), !16)
  %self1 = load i64, ptr %self, align 8, !dbg !17, !tbaa !12
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %names = load i64, ptr %field, align 8, !dbg !17
  %call = call i64 @List.len(i64 %names), !dbg !17
  %len = alloca i64, align 8, !dbg !17
  store i64 %call, ptr %len, align 8, !dbg !17
    #dbg_declare(ptr %len, !10, !DIExpression(), !18)
  br label %while.cond, !dbg !19

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !19, !tbaa !12
  %lt = icmp slt i64 %i2, %call, !dbg !19
  %lt.i64 = zext i1 %lt to i64, !dbg !19
  %cond = trunc i64 %lt.i64 to i1, !dbg !19
  br i1 %cond, label %while.body, label %while.end, !dbg !19

while.body:                                       ; preds = %while.cond
  %self3 = load i64, ptr %self, align 8, !dbg !19, !tbaa !12
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !19
  %names6 = load i64, ptr %field5, align 8, !dbg !19
  %i7 = load i64, ptr %i, align 8, !dbg !19, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %names6, i64 %i7), !dbg !19
  %name8 = load i64, ptr %name, align 8, !dbg !19, !tbaa !12
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !19
  %cond9 = trunc i64 %streq to i1, !dbg !19
  br i1 %cond9, label %then, label %else, !dbg !19

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !20

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !21, !tbaa !12
  ret i64 %i10, !dbg !21

else:                                             ; preds = %while.body
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !22, !tbaa !12
  %add = add i64 %i11, 1, !dbg !22
  store i64 %add, ptr %i, align 8, !dbg !22, !tbaa !12
  br label %while.cond, !dbg !22
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @InitTracker.set_state(i64 %0, i64 %1, i64 %2) !dbg !23 {
entry:
  %self = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %self, align 8, !dbg !20
  %name = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %name, align 8, !dbg !20
  %state = alloca i64, align 8, !dbg !20
  store i64 %2, ptr %state, align 8, !dbg !20
  %self1 = load i64, ptr %self, align 8, !dbg !30, !tbaa !12
  %name2 = load i64, ptr %name, align 8, !dbg !30, !tbaa !12
  %call = call i64 @InitTracker.find_index(i64 %self1, i64 %name2), !dbg !30
  %idx = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %idx, align 8, !dbg !30
    #dbg_declare(ptr %idx, !25, !DIExpression(), !31)
  %ge = icmp sge i64 %call, 0, !dbg !30
  %ge.i64 = zext i1 %ge to i64, !dbg !30
  %cond = trunc i64 %ge.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  %new_names = alloca i64, align 8, !dbg !32
  %call3 = call i64 @List.new(), !dbg !32
  store i64 %call3, ptr %new_names, align 8, !dbg !32, !tbaa !12
    #dbg_declare(ptr %new_names, !26, !DIExpression(), !33)
  %new_states = alloca i64, align 8, !dbg !34
  %call4 = call i64 @List.new(), !dbg !34
  store i64 %call4, ptr %new_states, align 8, !dbg !34, !tbaa !12
    #dbg_declare(ptr %new_states, !27, !DIExpression(), !35)
  %i = alloca i64, align 8, !dbg !36
  store i64 0, ptr %i, align 8, !dbg !36, !tbaa !12
    #dbg_declare(ptr %i, !28, !DIExpression(), !37)
  %self5 = load i64, ptr %self, align 8, !dbg !38, !tbaa !12
  %s.ptr = inttoptr i64 %self5 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !38
  %names = load i64, ptr %field, align 8, !dbg !38
  %call6 = call i64 @List.len(i64 %names), !dbg !38
  %len = alloca i64, align 8, !dbg !38
  store i64 %call6, ptr %len, align 8, !dbg !38
    #dbg_declare(ptr %len, !29, !DIExpression(), !39)
  br label %while.cond, !dbg !40

else:                                             ; preds = %entry
  %self40 = load i64, ptr %self, align 8, !dbg !41, !tbaa !12
  %s.ptr41 = inttoptr i64 %self40 to ptr, !dbg !41
  %field42 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !41
  %names43 = load i64, ptr %field42, align 8, !dbg !41
  %name44 = load i64, ptr %name, align 8, !dbg !41, !tbaa !12
  %call45 = call i64 @List.push(i64 %names43, i64 %name44), !dbg !41
  %self46 = load i64, ptr %self, align 8, !dbg !41, !tbaa !12
  %s.ptr47 = inttoptr i64 %self46 to ptr, !dbg !41
  %field48 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !41
  %states49 = load i64, ptr %field48, align 8, !dbg !41
  %state50 = load i64, ptr %state, align 8, !dbg !41, !tbaa !12
  %call51 = call i64 @List.push(i64 %states49, i64 %state50), !dbg !41
  br label %merge, !dbg !41

merge:                                            ; preds = %else, %while.end
  %ifval52 = phi i64 [ %new_states36, %while.end ], [ %call51, %else ], !dbg !41
  ret i64 %ifval52, !dbg !41

while.cond:                                       ; preds = %merge20, %then
  %i7 = load i64, ptr %i, align 8, !dbg !40, !tbaa !12
  %lt = icmp slt i64 %i7, %call6, !dbg !40
  %lt.i64 = zext i1 %lt to i64, !dbg !40
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !40
  br i1 %cond8, label %while.body, label %while.end, !dbg !40

while.body:                                       ; preds = %while.cond
  %new_names9 = load i64, ptr %new_names, align 8, !dbg !40, !tbaa !12
  %self10 = load i64, ptr %self, align 8, !dbg !40, !tbaa !12
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !40
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !40
  %names13 = load i64, ptr %field12, align 8, !dbg !40
  %i14 = load i64, ptr %i, align 8, !dbg !40, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %names13, i64 %i14), !dbg !40
  %call15 = call i64 @List.push(i64 %new_names9, i64 %tget), !dbg !40
  %i16 = load i64, ptr %i, align 8, !dbg !40, !tbaa !12
  %eq = icmp eq i64 %i16, %call, !dbg !40
  %eq.i64 = zext i1 %eq to i64, !dbg !40
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !40
  br i1 %cond17, label %then18, label %else19, !dbg !40

while.end:                                        ; preds = %while.cond
  %new_names32 = load i64, ptr %new_names, align 8, !dbg !42, !tbaa !12
  %self33 = load i64, ptr %self, align 8, !dbg !42, !tbaa !12
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !42
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !42
  store i64 %new_names32, ptr %field35, align 8, !dbg !42
  %new_states36 = load i64, ptr %new_states, align 8, !dbg !41, !tbaa !12
  %self37 = load i64, ptr %self, align 8, !dbg !41, !tbaa !12
  %s.ptr38 = inttoptr i64 %self37 to ptr, !dbg !41
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !41
  store i64 %new_states36, ptr %field39, align 8, !dbg !41
  br label %merge, !dbg !41

then18:                                           ; preds = %while.body
  %new_states21 = load i64, ptr %new_states, align 8, !dbg !40, !tbaa !12
  %state22 = load i64, ptr %state, align 8, !dbg !40, !tbaa !12
  %call23 = call i64 @List.push(i64 %new_states21, i64 %state22), !dbg !40
  br label %merge20, !dbg !40

else19:                                           ; preds = %while.body
  %new_states24 = load i64, ptr %new_states, align 8, !dbg !40, !tbaa !12
  %self25 = load i64, ptr %self, align 8, !dbg !40, !tbaa !12
  %s.ptr26 = inttoptr i64 %self25 to ptr, !dbg !40
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !40
  %states = load i64, ptr %field27, align 8, !dbg !40
  %i28 = load i64, ptr %i, align 8, !dbg !40, !tbaa !12
  %tget29 = call i64 @__typed_list_get_8(i64 %states, i64 %i28), !dbg !40
  %call30 = call i64 @List.push(i64 %new_states24, i64 %tget29), !dbg !40
  br label %merge20, !dbg !40

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %call23, %then18 ], [ %call30, %else19 ], !dbg !40
  %i31 = load i64, ptr %i, align 8, !dbg !43, !tbaa !12
  %add = add i64 %i31, 1, !dbg !43
  store i64 %add, ptr %i, align 8, !dbg !43, !tbaa !12
  br label %while.cond, !dbg !43
}

declare i64 @List.push(i64, i64)

define i64 @InitTracker.get_state(i64 %0, i64 %1) !dbg !44 {
entry:
  %self = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %self, align 8, !dbg !41
  %name = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %name, align 8, !dbg !41
  %self1 = load i64, ptr %self, align 8, !dbg !47, !tbaa !12
  %name2 = load i64, ptr %name, align 8, !dbg !47, !tbaa !12
  %call = call i64 @InitTracker.find_index(i64 %self1, i64 %name2), !dbg !47
  %idx = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %idx, align 8, !dbg !47
    #dbg_declare(ptr %idx, !46, !DIExpression(), !48)
  %ge = icmp sge i64 %call, 0, !dbg !47
  %ge.i64 = zext i1 %ge to i64, !dbg !47
  %cond = trunc i64 %ge.i64 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !49, !tbaa !12
  %s.ptr = inttoptr i64 %self3 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  %states = load i64, ptr %field, align 8, !dbg !49
  %tget = call i64 @__typed_list_get_8(i64 %states, i64 %call), !dbg !49
  ret i64 %tget, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  ret i64 2, !dbg !50
}

define i64 @InitTracker.snapshot_names(i64 %0) !dbg !51 {
entry:
  %self = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %self, align 8, !dbg !50
  %copy = alloca i64, align 8, !dbg !56
  %call = call i64 @List.new(), !dbg !56
  store i64 %call, ptr %copy, align 8, !dbg !56, !tbaa !12
    #dbg_declare(ptr %copy, !53, !DIExpression(), !57)
  %i = alloca i64, align 8, !dbg !58
  store i64 0, ptr %i, align 8, !dbg !58, !tbaa !12
    #dbg_declare(ptr %i, !54, !DIExpression(), !59)
  %self1 = load i64, ptr %self, align 8, !dbg !60, !tbaa !12
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %names = load i64, ptr %field, align 8, !dbg !60
  %call2 = call i64 @List.len(i64 %names), !dbg !60
  %len = alloca i64, align 8, !dbg !60
  store i64 %call2, ptr %len, align 8, !dbg !60
    #dbg_declare(ptr %len, !55, !DIExpression(), !61)
  br label %while.cond, !dbg !62

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !62, !tbaa !12
  %lt = icmp slt i64 %i3, %call2, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  %copy4 = load i64, ptr %copy, align 8, !dbg !62, !tbaa !12
  %self5 = load i64, ptr %self, align 8, !dbg !62, !tbaa !12
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !62
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !62
  %names8 = load i64, ptr %field7, align 8, !dbg !62
  %i9 = load i64, ptr %i, align 8, !dbg !62, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %names8, i64 %i9), !dbg !62
  %call10 = call i64 @List.push(i64 %copy4, i64 %tget), !dbg !62
  %i11 = load i64, ptr %i, align 8, !dbg !63, !tbaa !12
  %add = add i64 %i11, 1, !dbg !63
  store i64 %add, ptr %i, align 8, !dbg !63, !tbaa !12
  br label %while.cond, !dbg !63

while.end:                                        ; preds = %while.cond
  %copy12 = load i64, ptr %copy, align 8, !dbg !64, !tbaa !12
  ret i64 %copy12, !dbg !64
}

define i64 @InitTracker.snapshot_states(i64 %0) !dbg !65 {
entry:
  %self = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %self, align 8, !dbg !64
  %copy = alloca i64, align 8, !dbg !70
  %call = call i64 @List.new(), !dbg !70
  store i64 %call, ptr %copy, align 8, !dbg !70, !tbaa !12
    #dbg_declare(ptr %copy, !67, !DIExpression(), !71)
  %i = alloca i64, align 8, !dbg !72
  store i64 0, ptr %i, align 8, !dbg !72, !tbaa !12
    #dbg_declare(ptr %i, !68, !DIExpression(), !73)
  %self1 = load i64, ptr %self, align 8, !dbg !74, !tbaa !12
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !74
  %states = load i64, ptr %field, align 8, !dbg !74
  %call2 = call i64 @List.len(i64 %states), !dbg !74
  %len = alloca i64, align 8, !dbg !74
  store i64 %call2, ptr %len, align 8, !dbg !74
    #dbg_declare(ptr %len, !69, !DIExpression(), !75)
  br label %while.cond, !dbg !76

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !76, !tbaa !12
  %lt = icmp slt i64 %i3, %call2, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond, label %while.body, label %while.end, !dbg !76

while.body:                                       ; preds = %while.cond
  %copy4 = load i64, ptr %copy, align 8, !dbg !76, !tbaa !12
  %self5 = load i64, ptr %self, align 8, !dbg !76, !tbaa !12
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !76
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !76
  %states8 = load i64, ptr %field7, align 8, !dbg !76
  %i9 = load i64, ptr %i, align 8, !dbg !76, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %states8, i64 %i9), !dbg !76
  %call10 = call i64 @List.push(i64 %copy4, i64 %tget), !dbg !76
  %i11 = load i64, ptr %i, align 8, !dbg !77, !tbaa !12
  %add = add i64 %i11, 1, !dbg !77
  store i64 %add, ptr %i, align 8, !dbg !77, !tbaa !12
  br label %while.cond, !dbg !77

while.end:                                        ; preds = %while.cond
  %copy12 = load i64, ptr %copy, align 8, !dbg !78, !tbaa !12
  ret i64 %copy12, !dbg !78
}

define i64 @InitTracker.restore(i64 %0, i64 %1, i64 %2) !dbg !79 {
entry:
  %self = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %self, align 8, !dbg !78
  %saved_names = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %saved_names, align 8, !dbg !78
  %saved_states = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %saved_states, align 8, !dbg !78
  %call = call i64 @List.new(), !dbg !83
  %self1 = load i64, ptr %self, align 8, !dbg !83, !tbaa !12
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !83
  store i64 %call, ptr %field, align 8, !dbg !83
  %call2 = call i64 @List.new(), !dbg !84
  %self3 = load i64, ptr %self, align 8, !dbg !84, !tbaa !12
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !84
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !84
  store i64 %call2, ptr %field5, align 8, !dbg !84
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85, !tbaa !12
    #dbg_declare(ptr %i, !81, !DIExpression(), !86)
  %saved_names6 = load i64, ptr %saved_names, align 8, !dbg !87, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %saved_names6), !dbg !87
  %len = alloca i64, align 8, !dbg !87
  store i64 %tlen, ptr %len, align 8, !dbg !87
    #dbg_declare(ptr %len, !82, !DIExpression(), !88)
  br label %while.cond, !dbg !89

while.cond:                                       ; preds = %while.body, %entry
  %i7 = load i64, ptr %i, align 8, !dbg !89, !tbaa !12
  %lt = icmp slt i64 %i7, %tlen, !dbg !89
  %lt.i64 = zext i1 %lt to i64, !dbg !89
  %cond = trunc i64 %lt.i64 to i1, !dbg !89
  br i1 %cond, label %while.body, label %while.end, !dbg !89

while.body:                                       ; preds = %while.cond
  %self8 = load i64, ptr %self, align 8, !dbg !89, !tbaa !12
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !89
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !89
  %names = load i64, ptr %field10, align 8, !dbg !89
  %saved_names11 = load i64, ptr %saved_names, align 8, !dbg !89, !tbaa !12
  %i12 = load i64, ptr %i, align 8, !dbg !89, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %saved_names11, i64 %i12), !dbg !89
  %call13 = call i64 @List.push(i64 %names, i64 %tget), !dbg !89
  %self14 = load i64, ptr %self, align 8, !dbg !89, !tbaa !12
  %s.ptr15 = inttoptr i64 %self14 to ptr, !dbg !89
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !89
  %states = load i64, ptr %field16, align 8, !dbg !89
  %saved_states17 = load i64, ptr %saved_states, align 8, !dbg !89, !tbaa !12
  %i18 = load i64, ptr %i, align 8, !dbg !89, !tbaa !12
  %tget19 = call i64 @__typed_list_get_8(i64 %saved_states17, i64 %i18), !dbg !89
  %call20 = call i64 @List.push(i64 %states, i64 %tget19), !dbg !89
  %i21 = load i64, ptr %i, align 8, !dbg !90, !tbaa !12
  %add = add i64 %i21, 1, !dbg !90
  store i64 %add, ptr %i, align 8, !dbg !90, !tbaa !12
  br label %while.cond, !dbg !90

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !90
}

declare i64 @__typed_list_len(i64)

define i64 @InitTracker.merge(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !91 {
entry:
  %self = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %self, align 8, !dbg !90
  %then_names = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %then_names, align 8, !dbg !90
  %then_states = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %then_states, align 8, !dbg !90
  %else_names = alloca i64, align 8, !dbg !90
  store i64 %3, ptr %else_names, align 8, !dbg !90
  %else_states = alloca i64, align 8, !dbg !90
  store i64 %4, ptr %else_states, align 8, !dbg !90
  %all_names = alloca i64, align 8, !dbg !101
  %call = call i64 @List.new(), !dbg !101
  store i64 %call, ptr %all_names, align 8, !dbg !101, !tbaa !12
    #dbg_declare(ptr %all_names, !93, !DIExpression(), !102)
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103, !tbaa !12
    #dbg_declare(ptr %i, !94, !DIExpression(), !104)
  %then_names1 = load i64, ptr %then_names, align 8, !dbg !105, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %then_names1), !dbg !105
  %then_len = alloca i64, align 8, !dbg !105
  store i64 %tlen, ptr %then_len, align 8, !dbg !105
    #dbg_declare(ptr %then_len, !95, !DIExpression(), !106)
  br label %while.cond, !dbg !107

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !107, !tbaa !12
  %lt = icmp slt i64 %i2, %tlen, !dbg !107
  %lt.i64 = zext i1 %lt to i64, !dbg !107
  %cond = trunc i64 %lt.i64 to i1, !dbg !107
  br i1 %cond, label %while.body, label %while.end, !dbg !107

while.body:                                       ; preds = %while.cond
  %all_names3 = load i64, ptr %all_names, align 8, !dbg !107, !tbaa !12
  %then_names4 = load i64, ptr %then_names, align 8, !dbg !107, !tbaa !12
  %i5 = load i64, ptr %i, align 8, !dbg !107, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %then_names4, i64 %i5), !dbg !107
  %call6 = call i64 @List.push(i64 %all_names3, i64 %tget), !dbg !107
  %i7 = load i64, ptr %i, align 8, !dbg !108, !tbaa !12
  %add = add i64 %i7, 1, !dbg !108
  store i64 %add, ptr %i, align 8, !dbg !108, !tbaa !12
  br label %while.cond, !dbg !108

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !109, !tbaa !12
  %else_names8 = load i64, ptr %else_names, align 8, !dbg !110, !tbaa !12
  %tlen9 = call i64 @__typed_list_len(i64 %else_names8), !dbg !110
  %else_len = alloca i64, align 8, !dbg !110
  store i64 %tlen9, ptr %else_len, align 8, !dbg !110
    #dbg_declare(ptr %else_len, !96, !DIExpression(), !111)
  br label %while.cond10, !dbg !112

while.cond10:                                     ; preds = %merge, %while.end
  %i13 = load i64, ptr %i, align 8, !dbg !112, !tbaa !12
  %lt14 = icmp slt i64 %i13, %tlen9, !dbg !112
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !112
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !112
  br i1 %cond16, label %while.body11, label %while.end12, !dbg !112

while.body11:                                     ; preds = %while.cond10
  %all_names17 = load i64, ptr %all_names, align 8, !dbg !112, !tbaa !12
  %ref = load ptr, ptr %all_names, align 8, !dbg !112, !tbaa !113
  %else_names18 = load i64, ptr %else_names, align 8, !dbg !112, !tbaa !12
  %i19 = load i64, ptr %i, align 8, !dbg !112, !tbaa !12
  %tget20 = call i64 @__typed_list_get_8(i64 %else_names18, i64 %i19), !dbg !112
  %call21 = call i64 @contains_name(ptr %ref, i64 %tget20), !dbg !112
  %not.cmp = icmp eq i64 %call21, 0, !dbg !112
  %not = zext i1 %not.cmp to i64, !dbg !112
  %cond22 = trunc i64 %not to i1, !dbg !112
  br i1 %cond22, label %then, label %else, !dbg !112

while.end12:                                      ; preds = %while.cond10
  %call30 = call i64 @List.new(), !dbg !115
  %self31 = load i64, ptr %self, align 8, !dbg !115, !tbaa !12
  %s.ptr = inttoptr i64 %self31 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !115
  store i64 %call30, ptr %field, align 8, !dbg !115
  %call32 = call i64 @List.new(), !dbg !116
  %self33 = load i64, ptr %self, align 8, !dbg !116, !tbaa !12
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !116
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !116
  store i64 %call32, ptr %field35, align 8, !dbg !116
  store i64 0, ptr %i, align 8, !dbg !117, !tbaa !12
  %all_names36 = load i64, ptr %all_names, align 8, !dbg !118, !tbaa !12
  %call37 = call i64 @List.len(i64 %all_names36), !dbg !118
  %total = alloca i64, align 8, !dbg !118
  store i64 %call37, ptr %total, align 8, !dbg !118
    #dbg_declare(ptr %total, !97, !DIExpression(), !119)
  br label %while.cond38, !dbg !120

then:                                             ; preds = %while.body11
  %all_names23 = load i64, ptr %all_names, align 8, !dbg !112, !tbaa !12
  %else_names24 = load i64, ptr %else_names, align 8, !dbg !112, !tbaa !12
  %i25 = load i64, ptr %i, align 8, !dbg !112, !tbaa !12
  %tget26 = call i64 @__typed_list_get_8(i64 %else_names24, i64 %i25), !dbg !112
  %call27 = call i64 @List.push(i64 %all_names23, i64 %tget26), !dbg !112
  br label %merge, !dbg !112

else:                                             ; preds = %while.body11
  br label %merge, !dbg !112

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call27, %then ], [ 0, %else ], !dbg !112
  %i28 = load i64, ptr %i, align 8, !dbg !121, !tbaa !12
  %add29 = add i64 %i28, 1, !dbg !121
  store i64 %add29, ptr %i, align 8, !dbg !121, !tbaa !12
  br label %while.cond10, !dbg !121

while.cond38:                                     ; preds = %while.body39, %while.end12
  %i41 = load i64, ptr %i, align 8, !dbg !120, !tbaa !12
  %lt42 = icmp slt i64 %i41, %call37, !dbg !120
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !120
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !120
  br i1 %cond44, label %while.body39, label %while.end40, !dbg !120

while.body39:                                     ; preds = %while.cond38
  %all_names45 = load i64, ptr %all_names, align 8, !dbg !122, !tbaa !12
  %i46 = load i64, ptr %i, align 8, !dbg !122, !tbaa !12
  %idx = call i64 @List.__index(i64 %all_names45, i64 %i46), !dbg !122
  %name = alloca i64, align 8, !dbg !122
  store i64 %idx, ptr %name, align 8, !dbg !122
    #dbg_declare(ptr %name, !98, !DIExpression(), !123)
  %then_names47 = load i64, ptr %then_names, align 8, !dbg !124, !tbaa !12
  %then_states48 = load i64, ptr %then_states, align 8, !dbg !124, !tbaa !12
  %call49 = call i64 @lookup_state(i64 %then_names47, i64 %then_states48, i64 %idx), !dbg !124
  %then_val = alloca i64, align 8, !dbg !124
  store i64 %call49, ptr %then_val, align 8, !dbg !124
    #dbg_declare(ptr %then_val, !99, !DIExpression(), !125)
  %else_names50 = load i64, ptr %else_names, align 8, !dbg !126, !tbaa !12
  %else_states51 = load i64, ptr %else_states, align 8, !dbg !126, !tbaa !12
  %call52 = call i64 @lookup_state(i64 %else_names50, i64 %else_states51, i64 %idx), !dbg !126
  %else_val = alloca i64, align 8, !dbg !126
  store i64 %call52, ptr %else_val, align 8, !dbg !126
    #dbg_declare(ptr %else_val, !100, !DIExpression(), !127)
  %self53 = load i64, ptr %self, align 8, !dbg !126, !tbaa !12
  %s.ptr54 = inttoptr i64 %self53 to ptr, !dbg !126
  %field55 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !126
  %names = load i64, ptr %field55, align 8, !dbg !126
  %call56 = call i64 @List.push(i64 %names, i64 %idx), !dbg !126
  %self57 = load i64, ptr %self, align 8, !dbg !126, !tbaa !12
  %s.ptr58 = inttoptr i64 %self57 to ptr, !dbg !126
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !126
  %states = load i64, ptr %field59, align 8, !dbg !126
  %call60 = call i64 @merge_two_states(i64 %call49, i64 %call52), !dbg !126
  %call61 = call i64 @List.push(i64 %states, i64 %call60), !dbg !126
  %i62 = load i64, ptr %i, align 8, !dbg !128, !tbaa !12
  %add63 = add i64 %i62, 1, !dbg !128
  store i64 %add63, ptr %i, align 8, !dbg !128, !tbaa !12
  br label %while.cond38, !dbg !128

while.end40:                                      ; preds = %while.cond38
  ret i64 0, !dbg !128
}

define internal i64 @contains_name(i64 %0, i64 %1) !dbg !129 {
entry:
  %names = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %names, align 8, !dbg !133
  %name = alloca i64, align 8, !dbg !133
  store i64 %1, ptr %name, align 8, !dbg !133
  %i = alloca i64, align 8, !dbg !138
  store i64 0, ptr %i, align 8, !dbg !138, !tbaa !12
    #dbg_declare(ptr %i, !131, !DIExpression(), !139)
  %names1 = load i64, ptr %names, align 8, !dbg !140, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %names1), !dbg !140
  %len = alloca i64, align 8, !dbg !140
  store i64 %tlen, ptr %len, align 8, !dbg !140
    #dbg_declare(ptr %len, !132, !DIExpression(), !141)
  br label %while.cond, !dbg !142

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !142, !tbaa !12
  %lt = icmp slt i64 %i2, %tlen, !dbg !142
  %lt.i64 = zext i1 %lt to i64, !dbg !142
  %cond = trunc i64 %lt.i64 to i1, !dbg !142
  br i1 %cond, label %while.body, label %while.end, !dbg !142

while.body:                                       ; preds = %while.cond
  %names3 = load i64, ptr %names, align 8, !dbg !142, !tbaa !12
  %i4 = load i64, ptr %i, align 8, !dbg !142, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %names3, i64 %i4), !dbg !142
  %name5 = load i64, ptr %name, align 8, !dbg !142, !tbaa !12
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !142
  %cond6 = trunc i64 %streq to i1, !dbg !142
  br i1 %cond6, label %then, label %else, !dbg !142

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !143

then:                                             ; preds = %while.body
  ret i64 1, !dbg !144

else:                                             ; preds = %while.body
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !145, !tbaa !12
  %add = add i64 %i7, 1, !dbg !145
  store i64 %add, ptr %i, align 8, !dbg !145, !tbaa !12
  br label %while.cond, !dbg !145
}

declare i64 @List.__index(i64, i64)

define internal i64 @lookup_state(i64 %0, i64 %1, i64 %2) !dbg !146 {
entry:
  %names = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %names, align 8, !dbg !143
  %states = alloca i64, align 8, !dbg !143
  store i64 %1, ptr %states, align 8, !dbg !143
  %name = alloca i64, align 8, !dbg !143
  store i64 %2, ptr %name, align 8, !dbg !143
  %i = alloca i64, align 8, !dbg !150
  store i64 0, ptr %i, align 8, !dbg !150, !tbaa !12
    #dbg_declare(ptr %i, !148, !DIExpression(), !151)
  %names1 = load i64, ptr %names, align 8, !dbg !152, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %names1), !dbg !152
  %len = alloca i64, align 8, !dbg !152
  store i64 %tlen, ptr %len, align 8, !dbg !152
    #dbg_declare(ptr %len, !149, !DIExpression(), !153)
  br label %while.cond, !dbg !154

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !154, !tbaa !12
  %lt = icmp slt i64 %i2, %tlen, !dbg !154
  %lt.i64 = zext i1 %lt to i64, !dbg !154
  %cond = trunc i64 %lt.i64 to i1, !dbg !154
  br i1 %cond, label %while.body, label %while.end, !dbg !154

while.body:                                       ; preds = %while.cond
  %names3 = load i64, ptr %names, align 8, !dbg !154, !tbaa !12
  %i4 = load i64, ptr %i, align 8, !dbg !154, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %names3, i64 %i4), !dbg !154
  %name5 = load i64, ptr %name, align 8, !dbg !154, !tbaa !12
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !154
  %cond6 = trunc i64 %streq to i1, !dbg !154
  br i1 %cond6, label %then, label %else, !dbg !154

while.end:                                        ; preds = %while.cond
  ret i64 2, !dbg !155

then:                                             ; preds = %while.body
  %states7 = load i64, ptr %states, align 8, !dbg !156, !tbaa !12
  %i8 = load i64, ptr %i, align 8, !dbg !156, !tbaa !12
  %tget9 = call i64 @__typed_list_get_8(i64 %states7, i64 %i8), !dbg !156
  ret i64 %tget9, !dbg !156

else:                                             ; preds = %while.body
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !157, !tbaa !12
  %add = add i64 %i10, 1, !dbg !157
  store i64 %add, ptr %i, align 8, !dbg !157, !tbaa !12
  br label %while.cond, !dbg !157
}

define internal i64 @merge_two_states(i64 %0, i64 %1) !dbg !158 {
entry:
  %a = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %a, align 8, !dbg !155
  %b = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %b, align 8, !dbg !155
  %a1 = load i64, ptr %a, align 8, !dbg !155, !tbaa !12
  %eq = icmp eq i64 %a1, 2, !dbg !155
  %eq.i64 = zext i1 %eq to i64, !dbg !155
  %cond = trunc i64 %eq.i64 to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !155, !tbaa !12
  %eq3 = icmp eq i64 %b2, 2, !dbg !155
  %eq.i644 = zext i1 %eq3 to i64, !dbg !155
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !155
  br i1 %cond5, label %then6, label %else7, !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %a9 = load i64, ptr %a, align 8, !dbg !159, !tbaa !12
  %eq10 = icmp eq i64 %a9, 1, !dbg !159
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !159
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !159
  br i1 %cond12, label %then13, label %else14, !dbg !159

then6:                                            ; preds = %then
  ret i64 2, !dbg !160

else7:                                            ; preds = %then
  br label %merge8, !dbg !160

merge8:                                           ; preds = %else7
  ret i64 1, !dbg !159

then13:                                           ; preds = %merge
  ret i64 1, !dbg !161

else14:                                           ; preds = %merge
  br label %merge15, !dbg !161

merge15:                                          ; preds = %else14
  %a16 = load i64, ptr %a, align 8, !dbg !161, !tbaa !12
  %eq17 = icmp eq i64 %a16, 0, !dbg !161
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !161
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !161
  br i1 %cond19, label %then20, label %else21, !dbg !161

then20:                                           ; preds = %merge15
  %b23 = load i64, ptr %b, align 8, !dbg !161, !tbaa !12
  %eq24 = icmp eq i64 %b23, 2, !dbg !161
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !161
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !161
  br i1 %cond26, label %then27, label %else28, !dbg !161

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !162

merge22:                                          ; preds = %else21
  %b44 = load i64, ptr %b, align 8, !dbg !162, !tbaa !12
  %eq45 = icmp eq i64 %b44, 2, !dbg !162
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !162
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !162
  br i1 %cond47, label %then48, label %else49, !dbg !162

then27:                                           ; preds = %then20
  ret i64 1, !dbg !163

else28:                                           ; preds = %then20
  br label %merge29, !dbg !163

merge29:                                          ; preds = %else28
  %b30 = load i64, ptr %b, align 8, !dbg !163, !tbaa !12
  %eq31 = icmp eq i64 %b30, 1, !dbg !163
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !163
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !163
  br i1 %cond33, label %then34, label %else35, !dbg !163

then34:                                           ; preds = %merge29
  ret i64 1, !dbg !164

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !164

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !164, !tbaa !12
  %eq38 = icmp eq i64 %b37, 0, !dbg !164
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !164
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !164
  br i1 %cond40, label %then41, label %else42, !dbg !164

then41:                                           ; preds = %merge36
  ret i64 0, !dbg !165

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !165

merge43:                                          ; preds = %else42
  ret i64 0, !dbg !162

then48:                                           ; preds = %merge22
  ret i64 1, !dbg !166

else49:                                           ; preds = %merge22
  br label %merge50, !dbg !166

merge50:                                          ; preds = %else49
  %b51 = load i64, ptr %b, align 8, !dbg !166, !tbaa !12
  %eq52 = icmp eq i64 %b51, 1, !dbg !166
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !166
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !166
  br i1 %cond54, label %then55, label %else56, !dbg !166

then55:                                           ; preds = %merge50
  ret i64 1, !dbg !167

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !167

merge57:                                          ; preds = %else56
  %b58 = load i64, ptr %b, align 8, !dbg !167, !tbaa !12
  %eq59 = icmp eq i64 %b58, 0, !dbg !167
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !167
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !167
  br i1 %cond61, label %then62, label %else63, !dbg !167

then62:                                           ; preds = %merge57
  ret i64 0, !dbg !168

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !168

merge64:                                          ; preds = %else63
  ret i64 3, !dbg !169
}

define i64 @InitTracker.merge_branch(i64 %0, i64 %1, i64 %2) !dbg !134 {
entry:
  %self = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %self, align 8, !dbg !128
  %branch_names = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %branch_names, align 8, !dbg !128
  %branch_states = alloca i64, align 8, !dbg !128
  store i64 %2, ptr %branch_states, align 8, !dbg !128
  %self1 = load i64, ptr %self, align 8, !dbg !170, !tbaa !12
  %call = call i64 @InitTracker.snapshot_names(i64 %self1), !dbg !170
  %cur_names = alloca i64, align 8, !dbg !170
  store i64 %call, ptr %cur_names, align 8, !dbg !170
    #dbg_declare(ptr %cur_names, !136, !DIExpression(), !171)
  %self2 = load i64, ptr %self, align 8, !dbg !133, !tbaa !12
  %call3 = call i64 @InitTracker.snapshot_states(i64 %self2), !dbg !133
  %cur_states = alloca i64, align 8, !dbg !133
  store i64 %call3, ptr %cur_states, align 8, !dbg !133
    #dbg_declare(ptr %cur_states, !137, !DIExpression(), !172)
  %self4 = load i64, ptr %self, align 8, !dbg !133, !tbaa !12
  %branch_names5 = load i64, ptr %branch_names, align 8, !dbg !133, !tbaa !12
  %branch_states6 = load i64, ptr %branch_states, align 8, !dbg !133, !tbaa !12
  %call7 = call i64 @InitTracker.merge(i64 %self4, i64 %call, i64 %call3, i64 %branch_names5, i64 %branch_states6), !dbg !133
  ret i64 %call7, !dbg !133
}

define internal i64 @is_undefined_expr(i64 %0) !dbg !173 {
entry:
  %e = alloca i64, align 8, !dbg !169
  store i64 %0, ptr %e, align 8, !dbg !169
  %e1 = load i64, ptr %e, align 8, !dbg !169, !tbaa !12
  %match.res = alloca i64, align 8, !dbg !169
  store i64 0, ptr %match.res, align 8, !dbg !169
  %tag = and i64 %e1, 255, !dbg !169
  %match.cmp = icmp eq i64 %tag, 0, !dbg !169
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !169

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !174
  ret i64 %match.val, !dbg !174

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !169
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !175
  %name = load i64, ptr %field, align 8, !dbg !175
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !175
  ret i64 %streq, !dbg !175

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !175

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !174
}

define i64 @Checker.check_init(i64 %0, i64 %1) !dbg !176 {
entry:
  %self = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %self, align 8, !dbg !174
  %block = alloca i64, align 8, !dbg !174
  store i64 %1, ptr %block, align 8, !dbg !174
  %tracker = alloca i64, align 8, !dbg !179
  %call = call i64 @InitTracker.new(), !dbg !179
  store i64 %call, ptr %tracker, align 8, !dbg !179, !tbaa !12
    #dbg_declare(ptr %tracker, !178, !DIExpression(), !180)
  %self1 = load i64, ptr %self, align 8, !dbg !179, !tbaa !12
  %tracker2 = load i64, ptr %tracker, align 8, !dbg !179, !tbaa !12
  %ref = load ptr, ptr %tracker, align 8, !dbg !179, !tbaa !113
  %block3 = load i64, ptr %block, align 8, !dbg !179, !tbaa !12
  %call4 = call i64 @Checker.check_init_block(i64 %self1, ptr %ref, i64 %block3), !dbg !179
  ret i64 %call4, !dbg !179
}

define i64 @Checker.check_init_block(i64 %0, i64 %1, i64 %2) !dbg !181 {
entry:
  %self = alloca i64, align 8, !dbg !179
  store i64 %0, ptr %self, align 8, !dbg !179
  %tracker = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %tracker, align 8, !dbg !179
  %block = alloca i64, align 8, !dbg !179
  store i64 %2, ptr %block, align 8, !dbg !179
  %block1 = load i64, ptr %block, align 8, !dbg !184, !tbaa !12
  %s.ptr = inttoptr i64 %block1 to ptr, !dbg !184
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !184
  %stmts = load i64, ptr %field, align 8, !dbg !184
  %call = call i64 @List.len(i64 %stmts), !dbg !184
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184
  br label %for.cond, !dbg !184

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !184
  %cmp = icmp slt i64 %i2, %call, !dbg !184
  br i1 %cmp, label %for.body, label %for.end, !dbg !184

for.body:                                         ; preds = %for.cond
  %block3 = load i64, ptr %block, align 8, !dbg !185, !tbaa !12
  %s.ptr4 = inttoptr i64 %block3 to ptr, !dbg !185
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !185
  %stmts6 = load i64, ptr %field5, align 8, !dbg !185
  %i7 = load i64, ptr %i, align 8, !dbg !185, !tbaa !12
  %idx = call i64 @List.__index(i64 %stmts6, i64 %i7), !dbg !185
  %s = alloca i64, align 8, !dbg !185
  store i64 %idx, ptr %s, align 8, !dbg !185
    #dbg_declare(ptr %s, !183, !DIExpression(), !186)
  %self8 = load i64, ptr %self, align 8, !dbg !185, !tbaa !12
  %tracker9 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %call10 = call i64 @Checker.check_init_stmt(i64 %self8, i64 %tracker9, i64 %idx), !dbg !185
  br label %for.inc, !dbg !185

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !185
  %i.next = add i64 %i.cur, 1, !dbg !185
  store i64 %i.next, ptr %i, align 8, !dbg !185
  br label %for.cond, !dbg !185

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !185
}

define i64 @Checker.check_init_stmt(i64 %0, i64 %1, i64 %2) !dbg !187 {
entry:
  %self = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %self, align 8, !dbg !185
  %tracker = alloca i64, align 8, !dbg !185
  store i64 %1, ptr %tracker, align 8, !dbg !185
  %s = alloca i64, align 8, !dbg !185
  store i64 %2, ptr %s, align 8, !dbg !185
  %s1 = load i64, ptr %s, align 8, !dbg !185, !tbaa !12
  %match.res = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res, align 8, !dbg !185
  %tag = and i64 %s1, 255, !dbg !185
  %match.cmp = icmp eq i64 %tag, 3, !dbg !185
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !185

match.end:                                        ; preds = %match.arm204, %match.next202, %match.arm200, %match.arm190, %match.arm180, %match.end156, %match.arm98, %match.end85, %match.end58, %match.arm29, %match.end4
  %match.val207 = load i64, ptr %match.res, align 8, !dbg !194
  ret i64 %match.val207, !dbg !194

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !185
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !185
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !185
  %value = load i64, ptr %field, align 8, !dbg !185
  %match.res2 = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res2, align 8, !dbg !185
  %tag3 = and i64 %value, 255, !dbg !185
  %tag.val = call i64 @Option.Some(), !dbg !185
  %match.cmp6 = icmp eq i64 %tag3, %tag.val, !dbg !185
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !185

match.next:                                       ; preds = %entry
  %match.cmp30 = icmp eq i64 %tag, 4, !dbg !185
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !185

match.end4:                                       ; preds = %match.arm21, %match.next7, %merge
  %match.val = load i64, ptr %match.res2, align 8, !dbg !185
  store i64 %match.val, ptr %match.res, align 8, !dbg !185
  br label %match.end, !dbg !185

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %value, 8, !dbg !185
  %call = call i64 @is_undefined_expr(i64 %payload8), !dbg !185
  %cond = trunc i64 %call to i1, !dbg !185
  br i1 %cond, label %then, label %else, !dbg !185

match.next7:                                      ; preds = %match.arm
  %tag.val22 = call i64 @Option.None(), !dbg !185
  %match.cmp23 = icmp eq i64 %tag3, %tag.val22, !dbg !185
  br i1 %match.cmp23, label %match.arm21, label %match.end4, !dbg !185

then:                                             ; preds = %match.arm5
  %tracker9 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !185
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !185
  %name = load i64, ptr %field11, align 8, !dbg !185
  %call12 = call i64 @InitTracker.set_state(i64 %tracker9, i64 %name, i64 3), !dbg !185
  br label %merge, !dbg !185

else:                                             ; preds = %match.arm5
  %self13 = load i64, ptr %self, align 8, !dbg !185, !tbaa !12
  %tracker14 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %call15 = call i64 @Checker.check_init_expr(i64 %self13, i64 %tracker14, i64 %payload8), !dbg !185
  %tracker16 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr17 = inttoptr i64 %payload to ptr, !dbg !185
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !185
  %name19 = load i64, ptr %field18, align 8, !dbg !185
  %call20 = call i64 @InitTracker.set_state(i64 %tracker16, i64 %name19, i64 2), !dbg !185
  br label %merge, !dbg !185

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ %call20, %else ], !dbg !185
  store i64 %ifval, ptr %match.res2, align 8, !dbg !185
  br label %match.end4, !dbg !185

match.arm21:                                      ; preds = %match.next7
  %tracker24 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr25 = inttoptr i64 %payload to ptr, !dbg !185
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !185
  %name27 = load i64, ptr %field26, align 8, !dbg !185
  %call28 = call i64 @InitTracker.set_state(i64 %tracker24, i64 %name27, i64 0), !dbg !185
  store i64 %call28, ptr %match.res2, align 8, !dbg !185
  br label %match.end4, !dbg !185

match.arm29:                                      ; preds = %match.next
  %payload32 = ashr i64 %s1, 8, !dbg !185
  %self33 = load i64, ptr %self, align 8, !dbg !185, !tbaa !12
  %tracker34 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr35 = inttoptr i64 %payload32 to ptr, !dbg !185
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !185
  %value37 = load i64, ptr %field36, align 8, !dbg !185
  %call38 = call i64 @Checker.check_init_expr(i64 %self33, i64 %tracker34, i64 %value37), !dbg !185
  %tracker39 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr40 = inttoptr i64 %payload32 to ptr, !dbg !185
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !185
  %name42 = load i64, ptr %field41, align 8, !dbg !185
  %call43 = call i64 @InitTracker.set_state(i64 %tracker39, i64 %name42, i64 2), !dbg !185
  store i64 %call43, ptr %match.res, align 8, !dbg !185
  br label %match.end, !dbg !185

match.next31:                                     ; preds = %match.next
  %match.cmp45 = icmp eq i64 %tag, 2, !dbg !185
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !185

match.arm44:                                      ; preds = %match.next31
  %payload47 = ashr i64 %s1, 8, !dbg !185
  %self48 = load i64, ptr %self, align 8, !dbg !185, !tbaa !12
  %tracker49 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr50 = inttoptr i64 %payload47 to ptr, !dbg !185
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !185
  %value52 = load i64, ptr %field51, align 8, !dbg !185
  %call53 = call i64 @Checker.check_init_expr(i64 %self48, i64 %tracker49, i64 %value52), !dbg !185
  %s.ptr54 = inttoptr i64 %payload47 to ptr, !dbg !185
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !185
  %target = load i64, ptr %field55, align 8, !dbg !185
  %match.res56 = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res56, align 8, !dbg !185
  %tag57 = and i64 %target, 255, !dbg !185
  %match.cmp60 = icmp eq i64 %tag57, 0, !dbg !185
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !185

match.next46:                                     ; preds = %match.next31
  %match.cmp77 = icmp eq i64 %tag, 1, !dbg !185
  br i1 %match.cmp77, label %match.arm76, label %match.next78, !dbg !185

match.end58:                                      ; preds = %match.arm68, %match.arm59
  %match.val75 = load i64, ptr %match.res56, align 8, !dbg !185
  store i64 %match.val75, ptr %match.res, align 8, !dbg !185
  br label %match.end, !dbg !185

match.arm59:                                      ; preds = %match.arm44
  %payload62 = ashr i64 %target, 8, !dbg !185
  %tracker63 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr64 = inttoptr i64 %payload62 to ptr, !dbg !185
  %field65 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr64, i32 0, i32 0, !dbg !185
  %name66 = load i64, ptr %field65, align 8, !dbg !185
  %call67 = call i64 @InitTracker.set_state(i64 %tracker63, i64 %name66, i64 2), !dbg !185
  store i64 %call67, ptr %match.res56, align 8, !dbg !185
  br label %match.end58, !dbg !185

match.next61:                                     ; preds = %match.arm44
  br label %match.arm68, !dbg !185

match.arm68:                                      ; preds = %match.next61
  %self69 = load i64, ptr %self, align 8, !dbg !185, !tbaa !12
  %tracker70 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr71 = inttoptr i64 %payload47 to ptr, !dbg !185
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 0, !dbg !185
  %target73 = load i64, ptr %field72, align 8, !dbg !185
  %call74 = call i64 @Checker.check_init_expr(i64 %self69, i64 %tracker70, i64 %target73), !dbg !185
  store i64 %call74, ptr %match.res56, align 8, !dbg !185
  br label %match.end58, !dbg !185

match.arm76:                                      ; preds = %match.next46
  %payload79 = ashr i64 %s1, 8, !dbg !185
  %s.ptr80 = inttoptr i64 %payload79 to ptr, !dbg !185
  %field81 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr80, i32 0, i32 1, !dbg !185
  %value82 = load i64, ptr %field81, align 8, !dbg !185
  %match.res83 = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res83, align 8, !dbg !185
  %tag84 = and i64 %value82, 255, !dbg !185
  %tag.val87 = call i64 @Option.Some(), !dbg !185
  %match.cmp88 = icmp eq i64 %tag84, %tag.val87, !dbg !185
  br i1 %match.cmp88, label %match.arm86, label %match.next89, !dbg !185

match.next78:                                     ; preds = %match.next46
  %match.cmp99 = icmp eq i64 %tag, 0, !dbg !185
  br i1 %match.cmp99, label %match.arm98, label %match.next100, !dbg !185

match.end85:                                      ; preds = %match.arm94, %match.next89, %match.arm86
  %match.val97 = load i64, ptr %match.res83, align 8, !dbg !185
  store i64 %match.val97, ptr %match.res, align 8, !dbg !185
  br label %match.end, !dbg !185

match.arm86:                                      ; preds = %match.arm76
  %payload90 = ashr i64 %value82, 8, !dbg !185
  %self91 = load i64, ptr %self, align 8, !dbg !185, !tbaa !12
  %tracker92 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %call93 = call i64 @Checker.check_init_expr(i64 %self91, i64 %tracker92, i64 %payload90), !dbg !185
  store i64 %call93, ptr %match.res83, align 8, !dbg !185
  br label %match.end85, !dbg !185

match.next89:                                     ; preds = %match.arm76
  %tag.val95 = call i64 @Option.None(), !dbg !185
  %match.cmp96 = icmp eq i64 %tag84, %tag.val95, !dbg !185
  br i1 %match.cmp96, label %match.arm94, label %match.end85, !dbg !185

match.arm94:                                      ; preds = %match.next89
  br label %match.end85, !dbg !185

match.arm98:                                      ; preds = %match.next78
  %payload101 = ashr i64 %s1, 8, !dbg !185
  %self102 = load i64, ptr %self, align 8, !dbg !185, !tbaa !12
  %tracker103 = load i64, ptr %tracker, align 8, !dbg !185, !tbaa !12
  %s.ptr104 = inttoptr i64 %payload101 to ptr, !dbg !185
  %field105 = getelementptr inbounds nuw { i64 }, ptr %s.ptr104, i32 0, i32 0, !dbg !185
  %expr = load i64, ptr %field105, align 8, !dbg !185
  %call106 = call i64 @Checker.check_init_expr(i64 %self102, i64 %tracker103, i64 %expr), !dbg !185
  store i64 %call106, ptr %match.res, align 8, !dbg !185
  br label %match.end, !dbg !185

match.next100:                                    ; preds = %match.next78
  %match.cmp108 = icmp eq i64 %tag, 5, !dbg !185
  br i1 %match.cmp108, label %match.arm107, label %match.next109, !dbg !185

match.arm107:                                     ; preds = %match.next100
  %payload110 = ashr i64 %s1, 8, !dbg !185
  %s.ptr111 = inttoptr i64 %payload110 to ptr, !dbg !185
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 1, !dbg !185
  %iter = load i64, ptr %field112, align 8, !dbg !185
  %match.res113 = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res113, align 8, !dbg !185
  %tag114 = and i64 %iter, 255, !dbg !185
  %tag.val117 = call i64 @Option.Some(), !dbg !185
  %match.cmp118 = icmp eq i64 %tag114, %tag.val117, !dbg !185
  br i1 %match.cmp118, label %match.arm116, label %match.next119, !dbg !185

match.next109:                                    ; preds = %match.next100
  %match.cmp181 = icmp eq i64 %tag, 8, !dbg !194
  br i1 %match.cmp181, label %match.arm180, label %match.next182, !dbg !194

match.end115:                                     ; preds = %match.arm125, %match.next119, %match.arm116
  %match.val128 = load i64, ptr %match.res113, align 8, !dbg !195
  %s.ptr129 = inttoptr i64 %payload110 to ptr, !dbg !195
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 2, !dbg !195
  %range = load i64, ptr %field130, align 8, !dbg !195
  %match.res131 = alloca i64, align 8, !dbg !195
  store i64 0, ptr %match.res131, align 8, !dbg !195
  %tag132 = and i64 %range, 255, !dbg !195
  %tag.val135 = call i64 @Option.Some(), !dbg !195
  %match.cmp136 = icmp eq i64 %tag132, %tag.val135, !dbg !195
  br i1 %match.cmp136, label %match.arm134, label %match.next137, !dbg !195

match.arm116:                                     ; preds = %match.arm107
  %payload120 = ashr i64 %iter, 8, !dbg !185
  %call121 = call i64 @ForIter.__field_get_expr(i64 %payload120), !dbg !195
  %iter_expr = alloca i64, align 8, !dbg !195
  store i64 %call121, ptr %iter_expr, align 8, !dbg !195
    #dbg_declare(ptr %iter_expr, !189, !DIExpression(), !196)
  %self122 = load i64, ptr %self, align 8, !dbg !195, !tbaa !12
  %tracker123 = load i64, ptr %tracker, align 8, !dbg !195, !tbaa !12
  %call124 = call i64 @Checker.check_init_expr(i64 %self122, i64 %tracker123, i64 %call121), !dbg !195
  store i64 %call124, ptr %match.res113, align 8, !dbg !195
  br label %match.end115, !dbg !195

match.next119:                                    ; preds = %match.arm107
  %tag.val126 = call i64 @Option.None(), !dbg !195
  %match.cmp127 = icmp eq i64 %tag114, %tag.val126, !dbg !195
  br i1 %match.cmp127, label %match.arm125, label %match.end115, !dbg !195

match.arm125:                                     ; preds = %match.next119
  br label %match.end115, !dbg !195

match.end133:                                     ; preds = %match.arm147, %match.next137, %match.arm134
  %match.val150 = load i64, ptr %match.res131, align 8, !dbg !197
  %s.ptr151 = inttoptr i64 %payload110 to ptr, !dbg !197
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 3, !dbg !197
  %cond153 = load i64, ptr %field152, align 8, !dbg !197
  %match.res154 = alloca i64, align 8, !dbg !197
  store i64 0, ptr %match.res154, align 8, !dbg !197
  %tag155 = and i64 %cond153, 255, !dbg !197
  %tag.val158 = call i64 @Option.Some(), !dbg !197
  %match.cmp159 = icmp eq i64 %tag155, %tag.val158, !dbg !197
  br i1 %match.cmp159, label %match.arm157, label %match.next160, !dbg !197

match.arm134:                                     ; preds = %match.end115
  %payload138 = ashr i64 %range, 8, !dbg !195
  %call139 = call i64 @ForRange.__field_get_start(i64 %payload138), !dbg !198
  %r_start = alloca i64, align 8, !dbg !198
  store i64 %call139, ptr %r_start, align 8, !dbg !198
    #dbg_declare(ptr %r_start, !190, !DIExpression(), !199)
  %call140 = call i64 @ForRange.__field_get_end(i64 %payload138), !dbg !197
  %r_end = alloca i64, align 8, !dbg !197
  store i64 %call140, ptr %r_end, align 8, !dbg !197
    #dbg_declare(ptr %r_end, !191, !DIExpression(), !200)
  %self141 = load i64, ptr %self, align 8, !dbg !197, !tbaa !12
  %tracker142 = load i64, ptr %tracker, align 8, !dbg !197, !tbaa !12
  %call143 = call i64 @Checker.check_init_expr(i64 %self141, i64 %tracker142, i64 %call139), !dbg !197
  %self144 = load i64, ptr %self, align 8, !dbg !197, !tbaa !12
  %tracker145 = load i64, ptr %tracker, align 8, !dbg !197, !tbaa !12
  %call146 = call i64 @Checker.check_init_expr(i64 %self144, i64 %tracker145, i64 %call140), !dbg !197
  store i64 %call146, ptr %match.res131, align 8, !dbg !197
  br label %match.end133, !dbg !197

match.next137:                                    ; preds = %match.end115
  %tag.val148 = call i64 @Option.None(), !dbg !197
  %match.cmp149 = icmp eq i64 %tag132, %tag.val148, !dbg !197
  br i1 %match.cmp149, label %match.arm147, label %match.end133, !dbg !197

match.arm147:                                     ; preds = %match.next137
  br label %match.end133, !dbg !197

match.end156:                                     ; preds = %match.arm165, %match.next160, %match.arm157
  %match.val168 = load i64, ptr %match.res154, align 8, !dbg !197
  %tracker169 = load i64, ptr %tracker, align 8, !dbg !201, !tbaa !12
  %call170 = call i64 @InitTracker.snapshot_names(i64 %tracker169), !dbg !201
  %saved_names = alloca i64, align 8, !dbg !201
  store i64 %call170, ptr %saved_names, align 8, !dbg !201
    #dbg_declare(ptr %saved_names, !192, !DIExpression(), !202)
  %tracker171 = load i64, ptr %tracker, align 8, !dbg !194, !tbaa !12
  %call172 = call i64 @InitTracker.snapshot_states(i64 %tracker171), !dbg !194
  %saved_states = alloca i64, align 8, !dbg !194
  store i64 %call172, ptr %saved_states, align 8, !dbg !194
    #dbg_declare(ptr %saved_states, !193, !DIExpression(), !203)
  %self173 = load i64, ptr %self, align 8, !dbg !194, !tbaa !12
  %tracker174 = load i64, ptr %tracker, align 8, !dbg !194, !tbaa !12
  %s.ptr175 = inttoptr i64 %payload110 to ptr, !dbg !194
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 4, !dbg !194
  %body = load i64, ptr %field176, align 8, !dbg !194
  %call177 = call i64 @Checker.check_init_block(i64 %self173, i64 %tracker174, i64 %body), !dbg !194
  %tracker178 = load i64, ptr %tracker, align 8, !dbg !194, !tbaa !12
  %call179 = call i64 @InitTracker.restore(i64 %tracker178, i64 %call170, i64 %call172), !dbg !194
  store i64 %call179, ptr %match.res, align 8, !dbg !194
  br label %match.end, !dbg !194

match.arm157:                                     ; preds = %match.end133
  %payload161 = ashr i64 %cond153, 8, !dbg !197
  %self162 = load i64, ptr %self, align 8, !dbg !197, !tbaa !12
  %tracker163 = load i64, ptr %tracker, align 8, !dbg !197, !tbaa !12
  %call164 = call i64 @Checker.check_init_expr(i64 %self162, i64 %tracker163, i64 %payload161), !dbg !197
  store i64 %call164, ptr %match.res154, align 8, !dbg !197
  br label %match.end156, !dbg !197

match.next160:                                    ; preds = %match.end133
  %tag.val166 = call i64 @Option.None(), !dbg !197
  %match.cmp167 = icmp eq i64 %tag155, %tag.val166, !dbg !197
  br i1 %match.cmp167, label %match.arm165, label %match.end156, !dbg !197

match.arm165:                                     ; preds = %match.next160
  br label %match.end156, !dbg !197

match.arm180:                                     ; preds = %match.next109
  %payload183 = ashr i64 %s1, 8, !dbg !194
  %self184 = load i64, ptr %self, align 8, !dbg !194, !tbaa !12
  %tracker185 = load i64, ptr %tracker, align 8, !dbg !194, !tbaa !12
  %s.ptr186 = inttoptr i64 %payload183 to ptr, !dbg !194
  %field187 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr186, i32 0, i32 1, !dbg !194
  %call188 = load i64, ptr %field187, align 8, !dbg !194
  %call189 = call i64 @Checker.check_init_expr(i64 %self184, i64 %tracker185, i64 %call188), !dbg !194
  store i64 %call189, ptr %match.res, align 8, !dbg !194
  br label %match.end, !dbg !194

match.next182:                                    ; preds = %match.next109
  %match.cmp191 = icmp eq i64 %tag, 9, !dbg !194
  br i1 %match.cmp191, label %match.arm190, label %match.next192, !dbg !194

match.arm190:                                     ; preds = %match.next182
  %payload193 = ashr i64 %s1, 8, !dbg !194
  %self194 = load i64, ptr %self, align 8, !dbg !194, !tbaa !12
  %tracker195 = load i64, ptr %tracker, align 8, !dbg !194, !tbaa !12
  %s.ptr196 = inttoptr i64 %payload193 to ptr, !dbg !194
  %field197 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr196, i32 0, i32 1, !dbg !194
  %call198 = load i64, ptr %field197, align 8, !dbg !194
  %call199 = call i64 @Checker.check_init_expr(i64 %self194, i64 %tracker195, i64 %call198), !dbg !194
  store i64 %call199, ptr %match.res, align 8, !dbg !194
  br label %match.end, !dbg !194

match.next192:                                    ; preds = %match.next182
  %match.cmp201 = icmp eq i64 %tag, 6, !dbg !194
  br i1 %match.cmp201, label %match.arm200, label %match.next202, !dbg !194

match.arm200:                                     ; preds = %match.next192
  %payload203 = ashr i64 %s1, 8, !dbg !194
  br label %match.end, !dbg !194

match.next202:                                    ; preds = %match.next192
  %match.cmp205 = icmp eq i64 %tag, 7, !dbg !194
  br i1 %match.cmp205, label %match.arm204, label %match.end, !dbg !194

match.arm204:                                     ; preds = %match.next202
  %payload206 = ashr i64 %s1, 8, !dbg !194
  br label %match.end, !dbg !194
}

declare i64 @Option.Some()

define i64 @Checker.check_init_expr(i64 %0, i64 %1, i64 %2) !dbg !204 {
entry:
  %self = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %self, align 8, !dbg !194
  %tracker = alloca i64, align 8, !dbg !194
  store i64 %1, ptr %tracker, align 8, !dbg !194
  %e = alloca i64, align 8, !dbg !194
  store i64 %2, ptr %e, align 8, !dbg !194
  %e1 = load i64, ptr %e, align 8, !dbg !194, !tbaa !12
  %match.res = alloca i64, align 8, !dbg !194
  store i64 0, ptr %match.res, align 8, !dbg !194
  %tag = and i64 %e1, 255, !dbg !194
  %match.cmp = icmp eq i64 %tag, 0, !dbg !194
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !194

match.end:                                        ; preds = %match.arm532, %match.next514, %match.arm512, %match.arm502, %match.arm492, %for.end478, %match.end454, %match.arm411, %match.arm401, %match.arm387, %match.arm379, %match.arm372, %merge344, %match.end220, %match.end180, %match.arm136, %match.arm126, %for.end, %match.arm95, %match.arm81, %match.arm77, %while.end, %match.arm60, %match.arm56, %match.arm52, %merge40
  %match.val539 = load i64, ptr %match.res, align 8, !dbg !233
  ret i64 %match.val539, !dbg !233

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !194
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !194
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !194
  %name = load i64, ptr %field, align 8, !dbg !194
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !194
  %cond = trunc i64 %streq to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

match.next:                                       ; preds = %entry
  %match.cmp53 = icmp eq i64 %tag, 1, !dbg !234
  br i1 %match.cmp53, label %match.arm52, label %match.next54, !dbg !234

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !235

else:                                             ; preds = %match.arm
  br label %merge, !dbg !235

merge:                                            ; preds = %else
  %tracker2 = load i64, ptr %tracker, align 8, !dbg !234, !tbaa !12
  %s.ptr3 = inttoptr i64 %payload to ptr, !dbg !234
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !234
  %name5 = load i64, ptr %field4, align 8, !dbg !234
  %call = call i64 @InitTracker.get_state(i64 %tracker2, i64 %name5), !dbg !234
  %state = alloca i64, align 8, !dbg !234
  store i64 %call, ptr %state, align 8, !dbg !234
    #dbg_declare(ptr %state, !206, !DIExpression(), !236)
  %eq = icmp eq i64 %call, 0, !dbg !234
  %eq.i64 = zext i1 %eq to i64, !dbg !234
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !234
  br i1 %cond6, label %then7, label %else8, !dbg !234

then7:                                            ; preds = %merge
  %self10 = load i64, ptr %self, align 8, !dbg !234, !tbaa !12
  %s.ptr11 = inttoptr i64 %payload to ptr, !dbg !234
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !234
  %pos = load i64, ptr %field12, align 8, !dbg !234
  %s.ptr13 = inttoptr i64 %payload to ptr, !dbg !234
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !234
  %name15 = load i64, ptr %field14, align 8, !dbg !234
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %name15), !dbg !234
  %concat16 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !234
  %call17 = call i64 @Checker.error(i64 %self10, i64 %pos, i64 %concat16), !dbg !234
  br label %merge9, !dbg !234

else8:                                            ; preds = %merge
  br label %merge9, !dbg !234

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %call17, %then7 ], [ 0, %else8 ], !dbg !234
  %eq18 = icmp eq i64 %call, 1, !dbg !234
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !234
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !234
  br i1 %cond20, label %then21, label %else22, !dbg !234

then21:                                           ; preds = %merge9
  %self24 = load i64, ptr %self, align 8, !dbg !234, !tbaa !12
  %s.ptr25 = inttoptr i64 %payload to ptr, !dbg !234
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !234
  %pos27 = load i64, ptr %field26, align 8, !dbg !234
  %s.ptr28 = inttoptr i64 %payload to ptr, !dbg !234
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !234
  %name30 = load i64, ptr %field29, align 8, !dbg !234
  %concat31 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %name30), !dbg !234
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !234
  %call33 = call i64 @Checker.error(i64 %self24, i64 %pos27, i64 %concat32), !dbg !234
  br label %merge23, !dbg !234

else22:                                           ; preds = %merge9
  br label %merge23, !dbg !234

merge23:                                          ; preds = %else22, %then21
  %ifval34 = phi i64 [ %call33, %then21 ], [ 0, %else22 ], !dbg !234
  %eq35 = icmp eq i64 %call, 3, !dbg !234
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !234
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !234
  br i1 %cond37, label %then38, label %else39, !dbg !234

then38:                                           ; preds = %merge23
  %self41 = load i64, ptr %self, align 8, !dbg !234, !tbaa !12
  %s.ptr42 = inttoptr i64 %payload to ptr, !dbg !234
  %field43 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !234
  %pos44 = load i64, ptr %field43, align 8, !dbg !234
  %s.ptr45 = inttoptr i64 %payload to ptr, !dbg !234
  %field46 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !234
  %name47 = load i64, ptr %field46, align 8, !dbg !234
  %concat48 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %name47), !dbg !234
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !234
  %call50 = call i64 @Checker.error(i64 %self41, i64 %pos44, i64 %concat49), !dbg !234
  br label %merge40, !dbg !234

else39:                                           ; preds = %merge23
  br label %merge40, !dbg !234

merge40:                                          ; preds = %else39, %then38
  %ifval51 = phi i64 [ %call50, %then38 ], [ 0, %else39 ], !dbg !234
  store i64 %ifval51, ptr %match.res, align 8, !dbg !234
  br label %match.end, !dbg !234

match.arm52:                                      ; preds = %match.next
  %payload55 = ashr i64 %e1, 8, !dbg !234
  br label %match.end, !dbg !234

match.next54:                                     ; preds = %match.next
  %match.cmp57 = icmp eq i64 %tag, 2, !dbg !234
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !234

match.arm56:                                      ; preds = %match.next54
  %payload59 = ashr i64 %e1, 8, !dbg !234
  br label %match.end, !dbg !234

match.next58:                                     ; preds = %match.next54
  %match.cmp61 = icmp eq i64 %tag, 3, !dbg !234
  br i1 %match.cmp61, label %match.arm60, label %match.next62, !dbg !234

match.arm60:                                      ; preds = %match.next58
  %payload63 = ashr i64 %e1, 8, !dbg !234
  br label %match.end, !dbg !234

match.next62:                                     ; preds = %match.next58
  %match.cmp65 = icmp eq i64 %tag, 24, !dbg !234
  br i1 %match.cmp65, label %match.arm64, label %match.next66, !dbg !234

match.arm64:                                      ; preds = %match.next62
  %payload67 = ashr i64 %e1, 8, !dbg !234
  %call68 = call i64 @InterpStrExpr.__field_get_exprs(i64 %payload67), !dbg !237
  %exprs = alloca i64, align 8, !dbg !237
  store i64 %call68, ptr %exprs, align 8, !dbg !237
    #dbg_declare(ptr %exprs, !207, !DIExpression(), !238)
  %call69 = call i64 @List.len(i64 %call68), !dbg !239
  %n = alloca i64, align 8, !dbg !239
  store i64 %call69, ptr %n, align 8, !dbg !239
    #dbg_declare(ptr %n, !208, !DIExpression(), !240)
  %i = alloca i64, align 8, !dbg !241
  store i64 0, ptr %i, align 8, !dbg !241, !tbaa !12
    #dbg_declare(ptr %i, !209, !DIExpression(), !242)
  br label %while.cond, !dbg !243

match.next66:                                     ; preds = %match.next62
  %match.cmp78 = icmp eq i64 %tag, 4, !dbg !244
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !244

while.cond:                                       ; preds = %while.body, %match.arm64
  %i70 = load i64, ptr %i, align 8, !dbg !243, !tbaa !12
  %lt = icmp slt i64 %i70, %call69, !dbg !243
  %lt.i64 = zext i1 %lt to i64, !dbg !243
  %cond71 = trunc i64 %lt.i64 to i1, !dbg !243
  br i1 %cond71, label %while.body, label %while.end, !dbg !243

while.body:                                       ; preds = %while.cond
  %i72 = load i64, ptr %i, align 8, !dbg !245, !tbaa !12
  %idx = call i64 @List.__index(i64 %call68, i64 %i72), !dbg !245
  %e2 = alloca i64, align 8, !dbg !245
  store i64 %idx, ptr %e2, align 8, !dbg !245
    #dbg_declare(ptr %e2, !210, !DIExpression(), !246)
  %self73 = load i64, ptr %self, align 8, !dbg !245, !tbaa !12
  %tracker74 = load i64, ptr %tracker, align 8, !dbg !245, !tbaa !12
  %call75 = call i64 @Checker.check_init_expr(i64 %self73, i64 %tracker74, i64 %idx), !dbg !245
  %i76 = load i64, ptr %i, align 8, !dbg !244, !tbaa !12
  %add = add i64 %i76, 1, !dbg !244
  store i64 %add, ptr %i, align 8, !dbg !244, !tbaa !12
  br label %while.cond, !dbg !244

while.end:                                        ; preds = %while.cond
  br label %match.end, !dbg !244

match.arm77:                                      ; preds = %match.next66
  %payload80 = ashr i64 %e1, 8, !dbg !244
  br label %match.end, !dbg !244

match.next79:                                     ; preds = %match.next66
  %match.cmp82 = icmp eq i64 %tag, 5, !dbg !244
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !244

match.arm81:                                      ; preds = %match.next79
  %payload84 = ashr i64 %e1, 8, !dbg !244
  %self85 = load i64, ptr %self, align 8, !dbg !244, !tbaa !12
  %tracker86 = load i64, ptr %tracker, align 8, !dbg !244, !tbaa !12
  %s.ptr87 = inttoptr i64 %payload84 to ptr, !dbg !244
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 0, !dbg !244
  %left = load i64, ptr %field88, align 8, !dbg !244
  %call89 = call i64 @Checker.check_init_expr(i64 %self85, i64 %tracker86, i64 %left), !dbg !244
  %self90 = load i64, ptr %self, align 8, !dbg !244, !tbaa !12
  %tracker91 = load i64, ptr %tracker, align 8, !dbg !244, !tbaa !12
  %s.ptr92 = inttoptr i64 %payload84 to ptr, !dbg !244
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 3, !dbg !244
  %right = load i64, ptr %field93, align 8, !dbg !244
  %call94 = call i64 @Checker.check_init_expr(i64 %self90, i64 %tracker91, i64 %right), !dbg !244
  store i64 %call94, ptr %match.res, align 8, !dbg !244
  br label %match.end, !dbg !244

match.next83:                                     ; preds = %match.next79
  %match.cmp96 = icmp eq i64 %tag, 6, !dbg !244
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !244

match.arm95:                                      ; preds = %match.next83
  %payload98 = ashr i64 %e1, 8, !dbg !244
  %self99 = load i64, ptr %self, align 8, !dbg !244, !tbaa !12
  %tracker100 = load i64, ptr %tracker, align 8, !dbg !244, !tbaa !12
  %s.ptr101 = inttoptr i64 %payload98 to ptr, !dbg !244
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 2, !dbg !244
  %x = load i64, ptr %field102, align 8, !dbg !244
  %call103 = call i64 @Checker.check_init_expr(i64 %self99, i64 %tracker100, i64 %x), !dbg !244
  store i64 %call103, ptr %match.res, align 8, !dbg !244
  br label %match.end, !dbg !244

match.next97:                                     ; preds = %match.next83
  %match.cmp105 = icmp eq i64 %tag, 7, !dbg !244
  br i1 %match.cmp105, label %match.arm104, label %match.next106, !dbg !244

match.arm104:                                     ; preds = %match.next97
  %payload107 = ashr i64 %e1, 8, !dbg !244
  %self108 = load i64, ptr %self, align 8, !dbg !244, !tbaa !12
  %tracker109 = load i64, ptr %tracker, align 8, !dbg !244, !tbaa !12
  %s.ptr110 = inttoptr i64 %payload107 to ptr, !dbg !244
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !244
  %func = load i64, ptr %field111, align 8, !dbg !244
  %call112 = call i64 @Checker.check_init_expr(i64 %self108, i64 %tracker109, i64 %func), !dbg !244
  %s.ptr113 = inttoptr i64 %payload107 to ptr, !dbg !247
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 2, !dbg !247
  %args = load i64, ptr %field114, align 8, !dbg !247
  %call115 = call i64 @List.len(i64 %args), !dbg !247
  %i116 = alloca i64, align 8, !dbg !247
  store i64 0, ptr %i116, align 8, !dbg !247
  br label %for.cond, !dbg !247

match.next106:                                    ; preds = %match.next97
  %match.cmp127 = icmp eq i64 %tag, 8, !dbg !248
  br i1 %match.cmp127, label %match.arm126, label %match.next128, !dbg !248

for.cond:                                         ; preds = %for.inc, %match.arm104
  %i117 = load i64, ptr %i116, align 8, !dbg !247
  %cmp = icmp slt i64 %i117, %call115, !dbg !247
  br i1 %cmp, label %for.body, label %for.end, !dbg !247

for.body:                                         ; preds = %for.cond
  %s.ptr118 = inttoptr i64 %payload107 to ptr, !dbg !248
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 2, !dbg !248
  %args120 = load i64, ptr %field119, align 8, !dbg !248
  %i121 = load i64, ptr %i116, align 8, !dbg !248, !tbaa !12
  %idx122 = call i64 @List.__index(i64 %args120, i64 %i121), !dbg !248
  %arg = alloca i64, align 8, !dbg !248
  store i64 %idx122, ptr %arg, align 8, !dbg !248
    #dbg_declare(ptr %arg, !211, !DIExpression(), !249)
  %self123 = load i64, ptr %self, align 8, !dbg !248, !tbaa !12
  %tracker124 = load i64, ptr %tracker, align 8, !dbg !248, !tbaa !12
  %call125 = call i64 @Checker.check_init_expr(i64 %self123, i64 %tracker124, i64 %idx122), !dbg !248
  br label %for.inc, !dbg !248

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i116, align 8, !dbg !248
  %i.next = add i64 %i.cur, 1, !dbg !248
  store i64 %i.next, ptr %i116, align 8, !dbg !248
  br label %for.cond, !dbg !248

for.end:                                          ; preds = %for.cond
  br label %match.end, !dbg !248

match.arm126:                                     ; preds = %match.next106
  %payload129 = ashr i64 %e1, 8, !dbg !248
  %self130 = load i64, ptr %self, align 8, !dbg !248, !tbaa !12
  %tracker131 = load i64, ptr %tracker, align 8, !dbg !248, !tbaa !12
  %s.ptr132 = inttoptr i64 %payload129 to ptr, !dbg !248
  %field133 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 0, !dbg !248
  %x134 = load i64, ptr %field133, align 8, !dbg !248
  %call135 = call i64 @Checker.check_init_expr(i64 %self130, i64 %tracker131, i64 %x134), !dbg !248
  store i64 %call135, ptr %match.res, align 8, !dbg !248
  br label %match.end, !dbg !248

match.next128:                                    ; preds = %match.next106
  %match.cmp137 = icmp eq i64 %tag, 9, !dbg !248
  br i1 %match.cmp137, label %match.arm136, label %match.next138, !dbg !248

match.arm136:                                     ; preds = %match.next128
  %payload139 = ashr i64 %e1, 8, !dbg !248
  %self140 = load i64, ptr %self, align 8, !dbg !248, !tbaa !12
  %tracker141 = load i64, ptr %tracker, align 8, !dbg !248, !tbaa !12
  %s.ptr142 = inttoptr i64 %payload139 to ptr, !dbg !248
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 0, !dbg !248
  %x144 = load i64, ptr %field143, align 8, !dbg !248
  %call145 = call i64 @Checker.check_init_expr(i64 %self140, i64 %tracker141, i64 %x144), !dbg !248
  %self146 = load i64, ptr %self, align 8, !dbg !248, !tbaa !12
  %tracker147 = load i64, ptr %tracker, align 8, !dbg !248, !tbaa !12
  %s.ptr148 = inttoptr i64 %payload139 to ptr, !dbg !248
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 2, !dbg !248
  %index = load i64, ptr %field149, align 8, !dbg !248
  %call150 = call i64 @Checker.check_init_expr(i64 %self146, i64 %tracker147, i64 %index), !dbg !248
  store i64 %call150, ptr %match.res, align 8, !dbg !248
  br label %match.end, !dbg !248

match.next138:                                    ; preds = %match.next128
  %match.cmp152 = icmp eq i64 %tag, 10, !dbg !248
  br i1 %match.cmp152, label %match.arm151, label %match.next153, !dbg !248

match.arm151:                                     ; preds = %match.next138
  %payload154 = ashr i64 %e1, 8, !dbg !248
  %self155 = load i64, ptr %self, align 8, !dbg !248, !tbaa !12
  %tracker156 = load i64, ptr %tracker, align 8, !dbg !248, !tbaa !12
  %s.ptr157 = inttoptr i64 %payload154 to ptr, !dbg !248
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 0, !dbg !248
  %x159 = load i64, ptr %field158, align 8, !dbg !248
  %call160 = call i64 @Checker.check_init_expr(i64 %self155, i64 %tracker156, i64 %x159), !dbg !248
  %s.ptr161 = inttoptr i64 %payload154 to ptr, !dbg !248
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 2, !dbg !248
  %low = load i64, ptr %field162, align 8, !dbg !248
  %match.res163 = alloca i64, align 8, !dbg !248
  store i64 0, ptr %match.res163, align 8, !dbg !248
  %tag164 = and i64 %low, 255, !dbg !248
  %tag.val = call i64 @Option.Some(), !dbg !248
  %match.cmp167 = icmp eq i64 %tag164, %tag.val, !dbg !248
  br i1 %match.cmp167, label %match.arm166, label %match.next168, !dbg !248

match.next153:                                    ; preds = %match.next138
  %match.cmp194 = icmp eq i64 %tag, 16, !dbg !248
  br i1 %match.cmp194, label %match.arm193, label %match.next195, !dbg !248

match.end165:                                     ; preds = %match.arm173, %match.next168, %match.arm166
  %match.val = load i64, ptr %match.res163, align 8, !dbg !248
  %s.ptr176 = inttoptr i64 %payload154 to ptr, !dbg !248
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 3, !dbg !248
  %high = load i64, ptr %field177, align 8, !dbg !248
  %match.res178 = alloca i64, align 8, !dbg !248
  store i64 0, ptr %match.res178, align 8, !dbg !248
  %tag179 = and i64 %high, 255, !dbg !248
  %tag.val182 = call i64 @Option.Some(), !dbg !248
  %match.cmp183 = icmp eq i64 %tag179, %tag.val182, !dbg !248
  br i1 %match.cmp183, label %match.arm181, label %match.next184, !dbg !248

match.arm166:                                     ; preds = %match.arm151
  %payload169 = ashr i64 %low, 8, !dbg !248
  %self170 = load i64, ptr %self, align 8, !dbg !248, !tbaa !12
  %tracker171 = load i64, ptr %tracker, align 8, !dbg !248, !tbaa !12
  %call172 = call i64 @Checker.check_init_expr(i64 %self170, i64 %tracker171, i64 %payload169), !dbg !248
  store i64 %call172, ptr %match.res163, align 8, !dbg !248
  br label %match.end165, !dbg !248

match.next168:                                    ; preds = %match.arm151
  %tag.val174 = call i64 @Option.None(), !dbg !248
  %match.cmp175 = icmp eq i64 %tag164, %tag.val174, !dbg !248
  br i1 %match.cmp175, label %match.arm173, label %match.end165, !dbg !248

match.arm173:                                     ; preds = %match.next168
  br label %match.end165, !dbg !248

match.end180:                                     ; preds = %match.arm189, %match.next184, %match.arm181
  %match.val192 = load i64, ptr %match.res178, align 8, !dbg !248
  store i64 %match.val192, ptr %match.res, align 8, !dbg !248
  br label %match.end, !dbg !248

match.arm181:                                     ; preds = %match.end165
  %payload185 = ashr i64 %high, 8, !dbg !248
  %self186 = load i64, ptr %self, align 8, !dbg !248, !tbaa !12
  %tracker187 = load i64, ptr %tracker, align 8, !dbg !248, !tbaa !12
  %call188 = call i64 @Checker.check_init_expr(i64 %self186, i64 %tracker187, i64 %payload185), !dbg !248
  store i64 %call188, ptr %match.res178, align 8, !dbg !248
  br label %match.end180, !dbg !248

match.next184:                                    ; preds = %match.end165
  %tag.val190 = call i64 @Option.None(), !dbg !248
  %match.cmp191 = icmp eq i64 %tag179, %tag.val190, !dbg !248
  br i1 %match.cmp191, label %match.arm189, label %match.end180, !dbg !248

match.arm189:                                     ; preds = %match.next184
  br label %match.end180, !dbg !248

match.arm193:                                     ; preds = %match.next153
  %payload196 = ashr i64 %e1, 8, !dbg !248
  %self197 = load i64, ptr %self, align 8, !dbg !248, !tbaa !12
  %tracker198 = load i64, ptr %tracker, align 8, !dbg !248, !tbaa !12
  %s.ptr199 = inttoptr i64 %payload196 to ptr, !dbg !248
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 1, !dbg !248
  %cond201 = load i64, ptr %field200, align 8, !dbg !248
  %call202 = call i64 @Checker.check_init_expr(i64 %self197, i64 %tracker198, i64 %cond201), !dbg !248
  %tracker203 = load i64, ptr %tracker, align 8, !dbg !250, !tbaa !12
  %call204 = call i64 @InitTracker.snapshot_names(i64 %tracker203), !dbg !250
  %pre_names = alloca i64, align 8, !dbg !250
  store i64 %call204, ptr %pre_names, align 8, !dbg !250
    #dbg_declare(ptr %pre_names, !212, !DIExpression(), !251)
  %tracker205 = load i64, ptr %tracker, align 8, !dbg !252, !tbaa !12
  %call206 = call i64 @InitTracker.snapshot_states(i64 %tracker205), !dbg !252
  %pre_states = alloca i64, align 8, !dbg !252
  store i64 %call206, ptr %pre_states, align 8, !dbg !252
    #dbg_declare(ptr %pre_states, !213, !DIExpression(), !253)
  %self207 = load i64, ptr %self, align 8, !dbg !252, !tbaa !12
  %tracker208 = load i64, ptr %tracker, align 8, !dbg !252, !tbaa !12
  %s.ptr209 = inttoptr i64 %payload196 to ptr, !dbg !252
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr209, i32 0, i32 2, !dbg !252
  %then_block = load i64, ptr %field210, align 8, !dbg !252
  %call211 = call i64 @Checker.check_init_block(i64 %self207, i64 %tracker208, i64 %then_block), !dbg !252
  %tracker212 = load i64, ptr %tracker, align 8, !dbg !254, !tbaa !12
  %call213 = call i64 @InitTracker.snapshot_names(i64 %tracker212), !dbg !254
  %then_names = alloca i64, align 8, !dbg !254
  store i64 %call213, ptr %then_names, align 8, !dbg !254
    #dbg_declare(ptr %then_names, !214, !DIExpression(), !255)
  %tracker214 = load i64, ptr %tracker, align 8, !dbg !256, !tbaa !12
  %call215 = call i64 @InitTracker.snapshot_states(i64 %tracker214), !dbg !256
  %then_states = alloca i64, align 8, !dbg !256
  store i64 %call215, ptr %then_states, align 8, !dbg !256
    #dbg_declare(ptr %then_states, !215, !DIExpression(), !257)
  %s.ptr216 = inttoptr i64 %payload196 to ptr, !dbg !256
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr216, i32 0, i32 3, !dbg !256
  %else_branch = load i64, ptr %field217, align 8, !dbg !256
  %match.res218 = alloca i64, align 8, !dbg !256
  store i64 0, ptr %match.res218, align 8, !dbg !256
  %tag219 = and i64 %else_branch, 255, !dbg !256
  %tag.val222 = call i64 @Option.Some(), !dbg !256
  %match.cmp223 = icmp eq i64 %tag219, %tag.val222, !dbg !256
  br i1 %match.cmp223, label %match.arm221, label %match.next224, !dbg !256

match.next195:                                    ; preds = %match.next153
  %match.cmp244 = icmp eq i64 %tag, 17, !dbg !258
  br i1 %match.cmp244, label %match.arm243, label %match.next245, !dbg !258

match.end220:                                     ; preds = %match.arm231, %match.next224, %match.arm221
  %match.val236 = load i64, ptr %match.res218, align 8, !dbg !256
  %tracker237 = load i64, ptr %tracker, align 8, !dbg !259, !tbaa !12
  %call238 = call i64 @InitTracker.snapshot_names(i64 %tracker237), !dbg !259
  %else_names = alloca i64, align 8, !dbg !259
  store i64 %call238, ptr %else_names, align 8, !dbg !259
    #dbg_declare(ptr %else_names, !216, !DIExpression(), !260)
  %tracker239 = load i64, ptr %tracker, align 8, !dbg !258, !tbaa !12
  %call240 = call i64 @InitTracker.snapshot_states(i64 %tracker239), !dbg !258
  %else_states = alloca i64, align 8, !dbg !258
  store i64 %call240, ptr %else_states, align 8, !dbg !258
    #dbg_declare(ptr %else_states, !217, !DIExpression(), !261)
  %tracker241 = load i64, ptr %tracker, align 8, !dbg !258, !tbaa !12
  %call242 = call i64 @InitTracker.merge(i64 %tracker241, i64 %call213, i64 %call215, i64 %call238, i64 %call240), !dbg !258
  store i64 %call242, ptr %match.res, align 8, !dbg !258
  br label %match.end, !dbg !258

match.arm221:                                     ; preds = %match.arm193
  %payload225 = ashr i64 %else_branch, 8, !dbg !256
  %tracker226 = load i64, ptr %tracker, align 8, !dbg !256, !tbaa !12
  %call227 = call i64 @InitTracker.restore(i64 %tracker226, i64 %call204, i64 %call206), !dbg !256
  %self228 = load i64, ptr %self, align 8, !dbg !256, !tbaa !12
  %tracker229 = load i64, ptr %tracker, align 8, !dbg !256, !tbaa !12
  %call230 = call i64 @Checker.check_init_expr(i64 %self228, i64 %tracker229, i64 %payload225), !dbg !256
  store i64 %call230, ptr %match.res218, align 8, !dbg !256
  br label %match.end220, !dbg !256

match.next224:                                    ; preds = %match.arm193
  %tag.val232 = call i64 @Option.None(), !dbg !256
  %match.cmp233 = icmp eq i64 %tag219, %tag.val232, !dbg !256
  br i1 %match.cmp233, label %match.arm231, label %match.end220, !dbg !256

match.arm231:                                     ; preds = %match.next224
  %tracker234 = load i64, ptr %tracker, align 8, !dbg !256, !tbaa !12
  %call235 = call i64 @InitTracker.restore(i64 %tracker234, i64 %call204, i64 %call206), !dbg !256
  store i64 %call235, ptr %match.res218, align 8, !dbg !256
  br label %match.end220, !dbg !256

match.arm243:                                     ; preds = %match.next195
  %payload246 = ashr i64 %e1, 8, !dbg !258
  %self247 = load i64, ptr %self, align 8, !dbg !258, !tbaa !12
  %tracker248 = load i64, ptr %tracker, align 8, !dbg !258, !tbaa !12
  %s.ptr249 = inttoptr i64 %payload246 to ptr, !dbg !258
  %field250 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr249, i32 0, i32 1, !dbg !258
  %subject = load i64, ptr %field250, align 8, !dbg !258
  %call251 = call i64 @Checker.check_init_expr(i64 %self247, i64 %tracker248, i64 %subject), !dbg !258
  %tracker252 = load i64, ptr %tracker, align 8, !dbg !262, !tbaa !12
  %call253 = call i64 @InitTracker.snapshot_names(i64 %tracker252), !dbg !262
  %pre_names254 = alloca i64, align 8, !dbg !262
  store i64 %call253, ptr %pre_names254, align 8, !dbg !262
    #dbg_declare(ptr %pre_names254, !218, !DIExpression(), !263)
  %tracker255 = load i64, ptr %tracker, align 8, !dbg !264, !tbaa !12
  %call256 = call i64 @InitTracker.snapshot_states(i64 %tracker255), !dbg !264
  %pre_states257 = alloca i64, align 8, !dbg !264
  store i64 %call256, ptr %pre_states257, align 8, !dbg !264
    #dbg_declare(ptr %pre_states257, !219, !DIExpression(), !265)
  %arm_count = alloca i64, align 8, !dbg !266
  store i64 0, ptr %arm_count, align 8, !dbg !266, !tbaa !12
    #dbg_declare(ptr %arm_count, !220, !DIExpression(), !267)
  %accum_names = alloca i64, align 8, !dbg !268
  %call258 = call i64 @List.new(), !dbg !268
  store i64 %call258, ptr %accum_names, align 8, !dbg !268, !tbaa !12
    #dbg_declare(ptr %accum_names, !221, !DIExpression(), !269)
  %accum_states = alloca i64, align 8, !dbg !270
  %call259 = call i64 @List.new(), !dbg !270
  store i64 %call259, ptr %accum_states, align 8, !dbg !270, !tbaa !12
    #dbg_declare(ptr %accum_states, !222, !DIExpression(), !271)
  %s.ptr260 = inttoptr i64 %payload246 to ptr, !dbg !272
  %field261 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr260, i32 0, i32 2, !dbg !272
  %arms = load i64, ptr %field261, align 8, !dbg !272
  %len = call i64 @List.len(i64 %arms), !dbg !272
  %__iter_i = alloca i64, align 8, !dbg !272
  %arm = alloca i64, align 8, !dbg !272
  store i64 0, ptr %__iter_i, align 8, !dbg !272
  br label %iter.cond, !dbg !272

match.next245:                                    ; preds = %match.next195
  %match.cmp373 = icmp eq i64 %tag, 18, !dbg !273
  br i1 %match.cmp373, label %match.arm372, label %match.next374, !dbg !273

iter.cond:                                        ; preds = %iter.inc, %match.arm243
  %i262 = load i64, ptr %__iter_i, align 8, !dbg !272
  %cmp263 = icmp slt i64 %i262, %len, !dbg !272
  br i1 %cmp263, label %iter.body, label %iter.end, !dbg !272

iter.body:                                        ; preds = %iter.cond
  %i.cur264 = load i64, ptr %__iter_i, align 8, !dbg !272
  %elem = call i64 @List.__index(i64 %arms, i64 %i.cur264), !dbg !272
  store i64 %elem, ptr %arm, align 8, !dbg !272
  %tracker265 = load i64, ptr %tracker, align 8, !dbg !272, !tbaa !12
  %call266 = call i64 @InitTracker.restore(i64 %tracker265, i64 %call253, i64 %call256), !dbg !272
  %arm267 = load i64, ptr %arm, align 8, !dbg !274, !tbaa !12
  %call268 = call i64 @MatchArm.__field_get_pattern(i64 %arm267), !dbg !274
  %arm_pat = alloca i64, align 8, !dbg !274
  store i64 %call268, ptr %arm_pat, align 8, !dbg !274
    #dbg_declare(ptr %arm_pat, !223, !DIExpression(), !275)
  %arm269 = load i64, ptr %arm, align 8, !dbg !276, !tbaa !12
  %call270 = call i64 @MatchArm.__field_get_body(i64 %arm269), !dbg !276
  %arm_body = alloca i64, align 8, !dbg !276
  store i64 %call270, ptr %arm_body, align 8, !dbg !276
    #dbg_declare(ptr %arm_body, !224, !DIExpression(), !277)
  %self271 = load i64, ptr %self, align 8, !dbg !276, !tbaa !12
  %tracker272 = load i64, ptr %tracker, align 8, !dbg !276, !tbaa !12
  %call273 = call i64 @Checker.check_init_expr(i64 %self271, i64 %tracker272, i64 %call268), !dbg !276
  %self274 = load i64, ptr %self, align 8, !dbg !276, !tbaa !12
  %tracker275 = load i64, ptr %tracker, align 8, !dbg !276, !tbaa !12
  %call276 = call i64 @Checker.check_init_expr(i64 %self274, i64 %tracker275, i64 %call270), !dbg !276
  %tracker277 = load i64, ptr %tracker, align 8, !dbg !278, !tbaa !12
  %call278 = call i64 @InitTracker.snapshot_names(i64 %tracker277), !dbg !278
  %arm_names = alloca i64, align 8, !dbg !278
  store i64 %call278, ptr %arm_names, align 8, !dbg !278
    #dbg_declare(ptr %arm_names, !225, !DIExpression(), !279)
  %tracker279 = load i64, ptr %tracker, align 8, !dbg !280, !tbaa !12
  %call280 = call i64 @InitTracker.snapshot_states(i64 %tracker279), !dbg !280
  %arm_states = alloca i64, align 8, !dbg !280
  store i64 %call280, ptr %arm_states, align 8, !dbg !280
    #dbg_declare(ptr %arm_states, !226, !DIExpression(), !281)
  %arm_count281 = load i64, ptr %arm_count, align 8, !dbg !280, !tbaa !12
  %eq282 = icmp eq i64 %arm_count281, 0, !dbg !280
  %eq.i64283 = zext i1 %eq282 to i64, !dbg !280
  %cond284 = trunc i64 %eq.i64283 to i1, !dbg !280
  br i1 %cond284, label %then285, label %else286, !dbg !280

iter.inc:                                         ; preds = %merge287
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !282
  %i.next302 = add i64 %i.inc, 1, !dbg !282
  store i64 %i.next302, ptr %__iter_i, align 8, !dbg !282
  br label %iter.cond, !dbg !282

iter.end:                                         ; preds = %iter.cond
  %has_wildcard = alloca i64, align 8, !dbg !283
  store i64 0, ptr %has_wildcard, align 8, !dbg !283, !tbaa !12
    #dbg_declare(ptr %has_wildcard, !227, !DIExpression(), !284)
  %s.ptr303 = inttoptr i64 %payload246 to ptr, !dbg !285
  %field304 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr303, i32 0, i32 2, !dbg !285
  %arms305 = load i64, ptr %field304, align 8, !dbg !285
  %len306 = call i64 @List.len(i64 %arms305), !dbg !285
  %__iter_i307 = alloca i64, align 8, !dbg !285
  %arm308 = alloca i64, align 8, !dbg !285
  store i64 0, ptr %__iter_i307, align 8, !dbg !285
  br label %iter.cond309, !dbg !285

then285:                                          ; preds = %iter.body
  store i64 %call278, ptr %accum_names, align 8, !dbg !286, !tbaa !12
  store i64 %call280, ptr %accum_states, align 8, !dbg !287, !tbaa !12
  br label %merge287, !dbg !287

else286:                                          ; preds = %iter.body
  %tracker288 = load i64, ptr %tracker, align 8, !dbg !287, !tbaa !12
  %accum_names289 = load i64, ptr %accum_names, align 8, !dbg !287, !tbaa !12
  %ref = load ptr, ptr %accum_names, align 8, !dbg !287, !tbaa !113
  %accum_states290 = load i64, ptr %accum_states, align 8, !dbg !287, !tbaa !12
  %ref291 = load ptr, ptr %accum_states, align 8, !dbg !287, !tbaa !113
  %call292 = call i64 @InitTracker.restore(i64 %tracker288, ptr %ref, ptr %ref291), !dbg !287
  %tracker293 = load i64, ptr %tracker, align 8, !dbg !287, !tbaa !12
  %call294 = call i64 @InitTracker.merge_branch(i64 %tracker293, i64 %call278, i64 %call280), !dbg !287
  %tracker295 = load i64, ptr %tracker, align 8, !dbg !288, !tbaa !12
  %call296 = call i64 @InitTracker.snapshot_names(i64 %tracker295), !dbg !288
  store i64 %call296, ptr %accum_names, align 8, !dbg !288, !tbaa !12
  %tracker297 = load i64, ptr %tracker, align 8, !dbg !289, !tbaa !12
  %call298 = call i64 @InitTracker.snapshot_states(i64 %tracker297), !dbg !289
  store i64 %call298, ptr %accum_states, align 8, !dbg !289, !tbaa !12
  br label %merge287, !dbg !289

merge287:                                         ; preds = %else286, %then285
  %ifval299 = phi i64 [ %call280, %then285 ], [ %call298, %else286 ], !dbg !289
  %arm_count300 = load i64, ptr %arm_count, align 8, !dbg !282, !tbaa !12
  %add301 = add i64 %arm_count300, 1, !dbg !282
  store i64 %add301, ptr %arm_count, align 8, !dbg !282, !tbaa !12
  br label %iter.inc, !dbg !282

iter.cond309:                                     ; preds = %iter.inc311, %iter.end
  %i313 = load i64, ptr %__iter_i307, align 8, !dbg !285
  %cmp314 = icmp slt i64 %i313, %len306, !dbg !285
  br i1 %cmp314, label %iter.body310, label %iter.end312, !dbg !285

iter.body310:                                     ; preds = %iter.cond309
  %i.cur315 = load i64, ptr %__iter_i307, align 8, !dbg !285
  %elem316 = call i64 @List.__index(i64 %arms305, i64 %i.cur315), !dbg !285
  store i64 %elem316, ptr %arm308, align 8, !dbg !285
  %arm317 = load i64, ptr %arm308, align 8, !dbg !290, !tbaa !12
  %call318 = call i64 @MatchArm.__field_get_pattern(i64 %arm317), !dbg !290
  %arm_pat319 = alloca i64, align 8, !dbg !290
  store i64 %call318, ptr %arm_pat319, align 8, !dbg !290
    #dbg_declare(ptr %arm_pat319, !228, !DIExpression(), !291)
  %match.res320 = alloca i64, align 8, !dbg !290
  store i64 0, ptr %match.res320, align 8, !dbg !290
  %tag321 = and i64 %call318, 255, !dbg !290
  %match.cmp324 = icmp eq i64 %tag321, 0, !dbg !290
  br i1 %match.cmp324, label %match.arm323, label %match.next325, !dbg !290

iter.inc311:                                      ; preds = %match.end322
  %i.inc338 = load i64, ptr %__iter_i307, align 8, !dbg !292
  %i.next339 = add i64 %i.inc338, 1, !dbg !292
  store i64 %i.next339, ptr %__iter_i307, align 8, !dbg !292
  br label %iter.cond309, !dbg !292

iter.end312:                                      ; preds = %iter.cond309
  %arm_count340 = load i64, ptr %arm_count, align 8, !dbg !292, !tbaa !12
  %gt = icmp sgt i64 %arm_count340, 0, !dbg !292
  %gt.i64 = zext i1 %gt to i64, !dbg !292
  %cond341 = trunc i64 %gt.i64 to i1, !dbg !292
  br i1 %cond341, label %then342, label %else343, !dbg !292

match.end322:                                     ; preds = %match.arm336, %merge334
  %match.val337 = load i64, ptr %match.res320, align 8, !dbg !292
  br label %iter.inc311, !dbg !292

match.arm323:                                     ; preds = %iter.body310
  %payload326 = ashr i64 %call318, 8, !dbg !290
  %s.ptr327 = inttoptr i64 %payload326 to ptr, !dbg !290
  %field328 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr327, i32 0, i32 0, !dbg !290
  %name329 = load i64, ptr %field328, align 8, !dbg !290
  %streq330 = call i64 @str_eq(i64 %name329, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !290
  %cond331 = trunc i64 %streq330 to i1, !dbg !290
  br i1 %cond331, label %then332, label %else333, !dbg !290

match.next325:                                    ; preds = %iter.body310
  br label %match.arm336, !dbg !292

then332:                                          ; preds = %match.arm323
  store i64 1, ptr %has_wildcard, align 8, !dbg !292, !tbaa !12
  br label %merge334, !dbg !292

else333:                                          ; preds = %match.arm323
  br label %merge334, !dbg !292

merge334:                                         ; preds = %else333, %then332
  %ifval335 = phi i64 [ 1, %then332 ], [ 0, %else333 ], !dbg !292
  store i64 %ifval335, ptr %match.res320, align 8, !dbg !292
  br label %match.end322, !dbg !292

match.arm336:                                     ; preds = %match.next325
  br label %match.end322, !dbg !292

then342:                                          ; preds = %iter.end312
  %has_wildcard345 = load i64, ptr %has_wildcard, align 8, !dbg !292, !tbaa !12
  %not.cmp = icmp eq i64 %has_wildcard345, 0, !dbg !292
  %not = zext i1 %not.cmp to i64, !dbg !292
  %cond346 = trunc i64 %not to i1, !dbg !292
  br i1 %cond346, label %then347, label %else348, !dbg !292

else343:                                          ; preds = %iter.end312
  %tracker369 = load i64, ptr %tracker, align 8, !dbg !273, !tbaa !12
  %call370 = call i64 @InitTracker.restore(i64 %tracker369, i64 %call253, i64 %call256), !dbg !273
  br label %merge344, !dbg !273

merge344:                                         ; preds = %else343, %merge349
  %ifval371 = phi i64 [ %call368, %merge349 ], [ %call370, %else343 ], !dbg !273
  store i64 %ifval371, ptr %match.res, align 8, !dbg !273
  br label %match.end, !dbg !273

then347:                                          ; preds = %then342
  %tracker350 = load i64, ptr %tracker, align 8, !dbg !292, !tbaa !12
  %accum_names351 = load i64, ptr %accum_names, align 8, !dbg !292, !tbaa !12
  %ref352 = load ptr, ptr %accum_names, align 8, !dbg !292, !tbaa !113
  %accum_states353 = load i64, ptr %accum_states, align 8, !dbg !292, !tbaa !12
  %ref354 = load ptr, ptr %accum_states, align 8, !dbg !292, !tbaa !113
  %call355 = call i64 @InitTracker.restore(i64 %tracker350, ptr %ref352, ptr %ref354), !dbg !292
  %tracker356 = load i64, ptr %tracker, align 8, !dbg !292, !tbaa !12
  %call357 = call i64 @InitTracker.merge_branch(i64 %tracker356, i64 %call253, i64 %call256), !dbg !292
  %tracker358 = load i64, ptr %tracker, align 8, !dbg !293, !tbaa !12
  %call359 = call i64 @InitTracker.snapshot_names(i64 %tracker358), !dbg !293
  store i64 %call359, ptr %accum_names, align 8, !dbg !293, !tbaa !12
  %tracker360 = load i64, ptr %tracker, align 8, !dbg !273, !tbaa !12
  %call361 = call i64 @InitTracker.snapshot_states(i64 %tracker360), !dbg !273
  store i64 %call361, ptr %accum_states, align 8, !dbg !273, !tbaa !12
  br label %merge349, !dbg !273

else348:                                          ; preds = %then342
  br label %merge349, !dbg !273

merge349:                                         ; preds = %else348, %then347
  %ifval362 = phi i64 [ %call361, %then347 ], [ 0, %else348 ], !dbg !273
  %tracker363 = load i64, ptr %tracker, align 8, !dbg !273, !tbaa !12
  %accum_names364 = load i64, ptr %accum_names, align 8, !dbg !273, !tbaa !12
  %ref365 = load ptr, ptr %accum_names, align 8, !dbg !273, !tbaa !113
  %accum_states366 = load i64, ptr %accum_states, align 8, !dbg !273, !tbaa !12
  %ref367 = load ptr, ptr %accum_states, align 8, !dbg !273, !tbaa !113
  %call368 = call i64 @InitTracker.restore(i64 %tracker363, ptr %ref365, ptr %ref367), !dbg !273
  br label %merge344, !dbg !273

match.arm372:                                     ; preds = %match.next245
  %payload375 = ashr i64 %e1, 8, !dbg !273
  %self376 = load i64, ptr %self, align 8, !dbg !273, !tbaa !12
  %tracker377 = load i64, ptr %tracker, align 8, !dbg !273, !tbaa !12
  %call378 = call i64 @Checker.check_init_block(i64 %self376, i64 %tracker377, i64 %payload375), !dbg !273
  store i64 %call378, ptr %match.res, align 8, !dbg !273
  br label %match.end, !dbg !273

match.next374:                                    ; preds = %match.next245
  %match.cmp380 = icmp eq i64 %tag, 22, !dbg !273
  br i1 %match.cmp380, label %match.arm379, label %match.next381, !dbg !273

match.arm379:                                     ; preds = %match.next374
  %payload382 = ashr i64 %e1, 8, !dbg !273
  %call383 = call i64 @UnsafeExpr.__field_get_body(i64 %payload382), !dbg !294
  %body = alloca i64, align 8, !dbg !294
  store i64 %call383, ptr %body, align 8, !dbg !294
    #dbg_declare(ptr %body, !229, !DIExpression(), !295)
  %self384 = load i64, ptr %self, align 8, !dbg !294, !tbaa !12
  %tracker385 = load i64, ptr %tracker, align 8, !dbg !294, !tbaa !12
  %call386 = call i64 @Checker.check_init_block(i64 %self384, i64 %tracker385, i64 %call383), !dbg !294
  store i64 %call386, ptr %match.res, align 8, !dbg !294
  br label %match.end, !dbg !294

match.next381:                                    ; preds = %match.next374
  %match.cmp388 = icmp eq i64 %tag, 19, !dbg !294
  br i1 %match.cmp388, label %match.arm387, label %match.next389, !dbg !294

match.arm387:                                     ; preds = %match.next381
  %payload390 = ashr i64 %e1, 8, !dbg !294
  %self391 = load i64, ptr %self, align 8, !dbg !294, !tbaa !12
  %tracker392 = load i64, ptr %tracker, align 8, !dbg !294, !tbaa !12
  %s.ptr393 = inttoptr i64 %payload390 to ptr, !dbg !294
  %field394 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr393, i32 0, i32 0, !dbg !294
  %start = load i64, ptr %field394, align 8, !dbg !294
  %call395 = call i64 @Checker.check_init_expr(i64 %self391, i64 %tracker392, i64 %start), !dbg !294
  %self396 = load i64, ptr %self, align 8, !dbg !294, !tbaa !12
  %tracker397 = load i64, ptr %tracker, align 8, !dbg !294, !tbaa !12
  %s.ptr398 = inttoptr i64 %payload390 to ptr, !dbg !294
  %field399 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr398, i32 0, i32 3, !dbg !294
  %end = load i64, ptr %field399, align 8, !dbg !294
  %call400 = call i64 @Checker.check_init_expr(i64 %self396, i64 %tracker397, i64 %end), !dbg !294
  store i64 %call400, ptr %match.res, align 8, !dbg !294
  br label %match.end, !dbg !294

match.next389:                                    ; preds = %match.next381
  %match.cmp402 = icmp eq i64 %tag, 12, !dbg !294
  br i1 %match.cmp402, label %match.arm401, label %match.next403, !dbg !294

match.arm401:                                     ; preds = %match.next389
  %payload404 = ashr i64 %e1, 8, !dbg !294
  %self405 = load i64, ptr %self, align 8, !dbg !294, !tbaa !12
  %tracker406 = load i64, ptr %tracker, align 8, !dbg !294, !tbaa !12
  %s.ptr407 = inttoptr i64 %payload404 to ptr, !dbg !294
  %field408 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr407, i32 0, i32 0, !dbg !294
  %x409 = load i64, ptr %field408, align 8, !dbg !294
  %call410 = call i64 @Checker.check_init_expr(i64 %self405, i64 %tracker406, i64 %x409), !dbg !294
  store i64 %call410, ptr %match.res, align 8, !dbg !294
  br label %match.end, !dbg !294

match.next403:                                    ; preds = %match.next389
  %match.cmp412 = icmp eq i64 %tag, 13, !dbg !294
  br i1 %match.cmp412, label %match.arm411, label %match.next413, !dbg !294

match.arm411:                                     ; preds = %match.next403
  %payload414 = ashr i64 %e1, 8, !dbg !294
  %self415 = load i64, ptr %self, align 8, !dbg !294, !tbaa !12
  %tracker416 = load i64, ptr %tracker, align 8, !dbg !294, !tbaa !12
  %s.ptr417 = inttoptr i64 %payload414 to ptr, !dbg !294
  %field418 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr417, i32 0, i32 0, !dbg !294
  %x419 = load i64, ptr %field418, align 8, !dbg !294
  %call420 = call i64 @Checker.check_init_expr(i64 %self415, i64 %tracker416, i64 %x419), !dbg !294
  %self421 = load i64, ptr %self, align 8, !dbg !294, !tbaa !12
  %tracker422 = load i64, ptr %tracker, align 8, !dbg !294, !tbaa !12
  %s.ptr423 = inttoptr i64 %payload414 to ptr, !dbg !294
  %field424 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr423, i32 0, i32 3, !dbg !294
  %default = load i64, ptr %field424, align 8, !dbg !294
  %call425 = call i64 @Checker.check_init_expr(i64 %self421, i64 %tracker422, i64 %default), !dbg !294
  store i64 %call425, ptr %match.res, align 8, !dbg !294
  br label %match.end, !dbg !294

match.next413:                                    ; preds = %match.next403
  %match.cmp427 = icmp eq i64 %tag, 14, !dbg !294
  br i1 %match.cmp427, label %match.arm426, label %match.next428, !dbg !294

match.arm426:                                     ; preds = %match.next413
  %payload429 = ashr i64 %e1, 8, !dbg !294
  %s.ptr430 = inttoptr i64 %payload429 to ptr, !dbg !296
  %field431 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr430, i32 0, i32 3, !dbg !296
  %fields = load i64, ptr %field431, align 8, !dbg !296
  %len432 = call i64 @List.len(i64 %fields), !dbg !296
  %__iter_i433 = alloca i64, align 8, !dbg !296
  %field434 = alloca i64, align 8, !dbg !296
  store i64 0, ptr %__iter_i433, align 8, !dbg !296
  br label %iter.cond435, !dbg !296

match.next428:                                    ; preds = %match.next413
  %match.cmp468 = icmp eq i64 %tag, 15, !dbg !297
  br i1 %match.cmp468, label %match.arm467, label %match.next469, !dbg !297

iter.cond435:                                     ; preds = %iter.inc437, %match.arm426
  %i439 = load i64, ptr %__iter_i433, align 8, !dbg !296
  %cmp440 = icmp slt i64 %i439, %len432, !dbg !296
  br i1 %cmp440, label %iter.body436, label %iter.end438, !dbg !296

iter.body436:                                     ; preds = %iter.cond435
  %i.cur441 = load i64, ptr %__iter_i433, align 8, !dbg !296
  %elem442 = call i64 @List.__index(i64 %fields, i64 %i.cur441), !dbg !296
  store i64 %elem442, ptr %field434, align 8, !dbg !296
  %field443 = load i64, ptr %field434, align 8, !dbg !297, !tbaa !12
  %call444 = call i64 @FieldInit.__field_get_value(i64 %field443), !dbg !297
  %fval = alloca i64, align 8, !dbg !297
  store i64 %call444, ptr %fval, align 8, !dbg !297
    #dbg_declare(ptr %fval, !230, !DIExpression(), !298)
  %self445 = load i64, ptr %self, align 8, !dbg !297, !tbaa !12
  %tracker446 = load i64, ptr %tracker, align 8, !dbg !297, !tbaa !12
  %call447 = call i64 @Checker.check_init_expr(i64 %self445, i64 %tracker446, i64 %call444), !dbg !297
  br label %iter.inc437, !dbg !297

iter.inc437:                                      ; preds = %iter.body436
  %i.inc448 = load i64, ptr %__iter_i433, align 8, !dbg !297
  %i.next449 = add i64 %i.inc448, 1, !dbg !297
  store i64 %i.next449, ptr %__iter_i433, align 8, !dbg !297
  br label %iter.cond435, !dbg !297

iter.end438:                                      ; preds = %iter.cond435
  %s.ptr450 = inttoptr i64 %payload429 to ptr, !dbg !297
  %field451 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr450, i32 0, i32 4, !dbg !297
  %spread = load i64, ptr %field451, align 8, !dbg !297
  %match.res452 = alloca i64, align 8, !dbg !297
  store i64 0, ptr %match.res452, align 8, !dbg !297
  %tag453 = and i64 %spread, 255, !dbg !297
  %tag.val456 = call i64 @Option.Some(), !dbg !297
  %match.cmp457 = icmp eq i64 %tag453, %tag.val456, !dbg !297
  br i1 %match.cmp457, label %match.arm455, label %match.next458, !dbg !297

match.end454:                                     ; preds = %match.arm463, %match.next458, %match.arm455
  %match.val466 = load i64, ptr %match.res452, align 8, !dbg !297
  store i64 %match.val466, ptr %match.res, align 8, !dbg !297
  br label %match.end, !dbg !297

match.arm455:                                     ; preds = %iter.end438
  %payload459 = ashr i64 %spread, 8, !dbg !297
  %self460 = load i64, ptr %self, align 8, !dbg !297, !tbaa !12
  %tracker461 = load i64, ptr %tracker, align 8, !dbg !297, !tbaa !12
  %call462 = call i64 @Checker.check_init_expr(i64 %self460, i64 %tracker461, i64 %payload459), !dbg !297
  store i64 %call462, ptr %match.res452, align 8, !dbg !297
  br label %match.end454, !dbg !297

match.next458:                                    ; preds = %iter.end438
  %tag.val464 = call i64 @Option.None(), !dbg !297
  %match.cmp465 = icmp eq i64 %tag453, %tag.val464, !dbg !297
  br i1 %match.cmp465, label %match.arm463, label %match.end454, !dbg !297

match.arm463:                                     ; preds = %match.next458
  br label %match.end454, !dbg !297

match.arm467:                                     ; preds = %match.next428
  %payload470 = ashr i64 %e1, 8, !dbg !297
  %s.ptr471 = inttoptr i64 %payload470 to ptr, !dbg !299
  %field472 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr471, i32 0, i32 1, !dbg !299
  %elems = load i64, ptr %field472, align 8, !dbg !299
  %call473 = call i64 @List.len(i64 %elems), !dbg !299
  %i474 = alloca i64, align 8, !dbg !299
  store i64 0, ptr %i474, align 8, !dbg !299
  br label %for.cond475, !dbg !299

match.next469:                                    ; preds = %match.next428
  %match.cmp493 = icmp eq i64 %tag, 20, !dbg !300
  br i1 %match.cmp493, label %match.arm492, label %match.next494, !dbg !300

for.cond475:                                      ; preds = %for.inc477, %match.arm467
  %i479 = load i64, ptr %i474, align 8, !dbg !299
  %cmp480 = icmp slt i64 %i479, %call473, !dbg !299
  br i1 %cmp480, label %for.body476, label %for.end478, !dbg !299

for.body476:                                      ; preds = %for.cond475
  %s.ptr481 = inttoptr i64 %payload470 to ptr, !dbg !300
  %field482 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr481, i32 0, i32 1, !dbg !300
  %elems483 = load i64, ptr %field482, align 8, !dbg !300
  %i484 = load i64, ptr %i474, align 8, !dbg !300, !tbaa !12
  %idx485 = call i64 @List.__index(i64 %elems483, i64 %i484), !dbg !300
  %elem486 = alloca i64, align 8, !dbg !300
  store i64 %idx485, ptr %elem486, align 8, !dbg !300
    #dbg_declare(ptr %elem486, !231, !DIExpression(), !301)
  %self487 = load i64, ptr %self, align 8, !dbg !300, !tbaa !12
  %tracker488 = load i64, ptr %tracker, align 8, !dbg !300, !tbaa !12
  %call489 = call i64 @Checker.check_init_expr(i64 %self487, i64 %tracker488, i64 %idx485), !dbg !300
  br label %for.inc477, !dbg !300

for.inc477:                                       ; preds = %for.body476
  %i.cur490 = load i64, ptr %i474, align 8, !dbg !300
  %i.next491 = add i64 %i.cur490, 1, !dbg !300
  store i64 %i.next491, ptr %i474, align 8, !dbg !300
  br label %for.cond475, !dbg !300

for.end478:                                       ; preds = %for.cond475
  br label %match.end, !dbg !300

match.arm492:                                     ; preds = %match.next469
  %payload495 = ashr i64 %e1, 8, !dbg !300
  %self496 = load i64, ptr %self, align 8, !dbg !300, !tbaa !12
  %tracker497 = load i64, ptr %tracker, align 8, !dbg !300, !tbaa !12
  %s.ptr498 = inttoptr i64 %payload495 to ptr, !dbg !300
  %field499 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr498, i32 0, i32 3, !dbg !300
  %body500 = load i64, ptr %field499, align 8, !dbg !300
  %call501 = call i64 @Checker.check_init_expr(i64 %self496, i64 %tracker497, i64 %body500), !dbg !300
  store i64 %call501, ptr %match.res, align 8, !dbg !300
  br label %match.end, !dbg !300

match.next494:                                    ; preds = %match.next469
  %match.cmp503 = icmp eq i64 %tag, 21, !dbg !300
  br i1 %match.cmp503, label %match.arm502, label %match.next504, !dbg !300

match.arm502:                                     ; preds = %match.next494
  %payload505 = ashr i64 %e1, 8, !dbg !300
  %self506 = load i64, ptr %self, align 8, !dbg !300, !tbaa !12
  %tracker507 = load i64, ptr %tracker, align 8, !dbg !300, !tbaa !12
  %s.ptr508 = inttoptr i64 %payload505 to ptr, !dbg !300
  %field509 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr508, i32 0, i32 1, !dbg !300
  %x510 = load i64, ptr %field509, align 8, !dbg !300
  %call511 = call i64 @Checker.check_init_expr(i64 %self506, i64 %tracker507, i64 %x510), !dbg !300
  store i64 %call511, ptr %match.res, align 8, !dbg !300
  br label %match.end, !dbg !300

match.next504:                                    ; preds = %match.next494
  %match.cmp513 = icmp eq i64 %tag, 11, !dbg !300
  br i1 %match.cmp513, label %match.arm512, label %match.next514, !dbg !300

match.arm512:                                     ; preds = %match.next504
  %payload515 = ashr i64 %e1, 8, !dbg !300
  %self516 = load i64, ptr %self, align 8, !dbg !300, !tbaa !12
  %tracker517 = load i64, ptr %tracker, align 8, !dbg !300, !tbaa !12
  %s.ptr518 = inttoptr i64 %payload515 to ptr, !dbg !300
  %field519 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr518, i32 0, i32 0, !dbg !300
  %x520 = load i64, ptr %field519, align 8, !dbg !300
  %call521 = call i64 @Checker.check_init_expr(i64 %self516, i64 %tracker517, i64 %x520), !dbg !300
  %self522 = load i64, ptr %self, align 8, !dbg !300, !tbaa !12
  %tracker523 = load i64, ptr %tracker, align 8, !dbg !300, !tbaa !12
  %s.ptr524 = inttoptr i64 %payload515 to ptr, !dbg !300
  %field525 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr524, i32 0, i32 2, !dbg !300
  %hi = load i64, ptr %field525, align 8, !dbg !300
  %call526 = call i64 @Checker.check_init_expr(i64 %self522, i64 %tracker523, i64 %hi), !dbg !300
  %self527 = load i64, ptr %self, align 8, !dbg !300, !tbaa !12
  %tracker528 = load i64, ptr %tracker, align 8, !dbg !300, !tbaa !12
  %s.ptr529 = inttoptr i64 %payload515 to ptr, !dbg !300
  %field530 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr529, i32 0, i32 3, !dbg !300
  %lo = load i64, ptr %field530, align 8, !dbg !300
  %call531 = call i64 @Checker.check_init_expr(i64 %self527, i64 %tracker528, i64 %lo), !dbg !300
  store i64 %call531, ptr %match.res, align 8, !dbg !300
  br label %match.end, !dbg !300

match.next514:                                    ; preds = %match.next504
  %match.cmp533 = icmp eq i64 %tag, 23, !dbg !300
  br i1 %match.cmp533, label %match.arm532, label %match.end, !dbg !300

match.arm532:                                     ; preds = %match.next514
  %payload534 = ashr i64 %e1, 8, !dbg !300
  %call535 = call i64 @AwaitExpr.__field_get_inner(i64 %payload534), !dbg !233
  %inner = alloca i64, align 8, !dbg !233
  store i64 %call535, ptr %inner, align 8, !dbg !233
    #dbg_declare(ptr %inner, !232, !DIExpression(), !302)
  %self536 = load i64, ptr %self, align 8, !dbg !233, !tbaa !12
  %tracker537 = load i64, ptr %tracker, align 8, !dbg !233, !tbaa !12
  %call538 = call i64 @Checker.check_init_expr(i64 %self536, i64 %tracker537, i64 %call535), !dbg !233
  store i64 %call538, ptr %match.res, align 8, !dbg !233
  br label %match.end, !dbg !233
}

declare i64 @Option.None()

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @InterpStrExpr.__field_get_exprs(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @AwaitExpr.__field_get_inner(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/init.vl", directory: ".")
!2 = distinct !DISubprogram(name: "InitTracker.new", linkageName: "InitTracker.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 30, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "InitTracker.find_index", linkageName: "InitTracker.find_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 34, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "len", scope: !6, file: !1, line: 35, type: !9)
!11 = !DILocation(line: 34, column: 9, scope: !6)
!12 = !{!13, !13, i64 0}
!13 = !{!"vela_i64", !14, i64 0}
!14 = !{!"omnipotent_char", !15, i64 0}
!15 = !{!"Vela TBAA"}
!16 = !DILocation(line: 34, scope: !6)
!17 = !DILocation(line: 35, column: 9, scope: !6)
!18 = !DILocation(line: 35, scope: !6)
!19 = !DILocation(line: 36, column: 9, scope: !6)
!20 = !DILocation(line: 42, column: 9, scope: !6)
!21 = !DILocation(line: 38, column: 17, scope: !6)
!22 = !DILocation(line: 40, column: 15, scope: !6)
!23 = distinct !DISubprogram(name: "InitTracker.set_state", linkageName: "InitTracker.set_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26, !27, !28, !29}
!25 = !DILocalVariable(name: "idx", scope: !23, file: !1, line: 46, type: !9)
!26 = !DILocalVariable(name: "new_names", scope: !23, file: !1, line: 49, type: !9)
!27 = !DILocalVariable(name: "new_states", scope: !23, file: !1, line: 50, type: !9)
!28 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 51, type: !9)
!29 = !DILocalVariable(name: "len", scope: !23, file: !1, line: 52, type: !9)
!30 = !DILocation(line: 46, column: 9, scope: !23)
!31 = !DILocation(line: 46, scope: !23)
!32 = !DILocation(line: 49, column: 13, scope: !23)
!33 = !DILocation(line: 49, scope: !23)
!34 = !DILocation(line: 50, column: 13, scope: !23)
!35 = !DILocation(line: 50, scope: !23)
!36 = !DILocation(line: 51, column: 13, scope: !23)
!37 = !DILocation(line: 51, scope: !23)
!38 = !DILocation(line: 52, column: 13, scope: !23)
!39 = !DILocation(line: 52, scope: !23)
!40 = !DILocation(line: 53, column: 13, scope: !23)
!41 = !DILocation(line: 63, column: 25, scope: !23)
!42 = !DILocation(line: 62, column: 24, scope: !23)
!43 = !DILocation(line: 60, column: 19, scope: !23)
!44 = distinct !DISubprogram(name: "InitTracker.get_state", linkageName: "InitTracker.get_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "idx", scope: !44, file: !1, line: 71, type: !9)
!47 = !DILocation(line: 71, column: 9, scope: !44)
!48 = !DILocation(line: 71, scope: !44)
!49 = !DILocation(line: 73, column: 13, scope: !44)
!50 = !DILocation(line: 76, column: 9, scope: !44)
!51 = distinct !DISubprogram(name: "InitTracker.snapshot_names", linkageName: "InitTracker.snapshot_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55}
!53 = !DILocalVariable(name: "copy", scope: !51, file: !1, line: 80, type: !9)
!54 = !DILocalVariable(name: "i", scope: !51, file: !1, line: 81, type: !9)
!55 = !DILocalVariable(name: "len", scope: !51, file: !1, line: 82, type: !9)
!56 = !DILocation(line: 80, column: 9, scope: !51)
!57 = !DILocation(line: 80, scope: !51)
!58 = !DILocation(line: 81, column: 9, scope: !51)
!59 = !DILocation(line: 81, scope: !51)
!60 = !DILocation(line: 82, column: 9, scope: !51)
!61 = !DILocation(line: 82, scope: !51)
!62 = !DILocation(line: 83, column: 9, scope: !51)
!63 = !DILocation(line: 85, column: 15, scope: !51)
!64 = !DILocation(line: 87, column: 9, scope: !51)
!65 = distinct !DISubprogram(name: "InitTracker.snapshot_states", linkageName: "InitTracker.snapshot_states", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69}
!67 = !DILocalVariable(name: "copy", scope: !65, file: !1, line: 91, type: !9)
!68 = !DILocalVariable(name: "i", scope: !65, file: !1, line: 92, type: !9)
!69 = !DILocalVariable(name: "len", scope: !65, file: !1, line: 93, type: !9)
!70 = !DILocation(line: 91, column: 9, scope: !65)
!71 = !DILocation(line: 91, scope: !65)
!72 = !DILocation(line: 92, column: 9, scope: !65)
!73 = !DILocation(line: 92, scope: !65)
!74 = !DILocation(line: 93, column: 9, scope: !65)
!75 = !DILocation(line: 93, scope: !65)
!76 = !DILocation(line: 94, column: 9, scope: !65)
!77 = !DILocation(line: 96, column: 15, scope: !65)
!78 = !DILocation(line: 98, column: 9, scope: !65)
!79 = distinct !DISubprogram(name: "InitTracker.restore", linkageName: "InitTracker.restore", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82}
!81 = !DILocalVariable(name: "i", scope: !79, file: !1, line: 104, type: !9)
!82 = !DILocalVariable(name: "len", scope: !79, file: !1, line: 105, type: !9)
!83 = !DILocation(line: 102, column: 20, scope: !79)
!84 = !DILocation(line: 103, column: 21, scope: !79)
!85 = !DILocation(line: 104, column: 9, scope: !79)
!86 = !DILocation(line: 104, scope: !79)
!87 = !DILocation(line: 105, column: 9, scope: !79)
!88 = !DILocation(line: 105, scope: !79)
!89 = !DILocation(line: 106, column: 9, scope: !79)
!90 = !DILocation(line: 109, column: 15, scope: !79)
!91 = distinct !DISubprogram(name: "InitTracker.merge", linkageName: "InitTracker.merge", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96, !97, !98, !99, !100}
!93 = !DILocalVariable(name: "all_names", scope: !91, file: !1, line: 114, type: !9)
!94 = !DILocalVariable(name: "i", scope: !91, file: !1, line: 115, type: !9)
!95 = !DILocalVariable(name: "then_len", scope: !91, file: !1, line: 116, type: !9)
!96 = !DILocalVariable(name: "else_len", scope: !91, file: !1, line: 122, type: !9)
!97 = !DILocalVariable(name: "total", scope: !91, file: !1, line: 133, type: !9)
!98 = !DILocalVariable(name: "name", scope: !91, file: !1, line: 135, type: !9)
!99 = !DILocalVariable(name: "then_val", scope: !91, file: !1, line: 136, type: !9)
!100 = !DILocalVariable(name: "else_val", scope: !91, file: !1, line: 137, type: !9)
!101 = !DILocation(line: 114, column: 9, scope: !91)
!102 = !DILocation(line: 114, scope: !91)
!103 = !DILocation(line: 115, column: 9, scope: !91)
!104 = !DILocation(line: 115, scope: !91)
!105 = !DILocation(line: 116, column: 9, scope: !91)
!106 = !DILocation(line: 116, scope: !91)
!107 = !DILocation(line: 117, column: 9, scope: !91)
!108 = !DILocation(line: 119, column: 15, scope: !91)
!109 = !DILocation(line: 121, column: 11, scope: !91)
!110 = !DILocation(line: 122, column: 9, scope: !91)
!111 = !DILocation(line: 122, scope: !91)
!112 = !DILocation(line: 123, column: 9, scope: !91)
!113 = !{!114, !114, i64 0}
!114 = !{!"vela_ptr", !14, i64 0}
!115 = !DILocation(line: 130, column: 20, scope: !91)
!116 = !DILocation(line: 131, column: 21, scope: !91)
!117 = !DILocation(line: 132, column: 11, scope: !91)
!118 = !DILocation(line: 133, column: 9, scope: !91)
!119 = !DILocation(line: 133, scope: !91)
!120 = !DILocation(line: 134, column: 9, scope: !91)
!121 = !DILocation(line: 127, column: 15, scope: !91)
!122 = !DILocation(line: 135, column: 13, scope: !91)
!123 = !DILocation(line: 135, scope: !91)
!124 = !DILocation(line: 136, column: 13, scope: !91)
!125 = !DILocation(line: 136, scope: !91)
!126 = !DILocation(line: 137, column: 13, scope: !91)
!127 = !DILocation(line: 137, scope: !91)
!128 = !DILocation(line: 140, column: 15, scope: !91)
!129 = distinct !DISubprogram(name: "contains_name", linkageName: "contains_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132}
!131 = !DILocalVariable(name: "i", scope: !129, file: !1, line: 152, type: !9)
!132 = !DILocalVariable(name: "len", scope: !129, file: !1, line: 153, type: !9)
!133 = !DILocation(line: 146, column: 9, scope: !134)
!134 = distinct !DISubprogram(name: "InitTracker.merge_branch", linkageName: "InitTracker.merge_branch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136, !137}
!136 = !DILocalVariable(name: "cur_names", scope: !134, file: !1, line: 145, type: !9)
!137 = !DILocalVariable(name: "cur_states", scope: !134, file: !1, line: 146, type: !9)
!138 = !DILocation(line: 152, column: 5, scope: !129)
!139 = !DILocation(line: 152, scope: !129)
!140 = !DILocation(line: 153, column: 5, scope: !129)
!141 = !DILocation(line: 153, scope: !129)
!142 = !DILocation(line: 154, column: 5, scope: !129)
!143 = !DILocation(line: 160, column: 5, scope: !129)
!144 = !DILocation(line: 156, column: 13, scope: !129)
!145 = !DILocation(line: 158, column: 11, scope: !129)
!146 = distinct !DISubprogram(name: "lookup_state", linkageName: "lookup_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149}
!148 = !DILocalVariable(name: "i", scope: !146, file: !1, line: 164, type: !9)
!149 = !DILocalVariable(name: "len", scope: !146, file: !1, line: 165, type: !9)
!150 = !DILocation(line: 164, column: 5, scope: !146)
!151 = !DILocation(line: 164, scope: !146)
!152 = !DILocation(line: 165, column: 5, scope: !146)
!153 = !DILocation(line: 165, scope: !146)
!154 = !DILocation(line: 166, column: 5, scope: !146)
!155 = !DILocation(line: 172, column: 5, scope: !146)
!156 = !DILocation(line: 168, column: 13, scope: !146)
!157 = !DILocation(line: 170, column: 11, scope: !146)
!158 = distinct !DISubprogram(name: "merge_two_states", linkageName: "merge_two_states", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 178, column: 9, scope: !158)
!160 = !DILocation(line: 177, column: 36, scope: !158)
!161 = !DILocation(line: 181, column: 9, scope: !158)
!162 = !DILocation(line: 187, column: 9, scope: !158)
!163 = !DILocation(line: 184, column: 36, scope: !158)
!164 = !DILocation(line: 185, column: 30, scope: !158)
!165 = !DILocation(line: 186, column: 38, scope: !158)
!166 = !DILocation(line: 190, column: 32, scope: !158)
!167 = !DILocation(line: 191, column: 26, scope: !158)
!168 = !DILocation(line: 192, column: 34, scope: !158)
!169 = !DILocation(line: 193, column: 5, scope: !158)
!170 = !DILocation(line: 145, column: 9, scope: !134)
!171 = !DILocation(line: 145, scope: !134)
!172 = !DILocation(line: 146, scope: !134)
!173 = distinct !DISubprogram(name: "is_undefined_expr", linkageName: "is_undefined_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!174 = !DILocation(line: 201, column: 16, scope: !173)
!175 = !DILocation(line: 199, column: 13, scope: !173)
!176 = distinct !DISubprogram(name: "Checker.check_init", linkageName: "Checker.check_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178}
!178 = !DILocalVariable(name: "tracker", scope: !176, file: !1, line: 208, type: !9)
!179 = !DILocation(line: 208, column: 9, scope: !176)
!180 = !DILocation(line: 208, scope: !176)
!181 = distinct !DISubprogram(name: "Checker.check_init_block", linkageName: "Checker.check_init_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183}
!183 = !DILocalVariable(name: "s", scope: !181, file: !1, line: 214, type: !9)
!184 = !DILocation(line: 213, column: 9, scope: !181)
!185 = !DILocation(line: 214, column: 13, scope: !181)
!186 = !DILocation(line: 214, scope: !181)
!187 = distinct !DISubprogram(name: "Checker.check_init_stmt", linkageName: "Checker.check_init_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189, !190, !191, !192, !193}
!189 = !DILocalVariable(name: "iter_expr", scope: !187, file: !1, line: 264, type: !9)
!190 = !DILocalVariable(name: "r_start", scope: !187, file: !1, line: 271, type: !9)
!191 = !DILocalVariable(name: "r_end", scope: !187, file: !1, line: 272, type: !9)
!192 = !DILocalVariable(name: "saved_names", scope: !187, file: !1, line: 283, type: !9)
!193 = !DILocalVariable(name: "saved_states", scope: !187, file: !1, line: 284, type: !9)
!194 = !DILocation(line: 284, column: 17, scope: !187)
!195 = !DILocation(line: 264, column: 25, scope: !187)
!196 = !DILocation(line: 264, scope: !187)
!197 = !DILocation(line: 272, column: 25, scope: !187)
!198 = !DILocation(line: 271, column: 25, scope: !187)
!199 = !DILocation(line: 271, scope: !187)
!200 = !DILocation(line: 272, scope: !187)
!201 = !DILocation(line: 283, column: 17, scope: !187)
!202 = !DILocation(line: 283, scope: !187)
!203 = !DILocation(line: 284, scope: !187)
!204 = distinct !DISubprogram(name: "Checker.check_init_expr", linkageName: "Checker.check_init_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225, !226, !227, !228, !229, !230, !231, !232}
!206 = !DILocalVariable(name: "state", scope: !204, file: !1, line: 299, type: !9)
!207 = !DILocalVariable(name: "exprs", scope: !204, file: !1, line: 314, type: !9)
!208 = !DILocalVariable(name: "n", scope: !204, file: !1, line: 315, type: !9)
!209 = !DILocalVariable(name: "i", scope: !204, file: !1, line: 316, type: !9)
!210 = !DILocalVariable(name: "e2", scope: !204, file: !1, line: 318, type: !9)
!211 = !DILocalVariable(name: "arg", scope: !204, file: !1, line: 334, type: !9)
!212 = !DILocalVariable(name: "pre_names", scope: !204, file: !1, line: 358, type: !9)
!213 = !DILocalVariable(name: "pre_states", scope: !204, file: !1, line: 359, type: !9)
!214 = !DILocalVariable(name: "then_names", scope: !204, file: !1, line: 362, type: !9)
!215 = !DILocalVariable(name: "then_states", scope: !204, file: !1, line: 363, type: !9)
!216 = !DILocalVariable(name: "else_names", scope: !204, file: !1, line: 374, type: !9)
!217 = !DILocalVariable(name: "else_states", scope: !204, file: !1, line: 375, type: !9)
!218 = !DILocalVariable(name: "pre_names", scope: !204, file: !1, line: 380, type: !9)
!219 = !DILocalVariable(name: "pre_states", scope: !204, file: !1, line: 381, type: !9)
!220 = !DILocalVariable(name: "arm_count", scope: !204, file: !1, line: 382, type: !9)
!221 = !DILocalVariable(name: "accum_names", scope: !204, file: !1, line: 383, type: !9)
!222 = !DILocalVariable(name: "accum_states", scope: !204, file: !1, line: 384, type: !9)
!223 = !DILocalVariable(name: "arm_pat", scope: !204, file: !1, line: 389, type: !9)
!224 = !DILocalVariable(name: "arm_body", scope: !204, file: !1, line: 390, type: !9)
!225 = !DILocalVariable(name: "arm_names", scope: !204, file: !1, line: 393, type: !9)
!226 = !DILocalVariable(name: "arm_states", scope: !204, file: !1, line: 394, type: !9)
!227 = !DILocalVariable(name: "has_wildcard", scope: !204, file: !1, line: 409, type: !9)
!228 = !DILocalVariable(name: "arm_pat", scope: !204, file: !1, line: 411, type: !9)
!229 = !DILocalVariable(name: "body", scope: !204, file: !1, line: 439, type: !9)
!230 = !DILocalVariable(name: "fval", scope: !204, file: !1, line: 455, type: !9)
!231 = !DILocalVariable(name: "elem", scope: !204, file: !1, line: 465, type: !9)
!232 = !DILocalVariable(name: "inner", scope: !204, file: !1, line: 481, type: !9)
!233 = !DILocation(line: 481, column: 17, scope: !204)
!234 = !DILocation(line: 299, column: 17, scope: !204)
!235 = !DILocation(line: 298, column: 45, scope: !204)
!236 = !DILocation(line: 299, scope: !204)
!237 = !DILocation(line: 314, column: 17, scope: !204)
!238 = !DILocation(line: 314, scope: !204)
!239 = !DILocation(line: 315, column: 17, scope: !204)
!240 = !DILocation(line: 315, scope: !204)
!241 = !DILocation(line: 316, column: 17, scope: !204)
!242 = !DILocation(line: 316, scope: !204)
!243 = !DILocation(line: 317, column: 17, scope: !204)
!244 = !DILocation(line: 320, column: 23, scope: !204)
!245 = !DILocation(line: 318, column: 21, scope: !204)
!246 = !DILocation(line: 318, scope: !204)
!247 = !DILocation(line: 333, column: 17, scope: !204)
!248 = !DILocation(line: 334, column: 21, scope: !204)
!249 = !DILocation(line: 334, scope: !204)
!250 = !DILocation(line: 358, column: 17, scope: !204)
!251 = !DILocation(line: 358, scope: !204)
!252 = !DILocation(line: 359, column: 17, scope: !204)
!253 = !DILocation(line: 359, scope: !204)
!254 = !DILocation(line: 362, column: 17, scope: !204)
!255 = !DILocation(line: 362, scope: !204)
!256 = !DILocation(line: 363, column: 17, scope: !204)
!257 = !DILocation(line: 363, scope: !204)
!258 = !DILocation(line: 375, column: 17, scope: !204)
!259 = !DILocation(line: 374, column: 17, scope: !204)
!260 = !DILocation(line: 374, scope: !204)
!261 = !DILocation(line: 375, scope: !204)
!262 = !DILocation(line: 380, column: 17, scope: !204)
!263 = !DILocation(line: 380, scope: !204)
!264 = !DILocation(line: 381, column: 17, scope: !204)
!265 = !DILocation(line: 381, scope: !204)
!266 = !DILocation(line: 382, column: 17, scope: !204)
!267 = !DILocation(line: 382, scope: !204)
!268 = !DILocation(line: 383, column: 17, scope: !204)
!269 = !DILocation(line: 383, scope: !204)
!270 = !DILocation(line: 384, column: 17, scope: !204)
!271 = !DILocation(line: 384, scope: !204)
!272 = !DILocation(line: 386, column: 17, scope: !204)
!273 = !DILocation(line: 428, column: 38, scope: !204)
!274 = !DILocation(line: 389, column: 21, scope: !204)
!275 = !DILocation(line: 389, scope: !204)
!276 = !DILocation(line: 390, column: 21, scope: !204)
!277 = !DILocation(line: 390, scope: !204)
!278 = !DILocation(line: 393, column: 21, scope: !204)
!279 = !DILocation(line: 393, scope: !204)
!280 = !DILocation(line: 394, column: 21, scope: !204)
!281 = !DILocation(line: 394, scope: !204)
!282 = !DILocation(line: 404, column: 31, scope: !204)
!283 = !DILocation(line: 409, column: 17, scope: !204)
!284 = !DILocation(line: 409, scope: !204)
!285 = !DILocation(line: 410, column: 17, scope: !204)
!286 = !DILocation(line: 396, column: 37, scope: !204)
!287 = !DILocation(line: 397, column: 38, scope: !204)
!288 = !DILocation(line: 401, column: 37, scope: !204)
!289 = !DILocation(line: 402, column: 38, scope: !204)
!290 = !DILocation(line: 411, column: 21, scope: !204)
!291 = !DILocation(line: 411, scope: !204)
!292 = !DILocation(line: 415, column: 46, scope: !204)
!293 = !DILocation(line: 427, column: 37, scope: !204)
!294 = !DILocation(line: 439, column: 17, scope: !204)
!295 = !DILocation(line: 439, scope: !204)
!296 = !DILocation(line: 454, column: 17, scope: !204)
!297 = !DILocation(line: 455, column: 21, scope: !204)
!298 = !DILocation(line: 455, scope: !204)
!299 = !DILocation(line: 464, column: 17, scope: !204)
!300 = !DILocation(line: 465, column: 21, scope: !204)
!301 = !DILocation(line: 465, scope: !204)
!302 = !DILocation(line: 481, scope: !204)

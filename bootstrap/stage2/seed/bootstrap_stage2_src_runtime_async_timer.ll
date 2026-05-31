; ModuleID = 'bootstrap/stage2/src/runtime/async/timer.vl'
source_filename = "bootstrap/stage2/src/runtime/async/timer.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ORD_RELAXED = constant i64 0
@HEAP_OFF_ENTRIES = constant i64 0
@HEAP_OFF_CAPACITY = constant i64 8
@HEAP_OFF_LEN = constant i64 16
@HEAP_OFF_EXEC = constant i64 24
@HEAP_HEADER_SIZE = constant i64 32
@ENTRY_SIZE = constant i64 24
@ENTRY_OFF_DEADLINE = constant i64 0
@ENTRY_OFF_TASK_ID = constant i64 8
@ENTRY_OFF_ACTIVE = constant i64 16

declare i64 @calloc(i64, i64)

declare i64 @exec_v2_wake(i64, i64)

declare i64 @__vela_atomic_load_u64(i64, i64)

declare i64 @__vela_atomic_store_u64(i64, i64, i64)

define internal i64 @mem_load(i64 %0) !dbg !2 {
entry:
  %ptr = alloca i64, align 8
  store i64 %0, ptr %ptr, align 8
  %ptr1 = load i64, ptr %ptr, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_atomic_load_u64(i64 %ptr1, i64 0), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @mem_store(i64 %0, i64 %1) !dbg !10 {
entry:
  %ptr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ptr, align 8, !dbg !5
  %val = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %val, align 8, !dbg !5
  %ptr1 = load i64, ptr %ptr, align 8, !dbg !5, !tbaa !6
  %val2 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_atomic_store_u64(i64 %ptr1, i64 %val2, i64 0), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @timer_entry_addr(i64 %0, i64 %1) !dbg !11 {
entry:
  %heap = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %heap, align 8, !dbg !5
  %index = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %index, align 8, !dbg !5
  %heap1 = load i64, ptr %heap, align 8, !dbg !15, !tbaa !6
  %add = add i64 %heap1, 0, !dbg !15
  %call = call i64 @mem_load(i64 %add), !dbg !15
  %entries = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %entries, align 8, !dbg !15
    #dbg_declare(ptr %entries, !13, !DIExpression(), !16)
  %index2 = load i64, ptr %index, align 8, !dbg !17, !tbaa !6
  %mul = mul i64 %index2, 24, !dbg !17
  %add3 = add i64 %call, %mul, !dbg !17
  ret i64 %add3, !dbg !17
}

define internal i64 @timer_swap(i64 %0, i64 %1, i64 %2) !dbg !18 {
entry:
  %heap = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %heap, align 8, !dbg !17
  %i = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %i, align 8, !dbg !17
  %j = alloca i64, align 8, !dbg !17
  store i64 %2, ptr %j, align 8, !dbg !17
  %heap1 = load i64, ptr %heap, align 8, !dbg !28, !tbaa !6
  %i2 = load i64, ptr %i, align 8, !dbg !28, !tbaa !6
  %call = call i64 @timer_entry_addr(i64 %heap1, i64 %i2), !dbg !28
  %a = alloca i64, align 8, !dbg !28
  store i64 %call, ptr %a, align 8, !dbg !28
    #dbg_declare(ptr %a, !20, !DIExpression(), !29)
  %heap3 = load i64, ptr %heap, align 8, !dbg !30, !tbaa !6
  %j4 = load i64, ptr %j, align 8, !dbg !30, !tbaa !6
  %call5 = call i64 @timer_entry_addr(i64 %heap3, i64 %j4), !dbg !30
  %b = alloca i64, align 8, !dbg !30
  store i64 %call5, ptr %b, align 8, !dbg !30
    #dbg_declare(ptr %b, !21, !DIExpression(), !31)
  %add = add i64 %call, 0, !dbg !32
  %call6 = call i64 @mem_load(i64 %add), !dbg !32
  %ad = alloca i64, align 8, !dbg !32
  store i64 %call6, ptr %ad, align 8, !dbg !32
    #dbg_declare(ptr %ad, !22, !DIExpression(), !33)
  %add7 = add i64 %call5, 0, !dbg !34
  %call8 = call i64 @mem_load(i64 %add7), !dbg !34
  %bd = alloca i64, align 8, !dbg !34
  store i64 %call8, ptr %bd, align 8, !dbg !34
    #dbg_declare(ptr %bd, !23, !DIExpression(), !35)
  %add9 = add i64 %call, 0, !dbg !34
  %call10 = call i64 @mem_store(i64 %add9, i64 %call8), !dbg !34
  %add11 = add i64 %call5, 0, !dbg !34
  %call12 = call i64 @mem_store(i64 %add11, i64 %call6), !dbg !34
  %add13 = add i64 %call, 8, !dbg !36
  %call14 = call i64 @mem_load(i64 %add13), !dbg !36
  %at = alloca i64, align 8, !dbg !36
  store i64 %call14, ptr %at, align 8, !dbg !36
    #dbg_declare(ptr %at, !24, !DIExpression(), !37)
  %add15 = add i64 %call5, 8, !dbg !38
  %call16 = call i64 @mem_load(i64 %add15), !dbg !38
  %bt = alloca i64, align 8, !dbg !38
  store i64 %call16, ptr %bt, align 8, !dbg !38
    #dbg_declare(ptr %bt, !25, !DIExpression(), !39)
  %add17 = add i64 %call, 8, !dbg !38
  %call18 = call i64 @mem_store(i64 %add17, i64 %call16), !dbg !38
  %add19 = add i64 %call5, 8, !dbg !38
  %call20 = call i64 @mem_store(i64 %add19, i64 %call14), !dbg !38
  %add21 = add i64 %call, 16, !dbg !40
  %call22 = call i64 @mem_load(i64 %add21), !dbg !40
  %aa = alloca i64, align 8, !dbg !40
  store i64 %call22, ptr %aa, align 8, !dbg !40
    #dbg_declare(ptr %aa, !26, !DIExpression(), !41)
  %add23 = add i64 %call5, 16, !dbg !42
  %call24 = call i64 @mem_load(i64 %add23), !dbg !42
  %ba = alloca i64, align 8, !dbg !42
  store i64 %call24, ptr %ba, align 8, !dbg !42
    #dbg_declare(ptr %ba, !27, !DIExpression(), !43)
  %add25 = add i64 %call, 16, !dbg !42
  %call26 = call i64 @mem_store(i64 %add25, i64 %call24), !dbg !42
  %add27 = add i64 %call5, 16, !dbg !42
  %call28 = call i64 @mem_store(i64 %add27, i64 %call22), !dbg !42
  ret i64 %call28, !dbg !42
}

define internal i64 @timer_bubble_up(i64 %0, i64 %1) !dbg !44 {
entry:
  %heap = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %heap, align 8, !dbg !42
  %index = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %index, align 8, !dbg !42
  %i = alloca i64, align 8, !dbg !52
  %index1 = load i64, ptr %index, align 8, !dbg !52, !tbaa !6
  store i64 %index1, ptr %i, align 8, !dbg !52, !tbaa !6
    #dbg_declare(ptr %i, !46, !DIExpression(), !53)
  br label %while.cond, !dbg !54

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !54, !tbaa !6
  %gt = icmp sgt i64 %i2, 0, !dbg !54
  %gt.i64 = zext i1 %gt to i64, !dbg !54
  %cond = trunc i64 %gt.i64 to i1, !dbg !54
  br i1 %cond, label %while.body, label %while.end, !dbg !54

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !55, !tbaa !6
  %sub = sub i64 %i3, 1, !dbg !55
  %div = sdiv i64 %sub, 2, !dbg !55
  %parent = alloca i64, align 8, !dbg !55
  store i64 %div, ptr %parent, align 8, !dbg !55
    #dbg_declare(ptr %parent, !47, !DIExpression(), !56)
  %heap4 = load i64, ptr %heap, align 8, !dbg !57, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !57, !tbaa !6
  %call = call i64 @timer_entry_addr(i64 %heap4, i64 %i5), !dbg !57
  %i_addr = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %i_addr, align 8, !dbg !57
    #dbg_declare(ptr %i_addr, !48, !DIExpression(), !58)
  %heap6 = load i64, ptr %heap, align 8, !dbg !59, !tbaa !6
  %call7 = call i64 @timer_entry_addr(i64 %heap6, i64 %div), !dbg !59
  %p_addr = alloca i64, align 8, !dbg !59
  store i64 %call7, ptr %p_addr, align 8, !dbg !59
    #dbg_declare(ptr %p_addr, !49, !DIExpression(), !60)
  %add = add i64 %call, 0, !dbg !61
  %call8 = call i64 @mem_load(i64 %add), !dbg !61
  %i_deadline = alloca i64, align 8, !dbg !61
  store i64 %call8, ptr %i_deadline, align 8, !dbg !61
    #dbg_declare(ptr %i_deadline, !50, !DIExpression(), !62)
  %add9 = add i64 %call7, 0, !dbg !63
  %call10 = call i64 @mem_load(i64 %add9), !dbg !63
  %p_deadline = alloca i64, align 8, !dbg !63
  store i64 %call10, ptr %p_deadline, align 8, !dbg !63
    #dbg_declare(ptr %p_deadline, !51, !DIExpression(), !64)
  %lt = icmp slt i64 %call8, %call10, !dbg !63
  %lt.i64 = zext i1 %lt to i64, !dbg !63
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !63
  br i1 %cond11, label %then, label %else, !dbg !63

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !65

then:                                             ; preds = %while.body
  %heap12 = load i64, ptr %heap, align 8, !dbg !63, !tbaa !6
  %i13 = load i64, ptr %i, align 8, !dbg !63, !tbaa !6
  %call14 = call i64 @timer_swap(i64 %heap12, i64 %i13, i64 %div), !dbg !63
  store i64 %div, ptr %i, align 8, !dbg !66, !tbaa !6
  br label %merge, !dbg !66

else:                                             ; preds = %while.body
  ret i64 0, !dbg !65

merge:                                            ; preds = %then
  br label %while.cond, !dbg !65
}

define internal i64 @timer_sift_down(i64 %0, i64 %1) !dbg !67 {
entry:
  %heap = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %heap, align 8, !dbg !65
  %index = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %index, align 8, !dbg !65
  %heap1 = load i64, ptr %heap, align 8, !dbg !82, !tbaa !6
  %add = add i64 %heap1, 16, !dbg !82
  %call = call i64 @mem_load(i64 %add), !dbg !82
  %len = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %len, align 8, !dbg !82
    #dbg_declare(ptr %len, !69, !DIExpression(), !83)
  %i = alloca i64, align 8, !dbg !84
  %index2 = load i64, ptr %index, align 8, !dbg !84, !tbaa !6
  store i64 %index2, ptr %i, align 8, !dbg !84, !tbaa !6
    #dbg_declare(ptr %i, !70, !DIExpression(), !85)
  br label %while.cond, !dbg !86

while.cond:                                       ; preds = %merge55, %entry
  br i1 true, label %while.body, label %while.end, !dbg !86

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !87, !tbaa !6
  %mul = mul i64 2, %i3, !dbg !87
  %add4 = add i64 %mul, 1, !dbg !87
  %left = alloca i64, align 8, !dbg !87
  store i64 %add4, ptr %left, align 8, !dbg !87
    #dbg_declare(ptr %left, !71, !DIExpression(), !88)
  %i5 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %mul6 = mul i64 2, %i5, !dbg !89
  %add7 = add i64 %mul6, 2, !dbg !89
  %right = alloca i64, align 8, !dbg !89
  store i64 %add7, ptr %right, align 8, !dbg !89
    #dbg_declare(ptr %right, !72, !DIExpression(), !90)
  %smallest = alloca i64, align 8, !dbg !91
  %i8 = load i64, ptr %i, align 8, !dbg !91, !tbaa !6
  store i64 %i8, ptr %smallest, align 8, !dbg !91, !tbaa !6
    #dbg_declare(ptr %smallest, !73, !DIExpression(), !92)
  %lt = icmp slt i64 %add4, %call, !dbg !91
  %lt.i64 = zext i1 %lt to i64, !dbg !91
  %cond = trunc i64 %lt.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !93

then:                                             ; preds = %while.body
  %heap9 = load i64, ptr %heap, align 8, !dbg !94, !tbaa !6
  %smallest10 = load i64, ptr %smallest, align 8, !dbg !94, !tbaa !6
  %call11 = call i64 @timer_entry_addr(i64 %heap9, i64 %smallest10), !dbg !94
  %s_addr = alloca i64, align 8, !dbg !94
  store i64 %call11, ptr %s_addr, align 8, !dbg !94
    #dbg_declare(ptr %s_addr, !74, !DIExpression(), !95)
  %heap12 = load i64, ptr %heap, align 8, !dbg !96, !tbaa !6
  %call13 = call i64 @timer_entry_addr(i64 %heap12, i64 %add4), !dbg !96
  %l_addr = alloca i64, align 8, !dbg !96
  store i64 %call13, ptr %l_addr, align 8, !dbg !96
    #dbg_declare(ptr %l_addr, !75, !DIExpression(), !97)
  %add14 = add i64 %call11, 0, !dbg !98
  %call15 = call i64 @mem_load(i64 %add14), !dbg !98
  %sd = alloca i64, align 8, !dbg !98
  store i64 %call15, ptr %sd, align 8, !dbg !98
    #dbg_declare(ptr %sd, !76, !DIExpression(), !99)
  %add16 = add i64 %call13, 0, !dbg !100
  %call17 = call i64 @mem_load(i64 %add16), !dbg !100
  %ld = alloca i64, align 8, !dbg !100
  store i64 %call17, ptr %ld, align 8, !dbg !100
    #dbg_declare(ptr %ld, !77, !DIExpression(), !101)
  %lt18 = icmp slt i64 %call17, %call15, !dbg !100
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !100
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !100
  br i1 %cond20, label %then21, label %else22, !dbg !100

else:                                             ; preds = %while.body
  br label %merge, !dbg !102

merge:                                            ; preds = %else, %merge23
  %ifval24 = phi i64 [ %ifval, %merge23 ], [ 0, %else ], !dbg !102
  %lt25 = icmp slt i64 %add7, %call, !dbg !102
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !102
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !102
  br i1 %cond27, label %then28, label %else29, !dbg !102

then21:                                           ; preds = %then
  store i64 %add4, ptr %smallest, align 8, !dbg !102, !tbaa !6
  br label %merge23, !dbg !102

else22:                                           ; preds = %then
  br label %merge23, !dbg !102

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %add4, %then21 ], [ 0, %else22 ], !dbg !102
  br label %merge, !dbg !102

then28:                                           ; preds = %merge
  %heap31 = load i64, ptr %heap, align 8, !dbg !103, !tbaa !6
  %smallest32 = load i64, ptr %smallest, align 8, !dbg !103, !tbaa !6
  %call33 = call i64 @timer_entry_addr(i64 %heap31, i64 %smallest32), !dbg !103
  %s_addr34 = alloca i64, align 8, !dbg !103
  store i64 %call33, ptr %s_addr34, align 8, !dbg !103
    #dbg_declare(ptr %s_addr34, !78, !DIExpression(), !104)
  %heap35 = load i64, ptr %heap, align 8, !dbg !105, !tbaa !6
  %call36 = call i64 @timer_entry_addr(i64 %heap35, i64 %add7), !dbg !105
  %r_addr = alloca i64, align 8, !dbg !105
  store i64 %call36, ptr %r_addr, align 8, !dbg !105
    #dbg_declare(ptr %r_addr, !79, !DIExpression(), !106)
  %add37 = add i64 %call33, 0, !dbg !107
  %call38 = call i64 @mem_load(i64 %add37), !dbg !107
  %sd39 = alloca i64, align 8, !dbg !107
  store i64 %call38, ptr %sd39, align 8, !dbg !107
    #dbg_declare(ptr %sd39, !80, !DIExpression(), !108)
  %add40 = add i64 %call36, 0, !dbg !109
  %call41 = call i64 @mem_load(i64 %add40), !dbg !109
  %rd = alloca i64, align 8, !dbg !109
  store i64 %call41, ptr %rd, align 8, !dbg !109
    #dbg_declare(ptr %rd, !81, !DIExpression(), !110)
  %lt42 = icmp slt i64 %call41, %call38, !dbg !109
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !109
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !109
  br i1 %cond44, label %then45, label %else46, !dbg !109

else29:                                           ; preds = %merge
  br label %merge30, !dbg !111

merge30:                                          ; preds = %else29, %merge47
  %ifval49 = phi i64 [ %ifval48, %merge47 ], [ 0, %else29 ], !dbg !111
  %smallest50 = load i64, ptr %smallest, align 8, !dbg !111, !tbaa !6
  %i51 = load i64, ptr %i, align 8, !dbg !111, !tbaa !6
  %eq = icmp eq i64 %smallest50, %i51, !dbg !111
  %eq.i64 = zext i1 %eq to i64, !dbg !111
  %cond52 = trunc i64 %eq.i64 to i1, !dbg !111
  br i1 %cond52, label %then53, label %else54, !dbg !111

then45:                                           ; preds = %then28
  store i64 %add7, ptr %smallest, align 8, !dbg !111, !tbaa !6
  br label %merge47, !dbg !111

else46:                                           ; preds = %then28
  br label %merge47, !dbg !111

merge47:                                          ; preds = %else46, %then45
  %ifval48 = phi i64 [ %add7, %then45 ], [ 0, %else46 ], !dbg !111
  br label %merge30, !dbg !111

then53:                                           ; preds = %merge30
  ret i64 0, !dbg !112

else54:                                           ; preds = %merge30
  br label %merge55, !dbg !112

merge55:                                          ; preds = %else54
  %heap56 = load i64, ptr %heap, align 8, !dbg !112, !tbaa !6
  %i57 = load i64, ptr %i, align 8, !dbg !112, !tbaa !6
  %smallest58 = load i64, ptr %smallest, align 8, !dbg !112, !tbaa !6
  %call59 = call i64 @timer_swap(i64 %heap56, i64 %i57, i64 %smallest58), !dbg !112
  %smallest60 = load i64, ptr %smallest, align 8, !dbg !93, !tbaa !6
  store i64 %smallest60, ptr %i, align 8, !dbg !93, !tbaa !6
  br label %while.cond, !dbg !93
}

define i64 @timer_heap_new(i64 %0, i64 %1) !dbg !113 {
entry:
  %capacity = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %capacity, align 8, !dbg !93
  %exec = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %exec, align 8, !dbg !93
  %call = call i64 @calloc(i64 1, i64 32), !dbg !117
  %heap = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %heap, align 8, !dbg !117
    #dbg_declare(ptr %heap, !115, !DIExpression(), !118)
  %eq = icmp eq i64 %call, 0, !dbg !117
  %eq.i64 = zext i1 %eq to i64, !dbg !117
  %cond = trunc i64 %eq.i64 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  ret i64 0, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !120, !tbaa !6
  %call2 = call i64 @calloc(i64 %capacity1, i64 24), !dbg !120
  %entries = alloca i64, align 8, !dbg !120
  store i64 %call2, ptr %entries, align 8, !dbg !120
    #dbg_declare(ptr %entries, !116, !DIExpression(), !121)
  %eq3 = icmp eq i64 %call2, 0, !dbg !120
  %eq.i644 = zext i1 %eq3 to i64, !dbg !120
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !120
  br i1 %cond5, label %then6, label %else7, !dbg !120

then6:                                            ; preds = %merge
  ret i64 0, !dbg !122

else7:                                            ; preds = %merge
  br label %merge8, !dbg !122

merge8:                                           ; preds = %else7
  %add = add i64 %call, 0, !dbg !122
  %call9 = call i64 @mem_store(i64 %add, i64 %call2), !dbg !122
  %add10 = add i64 %call, 8, !dbg !122
  %capacity11 = load i64, ptr %capacity, align 8, !dbg !122, !tbaa !6
  %call12 = call i64 @mem_store(i64 %add10, i64 %capacity11), !dbg !122
  %add13 = add i64 %call, 16, !dbg !122
  %call14 = call i64 @mem_store(i64 %add13, i64 0), !dbg !122
  %add15 = add i64 %call, 24, !dbg !122
  %exec16 = load i64, ptr %exec, align 8, !dbg !122, !tbaa !6
  %call17 = call i64 @mem_store(i64 %add15, i64 %exec16), !dbg !122
  ret i64 %call, !dbg !123
}

define i64 @timer_register(i64 %0, i64 %1, i64 %2) !dbg !124 {
entry:
  %heap = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %heap, align 8, !dbg !123
  %deadline = alloca i64, align 8, !dbg !123
  store i64 %1, ptr %deadline, align 8, !dbg !123
  %task_id = alloca i64, align 8, !dbg !123
  store i64 %2, ptr %task_id, align 8, !dbg !123
  %heap1 = load i64, ptr %heap, align 8, !dbg !129, !tbaa !6
  %add = add i64 %heap1, 16, !dbg !129
  %call = call i64 @mem_load(i64 %add), !dbg !129
  %len = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %len, align 8, !dbg !129
    #dbg_declare(ptr %len, !126, !DIExpression(), !130)
  %heap2 = load i64, ptr %heap, align 8, !dbg !131, !tbaa !6
  %add3 = add i64 %heap2, 8, !dbg !131
  %call4 = call i64 @mem_load(i64 %add3), !dbg !131
  %cap = alloca i64, align 8, !dbg !131
  store i64 %call4, ptr %cap, align 8, !dbg !131
    #dbg_declare(ptr %cap, !127, !DIExpression(), !132)
  %ge = icmp sge i64 %call, %call4, !dbg !131
  %ge.i64 = zext i1 %ge to i64, !dbg !131
  %cond = trunc i64 %ge.i64 to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

then:                                             ; preds = %entry
  ret i64 -1, !dbg !133

else:                                             ; preds = %entry
  br label %merge, !dbg !133

merge:                                            ; preds = %else
  %heap5 = load i64, ptr %heap, align 8, !dbg !134, !tbaa !6
  %call6 = call i64 @timer_entry_addr(i64 %heap5, i64 %call), !dbg !134
  %addr = alloca i64, align 8, !dbg !134
  store i64 %call6, ptr %addr, align 8, !dbg !134
    #dbg_declare(ptr %addr, !128, !DIExpression(), !135)
  %add7 = add i64 %call6, 0, !dbg !134
  %deadline8 = load i64, ptr %deadline, align 8, !dbg !134, !tbaa !6
  %call9 = call i64 @mem_store(i64 %add7, i64 %deadline8), !dbg !134
  %add10 = add i64 %call6, 8, !dbg !134
  %task_id11 = load i64, ptr %task_id, align 8, !dbg !134, !tbaa !6
  %call12 = call i64 @mem_store(i64 %add10, i64 %task_id11), !dbg !134
  %add13 = add i64 %call6, 16, !dbg !134
  %call14 = call i64 @mem_store(i64 %add13, i64 1), !dbg !134
  %heap15 = load i64, ptr %heap, align 8, !dbg !134, !tbaa !6
  %add16 = add i64 %heap15, 16, !dbg !134
  %add17 = add i64 %call, 1, !dbg !134
  %call18 = call i64 @mem_store(i64 %add16, i64 %add17), !dbg !134
  %heap19 = load i64, ptr %heap, align 8, !dbg !134, !tbaa !6
  %call20 = call i64 @timer_bubble_up(i64 %heap19, i64 %call), !dbg !134
  ret i64 %call, !dbg !136
}

define i64 @timer_cancel(i64 %0, i64 %1) !dbg !137 {
entry:
  %heap = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %heap, align 8, !dbg !136
  %task_id = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %task_id, align 8, !dbg !136
  %heap1 = load i64, ptr %heap, align 8, !dbg !144, !tbaa !6
  %add = add i64 %heap1, 16, !dbg !144
  %call = call i64 @mem_load(i64 %add), !dbg !144
  %len = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %len, align 8, !dbg !144
    #dbg_declare(ptr %len, !139, !DIExpression(), !145)
  %i = alloca i64, align 8, !dbg !146
  store i64 0, ptr %i, align 8, !dbg !146, !tbaa !6
    #dbg_declare(ptr %i, !140, !DIExpression(), !147)
  br label %while.cond, !dbg !148

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !148, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !148
  %lt.i64 = zext i1 %lt to i64, !dbg !148
  %cond = trunc i64 %lt.i64 to i1, !dbg !148
  br i1 %cond, label %while.body, label %while.end, !dbg !148

while.body:                                       ; preds = %while.cond
  %heap3 = load i64, ptr %heap, align 8, !dbg !149, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !149, !tbaa !6
  %call5 = call i64 @timer_entry_addr(i64 %heap3, i64 %i4), !dbg !149
  %addr = alloca i64, align 8, !dbg !149
  store i64 %call5, ptr %addr, align 8, !dbg !149
    #dbg_declare(ptr %addr, !141, !DIExpression(), !150)
  %add6 = add i64 %call5, 8, !dbg !151
  %call7 = call i64 @mem_load(i64 %add6), !dbg !151
  %tid = alloca i64, align 8, !dbg !151
  store i64 %call7, ptr %tid, align 8, !dbg !151
    #dbg_declare(ptr %tid, !142, !DIExpression(), !152)
  %add8 = add i64 %call5, 16, !dbg !153
  %call9 = call i64 @mem_load(i64 %add8), !dbg !153
  %active = alloca i64, align 8, !dbg !153
  store i64 %call9, ptr %active, align 8, !dbg !153
    #dbg_declare(ptr %active, !143, !DIExpression(), !154)
  %task_id10 = load i64, ptr %task_id, align 8, !dbg !153, !tbaa !6
  %eq = icmp eq i64 %call7, %task_id10, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !153
  br i1 %cond11, label %then, label %else, !dbg !153

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !155

then:                                             ; preds = %while.body
  %eq12 = icmp eq i64 %call9, 1, !dbg !153
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !153
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !153
  br i1 %cond14, label %then15, label %else16, !dbg !153

else:                                             ; preds = %while.body
  br label %merge, !dbg !156

merge:                                            ; preds = %else, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 0, %else ], !dbg !156
  %i20 = load i64, ptr %i, align 8, !dbg !155, !tbaa !6
  %add21 = add i64 %i20, 1, !dbg !155
  store i64 %add21, ptr %i, align 8, !dbg !155, !tbaa !6
  br label %while.cond, !dbg !155

then15:                                           ; preds = %then
  %add18 = add i64 %call5, 16, !dbg !153
  %call19 = call i64 @mem_store(i64 %add18, i64 0), !dbg !153
  ret i64 0, !dbg !156

else16:                                           ; preds = %then
  br label %merge17, !dbg !156

merge17:                                          ; preds = %else16
  br label %merge, !dbg !156
}

define i64 @timer_advance(i64 %0, i64 %1) !dbg !157 {
entry:
  %heap = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %heap, align 8, !dbg !155
  %now = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %now, align 8, !dbg !155
  %fired = alloca i64, align 8, !dbg !168
  store i64 0, ptr %fired, align 8, !dbg !168, !tbaa !6
    #dbg_declare(ptr %fired, !159, !DIExpression(), !169)
  %heap1 = load i64, ptr %heap, align 8, !dbg !170, !tbaa !6
  %add = add i64 %heap1, 24, !dbg !170
  %call = call i64 @mem_load(i64 %add), !dbg !170
  %exec = alloca i64, align 8, !dbg !170
  store i64 %call, ptr %exec, align 8, !dbg !170
    #dbg_declare(ptr %exec, !160, !DIExpression(), !171)
  br label %while.cond, !dbg !172

while.cond:                                       ; preds = %merge57, %entry
  br i1 true, label %while.body, label %while.end, !dbg !172

while.body:                                       ; preds = %while.cond
  %heap2 = load i64, ptr %heap, align 8, !dbg !173, !tbaa !6
  %add3 = add i64 %heap2, 16, !dbg !173
  %call4 = call i64 @mem_load(i64 %add3), !dbg !173
  %len = alloca i64, align 8, !dbg !173
  store i64 %call4, ptr %len, align 8, !dbg !173
    #dbg_declare(ptr %len, !161, !DIExpression(), !174)
  %eq = icmp eq i64 %call4, 0, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %cond = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

while.end:                                        ; preds = %while.cond
  %fired67 = load i64, ptr %fired, align 8, !dbg !175, !tbaa !6
  ret i64 %fired67, !dbg !175

then:                                             ; preds = %while.body
  %fired5 = load i64, ptr %fired, align 8, !dbg !176, !tbaa !6
  ret i64 %fired5, !dbg !176

else:                                             ; preds = %while.body
  br label %merge, !dbg !176

merge:                                            ; preds = %else
  %heap6 = load i64, ptr %heap, align 8, !dbg !177, !tbaa !6
  %call7 = call i64 @timer_entry_addr(i64 %heap6, i64 0), !dbg !177
  %root = alloca i64, align 8, !dbg !177
  store i64 %call7, ptr %root, align 8, !dbg !177
    #dbg_declare(ptr %root, !162, !DIExpression(), !178)
  %add8 = add i64 %call7, 0, !dbg !179
  %call9 = call i64 @mem_load(i64 %add8), !dbg !179
  %deadline = alloca i64, align 8, !dbg !179
  store i64 %call9, ptr %deadline, align 8, !dbg !179
    #dbg_declare(ptr %deadline, !163, !DIExpression(), !180)
  %now10 = load i64, ptr %now, align 8, !dbg !179, !tbaa !6
  %gt = icmp sgt i64 %call9, %now10, !dbg !179
  %gt.i64 = zext i1 %gt to i64, !dbg !179
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !179
  br i1 %cond11, label %then12, label %else13, !dbg !179

then12:                                           ; preds = %merge
  %fired15 = load i64, ptr %fired, align 8, !dbg !181, !tbaa !6
  ret i64 %fired15, !dbg !181

else13:                                           ; preds = %merge
  br label %merge14, !dbg !181

merge14:                                          ; preds = %else13
  %add16 = add i64 %call7, 8, !dbg !182
  %call17 = call i64 @mem_load(i64 %add16), !dbg !182
  %task_id = alloca i64, align 8, !dbg !182
  store i64 %call17, ptr %task_id, align 8, !dbg !182
    #dbg_declare(ptr %task_id, !164, !DIExpression(), !183)
  %add18 = add i64 %call7, 16, !dbg !184
  %call19 = call i64 @mem_load(i64 %add18), !dbg !184
  %active = alloca i64, align 8, !dbg !184
  store i64 %call19, ptr %active, align 8, !dbg !184
    #dbg_declare(ptr %active, !165, !DIExpression(), !185)
  %sub = sub i64 %call4, 1, !dbg !186
  %new_len = alloca i64, align 8, !dbg !186
  store i64 %sub, ptr %new_len, align 8, !dbg !186
    #dbg_declare(ptr %new_len, !166, !DIExpression(), !187)
  %gt20 = icmp sgt i64 %sub, 0, !dbg !186
  %gt.i6421 = zext i1 %gt20 to i64, !dbg !186
  %cond22 = trunc i64 %gt.i6421 to i1, !dbg !186
  br i1 %cond22, label %then23, label %else24, !dbg !186

then23:                                           ; preds = %merge14
  %heap26 = load i64, ptr %heap, align 8, !dbg !188, !tbaa !6
  %call27 = call i64 @timer_entry_addr(i64 %heap26, i64 %sub), !dbg !188
  %last = alloca i64, align 8, !dbg !188
  store i64 %call27, ptr %last, align 8, !dbg !188
    #dbg_declare(ptr %last, !167, !DIExpression(), !189)
  %add28 = add i64 %call7, 0, !dbg !188
  %add29 = add i64 %call27, 0, !dbg !188
  %call30 = call i64 @mem_load(i64 %add29), !dbg !188
  %call31 = call i64 @mem_store(i64 %add28, i64 %call30), !dbg !188
  %add32 = add i64 %call7, 8, !dbg !188
  %add33 = add i64 %call27, 8, !dbg !188
  %call34 = call i64 @mem_load(i64 %add33), !dbg !188
  %call35 = call i64 @mem_store(i64 %add32, i64 %call34), !dbg !188
  %add36 = add i64 %call7, 16, !dbg !188
  %add37 = add i64 %call27, 16, !dbg !188
  %call38 = call i64 @mem_load(i64 %add37), !dbg !188
  %call39 = call i64 @mem_store(i64 %add36, i64 %call38), !dbg !188
  br label %merge25, !dbg !188

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !188

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call39, %then23 ], [ 0, %else24 ], !dbg !188
  %heap40 = load i64, ptr %heap, align 8, !dbg !188, !tbaa !6
  %add41 = add i64 %heap40, 16, !dbg !188
  %call42 = call i64 @mem_store(i64 %add41, i64 %sub), !dbg !188
  %gt43 = icmp sgt i64 %sub, 0, !dbg !188
  %gt.i6444 = zext i1 %gt43 to i64, !dbg !188
  %cond45 = trunc i64 %gt.i6444 to i1, !dbg !188
  br i1 %cond45, label %then46, label %else47, !dbg !188

then46:                                           ; preds = %merge25
  %heap49 = load i64, ptr %heap, align 8, !dbg !188, !tbaa !6
  %call50 = call i64 @timer_sift_down(i64 %heap49, i64 0), !dbg !188
  br label %merge48, !dbg !188

else47:                                           ; preds = %merge25
  br label %merge48, !dbg !188

merge48:                                          ; preds = %else47, %then46
  %ifval51 = phi i64 [ %call50, %then46 ], [ 0, %else47 ], !dbg !188
  %eq52 = icmp eq i64 %call19, 1, !dbg !188
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !188
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !188
  br i1 %cond54, label %then55, label %else56, !dbg !188

then55:                                           ; preds = %merge48
  %ne = icmp ne i64 %call, 0, !dbg !188
  %ne.i64 = zext i1 %ne to i64, !dbg !188
  %cond58 = trunc i64 %ne.i64 to i1, !dbg !188
  br i1 %cond58, label %then59, label %else60, !dbg !188

else56:                                           ; preds = %merge48
  br label %merge57, !dbg !190

merge57:                                          ; preds = %else56, %merge61
  %ifval66 = phi i64 [ %add65, %merge61 ], [ 0, %else56 ], !dbg !190
  br label %while.cond, !dbg !190

then59:                                           ; preds = %then55
  %call62 = call i64 @exec_v2_wake(i64 %call, i64 %call17), !dbg !188
  br label %merge61, !dbg !188

else60:                                           ; preds = %then55
  br label %merge61, !dbg !188

merge61:                                          ; preds = %else60, %then59
  %ifval63 = phi i64 [ %call62, %then59 ], [ 0, %else60 ], !dbg !188
  %fired64 = load i64, ptr %fired, align 8, !dbg !190, !tbaa !6
  %add65 = add i64 %fired64, 1, !dbg !190
  store i64 %add65, ptr %fired, align 8, !dbg !190, !tbaa !6
  br label %merge57, !dbg !190
}

define i64 @timer_peek_deadline(i64 %0) !dbg !191 {
entry:
  %heap = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %heap, align 8, !dbg !175
  %heap1 = load i64, ptr %heap, align 8, !dbg !195, !tbaa !6
  %add = add i64 %heap1, 16, !dbg !195
  %call = call i64 @mem_load(i64 %add), !dbg !195
  %len = alloca i64, align 8, !dbg !195
  store i64 %call, ptr %len, align 8, !dbg !195
    #dbg_declare(ptr %len, !193, !DIExpression(), !196)
  %eq = icmp eq i64 %call, 0, !dbg !195
  %eq.i64 = zext i1 %eq to i64, !dbg !195
  %cond = trunc i64 %eq.i64 to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %entry
  ret i64 0, !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %heap2 = load i64, ptr %heap, align 8, !dbg !198, !tbaa !6
  %call3 = call i64 @timer_entry_addr(i64 %heap2, i64 0), !dbg !198
  %root = alloca i64, align 8, !dbg !198
  store i64 %call3, ptr %root, align 8, !dbg !198
    #dbg_declare(ptr %root, !194, !DIExpression(), !199)
  %add4 = add i64 %call3, 0, !dbg !200
  %call5 = call i64 @mem_load(i64 %add4), !dbg !200
  ret i64 %call5, !dbg !200
}

define i64 @timer_len(i64 %0) !dbg !201 {
entry:
  %heap = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %heap, align 8, !dbg !200
  %heap1 = load i64, ptr %heap, align 8, !dbg !202, !tbaa !6
  %add = add i64 %heap1, 16, !dbg !202
  %call = call i64 @mem_load(i64 %add), !dbg !202
  ret i64 %call, !dbg !202
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/timer.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mem_load", linkageName: "mem_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 57, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "mem_store", linkageName: "mem_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "timer_entry_addr", linkageName: "timer_entry_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13}
!13 = !DILocalVariable(name: "entries", scope: !11, file: !1, line: 65, type: !14)
!14 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!15 = !DILocation(line: 65, column: 5, scope: !11)
!16 = !DILocation(line: 65, scope: !11)
!17 = !DILocation(line: 66, column: 5, scope: !11)
!18 = distinct !DISubprogram(name: "timer_swap", linkageName: "timer_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21, !22, !23, !24, !25, !26, !27}
!20 = !DILocalVariable(name: "a", scope: !18, file: !1, line: 70, type: !14)
!21 = !DILocalVariable(name: "b", scope: !18, file: !1, line: 71, type: !14)
!22 = !DILocalVariable(name: "ad", scope: !18, file: !1, line: 73, type: !14)
!23 = !DILocalVariable(name: "bd", scope: !18, file: !1, line: 74, type: !14)
!24 = !DILocalVariable(name: "at", scope: !18, file: !1, line: 78, type: !14)
!25 = !DILocalVariable(name: "bt", scope: !18, file: !1, line: 79, type: !14)
!26 = !DILocalVariable(name: "aa", scope: !18, file: !1, line: 83, type: !14)
!27 = !DILocalVariable(name: "ba", scope: !18, file: !1, line: 84, type: !14)
!28 = !DILocation(line: 70, column: 5, scope: !18)
!29 = !DILocation(line: 70, scope: !18)
!30 = !DILocation(line: 71, column: 5, scope: !18)
!31 = !DILocation(line: 71, scope: !18)
!32 = !DILocation(line: 73, column: 5, scope: !18)
!33 = !DILocation(line: 73, scope: !18)
!34 = !DILocation(line: 74, column: 5, scope: !18)
!35 = !DILocation(line: 74, scope: !18)
!36 = !DILocation(line: 78, column: 5, scope: !18)
!37 = !DILocation(line: 78, scope: !18)
!38 = !DILocation(line: 79, column: 5, scope: !18)
!39 = !DILocation(line: 79, scope: !18)
!40 = !DILocation(line: 83, column: 5, scope: !18)
!41 = !DILocation(line: 83, scope: !18)
!42 = !DILocation(line: 84, column: 5, scope: !18)
!43 = !DILocation(line: 84, scope: !18)
!44 = distinct !DISubprogram(name: "timer_bubble_up", linkageName: "timer_bubble_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48, !49, !50, !51}
!46 = !DILocalVariable(name: "i", scope: !44, file: !1, line: 90, type: !14)
!47 = !DILocalVariable(name: "parent", scope: !44, file: !1, line: 92, type: !14)
!48 = !DILocalVariable(name: "i_addr", scope: !44, file: !1, line: 93, type: !14)
!49 = !DILocalVariable(name: "p_addr", scope: !44, file: !1, line: 94, type: !14)
!50 = !DILocalVariable(name: "i_deadline", scope: !44, file: !1, line: 95, type: !14)
!51 = !DILocalVariable(name: "p_deadline", scope: !44, file: !1, line: 96, type: !14)
!52 = !DILocation(line: 90, column: 5, scope: !44)
!53 = !DILocation(line: 90, scope: !44)
!54 = !DILocation(line: 91, column: 5, scope: !44)
!55 = !DILocation(line: 92, column: 9, scope: !44)
!56 = !DILocation(line: 92, scope: !44)
!57 = !DILocation(line: 93, column: 9, scope: !44)
!58 = !DILocation(line: 93, scope: !44)
!59 = !DILocation(line: 94, column: 9, scope: !44)
!60 = !DILocation(line: 94, scope: !44)
!61 = !DILocation(line: 95, column: 9, scope: !44)
!62 = !DILocation(line: 95, scope: !44)
!63 = !DILocation(line: 96, column: 9, scope: !44)
!64 = !DILocation(line: 96, scope: !44)
!65 = !DILocation(line: 101, column: 13, scope: !44)
!66 = !DILocation(line: 99, column: 15, scope: !44)
!67 = distinct !DISubprogram(name: "timer_sift_down", linkageName: "timer_sift_down", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81}
!69 = !DILocalVariable(name: "len", scope: !67, file: !1, line: 107, type: !14)
!70 = !DILocalVariable(name: "i", scope: !67, file: !1, line: 108, type: !14)
!71 = !DILocalVariable(name: "left", scope: !67, file: !1, line: 110, type: !14)
!72 = !DILocalVariable(name: "right", scope: !67, file: !1, line: 111, type: !14)
!73 = !DILocalVariable(name: "smallest", scope: !67, file: !1, line: 112, type: !14)
!74 = !DILocalVariable(name: "s_addr", scope: !67, file: !1, line: 114, type: !14)
!75 = !DILocalVariable(name: "l_addr", scope: !67, file: !1, line: 115, type: !14)
!76 = !DILocalVariable(name: "sd", scope: !67, file: !1, line: 116, type: !14)
!77 = !DILocalVariable(name: "ld", scope: !67, file: !1, line: 117, type: !14)
!78 = !DILocalVariable(name: "s_addr", scope: !67, file: !1, line: 123, type: !14)
!79 = !DILocalVariable(name: "r_addr", scope: !67, file: !1, line: 124, type: !14)
!80 = !DILocalVariable(name: "sd", scope: !67, file: !1, line: 125, type: !14)
!81 = !DILocalVariable(name: "rd", scope: !67, file: !1, line: 126, type: !14)
!82 = !DILocation(line: 107, column: 5, scope: !67)
!83 = !DILocation(line: 107, scope: !67)
!84 = !DILocation(line: 108, column: 5, scope: !67)
!85 = !DILocation(line: 108, scope: !67)
!86 = !DILocation(line: 109, column: 5, scope: !67)
!87 = !DILocation(line: 110, column: 9, scope: !67)
!88 = !DILocation(line: 110, scope: !67)
!89 = !DILocation(line: 111, column: 9, scope: !67)
!90 = !DILocation(line: 111, scope: !67)
!91 = !DILocation(line: 112, column: 9, scope: !67)
!92 = !DILocation(line: 112, scope: !67)
!93 = !DILocation(line: 135, column: 11, scope: !67)
!94 = !DILocation(line: 114, column: 13, scope: !67)
!95 = !DILocation(line: 114, scope: !67)
!96 = !DILocation(line: 115, column: 13, scope: !67)
!97 = !DILocation(line: 115, scope: !67)
!98 = !DILocation(line: 116, column: 13, scope: !67)
!99 = !DILocation(line: 116, scope: !67)
!100 = !DILocation(line: 117, column: 13, scope: !67)
!101 = !DILocation(line: 117, scope: !67)
!102 = !DILocation(line: 119, column: 26, scope: !67)
!103 = !DILocation(line: 123, column: 13, scope: !67)
!104 = !DILocation(line: 123, scope: !67)
!105 = !DILocation(line: 124, column: 13, scope: !67)
!106 = !DILocation(line: 124, scope: !67)
!107 = !DILocation(line: 125, column: 13, scope: !67)
!108 = !DILocation(line: 125, scope: !67)
!109 = !DILocation(line: 126, column: 13, scope: !67)
!110 = !DILocation(line: 126, scope: !67)
!111 = !DILocation(line: 128, column: 26, scope: !67)
!112 = !DILocation(line: 132, column: 13, scope: !67)
!113 = distinct !DISubprogram(name: "timer_heap_new", linkageName: "timer_heap_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116}
!115 = !DILocalVariable(name: "heap", scope: !113, file: !1, line: 144, type: !14)
!116 = !DILocalVariable(name: "entries", scope: !113, file: !1, line: 148, type: !14)
!117 = !DILocation(line: 144, column: 5, scope: !113)
!118 = !DILocation(line: 144, scope: !113)
!119 = !DILocation(line: 146, column: 9, scope: !113)
!120 = !DILocation(line: 148, column: 5, scope: !113)
!121 = !DILocation(line: 148, scope: !113)
!122 = !DILocation(line: 150, column: 9, scope: !113)
!123 = !DILocation(line: 156, column: 5, scope: !113)
!124 = distinct !DISubprogram(name: "timer_register", linkageName: "timer_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127, !128}
!126 = !DILocalVariable(name: "len", scope: !124, file: !1, line: 160, type: !14)
!127 = !DILocalVariable(name: "cap", scope: !124, file: !1, line: 161, type: !14)
!128 = !DILocalVariable(name: "addr", scope: !124, file: !1, line: 165, type: !14)
!129 = !DILocation(line: 160, column: 5, scope: !124)
!130 = !DILocation(line: 160, scope: !124)
!131 = !DILocation(line: 161, column: 5, scope: !124)
!132 = !DILocation(line: 161, scope: !124)
!133 = !DILocation(line: 163, column: 9, scope: !124)
!134 = !DILocation(line: 165, column: 5, scope: !124)
!135 = !DILocation(line: 165, scope: !124)
!136 = !DILocation(line: 171, column: 5, scope: !124)
!137 = distinct !DISubprogram(name: "timer_cancel", linkageName: "timer_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141, !142, !143}
!139 = !DILocalVariable(name: "len", scope: !137, file: !1, line: 177, type: !14)
!140 = !DILocalVariable(name: "i", scope: !137, file: !1, line: 178, type: !14)
!141 = !DILocalVariable(name: "addr", scope: !137, file: !1, line: 180, type: !14)
!142 = !DILocalVariable(name: "tid", scope: !137, file: !1, line: 181, type: !14)
!143 = !DILocalVariable(name: "active", scope: !137, file: !1, line: 182, type: !14)
!144 = !DILocation(line: 177, column: 5, scope: !137)
!145 = !DILocation(line: 177, scope: !137)
!146 = !DILocation(line: 178, column: 5, scope: !137)
!147 = !DILocation(line: 178, scope: !137)
!148 = !DILocation(line: 179, column: 5, scope: !137)
!149 = !DILocation(line: 180, column: 9, scope: !137)
!150 = !DILocation(line: 180, scope: !137)
!151 = !DILocation(line: 181, column: 9, scope: !137)
!152 = !DILocation(line: 181, scope: !137)
!153 = !DILocation(line: 182, column: 9, scope: !137)
!154 = !DILocation(line: 182, scope: !137)
!155 = !DILocation(line: 189, column: 11, scope: !137)
!156 = !DILocation(line: 186, column: 17, scope: !137)
!157 = distinct !DISubprogram(name: "timer_advance", linkageName: "timer_advance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160, !161, !162, !163, !164, !165, !166, !167}
!159 = !DILocalVariable(name: "fired", scope: !157, file: !1, line: 194, type: !14)
!160 = !DILocalVariable(name: "exec", scope: !157, file: !1, line: 195, type: !14)
!161 = !DILocalVariable(name: "len", scope: !157, file: !1, line: 197, type: !14)
!162 = !DILocalVariable(name: "root", scope: !157, file: !1, line: 201, type: !14)
!163 = !DILocalVariable(name: "deadline", scope: !157, file: !1, line: 202, type: !14)
!164 = !DILocalVariable(name: "task_id", scope: !157, file: !1, line: 207, type: !14)
!165 = !DILocalVariable(name: "active", scope: !157, file: !1, line: 208, type: !14)
!166 = !DILocalVariable(name: "new_len", scope: !157, file: !1, line: 209, type: !14)
!167 = !DILocalVariable(name: "last", scope: !157, file: !1, line: 212, type: !14)
!168 = !DILocation(line: 194, column: 5, scope: !157)
!169 = !DILocation(line: 194, scope: !157)
!170 = !DILocation(line: 195, column: 5, scope: !157)
!171 = !DILocation(line: 195, scope: !157)
!172 = !DILocation(line: 196, column: 5, scope: !157)
!173 = !DILocation(line: 197, column: 9, scope: !157)
!174 = !DILocation(line: 197, scope: !157)
!175 = !DILocation(line: 228, column: 5, scope: !157)
!176 = !DILocation(line: 199, column: 13, scope: !157)
!177 = !DILocation(line: 201, column: 9, scope: !157)
!178 = !DILocation(line: 201, scope: !157)
!179 = !DILocation(line: 202, column: 9, scope: !157)
!180 = !DILocation(line: 202, scope: !157)
!181 = !DILocation(line: 204, column: 13, scope: !157)
!182 = !DILocation(line: 207, column: 9, scope: !157)
!183 = !DILocation(line: 207, scope: !157)
!184 = !DILocation(line: 208, column: 9, scope: !157)
!185 = !DILocation(line: 208, scope: !157)
!186 = !DILocation(line: 209, column: 9, scope: !157)
!187 = !DILocation(line: 209, scope: !157)
!188 = !DILocation(line: 212, column: 13, scope: !157)
!189 = !DILocation(line: 212, scope: !157)
!190 = !DILocation(line: 225, column: 19, scope: !157)
!191 = distinct !DISubprogram(name: "timer_peek_deadline", linkageName: "timer_peek_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !192)
!192 = !{!193, !194}
!193 = !DILocalVariable(name: "len", scope: !191, file: !1, line: 232, type: !14)
!194 = !DILocalVariable(name: "root", scope: !191, file: !1, line: 236, type: !14)
!195 = !DILocation(line: 232, column: 5, scope: !191)
!196 = !DILocation(line: 232, scope: !191)
!197 = !DILocation(line: 234, column: 9, scope: !191)
!198 = !DILocation(line: 236, column: 5, scope: !191)
!199 = !DILocation(line: 236, scope: !191)
!200 = !DILocation(line: 237, column: 5, scope: !191)
!201 = distinct !DISubprogram(name: "timer_len", linkageName: "timer_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!202 = !DILocation(line: 241, column: 5, scope: !201)

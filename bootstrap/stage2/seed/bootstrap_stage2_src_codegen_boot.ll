; ModuleID = 'bootstrap/stage2/src/codegen/boot.vl'
source_filename = "bootstrap/stage2/src/codegen/boot.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"stack\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mem_init\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mmu\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"cache\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"interrupts\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"runtime\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.7 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c".text.boot\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"boot function must have a name\00" }>
@.vstr.11 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"entry function must not require capabilities\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"naked function must specify a link section\00" }>
@.vstr.14 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"startup_priority must be non-negative\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"boot function must specify architecture\00" }>
@.vstr.17 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"provider missing implicit requires\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"boot sequence has no entry point\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"missing provider for capability \00" }>
@.vstr.24 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"cycle detected in boot capability graph\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"naked noreturn nounwind noinline section(\22\00" }>
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22)\00" }>
@.vstr.29 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"noreturn nounwind noinline section(\22\00" }>
@.vstr.30 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22)\00" }>
@.vstr.31 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"naked nounwind noinline\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".text\00" }>
@.vstr.34 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"memory region has non-positive length\00" }>
@.vstr.35 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"write-only memory region not allowed\00" }>
@.vstr.36 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"overlapping memory regions detected\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define i64 @BootCapability.CapStack() {
entry:
  ret i64 0
}

define i64 @BootCapability.CapMemInit() {
entry:
  ret i64 1
}

define i64 @BootCapability.CapMmu() {
entry:
  ret i64 2
}

define i64 @BootCapability.CapCache() {
entry:
  ret i64 3
}

define i64 @BootCapability.CapInterrupts() {
entry:
  ret i64 4
}

define i64 @BootCapability.CapRuntime() {
entry:
  ret i64 5
}

define i64 @boot_cap_id(i64 %0) !dbg !2 {
entry:
  %cap = alloca i64, align 8
  store i64 %0, ptr %cap, align 8
  %cap1 = load i64, ptr %cap, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %cap1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 99, !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !15

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !15
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !9
}

define i64 @boot_cap_name(i64 %0) !dbg !16 {
entry:
  %id = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %id, align 8, !dbg !10
  %id1 = load i64, ptr %id, align 8, !dbg !10, !tbaa !5
  %eq = icmp eq i64 %id1, 0, !dbg !10
  %eq.i64 = zext i1 %eq to i64, !dbg !10
  %cond = trunc i64 %eq.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !17, !tbaa !5
  %eq3 = icmp eq i64 %id2, 1, !dbg !17
  %eq.i644 = zext i1 %eq3 to i64, !dbg !17
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !17
  br i1 %cond5, label %then6, label %else7, !dbg !17

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !18

else7:                                            ; preds = %merge
  br label %merge8, !dbg !18

merge8:                                           ; preds = %else7
  %id9 = load i64, ptr %id, align 8, !dbg !18, !tbaa !5
  %eq10 = icmp eq i64 %id9, 2, !dbg !18
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !18
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !18
  br i1 %cond12, label %then13, label %else14, !dbg !18

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !19

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !19

merge15:                                          ; preds = %else14
  %id16 = load i64, ptr %id, align 8, !dbg !19, !tbaa !5
  %eq17 = icmp eq i64 %id16, 3, !dbg !19
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !19
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !19
  br i1 %cond19, label %then20, label %else21, !dbg !19

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !20

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !20

merge22:                                          ; preds = %else21
  %id23 = load i64, ptr %id, align 8, !dbg !20, !tbaa !5
  %eq24 = icmp eq i64 %id23, 4, !dbg !20
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !20
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !20
  br i1 %cond26, label %then27, label %else28, !dbg !20

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !21

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !21

merge29:                                          ; preds = %else28
  %id30 = load i64, ptr %id, align 8, !dbg !21, !tbaa !5
  %eq31 = icmp eq i64 %id30, 5, !dbg !21
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !21
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !21
  br i1 %cond33, label %then34, label %else35, !dbg !21

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !22

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !22

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !23
}

define i64 @boot_cap_count() !dbg !24 {
entry:
  ret i64 6, !dbg !25
}

define i64 @get_implicit_requires(i64 %0) !dbg !26 {
entry:
  %cap_id = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %cap_id, align 8, !dbg !25
  %d = alloca i64, align 8, !dbg !30
  %call = call i64 @List.new(), !dbg !30
  store i64 %call, ptr %d, align 8, !dbg !30, !tbaa !5
    #dbg_declare(ptr %d, !28, !DIExpression(), !31)
  %cap_id1 = load i64, ptr %cap_id, align 8, !dbg !30, !tbaa !5
  %eq = icmp eq i64 %cap_id1, 2, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  %d2 = load i64, ptr %d, align 8, !dbg !30, !tbaa !5
  %call3 = call i64 @List.push(i64 %d2, i64 0), !dbg !30
  br label %merge, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !30
  %cap_id4 = load i64, ptr %cap_id, align 8, !dbg !30, !tbaa !5
  %eq5 = icmp eq i64 %cap_id4, 3, !dbg !30
  %eq.i646 = zext i1 %eq5 to i64, !dbg !30
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !30
  br i1 %cond7, label %then8, label %else9, !dbg !30

then8:                                            ; preds = %merge
  %d11 = load i64, ptr %d, align 8, !dbg !30, !tbaa !5
  %call12 = call i64 @List.push(i64 %d11, i64 2), !dbg !30
  br label %merge10, !dbg !30

else9:                                            ; preds = %merge
  br label %merge10, !dbg !30

merge10:                                          ; preds = %else9, %then8
  %ifval13 = phi i64 [ %call12, %then8 ], [ 0, %else9 ], !dbg !30
  %cap_id14 = load i64, ptr %cap_id, align 8, !dbg !30, !tbaa !5
  %eq15 = icmp eq i64 %cap_id14, 5, !dbg !30
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !30
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !30
  br i1 %cond17, label %then18, label %else19, !dbg !30

then18:                                           ; preds = %merge10
  %d21 = load i64, ptr %d, align 8, !dbg !30, !tbaa !5
  %call22 = call i64 @List.push(i64 %d21, i64 0), !dbg !30
  br label %merge20, !dbg !30

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !30

merge20:                                          ; preds = %else19, %then18
  %ifval23 = phi i64 [ %call22, %then18 ], [ 0, %else19 ], !dbg !30
  %cap_id24 = load i64, ptr %cap_id, align 8, !dbg !30, !tbaa !5
  %eq25 = icmp eq i64 %cap_id24, 5, !dbg !30
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !30
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !30
  br i1 %cond27, label %then28, label %else29, !dbg !30

then28:                                           ; preds = %merge20
  %d31 = load i64, ptr %d, align 8, !dbg !30, !tbaa !5
  %call32 = call i64 @List.push(i64 %d31, i64 1), !dbg !30
  br label %merge30, !dbg !30

else29:                                           ; preds = %merge20
  br label %merge30, !dbg !30

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !30
  %d34 = load i64, ptr %d, align 8, !dbg !32, !tbaa !5
  ret i64 %d34, !dbg !32
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @list_has_i32(i64 %0, i64 %1) !dbg !33 {
entry:
  %list = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %list, align 8, !dbg !32
  %val = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %val, align 8, !dbg !32
  %list1 = load i64, ptr %list, align 8, !dbg !34, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %list1), !dbg !34
  %idx = alloca i64, align 8, !dbg !34
  store i64 0, ptr %idx, align 8, !dbg !34
  br label %for.cond, !dbg !34

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %idx, align 8, !dbg !34
  %cmp = icmp slt i64 %i, %tlen, !dbg !34
  br i1 %cmp, label %for.body, label %for.end, !dbg !34

for.body:                                         ; preds = %for.cond
  %list2 = load i64, ptr %list, align 8, !dbg !34, !tbaa !5
  %idx3 = load i64, ptr %idx, align 8, !dbg !34, !tbaa !5
  %tget = call i64 @__typed_list_get_4(i64 %list2, i64 %idx3), !dbg !34
  %val4 = load i64, ptr %val, align 8, !dbg !34, !tbaa !5
  %eq = icmp eq i64 %tget, %val4, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %idx, align 8, !dbg !35
  %i.next = add i64 %i.cur, 1, !dbg !35
  store i64 %i.next, ptr %idx, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !36

then:                                             ; preds = %for.body
  ret i64 1, !dbg !35

else:                                             ; preds = %for.body
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  br label %for.inc, !dbg !35
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_4(i64, i64)

define internal i64 @all_caps_available(i64 %0, i64 %1) !dbg !37 {
entry:
  %requires = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %requires, align 8, !dbg !36
  %available = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %available, align 8, !dbg !36
  %requires1 = load i64, ptr %requires, align 8, !dbg !38, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %requires1), !dbg !38
  %idx = alloca i64, align 8, !dbg !38
  store i64 0, ptr %idx, align 8, !dbg !38
  br label %for.cond, !dbg !38

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %idx, align 8, !dbg !38
  %cmp = icmp slt i64 %i, %tlen, !dbg !38
  br i1 %cmp, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  %available2 = load i64, ptr %available, align 8, !dbg !38, !tbaa !5
  %requires3 = load i64, ptr %requires, align 8, !dbg !38, !tbaa !5
  %idx4 = load i64, ptr %idx, align 8, !dbg !38, !tbaa !5
  %tget = call i64 @__typed_list_get_4(i64 %requires3, i64 %idx4), !dbg !38
  %call = call i64 @list_has_i32(i64 %available2, i64 %tget), !dbg !38
  %not.cmp = icmp eq i64 %call, 0, !dbg !38
  %not = zext i1 %not.cmp to i64, !dbg !38
  %cond = trunc i64 %not to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %idx, align 8, !dbg !39
  %i.next = add i64 %i.cur, 1, !dbg !39
  store i64 %i.next, ptr %idx, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !40

then:                                             ; preds = %for.body
  ret i64 0, !dbg !39

else:                                             ; preds = %for.body
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  br label %for.inc, !dbg !39
}

define internal i64 @mark_bool_at(i64 %0, i64 %1) !dbg !41 {
entry:
  %list = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %list, align 8, !dbg !40
  %pos = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %pos, align 8, !dbg !40
  %result = alloca i64, align 8, !dbg !45
  %call = call i64 @List.new(), !dbg !45
  store i64 %call, ptr %result, align 8, !dbg !45, !tbaa !5
    #dbg_declare(ptr %result, !43, !DIExpression(), !46)
  %k = alloca i64, align 8, !dbg !47
  store i64 0, ptr %k, align 8, !dbg !47, !tbaa !5
    #dbg_declare(ptr %k, !44, !DIExpression(), !48)
  %list1 = load i64, ptr %list, align 8, !dbg !49, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %list1), !dbg !49
  %iter = alloca i64, align 8, !dbg !49
  store i64 0, ptr %iter, align 8, !dbg !49
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %iter, align 8, !dbg !49
  %cmp = icmp slt i64 %i, %tlen, !dbg !49
  br i1 %cmp, label %for.body, label %for.end, !dbg !49

for.body:                                         ; preds = %for.cond
  %k2 = load i64, ptr %k, align 8, !dbg !49, !tbaa !5
  %pos3 = load i64, ptr %pos, align 8, !dbg !49, !tbaa !5
  %eq = icmp eq i64 %k2, %pos3, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %iter, align 8, !dbg !50
  %i.next = add i64 %i.cur, 1, !dbg !50
  store i64 %i.next, ptr %iter, align 8, !dbg !50
  br label %for.cond, !dbg !50

for.end:                                          ; preds = %for.cond
  %result11 = load i64, ptr %result, align 8, !dbg !51, !tbaa !5
  ret i64 %result11, !dbg !51

then:                                             ; preds = %for.body
  %result4 = load i64, ptr %result, align 8, !dbg !49, !tbaa !5
  %call5 = call i64 @List.push(i64 %result4, i64 1), !dbg !49
  br label %merge, !dbg !49

else:                                             ; preds = %for.body
  %result6 = load i64, ptr %result, align 8, !dbg !49, !tbaa !5
  %list7 = load i64, ptr %list, align 8, !dbg !49, !tbaa !5
  %iter8 = load i64, ptr %iter, align 8, !dbg !49, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %list7, i64 %iter8), !dbg !49
  %call9 = call i64 @List.push(i64 %result6, i64 %tget), !dbg !49
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !49
  %k10 = load i64, ptr %k, align 8, !dbg !50, !tbaa !5
  %add = add i64 %k10, 1, !dbg !50
  store i64 %add, ptr %k, align 8, !dbg !50, !tbaa !5
  br label %for.inc, !dbg !50
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @BootFunctionDef.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %name = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %name, !dbg !51
}

define i64 @BootFunctionDef.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @BootFunctionDef.__field_get_requires_caps(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !51
  %requires_caps = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %requires_caps, !dbg !51
}

define i64 @BootFunctionDef.__field_set_requires_caps(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @BootFunctionDef.__field_get_provides_caps(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !51
  %provides_caps = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %provides_caps, !dbg !51
}

define i64 @BootFunctionDef.__field_set_provides_caps(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @BootFunctionDef.__field_get_is_entry(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !51
  %is_entry = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %is_entry, !dbg !51
}

define i64 @BootFunctionDef.__field_set_is_entry(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @BootFunctionDef.__field_get_is_naked(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !51
  %is_naked = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %is_naked, !dbg !51
}

define i64 @BootFunctionDef.__field_set_is_naked(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @BootFunctionDef.__field_get_startup_priority(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !51
  %startup_priority = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %startup_priority, !dbg !51
}

define i64 @BootFunctionDef.__field_set_startup_priority(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @BootFunctionDef.__field_get_link_section(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !51
  %link_section = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %link_section, !dbg !51
}

define i64 @BootFunctionDef.__field_set_link_section(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @BootFunctionDef.__field_get_architecture(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !51
  %architecture = load i64, ptr %f.ptr, align 8, !dbg !51
  ret i64 %architecture, !dbg !51
}

define i64 @BootFunctionDef.__field_set_architecture(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !51
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !51
  store i64 %1, ptr %f.ptr, align 8, !dbg !51
  ret i64 0, !dbg !51
}

define i64 @new_boot_fn(i64 %0) !dbg !52 {
entry:
  %name = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %name, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %name1 = load i64, ptr %name, align 8, !dbg !53, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 %name1, ptr %field, align 8, !dbg !53
  %call = call i64 @List.new(), !dbg !53
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 %call, ptr %field2, align 8, !dbg !53
  %call3 = call i64 @List.new(), !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 %call3, ptr %field4, align 8, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 0, ptr %field5, align 8, !dbg !53
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !53
  store i64 0, ptr %field6, align 8, !dbg !53
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !53
  store i64 0, ptr %field7, align 8, !dbg !53
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !53
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  ret i64 %struct.i64, !dbg !53
}

declare noalias ptr @malloc(i32)

define i64 @boot_fn_add_requires(i64 %0, i64 %1) !dbg !54 {
entry:
  %def = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %def, align 8, !dbg !53
  %cap_id = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %cap_id, align 8, !dbg !53
  %def1 = load i64, ptr %def, align 8, !dbg !53, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !53
  %requires_caps = load i64, ptr %field, align 8, !dbg !53
  %cap_id2 = load i64, ptr %cap_id, align 8, !dbg !53, !tbaa !5
  %call = call i64 @list_has_i32(i64 %requires_caps, i64 %cap_id2), !dbg !53
  %not.cmp = icmp eq i64 %call, 0, !dbg !53
  %not = zext i1 %not.cmp to i64, !dbg !53
  %cond = trunc i64 %not to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %def3 = load i64, ptr %def, align 8, !dbg !53, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !53
  %requires_caps6 = load i64, ptr %field5, align 8, !dbg !53
  %cap_id7 = load i64, ptr %cap_id, align 8, !dbg !53, !tbaa !5
  %call8 = call i64 @List.push(i64 %requires_caps6, i64 %cap_id7), !dbg !53
  br label %merge, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ 0, %else ], !dbg !53
  ret i64 %ifval, !dbg !53
}

define i64 @boot_fn_add_provides(i64 %0, i64 %1) !dbg !55 {
entry:
  %def = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %def, align 8, !dbg !53
  %cap_id = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %cap_id, align 8, !dbg !53
  %def1 = load i64, ptr %def, align 8, !dbg !53, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !53
  %provides_caps = load i64, ptr %field, align 8, !dbg !53
  %cap_id2 = load i64, ptr %cap_id, align 8, !dbg !53, !tbaa !5
  %call = call i64 @list_has_i32(i64 %provides_caps, i64 %cap_id2), !dbg !53
  %not.cmp = icmp eq i64 %call, 0, !dbg !53
  %not = zext i1 %not.cmp to i64, !dbg !53
  %cond = trunc i64 %not to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %def3 = load i64, ptr %def, align 8, !dbg !53, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !53
  %provides_caps6 = load i64, ptr %field5, align 8, !dbg !53
  %cap_id7 = load i64, ptr %cap_id, align 8, !dbg !53, !tbaa !5
  %call8 = call i64 @List.push(i64 %provides_caps6, i64 %cap_id7), !dbg !53
  br label %merge, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ 0, %else ], !dbg !53
  ret i64 %ifval, !dbg !53
}

define i64 @validate_boot_function(i64 %0) !dbg !56 {
entry:
  %def = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %def, align 8, !dbg !53
  %def1 = load i64, ptr %def, align 8, !dbg !53, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %name = load i64, ptr %field, align 8, !dbg !53
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !53
  %cond = trunc i64 %streq to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %def2 = load i64, ptr %def, align 8, !dbg !59, !tbaa !5
  %s.ptr3 = inttoptr i64 %def2 to ptr, !dbg !59
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !59
  %is_entry = load i64, ptr %field4, align 8, !dbg !59
  %cond5 = trunc i64 %is_entry to i1, !dbg !59
  br i1 %cond5, label %then6, label %else7, !dbg !59

then6:                                            ; preds = %merge
  %def9 = load i64, ptr %def, align 8, !dbg !59, !tbaa !5
  %s.ptr10 = inttoptr i64 %def9 to ptr, !dbg !59
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !59
  %requires_caps = load i64, ptr %field11, align 8, !dbg !59
  %call = call i64 @List.len(i64 %requires_caps), !dbg !59
  %gt = icmp sgt i64 %call, 0, !dbg !59
  %gt.i64 = zext i1 %gt to i64, !dbg !59
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !59
  br i1 %cond12, label %then13, label %else14, !dbg !59

else7:                                            ; preds = %merge
  br label %merge8, !dbg !60

merge8:                                           ; preds = %else7, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else7 ], !dbg !60
  %def16 = load i64, ptr %def, align 8, !dbg !60, !tbaa !5
  %s.ptr17 = inttoptr i64 %def16 to ptr, !dbg !60
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !60
  %is_naked = load i64, ptr %field18, align 8, !dbg !60
  %cond19 = trunc i64 %is_naked to i1, !dbg !60
  br i1 %cond19, label %then20, label %else21, !dbg !60

then13:                                           ; preds = %then6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !60

else14:                                           ; preds = %then6
  br label %merge15, !dbg !60

merge15:                                          ; preds = %else14
  br label %merge8, !dbg !60

then20:                                           ; preds = %merge8
  %def23 = load i64, ptr %def, align 8, !dbg !60, !tbaa !5
  %s.ptr24 = inttoptr i64 %def23 to ptr, !dbg !60
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !60
  %link_section = load i64, ptr %field25, align 8, !dbg !60
  %streq26 = call i64 @str_eq(i64 %link_section, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !60
  %cond27 = trunc i64 %streq26 to i1, !dbg !60
  br i1 %cond27, label %then28, label %else29, !dbg !60

else21:                                           ; preds = %merge8
  br label %merge22, !dbg !61

merge22:                                          ; preds = %else21, %merge30
  %ifval31 = phi i64 [ 0, %merge30 ], [ 0, %else21 ], !dbg !61
  %def32 = load i64, ptr %def, align 8, !dbg !61, !tbaa !5
  %s.ptr33 = inttoptr i64 %def32 to ptr, !dbg !61
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 5, !dbg !61
  %startup_priority = load i64, ptr %field34, align 8, !dbg !61
  %lt = icmp slt i64 %startup_priority, 0, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond35 = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond35, label %then36, label %else37, !dbg !61

then28:                                           ; preds = %then20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !61

else29:                                           ; preds = %then20
  br label %merge30, !dbg !61

merge30:                                          ; preds = %else29
  br label %merge22, !dbg !61

then36:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !62

else37:                                           ; preds = %merge22
  br label %merge38, !dbg !62

merge38:                                          ; preds = %else37
  %def39 = load i64, ptr %def, align 8, !dbg !62, !tbaa !5
  %s.ptr40 = inttoptr i64 %def39 to ptr, !dbg !62
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 7, !dbg !62
  %architecture = load i64, ptr %field41, align 8, !dbg !62
  %streq42 = call i64 @str_eq(i64 %architecture, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !62
  %cond43 = trunc i64 %streq42 to i1, !dbg !62
  br i1 %cond43, label %then44, label %else45, !dbg !62

then44:                                           ; preds = %merge38
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !63

else45:                                           ; preds = %merge38
  br label %merge46, !dbg !63

merge46:                                          ; preds = %else45
  %def47 = load i64, ptr %def, align 8, !dbg !63, !tbaa !5
  %s.ptr48 = inttoptr i64 %def47 to ptr, !dbg !63
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 3, !dbg !63
  %is_entry50 = load i64, ptr %field49, align 8, !dbg !63
  %not.cmp = icmp eq i64 %is_entry50, 0, !dbg !63
  %not = zext i1 %not.cmp to i64, !dbg !63
  %cond51 = trunc i64 %not to i1, !dbg !63
  br i1 %cond51, label %then52, label %else53, !dbg !63

then52:                                           ; preds = %merge46
  %def55 = load i64, ptr %def, align 8, !dbg !64, !tbaa !5
  %s.ptr56 = inttoptr i64 %def55 to ptr, !dbg !64
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !64
  %provides_caps = load i64, ptr %field57, align 8, !dbg !64
  %call58 = call i64 @List.len(i64 %provides_caps), !dbg !64
  %p = alloca i64, align 8, !dbg !64
  store i64 0, ptr %p, align 8, !dbg !64
  br label %for.cond, !dbg !64

else53:                                           ; preds = %merge46
  br label %merge54, !dbg !65

merge54:                                          ; preds = %else53, %for.end
  %ifval76 = phi i64 [ 0, %for.end ], [ 0, %else53 ], !dbg !65
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !66

for.cond:                                         ; preds = %for.inc, %then52
  %i = load i64, ptr %p, align 8, !dbg !64
  %cmp = icmp slt i64 %i, %call58, !dbg !64
  br i1 %cmp, label %for.body, label %for.end, !dbg !64

for.body:                                         ; preds = %for.cond
  %def59 = load i64, ptr %def, align 8, !dbg !67, !tbaa !5
  %s.ptr60 = inttoptr i64 %def59 to ptr, !dbg !67
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !67
  %provides_caps62 = load i64, ptr %field61, align 8, !dbg !67
  %p63 = load i64, ptr %p, align 8, !dbg !67, !tbaa !5
  %tget = call i64 @__typed_list_get_4(i64 %provides_caps62, i64 %p63), !dbg !67
  %call64 = call i64 @get_implicit_requires(i64 %tget), !dbg !67
  %imp = alloca i64, align 8, !dbg !67
  store i64 %call64, ptr %imp, align 8, !dbg !67
    #dbg_declare(ptr %imp, !58, !DIExpression(), !68)
  %def65 = load i64, ptr %def, align 8, !dbg !67, !tbaa !5
  %s.ptr66 = inttoptr i64 %def65 to ptr, !dbg !67
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !67
  %requires_caps68 = load i64, ptr %field67, align 8, !dbg !67
  %call69 = call i64 @all_caps_available(i64 %call64, i64 %requires_caps68), !dbg !67
  %not.cmp70 = icmp eq i64 %call69, 0, !dbg !67
  %not71 = zext i1 %not.cmp70 to i64, !dbg !67
  %cond72 = trunc i64 %not71 to i1, !dbg !67
  br i1 %cond72, label %then73, label %else74, !dbg !67

for.inc:                                          ; preds = %merge75
  %i.cur = load i64, ptr %p, align 8, !dbg !65
  %i.next = add i64 %i.cur, 1, !dbg !65
  store i64 %i.next, ptr %p, align 8, !dbg !65
  br label %for.cond, !dbg !65

for.end:                                          ; preds = %for.cond
  br label %merge54, !dbg !65

then73:                                           ; preds = %for.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !65

else74:                                           ; preds = %for.body
  br label %merge75, !dbg !65

merge75:                                          ; preds = %else74
  br label %for.inc, !dbg !65
}

declare i64 @str_eq(i64, i64)

declare i64 @List.len(i64)

define i64 @BootSequence.__field_get_functions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !66
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %functions = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %functions, !dbg !66
}

define i64 @BootSequence.__field_set_functions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !66
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @BootSequence.__field_get_entry_point(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !66
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !66
  %entry_point = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %entry_point, !dbg !66
}

define i64 @BootSequence.__field_set_entry_point(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !66
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @new_boot_sequence() !dbg !69 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %call = call i64 @List.new(), !dbg !70
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %call, ptr %field, align 8, !dbg !70
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  ret i64 %struct.i64, !dbg !70
}

define i64 @boot_seq_add(i64 %0, i64 %1) !dbg !71 {
entry:
  %seq = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %seq, align 8, !dbg !70
  %def = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %def, align 8, !dbg !70
  %def1 = load i64, ptr %def, align 8, !dbg !70, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !70
  %is_entry = load i64, ptr %field, align 8, !dbg !70
  %cond = trunc i64 %is_entry to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  %def2 = load i64, ptr %def, align 8, !dbg !72, !tbaa !5
  %s.ptr3 = inttoptr i64 %def2 to ptr, !dbg !72
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !72
  %name = load i64, ptr %field4, align 8, !dbg !72
  %seq5 = load i64, ptr %seq, align 8, !dbg !72, !tbaa !5
  %s.ptr6 = inttoptr i64 %seq5 to ptr, !dbg !72
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !72
  store i64 %name, ptr %field7, align 8, !dbg !72
  br label %merge, !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %name, %then ], [ 0, %else ], !dbg !72
  %seq8 = load i64, ptr %seq, align 8, !dbg !72, !tbaa !5
  %s.ptr9 = inttoptr i64 %seq8 to ptr, !dbg !72
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !72
  %functions = load i64, ptr %field10, align 8, !dbg !72
  %def11 = load i64, ptr %def, align 8, !dbg !72, !tbaa !5
  %call = call i64 @List.push(i64 %functions, i64 %def11), !dbg !72
  ret i64 %call, !dbg !72
}

define i64 @boot_seq_validate(i64 %0) !dbg !73 {
entry:
  %seq = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %seq, align 8, !dbg !72
  %seq1 = load i64, ptr %seq, align 8, !dbg !72, !tbaa !5
  %s.ptr = inttoptr i64 %seq1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !72
  %entry_point = load i64, ptr %field, align 8, !dbg !72
  %streq = call i64 @str_eq(i64 %entry_point, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !72
  %cond = trunc i64 %streq to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %seq2 = load i64, ptr %seq, align 8, !dbg !78, !tbaa !5
  %s.ptr3 = inttoptr i64 %seq2 to ptr, !dbg !78
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !78
  %functions = load i64, ptr %field4, align 8, !dbg !78
  %call = call i64 @List.len(i64 %functions), !dbg !78
  %idx = alloca i64, align 8, !dbg !78
  store i64 0, ptr %idx, align 8, !dbg !78
  br label %for.cond, !dbg !78

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %idx, align 8, !dbg !78
  %cmp = icmp slt i64 %i, %call, !dbg !78
  br i1 %cmp, label %for.body, label %for.end, !dbg !78

for.body:                                         ; preds = %for.cond
  %seq5 = load i64, ptr %seq, align 8, !dbg !79, !tbaa !5
  %s.ptr6 = inttoptr i64 %seq5 to ptr, !dbg !79
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !79
  %functions8 = load i64, ptr %field7, align 8, !dbg !79
  %idx9 = load i64, ptr %idx, align 8, !dbg !79, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %functions8, i64 %idx9), !dbg !79
  %func = alloca i64, align 8, !dbg !79
  store i64 %tget, ptr %func, align 8, !dbg !79
    #dbg_declare(ptr %func, !75, !DIExpression(), !80)
  %call10 = call i64 @validate_boot_function(i64 %tget), !dbg !81
  %err = alloca i64, align 8, !dbg !81
  store i64 %call10, ptr %err, align 8, !dbg !81
    #dbg_declare(ptr %err, !76, !DIExpression(), !82)
  %streq11 = call i64 @str_eq(i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !81
  %strne.cmp = icmp eq i64 %streq11, 0, !dbg !81
  %strne = zext i1 %strne.cmp to i64, !dbg !81
  %cond12 = trunc i64 %strne to i1, !dbg !81
  br i1 %cond12, label %then13, label %else14, !dbg !81

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %idx, align 8, !dbg !83
  %i.next = add i64 %i.cur, 1, !dbg !83
  store i64 %i.next, ptr %idx, align 8, !dbg !83
  br label %for.cond, !dbg !83

for.end:                                          ; preds = %for.cond
  %seq16 = load i64, ptr %seq, align 8, !dbg !84, !tbaa !5
  %s.ptr17 = inttoptr i64 %seq16 to ptr, !dbg !84
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !84
  %functions19 = load i64, ptr %field18, align 8, !dbg !84
  %call20 = call i64 @validate_capability_chain(i64 %functions19), !dbg !84
  ret i64 %call20, !dbg !84

then13:                                           ; preds = %for.body
  ret i64 %call10, !dbg !83

else14:                                           ; preds = %for.body
  br label %merge15, !dbg !83

merge15:                                          ; preds = %else14
  br label %for.inc, !dbg !83
}

define i64 @validate_capability_chain(i64 %0) !dbg !85 {
entry:
  %funcs = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %funcs, align 8, !dbg !88
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !94, !tbaa !5
  %call = call i64 @compute_boot_order(i64 %funcs1), !dbg !94
  %order = alloca i64, align 8, !dbg !94
  store i64 %call, ptr %order, align 8, !dbg !94
    #dbg_declare(ptr %order, !87, !DIExpression(), !95)
  %call2 = call i64 @List.len(i64 %call), !dbg !94
  %funcs3 = load i64, ptr %funcs, align 8, !dbg !94, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %funcs3), !dbg !94
  %ne = icmp ne i64 %call2, %tlen, !dbg !94
  %ne.i64 = zext i1 %ne to i64, !dbg !94
  %cond = trunc i64 %ne.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  %funcs4 = load i64, ptr %funcs, align 8, !dbg !96, !tbaa !5
  %call5 = call i64 @diagnose_boot_failure(i64 %funcs4, i64 %call), !dbg !96
  ret i64 %call5, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !97
}

define internal i64 @cap_is_provided(i64 %0, i64 %1) !dbg !98 {
entry:
  %funcs = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %funcs, align 8, !dbg !84
  %cap_id = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %cap_id, align 8, !dbg !84
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !99, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %funcs1), !dbg !99
  %f = alloca i64, align 8, !dbg !99
  store i64 0, ptr %f, align 8, !dbg !99
  br label %for.cond, !dbg !99

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %f, align 8, !dbg !99
  %cmp = icmp slt i64 %i, %tlen, !dbg !99
  br i1 %cmp, label %for.body, label %for.end, !dbg !99

for.body:                                         ; preds = %for.cond
  %funcs2 = load i64, ptr %funcs, align 8, !dbg !99, !tbaa !5
  %f3 = load i64, ptr %f, align 8, !dbg !99, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %funcs2, i64 %f3), !dbg !99
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !99
  %provides_caps = load i64, ptr %field, align 8, !dbg !99
  %cap_id4 = load i64, ptr %cap_id, align 8, !dbg !99, !tbaa !5
  %call = call i64 @list_has_i32(i64 %provides_caps, i64 %cap_id4), !dbg !99
  %cond = trunc i64 %call to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %f, align 8, !dbg !100
  %i.next = add i64 %i.cur, 1, !dbg !100
  store i64 %i.next, ptr %f, align 8, !dbg !100
  br label %for.cond, !dbg !100

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !101

then:                                             ; preds = %for.body
  ret i64 1, !dbg !100

else:                                             ; preds = %for.body
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  br label %for.inc, !dbg !100
}

define internal i64 @diagnose_boot_failure(i64 %0, i64 %1) !dbg !89 {
entry:
  %funcs = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %funcs, align 8, !dbg !101
  %order = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %order, align 8, !dbg !101
  %ui = alloca i64, align 8, !dbg !102
  store i64 0, ptr %ui, align 8, !dbg !102, !tbaa !5
    #dbg_declare(ptr %ui, !91, !DIExpression(), !103)
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !104, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %funcs1), !dbg !104
  %u = alloca i64, align 8, !dbg !104
  store i64 0, ptr %u, align 8, !dbg !104
  br label %for.cond, !dbg !104

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %u, align 8, !dbg !104
  %cmp = icmp slt i64 %i, %tlen, !dbg !104
  br i1 %cmp, label %for.body, label %for.end, !dbg !104

for.body:                                         ; preds = %for.cond
  %order2 = load i64, ptr %order, align 8, !dbg !104, !tbaa !5
  %ui3 = load i64, ptr %ui, align 8, !dbg !104, !tbaa !5
  %call = call i64 @list_has_i32(i64 %order2, i64 %ui3), !dbg !104
  %not.cmp = icmp eq i64 %call, 0, !dbg !104
  %not = zext i1 %not.cmp to i64, !dbg !104
  %cond = trunc i64 %not to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

for.inc:                                          ; preds = %merge
  %i.cur30 = load i64, ptr %u, align 8, !dbg !105
  %i.next31 = add i64 %i.cur30, 1, !dbg !105
  store i64 %i.next31, ptr %u, align 8, !dbg !105
  br label %for.cond, !dbg !105

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !88

then:                                             ; preds = %for.body
  %funcs4 = load i64, ptr %funcs, align 8, !dbg !106, !tbaa !5
  %u5 = load i64, ptr %u, align 8, !dbg !106, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %funcs4, i64 %u5), !dbg !106
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !106
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !106
  %requires_caps = load i64, ptr %field, align 8, !dbg !106
  %call6 = call i64 @List.len(i64 %requires_caps), !dbg !106
  %r = alloca i64, align 8, !dbg !106
  store i64 0, ptr %r, align 8, !dbg !106
  br label %for.cond7, !dbg !106

else:                                             ; preds = %for.body
  br label %merge, !dbg !107

merge:                                            ; preds = %else, %for.end10
  %ifval = phi i64 [ 0, %for.end10 ], [ 0, %else ], !dbg !107
  %ui29 = load i64, ptr %ui, align 8, !dbg !105, !tbaa !5
  %add = add i64 %ui29, 1, !dbg !105
  store i64 %add, ptr %ui, align 8, !dbg !105, !tbaa !5
  br label %for.inc, !dbg !105

for.cond7:                                        ; preds = %for.inc9, %then
  %i11 = load i64, ptr %r, align 8, !dbg !106
  %cmp12 = icmp slt i64 %i11, %call6, !dbg !106
  br i1 %cmp12, label %for.body8, label %for.end10, !dbg !106

for.body8:                                        ; preds = %for.cond7
  %funcs13 = load i64, ptr %funcs, align 8, !dbg !108, !tbaa !5
  %u14 = load i64, ptr %u, align 8, !dbg !108, !tbaa !5
  %tget15 = call i64 @__typed_list_get_8(i64 %funcs13, i64 %u14), !dbg !108
  %s.ptr16 = inttoptr i64 %tget15 to ptr, !dbg !108
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !108
  %requires_caps18 = load i64, ptr %field17, align 8, !dbg !108
  %r19 = load i64, ptr %r, align 8, !dbg !108, !tbaa !5
  %idx = call i64 @List.__index(i64 %requires_caps18, i64 %r19), !dbg !108
  %rc = alloca i64, align 8, !dbg !108
  store i64 %idx, ptr %rc, align 8, !dbg !108
    #dbg_declare(ptr %rc, !92, !DIExpression(), !109)
  %funcs20 = load i64, ptr %funcs, align 8, !dbg !108, !tbaa !5
  %call21 = call i64 @cap_is_provided(i64 %funcs20, i64 %idx), !dbg !108
  %not.cmp22 = icmp eq i64 %call21, 0, !dbg !108
  %not23 = zext i1 %not.cmp22 to i64, !dbg !108
  %cond24 = trunc i64 %not23 to i1, !dbg !108
  br i1 %cond24, label %then25, label %else26, !dbg !108

for.inc9:                                         ; preds = %merge27
  %i.cur = load i64, ptr %r, align 8, !dbg !107
  %i.next = add i64 %i.cur, 1, !dbg !107
  store i64 %i.next, ptr %r, align 8, !dbg !107
  br label %for.cond7, !dbg !107

for.end10:                                        ; preds = %for.cond7
  br label %merge, !dbg !107

then25:                                           ; preds = %for.body8
  %call28 = call i64 @boot_cap_name(i64 %idx), !dbg !110
  %cn = alloca i64, align 8, !dbg !110
  store i64 %call28, ptr %cn, align 8, !dbg !110
    #dbg_declare(ptr %cn, !93, !DIExpression(), !111)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %call28), !dbg !107
  ret i64 %concat, !dbg !107

else26:                                           ; preds = %for.body8
  br label %merge27, !dbg !107

merge27:                                          ; preds = %else26
  br label %for.inc9, !dbg !107
}

declare i64 @List.__index(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @compute_boot_order(i64 %0) !dbg !112 {
entry:
  %funcs = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %funcs, align 8, !dbg !126
  %result = alloca i64, align 8, !dbg !134
  %call = call i64 @List.new(), !dbg !134
  store i64 %call, ptr %result, align 8, !dbg !134, !tbaa !5
    #dbg_declare(ptr %result, !114, !DIExpression(), !135)
  %visited = alloca i64, align 8, !dbg !136
  %call1 = call i64 @List.new(), !dbg !136
  store i64 %call1, ptr %visited, align 8, !dbg !136, !tbaa !5
    #dbg_declare(ptr %visited, !115, !DIExpression(), !137)
  %available = alloca i64, align 8, !dbg !138
  %call2 = call i64 @List.new(), !dbg !138
  store i64 %call2, ptr %available, align 8, !dbg !138, !tbaa !5
    #dbg_declare(ptr %available, !116, !DIExpression(), !139)
  %funcs3 = load i64, ptr %funcs, align 8, !dbg !140, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %funcs3), !dbg !140
  %_init = alloca i64, align 8, !dbg !140
  store i64 0, ptr %_init, align 8, !dbg !140
  br label %for.cond, !dbg !140

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %_init, align 8, !dbg !140
  %cmp = icmp slt i64 %i, %tlen, !dbg !140
  br i1 %cmp, label %for.body, label %for.end, !dbg !140

for.body:                                         ; preds = %for.cond
  %visited4 = load i64, ptr %visited, align 8, !dbg !140, !tbaa !5
  %call5 = call i64 @List.push(i64 %visited4, i64 0), !dbg !140
  br label %for.inc, !dbg !140

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %_init, align 8, !dbg !140
  %i.next = add i64 %i.cur, 1, !dbg !140
  store i64 %i.next, ptr %_init, align 8, !dbg !140
  br label %for.cond, !dbg !140

for.end:                                          ; preds = %for.cond
  %changed = alloca i64, align 8, !dbg !141
  store i64 1, ptr %changed, align 8, !dbg !141, !tbaa !5
    #dbg_declare(ptr %changed, !117, !DIExpression(), !142)
  br label %while.cond, !dbg !143

while.cond:                                       ; preds = %merge46, %for.end
  %changed6 = load i64, ptr %changed, align 8, !dbg !143, !tbaa !5
  %cond = trunc i64 %changed6 to i1, !dbg !143
  br i1 %cond, label %while.body, label %while.end, !dbg !143

while.body:                                       ; preds = %while.cond
  store i64 0, ptr %changed, align 8, !dbg !144, !tbaa !5
  %best_found = alloca i64, align 8, !dbg !145
  store i64 0, ptr %best_found, align 8, !dbg !145, !tbaa !5
    #dbg_declare(ptr %best_found, !118, !DIExpression(), !146)
  %best_ci = alloca i64, align 8, !dbg !147
  store i64 0, ptr %best_ci, align 8, !dbg !147, !tbaa !5
    #dbg_declare(ptr %best_ci, !119, !DIExpression(), !148)
  %best_prio = alloca i64, align 8, !dbg !149
  store i64 999999, ptr %best_prio, align 8, !dbg !149, !tbaa !5
    #dbg_declare(ptr %best_prio, !120, !DIExpression(), !150)
  %ci = alloca i64, align 8, !dbg !151
  store i64 0, ptr %ci, align 8, !dbg !151, !tbaa !5
    #dbg_declare(ptr %ci, !121, !DIExpression(), !152)
  %funcs7 = load i64, ptr %funcs, align 8, !dbg !153, !tbaa !5
  %tlen8 = call i64 @__typed_list_len(i64 %funcs7), !dbg !153
  %scan = alloca i64, align 8, !dbg !153
  store i64 0, ptr %scan, align 8, !dbg !153
  br label %for.cond9, !dbg !153

while.end:                                        ; preds = %while.cond
  %result104 = load i64, ptr %result, align 8, !dbg !154, !tbaa !5
  ret i64 %result104, !dbg !154

for.cond9:                                        ; preds = %for.inc11, %while.body
  %i13 = load i64, ptr %scan, align 8, !dbg !153
  %cmp14 = icmp slt i64 %i13, %tlen8, !dbg !153
  br i1 %cmp14, label %for.body10, label %for.end12, !dbg !153

for.body10:                                       ; preds = %for.cond9
  %visited15 = load i64, ptr %visited, align 8, !dbg !153, !tbaa !5
  %scan16 = load i64, ptr %scan, align 8, !dbg !153, !tbaa !5
  %idx = call i64 @List.__index(i64 %visited15, i64 %scan16), !dbg !153
  %eq = icmp eq i64 %idx, 0, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !153
  br i1 %cond17, label %then, label %else, !dbg !153

for.inc11:                                        ; preds = %merge
  %i.cur40 = load i64, ptr %scan, align 8, !dbg !155
  %i.next41 = add i64 %i.cur40, 1, !dbg !155
  store i64 %i.next41, ptr %scan, align 8, !dbg !155
  br label %for.cond9, !dbg !155

for.end12:                                        ; preds = %for.cond9
  %best_found42 = load i64, ptr %best_found, align 8, !dbg !155, !tbaa !5
  %cond43 = trunc i64 %best_found42 to i1, !dbg !155
  br i1 %cond43, label %then44, label %else45, !dbg !155

then:                                             ; preds = %for.body10
  %funcs18 = load i64, ptr %funcs, align 8, !dbg !156, !tbaa !5
  %scan19 = load i64, ptr %scan, align 8, !dbg !156, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %funcs18, i64 %scan19), !dbg !156
  %func = alloca i64, align 8, !dbg !156
  store i64 %tget, ptr %func, align 8, !dbg !156
    #dbg_declare(ptr %func, !122, !DIExpression(), !157)
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !156
  %requires_caps = load i64, ptr %field, align 8, !dbg !156
  %available20 = load i64, ptr %available, align 8, !dbg !156, !tbaa !5
  %ref = load ptr, ptr %available, align 8, !dbg !156, !tbaa !158
  %call21 = call i64 @all_caps_available(i64 %requires_caps, ptr %ref), !dbg !156
  %cond22 = trunc i64 %call21 to i1, !dbg !156
  br i1 %cond22, label %then23, label %else24, !dbg !156

else:                                             ; preds = %for.body10
  br label %merge, !dbg !160

merge:                                            ; preds = %else, %merge25
  %ifval38 = phi i64 [ %ifval37, %merge25 ], [ 0, %else ], !dbg !160
  %ci39 = load i64, ptr %ci, align 8, !dbg !155, !tbaa !5
  %add = add i64 %ci39, 1, !dbg !155
  store i64 %add, ptr %ci, align 8, !dbg !155, !tbaa !5
  br label %for.inc11, !dbg !155

then23:                                           ; preds = %then
  %s.ptr26 = inttoptr i64 %tget to ptr, !dbg !156
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !156
  %startup_priority = load i64, ptr %field27, align 8, !dbg !156
  %best_prio28 = load i64, ptr %best_prio, align 8, !dbg !156, !tbaa !5
  %lt = icmp slt i64 %startup_priority, %best_prio28, !dbg !156
  %lt.i64 = zext i1 %lt to i64, !dbg !156
  %cond29 = trunc i64 %lt.i64 to i1, !dbg !156
  br i1 %cond29, label %then30, label %else31, !dbg !156

else24:                                           ; preds = %then
  br label %merge25, !dbg !160

merge25:                                          ; preds = %else24, %merge32
  %ifval37 = phi i64 [ %ifval, %merge32 ], [ 0, %else24 ], !dbg !160
  br label %merge, !dbg !160

then30:                                           ; preds = %then23
  store i64 1, ptr %best_found, align 8, !dbg !161, !tbaa !5
  %ci33 = load i64, ptr %ci, align 8, !dbg !162, !tbaa !5
  store i64 %ci33, ptr %best_ci, align 8, !dbg !162, !tbaa !5
  %s.ptr34 = inttoptr i64 %tget to ptr, !dbg !160
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 5, !dbg !160
  %startup_priority36 = load i64, ptr %field35, align 8, !dbg !160
  store i64 %startup_priority36, ptr %best_prio, align 8, !dbg !160, !tbaa !5
  br label %merge32, !dbg !160

else31:                                           ; preds = %then23
  br label %merge32, !dbg !160

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %startup_priority36, %then30 ], [ 0, %else31 ], !dbg !160
  br label %merge25, !dbg !160

then44:                                           ; preds = %for.end12
  %result47 = load i64, ptr %result, align 8, !dbg !155, !tbaa !5
  %best_ci48 = load i64, ptr %best_ci, align 8, !dbg !155, !tbaa !5
  %call49 = call i64 @List.push(i64 %result47, i64 %best_ci48), !dbg !155
  %visited50 = load i64, ptr %visited, align 8, !dbg !163, !tbaa !5
  %best_ci51 = load i64, ptr %best_ci, align 8, !dbg !163, !tbaa !5
  %call52 = call i64 @mark_bool_at(i64 %visited50, i64 %best_ci51), !dbg !163
  store i64 %call52, ptr %visited, align 8, !dbg !163, !tbaa !5
  %vi = alloca i64, align 8, !dbg !164
  store i64 0, ptr %vi, align 8, !dbg !164, !tbaa !5
    #dbg_declare(ptr %vi, !123, !DIExpression(), !165)
  %funcs53 = load i64, ptr %funcs, align 8, !dbg !166, !tbaa !5
  %tlen54 = call i64 @__typed_list_len(i64 %funcs53), !dbg !166
  %vscan = alloca i64, align 8, !dbg !166
  store i64 0, ptr %vscan, align 8, !dbg !166
  br label %for.cond55, !dbg !166

else45:                                           ; preds = %for.end12
  br label %merge46, !dbg !167

merge46:                                          ; preds = %else45, %for.end58
  %ifval103 = phi i64 [ 1, %for.end58 ], [ 0, %else45 ], !dbg !167
  br label %while.cond, !dbg !167

for.cond55:                                       ; preds = %for.inc57, %then44
  %i59 = load i64, ptr %vscan, align 8, !dbg !166
  %cmp60 = icmp slt i64 %i59, %tlen54, !dbg !166
  br i1 %cmp60, label %for.body56, label %for.end58, !dbg !166

for.body56:                                       ; preds = %for.cond55
  %vi61 = load i64, ptr %vi, align 8, !dbg !166, !tbaa !5
  %best_ci62 = load i64, ptr %best_ci, align 8, !dbg !166, !tbaa !5
  %eq63 = icmp eq i64 %vi61, %best_ci62, !dbg !166
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !166
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !166
  br i1 %cond65, label %then66, label %else67, !dbg !166

for.inc57:                                        ; preds = %merge68
  %i.cur101 = load i64, ptr %vscan, align 8, !dbg !168
  %i.next102 = add i64 %i.cur101, 1, !dbg !168
  store i64 %i.next102, ptr %vscan, align 8, !dbg !168
  br label %for.cond55, !dbg !168

for.end58:                                        ; preds = %for.cond55
  store i64 1, ptr %changed, align 8, !dbg !167, !tbaa !5
  br label %merge46, !dbg !167

then66:                                           ; preds = %for.body56
  %funcs69 = load i64, ptr %funcs, align 8, !dbg !169, !tbaa !5
  %vscan70 = load i64, ptr %vscan, align 8, !dbg !169, !tbaa !5
  %tget71 = call i64 @__typed_list_get_8(i64 %funcs69, i64 %vscan70), !dbg !169
  %chosen = alloca i64, align 8, !dbg !169
  store i64 %tget71, ptr %chosen, align 8, !dbg !169
    #dbg_declare(ptr %chosen, !124, !DIExpression(), !170)
  %s.ptr72 = inttoptr i64 %tget71 to ptr, !dbg !171
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 2, !dbg !171
  %provides_caps = load i64, ptr %field73, align 8, !dbg !171
  %call74 = call i64 @List.len(i64 %provides_caps), !dbg !171
  %p = alloca i64, align 8, !dbg !171
  store i64 0, ptr %p, align 8, !dbg !171
  br label %for.cond75, !dbg !171

else67:                                           ; preds = %for.body56
  br label %merge68, !dbg !172

merge68:                                          ; preds = %else67, %for.end78
  %ifval98 = phi i64 [ 0, %for.end78 ], [ 0, %else67 ], !dbg !172
  %vi99 = load i64, ptr %vi, align 8, !dbg !168, !tbaa !5
  %add100 = add i64 %vi99, 1, !dbg !168
  store i64 %add100, ptr %vi, align 8, !dbg !168, !tbaa !5
  br label %for.inc57, !dbg !168

for.cond75:                                       ; preds = %for.inc77, %then66
  %i79 = load i64, ptr %p, align 8, !dbg !171
  %cmp80 = icmp slt i64 %i79, %call74, !dbg !171
  br i1 %cmp80, label %for.body76, label %for.end78, !dbg !171

for.body76:                                       ; preds = %for.cond75
  %s.ptr81 = inttoptr i64 %tget71 to ptr, !dbg !172
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 2, !dbg !172
  %provides_caps83 = load i64, ptr %field82, align 8, !dbg !172
  %p84 = load i64, ptr %p, align 8, !dbg !172, !tbaa !5
  %tget85 = call i64 @__typed_list_get_4(i64 %provides_caps83, i64 %p84), !dbg !172
  %prov = alloca i64, align 8, !dbg !172
  store i64 %tget85, ptr %prov, align 8, !dbg !172
    #dbg_declare(ptr %prov, !125, !DIExpression(), !173)
  %available86 = load i64, ptr %available, align 8, !dbg !172, !tbaa !5
  %ref87 = load ptr, ptr %available, align 8, !dbg !172, !tbaa !158
  %call88 = call i64 @list_has_i32(ptr %ref87, i64 %tget85), !dbg !172
  %not.cmp = icmp eq i64 %call88, 0, !dbg !172
  %not = zext i1 %not.cmp to i64, !dbg !172
  %cond89 = trunc i64 %not to i1, !dbg !172
  br i1 %cond89, label %then90, label %else91, !dbg !172

for.inc77:                                        ; preds = %merge92
  %i.cur96 = load i64, ptr %p, align 8, !dbg !172
  %i.next97 = add i64 %i.cur96, 1, !dbg !172
  store i64 %i.next97, ptr %p, align 8, !dbg !172
  br label %for.cond75, !dbg !172

for.end78:                                        ; preds = %for.cond75
  br label %merge68, !dbg !172

then90:                                           ; preds = %for.body76
  %available93 = load i64, ptr %available, align 8, !dbg !172, !tbaa !5
  %call94 = call i64 @List.push(i64 %available93, i64 %tget85), !dbg !172
  br label %merge92, !dbg !172

else91:                                           ; preds = %for.body76
  br label %merge92, !dbg !172

merge92:                                          ; preds = %else91, %then90
  %ifval95 = phi i64 [ %call94, %then90 ], [ 0, %else91 ], !dbg !172
  br label %for.inc77, !dbg !172
}

define i64 @detect_capability_cycle(i64 %0) !dbg !174 {
entry:
  %funcs = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %funcs, align 8, !dbg !97
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !177, !tbaa !5
  %call = call i64 @compute_boot_order(i64 %funcs1), !dbg !177
  %order = alloca i64, align 8, !dbg !177
  store i64 %call, ptr %order, align 8, !dbg !177
    #dbg_declare(ptr %order, !176, !DIExpression(), !178)
  %call2 = call i64 @List.len(i64 %call), !dbg !177
  %funcs3 = load i64, ptr %funcs, align 8, !dbg !177, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %funcs3), !dbg !177
  %ne = icmp ne i64 %call2, %tlen, !dbg !177
  %ne.i64 = zext i1 %ne to i64, !dbg !177
  %cond = trunc i64 %ne.i64 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %entry
  ret i64 1, !dbg !179

else:                                             ; preds = %entry
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  ret i64 0, !dbg !180
}

define i64 @check_unreachable_caps(i64 %0) !dbg !127 {
entry:
  %funcs = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %funcs, align 8, !dbg !180
  %provided = alloca i64, align 8, !dbg !181
  %call = call i64 @List.new(), !dbg !181
  store i64 %call, ptr %provided, align 8, !dbg !181, !tbaa !5
    #dbg_declare(ptr %provided, !129, !DIExpression(), !182)
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !183, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %funcs1), !dbg !183
  %idx = alloca i64, align 8, !dbg !183
  store i64 0, ptr %idx, align 8, !dbg !183
  br label %for.cond, !dbg !183

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %idx, align 8, !dbg !183
  %cmp = icmp slt i64 %i, %tlen, !dbg !183
  br i1 %cmp, label %for.body, label %for.end, !dbg !183

for.body:                                         ; preds = %for.cond
  %funcs2 = load i64, ptr %funcs, align 8, !dbg !184, !tbaa !5
  %idx3 = load i64, ptr %idx, align 8, !dbg !184, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %funcs2, i64 %idx3), !dbg !184
  %func = alloca i64, align 8, !dbg !184
  store i64 %tget, ptr %func, align 8, !dbg !184
    #dbg_declare(ptr %func, !130, !DIExpression(), !185)
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !186
  %provides_caps = load i64, ptr %field, align 8, !dbg !186
  %call4 = call i64 @List.len(i64 %provides_caps), !dbg !186
  %p = alloca i64, align 8, !dbg !186
  store i64 0, ptr %p, align 8, !dbg !186
  br label %for.cond5, !dbg !186

for.inc:                                          ; preds = %for.end8
  %i.cur20 = load i64, ptr %idx, align 8, !dbg !187
  %i.next21 = add i64 %i.cur20, 1, !dbg !187
  store i64 %i.next21, ptr %idx, align 8, !dbg !187
  br label %for.cond, !dbg !187

for.end:                                          ; preds = %for.cond
  %missing = alloca i64, align 8, !dbg !188
  %call22 = call i64 @List.new(), !dbg !188
  store i64 %call22, ptr %missing, align 8, !dbg !188, !tbaa !5
    #dbg_declare(ptr %missing, !132, !DIExpression(), !189)
  %c = alloca i64, align 8, !dbg !190
  store i64 0, ptr %c, align 8, !dbg !190, !tbaa !5
    #dbg_declare(ptr %c, !133, !DIExpression(), !191)
  br label %while.cond, !dbg !192

for.cond5:                                        ; preds = %for.inc7, %for.body
  %i9 = load i64, ptr %p, align 8, !dbg !186
  %cmp10 = icmp slt i64 %i9, %call4, !dbg !186
  br i1 %cmp10, label %for.body6, label %for.end8, !dbg !186

for.body6:                                        ; preds = %for.cond5
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !187
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !187
  %provides_caps13 = load i64, ptr %field12, align 8, !dbg !187
  %p14 = load i64, ptr %p, align 8, !dbg !187, !tbaa !5
  %tget15 = call i64 @__typed_list_get_4(i64 %provides_caps13, i64 %p14), !dbg !187
  %cap = alloca i64, align 8, !dbg !187
  store i64 %tget15, ptr %cap, align 8, !dbg !187
    #dbg_declare(ptr %cap, !131, !DIExpression(), !193)
  %provided16 = load i64, ptr %provided, align 8, !dbg !187, !tbaa !5
  %ref = load ptr, ptr %provided, align 8, !dbg !187, !tbaa !158
  %call17 = call i64 @list_has_i32(ptr %ref, i64 %tget15), !dbg !187
  %not.cmp = icmp eq i64 %call17, 0, !dbg !187
  %not = zext i1 %not.cmp to i64, !dbg !187
  %cond = trunc i64 %not to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

for.inc7:                                         ; preds = %merge
  %i.cur = load i64, ptr %p, align 8, !dbg !187
  %i.next = add i64 %i.cur, 1, !dbg !187
  store i64 %i.next, ptr %p, align 8, !dbg !187
  br label %for.cond5, !dbg !187

for.end8:                                         ; preds = %for.cond5
  br label %for.inc, !dbg !187

then:                                             ; preds = %for.body6
  %provided18 = load i64, ptr %provided, align 8, !dbg !187, !tbaa !5
  %call19 = call i64 @List.push(i64 %provided18, i64 %tget15), !dbg !187
  br label %merge, !dbg !187

else:                                             ; preds = %for.body6
  br label %merge, !dbg !187

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call19, %then ], [ 0, %else ], !dbg !187
  br label %for.inc7, !dbg !187

while.cond:                                       ; preds = %merge35, %for.end
  %c23 = load i64, ptr %c, align 8, !dbg !192, !tbaa !5
  %call24 = call i64 @boot_cap_count(), !dbg !192
  %lt = icmp slt i64 %c23, %call24, !dbg !192
  %lt.i64 = zext i1 %lt to i64, !dbg !192
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !192
  br i1 %cond25, label %while.body, label %while.end, !dbg !192

while.body:                                       ; preds = %while.cond
  %provided26 = load i64, ptr %provided, align 8, !dbg !192, !tbaa !5
  %ref27 = load ptr, ptr %provided, align 8, !dbg !192, !tbaa !158
  %c28 = load i64, ptr %c, align 8, !dbg !192, !tbaa !5
  %call29 = call i64 @list_has_i32(ptr %ref27, i64 %c28), !dbg !192
  %not.cmp30 = icmp eq i64 %call29, 0, !dbg !192
  %not31 = zext i1 %not.cmp30 to i64, !dbg !192
  %cond32 = trunc i64 %not31 to i1, !dbg !192
  br i1 %cond32, label %then33, label %else34, !dbg !192

while.end:                                        ; preds = %while.cond
  %missing41 = load i64, ptr %missing, align 8, !dbg !126, !tbaa !5
  ret i64 %missing41, !dbg !126

then33:                                           ; preds = %while.body
  %missing36 = load i64, ptr %missing, align 8, !dbg !192, !tbaa !5
  %c37 = load i64, ptr %c, align 8, !dbg !192, !tbaa !5
  %call38 = call i64 @List.push(i64 %missing36, i64 %c37), !dbg !192
  br label %merge35, !dbg !192

else34:                                           ; preds = %while.body
  br label %merge35, !dbg !192

merge35:                                          ; preds = %else34, %then33
  %ifval39 = phi i64 [ %call38, %then33 ], [ 0, %else34 ], !dbg !192
  %c40 = load i64, ptr %c, align 8, !dbg !194, !tbaa !5
  %add = add i64 %c40, 1, !dbg !194
  store i64 %add, ptr %c, align 8, !dbg !194, !tbaa !5
  br label %while.cond, !dbg !194
}

define i64 @entry_point_attributes(i64 %0) !dbg !195 {
entry:
  %def = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %def, align 8, !dbg !154
  %def1 = load i64, ptr %def, align 8, !dbg !154, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !154
  %is_entry = load i64, ptr %field, align 8, !dbg !154
  %not.cmp = icmp eq i64 %is_entry, 0, !dbg !154
  %not = zext i1 %not.cmp to i64, !dbg !154
  %cond = trunc i64 %not to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !198

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else
  %def2 = load i64, ptr %def, align 8, !dbg !199, !tbaa !5
  %call = call i64 @boot_link_section(i64 %def2), !dbg !199
  %sec = alloca i64, align 8, !dbg !199
  store i64 %call, ptr %sec, align 8, !dbg !199
    #dbg_declare(ptr %sec, !197, !DIExpression(), !200)
  %def3 = load i64, ptr %def, align 8, !dbg !199, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !199
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !199
  %is_naked = load i64, ptr %field5, align 8, !dbg !199
  %cond6 = trunc i64 %is_naked to i1, !dbg !199
  br i1 %cond6, label %then7, label %else8, !dbg !199

then7:                                            ; preds = %merge
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %call), !dbg !201
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !201
  ret i64 %concat10, !dbg !201

else8:                                            ; preds = %merge
  br label %merge9, !dbg !201

merge9:                                           ; preds = %else8
  %concat11 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call), !dbg !202
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !202
  ret i64 %concat12, !dbg !202
}

define i64 @boot_link_section(i64 %0) !dbg !203 {
entry:
  %def = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %def, align 8, !dbg !204
  %def1 = load i64, ptr %def, align 8, !dbg !204, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !204
  %link_section = load i64, ptr %field, align 8, !dbg !204
  %streq = call i64 @str_eq(i64 %link_section, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !204
  %cond = trunc i64 %streq to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else
  %def2 = load i64, ptr %def, align 8, !dbg !207, !tbaa !5
  %s.ptr3 = inttoptr i64 %def2 to ptr, !dbg !207
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !207
  %link_section5 = load i64, ptr %field4, align 8, !dbg !207
  ret i64 %link_section5, !dbg !207
}

define i64 @naked_function_attributes() !dbg !205 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !204
}

define i64 @MemoryRegion.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !207
  %name = load i64, ptr %f.ptr, align 8, !dbg !207
  ret i64 %name, !dbg !207
}

define i64 @MemoryRegion.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !207
  store i64 %1, ptr %f.ptr, align 8, !dbg !207
  ret i64 0, !dbg !207
}

define i64 @MemoryRegion.__field_get_origin(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !207
  %origin = load i64, ptr %f.ptr, align 8, !dbg !207
  ret i64 %origin, !dbg !207
}

define i64 @MemoryRegion.__field_set_origin(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !207
  store i64 %1, ptr %f.ptr, align 8, !dbg !207
  ret i64 0, !dbg !207
}

define i64 @MemoryRegion.__field_get_length(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !207
  %length = load i64, ptr %f.ptr, align 8, !dbg !207
  ret i64 %length, !dbg !207
}

define i64 @MemoryRegion.__field_set_length(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !207
  store i64 %1, ptr %f.ptr, align 8, !dbg !207
  ret i64 0, !dbg !207
}

define i64 @MemoryRegion.__field_get_access_read(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !207
  %access_read = load i64, ptr %f.ptr, align 8, !dbg !207
  ret i64 %access_read, !dbg !207
}

define i64 @MemoryRegion.__field_set_access_read(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !207
  store i64 %1, ptr %f.ptr, align 8, !dbg !207
  ret i64 0, !dbg !207
}

define i64 @MemoryRegion.__field_get_access_write(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !207
  %access_write = load i64, ptr %f.ptr, align 8, !dbg !207
  ret i64 %access_write, !dbg !207
}

define i64 @MemoryRegion.__field_set_access_write(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !207
  store i64 %1, ptr %f.ptr, align 8, !dbg !207
  ret i64 0, !dbg !207
}

define i64 @MemoryRegion.__field_get_access_exec(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !207
  %access_exec = load i64, ptr %f.ptr, align 8, !dbg !207
  ret i64 %access_exec, !dbg !207
}

define i64 @MemoryRegion.__field_set_access_exec(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !207
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !207
  store i64 %1, ptr %f.ptr, align 8, !dbg !207
  ret i64 0, !dbg !207
}

define i64 @new_memory_region(i64 %0, i64 %1, i64 %2) !dbg !208 {
entry:
  %name = alloca i64, align 8, !dbg !207
  store i64 %0, ptr %name, align 8, !dbg !207
  %origin = alloca i64, align 8, !dbg !207
  store i64 %1, ptr %origin, align 8, !dbg !207
  %length = alloca i64, align 8, !dbg !207
  store i64 %2, ptr %length, align 8, !dbg !207
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !209
  %name1 = load i64, ptr %name, align 8, !dbg !209, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !209
  store i64 %name1, ptr %field, align 8, !dbg !209
  %origin2 = load i64, ptr %origin, align 8, !dbg !209, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !209
  store i64 %origin2, ptr %field3, align 8, !dbg !209
  %length4 = load i64, ptr %length, align 8, !dbg !209, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !209
  store i64 %length4, ptr %field5, align 8, !dbg !209
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !209
  store i64 1, ptr %field6, align 8, !dbg !209
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !209
  store i64 0, ptr %field7, align 8, !dbg !209
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !209
  store i64 0, ptr %field8, align 8, !dbg !209
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !209
  ret i64 %struct.i64, !dbg !209
}

define i64 @MemoryLayout.__field_get_regions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !209
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !209
  %regions = load i64, ptr %f.ptr, align 8, !dbg !209
  ret i64 %regions, !dbg !209
}

define i64 @MemoryLayout.__field_set_regions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !209
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !209
  store i64 %1, ptr %f.ptr, align 8, !dbg !209
  ret i64 0, !dbg !209
}

define i64 @new_memory_layout() !dbg !210 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !211
  %call = call i64 @List.new(), !dbg !211
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !211
  store i64 %call, ptr %field, align 8, !dbg !211
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !211
  ret i64 %struct.i64, !dbg !211
}

define i64 @mem_layout_add(i64 %0, i64 %1) !dbg !212 {
entry:
  %layout = alloca i64, align 8, !dbg !211
  store i64 %0, ptr %layout, align 8, !dbg !211
  %region = alloca i64, align 8, !dbg !211
  store i64 %1, ptr %region, align 8, !dbg !211
  %layout1 = load i64, ptr %layout, align 8, !dbg !211, !tbaa !5
  %s.ptr = inttoptr i64 %layout1 to ptr, !dbg !211
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !211
  %regions = load i64, ptr %field, align 8, !dbg !211
  %region2 = load i64, ptr %region, align 8, !dbg !211, !tbaa !5
  %call = call i64 @List.push(i64 %regions, i64 %region2), !dbg !211
  ret i64 %call, !dbg !211
}

define i64 @validate_regions(i64 %0) !dbg !213 {
entry:
  %layout = alloca i64, align 8, !dbg !211
  store i64 %0, ptr %layout, align 8, !dbg !211
  %i_pos = alloca i64, align 8, !dbg !221
  store i64 0, ptr %i_pos, align 8, !dbg !221, !tbaa !5
    #dbg_declare(ptr %i_pos, !215, !DIExpression(), !222)
  %layout1 = load i64, ptr %layout, align 8, !dbg !223, !tbaa !5
  %s.ptr = inttoptr i64 %layout1 to ptr, !dbg !223
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !223
  %regions = load i64, ptr %field, align 8, !dbg !223
  %call = call i64 @List.len(i64 %regions), !dbg !223
  %i = alloca i64, align 8, !dbg !223
  store i64 0, ptr %i, align 8, !dbg !223
  br label %for.cond, !dbg !223

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !223
  %cmp = icmp slt i64 %i2, %call, !dbg !223
  br i1 %cmp, label %for.body, label %for.end, !dbg !223

for.body:                                         ; preds = %for.cond
  %layout3 = load i64, ptr %layout, align 8, !dbg !224, !tbaa !5
  %s.ptr4 = inttoptr i64 %layout3 to ptr, !dbg !224
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !224
  %regions6 = load i64, ptr %field5, align 8, !dbg !224
  %i7 = load i64, ptr %i, align 8, !dbg !224, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %regions6, i64 %i7), !dbg !224
  %a = alloca i64, align 8, !dbg !224
  store i64 %tget, ptr %a, align 8, !dbg !224
    #dbg_declare(ptr %a, !216, !DIExpression(), !225)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !224
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !224
  %length = load i64, ptr %field9, align 8, !dbg !224
  %le = icmp sle i64 %length, 0, !dbg !224
  %le.i64 = zext i1 %le to i64, !dbg !224
  %cond = trunc i64 %le.i64 to i1, !dbg !224
  br i1 %cond, label %then, label %else, !dbg !224

for.inc:                                          ; preds = %for.end30
  %i.cur79 = load i64, ptr %i, align 8, !dbg !226
  %i.next80 = add i64 %i.cur79, 1, !dbg !226
  store i64 %i.next80, ptr %i, align 8, !dbg !226
  br label %for.cond, !dbg !226

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !227

then:                                             ; preds = %for.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !228

else:                                             ; preds = %for.body
  br label %merge, !dbg !228

merge:                                            ; preds = %else
  %s.ptr10 = inttoptr i64 %tget to ptr, !dbg !228
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !228
  %access_read = load i64, ptr %field11, align 8, !dbg !228
  %not.cmp = icmp eq i64 %access_read, 0, !dbg !228
  %not = zext i1 %not.cmp to i64, !dbg !228
  %cond12 = trunc i64 %not to i1, !dbg !228
  br i1 %cond12, label %then13, label %else14, !dbg !228

then13:                                           ; preds = %merge
  %s.ptr16 = inttoptr i64 %tget to ptr, !dbg !228
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !228
  %access_write = load i64, ptr %field17, align 8, !dbg !228
  %eq = icmp eq i64 %access_write, 1, !dbg !228
  %eq.i64 = zext i1 %eq to i64, !dbg !228
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !228
  br i1 %cond18, label %then19, label %else20, !dbg !228

else14:                                           ; preds = %merge
  br label %merge15, !dbg !229

merge15:                                          ; preds = %else14, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else14 ], !dbg !229
  %j_pos = alloca i64, align 8, !dbg !230
  store i64 0, ptr %j_pos, align 8, !dbg !230, !tbaa !5
    #dbg_declare(ptr %j_pos, !217, !DIExpression(), !231)
  %layout22 = load i64, ptr %layout, align 8, !dbg !232, !tbaa !5
  %s.ptr23 = inttoptr i64 %layout22 to ptr, !dbg !232
  %field24 = getelementptr inbounds nuw { i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !232
  %regions25 = load i64, ptr %field24, align 8, !dbg !232
  %call26 = call i64 @List.len(i64 %regions25), !dbg !232
  %j = alloca i64, align 8, !dbg !232
  store i64 0, ptr %j, align 8, !dbg !232
  br label %for.cond27, !dbg !232

then19:                                           ; preds = %then13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !229

else20:                                           ; preds = %then13
  br label %merge21, !dbg !229

merge21:                                          ; preds = %else20
  br label %merge15, !dbg !229

for.cond27:                                       ; preds = %for.inc29, %merge15
  %i31 = load i64, ptr %j, align 8, !dbg !232
  %cmp32 = icmp slt i64 %i31, %call26, !dbg !232
  br i1 %cmp32, label %for.body28, label %for.end30, !dbg !232

for.body28:                                       ; preds = %for.cond27
  %j_pos33 = load i64, ptr %j_pos, align 8, !dbg !232, !tbaa !5
  %i_pos34 = load i64, ptr %i_pos, align 8, !dbg !232, !tbaa !5
  %gt = icmp sgt i64 %j_pos33, %i_pos34, !dbg !232
  %gt.i64 = zext i1 %gt to i64, !dbg !232
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !232
  br i1 %cond35, label %then36, label %else37, !dbg !232

for.inc29:                                        ; preds = %merge38
  %i.cur = load i64, ptr %j, align 8, !dbg !233
  %i.next = add i64 %i.cur, 1, !dbg !233
  store i64 %i.next, ptr %j, align 8, !dbg !233
  br label %for.cond27, !dbg !233

for.end30:                                        ; preds = %for.cond27
  %i_pos77 = load i64, ptr %i_pos, align 8, !dbg !226, !tbaa !5
  %add78 = add i64 %i_pos77, 1, !dbg !226
  store i64 %add78, ptr %i_pos, align 8, !dbg !226, !tbaa !5
  br label %for.inc, !dbg !226

then36:                                           ; preds = %for.body28
  %layout39 = load i64, ptr %layout, align 8, !dbg !234, !tbaa !5
  %s.ptr40 = inttoptr i64 %layout39 to ptr, !dbg !234
  %field41 = getelementptr inbounds nuw { i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !234
  %regions42 = load i64, ptr %field41, align 8, !dbg !234
  %j43 = load i64, ptr %j, align 8, !dbg !234, !tbaa !5
  %tget44 = call i64 @__typed_list_get_8(i64 %regions42, i64 %j43), !dbg !234
  %b = alloca i64, align 8, !dbg !234
  store i64 %tget44, ptr %b, align 8, !dbg !234
    #dbg_declare(ptr %b, !218, !DIExpression(), !235)
  %s.ptr45 = inttoptr i64 %tget to ptr, !dbg !236
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !236
  %origin = load i64, ptr %field46, align 8, !dbg !236
  %s.ptr47 = inttoptr i64 %tget to ptr, !dbg !236
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !236
  %length49 = load i64, ptr %field48, align 8, !dbg !236
  %add = add i64 %origin, %length49, !dbg !236
  %a_end = alloca i64, align 8, !dbg !236
  store i64 %add, ptr %a_end, align 8, !dbg !236
    #dbg_declare(ptr %a_end, !219, !DIExpression(), !237)
  %s.ptr50 = inttoptr i64 %tget44 to ptr, !dbg !238
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !238
  %origin52 = load i64, ptr %field51, align 8, !dbg !238
  %s.ptr53 = inttoptr i64 %tget44 to ptr, !dbg !238
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !238
  %length55 = load i64, ptr %field54, align 8, !dbg !238
  %add56 = add i64 %origin52, %length55, !dbg !238
  %b_end = alloca i64, align 8, !dbg !238
  store i64 %add56, ptr %b_end, align 8, !dbg !238
    #dbg_declare(ptr %b_end, !220, !DIExpression(), !239)
  %s.ptr57 = inttoptr i64 %tget to ptr, !dbg !238
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !238
  %origin59 = load i64, ptr %field58, align 8, !dbg !238
  %lt = icmp slt i64 %origin59, %add56, !dbg !238
  %lt.i64 = zext i1 %lt to i64, !dbg !238
  %cond60 = trunc i64 %lt.i64 to i1, !dbg !238
  br i1 %cond60, label %then61, label %else62, !dbg !238

else37:                                           ; preds = %for.body28
  br label %merge38, !dbg !240

merge38:                                          ; preds = %else37, %merge63
  %ifval74 = phi i64 [ %ifval73, %merge63 ], [ 0, %else37 ], !dbg !240
  %j_pos75 = load i64, ptr %j_pos, align 8, !dbg !233, !tbaa !5
  %add76 = add i64 %j_pos75, 1, !dbg !233
  store i64 %add76, ptr %j_pos, align 8, !dbg !233, !tbaa !5
  br label %for.inc29, !dbg !233

then61:                                           ; preds = %then36
  %s.ptr64 = inttoptr i64 %tget44 to ptr, !dbg !238
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !238
  %origin66 = load i64, ptr %field65, align 8, !dbg !238
  %lt67 = icmp slt i64 %origin66, %add, !dbg !238
  %lt.i6468 = zext i1 %lt67 to i64, !dbg !238
  %cond69 = trunc i64 %lt.i6468 to i1, !dbg !238
  br i1 %cond69, label %then70, label %else71, !dbg !238

else62:                                           ; preds = %then36
  br label %merge63, !dbg !240

merge63:                                          ; preds = %else62, %merge72
  %ifval73 = phi i64 [ 0, %merge72 ], [ 0, %else62 ], !dbg !240
  br label %merge38, !dbg !240

then70:                                           ; preds = %then61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !240

else71:                                           ; preds = %then61
  br label %merge72, !dbg !240

merge72:                                          ; preds = %else71
  br label %merge63, !dbg !240
}

define i64 @find_region(i64 %0, i64 %1) !dbg !241 {
entry:
  %layout = alloca i64, align 8, !dbg !227
  store i64 %0, ptr %layout, align 8, !dbg !227
  %addr = alloca i64, align 8, !dbg !227
  store i64 %1, ptr %addr, align 8, !dbg !227
  %pos = alloca i64, align 8, !dbg !246
  store i64 0, ptr %pos, align 8, !dbg !246, !tbaa !5
    #dbg_declare(ptr %pos, !243, !DIExpression(), !247)
  %layout1 = load i64, ptr %layout, align 8, !dbg !248, !tbaa !5
  %s.ptr = inttoptr i64 %layout1 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !248
  %regions = load i64, ptr %field, align 8, !dbg !248
  %call = call i64 @List.len(i64 %regions), !dbg !248
  %idx = alloca i64, align 8, !dbg !248
  store i64 0, ptr %idx, align 8, !dbg !248
  br label %for.cond, !dbg !248

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %idx, align 8, !dbg !248
  %cmp = icmp slt i64 %i, %call, !dbg !248
  br i1 %cmp, label %for.body, label %for.end, !dbg !248

for.body:                                         ; preds = %for.cond
  %layout2 = load i64, ptr %layout, align 8, !dbg !249, !tbaa !5
  %s.ptr3 = inttoptr i64 %layout2 to ptr, !dbg !249
  %field4 = getelementptr inbounds nuw { i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !249
  %regions5 = load i64, ptr %field4, align 8, !dbg !249
  %idx6 = load i64, ptr %idx, align 8, !dbg !249, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %regions5, i64 %idx6), !dbg !249
  %r = alloca i64, align 8, !dbg !249
  store i64 %tget, ptr %r, align 8, !dbg !249
    #dbg_declare(ptr %r, !244, !DIExpression(), !250)
  %addr7 = load i64, ptr %addr, align 8, !dbg !249, !tbaa !5
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !249
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !249
  %origin = load i64, ptr %field9, align 8, !dbg !249
  %ge = icmp sge i64 %addr7, %origin, !dbg !249
  %ge.i64 = zext i1 %ge to i64, !dbg !249
  %cond = trunc i64 %ge.i64 to i1, !dbg !249
  br i1 %cond, label %then, label %else, !dbg !249

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %idx, align 8, !dbg !251
  %i.next = add i64 %i.cur, 1, !dbg !251
  store i64 %i.next, ptr %idx, align 8, !dbg !251
  br label %for.cond, !dbg !251

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !252

then:                                             ; preds = %for.body
  %s.ptr10 = inttoptr i64 %tget to ptr, !dbg !253
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !253
  %origin12 = load i64, ptr %field11, align 8, !dbg !253
  %s.ptr13 = inttoptr i64 %tget to ptr, !dbg !253
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !253
  %length = load i64, ptr %field14, align 8, !dbg !253
  %add = add i64 %origin12, %length, !dbg !253
  %region_end = alloca i64, align 8, !dbg !253
  store i64 %add, ptr %region_end, align 8, !dbg !253
    #dbg_declare(ptr %region_end, !245, !DIExpression(), !254)
  %addr15 = load i64, ptr %addr, align 8, !dbg !253, !tbaa !5
  %lt = icmp slt i64 %addr15, %add, !dbg !253
  %lt.i64 = zext i1 %lt to i64, !dbg !253
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !253
  br i1 %cond16, label %then17, label %else18, !dbg !253

else:                                             ; preds = %for.body
  br label %merge, !dbg !255

merge:                                            ; preds = %else, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else ], !dbg !255
  %pos21 = load i64, ptr %pos, align 8, !dbg !251, !tbaa !5
  %add22 = add i64 %pos21, 1, !dbg !251
  store i64 %add22, ptr %pos, align 8, !dbg !251, !tbaa !5
  br label %for.inc, !dbg !251

then17:                                           ; preds = %then
  %pos20 = load i64, ptr %pos, align 8, !dbg !255, !tbaa !5
  ret i64 %pos20, !dbg !255

else18:                                           ; preds = %then
  br label %merge19, !dbg !255

merge19:                                          ; preds = %else18
  br label %merge, !dbg !255
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/boot.vl", directory: ".")
!2 = distinct !DISubprogram(name: "boot_cap_id", linkageName: "boot_cap_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 23, column: 40, scope: !2)
!10 = !DILocation(line: 25, column: 5, scope: !2)
!11 = !DILocation(line: 18, column: 38, scope: !2)
!12 = !DILocation(line: 19, column: 40, scope: !2)
!13 = !DILocation(line: 20, column: 36, scope: !2)
!14 = !DILocation(line: 21, column: 38, scope: !2)
!15 = !DILocation(line: 22, column: 43, scope: !2)
!16 = distinct !DISubprogram(name: "boot_cap_name", linkageName: "boot_cap_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 28, column: 18, scope: !16)
!18 = !DILocation(line: 29, column: 18, scope: !16)
!19 = !DILocation(line: 30, column: 18, scope: !16)
!20 = !DILocation(line: 31, column: 18, scope: !16)
!21 = !DILocation(line: 32, column: 18, scope: !16)
!22 = !DILocation(line: 33, column: 18, scope: !16)
!23 = !DILocation(line: 34, column: 5, scope: !16)
!24 = distinct !DISubprogram(name: "boot_cap_count", linkageName: "boot_cap_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 37, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "get_implicit_requires", linkageName: "get_implicit_requires", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "d", scope: !26, file: !1, line: 40, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocation(line: 40, column: 5, scope: !26)
!31 = !DILocation(line: 40, scope: !26)
!32 = !DILocation(line: 45, column: 5, scope: !26)
!33 = distinct !DISubprogram(name: "list_has_i32", linkageName: "list_has_i32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 50, column: 5, scope: !33)
!35 = !DILocation(line: 51, column: 31, scope: !33)
!36 = !DILocation(line: 53, column: 5, scope: !33)
!37 = distinct !DISubprogram(name: "all_caps_available", linkageName: "all_caps_available", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 56, column: 5, scope: !37)
!39 = !DILocation(line: 57, column: 57, scope: !37)
!40 = !DILocation(line: 59, column: 5, scope: !37)
!41 = distinct !DISubprogram(name: "mark_bool_at", linkageName: "mark_bool_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43, !44}
!43 = !DILocalVariable(name: "result", scope: !41, file: !1, line: 62, type: !29)
!44 = !DILocalVariable(name: "k", scope: !41, file: !1, line: 63, type: !29)
!45 = !DILocation(line: 62, column: 5, scope: !41)
!46 = !DILocation(line: 62, scope: !41)
!47 = !DILocation(line: 63, column: 5, scope: !41)
!48 = !DILocation(line: 63, scope: !41)
!49 = !DILocation(line: 64, column: 5, scope: !41)
!50 = !DILocation(line: 66, column: 11, scope: !41)
!51 = !DILocation(line: 68, column: 5, scope: !41)
!52 = distinct !DISubprogram(name: "new_boot_fn", linkageName: "new_boot_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 84, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "boot_fn_add_requires", linkageName: "boot_fn_add_requires", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = distinct !DISubprogram(name: "boot_fn_add_provides", linkageName: "boot_fn_add_provides", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = distinct !DISubprogram(name: "validate_boot_function", linkageName: "validate_boot_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58}
!58 = !DILocalVariable(name: "imp", scope: !56, file: !1, line: 116, type: !29)
!59 = !DILocation(line: 109, column: 25, scope: !56)
!60 = !DILocation(line: 110, column: 56, scope: !56)
!61 = !DILocation(line: 111, column: 51, scope: !56)
!62 = !DILocation(line: 112, column: 35, scope: !56)
!63 = !DILocation(line: 113, column: 33, scope: !56)
!64 = !DILocation(line: 115, column: 9, scope: !56)
!65 = !DILocation(line: 117, column: 67, scope: !56)
!66 = !DILocation(line: 120, column: 5, scope: !56)
!67 = !DILocation(line: 116, column: 13, scope: !56)
!68 = !DILocation(line: 116, scope: !56)
!69 = distinct !DISubprogram(name: "new_boot_sequence", linkageName: "new_boot_sequence", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 130, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "boot_seq_add", linkageName: "boot_seq_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 136, column: 39, scope: !71)
!73 = distinct !DISubprogram(name: "boot_seq_validate", linkageName: "boot_seq_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76}
!75 = !DILocalVariable(name: "func", scope: !73, file: !1, line: 142, type: !29)
!76 = !DILocalVariable(name: "err", scope: !73, file: !1, line: 143, type: !29)
!77 = !DILocation(line: 140, column: 32, scope: !73)
!78 = !DILocation(line: 141, column: 5, scope: !73)
!79 = !DILocation(line: 142, column: 9, scope: !73)
!80 = !DILocation(line: 142, scope: !73)
!81 = !DILocation(line: 143, column: 9, scope: !73)
!82 = !DILocation(line: 143, scope: !73)
!83 = !DILocation(line: 144, column: 24, scope: !73)
!84 = !DILocation(line: 146, column: 5, scope: !73)
!85 = distinct !DISubprogram(name: "validate_capability_chain", linkageName: "validate_capability_chain", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87}
!87 = !DILocalVariable(name: "order", scope: !85, file: !1, line: 172, type: !29)
!88 = !DILocation(line: 168, column: 5, scope: !89)
!89 = distinct !DISubprogram(name: "diagnose_boot_failure", linkageName: "diagnose_boot_failure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92, !93}
!91 = !DILocalVariable(name: "ui", scope: !89, file: !1, line: 155, type: !29)
!92 = !DILocalVariable(name: "rc", scope: !89, file: !1, line: 159, type: !29)
!93 = !DILocalVariable(name: "cn", scope: !89, file: !1, line: 161, type: !29)
!94 = !DILocation(line: 172, column: 5, scope: !85)
!95 = !DILocation(line: 172, scope: !85)
!96 = !DILocation(line: 173, column: 37, scope: !85)
!97 = !DILocation(line: 174, column: 5, scope: !85)
!98 = distinct !DISubprogram(name: "cap_is_provided", linkageName: "cap_is_provided", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 151, column: 5, scope: !98)
!100 = !DILocation(line: 151, column: 82, scope: !98)
!101 = !DILocation(line: 152, column: 5, scope: !98)
!102 = !DILocation(line: 155, column: 5, scope: !89)
!103 = !DILocation(line: 155, scope: !89)
!104 = !DILocation(line: 156, column: 5, scope: !89)
!105 = !DILocation(line: 166, column: 12, scope: !89)
!106 = !DILocation(line: 158, column: 13, scope: !89)
!107 = !DILocation(line: 162, column: 21, scope: !89)
!108 = !DILocation(line: 159, column: 17, scope: !89)
!109 = !DILocation(line: 159, scope: !89)
!110 = !DILocation(line: 161, column: 21, scope: !89)
!111 = !DILocation(line: 161, scope: !89)
!112 = distinct !DISubprogram(name: "compute_boot_order", linkageName: "compute_boot_order", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125}
!114 = !DILocalVariable(name: "result", scope: !112, file: !1, line: 202, type: !29)
!115 = !DILocalVariable(name: "visited", scope: !112, file: !1, line: 203, type: !29)
!116 = !DILocalVariable(name: "available", scope: !112, file: !1, line: 204, type: !29)
!117 = !DILocalVariable(name: "changed", scope: !112, file: !1, line: 206, type: !29)
!118 = !DILocalVariable(name: "best_found", scope: !112, file: !1, line: 209, type: !29)
!119 = !DILocalVariable(name: "best_ci", scope: !112, file: !1, line: 210, type: !29)
!120 = !DILocalVariable(name: "best_prio", scope: !112, file: !1, line: 211, type: !29)
!121 = !DILocalVariable(name: "ci", scope: !112, file: !1, line: 212, type: !29)
!122 = !DILocalVariable(name: "func", scope: !112, file: !1, line: 215, type: !29)
!123 = !DILocalVariable(name: "vi", scope: !112, file: !1, line: 229, type: !29)
!124 = !DILocalVariable(name: "chosen", scope: !112, file: !1, line: 232, type: !29)
!125 = !DILocalVariable(name: "prov", scope: !112, file: !1, line: 234, type: !29)
!126 = !DILocation(line: 196, column: 5, scope: !127)
!127 = distinct !DISubprogram(name: "check_unreachable_caps", linkageName: "check_unreachable_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130, !131, !132, !133}
!129 = !DILocalVariable(name: "provided", scope: !127, file: !1, line: 182, type: !29)
!130 = !DILocalVariable(name: "func", scope: !127, file: !1, line: 184, type: !29)
!131 = !DILocalVariable(name: "cap", scope: !127, file: !1, line: 186, type: !29)
!132 = !DILocalVariable(name: "missing", scope: !127, file: !1, line: 190, type: !29)
!133 = !DILocalVariable(name: "c", scope: !127, file: !1, line: 191, type: !29)
!134 = !DILocation(line: 202, column: 5, scope: !112)
!135 = !DILocation(line: 202, scope: !112)
!136 = !DILocation(line: 203, column: 5, scope: !112)
!137 = !DILocation(line: 203, scope: !112)
!138 = !DILocation(line: 204, column: 5, scope: !112)
!139 = !DILocation(line: 204, scope: !112)
!140 = !DILocation(line: 205, column: 5, scope: !112)
!141 = !DILocation(line: 206, column: 5, scope: !112)
!142 = !DILocation(line: 206, scope: !112)
!143 = !DILocation(line: 207, column: 5, scope: !112)
!144 = !DILocation(line: 208, column: 17, scope: !112)
!145 = !DILocation(line: 209, column: 9, scope: !112)
!146 = !DILocation(line: 209, scope: !112)
!147 = !DILocation(line: 210, column: 9, scope: !112)
!148 = !DILocation(line: 210, scope: !112)
!149 = !DILocation(line: 211, column: 9, scope: !112)
!150 = !DILocation(line: 211, scope: !112)
!151 = !DILocation(line: 212, column: 9, scope: !112)
!152 = !DILocation(line: 212, scope: !112)
!153 = !DILocation(line: 213, column: 9, scope: !112)
!154 = !DILocation(line: 245, column: 5, scope: !112)
!155 = !DILocation(line: 224, column: 16, scope: !112)
!156 = !DILocation(line: 215, column: 17, scope: !112)
!157 = !DILocation(line: 215, scope: !112)
!158 = !{!159, !159, i64 0}
!159 = !{!"vela_ptr", !7, i64 0}
!160 = !DILocation(line: 220, column: 35, scope: !112)
!161 = !DILocation(line: 218, column: 36, scope: !112)
!162 = !DILocation(line: 219, column: 33, scope: !112)
!163 = !DILocation(line: 228, column: 21, scope: !112)
!164 = !DILocation(line: 229, column: 13, scope: !112)
!165 = !DILocation(line: 229, scope: !112)
!166 = !DILocation(line: 230, column: 13, scope: !112)
!167 = !DILocation(line: 242, column: 21, scope: !112)
!168 = !DILocation(line: 240, column: 20, scope: !112)
!169 = !DILocation(line: 232, column: 21, scope: !112)
!170 = !DILocation(line: 232, scope: !112)
!171 = !DILocation(line: 233, column: 21, scope: !112)
!172 = !DILocation(line: 234, column: 25, scope: !112)
!173 = !DILocation(line: 234, scope: !112)
!174 = distinct !DISubprogram(name: "detect_capability_cycle", linkageName: "detect_capability_cycle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176}
!176 = !DILocalVariable(name: "order", scope: !174, file: !1, line: 177, type: !29)
!177 = !DILocation(line: 177, column: 5, scope: !174)
!178 = !DILocation(line: 177, scope: !174)
!179 = !DILocation(line: 178, column: 37, scope: !174)
!180 = !DILocation(line: 179, column: 5, scope: !174)
!181 = !DILocation(line: 182, column: 5, scope: !127)
!182 = !DILocation(line: 182, scope: !127)
!183 = !DILocation(line: 183, column: 5, scope: !127)
!184 = !DILocation(line: 184, column: 9, scope: !127)
!185 = !DILocation(line: 184, scope: !127)
!186 = !DILocation(line: 185, column: 9, scope: !127)
!187 = !DILocation(line: 186, column: 13, scope: !127)
!188 = !DILocation(line: 190, column: 5, scope: !127)
!189 = !DILocation(line: 190, scope: !127)
!190 = !DILocation(line: 191, column: 5, scope: !127)
!191 = !DILocation(line: 191, scope: !127)
!192 = !DILocation(line: 192, column: 5, scope: !127)
!193 = !DILocation(line: 186, scope: !127)
!194 = !DILocation(line: 194, column: 11, scope: !127)
!195 = distinct !DISubprogram(name: "entry_point_attributes", linkageName: "entry_point_attributes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197}
!197 = !DILocalVariable(name: "sec", scope: !195, file: !1, line: 252, type: !29)
!198 = !DILocation(line: 251, column: 27, scope: !195)
!199 = !DILocation(line: 252, column: 5, scope: !195)
!200 = !DILocation(line: 252, scope: !195)
!201 = !DILocation(line: 254, column: 9, scope: !195)
!202 = !DILocation(line: 256, column: 5, scope: !195)
!203 = distinct !DISubprogram(name: "boot_link_section", linkageName: "boot_link_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!204 = !DILocation(line: 259, column: 5, scope: !205)
!205 = distinct !DISubprogram(name: "naked_function_attributes", linkageName: "naked_function_attributes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!206 = !DILocation(line: 262, column: 33, scope: !203)
!207 = !DILocation(line: 263, column: 5, scope: !203)
!208 = distinct !DISubprogram(name: "new_memory_region", linkageName: "new_memory_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = !DILocation(line: 277, column: 5, scope: !208)
!210 = distinct !DISubprogram(name: "new_memory_layout", linkageName: "new_memory_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!211 = !DILocation(line: 293, column: 5, scope: !210)
!212 = distinct !DISubprogram(name: "mem_layout_add", linkageName: "mem_layout_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!213 = distinct !DISubprogram(name: "validate_regions", linkageName: "validate_regions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217, !218, !219, !220}
!215 = !DILocalVariable(name: "i_pos", scope: !213, file: !1, line: 299, type: !29)
!216 = !DILocalVariable(name: "a", scope: !213, file: !1, line: 301, type: !29)
!217 = !DILocalVariable(name: "j_pos", scope: !213, file: !1, line: 306, type: !29)
!218 = !DILocalVariable(name: "b", scope: !213, file: !1, line: 309, type: !29)
!219 = !DILocalVariable(name: "a_end", scope: !213, file: !1, line: 310, type: !29)
!220 = !DILocalVariable(name: "b_end", scope: !213, file: !1, line: 311, type: !29)
!221 = !DILocation(line: 299, column: 5, scope: !213)
!222 = !DILocation(line: 299, scope: !213)
!223 = !DILocation(line: 300, column: 5, scope: !213)
!224 = !DILocation(line: 301, column: 9, scope: !213)
!225 = !DILocation(line: 301, scope: !213)
!226 = !DILocation(line: 318, column: 15, scope: !213)
!227 = !DILocation(line: 320, column: 5, scope: !213)
!228 = !DILocation(line: 302, column: 28, scope: !213)
!229 = !DILocation(line: 304, column: 41, scope: !213)
!230 = !DILocation(line: 306, column: 9, scope: !213)
!231 = !DILocation(line: 306, scope: !213)
!232 = !DILocation(line: 307, column: 9, scope: !213)
!233 = !DILocation(line: 316, column: 19, scope: !213)
!234 = !DILocation(line: 309, column: 17, scope: !213)
!235 = !DILocation(line: 309, scope: !213)
!236 = !DILocation(line: 310, column: 17, scope: !213)
!237 = !DILocation(line: 310, scope: !213)
!238 = !DILocation(line: 311, column: 17, scope: !213)
!239 = !DILocation(line: 311, scope: !213)
!240 = !DILocation(line: 313, column: 43, scope: !213)
!241 = distinct !DISubprogram(name: "find_region", linkageName: "find_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243, !244, !245}
!243 = !DILocalVariable(name: "pos", scope: !241, file: !1, line: 323, type: !29)
!244 = !DILocalVariable(name: "r", scope: !241, file: !1, line: 325, type: !29)
!245 = !DILocalVariable(name: "region_end", scope: !241, file: !1, line: 327, type: !29)
!246 = !DILocation(line: 323, column: 5, scope: !241)
!247 = !DILocation(line: 323, scope: !241)
!248 = !DILocation(line: 324, column: 5, scope: !241)
!249 = !DILocation(line: 325, column: 9, scope: !241)
!250 = !DILocation(line: 325, scope: !241)
!251 = !DILocation(line: 330, column: 13, scope: !241)
!252 = !DILocation(line: 332, column: 5, scope: !241)
!253 = !DILocation(line: 327, column: 13, scope: !241)
!254 = !DILocation(line: 327, scope: !241)
!255 = !DILocation(line: 328, column: 36, scope: !241)

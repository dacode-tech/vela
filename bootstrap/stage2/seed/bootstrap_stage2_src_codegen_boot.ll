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

define i32 @boot_cap_id(i64 %0) !dbg !2 {
entry:
  %cap = alloca i64, align 8
  store i64 %0, ptr %cap, align 8
  %cap1 = load i64, ptr %cap, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %cap1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i32 99, !dbg !6

match.arm:                                        ; preds = %entry
  ret i32 0, !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i32 1, !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret i32 2, !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret i32 3, !dbg !10

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !10
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !10

match.arm11:                                      ; preds = %match.next10
  ret i32 4, !dbg !11

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !11
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret i32 5, !dbg !5
}

define ptr @boot_cap_name(i32 %0) !dbg !12 {
entry:
  %id = alloca i64, align 8, !dbg !6
  %p.nat = sext i32 %0 to i64, !dbg !6
  store i64 %p.nat, ptr %id, align 8, !dbg !6
  %id1 = load i64, ptr %id, align 8, !dbg !6
  %eq = icmp eq i64 %id1, 0, !dbg !6
  %eq.i64 = zext i1 %eq to i64, !dbg !6
  %cond = trunc i64 %eq.i64 to i1, !dbg !6
  br i1 %cond, label %then, label %else, !dbg !6

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !13
  %eq3 = icmp eq i64 %id2, 1, !dbg !13
  %eq.i644 = zext i1 %eq3 to i64, !dbg !13
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !13
  br i1 %cond5, label %then6, label %else7, !dbg !13

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !14

else7:                                            ; preds = %merge
  br label %merge8, !dbg !14

merge8:                                           ; preds = %else7
  %id9 = load i64, ptr %id, align 8, !dbg !14
  %eq10 = icmp eq i64 %id9, 2, !dbg !14
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !14
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !14
  br i1 %cond12, label %then13, label %else14, !dbg !14

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !15

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !15

merge15:                                          ; preds = %else14
  %id16 = load i64, ptr %id, align 8, !dbg !15
  %eq17 = icmp eq i64 %id16, 3, !dbg !15
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !15
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !15
  br i1 %cond19, label %then20, label %else21, !dbg !15

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !16

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !16

merge22:                                          ; preds = %else21
  %id23 = load i64, ptr %id, align 8, !dbg !16
  %eq24 = icmp eq i64 %id23, 4, !dbg !16
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !16
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !16
  br i1 %cond26, label %then27, label %else28, !dbg !16

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !17

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !17

merge29:                                          ; preds = %else28
  %id30 = load i64, ptr %id, align 8, !dbg !17
  %eq31 = icmp eq i64 %id30, 5, !dbg !17
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !17
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !17
  br i1 %cond33, label %then34, label %else35, !dbg !17

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !18

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !18

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !19
}

define i32 @boot_cap_count() !dbg !20 {
entry:
  ret i32 6, !dbg !21
}

define ptr @get_implicit_requires(i32 %0) !dbg !22 {
entry:
  %cap_id = alloca i64, align 8, !dbg !21
  %p.nat = sext i32 %0 to i64, !dbg !21
  store i64 %p.nat, ptr %cap_id, align 8, !dbg !21
  %d = alloca i64, align 8, !dbg !26
  %call = call i64 @List.new(), !dbg !26
  store i64 %call, ptr %d, align 8, !dbg !26
    #dbg_declare(ptr %d, !24, !DIExpression(), !27)
  %cap_id1 = load i64, ptr %cap_id, align 8, !dbg !26
  %eq = icmp eq i64 %cap_id1, 2, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %d2 = load i64, ptr %d, align 8, !dbg !26
  %call3 = call i64 @List.push(i64 %d2, i64 0), !dbg !26
  br label %merge, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !26
  %cap_id4 = load i64, ptr %cap_id, align 8, !dbg !26
  %eq5 = icmp eq i64 %cap_id4, 3, !dbg !26
  %eq.i646 = zext i1 %eq5 to i64, !dbg !26
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !26
  br i1 %cond7, label %then8, label %else9, !dbg !26

then8:                                            ; preds = %merge
  %d11 = load i64, ptr %d, align 8, !dbg !26
  %call12 = call i64 @List.push(i64 %d11, i64 2), !dbg !26
  br label %merge10, !dbg !26

else9:                                            ; preds = %merge
  br label %merge10, !dbg !26

merge10:                                          ; preds = %else9, %then8
  %ifval13 = phi i64 [ %call12, %then8 ], [ 0, %else9 ], !dbg !26
  %cap_id14 = load i64, ptr %cap_id, align 8, !dbg !26
  %eq15 = icmp eq i64 %cap_id14, 5, !dbg !26
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !26
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !26
  br i1 %cond17, label %then18, label %else19, !dbg !26

then18:                                           ; preds = %merge10
  %d21 = load i64, ptr %d, align 8, !dbg !26
  %call22 = call i64 @List.push(i64 %d21, i64 0), !dbg !26
  br label %merge20, !dbg !26

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !26

merge20:                                          ; preds = %else19, %then18
  %ifval23 = phi i64 [ %call22, %then18 ], [ 0, %else19 ], !dbg !26
  %cap_id24 = load i64, ptr %cap_id, align 8, !dbg !26
  %eq25 = icmp eq i64 %cap_id24, 5, !dbg !26
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !26
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !26
  br i1 %cond27, label %then28, label %else29, !dbg !26

then28:                                           ; preds = %merge20
  %d31 = load i64, ptr %d, align 8, !dbg !26
  %call32 = call i64 @List.push(i64 %d31, i64 1), !dbg !26
  br label %merge30, !dbg !26

else29:                                           ; preds = %merge20
  br label %merge30, !dbg !26

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !26
  %d34 = load i64, ptr %d, align 8, !dbg !28
  %ret.ptr = inttoptr i64 %d34 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i1 @list_has_i32(ptr %0, i32 %1) !dbg !29 {
entry:
  %list = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %list, align 8, !dbg !28
  %val = alloca i64, align 8, !dbg !28
  %p.nat = sext i32 %1 to i64, !dbg !28
  store i64 %p.nat, ptr %val, align 8, !dbg !28
  %list1 = load i64, ptr %list, align 8, !dbg !30
  %call = call i64 @List.len(i64 %list1), !dbg !30
  %idx = alloca i64, align 8, !dbg !30
  store i64 0, ptr %idx, align 8, !dbg !30
  br label %for.cond, !dbg !30

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %idx, align 8, !dbg !30
  %cmp = icmp slt i64 %i, %call, !dbg !30
  br i1 %cmp, label %for.body, label %for.end, !dbg !30

for.body:                                         ; preds = %for.cond
  %list2 = load i64, ptr %list, align 8, !dbg !30
  %idx3 = load i64, ptr %idx, align 8, !dbg !30
  %idx4 = call i64 @List.__index(i64 %list2, i64 %idx3), !dbg !30
  %val5 = load i64, ptr %val, align 8, !dbg !30
  %eq = icmp eq i64 %idx4, %val5, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %idx, align 8, !dbg !31
  %i.next = add i64 %i.cur, 1, !dbg !31
  store i64 %i.next, ptr %idx, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !32

then:                                             ; preds = %for.body
  ret i1 true, !dbg !31

else:                                             ; preds = %for.body
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  br label %for.inc, !dbg !31
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i1 @all_caps_available(ptr %0, ptr %1) !dbg !33 {
entry:
  %requires = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %requires, align 8, !dbg !32
  %available = alloca ptr, align 8, !dbg !32
  store ptr %1, ptr %available, align 8, !dbg !32
  %requires1 = load i64, ptr %requires, align 8, !dbg !34
  %call = call i64 @List.len(i64 %requires1), !dbg !34
  %idx = alloca i64, align 8, !dbg !34
  store i64 0, ptr %idx, align 8, !dbg !34
  br label %for.cond, !dbg !34

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %idx, align 8, !dbg !34
  %cmp = icmp slt i64 %i, %call, !dbg !34
  br i1 %cmp, label %for.body, label %for.end, !dbg !34

for.body:                                         ; preds = %for.cond
  %available2 = load i64, ptr %available, align 8, !dbg !34
  %requires3 = load i64, ptr %requires, align 8, !dbg !34
  %idx4 = load i64, ptr %idx, align 8, !dbg !34
  %idx5 = call i64 @List.__index(i64 %requires3, i64 %idx4), !dbg !34
  %a.ptr = inttoptr i64 %available2 to ptr, !dbg !34
  %a.i32 = trunc i64 %idx5 to i32, !dbg !34
  %call6 = call i1 @list_has_i32(ptr %a.ptr, i32 %a.i32), !dbg !34
  %p.nat = zext i1 %call6 to i64, !dbg !34
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !34
  %not = zext i1 %not.cmp to i64, !dbg !34
  %cond = trunc i64 %not to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %idx, align 8, !dbg !35
  %i.next = add i64 %i.cur, 1, !dbg !35
  store i64 %i.next, ptr %idx, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !36

then:                                             ; preds = %for.body
  ret i1 false, !dbg !35

else:                                             ; preds = %for.body
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  br label %for.inc, !dbg !35
}

define internal ptr @mark_bool_at(ptr %0, i32 %1) !dbg !37 {
entry:
  %list = alloca i64, align 8, !dbg !36
  store ptr %0, ptr %list, align 8, !dbg !36
  %pos = alloca i64, align 8, !dbg !36
  %p.nat = sext i32 %1 to i64, !dbg !36
  store i64 %p.nat, ptr %pos, align 8, !dbg !36
  %result = alloca i64, align 8, !dbg !41
  %call = call i64 @List.new(), !dbg !41
  store i64 %call, ptr %result, align 8, !dbg !41
    #dbg_declare(ptr %result, !39, !DIExpression(), !42)
  %k = alloca i64, align 8, !dbg !43
  store i64 0, ptr %k, align 8, !dbg !43
    #dbg_declare(ptr %k, !40, !DIExpression(), !44)
  %list1 = load i64, ptr %list, align 8, !dbg !45
  %call2 = call i64 @List.len(i64 %list1), !dbg !45
  %iter = alloca i64, align 8, !dbg !45
  store i64 0, ptr %iter, align 8, !dbg !45
  br label %for.cond, !dbg !45

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %iter, align 8, !dbg !45
  %cmp = icmp slt i64 %i, %call2, !dbg !45
  br i1 %cmp, label %for.body, label %for.end, !dbg !45

for.body:                                         ; preds = %for.cond
  %k3 = load i64, ptr %k, align 8, !dbg !45
  %pos4 = load i64, ptr %pos, align 8, !dbg !45
  %eq = icmp eq i64 %k3, %pos4, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %iter, align 8, !dbg !46
  %i.next = add i64 %i.cur, 1, !dbg !46
  store i64 %i.next, ptr %iter, align 8, !dbg !46
  br label %for.cond, !dbg !46

for.end:                                          ; preds = %for.cond
  %result12 = load i64, ptr %result, align 8, !dbg !47
  %ret.ptr = inttoptr i64 %result12 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47

then:                                             ; preds = %for.body
  %result5 = load i64, ptr %result, align 8, !dbg !45
  %call6 = call i64 @List.push(i64 %result5, i64 1), !dbg !45
  br label %merge, !dbg !45

else:                                             ; preds = %for.body
  %result7 = load i64, ptr %result, align 8, !dbg !45
  %list8 = load i64, ptr %list, align 8, !dbg !45
  %iter9 = load i64, ptr %iter, align 8, !dbg !45
  %idx = call i64 @List.__index(i64 %list8, i64 %iter9), !dbg !45
  %call10 = call i64 @List.push(i64 %result7, i64 %idx), !dbg !45
  br label %merge, !dbg !45

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !45
  %k11 = load i64, ptr %k, align 8, !dbg !46
  %add = add i64 %k11, 1, !dbg !46
  store i64 %add, ptr %k, align 8, !dbg !46
  br label %for.inc, !dbg !46
}

define i64 @BootFunctionDef.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !47
  %name = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %name, !dbg !47
}

define i64 @BootFunctionDef.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define i64 @BootFunctionDef.__field_get_requires_caps(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !47
  %requires_caps = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %requires_caps, !dbg !47
}

define i64 @BootFunctionDef.__field_set_requires_caps(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define i64 @BootFunctionDef.__field_get_provides_caps(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !47
  %provides_caps = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %provides_caps, !dbg !47
}

define i64 @BootFunctionDef.__field_set_provides_caps(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define i64 @BootFunctionDef.__field_get_is_entry(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !47
  %is_entry = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %is_entry, !dbg !47
}

define i64 @BootFunctionDef.__field_set_is_entry(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define i64 @BootFunctionDef.__field_get_is_naked(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !47
  %is_naked = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %is_naked, !dbg !47
}

define i64 @BootFunctionDef.__field_set_is_naked(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define i64 @BootFunctionDef.__field_get_startup_priority(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !47
  %startup_priority = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %startup_priority, !dbg !47
}

define i64 @BootFunctionDef.__field_set_startup_priority(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define i64 @BootFunctionDef.__field_get_link_section(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !47
  %link_section = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %link_section, !dbg !47
}

define i64 @BootFunctionDef.__field_set_link_section(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define i64 @BootFunctionDef.__field_get_architecture(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !47
  %architecture = load i64, ptr %f.ptr, align 8, !dbg !47
  ret i64 %architecture, !dbg !47
}

define i64 @BootFunctionDef.__field_set_architecture(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !47
  store i64 %1, ptr %f.ptr, align 8, !dbg !47
  ret i64 0, !dbg !47
}

define ptr @new_boot_fn(ptr %0) !dbg !48 {
entry:
  %name = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %name, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %name1 = load ptr, ptr %name, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %v.i64, ptr %field, align 8, !dbg !49
  %call = call i64 @List.new(), !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %call, ptr %field2, align 8, !dbg !49
  %call3 = call i64 @List.new(), !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 %call3, ptr %field4, align 8, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 0, ptr %field5, align 8, !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 0, ptr %field6, align 8, !dbg !49
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 0, ptr %field7, align 8, !dbg !49
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !49
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49
}

declare noalias ptr @malloc(i32)

define void @boot_fn_add_requires(ptr %0, i32 %1) !dbg !50 {
entry:
  %def = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %def, align 8, !dbg !49
  %cap_id = alloca i64, align 8, !dbg !49
  %p.nat = sext i32 %1 to i64, !dbg !49
  store i64 %p.nat, ptr %cap_id, align 8, !dbg !49
  %def1 = load ptr, ptr %def, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  %requires_caps = load i64, ptr %field, align 8, !dbg !49
  %cap_id2 = load i64, ptr %cap_id, align 8, !dbg !49
  %a.ptr = inttoptr i64 %requires_caps to ptr, !dbg !49
  %a.i32 = trunc i64 %cap_id2 to i32, !dbg !49
  %call = call i1 @list_has_i32(ptr %a.ptr, i32 %a.i32), !dbg !49
  %p.nat3 = zext i1 %call to i64, !dbg !49
  %not.cmp = icmp eq i64 %p.nat3, 0, !dbg !49
  %not = zext i1 %not.cmp to i64, !dbg !49
  %cond = trunc i64 %not to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %def4 = load ptr, ptr %def, align 8, !dbg !49
  %v.i645 = ptrtoint ptr %def4 to i64, !dbg !49
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !49
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !49
  %requires_caps8 = load i64, ptr %field7, align 8, !dbg !49
  %cap_id9 = load i64, ptr %cap_id, align 8, !dbg !49
  %call10 = call i64 @List.push(i64 %requires_caps8, i64 %cap_id9), !dbg !49
  br label %merge, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !49
  ret void, !dbg !49
}

define void @boot_fn_add_provides(ptr %0, i32 %1) !dbg !51 {
entry:
  %def = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %def, align 8, !dbg !49
  %cap_id = alloca i64, align 8, !dbg !49
  %p.nat = sext i32 %1 to i64, !dbg !49
  store i64 %p.nat, ptr %cap_id, align 8, !dbg !49
  %def1 = load ptr, ptr %def, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !49
  %provides_caps = load i64, ptr %field, align 8, !dbg !49
  %cap_id2 = load i64, ptr %cap_id, align 8, !dbg !49
  %a.ptr = inttoptr i64 %provides_caps to ptr, !dbg !49
  %a.i32 = trunc i64 %cap_id2 to i32, !dbg !49
  %call = call i1 @list_has_i32(ptr %a.ptr, i32 %a.i32), !dbg !49
  %p.nat3 = zext i1 %call to i64, !dbg !49
  %not.cmp = icmp eq i64 %p.nat3, 0, !dbg !49
  %not = zext i1 %not.cmp to i64, !dbg !49
  %cond = trunc i64 %not to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %def4 = load ptr, ptr %def, align 8, !dbg !49
  %v.i645 = ptrtoint ptr %def4 to i64, !dbg !49
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !49
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !49
  %provides_caps8 = load i64, ptr %field7, align 8, !dbg !49
  %cap_id9 = load i64, ptr %cap_id, align 8, !dbg !49
  %call10 = call i64 @List.push(i64 %provides_caps8, i64 %cap_id9), !dbg !49
  br label %merge, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !49
  ret void, !dbg !49
}

define ptr @validate_boot_function(ptr %0) !dbg !52 {
entry:
  %def = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %def, align 8, !dbg !49
  %def1 = load ptr, ptr %def, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %name = load i64, ptr %field, align 8, !dbg !49
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !49
  %cond = trunc i64 %streq to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %def2 = load ptr, ptr %def, align 8, !dbg !55
  %v.i643 = ptrtoint ptr %def2 to i64, !dbg !55
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !55
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !55
  %is_entry = load i64, ptr %field5, align 8, !dbg !55
  %cond6 = trunc i64 %is_entry to i1, !dbg !55
  br i1 %cond6, label %then7, label %else8, !dbg !55

then7:                                            ; preds = %merge
  %def10 = load ptr, ptr %def, align 8, !dbg !55
  %v.i6411 = ptrtoint ptr %def10 to i64, !dbg !55
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !55
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !55
  %requires_caps = load i64, ptr %field13, align 8, !dbg !55
  %call = call i64 @List.len(i64 %requires_caps), !dbg !55
  %gt = icmp sgt i64 %call, 0, !dbg !55
  %gt.i64 = zext i1 %gt to i64, !dbg !55
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !55
  br i1 %cond14, label %then15, label %else16, !dbg !55

else8:                                            ; preds = %merge
  br label %merge9, !dbg !56

merge9:                                           ; preds = %else8, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 0, %else8 ], !dbg !56
  %def18 = load ptr, ptr %def, align 8, !dbg !56
  %v.i6419 = ptrtoint ptr %def18 to i64, !dbg !56
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !56
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !56
  %is_naked = load i64, ptr %field21, align 8, !dbg !56
  %cond22 = trunc i64 %is_naked to i1, !dbg !56
  br i1 %cond22, label %then23, label %else24, !dbg !56

then15:                                           ; preds = %then7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !56

else16:                                           ; preds = %then7
  br label %merge17, !dbg !56

merge17:                                          ; preds = %else16
  br label %merge9, !dbg !56

then23:                                           ; preds = %merge9
  %def26 = load ptr, ptr %def, align 8, !dbg !56
  %v.i6427 = ptrtoint ptr %def26 to i64, !dbg !56
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !56
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !56
  %link_section = load i64, ptr %field29, align 8, !dbg !56
  %streq30 = call i64 @str_eq(i64 %link_section, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !56
  %cond31 = trunc i64 %streq30 to i1, !dbg !56
  br i1 %cond31, label %then32, label %else33, !dbg !56

else24:                                           ; preds = %merge9
  br label %merge25, !dbg !57

merge25:                                          ; preds = %else24, %merge34
  %ifval35 = phi i64 [ 0, %merge34 ], [ 0, %else24 ], !dbg !57
  %def36 = load ptr, ptr %def, align 8, !dbg !57
  %v.i6437 = ptrtoint ptr %def36 to i64, !dbg !57
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !57
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !57
  %startup_priority = load i64, ptr %field39, align 8, !dbg !57
  %lt = icmp slt i64 %startup_priority, 0, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond40 = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond40, label %then41, label %else42, !dbg !57

then32:                                           ; preds = %then23
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !57

else33:                                           ; preds = %then23
  br label %merge34, !dbg !57

merge34:                                          ; preds = %else33
  br label %merge25, !dbg !57

then41:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !58

else42:                                           ; preds = %merge25
  br label %merge43, !dbg !58

merge43:                                          ; preds = %else42
  %def44 = load ptr, ptr %def, align 8, !dbg !58
  %v.i6445 = ptrtoint ptr %def44 to i64, !dbg !58
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !58
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 7, !dbg !58
  %architecture = load i64, ptr %field47, align 8, !dbg !58
  %streq48 = call i64 @str_eq(i64 %architecture, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !58
  %cond49 = trunc i64 %streq48 to i1, !dbg !58
  br i1 %cond49, label %then50, label %else51, !dbg !58

then50:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !59

else51:                                           ; preds = %merge43
  br label %merge52, !dbg !59

merge52:                                          ; preds = %else51
  %def53 = load ptr, ptr %def, align 8, !dbg !59
  %v.i6454 = ptrtoint ptr %def53 to i64, !dbg !59
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !59
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !59
  %is_entry57 = load i64, ptr %field56, align 8, !dbg !59
  %not.cmp = icmp eq i64 %is_entry57, 0, !dbg !59
  %not = zext i1 %not.cmp to i64, !dbg !59
  %cond58 = trunc i64 %not to i1, !dbg !59
  br i1 %cond58, label %then59, label %else60, !dbg !59

then59:                                           ; preds = %merge52
  %def62 = load ptr, ptr %def, align 8, !dbg !60
  %v.i6463 = ptrtoint ptr %def62 to i64, !dbg !60
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !60
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !60
  %provides_caps = load i64, ptr %field65, align 8, !dbg !60
  %call66 = call i64 @List.len(i64 %provides_caps), !dbg !60
  %p = alloca i64, align 8, !dbg !60
  store i64 0, ptr %p, align 8, !dbg !60
  br label %for.cond, !dbg !60

else60:                                           ; preds = %merge52
  br label %merge61, !dbg !61

merge61:                                          ; preds = %else60, %for.end
  %ifval87 = phi i64 [ 0, %for.end ], [ 0, %else60 ], !dbg !61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !62

for.cond:                                         ; preds = %for.inc, %then59
  %i = load i64, ptr %p, align 8, !dbg !60
  %cmp = icmp slt i64 %i, %call66, !dbg !60
  br i1 %cmp, label %for.body, label %for.end, !dbg !60

for.body:                                         ; preds = %for.cond
  %def67 = load ptr, ptr %def, align 8, !dbg !63
  %v.i6468 = ptrtoint ptr %def67 to i64, !dbg !63
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !63
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 2, !dbg !63
  %provides_caps71 = load i64, ptr %field70, align 8, !dbg !63
  %p72 = load i64, ptr %p, align 8, !dbg !63
  %idx = call i64 @List.__index(i64 %provides_caps71, i64 %p72), !dbg !63
  %a.i32 = trunc i64 %idx to i32, !dbg !63
  %call73 = call ptr @get_implicit_requires(i32 %a.i32), !dbg !63
  %r.nat = ptrtoint ptr %call73 to i64, !dbg !63
  %imp = alloca i64, align 8, !dbg !63
  store i64 %r.nat, ptr %imp, align 8, !dbg !63
    #dbg_declare(ptr %imp, !54, !DIExpression(), !64)
  %def74 = load ptr, ptr %def, align 8, !dbg !63
  %v.i6475 = ptrtoint ptr %def74 to i64, !dbg !63
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !63
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !63
  %requires_caps78 = load i64, ptr %field77, align 8, !dbg !63
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !63
  %a.ptr79 = inttoptr i64 %requires_caps78 to ptr, !dbg !63
  %call80 = call i1 @all_caps_available(ptr %a.ptr, ptr %a.ptr79), !dbg !63
  %p.nat = zext i1 %call80 to i64, !dbg !63
  %not.cmp81 = icmp eq i64 %p.nat, 0, !dbg !63
  %not82 = zext i1 %not.cmp81 to i64, !dbg !63
  %cond83 = trunc i64 %not82 to i1, !dbg !63
  br i1 %cond83, label %then84, label %else85, !dbg !63

for.inc:                                          ; preds = %merge86
  %i.cur = load i64, ptr %p, align 8, !dbg !61
  %i.next = add i64 %i.cur, 1, !dbg !61
  store i64 %i.next, ptr %p, align 8, !dbg !61
  br label %for.cond, !dbg !61

for.end:                                          ; preds = %for.cond
  br label %merge61, !dbg !61

then84:                                           ; preds = %for.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !61

else85:                                           ; preds = %for.body
  br label %merge86, !dbg !61

merge86:                                          ; preds = %else85
  br label %for.inc, !dbg !61
}

declare i64 @str_eq(ptr, ptr)

define i64 @BootSequence.__field_get_functions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !62
  %functions = load i64, ptr %f.ptr, align 8, !dbg !62
  ret i64 %functions, !dbg !62
}

define i64 @BootSequence.__field_set_functions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !62
  store i64 %1, ptr %f.ptr, align 8, !dbg !62
  ret i64 0, !dbg !62
}

define i64 @BootSequence.__field_get_entry_point(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !62
  %entry_point = load i64, ptr %f.ptr, align 8, !dbg !62
  ret i64 %entry_point, !dbg !62
}

define i64 @BootSequence.__field_set_entry_point(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !62
  store i64 %1, ptr %f.ptr, align 8, !dbg !62
  ret i64 0, !dbg !62
}

define ptr @new_boot_sequence() !dbg !65 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %call = call i64 @List.new(), !dbg !66
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %call, ptr %field, align 8, !dbg !66
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66
}

define void @boot_seq_add(ptr %0, ptr %1) !dbg !67 {
entry:
  %seq = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %seq, align 8, !dbg !66
  %def = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %def, align 8, !dbg !66
  %def1 = load ptr, ptr %def, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !66
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !66
  %is_entry = load i64, ptr %field, align 8, !dbg !66
  %cond = trunc i64 %is_entry to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  %def2 = load ptr, ptr %def, align 8, !dbg !68
  %v.i643 = ptrtoint ptr %def2 to i64, !dbg !68
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !68
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !68
  %name = load i64, ptr %field5, align 8, !dbg !68
  %seq6 = load ptr, ptr %seq, align 8, !dbg !68
  %v.i647 = ptrtoint ptr %seq6 to i64, !dbg !68
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !68
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !68
  store i64 %name, ptr %field9, align 8, !dbg !68
  br label %merge, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %name, %then ], [ 0, %else ], !dbg !68
  %seq10 = load ptr, ptr %seq, align 8, !dbg !68
  %v.i6411 = ptrtoint ptr %seq10 to i64, !dbg !68
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !68
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !68
  %functions = load i64, ptr %field13, align 8, !dbg !68
  %def14 = load ptr, ptr %def, align 8, !dbg !68
  %v.i6415 = ptrtoint ptr %def14 to i64, !dbg !68
  %call = call i64 @List.push(i64 %functions, i64 %v.i6415), !dbg !68
  ret void, !dbg !68
}

define ptr @boot_seq_validate(ptr %0) !dbg !69 {
entry:
  %seq = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %seq, align 8, !dbg !68
  %seq1 = load ptr, ptr %seq, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %seq1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  %entry_point = load i64, ptr %field, align 8, !dbg !68
  %streq = call i64 @str_eq(i64 %entry_point, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !68
  %cond = trunc i64 %streq to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %seq2 = load ptr, ptr %seq, align 8, !dbg !74
  %v.i643 = ptrtoint ptr %seq2 to i64, !dbg !74
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !74
  %functions = load i64, ptr %field5, align 8, !dbg !74
  %call = call i64 @List.len(i64 %functions), !dbg !74
  %idx = alloca i64, align 8, !dbg !74
  store i64 0, ptr %idx, align 8, !dbg !74
  br label %for.cond, !dbg !74

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %idx, align 8, !dbg !74
  %cmp = icmp slt i64 %i, %call, !dbg !74
  br i1 %cmp, label %for.body, label %for.end, !dbg !74

for.body:                                         ; preds = %for.cond
  %seq6 = load ptr, ptr %seq, align 8, !dbg !75
  %v.i647 = ptrtoint ptr %seq6 to i64, !dbg !75
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !75
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !75
  %functions10 = load i64, ptr %field9, align 8, !dbg !75
  %idx11 = load i64, ptr %idx, align 8, !dbg !75
  %idx12 = call i64 @List.__index(i64 %functions10, i64 %idx11), !dbg !75
  %func = alloca i64, align 8, !dbg !75
  store i64 %idx12, ptr %func, align 8, !dbg !75
    #dbg_declare(ptr %func, !71, !DIExpression(), !76)
  %a.ptr = inttoptr i64 %idx12 to ptr, !dbg !77
  %call13 = call ptr @validate_boot_function(ptr %a.ptr), !dbg !77
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !77
  %err = alloca i64, align 8, !dbg !77
  store i64 %r.nat, ptr %err, align 8, !dbg !77
    #dbg_declare(ptr %err, !72, !DIExpression(), !78)
  %streq14 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !77
  %strne.cmp = icmp eq i64 %streq14, 0, !dbg !77
  %strne = zext i1 %strne.cmp to i64, !dbg !77
  %cond15 = trunc i64 %strne to i1, !dbg !77
  br i1 %cond15, label %then16, label %else17, !dbg !77

for.inc:                                          ; preds = %merge18
  %i.cur = load i64, ptr %idx, align 8, !dbg !79
  %i.next = add i64 %i.cur, 1, !dbg !79
  store i64 %i.next, ptr %idx, align 8, !dbg !79
  br label %for.cond, !dbg !79

for.end:                                          ; preds = %for.cond
  %seq19 = load ptr, ptr %seq, align 8, !dbg !80
  %v.i6420 = ptrtoint ptr %seq19 to i64, !dbg !80
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !80
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !80
  %functions23 = load i64, ptr %field22, align 8, !dbg !80
  %a.ptr24 = inttoptr i64 %functions23 to ptr, !dbg !80
  %call25 = call ptr @validate_capability_chain(ptr %a.ptr24), !dbg !80
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !80
  %ret.ptr27 = inttoptr i64 %r.nat26 to ptr, !dbg !80
  ret ptr %ret.ptr27, !dbg !80

then16:                                           ; preds = %for.body
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !79
  ret ptr %ret.ptr, !dbg !79

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !79

merge18:                                          ; preds = %else17
  br label %for.inc, !dbg !79
}

define ptr @validate_capability_chain(ptr %0) !dbg !81 {
entry:
  %funcs = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %funcs, align 8, !dbg !84
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !90
  %a.ptr = inttoptr i64 %funcs1 to ptr, !dbg !90
  %call = call ptr @compute_boot_order(ptr %a.ptr), !dbg !90
  %r.nat = ptrtoint ptr %call to i64, !dbg !90
  %order = alloca i64, align 8, !dbg !90
  store i64 %r.nat, ptr %order, align 8, !dbg !90
    #dbg_declare(ptr %order, !83, !DIExpression(), !91)
  %call2 = call i64 @List.len(i64 %r.nat), !dbg !90
  %funcs3 = load i64, ptr %funcs, align 8, !dbg !90
  %call4 = call i64 @List.len(i64 %funcs3), !dbg !90
  %ne = icmp ne i64 %call2, %call4, !dbg !90
  %ne.i64 = zext i1 %ne to i64, !dbg !90
  %cond = trunc i64 %ne.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  %funcs5 = load i64, ptr %funcs, align 8, !dbg !92
  %a.ptr6 = inttoptr i64 %funcs5 to ptr, !dbg !92
  %a.ptr7 = inttoptr i64 %r.nat to ptr, !dbg !92
  %call8 = call ptr @diagnose_boot_failure(ptr %a.ptr6, ptr %a.ptr7), !dbg !92
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !92
  %ret.ptr = inttoptr i64 %r.nat9 to ptr, !dbg !92
  ret ptr %ret.ptr, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !93
}

define internal i1 @cap_is_provided(ptr %0, i32 %1) !dbg !94 {
entry:
  %funcs = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %funcs, align 8, !dbg !80
  %cap_id = alloca i64, align 8, !dbg !80
  %p.nat = sext i32 %1 to i64, !dbg !80
  store i64 %p.nat, ptr %cap_id, align 8, !dbg !80
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !95
  %call = call i64 @List.len(i64 %funcs1), !dbg !95
  %f = alloca i64, align 8, !dbg !95
  store i64 0, ptr %f, align 8, !dbg !95
  br label %for.cond, !dbg !95

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %f, align 8, !dbg !95
  %cmp = icmp slt i64 %i, %call, !dbg !95
  br i1 %cmp, label %for.body, label %for.end, !dbg !95

for.body:                                         ; preds = %for.cond
  %funcs2 = load i64, ptr %funcs, align 8, !dbg !95
  %f3 = load i64, ptr %f, align 8, !dbg !95
  %idx = call i64 @List.__index(i64 %funcs2, i64 %f3), !dbg !95
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !95
  %provides_caps = load i64, ptr %field, align 8, !dbg !95
  %cap_id4 = load i64, ptr %cap_id, align 8, !dbg !95
  %a.ptr = inttoptr i64 %provides_caps to ptr, !dbg !95
  %a.i32 = trunc i64 %cap_id4 to i32, !dbg !95
  %call5 = call i1 @list_has_i32(ptr %a.ptr, i32 %a.i32), !dbg !95
  %p.nat6 = zext i1 %call5 to i64, !dbg !95
  %cond = trunc i64 %p.nat6 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %f, align 8, !dbg !96
  %i.next = add i64 %i.cur, 1, !dbg !96
  store i64 %i.next, ptr %f, align 8, !dbg !96
  br label %for.cond, !dbg !96

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !97

then:                                             ; preds = %for.body
  ret i1 true, !dbg !96

else:                                             ; preds = %for.body
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  br label %for.inc, !dbg !96
}

define internal ptr @diagnose_boot_failure(ptr %0, ptr %1) !dbg !85 {
entry:
  %funcs = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %funcs, align 8, !dbg !97
  %order = alloca ptr, align 8, !dbg !97
  store ptr %1, ptr %order, align 8, !dbg !97
  %ui = alloca i64, align 8, !dbg !98
  store i64 0, ptr %ui, align 8, !dbg !98
    #dbg_declare(ptr %ui, !87, !DIExpression(), !99)
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !100
  %call = call i64 @List.len(i64 %funcs1), !dbg !100
  %u = alloca i64, align 8, !dbg !100
  store i64 0, ptr %u, align 8, !dbg !100
  br label %for.cond, !dbg !100

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %u, align 8, !dbg !100
  %cmp = icmp slt i64 %i, %call, !dbg !100
  br i1 %cmp, label %for.body, label %for.end, !dbg !100

for.body:                                         ; preds = %for.cond
  %order2 = load i64, ptr %order, align 8, !dbg !100
  %ui3 = load i64, ptr %ui, align 8, !dbg !100
  %a.ptr = inttoptr i64 %order2 to ptr, !dbg !100
  %a.i32 = trunc i64 %ui3 to i32, !dbg !100
  %call4 = call i1 @list_has_i32(ptr %a.ptr, i32 %a.i32), !dbg !100
  %p.nat = zext i1 %call4 to i64, !dbg !100
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !100
  %not = zext i1 %not.cmp to i64, !dbg !100
  %cond = trunc i64 %not to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

for.inc:                                          ; preds = %merge
  %i.cur36 = load i64, ptr %u, align 8, !dbg !101
  %i.next37 = add i64 %i.cur36, 1, !dbg !101
  store i64 %i.next37, ptr %u, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !84

then:                                             ; preds = %for.body
  %funcs5 = load i64, ptr %funcs, align 8, !dbg !102
  %u6 = load i64, ptr %u, align 8, !dbg !102
  %idx = call i64 @List.__index(i64 %funcs5, i64 %u6), !dbg !102
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !102
  %requires_caps = load i64, ptr %field, align 8, !dbg !102
  %call7 = call i64 @List.len(i64 %requires_caps), !dbg !102
  %r = alloca i64, align 8, !dbg !102
  store i64 0, ptr %r, align 8, !dbg !102
  br label %for.cond8, !dbg !102

else:                                             ; preds = %for.body
  br label %merge, !dbg !103

merge:                                            ; preds = %else, %for.end11
  %ifval = phi i64 [ 0, %for.end11 ], [ 0, %else ], !dbg !103
  %ui35 = load i64, ptr %ui, align 8, !dbg !101
  %add = add i64 %ui35, 1, !dbg !101
  store i64 %add, ptr %ui, align 8, !dbg !101
  br label %for.inc, !dbg !101

for.cond8:                                        ; preds = %for.inc10, %then
  %i12 = load i64, ptr %r, align 8, !dbg !102
  %cmp13 = icmp slt i64 %i12, %call7, !dbg !102
  br i1 %cmp13, label %for.body9, label %for.end11, !dbg !102

for.body9:                                        ; preds = %for.cond8
  %funcs14 = load i64, ptr %funcs, align 8, !dbg !104
  %u15 = load i64, ptr %u, align 8, !dbg !104
  %idx16 = call i64 @List.__index(i64 %funcs14, i64 %u15), !dbg !104
  %s.ptr17 = inttoptr i64 %idx16 to ptr, !dbg !104
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !104
  %requires_caps19 = load i64, ptr %field18, align 8, !dbg !104
  %r20 = load i64, ptr %r, align 8, !dbg !104
  %idx21 = call i64 @List.__index(i64 %requires_caps19, i64 %r20), !dbg !104
  %rc = alloca i64, align 8, !dbg !104
  store i64 %idx21, ptr %rc, align 8, !dbg !104
    #dbg_declare(ptr %rc, !88, !DIExpression(), !105)
  %funcs22 = load i64, ptr %funcs, align 8, !dbg !104
  %a.ptr23 = inttoptr i64 %funcs22 to ptr, !dbg !104
  %a.i3224 = trunc i64 %idx21 to i32, !dbg !104
  %call25 = call i1 @cap_is_provided(ptr %a.ptr23, i32 %a.i3224), !dbg !104
  %p.nat26 = zext i1 %call25 to i64, !dbg !104
  %not.cmp27 = icmp eq i64 %p.nat26, 0, !dbg !104
  %not28 = zext i1 %not.cmp27 to i64, !dbg !104
  %cond29 = trunc i64 %not28 to i1, !dbg !104
  br i1 %cond29, label %then30, label %else31, !dbg !104

for.inc10:                                        ; preds = %merge32
  %i.cur = load i64, ptr %r, align 8, !dbg !103
  %i.next = add i64 %i.cur, 1, !dbg !103
  store i64 %i.next, ptr %r, align 8, !dbg !103
  br label %for.cond8, !dbg !103

for.end11:                                        ; preds = %for.cond8
  br label %merge, !dbg !103

then30:                                           ; preds = %for.body9
  %a.i3233 = trunc i64 %idx21 to i32, !dbg !106
  %call34 = call ptr @boot_cap_name(i32 %a.i3233), !dbg !106
  %r.nat = ptrtoint ptr %call34 to i64, !dbg !106
  %cn = alloca i64, align 8, !dbg !106
  store i64 %r.nat, ptr %cn, align 8, !dbg !106
    #dbg_declare(ptr %cn, !89, !DIExpression(), !107)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %r.nat), !dbg !103
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !103
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !103
  ret ptr %ret.ptr, !dbg !103

else31:                                           ; preds = %for.body9
  br label %merge32, !dbg !103

merge32:                                          ; preds = %else31
  br label %for.inc10, !dbg !103
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @compute_boot_order(ptr %0) !dbg !108 {
entry:
  %funcs = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %funcs, align 8, !dbg !122
  %result = alloca i64, align 8, !dbg !130
  %call = call i64 @List.new(), !dbg !130
  store i64 %call, ptr %result, align 8, !dbg !130
    #dbg_declare(ptr %result, !110, !DIExpression(), !131)
  %visited = alloca i64, align 8, !dbg !132
  %call1 = call i64 @List.new(), !dbg !132
  store i64 %call1, ptr %visited, align 8, !dbg !132
    #dbg_declare(ptr %visited, !111, !DIExpression(), !133)
  %available = alloca i64, align 8, !dbg !134
  %call2 = call i64 @List.new(), !dbg !134
  store i64 %call2, ptr %available, align 8, !dbg !134
    #dbg_declare(ptr %available, !112, !DIExpression(), !135)
  %funcs3 = load i64, ptr %funcs, align 8, !dbg !136
  %call4 = call i64 @List.len(i64 %funcs3), !dbg !136
  %_init = alloca i64, align 8, !dbg !136
  store i64 0, ptr %_init, align 8, !dbg !136
  br label %for.cond, !dbg !136

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %_init, align 8, !dbg !136
  %cmp = icmp slt i64 %i, %call4, !dbg !136
  br i1 %cmp, label %for.body, label %for.end, !dbg !136

for.body:                                         ; preds = %for.cond
  %visited5 = load i64, ptr %visited, align 8, !dbg !136
  %call6 = call i64 @List.push(i64 %visited5, i64 0), !dbg !136
  br label %for.inc, !dbg !136

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %_init, align 8, !dbg !136
  %i.next = add i64 %i.cur, 1, !dbg !136
  store i64 %i.next, ptr %_init, align 8, !dbg !136
  br label %for.cond, !dbg !136

for.end:                                          ; preds = %for.cond
  %changed = alloca i64, align 8, !dbg !137
  store i64 1, ptr %changed, align 8, !dbg !137
    #dbg_declare(ptr %changed, !113, !DIExpression(), !138)
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %merge49, %for.end
  %changed7 = load i64, ptr %changed, align 8, !dbg !139
  %cond = trunc i64 %changed7 to i1, !dbg !139
  br i1 %cond, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  store i64 0, ptr %changed, align 8, !dbg !140
  %best_found = alloca i64, align 8, !dbg !141
  store i64 0, ptr %best_found, align 8, !dbg !141
    #dbg_declare(ptr %best_found, !114, !DIExpression(), !142)
  %best_ci = alloca i64, align 8, !dbg !143
  store i64 0, ptr %best_ci, align 8, !dbg !143
    #dbg_declare(ptr %best_ci, !115, !DIExpression(), !144)
  %best_prio = alloca i64, align 8, !dbg !145
  store i64 999999, ptr %best_prio, align 8, !dbg !145
    #dbg_declare(ptr %best_prio, !116, !DIExpression(), !146)
  %ci = alloca i64, align 8, !dbg !147
  store i64 0, ptr %ci, align 8, !dbg !147
    #dbg_declare(ptr %ci, !117, !DIExpression(), !148)
  %funcs8 = load i64, ptr %funcs, align 8, !dbg !149
  %call9 = call i64 @List.len(i64 %funcs8), !dbg !149
  %scan = alloca i64, align 8, !dbg !149
  store i64 0, ptr %scan, align 8, !dbg !149
  br label %for.cond10, !dbg !149

while.end:                                        ; preds = %while.cond
  %result110 = load i64, ptr %result, align 8, !dbg !150
  %ret.ptr = inttoptr i64 %result110 to ptr, !dbg !150
  ret ptr %ret.ptr, !dbg !150

for.cond10:                                       ; preds = %for.inc12, %while.body
  %i14 = load i64, ptr %scan, align 8, !dbg !149
  %cmp15 = icmp slt i64 %i14, %call9, !dbg !149
  br i1 %cmp15, label %for.body11, label %for.end13, !dbg !149

for.body11:                                       ; preds = %for.cond10
  %visited16 = load i64, ptr %visited, align 8, !dbg !149
  %scan17 = load i64, ptr %scan, align 8, !dbg !149
  %idx = call i64 @List.__index(i64 %visited16, i64 %scan17), !dbg !149
  %not.cmp = icmp eq i64 %idx, 0, !dbg !149
  %not = zext i1 %not.cmp to i64, !dbg !149
  %cond18 = trunc i64 %not to i1, !dbg !149
  br i1 %cond18, label %then, label %else, !dbg !149

for.inc12:                                        ; preds = %merge
  %i.cur43 = load i64, ptr %scan, align 8, !dbg !151
  %i.next44 = add i64 %i.cur43, 1, !dbg !151
  store i64 %i.next44, ptr %scan, align 8, !dbg !151
  br label %for.cond10, !dbg !151

for.end13:                                        ; preds = %for.cond10
  %best_found45 = load i64, ptr %best_found, align 8, !dbg !151
  %cond46 = trunc i64 %best_found45 to i1, !dbg !151
  br i1 %cond46, label %then47, label %else48, !dbg !151

then:                                             ; preds = %for.body11
  %funcs19 = load i64, ptr %funcs, align 8, !dbg !152
  %scan20 = load i64, ptr %scan, align 8, !dbg !152
  %idx21 = call i64 @List.__index(i64 %funcs19, i64 %scan20), !dbg !152
  %func = alloca i64, align 8, !dbg !152
  store i64 %idx21, ptr %func, align 8, !dbg !152
    #dbg_declare(ptr %func, !118, !DIExpression(), !153)
  %s.ptr = inttoptr i64 %idx21 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !152
  %requires_caps = load i64, ptr %field, align 8, !dbg !152
  %available22 = load i64, ptr %available, align 8, !dbg !152
  %a.ptr = inttoptr i64 %requires_caps to ptr, !dbg !152
  %a.ptr23 = inttoptr i64 %available22 to ptr, !dbg !152
  %call24 = call i1 @all_caps_available(ptr %a.ptr, ptr %a.ptr23), !dbg !152
  %p.nat = zext i1 %call24 to i64, !dbg !152
  %cond25 = trunc i64 %p.nat to i1, !dbg !152
  br i1 %cond25, label %then26, label %else27, !dbg !152

else:                                             ; preds = %for.body11
  br label %merge, !dbg !154

merge:                                            ; preds = %else, %merge28
  %ifval41 = phi i64 [ %ifval40, %merge28 ], [ 0, %else ], !dbg !154
  %ci42 = load i64, ptr %ci, align 8, !dbg !151
  %add = add i64 %ci42, 1, !dbg !151
  store i64 %add, ptr %ci, align 8, !dbg !151
  br label %for.inc12, !dbg !151

then26:                                           ; preds = %then
  %s.ptr29 = inttoptr i64 %idx21 to ptr, !dbg !152
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 5, !dbg !152
  %startup_priority = load i64, ptr %field30, align 8, !dbg !152
  %best_prio31 = load i64, ptr %best_prio, align 8, !dbg !152
  %lt = icmp slt i64 %startup_priority, %best_prio31, !dbg !152
  %lt.i64 = zext i1 %lt to i64, !dbg !152
  %cond32 = trunc i64 %lt.i64 to i1, !dbg !152
  br i1 %cond32, label %then33, label %else34, !dbg !152

else27:                                           ; preds = %then
  br label %merge28, !dbg !154

merge28:                                          ; preds = %else27, %merge35
  %ifval40 = phi i64 [ %ifval, %merge35 ], [ 0, %else27 ], !dbg !154
  br label %merge, !dbg !154

then33:                                           ; preds = %then26
  store i64 1, ptr %best_found, align 8, !dbg !155
  %ci36 = load i64, ptr %ci, align 8, !dbg !156
  store i64 %ci36, ptr %best_ci, align 8, !dbg !156
  %s.ptr37 = inttoptr i64 %idx21 to ptr, !dbg !154
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 5, !dbg !154
  %startup_priority39 = load i64, ptr %field38, align 8, !dbg !154
  store i64 %startup_priority39, ptr %best_prio, align 8, !dbg !154
  br label %merge35, !dbg !154

else34:                                           ; preds = %then26
  br label %merge35, !dbg !154

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ %startup_priority39, %then33 ], [ 0, %else34 ], !dbg !154
  br label %merge28, !dbg !154

then47:                                           ; preds = %for.end13
  %result50 = load i64, ptr %result, align 8, !dbg !151
  %best_ci51 = load i64, ptr %best_ci, align 8, !dbg !151
  %call52 = call i64 @List.push(i64 %result50, i64 %best_ci51), !dbg !151
  %visited53 = load i64, ptr %visited, align 8, !dbg !157
  %best_ci54 = load i64, ptr %best_ci, align 8, !dbg !157
  %a.ptr55 = inttoptr i64 %visited53 to ptr, !dbg !157
  %a.i32 = trunc i64 %best_ci54 to i32, !dbg !157
  %call56 = call ptr @mark_bool_at(ptr %a.ptr55, i32 %a.i32), !dbg !157
  %r.nat = ptrtoint ptr %call56 to i64, !dbg !157
  store i64 %r.nat, ptr %visited, align 8, !dbg !157
  %vi = alloca i64, align 8, !dbg !158
  store i64 0, ptr %vi, align 8, !dbg !158
    #dbg_declare(ptr %vi, !119, !DIExpression(), !159)
  %funcs57 = load i64, ptr %funcs, align 8, !dbg !160
  %call58 = call i64 @List.len(i64 %funcs57), !dbg !160
  %vscan = alloca i64, align 8, !dbg !160
  store i64 0, ptr %vscan, align 8, !dbg !160
  br label %for.cond59, !dbg !160

else48:                                           ; preds = %for.end13
  br label %merge49, !dbg !161

merge49:                                          ; preds = %else48, %for.end62
  %ifval109 = phi i64 [ 1, %for.end62 ], [ 0, %else48 ], !dbg !161
  br label %while.cond, !dbg !161

for.cond59:                                       ; preds = %for.inc61, %then47
  %i63 = load i64, ptr %vscan, align 8, !dbg !160
  %cmp64 = icmp slt i64 %i63, %call58, !dbg !160
  br i1 %cmp64, label %for.body60, label %for.end62, !dbg !160

for.body60:                                       ; preds = %for.cond59
  %vi65 = load i64, ptr %vi, align 8, !dbg !160
  %best_ci66 = load i64, ptr %best_ci, align 8, !dbg !160
  %eq = icmp eq i64 %vi65, %best_ci66, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond67 = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond67, label %then68, label %else69, !dbg !160

for.inc61:                                        ; preds = %merge70
  %i.cur107 = load i64, ptr %vscan, align 8, !dbg !162
  %i.next108 = add i64 %i.cur107, 1, !dbg !162
  store i64 %i.next108, ptr %vscan, align 8, !dbg !162
  br label %for.cond59, !dbg !162

for.end62:                                        ; preds = %for.cond59
  store i64 1, ptr %changed, align 8, !dbg !161
  br label %merge49, !dbg !161

then68:                                           ; preds = %for.body60
  %funcs71 = load i64, ptr %funcs, align 8, !dbg !163
  %vscan72 = load i64, ptr %vscan, align 8, !dbg !163
  %idx73 = call i64 @List.__index(i64 %funcs71, i64 %vscan72), !dbg !163
  %chosen = alloca i64, align 8, !dbg !163
  store i64 %idx73, ptr %chosen, align 8, !dbg !163
    #dbg_declare(ptr %chosen, !120, !DIExpression(), !164)
  %s.ptr74 = inttoptr i64 %idx73 to ptr, !dbg !165
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !165
  %provides_caps = load i64, ptr %field75, align 8, !dbg !165
  %call76 = call i64 @List.len(i64 %provides_caps), !dbg !165
  %p = alloca i64, align 8, !dbg !165
  store i64 0, ptr %p, align 8, !dbg !165
  br label %for.cond77, !dbg !165

else69:                                           ; preds = %for.body60
  br label %merge70, !dbg !166

merge70:                                          ; preds = %else69, %for.end80
  %ifval104 = phi i64 [ 0, %for.end80 ], [ 0, %else69 ], !dbg !166
  %vi105 = load i64, ptr %vi, align 8, !dbg !162
  %add106 = add i64 %vi105, 1, !dbg !162
  store i64 %add106, ptr %vi, align 8, !dbg !162
  br label %for.inc61, !dbg !162

for.cond77:                                       ; preds = %for.inc79, %then68
  %i81 = load i64, ptr %p, align 8, !dbg !165
  %cmp82 = icmp slt i64 %i81, %call76, !dbg !165
  br i1 %cmp82, label %for.body78, label %for.end80, !dbg !165

for.body78:                                       ; preds = %for.cond77
  %s.ptr83 = inttoptr i64 %idx73 to ptr, !dbg !166
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 2, !dbg !166
  %provides_caps85 = load i64, ptr %field84, align 8, !dbg !166
  %p86 = load i64, ptr %p, align 8, !dbg !166
  %idx87 = call i64 @List.__index(i64 %provides_caps85, i64 %p86), !dbg !166
  %prov = alloca i64, align 8, !dbg !166
  store i64 %idx87, ptr %prov, align 8, !dbg !166
    #dbg_declare(ptr %prov, !121, !DIExpression(), !167)
  %available88 = load i64, ptr %available, align 8, !dbg !166
  %a.ptr89 = inttoptr i64 %available88 to ptr, !dbg !166
  %a.i3290 = trunc i64 %idx87 to i32, !dbg !166
  %call91 = call i1 @list_has_i32(ptr %a.ptr89, i32 %a.i3290), !dbg !166
  %p.nat92 = zext i1 %call91 to i64, !dbg !166
  %not.cmp93 = icmp eq i64 %p.nat92, 0, !dbg !166
  %not94 = zext i1 %not.cmp93 to i64, !dbg !166
  %cond95 = trunc i64 %not94 to i1, !dbg !166
  br i1 %cond95, label %then96, label %else97, !dbg !166

for.inc79:                                        ; preds = %merge98
  %i.cur102 = load i64, ptr %p, align 8, !dbg !166
  %i.next103 = add i64 %i.cur102, 1, !dbg !166
  store i64 %i.next103, ptr %p, align 8, !dbg !166
  br label %for.cond77, !dbg !166

for.end80:                                        ; preds = %for.cond77
  br label %merge70, !dbg !166

then96:                                           ; preds = %for.body78
  %available99 = load i64, ptr %available, align 8, !dbg !166
  %call100 = call i64 @List.push(i64 %available99, i64 %idx87), !dbg !166
  br label %merge98, !dbg !166

else97:                                           ; preds = %for.body78
  br label %merge98, !dbg !166

merge98:                                          ; preds = %else97, %then96
  %ifval101 = phi i64 [ %call100, %then96 ], [ 0, %else97 ], !dbg !166
  br label %for.inc79, !dbg !166
}

define i1 @detect_capability_cycle(ptr %0) !dbg !168 {
entry:
  %funcs = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %funcs, align 8, !dbg !93
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !171
  %a.ptr = inttoptr i64 %funcs1 to ptr, !dbg !171
  %call = call ptr @compute_boot_order(ptr %a.ptr), !dbg !171
  %r.nat = ptrtoint ptr %call to i64, !dbg !171
  %order = alloca i64, align 8, !dbg !171
  store i64 %r.nat, ptr %order, align 8, !dbg !171
    #dbg_declare(ptr %order, !170, !DIExpression(), !172)
  %call2 = call i64 @List.len(i64 %r.nat), !dbg !171
  %funcs3 = load i64, ptr %funcs, align 8, !dbg !171
  %call4 = call i64 @List.len(i64 %funcs3), !dbg !171
  %ne = icmp ne i64 %call2, %call4, !dbg !171
  %ne.i64 = zext i1 %ne to i64, !dbg !171
  %cond = trunc i64 %ne.i64 to i1, !dbg !171
  br i1 %cond, label %then, label %else, !dbg !171

then:                                             ; preds = %entry
  ret i1 true, !dbg !173

else:                                             ; preds = %entry
  br label %merge, !dbg !173

merge:                                            ; preds = %else
  ret i1 false, !dbg !174
}

define ptr @check_unreachable_caps(ptr %0) !dbg !123 {
entry:
  %funcs = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %funcs, align 8, !dbg !174
  %provided = alloca i64, align 8, !dbg !175
  %call = call i64 @List.new(), !dbg !175
  store i64 %call, ptr %provided, align 8, !dbg !175
    #dbg_declare(ptr %provided, !125, !DIExpression(), !176)
  %funcs1 = load i64, ptr %funcs, align 8, !dbg !177
  %call2 = call i64 @List.len(i64 %funcs1), !dbg !177
  %idx = alloca i64, align 8, !dbg !177
  store i64 0, ptr %idx, align 8, !dbg !177
  br label %for.cond, !dbg !177

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %idx, align 8, !dbg !177
  %cmp = icmp slt i64 %i, %call2, !dbg !177
  br i1 %cmp, label %for.body, label %for.end, !dbg !177

for.body:                                         ; preds = %for.cond
  %funcs3 = load i64, ptr %funcs, align 8, !dbg !178
  %idx4 = load i64, ptr %idx, align 8, !dbg !178
  %idx5 = call i64 @List.__index(i64 %funcs3, i64 %idx4), !dbg !178
  %func = alloca i64, align 8, !dbg !178
  store i64 %idx5, ptr %func, align 8, !dbg !178
    #dbg_declare(ptr %func, !126, !DIExpression(), !179)
  %s.ptr = inttoptr i64 %idx5 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !180
  %provides_caps = load i64, ptr %field, align 8, !dbg !180
  %call6 = call i64 @List.len(i64 %provides_caps), !dbg !180
  %p = alloca i64, align 8, !dbg !180
  store i64 0, ptr %p, align 8, !dbg !180
  br label %for.cond7, !dbg !180

for.inc:                                          ; preds = %for.end10
  %i.cur22 = load i64, ptr %idx, align 8, !dbg !181
  %i.next23 = add i64 %i.cur22, 1, !dbg !181
  store i64 %i.next23, ptr %idx, align 8, !dbg !181
  br label %for.cond, !dbg !181

for.end:                                          ; preds = %for.cond
  %missing = alloca i64, align 8, !dbg !182
  %call24 = call i64 @List.new(), !dbg !182
  store i64 %call24, ptr %missing, align 8, !dbg !182
    #dbg_declare(ptr %missing, !128, !DIExpression(), !183)
  %c = alloca i64, align 8, !dbg !184
  store i64 0, ptr %c, align 8, !dbg !184
    #dbg_declare(ptr %c, !129, !DIExpression(), !185)
  br label %while.cond, !dbg !186

for.cond7:                                        ; preds = %for.inc9, %for.body
  %i11 = load i64, ptr %p, align 8, !dbg !180
  %cmp12 = icmp slt i64 %i11, %call6, !dbg !180
  br i1 %cmp12, label %for.body8, label %for.end10, !dbg !180

for.body8:                                        ; preds = %for.cond7
  %s.ptr13 = inttoptr i64 %idx5 to ptr, !dbg !181
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !181
  %provides_caps15 = load i64, ptr %field14, align 8, !dbg !181
  %p16 = load i64, ptr %p, align 8, !dbg !181
  %idx17 = call i64 @List.__index(i64 %provides_caps15, i64 %p16), !dbg !181
  %cap = alloca i64, align 8, !dbg !181
  store i64 %idx17, ptr %cap, align 8, !dbg !181
    #dbg_declare(ptr %cap, !127, !DIExpression(), !187)
  %provided18 = load i64, ptr %provided, align 8, !dbg !181
  %a.ptr = inttoptr i64 %provided18 to ptr, !dbg !181
  %a.i32 = trunc i64 %idx17 to i32, !dbg !181
  %call19 = call i1 @list_has_i32(ptr %a.ptr, i32 %a.i32), !dbg !181
  %p.nat = zext i1 %call19 to i64, !dbg !181
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !181
  %not = zext i1 %not.cmp to i64, !dbg !181
  %cond = trunc i64 %not to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

for.inc9:                                         ; preds = %merge
  %i.cur = load i64, ptr %p, align 8, !dbg !181
  %i.next = add i64 %i.cur, 1, !dbg !181
  store i64 %i.next, ptr %p, align 8, !dbg !181
  br label %for.cond7, !dbg !181

for.end10:                                        ; preds = %for.cond7
  br label %for.inc, !dbg !181

then:                                             ; preds = %for.body8
  %provided20 = load i64, ptr %provided, align 8, !dbg !181
  %call21 = call i64 @List.push(i64 %provided20, i64 %idx17), !dbg !181
  br label %merge, !dbg !181

else:                                             ; preds = %for.body8
  br label %merge, !dbg !181

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call21, %then ], [ 0, %else ], !dbg !181
  br label %for.inc9, !dbg !181

while.cond:                                       ; preds = %merge40, %for.end
  %c25 = load i64, ptr %c, align 8, !dbg !186
  %call26 = call i32 @boot_cap_count(), !dbg !186
  %p.nat27 = sext i32 %call26 to i64, !dbg !186
  %lt = icmp slt i64 %c25, %p.nat27, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond28 = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond28, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %provided29 = load i64, ptr %provided, align 8, !dbg !186
  %c30 = load i64, ptr %c, align 8, !dbg !186
  %a.ptr31 = inttoptr i64 %provided29 to ptr, !dbg !186
  %a.i3232 = trunc i64 %c30 to i32, !dbg !186
  %call33 = call i1 @list_has_i32(ptr %a.ptr31, i32 %a.i3232), !dbg !186
  %p.nat34 = zext i1 %call33 to i64, !dbg !186
  %not.cmp35 = icmp eq i64 %p.nat34, 0, !dbg !186
  %not36 = zext i1 %not.cmp35 to i64, !dbg !186
  %cond37 = trunc i64 %not36 to i1, !dbg !186
  br i1 %cond37, label %then38, label %else39, !dbg !186

while.end:                                        ; preds = %while.cond
  %missing46 = load i64, ptr %missing, align 8, !dbg !122
  %ret.ptr = inttoptr i64 %missing46 to ptr, !dbg !122
  ret ptr %ret.ptr, !dbg !122

then38:                                           ; preds = %while.body
  %missing41 = load i64, ptr %missing, align 8, !dbg !186
  %c42 = load i64, ptr %c, align 8, !dbg !186
  %call43 = call i64 @List.push(i64 %missing41, i64 %c42), !dbg !186
  br label %merge40, !dbg !186

else39:                                           ; preds = %while.body
  br label %merge40, !dbg !186

merge40:                                          ; preds = %else39, %then38
  %ifval44 = phi i64 [ %call43, %then38 ], [ 0, %else39 ], !dbg !186
  %c45 = load i64, ptr %c, align 8, !dbg !188
  %add = add i64 %c45, 1, !dbg !188
  store i64 %add, ptr %c, align 8, !dbg !188
  br label %while.cond, !dbg !188
}

define ptr @entry_point_attributes(ptr %0) !dbg !189 {
entry:
  %def = alloca ptr, align 8, !dbg !150
  store ptr %0, ptr %def, align 8, !dbg !150
  %def1 = load ptr, ptr %def, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !150
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !150
  %is_entry = load i64, ptr %field, align 8, !dbg !150
  %not.cmp = icmp eq i64 %is_entry, 0, !dbg !150
  %not = zext i1 %not.cmp to i64, !dbg !150
  %cond = trunc i64 %not to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %def2 = load ptr, ptr %def, align 8, !dbg !193
  %v.i643 = ptrtoint ptr %def2 to i64, !dbg !193
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !193
  %call = call ptr @boot_link_section(ptr %a.ptr), !dbg !193
  %r.nat = ptrtoint ptr %call to i64, !dbg !193
  %sec = alloca i64, align 8, !dbg !193
  store i64 %r.nat, ptr %sec, align 8, !dbg !193
    #dbg_declare(ptr %sec, !191, !DIExpression(), !194)
  %def4 = load ptr, ptr %def, align 8, !dbg !193
  %v.i645 = ptrtoint ptr %def4 to i64, !dbg !193
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !193
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !193
  %is_naked = load i64, ptr %field7, align 8, !dbg !193
  %cond8 = trunc i64 %is_naked to i1, !dbg !193
  br i1 %cond8, label %then9, label %else10, !dbg !193

then9:                                            ; preds = %merge
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %r.nat), !dbg !195
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !195
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !195
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !195
  %ret.ptr = inttoptr i64 %concat.i6413 to ptr, !dbg !195
  ret ptr %ret.ptr, !dbg !195

else10:                                           ; preds = %merge
  br label %merge11, !dbg !195

merge11:                                          ; preds = %else10
  %concat14 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %r.nat), !dbg !196
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !196
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !196
  %ret.ptr18 = inttoptr i64 %concat.i6417 to ptr, !dbg !196
  ret ptr %ret.ptr18, !dbg !196
}

define ptr @boot_link_section(ptr %0) !dbg !197 {
entry:
  %def = alloca ptr, align 8, !dbg !198
  store ptr %0, ptr %def, align 8, !dbg !198
  %def1 = load ptr, ptr %def, align 8, !dbg !198
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !198
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !198
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !198
  %link_section = load i64, ptr %field, align 8, !dbg !198
  %streq = call i64 @str_eq(i64 %link_section, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !198
  %cond = trunc i64 %streq to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !200

else:                                             ; preds = %entry
  br label %merge, !dbg !200

merge:                                            ; preds = %else
  %def2 = load ptr, ptr %def, align 8, !dbg !201
  %v.i643 = ptrtoint ptr %def2 to i64, !dbg !201
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !201
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !201
  %link_section6 = load i64, ptr %field5, align 8, !dbg !201
  %ret.ptr = inttoptr i64 %link_section6 to ptr, !dbg !201
  ret ptr %ret.ptr, !dbg !201
}

define ptr @naked_function_attributes() !dbg !199 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !198
}

define i64 @MemoryRegion.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !201
  %name = load i64, ptr %f.ptr, align 8, !dbg !201
  ret i64 %name, !dbg !201
}

define i64 @MemoryRegion.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !201
  store i64 %1, ptr %f.ptr, align 8, !dbg !201
  ret i64 0, !dbg !201
}

define i64 @MemoryRegion.__field_get_origin(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !201
  %origin = load i64, ptr %f.ptr, align 8, !dbg !201
  ret i64 %origin, !dbg !201
}

define i64 @MemoryRegion.__field_set_origin(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !201
  store i64 %1, ptr %f.ptr, align 8, !dbg !201
  ret i64 0, !dbg !201
}

define i64 @MemoryRegion.__field_get_length(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !201
  %length = load i64, ptr %f.ptr, align 8, !dbg !201
  ret i64 %length, !dbg !201
}

define i64 @MemoryRegion.__field_set_length(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !201
  store i64 %1, ptr %f.ptr, align 8, !dbg !201
  ret i64 0, !dbg !201
}

define i64 @MemoryRegion.__field_get_access_read(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !201
  %access_read = load i64, ptr %f.ptr, align 8, !dbg !201
  ret i64 %access_read, !dbg !201
}

define i64 @MemoryRegion.__field_set_access_read(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !201
  store i64 %1, ptr %f.ptr, align 8, !dbg !201
  ret i64 0, !dbg !201
}

define i64 @MemoryRegion.__field_get_access_write(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !201
  %access_write = load i64, ptr %f.ptr, align 8, !dbg !201
  ret i64 %access_write, !dbg !201
}

define i64 @MemoryRegion.__field_set_access_write(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !201
  store i64 %1, ptr %f.ptr, align 8, !dbg !201
  ret i64 0, !dbg !201
}

define i64 @MemoryRegion.__field_get_access_exec(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !201
  %access_exec = load i64, ptr %f.ptr, align 8, !dbg !201
  ret i64 %access_exec, !dbg !201
}

define i64 @MemoryRegion.__field_set_access_exec(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !201
  store i64 %1, ptr %f.ptr, align 8, !dbg !201
  ret i64 0, !dbg !201
}

define ptr @new_memory_region(ptr %0, i64 %1, i64 %2) !dbg !202 {
entry:
  %name = alloca ptr, align 8, !dbg !201
  store ptr %0, ptr %name, align 8, !dbg !201
  %origin = alloca i64, align 8, !dbg !201
  store i64 %1, ptr %origin, align 8, !dbg !201
  %length = alloca i64, align 8, !dbg !201
  store i64 %2, ptr %length, align 8, !dbg !201
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !203
  %name1 = load ptr, ptr %name, align 8, !dbg !203
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !203
  store i64 %v.i64, ptr %field, align 8, !dbg !203
  %origin2 = load i64, ptr %origin, align 8, !dbg !203
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !203
  store i64 %origin2, ptr %field3, align 8, !dbg !203
  %length4 = load i64, ptr %length, align 8, !dbg !203
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !203
  store i64 %length4, ptr %field5, align 8, !dbg !203
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !203
  store i64 1, ptr %field6, align 8, !dbg !203
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !203
  store i64 0, ptr %field7, align 8, !dbg !203
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !203
  store i64 0, ptr %field8, align 8, !dbg !203
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !203
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !203
  ret ptr %ret.ptr, !dbg !203
}

define i64 @MemoryLayout.__field_get_regions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !203
  %regions = load i64, ptr %f.ptr, align 8, !dbg !203
  ret i64 %regions, !dbg !203
}

define i64 @MemoryLayout.__field_set_regions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !203
  store i64 %1, ptr %f.ptr, align 8, !dbg !203
  ret i64 0, !dbg !203
}

define ptr @new_memory_layout() !dbg !204 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !205
  %call = call i64 @List.new(), !dbg !205
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !205
  store i64 %call, ptr %field, align 8, !dbg !205
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !205
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !205
  ret ptr %ret.ptr, !dbg !205
}

define void @mem_layout_add(ptr %0, ptr %1) !dbg !206 {
entry:
  %layout = alloca ptr, align 8, !dbg !205
  store ptr %0, ptr %layout, align 8, !dbg !205
  %region = alloca ptr, align 8, !dbg !205
  store ptr %1, ptr %region, align 8, !dbg !205
  %layout1 = load ptr, ptr %layout, align 8, !dbg !205
  %v.i64 = ptrtoint ptr %layout1 to i64, !dbg !205
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !205
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !205
  %regions = load i64, ptr %field, align 8, !dbg !205
  %region2 = load ptr, ptr %region, align 8, !dbg !205
  %v.i643 = ptrtoint ptr %region2 to i64, !dbg !205
  %call = call i64 @List.push(i64 %regions, i64 %v.i643), !dbg !205
  ret void, !dbg !205
}

define ptr @validate_regions(ptr %0) !dbg !207 {
entry:
  %layout = alloca ptr, align 8, !dbg !205
  store ptr %0, ptr %layout, align 8, !dbg !205
  %i_pos = alloca i64, align 8, !dbg !215
  store i64 0, ptr %i_pos, align 8, !dbg !215
    #dbg_declare(ptr %i_pos, !209, !DIExpression(), !216)
  %layout1 = load ptr, ptr %layout, align 8, !dbg !217
  %v.i64 = ptrtoint ptr %layout1 to i64, !dbg !217
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !217
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !217
  %regions = load i64, ptr %field, align 8, !dbg !217
  %call = call i64 @List.len(i64 %regions), !dbg !217
  %i = alloca i64, align 8, !dbg !217
  store i64 0, ptr %i, align 8, !dbg !217
  br label %for.cond, !dbg !217

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !217
  %cmp = icmp slt i64 %i2, %call, !dbg !217
  br i1 %cmp, label %for.body, label %for.end, !dbg !217

for.body:                                         ; preds = %for.cond
  %layout3 = load ptr, ptr %layout, align 8, !dbg !218
  %v.i644 = ptrtoint ptr %layout3 to i64, !dbg !218
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !218
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !218
  %regions7 = load i64, ptr %field6, align 8, !dbg !218
  %i8 = load i64, ptr %i, align 8, !dbg !218
  %idx = call i64 @List.__index(i64 %regions7, i64 %i8), !dbg !218
  %a = alloca i64, align 8, !dbg !218
  store i64 %idx, ptr %a, align 8, !dbg !218
    #dbg_declare(ptr %a, !210, !DIExpression(), !219)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !218
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !218
  %length = load i64, ptr %field10, align 8, !dbg !218
  %le = icmp sle i64 %length, 0, !dbg !218
  %le.i64 = zext i1 %le to i64, !dbg !218
  %cond = trunc i64 %le.i64 to i1, !dbg !218
  br i1 %cond, label %then, label %else, !dbg !218

for.inc:                                          ; preds = %for.end32
  %i.cur82 = load i64, ptr %i, align 8, !dbg !220
  %i.next83 = add i64 %i.cur82, 1, !dbg !220
  store i64 %i.next83, ptr %i, align 8, !dbg !220
  br label %for.cond, !dbg !220

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !221

then:                                             ; preds = %for.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !222

else:                                             ; preds = %for.body
  br label %merge, !dbg !222

merge:                                            ; preds = %else
  %s.ptr11 = inttoptr i64 %idx to ptr, !dbg !222
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !222
  %access_read = load i64, ptr %field12, align 8, !dbg !222
  %not.cmp = icmp eq i64 %access_read, 0, !dbg !222
  %not = zext i1 %not.cmp to i64, !dbg !222
  %cond13 = trunc i64 %not to i1, !dbg !222
  br i1 %cond13, label %then14, label %else15, !dbg !222

then14:                                           ; preds = %merge
  %s.ptr17 = inttoptr i64 %idx to ptr, !dbg !222
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !222
  %access_write = load i64, ptr %field18, align 8, !dbg !222
  %eq = icmp eq i64 %access_write, 1, !dbg !222
  %eq.i64 = zext i1 %eq to i64, !dbg !222
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !222
  br i1 %cond19, label %then20, label %else21, !dbg !222

else15:                                           ; preds = %merge
  br label %merge16, !dbg !223

merge16:                                          ; preds = %else15, %merge22
  %ifval = phi i64 [ 0, %merge22 ], [ 0, %else15 ], !dbg !223
  %j_pos = alloca i64, align 8, !dbg !224
  store i64 0, ptr %j_pos, align 8, !dbg !224
    #dbg_declare(ptr %j_pos, !211, !DIExpression(), !225)
  %layout23 = load ptr, ptr %layout, align 8, !dbg !226
  %v.i6424 = ptrtoint ptr %layout23 to i64, !dbg !226
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !226
  %field26 = getelementptr inbounds nuw { i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !226
  %regions27 = load i64, ptr %field26, align 8, !dbg !226
  %call28 = call i64 @List.len(i64 %regions27), !dbg !226
  %j = alloca i64, align 8, !dbg !226
  store i64 0, ptr %j, align 8, !dbg !226
  br label %for.cond29, !dbg !226

then20:                                           ; preds = %then14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !223

else21:                                           ; preds = %then14
  br label %merge22, !dbg !223

merge22:                                          ; preds = %else21
  br label %merge16, !dbg !223

for.cond29:                                       ; preds = %for.inc31, %merge16
  %i33 = load i64, ptr %j, align 8, !dbg !226
  %cmp34 = icmp slt i64 %i33, %call28, !dbg !226
  br i1 %cmp34, label %for.body30, label %for.end32, !dbg !226

for.body30:                                       ; preds = %for.cond29
  %j_pos35 = load i64, ptr %j_pos, align 8, !dbg !226
  %i_pos36 = load i64, ptr %i_pos, align 8, !dbg !226
  %gt = icmp sgt i64 %j_pos35, %i_pos36, !dbg !226
  %gt.i64 = zext i1 %gt to i64, !dbg !226
  %cond37 = trunc i64 %gt.i64 to i1, !dbg !226
  br i1 %cond37, label %then38, label %else39, !dbg !226

for.inc31:                                        ; preds = %merge40
  %i.cur = load i64, ptr %j, align 8, !dbg !227
  %i.next = add i64 %i.cur, 1, !dbg !227
  store i64 %i.next, ptr %j, align 8, !dbg !227
  br label %for.cond29, !dbg !227

for.end32:                                        ; preds = %for.cond29
  %i_pos80 = load i64, ptr %i_pos, align 8, !dbg !220
  %add81 = add i64 %i_pos80, 1, !dbg !220
  store i64 %add81, ptr %i_pos, align 8, !dbg !220
  br label %for.inc, !dbg !220

then38:                                           ; preds = %for.body30
  %layout41 = load ptr, ptr %layout, align 8, !dbg !228
  %v.i6442 = ptrtoint ptr %layout41 to i64, !dbg !228
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !228
  %field44 = getelementptr inbounds nuw { i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !228
  %regions45 = load i64, ptr %field44, align 8, !dbg !228
  %j46 = load i64, ptr %j, align 8, !dbg !228
  %idx47 = call i64 @List.__index(i64 %regions45, i64 %j46), !dbg !228
  %b = alloca i64, align 8, !dbg !228
  store i64 %idx47, ptr %b, align 8, !dbg !228
    #dbg_declare(ptr %b, !212, !DIExpression(), !229)
  %s.ptr48 = inttoptr i64 %idx to ptr, !dbg !230
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !230
  %origin = load i64, ptr %field49, align 8, !dbg !230
  %s.ptr50 = inttoptr i64 %idx to ptr, !dbg !230
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !230
  %length52 = load i64, ptr %field51, align 8, !dbg !230
  %add = add i64 %origin, %length52, !dbg !230
  %a_end = alloca i64, align 8, !dbg !230
  store i64 %add, ptr %a_end, align 8, !dbg !230
    #dbg_declare(ptr %a_end, !213, !DIExpression(), !231)
  %s.ptr53 = inttoptr i64 %idx47 to ptr, !dbg !232
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !232
  %origin55 = load i64, ptr %field54, align 8, !dbg !232
  %s.ptr56 = inttoptr i64 %idx47 to ptr, !dbg !232
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !232
  %length58 = load i64, ptr %field57, align 8, !dbg !232
  %add59 = add i64 %origin55, %length58, !dbg !232
  %b_end = alloca i64, align 8, !dbg !232
  store i64 %add59, ptr %b_end, align 8, !dbg !232
    #dbg_declare(ptr %b_end, !214, !DIExpression(), !233)
  %s.ptr60 = inttoptr i64 %idx to ptr, !dbg !232
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !232
  %origin62 = load i64, ptr %field61, align 8, !dbg !232
  %lt = icmp slt i64 %origin62, %add59, !dbg !232
  %lt.i64 = zext i1 %lt to i64, !dbg !232
  %cond63 = trunc i64 %lt.i64 to i1, !dbg !232
  br i1 %cond63, label %then64, label %else65, !dbg !232

else39:                                           ; preds = %for.body30
  br label %merge40, !dbg !234

merge40:                                          ; preds = %else39, %merge66
  %ifval77 = phi i64 [ %ifval76, %merge66 ], [ 0, %else39 ], !dbg !234
  %j_pos78 = load i64, ptr %j_pos, align 8, !dbg !227
  %add79 = add i64 %j_pos78, 1, !dbg !227
  store i64 %add79, ptr %j_pos, align 8, !dbg !227
  br label %for.inc31, !dbg !227

then64:                                           ; preds = %then38
  %s.ptr67 = inttoptr i64 %idx47 to ptr, !dbg !232
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !232
  %origin69 = load i64, ptr %field68, align 8, !dbg !232
  %lt70 = icmp slt i64 %origin69, %add, !dbg !232
  %lt.i6471 = zext i1 %lt70 to i64, !dbg !232
  %cond72 = trunc i64 %lt.i6471 to i1, !dbg !232
  br i1 %cond72, label %then73, label %else74, !dbg !232

else65:                                           ; preds = %then38
  br label %merge66, !dbg !234

merge66:                                          ; preds = %else65, %merge75
  %ifval76 = phi i64 [ 0, %merge75 ], [ 0, %else65 ], !dbg !234
  br label %merge40, !dbg !234

then73:                                           ; preds = %then64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !234

else74:                                           ; preds = %then64
  br label %merge75, !dbg !234

merge75:                                          ; preds = %else74
  br label %merge66, !dbg !234
}

define i32 @find_region(ptr %0, i64 %1) !dbg !235 {
entry:
  %layout = alloca ptr, align 8, !dbg !221
  store ptr %0, ptr %layout, align 8, !dbg !221
  %addr = alloca i64, align 8, !dbg !221
  store i64 %1, ptr %addr, align 8, !dbg !221
  %pos = alloca i64, align 8, !dbg !240
  store i64 0, ptr %pos, align 8, !dbg !240
    #dbg_declare(ptr %pos, !237, !DIExpression(), !241)
  %layout1 = load ptr, ptr %layout, align 8, !dbg !242
  %v.i64 = ptrtoint ptr %layout1 to i64, !dbg !242
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !242
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !242
  %regions = load i64, ptr %field, align 8, !dbg !242
  %call = call i64 @List.len(i64 %regions), !dbg !242
  %idx = alloca i64, align 8, !dbg !242
  store i64 0, ptr %idx, align 8, !dbg !242
  br label %for.cond, !dbg !242

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %idx, align 8, !dbg !242
  %cmp = icmp slt i64 %i, %call, !dbg !242
  br i1 %cmp, label %for.body, label %for.end, !dbg !242

for.body:                                         ; preds = %for.cond
  %layout2 = load ptr, ptr %layout, align 8, !dbg !243
  %v.i643 = ptrtoint ptr %layout2 to i64, !dbg !243
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !243
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !243
  %regions6 = load i64, ptr %field5, align 8, !dbg !243
  %idx7 = load i64, ptr %idx, align 8, !dbg !243
  %idx8 = call i64 @List.__index(i64 %regions6, i64 %idx7), !dbg !243
  %r = alloca i64, align 8, !dbg !243
  store i64 %idx8, ptr %r, align 8, !dbg !243
    #dbg_declare(ptr %r, !238, !DIExpression(), !244)
  %addr9 = load i64, ptr %addr, align 8, !dbg !243
  %s.ptr10 = inttoptr i64 %idx8 to ptr, !dbg !243
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !243
  %origin = load i64, ptr %field11, align 8, !dbg !243
  %ge = icmp sge i64 %addr9, %origin, !dbg !243
  %ge.i64 = zext i1 %ge to i64, !dbg !243
  %cond = trunc i64 %ge.i64 to i1, !dbg !243
  br i1 %cond, label %then, label %else, !dbg !243

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %idx, align 8, !dbg !245
  %i.next = add i64 %i.cur, 1, !dbg !245
  store i64 %i.next, ptr %idx, align 8, !dbg !245
  br label %for.cond, !dbg !245

for.end:                                          ; preds = %for.cond
  ret i32 -1, !dbg !246

then:                                             ; preds = %for.body
  %s.ptr12 = inttoptr i64 %idx8 to ptr, !dbg !247
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !247
  %origin14 = load i64, ptr %field13, align 8, !dbg !247
  %s.ptr15 = inttoptr i64 %idx8 to ptr, !dbg !247
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !247
  %length = load i64, ptr %field16, align 8, !dbg !247
  %add = add i64 %origin14, %length, !dbg !247
  %region_end = alloca i64, align 8, !dbg !247
  store i64 %add, ptr %region_end, align 8, !dbg !247
    #dbg_declare(ptr %region_end, !239, !DIExpression(), !248)
  %addr17 = load i64, ptr %addr, align 8, !dbg !247
  %lt = icmp slt i64 %addr17, %add, !dbg !247
  %lt.i64 = zext i1 %lt to i64, !dbg !247
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !247
  br i1 %cond18, label %then19, label %else20, !dbg !247

else:                                             ; preds = %for.body
  br label %merge, !dbg !249

merge:                                            ; preds = %else, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else ], !dbg !249
  %pos23 = load i64, ptr %pos, align 8, !dbg !245
  %add24 = add i64 %pos23, 1, !dbg !245
  store i64 %add24, ptr %pos, align 8, !dbg !245
  br label %for.inc, !dbg !245

then19:                                           ; preds = %then
  %pos22 = load i64, ptr %pos, align 8, !dbg !249
  %r.i32 = trunc i64 %pos22 to i32, !dbg !249
  ret i32 %r.i32, !dbg !249

else20:                                           ; preds = %then
  br label %merge21, !dbg !249

merge21:                                          ; preds = %else20
  br label %merge, !dbg !249
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/boot.vl", directory: ".")
!2 = distinct !DISubprogram(name: "boot_cap_id", linkageName: "boot_cap_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 23, column: 40, scope: !2)
!6 = !DILocation(line: 25, column: 5, scope: !2)
!7 = !DILocation(line: 18, column: 38, scope: !2)
!8 = !DILocation(line: 19, column: 40, scope: !2)
!9 = !DILocation(line: 20, column: 36, scope: !2)
!10 = !DILocation(line: 21, column: 38, scope: !2)
!11 = !DILocation(line: 22, column: 43, scope: !2)
!12 = distinct !DISubprogram(name: "boot_cap_name", linkageName: "boot_cap_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 28, column: 18, scope: !12)
!14 = !DILocation(line: 29, column: 18, scope: !12)
!15 = !DILocation(line: 30, column: 18, scope: !12)
!16 = !DILocation(line: 31, column: 18, scope: !12)
!17 = !DILocation(line: 32, column: 18, scope: !12)
!18 = !DILocation(line: 33, column: 18, scope: !12)
!19 = !DILocation(line: 34, column: 5, scope: !12)
!20 = distinct !DISubprogram(name: "boot_cap_count", linkageName: "boot_cap_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 37, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "get_implicit_requires", linkageName: "get_implicit_requires", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24}
!24 = !DILocalVariable(name: "d", scope: !22, file: !1, line: 40, type: !25)
!25 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!26 = !DILocation(line: 40, column: 5, scope: !22)
!27 = !DILocation(line: 40, scope: !22)
!28 = !DILocation(line: 45, column: 5, scope: !22)
!29 = distinct !DISubprogram(name: "list_has_i32", linkageName: "list_has_i32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 50, column: 5, scope: !29)
!31 = !DILocation(line: 51, column: 31, scope: !29)
!32 = !DILocation(line: 53, column: 5, scope: !29)
!33 = distinct !DISubprogram(name: "all_caps_available", linkageName: "all_caps_available", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 56, column: 5, scope: !33)
!35 = !DILocation(line: 57, column: 57, scope: !33)
!36 = !DILocation(line: 59, column: 5, scope: !33)
!37 = distinct !DISubprogram(name: "mark_bool_at", linkageName: "mark_bool_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40}
!39 = !DILocalVariable(name: "result", scope: !37, file: !1, line: 62, type: !25)
!40 = !DILocalVariable(name: "k", scope: !37, file: !1, line: 63, type: !25)
!41 = !DILocation(line: 62, column: 5, scope: !37)
!42 = !DILocation(line: 62, scope: !37)
!43 = !DILocation(line: 63, column: 5, scope: !37)
!44 = !DILocation(line: 63, scope: !37)
!45 = !DILocation(line: 64, column: 5, scope: !37)
!46 = !DILocation(line: 66, column: 11, scope: !37)
!47 = !DILocation(line: 68, column: 5, scope: !37)
!48 = distinct !DISubprogram(name: "new_boot_fn", linkageName: "new_boot_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 84, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "boot_fn_add_requires", linkageName: "boot_fn_add_requires", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = distinct !DISubprogram(name: "boot_fn_add_provides", linkageName: "boot_fn_add_provides", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = distinct !DISubprogram(name: "validate_boot_function", linkageName: "validate_boot_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54}
!54 = !DILocalVariable(name: "imp", scope: !52, file: !1, line: 116, type: !25)
!55 = !DILocation(line: 109, column: 25, scope: !52)
!56 = !DILocation(line: 110, column: 56, scope: !52)
!57 = !DILocation(line: 111, column: 51, scope: !52)
!58 = !DILocation(line: 112, column: 35, scope: !52)
!59 = !DILocation(line: 113, column: 33, scope: !52)
!60 = !DILocation(line: 115, column: 9, scope: !52)
!61 = !DILocation(line: 117, column: 67, scope: !52)
!62 = !DILocation(line: 120, column: 5, scope: !52)
!63 = !DILocation(line: 116, column: 13, scope: !52)
!64 = !DILocation(line: 116, scope: !52)
!65 = distinct !DISubprogram(name: "new_boot_sequence", linkageName: "new_boot_sequence", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 130, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "boot_seq_add", linkageName: "boot_seq_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 136, column: 39, scope: !67)
!69 = distinct !DISubprogram(name: "boot_seq_validate", linkageName: "boot_seq_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72}
!71 = !DILocalVariable(name: "func", scope: !69, file: !1, line: 142, type: !25)
!72 = !DILocalVariable(name: "err", scope: !69, file: !1, line: 143, type: !25)
!73 = !DILocation(line: 140, column: 32, scope: !69)
!74 = !DILocation(line: 141, column: 5, scope: !69)
!75 = !DILocation(line: 142, column: 9, scope: !69)
!76 = !DILocation(line: 142, scope: !69)
!77 = !DILocation(line: 143, column: 9, scope: !69)
!78 = !DILocation(line: 143, scope: !69)
!79 = !DILocation(line: 144, column: 24, scope: !69)
!80 = !DILocation(line: 146, column: 5, scope: !69)
!81 = distinct !DISubprogram(name: "validate_capability_chain", linkageName: "validate_capability_chain", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83}
!83 = !DILocalVariable(name: "order", scope: !81, file: !1, line: 172, type: !25)
!84 = !DILocation(line: 168, column: 5, scope: !85)
!85 = distinct !DISubprogram(name: "diagnose_boot_failure", linkageName: "diagnose_boot_failure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89}
!87 = !DILocalVariable(name: "ui", scope: !85, file: !1, line: 155, type: !25)
!88 = !DILocalVariable(name: "rc", scope: !85, file: !1, line: 159, type: !25)
!89 = !DILocalVariable(name: "cn", scope: !85, file: !1, line: 161, type: !25)
!90 = !DILocation(line: 172, column: 5, scope: !81)
!91 = !DILocation(line: 172, scope: !81)
!92 = !DILocation(line: 173, column: 37, scope: !81)
!93 = !DILocation(line: 174, column: 5, scope: !81)
!94 = distinct !DISubprogram(name: "cap_is_provided", linkageName: "cap_is_provided", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 151, column: 5, scope: !94)
!96 = !DILocation(line: 151, column: 82, scope: !94)
!97 = !DILocation(line: 152, column: 5, scope: !94)
!98 = !DILocation(line: 155, column: 5, scope: !85)
!99 = !DILocation(line: 155, scope: !85)
!100 = !DILocation(line: 156, column: 5, scope: !85)
!101 = !DILocation(line: 166, column: 12, scope: !85)
!102 = !DILocation(line: 158, column: 13, scope: !85)
!103 = !DILocation(line: 162, column: 21, scope: !85)
!104 = !DILocation(line: 159, column: 17, scope: !85)
!105 = !DILocation(line: 159, scope: !85)
!106 = !DILocation(line: 161, column: 21, scope: !85)
!107 = !DILocation(line: 161, scope: !85)
!108 = distinct !DISubprogram(name: "compute_boot_order", linkageName: "compute_boot_order", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121}
!110 = !DILocalVariable(name: "result", scope: !108, file: !1, line: 202, type: !25)
!111 = !DILocalVariable(name: "visited", scope: !108, file: !1, line: 203, type: !25)
!112 = !DILocalVariable(name: "available", scope: !108, file: !1, line: 204, type: !25)
!113 = !DILocalVariable(name: "changed", scope: !108, file: !1, line: 206, type: !25)
!114 = !DILocalVariable(name: "best_found", scope: !108, file: !1, line: 209, type: !25)
!115 = !DILocalVariable(name: "best_ci", scope: !108, file: !1, line: 210, type: !25)
!116 = !DILocalVariable(name: "best_prio", scope: !108, file: !1, line: 211, type: !25)
!117 = !DILocalVariable(name: "ci", scope: !108, file: !1, line: 212, type: !25)
!118 = !DILocalVariable(name: "func", scope: !108, file: !1, line: 215, type: !25)
!119 = !DILocalVariable(name: "vi", scope: !108, file: !1, line: 229, type: !25)
!120 = !DILocalVariable(name: "chosen", scope: !108, file: !1, line: 232, type: !25)
!121 = !DILocalVariable(name: "prov", scope: !108, file: !1, line: 234, type: !25)
!122 = !DILocation(line: 196, column: 5, scope: !123)
!123 = distinct !DISubprogram(name: "check_unreachable_caps", linkageName: "check_unreachable_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127, !128, !129}
!125 = !DILocalVariable(name: "provided", scope: !123, file: !1, line: 182, type: !25)
!126 = !DILocalVariable(name: "func", scope: !123, file: !1, line: 184, type: !25)
!127 = !DILocalVariable(name: "cap", scope: !123, file: !1, line: 186, type: !25)
!128 = !DILocalVariable(name: "missing", scope: !123, file: !1, line: 190, type: !25)
!129 = !DILocalVariable(name: "c", scope: !123, file: !1, line: 191, type: !25)
!130 = !DILocation(line: 202, column: 5, scope: !108)
!131 = !DILocation(line: 202, scope: !108)
!132 = !DILocation(line: 203, column: 5, scope: !108)
!133 = !DILocation(line: 203, scope: !108)
!134 = !DILocation(line: 204, column: 5, scope: !108)
!135 = !DILocation(line: 204, scope: !108)
!136 = !DILocation(line: 205, column: 5, scope: !108)
!137 = !DILocation(line: 206, column: 5, scope: !108)
!138 = !DILocation(line: 206, scope: !108)
!139 = !DILocation(line: 207, column: 5, scope: !108)
!140 = !DILocation(line: 208, column: 17, scope: !108)
!141 = !DILocation(line: 209, column: 9, scope: !108)
!142 = !DILocation(line: 209, scope: !108)
!143 = !DILocation(line: 210, column: 9, scope: !108)
!144 = !DILocation(line: 210, scope: !108)
!145 = !DILocation(line: 211, column: 9, scope: !108)
!146 = !DILocation(line: 211, scope: !108)
!147 = !DILocation(line: 212, column: 9, scope: !108)
!148 = !DILocation(line: 212, scope: !108)
!149 = !DILocation(line: 213, column: 9, scope: !108)
!150 = !DILocation(line: 245, column: 5, scope: !108)
!151 = !DILocation(line: 224, column: 16, scope: !108)
!152 = !DILocation(line: 215, column: 17, scope: !108)
!153 = !DILocation(line: 215, scope: !108)
!154 = !DILocation(line: 220, column: 35, scope: !108)
!155 = !DILocation(line: 218, column: 36, scope: !108)
!156 = !DILocation(line: 219, column: 33, scope: !108)
!157 = !DILocation(line: 228, column: 21, scope: !108)
!158 = !DILocation(line: 229, column: 13, scope: !108)
!159 = !DILocation(line: 229, scope: !108)
!160 = !DILocation(line: 230, column: 13, scope: !108)
!161 = !DILocation(line: 242, column: 21, scope: !108)
!162 = !DILocation(line: 240, column: 20, scope: !108)
!163 = !DILocation(line: 232, column: 21, scope: !108)
!164 = !DILocation(line: 232, scope: !108)
!165 = !DILocation(line: 233, column: 21, scope: !108)
!166 = !DILocation(line: 234, column: 25, scope: !108)
!167 = !DILocation(line: 234, scope: !108)
!168 = distinct !DISubprogram(name: "detect_capability_cycle", linkageName: "detect_capability_cycle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170}
!170 = !DILocalVariable(name: "order", scope: !168, file: !1, line: 177, type: !25)
!171 = !DILocation(line: 177, column: 5, scope: !168)
!172 = !DILocation(line: 177, scope: !168)
!173 = !DILocation(line: 178, column: 37, scope: !168)
!174 = !DILocation(line: 179, column: 5, scope: !168)
!175 = !DILocation(line: 182, column: 5, scope: !123)
!176 = !DILocation(line: 182, scope: !123)
!177 = !DILocation(line: 183, column: 5, scope: !123)
!178 = !DILocation(line: 184, column: 9, scope: !123)
!179 = !DILocation(line: 184, scope: !123)
!180 = !DILocation(line: 185, column: 9, scope: !123)
!181 = !DILocation(line: 186, column: 13, scope: !123)
!182 = !DILocation(line: 190, column: 5, scope: !123)
!183 = !DILocation(line: 190, scope: !123)
!184 = !DILocation(line: 191, column: 5, scope: !123)
!185 = !DILocation(line: 191, scope: !123)
!186 = !DILocation(line: 192, column: 5, scope: !123)
!187 = !DILocation(line: 186, scope: !123)
!188 = !DILocation(line: 194, column: 11, scope: !123)
!189 = distinct !DISubprogram(name: "entry_point_attributes", linkageName: "entry_point_attributes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191}
!191 = !DILocalVariable(name: "sec", scope: !189, file: !1, line: 252, type: !25)
!192 = !DILocation(line: 251, column: 27, scope: !189)
!193 = !DILocation(line: 252, column: 5, scope: !189)
!194 = !DILocation(line: 252, scope: !189)
!195 = !DILocation(line: 254, column: 9, scope: !189)
!196 = !DILocation(line: 256, column: 5, scope: !189)
!197 = distinct !DISubprogram(name: "boot_link_section", linkageName: "boot_link_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!198 = !DILocation(line: 259, column: 5, scope: !199)
!199 = distinct !DISubprogram(name: "naked_function_attributes", linkageName: "naked_function_attributes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!200 = !DILocation(line: 262, column: 33, scope: !197)
!201 = !DILocation(line: 263, column: 5, scope: !197)
!202 = distinct !DISubprogram(name: "new_memory_region", linkageName: "new_memory_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!203 = !DILocation(line: 277, column: 5, scope: !202)
!204 = distinct !DISubprogram(name: "new_memory_layout", linkageName: "new_memory_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!205 = !DILocation(line: 293, column: 5, scope: !204)
!206 = distinct !DISubprogram(name: "mem_layout_add", linkageName: "mem_layout_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!207 = distinct !DISubprogram(name: "validate_regions", linkageName: "validate_regions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !208)
!208 = !{!209, !210, !211, !212, !213, !214}
!209 = !DILocalVariable(name: "i_pos", scope: !207, file: !1, line: 299, type: !25)
!210 = !DILocalVariable(name: "a", scope: !207, file: !1, line: 301, type: !25)
!211 = !DILocalVariable(name: "j_pos", scope: !207, file: !1, line: 306, type: !25)
!212 = !DILocalVariable(name: "b", scope: !207, file: !1, line: 309, type: !25)
!213 = !DILocalVariable(name: "a_end", scope: !207, file: !1, line: 310, type: !25)
!214 = !DILocalVariable(name: "b_end", scope: !207, file: !1, line: 311, type: !25)
!215 = !DILocation(line: 299, column: 5, scope: !207)
!216 = !DILocation(line: 299, scope: !207)
!217 = !DILocation(line: 300, column: 5, scope: !207)
!218 = !DILocation(line: 301, column: 9, scope: !207)
!219 = !DILocation(line: 301, scope: !207)
!220 = !DILocation(line: 318, column: 15, scope: !207)
!221 = !DILocation(line: 320, column: 5, scope: !207)
!222 = !DILocation(line: 302, column: 28, scope: !207)
!223 = !DILocation(line: 304, column: 41, scope: !207)
!224 = !DILocation(line: 306, column: 9, scope: !207)
!225 = !DILocation(line: 306, scope: !207)
!226 = !DILocation(line: 307, column: 9, scope: !207)
!227 = !DILocation(line: 316, column: 19, scope: !207)
!228 = !DILocation(line: 309, column: 17, scope: !207)
!229 = !DILocation(line: 309, scope: !207)
!230 = !DILocation(line: 310, column: 17, scope: !207)
!231 = !DILocation(line: 310, scope: !207)
!232 = !DILocation(line: 311, column: 17, scope: !207)
!233 = !DILocation(line: 311, scope: !207)
!234 = !DILocation(line: 313, column: 43, scope: !207)
!235 = distinct !DISubprogram(name: "find_region", linkageName: "find_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237, !238, !239}
!237 = !DILocalVariable(name: "pos", scope: !235, file: !1, line: 323, type: !25)
!238 = !DILocalVariable(name: "r", scope: !235, file: !1, line: 325, type: !25)
!239 = !DILocalVariable(name: "region_end", scope: !235, file: !1, line: 327, type: !25)
!240 = !DILocation(line: 323, column: 5, scope: !235)
!241 = !DILocation(line: 323, scope: !235)
!242 = !DILocation(line: 324, column: 5, scope: !235)
!243 = !DILocation(line: 325, column: 9, scope: !235)
!244 = !DILocation(line: 325, scope: !235)
!245 = !DILocation(line: 330, column: 13, scope: !235)
!246 = !DILocation(line: 332, column: 5, scope: !235)
!247 = !DILocation(line: 327, column: 13, scope: !235)
!248 = !DILocation(line: 327, scope: !235)
!249 = !DILocation(line: 328, column: 36, scope: !235)

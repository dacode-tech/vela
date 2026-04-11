; ModuleID = 'bootstrap/stage2/src/codegen/target_init.vl'
source_filename = "bootstrap/stage2/src/codegen/target_init.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm64\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86-64\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm32\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm64\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"atmega328p\00" }>
@.vstr.10 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"generic-rv32\00" }>
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"generic-rv64\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"generic\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"generic\00" }>
@.vstr.14 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"+m,+a,+c\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"+m,+a,+c\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm32\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm64\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.27 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela: error: unknown target in triple '\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.29 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: failed to init target for '\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.31 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"vela: error: failed to create machine for '\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @__libc_exit(i32)

declare void @init_target_aarch64()

declare void @init_target_x86()

declare void @init_target_wasm()

declare void @init_target_avr()

declare void @init_target_riscv()

declare i64 @create_target_machine(i64, ptr, ptr, ptr, i64, i64, i64)

declare void @apply_data_layout(i64, i64)

declare i64 @vela_resolve_target_from_triple(i64)

declare i64 @__vela_raw_cstr(ptr)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare void @LLVMSetTarget(i64, ptr)

define i64 @TargetArch.AArch64() {
entry:
  ret i64 0
}

define i64 @TargetArch.X86_64() {
entry:
  ret i64 1
}

define i64 @TargetArch.WASM32() {
entry:
  ret i64 2
}

define i64 @TargetArch.WASM64() {
entry:
  ret i64 3
}

define i64 @TargetArch.AVR() {
entry:
  ret i64 4
}

define i64 @TargetArch.RISCV32() {
entry:
  ret i64 5
}

define i64 @TargetArch.RISCV64() {
entry:
  ret i64 6
}

define i64 @TargetArch.Unknown() {
entry:
  ret i64 7
}

define i64 @target_parse_arch(ptr %0) !dbg !2 {
entry:
  %triple = alloca ptr, align 8
  store ptr %0, ptr %triple, align 8
  %triple1 = load ptr, ptr %triple, align 8
  %v.i64 = ptrtoint ptr %triple1 to i64
  %a.ptr = inttoptr i64 %v.i64 to ptr
  %call = call i1 @target_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr))
  %p.i64 = zext i1 %call to i64
  %cond = trunc i64 %p.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %triple2 = load ptr, ptr %triple, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %triple2 to i64, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call5 = call i1 @target_starts_with(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !5
  %p.i646 = zext i1 %call5 to i64, !dbg !5
  %cond7 = trunc i64 %p.i646 to i1, !dbg !5
  br i1 %cond7, label %then8, label %else9, !dbg !5

then8:                                            ; preds = %merge
  ret i64 0, !dbg !6

else9:                                            ; preds = %merge
  br label %merge10, !dbg !6

merge10:                                          ; preds = %else9
  %triple11 = load ptr, ptr %triple, align 8, !dbg !6
  %v.i6412 = ptrtoint ptr %triple11 to i64, !dbg !6
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !6
  %call14 = call i1 @target_starts_with(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !6
  %p.i6415 = zext i1 %call14 to i64, !dbg !6
  %cond16 = trunc i64 %p.i6415 to i1, !dbg !6
  br i1 %cond16, label %then17, label %else18, !dbg !6

then17:                                           ; preds = %merge10
  ret i64 1, !dbg !7

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !7

merge19:                                          ; preds = %else18
  %triple20 = load ptr, ptr %triple, align 8, !dbg !7
  %v.i6421 = ptrtoint ptr %triple20 to i64, !dbg !7
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !7
  %call23 = call i1 @target_starts_with(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !7
  %p.i6424 = zext i1 %call23 to i64, !dbg !7
  %cond25 = trunc i64 %p.i6424 to i1, !dbg !7
  br i1 %cond25, label %then26, label %else27, !dbg !7

then26:                                           ; preds = %merge19
  ret i64 1, !dbg !8

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !8

merge28:                                          ; preds = %else27
  %triple29 = load ptr, ptr %triple, align 8, !dbg !8
  %v.i6430 = ptrtoint ptr %triple29 to i64, !dbg !8
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !8
  %call32 = call i1 @target_starts_with(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !8
  %p.i6433 = zext i1 %call32 to i64, !dbg !8
  %cond34 = trunc i64 %p.i6433 to i1, !dbg !8
  br i1 %cond34, label %then35, label %else36, !dbg !8

then35:                                           ; preds = %merge28
  ret i64 2, !dbg !9

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !9

merge37:                                          ; preds = %else36
  %triple38 = load ptr, ptr %triple, align 8, !dbg !9
  %v.i6439 = ptrtoint ptr %triple38 to i64, !dbg !9
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !9
  %call41 = call i1 @target_starts_with(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !9
  %p.i6442 = zext i1 %call41 to i64, !dbg !9
  %cond43 = trunc i64 %p.i6442 to i1, !dbg !9
  br i1 %cond43, label %then44, label %else45, !dbg !9

then44:                                           ; preds = %merge37
  ret i64 3, !dbg !10

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !10

merge46:                                          ; preds = %else45
  %triple47 = load ptr, ptr %triple, align 8, !dbg !10
  %v.i6448 = ptrtoint ptr %triple47 to i64, !dbg !10
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !10
  %call50 = call i1 @target_starts_with(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !10
  %p.i6451 = zext i1 %call50 to i64, !dbg !10
  %cond52 = trunc i64 %p.i6451 to i1, !dbg !10
  br i1 %cond52, label %then53, label %else54, !dbg !10

then53:                                           ; preds = %merge46
  ret i64 4, !dbg !11

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !11

merge55:                                          ; preds = %else54
  %triple56 = load ptr, ptr %triple, align 8, !dbg !11
  %v.i6457 = ptrtoint ptr %triple56 to i64, !dbg !11
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !11
  %call59 = call i1 @target_starts_with(ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !11
  %p.i6460 = zext i1 %call59 to i64, !dbg !11
  %cond61 = trunc i64 %p.i6460 to i1, !dbg !11
  br i1 %cond61, label %then62, label %else63, !dbg !11

then62:                                           ; preds = %merge55
  ret i64 6, !dbg !12

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !12

merge64:                                          ; preds = %else63
  %triple65 = load ptr, ptr %triple, align 8, !dbg !12
  %v.i6466 = ptrtoint ptr %triple65 to i64, !dbg !12
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !12
  %call68 = call i1 @target_starts_with(ptr %a.ptr67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %p.i6469 = zext i1 %call68 to i64, !dbg !12
  %cond70 = trunc i64 %p.i6469 to i1, !dbg !12
  br i1 %cond70, label %then71, label %else72, !dbg !12

then71:                                           ; preds = %merge64
  ret i64 5, !dbg !13

else72:                                           ; preds = %merge64
  br label %merge73, !dbg !13

merge73:                                          ; preds = %else72
  ret i64 7, !dbg !14
}

define internal i1 @target_starts_with(ptr %0, ptr %1) !dbg !15 {
entry:
  %s = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %s, align 8, !dbg !21
  %prefix = alloca ptr, align 8, !dbg !21
  store ptr %1, ptr %prefix, align 8, !dbg !21
  %s1 = load ptr, ptr %s, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !31
  %call = call i64 @len(i64 %v.i64), !dbg !31
  %slen = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %slen, align 8, !dbg !31
    #dbg_declare(ptr %slen, !17, !DIExpression(), !32)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !33
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !33
  %call4 = call i64 @len(i64 %v.i643), !dbg !33
  %plen = alloca i64, align 8, !dbg !33
  store i64 %call4, ptr %plen, align 8, !dbg !33
    #dbg_declare(ptr %plen, !19, !DIExpression(), !34)
  %gt = icmp sgt i64 %call4, %call, !dbg !33
  %gt.i64 = zext i1 %gt to i64, !dbg !33
  %cond = trunc i64 %gt.i64 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  ret i1 false, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !36
  store i64 0, ptr %i, align 8, !dbg !36
    #dbg_declare(ptr %i, !20, !DIExpression(), !37)
  br label %while.cond, !dbg !38

while.cond:                                       ; preds = %merge18, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !38
  %lt = icmp slt i64 %i5, %call4, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond6, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.cond
  %s7 = load ptr, ptr %s, align 8, !dbg !38
  %v.i648 = ptrtoint ptr %s7 to i64, !dbg !38
  %i9 = load i64, ptr %i, align 8, !dbg !38
  %call10 = call i64 @byte_at(i64 %v.i648, i64 %i9), !dbg !38
  %prefix11 = load ptr, ptr %prefix, align 8, !dbg !38
  %v.i6412 = ptrtoint ptr %prefix11 to i64, !dbg !38
  %i13 = load i64, ptr %i, align 8, !dbg !38
  %call14 = call i64 @byte_at(i64 %v.i6412, i64 %i13), !dbg !38
  %ne = icmp ne i64 %call10, %call14, !dbg !38
  %ne.i64 = zext i1 %ne to i64, !dbg !38
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !38
  br i1 %cond15, label %then16, label %else17, !dbg !38

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !39

then16:                                           ; preds = %while.body
  ret i1 false, !dbg !40

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !40

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !41
  %add = add i64 %i19, 1, !dbg !41
  store i64 %add, ptr %i, align 8, !dbg !41
  br label %while.cond, !dbg !41
}

define i1 @target_init_backend(i64 %0) !dbg !42 {
entry:
  %arch = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %arch, align 8, !dbg !14
  %arch1 = load i64, ptr %arch, align 8, !dbg !14
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %tag = and i64 %arch1, 255, !dbg !14
  %match.cmp = icmp eq i64 %tag, 0, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !43
  ret i1 false, !dbg !44

match.arm:                                        ; preds = %entry
  call void @init_target_aarch64(), !dbg !14
  ret i1 true, !dbg !45

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !45
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !45

match.arm2:                                       ; preds = %match.next
  call void @init_target_x86(), !dbg !45
  ret i1 true, !dbg !46

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !46
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !46

match.arm5:                                       ; preds = %match.next4
  call void @init_target_wasm(), !dbg !46
  ret i1 true, !dbg !47

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !47
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !47

match.arm8:                                       ; preds = %match.next7
  call void @init_target_wasm(), !dbg !47
  ret i1 true, !dbg !48

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !48
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !48

match.arm11:                                      ; preds = %match.next10
  call void @init_target_avr(), !dbg !48
  ret i1 true, !dbg !49

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !49
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !49

match.arm14:                                      ; preds = %match.next13
  call void @init_target_riscv(), !dbg !49
  ret i1 true, !dbg !50

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !50
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !50

match.arm17:                                      ; preds = %match.next16
  call void @init_target_riscv(), !dbg !50
  ret i1 true, !dbg !51

match.next19:                                     ; preds = %match.next16
  br label %match.arm20, !dbg !51

match.arm20:                                      ; preds = %match.next19
  ret i1 false, !dbg !43
}

define internal ptr @target_default_cpu(i64 %0) !dbg !52 {
entry:
  %arch = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %arch, align 8, !dbg !44
  %arch1 = load i64, ptr %arch, align 8, !dbg !44
  %match.res = alloca i64, align 8, !dbg !44
  store i64 0, ptr %match.res, align 8, !dbg !44
  %tag = and i64 %arch1, 255, !dbg !44
  %match.cmp = icmp eq i64 %tag, 4, !dbg !44
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !44

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !54

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !55

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 5, !dbg !55
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !55

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !56

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 6, !dbg !56
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !56

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !57

match.next7:                                      ; preds = %match.next4
  br label %match.arm8, !dbg !57

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !53
}

define internal ptr @target_default_features(i64 %0) !dbg !58 {
entry:
  %arch = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %arch, align 8, !dbg !54
  %arch1 = load i64, ptr %arch, align 8, !dbg !54
  %match.res = alloca i64, align 8, !dbg !54
  store i64 0, ptr %match.res, align 8, !dbg !54
  %tag = and i64 %arch1, 255, !dbg !54
  %match.cmp = icmp eq i64 %tag, 5, !dbg !54
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !54

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !59
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !60

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !61

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 6, !dbg !61
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !61

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !62

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !62

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !59
}

define i64 @target_pointer_bits(i64 %0) !dbg !63 {
entry:
  %arch = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %arch, align 8, !dbg !60
  %arch1 = load i64, ptr %arch, align 8, !dbg !60
  %match.res = alloca i64, align 8, !dbg !60
  store i64 0, ptr %match.res, align 8, !dbg !60
  %tag = and i64 %arch1, 255, !dbg !60
  %match.cmp = icmp eq i64 %tag, 0, !dbg !60
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !60

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !64
  ret i64 64, !dbg !65

match.arm:                                        ; preds = %entry
  ret i64 64, !dbg !66

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !66
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !66

match.arm2:                                       ; preds = %match.next
  ret i64 64, !dbg !67

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !67
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !67

match.arm5:                                       ; preds = %match.next4
  ret i64 64, !dbg !68

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 6, !dbg !68
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !68

match.arm8:                                       ; preds = %match.next7
  ret i64 64, !dbg !69

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 2, !dbg !69
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !69

match.arm11:                                      ; preds = %match.next10
  ret i64 32, !dbg !70

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !70
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !70

match.arm14:                                      ; preds = %match.next13
  ret i64 32, !dbg !71

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 4, !dbg !71
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !71

match.arm17:                                      ; preds = %match.next16
  ret i64 16, !dbg !72

match.next19:                                     ; preds = %match.next16
  br label %match.arm20, !dbg !72

match.arm20:                                      ; preds = %match.next19
  ret i64 64, !dbg !64
}

define ptr @target_arch_name(i64 %0) !dbg !73 {
entry:
  %arch = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %arch, align 8, !dbg !65
  %arch1 = load i64, ptr %arch, align 8, !dbg !65
  %match.res = alloca i64, align 8, !dbg !65
  store i64 0, ptr %match.res, align 8, !dbg !65
  %tag = and i64 %arch1, 255, !dbg !65
  %match.cmp = icmp eq i64 %tag, 0, !dbg !65
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !65

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !74
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !75

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !76

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !76
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !76

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !77

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !77
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !77

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !78

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !78
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !78

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !79

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !79
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !79

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !80

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !80
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !80

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !81

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !81
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !81

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !82

match.next19:                                     ; preds = %match.next16
  br label %match.arm20, !dbg !82

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !74
}

define i64 @target_setup(ptr %0, i64 %1) !dbg !22 {
entry:
  %triple = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %triple, align 8, !dbg !75
  %opt_level = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %opt_level, align 8, !dbg !75
  %triple1 = load ptr, ptr %triple, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %triple1 to i64, !dbg !83
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %call = call i64 @target_parse_arch(ptr %a.ptr), !dbg !83
  %arch = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %arch, align 8, !dbg !83
    #dbg_declare(ptr %arch, !24, !DIExpression(), !84)
  %eq = icmp eq i64 %call, 7, !dbg !83
  %eq.i64 = zext i1 %eq to i64, !dbg !83
  %cond = trunc i64 %eq.i64 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  %triple2 = load ptr, ptr %triple, align 8, !dbg !83
  %v.i643 = ptrtoint ptr %triple2 to i64, !dbg !83
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !83
  %call5 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !83
  %r.i64 = ptrtoint ptr %call5 to i64, !dbg !83
  %a.ptr6 = inttoptr i64 %r.i64 to ptr, !dbg !83
  call void @eprintln(ptr %a.ptr6), !dbg !83
  call void @__libc_exit(i32 1), !dbg !83
  ret i64 0, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %a.ptr7 = inttoptr i64 %call to ptr, !dbg !86
  %call8 = call i1 @target_init_backend(ptr %a.ptr7), !dbg !86
  %p.i64 = zext i1 %call8 to i64, !dbg !86
  %ok = alloca i64, align 8, !dbg !86
  store i64 %p.i64, ptr %ok, align 8, !dbg !86
    #dbg_declare(ptr %ok, !25, !DIExpression(), !87)
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !86
  %not = zext i1 %not.cmp to i64, !dbg !86
  %cond9 = trunc i64 %not to i1, !dbg !86
  br i1 %cond9, label %then10, label %else11, !dbg !86

then10:                                           ; preds = %merge
  %triple13 = load ptr, ptr %triple, align 8, !dbg !86
  %v.i6414 = ptrtoint ptr %triple13 to i64, !dbg !86
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !86
  %call16 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !86
  %r.i6417 = ptrtoint ptr %call16 to i64, !dbg !86
  %a.ptr18 = inttoptr i64 %r.i6417 to ptr, !dbg !86
  call void @eprintln(ptr %a.ptr18), !dbg !86
  call void @__libc_exit(i32 1), !dbg !86
  ret i64 0, !dbg !88

else11:                                           ; preds = %merge
  br label %merge12, !dbg !88

merge12:                                          ; preds = %else11
  %triple19 = load ptr, ptr %triple, align 8, !dbg !89
  %v.i6420 = ptrtoint ptr %triple19 to i64, !dbg !89
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !89
  %call22 = call i64 @__vela_raw_cstr(ptr %a.ptr21), !dbg !89
  %triple_cstr = alloca i64, align 8, !dbg !89
  store i64 %call22, ptr %triple_cstr, align 8, !dbg !89
    #dbg_declare(ptr %triple_cstr, !26, !DIExpression(), !90)
  %call23 = call i64 @vela_resolve_target_from_triple(i64 %call22), !dbg !91
  %target_ref = alloca i64, align 8, !dbg !91
  store i64 %call23, ptr %target_ref, align 8, !dbg !91
    #dbg_declare(ptr %target_ref, !27, !DIExpression(), !92)
  %eq24 = icmp eq i64 %call23, 0, !dbg !91
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !91
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !91
  br i1 %cond26, label %then27, label %else28, !dbg !91

then27:                                           ; preds = %merge12
  call void @__libc_exit(i32 1), !dbg !91
  ret i64 0, !dbg !93

else28:                                           ; preds = %merge12
  br label %merge29, !dbg !93

merge29:                                          ; preds = %else28
  %a.ptr30 = inttoptr i64 %call to ptr, !dbg !94
  %call31 = call ptr @target_default_cpu(ptr %a.ptr30), !dbg !94
  %r.i6432 = ptrtoint ptr %call31 to i64, !dbg !94
  %cpu = alloca i64, align 8, !dbg !94
  store i64 %r.i6432, ptr %cpu, align 8, !dbg !94
    #dbg_declare(ptr %cpu, !28, !DIExpression(), !95)
  %a.ptr33 = inttoptr i64 %call to ptr, !dbg !96
  %call34 = call ptr @target_default_features(ptr %a.ptr33), !dbg !96
  %r.i6435 = ptrtoint ptr %call34 to i64, !dbg !96
  %features = alloca i64, align 8, !dbg !96
  store i64 %r.i6435, ptr %features, align 8, !dbg !96
    #dbg_declare(ptr %features, !29, !DIExpression(), !97)
  %triple36 = load ptr, ptr %triple, align 8, !dbg !98
  %v.i6437 = ptrtoint ptr %triple36 to i64, !dbg !98
  %opt_level38 = load i64, ptr %opt_level, align 8, !dbg !98
  %a.ptr39 = inttoptr i64 %v.i6437 to ptr, !dbg !98
  %a.ptr40 = inttoptr i64 %r.i6432 to ptr, !dbg !98
  %a.ptr41 = inttoptr i64 %r.i6435 to ptr, !dbg !98
  %call42 = call i64 @create_target_machine(i64 %call23, ptr %a.ptr39, ptr %a.ptr40, ptr %a.ptr41, i64 %opt_level38, i64 1, i64 0), !dbg !98
  %tm = alloca i64, align 8, !dbg !98
  store i64 %call42, ptr %tm, align 8, !dbg !98
    #dbg_declare(ptr %tm, !30, !DIExpression(), !99)
  %eq43 = icmp eq i64 %call42, 0, !dbg !98
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !98
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !98
  br i1 %cond45, label %then46, label %else47, !dbg !98

then46:                                           ; preds = %merge29
  %triple49 = load ptr, ptr %triple, align 8, !dbg !98
  %v.i6450 = ptrtoint ptr %triple49 to i64, !dbg !98
  %a.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !98
  %call52 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), ptr %a.ptr51, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %r.i6453 = ptrtoint ptr %call52 to i64, !dbg !98
  %a.ptr54 = inttoptr i64 %r.i6453 to ptr, !dbg !98
  call void @eprintln(ptr %a.ptr54), !dbg !98
  call void @__libc_exit(i32 1), !dbg !98
  br label %merge48, !dbg !98

else47:                                           ; preds = %merge29
  br label %merge48, !dbg !98

merge48:                                          ; preds = %else47, %then46
  %ifval = phi i64 [ 0, %then46 ], [ 0, %else47 ], !dbg !98
  ret i64 %call42, !dbg !21
}

define void @target_apply_to_module(i64 %0, ptr %1, i64 %2) !dbg !100 {
entry:
  %module = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %module, align 8, !dbg !21
  %triple = alloca ptr, align 8, !dbg !21
  store ptr %1, ptr %triple, align 8, !dbg !21
  %tm = alloca i64, align 8, !dbg !21
  store i64 %2, ptr %tm, align 8, !dbg !21
  %module1 = load i64, ptr %module, align 8, !dbg !21
  %triple2 = load ptr, ptr %triple, align 8, !dbg !21
  %v.i64 = ptrtoint ptr %triple2 to i64, !dbg !21
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !21
  call void @LLVMSetTarget(i64 %module1, ptr %a.ptr), !dbg !21
  %tm3 = load i64, ptr %tm, align 8, !dbg !21
  %ne = icmp ne i64 %tm3, 0, !dbg !21
  %ne.i64 = zext i1 %ne to i64, !dbg !21
  %cond = trunc i64 %ne.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  %tm4 = load i64, ptr %tm, align 8, !dbg !21
  %module5 = load i64, ptr %module, align 8, !dbg !21
  call void @apply_data_layout(i64 %tm4, i64 %module5), !dbg !21
  br label %merge, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !21
  ret void, !dbg !21
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target_init.vl", directory: ".")
!2 = distinct !DISubprogram(name: "target_parse_arch", linkageName: "target_parse_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 49, column: 48, scope: !2)
!6 = !DILocation(line: 50, column: 46, scope: !2)
!7 = !DILocation(line: 51, column: 47, scope: !2)
!8 = !DILocation(line: 52, column: 47, scope: !2)
!9 = !DILocation(line: 53, column: 47, scope: !2)
!10 = !DILocation(line: 54, column: 47, scope: !2)
!11 = !DILocation(line: 55, column: 44, scope: !2)
!12 = !DILocation(line: 56, column: 48, scope: !2)
!13 = !DILocation(line: 57, column: 48, scope: !2)
!14 = !DILocation(line: 58, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "target_starts_with", linkageName: "target_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17, !19, !20}
!17 = !DILocalVariable(name: "slen", scope: !15, file: !1, line: 196, type: !18)
!18 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!19 = !DILocalVariable(name: "plen", scope: !15, file: !1, line: 197, type: !18)
!20 = !DILocalVariable(name: "i", scope: !15, file: !1, line: 199, type: !18)
!21 = !DILocation(line: 182, column: 5, scope: !22)
!22 = distinct !DISubprogram(name: "target_setup", linkageName: "target_setup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25, !26, !27, !28, !29, !30}
!24 = !DILocalVariable(name: "arch", scope: !22, file: !1, line: 151, type: !18)
!25 = !DILocalVariable(name: "ok", scope: !22, file: !1, line: 158, type: !18)
!26 = !DILocalVariable(name: "triple_cstr", scope: !22, file: !1, line: 166, type: !18)
!27 = !DILocalVariable(name: "target_ref", scope: !22, file: !1, line: 167, type: !18)
!28 = !DILocalVariable(name: "cpu", scope: !22, file: !1, line: 173, type: !18)
!29 = !DILocalVariable(name: "features", scope: !22, file: !1, line: 174, type: !18)
!30 = !DILocalVariable(name: "tm", scope: !22, file: !1, line: 177, type: !18)
!31 = !DILocation(line: 196, column: 5, scope: !15)
!32 = !DILocation(line: 196, scope: !15)
!33 = !DILocation(line: 197, column: 5, scope: !15)
!34 = !DILocation(line: 197, scope: !15)
!35 = !DILocation(line: 198, column: 22, scope: !15)
!36 = !DILocation(line: 199, column: 5, scope: !15)
!37 = !DILocation(line: 199, scope: !15)
!38 = !DILocation(line: 200, column: 5, scope: !15)
!39 = !DILocation(line: 204, column: 5, scope: !15)
!40 = !DILocation(line: 201, column: 48, scope: !15)
!41 = !DILocation(line: 202, column: 11, scope: !15)
!42 = distinct !DISubprogram(name: "target_init_backend", linkageName: "target_init_backend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 92, column: 16, scope: !42)
!44 = !DILocation(line: 94, column: 5, scope: !42)
!45 = !DILocation(line: 66, column: 13, scope: !42)
!46 = !DILocation(line: 70, column: 13, scope: !42)
!47 = !DILocation(line: 74, column: 13, scope: !42)
!48 = !DILocation(line: 78, column: 13, scope: !42)
!49 = !DILocation(line: 82, column: 13, scope: !42)
!50 = !DILocation(line: 86, column: 13, scope: !42)
!51 = !DILocation(line: 90, column: 13, scope: !42)
!52 = distinct !DISubprogram(name: "target_default_cpu", linkageName: "target_default_cpu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 103, column: 16, scope: !52)
!54 = !DILocation(line: 105, column: 5, scope: !52)
!55 = !DILocation(line: 100, column: 29, scope: !52)
!56 = !DILocation(line: 101, column: 33, scope: !52)
!57 = !DILocation(line: 102, column: 33, scope: !52)
!58 = distinct !DISubprogram(name: "target_default_features", linkageName: "target_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 113, column: 16, scope: !58)
!60 = !DILocation(line: 115, column: 5, scope: !58)
!61 = !DILocation(line: 111, column: 33, scope: !58)
!62 = !DILocation(line: 112, column: 33, scope: !58)
!63 = distinct !DISubprogram(name: "target_pointer_bits", linkageName: "target_pointer_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 128, column: 16, scope: !63)
!65 = !DILocation(line: 130, column: 5, scope: !63)
!66 = !DILocation(line: 121, column: 33, scope: !63)
!67 = !DILocation(line: 122, column: 32, scope: !63)
!68 = !DILocation(line: 123, column: 32, scope: !63)
!69 = !DILocation(line: 124, column: 33, scope: !63)
!70 = !DILocation(line: 125, column: 32, scope: !63)
!71 = !DILocation(line: 126, column: 33, scope: !63)
!72 = !DILocation(line: 127, column: 29, scope: !63)
!73 = distinct !DISubprogram(name: "target_arch_name", linkageName: "target_arch_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 143, column: 16, scope: !73)
!75 = !DILocation(line: 145, column: 5, scope: !73)
!76 = !DILocation(line: 136, column: 33, scope: !73)
!77 = !DILocation(line: 137, column: 32, scope: !73)
!78 = !DILocation(line: 138, column: 32, scope: !73)
!79 = !DILocation(line: 139, column: 32, scope: !73)
!80 = !DILocation(line: 140, column: 29, scope: !73)
!81 = !DILocation(line: 141, column: 33, scope: !73)
!82 = !DILocation(line: 142, column: 33, scope: !73)
!83 = !DILocation(line: 151, column: 5, scope: !22)
!84 = !DILocation(line: 151, scope: !22)
!85 = !DILocation(line: 155, column: 9, scope: !22)
!86 = !DILocation(line: 158, column: 5, scope: !22)
!87 = !DILocation(line: 158, scope: !22)
!88 = !DILocation(line: 162, column: 9, scope: !22)
!89 = !DILocation(line: 166, column: 5, scope: !22)
!90 = !DILocation(line: 166, scope: !22)
!91 = !DILocation(line: 167, column: 5, scope: !22)
!92 = !DILocation(line: 167, scope: !22)
!93 = !DILocation(line: 170, column: 9, scope: !22)
!94 = !DILocation(line: 173, column: 5, scope: !22)
!95 = !DILocation(line: 173, scope: !22)
!96 = !DILocation(line: 174, column: 5, scope: !22)
!97 = !DILocation(line: 174, scope: !22)
!98 = !DILocation(line: 177, column: 5, scope: !22)
!99 = !DILocation(line: 177, scope: !22)
!100 = distinct !DISubprogram(name: "target_apply_to_module", linkageName: "target_apply_to_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)

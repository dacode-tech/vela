; ModuleID = 'bootstrap/stage2/src/codegen/target_init.vl'
source_filename = "bootstrap/stage2/src/codegen/target_init.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm64\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"armv\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arm-\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"thumb\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86-64\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm32\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm64\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"atmega328p\00" }>
@.vstr.13 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"generic-rv32\00" }>
@.vstr.14 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"generic-rv64\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"generic\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"generic\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"+m,+a,+c\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"+m,+a,+c\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm32\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm32\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm64\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.31 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela: error: unknown target in triple '\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.33 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: failed to init target for '\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.35 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"vela: error: failed to create machine for '\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.38 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"-none\00" }>
@.vstr.39 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"-elf\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @__libc_exit(i32)

declare void @init_target_aarch64()

declare void @init_target_x86()

declare void @init_target_wasm()

declare void @init_target_avr()

declare void @init_target_riscv()

declare void @init_target_arm()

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

define i64 @TargetArch.ARM32() {
entry:
  ret i64 1
}

define i64 @TargetArch.X86_64() {
entry:
  ret i64 2
}

define i64 @TargetArch.WASM32() {
entry:
  ret i64 3
}

define i64 @TargetArch.WASM64() {
entry:
  ret i64 4
}

define i64 @TargetArch.AVR() {
entry:
  ret i64 5
}

define i64 @TargetArch.RISCV32() {
entry:
  ret i64 6
}

define i64 @TargetArch.RISCV64() {
entry:
  ret i64 7
}

define i64 @TargetArch.Unknown() {
entry:
  ret i64 8
}

define i64 @target_parse_arch(ptr %0) !dbg !2 {
entry:
  %triple = alloca ptr, align 8
  store ptr %0, ptr %triple, align 8
  %triple1 = load ptr, ptr %triple, align 8
  %v.i64 = ptrtoint ptr %triple1 to i64
  %a.ptr = inttoptr i64 %v.i64 to ptr
  %call = call i1 @target_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr))
  %p.nat = zext i1 %call to i64
  %cond = trunc i64 %p.nat to i1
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
  %p.nat6 = zext i1 %call5 to i64, !dbg !5
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !5
  br i1 %cond7, label %then8, label %else9, !dbg !5

then8:                                            ; preds = %merge
  ret i64 0, !dbg !6

else9:                                            ; preds = %merge
  br label %merge10, !dbg !6

merge10:                                          ; preds = %else9
  %triple11 = load ptr, ptr %triple, align 8, !dbg !6
  %v.i6412 = ptrtoint ptr %triple11 to i64, !dbg !6
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !6
  %call14 = call i1 @target_starts_with(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !6
  %p.nat15 = zext i1 %call14 to i64, !dbg !6
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !6
  br i1 %cond16, label %then17, label %else18, !dbg !6

then17:                                           ; preds = %merge10
  ret i64 1, !dbg !7

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !7

merge19:                                          ; preds = %else18
  %triple20 = load ptr, ptr %triple, align 8, !dbg !7
  %v.i6421 = ptrtoint ptr %triple20 to i64, !dbg !7
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !7
  %call23 = call i1 @target_starts_with(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !7
  %p.nat24 = zext i1 %call23 to i64, !dbg !7
  %cond25 = trunc i64 %p.nat24 to i1, !dbg !7
  br i1 %cond25, label %then26, label %else27, !dbg !7

then26:                                           ; preds = %merge19
  ret i64 1, !dbg !8

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !8

merge28:                                          ; preds = %else27
  %triple29 = load ptr, ptr %triple, align 8, !dbg !8
  %v.i6430 = ptrtoint ptr %triple29 to i64, !dbg !8
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !8
  %call32 = call i1 @target_starts_with(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !8
  %p.nat33 = zext i1 %call32 to i64, !dbg !8
  %cond34 = trunc i64 %p.nat33 to i1, !dbg !8
  br i1 %cond34, label %then35, label %else36, !dbg !8

then35:                                           ; preds = %merge28
  ret i64 1, !dbg !9

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !9

merge37:                                          ; preds = %else36
  %triple38 = load ptr, ptr %triple, align 8, !dbg !9
  %v.i6439 = ptrtoint ptr %triple38 to i64, !dbg !9
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !9
  %call41 = call i1 @target_starts_with(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !9
  %p.nat42 = zext i1 %call41 to i64, !dbg !9
  %cond43 = trunc i64 %p.nat42 to i1, !dbg !9
  br i1 %cond43, label %then44, label %else45, !dbg !9

then44:                                           ; preds = %merge37
  ret i64 2, !dbg !10

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !10

merge46:                                          ; preds = %else45
  %triple47 = load ptr, ptr %triple, align 8, !dbg !10
  %v.i6448 = ptrtoint ptr %triple47 to i64, !dbg !10
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !10
  %call50 = call i1 @target_starts_with(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !10
  %p.nat51 = zext i1 %call50 to i64, !dbg !10
  %cond52 = trunc i64 %p.nat51 to i1, !dbg !10
  br i1 %cond52, label %then53, label %else54, !dbg !10

then53:                                           ; preds = %merge46
  ret i64 2, !dbg !11

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !11

merge55:                                          ; preds = %else54
  %triple56 = load ptr, ptr %triple, align 8, !dbg !11
  %v.i6457 = ptrtoint ptr %triple56 to i64, !dbg !11
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !11
  %call59 = call i1 @target_starts_with(ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !11
  %p.nat60 = zext i1 %call59 to i64, !dbg !11
  %cond61 = trunc i64 %p.nat60 to i1, !dbg !11
  br i1 %cond61, label %then62, label %else63, !dbg !11

then62:                                           ; preds = %merge55
  ret i64 3, !dbg !12

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !12

merge64:                                          ; preds = %else63
  %triple65 = load ptr, ptr %triple, align 8, !dbg !12
  %v.i6466 = ptrtoint ptr %triple65 to i64, !dbg !12
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !12
  %call68 = call i1 @target_starts_with(ptr %a.ptr67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %p.nat69 = zext i1 %call68 to i64, !dbg !12
  %cond70 = trunc i64 %p.nat69 to i1, !dbg !12
  br i1 %cond70, label %then71, label %else72, !dbg !12

then71:                                           ; preds = %merge64
  ret i64 4, !dbg !13

else72:                                           ; preds = %merge64
  br label %merge73, !dbg !13

merge73:                                          ; preds = %else72
  %triple74 = load ptr, ptr %triple, align 8, !dbg !13
  %v.i6475 = ptrtoint ptr %triple74 to i64, !dbg !13
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !13
  %call77 = call i1 @target_starts_with(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !13
  %p.nat78 = zext i1 %call77 to i64, !dbg !13
  %cond79 = trunc i64 %p.nat78 to i1, !dbg !13
  br i1 %cond79, label %then80, label %else81, !dbg !13

then80:                                           ; preds = %merge73
  ret i64 5, !dbg !14

else81:                                           ; preds = %merge73
  br label %merge82, !dbg !14

merge82:                                          ; preds = %else81
  %triple83 = load ptr, ptr %triple, align 8, !dbg !14
  %v.i6484 = ptrtoint ptr %triple83 to i64, !dbg !14
  %a.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !14
  %call86 = call i1 @target_starts_with(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !14
  %p.nat87 = zext i1 %call86 to i64, !dbg !14
  %cond88 = trunc i64 %p.nat87 to i1, !dbg !14
  br i1 %cond88, label %then89, label %else90, !dbg !14

then89:                                           ; preds = %merge82
  ret i64 7, !dbg !15

else90:                                           ; preds = %merge82
  br label %merge91, !dbg !15

merge91:                                          ; preds = %else90
  %triple92 = load ptr, ptr %triple, align 8, !dbg !15
  %v.i6493 = ptrtoint ptr %triple92 to i64, !dbg !15
  %a.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !15
  %call95 = call i1 @target_starts_with(ptr %a.ptr94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %p.nat96 = zext i1 %call95 to i64, !dbg !15
  %cond97 = trunc i64 %p.nat96 to i1, !dbg !15
  br i1 %cond97, label %then98, label %else99, !dbg !15

then98:                                           ; preds = %merge91
  ret i64 6, !dbg !16

else99:                                           ; preds = %merge91
  br label %merge100, !dbg !16

merge100:                                         ; preds = %else99
  ret i64 8, !dbg !17
}

define internal i1 @target_starts_with(ptr %0, ptr %1) !dbg !18 {
entry:
  %s = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %s, align 8, !dbg !24
  %prefix = alloca ptr, align 8, !dbg !24
  store ptr %1, ptr %prefix, align 8, !dbg !24
  %s1 = load ptr, ptr %s, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !34
  %call = call i64 @len(i64 %v.i64), !dbg !34
  %slen = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %slen, align 8, !dbg !34
    #dbg_declare(ptr %slen, !20, !DIExpression(), !35)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !36
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !36
  %call4 = call i64 @len(i64 %v.i643), !dbg !36
  %plen = alloca i64, align 8, !dbg !36
  store i64 %call4, ptr %plen, align 8, !dbg !36
    #dbg_declare(ptr %plen, !22, !DIExpression(), !37)
  %gt = icmp sgt i64 %call4, %call, !dbg !36
  %gt.i64 = zext i1 %gt to i64, !dbg !36
  %cond = trunc i64 %gt.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i1 false, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !39
  store i64 0, ptr %i, align 8, !dbg !39
    #dbg_declare(ptr %i, !23, !DIExpression(), !40)
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %merge18, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !41
  %lt = icmp slt i64 %i5, %call4, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond6, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %s7 = load ptr, ptr %s, align 8, !dbg !41
  %v.i648 = ptrtoint ptr %s7 to i64, !dbg !41
  %i9 = load i64, ptr %i, align 8, !dbg !41
  %call10 = call i64 @byte_at(i64 %v.i648, i64 %i9), !dbg !41
  %prefix11 = load ptr, ptr %prefix, align 8, !dbg !41
  %v.i6412 = ptrtoint ptr %prefix11 to i64, !dbg !41
  %i13 = load i64, ptr %i, align 8, !dbg !41
  %call14 = call i64 @byte_at(i64 %v.i6412, i64 %i13), !dbg !41
  %ne = icmp ne i64 %call10, %call14, !dbg !41
  %ne.i64 = zext i1 %ne to i64, !dbg !41
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !41
  br i1 %cond15, label %then16, label %else17, !dbg !41

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !42

then16:                                           ; preds = %while.body
  ret i1 false, !dbg !43

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !43

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !44
  %add = add i64 %i19, 1, !dbg !44
  store i64 %add, ptr %i, align 8, !dbg !44
  br label %while.cond, !dbg !44
}

define i1 @target_init_backend(i64 %0) !dbg !45 {
entry:
  %arch = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %arch, align 8, !dbg !17
  %arch1 = load i64, ptr %arch, align 8, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %arch1, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !46
  ret i1 false, !dbg !47

match.arm:                                        ; preds = %entry
  call void @init_target_aarch64(), !dbg !17
  ret i1 true, !dbg !48

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !48
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !48

match.arm2:                                       ; preds = %match.next
  call void @init_target_arm(), !dbg !48
  ret i1 true, !dbg !49

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !49
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !49

match.arm5:                                       ; preds = %match.next4
  call void @init_target_x86(), !dbg !49
  ret i1 true, !dbg !50

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !50
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !50

match.arm8:                                       ; preds = %match.next7
  call void @init_target_wasm(), !dbg !50
  ret i1 true, !dbg !51

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !51
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !51

match.arm11:                                      ; preds = %match.next10
  call void @init_target_wasm(), !dbg !51
  ret i1 true, !dbg !52

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !52
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !52

match.arm14:                                      ; preds = %match.next13
  call void @init_target_avr(), !dbg !52
  ret i1 true, !dbg !53

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !53
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !53

match.arm17:                                      ; preds = %match.next16
  call void @init_target_riscv(), !dbg !53
  ret i1 true, !dbg !54

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !54
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !54

match.arm20:                                      ; preds = %match.next19
  call void @init_target_riscv(), !dbg !54
  ret i1 true, !dbg !55

match.next22:                                     ; preds = %match.next19
  br label %match.arm23, !dbg !55

match.arm23:                                      ; preds = %match.next22
  ret i1 false, !dbg !46
}

define internal ptr @target_default_cpu(i64 %0) !dbg !56 {
entry:
  %arch = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %arch, align 8, !dbg !47
  %arch1 = load i64, ptr %arch, align 8, !dbg !47
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %arch1, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 5, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !58

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !59

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 6, !dbg !59
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !59

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !60

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 7, !dbg !60
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !60

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !61

match.next7:                                      ; preds = %match.next4
  br label %match.arm8, !dbg !61

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !57
}

define internal ptr @target_default_features(i64 %0) !dbg !62 {
entry:
  %arch = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %arch, align 8, !dbg !58
  %arch1 = load i64, ptr %arch, align 8, !dbg !58
  %match.res = alloca i64, align 8, !dbg !58
  store i64 0, ptr %match.res, align 8, !dbg !58
  %tag = and i64 %arch1, 255, !dbg !58
  %match.cmp = icmp eq i64 %tag, 6, !dbg !58
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !58

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !63
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !64

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !65

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 7, !dbg !65
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !65

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !66

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !66

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !63
}

define i64 @target_pointer_bits(i64 %0) !dbg !67 {
entry:
  %arch = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %arch, align 8, !dbg !64
  %arch1 = load i64, ptr %arch, align 8, !dbg !64
  %match.res = alloca i64, align 8, !dbg !64
  store i64 0, ptr %match.res, align 8, !dbg !64
  %tag = and i64 %arch1, 255, !dbg !64
  %match.cmp = icmp eq i64 %tag, 0, !dbg !64
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !64

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !68
  ret i64 64, !dbg !69

match.arm:                                        ; preds = %entry
  ret i64 64, !dbg !70

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !70
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !70

match.arm2:                                       ; preds = %match.next
  ret i64 64, !dbg !71

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 4, !dbg !71
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !71

match.arm5:                                       ; preds = %match.next4
  ret i64 64, !dbg !72

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 7, !dbg !72
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !72

match.arm8:                                       ; preds = %match.next7
  ret i64 64, !dbg !73

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 3, !dbg !73
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !73

match.arm11:                                      ; preds = %match.next10
  ret i64 32, !dbg !74

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 6, !dbg !74
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !74

match.arm14:                                      ; preds = %match.next13
  ret i64 32, !dbg !75

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 1, !dbg !75
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !75

match.arm17:                                      ; preds = %match.next16
  ret i64 32, !dbg !76

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 5, !dbg !76
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !76

match.arm20:                                      ; preds = %match.next19
  ret i64 16, !dbg !77

match.next22:                                     ; preds = %match.next19
  br label %match.arm23, !dbg !77

match.arm23:                                      ; preds = %match.next22
  ret i64 64, !dbg !68
}

define ptr @target_arch_name(i64 %0) !dbg !78 {
entry:
  %arch = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %arch, align 8, !dbg !69
  %arch1 = load i64, ptr %arch, align 8, !dbg !69
  %match.res = alloca i64, align 8, !dbg !69
  store i64 0, ptr %match.res, align 8, !dbg !69
  %tag = and i64 %arch1, 255, !dbg !69
  %match.cmp = icmp eq i64 %tag, 0, !dbg !69
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !69

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !80

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !81

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !81
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !81

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !82

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !82
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !82

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !83

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !83
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !83

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !84

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !84
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !84

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !85

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !85
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !85

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !86

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !86
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !86

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !87

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !87
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !87

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !88

match.next22:                                     ; preds = %match.next19
  br label %match.arm23, !dbg !88

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !79
}

define i64 @target_setup(ptr %0, i64 %1) !dbg !25 {
entry:
  %triple = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %triple, align 8, !dbg !80
  %opt_level = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %opt_level, align 8, !dbg !80
  %triple1 = load ptr, ptr %triple, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %triple1 to i64, !dbg !89
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !89
  %call = call i64 @target_parse_arch(ptr %a.ptr), !dbg !89
  %arch = alloca i64, align 8, !dbg !89
  store i64 %call, ptr %arch, align 8, !dbg !89
    #dbg_declare(ptr %arch, !27, !DIExpression(), !90)
  %eq = icmp eq i64 %call, 8, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  %triple2 = load ptr, ptr %triple, align 8, !dbg !89
  %v.i643 = ptrtoint ptr %triple2 to i64, !dbg !89
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !89
  %call5 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !89
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !89
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !89
  call void @eprintln(ptr %a.ptr6), !dbg !89
  call void @__libc_exit(i32 1), !dbg !89
  ret i64 0, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %a.ptr7 = inttoptr i64 %call to ptr, !dbg !92
  %call8 = call i1 @target_init_backend(ptr %a.ptr7), !dbg !92
  %p.nat = zext i1 %call8 to i64, !dbg !92
  %ok = alloca i64, align 8, !dbg !92
  store i64 %p.nat, ptr %ok, align 8, !dbg !92
    #dbg_declare(ptr %ok, !28, !DIExpression(), !93)
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !92
  %not = zext i1 %not.cmp to i64, !dbg !92
  %cond9 = trunc i64 %not to i1, !dbg !92
  br i1 %cond9, label %then10, label %else11, !dbg !92

then10:                                           ; preds = %merge
  %triple13 = load ptr, ptr %triple, align 8, !dbg !92
  %v.i6414 = ptrtoint ptr %triple13 to i64, !dbg !92
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !92
  %call16 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !92
  %a.ptr18 = inttoptr i64 %r.nat17 to ptr, !dbg !92
  call void @eprintln(ptr %a.ptr18), !dbg !92
  call void @__libc_exit(i32 1), !dbg !92
  ret i64 0, !dbg !94

else11:                                           ; preds = %merge
  br label %merge12, !dbg !94

merge12:                                          ; preds = %else11
  %triple19 = load ptr, ptr %triple, align 8, !dbg !95
  %v.i6420 = ptrtoint ptr %triple19 to i64, !dbg !95
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !95
  %call22 = call i64 @__vela_raw_cstr(ptr %a.ptr21), !dbg !95
  %triple_cstr = alloca i64, align 8, !dbg !95
  store i64 %call22, ptr %triple_cstr, align 8, !dbg !95
    #dbg_declare(ptr %triple_cstr, !29, !DIExpression(), !96)
  %call23 = call i64 @vela_resolve_target_from_triple(i64 %call22), !dbg !97
  %target_ref = alloca i64, align 8, !dbg !97
  store i64 %call23, ptr %target_ref, align 8, !dbg !97
    #dbg_declare(ptr %target_ref, !30, !DIExpression(), !98)
  %eq24 = icmp eq i64 %call23, 0, !dbg !97
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !97
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !97
  br i1 %cond26, label %then27, label %else28, !dbg !97

then27:                                           ; preds = %merge12
  call void @__libc_exit(i32 1), !dbg !97
  ret i64 0, !dbg !99

else28:                                           ; preds = %merge12
  br label %merge29, !dbg !99

merge29:                                          ; preds = %else28
  %a.ptr30 = inttoptr i64 %call to ptr, !dbg !100
  %call31 = call ptr @target_default_cpu(ptr %a.ptr30), !dbg !100
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !100
  %cpu = alloca i64, align 8, !dbg !100
  store i64 %r.nat32, ptr %cpu, align 8, !dbg !100
    #dbg_declare(ptr %cpu, !31, !DIExpression(), !101)
  %a.ptr33 = inttoptr i64 %call to ptr, !dbg !102
  %call34 = call ptr @target_default_features(ptr %a.ptr33), !dbg !102
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !102
  %features = alloca i64, align 8, !dbg !102
  store i64 %r.nat35, ptr %features, align 8, !dbg !102
    #dbg_declare(ptr %features, !32, !DIExpression(), !103)
  %triple36 = load ptr, ptr %triple, align 8, !dbg !104
  %v.i6437 = ptrtoint ptr %triple36 to i64, !dbg !104
  %opt_level38 = load i64, ptr %opt_level, align 8, !dbg !104
  %a.ptr39 = inttoptr i64 %v.i6437 to ptr, !dbg !104
  %a.ptr40 = inttoptr i64 %r.nat32 to ptr, !dbg !104
  %a.ptr41 = inttoptr i64 %r.nat35 to ptr, !dbg !104
  %call42 = call i64 @create_target_machine(i64 %call23, ptr %a.ptr39, ptr %a.ptr40, ptr %a.ptr41, i64 %opt_level38, i64 1, i64 0), !dbg !104
  %tm = alloca i64, align 8, !dbg !104
  store i64 %call42, ptr %tm, align 8, !dbg !104
    #dbg_declare(ptr %tm, !33, !DIExpression(), !105)
  %eq43 = icmp eq i64 %call42, 0, !dbg !104
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !104
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !104
  br i1 %cond45, label %then46, label %else47, !dbg !104

then46:                                           ; preds = %merge29
  %triple49 = load ptr, ptr %triple, align 8, !dbg !104
  %v.i6450 = ptrtoint ptr %triple49 to i64, !dbg !104
  %a.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !104
  %call52 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), ptr %a.ptr51, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !104
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !104
  %a.ptr54 = inttoptr i64 %r.nat53 to ptr, !dbg !104
  call void @eprintln(ptr %a.ptr54), !dbg !104
  call void @__libc_exit(i32 1), !dbg !104
  br label %merge48, !dbg !104

else47:                                           ; preds = %merge29
  br label %merge48, !dbg !104

merge48:                                          ; preds = %else47, %then46
  %ifval = phi i64 [ 0, %then46 ], [ 0, %else47 ], !dbg !104
  ret i64 %call42, !dbg !24
}

define void @target_apply_to_module(i64 %0, ptr %1, i64 %2) !dbg !106 {
entry:
  %module = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %module, align 8, !dbg !24
  %triple = alloca ptr, align 8, !dbg !24
  store ptr %1, ptr %triple, align 8, !dbg !24
  %tm = alloca i64, align 8, !dbg !24
  store i64 %2, ptr %tm, align 8, !dbg !24
  %module1 = load i64, ptr %module, align 8, !dbg !24
  %triple2 = load ptr, ptr %triple, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %triple2 to i64, !dbg !24
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  call void @LLVMSetTarget(i64 %module1, ptr %a.ptr), !dbg !24
  %tm3 = load i64, ptr %tm, align 8, !dbg !24
  %ne = icmp ne i64 %tm3, 0, !dbg !24
  %ne.i64 = zext i1 %ne to i64, !dbg !24
  %cond = trunc i64 %ne.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  %tm4 = load i64, ptr %tm, align 8, !dbg !24
  %module5 = load i64, ptr %module, align 8, !dbg !24
  call void @apply_data_layout(i64 %tm4, i64 %module5), !dbg !24
  br label %merge, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !24
  ret void, !dbg !24
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i1 @target_contains(ptr %0, ptr %1) !dbg !107 {
entry:
  %s = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %s, align 8, !dbg !42
  %sub = alloca ptr, align 8, !dbg !42
  store ptr %1, ptr %sub, align 8, !dbg !42
  %s1 = load ptr, ptr %s, align 8, !dbg !115
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !115
  %call = call i64 @len(i64 %v.i64), !dbg !115
  %slen = alloca i64, align 8, !dbg !115
  store i64 %call, ptr %slen, align 8, !dbg !115
    #dbg_declare(ptr %slen, !109, !DIExpression(), !116)
  %sub2 = load ptr, ptr %sub, align 8, !dbg !117
  %v.i643 = ptrtoint ptr %sub2 to i64, !dbg !117
  %call4 = call i64 @len(i64 %v.i643), !dbg !117
  %sublen = alloca i64, align 8, !dbg !117
  store i64 %call4, ptr %sublen, align 8, !dbg !117
    #dbg_declare(ptr %sublen, !110, !DIExpression(), !118)
  %gt = icmp sgt i64 %call4, %call, !dbg !117
  %gt.i64 = zext i1 %gt to i64, !dbg !117
  %cond = trunc i64 %gt.i64 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  ret i1 false, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !120
  store i64 0, ptr %i, align 8, !dbg !120
    #dbg_declare(ptr %i, !111, !DIExpression(), !121)
  %sub5 = sub i64 %call, %call4, !dbg !122
  %add = add i64 %sub5, 1, !dbg !122
  %limit = alloca i64, align 8, !dbg !122
  store i64 %add, ptr %limit, align 8, !dbg !122
    #dbg_declare(ptr %limit, !112, !DIExpression(), !123)
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %merge35, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !124
  %lt = icmp slt i64 %i6, %add, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond7, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %found = alloca i64, align 8, !dbg !125
  store i64 1, ptr %found, align 8, !dbg !125
    #dbg_declare(ptr %found, !113, !DIExpression(), !126)
  %j = alloca i64, align 8, !dbg !127
  store i64 0, ptr %j, align 8, !dbg !127
    #dbg_declare(ptr %j, !114, !DIExpression(), !128)
  br label %while.cond8, !dbg !129

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !130

while.cond8:                                      ; preds = %merge28, %while.body
  %j11 = load i64, ptr %j, align 8, !dbg !129
  %lt12 = icmp slt i64 %j11, %call4, !dbg !129
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !129
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !129
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !129

while.body9:                                      ; preds = %while.cond8
  %s15 = load ptr, ptr %s, align 8, !dbg !129
  %v.i6416 = ptrtoint ptr %s15 to i64, !dbg !129
  %i17 = load i64, ptr %i, align 8, !dbg !129
  %j18 = load i64, ptr %j, align 8, !dbg !129
  %add19 = add i64 %i17, %j18, !dbg !129
  %call20 = call i64 @byte_at(i64 %v.i6416, i64 %add19), !dbg !129
  %sub21 = load ptr, ptr %sub, align 8, !dbg !129
  %v.i6422 = ptrtoint ptr %sub21 to i64, !dbg !129
  %j23 = load i64, ptr %j, align 8, !dbg !129
  %call24 = call i64 @byte_at(i64 %v.i6422, i64 %j23), !dbg !129
  %ne = icmp ne i64 %call20, %call24, !dbg !129
  %ne.i64 = zext i1 %ne to i64, !dbg !129
  %cond25 = trunc i64 %ne.i64 to i1, !dbg !129
  br i1 %cond25, label %then26, label %else27, !dbg !129

while.end10:                                      ; preds = %while.cond8
  %found31 = load i64, ptr %found, align 8, !dbg !131
  %cond32 = trunc i64 %found31 to i1, !dbg !131
  br i1 %cond32, label %then33, label %else34, !dbg !131

then26:                                           ; preds = %while.body9
  store i64 0, ptr %found, align 8, !dbg !132
  store i64 %call4, ptr %j, align 8, !dbg !133
  br label %merge28, !dbg !133

else27:                                           ; preds = %while.body9
  %j29 = load i64, ptr %j, align 8, !dbg !131
  %add30 = add i64 %j29, 1, !dbg !131
  store i64 %add30, ptr %j, align 8, !dbg !131
  br label %merge28, !dbg !131

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %call4, %then26 ], [ %add30, %else27 ], !dbg !131
  br label %while.cond8, !dbg !131

then33:                                           ; preds = %while.end10
  ret i1 true, !dbg !134

else34:                                           ; preds = %while.end10
  br label %merge35, !dbg !134

merge35:                                          ; preds = %else34
  %i36 = load i64, ptr %i, align 8, !dbg !135
  %add37 = add i64 %i36, 1, !dbg !135
  store i64 %add37, ptr %i, align 8, !dbg !135
  br label %while.cond, !dbg !135
}

define internal i1 @target_ends_with(ptr %0, ptr %1) !dbg !136 {
entry:
  %s = alloca ptr, align 8, !dbg !130
  store ptr %0, ptr %s, align 8, !dbg !130
  %suffix = alloca ptr, align 8, !dbg !130
  store ptr %1, ptr %suffix, align 8, !dbg !130
  %s1 = load ptr, ptr %s, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !142
  %call = call i64 @len(i64 %v.i64), !dbg !142
  %slen = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %slen, align 8, !dbg !142
    #dbg_declare(ptr %slen, !138, !DIExpression(), !143)
  %suffix2 = load ptr, ptr %suffix, align 8, !dbg !144
  %v.i643 = ptrtoint ptr %suffix2 to i64, !dbg !144
  %call4 = call i64 @len(i64 %v.i643), !dbg !144
  %suflen = alloca i64, align 8, !dbg !144
  store i64 %call4, ptr %suflen, align 8, !dbg !144
    #dbg_declare(ptr %suflen, !139, !DIExpression(), !145)
  %gt = icmp sgt i64 %call4, %call, !dbg !144
  %gt.i64 = zext i1 %gt to i64, !dbg !144
  %cond = trunc i64 %gt.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  ret i1 false, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !147
  store i64 0, ptr %i, align 8, !dbg !147
    #dbg_declare(ptr %i, !140, !DIExpression(), !148)
  %sub = sub i64 %call, %call4, !dbg !149
  %start = alloca i64, align 8, !dbg !149
  store i64 %sub, ptr %start, align 8, !dbg !149
    #dbg_declare(ptr %start, !141, !DIExpression(), !150)
  br label %while.cond, !dbg !151

while.cond:                                       ; preds = %merge18, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !151
  %lt = icmp slt i64 %i5, %call4, !dbg !151
  %lt.i64 = zext i1 %lt to i64, !dbg !151
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !151
  br i1 %cond6, label %while.body, label %while.end, !dbg !151

while.body:                                       ; preds = %while.cond
  %s7 = load ptr, ptr %s, align 8, !dbg !151
  %v.i648 = ptrtoint ptr %s7 to i64, !dbg !151
  %i9 = load i64, ptr %i, align 8, !dbg !151
  %add = add i64 %sub, %i9, !dbg !151
  %call10 = call i64 @byte_at(i64 %v.i648, i64 %add), !dbg !151
  %suffix11 = load ptr, ptr %suffix, align 8, !dbg !151
  %v.i6412 = ptrtoint ptr %suffix11 to i64, !dbg !151
  %i13 = load i64, ptr %i, align 8, !dbg !151
  %call14 = call i64 @byte_at(i64 %v.i6412, i64 %i13), !dbg !151
  %ne = icmp ne i64 %call10, %call14, !dbg !151
  %ne.i64 = zext i1 %ne to i64, !dbg !151
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !151
  br i1 %cond15, label %then16, label %else17, !dbg !151

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !152

then16:                                           ; preds = %while.body
  ret i1 false, !dbg !153

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !153

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !154
  %add20 = add i64 %i19, 1, !dbg !154
  store i64 %add20, ptr %i, align 8, !dbg !154
  br label %while.cond, !dbg !154
}

define i64 @target_ptr_bits_from_triple(ptr %0) !dbg !155 {
entry:
  %triple = alloca ptr, align 8, !dbg !152
  store ptr %0, ptr %triple, align 8, !dbg !152
  %triple1 = load ptr, ptr %triple, align 8, !dbg !158
  %v.i64 = ptrtoint ptr %triple1 to i64, !dbg !158
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !158
  %call = call i64 @target_parse_arch(ptr %a.ptr), !dbg !158
  %arch = alloca i64, align 8, !dbg !158
  store i64 %call, ptr %arch, align 8, !dbg !158
    #dbg_declare(ptr %arch, !157, !DIExpression(), !159)
  %a.ptr2 = inttoptr i64 %call to ptr, !dbg !160
  %call3 = call i64 @target_pointer_bits(ptr %a.ptr2), !dbg !160
  ret i64 %call3, !dbg !160
}

define i1 @target_is_bare_metal(ptr %0) !dbg !161 {
entry:
  %triple = alloca ptr, align 8, !dbg !160
  store ptr %0, ptr %triple, align 8, !dbg !160
  %triple1 = load ptr, ptr %triple, align 8, !dbg !160
  %v.i64 = ptrtoint ptr %triple1 to i64, !dbg !160
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !160
  %call = call i1 @target_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !160
  %p.nat = zext i1 %call to i64, !dbg !160
  %cond = trunc i64 %p.nat to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i1 true, !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %triple2 = load ptr, ptr %triple, align 8, !dbg !162
  %v.i643 = ptrtoint ptr %triple2 to i64, !dbg !162
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !162
  %call5 = call i1 @target_contains(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !162
  %p.nat6 = zext i1 %call5 to i64, !dbg !162
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !162
  br i1 %cond7, label %then8, label %else9, !dbg !162

then8:                                            ; preds = %merge
  ret i1 true, !dbg !163

else9:                                            ; preds = %merge
  br label %merge10, !dbg !163

merge10:                                          ; preds = %else9
  %triple11 = load ptr, ptr %triple, align 8, !dbg !163
  %v.i6412 = ptrtoint ptr %triple11 to i64, !dbg !163
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !163
  %call14 = call i1 @target_ends_with(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !163
  %p.nat15 = zext i1 %call14 to i64, !dbg !163
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !163
  br i1 %cond16, label %then17, label %else18, !dbg !163

then17:                                           ; preds = %merge10
  ret i1 true, !dbg !164

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !164

merge19:                                          ; preds = %else18
  ret i1 false, !dbg !165
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target_init.vl", directory: ".")
!2 = distinct !DISubprogram(name: "target_parse_arch", linkageName: "target_parse_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 51, column: 48, scope: !2)
!6 = !DILocation(line: 52, column: 46, scope: !2)
!7 = !DILocation(line: 53, column: 45, scope: !2)
!8 = !DILocation(line: 54, column: 45, scope: !2)
!9 = !DILocation(line: 55, column: 46, scope: !2)
!10 = !DILocation(line: 56, column: 47, scope: !2)
!11 = !DILocation(line: 57, column: 47, scope: !2)
!12 = !DILocation(line: 58, column: 47, scope: !2)
!13 = !DILocation(line: 59, column: 47, scope: !2)
!14 = !DILocation(line: 60, column: 44, scope: !2)
!15 = !DILocation(line: 61, column: 48, scope: !2)
!16 = !DILocation(line: 62, column: 48, scope: !2)
!17 = !DILocation(line: 63, column: 5, scope: !2)
!18 = distinct !DISubprogram(name: "target_starts_with", linkageName: "target_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !22, !23}
!20 = !DILocalVariable(name: "slen", scope: !18, file: !1, line: 207, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocalVariable(name: "plen", scope: !18, file: !1, line: 208, type: !21)
!23 = !DILocalVariable(name: "i", scope: !18, file: !1, line: 210, type: !21)
!24 = !DILocation(line: 193, column: 5, scope: !25)
!25 = distinct !DISubprogram(name: "target_setup", linkageName: "target_setup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28, !29, !30, !31, !32, !33}
!27 = !DILocalVariable(name: "arch", scope: !25, file: !1, line: 162, type: !21)
!28 = !DILocalVariable(name: "ok", scope: !25, file: !1, line: 169, type: !21)
!29 = !DILocalVariable(name: "triple_cstr", scope: !25, file: !1, line: 177, type: !21)
!30 = !DILocalVariable(name: "target_ref", scope: !25, file: !1, line: 178, type: !21)
!31 = !DILocalVariable(name: "cpu", scope: !25, file: !1, line: 184, type: !21)
!32 = !DILocalVariable(name: "features", scope: !25, file: !1, line: 185, type: !21)
!33 = !DILocalVariable(name: "tm", scope: !25, file: !1, line: 188, type: !21)
!34 = !DILocation(line: 207, column: 5, scope: !18)
!35 = !DILocation(line: 207, scope: !18)
!36 = !DILocation(line: 208, column: 5, scope: !18)
!37 = !DILocation(line: 208, scope: !18)
!38 = !DILocation(line: 209, column: 22, scope: !18)
!39 = !DILocation(line: 210, column: 5, scope: !18)
!40 = !DILocation(line: 210, scope: !18)
!41 = !DILocation(line: 211, column: 5, scope: !18)
!42 = !DILocation(line: 215, column: 5, scope: !18)
!43 = !DILocation(line: 212, column: 48, scope: !18)
!44 = !DILocation(line: 213, column: 11, scope: !18)
!45 = distinct !DISubprogram(name: "target_init_backend", linkageName: "target_init_backend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 101, column: 16, scope: !45)
!47 = !DILocation(line: 103, column: 5, scope: !45)
!48 = !DILocation(line: 71, column: 13, scope: !45)
!49 = !DILocation(line: 75, column: 13, scope: !45)
!50 = !DILocation(line: 79, column: 13, scope: !45)
!51 = !DILocation(line: 83, column: 13, scope: !45)
!52 = !DILocation(line: 87, column: 13, scope: !45)
!53 = !DILocation(line: 91, column: 13, scope: !45)
!54 = !DILocation(line: 95, column: 13, scope: !45)
!55 = !DILocation(line: 99, column: 13, scope: !45)
!56 = distinct !DISubprogram(name: "target_default_cpu", linkageName: "target_default_cpu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 112, column: 16, scope: !56)
!58 = !DILocation(line: 114, column: 5, scope: !56)
!59 = !DILocation(line: 109, column: 29, scope: !56)
!60 = !DILocation(line: 110, column: 33, scope: !56)
!61 = !DILocation(line: 111, column: 33, scope: !56)
!62 = distinct !DISubprogram(name: "target_default_features", linkageName: "target_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 122, column: 16, scope: !62)
!64 = !DILocation(line: 124, column: 5, scope: !62)
!65 = !DILocation(line: 120, column: 33, scope: !62)
!66 = !DILocation(line: 121, column: 33, scope: !62)
!67 = distinct !DISubprogram(name: "target_pointer_bits", linkageName: "target_pointer_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 138, column: 16, scope: !67)
!69 = !DILocation(line: 140, column: 5, scope: !67)
!70 = !DILocation(line: 130, column: 33, scope: !67)
!71 = !DILocation(line: 131, column: 32, scope: !67)
!72 = !DILocation(line: 132, column: 32, scope: !67)
!73 = !DILocation(line: 133, column: 33, scope: !67)
!74 = !DILocation(line: 134, column: 32, scope: !67)
!75 = !DILocation(line: 135, column: 33, scope: !67)
!76 = !DILocation(line: 136, column: 31, scope: !67)
!77 = !DILocation(line: 137, column: 29, scope: !67)
!78 = distinct !DISubprogram(name: "target_arch_name", linkageName: "target_arch_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 154, column: 16, scope: !78)
!80 = !DILocation(line: 156, column: 5, scope: !78)
!81 = !DILocation(line: 146, column: 33, scope: !78)
!82 = !DILocation(line: 147, column: 31, scope: !78)
!83 = !DILocation(line: 148, column: 32, scope: !78)
!84 = !DILocation(line: 149, column: 32, scope: !78)
!85 = !DILocation(line: 150, column: 32, scope: !78)
!86 = !DILocation(line: 151, column: 29, scope: !78)
!87 = !DILocation(line: 152, column: 33, scope: !78)
!88 = !DILocation(line: 153, column: 33, scope: !78)
!89 = !DILocation(line: 162, column: 5, scope: !25)
!90 = !DILocation(line: 162, scope: !25)
!91 = !DILocation(line: 166, column: 9, scope: !25)
!92 = !DILocation(line: 169, column: 5, scope: !25)
!93 = !DILocation(line: 169, scope: !25)
!94 = !DILocation(line: 173, column: 9, scope: !25)
!95 = !DILocation(line: 177, column: 5, scope: !25)
!96 = !DILocation(line: 177, scope: !25)
!97 = !DILocation(line: 178, column: 5, scope: !25)
!98 = !DILocation(line: 178, scope: !25)
!99 = !DILocation(line: 181, column: 9, scope: !25)
!100 = !DILocation(line: 184, column: 5, scope: !25)
!101 = !DILocation(line: 184, scope: !25)
!102 = !DILocation(line: 185, column: 5, scope: !25)
!103 = !DILocation(line: 185, scope: !25)
!104 = !DILocation(line: 188, column: 5, scope: !25)
!105 = !DILocation(line: 188, scope: !25)
!106 = distinct !DISubprogram(name: "target_apply_to_module", linkageName: "target_apply_to_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = distinct !DISubprogram(name: "target_contains", linkageName: "target_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110, !111, !112, !113, !114}
!109 = !DILocalVariable(name: "slen", scope: !107, file: !1, line: 220, type: !21)
!110 = !DILocalVariable(name: "sublen", scope: !107, file: !1, line: 221, type: !21)
!111 = !DILocalVariable(name: "i", scope: !107, file: !1, line: 223, type: !21)
!112 = !DILocalVariable(name: "limit", scope: !107, file: !1, line: 224, type: !21)
!113 = !DILocalVariable(name: "found", scope: !107, file: !1, line: 226, type: !21)
!114 = !DILocalVariable(name: "j", scope: !107, file: !1, line: 227, type: !21)
!115 = !DILocation(line: 220, column: 5, scope: !107)
!116 = !DILocation(line: 220, scope: !107)
!117 = !DILocation(line: 221, column: 5, scope: !107)
!118 = !DILocation(line: 221, scope: !107)
!119 = !DILocation(line: 222, column: 24, scope: !107)
!120 = !DILocation(line: 223, column: 5, scope: !107)
!121 = !DILocation(line: 223, scope: !107)
!122 = !DILocation(line: 224, column: 5, scope: !107)
!123 = !DILocation(line: 224, scope: !107)
!124 = !DILocation(line: 225, column: 5, scope: !107)
!125 = !DILocation(line: 226, column: 9, scope: !107)
!126 = !DILocation(line: 226, scope: !107)
!127 = !DILocation(line: 227, column: 9, scope: !107)
!128 = !DILocation(line: 227, scope: !107)
!129 = !DILocation(line: 228, column: 9, scope: !107)
!130 = !DILocation(line: 239, column: 5, scope: !107)
!131 = !DILocation(line: 233, column: 19, scope: !107)
!132 = !DILocation(line: 230, column: 23, scope: !107)
!133 = !DILocation(line: 231, column: 19, scope: !107)
!134 = !DILocation(line: 236, column: 20, scope: !107)
!135 = !DILocation(line: 237, column: 11, scope: !107)
!136 = distinct !DISubprogram(name: "target_ends_with", linkageName: "target_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !137)
!137 = !{!138, !139, !140, !141}
!138 = !DILocalVariable(name: "slen", scope: !136, file: !1, line: 244, type: !21)
!139 = !DILocalVariable(name: "suflen", scope: !136, file: !1, line: 245, type: !21)
!140 = !DILocalVariable(name: "i", scope: !136, file: !1, line: 247, type: !21)
!141 = !DILocalVariable(name: "start", scope: !136, file: !1, line: 248, type: !21)
!142 = !DILocation(line: 244, column: 5, scope: !136)
!143 = !DILocation(line: 244, scope: !136)
!144 = !DILocation(line: 245, column: 5, scope: !136)
!145 = !DILocation(line: 245, scope: !136)
!146 = !DILocation(line: 246, column: 24, scope: !136)
!147 = !DILocation(line: 247, column: 5, scope: !136)
!148 = !DILocation(line: 247, scope: !136)
!149 = !DILocation(line: 248, column: 5, scope: !136)
!150 = !DILocation(line: 248, scope: !136)
!151 = !DILocation(line: 249, column: 5, scope: !136)
!152 = !DILocation(line: 253, column: 5, scope: !136)
!153 = !DILocation(line: 250, column: 56, scope: !136)
!154 = !DILocation(line: 251, column: 11, scope: !136)
!155 = distinct !DISubprogram(name: "target_ptr_bits_from_triple", linkageName: "target_ptr_bits_from_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157}
!157 = !DILocalVariable(name: "arch", scope: !155, file: !1, line: 258, type: !21)
!158 = !DILocation(line: 258, column: 5, scope: !155)
!159 = !DILocation(line: 258, scope: !155)
!160 = !DILocation(line: 259, column: 5, scope: !155)
!161 = distinct !DISubprogram(name: "target_is_bare_metal", linkageName: "target_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 265, column: 44, scope: !161)
!163 = !DILocation(line: 266, column: 43, scope: !161)
!164 = !DILocation(line: 267, column: 43, scope: !161)
!165 = !DILocation(line: 268, column: 5, scope: !161)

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

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @__libc_exit(i64)

declare i64 @init_target_aarch64()

declare i64 @init_target_x86()

declare i64 @init_target_wasm()

declare i64 @init_target_avr()

declare i64 @init_target_riscv()

declare i64 @init_target_arm()

declare i64 @create_target_machine(i64, i64, i64, i64, i64, i64, i64)

declare i64 @apply_data_layout(i64, i64)

declare i64 @vela_resolve_target_from_triple(i64)

declare i64 @__vela_raw_cstr(i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @LLVMSetTarget(i64, i64)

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

define i64 @target_parse_arch(i64 %0) !dbg !2 {
entry:
  %triple = alloca i64, align 8
  store i64 %0, ptr %triple, align 8
  %triple1 = load i64, ptr %triple, align 8, !tbaa !5
  %call = call i64 @target_starts_with(i64 %triple1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %call to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %triple2 = load i64, ptr %triple, align 8, !dbg !9, !tbaa !5
  %call3 = call i64 @target_starts_with(i64 %triple2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !9
  %cond4 = trunc i64 %call3 to i1, !dbg !9
  br i1 %cond4, label %then5, label %else6, !dbg !9

then5:                                            ; preds = %merge
  ret i64 0, !dbg !10

else6:                                            ; preds = %merge
  br label %merge7, !dbg !10

merge7:                                           ; preds = %else6
  %triple8 = load i64, ptr %triple, align 8, !dbg !10, !tbaa !5
  %call9 = call i64 @target_starts_with(i64 %triple8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !10
  %cond10 = trunc i64 %call9 to i1, !dbg !10
  br i1 %cond10, label %then11, label %else12, !dbg !10

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !11

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !11

merge13:                                          ; preds = %else12
  %triple14 = load i64, ptr %triple, align 8, !dbg !11, !tbaa !5
  %call15 = call i64 @target_starts_with(i64 %triple14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !11
  %cond16 = trunc i64 %call15 to i1, !dbg !11
  br i1 %cond16, label %then17, label %else18, !dbg !11

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !12

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !12

merge19:                                          ; preds = %else18
  %triple20 = load i64, ptr %triple, align 8, !dbg !12, !tbaa !5
  %call21 = call i64 @target_starts_with(i64 %triple20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !12
  %cond22 = trunc i64 %call21 to i1, !dbg !12
  br i1 %cond22, label %then23, label %else24, !dbg !12

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !13

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !13

merge25:                                          ; preds = %else24
  %triple26 = load i64, ptr %triple, align 8, !dbg !13, !tbaa !5
  %call27 = call i64 @target_starts_with(i64 %triple26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !13
  %cond28 = trunc i64 %call27 to i1, !dbg !13
  br i1 %cond28, label %then29, label %else30, !dbg !13

then29:                                           ; preds = %merge25
  ret i64 2, !dbg !14

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !14

merge31:                                          ; preds = %else30
  %triple32 = load i64, ptr %triple, align 8, !dbg !14, !tbaa !5
  %call33 = call i64 @target_starts_with(i64 %triple32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !14
  %cond34 = trunc i64 %call33 to i1, !dbg !14
  br i1 %cond34, label %then35, label %else36, !dbg !14

then35:                                           ; preds = %merge31
  ret i64 2, !dbg !15

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !15

merge37:                                          ; preds = %else36
  %triple38 = load i64, ptr %triple, align 8, !dbg !15, !tbaa !5
  %call39 = call i64 @target_starts_with(i64 %triple38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !15
  %cond40 = trunc i64 %call39 to i1, !dbg !15
  br i1 %cond40, label %then41, label %else42, !dbg !15

then41:                                           ; preds = %merge37
  ret i64 3, !dbg !16

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !16

merge43:                                          ; preds = %else42
  %triple44 = load i64, ptr %triple, align 8, !dbg !16, !tbaa !5
  %call45 = call i64 @target_starts_with(i64 %triple44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !16
  %cond46 = trunc i64 %call45 to i1, !dbg !16
  br i1 %cond46, label %then47, label %else48, !dbg !16

then47:                                           ; preds = %merge43
  ret i64 4, !dbg !17

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !17

merge49:                                          ; preds = %else48
  %triple50 = load i64, ptr %triple, align 8, !dbg !17, !tbaa !5
  %call51 = call i64 @target_starts_with(i64 %triple50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !17
  %cond52 = trunc i64 %call51 to i1, !dbg !17
  br i1 %cond52, label %then53, label %else54, !dbg !17

then53:                                           ; preds = %merge49
  ret i64 5, !dbg !18

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !18

merge55:                                          ; preds = %else54
  %triple56 = load i64, ptr %triple, align 8, !dbg !18, !tbaa !5
  %call57 = call i64 @target_starts_with(i64 %triple56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !18
  %cond58 = trunc i64 %call57 to i1, !dbg !18
  br i1 %cond58, label %then59, label %else60, !dbg !18

then59:                                           ; preds = %merge55
  ret i64 7, !dbg !19

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !19

merge61:                                          ; preds = %else60
  %triple62 = load i64, ptr %triple, align 8, !dbg !19, !tbaa !5
  %call63 = call i64 @target_starts_with(i64 %triple62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !19
  %cond64 = trunc i64 %call63 to i1, !dbg !19
  br i1 %cond64, label %then65, label %else66, !dbg !19

then65:                                           ; preds = %merge61
  ret i64 6, !dbg !20

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !20

merge67:                                          ; preds = %else66
  ret i64 8, !dbg !21
}

define internal i64 @target_starts_with(i64 %0, i64 %1) !dbg !22 {
entry:
  %s = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %s, align 8, !dbg !28
  %prefix = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %prefix, align 8, !dbg !28
  %s1 = load i64, ptr %s, align 8, !dbg !38, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !38
  %slen = alloca i64, align 8, !dbg !38
  store i64 %call, ptr %slen, align 8, !dbg !38
    #dbg_declare(ptr %slen, !24, !DIExpression(), !39)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !40, !tbaa !5
  %call3 = call i64 @len(i64 %prefix2), !dbg !40
  %plen = alloca i64, align 8, !dbg !40
  store i64 %call3, ptr %plen, align 8, !dbg !40
    #dbg_declare(ptr %plen, !26, !DIExpression(), !41)
  %gt = icmp sgt i64 %call3, %call, !dbg !40
  %gt.i64 = zext i1 %gt to i64, !dbg !40
  %cond = trunc i64 %gt.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret i64 0, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43, !tbaa !5
    #dbg_declare(ptr %i, !27, !DIExpression(), !44)
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !45, !tbaa !5
  %lt = icmp slt i64 %i4, %call3, !dbg !45
  %lt.i64 = zext i1 %lt to i64, !dbg !45
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !45
  br i1 %cond5, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !45, !tbaa !5
  %i7 = load i64, ptr %i, align 8, !dbg !45, !tbaa !5
  %call8 = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !45
  %prefix9 = load i64, ptr %prefix, align 8, !dbg !45, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !45, !tbaa !5
  %call11 = call i64 @byte_at(i64 %prefix9, i64 %i10), !dbg !45
  %ne = icmp ne i64 %call8, %call11, !dbg !45
  %ne.i64 = zext i1 %ne to i64, !dbg !45
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !45
  br i1 %cond12, label %then13, label %else14, !dbg !45

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !46

then13:                                           ; preds = %while.body
  ret i64 0, !dbg !47

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !47

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 8, !dbg !48, !tbaa !5
  %add = add i64 %i16, 1, !dbg !48
  store i64 %add, ptr %i, align 8, !dbg !48, !tbaa !5
  br label %while.cond, !dbg !48
}

define i64 @target_init_backend(i64 %0) !dbg !49 {
entry:
  %arch = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %arch, align 8, !dbg !21
  %arch1 = load i64, ptr %arch, align 8, !dbg !21, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %arch1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !50
  ret i64 0, !dbg !51

match.arm:                                        ; preds = %entry
  %call = call i64 @init_target_aarch64(), !dbg !21
  ret i64 1, !dbg !52

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !52
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !52

match.arm2:                                       ; preds = %match.next
  %call5 = call i64 @init_target_arm(), !dbg !52
  ret i64 1, !dbg !53

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 2, !dbg !53
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !53

match.arm6:                                       ; preds = %match.next4
  %call9 = call i64 @init_target_x86(), !dbg !53
  ret i64 1, !dbg !54

match.next8:                                      ; preds = %match.next4
  %match.cmp11 = icmp eq i64 %tag, 3, !dbg !54
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !54

match.arm10:                                      ; preds = %match.next8
  %call13 = call i64 @init_target_wasm(), !dbg !54
  ret i64 1, !dbg !55

match.next12:                                     ; preds = %match.next8
  %match.cmp15 = icmp eq i64 %tag, 4, !dbg !55
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !55

match.arm14:                                      ; preds = %match.next12
  %call17 = call i64 @init_target_wasm(), !dbg !55
  ret i64 1, !dbg !56

match.next16:                                     ; preds = %match.next12
  %match.cmp19 = icmp eq i64 %tag, 5, !dbg !56
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !56

match.arm18:                                      ; preds = %match.next16
  %call21 = call i64 @init_target_avr(), !dbg !56
  ret i64 1, !dbg !57

match.next20:                                     ; preds = %match.next16
  %match.cmp23 = icmp eq i64 %tag, 6, !dbg !57
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !57

match.arm22:                                      ; preds = %match.next20
  %call25 = call i64 @init_target_riscv(), !dbg !57
  ret i64 1, !dbg !58

match.next24:                                     ; preds = %match.next20
  %match.cmp27 = icmp eq i64 %tag, 7, !dbg !58
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !58

match.arm26:                                      ; preds = %match.next24
  %call29 = call i64 @init_target_riscv(), !dbg !58
  ret i64 1, !dbg !59

match.next28:                                     ; preds = %match.next24
  br label %match.arm30, !dbg !59

match.arm30:                                      ; preds = %match.next28
  ret i64 0, !dbg !50
}

define internal i64 @target_default_cpu(i64 %0) !dbg !60 {
entry:
  %arch = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %arch, align 8, !dbg !51
  %arch1 = load i64, ptr %arch, align 8, !dbg !51, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %arch1, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 5, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !62

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !63

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 6, !dbg !63
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !63

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !64

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 7, !dbg !64
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !64

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !65

match.next7:                                      ; preds = %match.next4
  br label %match.arm8, !dbg !65

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !61
}

define internal i64 @target_default_features(i64 %0) !dbg !66 {
entry:
  %arch = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %arch, align 8, !dbg !62
  %arch1 = load i64, ptr %arch, align 8, !dbg !62, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !62
  store i64 0, ptr %match.res, align 8, !dbg !62
  %tag = and i64 %arch1, 255, !dbg !62
  %match.cmp = icmp eq i64 %tag, 6, !dbg !62
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !62

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !68

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !69

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 7, !dbg !69
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !69

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !70

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !70

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !67
}

define i64 @target_pointer_bits(i64 %0) !dbg !71 {
entry:
  %arch = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %arch, align 8, !dbg !68
  %arch1 = load i64, ptr %arch, align 8, !dbg !68, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res, align 8, !dbg !68
  %tag = and i64 %arch1, 255, !dbg !68
  %match.cmp = icmp eq i64 %tag, 0, !dbg !68
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !68

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !72
  ret i64 64, !dbg !73

match.arm:                                        ; preds = %entry
  ret i64 64, !dbg !74

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !74
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !74

match.arm2:                                       ; preds = %match.next
  ret i64 64, !dbg !75

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 4, !dbg !75
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !75

match.arm5:                                       ; preds = %match.next4
  ret i64 64, !dbg !76

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 7, !dbg !76
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !76

match.arm8:                                       ; preds = %match.next7
  ret i64 64, !dbg !77

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 3, !dbg !77
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !77

match.arm11:                                      ; preds = %match.next10
  ret i64 32, !dbg !78

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 6, !dbg !78
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !78

match.arm14:                                      ; preds = %match.next13
  ret i64 32, !dbg !79

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 1, !dbg !79
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !79

match.arm17:                                      ; preds = %match.next16
  ret i64 32, !dbg !80

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 5, !dbg !80
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !80

match.arm20:                                      ; preds = %match.next19
  ret i64 16, !dbg !81

match.next22:                                     ; preds = %match.next19
  br label %match.arm23, !dbg !81

match.arm23:                                      ; preds = %match.next22
  ret i64 64, !dbg !72
}

define i64 @target_arch_name(i64 %0) !dbg !82 {
entry:
  %arch = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %arch, align 8, !dbg !73
  %arch1 = load i64, ptr %arch, align 8, !dbg !73, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !73
  store i64 0, ptr %match.res, align 8, !dbg !73
  %tag = and i64 %arch1, 255, !dbg !73
  %match.cmp = icmp eq i64 %tag, 0, !dbg !73
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !73

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !84

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !85

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !85
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !85

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !86

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !86
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !86

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !87

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !87
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !87

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !88

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !88
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !88

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !89

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !89
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !89

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !90

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !90
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !90

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !91

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !91
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !91

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !92

match.next22:                                     ; preds = %match.next19
  br label %match.arm23, !dbg !92

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !83
}

define i64 @target_setup(i64 %0, i64 %1) !dbg !29 {
entry:
  %triple = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %triple, align 8, !dbg !84
  %opt_level = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %opt_level, align 8, !dbg !84
  %triple1 = load i64, ptr %triple, align 8, !dbg !93, !tbaa !5
  %call = call i64 @target_parse_arch(i64 %triple1), !dbg !93
  %arch = alloca i64, align 8, !dbg !93
  store i64 %call, ptr %arch, align 8, !dbg !93
    #dbg_declare(ptr %arch, !31, !DIExpression(), !94)
  %eq = icmp eq i64 %call, 8, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  %triple2 = load i64, ptr %triple, align 8, !dbg !93, !tbaa !5
  %call3 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %triple2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !93
  %call4 = call i64 @eprintln(i64 %call3), !dbg !93
  %call5 = call i64 @__libc_exit(i64 1), !dbg !93
  ret i64 0, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %call6 = call i64 @target_init_backend(i64 %call), !dbg !96
  %ok = alloca i64, align 8, !dbg !96
  store i64 %call6, ptr %ok, align 8, !dbg !96
    #dbg_declare(ptr %ok, !32, !DIExpression(), !97)
  %not.cmp = icmp eq i64 %call6, 0, !dbg !96
  %not = zext i1 %not.cmp to i64, !dbg !96
  %cond7 = trunc i64 %not to i1, !dbg !96
  br i1 %cond7, label %then8, label %else9, !dbg !96

then8:                                            ; preds = %merge
  %triple11 = load i64, ptr %triple, align 8, !dbg !96, !tbaa !5
  %call12 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %triple11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !96
  %call13 = call i64 @eprintln(i64 %call12), !dbg !96
  %call14 = call i64 @__libc_exit(i64 1), !dbg !96
  ret i64 0, !dbg !98

else9:                                            ; preds = %merge
  br label %merge10, !dbg !98

merge10:                                          ; preds = %else9
  %triple15 = load i64, ptr %triple, align 8, !dbg !99, !tbaa !5
  %call16 = call i64 @__vela_raw_cstr(i64 %triple15), !dbg !99
  %triple_cstr = alloca i64, align 8, !dbg !99
  store i64 %call16, ptr %triple_cstr, align 8, !dbg !99
    #dbg_declare(ptr %triple_cstr, !33, !DIExpression(), !100)
  %call17 = call i64 @vela_resolve_target_from_triple(i64 %call16), !dbg !101
  %target_ref = alloca i64, align 8, !dbg !101
  store i64 %call17, ptr %target_ref, align 8, !dbg !101
    #dbg_declare(ptr %target_ref, !34, !DIExpression(), !102)
  %eq18 = icmp eq i64 %call17, 0, !dbg !101
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !101
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !101
  br i1 %cond20, label %then21, label %else22, !dbg !101

then21:                                           ; preds = %merge10
  %call24 = call i64 @__libc_exit(i64 1), !dbg !101
  ret i64 0, !dbg !103

else22:                                           ; preds = %merge10
  br label %merge23, !dbg !103

merge23:                                          ; preds = %else22
  %call25 = call i64 @target_default_cpu(i64 %call), !dbg !104
  %cpu = alloca i64, align 8, !dbg !104
  store i64 %call25, ptr %cpu, align 8, !dbg !104
    #dbg_declare(ptr %cpu, !35, !DIExpression(), !105)
  %call26 = call i64 @target_default_features(i64 %call), !dbg !106
  %features = alloca i64, align 8, !dbg !106
  store i64 %call26, ptr %features, align 8, !dbg !106
    #dbg_declare(ptr %features, !36, !DIExpression(), !107)
  %triple27 = load i64, ptr %triple, align 8, !dbg !108, !tbaa !5
  %opt_level28 = load i64, ptr %opt_level, align 8, !dbg !108, !tbaa !5
  %call29 = call i64 @create_target_machine(i64 %call17, i64 %triple27, i64 %call25, i64 %call26, i64 %opt_level28, i64 1, i64 0), !dbg !108
  %tm = alloca i64, align 8, !dbg !108
  store i64 %call29, ptr %tm, align 8, !dbg !108
    #dbg_declare(ptr %tm, !37, !DIExpression(), !109)
  %eq30 = icmp eq i64 %call29, 0, !dbg !108
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !108
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !108
  br i1 %cond32, label %then33, label %else34, !dbg !108

then33:                                           ; preds = %merge23
  %triple36 = load i64, ptr %triple, align 8, !dbg !108, !tbaa !5
  %call37 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %triple36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !108
  %call38 = call i64 @eprintln(i64 %call37), !dbg !108
  %call39 = call i64 @__libc_exit(i64 1), !dbg !108
  br label %merge35, !dbg !108

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !108

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ %call39, %then33 ], [ 0, %else34 ], !dbg !108
  ret i64 %call29, !dbg !28
}

define i64 @target_apply_to_module(i64 %0, i64 %1, i64 %2) !dbg !110 {
entry:
  %module = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %module, align 8, !dbg !28
  %triple = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %triple, align 8, !dbg !28
  %tm = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %tm, align 8, !dbg !28
  %module1 = load i64, ptr %module, align 8, !dbg !28, !tbaa !5
  %triple2 = load i64, ptr %triple, align 8, !dbg !28, !tbaa !5
  %call = call i64 @LLVMSetTarget(i64 %module1, i64 %triple2), !dbg !28
  %tm3 = load i64, ptr %tm, align 8, !dbg !28, !tbaa !5
  %ne = icmp ne i64 %tm3, 0, !dbg !28
  %ne.i64 = zext i1 %ne to i64, !dbg !28
  %cond = trunc i64 %ne.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  %tm4 = load i64, ptr %tm, align 8, !dbg !28, !tbaa !5
  %module5 = load i64, ptr %module, align 8, !dbg !28, !tbaa !5
  %call6 = call i64 @apply_data_layout(i64 %tm4, i64 %module5), !dbg !28
  br label %merge, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !28
  ret i64 %ifval, !dbg !28
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @target_contains(i64 %0, i64 %1) !dbg !111 {
entry:
  %s = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %s, align 8, !dbg !46
  %sub = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %sub, align 8, !dbg !46
  %s1 = load i64, ptr %s, align 8, !dbg !119, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !119
  %slen = alloca i64, align 8, !dbg !119
  store i64 %call, ptr %slen, align 8, !dbg !119
    #dbg_declare(ptr %slen, !113, !DIExpression(), !120)
  %sub2 = load i64, ptr %sub, align 8, !dbg !121, !tbaa !5
  %call3 = call i64 @len(i64 %sub2), !dbg !121
  %sublen = alloca i64, align 8, !dbg !121
  store i64 %call3, ptr %sublen, align 8, !dbg !121
    #dbg_declare(ptr %sublen, !114, !DIExpression(), !122)
  %gt = icmp sgt i64 %call3, %call, !dbg !121
  %gt.i64 = zext i1 %gt to i64, !dbg !121
  %cond = trunc i64 %gt.i64 to i1, !dbg !121
  br i1 %cond, label %then, label %else, !dbg !121

then:                                             ; preds = %entry
  ret i64 0, !dbg !123

else:                                             ; preds = %entry
  br label %merge, !dbg !123

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !124
  store i64 0, ptr %i, align 8, !dbg !124, !tbaa !5
    #dbg_declare(ptr %i, !115, !DIExpression(), !125)
  %sub4 = sub i64 %call, %call3, !dbg !126
  %add = add i64 %sub4, 1, !dbg !126
  %limit = alloca i64, align 8, !dbg !126
  store i64 %add, ptr %limit, align 8, !dbg !126
    #dbg_declare(ptr %limit, !116, !DIExpression(), !127)
  br label %while.cond, !dbg !128

while.cond:                                       ; preds = %merge32, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !128, !tbaa !5
  %lt = icmp slt i64 %i5, %add, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond6, label %while.body, label %while.end, !dbg !128

while.body:                                       ; preds = %while.cond
  %found = alloca i64, align 8, !dbg !129
  store i64 1, ptr %found, align 8, !dbg !129, !tbaa !5
    #dbg_declare(ptr %found, !117, !DIExpression(), !130)
  %j = alloca i64, align 8, !dbg !131
  store i64 0, ptr %j, align 8, !dbg !131, !tbaa !5
    #dbg_declare(ptr %j, !118, !DIExpression(), !132)
  br label %while.cond7, !dbg !133

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !134

while.cond7:                                      ; preds = %merge25, %while.body
  %j10 = load i64, ptr %j, align 8, !dbg !133, !tbaa !5
  %lt11 = icmp slt i64 %j10, %call3, !dbg !133
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !133
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !133
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !133

while.body8:                                      ; preds = %while.cond7
  %s14 = load i64, ptr %s, align 8, !dbg !133, !tbaa !5
  %i15 = load i64, ptr %i, align 8, !dbg !133, !tbaa !5
  %j16 = load i64, ptr %j, align 8, !dbg !133, !tbaa !5
  %add17 = add i64 %i15, %j16, !dbg !133
  %call18 = call i64 @byte_at(i64 %s14, i64 %add17), !dbg !133
  %sub19 = load i64, ptr %sub, align 8, !dbg !133, !tbaa !5
  %j20 = load i64, ptr %j, align 8, !dbg !133, !tbaa !5
  %call21 = call i64 @byte_at(i64 %sub19, i64 %j20), !dbg !133
  %ne = icmp ne i64 %call18, %call21, !dbg !133
  %ne.i64 = zext i1 %ne to i64, !dbg !133
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !133
  br i1 %cond22, label %then23, label %else24, !dbg !133

while.end9:                                       ; preds = %while.cond7
  %found28 = load i64, ptr %found, align 8, !dbg !135, !tbaa !5
  %cond29 = trunc i64 %found28 to i1, !dbg !135
  br i1 %cond29, label %then30, label %else31, !dbg !135

then23:                                           ; preds = %while.body8
  store i64 0, ptr %found, align 8, !dbg !136, !tbaa !5
  store i64 %call3, ptr %j, align 8, !dbg !137, !tbaa !5
  br label %merge25, !dbg !137

else24:                                           ; preds = %while.body8
  %j26 = load i64, ptr %j, align 8, !dbg !135, !tbaa !5
  %add27 = add i64 %j26, 1, !dbg !135
  store i64 %add27, ptr %j, align 8, !dbg !135, !tbaa !5
  br label %merge25, !dbg !135

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call3, %then23 ], [ %add27, %else24 ], !dbg !135
  br label %while.cond7, !dbg !135

then30:                                           ; preds = %while.end9
  ret i64 1, !dbg !138

else31:                                           ; preds = %while.end9
  br label %merge32, !dbg !138

merge32:                                          ; preds = %else31
  %i33 = load i64, ptr %i, align 8, !dbg !139, !tbaa !5
  %add34 = add i64 %i33, 1, !dbg !139
  store i64 %add34, ptr %i, align 8, !dbg !139, !tbaa !5
  br label %while.cond, !dbg !139
}

define internal i64 @target_ends_with(i64 %0, i64 %1) !dbg !140 {
entry:
  %s = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %s, align 8, !dbg !134
  %suffix = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %suffix, align 8, !dbg !134
  %s1 = load i64, ptr %s, align 8, !dbg !146, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !146
  %slen = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %slen, align 8, !dbg !146
    #dbg_declare(ptr %slen, !142, !DIExpression(), !147)
  %suffix2 = load i64, ptr %suffix, align 8, !dbg !148, !tbaa !5
  %call3 = call i64 @len(i64 %suffix2), !dbg !148
  %suflen = alloca i64, align 8, !dbg !148
  store i64 %call3, ptr %suflen, align 8, !dbg !148
    #dbg_declare(ptr %suflen, !143, !DIExpression(), !149)
  %gt = icmp sgt i64 %call3, %call, !dbg !148
  %gt.i64 = zext i1 %gt to i64, !dbg !148
  %cond = trunc i64 %gt.i64 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  ret i64 0, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !151
  store i64 0, ptr %i, align 8, !dbg !151, !tbaa !5
    #dbg_declare(ptr %i, !144, !DIExpression(), !152)
  %sub = sub i64 %call, %call3, !dbg !153
  %start = alloca i64, align 8, !dbg !153
  store i64 %sub, ptr %start, align 8, !dbg !153
    #dbg_declare(ptr %start, !145, !DIExpression(), !154)
  br label %while.cond, !dbg !155

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !155, !tbaa !5
  %lt = icmp slt i64 %i4, %call3, !dbg !155
  %lt.i64 = zext i1 %lt to i64, !dbg !155
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !155
  br i1 %cond5, label %while.body, label %while.end, !dbg !155

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !155, !tbaa !5
  %i7 = load i64, ptr %i, align 8, !dbg !155, !tbaa !5
  %add = add i64 %sub, %i7, !dbg !155
  %call8 = call i64 @byte_at(i64 %s6, i64 %add), !dbg !155
  %suffix9 = load i64, ptr %suffix, align 8, !dbg !155, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !155, !tbaa !5
  %call11 = call i64 @byte_at(i64 %suffix9, i64 %i10), !dbg !155
  %ne = icmp ne i64 %call8, %call11, !dbg !155
  %ne.i64 = zext i1 %ne to i64, !dbg !155
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !155
  br i1 %cond12, label %then13, label %else14, !dbg !155

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !156

then13:                                           ; preds = %while.body
  ret i64 0, !dbg !157

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !157

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 8, !dbg !158, !tbaa !5
  %add17 = add i64 %i16, 1, !dbg !158
  store i64 %add17, ptr %i, align 8, !dbg !158, !tbaa !5
  br label %while.cond, !dbg !158
}

define i64 @target_ptr_bits_from_triple(i64 %0) !dbg !159 {
entry:
  %triple = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %triple, align 8, !dbg !156
  %triple1 = load i64, ptr %triple, align 8, !dbg !162, !tbaa !5
  %call = call i64 @target_parse_arch(i64 %triple1), !dbg !162
  %arch = alloca i64, align 8, !dbg !162
  store i64 %call, ptr %arch, align 8, !dbg !162
    #dbg_declare(ptr %arch, !161, !DIExpression(), !163)
  %call2 = call i64 @target_pointer_bits(i64 %call), !dbg !164
  ret i64 %call2, !dbg !164
}

define i64 @target_is_bare_metal(i64 %0) !dbg !165 {
entry:
  %triple = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %triple, align 8, !dbg !164
  %triple1 = load i64, ptr %triple, align 8, !dbg !164, !tbaa !5
  %call = call i64 @target_starts_with(i64 %triple1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !164
  %cond = trunc i64 %call to i1, !dbg !164
  br i1 %cond, label %then, label %else, !dbg !164

then:                                             ; preds = %entry
  ret i64 1, !dbg !166

else:                                             ; preds = %entry
  br label %merge, !dbg !166

merge:                                            ; preds = %else
  %triple2 = load i64, ptr %triple, align 8, !dbg !166, !tbaa !5
  %call3 = call i64 @target_contains(i64 %triple2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !166
  %cond4 = trunc i64 %call3 to i1, !dbg !166
  br i1 %cond4, label %then5, label %else6, !dbg !166

then5:                                            ; preds = %merge
  ret i64 1, !dbg !167

else6:                                            ; preds = %merge
  br label %merge7, !dbg !167

merge7:                                           ; preds = %else6
  %triple8 = load i64, ptr %triple, align 8, !dbg !167, !tbaa !5
  %call9 = call i64 @target_ends_with(i64 %triple8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !167
  %cond10 = trunc i64 %call9 to i1, !dbg !167
  br i1 %cond10, label %then11, label %else12, !dbg !167

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !168

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !168

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !169
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target_init.vl", directory: ".")
!2 = distinct !DISubprogram(name: "target_parse_arch", linkageName: "target_parse_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 51, column: 48, scope: !2)
!10 = !DILocation(line: 52, column: 46, scope: !2)
!11 = !DILocation(line: 53, column: 45, scope: !2)
!12 = !DILocation(line: 54, column: 45, scope: !2)
!13 = !DILocation(line: 55, column: 46, scope: !2)
!14 = !DILocation(line: 56, column: 47, scope: !2)
!15 = !DILocation(line: 57, column: 47, scope: !2)
!16 = !DILocation(line: 58, column: 47, scope: !2)
!17 = !DILocation(line: 59, column: 47, scope: !2)
!18 = !DILocation(line: 60, column: 44, scope: !2)
!19 = !DILocation(line: 61, column: 48, scope: !2)
!20 = !DILocation(line: 62, column: 48, scope: !2)
!21 = !DILocation(line: 63, column: 5, scope: !2)
!22 = distinct !DISubprogram(name: "target_starts_with", linkageName: "target_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !26, !27}
!24 = !DILocalVariable(name: "slen", scope: !22, file: !1, line: 207, type: !25)
!25 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!26 = !DILocalVariable(name: "plen", scope: !22, file: !1, line: 208, type: !25)
!27 = !DILocalVariable(name: "i", scope: !22, file: !1, line: 210, type: !25)
!28 = !DILocation(line: 193, column: 5, scope: !29)
!29 = distinct !DISubprogram(name: "target_setup", linkageName: "target_setup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33, !34, !35, !36, !37}
!31 = !DILocalVariable(name: "arch", scope: !29, file: !1, line: 162, type: !25)
!32 = !DILocalVariable(name: "ok", scope: !29, file: !1, line: 169, type: !25)
!33 = !DILocalVariable(name: "triple_cstr", scope: !29, file: !1, line: 177, type: !25)
!34 = !DILocalVariable(name: "target_ref", scope: !29, file: !1, line: 178, type: !25)
!35 = !DILocalVariable(name: "cpu", scope: !29, file: !1, line: 184, type: !25)
!36 = !DILocalVariable(name: "features", scope: !29, file: !1, line: 185, type: !25)
!37 = !DILocalVariable(name: "tm", scope: !29, file: !1, line: 188, type: !25)
!38 = !DILocation(line: 207, column: 5, scope: !22)
!39 = !DILocation(line: 207, scope: !22)
!40 = !DILocation(line: 208, column: 5, scope: !22)
!41 = !DILocation(line: 208, scope: !22)
!42 = !DILocation(line: 209, column: 22, scope: !22)
!43 = !DILocation(line: 210, column: 5, scope: !22)
!44 = !DILocation(line: 210, scope: !22)
!45 = !DILocation(line: 211, column: 5, scope: !22)
!46 = !DILocation(line: 215, column: 5, scope: !22)
!47 = !DILocation(line: 212, column: 48, scope: !22)
!48 = !DILocation(line: 213, column: 11, scope: !22)
!49 = distinct !DISubprogram(name: "target_init_backend", linkageName: "target_init_backend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 101, column: 16, scope: !49)
!51 = !DILocation(line: 103, column: 5, scope: !49)
!52 = !DILocation(line: 71, column: 13, scope: !49)
!53 = !DILocation(line: 75, column: 13, scope: !49)
!54 = !DILocation(line: 79, column: 13, scope: !49)
!55 = !DILocation(line: 83, column: 13, scope: !49)
!56 = !DILocation(line: 87, column: 13, scope: !49)
!57 = !DILocation(line: 91, column: 13, scope: !49)
!58 = !DILocation(line: 95, column: 13, scope: !49)
!59 = !DILocation(line: 99, column: 13, scope: !49)
!60 = distinct !DISubprogram(name: "target_default_cpu", linkageName: "target_default_cpu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 112, column: 16, scope: !60)
!62 = !DILocation(line: 114, column: 5, scope: !60)
!63 = !DILocation(line: 109, column: 29, scope: !60)
!64 = !DILocation(line: 110, column: 33, scope: !60)
!65 = !DILocation(line: 111, column: 33, scope: !60)
!66 = distinct !DISubprogram(name: "target_default_features", linkageName: "target_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 122, column: 16, scope: !66)
!68 = !DILocation(line: 124, column: 5, scope: !66)
!69 = !DILocation(line: 120, column: 33, scope: !66)
!70 = !DILocation(line: 121, column: 33, scope: !66)
!71 = distinct !DISubprogram(name: "target_pointer_bits", linkageName: "target_pointer_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 138, column: 16, scope: !71)
!73 = !DILocation(line: 140, column: 5, scope: !71)
!74 = !DILocation(line: 130, column: 33, scope: !71)
!75 = !DILocation(line: 131, column: 32, scope: !71)
!76 = !DILocation(line: 132, column: 32, scope: !71)
!77 = !DILocation(line: 133, column: 33, scope: !71)
!78 = !DILocation(line: 134, column: 32, scope: !71)
!79 = !DILocation(line: 135, column: 33, scope: !71)
!80 = !DILocation(line: 136, column: 31, scope: !71)
!81 = !DILocation(line: 137, column: 29, scope: !71)
!82 = distinct !DISubprogram(name: "target_arch_name", linkageName: "target_arch_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 154, column: 16, scope: !82)
!84 = !DILocation(line: 156, column: 5, scope: !82)
!85 = !DILocation(line: 146, column: 33, scope: !82)
!86 = !DILocation(line: 147, column: 31, scope: !82)
!87 = !DILocation(line: 148, column: 32, scope: !82)
!88 = !DILocation(line: 149, column: 32, scope: !82)
!89 = !DILocation(line: 150, column: 32, scope: !82)
!90 = !DILocation(line: 151, column: 29, scope: !82)
!91 = !DILocation(line: 152, column: 33, scope: !82)
!92 = !DILocation(line: 153, column: 33, scope: !82)
!93 = !DILocation(line: 162, column: 5, scope: !29)
!94 = !DILocation(line: 162, scope: !29)
!95 = !DILocation(line: 166, column: 9, scope: !29)
!96 = !DILocation(line: 169, column: 5, scope: !29)
!97 = !DILocation(line: 169, scope: !29)
!98 = !DILocation(line: 173, column: 9, scope: !29)
!99 = !DILocation(line: 177, column: 5, scope: !29)
!100 = !DILocation(line: 177, scope: !29)
!101 = !DILocation(line: 178, column: 5, scope: !29)
!102 = !DILocation(line: 178, scope: !29)
!103 = !DILocation(line: 181, column: 9, scope: !29)
!104 = !DILocation(line: 184, column: 5, scope: !29)
!105 = !DILocation(line: 184, scope: !29)
!106 = !DILocation(line: 185, column: 5, scope: !29)
!107 = !DILocation(line: 185, scope: !29)
!108 = !DILocation(line: 188, column: 5, scope: !29)
!109 = !DILocation(line: 188, scope: !29)
!110 = distinct !DISubprogram(name: "target_apply_to_module", linkageName: "target_apply_to_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = distinct !DISubprogram(name: "target_contains", linkageName: "target_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114, !115, !116, !117, !118}
!113 = !DILocalVariable(name: "slen", scope: !111, file: !1, line: 220, type: !25)
!114 = !DILocalVariable(name: "sublen", scope: !111, file: !1, line: 221, type: !25)
!115 = !DILocalVariable(name: "i", scope: !111, file: !1, line: 223, type: !25)
!116 = !DILocalVariable(name: "limit", scope: !111, file: !1, line: 224, type: !25)
!117 = !DILocalVariable(name: "found", scope: !111, file: !1, line: 226, type: !25)
!118 = !DILocalVariable(name: "j", scope: !111, file: !1, line: 227, type: !25)
!119 = !DILocation(line: 220, column: 5, scope: !111)
!120 = !DILocation(line: 220, scope: !111)
!121 = !DILocation(line: 221, column: 5, scope: !111)
!122 = !DILocation(line: 221, scope: !111)
!123 = !DILocation(line: 222, column: 24, scope: !111)
!124 = !DILocation(line: 223, column: 5, scope: !111)
!125 = !DILocation(line: 223, scope: !111)
!126 = !DILocation(line: 224, column: 5, scope: !111)
!127 = !DILocation(line: 224, scope: !111)
!128 = !DILocation(line: 225, column: 5, scope: !111)
!129 = !DILocation(line: 226, column: 9, scope: !111)
!130 = !DILocation(line: 226, scope: !111)
!131 = !DILocation(line: 227, column: 9, scope: !111)
!132 = !DILocation(line: 227, scope: !111)
!133 = !DILocation(line: 228, column: 9, scope: !111)
!134 = !DILocation(line: 239, column: 5, scope: !111)
!135 = !DILocation(line: 233, column: 19, scope: !111)
!136 = !DILocation(line: 230, column: 23, scope: !111)
!137 = !DILocation(line: 231, column: 19, scope: !111)
!138 = !DILocation(line: 236, column: 20, scope: !111)
!139 = !DILocation(line: 237, column: 11, scope: !111)
!140 = distinct !DISubprogram(name: "target_ends_with", linkageName: "target_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145}
!142 = !DILocalVariable(name: "slen", scope: !140, file: !1, line: 244, type: !25)
!143 = !DILocalVariable(name: "suflen", scope: !140, file: !1, line: 245, type: !25)
!144 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 247, type: !25)
!145 = !DILocalVariable(name: "start", scope: !140, file: !1, line: 248, type: !25)
!146 = !DILocation(line: 244, column: 5, scope: !140)
!147 = !DILocation(line: 244, scope: !140)
!148 = !DILocation(line: 245, column: 5, scope: !140)
!149 = !DILocation(line: 245, scope: !140)
!150 = !DILocation(line: 246, column: 24, scope: !140)
!151 = !DILocation(line: 247, column: 5, scope: !140)
!152 = !DILocation(line: 247, scope: !140)
!153 = !DILocation(line: 248, column: 5, scope: !140)
!154 = !DILocation(line: 248, scope: !140)
!155 = !DILocation(line: 249, column: 5, scope: !140)
!156 = !DILocation(line: 253, column: 5, scope: !140)
!157 = !DILocation(line: 250, column: 56, scope: !140)
!158 = !DILocation(line: 251, column: 11, scope: !140)
!159 = distinct !DISubprogram(name: "target_ptr_bits_from_triple", linkageName: "target_ptr_bits_from_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161}
!161 = !DILocalVariable(name: "arch", scope: !159, file: !1, line: 258, type: !25)
!162 = !DILocation(line: 258, column: 5, scope: !159)
!163 = !DILocation(line: 258, scope: !159)
!164 = !DILocation(line: 259, column: 5, scope: !159)
!165 = distinct !DISubprogram(name: "target_is_bare_metal", linkageName: "target_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 265, column: 44, scope: !165)
!167 = !DILocation(line: 266, column: 43, scope: !165)
!168 = !DILocation(line: 267, column: 43, scope: !165)
!169 = !DILocation(line: 268, column: 5, scope: !165)

; ModuleID = 'bootstrap/stage2/src/codegen/link.vl'
source_filename = "bootstrap/stage2/src/codegen/link.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"avr-\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"avr-ld\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-m avr6\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"riscv64-\00" }>
@.vstr.5 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"riscv64-elf-ld\00" }>
@.vstr.6 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"riscv64-unknown-elf-ld\00" }>
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"aarch64-none-\00" }>
@.vstr.9 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"aarch64-elf-ld\00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"aarch64-none-elf-ld\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"armv7-\00" }>
@.vstr.13 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"arm-none-eabi-ld\00" }>
@.vstr.14 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm-elf-ld\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arm-\00" }>
@.vstr.17 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"arm-none-eabi-ld\00" }>
@.vstr.18 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"arm-elf-ld\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"x86_64-unknown-linux-gnu\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ld.lld\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"--nostdlib --static\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"vela --link: missing \00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c" path\00" }>
@.vstr.29 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"vela --link: \00" }>
@.vstr.30 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c" path contains unsupported single quote: \00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"LINKER=$(command -v \00" }>
@.vstr.35 = internal constant <{ i64, [82 x i8] }> <{ i64 81, [82 x i8] c" 2>/dev/null); if [ -z \22$LINKER\22 ]; then echo \22vela --link: linker not found for \00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.37 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"\22 >&2; exit 99; fi; \00" }>
@.vstr.38 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"LINKER=$(command -v \00" }>
@.vstr.39 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c" 2>/dev/null || command -v \00" }>
@.vstr.40 = internal constant <{ i64, [82 x i8] }> <{ i64 81, [82 x i8] c" 2>/dev/null); if [ -z \22$LINKER\22 ]; then echo \22vela --link: linker not found for \00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" or \00" }>
@.vstr.43 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"\22 >&2; exit 99; fi; \00" }>
@.vstr.44 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"export PATH=$PATH:/opt/homebrew/bin:/usr/local/bin; \00" }>
@.vstr.45 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"exec \22$LINKER\22\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.47 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -T \00" }>
@.vstr.48 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -o \00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"output\00" }>
@.vstr.51 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"linker script\00" }>
@.vstr.52 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"vela --link: no input object files provided\00" }>
@.vstr.53 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"input object\00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela --link: unsupported target triple \00" }>

declare i64 @__libc_system(i64)

declare i64 @eprintln(i64)

define i64 @LinkerSpec.__field_get_primary(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %primary = load i64, ptr %f.ptr, align 8
  ret i64 %primary
}

define i64 @LinkerSpec.__field_set_primary(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LinkerSpec.__field_get_alternate(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %alternate = load i64, ptr %f.ptr, align 8
  ret i64 %alternate
}

define i64 @LinkerSpec.__field_set_alternate(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LinkerSpec.__field_get_base_args(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %base_args = load i64, ptr %f.ptr, align 8
  ret i64 %base_args
}

define i64 @LinkerSpec.__field_set_base_args(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @link_make_spec(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %primary = alloca i64, align 8
  store i64 %0, ptr %primary, align 8
  %alternate = alloca i64, align 8
  store i64 %1, ptr %alternate, align 8
  %base_args = alloca i64, align 8
  store i64 %2, ptr %base_args, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %primary1 = load i64, ptr %primary, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %primary1, ptr %field, align 8, !dbg !5
  %alternate2 = load i64, ptr %alternate, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %alternate2, ptr %field3, align 8, !dbg !5
  %base_args4 = load i64, ptr %base_args, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %base_args4, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define internal i64 @link_spec_for_target(i64 %0) !dbg !10 {
entry:
  %target_triple = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %target_triple, align 8, !dbg !5
  %target_triple1 = load i64, ptr %target_triple, align 8, !dbg !5, !tbaa !6
  %call = call i64 @starts_with(i64 %target_triple1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !5
  %cond = trunc i64 %call to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %call2 = call i64 @link_make_spec(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !11
  ret i64 %call2, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %target_triple3 = load i64, ptr %target_triple, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @starts_with(i64 %target_triple3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !11
  %cond5 = trunc i64 %call4 to i1, !dbg !11
  br i1 %cond5, label %then6, label %else7, !dbg !11

then6:                                            ; preds = %merge
  %call9 = call i64 @link_make_spec(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !12
  ret i64 %call9, !dbg !12

else7:                                            ; preds = %merge
  br label %merge8, !dbg !12

merge8:                                           ; preds = %else7
  %target_triple10 = load i64, ptr %target_triple, align 8, !dbg !12, !tbaa !6
  %call11 = call i64 @starts_with(i64 %target_triple10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !12
  %cond12 = trunc i64 %call11 to i1, !dbg !12
  br i1 %cond12, label %then13, label %else14, !dbg !12

then13:                                           ; preds = %merge8
  %call16 = call i64 @link_make_spec(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !13
  ret i64 %call16, !dbg !13

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !13

merge15:                                          ; preds = %else14
  %target_triple17 = load i64, ptr %target_triple, align 8, !dbg !13, !tbaa !6
  %call18 = call i64 @starts_with(i64 %target_triple17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !13
  %cond19 = trunc i64 %call18 to i1, !dbg !13
  br i1 %cond19, label %then20, label %else21, !dbg !13

then20:                                           ; preds = %merge15
  %call23 = call i64 @link_make_spec(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !14
  ret i64 %call23, !dbg !14

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !14

merge22:                                          ; preds = %else21
  %target_triple24 = load i64, ptr %target_triple, align 8, !dbg !14, !tbaa !6
  %call25 = call i64 @starts_with(i64 %target_triple24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !14
  %cond26 = trunc i64 %call25 to i1, !dbg !14
  br i1 %cond26, label %then27, label %else28, !dbg !14

then27:                                           ; preds = %merge22
  %call30 = call i64 @link_make_spec(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !15
  ret i64 %call30, !dbg !15

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !15

merge29:                                          ; preds = %else28
  %target_triple31 = load i64, ptr %target_triple, align 8, !dbg !15, !tbaa !6
  %call32 = call i64 @str_eq(i64 %target_triple31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !15
  %cond33 = trunc i64 %call32 to i1, !dbg !15
  br i1 %cond33, label %then34, label %else35, !dbg !15

then34:                                           ; preds = %merge29
  %call37 = call i64 @link_make_spec(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !16
  ret i64 %call37, !dbg !16

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !16

merge36:                                          ; preds = %else35
  %call38 = call i64 @link_make_spec(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !17
  ret i64 %call38, !dbg !17
}

declare i64 @starts_with(i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @link_path_has_single_quote(i64 %0) !dbg !18 {
entry:
  %path = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %path, align 8, !dbg !17
  %path1 = load i64, ptr %path, align 8, !dbg !19, !tbaa !6
  %call = call i64 @len(i64 %path1), !dbg !19
  %i = alloca i64, align 8, !dbg !19
  store i64 0, ptr %i, align 8, !dbg !19
  br label %for.cond, !dbg !19

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !19
  %cmp = icmp slt i64 %i2, %call, !dbg !19
  br i1 %cmp, label %for.body, label %for.end, !dbg !19

for.body:                                         ; preds = %for.cond
  %path3 = load i64, ptr %path, align 8, !dbg !19, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !19, !tbaa !6
  %chr = call i64 @byte_at(i64 %path3, i64 %i4), !dbg !19
  %eq = icmp eq i64 %chr, 39, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !20
  %i.next = add i64 %i.cur, 1, !dbg !20
  store i64 %i.next, ptr %i, align 8, !dbg !20
  br label %for.cond, !dbg !20

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !21

then:                                             ; preds = %for.body
  ret i64 1, !dbg !20

else:                                             ; preds = %for.body
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  br label %for.inc, !dbg !20
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @link_validate_path(i64 %0, i64 %1) !dbg !22 {
entry:
  %path = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %path, align 8, !dbg !21
  %kind = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %kind, align 8, !dbg !21
  %path1 = load i64, ptr %path, align 8, !dbg !21, !tbaa !6
  %call = call i64 @len(i64 %path1), !dbg !21
  %eq = icmp eq i64 %call, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  %kind2 = load i64, ptr %kind, align 8, !dbg !27, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %kind2), !dbg !27
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !27
  %msg = alloca i64, align 8, !dbg !27
  store i64 %concat3, ptr %msg, align 8, !dbg !27
    #dbg_declare(ptr %msg, !24, !DIExpression(), !28)
  %call4 = call i64 @eprintln(i64 %concat3), !dbg !27
  ret i64 0, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %path5 = load i64, ptr %path, align 8, !dbg !29, !tbaa !6
  %call6 = call i64 @link_path_has_single_quote(i64 %path5), !dbg !29
  %cond7 = trunc i64 %call6 to i1, !dbg !29
  br i1 %cond7, label %then8, label %else9, !dbg !29

then8:                                            ; preds = %merge
  %kind11 = load i64, ptr %kind, align 8, !dbg !30, !tbaa !6
  %concat12 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %kind11), !dbg !30
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !30
  %path14 = load i64, ptr %path, align 8, !dbg !30, !tbaa !6
  %concat15 = call i64 @__vela_string_concat(i64 %concat13, i64 %path14), !dbg !30
  %msg16 = alloca i64, align 8, !dbg !30
  store i64 %concat15, ptr %msg16, align 8, !dbg !30
    #dbg_declare(ptr %msg16, !26, !DIExpression(), !31)
  %call17 = call i64 @eprintln(i64 %concat15), !dbg !30
  ret i64 0, !dbg !32

else9:                                            ; preds = %merge
  br label %merge10, !dbg !32

merge10:                                          ; preds = %else9
  ret i64 1, !dbg !33
}

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @link_quote_path(i64 %0) !dbg !34 {
entry:
  %path = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %path, align 8, !dbg !33
  %path1 = load i64, ptr %path, align 8, !dbg !35, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %path1), !dbg !35
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !35
  ret i64 %concat2, !dbg !35
}

define internal i64 @link_build_detect_cmd(i64 %0, i64 %1) !dbg !36 {
entry:
  %spec = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %spec, align 8, !dbg !35
  %target_triple = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %target_triple, align 8, !dbg !35
  %spec1 = load i64, ptr %spec, align 8, !dbg !40, !tbaa !6
  %s.ptr = inttoptr i64 %spec1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %primary = load i64, ptr %field, align 8, !dbg !40
  %primary2 = alloca i64, align 8, !dbg !40
  store i64 %primary, ptr %primary2, align 8, !dbg !40
    #dbg_declare(ptr %primary2, !38, !DIExpression(), !41)
  %spec3 = load i64, ptr %spec, align 8, !dbg !40, !tbaa !6
  %s.ptr4 = inttoptr i64 %spec3 to ptr, !dbg !40
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !40
  %alternate = load i64, ptr %field5, align 8, !dbg !40
  %call = call i64 @str_eq(i64 %alternate, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !40
  %cond = trunc i64 %call to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %primary), !dbg !42
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [82 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !42
  %target_triple7 = load i64, ptr %target_triple, align 8, !dbg !42, !tbaa !6
  %concat8 = call i64 @__vela_string_concat(i64 %concat6, i64 %target_triple7), !dbg !42
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !42
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 %primary), !dbg !42
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !42
  ret i64 %concat11, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %spec12 = load i64, ptr %spec, align 8, !dbg !43, !tbaa !6
  %s.ptr13 = inttoptr i64 %spec12 to ptr, !dbg !43
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !43
  %alternate15 = load i64, ptr %field14, align 8, !dbg !43
  %alternate16 = alloca i64, align 8, !dbg !43
  store i64 %alternate15, ptr %alternate16, align 8, !dbg !43
    #dbg_declare(ptr %alternate16, !39, !DIExpression(), !44)
  %concat17 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %primary), !dbg !45
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !45
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 %alternate15), !dbg !45
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [82 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !45
  %target_triple21 = load i64, ptr %target_triple, align 8, !dbg !45, !tbaa !6
  %concat22 = call i64 @__vela_string_concat(i64 %concat20, i64 %target_triple21), !dbg !45
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !45
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 %primary), !dbg !45
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !45
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 %alternate15), !dbg !45
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !45
  ret i64 %concat27, !dbg !45
}

define internal i64 @link_build_command(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !46 {
entry:
  %spec = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %spec, align 8, !dbg !45
  %target_triple = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %target_triple, align 8, !dbg !45
  %output_elf = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %output_elf, align 8, !dbg !45
  %input_objs = alloca i64, align 8, !dbg !45
  store i64 %3, ptr %input_objs, align 8, !dbg !45
  %linker_script = alloca i64, align 8, !dbg !45
  store i64 %4, ptr %linker_script, align 8, !dbg !45
  %cmd = alloca i64, align 8, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %cmd, align 8, !dbg !54, !tbaa !6
    #dbg_declare(ptr %cmd, !48, !DIExpression(), !55)
  %spec1 = load i64, ptr %spec, align 8, !dbg !56, !tbaa !6
  %target_triple2 = load i64, ptr %target_triple, align 8, !dbg !56, !tbaa !6
  %call = call i64 @link_build_detect_cmd(i64 %spec1, i64 %target_triple2), !dbg !56
  %detect = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %detect, align 8, !dbg !56
    #dbg_declare(ptr %detect, !49, !DIExpression(), !57)
  %cmd3 = load i64, ptr %cmd, align 8, !dbg !58, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %cmd3, i64 %call), !dbg !58
  store i64 %concat, ptr %cmd, align 8, !dbg !58, !tbaa !6
  %cmd4 = load i64, ptr %cmd, align 8, !dbg !59, !tbaa !6
  %concat5 = call i64 @__vela_string_concat(i64 %cmd4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !59
  store i64 %concat5, ptr %cmd, align 8, !dbg !59, !tbaa !6
  %spec6 = load i64, ptr %spec, align 8, !dbg !59, !tbaa !6
  %s.ptr = inttoptr i64 %spec6 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !59
  %base_args = load i64, ptr %field, align 8, !dbg !59
  %call7 = call i64 @len(i64 %base_args), !dbg !59
  %gt = icmp sgt i64 %call7, 0, !dbg !59
  %gt.i64 = zext i1 %gt to i64, !dbg !59
  %cond = trunc i64 %gt.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %spec8 = load i64, ptr %spec, align 8, !dbg !60, !tbaa !6
  %s.ptr9 = inttoptr i64 %spec8 to ptr, !dbg !60
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !60
  %base_args11 = load i64, ptr %field10, align 8, !dbg !60
  %base_args12 = alloca i64, align 8, !dbg !60
  store i64 %base_args11, ptr %base_args12, align 8, !dbg !60
    #dbg_declare(ptr %base_args12, !50, !DIExpression(), !61)
  %cmd13 = load i64, ptr %cmd, align 8, !dbg !62, !tbaa !6
  %concat14 = call i64 @__vela_string_concat(i64 %cmd13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !62
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 %base_args11), !dbg !62
  store i64 %concat15, ptr %cmd, align 8, !dbg !62, !tbaa !6
  br label %merge, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat15, %then ], [ 0, %else ], !dbg !62
  %linker_script16 = load i64, ptr %linker_script, align 8, !dbg !62, !tbaa !6
  %call17 = call i64 @len(i64 %linker_script16), !dbg !62
  %gt18 = icmp sgt i64 %call17, 0, !dbg !62
  %gt.i6419 = zext i1 %gt18 to i64, !dbg !62
  %cond20 = trunc i64 %gt.i6419 to i1, !dbg !62
  br i1 %cond20, label %then21, label %else22, !dbg !62

then21:                                           ; preds = %merge
  %linker_script24 = load i64, ptr %linker_script, align 8, !dbg !63, !tbaa !6
  %call25 = call i64 @link_quote_path(i64 %linker_script24), !dbg !63
  %quoted_script = alloca i64, align 8, !dbg !63
  store i64 %call25, ptr %quoted_script, align 8, !dbg !63
    #dbg_declare(ptr %quoted_script, !51, !DIExpression(), !64)
  %cmd26 = load i64, ptr %cmd, align 8, !dbg !65, !tbaa !6
  %concat27 = call i64 @__vela_string_concat(i64 %cmd26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !65
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 %call25), !dbg !65
  store i64 %concat28, ptr %cmd, align 8, !dbg !65, !tbaa !6
  br label %merge23, !dbg !65

else22:                                           ; preds = %merge
  br label %merge23, !dbg !65

merge23:                                          ; preds = %else22, %then21
  %ifval29 = phi i64 [ %concat28, %then21 ], [ 0, %else22 ], !dbg !65
  %output_elf30 = load i64, ptr %output_elf, align 8, !dbg !66, !tbaa !6
  %call31 = call i64 @link_quote_path(i64 %output_elf30), !dbg !66
  %quoted_output = alloca i64, align 8, !dbg !66
  store i64 %call31, ptr %quoted_output, align 8, !dbg !66
    #dbg_declare(ptr %quoted_output, !52, !DIExpression(), !67)
  %cmd32 = load i64, ptr %cmd, align 8, !dbg !68, !tbaa !6
  %concat33 = call i64 @__vela_string_concat(i64 %cmd32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !68
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 %call31), !dbg !68
  store i64 %concat34, ptr %cmd, align 8, !dbg !68, !tbaa !6
  %input_objs35 = load i64, ptr %input_objs, align 8, !dbg !69, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %input_objs35), !dbg !69
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69
  br label %for.cond, !dbg !69

for.cond:                                         ; preds = %for.inc, %merge23
  %i36 = load i64, ptr %i, align 8, !dbg !69
  %cmp = icmp slt i64 %i36, %tlen, !dbg !69
  br i1 %cmp, label %for.body, label %for.end, !dbg !69

for.body:                                         ; preds = %for.cond
  %input_objs37 = load i64, ptr %input_objs, align 8, !dbg !70, !tbaa !6
  %i38 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %input_objs37, i64 %i38), !dbg !70
  %call39 = call i64 @link_quote_path(i64 %tget), !dbg !70
  %quoted_input = alloca i64, align 8, !dbg !70
  store i64 %call39, ptr %quoted_input, align 8, !dbg !70
    #dbg_declare(ptr %quoted_input, !53, !DIExpression(), !71)
  %cmd40 = load i64, ptr %cmd, align 8, !dbg !72, !tbaa !6
  %concat41 = call i64 @__vela_string_concat(i64 %cmd40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !72
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 %call39), !dbg !72
  store i64 %concat42, ptr %cmd, align 8, !dbg !72, !tbaa !6
  br label %for.inc, !dbg !72

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !72
  %i.next = add i64 %i.cur, 1, !dbg !72
  store i64 %i.next, ptr %i, align 8, !dbg !72
  br label %for.cond, !dbg !72

for.end:                                          ; preds = %for.cond
  %cmd43 = load i64, ptr %cmd, align 8, !dbg !73, !tbaa !6
  ret i64 %cmd43, !dbg !73
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @link_decode_system_status(i64 %0) !dbg !74 {
entry:
  %status = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %status, align 8, !dbg !73
  %status1 = load i64, ptr %status, align 8, !dbg !73, !tbaa !6
  %lt = icmp slt i64 %status1, 0, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i64 1, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !79, !tbaa !6
  %div = sdiv i64 %status2, 256, !dbg !79
  %exit_code = alloca i64, align 8, !dbg !79
  store i64 %div, ptr %exit_code, align 8, !dbg !79
    #dbg_declare(ptr %exit_code, !76, !DIExpression(), !80)
  %gt = icmp sgt i64 %div, 0, !dbg !79
  %gt.i64 = zext i1 %gt to i64, !dbg !79
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !79
  br i1 %cond3, label %then4, label %else5, !dbg !79

then4:                                            ; preds = %merge
  ret i64 %div, !dbg !81

else5:                                            ; preds = %merge
  br label %merge6, !dbg !81

merge6:                                           ; preds = %else5
  %status7 = load i64, ptr %status, align 8, !dbg !82, !tbaa !6
  %rem = srem i64 %status7, 128, !dbg !82
  %signal_code = alloca i64, align 8, !dbg !82
  store i64 %rem, ptr %signal_code, align 8, !dbg !82
    #dbg_declare(ptr %signal_code, !77, !DIExpression(), !83)
  %gt8 = icmp sgt i64 %rem, 0, !dbg !82
  %gt.i649 = zext i1 %gt8 to i64, !dbg !82
  %cond10 = trunc i64 %gt.i649 to i1, !dbg !82
  br i1 %cond10, label %then11, label %else12, !dbg !82

then11:                                           ; preds = %merge6
  %add = add i64 128, %rem, !dbg !84
  ret i64 %add, !dbg !84

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !84

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !85
}

define i64 @link_invoke(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !86 {
entry:
  %target_triple = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %target_triple, align 8, !dbg !85
  %output_elf = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %output_elf, align 8, !dbg !85
  %input_objs = alloca i64, align 8, !dbg !85
  store i64 %2, ptr %input_objs, align 8, !dbg !85
  %linker_script = alloca i64, align 8, !dbg !85
  store i64 %3, ptr %linker_script, align 8, !dbg !85
  %output_elf1 = load i64, ptr %output_elf, align 8, !dbg !85, !tbaa !6
  %call = call i64 @link_validate_path(i64 %output_elf1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !85
  %not.cmp = icmp eq i64 %call, 0, !dbg !85
  %not = zext i1 %not.cmp to i64, !dbg !85
  %cond = trunc i64 %not to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %entry
  ret i64 1, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %linker_script2 = load i64, ptr %linker_script, align 8, !dbg !92, !tbaa !6
  %call3 = call i64 @len(i64 %linker_script2), !dbg !92
  %gt = icmp sgt i64 %call3, 0, !dbg !92
  %gt.i64 = zext i1 %gt to i64, !dbg !92
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !92
  br i1 %cond4, label %then5, label %else6, !dbg !92

then5:                                            ; preds = %merge
  %linker_script8 = load i64, ptr %linker_script, align 8, !dbg !92, !tbaa !6
  %call9 = call i64 @link_validate_path(i64 %linker_script8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !92
  %not.cmp10 = icmp eq i64 %call9, 0, !dbg !92
  %not11 = zext i1 %not.cmp10 to i64, !dbg !92
  %cond12 = trunc i64 %not11 to i1, !dbg !92
  br i1 %cond12, label %then13, label %else14, !dbg !92

else6:                                            ; preds = %merge
  br label %merge7, !dbg !93

merge7:                                           ; preds = %else6, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else6 ], !dbg !93
  %input_objs16 = load i64, ptr %input_objs, align 8, !dbg !93, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %input_objs16), !dbg !93
  %eq = icmp eq i64 %tlen, 0, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond17, label %then18, label %else19, !dbg !93

then13:                                           ; preds = %then5
  ret i64 1, !dbg !93

else14:                                           ; preds = %then5
  br label %merge15, !dbg !93

merge15:                                          ; preds = %else14
  br label %merge7, !dbg !93

then18:                                           ; preds = %merge7
  %call21 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !93
  ret i64 1, !dbg !94

else19:                                           ; preds = %merge7
  br label %merge20, !dbg !94

merge20:                                          ; preds = %else19
  %input_objs22 = load i64, ptr %input_objs, align 8, !dbg !95, !tbaa !6
  %tlen23 = call i64 @__typed_list_len(i64 %input_objs22), !dbg !95
  %i = alloca i64, align 8, !dbg !95
  store i64 0, ptr %i, align 8, !dbg !95
  br label %for.cond, !dbg !95

for.cond:                                         ; preds = %for.inc, %merge20
  %i24 = load i64, ptr %i, align 8, !dbg !95
  %cmp = icmp slt i64 %i24, %tlen23, !dbg !95
  br i1 %cmp, label %for.body, label %for.end, !dbg !95

for.body:                                         ; preds = %for.cond
  %input_objs25 = load i64, ptr %input_objs, align 8, !dbg !95, !tbaa !6
  %i26 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %input_objs25, i64 %i26), !dbg !95
  %call27 = call i64 @link_validate_path(i64 %tget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !95
  %not.cmp28 = icmp eq i64 %call27, 0, !dbg !95
  %not29 = zext i1 %not.cmp28 to i64, !dbg !95
  %cond30 = trunc i64 %not29 to i1, !dbg !95
  br i1 %cond30, label %then31, label %else32, !dbg !95

for.inc:                                          ; preds = %merge33
  %i.cur = load i64, ptr %i, align 8, !dbg !96
  %i.next = add i64 %i.cur, 1, !dbg !96
  store i64 %i.next, ptr %i, align 8, !dbg !96
  br label %for.cond, !dbg !96

for.end:                                          ; preds = %for.cond
  %target_triple34 = load i64, ptr %target_triple, align 8, !dbg !97, !tbaa !6
  %call35 = call i64 @link_spec_for_target(i64 %target_triple34), !dbg !97
  %spec = alloca i64, align 8, !dbg !97
  store i64 %call35, ptr %spec, align 8, !dbg !97
    #dbg_declare(ptr %spec, !88, !DIExpression(), !98)
  %s.ptr = inttoptr i64 %call35 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !97
  %primary = load i64, ptr %field, align 8, !dbg !97
  %call36 = call i64 @str_eq(i64 %primary, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !97
  %cond37 = trunc i64 %call36 to i1, !dbg !97
  br i1 %cond37, label %then38, label %else39, !dbg !97

then31:                                           ; preds = %for.body
  ret i64 1, !dbg !96

else32:                                           ; preds = %for.body
  br label %merge33, !dbg !96

merge33:                                          ; preds = %else32
  br label %for.inc, !dbg !96

then38:                                           ; preds = %for.end
  %target_triple41 = load i64, ptr %target_triple, align 8, !dbg !99, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %target_triple41), !dbg !99
  %msg = alloca i64, align 8, !dbg !99
  store i64 %concat, ptr %msg, align 8, !dbg !99
    #dbg_declare(ptr %msg, !89, !DIExpression(), !100)
  %call42 = call i64 @eprintln(i64 %concat), !dbg !99
  ret i64 1, !dbg !101

else39:                                           ; preds = %for.end
  br label %merge40, !dbg !101

merge40:                                          ; preds = %else39
  %target_triple43 = load i64, ptr %target_triple, align 8, !dbg !102, !tbaa !6
  %output_elf44 = load i64, ptr %output_elf, align 8, !dbg !102, !tbaa !6
  %input_objs45 = load i64, ptr %input_objs, align 8, !dbg !102, !tbaa !6
  %linker_script46 = load i64, ptr %linker_script, align 8, !dbg !102, !tbaa !6
  %call47 = call i64 @link_build_command(i64 %call35, i64 %target_triple43, i64 %output_elf44, i64 %input_objs45, i64 %linker_script46), !dbg !102
  %cmd = alloca i64, align 8, !dbg !102
  store i64 %call47, ptr %cmd, align 8, !dbg !102
    #dbg_declare(ptr %cmd, !90, !DIExpression(), !103)
  %call48 = call i64 @__libc_system(i64 %call47), !dbg !104
  %raw_status = alloca i64, align 8, !dbg !104
  store i64 %call48, ptr %raw_status, align 8, !dbg !104
    #dbg_declare(ptr %raw_status, !91, !DIExpression(), !105)
  %call49 = call i64 @link_decode_system_status(i64 %call48), !dbg !106
  ret i64 %call49, !dbg !106
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/link.vl", directory: ".")
!2 = distinct !DISubprogram(name: "link_make_spec", linkageName: "link_make_spec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 17, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "link_spec_for_target", linkageName: "link_spec_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 26, column: 9, scope: !10)
!12 = !DILocation(line: 29, column: 9, scope: !10)
!13 = !DILocation(line: 32, column: 9, scope: !10)
!14 = !DILocation(line: 35, column: 9, scope: !10)
!15 = !DILocation(line: 38, column: 9, scope: !10)
!16 = !DILocation(line: 41, column: 9, scope: !10)
!17 = !DILocation(line: 43, column: 5, scope: !10)
!18 = distinct !DISubprogram(name: "link_path_has_single_quote", linkageName: "link_path_has_single_quote", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 47, column: 5, scope: !18)
!20 = !DILocation(line: 49, column: 13, scope: !18)
!21 = !DILocation(line: 52, column: 5, scope: !18)
!22 = distinct !DISubprogram(name: "link_validate_path", linkageName: "link_validate_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !26}
!24 = !DILocalVariable(name: "msg", scope: !22, file: !1, line: 57, type: !25)
!25 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!26 = !DILocalVariable(name: "msg", scope: !22, file: !1, line: 62, type: !25)
!27 = !DILocation(line: 57, column: 9, scope: !22)
!28 = !DILocation(line: 57, scope: !22)
!29 = !DILocation(line: 59, column: 9, scope: !22)
!30 = !DILocation(line: 62, column: 9, scope: !22)
!31 = !DILocation(line: 62, scope: !22)
!32 = !DILocation(line: 64, column: 9, scope: !22)
!33 = !DILocation(line: 66, column: 5, scope: !22)
!34 = distinct !DISubprogram(name: "link_quote_path", linkageName: "link_quote_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 70, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "link_build_detect_cmd", linkageName: "link_build_detect_cmd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "primary", scope: !36, file: !1, line: 74, type: !25)
!39 = !DILocalVariable(name: "alternate", scope: !36, file: !1, line: 81, type: !25)
!40 = !DILocation(line: 74, column: 5, scope: !36)
!41 = !DILocation(line: 74, scope: !36)
!42 = !DILocation(line: 79, column: 9, scope: !36)
!43 = !DILocation(line: 81, column: 5, scope: !36)
!44 = !DILocation(line: 81, scope: !36)
!45 = !DILocation(line: 85, column: 5, scope: !36)
!46 = distinct !DISubprogram(name: "link_build_command", linkageName: "link_build_command", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50, !51, !52, !53}
!48 = !DILocalVariable(name: "cmd", scope: !46, file: !1, line: 89, type: !25)
!49 = !DILocalVariable(name: "detect", scope: !46, file: !1, line: 90, type: !25)
!50 = !DILocalVariable(name: "base_args", scope: !46, file: !1, line: 94, type: !25)
!51 = !DILocalVariable(name: "quoted_script", scope: !46, file: !1, line: 98, type: !25)
!52 = !DILocalVariable(name: "quoted_output", scope: !46, file: !1, line: 101, type: !25)
!53 = !DILocalVariable(name: "quoted_input", scope: !46, file: !1, line: 104, type: !25)
!54 = !DILocation(line: 89, column: 5, scope: !46)
!55 = !DILocation(line: 89, scope: !46)
!56 = !DILocation(line: 90, column: 5, scope: !46)
!57 = !DILocation(line: 90, scope: !46)
!58 = !DILocation(line: 91, column: 9, scope: !46)
!59 = !DILocation(line: 92, column: 9, scope: !46)
!60 = !DILocation(line: 94, column: 9, scope: !46)
!61 = !DILocation(line: 94, scope: !46)
!62 = !DILocation(line: 95, column: 13, scope: !46)
!63 = !DILocation(line: 98, column: 9, scope: !46)
!64 = !DILocation(line: 98, scope: !46)
!65 = !DILocation(line: 99, column: 13, scope: !46)
!66 = !DILocation(line: 101, column: 5, scope: !46)
!67 = !DILocation(line: 101, scope: !46)
!68 = !DILocation(line: 102, column: 9, scope: !46)
!69 = !DILocation(line: 103, column: 5, scope: !46)
!70 = !DILocation(line: 104, column: 9, scope: !46)
!71 = !DILocation(line: 104, scope: !46)
!72 = !DILocation(line: 105, column: 13, scope: !46)
!73 = !DILocation(line: 107, column: 5, scope: !46)
!74 = distinct !DISubprogram(name: "link_decode_system_status", linkageName: "link_decode_system_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77}
!76 = !DILocalVariable(name: "exit_code", scope: !74, file: !1, line: 114, type: !25)
!77 = !DILocalVariable(name: "signal_code", scope: !74, file: !1, line: 118, type: !25)
!78 = !DILocation(line: 112, column: 9, scope: !74)
!79 = !DILocation(line: 114, column: 5, scope: !74)
!80 = !DILocation(line: 114, scope: !74)
!81 = !DILocation(line: 116, column: 9, scope: !74)
!82 = !DILocation(line: 118, column: 5, scope: !74)
!83 = !DILocation(line: 118, scope: !74)
!84 = !DILocation(line: 120, column: 9, scope: !74)
!85 = !DILocation(line: 122, column: 5, scope: !74)
!86 = distinct !DISubprogram(name: "link_invoke", linkageName: "link_invoke", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90, !91}
!88 = !DILocalVariable(name: "spec", scope: !86, file: !1, line: 144, type: !25)
!89 = !DILocalVariable(name: "msg", scope: !86, file: !1, line: 146, type: !25)
!90 = !DILocalVariable(name: "cmd", scope: !86, file: !1, line: 151, type: !25)
!91 = !DILocalVariable(name: "raw_status", scope: !86, file: !1, line: 152, type: !25)
!92 = !DILocation(line: 127, column: 9, scope: !86)
!93 = !DILocation(line: 131, column: 13, scope: !86)
!94 = !DILocation(line: 136, column: 9, scope: !86)
!95 = !DILocation(line: 138, column: 5, scope: !86)
!96 = !DILocation(line: 140, column: 13, scope: !86)
!97 = !DILocation(line: 144, column: 5, scope: !86)
!98 = !DILocation(line: 144, scope: !86)
!99 = !DILocation(line: 146, column: 9, scope: !86)
!100 = !DILocation(line: 146, scope: !86)
!101 = !DILocation(line: 148, column: 9, scope: !86)
!102 = !DILocation(line: 151, column: 5, scope: !86)
!103 = !DILocation(line: 151, scope: !86)
!104 = !DILocation(line: 152, column: 5, scope: !86)
!105 = !DILocation(line: 152, scope: !86)
!106 = !DILocation(line: 153, column: 5, scope: !86)

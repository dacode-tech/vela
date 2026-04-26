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

declare i32 @__libc_system(ptr)

declare void @eprintln(ptr)

define i64 @LinkerSpec.__field_get_primary(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %primary = load i64, ptr %f.ptr, align 8
  ret i64 %primary
}

define i64 @LinkerSpec.__field_set_primary(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LinkerSpec.__field_get_alternate(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %alternate = load i64, ptr %f.ptr, align 8
  ret i64 %alternate
}

define i64 @LinkerSpec.__field_set_alternate(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LinkerSpec.__field_get_base_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %base_args = load i64, ptr %f.ptr, align 8
  ret i64 %base_args
}

define i64 @LinkerSpec.__field_set_base_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal ptr @link_make_spec(ptr %0, ptr %1, ptr %2) !dbg !2 {
entry:
  %primary = alloca ptr, align 8
  store ptr %0, ptr %primary, align 8
  %alternate = alloca ptr, align 8
  store ptr %1, ptr %alternate, align 8
  %base_args = alloca ptr, align 8
  store ptr %2, ptr %base_args, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %primary1 = load ptr, ptr %primary, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %primary1 to i64, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %v.i64, ptr %field, align 8, !dbg !5
  %alternate2 = load ptr, ptr %alternate, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %alternate2 to i64, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %v.i643, ptr %field4, align 8, !dbg !5
  %base_args5 = load ptr, ptr %base_args, align 8, !dbg !5
  %v.i646 = ptrtoint ptr %base_args5 to i64, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %v.i646, ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define internal ptr @link_spec_for_target(ptr %0) !dbg !6 {
entry:
  %target_triple = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %target_triple, align 8, !dbg !5
  %target_triple1 = load ptr, ptr %target_triple, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %target_triple1 to i64, !dbg !5
  %call = call i64 @starts_with(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !5
  %cond = trunc i64 %call to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %call2 = call ptr @link_make_spec(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !7
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !7
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7

else:                                             ; preds = %entry
  br label %merge, !dbg !7

merge:                                            ; preds = %else
  %target_triple3 = load ptr, ptr %target_triple, align 8, !dbg !7
  %v.i644 = ptrtoint ptr %target_triple3 to i64, !dbg !7
  %call5 = call i64 @starts_with(i64 %v.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !7
  %cond6 = trunc i64 %call5 to i1, !dbg !7
  br i1 %cond6, label %then7, label %else8, !dbg !7

then7:                                            ; preds = %merge
  %call10 = call ptr @link_make_spec(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !8
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !8
  %ret.ptr12 = inttoptr i64 %r.nat11 to ptr, !dbg !8
  ret ptr %ret.ptr12, !dbg !8

else8:                                            ; preds = %merge
  br label %merge9, !dbg !8

merge9:                                           ; preds = %else8
  %target_triple13 = load ptr, ptr %target_triple, align 8, !dbg !8
  %v.i6414 = ptrtoint ptr %target_triple13 to i64, !dbg !8
  %call15 = call i64 @starts_with(i64 %v.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !8
  %cond16 = trunc i64 %call15 to i1, !dbg !8
  br i1 %cond16, label %then17, label %else18, !dbg !8

then17:                                           ; preds = %merge9
  %call20 = call ptr @link_make_spec(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !9
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !9
  %ret.ptr22 = inttoptr i64 %r.nat21 to ptr, !dbg !9
  ret ptr %ret.ptr22, !dbg !9

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !9

merge19:                                          ; preds = %else18
  %target_triple23 = load ptr, ptr %target_triple, align 8, !dbg !9
  %v.i6424 = ptrtoint ptr %target_triple23 to i64, !dbg !9
  %call25 = call i64 @starts_with(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !9
  %cond26 = trunc i64 %call25 to i1, !dbg !9
  br i1 %cond26, label %then27, label %else28, !dbg !9

then27:                                           ; preds = %merge19
  %call30 = call ptr @link_make_spec(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !10
  %r.nat31 = ptrtoint ptr %call30 to i64, !dbg !10
  %ret.ptr32 = inttoptr i64 %r.nat31 to ptr, !dbg !10
  ret ptr %ret.ptr32, !dbg !10

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !10

merge29:                                          ; preds = %else28
  %target_triple33 = load ptr, ptr %target_triple, align 8, !dbg !10
  %v.i6434 = ptrtoint ptr %target_triple33 to i64, !dbg !10
  %call35 = call i64 @starts_with(i64 %v.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !10
  %cond36 = trunc i64 %call35 to i1, !dbg !10
  br i1 %cond36, label %then37, label %else38, !dbg !10

then37:                                           ; preds = %merge29
  %call40 = call ptr @link_make_spec(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !11
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !11
  %ret.ptr42 = inttoptr i64 %r.nat41 to ptr, !dbg !11
  ret ptr %ret.ptr42, !dbg !11

else38:                                           ; preds = %merge29
  br label %merge39, !dbg !11

merge39:                                          ; preds = %else38
  %target_triple43 = load ptr, ptr %target_triple, align 8, !dbg !11
  %v.i6444 = ptrtoint ptr %target_triple43 to i64, !dbg !11
  %call45 = call i64 @str_eq(i64 %v.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !11
  %cond46 = trunc i64 %call45 to i1, !dbg !11
  br i1 %cond46, label %then47, label %else48, !dbg !11

then47:                                           ; preds = %merge39
  %call50 = call ptr @link_make_spec(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !12
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !12
  %ret.ptr52 = inttoptr i64 %r.nat51 to ptr, !dbg !12
  ret ptr %ret.ptr52, !dbg !12

else48:                                           ; preds = %merge39
  br label %merge49, !dbg !12

merge49:                                          ; preds = %else48
  %call53 = call ptr @link_make_spec(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !13
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !13
  %ret.ptr55 = inttoptr i64 %r.nat54 to ptr, !dbg !13
  ret ptr %ret.ptr55, !dbg !13
}

declare i64 @starts_with(i64, i64)

declare i64 @str_eq(ptr, ptr)

define internal i1 @link_path_has_single_quote(ptr %0) !dbg !14 {
entry:
  %path = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %path, align 8, !dbg !13
  %path1 = load ptr, ptr %path, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !15
  %call = call i64 @len(i64 %v.i64), !dbg !15
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15
  br label %for.cond, !dbg !15

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !15
  %cmp = icmp slt i64 %i2, %call, !dbg !15
  br i1 %cmp, label %for.body, label %for.end, !dbg !15

for.body:                                         ; preds = %for.cond
  %path3 = load ptr, ptr %path, align 8, !dbg !15
  %v.i644 = ptrtoint ptr %path3 to i64, !dbg !15
  %i5 = load i64, ptr %i, align 8, !dbg !15
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !15
  %eq = icmp eq i64 %chr, 39, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !16
  %i.next = add i64 %i.cur, 1, !dbg !16
  store i64 %i.next, ptr %i, align 8, !dbg !16
  br label %for.cond, !dbg !16

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !17

then:                                             ; preds = %for.body
  ret i1 true, !dbg !16

else:                                             ; preds = %for.body
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  br label %for.inc, !dbg !16
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i1 @link_validate_path(ptr %0, ptr %1) !dbg !18 {
entry:
  %path = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %path, align 8, !dbg !17
  %kind = alloca ptr, align 8, !dbg !17
  store ptr %1, ptr %kind, align 8, !dbg !17
  %path1 = load ptr, ptr %path, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !17
  %call = call i64 @len(i64 %v.i64), !dbg !17
  %eq = icmp eq i64 %call, 0, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  %kind2 = load ptr, ptr %kind, align 8, !dbg !23
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %kind2), !dbg !23
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !23
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !23
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !23
  %msg = alloca i64, align 8, !dbg !23
  store i64 %concat.i644, ptr %msg, align 8, !dbg !23
    #dbg_declare(ptr %msg, !20, !DIExpression(), !24)
  %a.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !23
  call void @eprintln(ptr %a.ptr), !dbg !23
  ret i1 false, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %path5 = load ptr, ptr %path, align 8, !dbg !25
  %v.i646 = ptrtoint ptr %path5 to i64, !dbg !25
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !25
  %call8 = call i1 @link_path_has_single_quote(ptr %a.ptr7), !dbg !25
  %p.nat = zext i1 %call8 to i64, !dbg !25
  %cond9 = trunc i64 %p.nat to i1, !dbg !25
  br i1 %cond9, label %then10, label %else11, !dbg !25

then10:                                           ; preds = %merge
  %kind13 = load ptr, ptr %kind, align 8, !dbg !26
  %concat14 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %kind13), !dbg !26
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !26
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !26
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !26
  %path18 = load ptr, ptr %path, align 8, !dbg !26
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6417, ptr %path18), !dbg !26
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !26
  %msg21 = alloca i64, align 8, !dbg !26
  store i64 %concat.i6420, ptr %msg21, align 8, !dbg !26
    #dbg_declare(ptr %msg21, !22, !DIExpression(), !27)
  %a.ptr22 = inttoptr i64 %concat.i6420 to ptr, !dbg !26
  call void @eprintln(ptr %a.ptr22), !dbg !26
  ret i1 false, !dbg !28

else11:                                           ; preds = %merge
  br label %merge12, !dbg !28

merge12:                                          ; preds = %else11
  ret i1 true, !dbg !29
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @link_quote_path(ptr %0) !dbg !30 {
entry:
  %path = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %path, align 8, !dbg !29
  %path1 = load ptr, ptr %path, align 8, !dbg !31
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %path1), !dbg !31
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !31
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !31
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !31
  %ret.ptr = inttoptr i64 %concat.i643 to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31
}

define internal ptr @link_build_detect_cmd(ptr %0, ptr %1) !dbg !32 {
entry:
  %spec = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %spec, align 8, !dbg !31
  %target_triple = alloca ptr, align 8, !dbg !31
  store ptr %1, ptr %target_triple, align 8, !dbg !31
  %spec1 = load ptr, ptr %spec, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %spec1 to i64, !dbg !36
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !36
  %primary = load i64, ptr %field, align 8, !dbg !36
  %primary2 = alloca i64, align 8, !dbg !36
  store i64 %primary, ptr %primary2, align 8, !dbg !36
    #dbg_declare(ptr %primary2, !34, !DIExpression(), !37)
  %spec3 = load ptr, ptr %spec, align 8, !dbg !36
  %v.i644 = ptrtoint ptr %spec3 to i64, !dbg !36
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !36
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !36
  %alternate = load i64, ptr %field6, align 8, !dbg !36
  %call = call i64 @str_eq(i64 %alternate, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !36
  %cond = trunc i64 %call to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %primary), !dbg !38
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !38
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [82 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !38
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !38
  %target_triple9 = load ptr, ptr %target_triple, align 8, !dbg !38
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i648, ptr %target_triple9), !dbg !38
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !38
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !38
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !38
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %primary), !dbg !38
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !38
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !38
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !38
  %ret.ptr = inttoptr i64 %concat.i6417 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %spec18 = load ptr, ptr %spec, align 8, !dbg !39
  %v.i6419 = ptrtoint ptr %spec18 to i64, !dbg !39
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !39
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !39
  %alternate22 = load i64, ptr %field21, align 8, !dbg !39
  %alternate23 = alloca i64, align 8, !dbg !39
  store i64 %alternate22, ptr %alternate23, align 8, !dbg !39
    #dbg_declare(ptr %alternate23, !35, !DIExpression(), !40)
  %concat24 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %primary), !dbg !41
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !41
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !41
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !41
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %alternate22), !dbg !41
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !41
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [82 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !41
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !41
  %target_triple32 = load ptr, ptr %target_triple, align 8, !dbg !41
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6431, ptr %target_triple32), !dbg !41
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !41
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !41
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !41
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 %primary), !dbg !41
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !41
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !41
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !41
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 %alternate22), !dbg !41
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !41
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !41
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !41
  %ret.ptr45 = inttoptr i64 %concat.i6444 to ptr, !dbg !41
  ret ptr %ret.ptr45, !dbg !41
}

define internal ptr @link_build_command(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4) !dbg !42 {
entry:
  %spec = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %spec, align 8, !dbg !41
  %target_triple = alloca ptr, align 8, !dbg !41
  store ptr %1, ptr %target_triple, align 8, !dbg !41
  %output_elf = alloca ptr, align 8, !dbg !41
  store ptr %2, ptr %output_elf, align 8, !dbg !41
  %input_objs = alloca ptr, align 8, !dbg !41
  store ptr %3, ptr %input_objs, align 8, !dbg !41
  %linker_script = alloca ptr, align 8, !dbg !41
  store ptr %4, ptr %linker_script, align 8, !dbg !41
  %cmd = alloca ptr, align 8, !dbg !50
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %cmd, align 8, !dbg !50
    #dbg_declare(ptr %cmd, !44, !DIExpression(), !51)
  %spec1 = load ptr, ptr %spec, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %spec1 to i64, !dbg !52
  %target_triple2 = load ptr, ptr %target_triple, align 8, !dbg !52
  %v.i643 = ptrtoint ptr %target_triple2 to i64, !dbg !52
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !52
  %call = call ptr @link_build_detect_cmd(ptr %a.ptr, ptr %a.ptr4), !dbg !52
  %r.nat = ptrtoint ptr %call to i64, !dbg !52
  %detect = alloca i64, align 8, !dbg !52
  store i64 %r.nat, ptr %detect, align 8, !dbg !52
    #dbg_declare(ptr %detect, !45, !DIExpression(), !53)
  %cmd5 = load ptr, ptr %cmd, align 8, !dbg !54
  %concat = call ptr @__vela_string_concat(ptr %cmd5, i64 %r.nat), !dbg !54
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !54
  store i64 %concat.i64, ptr %cmd, align 8, !dbg !54
  %cmd6 = load ptr, ptr %cmd, align 8, !dbg !55
  %concat7 = call ptr @__vela_string_concat(ptr %cmd6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !55
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !55
  store i64 %concat.i648, ptr %cmd, align 8, !dbg !55
  %spec9 = load ptr, ptr %spec, align 8, !dbg !55
  %v.i6410 = ptrtoint ptr %spec9 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i6410 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !55
  %base_args = load i64, ptr %field, align 8, !dbg !55
  %call11 = call i64 @len(i64 %base_args), !dbg !55
  %gt = icmp sgt i64 %call11, 0, !dbg !55
  %gt.i64 = zext i1 %gt to i64, !dbg !55
  %cond = trunc i64 %gt.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  %spec12 = load ptr, ptr %spec, align 8, !dbg !56
  %v.i6413 = ptrtoint ptr %spec12 to i64, !dbg !56
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !56
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !56
  %base_args16 = load i64, ptr %field15, align 8, !dbg !56
  %base_args17 = alloca i64, align 8, !dbg !56
  store i64 %base_args16, ptr %base_args17, align 8, !dbg !56
    #dbg_declare(ptr %base_args17, !46, !DIExpression(), !57)
  %cmd18 = load ptr, ptr %cmd, align 8, !dbg !58
  %concat19 = call ptr @__vela_string_concat(ptr %cmd18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !58
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !58
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %base_args16), !dbg !58
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !58
  store i64 %concat.i6422, ptr %cmd, align 8, !dbg !58
  br label %merge, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6422, %then ], [ 0, %else ], !dbg !58
  %linker_script23 = load ptr, ptr %linker_script, align 8, !dbg !58
  %v.i6424 = ptrtoint ptr %linker_script23 to i64, !dbg !58
  %call25 = call i64 @len(i64 %v.i6424), !dbg !58
  %gt26 = icmp sgt i64 %call25, 0, !dbg !58
  %gt.i6427 = zext i1 %gt26 to i64, !dbg !58
  %cond28 = trunc i64 %gt.i6427 to i1, !dbg !58
  br i1 %cond28, label %then29, label %else30, !dbg !58

then29:                                           ; preds = %merge
  %linker_script32 = load ptr, ptr %linker_script, align 8, !dbg !59
  %v.i6433 = ptrtoint ptr %linker_script32 to i64, !dbg !59
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !59
  %call35 = call ptr @link_quote_path(ptr %a.ptr34), !dbg !59
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !59
  %quoted_script = alloca i64, align 8, !dbg !59
  store i64 %r.nat36, ptr %quoted_script, align 8, !dbg !59
    #dbg_declare(ptr %quoted_script, !47, !DIExpression(), !60)
  %cmd37 = load ptr, ptr %cmd, align 8, !dbg !61
  %concat38 = call ptr @__vela_string_concat(ptr %cmd37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !61
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !61
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 %r.nat36), !dbg !61
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !61
  store i64 %concat.i6441, ptr %cmd, align 8, !dbg !61
  br label %merge31, !dbg !61

else30:                                           ; preds = %merge
  br label %merge31, !dbg !61

merge31:                                          ; preds = %else30, %then29
  %ifval42 = phi i64 [ %concat.i6441, %then29 ], [ 0, %else30 ], !dbg !61
  %output_elf43 = load ptr, ptr %output_elf, align 8, !dbg !62
  %v.i6444 = ptrtoint ptr %output_elf43 to i64, !dbg !62
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !62
  %call46 = call ptr @link_quote_path(ptr %a.ptr45), !dbg !62
  %r.nat47 = ptrtoint ptr %call46 to i64, !dbg !62
  %quoted_output = alloca i64, align 8, !dbg !62
  store i64 %r.nat47, ptr %quoted_output, align 8, !dbg !62
    #dbg_declare(ptr %quoted_output, !48, !DIExpression(), !63)
  %cmd48 = load ptr, ptr %cmd, align 8, !dbg !64
  %concat49 = call ptr @__vela_string_concat(ptr %cmd48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !64
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !64
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 %r.nat47), !dbg !64
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !64
  store i64 %concat.i6452, ptr %cmd, align 8, !dbg !64
  %input_objs53 = load i64, ptr %input_objs, align 8, !dbg !65
  %call54 = call i64 @List.len(i64 %input_objs53), !dbg !65
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
  br label %for.cond, !dbg !65

for.cond:                                         ; preds = %for.inc, %merge31
  %i55 = load i64, ptr %i, align 8, !dbg !65
  %cmp = icmp slt i64 %i55, %call54, !dbg !65
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %input_objs56 = load i64, ptr %input_objs, align 8, !dbg !66
  %i57 = load i64, ptr %i, align 8, !dbg !66
  %idx = call i64 @List.__index(i64 %input_objs56, i64 %i57), !dbg !66
  %a.ptr58 = inttoptr i64 %idx to ptr, !dbg !66
  %call59 = call ptr @link_quote_path(ptr %a.ptr58), !dbg !66
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !66
  %quoted_input = alloca i64, align 8, !dbg !66
  store i64 %r.nat60, ptr %quoted_input, align 8, !dbg !66
    #dbg_declare(ptr %quoted_input, !49, !DIExpression(), !67)
  %cmd61 = load ptr, ptr %cmd, align 8, !dbg !68
  %concat62 = call ptr @__vela_string_concat(ptr %cmd61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !68
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !68
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 %r.nat60), !dbg !68
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !68
  store i64 %concat.i6465, ptr %cmd, align 8, !dbg !68
  br label %for.inc, !dbg !68

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !68
  %i.next = add i64 %i.cur, 1, !dbg !68
  store i64 %i.next, ptr %i, align 8, !dbg !68
  br label %for.cond, !dbg !68

for.end:                                          ; preds = %for.cond
  %cmd66 = load ptr, ptr %cmd, align 8, !dbg !69
  %v.i6467 = ptrtoint ptr %cmd66 to i64, !dbg !69
  %ret.ptr = inttoptr i64 %v.i6467 to ptr, !dbg !69
  ret ptr %ret.ptr, !dbg !69
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i32 @link_decode_system_status(i32 %0) !dbg !70 {
entry:
  %status = alloca i64, align 8, !dbg !69
  %p.nat = sext i32 %0 to i64, !dbg !69
  store i64 %p.nat, ptr %status, align 8, !dbg !69
  %status1 = load i64, ptr %status, align 8, !dbg !69
  %lt = icmp slt i64 %status1, 0, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i32 1, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !75
  %div = sdiv i64 %status2, 256, !dbg !75
  %exit_code = alloca i64, align 8, !dbg !75
  store i64 %div, ptr %exit_code, align 8, !dbg !75
    #dbg_declare(ptr %exit_code, !72, !DIExpression(), !76)
  %gt = icmp sgt i64 %div, 0, !dbg !75
  %gt.i64 = zext i1 %gt to i64, !dbg !75
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !75
  br i1 %cond3, label %then4, label %else5, !dbg !75

then4:                                            ; preds = %merge
  %r.i32 = trunc i64 %div to i32, !dbg !77
  ret i32 %r.i32, !dbg !77

else5:                                            ; preds = %merge
  br label %merge6, !dbg !77

merge6:                                           ; preds = %else5
  %status7 = load i64, ptr %status, align 8, !dbg !78
  %rem = srem i64 %status7, 128, !dbg !78
  %signal_code = alloca i64, align 8, !dbg !78
  store i64 %rem, ptr %signal_code, align 8, !dbg !78
    #dbg_declare(ptr %signal_code, !73, !DIExpression(), !79)
  %gt8 = icmp sgt i64 %rem, 0, !dbg !78
  %gt.i649 = zext i1 %gt8 to i64, !dbg !78
  %cond10 = trunc i64 %gt.i649 to i1, !dbg !78
  br i1 %cond10, label %then11, label %else12, !dbg !78

then11:                                           ; preds = %merge6
  %add = add i64 128, %rem, !dbg !80
  %r.i3214 = trunc i64 %add to i32, !dbg !80
  ret i32 %r.i3214, !dbg !80

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !80

merge13:                                          ; preds = %else12
  ret i32 0, !dbg !81
}

define i32 @link_invoke(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !82 {
entry:
  %target_triple = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %target_triple, align 8, !dbg !81
  %output_elf = alloca ptr, align 8, !dbg !81
  store ptr %1, ptr %output_elf, align 8, !dbg !81
  %input_objs = alloca ptr, align 8, !dbg !81
  store ptr %2, ptr %input_objs, align 8, !dbg !81
  %linker_script = alloca ptr, align 8, !dbg !81
  store ptr %3, ptr %linker_script, align 8, !dbg !81
  %output_elf1 = load ptr, ptr %output_elf, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %output_elf1 to i64, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %call = call i1 @link_validate_path(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !81
  %p.nat = zext i1 %call to i64, !dbg !81
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !81
  %not = zext i1 %not.cmp to i64, !dbg !81
  %cond = trunc i64 %not to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i32 1, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %linker_script2 = load ptr, ptr %linker_script, align 8, !dbg !88
  %v.i643 = ptrtoint ptr %linker_script2 to i64, !dbg !88
  %call4 = call i64 @len(i64 %v.i643), !dbg !88
  %gt = icmp sgt i64 %call4, 0, !dbg !88
  %gt.i64 = zext i1 %gt to i64, !dbg !88
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !88
  br i1 %cond5, label %then6, label %else7, !dbg !88

then6:                                            ; preds = %merge
  %linker_script9 = load ptr, ptr %linker_script, align 8, !dbg !88
  %v.i6410 = ptrtoint ptr %linker_script9 to i64, !dbg !88
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !88
  %call12 = call i1 @link_validate_path(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %p.nat13 = zext i1 %call12 to i64, !dbg !88
  %not.cmp14 = icmp eq i64 %p.nat13, 0, !dbg !88
  %not15 = zext i1 %not.cmp14 to i64, !dbg !88
  %cond16 = trunc i64 %not15 to i1, !dbg !88
  br i1 %cond16, label %then17, label %else18, !dbg !88

else7:                                            ; preds = %merge
  br label %merge8, !dbg !89

merge8:                                           ; preds = %else7, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else7 ], !dbg !89
  %input_objs20 = load i64, ptr %input_objs, align 8, !dbg !89
  %call21 = call i64 @List.len(i64 %input_objs20), !dbg !89
  %eq = icmp eq i64 %call21, 0, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond22, label %then23, label %else24, !dbg !89

then17:                                           ; preds = %then6
  ret i32 1, !dbg !89

else18:                                           ; preds = %then6
  br label %merge19, !dbg !89

merge19:                                          ; preds = %else18
  br label %merge8, !dbg !89

then23:                                           ; preds = %merge8
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !89
  ret i32 1, !dbg !90

else24:                                           ; preds = %merge8
  br label %merge25, !dbg !90

merge25:                                          ; preds = %else24
  %input_objs26 = load i64, ptr %input_objs, align 8, !dbg !91
  %call27 = call i64 @List.len(i64 %input_objs26), !dbg !91
  %i = alloca i64, align 8, !dbg !91
  store i64 0, ptr %i, align 8, !dbg !91
  br label %for.cond, !dbg !91

for.cond:                                         ; preds = %for.inc, %merge25
  %i28 = load i64, ptr %i, align 8, !dbg !91
  %cmp = icmp slt i64 %i28, %call27, !dbg !91
  br i1 %cmp, label %for.body, label %for.end, !dbg !91

for.body:                                         ; preds = %for.cond
  %input_objs29 = load i64, ptr %input_objs, align 8, !dbg !91
  %i30 = load i64, ptr %i, align 8, !dbg !91
  %idx = call i64 @List.__index(i64 %input_objs29, i64 %i30), !dbg !91
  %a.ptr31 = inttoptr i64 %idx to ptr, !dbg !91
  %call32 = call i1 @link_validate_path(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !91
  %p.nat33 = zext i1 %call32 to i64, !dbg !91
  %not.cmp34 = icmp eq i64 %p.nat33, 0, !dbg !91
  %not35 = zext i1 %not.cmp34 to i64, !dbg !91
  %cond36 = trunc i64 %not35 to i1, !dbg !91
  br i1 %cond36, label %then37, label %else38, !dbg !91

for.inc:                                          ; preds = %merge39
  %i.cur = load i64, ptr %i, align 8, !dbg !92
  %i.next = add i64 %i.cur, 1, !dbg !92
  store i64 %i.next, ptr %i, align 8, !dbg !92
  br label %for.cond, !dbg !92

for.end:                                          ; preds = %for.cond
  %target_triple40 = load ptr, ptr %target_triple, align 8, !dbg !93
  %v.i6441 = ptrtoint ptr %target_triple40 to i64, !dbg !93
  %a.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !93
  %call43 = call ptr @link_spec_for_target(ptr %a.ptr42), !dbg !93
  %r.nat = ptrtoint ptr %call43 to i64, !dbg !93
  %spec = alloca i64, align 8, !dbg !93
  store i64 %r.nat, ptr %spec, align 8, !dbg !93
    #dbg_declare(ptr %spec, !84, !DIExpression(), !94)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !93
  %primary = load i64, ptr %field, align 8, !dbg !93
  %call44 = call i64 @str_eq(i64 %primary, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !93
  %cond45 = trunc i64 %call44 to i1, !dbg !93
  br i1 %cond45, label %then46, label %else47, !dbg !93

then37:                                           ; preds = %for.body
  ret i32 1, !dbg !92

else38:                                           ; preds = %for.body
  br label %merge39, !dbg !92

merge39:                                          ; preds = %else38
  br label %for.inc, !dbg !92

then46:                                           ; preds = %for.end
  %target_triple49 = load ptr, ptr %target_triple, align 8, !dbg !95
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %target_triple49), !dbg !95
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !95
  %msg = alloca i64, align 8, !dbg !95
  store i64 %concat.i64, ptr %msg, align 8, !dbg !95
    #dbg_declare(ptr %msg, !85, !DIExpression(), !96)
  %a.ptr50 = inttoptr i64 %concat.i64 to ptr, !dbg !95
  call void @eprintln(ptr %a.ptr50), !dbg !95
  ret i32 1, !dbg !97

else47:                                           ; preds = %for.end
  br label %merge48, !dbg !97

merge48:                                          ; preds = %else47
  %target_triple51 = load ptr, ptr %target_triple, align 8, !dbg !98
  %v.i6452 = ptrtoint ptr %target_triple51 to i64, !dbg !98
  %output_elf53 = load ptr, ptr %output_elf, align 8, !dbg !98
  %v.i6454 = ptrtoint ptr %output_elf53 to i64, !dbg !98
  %input_objs55 = load i64, ptr %input_objs, align 8, !dbg !98
  %linker_script56 = load ptr, ptr %linker_script, align 8, !dbg !98
  %v.i6457 = ptrtoint ptr %linker_script56 to i64, !dbg !98
  %a.ptr58 = inttoptr i64 %r.nat to ptr, !dbg !98
  %a.ptr59 = inttoptr i64 %v.i6452 to ptr, !dbg !98
  %a.ptr60 = inttoptr i64 %v.i6454 to ptr, !dbg !98
  %a.ptr61 = inttoptr i64 %input_objs55 to ptr, !dbg !98
  %a.ptr62 = inttoptr i64 %v.i6457 to ptr, !dbg !98
  %call63 = call ptr @link_build_command(ptr %a.ptr58, ptr %a.ptr59, ptr %a.ptr60, ptr %a.ptr61, ptr %a.ptr62), !dbg !98
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !98
  %cmd = alloca i64, align 8, !dbg !98
  store i64 %r.nat64, ptr %cmd, align 8, !dbg !98
    #dbg_declare(ptr %cmd, !86, !DIExpression(), !99)
  %a.ptr65 = inttoptr i64 %r.nat64 to ptr, !dbg !100
  %call66 = call i32 @__libc_system(ptr %a.ptr65), !dbg !100
  %p.nat67 = sext i32 %call66 to i64, !dbg !100
  %raw_status = alloca i64, align 8, !dbg !100
  store i64 %p.nat67, ptr %raw_status, align 8, !dbg !100
    #dbg_declare(ptr %raw_status, !87, !DIExpression(), !101)
  %a.i32 = trunc i64 %p.nat67 to i32, !dbg !102
  %call68 = call i32 @link_decode_system_status(i32 %a.i32), !dbg !102
  %p.nat69 = sext i32 %call68 to i64, !dbg !102
  %r.i32 = trunc i64 %p.nat69 to i32, !dbg !102
  ret i32 %r.i32, !dbg !102
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/link.vl", directory: ".")
!2 = distinct !DISubprogram(name: "link_make_spec", linkageName: "link_make_spec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 17, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "link_spec_for_target", linkageName: "link_spec_for_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 26, column: 9, scope: !6)
!8 = !DILocation(line: 29, column: 9, scope: !6)
!9 = !DILocation(line: 32, column: 9, scope: !6)
!10 = !DILocation(line: 35, column: 9, scope: !6)
!11 = !DILocation(line: 38, column: 9, scope: !6)
!12 = !DILocation(line: 41, column: 9, scope: !6)
!13 = !DILocation(line: 43, column: 5, scope: !6)
!14 = distinct !DISubprogram(name: "link_path_has_single_quote", linkageName: "link_path_has_single_quote", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 47, column: 5, scope: !14)
!16 = !DILocation(line: 49, column: 13, scope: !14)
!17 = !DILocation(line: 52, column: 5, scope: !14)
!18 = distinct !DISubprogram(name: "link_validate_path", linkageName: "link_validate_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !22}
!20 = !DILocalVariable(name: "msg", scope: !18, file: !1, line: 57, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocalVariable(name: "msg", scope: !18, file: !1, line: 62, type: !21)
!23 = !DILocation(line: 57, column: 9, scope: !18)
!24 = !DILocation(line: 57, scope: !18)
!25 = !DILocation(line: 59, column: 9, scope: !18)
!26 = !DILocation(line: 62, column: 9, scope: !18)
!27 = !DILocation(line: 62, scope: !18)
!28 = !DILocation(line: 64, column: 9, scope: !18)
!29 = !DILocation(line: 66, column: 5, scope: !18)
!30 = distinct !DISubprogram(name: "link_quote_path", linkageName: "link_quote_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 70, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "link_build_detect_cmd", linkageName: "link_build_detect_cmd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35}
!34 = !DILocalVariable(name: "primary", scope: !32, file: !1, line: 74, type: !21)
!35 = !DILocalVariable(name: "alternate", scope: !32, file: !1, line: 81, type: !21)
!36 = !DILocation(line: 74, column: 5, scope: !32)
!37 = !DILocation(line: 74, scope: !32)
!38 = !DILocation(line: 79, column: 9, scope: !32)
!39 = !DILocation(line: 81, column: 5, scope: !32)
!40 = !DILocation(line: 81, scope: !32)
!41 = !DILocation(line: 85, column: 5, scope: !32)
!42 = distinct !DISubprogram(name: "link_build_command", linkageName: "link_build_command", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48, !49}
!44 = !DILocalVariable(name: "cmd", scope: !42, file: !1, line: 89, type: !21)
!45 = !DILocalVariable(name: "detect", scope: !42, file: !1, line: 90, type: !21)
!46 = !DILocalVariable(name: "base_args", scope: !42, file: !1, line: 94, type: !21)
!47 = !DILocalVariable(name: "quoted_script", scope: !42, file: !1, line: 98, type: !21)
!48 = !DILocalVariable(name: "quoted_output", scope: !42, file: !1, line: 101, type: !21)
!49 = !DILocalVariable(name: "quoted_input", scope: !42, file: !1, line: 104, type: !21)
!50 = !DILocation(line: 89, column: 5, scope: !42)
!51 = !DILocation(line: 89, scope: !42)
!52 = !DILocation(line: 90, column: 5, scope: !42)
!53 = !DILocation(line: 90, scope: !42)
!54 = !DILocation(line: 91, column: 9, scope: !42)
!55 = !DILocation(line: 92, column: 9, scope: !42)
!56 = !DILocation(line: 94, column: 9, scope: !42)
!57 = !DILocation(line: 94, scope: !42)
!58 = !DILocation(line: 95, column: 13, scope: !42)
!59 = !DILocation(line: 98, column: 9, scope: !42)
!60 = !DILocation(line: 98, scope: !42)
!61 = !DILocation(line: 99, column: 13, scope: !42)
!62 = !DILocation(line: 101, column: 5, scope: !42)
!63 = !DILocation(line: 101, scope: !42)
!64 = !DILocation(line: 102, column: 9, scope: !42)
!65 = !DILocation(line: 103, column: 5, scope: !42)
!66 = !DILocation(line: 104, column: 9, scope: !42)
!67 = !DILocation(line: 104, scope: !42)
!68 = !DILocation(line: 105, column: 13, scope: !42)
!69 = !DILocation(line: 107, column: 5, scope: !42)
!70 = distinct !DISubprogram(name: "link_decode_system_status", linkageName: "link_decode_system_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73}
!72 = !DILocalVariable(name: "exit_code", scope: !70, file: !1, line: 114, type: !21)
!73 = !DILocalVariable(name: "signal_code", scope: !70, file: !1, line: 118, type: !21)
!74 = !DILocation(line: 112, column: 9, scope: !70)
!75 = !DILocation(line: 114, column: 5, scope: !70)
!76 = !DILocation(line: 114, scope: !70)
!77 = !DILocation(line: 116, column: 9, scope: !70)
!78 = !DILocation(line: 118, column: 5, scope: !70)
!79 = !DILocation(line: 118, scope: !70)
!80 = !DILocation(line: 120, column: 9, scope: !70)
!81 = !DILocation(line: 122, column: 5, scope: !70)
!82 = distinct !DISubprogram(name: "link_invoke", linkageName: "link_invoke", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86, !87}
!84 = !DILocalVariable(name: "spec", scope: !82, file: !1, line: 144, type: !21)
!85 = !DILocalVariable(name: "msg", scope: !82, file: !1, line: 146, type: !21)
!86 = !DILocalVariable(name: "cmd", scope: !82, file: !1, line: 151, type: !21)
!87 = !DILocalVariable(name: "raw_status", scope: !82, file: !1, line: 152, type: !21)
!88 = !DILocation(line: 127, column: 9, scope: !82)
!89 = !DILocation(line: 131, column: 13, scope: !82)
!90 = !DILocation(line: 136, column: 9, scope: !82)
!91 = !DILocation(line: 138, column: 5, scope: !82)
!92 = !DILocation(line: 140, column: 13, scope: !82)
!93 = !DILocation(line: 144, column: 5, scope: !82)
!94 = !DILocation(line: 144, scope: !82)
!95 = !DILocation(line: 146, column: 9, scope: !82)
!96 = !DILocation(line: 146, scope: !82)
!97 = !DILocation(line: 148, column: 9, scope: !82)
!98 = !DILocation(line: 151, column: 5, scope: !82)
!99 = !DILocation(line: 151, scope: !82)
!100 = !DILocation(line: 152, column: 5, scope: !82)
!101 = !DILocation(line: 152, scope: !82)
!102 = !DILocation(line: 153, column: 5, scope: !82)

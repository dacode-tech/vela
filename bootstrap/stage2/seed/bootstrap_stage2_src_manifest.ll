; ModuleID = 'bootstrap/stage2/src/manifest.vl'
source_filename = "bootstrap/stage2/src/manifest.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: warning: could not open \00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--struct-types\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--func-types\00" }>
@.vstr.8 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--enum-types\00" }>
@.vstr.9 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"vela: loaded \00" }>
@.vstr.10 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c" struct-field entries for \00" }>
@.vstr.11 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c" types (P-LIVE-050)\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"vela: loaded \00" }>
@.vstr.14 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c" func-type entries (skipped \00" }>
@.vstr.15 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c" scalar/ptr LLVM types) (P-LIVE-050 Phase 2)\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ptr\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"i128\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.29 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"vela: loaded \00" }>
@.vstr.30 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c" enum-payload entries (skipped \00" }>
@.vstr.31 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c" scalar/ptr LLVM types) (P-LIVE-050 Phase 3)\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__libc_open(i64, i64, i64)

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_lseek(i64, i64, i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @eprint(i64)

declare i64 @eprintln(i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @slurp_manifest(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %path_cstr = alloca i64, align 8
  store i64 %0, ptr %path_cstr, align 8
  %path = alloca i64, align 8
  store i64 %1, ptr %path, align 8
  %flag_name = alloca i64, align 8
  store i64 %2, ptr %flag_name, align 8
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !11, !tbaa !12
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !11
  %fd = alloca i64, align 8, !dbg !11
  store i64 %call, ptr %fd, align 8, !dbg !11
    #dbg_declare(ptr %fd, !6, !DIExpression(), !16)
  %lt = icmp slt i64 %call, 0, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  %call2 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !11
  %flag_name3 = load i64, ptr %flag_name, align 8, !dbg !11, !tbaa !12
  %call4 = call i64 @eprint(i64 %flag_name3), !dbg !11
  %call5 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !11
  %path6 = load i64, ptr %path, align 8, !dbg !11, !tbaa !12
  %call7 = call i64 @eprintln(i64 %path6), !dbg !11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %call8 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !18
  %size = alloca i64, align 8, !dbg !18
  store i64 %call8, ptr %size, align 8, !dbg !18
    #dbg_declare(ptr %size, !8, !DIExpression(), !19)
  %call9 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !18
  %le = icmp sle i64 %call8, 0, !dbg !18
  %le.i64 = zext i1 %le to i64, !dbg !18
  %cond10 = trunc i64 %le.i64 to i1, !dbg !18
  br i1 %cond10, label %then11, label %else12, !dbg !18

then11:                                           ; preds = %merge
  %call14 = call i64 @__libc_close(i64 %call), !dbg !18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !20

else12:                                           ; preds = %merge
  br label %merge13, !dbg !20

merge13:                                          ; preds = %else12
  %add = add i64 %call8, 1, !dbg !21
  %call15 = call i64 @__vela_page_alloc(i64 %add), !dbg !21
  %buf = alloca i64, align 8, !dbg !21
  store i64 %call15, ptr %buf, align 8, !dbg !21
    #dbg_declare(ptr %buf, !9, !DIExpression(), !22)
  %eq = icmp eq i64 %call15, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond16, label %then17, label %else18, !dbg !21

then17:                                           ; preds = %merge13
  %call20 = call i64 @__libc_close(i64 %call), !dbg !21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !23

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !23

merge19:                                          ; preds = %else18
  %call21 = call i64 @__libc_read(i64 %call, i64 %call15, i64 %call8), !dbg !24
  %n = alloca i64, align 8, !dbg !24
  store i64 %call21, ptr %n, align 8, !dbg !24
    #dbg_declare(ptr %n, !10, !DIExpression(), !25)
  %call22 = call i64 @__libc_close(i64 %call), !dbg !24
  %lt23 = icmp slt i64 %call21, 0, !dbg !26
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !26
  %cond25 = trunc i64 %lt.i6424 to i1, !dbg !26
  br i1 %cond25, label %then26, label %else27, !dbg !26

then26:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !27

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !27

merge28:                                          ; preds = %else27
  %add29 = add i64 %call15, %call21, !dbg !27
  %mul = mul i64 0, %add29, !dbg !27
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call15, i64 %call21), !dbg !28
  ret i64 %strlit, !dbg !28
}

declare i64 @__vela_string_from_ptr_len(i64, i64)

define i64 @read_struct_types_file(i64 %0, i64 %1) !dbg !29 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %path_cstr, align 8, !dbg !28
  %path = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %path, align 8, !dbg !28
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !30, !tbaa !12
  %path2 = load i64, ptr %path, align 8, !dbg !30, !tbaa !12
  %call = call i64 @slurp_manifest(i64 %path_cstr1, i64 %path2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !30
  ret i64 %call, !dbg !30
}

define i64 @read_func_types_file(i64 %0, i64 %1) !dbg !31 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %path_cstr, align 8, !dbg !30
  %path = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %path, align 8, !dbg !30
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !32, !tbaa !12
  %path2 = load i64, ptr %path, align 8, !dbg !32, !tbaa !12
  %call = call i64 @slurp_manifest(i64 %path_cstr1, i64 %path2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !32
  ret i64 %call, !dbg !32
}

define i64 @read_enum_types_file(i64 %0, i64 %1) !dbg !33 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %path_cstr, align 8, !dbg !32
  %path = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %path, align 8, !dbg !32
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !34, !tbaa !12
  %path2 = load i64, ptr %path, align 8, !dbg !34, !tbaa !12
  %call = call i64 @slurp_manifest(i64 %path_cstr1, i64 %path2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !34
  ret i64 %call, !dbg !34
}

define i64 @load_struct_types_manifest(i64 %0, i64 %1) !dbg !35 {
entry:
  %ctx = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %ctx, align 8, !dbg !34
  %content = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %content, align 8, !dbg !34
  %content1 = load i64, ptr %content, align 8, !dbg !47, !tbaa !12
  %call = call i64 @len(i64 %content1), !dbg !47
  %clen = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %clen, align 8, !dbg !47
    #dbg_declare(ptr %clen, !37, !DIExpression(), !48)
  %eq = icmp eq i64 %call, 0, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  ret i64 0, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %max_index_types = alloca i64, align 8, !dbg !50
  %call2 = call i64 @List.new(), !dbg !50
  store i64 %call2, ptr %max_index_types, align 8, !dbg !50, !tbaa !12
    #dbg_declare(ptr %max_index_types, !38, !DIExpression(), !51)
  %max_index_values = alloca i64, align 8, !dbg !52
  %call3 = call i64 @List.new(), !dbg !52
  store i64 %call3, ptr %max_index_values, align 8, !dbg !52, !tbaa !12
    #dbg_declare(ptr %max_index_values, !39, !DIExpression(), !53)
  %line_start = alloca i64, align 8, !dbg !54
  store i64 0, ptr %line_start, align 8, !dbg !54, !tbaa !12
    #dbg_declare(ptr %line_start, !40, !DIExpression(), !55)
  %pos = alloca i64, align 8, !dbg !56
  store i64 0, ptr %pos, align 8, !dbg !56, !tbaa !12
    #dbg_declare(ptr %pos, !41, !DIExpression(), !57)
  %loaded = alloca i64, align 8, !dbg !58
  store i64 0, ptr %loaded, align 8, !dbg !58, !tbaa !12
    #dbg_declare(ptr %loaded, !42, !DIExpression(), !59)
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %merge28, %merge
  %pos4 = load i64, ptr %pos, align 8, !dbg !60, !tbaa !12
  %le = icmp sle i64 %pos4, %call, !dbg !60
  %le.i64 = zext i1 %le to i64, !dbg !60
  %cond5 = trunc i64 %le.i64 to i1, !dbg !60
  br i1 %cond5, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !61
  store i64 0, ptr %is_nl, align 8, !dbg !61, !tbaa !12
    #dbg_declare(ptr %is_nl, !43, !DIExpression(), !62)
  %pos6 = load i64, ptr %pos, align 8, !dbg !61, !tbaa !12
  %lt = icmp slt i64 %pos6, %call, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond7, label %then8, label %else9, !dbg !61

while.end:                                        ; preds = %while.cond
  %ti = alloca i64, align 8, !dbg !63
  store i64 0, ptr %ti, align 8, !dbg !63, !tbaa !12
    #dbg_declare(ptr %ti, !46, !DIExpression(), !64)
  br label %while.cond56, !dbg !65

then8:                                            ; preds = %while.body
  %content11 = load i64, ptr %content, align 8, !dbg !61, !tbaa !12
  %pos12 = load i64, ptr %pos, align 8, !dbg !61, !tbaa !12
  %call13 = call i64 @byte_at(i64 %content11, i64 %pos12), !dbg !61
  %eq14 = icmp eq i64 %call13, 10, !dbg !61
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !61
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !61
  br i1 %cond16, label %then17, label %else18, !dbg !61

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !66

merge10:                                          ; preds = %else9, %merge19
  %ifval20 = phi i64 [ %ifval, %merge19 ], [ 0, %else9 ], !dbg !66
  %pos21 = load i64, ptr %pos, align 8, !dbg !67, !tbaa !12
  %eq22 = icmp eq i64 %pos21, %call, !dbg !67
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !67
  %at_end = alloca i64, align 8, !dbg !67
  store i64 %eq.i6423, ptr %at_end, align 8, !dbg !67
    #dbg_declare(ptr %at_end, !44, !DIExpression(), !68)
  %is_nl24 = load i64, ptr %is_nl, align 8, !dbg !67, !tbaa !12
  %or.l = trunc i64 %is_nl24 to i1, !dbg !67
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !67

then17:                                           ; preds = %then8
  store i64 1, ptr %is_nl, align 8, !dbg !66, !tbaa !12
  br label %merge19, !dbg !66

else18:                                           ; preds = %then8
  br label %merge19, !dbg !66

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 1, %then17 ], [ 0, %else18 ], !dbg !66
  br label %merge10, !dbg !66

or.rhs:                                           ; preds = %merge10
  br label %or.merge, !dbg !67

or.merge:                                         ; preds = %or.rhs, %merge10
  %or = phi i64 [ 1, %merge10 ], [ %eq.i6423, %or.rhs ], !dbg !67
  %cond25 = trunc i64 %or to i1, !dbg !67
  br i1 %cond25, label %then26, label %else27, !dbg !67

then26:                                           ; preds = %or.merge
  %pos29 = load i64, ptr %pos, align 8, !dbg !67, !tbaa !12
  %line_start30 = load i64, ptr %line_start, align 8, !dbg !67, !tbaa !12
  %gt = icmp sgt i64 %pos29, %line_start30, !dbg !67
  %gt.i64 = zext i1 %gt to i64, !dbg !67
  %cond31 = trunc i64 %gt.i64 to i1, !dbg !67
  br i1 %cond31, label %then32, label %else33, !dbg !67

else27:                                           ; preds = %or.merge
  br label %merge28, !dbg !69

merge28:                                          ; preds = %else27, %merge34
  %ifval53 = phi i64 [ %add52, %merge34 ], [ 0, %else27 ], !dbg !69
  %pos54 = load i64, ptr %pos, align 8, !dbg !70, !tbaa !12
  %add55 = add i64 %pos54, 1, !dbg !70
  store i64 %add55, ptr %pos, align 8, !dbg !70, !tbaa !12
  br label %while.cond, !dbg !70

then32:                                           ; preds = %then26
  %content35 = load i64, ptr %content, align 8, !dbg !71, !tbaa !12
  %line_start36 = load i64, ptr %line_start, align 8, !dbg !71, !tbaa !12
  %pos37 = load i64, ptr %pos, align 8, !dbg !71, !tbaa !12
  %call38 = call i64 @slice(i64 %content35, i64 %line_start36, i64 %pos37), !dbg !71
  %line = alloca i64, align 8, !dbg !71
  store i64 %call38, ptr %line, align 8, !dbg !71
    #dbg_declare(ptr %line, !45, !DIExpression(), !72)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !71, !tbaa !12
  %max_index_types40 = load i64, ptr %max_index_types, align 8, !dbg !71, !tbaa !12
  %ref = load ptr, ptr %max_index_types, align 8, !dbg !71, !tbaa !73
  %max_index_values41 = load i64, ptr %max_index_values, align 8, !dbg !71, !tbaa !12
  %ref42 = load ptr, ptr %max_index_values, align 8, !dbg !71, !tbaa !73
  %call43 = call i64 @parse_one_line(i64 %ctx39, i64 %call38, ptr %ref, ptr %ref42), !dbg !71
  %cond44 = trunc i64 %call43 to i1, !dbg !71
  br i1 %cond44, label %then45, label %else46, !dbg !71

else33:                                           ; preds = %then26
  br label %merge34, !dbg !75

merge34:                                          ; preds = %else33, %merge47
  %ifval50 = phi i64 [ %ifval49, %merge47 ], [ 0, %else33 ], !dbg !75
  %pos51 = load i64, ptr %pos, align 8, !dbg !69, !tbaa !12
  %add52 = add i64 %pos51, 1, !dbg !69
  store i64 %add52, ptr %line_start, align 8, !dbg !69, !tbaa !12
  br label %merge28, !dbg !69

then45:                                           ; preds = %then32
  %loaded48 = load i64, ptr %loaded, align 8, !dbg !75, !tbaa !12
  %add = add i64 %loaded48, 1, !dbg !75
  store i64 %add, ptr %loaded, align 8, !dbg !75, !tbaa !12
  br label %merge47, !dbg !75

else46:                                           ; preds = %then32
  br label %merge47, !dbg !75

merge47:                                          ; preds = %else46, %then45
  %ifval49 = phi i64 [ %add, %then45 ], [ 0, %else46 ], !dbg !75
  br label %merge34, !dbg !75

while.cond56:                                     ; preds = %while.body57, %while.end
  %ti59 = load i64, ptr %ti, align 8, !dbg !65, !tbaa !12
  %max_index_types60 = load i64, ptr %max_index_types, align 8, !dbg !65, !tbaa !12
  %call61 = call i64 @List.len(i64 %max_index_types60), !dbg !65
  %lt62 = icmp slt i64 %ti59, %call61, !dbg !65
  %lt.i6463 = zext i1 %lt62 to i64, !dbg !65
  %cond64 = trunc i64 %lt.i6463 to i1, !dbg !65
  br i1 %cond64, label %while.body57, label %while.end58, !dbg !65

while.body57:                                     ; preds = %while.cond56
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !65, !tbaa !12
  %max_index_types66 = load i64, ptr %max_index_types, align 8, !dbg !65, !tbaa !12
  %ti67 = load i64, ptr %ti, align 8, !dbg !65, !tbaa !12
  %idx = call i64 @List.__index(i64 %max_index_types66, i64 %ti67), !dbg !65
  %max_index_values68 = load i64, ptr %max_index_values, align 8, !dbg !65, !tbaa !12
  %ti69 = load i64, ptr %ti, align 8, !dbg !65, !tbaa !12
  %idx70 = call i64 @List.__index(i64 %max_index_values68, i64 %ti69), !dbg !65
  %add71 = add i64 %idx70, 1, !dbg !65
  %call72 = call i64 @CodegenCtx.register_struct_count(i64 %ctx65, i64 %idx, i64 %add71), !dbg !65
  %ti73 = load i64, ptr %ti, align 8, !dbg !76, !tbaa !12
  %add74 = add i64 %ti73, 1, !dbg !76
  store i64 %add74, ptr %ti, align 8, !dbg !76, !tbaa !12
  br label %while.cond56, !dbg !76

while.end58:                                      ; preds = %while.cond56
  %loaded75 = load i64, ptr %loaded, align 8, !dbg !76, !tbaa !12
  %gt76 = icmp sgt i64 %loaded75, 0, !dbg !76
  %gt.i6477 = zext i1 %gt76 to i64, !dbg !76
  %cond78 = trunc i64 %gt.i6477 to i1, !dbg !76
  br i1 %cond78, label %then79, label %else80, !dbg !76

then79:                                           ; preds = %while.end58
  %call82 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !76
  %loaded83 = load i64, ptr %loaded, align 8, !dbg !76, !tbaa !12
  %call84 = call i64 @__vela_i64_to_string(i64 %loaded83), !dbg !76
  %call85 = call i64 @eprint(i64 %call84), !dbg !76
  %call86 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !76
  %max_index_types87 = load i64, ptr %max_index_types, align 8, !dbg !76, !tbaa !12
  %call88 = call i64 @List.len(i64 %max_index_types87), !dbg !76
  %call89 = call i64 @__vela_i64_to_string(i64 %call88), !dbg !76
  %call90 = call i64 @eprint(i64 %call89), !dbg !76
  %call91 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !76
  br label %merge81, !dbg !76

else80:                                           ; preds = %while.end58
  br label %merge81, !dbg !76

merge81:                                          ; preds = %else80, %then79
  %ifval92 = phi i64 [ %call91, %then79 ], [ 0, %else80 ], !dbg !76
  ret i64 %ifval92, !dbg !76
}

declare i64 @len(i64)

declare i64 @List.new()

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @parse_one_line(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !77 {
entry:
  %ctx = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %ctx, align 8, !dbg !76
  %line = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %line, align 8, !dbg !76
  %types = alloca i64, align 8, !dbg !76
  store i64 %2, ptr %types, align 8, !dbg !76
  %counts = alloca i64, align 8, !dbg !76
  store i64 %3, ptr %counts, align 8, !dbg !76
  %line1 = load i64, ptr %line, align 8, !dbg !92, !tbaa !12
  %call = call i64 @len(i64 %line1), !dbg !92
  %llen = alloca i64, align 8, !dbg !92
  store i64 %call, ptr %llen, align 8, !dbg !92
    #dbg_declare(ptr %llen, !79, !DIExpression(), !93)
  %eq = icmp eq i64 %call, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret i64 0, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !94, !tbaa !12
  %call3 = call i64 @byte_at(i64 %line2, i64 0), !dbg !94
  %eq4 = icmp eq i64 %call3, 35, !dbg !94
  %eq.i645 = zext i1 %eq4 to i64, !dbg !94
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !94
  br i1 %cond6, label %then7, label %else8, !dbg !94

then7:                                            ; preds = %merge
  ret i64 0, !dbg !95

else8:                                            ; preds = %merge
  br label %merge9, !dbg !95

merge9:                                           ; preds = %else8
  %fields = alloca i64, align 8, !dbg !96
  %call10 = call i64 @List.new(), !dbg !96
  store i64 %call10, ptr %fields, align 8, !dbg !96, !tbaa !12
    #dbg_declare(ptr %fields, !80, !DIExpression(), !97)
  %fstart = alloca i64, align 8, !dbg !98
  store i64 0, ptr %fstart, align 8, !dbg !98, !tbaa !12
    #dbg_declare(ptr %fstart, !81, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100, !tbaa !12
    #dbg_declare(ptr %i, !82, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %merge34, %merge9
  %i11 = load i64, ptr %i, align 8, !dbg !102, !tbaa !12
  %le = icmp sle i64 %i11, %call, !dbg !102
  %le.i64 = zext i1 %le to i64, !dbg !102
  %cond12 = trunc i64 %le.i64 to i1, !dbg !102
  br i1 %cond12, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %i13 = load i64, ptr %i, align 8, !dbg !103, !tbaa !12
  %eq14 = icmp eq i64 %i13, %call, !dbg !103
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !103
  %at_end = alloca i64, align 8, !dbg !103
  store i64 %eq.i6415, ptr %at_end, align 8, !dbg !103
    #dbg_declare(ptr %at_end, !83, !DIExpression(), !104)
  %is_tab = alloca i64, align 8, !dbg !105
  store i64 0, ptr %is_tab, align 8, !dbg !105, !tbaa !12
    #dbg_declare(ptr %is_tab, !84, !DIExpression(), !106)
  %not.cmp = icmp eq i64 %eq.i6415, 0, !dbg !105
  %not = zext i1 %not.cmp to i64, !dbg !105
  %cond16 = trunc i64 %not to i1, !dbg !105
  br i1 %cond16, label %then17, label %else18, !dbg !105

while.end:                                        ; preds = %while.cond
  %fields54 = load i64, ptr %fields, align 8, !dbg !107, !tbaa !12
  %call55 = call i64 @List.len(i64 %fields54), !dbg !107
  %lt = icmp slt i64 %call55, 4, !dbg !107
  %lt.i64 = zext i1 %lt to i64, !dbg !107
  %cond56 = trunc i64 %lt.i64 to i1, !dbg !107
  br i1 %cond56, label %then57, label %else58, !dbg !107

then17:                                           ; preds = %while.body
  %line20 = load i64, ptr %line, align 8, !dbg !105, !tbaa !12
  %i21 = load i64, ptr %i, align 8, !dbg !105, !tbaa !12
  %call22 = call i64 @byte_at(i64 %line20, i64 %i21), !dbg !105
  %eq23 = icmp eq i64 %call22, 9, !dbg !105
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !105
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !105
  br i1 %cond25, label %then26, label %else27, !dbg !105

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !108

merge19:                                          ; preds = %else18, %merge28
  %ifval29 = phi i64 [ %ifval, %merge28 ], [ 0, %else18 ], !dbg !108
  %is_tab30 = load i64, ptr %is_tab, align 8, !dbg !108, !tbaa !12
  %or.l = trunc i64 %is_tab30 to i1, !dbg !108
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !108

then26:                                           ; preds = %then17
  store i64 1, ptr %is_tab, align 8, !dbg !108, !tbaa !12
  br label %merge28, !dbg !108

else27:                                           ; preds = %then17
  br label %merge28, !dbg !108

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ 1, %then26 ], [ 0, %else27 ], !dbg !108
  br label %merge19, !dbg !108

or.rhs:                                           ; preds = %merge19
  br label %or.merge, !dbg !108

or.merge:                                         ; preds = %or.rhs, %merge19
  %or = phi i64 [ 1, %merge19 ], [ %eq.i6415, %or.rhs ], !dbg !108
  %cond31 = trunc i64 %or to i1, !dbg !108
  br i1 %cond31, label %then32, label %else33, !dbg !108

then32:                                           ; preds = %or.merge
  %i35 = load i64, ptr %i, align 8, !dbg !108, !tbaa !12
  %fstart36 = load i64, ptr %fstart, align 8, !dbg !108, !tbaa !12
  %gt = icmp sgt i64 %i35, %fstart36, !dbg !108
  %gt.i64 = zext i1 %gt to i64, !dbg !108
  %cond37 = trunc i64 %gt.i64 to i1, !dbg !108
  br i1 %cond37, label %then38, label %else39, !dbg !108

else33:                                           ; preds = %or.merge
  br label %merge34, !dbg !109

merge34:                                          ; preds = %else33, %merge40
  %ifval51 = phi i64 [ %add, %merge40 ], [ 0, %else33 ], !dbg !109
  %i52 = load i64, ptr %i, align 8, !dbg !107, !tbaa !12
  %add53 = add i64 %i52, 1, !dbg !107
  store i64 %add53, ptr %i, align 8, !dbg !107, !tbaa !12
  br label %while.cond, !dbg !107

then38:                                           ; preds = %then32
  %fields41 = load i64, ptr %fields, align 8, !dbg !108, !tbaa !12
  %line42 = load i64, ptr %line, align 8, !dbg !108, !tbaa !12
  %fstart43 = load i64, ptr %fstart, align 8, !dbg !108, !tbaa !12
  %i44 = load i64, ptr %i, align 8, !dbg !108, !tbaa !12
  %call45 = call i64 @slice(i64 %line42, i64 %fstart43, i64 %i44), !dbg !108
  %call46 = call i64 @List.push(i64 %fields41, i64 %call45), !dbg !108
  br label %merge40, !dbg !108

else39:                                           ; preds = %then32
  %fields47 = load i64, ptr %fields, align 8, !dbg !108, !tbaa !12
  %call48 = call i64 @List.push(i64 %fields47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !108
  br label %merge40, !dbg !108

merge40:                                          ; preds = %else39, %then38
  %ifval49 = phi i64 [ %call46, %then38 ], [ %call48, %else39 ], !dbg !108
  %i50 = load i64, ptr %i, align 8, !dbg !109, !tbaa !12
  %add = add i64 %i50, 1, !dbg !109
  store i64 %add, ptr %fstart, align 8, !dbg !109, !tbaa !12
  br label %merge34, !dbg !109

then57:                                           ; preds = %while.end
  ret i64 0, !dbg !110

else58:                                           ; preds = %while.end
  br label %merge59, !dbg !110

merge59:                                          ; preds = %else58
  %fields60 = load i64, ptr %fields, align 8, !dbg !111, !tbaa !12
  %idx = call i64 @List.__index(i64 %fields60, i64 0), !dbg !111
  %ty = alloca i64, align 8, !dbg !111
  store i64 %idx, ptr %ty, align 8, !dbg !111
    #dbg_declare(ptr %ty, !85, !DIExpression(), !112)
  %fields61 = load i64, ptr %fields, align 8, !dbg !113, !tbaa !12
  %idx62 = call i64 @List.__index(i64 %fields61, i64 1), !dbg !113
  %fld = alloca i64, align 8, !dbg !113
  store i64 %idx62, ptr %fld, align 8, !dbg !113
    #dbg_declare(ptr %fld, !86, !DIExpression(), !114)
  %fields63 = load i64, ptr %fields, align 8, !dbg !115, !tbaa !12
  %idx64 = call i64 @List.__index(i64 %fields63, i64 2), !dbg !115
  %ftype = alloca i64, align 8, !dbg !115
  store i64 %idx64, ptr %ftype, align 8, !dbg !115
    #dbg_declare(ptr %ftype, !87, !DIExpression(), !116)
  %fields65 = load i64, ptr %fields, align 8, !dbg !117, !tbaa !12
  %idx66 = call i64 @List.__index(i64 %fields65, i64 3), !dbg !117
  %idx_str = alloca i64, align 8, !dbg !117
  store i64 %idx66, ptr %idx_str, align 8, !dbg !117
    #dbg_declare(ptr %idx_str, !88, !DIExpression(), !118)
  %call67 = call i64 @List.len(i64 %idx), !dbg !117
  %eq68 = icmp eq i64 %call67, 0, !dbg !117
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !117
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !117
  br i1 %cond70, label %then71, label %else72, !dbg !117

then71:                                           ; preds = %merge59
  ret i64 0, !dbg !119

else72:                                           ; preds = %merge59
  br label %merge73, !dbg !119

merge73:                                          ; preds = %else72
  %call74 = call i64 @List.len(i64 %idx62), !dbg !119
  %eq75 = icmp eq i64 %call74, 0, !dbg !119
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !119
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !119
  br i1 %cond77, label %then78, label %else79, !dbg !119

then78:                                           ; preds = %merge73
  ret i64 0, !dbg !120

else79:                                           ; preds = %merge73
  br label %merge80, !dbg !120

merge80:                                          ; preds = %else79
  %call81 = call i64 @parse_u64_str(i64 %idx66), !dbg !121
  %idx82 = alloca i64, align 8, !dbg !121
  store i64 %call81, ptr %idx82, align 8, !dbg !121
    #dbg_declare(ptr %idx82, !89, !DIExpression(), !122)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !121, !tbaa !12
  %call84 = call i64 @CodegenCtx.register_struct_field(i64 %ctx83, i64 %idx, i64 %idx62, i64 %call81, i64 %idx64), !dbg !121
  %ti = alloca i64, align 8, !dbg !123
  store i64 0, ptr %ti, align 8, !dbg !123, !tbaa !12
    #dbg_declare(ptr %ti, !90, !DIExpression(), !124)
  %found = alloca i64, align 8, !dbg !125
  store i64 0, ptr %found, align 8, !dbg !125, !tbaa !12
    #dbg_declare(ptr %found, !91, !DIExpression(), !126)
  br label %while.cond85, !dbg !127

while.cond85:                                     ; preds = %merge100, %merge80
  %ti88 = load i64, ptr %ti, align 8, !dbg !127, !tbaa !12
  %types89 = load i64, ptr %types, align 8, !dbg !127, !tbaa !12
  %tlen = call i64 @__typed_list_len(i64 %types89), !dbg !127
  %lt90 = icmp slt i64 %ti88, %tlen, !dbg !127
  %lt.i6491 = zext i1 %lt90 to i64, !dbg !127
  %cond92 = trunc i64 %lt.i6491 to i1, !dbg !127
  br i1 %cond92, label %while.body86, label %while.end87, !dbg !127

while.body86:                                     ; preds = %while.cond85
  %types93 = load i64, ptr %types, align 8, !dbg !127, !tbaa !12
  %ti94 = load i64, ptr %ti, align 8, !dbg !127, !tbaa !12
  %tget = call i64 @__typed_list_get_8(i64 %types93, i64 %ti94), !dbg !127
  %eq95 = icmp eq i64 %tget, %idx, !dbg !127
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !127
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !127
  br i1 %cond97, label %then98, label %else99, !dbg !127

while.end87:                                      ; preds = %while.cond85
  %found119 = load i64, ptr %found, align 8, !dbg !128, !tbaa !12
  %not.cmp120 = icmp eq i64 %found119, 0, !dbg !128
  %not121 = zext i1 %not.cmp120 to i64, !dbg !128
  %cond122 = trunc i64 %not121 to i1, !dbg !128
  br i1 %cond122, label %then123, label %else124, !dbg !128

then98:                                           ; preds = %while.body86
  %counts101 = load i64, ptr %counts, align 8, !dbg !127, !tbaa !12
  %ti102 = load i64, ptr %ti, align 8, !dbg !127, !tbaa !12
  %tget103 = call i64 @__typed_list_get_8(i64 %counts101, i64 %ti102), !dbg !127
  %lt104 = icmp slt i64 %tget103, %call81, !dbg !127
  %lt.i64105 = zext i1 %lt104 to i64, !dbg !127
  %cond106 = trunc i64 %lt.i64105 to i1, !dbg !127
  br i1 %cond106, label %then107, label %else108, !dbg !127

else99:                                           ; preds = %while.body86
  %ti116 = load i64, ptr %ti, align 8, !dbg !128, !tbaa !12
  %add117 = add i64 %ti116, 1, !dbg !128
  store i64 %add117, ptr %ti, align 8, !dbg !128, !tbaa !12
  br label %merge100, !dbg !128

merge100:                                         ; preds = %else99, %merge109
  %ifval118 = phi i64 [ %tlen115, %merge109 ], [ %add117, %else99 ], !dbg !128
  br label %while.cond85, !dbg !128

then107:                                          ; preds = %then98
  %counts110 = load i64, ptr %counts, align 8, !dbg !129, !tbaa !12
  %ti111 = load i64, ptr %ti, align 8, !dbg !129, !tbaa !12
  %tget112 = call i64 @__typed_list_get_8(i64 %counts110, i64 %ti111), !dbg !129
  br label %merge109, !dbg !129

else108:                                          ; preds = %then98
  br label %merge109, !dbg !129

merge109:                                         ; preds = %else108, %then107
  %ifval113 = phi i64 [ %call81, %then107 ], [ 0, %else108 ], !dbg !129
  store i64 1, ptr %found, align 8, !dbg !130, !tbaa !12
  %types114 = load i64, ptr %types, align 8, !dbg !131, !tbaa !12
  %tlen115 = call i64 @__typed_list_len(i64 %types114), !dbg !131
  store i64 %tlen115, ptr %ti, align 8, !dbg !131, !tbaa !12
  br label %merge100, !dbg !131

then123:                                          ; preds = %while.end87
  %types126 = load i64, ptr %types, align 8, !dbg !128, !tbaa !12
  %4 = call i64 @__typed_list_push_8(i64 %types126, i64 %idx), !dbg !128
  %counts127 = load i64, ptr %counts, align 8, !dbg !128, !tbaa !12
  %5 = call i64 @__typed_list_push_8(i64 %counts127, i64 %call81), !dbg !128
  br label %merge125, !dbg !128

else124:                                          ; preds = %while.end87
  br label %merge125, !dbg !128

merge125:                                         ; preds = %else124, %then123
  %ifval128 = phi i64 [ %5, %then123 ], [ 0, %else124 ], !dbg !128
  ret i64 1, !dbg !132
}

declare i64 @List.len(i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define internal i64 @parse_u64_str(i64 %0) !dbg !133 {
entry:
  %s = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %s, align 8, !dbg !139
  %n = alloca i64, align 8, !dbg !153
  store i64 0, ptr %n, align 8, !dbg !153, !tbaa !12
    #dbg_declare(ptr %n, !135, !DIExpression(), !154)
  %i = alloca i64, align 8, !dbg !155
  store i64 0, ptr %i, align 8, !dbg !155, !tbaa !12
    #dbg_declare(ptr %i, !136, !DIExpression(), !156)
  %s1 = load i64, ptr %s, align 8, !dbg !157, !tbaa !12
  %call = call i64 @len(i64 %s1), !dbg !157
  %slen = alloca i64, align 8, !dbg !157
  store i64 %call, ptr %slen, align 8, !dbg !157
    #dbg_declare(ptr %slen, !137, !DIExpression(), !158)
  br label %while.cond, !dbg !159

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !159, !tbaa !12
  %lt = icmp slt i64 %i2, %call, !dbg !159
  %lt.i64 = zext i1 %lt to i64, !dbg !159
  %cond = trunc i64 %lt.i64 to i1, !dbg !159
  br i1 %cond, label %while.body, label %while.end, !dbg !159

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !160, !tbaa !12
  %i4 = load i64, ptr %i, align 8, !dbg !160, !tbaa !12
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !160
  %b = alloca i64, align 8, !dbg !160
  store i64 %call5, ptr %b, align 8, !dbg !160
    #dbg_declare(ptr %b, !138, !DIExpression(), !161)
  %lt6 = icmp slt i64 %call5, 48, !dbg !160
  %lt.i647 = zext i1 %lt6 to i64, !dbg !160
  %or.l = trunc i64 %lt.i647 to i1, !dbg !160
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !160

while.end:                                        ; preds = %while.cond
  %n13 = load i64, ptr %n, align 8, !dbg !162, !tbaa !12
  ret i64 %n13, !dbg !162

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call5, 57, !dbg !160
  %gt.i64 = zext i1 %gt to i64, !dbg !160
  br label %or.merge, !dbg !160

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !160
  %cond8 = trunc i64 %or to i1, !dbg !160
  br i1 %cond8, label %then, label %else, !dbg !160

then:                                             ; preds = %or.merge
  %n9 = load i64, ptr %n, align 8, !dbg !163, !tbaa !12
  ret i64 %n9, !dbg !163

else:                                             ; preds = %or.merge
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  %n10 = load i64, ptr %n, align 8, !dbg !164, !tbaa !12
  %mul = mul i64 %n10, 10, !dbg !164
  %sub = sub i64 %call5, 48, !dbg !164
  %add = add i64 %mul, %sub, !dbg !164
  store i64 %add, ptr %n, align 8, !dbg !164, !tbaa !12
  %i11 = load i64, ptr %i, align 8, !dbg !165, !tbaa !12
  %add12 = add i64 %i11, 1, !dbg !165
  store i64 %add12, ptr %i, align 8, !dbg !165, !tbaa !12
  br label %while.cond, !dbg !165
}

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64, i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @__typed_list_push_8(i64, i64)

define i64 @load_func_types_manifest(i64 %0, i64 %1) !dbg !166 {
entry:
  %ctx = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %ctx, align 8, !dbg !132
  %content = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %content, align 8, !dbg !132
  %content1 = load i64, ptr %content, align 8, !dbg !177, !tbaa !12
  %call = call i64 @len(i64 %content1), !dbg !177
  %clen = alloca i64, align 8, !dbg !177
  store i64 %call, ptr %clen, align 8, !dbg !177
    #dbg_declare(ptr %clen, !168, !DIExpression(), !178)
  %eq = icmp eq i64 %call, 0, !dbg !177
  %eq.i64 = zext i1 %eq to i64, !dbg !177
  %cond = trunc i64 %eq.i64 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %entry
  ret i64 0, !dbg !179

else:                                             ; preds = %entry
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  %line_start = alloca i64, align 8, !dbg !180
  store i64 0, ptr %line_start, align 8, !dbg !180, !tbaa !12
    #dbg_declare(ptr %line_start, !169, !DIExpression(), !181)
  %pos = alloca i64, align 8, !dbg !182
  store i64 0, ptr %pos, align 8, !dbg !182, !tbaa !12
    #dbg_declare(ptr %pos, !170, !DIExpression(), !183)
  %loaded = alloca i64, align 8, !dbg !184
  store i64 0, ptr %loaded, align 8, !dbg !184, !tbaa !12
    #dbg_declare(ptr %loaded, !171, !DIExpression(), !185)
  %skipped_scalar = alloca i64, align 8, !dbg !186
  store i64 0, ptr %skipped_scalar, align 8, !dbg !186, !tbaa !12
    #dbg_declare(ptr %skipped_scalar, !172, !DIExpression(), !187)
  br label %while.cond, !dbg !188

while.cond:                                       ; preds = %merge26, %merge
  %pos2 = load i64, ptr %pos, align 8, !dbg !188, !tbaa !12
  %le = icmp sle i64 %pos2, %call, !dbg !188
  %le.i64 = zext i1 %le to i64, !dbg !188
  %cond3 = trunc i64 %le.i64 to i1, !dbg !188
  br i1 %cond3, label %while.body, label %while.end, !dbg !188

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !189
  store i64 0, ptr %is_nl, align 8, !dbg !189, !tbaa !12
    #dbg_declare(ptr %is_nl, !173, !DIExpression(), !190)
  %pos4 = load i64, ptr %pos, align 8, !dbg !189, !tbaa !12
  %lt = icmp slt i64 %pos4, %call, !dbg !189
  %lt.i64 = zext i1 %lt to i64, !dbg !189
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !189
  br i1 %cond5, label %then6, label %else7, !dbg !189

while.end:                                        ; preds = %while.cond
  %loaded62 = load i64, ptr %loaded, align 8, !dbg !191, !tbaa !12
  %gt63 = icmp sgt i64 %loaded62, 0, !dbg !191
  %gt.i6464 = zext i1 %gt63 to i64, !dbg !191
  %or.l65 = trunc i64 %gt.i6464 to i1, !dbg !191
  br i1 %or.l65, label %or.merge67, label %or.rhs66, !dbg !191

then6:                                            ; preds = %while.body
  %content9 = load i64, ptr %content, align 8, !dbg !189, !tbaa !12
  %pos10 = load i64, ptr %pos, align 8, !dbg !189, !tbaa !12
  %call11 = call i64 @byte_at(i64 %content9, i64 %pos10), !dbg !189
  %eq12 = icmp eq i64 %call11, 10, !dbg !189
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !189
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !189
  br i1 %cond14, label %then15, label %else16, !dbg !189

else7:                                            ; preds = %while.body
  br label %merge8, !dbg !192

merge8:                                           ; preds = %else7, %merge17
  %ifval18 = phi i64 [ %ifval, %merge17 ], [ 0, %else7 ], !dbg !192
  %pos19 = load i64, ptr %pos, align 8, !dbg !193, !tbaa !12
  %eq20 = icmp eq i64 %pos19, %call, !dbg !193
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !193
  %at_end = alloca i64, align 8, !dbg !193
  store i64 %eq.i6421, ptr %at_end, align 8, !dbg !193
    #dbg_declare(ptr %at_end, !174, !DIExpression(), !194)
  %is_nl22 = load i64, ptr %is_nl, align 8, !dbg !193, !tbaa !12
  %or.l = trunc i64 %is_nl22 to i1, !dbg !193
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !193

then15:                                           ; preds = %then6
  store i64 1, ptr %is_nl, align 8, !dbg !192, !tbaa !12
  br label %merge17, !dbg !192

else16:                                           ; preds = %then6
  br label %merge17, !dbg !192

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ 1, %then15 ], [ 0, %else16 ], !dbg !192
  br label %merge8, !dbg !192

or.rhs:                                           ; preds = %merge8
  br label %or.merge, !dbg !193

or.merge:                                         ; preds = %or.rhs, %merge8
  %or = phi i64 [ 1, %merge8 ], [ %eq.i6421, %or.rhs ], !dbg !193
  %cond23 = trunc i64 %or to i1, !dbg !193
  br i1 %cond23, label %then24, label %else25, !dbg !193

then24:                                           ; preds = %or.merge
  %pos27 = load i64, ptr %pos, align 8, !dbg !193, !tbaa !12
  %line_start28 = load i64, ptr %line_start, align 8, !dbg !193, !tbaa !12
  %gt = icmp sgt i64 %pos27, %line_start28, !dbg !193
  %gt.i64 = zext i1 %gt to i64, !dbg !193
  %cond29 = trunc i64 %gt.i64 to i1, !dbg !193
  br i1 %cond29, label %then30, label %else31, !dbg !193

else25:                                           ; preds = %or.merge
  br label %merge26, !dbg !195

merge26:                                          ; preds = %else25, %merge32
  %ifval59 = phi i64 [ %add58, %merge32 ], [ 0, %else25 ], !dbg !195
  %pos60 = load i64, ptr %pos, align 8, !dbg !191, !tbaa !12
  %add61 = add i64 %pos60, 1, !dbg !191
  store i64 %add61, ptr %pos, align 8, !dbg !191, !tbaa !12
  br label %while.cond, !dbg !191

then30:                                           ; preds = %then24
  %content33 = load i64, ptr %content, align 8, !dbg !196, !tbaa !12
  %line_start34 = load i64, ptr %line_start, align 8, !dbg !196, !tbaa !12
  %pos35 = load i64, ptr %pos, align 8, !dbg !196, !tbaa !12
  %call36 = call i64 @slice(i64 %content33, i64 %line_start34, i64 %pos35), !dbg !196
  %line = alloca i64, align 8, !dbg !196
  store i64 %call36, ptr %line, align 8, !dbg !196
    #dbg_declare(ptr %line, !175, !DIExpression(), !197)
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !198, !tbaa !12
  %call38 = call i64 @parse_func_types_line(i64 %ctx37, i64 %call36), !dbg !198
  %r = alloca i64, align 8, !dbg !198
  store i64 %call38, ptr %r, align 8, !dbg !198
    #dbg_declare(ptr %r, !176, !DIExpression(), !199)
  %eq39 = icmp eq i64 %call38, 1, !dbg !198
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !198
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !198
  br i1 %cond41, label %then42, label %else43, !dbg !198

else31:                                           ; preds = %then24
  br label %merge32, !dbg !200

merge32:                                          ; preds = %else31, %merge52
  %ifval56 = phi i64 [ %ifval55, %merge52 ], [ 0, %else31 ], !dbg !200
  %pos57 = load i64, ptr %pos, align 8, !dbg !195, !tbaa !12
  %add58 = add i64 %pos57, 1, !dbg !195
  store i64 %add58, ptr %line_start, align 8, !dbg !195, !tbaa !12
  br label %merge26, !dbg !195

then42:                                           ; preds = %then30
  %loaded45 = load i64, ptr %loaded, align 8, !dbg !201, !tbaa !12
  %add = add i64 %loaded45, 1, !dbg !201
  store i64 %add, ptr %loaded, align 8, !dbg !201, !tbaa !12
  br label %merge44, !dbg !201

else43:                                           ; preds = %then30
  br label %merge44, !dbg !201

merge44:                                          ; preds = %else43, %then42
  %ifval46 = phi i64 [ %add, %then42 ], [ 0, %else43 ], !dbg !201
  %eq47 = icmp eq i64 %call38, 2, !dbg !201
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !201
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !201
  br i1 %cond49, label %then50, label %else51, !dbg !201

then50:                                           ; preds = %merge44
  %skipped_scalar53 = load i64, ptr %skipped_scalar, align 8, !dbg !200, !tbaa !12
  %add54 = add i64 %skipped_scalar53, 1, !dbg !200
  store i64 %add54, ptr %skipped_scalar, align 8, !dbg !200, !tbaa !12
  br label %merge52, !dbg !200

else51:                                           ; preds = %merge44
  br label %merge52, !dbg !200

merge52:                                          ; preds = %else51, %then50
  %ifval55 = phi i64 [ %add54, %then50 ], [ 0, %else51 ], !dbg !200
  br label %merge32, !dbg !200

or.rhs66:                                         ; preds = %while.end
  %skipped_scalar68 = load i64, ptr %skipped_scalar, align 8, !dbg !191, !tbaa !12
  %gt69 = icmp sgt i64 %skipped_scalar68, 0, !dbg !191
  %gt.i6470 = zext i1 %gt69 to i64, !dbg !191
  br label %or.merge67, !dbg !191

or.merge67:                                       ; preds = %or.rhs66, %while.end
  %or71 = phi i64 [ 1, %while.end ], [ %gt.i6470, %or.rhs66 ], !dbg !191
  %cond72 = trunc i64 %or71 to i1, !dbg !191
  br i1 %cond72, label %then73, label %else74, !dbg !191

then73:                                           ; preds = %or.merge67
  %call76 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !191
  %loaded77 = load i64, ptr %loaded, align 8, !dbg !191, !tbaa !12
  %call78 = call i64 @__vela_i64_to_string(i64 %loaded77), !dbg !191
  %call79 = call i64 @eprint(i64 %call78), !dbg !191
  %call80 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !191
  %skipped_scalar81 = load i64, ptr %skipped_scalar, align 8, !dbg !191, !tbaa !12
  %call82 = call i64 @__vela_i64_to_string(i64 %skipped_scalar81), !dbg !191
  %call83 = call i64 @eprint(i64 %call82), !dbg !191
  %call84 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !191
  br label %merge75, !dbg !191

else74:                                           ; preds = %or.merge67
  br label %merge75, !dbg !191

merge75:                                          ; preds = %else74, %then73
  %ifval85 = phi i64 [ %call84, %then73 ], [ 0, %else74 ], !dbg !191
  ret i64 %ifval85, !dbg !191
}

define internal i64 @parse_func_types_line(i64 %0, i64 %1) !dbg !202 {
entry:
  %ctx = alloca i64, align 8, !dbg !191
  store i64 %0, ptr %ctx, align 8, !dbg !191
  %line_in = alloca i64, align 8, !dbg !191
  store i64 %1, ptr %line_in, align 8, !dbg !191
  %llen = alloca i64, align 8, !dbg !214
  %line_in1 = load i64, ptr %line_in, align 8, !dbg !214, !tbaa !12
  %call = call i64 @len(i64 %line_in1), !dbg !214
  store i64 %call, ptr %llen, align 8, !dbg !214, !tbaa !12
    #dbg_declare(ptr %llen, !204, !DIExpression(), !215)
  %llen2 = load i64, ptr %llen, align 8, !dbg !214, !tbaa !12
  %eq = icmp eq i64 %llen2, 0, !dbg !214
  %eq.i64 = zext i1 %eq to i64, !dbg !214
  %cond = trunc i64 %eq.i64 to i1, !dbg !214
  br i1 %cond, label %then, label %else, !dbg !214

then:                                             ; preds = %entry
  ret i64 0, !dbg !216

else:                                             ; preds = %entry
  br label %merge, !dbg !216

merge:                                            ; preds = %else
  %line_in3 = load i64, ptr %line_in, align 8, !dbg !216, !tbaa !12
  %call4 = call i64 @byte_at(i64 %line_in3, i64 0), !dbg !216
  %eq5 = icmp eq i64 %call4, 35, !dbg !216
  %eq.i646 = zext i1 %eq5 to i64, !dbg !216
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !216
  br i1 %cond7, label %then8, label %else9, !dbg !216

then8:                                            ; preds = %merge
  ret i64 0, !dbg !217

else9:                                            ; preds = %merge
  br label %merge10, !dbg !217

merge10:                                          ; preds = %else9
  %line = alloca i64, align 8, !dbg !218
  %line_in11 = load i64, ptr %line_in, align 8, !dbg !218, !tbaa !12
  store i64 %line_in11, ptr %line, align 8, !dbg !218, !tbaa !12
    #dbg_declare(ptr %line, !205, !DIExpression(), !219)
  %llen12 = load i64, ptr %llen, align 8, !dbg !218, !tbaa !12
  %gt = icmp sgt i64 %llen12, 0, !dbg !218
  %gt.i64 = zext i1 %gt to i64, !dbg !218
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !218
  br i1 %cond13, label %then14, label %else15, !dbg !218

then14:                                           ; preds = %merge10
  %line_in17 = load i64, ptr %line_in, align 8, !dbg !218, !tbaa !12
  %llen18 = load i64, ptr %llen, align 8, !dbg !218, !tbaa !12
  %sub = sub i64 %llen18, 1, !dbg !218
  %call19 = call i64 @byte_at(i64 %line_in17, i64 %sub), !dbg !218
  %eq20 = icmp eq i64 %call19, 13, !dbg !218
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !218
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !218
  br i1 %cond22, label %then23, label %else24, !dbg !218

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !220

merge16:                                          ; preds = %else15, %merge25
  %ifval39 = phi i64 [ %ifval, %merge25 ], [ 0, %else15 ], !dbg !220
  %fn_name = alloca i64, align 8, !dbg !221
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !221, !tbaa !12
    #dbg_declare(ptr %fn_name, !206, !DIExpression(), !222)
  %ret_type = alloca i64, align 8, !dbg !223
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %ret_type, align 8, !dbg !223, !tbaa !12
    #dbg_declare(ptr %ret_type, !207, !DIExpression(), !224)
  %col = alloca i64, align 8, !dbg !225
  store i64 0, ptr %col, align 8, !dbg !225, !tbaa !12
    #dbg_declare(ptr %col, !208, !DIExpression(), !226)
  %fstart = alloca i64, align 8, !dbg !227
  store i64 0, ptr %fstart, align 8, !dbg !227, !tbaa !12
    #dbg_declare(ptr %fstart, !209, !DIExpression(), !228)
  %i = alloca i64, align 8, !dbg !229
  store i64 0, ptr %i, align 8, !dbg !229, !tbaa !12
    #dbg_declare(ptr %i, !210, !DIExpression(), !230)
  br label %while.cond, !dbg !231

then23:                                           ; preds = %then14
  %line_in26 = load i64, ptr %line_in, align 8, !dbg !232, !tbaa !12
  %llen27 = load i64, ptr %llen, align 8, !dbg !232, !tbaa !12
  %sub28 = sub i64 %llen27, 1, !dbg !232
  %call29 = call i64 @slice(i64 %line_in26, i64 0, i64 %sub28), !dbg !232
  store i64 %call29, ptr %line, align 8, !dbg !232, !tbaa !12
  %llen30 = load i64, ptr %llen, align 8, !dbg !233, !tbaa !12
  %sub31 = sub i64 %llen30, 1, !dbg !233
  store i64 %sub31, ptr %llen, align 8, !dbg !233, !tbaa !12
  %llen32 = load i64, ptr %llen, align 8, !dbg !233, !tbaa !12
  %eq33 = icmp eq i64 %llen32, 0, !dbg !233
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !233
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !233
  br i1 %cond35, label %then36, label %else37, !dbg !233

else24:                                           ; preds = %then14
  br label %merge25, !dbg !220

merge25:                                          ; preds = %else24, %merge38
  %ifval = phi i64 [ 0, %merge38 ], [ 0, %else24 ], !dbg !220
  br label %merge16, !dbg !220

then36:                                           ; preds = %then23
  ret i64 0, !dbg !220

else37:                                           ; preds = %then23
  br label %merge38, !dbg !220

merge38:                                          ; preds = %else37
  br label %merge25, !dbg !220

while.cond:                                       ; preds = %merge66, %merge16
  %i40 = load i64, ptr %i, align 8, !dbg !231, !tbaa !12
  %llen41 = load i64, ptr %llen, align 8, !dbg !231, !tbaa !12
  %le = icmp sle i64 %i40, %llen41, !dbg !231
  %le.i64 = zext i1 %le to i64, !dbg !231
  %cond42 = trunc i64 %le.i64 to i1, !dbg !231
  br i1 %cond42, label %while.body, label %while.end, !dbg !231

while.body:                                       ; preds = %while.cond
  %i43 = load i64, ptr %i, align 8, !dbg !234, !tbaa !12
  %llen44 = load i64, ptr %llen, align 8, !dbg !234, !tbaa !12
  %eq45 = icmp eq i64 %i43, %llen44, !dbg !234
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !234
  %at_end = alloca i64, align 8, !dbg !234
  store i64 %eq.i6446, ptr %at_end, align 8, !dbg !234
    #dbg_declare(ptr %at_end, !211, !DIExpression(), !235)
  %is_tab = alloca i64, align 8, !dbg !236
  store i64 0, ptr %is_tab, align 8, !dbg !236, !tbaa !12
    #dbg_declare(ptr %is_tab, !212, !DIExpression(), !237)
  %not.cmp = icmp eq i64 %eq.i6446, 0, !dbg !236
  %not = zext i1 %not.cmp to i64, !dbg !236
  %cond47 = trunc i64 %not to i1, !dbg !236
  br i1 %cond47, label %then48, label %else49, !dbg !236

while.end:                                        ; preds = %while.cond
  %fn_name104 = load i64, ptr %fn_name, align 8, !dbg !238, !tbaa !12
  %call105 = call i64 @len(i64 %fn_name104), !dbg !238
  %eq106 = icmp eq i64 %call105, 0, !dbg !238
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !238
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !238
  br i1 %cond108, label %then109, label %else110, !dbg !238

then48:                                           ; preds = %while.body
  %line51 = load i64, ptr %line, align 8, !dbg !236, !tbaa !12
  %i52 = load i64, ptr %i, align 8, !dbg !236, !tbaa !12
  %call53 = call i64 @byte_at(i64 %line51, i64 %i52), !dbg !236
  %eq54 = icmp eq i64 %call53, 9, !dbg !236
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !236
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !236
  br i1 %cond56, label %then57, label %else58, !dbg !236

else49:                                           ; preds = %while.body
  br label %merge50, !dbg !239

merge50:                                          ; preds = %else49, %merge59
  %ifval61 = phi i64 [ %ifval60, %merge59 ], [ 0, %else49 ], !dbg !239
  %is_tab62 = load i64, ptr %is_tab, align 8, !dbg !239, !tbaa !12
  %or.l = trunc i64 %is_tab62 to i1, !dbg !239
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !239

then57:                                           ; preds = %then48
  store i64 1, ptr %is_tab, align 8, !dbg !239, !tbaa !12
  br label %merge59, !dbg !239

else58:                                           ; preds = %then48
  br label %merge59, !dbg !239

merge59:                                          ; preds = %else58, %then57
  %ifval60 = phi i64 [ 1, %then57 ], [ 0, %else58 ], !dbg !239
  br label %merge50, !dbg !239

or.rhs:                                           ; preds = %merge50
  br label %or.merge, !dbg !239

or.merge:                                         ; preds = %or.rhs, %merge50
  %or = phi i64 [ 1, %merge50 ], [ %eq.i6446, %or.rhs ], !dbg !239
  %cond63 = trunc i64 %or to i1, !dbg !239
  br i1 %cond63, label %then64, label %else65, !dbg !239

then64:                                           ; preds = %or.merge
  %field = alloca i64, align 8, !dbg !240
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !240, !tbaa !12
    #dbg_declare(ptr %field, !213, !DIExpression(), !241)
  %i67 = load i64, ptr %i, align 8, !dbg !240, !tbaa !12
  %fstart68 = load i64, ptr %fstart, align 8, !dbg !240, !tbaa !12
  %gt69 = icmp sgt i64 %i67, %fstart68, !dbg !240
  %gt.i6470 = zext i1 %gt69 to i64, !dbg !240
  %cond71 = trunc i64 %gt.i6470 to i1, !dbg !240
  br i1 %cond71, label %then72, label %else73, !dbg !240

else65:                                           ; preds = %or.merge
  br label %merge66, !dbg !242

merge66:                                          ; preds = %else65, %merge95
  %ifval101 = phi i64 [ %add100, %merge95 ], [ 0, %else65 ], !dbg !242
  %i102 = load i64, ptr %i, align 8, !dbg !238, !tbaa !12
  %add103 = add i64 %i102, 1, !dbg !238
  store i64 %add103, ptr %i, align 8, !dbg !238, !tbaa !12
  br label %while.cond, !dbg !238

then72:                                           ; preds = %then64
  %line75 = load i64, ptr %line, align 8, !dbg !243, !tbaa !12
  %fstart76 = load i64, ptr %fstart, align 8, !dbg !243, !tbaa !12
  %i77 = load i64, ptr %i, align 8, !dbg !243, !tbaa !12
  %call78 = call i64 @slice(i64 %line75, i64 %fstart76, i64 %i77), !dbg !243
  store i64 %call78, ptr %field, align 8, !dbg !243, !tbaa !12
  br label %merge74, !dbg !243

else73:                                           ; preds = %then64
  br label %merge74, !dbg !243

merge74:                                          ; preds = %else73, %then72
  %ifval79 = phi i64 [ %call78, %then72 ], [ 0, %else73 ], !dbg !243
  %col80 = load i64, ptr %col, align 8, !dbg !243, !tbaa !12
  %eq81 = icmp eq i64 %col80, 0, !dbg !243
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !243
  %cond83 = trunc i64 %eq.i6482 to i1, !dbg !243
  br i1 %cond83, label %then84, label %else85, !dbg !243

then84:                                           ; preds = %merge74
  %field87 = load i64, ptr %field, align 8, !dbg !244, !tbaa !12
  store i64 %field87, ptr %fn_name, align 8, !dbg !244, !tbaa !12
  br label %merge86, !dbg !244

else85:                                           ; preds = %merge74
  br label %merge86, !dbg !244

merge86:                                          ; preds = %else85, %then84
  %ifval88 = phi i64 [ %field87, %then84 ], [ 0, %else85 ], !dbg !244
  %col89 = load i64, ptr %col, align 8, !dbg !244, !tbaa !12
  %eq90 = icmp eq i64 %col89, 1, !dbg !244
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !244
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !244
  br i1 %cond92, label %then93, label %else94, !dbg !244

then93:                                           ; preds = %merge86
  %field96 = load i64, ptr %field, align 8, !dbg !245, !tbaa !12
  store i64 %field96, ptr %ret_type, align 8, !dbg !245, !tbaa !12
  br label %merge95, !dbg !245

else94:                                           ; preds = %merge86
  br label %merge95, !dbg !245

merge95:                                          ; preds = %else94, %then93
  %ifval97 = phi i64 [ %field96, %then93 ], [ 0, %else94 ], !dbg !245
  %col98 = load i64, ptr %col, align 8, !dbg !246, !tbaa !12
  %add = add i64 %col98, 1, !dbg !246
  store i64 %add, ptr %col, align 8, !dbg !246, !tbaa !12
  %i99 = load i64, ptr %i, align 8, !dbg !242, !tbaa !12
  %add100 = add i64 %i99, 1, !dbg !242
  store i64 %add100, ptr %fstart, align 8, !dbg !242, !tbaa !12
  br label %merge66, !dbg !242

then109:                                          ; preds = %while.end
  ret i64 0, !dbg !247

else110:                                          ; preds = %while.end
  br label %merge111, !dbg !247

merge111:                                         ; preds = %else110
  %ret_type112 = load i64, ptr %ret_type, align 8, !dbg !247, !tbaa !12
  %call113 = call i64 @len(i64 %ret_type112), !dbg !247
  %eq114 = icmp eq i64 %call113, 0, !dbg !247
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !247
  %cond116 = trunc i64 %eq.i64115 to i1, !dbg !247
  br i1 %cond116, label %then117, label %else118, !dbg !247

then117:                                          ; preds = %merge111
  ret i64 0, !dbg !248

else118:                                          ; preds = %merge111
  br label %merge119, !dbg !248

merge119:                                         ; preds = %else118
  %ret_type120 = load i64, ptr %ret_type, align 8, !dbg !248, !tbaa !12
  %call121 = call i64 @is_llvm_scalar_type(i64 %ret_type120), !dbg !248
  %cond122 = trunc i64 %call121 to i1, !dbg !248
  br i1 %cond122, label %then123, label %else124, !dbg !248

then123:                                          ; preds = %merge119
  ret i64 2, !dbg !249

else124:                                          ; preds = %merge119
  br label %merge125, !dbg !249

merge125:                                         ; preds = %else124
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !12
  %fn_name127 = load i64, ptr %fn_name, align 8, !dbg !249, !tbaa !12
  %call128 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx126, i64 %fn_name127), !dbg !249
  %call129 = call i64 @List.len(i64 %call128), !dbg !249
  %gt130 = icmp sgt i64 %call129, 0, !dbg !249
  %gt.i64131 = zext i1 %gt130 to i64, !dbg !249
  %cond132 = trunc i64 %gt.i64131 to i1, !dbg !249
  br i1 %cond132, label %then133, label %else134, !dbg !249

then133:                                          ; preds = %merge125
  ret i64 0, !dbg !250

else134:                                          ; preds = %merge125
  br label %merge135, !dbg !250

merge135:                                         ; preds = %else134
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !250, !tbaa !12
  %fn_name137 = load i64, ptr %fn_name, align 8, !dbg !250, !tbaa !12
  %ret_type138 = load i64, ptr %ret_type, align 8, !dbg !250, !tbaa !12
  %call139 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx136, i64 %fn_name137, i64 %ret_type138), !dbg !250
  ret i64 1, !dbg !251
}

define internal i64 @is_llvm_scalar_type(i64 %0) !dbg !252 {
entry:
  %t = alloca i64, align 8, !dbg !251
  store i64 %0, ptr %t, align 8, !dbg !251
  %t1 = load i64, ptr %t, align 8, !dbg !251, !tbaa !12
  %streq = call i64 @str_eq(i64 %t1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !251
  %cond = trunc i64 %streq to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

then:                                             ; preds = %entry
  ret i64 1, !dbg !253

else:                                             ; preds = %entry
  br label %merge, !dbg !253

merge:                                            ; preds = %else
  %t2 = load i64, ptr %t, align 8, !dbg !253, !tbaa !12
  %streq3 = call i64 @str_eq(i64 %t2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !253
  %cond4 = trunc i64 %streq3 to i1, !dbg !253
  br i1 %cond4, label %then5, label %else6, !dbg !253

then5:                                            ; preds = %merge
  ret i64 1, !dbg !254

else6:                                            ; preds = %merge
  br label %merge7, !dbg !254

merge7:                                           ; preds = %else6
  %t8 = load i64, ptr %t, align 8, !dbg !254, !tbaa !12
  %streq9 = call i64 @str_eq(i64 %t8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !254
  %cond10 = trunc i64 %streq9 to i1, !dbg !254
  br i1 %cond10, label %then11, label %else12, !dbg !254

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !255

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !255

merge13:                                          ; preds = %else12
  %t14 = load i64, ptr %t, align 8, !dbg !255, !tbaa !12
  %streq15 = call i64 @str_eq(i64 %t14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !255
  %cond16 = trunc i64 %streq15 to i1, !dbg !255
  br i1 %cond16, label %then17, label %else18, !dbg !255

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !256

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !256

merge19:                                          ; preds = %else18
  %t20 = load i64, ptr %t, align 8, !dbg !256, !tbaa !12
  %streq21 = call i64 @str_eq(i64 %t20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !256
  %cond22 = trunc i64 %streq21 to i1, !dbg !256
  br i1 %cond22, label %then23, label %else24, !dbg !256

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !257

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !257

merge25:                                          ; preds = %else24
  %t26 = load i64, ptr %t, align 8, !dbg !257, !tbaa !12
  %streq27 = call i64 @str_eq(i64 %t26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !257
  %cond28 = trunc i64 %streq27 to i1, !dbg !257
  br i1 %cond28, label %then29, label %else30, !dbg !257

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !258

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !258

merge31:                                          ; preds = %else30
  %t32 = load i64, ptr %t, align 8, !dbg !258, !tbaa !12
  %streq33 = call i64 @str_eq(i64 %t32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !258
  %cond34 = trunc i64 %streq33 to i1, !dbg !258
  br i1 %cond34, label %then35, label %else36, !dbg !258

then35:                                           ; preds = %merge31
  ret i64 1, !dbg !259

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !259

merge37:                                          ; preds = %else36
  %t38 = load i64, ptr %t, align 8, !dbg !259, !tbaa !12
  %streq39 = call i64 @str_eq(i64 %t38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !259
  %cond40 = trunc i64 %streq39 to i1, !dbg !259
  br i1 %cond40, label %then41, label %else42, !dbg !259

then41:                                           ; preds = %merge37
  ret i64 1, !dbg !260

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !260

merge43:                                          ; preds = %else42
  %t44 = load i64, ptr %t, align 8, !dbg !260, !tbaa !12
  %streq45 = call i64 @str_eq(i64 %t44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !260
  %cond46 = trunc i64 %streq45 to i1, !dbg !260
  br i1 %cond46, label %then47, label %else48, !dbg !260

then47:                                           ; preds = %merge43
  ret i64 1, !dbg !261

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !261

merge49:                                          ; preds = %else48
  %t50 = load i64, ptr %t, align 8, !dbg !261, !tbaa !12
  %streq51 = call i64 @str_eq(i64 %t50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !261
  %cond52 = trunc i64 %streq51 to i1, !dbg !261
  br i1 %cond52, label %then53, label %else54, !dbg !261

then53:                                           ; preds = %merge49
  ret i64 1, !dbg !262

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !262

merge55:                                          ; preds = %else54
  ret i64 0, !dbg !263
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @load_enum_types_manifest(i64 %0, i64 %1) !dbg !264 {
entry:
  %ctx = alloca i64, align 8, !dbg !263
  store i64 %0, ptr %ctx, align 8, !dbg !263
  %content = alloca i64, align 8, !dbg !263
  store i64 %1, ptr %content, align 8, !dbg !263
  %content1 = load i64, ptr %content, align 8, !dbg !275, !tbaa !12
  %call = call i64 @len(i64 %content1), !dbg !275
  %clen = alloca i64, align 8, !dbg !275
  store i64 %call, ptr %clen, align 8, !dbg !275
    #dbg_declare(ptr %clen, !266, !DIExpression(), !276)
  %eq = icmp eq i64 %call, 0, !dbg !275
  %eq.i64 = zext i1 %eq to i64, !dbg !275
  %cond = trunc i64 %eq.i64 to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

then:                                             ; preds = %entry
  ret i64 0, !dbg !277

else:                                             ; preds = %entry
  br label %merge, !dbg !277

merge:                                            ; preds = %else
  %line_start = alloca i64, align 8, !dbg !278
  store i64 0, ptr %line_start, align 8, !dbg !278, !tbaa !12
    #dbg_declare(ptr %line_start, !267, !DIExpression(), !279)
  %pos = alloca i64, align 8, !dbg !280
  store i64 0, ptr %pos, align 8, !dbg !280, !tbaa !12
    #dbg_declare(ptr %pos, !268, !DIExpression(), !281)
  %loaded = alloca i64, align 8, !dbg !282
  store i64 0, ptr %loaded, align 8, !dbg !282, !tbaa !12
    #dbg_declare(ptr %loaded, !269, !DIExpression(), !283)
  %skipped_scalar = alloca i64, align 8, !dbg !284
  store i64 0, ptr %skipped_scalar, align 8, !dbg !284, !tbaa !12
    #dbg_declare(ptr %skipped_scalar, !270, !DIExpression(), !285)
  br label %while.cond, !dbg !286

while.cond:                                       ; preds = %merge26, %merge
  %pos2 = load i64, ptr %pos, align 8, !dbg !286, !tbaa !12
  %le = icmp sle i64 %pos2, %call, !dbg !286
  %le.i64 = zext i1 %le to i64, !dbg !286
  %cond3 = trunc i64 %le.i64 to i1, !dbg !286
  br i1 %cond3, label %while.body, label %while.end, !dbg !286

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !287
  store i64 0, ptr %is_nl, align 8, !dbg !287, !tbaa !12
    #dbg_declare(ptr %is_nl, !271, !DIExpression(), !288)
  %pos4 = load i64, ptr %pos, align 8, !dbg !287, !tbaa !12
  %lt = icmp slt i64 %pos4, %call, !dbg !287
  %lt.i64 = zext i1 %lt to i64, !dbg !287
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !287
  br i1 %cond5, label %then6, label %else7, !dbg !287

while.end:                                        ; preds = %while.cond
  %loaded62 = load i64, ptr %loaded, align 8, !dbg !289, !tbaa !12
  %gt63 = icmp sgt i64 %loaded62, 0, !dbg !289
  %gt.i6464 = zext i1 %gt63 to i64, !dbg !289
  %or.l65 = trunc i64 %gt.i6464 to i1, !dbg !289
  br i1 %or.l65, label %or.merge67, label %or.rhs66, !dbg !289

then6:                                            ; preds = %while.body
  %content9 = load i64, ptr %content, align 8, !dbg !287, !tbaa !12
  %pos10 = load i64, ptr %pos, align 8, !dbg !287, !tbaa !12
  %call11 = call i64 @byte_at(i64 %content9, i64 %pos10), !dbg !287
  %eq12 = icmp eq i64 %call11, 10, !dbg !287
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !287
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !287
  br i1 %cond14, label %then15, label %else16, !dbg !287

else7:                                            ; preds = %while.body
  br label %merge8, !dbg !290

merge8:                                           ; preds = %else7, %merge17
  %ifval18 = phi i64 [ %ifval, %merge17 ], [ 0, %else7 ], !dbg !290
  %pos19 = load i64, ptr %pos, align 8, !dbg !291, !tbaa !12
  %eq20 = icmp eq i64 %pos19, %call, !dbg !291
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !291
  %at_end = alloca i64, align 8, !dbg !291
  store i64 %eq.i6421, ptr %at_end, align 8, !dbg !291
    #dbg_declare(ptr %at_end, !272, !DIExpression(), !292)
  %is_nl22 = load i64, ptr %is_nl, align 8, !dbg !291, !tbaa !12
  %or.l = trunc i64 %is_nl22 to i1, !dbg !291
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !291

then15:                                           ; preds = %then6
  store i64 1, ptr %is_nl, align 8, !dbg !290, !tbaa !12
  br label %merge17, !dbg !290

else16:                                           ; preds = %then6
  br label %merge17, !dbg !290

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ 1, %then15 ], [ 0, %else16 ], !dbg !290
  br label %merge8, !dbg !290

or.rhs:                                           ; preds = %merge8
  br label %or.merge, !dbg !291

or.merge:                                         ; preds = %or.rhs, %merge8
  %or = phi i64 [ 1, %merge8 ], [ %eq.i6421, %or.rhs ], !dbg !291
  %cond23 = trunc i64 %or to i1, !dbg !291
  br i1 %cond23, label %then24, label %else25, !dbg !291

then24:                                           ; preds = %or.merge
  %pos27 = load i64, ptr %pos, align 8, !dbg !291, !tbaa !12
  %line_start28 = load i64, ptr %line_start, align 8, !dbg !291, !tbaa !12
  %gt = icmp sgt i64 %pos27, %line_start28, !dbg !291
  %gt.i64 = zext i1 %gt to i64, !dbg !291
  %cond29 = trunc i64 %gt.i64 to i1, !dbg !291
  br i1 %cond29, label %then30, label %else31, !dbg !291

else25:                                           ; preds = %or.merge
  br label %merge26, !dbg !293

merge26:                                          ; preds = %else25, %merge32
  %ifval59 = phi i64 [ %add58, %merge32 ], [ 0, %else25 ], !dbg !293
  %pos60 = load i64, ptr %pos, align 8, !dbg !289, !tbaa !12
  %add61 = add i64 %pos60, 1, !dbg !289
  store i64 %add61, ptr %pos, align 8, !dbg !289, !tbaa !12
  br label %while.cond, !dbg !289

then30:                                           ; preds = %then24
  %content33 = load i64, ptr %content, align 8, !dbg !294, !tbaa !12
  %line_start34 = load i64, ptr %line_start, align 8, !dbg !294, !tbaa !12
  %pos35 = load i64, ptr %pos, align 8, !dbg !294, !tbaa !12
  %call36 = call i64 @slice(i64 %content33, i64 %line_start34, i64 %pos35), !dbg !294
  %line = alloca i64, align 8, !dbg !294
  store i64 %call36, ptr %line, align 8, !dbg !294
    #dbg_declare(ptr %line, !273, !DIExpression(), !295)
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !296, !tbaa !12
  %call38 = call i64 @parse_enum_types_line(i64 %ctx37, i64 %call36), !dbg !296
  %r = alloca i64, align 8, !dbg !296
  store i64 %call38, ptr %r, align 8, !dbg !296
    #dbg_declare(ptr %r, !274, !DIExpression(), !297)
  %eq39 = icmp eq i64 %call38, 1, !dbg !296
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !296
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !296
  br i1 %cond41, label %then42, label %else43, !dbg !296

else31:                                           ; preds = %then24
  br label %merge32, !dbg !298

merge32:                                          ; preds = %else31, %merge52
  %ifval56 = phi i64 [ %ifval55, %merge52 ], [ 0, %else31 ], !dbg !298
  %pos57 = load i64, ptr %pos, align 8, !dbg !293, !tbaa !12
  %add58 = add i64 %pos57, 1, !dbg !293
  store i64 %add58, ptr %line_start, align 8, !dbg !293, !tbaa !12
  br label %merge26, !dbg !293

then42:                                           ; preds = %then30
  %loaded45 = load i64, ptr %loaded, align 8, !dbg !299, !tbaa !12
  %add = add i64 %loaded45, 1, !dbg !299
  store i64 %add, ptr %loaded, align 8, !dbg !299, !tbaa !12
  br label %merge44, !dbg !299

else43:                                           ; preds = %then30
  br label %merge44, !dbg !299

merge44:                                          ; preds = %else43, %then42
  %ifval46 = phi i64 [ %add, %then42 ], [ 0, %else43 ], !dbg !299
  %eq47 = icmp eq i64 %call38, 2, !dbg !299
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !299
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !299
  br i1 %cond49, label %then50, label %else51, !dbg !299

then50:                                           ; preds = %merge44
  %skipped_scalar53 = load i64, ptr %skipped_scalar, align 8, !dbg !298, !tbaa !12
  %add54 = add i64 %skipped_scalar53, 1, !dbg !298
  store i64 %add54, ptr %skipped_scalar, align 8, !dbg !298, !tbaa !12
  br label %merge52, !dbg !298

else51:                                           ; preds = %merge44
  br label %merge52, !dbg !298

merge52:                                          ; preds = %else51, %then50
  %ifval55 = phi i64 [ %add54, %then50 ], [ 0, %else51 ], !dbg !298
  br label %merge32, !dbg !298

or.rhs66:                                         ; preds = %while.end
  %skipped_scalar68 = load i64, ptr %skipped_scalar, align 8, !dbg !289, !tbaa !12
  %gt69 = icmp sgt i64 %skipped_scalar68, 0, !dbg !289
  %gt.i6470 = zext i1 %gt69 to i64, !dbg !289
  br label %or.merge67, !dbg !289

or.merge67:                                       ; preds = %or.rhs66, %while.end
  %or71 = phi i64 [ 1, %while.end ], [ %gt.i6470, %or.rhs66 ], !dbg !289
  %cond72 = trunc i64 %or71 to i1, !dbg !289
  br i1 %cond72, label %then73, label %else74, !dbg !289

then73:                                           ; preds = %or.merge67
  %call76 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !289
  %loaded77 = load i64, ptr %loaded, align 8, !dbg !289, !tbaa !12
  %call78 = call i64 @__vela_i64_to_string(i64 %loaded77), !dbg !289
  %call79 = call i64 @eprint(i64 %call78), !dbg !289
  %call80 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !289
  %skipped_scalar81 = load i64, ptr %skipped_scalar, align 8, !dbg !289, !tbaa !12
  %call82 = call i64 @__vela_i64_to_string(i64 %skipped_scalar81), !dbg !289
  %call83 = call i64 @eprint(i64 %call82), !dbg !289
  %call84 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !289
  br label %merge75, !dbg !289

else74:                                           ; preds = %or.merge67
  br label %merge75, !dbg !289

merge75:                                          ; preds = %else74, %then73
  %ifval85 = phi i64 [ %call84, %then73 ], [ 0, %else74 ], !dbg !289
  ret i64 %ifval85, !dbg !289
}

define internal i64 @parse_enum_types_line(i64 %0, i64 %1) !dbg !140 {
entry:
  %ctx = alloca i64, align 8, !dbg !289
  store i64 %0, ptr %ctx, align 8, !dbg !289
  %line_in = alloca i64, align 8, !dbg !289
  store i64 %1, ptr %line_in, align 8, !dbg !289
  %llen = alloca i64, align 8, !dbg !300
  %line_in1 = load i64, ptr %line_in, align 8, !dbg !300, !tbaa !12
  %call = call i64 @len(i64 %line_in1), !dbg !300
  store i64 %call, ptr %llen, align 8, !dbg !300, !tbaa !12
    #dbg_declare(ptr %llen, !142, !DIExpression(), !301)
  %llen2 = load i64, ptr %llen, align 8, !dbg !300, !tbaa !12
  %eq = icmp eq i64 %llen2, 0, !dbg !300
  %eq.i64 = zext i1 %eq to i64, !dbg !300
  %cond = trunc i64 %eq.i64 to i1, !dbg !300
  br i1 %cond, label %then, label %else, !dbg !300

then:                                             ; preds = %entry
  ret i64 0, !dbg !302

else:                                             ; preds = %entry
  br label %merge, !dbg !302

merge:                                            ; preds = %else
  %line_in3 = load i64, ptr %line_in, align 8, !dbg !302, !tbaa !12
  %call4 = call i64 @byte_at(i64 %line_in3, i64 0), !dbg !302
  %eq5 = icmp eq i64 %call4, 35, !dbg !302
  %eq.i646 = zext i1 %eq5 to i64, !dbg !302
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !302
  br i1 %cond7, label %then8, label %else9, !dbg !302

then8:                                            ; preds = %merge
  ret i64 0, !dbg !303

else9:                                            ; preds = %merge
  br label %merge10, !dbg !303

merge10:                                          ; preds = %else9
  %line = alloca i64, align 8, !dbg !304
  %line_in11 = load i64, ptr %line_in, align 8, !dbg !304, !tbaa !12
  store i64 %line_in11, ptr %line, align 8, !dbg !304, !tbaa !12
    #dbg_declare(ptr %line, !143, !DIExpression(), !305)
  %llen12 = load i64, ptr %llen, align 8, !dbg !304, !tbaa !12
  %gt = icmp sgt i64 %llen12, 0, !dbg !304
  %gt.i64 = zext i1 %gt to i64, !dbg !304
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !304
  br i1 %cond13, label %then14, label %else15, !dbg !304

then14:                                           ; preds = %merge10
  %line_in17 = load i64, ptr %line_in, align 8, !dbg !304, !tbaa !12
  %llen18 = load i64, ptr %llen, align 8, !dbg !304, !tbaa !12
  %sub = sub i64 %llen18, 1, !dbg !304
  %call19 = call i64 @byte_at(i64 %line_in17, i64 %sub), !dbg !304
  %eq20 = icmp eq i64 %call19, 13, !dbg !304
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !304
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !304
  br i1 %cond22, label %then23, label %else24, !dbg !304

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !306

merge16:                                          ; preds = %else15, %merge25
  %ifval39 = phi i64 [ %ifval, %merge25 ], [ 0, %else15 ], !dbg !306
  %enum_type = alloca i64, align 8, !dbg !307
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %enum_type, align 8, !dbg !307, !tbaa !12
    #dbg_declare(ptr %enum_type, !144, !DIExpression(), !308)
  %variant_name = alloca i64, align 8, !dbg !309
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !309, !tbaa !12
    #dbg_declare(ptr %variant_name, !145, !DIExpression(), !310)
  %payload_type = alloca i64, align 8, !dbg !311
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %payload_type, align 8, !dbg !311, !tbaa !12
    #dbg_declare(ptr %payload_type, !146, !DIExpression(), !312)
  %col = alloca i64, align 8, !dbg !313
  store i64 0, ptr %col, align 8, !dbg !313, !tbaa !12
    #dbg_declare(ptr %col, !147, !DIExpression(), !314)
  %fstart = alloca i64, align 8, !dbg !315
  store i64 0, ptr %fstart, align 8, !dbg !315, !tbaa !12
    #dbg_declare(ptr %fstart, !148, !DIExpression(), !316)
  %i = alloca i64, align 8, !dbg !317
  store i64 0, ptr %i, align 8, !dbg !317, !tbaa !12
    #dbg_declare(ptr %i, !149, !DIExpression(), !318)
  br label %while.cond, !dbg !319

then23:                                           ; preds = %then14
  %line_in26 = load i64, ptr %line_in, align 8, !dbg !320, !tbaa !12
  %llen27 = load i64, ptr %llen, align 8, !dbg !320, !tbaa !12
  %sub28 = sub i64 %llen27, 1, !dbg !320
  %call29 = call i64 @slice(i64 %line_in26, i64 0, i64 %sub28), !dbg !320
  store i64 %call29, ptr %line, align 8, !dbg !320, !tbaa !12
  %llen30 = load i64, ptr %llen, align 8, !dbg !321, !tbaa !12
  %sub31 = sub i64 %llen30, 1, !dbg !321
  store i64 %sub31, ptr %llen, align 8, !dbg !321, !tbaa !12
  %llen32 = load i64, ptr %llen, align 8, !dbg !321, !tbaa !12
  %eq33 = icmp eq i64 %llen32, 0, !dbg !321
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !321
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !321
  br i1 %cond35, label %then36, label %else37, !dbg !321

else24:                                           ; preds = %then14
  br label %merge25, !dbg !306

merge25:                                          ; preds = %else24, %merge38
  %ifval = phi i64 [ 0, %merge38 ], [ 0, %else24 ], !dbg !306
  br label %merge16, !dbg !306

then36:                                           ; preds = %then23
  ret i64 0, !dbg !306

else37:                                           ; preds = %then23
  br label %merge38, !dbg !306

merge38:                                          ; preds = %else37
  br label %merge25, !dbg !306

while.cond:                                       ; preds = %merge66, %merge16
  %i40 = load i64, ptr %i, align 8, !dbg !319, !tbaa !12
  %llen41 = load i64, ptr %llen, align 8, !dbg !319, !tbaa !12
  %le = icmp sle i64 %i40, %llen41, !dbg !319
  %le.i64 = zext i1 %le to i64, !dbg !319
  %cond42 = trunc i64 %le.i64 to i1, !dbg !319
  br i1 %cond42, label %while.body, label %while.end, !dbg !319

while.body:                                       ; preds = %while.cond
  %i43 = load i64, ptr %i, align 8, !dbg !322, !tbaa !12
  %llen44 = load i64, ptr %llen, align 8, !dbg !322, !tbaa !12
  %eq45 = icmp eq i64 %i43, %llen44, !dbg !322
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !322
  %at_end = alloca i64, align 8, !dbg !322
  store i64 %eq.i6446, ptr %at_end, align 8, !dbg !322
    #dbg_declare(ptr %at_end, !150, !DIExpression(), !323)
  %is_tab = alloca i64, align 8, !dbg !324
  store i64 0, ptr %is_tab, align 8, !dbg !324, !tbaa !12
    #dbg_declare(ptr %is_tab, !151, !DIExpression(), !325)
  %not.cmp = icmp eq i64 %eq.i6446, 0, !dbg !324
  %not = zext i1 %not.cmp to i64, !dbg !324
  %cond47 = trunc i64 %not to i1, !dbg !324
  br i1 %cond47, label %then48, label %else49, !dbg !324

while.end:                                        ; preds = %while.cond
  %enum_type113 = load i64, ptr %enum_type, align 8, !dbg !326, !tbaa !12
  %call114 = call i64 @len(i64 %enum_type113), !dbg !326
  %eq115 = icmp eq i64 %call114, 0, !dbg !326
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !326
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !326
  br i1 %cond117, label %then118, label %else119, !dbg !326

then48:                                           ; preds = %while.body
  %line51 = load i64, ptr %line, align 8, !dbg !324, !tbaa !12
  %i52 = load i64, ptr %i, align 8, !dbg !324, !tbaa !12
  %call53 = call i64 @byte_at(i64 %line51, i64 %i52), !dbg !324
  %eq54 = icmp eq i64 %call53, 9, !dbg !324
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !324
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !324
  br i1 %cond56, label %then57, label %else58, !dbg !324

else49:                                           ; preds = %while.body
  br label %merge50, !dbg !327

merge50:                                          ; preds = %else49, %merge59
  %ifval61 = phi i64 [ %ifval60, %merge59 ], [ 0, %else49 ], !dbg !327
  %is_tab62 = load i64, ptr %is_tab, align 8, !dbg !327, !tbaa !12
  %or.l = trunc i64 %is_tab62 to i1, !dbg !327
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !327

then57:                                           ; preds = %then48
  store i64 1, ptr %is_tab, align 8, !dbg !327, !tbaa !12
  br label %merge59, !dbg !327

else58:                                           ; preds = %then48
  br label %merge59, !dbg !327

merge59:                                          ; preds = %else58, %then57
  %ifval60 = phi i64 [ 1, %then57 ], [ 0, %else58 ], !dbg !327
  br label %merge50, !dbg !327

or.rhs:                                           ; preds = %merge50
  br label %or.merge, !dbg !327

or.merge:                                         ; preds = %or.rhs, %merge50
  %or = phi i64 [ 1, %merge50 ], [ %eq.i6446, %or.rhs ], !dbg !327
  %cond63 = trunc i64 %or to i1, !dbg !327
  br i1 %cond63, label %then64, label %else65, !dbg !327

then64:                                           ; preds = %or.merge
  %field = alloca i64, align 8, !dbg !328
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !328, !tbaa !12
    #dbg_declare(ptr %field, !152, !DIExpression(), !329)
  %i67 = load i64, ptr %i, align 8, !dbg !328, !tbaa !12
  %fstart68 = load i64, ptr %fstart, align 8, !dbg !328, !tbaa !12
  %gt69 = icmp sgt i64 %i67, %fstart68, !dbg !328
  %gt.i6470 = zext i1 %gt69 to i64, !dbg !328
  %cond71 = trunc i64 %gt.i6470 to i1, !dbg !328
  br i1 %cond71, label %then72, label %else73, !dbg !328

else65:                                           ; preds = %or.merge
  br label %merge66, !dbg !330

merge66:                                          ; preds = %else65, %merge104
  %ifval110 = phi i64 [ %add109, %merge104 ], [ 0, %else65 ], !dbg !330
  %i111 = load i64, ptr %i, align 8, !dbg !326, !tbaa !12
  %add112 = add i64 %i111, 1, !dbg !326
  store i64 %add112, ptr %i, align 8, !dbg !326, !tbaa !12
  br label %while.cond, !dbg !326

then72:                                           ; preds = %then64
  %line75 = load i64, ptr %line, align 8, !dbg !331, !tbaa !12
  %fstart76 = load i64, ptr %fstart, align 8, !dbg !331, !tbaa !12
  %i77 = load i64, ptr %i, align 8, !dbg !331, !tbaa !12
  %call78 = call i64 @slice(i64 %line75, i64 %fstart76, i64 %i77), !dbg !331
  store i64 %call78, ptr %field, align 8, !dbg !331, !tbaa !12
  br label %merge74, !dbg !331

else73:                                           ; preds = %then64
  br label %merge74, !dbg !331

merge74:                                          ; preds = %else73, %then72
  %ifval79 = phi i64 [ %call78, %then72 ], [ 0, %else73 ], !dbg !331
  %col80 = load i64, ptr %col, align 8, !dbg !331, !tbaa !12
  %eq81 = icmp eq i64 %col80, 0, !dbg !331
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !331
  %cond83 = trunc i64 %eq.i6482 to i1, !dbg !331
  br i1 %cond83, label %then84, label %else85, !dbg !331

then84:                                           ; preds = %merge74
  %field87 = load i64, ptr %field, align 8, !dbg !332, !tbaa !12
  store i64 %field87, ptr %enum_type, align 8, !dbg !332, !tbaa !12
  br label %merge86, !dbg !332

else85:                                           ; preds = %merge74
  br label %merge86, !dbg !332

merge86:                                          ; preds = %else85, %then84
  %ifval88 = phi i64 [ %field87, %then84 ], [ 0, %else85 ], !dbg !332
  %col89 = load i64, ptr %col, align 8, !dbg !332, !tbaa !12
  %eq90 = icmp eq i64 %col89, 1, !dbg !332
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !332
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !332
  br i1 %cond92, label %then93, label %else94, !dbg !332

then93:                                           ; preds = %merge86
  %field96 = load i64, ptr %field, align 8, !dbg !333, !tbaa !12
  store i64 %field96, ptr %variant_name, align 8, !dbg !333, !tbaa !12
  br label %merge95, !dbg !333

else94:                                           ; preds = %merge86
  br label %merge95, !dbg !333

merge95:                                          ; preds = %else94, %then93
  %ifval97 = phi i64 [ %field96, %then93 ], [ 0, %else94 ], !dbg !333
  %col98 = load i64, ptr %col, align 8, !dbg !333, !tbaa !12
  %eq99 = icmp eq i64 %col98, 2, !dbg !333
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !333
  %cond101 = trunc i64 %eq.i64100 to i1, !dbg !333
  br i1 %cond101, label %then102, label %else103, !dbg !333

then102:                                          ; preds = %merge95
  %field105 = load i64, ptr %field, align 8, !dbg !334, !tbaa !12
  store i64 %field105, ptr %payload_type, align 8, !dbg !334, !tbaa !12
  br label %merge104, !dbg !334

else103:                                          ; preds = %merge95
  br label %merge104, !dbg !334

merge104:                                         ; preds = %else103, %then102
  %ifval106 = phi i64 [ %field105, %then102 ], [ 0, %else103 ], !dbg !334
  %col107 = load i64, ptr %col, align 8, !dbg !335, !tbaa !12
  %add = add i64 %col107, 1, !dbg !335
  store i64 %add, ptr %col, align 8, !dbg !335, !tbaa !12
  %i108 = load i64, ptr %i, align 8, !dbg !330, !tbaa !12
  %add109 = add i64 %i108, 1, !dbg !330
  store i64 %add109, ptr %fstart, align 8, !dbg !330, !tbaa !12
  br label %merge66, !dbg !330

then118:                                          ; preds = %while.end
  ret i64 0, !dbg !336

else119:                                          ; preds = %while.end
  br label %merge120, !dbg !336

merge120:                                         ; preds = %else119
  %variant_name121 = load i64, ptr %variant_name, align 8, !dbg !336, !tbaa !12
  %call122 = call i64 @len(i64 %variant_name121), !dbg !336
  %eq123 = icmp eq i64 %call122, 0, !dbg !336
  %eq.i64124 = zext i1 %eq123 to i64, !dbg !336
  %cond125 = trunc i64 %eq.i64124 to i1, !dbg !336
  br i1 %cond125, label %then126, label %else127, !dbg !336

then126:                                          ; preds = %merge120
  ret i64 0, !dbg !337

else127:                                          ; preds = %merge120
  br label %merge128, !dbg !337

merge128:                                         ; preds = %else127
  %payload_type129 = load i64, ptr %payload_type, align 8, !dbg !337, !tbaa !12
  %call130 = call i64 @len(i64 %payload_type129), !dbg !337
  %eq131 = icmp eq i64 %call130, 0, !dbg !337
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !337
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !337
  br i1 %cond133, label %then134, label %else135, !dbg !337

then134:                                          ; preds = %merge128
  ret i64 0, !dbg !338

else135:                                          ; preds = %merge128
  br label %merge136, !dbg !338

merge136:                                         ; preds = %else135
  %payload_type137 = load i64, ptr %payload_type, align 8, !dbg !338, !tbaa !12
  %call138 = call i64 @is_llvm_scalar_type(i64 %payload_type137), !dbg !338
  %cond139 = trunc i64 %call138 to i1, !dbg !338
  br i1 %cond139, label %then140, label %else141, !dbg !338

then140:                                          ; preds = %merge136
  ret i64 2, !dbg !339

else141:                                          ; preds = %merge136
  br label %merge142, !dbg !339

merge142:                                         ; preds = %else141
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !339, !tbaa !12
  %enum_type144 = load i64, ptr %enum_type, align 8, !dbg !339, !tbaa !12
  %variant_name145 = load i64, ptr %variant_name, align 8, !dbg !339, !tbaa !12
  %call146 = call i64 @CodegenCtx.lookup_enum_payload_type(i64 %ctx143, i64 %enum_type144, i64 %variant_name145), !dbg !339
  %call147 = call i64 @List.len(i64 %call146), !dbg !339
  %gt148 = icmp sgt i64 %call147, 0, !dbg !339
  %gt.i64149 = zext i1 %gt148 to i64, !dbg !339
  %cond150 = trunc i64 %gt.i64149 to i1, !dbg !339
  br i1 %cond150, label %then151, label %else152, !dbg !339

then151:                                          ; preds = %merge142
  ret i64 0, !dbg !340

else152:                                          ; preds = %merge142
  br label %merge153, !dbg !340

merge153:                                         ; preds = %else152
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !340, !tbaa !12
  %enum_type155 = load i64, ptr %enum_type, align 8, !dbg !340, !tbaa !12
  %variant_name156 = load i64, ptr %variant_name, align 8, !dbg !340, !tbaa !12
  %payload_type157 = load i64, ptr %payload_type, align 8, !dbg !340, !tbaa !12
  %call158 = call i64 @CodegenCtx.register_enum_payload(i64 %ctx154, i64 %enum_type155, i64 %variant_name156, i64 %payload_type157), !dbg !340
  ret i64 1, !dbg !139
}

declare i64 @CodegenCtx.lookup_enum_payload_type(i64, i64, i64)

declare i64 @CodegenCtx.register_enum_payload(i64, i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/manifest.vl", directory: ".")
!2 = distinct !DISubprogram(name: "slurp_manifest", linkageName: "slurp_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "fd", scope: !2, file: !1, line: 40, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "size", scope: !2, file: !1, line: 48, type: !7)
!9 = !DILocalVariable(name: "buf", scope: !2, file: !1, line: 54, type: !7)
!10 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 59, type: !7)
!11 = !DILocation(line: 40, column: 5, scope: !2)
!12 = !{!13, !13, i64 0}
!13 = !{!"vela_i64", !14, i64 0}
!14 = !{!"omnipotent_char", !15, i64 0}
!15 = !{!"Vela TBAA"}
!16 = !DILocation(line: 40, scope: !2)
!17 = !DILocation(line: 46, column: 9, scope: !2)
!18 = !DILocation(line: 48, column: 5, scope: !2)
!19 = !DILocation(line: 48, scope: !2)
!20 = !DILocation(line: 52, column: 9, scope: !2)
!21 = !DILocation(line: 54, column: 5, scope: !2)
!22 = !DILocation(line: 54, scope: !2)
!23 = !DILocation(line: 57, column: 9, scope: !2)
!24 = !DILocation(line: 59, column: 5, scope: !2)
!25 = !DILocation(line: 59, scope: !2)
!26 = !DILocation(line: 64, column: 16, scope: !2)
!27 = !DILocation(line: 62, column: 9, scope: !2)
!28 = !DILocation(line: 65, column: 5, scope: !2)
!29 = distinct !DISubprogram(name: "read_struct_types_file", linkageName: "read_struct_types_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 69, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "read_func_types_file", linkageName: "read_func_types_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 74, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "read_enum_types_file", linkageName: "read_enum_types_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 79, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "load_struct_types_manifest", linkageName: "load_struct_types_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38, !39, !40, !41, !42, !43, !44, !45, !46}
!37 = !DILocalVariable(name: "clen", scope: !35, file: !1, line: 86, type: !7)
!38 = !DILocalVariable(name: "max_index_types", scope: !35, file: !1, line: 89, type: !7)
!39 = !DILocalVariable(name: "max_index_values", scope: !35, file: !1, line: 90, type: !7)
!40 = !DILocalVariable(name: "line_start", scope: !35, file: !1, line: 92, type: !7)
!41 = !DILocalVariable(name: "pos", scope: !35, file: !1, line: 93, type: !7)
!42 = !DILocalVariable(name: "loaded", scope: !35, file: !1, line: 94, type: !7)
!43 = !DILocalVariable(name: "is_nl", scope: !35, file: !1, line: 96, type: !7)
!44 = !DILocalVariable(name: "at_end", scope: !35, file: !1, line: 102, type: !7)
!45 = !DILocalVariable(name: "line", scope: !35, file: !1, line: 105, type: !7)
!46 = !DILocalVariable(name: "ti", scope: !35, file: !1, line: 115, type: !7)
!47 = !DILocation(line: 86, column: 5, scope: !35)
!48 = !DILocation(line: 86, scope: !35)
!49 = !DILocation(line: 87, column: 20, scope: !35)
!50 = !DILocation(line: 89, column: 5, scope: !35)
!51 = !DILocation(line: 89, scope: !35)
!52 = !DILocation(line: 90, column: 5, scope: !35)
!53 = !DILocation(line: 90, scope: !35)
!54 = !DILocation(line: 92, column: 5, scope: !35)
!55 = !DILocation(line: 92, scope: !35)
!56 = !DILocation(line: 93, column: 5, scope: !35)
!57 = !DILocation(line: 93, scope: !35)
!58 = !DILocation(line: 94, column: 5, scope: !35)
!59 = !DILocation(line: 94, scope: !35)
!60 = !DILocation(line: 95, column: 5, scope: !35)
!61 = !DILocation(line: 96, column: 9, scope: !35)
!62 = !DILocation(line: 96, scope: !35)
!63 = !DILocation(line: 115, column: 5, scope: !35)
!64 = !DILocation(line: 115, scope: !35)
!65 = !DILocation(line: 116, column: 5, scope: !35)
!66 = !DILocation(line: 99, column: 23, scope: !35)
!67 = !DILocation(line: 102, column: 9, scope: !35)
!68 = !DILocation(line: 102, scope: !35)
!69 = !DILocation(line: 110, column: 24, scope: !35)
!70 = !DILocation(line: 112, column: 13, scope: !35)
!71 = !DILocation(line: 105, column: 17, scope: !35)
!72 = !DILocation(line: 105, scope: !35)
!73 = !{!74, !74, i64 0}
!74 = !{!"vela_ptr", !14, i64 0}
!75 = !DILocation(line: 107, column: 28, scope: !35)
!76 = !DILocation(line: 118, column: 12, scope: !35)
!77 = distinct !DISubprogram(name: "parse_one_line", linkageName: "parse_one_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91}
!79 = !DILocalVariable(name: "llen", scope: !77, file: !1, line: 131, type: !7)
!80 = !DILocalVariable(name: "fields", scope: !77, file: !1, line: 135, type: !7)
!81 = !DILocalVariable(name: "fstart", scope: !77, file: !1, line: 136, type: !7)
!82 = !DILocalVariable(name: "i", scope: !77, file: !1, line: 137, type: !7)
!83 = !DILocalVariable(name: "at_end", scope: !77, file: !1, line: 139, type: !7)
!84 = !DILocalVariable(name: "is_tab", scope: !77, file: !1, line: 140, type: !7)
!85 = !DILocalVariable(name: "ty", scope: !77, file: !1, line: 157, type: !7)
!86 = !DILocalVariable(name: "fld", scope: !77, file: !1, line: 158, type: !7)
!87 = !DILocalVariable(name: "ftype", scope: !77, file: !1, line: 159, type: !7)
!88 = !DILocalVariable(name: "idx_str", scope: !77, file: !1, line: 160, type: !7)
!89 = !DILocalVariable(name: "idx", scope: !77, file: !1, line: 163, type: !7)
!90 = !DILocalVariable(name: "ti", scope: !77, file: !1, line: 167, type: !7)
!91 = !DILocalVariable(name: "found", scope: !77, file: !1, line: 168, type: !7)
!92 = !DILocation(line: 131, column: 5, scope: !77)
!93 = !DILocation(line: 131, scope: !77)
!94 = !DILocation(line: 132, column: 20, scope: !77)
!95 = !DILocation(line: 133, column: 32, scope: !77)
!96 = !DILocation(line: 135, column: 5, scope: !77)
!97 = !DILocation(line: 135, scope: !77)
!98 = !DILocation(line: 136, column: 5, scope: !77)
!99 = !DILocation(line: 136, scope: !77)
!100 = !DILocation(line: 137, column: 5, scope: !77)
!101 = !DILocation(line: 137, scope: !77)
!102 = !DILocation(line: 138, column: 5, scope: !77)
!103 = !DILocation(line: 139, column: 9, scope: !77)
!104 = !DILocation(line: 139, scope: !77)
!105 = !DILocation(line: 140, column: 9, scope: !77)
!106 = !DILocation(line: 140, scope: !77)
!107 = !DILocation(line: 154, column: 11, scope: !77)
!108 = !DILocation(line: 143, column: 24, scope: !77)
!109 = !DILocation(line: 152, column: 20, scope: !77)
!110 = !DILocation(line: 156, column: 27, scope: !77)
!111 = !DILocation(line: 157, column: 5, scope: !77)
!112 = !DILocation(line: 157, scope: !77)
!113 = !DILocation(line: 158, column: 5, scope: !77)
!114 = !DILocation(line: 158, scope: !77)
!115 = !DILocation(line: 159, column: 5, scope: !77)
!116 = !DILocation(line: 159, scope: !77)
!117 = !DILocation(line: 160, column: 5, scope: !77)
!118 = !DILocation(line: 160, scope: !77)
!119 = !DILocation(line: 161, column: 24, scope: !77)
!120 = !DILocation(line: 162, column: 25, scope: !77)
!121 = !DILocation(line: 163, column: 5, scope: !77)
!122 = !DILocation(line: 163, scope: !77)
!123 = !DILocation(line: 167, column: 5, scope: !77)
!124 = !DILocation(line: 167, scope: !77)
!125 = !DILocation(line: 168, column: 5, scope: !77)
!126 = !DILocation(line: 168, scope: !77)
!127 = !DILocation(line: 169, column: 5, scope: !77)
!128 = !DILocation(line: 177, column: 16, scope: !77)
!129 = !DILocation(line: 172, column: 28, scope: !77)
!130 = !DILocation(line: 174, column: 19, scope: !77)
!131 = !DILocation(line: 175, column: 16, scope: !77)
!132 = !DILocation(line: 184, column: 5, scope: !77)
!133 = distinct !DISubprogram(name: "parse_u64_str", linkageName: "parse_u64_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137, !138}
!135 = !DILocalVariable(name: "n", scope: !133, file: !1, line: 432, type: !7)
!136 = !DILocalVariable(name: "i", scope: !133, file: !1, line: 433, type: !7)
!137 = !DILocalVariable(name: "slen", scope: !133, file: !1, line: 434, type: !7)
!138 = !DILocalVariable(name: "b", scope: !133, file: !1, line: 436, type: !7)
!139 = !DILocation(line: 428, column: 5, scope: !140)
!140 = distinct !DISubprogram(name: "parse_enum_types_line", linkageName: "parse_enum_types_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152}
!142 = !DILocalVariable(name: "llen", scope: !140, file: !1, line: 381, type: !7)
!143 = !DILocalVariable(name: "line", scope: !140, file: !1, line: 384, type: !7)
!144 = !DILocalVariable(name: "enum_type", scope: !140, file: !1, line: 395, type: !7)
!145 = !DILocalVariable(name: "variant_name", scope: !140, file: !1, line: 396, type: !7)
!146 = !DILocalVariable(name: "payload_type", scope: !140, file: !1, line: 397, type: !7)
!147 = !DILocalVariable(name: "col", scope: !140, file: !1, line: 398, type: !7)
!148 = !DILocalVariable(name: "fstart", scope: !140, file: !1, line: 399, type: !7)
!149 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 400, type: !7)
!150 = !DILocalVariable(name: "at_end", scope: !140, file: !1, line: 402, type: !7)
!151 = !DILocalVariable(name: "is_tab", scope: !140, file: !1, line: 403, type: !7)
!152 = !DILocalVariable(name: "field", scope: !140, file: !1, line: 410, type: !7)
!153 = !DILocation(line: 432, column: 5, scope: !133)
!154 = !DILocation(line: 432, scope: !133)
!155 = !DILocation(line: 433, column: 5, scope: !133)
!156 = !DILocation(line: 433, scope: !133)
!157 = !DILocation(line: 434, column: 5, scope: !133)
!158 = !DILocation(line: 434, scope: !133)
!159 = !DILocation(line: 435, column: 5, scope: !133)
!160 = !DILocation(line: 436, column: 9, scope: !133)
!161 = !DILocation(line: 436, scope: !133)
!162 = !DILocation(line: 443, column: 5, scope: !133)
!163 = !DILocation(line: 438, column: 13, scope: !133)
!164 = !DILocation(line: 440, column: 11, scope: !133)
!165 = !DILocation(line: 441, column: 11, scope: !133)
!166 = distinct !DISubprogram(name: "load_func_types_manifest", linkageName: "load_func_types_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169, !170, !171, !172, !173, !174, !175, !176}
!168 = !DILocalVariable(name: "clen", scope: !166, file: !1, line: 211, type: !7)
!169 = !DILocalVariable(name: "line_start", scope: !166, file: !1, line: 214, type: !7)
!170 = !DILocalVariable(name: "pos", scope: !166, file: !1, line: 215, type: !7)
!171 = !DILocalVariable(name: "loaded", scope: !166, file: !1, line: 216, type: !7)
!172 = !DILocalVariable(name: "skipped_scalar", scope: !166, file: !1, line: 217, type: !7)
!173 = !DILocalVariable(name: "is_nl", scope: !166, file: !1, line: 219, type: !7)
!174 = !DILocalVariable(name: "at_end", scope: !166, file: !1, line: 225, type: !7)
!175 = !DILocalVariable(name: "line", scope: !166, file: !1, line: 228, type: !7)
!176 = !DILocalVariable(name: "r", scope: !166, file: !1, line: 229, type: !7)
!177 = !DILocation(line: 211, column: 5, scope: !166)
!178 = !DILocation(line: 211, scope: !166)
!179 = !DILocation(line: 212, column: 20, scope: !166)
!180 = !DILocation(line: 214, column: 5, scope: !166)
!181 = !DILocation(line: 214, scope: !166)
!182 = !DILocation(line: 215, column: 5, scope: !166)
!183 = !DILocation(line: 215, scope: !166)
!184 = !DILocation(line: 216, column: 5, scope: !166)
!185 = !DILocation(line: 216, scope: !166)
!186 = !DILocation(line: 217, column: 5, scope: !166)
!187 = !DILocation(line: 217, scope: !166)
!188 = !DILocation(line: 218, column: 5, scope: !166)
!189 = !DILocation(line: 219, column: 9, scope: !166)
!190 = !DILocation(line: 219, scope: !166)
!191 = !DILocation(line: 235, column: 13, scope: !166)
!192 = !DILocation(line: 222, column: 23, scope: !166)
!193 = !DILocation(line: 225, column: 9, scope: !166)
!194 = !DILocation(line: 225, scope: !166)
!195 = !DILocation(line: 233, column: 24, scope: !166)
!196 = !DILocation(line: 228, column: 17, scope: !166)
!197 = !DILocation(line: 228, scope: !166)
!198 = !DILocation(line: 229, column: 17, scope: !166)
!199 = !DILocation(line: 229, scope: !166)
!200 = !DILocation(line: 231, column: 44, scope: !166)
!201 = !DILocation(line: 230, column: 36, scope: !166)
!202 = distinct !DISubprogram(name: "parse_func_types_line", linkageName: "parse_func_types_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205, !206, !207, !208, !209, !210, !211, !212, !213}
!204 = !DILocalVariable(name: "llen", scope: !202, file: !1, line: 250, type: !7)
!205 = !DILocalVariable(name: "line", scope: !202, file: !1, line: 254, type: !7)
!206 = !DILocalVariable(name: "fn_name", scope: !202, file: !1, line: 264, type: !7)
!207 = !DILocalVariable(name: "ret_type", scope: !202, file: !1, line: 265, type: !7)
!208 = !DILocalVariable(name: "col", scope: !202, file: !1, line: 266, type: !7)
!209 = !DILocalVariable(name: "fstart", scope: !202, file: !1, line: 267, type: !7)
!210 = !DILocalVariable(name: "i", scope: !202, file: !1, line: 268, type: !7)
!211 = !DILocalVariable(name: "at_end", scope: !202, file: !1, line: 270, type: !7)
!212 = !DILocalVariable(name: "is_tab", scope: !202, file: !1, line: 271, type: !7)
!213 = !DILocalVariable(name: "field", scope: !202, file: !1, line: 278, type: !7)
!214 = !DILocation(line: 250, column: 5, scope: !202)
!215 = !DILocation(line: 250, scope: !202)
!216 = !DILocation(line: 251, column: 20, scope: !202)
!217 = !DILocation(line: 252, column: 35, scope: !202)
!218 = !DILocation(line: 254, column: 5, scope: !202)
!219 = !DILocation(line: 254, scope: !202)
!220 = !DILocation(line: 259, column: 28, scope: !202)
!221 = !DILocation(line: 264, column: 5, scope: !202)
!222 = !DILocation(line: 264, scope: !202)
!223 = !DILocation(line: 265, column: 5, scope: !202)
!224 = !DILocation(line: 265, scope: !202)
!225 = !DILocation(line: 266, column: 5, scope: !202)
!226 = !DILocation(line: 266, scope: !202)
!227 = !DILocation(line: 267, column: 5, scope: !202)
!228 = !DILocation(line: 267, scope: !202)
!229 = !DILocation(line: 268, column: 5, scope: !202)
!230 = !DILocation(line: 268, scope: !202)
!231 = !DILocation(line: 269, column: 5, scope: !202)
!232 = !DILocation(line: 257, column: 18, scope: !202)
!233 = !DILocation(line: 258, column: 18, scope: !202)
!234 = !DILocation(line: 270, column: 9, scope: !202)
!235 = !DILocation(line: 270, scope: !202)
!236 = !DILocation(line: 271, column: 9, scope: !202)
!237 = !DILocation(line: 271, scope: !202)
!238 = !DILocation(line: 287, column: 11, scope: !202)
!239 = !DILocation(line: 274, column: 24, scope: !202)
!240 = !DILocation(line: 278, column: 13, scope: !202)
!241 = !DILocation(line: 278, scope: !202)
!242 = !DILocation(line: 285, column: 20, scope: !202)
!243 = !DILocation(line: 280, column: 23, scope: !202)
!244 = !DILocation(line: 282, column: 35, scope: !202)
!245 = !DILocation(line: 283, column: 36, scope: !202)
!246 = !DILocation(line: 284, column: 17, scope: !202)
!247 = !DILocation(line: 289, column: 29, scope: !202)
!248 = !DILocation(line: 290, column: 30, scope: !202)
!249 = !DILocation(line: 291, column: 40, scope: !202)
!250 = !DILocation(line: 295, column: 52, scope: !202)
!251 = !DILocation(line: 297, column: 5, scope: !202)
!252 = distinct !DISubprogram(name: "is_llvm_scalar_type", linkageName: "is_llvm_scalar_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!253 = !DILocation(line: 304, column: 22, scope: !252)
!254 = !DILocation(line: 305, column: 21, scope: !252)
!255 = !DILocation(line: 306, column: 20, scope: !252)
!256 = !DILocation(line: 307, column: 20, scope: !252)
!257 = !DILocation(line: 308, column: 21, scope: !252)
!258 = !DILocation(line: 309, column: 21, scope: !252)
!259 = !DILocation(line: 310, column: 21, scope: !252)
!260 = !DILocation(line: 311, column: 22, scope: !252)
!261 = !DILocation(line: 312, column: 21, scope: !252)
!262 = !DILocation(line: 313, column: 21, scope: !252)
!263 = !DILocation(line: 314, column: 5, scope: !252)
!264 = distinct !DISubprogram(name: "load_enum_types_manifest", linkageName: "load_enum_types_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !265)
!265 = !{!266, !267, !268, !269, !270, !271, !272, !273, !274}
!266 = !DILocalVariable(name: "clen", scope: !264, file: !1, line: 342, type: !7)
!267 = !DILocalVariable(name: "line_start", scope: !264, file: !1, line: 345, type: !7)
!268 = !DILocalVariable(name: "pos", scope: !264, file: !1, line: 346, type: !7)
!269 = !DILocalVariable(name: "loaded", scope: !264, file: !1, line: 347, type: !7)
!270 = !DILocalVariable(name: "skipped_scalar", scope: !264, file: !1, line: 348, type: !7)
!271 = !DILocalVariable(name: "is_nl", scope: !264, file: !1, line: 350, type: !7)
!272 = !DILocalVariable(name: "at_end", scope: !264, file: !1, line: 356, type: !7)
!273 = !DILocalVariable(name: "line", scope: !264, file: !1, line: 359, type: !7)
!274 = !DILocalVariable(name: "r", scope: !264, file: !1, line: 360, type: !7)
!275 = !DILocation(line: 342, column: 5, scope: !264)
!276 = !DILocation(line: 342, scope: !264)
!277 = !DILocation(line: 343, column: 20, scope: !264)
!278 = !DILocation(line: 345, column: 5, scope: !264)
!279 = !DILocation(line: 345, scope: !264)
!280 = !DILocation(line: 346, column: 5, scope: !264)
!281 = !DILocation(line: 346, scope: !264)
!282 = !DILocation(line: 347, column: 5, scope: !264)
!283 = !DILocation(line: 347, scope: !264)
!284 = !DILocation(line: 348, column: 5, scope: !264)
!285 = !DILocation(line: 348, scope: !264)
!286 = !DILocation(line: 349, column: 5, scope: !264)
!287 = !DILocation(line: 350, column: 9, scope: !264)
!288 = !DILocation(line: 350, scope: !264)
!289 = !DILocation(line: 366, column: 13, scope: !264)
!290 = !DILocation(line: 353, column: 23, scope: !264)
!291 = !DILocation(line: 356, column: 9, scope: !264)
!292 = !DILocation(line: 356, scope: !264)
!293 = !DILocation(line: 364, column: 24, scope: !264)
!294 = !DILocation(line: 359, column: 17, scope: !264)
!295 = !DILocation(line: 359, scope: !264)
!296 = !DILocation(line: 360, column: 17, scope: !264)
!297 = !DILocation(line: 360, scope: !264)
!298 = !DILocation(line: 362, column: 44, scope: !264)
!299 = !DILocation(line: 361, column: 36, scope: !264)
!300 = !DILocation(line: 381, column: 5, scope: !140)
!301 = !DILocation(line: 381, scope: !140)
!302 = !DILocation(line: 382, column: 20, scope: !140)
!303 = !DILocation(line: 383, column: 35, scope: !140)
!304 = !DILocation(line: 384, column: 5, scope: !140)
!305 = !DILocation(line: 384, scope: !140)
!306 = !DILocation(line: 389, column: 28, scope: !140)
!307 = !DILocation(line: 395, column: 5, scope: !140)
!308 = !DILocation(line: 395, scope: !140)
!309 = !DILocation(line: 396, column: 5, scope: !140)
!310 = !DILocation(line: 396, scope: !140)
!311 = !DILocation(line: 397, column: 5, scope: !140)
!312 = !DILocation(line: 397, scope: !140)
!313 = !DILocation(line: 398, column: 5, scope: !140)
!314 = !DILocation(line: 398, scope: !140)
!315 = !DILocation(line: 399, column: 5, scope: !140)
!316 = !DILocation(line: 399, scope: !140)
!317 = !DILocation(line: 400, column: 5, scope: !140)
!318 = !DILocation(line: 400, scope: !140)
!319 = !DILocation(line: 401, column: 5, scope: !140)
!320 = !DILocation(line: 387, column: 18, scope: !140)
!321 = !DILocation(line: 388, column: 18, scope: !140)
!322 = !DILocation(line: 402, column: 9, scope: !140)
!323 = !DILocation(line: 402, scope: !140)
!324 = !DILocation(line: 403, column: 9, scope: !140)
!325 = !DILocation(line: 403, scope: !140)
!326 = !DILocation(line: 420, column: 11, scope: !140)
!327 = !DILocation(line: 406, column: 24, scope: !140)
!328 = !DILocation(line: 410, column: 13, scope: !140)
!329 = !DILocation(line: 410, scope: !140)
!330 = !DILocation(line: 418, column: 20, scope: !140)
!331 = !DILocation(line: 412, column: 23, scope: !140)
!332 = !DILocation(line: 414, column: 37, scope: !140)
!333 = !DILocation(line: 415, column: 40, scope: !140)
!334 = !DILocation(line: 416, column: 40, scope: !140)
!335 = !DILocation(line: 417, column: 17, scope: !140)
!336 = !DILocation(line: 422, column: 31, scope: !140)
!337 = !DILocation(line: 423, column: 34, scope: !140)
!338 = !DILocation(line: 424, column: 34, scope: !140)
!339 = !DILocation(line: 425, column: 44, scope: !140)
!340 = !DILocation(line: 426, column: 74, scope: !140)

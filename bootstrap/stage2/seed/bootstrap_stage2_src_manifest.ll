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

declare i32 @__libc_open(i64, i32, i32)

declare i64 @__libc_read(i32, i64, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_lseek(i32, i64, i32)

declare i64 @__vela_page_alloc(i64)

declare void @eprint(ptr)

declare void @eprintln(ptr)

declare ptr @__vela_i64_to_string(i64)

define internal ptr @slurp_manifest(i64 %0, ptr %1, ptr %2) !dbg !2 {
entry:
  %path_cstr = alloca i64, align 8
  store i64 %0, ptr %path_cstr, align 8
  %path = alloca ptr, align 8
  store ptr %1, ptr %path, align 8
  %flag_name = alloca ptr, align 8
  store ptr %2, ptr %flag_name, align 8
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !11
  %call = call i32 @__libc_open(i64 %path_cstr1, i32 0, i32 0), !dbg !11
  %p.nat = sext i32 %call to i64, !dbg !11
  %fd = alloca i64, align 8, !dbg !11
  store i64 %p.nat, ptr %fd, align 8, !dbg !11
    #dbg_declare(ptr %fd, !6, !DIExpression(), !12)
  %lt = icmp slt i64 %p.nat, 0, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !11
  %flag_name2 = load ptr, ptr %flag_name, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %flag_name2 to i64, !dbg !11
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !11
  call void @eprint(ptr %a.ptr), !dbg !11
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !11
  %path3 = load ptr, ptr %path, align 8, !dbg !11
  %v.i644 = ptrtoint ptr %path3 to i64, !dbg !11
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !11
  call void @eprintln(ptr %a.ptr5), !dbg !11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.nat to i32, !dbg !14
  %call6 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !14
  %size = alloca i64, align 8, !dbg !14
  store i64 %call6, ptr %size, align 8, !dbg !14
    #dbg_declare(ptr %size, !8, !DIExpression(), !15)
  %a.i327 = trunc i64 %p.nat to i32, !dbg !14
  %call8 = call i64 @__libc_lseek(i32 %a.i327, i64 0, i32 0), !dbg !14
  %le = icmp sle i64 %call6, 0, !dbg !14
  %le.i64 = zext i1 %le to i64, !dbg !14
  %cond9 = trunc i64 %le.i64 to i1, !dbg !14
  br i1 %cond9, label %then10, label %else11, !dbg !14

then10:                                           ; preds = %merge
  %a.i3213 = trunc i64 %p.nat to i32, !dbg !14
  %call14 = call i32 @__libc_close(i32 %a.i3213), !dbg !14
  %p.nat15 = sext i32 %call14 to i64, !dbg !14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !16

else11:                                           ; preds = %merge
  br label %merge12, !dbg !16

merge12:                                          ; preds = %else11
  %add = add i64 %call6, 1, !dbg !17
  %call16 = call i64 @__vela_page_alloc(i64 %add), !dbg !17
  %buf = alloca i64, align 8, !dbg !17
  store i64 %call16, ptr %buf, align 8, !dbg !17
    #dbg_declare(ptr %buf, !9, !DIExpression(), !18)
  %eq = icmp eq i64 %call16, 0, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond17, label %then18, label %else19, !dbg !17

then18:                                           ; preds = %merge12
  %a.i3221 = trunc i64 %p.nat to i32, !dbg !17
  %call22 = call i32 @__libc_close(i32 %a.i3221), !dbg !17
  %p.nat23 = sext i32 %call22 to i64, !dbg !17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !19

else19:                                           ; preds = %merge12
  br label %merge20, !dbg !19

merge20:                                          ; preds = %else19
  %a.i3224 = trunc i64 %p.nat to i32, !dbg !20
  %call25 = call i64 @__libc_read(i32 %a.i3224, i64 %call16, i64 %call6), !dbg !20
  %n = alloca i64, align 8, !dbg !20
  store i64 %call25, ptr %n, align 8, !dbg !20
    #dbg_declare(ptr %n, !10, !DIExpression(), !21)
  %a.i3226 = trunc i64 %p.nat to i32, !dbg !20
  %call27 = call i32 @__libc_close(i32 %a.i3226), !dbg !20
  %p.nat28 = sext i32 %call27 to i64, !dbg !20
  %lt29 = icmp slt i64 %call25, 0, !dbg !22
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !22
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !22
  br i1 %cond31, label %then32, label %else33, !dbg !22

then32:                                           ; preds = %merge20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !23

else33:                                           ; preds = %merge20
  br label %merge34, !dbg !23

merge34:                                          ; preds = %else33
  %add35 = add i64 %call16, %call25, !dbg !23
  %mul = mul i64 0, %add35, !dbg !23
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call16, i64 %call25), !dbg !24
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24
}

declare ptr @__vela_string_from_ptr_len(ptr, i64)

define ptr @read_struct_types_file(i64 %0, ptr %1) !dbg !25 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %path_cstr, align 8, !dbg !24
  %path = alloca ptr, align 8, !dbg !24
  store ptr %1, ptr %path, align 8, !dbg !24
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !26
  %path2 = load ptr, ptr %path, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %path2 to i64, !dbg !26
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %call = call ptr @slurp_manifest(i64 %path_cstr1, ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !26
  %r.nat = ptrtoint ptr %call to i64, !dbg !26
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26
}

define ptr @read_func_types_file(i64 %0, ptr %1) !dbg !27 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %path_cstr, align 8, !dbg !26
  %path = alloca ptr, align 8, !dbg !26
  store ptr %1, ptr %path, align 8, !dbg !26
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !28
  %path2 = load ptr, ptr %path, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %path2 to i64, !dbg !28
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !28
  %call = call ptr @slurp_manifest(i64 %path_cstr1, ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !28
  %r.nat = ptrtoint ptr %call to i64, !dbg !28
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28
}

define ptr @read_enum_types_file(i64 %0, ptr %1) !dbg !29 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %path_cstr, align 8, !dbg !28
  %path = alloca ptr, align 8, !dbg !28
  store ptr %1, ptr %path, align 8, !dbg !28
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !30
  %path2 = load ptr, ptr %path, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %path2 to i64, !dbg !30
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !30
  %call = call ptr @slurp_manifest(i64 %path_cstr1, ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !30
  %r.nat = ptrtoint ptr %call to i64, !dbg !30
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

define void @load_struct_types_manifest(ptr %0, ptr %1) !dbg !31 {
entry:
  %ctx = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %ctx, align 8, !dbg !30
  %content = alloca ptr, align 8, !dbg !30
  store ptr %1, ptr %content, align 8, !dbg !30
  %content1 = load ptr, ptr %content, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !43
  %call = call i64 @len(i64 %v.i64), !dbg !43
  %clen = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %clen, align 8, !dbg !43
    #dbg_declare(ptr %clen, !33, !DIExpression(), !44)
  %eq = icmp eq i64 %call, 0, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret void, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %max_index_types = alloca i64, align 8, !dbg !46
  %call2 = call i64 @List.new(), !dbg !46
  store i64 %call2, ptr %max_index_types, align 8, !dbg !46
    #dbg_declare(ptr %max_index_types, !34, !DIExpression(), !47)
  %max_index_values = alloca i64, align 8, !dbg !48
  %call3 = call i64 @List.new(), !dbg !48
  store i64 %call3, ptr %max_index_values, align 8, !dbg !48
    #dbg_declare(ptr %max_index_values, !35, !DIExpression(), !49)
  %line_start = alloca i64, align 8, !dbg !50
  store i64 0, ptr %line_start, align 8, !dbg !50
    #dbg_declare(ptr %line_start, !36, !DIExpression(), !51)
  %pos = alloca i64, align 8, !dbg !52
  store i64 0, ptr %pos, align 8, !dbg !52
    #dbg_declare(ptr %pos, !37, !DIExpression(), !53)
  %loaded = alloca i64, align 8, !dbg !54
  store i64 0, ptr %loaded, align 8, !dbg !54
    #dbg_declare(ptr %loaded, !38, !DIExpression(), !55)
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %merge29, %merge
  %pos4 = load i64, ptr %pos, align 8, !dbg !56
  %le = icmp sle i64 %pos4, %call, !dbg !56
  %le.i64 = zext i1 %le to i64, !dbg !56
  %cond5 = trunc i64 %le.i64 to i1, !dbg !56
  br i1 %cond5, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !57
  store i64 0, ptr %is_nl, align 8, !dbg !57
    #dbg_declare(ptr %is_nl, !39, !DIExpression(), !58)
  %pos6 = load i64, ptr %pos, align 8, !dbg !57
  %lt = icmp slt i64 %pos6, %call, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond7, label %then8, label %else9, !dbg !57

while.end:                                        ; preds = %while.cond
  %ti = alloca i64, align 8, !dbg !59
  store i64 0, ptr %ti, align 8, !dbg !59
    #dbg_declare(ptr %ti, !42, !DIExpression(), !60)
  br label %while.cond60, !dbg !61

then8:                                            ; preds = %while.body
  %content11 = load ptr, ptr %content, align 8, !dbg !57
  %v.i6412 = ptrtoint ptr %content11 to i64, !dbg !57
  %pos13 = load i64, ptr %pos, align 8, !dbg !57
  %call14 = call i64 @byte_at(i64 %v.i6412, i64 %pos13), !dbg !57
  %eq15 = icmp eq i64 %call14, 10, !dbg !57
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !57
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !57
  br i1 %cond17, label %then18, label %else19, !dbg !57

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !62

merge10:                                          ; preds = %else9, %merge20
  %ifval21 = phi i64 [ %ifval, %merge20 ], [ 0, %else9 ], !dbg !62
  %pos22 = load i64, ptr %pos, align 8, !dbg !63
  %eq23 = icmp eq i64 %pos22, %call, !dbg !63
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !63
  %at_end = alloca i64, align 8, !dbg !63
  store i64 %eq.i6424, ptr %at_end, align 8, !dbg !63
    #dbg_declare(ptr %at_end, !40, !DIExpression(), !64)
  %is_nl25 = load i64, ptr %is_nl, align 8, !dbg !63
  %or.l = trunc i64 %is_nl25 to i1, !dbg !63
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !63

then18:                                           ; preds = %then8
  store i64 1, ptr %is_nl, align 8, !dbg !62
  br label %merge20, !dbg !62

else19:                                           ; preds = %then8
  br label %merge20, !dbg !62

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ 1, %then18 ], [ 0, %else19 ], !dbg !62
  br label %merge10, !dbg !62

or.rhs:                                           ; preds = %merge10
  br label %or.merge, !dbg !63

or.merge:                                         ; preds = %or.rhs, %merge10
  %or = phi i64 [ 1, %merge10 ], [ %eq.i6424, %or.rhs ], !dbg !63
  %cond26 = trunc i64 %or to i1, !dbg !63
  br i1 %cond26, label %then27, label %else28, !dbg !63

then27:                                           ; preds = %or.merge
  %pos30 = load i64, ptr %pos, align 8, !dbg !63
  %line_start31 = load i64, ptr %line_start, align 8, !dbg !63
  %gt = icmp sgt i64 %pos30, %line_start31, !dbg !63
  %gt.i64 = zext i1 %gt to i64, !dbg !63
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !63
  br i1 %cond32, label %then33, label %else34, !dbg !63

else28:                                           ; preds = %or.merge
  br label %merge29, !dbg !65

merge29:                                          ; preds = %else28, %merge35
  %ifval57 = phi i64 [ %add56, %merge35 ], [ 0, %else28 ], !dbg !65
  %pos58 = load i64, ptr %pos, align 8, !dbg !66
  %add59 = add i64 %pos58, 1, !dbg !66
  store i64 %add59, ptr %pos, align 8, !dbg !66
  br label %while.cond, !dbg !66

then33:                                           ; preds = %then27
  %content36 = load ptr, ptr %content, align 8, !dbg !67
  %v.i6437 = ptrtoint ptr %content36 to i64, !dbg !67
  %line_start38 = load i64, ptr %line_start, align 8, !dbg !67
  %pos39 = load i64, ptr %pos, align 8, !dbg !67
  %call40 = call ptr @slice(i64 %v.i6437, i64 %line_start38, i64 %pos39), !dbg !67
  %r.nat = ptrtoint ptr %call40 to i64, !dbg !67
  %line = alloca i64, align 8, !dbg !67
  store i64 %r.nat, ptr %line, align 8, !dbg !67
    #dbg_declare(ptr %line, !41, !DIExpression(), !68)
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !67
  %max_index_types42 = load i64, ptr %max_index_types, align 8, !dbg !67
  %max_index_values43 = load i64, ptr %max_index_values, align 8, !dbg !67
  %a.ptr = inttoptr i64 %ctx41 to ptr, !dbg !67
  %a.ptr44 = inttoptr i64 %r.nat to ptr, !dbg !67
  %a.ptr45 = inttoptr i64 %max_index_types42 to ptr, !dbg !67
  %a.ptr46 = inttoptr i64 %max_index_values43 to ptr, !dbg !67
  %call47 = call i1 @parse_one_line(ptr %a.ptr, ptr %a.ptr44, ptr %a.ptr45, ptr %a.ptr46), !dbg !67
  %p.nat = zext i1 %call47 to i64, !dbg !67
  %cond48 = trunc i64 %p.nat to i1, !dbg !67
  br i1 %cond48, label %then49, label %else50, !dbg !67

else34:                                           ; preds = %then27
  br label %merge35, !dbg !69

merge35:                                          ; preds = %else34, %merge51
  %ifval54 = phi i64 [ %ifval53, %merge51 ], [ 0, %else34 ], !dbg !69
  %pos55 = load i64, ptr %pos, align 8, !dbg !65
  %add56 = add i64 %pos55, 1, !dbg !65
  store i64 %add56, ptr %line_start, align 8, !dbg !65
  br label %merge29, !dbg !65

then49:                                           ; preds = %then33
  %loaded52 = load i64, ptr %loaded, align 8, !dbg !69
  %add = add i64 %loaded52, 1, !dbg !69
  store i64 %add, ptr %loaded, align 8, !dbg !69
  br label %merge51, !dbg !69

else50:                                           ; preds = %then33
  br label %merge51, !dbg !69

merge51:                                          ; preds = %else50, %then49
  %ifval53 = phi i64 [ %add, %then49 ], [ 0, %else50 ], !dbg !69
  br label %merge35, !dbg !69

while.cond60:                                     ; preds = %while.body61, %while.end
  %ti63 = load i64, ptr %ti, align 8, !dbg !61
  %max_index_types64 = load i64, ptr %max_index_types, align 8, !dbg !61
  %call65 = call i64 @List.len(i64 %max_index_types64), !dbg !61
  %lt66 = icmp slt i64 %ti63, %call65, !dbg !61
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !61
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !61
  br i1 %cond68, label %while.body61, label %while.end62, !dbg !61

while.body61:                                     ; preds = %while.cond60
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !61
  %max_index_types70 = load i64, ptr %max_index_types, align 8, !dbg !61
  %ti71 = load i64, ptr %ti, align 8, !dbg !61
  %idx = call i64 @List.__index(i64 %max_index_types70, i64 %ti71), !dbg !61
  %max_index_values72 = load i64, ptr %max_index_values, align 8, !dbg !61
  %ti73 = load i64, ptr %ti, align 8, !dbg !61
  %idx74 = call i64 @List.__index(i64 %max_index_values72, i64 %ti73), !dbg !61
  %add75 = add i64 %idx74, 1, !dbg !61
  %call76 = call i64 @CodegenCtx.register_struct_count(i64 %ctx69, i64 %idx, i64 %add75), !dbg !61
  %ti77 = load i64, ptr %ti, align 8, !dbg !70
  %add78 = add i64 %ti77, 1, !dbg !70
  store i64 %add78, ptr %ti, align 8, !dbg !70
  br label %while.cond60, !dbg !70

while.end62:                                      ; preds = %while.cond60
  %loaded79 = load i64, ptr %loaded, align 8, !dbg !70
  %gt80 = icmp sgt i64 %loaded79, 0, !dbg !70
  %gt.i6481 = zext i1 %gt80 to i64, !dbg !70
  %cond82 = trunc i64 %gt.i6481 to i1, !dbg !70
  br i1 %cond82, label %then83, label %else84, !dbg !70

then83:                                           ; preds = %while.end62
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !70
  %loaded86 = load i64, ptr %loaded, align 8, !dbg !70
  %call87 = call ptr @__vela_i64_to_string(i64 %loaded86), !dbg !70
  %r.nat88 = ptrtoint ptr %call87 to i64, !dbg !70
  %a.ptr89 = inttoptr i64 %r.nat88 to ptr, !dbg !70
  call void @eprint(ptr %a.ptr89), !dbg !70
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !70
  %max_index_types90 = load i64, ptr %max_index_types, align 8, !dbg !70
  %call91 = call i64 @List.len(i64 %max_index_types90), !dbg !70
  %call92 = call ptr @__vela_i64_to_string(i64 %call91), !dbg !70
  %r.nat93 = ptrtoint ptr %call92 to i64, !dbg !70
  %a.ptr94 = inttoptr i64 %r.nat93 to ptr, !dbg !70
  call void @eprint(ptr %a.ptr94), !dbg !70
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !70
  br label %merge85, !dbg !70

else84:                                           ; preds = %while.end62
  br label %merge85, !dbg !70

merge85:                                          ; preds = %else84, %then83
  %ifval95 = phi i64 [ 0, %then83 ], [ 0, %else84 ], !dbg !70
  ret void, !dbg !70
}

declare i64 @len(ptr)

declare i64 @List.new()

declare i64 @byte_at(ptr, i64)

declare ptr @slice(ptr, i64, i64)

define internal i1 @parse_one_line(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !71 {
entry:
  %ctx = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %ctx, align 8, !dbg !70
  %line = alloca ptr, align 8, !dbg !70
  store ptr %1, ptr %line, align 8, !dbg !70
  %types = alloca ptr, align 8, !dbg !70
  store ptr %2, ptr %types, align 8, !dbg !70
  %counts = alloca ptr, align 8, !dbg !70
  store ptr %3, ptr %counts, align 8, !dbg !70
  %line1 = load ptr, ptr %line, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !86
  %call = call i64 @len(i64 %v.i64), !dbg !86
  %llen = alloca i64, align 8, !dbg !86
  store i64 %call, ptr %llen, align 8, !dbg !86
    #dbg_declare(ptr %llen, !73, !DIExpression(), !87)
  %eq = icmp eq i64 %call, 0, !dbg !86
  %eq.i64 = zext i1 %eq to i64, !dbg !86
  %cond = trunc i64 %eq.i64 to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  ret i1 false, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !88
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !88
  %call4 = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !88
  %eq5 = icmp eq i64 %call4, 35, !dbg !88
  %eq.i646 = zext i1 %eq5 to i64, !dbg !88
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !88
  br i1 %cond7, label %then8, label %else9, !dbg !88

then8:                                            ; preds = %merge
  ret i1 false, !dbg !89

else9:                                            ; preds = %merge
  br label %merge10, !dbg !89

merge10:                                          ; preds = %else9
  %fields = alloca i64, align 8, !dbg !90
  %call11 = call i64 @List.new(), !dbg !90
  store i64 %call11, ptr %fields, align 8, !dbg !90
    #dbg_declare(ptr %fields, !74, !DIExpression(), !91)
  %fstart = alloca i64, align 8, !dbg !92
  store i64 0, ptr %fstart, align 8, !dbg !92
    #dbg_declare(ptr %fstart, !75, !DIExpression(), !93)
  %i = alloca i64, align 8, !dbg !94
  store i64 0, ptr %i, align 8, !dbg !94
    #dbg_declare(ptr %i, !76, !DIExpression(), !95)
  br label %while.cond, !dbg !96

while.cond:                                       ; preds = %merge36, %merge10
  %i12 = load i64, ptr %i, align 8, !dbg !96
  %le = icmp sle i64 %i12, %call, !dbg !96
  %le.i64 = zext i1 %le to i64, !dbg !96
  %cond13 = trunc i64 %le.i64 to i1, !dbg !96
  br i1 %cond13, label %while.body, label %while.end, !dbg !96

while.body:                                       ; preds = %while.cond
  %i14 = load i64, ptr %i, align 8, !dbg !97
  %eq15 = icmp eq i64 %i14, %call, !dbg !97
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !97
  %at_end = alloca i64, align 8, !dbg !97
  store i64 %eq.i6416, ptr %at_end, align 8, !dbg !97
    #dbg_declare(ptr %at_end, !77, !DIExpression(), !98)
  %is_tab = alloca i64, align 8, !dbg !99
  store i64 0, ptr %is_tab, align 8, !dbg !99
    #dbg_declare(ptr %is_tab, !78, !DIExpression(), !100)
  %not.cmp = icmp eq i64 %eq.i6416, 0, !dbg !99
  %not = zext i1 %not.cmp to i64, !dbg !99
  %cond17 = trunc i64 %not to i1, !dbg !99
  br i1 %cond17, label %then18, label %else19, !dbg !99

while.end:                                        ; preds = %while.cond
  %fields57 = load i64, ptr %fields, align 8, !dbg !101
  %call58 = call i64 @List.len(i64 %fields57), !dbg !101
  %lt = icmp slt i64 %call58, 4, !dbg !101
  %lt.i64 = zext i1 %lt to i64, !dbg !101
  %cond59 = trunc i64 %lt.i64 to i1, !dbg !101
  br i1 %cond59, label %then60, label %else61, !dbg !101

then18:                                           ; preds = %while.body
  %line21 = load ptr, ptr %line, align 8, !dbg !99
  %v.i6422 = ptrtoint ptr %line21 to i64, !dbg !99
  %i23 = load i64, ptr %i, align 8, !dbg !99
  %call24 = call i64 @byte_at(i64 %v.i6422, i64 %i23), !dbg !99
  %eq25 = icmp eq i64 %call24, 9, !dbg !99
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !99
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !99
  br i1 %cond27, label %then28, label %else29, !dbg !99

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !102

merge20:                                          ; preds = %else19, %merge30
  %ifval31 = phi i64 [ %ifval, %merge30 ], [ 0, %else19 ], !dbg !102
  %is_tab32 = load i64, ptr %is_tab, align 8, !dbg !102
  %or.l = trunc i64 %is_tab32 to i1, !dbg !102
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !102

then28:                                           ; preds = %then18
  store i64 1, ptr %is_tab, align 8, !dbg !102
  br label %merge30, !dbg !102

else29:                                           ; preds = %then18
  br label %merge30, !dbg !102

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ 1, %then28 ], [ 0, %else29 ], !dbg !102
  br label %merge20, !dbg !102

or.rhs:                                           ; preds = %merge20
  br label %or.merge, !dbg !102

or.merge:                                         ; preds = %or.rhs, %merge20
  %or = phi i64 [ 1, %merge20 ], [ %eq.i6416, %or.rhs ], !dbg !102
  %cond33 = trunc i64 %or to i1, !dbg !102
  br i1 %cond33, label %then34, label %else35, !dbg !102

then34:                                           ; preds = %or.merge
  %i37 = load i64, ptr %i, align 8, !dbg !102
  %fstart38 = load i64, ptr %fstart, align 8, !dbg !102
  %gt = icmp sgt i64 %i37, %fstart38, !dbg !102
  %gt.i64 = zext i1 %gt to i64, !dbg !102
  %cond39 = trunc i64 %gt.i64 to i1, !dbg !102
  br i1 %cond39, label %then40, label %else41, !dbg !102

else35:                                           ; preds = %or.merge
  br label %merge36, !dbg !103

merge36:                                          ; preds = %else35, %merge42
  %ifval54 = phi i64 [ %add, %merge42 ], [ 0, %else35 ], !dbg !103
  %i55 = load i64, ptr %i, align 8, !dbg !101
  %add56 = add i64 %i55, 1, !dbg !101
  store i64 %add56, ptr %i, align 8, !dbg !101
  br label %while.cond, !dbg !101

then40:                                           ; preds = %then34
  %fields43 = load i64, ptr %fields, align 8, !dbg !102
  %line44 = load ptr, ptr %line, align 8, !dbg !102
  %v.i6445 = ptrtoint ptr %line44 to i64, !dbg !102
  %fstart46 = load i64, ptr %fstart, align 8, !dbg !102
  %i47 = load i64, ptr %i, align 8, !dbg !102
  %call48 = call ptr @slice(i64 %v.i6445, i64 %fstart46, i64 %i47), !dbg !102
  %r.nat = ptrtoint ptr %call48 to i64, !dbg !102
  %call49 = call i64 @List.push(i64 %fields43, i64 %r.nat), !dbg !102
  br label %merge42, !dbg !102

else41:                                           ; preds = %then34
  %fields50 = load i64, ptr %fields, align 8, !dbg !102
  %call51 = call i64 @List.push(i64 %fields50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !102
  br label %merge42, !dbg !102

merge42:                                          ; preds = %else41, %then40
  %ifval52 = phi i64 [ %call49, %then40 ], [ %call51, %else41 ], !dbg !102
  %i53 = load i64, ptr %i, align 8, !dbg !103
  %add = add i64 %i53, 1, !dbg !103
  store i64 %add, ptr %fstart, align 8, !dbg !103
  br label %merge36, !dbg !103

then60:                                           ; preds = %while.end
  ret i1 false, !dbg !104

else61:                                           ; preds = %while.end
  br label %merge62, !dbg !104

merge62:                                          ; preds = %else61
  %fields63 = load i64, ptr %fields, align 8, !dbg !105
  %idx = call i64 @List.__index(i64 %fields63, i64 0), !dbg !105
  %ty = alloca i64, align 8, !dbg !105
  store i64 %idx, ptr %ty, align 8, !dbg !105
    #dbg_declare(ptr %ty, !79, !DIExpression(), !106)
  %fields64 = load i64, ptr %fields, align 8, !dbg !107
  %idx65 = call i64 @List.__index(i64 %fields64, i64 1), !dbg !107
  %fld = alloca i64, align 8, !dbg !107
  store i64 %idx65, ptr %fld, align 8, !dbg !107
    #dbg_declare(ptr %fld, !80, !DIExpression(), !108)
  %fields66 = load i64, ptr %fields, align 8, !dbg !109
  %idx67 = call i64 @List.__index(i64 %fields66, i64 2), !dbg !109
  %ftype = alloca i64, align 8, !dbg !109
  store i64 %idx67, ptr %ftype, align 8, !dbg !109
    #dbg_declare(ptr %ftype, !81, !DIExpression(), !110)
  %fields68 = load i64, ptr %fields, align 8, !dbg !111
  %idx69 = call i64 @List.__index(i64 %fields68, i64 3), !dbg !111
  %idx_str = alloca i64, align 8, !dbg !111
  store i64 %idx69, ptr %idx_str, align 8, !dbg !111
    #dbg_declare(ptr %idx_str, !82, !DIExpression(), !112)
  %call70 = call i64 @List.len(i64 %idx), !dbg !111
  %eq71 = icmp eq i64 %call70, 0, !dbg !111
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !111
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !111
  br i1 %cond73, label %then74, label %else75, !dbg !111

then74:                                           ; preds = %merge62
  ret i1 false, !dbg !113

else75:                                           ; preds = %merge62
  br label %merge76, !dbg !113

merge76:                                          ; preds = %else75
  %call77 = call i64 @List.len(i64 %idx65), !dbg !113
  %eq78 = icmp eq i64 %call77, 0, !dbg !113
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !113
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !113
  br i1 %cond80, label %then81, label %else82, !dbg !113

then81:                                           ; preds = %merge76
  ret i1 false, !dbg !114

else82:                                           ; preds = %merge76
  br label %merge83, !dbg !114

merge83:                                          ; preds = %else82
  %a.ptr = inttoptr i64 %idx69 to ptr, !dbg !115
  %call84 = call i64 @parse_u64_str(ptr %a.ptr), !dbg !115
  %idx85 = alloca i64, align 8, !dbg !115
  store i64 %call84, ptr %idx85, align 8, !dbg !115
    #dbg_declare(ptr %idx85, !83, !DIExpression(), !116)
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !115
  %call87 = call i64 @CodegenCtx.register_struct_field(i64 %ctx86, i64 %idx, i64 %idx65, i64 %call84, i64 %idx67), !dbg !115
  %ti = alloca i64, align 8, !dbg !117
  store i64 0, ptr %ti, align 8, !dbg !117
    #dbg_declare(ptr %ti, !84, !DIExpression(), !118)
  %found = alloca i64, align 8, !dbg !119
  store i64 0, ptr %found, align 8, !dbg !119
    #dbg_declare(ptr %found, !85, !DIExpression(), !120)
  br label %while.cond88, !dbg !121

while.cond88:                                     ; preds = %merge105, %merge83
  %ti91 = load i64, ptr %ti, align 8, !dbg !121
  %types92 = load i64, ptr %types, align 8, !dbg !121
  %call93 = call i64 @List.len(i64 %types92), !dbg !121
  %lt94 = icmp slt i64 %ti91, %call93, !dbg !121
  %lt.i6495 = zext i1 %lt94 to i64, !dbg !121
  %cond96 = trunc i64 %lt.i6495 to i1, !dbg !121
  br i1 %cond96, label %while.body89, label %while.end90, !dbg !121

while.body89:                                     ; preds = %while.cond88
  %types97 = load i64, ptr %types, align 8, !dbg !121
  %ti98 = load i64, ptr %ti, align 8, !dbg !121
  %idx99 = call i64 @List.__index(i64 %types97, i64 %ti98), !dbg !121
  %eq100 = icmp eq i64 %idx99, %idx, !dbg !121
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !121
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !121
  br i1 %cond102, label %then103, label %else104, !dbg !121

while.end90:                                      ; preds = %while.cond88
  %found124 = load i64, ptr %found, align 8, !dbg !122
  %not.cmp125 = icmp eq i64 %found124, 0, !dbg !122
  %not126 = zext i1 %not.cmp125 to i64, !dbg !122
  %cond127 = trunc i64 %not126 to i1, !dbg !122
  br i1 %cond127, label %then128, label %else129, !dbg !122

then103:                                          ; preds = %while.body89
  %counts106 = load i64, ptr %counts, align 8, !dbg !121
  %ti107 = load i64, ptr %ti, align 8, !dbg !121
  %idx108 = call i64 @List.__index(i64 %counts106, i64 %ti107), !dbg !121
  %lt109 = icmp slt i64 %idx108, %call84, !dbg !121
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !121
  %cond111 = trunc i64 %lt.i64110 to i1, !dbg !121
  br i1 %cond111, label %then112, label %else113, !dbg !121

else104:                                          ; preds = %while.body89
  %ti121 = load i64, ptr %ti, align 8, !dbg !122
  %add122 = add i64 %ti121, 1, !dbg !122
  store i64 %add122, ptr %ti, align 8, !dbg !122
  br label %merge105, !dbg !122

merge105:                                         ; preds = %else104, %merge114
  %ifval123 = phi i64 [ %call120, %merge114 ], [ %add122, %else104 ], !dbg !122
  br label %while.cond88, !dbg !122

then112:                                          ; preds = %then103
  %counts115 = load i64, ptr %counts, align 8, !dbg !123
  %ti116 = load i64, ptr %ti, align 8, !dbg !123
  %idx117 = call i64 @List.__index(i64 %counts115, i64 %ti116), !dbg !123
  br label %merge114, !dbg !123

else113:                                          ; preds = %then103
  br label %merge114, !dbg !123

merge114:                                         ; preds = %else113, %then112
  %ifval118 = phi i64 [ %call84, %then112 ], [ 0, %else113 ], !dbg !123
  store i64 1, ptr %found, align 8, !dbg !124
  %types119 = load i64, ptr %types, align 8, !dbg !125
  %call120 = call i64 @List.len(i64 %types119), !dbg !125
  store i64 %call120, ptr %ti, align 8, !dbg !125
  br label %merge105, !dbg !125

then128:                                          ; preds = %while.end90
  %types131 = load i64, ptr %types, align 8, !dbg !122
  %call132 = call i64 @List.push(i64 %types131, i64 %idx), !dbg !122
  %counts133 = load i64, ptr %counts, align 8, !dbg !122
  %call134 = call i64 @List.push(i64 %counts133, i64 %call84), !dbg !122
  br label %merge130, !dbg !122

else129:                                          ; preds = %while.end90
  br label %merge130, !dbg !122

merge130:                                         ; preds = %else129, %then128
  %ifval135 = phi i64 [ %call134, %then128 ], [ 0, %else129 ], !dbg !122
  ret i1 true, !dbg !126
}

declare i64 @List.len(i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define internal i64 @parse_u64_str(ptr %0) !dbg !127 {
entry:
  %s = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %s, align 8, !dbg !133
  %n = alloca i64, align 8, !dbg !147
  store i64 0, ptr %n, align 8, !dbg !147
    #dbg_declare(ptr %n, !129, !DIExpression(), !148)
  %i = alloca i64, align 8, !dbg !149
  store i64 0, ptr %i, align 8, !dbg !149
    #dbg_declare(ptr %i, !130, !DIExpression(), !150)
  %s1 = load ptr, ptr %s, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !151
  %call = call i64 @len(i64 %v.i64), !dbg !151
  %slen = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %slen, align 8, !dbg !151
    #dbg_declare(ptr %slen, !131, !DIExpression(), !152)
  br label %while.cond, !dbg !153

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !153
  %lt = icmp slt i64 %i2, %call, !dbg !153
  %lt.i64 = zext i1 %lt to i64, !dbg !153
  %cond = trunc i64 %lt.i64 to i1, !dbg !153
  br i1 %cond, label %while.body, label %while.end, !dbg !153

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !154
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !154
  %i5 = load i64, ptr %i, align 8, !dbg !154
  %call6 = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !154
  %b = alloca i64, align 8, !dbg !154
  store i64 %call6, ptr %b, align 8, !dbg !154
    #dbg_declare(ptr %b, !132, !DIExpression(), !155)
  %lt7 = icmp slt i64 %call6, 48, !dbg !154
  %lt.i648 = zext i1 %lt7 to i64, !dbg !154
  %or.l = trunc i64 %lt.i648 to i1, !dbg !154
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !154

while.end:                                        ; preds = %while.cond
  %n14 = load i64, ptr %n, align 8, !dbg !156
  ret i64 %n14, !dbg !156

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call6, 57, !dbg !154
  %gt.i64 = zext i1 %gt to i64, !dbg !154
  br label %or.merge, !dbg !154

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !154
  %cond9 = trunc i64 %or to i1, !dbg !154
  br i1 %cond9, label %then, label %else, !dbg !154

then:                                             ; preds = %or.merge
  %n10 = load i64, ptr %n, align 8, !dbg !157
  ret i64 %n10, !dbg !157

else:                                             ; preds = %or.merge
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %n11 = load i64, ptr %n, align 8, !dbg !158
  %mul = mul i64 %n11, 10, !dbg !158
  %sub = sub i64 %call6, 48, !dbg !158
  %add = add i64 %mul, %sub, !dbg !158
  store i64 %add, ptr %n, align 8, !dbg !158
  %i12 = load i64, ptr %i, align 8, !dbg !159
  %add13 = add i64 %i12, 1, !dbg !159
  store i64 %add13, ptr %i, align 8, !dbg !159
  br label %while.cond, !dbg !159
}

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64, i64)

define void @load_func_types_manifest(ptr %0, ptr %1) !dbg !160 {
entry:
  %ctx = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %ctx, align 8, !dbg !126
  %content = alloca ptr, align 8, !dbg !126
  store ptr %1, ptr %content, align 8, !dbg !126
  %content1 = load ptr, ptr %content, align 8, !dbg !171
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !171
  %call = call i64 @len(i64 %v.i64), !dbg !171
  %clen = alloca i64, align 8, !dbg !171
  store i64 %call, ptr %clen, align 8, !dbg !171
    #dbg_declare(ptr %clen, !162, !DIExpression(), !172)
  %eq = icmp eq i64 %call, 0, !dbg !171
  %eq.i64 = zext i1 %eq to i64, !dbg !171
  %cond = trunc i64 %eq.i64 to i1, !dbg !171
  br i1 %cond, label %then, label %else, !dbg !171

then:                                             ; preds = %entry
  ret void, !dbg !173

else:                                             ; preds = %entry
  br label %merge, !dbg !173

merge:                                            ; preds = %else
  %line_start = alloca i64, align 8, !dbg !174
  store i64 0, ptr %line_start, align 8, !dbg !174
    #dbg_declare(ptr %line_start, !163, !DIExpression(), !175)
  %pos = alloca i64, align 8, !dbg !176
  store i64 0, ptr %pos, align 8, !dbg !176
    #dbg_declare(ptr %pos, !164, !DIExpression(), !177)
  %loaded = alloca i64, align 8, !dbg !178
  store i64 0, ptr %loaded, align 8, !dbg !178
    #dbg_declare(ptr %loaded, !165, !DIExpression(), !179)
  %skipped_scalar = alloca i64, align 8, !dbg !180
  store i64 0, ptr %skipped_scalar, align 8, !dbg !180
    #dbg_declare(ptr %skipped_scalar, !166, !DIExpression(), !181)
  br label %while.cond, !dbg !182

while.cond:                                       ; preds = %merge27, %merge
  %pos2 = load i64, ptr %pos, align 8, !dbg !182
  %le = icmp sle i64 %pos2, %call, !dbg !182
  %le.i64 = zext i1 %le to i64, !dbg !182
  %cond3 = trunc i64 %le.i64 to i1, !dbg !182
  br i1 %cond3, label %while.body, label %while.end, !dbg !182

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !183
  store i64 0, ptr %is_nl, align 8, !dbg !183
    #dbg_declare(ptr %is_nl, !167, !DIExpression(), !184)
  %pos4 = load i64, ptr %pos, align 8, !dbg !183
  %lt = icmp slt i64 %pos4, %call, !dbg !183
  %lt.i64 = zext i1 %lt to i64, !dbg !183
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !183
  br i1 %cond5, label %then6, label %else7, !dbg !183

while.end:                                        ; preds = %while.cond
  %loaded65 = load i64, ptr %loaded, align 8, !dbg !185
  %gt66 = icmp sgt i64 %loaded65, 0, !dbg !185
  %gt.i6467 = zext i1 %gt66 to i64, !dbg !185
  %or.l68 = trunc i64 %gt.i6467 to i1, !dbg !185
  br i1 %or.l68, label %or.merge70, label %or.rhs69, !dbg !185

then6:                                            ; preds = %while.body
  %content9 = load ptr, ptr %content, align 8, !dbg !183
  %v.i6410 = ptrtoint ptr %content9 to i64, !dbg !183
  %pos11 = load i64, ptr %pos, align 8, !dbg !183
  %call12 = call i64 @byte_at(i64 %v.i6410, i64 %pos11), !dbg !183
  %eq13 = icmp eq i64 %call12, 10, !dbg !183
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !183
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !183
  br i1 %cond15, label %then16, label %else17, !dbg !183

else7:                                            ; preds = %while.body
  br label %merge8, !dbg !186

merge8:                                           ; preds = %else7, %merge18
  %ifval19 = phi i64 [ %ifval, %merge18 ], [ 0, %else7 ], !dbg !186
  %pos20 = load i64, ptr %pos, align 8, !dbg !187
  %eq21 = icmp eq i64 %pos20, %call, !dbg !187
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !187
  %at_end = alloca i64, align 8, !dbg !187
  store i64 %eq.i6422, ptr %at_end, align 8, !dbg !187
    #dbg_declare(ptr %at_end, !168, !DIExpression(), !188)
  %is_nl23 = load i64, ptr %is_nl, align 8, !dbg !187
  %or.l = trunc i64 %is_nl23 to i1, !dbg !187
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !187

then16:                                           ; preds = %then6
  store i64 1, ptr %is_nl, align 8, !dbg !186
  br label %merge18, !dbg !186

else17:                                           ; preds = %then6
  br label %merge18, !dbg !186

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !186
  br label %merge8, !dbg !186

or.rhs:                                           ; preds = %merge8
  br label %or.merge, !dbg !187

or.merge:                                         ; preds = %or.rhs, %merge8
  %or = phi i64 [ 1, %merge8 ], [ %eq.i6422, %or.rhs ], !dbg !187
  %cond24 = trunc i64 %or to i1, !dbg !187
  br i1 %cond24, label %then25, label %else26, !dbg !187

then25:                                           ; preds = %or.merge
  %pos28 = load i64, ptr %pos, align 8, !dbg !187
  %line_start29 = load i64, ptr %line_start, align 8, !dbg !187
  %gt = icmp sgt i64 %pos28, %line_start29, !dbg !187
  %gt.i64 = zext i1 %gt to i64, !dbg !187
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !187
  br i1 %cond30, label %then31, label %else32, !dbg !187

else26:                                           ; preds = %or.merge
  br label %merge27, !dbg !189

merge27:                                          ; preds = %else26, %merge33
  %ifval62 = phi i64 [ %add61, %merge33 ], [ 0, %else26 ], !dbg !189
  %pos63 = load i64, ptr %pos, align 8, !dbg !185
  %add64 = add i64 %pos63, 1, !dbg !185
  store i64 %add64, ptr %pos, align 8, !dbg !185
  br label %while.cond, !dbg !185

then31:                                           ; preds = %then25
  %content34 = load ptr, ptr %content, align 8, !dbg !190
  %v.i6435 = ptrtoint ptr %content34 to i64, !dbg !190
  %line_start36 = load i64, ptr %line_start, align 8, !dbg !190
  %pos37 = load i64, ptr %pos, align 8, !dbg !190
  %call38 = call ptr @slice(i64 %v.i6435, i64 %line_start36, i64 %pos37), !dbg !190
  %r.nat = ptrtoint ptr %call38 to i64, !dbg !190
  %line = alloca i64, align 8, !dbg !190
  store i64 %r.nat, ptr %line, align 8, !dbg !190
    #dbg_declare(ptr %line, !169, !DIExpression(), !191)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !192
  %a.ptr = inttoptr i64 %ctx39 to ptr, !dbg !192
  %a.ptr40 = inttoptr i64 %r.nat to ptr, !dbg !192
  %call41 = call i64 @parse_func_types_line(ptr %a.ptr, ptr %a.ptr40), !dbg !192
  %r = alloca i64, align 8, !dbg !192
  store i64 %call41, ptr %r, align 8, !dbg !192
    #dbg_declare(ptr %r, !170, !DIExpression(), !193)
  %eq42 = icmp eq i64 %call41, 1, !dbg !192
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !192
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !192
  br i1 %cond44, label %then45, label %else46, !dbg !192

else32:                                           ; preds = %then25
  br label %merge33, !dbg !194

merge33:                                          ; preds = %else32, %merge55
  %ifval59 = phi i64 [ %ifval58, %merge55 ], [ 0, %else32 ], !dbg !194
  %pos60 = load i64, ptr %pos, align 8, !dbg !189
  %add61 = add i64 %pos60, 1, !dbg !189
  store i64 %add61, ptr %line_start, align 8, !dbg !189
  br label %merge27, !dbg !189

then45:                                           ; preds = %then31
  %loaded48 = load i64, ptr %loaded, align 8, !dbg !195
  %add = add i64 %loaded48, 1, !dbg !195
  store i64 %add, ptr %loaded, align 8, !dbg !195
  br label %merge47, !dbg !195

else46:                                           ; preds = %then31
  br label %merge47, !dbg !195

merge47:                                          ; preds = %else46, %then45
  %ifval49 = phi i64 [ %add, %then45 ], [ 0, %else46 ], !dbg !195
  %eq50 = icmp eq i64 %call41, 2, !dbg !195
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !195
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !195
  br i1 %cond52, label %then53, label %else54, !dbg !195

then53:                                           ; preds = %merge47
  %skipped_scalar56 = load i64, ptr %skipped_scalar, align 8, !dbg !194
  %add57 = add i64 %skipped_scalar56, 1, !dbg !194
  store i64 %add57, ptr %skipped_scalar, align 8, !dbg !194
  br label %merge55, !dbg !194

else54:                                           ; preds = %merge47
  br label %merge55, !dbg !194

merge55:                                          ; preds = %else54, %then53
  %ifval58 = phi i64 [ %add57, %then53 ], [ 0, %else54 ], !dbg !194
  br label %merge33, !dbg !194

or.rhs69:                                         ; preds = %while.end
  %skipped_scalar71 = load i64, ptr %skipped_scalar, align 8, !dbg !185
  %gt72 = icmp sgt i64 %skipped_scalar71, 0, !dbg !185
  %gt.i6473 = zext i1 %gt72 to i64, !dbg !185
  br label %or.merge70, !dbg !185

or.merge70:                                       ; preds = %or.rhs69, %while.end
  %or74 = phi i64 [ 1, %while.end ], [ %gt.i6473, %or.rhs69 ], !dbg !185
  %cond75 = trunc i64 %or74 to i1, !dbg !185
  br i1 %cond75, label %then76, label %else77, !dbg !185

then76:                                           ; preds = %or.merge70
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !185
  %loaded79 = load i64, ptr %loaded, align 8, !dbg !185
  %call80 = call ptr @__vela_i64_to_string(i64 %loaded79), !dbg !185
  %r.nat81 = ptrtoint ptr %call80 to i64, !dbg !185
  %a.ptr82 = inttoptr i64 %r.nat81 to ptr, !dbg !185
  call void @eprint(ptr %a.ptr82), !dbg !185
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !185
  %skipped_scalar83 = load i64, ptr %skipped_scalar, align 8, !dbg !185
  %call84 = call ptr @__vela_i64_to_string(i64 %skipped_scalar83), !dbg !185
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !185
  %a.ptr86 = inttoptr i64 %r.nat85 to ptr, !dbg !185
  call void @eprint(ptr %a.ptr86), !dbg !185
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !185
  br label %merge78, !dbg !185

else77:                                           ; preds = %or.merge70
  br label %merge78, !dbg !185

merge78:                                          ; preds = %else77, %then76
  %ifval87 = phi i64 [ 0, %then76 ], [ 0, %else77 ], !dbg !185
  ret void, !dbg !185
}

define internal i64 @parse_func_types_line(ptr %0, ptr %1) !dbg !196 {
entry:
  %ctx = alloca ptr, align 8, !dbg !185
  store ptr %0, ptr %ctx, align 8, !dbg !185
  %line_in = alloca ptr, align 8, !dbg !185
  store ptr %1, ptr %line_in, align 8, !dbg !185
  %llen = alloca i64, align 8, !dbg !208
  %line_in1 = load ptr, ptr %line_in, align 8, !dbg !208
  %v.i64 = ptrtoint ptr %line_in1 to i64, !dbg !208
  %call = call i64 @len(i64 %v.i64), !dbg !208
  store i64 %call, ptr %llen, align 8, !dbg !208
    #dbg_declare(ptr %llen, !198, !DIExpression(), !209)
  %llen2 = load i64, ptr %llen, align 8, !dbg !208
  %eq = icmp eq i64 %llen2, 0, !dbg !208
  %eq.i64 = zext i1 %eq to i64, !dbg !208
  %cond = trunc i64 %eq.i64 to i1, !dbg !208
  br i1 %cond, label %then, label %else, !dbg !208

then:                                             ; preds = %entry
  ret i64 0, !dbg !210

else:                                             ; preds = %entry
  br label %merge, !dbg !210

merge:                                            ; preds = %else
  %line_in3 = load ptr, ptr %line_in, align 8, !dbg !210
  %v.i644 = ptrtoint ptr %line_in3 to i64, !dbg !210
  %call5 = call i64 @byte_at(i64 %v.i644, i64 0), !dbg !210
  %eq6 = icmp eq i64 %call5, 35, !dbg !210
  %eq.i647 = zext i1 %eq6 to i64, !dbg !210
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !210
  br i1 %cond8, label %then9, label %else10, !dbg !210

then9:                                            ; preds = %merge
  ret i64 0, !dbg !211

else10:                                           ; preds = %merge
  br label %merge11, !dbg !211

merge11:                                          ; preds = %else10
  %line = alloca ptr, align 8, !dbg !212
  %line_in12 = load ptr, ptr %line_in, align 8, !dbg !212
  %v.i6413 = ptrtoint ptr %line_in12 to i64, !dbg !212
  store i64 %v.i6413, ptr %line, align 8, !dbg !212
    #dbg_declare(ptr %line, !199, !DIExpression(), !213)
  %llen14 = load i64, ptr %llen, align 8, !dbg !212
  %gt = icmp sgt i64 %llen14, 0, !dbg !212
  %gt.i64 = zext i1 %gt to i64, !dbg !212
  %cond15 = trunc i64 %gt.i64 to i1, !dbg !212
  br i1 %cond15, label %then16, label %else17, !dbg !212

then16:                                           ; preds = %merge11
  %line_in19 = load ptr, ptr %line_in, align 8, !dbg !212
  %v.i6420 = ptrtoint ptr %line_in19 to i64, !dbg !212
  %llen21 = load i64, ptr %llen, align 8, !dbg !212
  %sub = sub i64 %llen21, 1, !dbg !212
  %call22 = call i64 @byte_at(i64 %v.i6420, i64 %sub), !dbg !212
  %eq23 = icmp eq i64 %call22, 13, !dbg !212
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !212
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !212
  br i1 %cond25, label %then26, label %else27, !dbg !212

else17:                                           ; preds = %merge11
  br label %merge18, !dbg !214

merge18:                                          ; preds = %else17, %merge28
  %ifval43 = phi i64 [ %ifval, %merge28 ], [ 0, %else17 ], !dbg !214
  %fn_name = alloca ptr, align 8, !dbg !215
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !215
    #dbg_declare(ptr %fn_name, !200, !DIExpression(), !216)
  %ret_type = alloca ptr, align 8, !dbg !217
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %ret_type, align 8, !dbg !217
    #dbg_declare(ptr %ret_type, !201, !DIExpression(), !218)
  %col = alloca i64, align 8, !dbg !219
  store i64 0, ptr %col, align 8, !dbg !219
    #dbg_declare(ptr %col, !202, !DIExpression(), !220)
  %fstart = alloca i64, align 8, !dbg !221
  store i64 0, ptr %fstart, align 8, !dbg !221
    #dbg_declare(ptr %fstart, !203, !DIExpression(), !222)
  %i = alloca i64, align 8, !dbg !223
  store i64 0, ptr %i, align 8, !dbg !223
    #dbg_declare(ptr %i, !204, !DIExpression(), !224)
  br label %while.cond, !dbg !225

then26:                                           ; preds = %then16
  %line_in29 = load ptr, ptr %line_in, align 8, !dbg !226
  %v.i6430 = ptrtoint ptr %line_in29 to i64, !dbg !226
  %llen31 = load i64, ptr %llen, align 8, !dbg !226
  %sub32 = sub i64 %llen31, 1, !dbg !226
  %call33 = call ptr @slice(i64 %v.i6430, i64 0, i64 %sub32), !dbg !226
  %r.nat = ptrtoint ptr %call33 to i64, !dbg !226
  store i64 %r.nat, ptr %line, align 8, !dbg !226
  %llen34 = load i64, ptr %llen, align 8, !dbg !227
  %sub35 = sub i64 %llen34, 1, !dbg !227
  store i64 %sub35, ptr %llen, align 8, !dbg !227
  %llen36 = load i64, ptr %llen, align 8, !dbg !227
  %eq37 = icmp eq i64 %llen36, 0, !dbg !227
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !227
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !227
  br i1 %cond39, label %then40, label %else41, !dbg !227

else27:                                           ; preds = %then16
  br label %merge28, !dbg !214

merge28:                                          ; preds = %else27, %merge42
  %ifval = phi i64 [ 0, %merge42 ], [ 0, %else27 ], !dbg !214
  br label %merge18, !dbg !214

then40:                                           ; preds = %then26
  ret i64 0, !dbg !214

else41:                                           ; preds = %then26
  br label %merge42, !dbg !214

merge42:                                          ; preds = %else41
  br label %merge28, !dbg !214

while.cond:                                       ; preds = %merge71, %merge18
  %i44 = load i64, ptr %i, align 8, !dbg !225
  %llen45 = load i64, ptr %llen, align 8, !dbg !225
  %le = icmp sle i64 %i44, %llen45, !dbg !225
  %le.i64 = zext i1 %le to i64, !dbg !225
  %cond46 = trunc i64 %le.i64 to i1, !dbg !225
  br i1 %cond46, label %while.body, label %while.end, !dbg !225

while.body:                                       ; preds = %while.cond
  %i47 = load i64, ptr %i, align 8, !dbg !228
  %llen48 = load i64, ptr %llen, align 8, !dbg !228
  %eq49 = icmp eq i64 %i47, %llen48, !dbg !228
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !228
  %at_end = alloca i64, align 8, !dbg !228
  store i64 %eq.i6450, ptr %at_end, align 8, !dbg !228
    #dbg_declare(ptr %at_end, !205, !DIExpression(), !229)
  %is_tab = alloca i64, align 8, !dbg !230
  store i64 0, ptr %is_tab, align 8, !dbg !230
    #dbg_declare(ptr %is_tab, !206, !DIExpression(), !231)
  %not.cmp = icmp eq i64 %eq.i6450, 0, !dbg !230
  %not = zext i1 %not.cmp to i64, !dbg !230
  %cond51 = trunc i64 %not to i1, !dbg !230
  br i1 %cond51, label %then52, label %else53, !dbg !230

while.end:                                        ; preds = %while.cond
  %fn_name113 = load ptr, ptr %fn_name, align 8, !dbg !232
  %v.i64114 = ptrtoint ptr %fn_name113 to i64, !dbg !232
  %call115 = call i64 @len(i64 %v.i64114), !dbg !232
  %eq116 = icmp eq i64 %call115, 0, !dbg !232
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !232
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !232
  br i1 %cond118, label %then119, label %else120, !dbg !232

then52:                                           ; preds = %while.body
  %line55 = load ptr, ptr %line, align 8, !dbg !230
  %v.i6456 = ptrtoint ptr %line55 to i64, !dbg !230
  %i57 = load i64, ptr %i, align 8, !dbg !230
  %call58 = call i64 @byte_at(i64 %v.i6456, i64 %i57), !dbg !230
  %eq59 = icmp eq i64 %call58, 9, !dbg !230
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !230
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !230
  br i1 %cond61, label %then62, label %else63, !dbg !230

else53:                                           ; preds = %while.body
  br label %merge54, !dbg !233

merge54:                                          ; preds = %else53, %merge64
  %ifval66 = phi i64 [ %ifval65, %merge64 ], [ 0, %else53 ], !dbg !233
  %is_tab67 = load i64, ptr %is_tab, align 8, !dbg !233
  %or.l = trunc i64 %is_tab67 to i1, !dbg !233
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !233

then62:                                           ; preds = %then52
  store i64 1, ptr %is_tab, align 8, !dbg !233
  br label %merge64, !dbg !233

else63:                                           ; preds = %then52
  br label %merge64, !dbg !233

merge64:                                          ; preds = %else63, %then62
  %ifval65 = phi i64 [ 1, %then62 ], [ 0, %else63 ], !dbg !233
  br label %merge54, !dbg !233

or.rhs:                                           ; preds = %merge54
  br label %or.merge, !dbg !233

or.merge:                                         ; preds = %or.rhs, %merge54
  %or = phi i64 [ 1, %merge54 ], [ %eq.i6450, %or.rhs ], !dbg !233
  %cond68 = trunc i64 %or to i1, !dbg !233
  br i1 %cond68, label %then69, label %else70, !dbg !233

then69:                                           ; preds = %or.merge
  %field = alloca ptr, align 8, !dbg !234
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !234
    #dbg_declare(ptr %field, !207, !DIExpression(), !235)
  %i72 = load i64, ptr %i, align 8, !dbg !234
  %fstart73 = load i64, ptr %fstart, align 8, !dbg !234
  %gt74 = icmp sgt i64 %i72, %fstart73, !dbg !234
  %gt.i6475 = zext i1 %gt74 to i64, !dbg !234
  %cond76 = trunc i64 %gt.i6475 to i1, !dbg !234
  br i1 %cond76, label %then77, label %else78, !dbg !234

else70:                                           ; preds = %or.merge
  br label %merge71, !dbg !236

merge71:                                          ; preds = %else70, %merge103
  %ifval110 = phi i64 [ %add109, %merge103 ], [ 0, %else70 ], !dbg !236
  %i111 = load i64, ptr %i, align 8, !dbg !232
  %add112 = add i64 %i111, 1, !dbg !232
  store i64 %add112, ptr %i, align 8, !dbg !232
  br label %while.cond, !dbg !232

then77:                                           ; preds = %then69
  %line80 = load ptr, ptr %line, align 8, !dbg !237
  %v.i6481 = ptrtoint ptr %line80 to i64, !dbg !237
  %fstart82 = load i64, ptr %fstart, align 8, !dbg !237
  %i83 = load i64, ptr %i, align 8, !dbg !237
  %call84 = call ptr @slice(i64 %v.i6481, i64 %fstart82, i64 %i83), !dbg !237
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !237
  store i64 %r.nat85, ptr %field, align 8, !dbg !237
  br label %merge79, !dbg !237

else78:                                           ; preds = %then69
  br label %merge79, !dbg !237

merge79:                                          ; preds = %else78, %then77
  %ifval86 = phi i64 [ %r.nat85, %then77 ], [ 0, %else78 ], !dbg !237
  %col87 = load i64, ptr %col, align 8, !dbg !237
  %eq88 = icmp eq i64 %col87, 0, !dbg !237
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !237
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !237
  br i1 %cond90, label %then91, label %else92, !dbg !237

then91:                                           ; preds = %merge79
  %field94 = load ptr, ptr %field, align 8, !dbg !238
  %v.i6495 = ptrtoint ptr %field94 to i64, !dbg !238
  store i64 %v.i6495, ptr %fn_name, align 8, !dbg !238
  br label %merge93, !dbg !238

else92:                                           ; preds = %merge79
  br label %merge93, !dbg !238

merge93:                                          ; preds = %else92, %then91
  %ifval96 = phi i64 [ %v.i6495, %then91 ], [ 0, %else92 ], !dbg !238
  %col97 = load i64, ptr %col, align 8, !dbg !238
  %eq98 = icmp eq i64 %col97, 1, !dbg !238
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !238
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !238
  br i1 %cond100, label %then101, label %else102, !dbg !238

then101:                                          ; preds = %merge93
  %field104 = load ptr, ptr %field, align 8, !dbg !239
  %v.i64105 = ptrtoint ptr %field104 to i64, !dbg !239
  store i64 %v.i64105, ptr %ret_type, align 8, !dbg !239
  br label %merge103, !dbg !239

else102:                                          ; preds = %merge93
  br label %merge103, !dbg !239

merge103:                                         ; preds = %else102, %then101
  %ifval106 = phi i64 [ %v.i64105, %then101 ], [ 0, %else102 ], !dbg !239
  %col107 = load i64, ptr %col, align 8, !dbg !240
  %add = add i64 %col107, 1, !dbg !240
  store i64 %add, ptr %col, align 8, !dbg !240
  %i108 = load i64, ptr %i, align 8, !dbg !236
  %add109 = add i64 %i108, 1, !dbg !236
  store i64 %add109, ptr %fstart, align 8, !dbg !236
  br label %merge71, !dbg !236

then119:                                          ; preds = %while.end
  ret i64 0, !dbg !241

else120:                                          ; preds = %while.end
  br label %merge121, !dbg !241

merge121:                                         ; preds = %else120
  %ret_type122 = load ptr, ptr %ret_type, align 8, !dbg !241
  %v.i64123 = ptrtoint ptr %ret_type122 to i64, !dbg !241
  %call124 = call i64 @len(i64 %v.i64123), !dbg !241
  %eq125 = icmp eq i64 %call124, 0, !dbg !241
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !241
  %cond127 = trunc i64 %eq.i64126 to i1, !dbg !241
  br i1 %cond127, label %then128, label %else129, !dbg !241

then128:                                          ; preds = %merge121
  ret i64 0, !dbg !242

else129:                                          ; preds = %merge121
  br label %merge130, !dbg !242

merge130:                                         ; preds = %else129
  %ret_type131 = load ptr, ptr %ret_type, align 8, !dbg !242
  %v.i64132 = ptrtoint ptr %ret_type131 to i64, !dbg !242
  %a.ptr = inttoptr i64 %v.i64132 to ptr, !dbg !242
  %call133 = call i1 @is_llvm_scalar_type(ptr %a.ptr), !dbg !242
  %p.nat = zext i1 %call133 to i64, !dbg !242
  %cond134 = trunc i64 %p.nat to i1, !dbg !242
  br i1 %cond134, label %then135, label %else136, !dbg !242

then135:                                          ; preds = %merge130
  ret i64 2, !dbg !243

else136:                                          ; preds = %merge130
  br label %merge137, !dbg !243

merge137:                                         ; preds = %else136
  %ctx138 = load i64, ptr %ctx, align 8, !dbg !243
  %fn_name139 = load ptr, ptr %fn_name, align 8, !dbg !243
  %v.i64140 = ptrtoint ptr %fn_name139 to i64, !dbg !243
  %call141 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx138, i64 %v.i64140), !dbg !243
  %call142 = call i64 @List.len(i64 %call141), !dbg !243
  %gt143 = icmp sgt i64 %call142, 0, !dbg !243
  %gt.i64144 = zext i1 %gt143 to i64, !dbg !243
  %cond145 = trunc i64 %gt.i64144 to i1, !dbg !243
  br i1 %cond145, label %then146, label %else147, !dbg !243

then146:                                          ; preds = %merge137
  ret i64 0, !dbg !244

else147:                                          ; preds = %merge137
  br label %merge148, !dbg !244

merge148:                                         ; preds = %else147
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !244
  %fn_name150 = load ptr, ptr %fn_name, align 8, !dbg !244
  %v.i64151 = ptrtoint ptr %fn_name150 to i64, !dbg !244
  %ret_type152 = load ptr, ptr %ret_type, align 8, !dbg !244
  %v.i64153 = ptrtoint ptr %ret_type152 to i64, !dbg !244
  %call154 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx149, i64 %v.i64151, i64 %v.i64153), !dbg !244
  ret i64 1, !dbg !245
}

define internal i1 @is_llvm_scalar_type(ptr %0) !dbg !246 {
entry:
  %t = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %t, align 8, !dbg !245
  %t1 = load ptr, ptr %t, align 8, !dbg !245
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !245
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !245
  %cond = trunc i64 %streq to i1, !dbg !245
  br i1 %cond, label %then, label %else, !dbg !245

then:                                             ; preds = %entry
  ret i1 true, !dbg !247

else:                                             ; preds = %entry
  br label %merge, !dbg !247

merge:                                            ; preds = %else
  %t2 = load ptr, ptr %t, align 8, !dbg !247
  %v.i643 = ptrtoint ptr %t2 to i64, !dbg !247
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !247
  %cond5 = trunc i64 %streq4 to i1, !dbg !247
  br i1 %cond5, label %then6, label %else7, !dbg !247

then6:                                            ; preds = %merge
  ret i1 true, !dbg !248

else7:                                            ; preds = %merge
  br label %merge8, !dbg !248

merge8:                                           ; preds = %else7
  %t9 = load ptr, ptr %t, align 8, !dbg !248
  %v.i6410 = ptrtoint ptr %t9 to i64, !dbg !248
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !248
  %cond12 = trunc i64 %streq11 to i1, !dbg !248
  br i1 %cond12, label %then13, label %else14, !dbg !248

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !249

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !249

merge15:                                          ; preds = %else14
  %t16 = load ptr, ptr %t, align 8, !dbg !249
  %v.i6417 = ptrtoint ptr %t16 to i64, !dbg !249
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !249
  %cond19 = trunc i64 %streq18 to i1, !dbg !249
  br i1 %cond19, label %then20, label %else21, !dbg !249

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !250

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !250

merge22:                                          ; preds = %else21
  %t23 = load ptr, ptr %t, align 8, !dbg !250
  %v.i6424 = ptrtoint ptr %t23 to i64, !dbg !250
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !250
  %cond26 = trunc i64 %streq25 to i1, !dbg !250
  br i1 %cond26, label %then27, label %else28, !dbg !250

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !251

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !251

merge29:                                          ; preds = %else28
  %t30 = load ptr, ptr %t, align 8, !dbg !251
  %v.i6431 = ptrtoint ptr %t30 to i64, !dbg !251
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !251
  %cond33 = trunc i64 %streq32 to i1, !dbg !251
  br i1 %cond33, label %then34, label %else35, !dbg !251

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !252

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !252

merge36:                                          ; preds = %else35
  %t37 = load ptr, ptr %t, align 8, !dbg !252
  %v.i6438 = ptrtoint ptr %t37 to i64, !dbg !252
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !252
  %cond40 = trunc i64 %streq39 to i1, !dbg !252
  br i1 %cond40, label %then41, label %else42, !dbg !252

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !253

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !253

merge43:                                          ; preds = %else42
  %t44 = load ptr, ptr %t, align 8, !dbg !253
  %v.i6445 = ptrtoint ptr %t44 to i64, !dbg !253
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !253
  %cond47 = trunc i64 %streq46 to i1, !dbg !253
  br i1 %cond47, label %then48, label %else49, !dbg !253

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !254

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !254

merge50:                                          ; preds = %else49
  %t51 = load ptr, ptr %t, align 8, !dbg !254
  %v.i6452 = ptrtoint ptr %t51 to i64, !dbg !254
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !254
  %cond54 = trunc i64 %streq53 to i1, !dbg !254
  br i1 %cond54, label %then55, label %else56, !dbg !254

then55:                                           ; preds = %merge50
  ret i1 true, !dbg !255

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !255

merge57:                                          ; preds = %else56
  %t58 = load ptr, ptr %t, align 8, !dbg !255
  %v.i6459 = ptrtoint ptr %t58 to i64, !dbg !255
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !255
  %cond61 = trunc i64 %streq60 to i1, !dbg !255
  br i1 %cond61, label %then62, label %else63, !dbg !255

then62:                                           ; preds = %merge57
  ret i1 true, !dbg !256

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !256

merge64:                                          ; preds = %else63
  ret i1 false, !dbg !257
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

declare i64 @str_eq(ptr, ptr)

define void @load_enum_types_manifest(ptr %0, ptr %1) !dbg !258 {
entry:
  %ctx = alloca ptr, align 8, !dbg !257
  store ptr %0, ptr %ctx, align 8, !dbg !257
  %content = alloca ptr, align 8, !dbg !257
  store ptr %1, ptr %content, align 8, !dbg !257
  %content1 = load ptr, ptr %content, align 8, !dbg !269
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !269
  %call = call i64 @len(i64 %v.i64), !dbg !269
  %clen = alloca i64, align 8, !dbg !269
  store i64 %call, ptr %clen, align 8, !dbg !269
    #dbg_declare(ptr %clen, !260, !DIExpression(), !270)
  %eq = icmp eq i64 %call, 0, !dbg !269
  %eq.i64 = zext i1 %eq to i64, !dbg !269
  %cond = trunc i64 %eq.i64 to i1, !dbg !269
  br i1 %cond, label %then, label %else, !dbg !269

then:                                             ; preds = %entry
  ret void, !dbg !271

else:                                             ; preds = %entry
  br label %merge, !dbg !271

merge:                                            ; preds = %else
  %line_start = alloca i64, align 8, !dbg !272
  store i64 0, ptr %line_start, align 8, !dbg !272
    #dbg_declare(ptr %line_start, !261, !DIExpression(), !273)
  %pos = alloca i64, align 8, !dbg !274
  store i64 0, ptr %pos, align 8, !dbg !274
    #dbg_declare(ptr %pos, !262, !DIExpression(), !275)
  %loaded = alloca i64, align 8, !dbg !276
  store i64 0, ptr %loaded, align 8, !dbg !276
    #dbg_declare(ptr %loaded, !263, !DIExpression(), !277)
  %skipped_scalar = alloca i64, align 8, !dbg !278
  store i64 0, ptr %skipped_scalar, align 8, !dbg !278
    #dbg_declare(ptr %skipped_scalar, !264, !DIExpression(), !279)
  br label %while.cond, !dbg !280

while.cond:                                       ; preds = %merge27, %merge
  %pos2 = load i64, ptr %pos, align 8, !dbg !280
  %le = icmp sle i64 %pos2, %call, !dbg !280
  %le.i64 = zext i1 %le to i64, !dbg !280
  %cond3 = trunc i64 %le.i64 to i1, !dbg !280
  br i1 %cond3, label %while.body, label %while.end, !dbg !280

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !281
  store i64 0, ptr %is_nl, align 8, !dbg !281
    #dbg_declare(ptr %is_nl, !265, !DIExpression(), !282)
  %pos4 = load i64, ptr %pos, align 8, !dbg !281
  %lt = icmp slt i64 %pos4, %call, !dbg !281
  %lt.i64 = zext i1 %lt to i64, !dbg !281
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !281
  br i1 %cond5, label %then6, label %else7, !dbg !281

while.end:                                        ; preds = %while.cond
  %loaded65 = load i64, ptr %loaded, align 8, !dbg !283
  %gt66 = icmp sgt i64 %loaded65, 0, !dbg !283
  %gt.i6467 = zext i1 %gt66 to i64, !dbg !283
  %or.l68 = trunc i64 %gt.i6467 to i1, !dbg !283
  br i1 %or.l68, label %or.merge70, label %or.rhs69, !dbg !283

then6:                                            ; preds = %while.body
  %content9 = load ptr, ptr %content, align 8, !dbg !281
  %v.i6410 = ptrtoint ptr %content9 to i64, !dbg !281
  %pos11 = load i64, ptr %pos, align 8, !dbg !281
  %call12 = call i64 @byte_at(i64 %v.i6410, i64 %pos11), !dbg !281
  %eq13 = icmp eq i64 %call12, 10, !dbg !281
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !281
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !281
  br i1 %cond15, label %then16, label %else17, !dbg !281

else7:                                            ; preds = %while.body
  br label %merge8, !dbg !284

merge8:                                           ; preds = %else7, %merge18
  %ifval19 = phi i64 [ %ifval, %merge18 ], [ 0, %else7 ], !dbg !284
  %pos20 = load i64, ptr %pos, align 8, !dbg !285
  %eq21 = icmp eq i64 %pos20, %call, !dbg !285
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !285
  %at_end = alloca i64, align 8, !dbg !285
  store i64 %eq.i6422, ptr %at_end, align 8, !dbg !285
    #dbg_declare(ptr %at_end, !266, !DIExpression(), !286)
  %is_nl23 = load i64, ptr %is_nl, align 8, !dbg !285
  %or.l = trunc i64 %is_nl23 to i1, !dbg !285
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !285

then16:                                           ; preds = %then6
  store i64 1, ptr %is_nl, align 8, !dbg !284
  br label %merge18, !dbg !284

else17:                                           ; preds = %then6
  br label %merge18, !dbg !284

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !284
  br label %merge8, !dbg !284

or.rhs:                                           ; preds = %merge8
  br label %or.merge, !dbg !285

or.merge:                                         ; preds = %or.rhs, %merge8
  %or = phi i64 [ 1, %merge8 ], [ %eq.i6422, %or.rhs ], !dbg !285
  %cond24 = trunc i64 %or to i1, !dbg !285
  br i1 %cond24, label %then25, label %else26, !dbg !285

then25:                                           ; preds = %or.merge
  %pos28 = load i64, ptr %pos, align 8, !dbg !285
  %line_start29 = load i64, ptr %line_start, align 8, !dbg !285
  %gt = icmp sgt i64 %pos28, %line_start29, !dbg !285
  %gt.i64 = zext i1 %gt to i64, !dbg !285
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !285
  br i1 %cond30, label %then31, label %else32, !dbg !285

else26:                                           ; preds = %or.merge
  br label %merge27, !dbg !287

merge27:                                          ; preds = %else26, %merge33
  %ifval62 = phi i64 [ %add61, %merge33 ], [ 0, %else26 ], !dbg !287
  %pos63 = load i64, ptr %pos, align 8, !dbg !283
  %add64 = add i64 %pos63, 1, !dbg !283
  store i64 %add64, ptr %pos, align 8, !dbg !283
  br label %while.cond, !dbg !283

then31:                                           ; preds = %then25
  %content34 = load ptr, ptr %content, align 8, !dbg !288
  %v.i6435 = ptrtoint ptr %content34 to i64, !dbg !288
  %line_start36 = load i64, ptr %line_start, align 8, !dbg !288
  %pos37 = load i64, ptr %pos, align 8, !dbg !288
  %call38 = call ptr @slice(i64 %v.i6435, i64 %line_start36, i64 %pos37), !dbg !288
  %r.nat = ptrtoint ptr %call38 to i64, !dbg !288
  %line = alloca i64, align 8, !dbg !288
  store i64 %r.nat, ptr %line, align 8, !dbg !288
    #dbg_declare(ptr %line, !267, !DIExpression(), !289)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !290
  %a.ptr = inttoptr i64 %ctx39 to ptr, !dbg !290
  %a.ptr40 = inttoptr i64 %r.nat to ptr, !dbg !290
  %call41 = call i64 @parse_enum_types_line(ptr %a.ptr, ptr %a.ptr40), !dbg !290
  %r = alloca i64, align 8, !dbg !290
  store i64 %call41, ptr %r, align 8, !dbg !290
    #dbg_declare(ptr %r, !268, !DIExpression(), !291)
  %eq42 = icmp eq i64 %call41, 1, !dbg !290
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !290
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !290
  br i1 %cond44, label %then45, label %else46, !dbg !290

else32:                                           ; preds = %then25
  br label %merge33, !dbg !292

merge33:                                          ; preds = %else32, %merge55
  %ifval59 = phi i64 [ %ifval58, %merge55 ], [ 0, %else32 ], !dbg !292
  %pos60 = load i64, ptr %pos, align 8, !dbg !287
  %add61 = add i64 %pos60, 1, !dbg !287
  store i64 %add61, ptr %line_start, align 8, !dbg !287
  br label %merge27, !dbg !287

then45:                                           ; preds = %then31
  %loaded48 = load i64, ptr %loaded, align 8, !dbg !293
  %add = add i64 %loaded48, 1, !dbg !293
  store i64 %add, ptr %loaded, align 8, !dbg !293
  br label %merge47, !dbg !293

else46:                                           ; preds = %then31
  br label %merge47, !dbg !293

merge47:                                          ; preds = %else46, %then45
  %ifval49 = phi i64 [ %add, %then45 ], [ 0, %else46 ], !dbg !293
  %eq50 = icmp eq i64 %call41, 2, !dbg !293
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !293
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !293
  br i1 %cond52, label %then53, label %else54, !dbg !293

then53:                                           ; preds = %merge47
  %skipped_scalar56 = load i64, ptr %skipped_scalar, align 8, !dbg !292
  %add57 = add i64 %skipped_scalar56, 1, !dbg !292
  store i64 %add57, ptr %skipped_scalar, align 8, !dbg !292
  br label %merge55, !dbg !292

else54:                                           ; preds = %merge47
  br label %merge55, !dbg !292

merge55:                                          ; preds = %else54, %then53
  %ifval58 = phi i64 [ %add57, %then53 ], [ 0, %else54 ], !dbg !292
  br label %merge33, !dbg !292

or.rhs69:                                         ; preds = %while.end
  %skipped_scalar71 = load i64, ptr %skipped_scalar, align 8, !dbg !283
  %gt72 = icmp sgt i64 %skipped_scalar71, 0, !dbg !283
  %gt.i6473 = zext i1 %gt72 to i64, !dbg !283
  br label %or.merge70, !dbg !283

or.merge70:                                       ; preds = %or.rhs69, %while.end
  %or74 = phi i64 [ 1, %while.end ], [ %gt.i6473, %or.rhs69 ], !dbg !283
  %cond75 = trunc i64 %or74 to i1, !dbg !283
  br i1 %cond75, label %then76, label %else77, !dbg !283

then76:                                           ; preds = %or.merge70
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !283
  %loaded79 = load i64, ptr %loaded, align 8, !dbg !283
  %call80 = call ptr @__vela_i64_to_string(i64 %loaded79), !dbg !283
  %r.nat81 = ptrtoint ptr %call80 to i64, !dbg !283
  %a.ptr82 = inttoptr i64 %r.nat81 to ptr, !dbg !283
  call void @eprint(ptr %a.ptr82), !dbg !283
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !283
  %skipped_scalar83 = load i64, ptr %skipped_scalar, align 8, !dbg !283
  %call84 = call ptr @__vela_i64_to_string(i64 %skipped_scalar83), !dbg !283
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !283
  %a.ptr86 = inttoptr i64 %r.nat85 to ptr, !dbg !283
  call void @eprint(ptr %a.ptr86), !dbg !283
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !283
  br label %merge78, !dbg !283

else77:                                           ; preds = %or.merge70
  br label %merge78, !dbg !283

merge78:                                          ; preds = %else77, %then76
  %ifval87 = phi i64 [ 0, %then76 ], [ 0, %else77 ], !dbg !283
  ret void, !dbg !283
}

define internal i64 @parse_enum_types_line(ptr %0, ptr %1) !dbg !134 {
entry:
  %ctx = alloca ptr, align 8, !dbg !283
  store ptr %0, ptr %ctx, align 8, !dbg !283
  %line_in = alloca ptr, align 8, !dbg !283
  store ptr %1, ptr %line_in, align 8, !dbg !283
  %llen = alloca i64, align 8, !dbg !294
  %line_in1 = load ptr, ptr %line_in, align 8, !dbg !294
  %v.i64 = ptrtoint ptr %line_in1 to i64, !dbg !294
  %call = call i64 @len(i64 %v.i64), !dbg !294
  store i64 %call, ptr %llen, align 8, !dbg !294
    #dbg_declare(ptr %llen, !136, !DIExpression(), !295)
  %llen2 = load i64, ptr %llen, align 8, !dbg !294
  %eq = icmp eq i64 %llen2, 0, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %cond = trunc i64 %eq.i64 to i1, !dbg !294
  br i1 %cond, label %then, label %else, !dbg !294

then:                                             ; preds = %entry
  ret i64 0, !dbg !296

else:                                             ; preds = %entry
  br label %merge, !dbg !296

merge:                                            ; preds = %else
  %line_in3 = load ptr, ptr %line_in, align 8, !dbg !296
  %v.i644 = ptrtoint ptr %line_in3 to i64, !dbg !296
  %call5 = call i64 @byte_at(i64 %v.i644, i64 0), !dbg !296
  %eq6 = icmp eq i64 %call5, 35, !dbg !296
  %eq.i647 = zext i1 %eq6 to i64, !dbg !296
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !296
  br i1 %cond8, label %then9, label %else10, !dbg !296

then9:                                            ; preds = %merge
  ret i64 0, !dbg !297

else10:                                           ; preds = %merge
  br label %merge11, !dbg !297

merge11:                                          ; preds = %else10
  %line = alloca ptr, align 8, !dbg !298
  %line_in12 = load ptr, ptr %line_in, align 8, !dbg !298
  %v.i6413 = ptrtoint ptr %line_in12 to i64, !dbg !298
  store i64 %v.i6413, ptr %line, align 8, !dbg !298
    #dbg_declare(ptr %line, !137, !DIExpression(), !299)
  %llen14 = load i64, ptr %llen, align 8, !dbg !298
  %gt = icmp sgt i64 %llen14, 0, !dbg !298
  %gt.i64 = zext i1 %gt to i64, !dbg !298
  %cond15 = trunc i64 %gt.i64 to i1, !dbg !298
  br i1 %cond15, label %then16, label %else17, !dbg !298

then16:                                           ; preds = %merge11
  %line_in19 = load ptr, ptr %line_in, align 8, !dbg !298
  %v.i6420 = ptrtoint ptr %line_in19 to i64, !dbg !298
  %llen21 = load i64, ptr %llen, align 8, !dbg !298
  %sub = sub i64 %llen21, 1, !dbg !298
  %call22 = call i64 @byte_at(i64 %v.i6420, i64 %sub), !dbg !298
  %eq23 = icmp eq i64 %call22, 13, !dbg !298
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !298
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !298
  br i1 %cond25, label %then26, label %else27, !dbg !298

else17:                                           ; preds = %merge11
  br label %merge18, !dbg !300

merge18:                                          ; preds = %else17, %merge28
  %ifval43 = phi i64 [ %ifval, %merge28 ], [ 0, %else17 ], !dbg !300
  %enum_type = alloca ptr, align 8, !dbg !301
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %enum_type, align 8, !dbg !301
    #dbg_declare(ptr %enum_type, !138, !DIExpression(), !302)
  %variant_name = alloca ptr, align 8, !dbg !303
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !303
    #dbg_declare(ptr %variant_name, !139, !DIExpression(), !304)
  %payload_type = alloca ptr, align 8, !dbg !305
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %payload_type, align 8, !dbg !305
    #dbg_declare(ptr %payload_type, !140, !DIExpression(), !306)
  %col = alloca i64, align 8, !dbg !307
  store i64 0, ptr %col, align 8, !dbg !307
    #dbg_declare(ptr %col, !141, !DIExpression(), !308)
  %fstart = alloca i64, align 8, !dbg !309
  store i64 0, ptr %fstart, align 8, !dbg !309
    #dbg_declare(ptr %fstart, !142, !DIExpression(), !310)
  %i = alloca i64, align 8, !dbg !311
  store i64 0, ptr %i, align 8, !dbg !311
    #dbg_declare(ptr %i, !143, !DIExpression(), !312)
  br label %while.cond, !dbg !313

then26:                                           ; preds = %then16
  %line_in29 = load ptr, ptr %line_in, align 8, !dbg !314
  %v.i6430 = ptrtoint ptr %line_in29 to i64, !dbg !314
  %llen31 = load i64, ptr %llen, align 8, !dbg !314
  %sub32 = sub i64 %llen31, 1, !dbg !314
  %call33 = call ptr @slice(i64 %v.i6430, i64 0, i64 %sub32), !dbg !314
  %r.nat = ptrtoint ptr %call33 to i64, !dbg !314
  store i64 %r.nat, ptr %line, align 8, !dbg !314
  %llen34 = load i64, ptr %llen, align 8, !dbg !315
  %sub35 = sub i64 %llen34, 1, !dbg !315
  store i64 %sub35, ptr %llen, align 8, !dbg !315
  %llen36 = load i64, ptr %llen, align 8, !dbg !315
  %eq37 = icmp eq i64 %llen36, 0, !dbg !315
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !315
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !315
  br i1 %cond39, label %then40, label %else41, !dbg !315

else27:                                           ; preds = %then16
  br label %merge28, !dbg !300

merge28:                                          ; preds = %else27, %merge42
  %ifval = phi i64 [ 0, %merge42 ], [ 0, %else27 ], !dbg !300
  br label %merge18, !dbg !300

then40:                                           ; preds = %then26
  ret i64 0, !dbg !300

else41:                                           ; preds = %then26
  br label %merge42, !dbg !300

merge42:                                          ; preds = %else41
  br label %merge28, !dbg !300

while.cond:                                       ; preds = %merge71, %merge18
  %i44 = load i64, ptr %i, align 8, !dbg !313
  %llen45 = load i64, ptr %llen, align 8, !dbg !313
  %le = icmp sle i64 %i44, %llen45, !dbg !313
  %le.i64 = zext i1 %le to i64, !dbg !313
  %cond46 = trunc i64 %le.i64 to i1, !dbg !313
  br i1 %cond46, label %while.body, label %while.end, !dbg !313

while.body:                                       ; preds = %while.cond
  %i47 = load i64, ptr %i, align 8, !dbg !316
  %llen48 = load i64, ptr %llen, align 8, !dbg !316
  %eq49 = icmp eq i64 %i47, %llen48, !dbg !316
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !316
  %at_end = alloca i64, align 8, !dbg !316
  store i64 %eq.i6450, ptr %at_end, align 8, !dbg !316
    #dbg_declare(ptr %at_end, !144, !DIExpression(), !317)
  %is_tab = alloca i64, align 8, !dbg !318
  store i64 0, ptr %is_tab, align 8, !dbg !318
    #dbg_declare(ptr %is_tab, !145, !DIExpression(), !319)
  %not.cmp = icmp eq i64 %eq.i6450, 0, !dbg !318
  %not = zext i1 %not.cmp to i64, !dbg !318
  %cond51 = trunc i64 %not to i1, !dbg !318
  br i1 %cond51, label %then52, label %else53, !dbg !318

while.end:                                        ; preds = %while.cond
  %enum_type123 = load ptr, ptr %enum_type, align 8, !dbg !320
  %v.i64124 = ptrtoint ptr %enum_type123 to i64, !dbg !320
  %call125 = call i64 @len(i64 %v.i64124), !dbg !320
  %eq126 = icmp eq i64 %call125, 0, !dbg !320
  %eq.i64127 = zext i1 %eq126 to i64, !dbg !320
  %cond128 = trunc i64 %eq.i64127 to i1, !dbg !320
  br i1 %cond128, label %then129, label %else130, !dbg !320

then52:                                           ; preds = %while.body
  %line55 = load ptr, ptr %line, align 8, !dbg !318
  %v.i6456 = ptrtoint ptr %line55 to i64, !dbg !318
  %i57 = load i64, ptr %i, align 8, !dbg !318
  %call58 = call i64 @byte_at(i64 %v.i6456, i64 %i57), !dbg !318
  %eq59 = icmp eq i64 %call58, 9, !dbg !318
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !318
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !318
  br i1 %cond61, label %then62, label %else63, !dbg !318

else53:                                           ; preds = %while.body
  br label %merge54, !dbg !321

merge54:                                          ; preds = %else53, %merge64
  %ifval66 = phi i64 [ %ifval65, %merge64 ], [ 0, %else53 ], !dbg !321
  %is_tab67 = load i64, ptr %is_tab, align 8, !dbg !321
  %or.l = trunc i64 %is_tab67 to i1, !dbg !321
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !321

then62:                                           ; preds = %then52
  store i64 1, ptr %is_tab, align 8, !dbg !321
  br label %merge64, !dbg !321

else63:                                           ; preds = %then52
  br label %merge64, !dbg !321

merge64:                                          ; preds = %else63, %then62
  %ifval65 = phi i64 [ 1, %then62 ], [ 0, %else63 ], !dbg !321
  br label %merge54, !dbg !321

or.rhs:                                           ; preds = %merge54
  br label %or.merge, !dbg !321

or.merge:                                         ; preds = %or.rhs, %merge54
  %or = phi i64 [ 1, %merge54 ], [ %eq.i6450, %or.rhs ], !dbg !321
  %cond68 = trunc i64 %or to i1, !dbg !321
  br i1 %cond68, label %then69, label %else70, !dbg !321

then69:                                           ; preds = %or.merge
  %field = alloca ptr, align 8, !dbg !322
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !322
    #dbg_declare(ptr %field, !146, !DIExpression(), !323)
  %i72 = load i64, ptr %i, align 8, !dbg !322
  %fstart73 = load i64, ptr %fstart, align 8, !dbg !322
  %gt74 = icmp sgt i64 %i72, %fstart73, !dbg !322
  %gt.i6475 = zext i1 %gt74 to i64, !dbg !322
  %cond76 = trunc i64 %gt.i6475 to i1, !dbg !322
  br i1 %cond76, label %then77, label %else78, !dbg !322

else70:                                           ; preds = %or.merge
  br label %merge71, !dbg !324

merge71:                                          ; preds = %else70, %merge113
  %ifval120 = phi i64 [ %add119, %merge113 ], [ 0, %else70 ], !dbg !324
  %i121 = load i64, ptr %i, align 8, !dbg !320
  %add122 = add i64 %i121, 1, !dbg !320
  store i64 %add122, ptr %i, align 8, !dbg !320
  br label %while.cond, !dbg !320

then77:                                           ; preds = %then69
  %line80 = load ptr, ptr %line, align 8, !dbg !325
  %v.i6481 = ptrtoint ptr %line80 to i64, !dbg !325
  %fstart82 = load i64, ptr %fstart, align 8, !dbg !325
  %i83 = load i64, ptr %i, align 8, !dbg !325
  %call84 = call ptr @slice(i64 %v.i6481, i64 %fstart82, i64 %i83), !dbg !325
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !325
  store i64 %r.nat85, ptr %field, align 8, !dbg !325
  br label %merge79, !dbg !325

else78:                                           ; preds = %then69
  br label %merge79, !dbg !325

merge79:                                          ; preds = %else78, %then77
  %ifval86 = phi i64 [ %r.nat85, %then77 ], [ 0, %else78 ], !dbg !325
  %col87 = load i64, ptr %col, align 8, !dbg !325
  %eq88 = icmp eq i64 %col87, 0, !dbg !325
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !325
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !325
  br i1 %cond90, label %then91, label %else92, !dbg !325

then91:                                           ; preds = %merge79
  %field94 = load ptr, ptr %field, align 8, !dbg !326
  %v.i6495 = ptrtoint ptr %field94 to i64, !dbg !326
  store i64 %v.i6495, ptr %enum_type, align 8, !dbg !326
  br label %merge93, !dbg !326

else92:                                           ; preds = %merge79
  br label %merge93, !dbg !326

merge93:                                          ; preds = %else92, %then91
  %ifval96 = phi i64 [ %v.i6495, %then91 ], [ 0, %else92 ], !dbg !326
  %col97 = load i64, ptr %col, align 8, !dbg !326
  %eq98 = icmp eq i64 %col97, 1, !dbg !326
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !326
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !326
  br i1 %cond100, label %then101, label %else102, !dbg !326

then101:                                          ; preds = %merge93
  %field104 = load ptr, ptr %field, align 8, !dbg !327
  %v.i64105 = ptrtoint ptr %field104 to i64, !dbg !327
  store i64 %v.i64105, ptr %variant_name, align 8, !dbg !327
  br label %merge103, !dbg !327

else102:                                          ; preds = %merge93
  br label %merge103, !dbg !327

merge103:                                         ; preds = %else102, %then101
  %ifval106 = phi i64 [ %v.i64105, %then101 ], [ 0, %else102 ], !dbg !327
  %col107 = load i64, ptr %col, align 8, !dbg !327
  %eq108 = icmp eq i64 %col107, 2, !dbg !327
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !327
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !327
  br i1 %cond110, label %then111, label %else112, !dbg !327

then111:                                          ; preds = %merge103
  %field114 = load ptr, ptr %field, align 8, !dbg !328
  %v.i64115 = ptrtoint ptr %field114 to i64, !dbg !328
  store i64 %v.i64115, ptr %payload_type, align 8, !dbg !328
  br label %merge113, !dbg !328

else112:                                          ; preds = %merge103
  br label %merge113, !dbg !328

merge113:                                         ; preds = %else112, %then111
  %ifval116 = phi i64 [ %v.i64115, %then111 ], [ 0, %else112 ], !dbg !328
  %col117 = load i64, ptr %col, align 8, !dbg !329
  %add = add i64 %col117, 1, !dbg !329
  store i64 %add, ptr %col, align 8, !dbg !329
  %i118 = load i64, ptr %i, align 8, !dbg !324
  %add119 = add i64 %i118, 1, !dbg !324
  store i64 %add119, ptr %fstart, align 8, !dbg !324
  br label %merge71, !dbg !324

then129:                                          ; preds = %while.end
  ret i64 0, !dbg !330

else130:                                          ; preds = %while.end
  br label %merge131, !dbg !330

merge131:                                         ; preds = %else130
  %variant_name132 = load ptr, ptr %variant_name, align 8, !dbg !330
  %v.i64133 = ptrtoint ptr %variant_name132 to i64, !dbg !330
  %call134 = call i64 @len(i64 %v.i64133), !dbg !330
  %eq135 = icmp eq i64 %call134, 0, !dbg !330
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !330
  %cond137 = trunc i64 %eq.i64136 to i1, !dbg !330
  br i1 %cond137, label %then138, label %else139, !dbg !330

then138:                                          ; preds = %merge131
  ret i64 0, !dbg !331

else139:                                          ; preds = %merge131
  br label %merge140, !dbg !331

merge140:                                         ; preds = %else139
  %payload_type141 = load ptr, ptr %payload_type, align 8, !dbg !331
  %v.i64142 = ptrtoint ptr %payload_type141 to i64, !dbg !331
  %call143 = call i64 @len(i64 %v.i64142), !dbg !331
  %eq144 = icmp eq i64 %call143, 0, !dbg !331
  %eq.i64145 = zext i1 %eq144 to i64, !dbg !331
  %cond146 = trunc i64 %eq.i64145 to i1, !dbg !331
  br i1 %cond146, label %then147, label %else148, !dbg !331

then147:                                          ; preds = %merge140
  ret i64 0, !dbg !332

else148:                                          ; preds = %merge140
  br label %merge149, !dbg !332

merge149:                                         ; preds = %else148
  %payload_type150 = load ptr, ptr %payload_type, align 8, !dbg !332
  %v.i64151 = ptrtoint ptr %payload_type150 to i64, !dbg !332
  %a.ptr = inttoptr i64 %v.i64151 to ptr, !dbg !332
  %call152 = call i1 @is_llvm_scalar_type(ptr %a.ptr), !dbg !332
  %p.nat = zext i1 %call152 to i64, !dbg !332
  %cond153 = trunc i64 %p.nat to i1, !dbg !332
  br i1 %cond153, label %then154, label %else155, !dbg !332

then154:                                          ; preds = %merge149
  ret i64 2, !dbg !333

else155:                                          ; preds = %merge149
  br label %merge156, !dbg !333

merge156:                                         ; preds = %else155
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !333
  %enum_type158 = load ptr, ptr %enum_type, align 8, !dbg !333
  %v.i64159 = ptrtoint ptr %enum_type158 to i64, !dbg !333
  %variant_name160 = load ptr, ptr %variant_name, align 8, !dbg !333
  %v.i64161 = ptrtoint ptr %variant_name160 to i64, !dbg !333
  %call162 = call i64 @CodegenCtx.lookup_enum_payload_type(i64 %ctx157, i64 %v.i64159, i64 %v.i64161), !dbg !333
  %call163 = call i64 @List.len(i64 %call162), !dbg !333
  %gt164 = icmp sgt i64 %call163, 0, !dbg !333
  %gt.i64165 = zext i1 %gt164 to i64, !dbg !333
  %cond166 = trunc i64 %gt.i64165 to i1, !dbg !333
  br i1 %cond166, label %then167, label %else168, !dbg !333

then167:                                          ; preds = %merge156
  ret i64 0, !dbg !334

else168:                                          ; preds = %merge156
  br label %merge169, !dbg !334

merge169:                                         ; preds = %else168
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !334
  %enum_type171 = load ptr, ptr %enum_type, align 8, !dbg !334
  %v.i64172 = ptrtoint ptr %enum_type171 to i64, !dbg !334
  %variant_name173 = load ptr, ptr %variant_name, align 8, !dbg !334
  %v.i64174 = ptrtoint ptr %variant_name173 to i64, !dbg !334
  %payload_type175 = load ptr, ptr %payload_type, align 8, !dbg !334
  %v.i64176 = ptrtoint ptr %payload_type175 to i64, !dbg !334
  %call177 = call i64 @CodegenCtx.register_enum_payload(i64 %ctx170, i64 %v.i64172, i64 %v.i64174, i64 %v.i64176), !dbg !334
  ret i64 1, !dbg !133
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
!6 = !DILocalVariable(name: "fd", scope: !2, file: !1, line: 35, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "size", scope: !2, file: !1, line: 43, type: !7)
!9 = !DILocalVariable(name: "buf", scope: !2, file: !1, line: 49, type: !7)
!10 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 54, type: !7)
!11 = !DILocation(line: 35, column: 5, scope: !2)
!12 = !DILocation(line: 35, scope: !2)
!13 = !DILocation(line: 41, column: 9, scope: !2)
!14 = !DILocation(line: 43, column: 5, scope: !2)
!15 = !DILocation(line: 43, scope: !2)
!16 = !DILocation(line: 47, column: 9, scope: !2)
!17 = !DILocation(line: 49, column: 5, scope: !2)
!18 = !DILocation(line: 49, scope: !2)
!19 = !DILocation(line: 52, column: 9, scope: !2)
!20 = !DILocation(line: 54, column: 5, scope: !2)
!21 = !DILocation(line: 54, scope: !2)
!22 = !DILocation(line: 59, column: 16, scope: !2)
!23 = !DILocation(line: 57, column: 9, scope: !2)
!24 = !DILocation(line: 60, column: 5, scope: !2)
!25 = distinct !DISubprogram(name: "read_struct_types_file", linkageName: "read_struct_types_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 64, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "read_func_types_file", linkageName: "read_func_types_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 69, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "read_enum_types_file", linkageName: "read_enum_types_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 74, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "load_struct_types_manifest", linkageName: "load_struct_types_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34, !35, !36, !37, !38, !39, !40, !41, !42}
!33 = !DILocalVariable(name: "clen", scope: !31, file: !1, line: 81, type: !7)
!34 = !DILocalVariable(name: "max_index_types", scope: !31, file: !1, line: 84, type: !7)
!35 = !DILocalVariable(name: "max_index_values", scope: !31, file: !1, line: 85, type: !7)
!36 = !DILocalVariable(name: "line_start", scope: !31, file: !1, line: 87, type: !7)
!37 = !DILocalVariable(name: "pos", scope: !31, file: !1, line: 88, type: !7)
!38 = !DILocalVariable(name: "loaded", scope: !31, file: !1, line: 89, type: !7)
!39 = !DILocalVariable(name: "is_nl", scope: !31, file: !1, line: 91, type: !7)
!40 = !DILocalVariable(name: "at_end", scope: !31, file: !1, line: 97, type: !7)
!41 = !DILocalVariable(name: "line", scope: !31, file: !1, line: 100, type: !7)
!42 = !DILocalVariable(name: "ti", scope: !31, file: !1, line: 110, type: !7)
!43 = !DILocation(line: 81, column: 5, scope: !31)
!44 = !DILocation(line: 81, scope: !31)
!45 = !DILocation(line: 82, column: 20, scope: !31)
!46 = !DILocation(line: 84, column: 5, scope: !31)
!47 = !DILocation(line: 84, scope: !31)
!48 = !DILocation(line: 85, column: 5, scope: !31)
!49 = !DILocation(line: 85, scope: !31)
!50 = !DILocation(line: 87, column: 5, scope: !31)
!51 = !DILocation(line: 87, scope: !31)
!52 = !DILocation(line: 88, column: 5, scope: !31)
!53 = !DILocation(line: 88, scope: !31)
!54 = !DILocation(line: 89, column: 5, scope: !31)
!55 = !DILocation(line: 89, scope: !31)
!56 = !DILocation(line: 90, column: 5, scope: !31)
!57 = !DILocation(line: 91, column: 9, scope: !31)
!58 = !DILocation(line: 91, scope: !31)
!59 = !DILocation(line: 110, column: 5, scope: !31)
!60 = !DILocation(line: 110, scope: !31)
!61 = !DILocation(line: 111, column: 5, scope: !31)
!62 = !DILocation(line: 94, column: 23, scope: !31)
!63 = !DILocation(line: 97, column: 9, scope: !31)
!64 = !DILocation(line: 97, scope: !31)
!65 = !DILocation(line: 105, column: 24, scope: !31)
!66 = !DILocation(line: 107, column: 13, scope: !31)
!67 = !DILocation(line: 100, column: 17, scope: !31)
!68 = !DILocation(line: 100, scope: !31)
!69 = !DILocation(line: 102, column: 28, scope: !31)
!70 = !DILocation(line: 113, column: 12, scope: !31)
!71 = distinct !DISubprogram(name: "parse_one_line", linkageName: "parse_one_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85}
!73 = !DILocalVariable(name: "llen", scope: !71, file: !1, line: 126, type: !7)
!74 = !DILocalVariable(name: "fields", scope: !71, file: !1, line: 130, type: !7)
!75 = !DILocalVariable(name: "fstart", scope: !71, file: !1, line: 131, type: !7)
!76 = !DILocalVariable(name: "i", scope: !71, file: !1, line: 132, type: !7)
!77 = !DILocalVariable(name: "at_end", scope: !71, file: !1, line: 134, type: !7)
!78 = !DILocalVariable(name: "is_tab", scope: !71, file: !1, line: 135, type: !7)
!79 = !DILocalVariable(name: "ty", scope: !71, file: !1, line: 152, type: !7)
!80 = !DILocalVariable(name: "fld", scope: !71, file: !1, line: 153, type: !7)
!81 = !DILocalVariable(name: "ftype", scope: !71, file: !1, line: 154, type: !7)
!82 = !DILocalVariable(name: "idx_str", scope: !71, file: !1, line: 155, type: !7)
!83 = !DILocalVariable(name: "idx", scope: !71, file: !1, line: 158, type: !7)
!84 = !DILocalVariable(name: "ti", scope: !71, file: !1, line: 162, type: !7)
!85 = !DILocalVariable(name: "found", scope: !71, file: !1, line: 163, type: !7)
!86 = !DILocation(line: 126, column: 5, scope: !71)
!87 = !DILocation(line: 126, scope: !71)
!88 = !DILocation(line: 127, column: 20, scope: !71)
!89 = !DILocation(line: 128, column: 32, scope: !71)
!90 = !DILocation(line: 130, column: 5, scope: !71)
!91 = !DILocation(line: 130, scope: !71)
!92 = !DILocation(line: 131, column: 5, scope: !71)
!93 = !DILocation(line: 131, scope: !71)
!94 = !DILocation(line: 132, column: 5, scope: !71)
!95 = !DILocation(line: 132, scope: !71)
!96 = !DILocation(line: 133, column: 5, scope: !71)
!97 = !DILocation(line: 134, column: 9, scope: !71)
!98 = !DILocation(line: 134, scope: !71)
!99 = !DILocation(line: 135, column: 9, scope: !71)
!100 = !DILocation(line: 135, scope: !71)
!101 = !DILocation(line: 149, column: 11, scope: !71)
!102 = !DILocation(line: 138, column: 24, scope: !71)
!103 = !DILocation(line: 147, column: 20, scope: !71)
!104 = !DILocation(line: 151, column: 27, scope: !71)
!105 = !DILocation(line: 152, column: 5, scope: !71)
!106 = !DILocation(line: 152, scope: !71)
!107 = !DILocation(line: 153, column: 5, scope: !71)
!108 = !DILocation(line: 153, scope: !71)
!109 = !DILocation(line: 154, column: 5, scope: !71)
!110 = !DILocation(line: 154, scope: !71)
!111 = !DILocation(line: 155, column: 5, scope: !71)
!112 = !DILocation(line: 155, scope: !71)
!113 = !DILocation(line: 156, column: 24, scope: !71)
!114 = !DILocation(line: 157, column: 25, scope: !71)
!115 = !DILocation(line: 158, column: 5, scope: !71)
!116 = !DILocation(line: 158, scope: !71)
!117 = !DILocation(line: 162, column: 5, scope: !71)
!118 = !DILocation(line: 162, scope: !71)
!119 = !DILocation(line: 163, column: 5, scope: !71)
!120 = !DILocation(line: 163, scope: !71)
!121 = !DILocation(line: 164, column: 5, scope: !71)
!122 = !DILocation(line: 172, column: 16, scope: !71)
!123 = !DILocation(line: 167, column: 28, scope: !71)
!124 = !DILocation(line: 169, column: 19, scope: !71)
!125 = !DILocation(line: 170, column: 16, scope: !71)
!126 = !DILocation(line: 179, column: 5, scope: !71)
!127 = distinct !DISubprogram(name: "parse_u64_str", linkageName: "parse_u64_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130, !131, !132}
!129 = !DILocalVariable(name: "n", scope: !127, file: !1, line: 427, type: !7)
!130 = !DILocalVariable(name: "i", scope: !127, file: !1, line: 428, type: !7)
!131 = !DILocalVariable(name: "slen", scope: !127, file: !1, line: 429, type: !7)
!132 = !DILocalVariable(name: "b", scope: !127, file: !1, line: 431, type: !7)
!133 = !DILocation(line: 423, column: 5, scope: !134)
!134 = distinct !DISubprogram(name: "parse_enum_types_line", linkageName: "parse_enum_types_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146}
!136 = !DILocalVariable(name: "llen", scope: !134, file: !1, line: 376, type: !7)
!137 = !DILocalVariable(name: "line", scope: !134, file: !1, line: 379, type: !7)
!138 = !DILocalVariable(name: "enum_type", scope: !134, file: !1, line: 390, type: !7)
!139 = !DILocalVariable(name: "variant_name", scope: !134, file: !1, line: 391, type: !7)
!140 = !DILocalVariable(name: "payload_type", scope: !134, file: !1, line: 392, type: !7)
!141 = !DILocalVariable(name: "col", scope: !134, file: !1, line: 393, type: !7)
!142 = !DILocalVariable(name: "fstart", scope: !134, file: !1, line: 394, type: !7)
!143 = !DILocalVariable(name: "i", scope: !134, file: !1, line: 395, type: !7)
!144 = !DILocalVariable(name: "at_end", scope: !134, file: !1, line: 397, type: !7)
!145 = !DILocalVariable(name: "is_tab", scope: !134, file: !1, line: 398, type: !7)
!146 = !DILocalVariable(name: "field", scope: !134, file: !1, line: 405, type: !7)
!147 = !DILocation(line: 427, column: 5, scope: !127)
!148 = !DILocation(line: 427, scope: !127)
!149 = !DILocation(line: 428, column: 5, scope: !127)
!150 = !DILocation(line: 428, scope: !127)
!151 = !DILocation(line: 429, column: 5, scope: !127)
!152 = !DILocation(line: 429, scope: !127)
!153 = !DILocation(line: 430, column: 5, scope: !127)
!154 = !DILocation(line: 431, column: 9, scope: !127)
!155 = !DILocation(line: 431, scope: !127)
!156 = !DILocation(line: 438, column: 5, scope: !127)
!157 = !DILocation(line: 433, column: 13, scope: !127)
!158 = !DILocation(line: 435, column: 11, scope: !127)
!159 = !DILocation(line: 436, column: 11, scope: !127)
!160 = distinct !DISubprogram(name: "load_func_types_manifest", linkageName: "load_func_types_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166, !167, !168, !169, !170}
!162 = !DILocalVariable(name: "clen", scope: !160, file: !1, line: 206, type: !7)
!163 = !DILocalVariable(name: "line_start", scope: !160, file: !1, line: 209, type: !7)
!164 = !DILocalVariable(name: "pos", scope: !160, file: !1, line: 210, type: !7)
!165 = !DILocalVariable(name: "loaded", scope: !160, file: !1, line: 211, type: !7)
!166 = !DILocalVariable(name: "skipped_scalar", scope: !160, file: !1, line: 212, type: !7)
!167 = !DILocalVariable(name: "is_nl", scope: !160, file: !1, line: 214, type: !7)
!168 = !DILocalVariable(name: "at_end", scope: !160, file: !1, line: 220, type: !7)
!169 = !DILocalVariable(name: "line", scope: !160, file: !1, line: 223, type: !7)
!170 = !DILocalVariable(name: "r", scope: !160, file: !1, line: 224, type: !7)
!171 = !DILocation(line: 206, column: 5, scope: !160)
!172 = !DILocation(line: 206, scope: !160)
!173 = !DILocation(line: 207, column: 20, scope: !160)
!174 = !DILocation(line: 209, column: 5, scope: !160)
!175 = !DILocation(line: 209, scope: !160)
!176 = !DILocation(line: 210, column: 5, scope: !160)
!177 = !DILocation(line: 210, scope: !160)
!178 = !DILocation(line: 211, column: 5, scope: !160)
!179 = !DILocation(line: 211, scope: !160)
!180 = !DILocation(line: 212, column: 5, scope: !160)
!181 = !DILocation(line: 212, scope: !160)
!182 = !DILocation(line: 213, column: 5, scope: !160)
!183 = !DILocation(line: 214, column: 9, scope: !160)
!184 = !DILocation(line: 214, scope: !160)
!185 = !DILocation(line: 230, column: 13, scope: !160)
!186 = !DILocation(line: 217, column: 23, scope: !160)
!187 = !DILocation(line: 220, column: 9, scope: !160)
!188 = !DILocation(line: 220, scope: !160)
!189 = !DILocation(line: 228, column: 24, scope: !160)
!190 = !DILocation(line: 223, column: 17, scope: !160)
!191 = !DILocation(line: 223, scope: !160)
!192 = !DILocation(line: 224, column: 17, scope: !160)
!193 = !DILocation(line: 224, scope: !160)
!194 = !DILocation(line: 226, column: 44, scope: !160)
!195 = !DILocation(line: 225, column: 36, scope: !160)
!196 = distinct !DISubprogram(name: "parse_func_types_line", linkageName: "parse_func_types_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198, !199, !200, !201, !202, !203, !204, !205, !206, !207}
!198 = !DILocalVariable(name: "llen", scope: !196, file: !1, line: 245, type: !7)
!199 = !DILocalVariable(name: "line", scope: !196, file: !1, line: 249, type: !7)
!200 = !DILocalVariable(name: "fn_name", scope: !196, file: !1, line: 259, type: !7)
!201 = !DILocalVariable(name: "ret_type", scope: !196, file: !1, line: 260, type: !7)
!202 = !DILocalVariable(name: "col", scope: !196, file: !1, line: 261, type: !7)
!203 = !DILocalVariable(name: "fstart", scope: !196, file: !1, line: 262, type: !7)
!204 = !DILocalVariable(name: "i", scope: !196, file: !1, line: 263, type: !7)
!205 = !DILocalVariable(name: "at_end", scope: !196, file: !1, line: 265, type: !7)
!206 = !DILocalVariable(name: "is_tab", scope: !196, file: !1, line: 266, type: !7)
!207 = !DILocalVariable(name: "field", scope: !196, file: !1, line: 273, type: !7)
!208 = !DILocation(line: 245, column: 5, scope: !196)
!209 = !DILocation(line: 245, scope: !196)
!210 = !DILocation(line: 246, column: 20, scope: !196)
!211 = !DILocation(line: 247, column: 35, scope: !196)
!212 = !DILocation(line: 249, column: 5, scope: !196)
!213 = !DILocation(line: 249, scope: !196)
!214 = !DILocation(line: 254, column: 28, scope: !196)
!215 = !DILocation(line: 259, column: 5, scope: !196)
!216 = !DILocation(line: 259, scope: !196)
!217 = !DILocation(line: 260, column: 5, scope: !196)
!218 = !DILocation(line: 260, scope: !196)
!219 = !DILocation(line: 261, column: 5, scope: !196)
!220 = !DILocation(line: 261, scope: !196)
!221 = !DILocation(line: 262, column: 5, scope: !196)
!222 = !DILocation(line: 262, scope: !196)
!223 = !DILocation(line: 263, column: 5, scope: !196)
!224 = !DILocation(line: 263, scope: !196)
!225 = !DILocation(line: 264, column: 5, scope: !196)
!226 = !DILocation(line: 252, column: 18, scope: !196)
!227 = !DILocation(line: 253, column: 18, scope: !196)
!228 = !DILocation(line: 265, column: 9, scope: !196)
!229 = !DILocation(line: 265, scope: !196)
!230 = !DILocation(line: 266, column: 9, scope: !196)
!231 = !DILocation(line: 266, scope: !196)
!232 = !DILocation(line: 282, column: 11, scope: !196)
!233 = !DILocation(line: 269, column: 24, scope: !196)
!234 = !DILocation(line: 273, column: 13, scope: !196)
!235 = !DILocation(line: 273, scope: !196)
!236 = !DILocation(line: 280, column: 20, scope: !196)
!237 = !DILocation(line: 275, column: 23, scope: !196)
!238 = !DILocation(line: 277, column: 35, scope: !196)
!239 = !DILocation(line: 278, column: 36, scope: !196)
!240 = !DILocation(line: 279, column: 17, scope: !196)
!241 = !DILocation(line: 284, column: 29, scope: !196)
!242 = !DILocation(line: 285, column: 30, scope: !196)
!243 = !DILocation(line: 286, column: 40, scope: !196)
!244 = !DILocation(line: 290, column: 52, scope: !196)
!245 = !DILocation(line: 292, column: 5, scope: !196)
!246 = distinct !DISubprogram(name: "is_llvm_scalar_type", linkageName: "is_llvm_scalar_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!247 = !DILocation(line: 299, column: 22, scope: !246)
!248 = !DILocation(line: 300, column: 21, scope: !246)
!249 = !DILocation(line: 301, column: 20, scope: !246)
!250 = !DILocation(line: 302, column: 20, scope: !246)
!251 = !DILocation(line: 303, column: 21, scope: !246)
!252 = !DILocation(line: 304, column: 21, scope: !246)
!253 = !DILocation(line: 305, column: 21, scope: !246)
!254 = !DILocation(line: 306, column: 22, scope: !246)
!255 = !DILocation(line: 307, column: 21, scope: !246)
!256 = !DILocation(line: 308, column: 21, scope: !246)
!257 = !DILocation(line: 309, column: 5, scope: !246)
!258 = distinct !DISubprogram(name: "load_enum_types_manifest", linkageName: "load_enum_types_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !259)
!259 = !{!260, !261, !262, !263, !264, !265, !266, !267, !268}
!260 = !DILocalVariable(name: "clen", scope: !258, file: !1, line: 337, type: !7)
!261 = !DILocalVariable(name: "line_start", scope: !258, file: !1, line: 340, type: !7)
!262 = !DILocalVariable(name: "pos", scope: !258, file: !1, line: 341, type: !7)
!263 = !DILocalVariable(name: "loaded", scope: !258, file: !1, line: 342, type: !7)
!264 = !DILocalVariable(name: "skipped_scalar", scope: !258, file: !1, line: 343, type: !7)
!265 = !DILocalVariable(name: "is_nl", scope: !258, file: !1, line: 345, type: !7)
!266 = !DILocalVariable(name: "at_end", scope: !258, file: !1, line: 351, type: !7)
!267 = !DILocalVariable(name: "line", scope: !258, file: !1, line: 354, type: !7)
!268 = !DILocalVariable(name: "r", scope: !258, file: !1, line: 355, type: !7)
!269 = !DILocation(line: 337, column: 5, scope: !258)
!270 = !DILocation(line: 337, scope: !258)
!271 = !DILocation(line: 338, column: 20, scope: !258)
!272 = !DILocation(line: 340, column: 5, scope: !258)
!273 = !DILocation(line: 340, scope: !258)
!274 = !DILocation(line: 341, column: 5, scope: !258)
!275 = !DILocation(line: 341, scope: !258)
!276 = !DILocation(line: 342, column: 5, scope: !258)
!277 = !DILocation(line: 342, scope: !258)
!278 = !DILocation(line: 343, column: 5, scope: !258)
!279 = !DILocation(line: 343, scope: !258)
!280 = !DILocation(line: 344, column: 5, scope: !258)
!281 = !DILocation(line: 345, column: 9, scope: !258)
!282 = !DILocation(line: 345, scope: !258)
!283 = !DILocation(line: 361, column: 13, scope: !258)
!284 = !DILocation(line: 348, column: 23, scope: !258)
!285 = !DILocation(line: 351, column: 9, scope: !258)
!286 = !DILocation(line: 351, scope: !258)
!287 = !DILocation(line: 359, column: 24, scope: !258)
!288 = !DILocation(line: 354, column: 17, scope: !258)
!289 = !DILocation(line: 354, scope: !258)
!290 = !DILocation(line: 355, column: 17, scope: !258)
!291 = !DILocation(line: 355, scope: !258)
!292 = !DILocation(line: 357, column: 44, scope: !258)
!293 = !DILocation(line: 356, column: 36, scope: !258)
!294 = !DILocation(line: 376, column: 5, scope: !134)
!295 = !DILocation(line: 376, scope: !134)
!296 = !DILocation(line: 377, column: 20, scope: !134)
!297 = !DILocation(line: 378, column: 35, scope: !134)
!298 = !DILocation(line: 379, column: 5, scope: !134)
!299 = !DILocation(line: 379, scope: !134)
!300 = !DILocation(line: 384, column: 28, scope: !134)
!301 = !DILocation(line: 390, column: 5, scope: !134)
!302 = !DILocation(line: 390, scope: !134)
!303 = !DILocation(line: 391, column: 5, scope: !134)
!304 = !DILocation(line: 391, scope: !134)
!305 = !DILocation(line: 392, column: 5, scope: !134)
!306 = !DILocation(line: 392, scope: !134)
!307 = !DILocation(line: 393, column: 5, scope: !134)
!308 = !DILocation(line: 393, scope: !134)
!309 = !DILocation(line: 394, column: 5, scope: !134)
!310 = !DILocation(line: 394, scope: !134)
!311 = !DILocation(line: 395, column: 5, scope: !134)
!312 = !DILocation(line: 395, scope: !134)
!313 = !DILocation(line: 396, column: 5, scope: !134)
!314 = !DILocation(line: 382, column: 18, scope: !134)
!315 = !DILocation(line: 383, column: 18, scope: !134)
!316 = !DILocation(line: 397, column: 9, scope: !134)
!317 = !DILocation(line: 397, scope: !134)
!318 = !DILocation(line: 398, column: 9, scope: !134)
!319 = !DILocation(line: 398, scope: !134)
!320 = !DILocation(line: 415, column: 11, scope: !134)
!321 = !DILocation(line: 401, column: 24, scope: !134)
!322 = !DILocation(line: 405, column: 13, scope: !134)
!323 = !DILocation(line: 405, scope: !134)
!324 = !DILocation(line: 413, column: 20, scope: !134)
!325 = !DILocation(line: 407, column: 23, scope: !134)
!326 = !DILocation(line: 409, column: 37, scope: !134)
!327 = !DILocation(line: 410, column: 40, scope: !134)
!328 = !DILocation(line: 411, column: 40, scope: !134)
!329 = !DILocation(line: 412, column: 17, scope: !134)
!330 = !DILocation(line: 417, column: 31, scope: !134)
!331 = !DILocation(line: 418, column: 34, scope: !134)
!332 = !DILocation(line: 419, column: 34, scope: !134)
!333 = !DILocation(line: 420, column: 44, scope: !134)
!334 = !DILocation(line: 421, column: 74, scope: !134)

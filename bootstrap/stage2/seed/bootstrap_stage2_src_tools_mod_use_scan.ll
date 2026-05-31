; ModuleID = 'bootstrap/stage2/src/tools/mod/use_scan.vl'
source_filename = "bootstrap/stage2/src/tools/mod/use_scan.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vendor\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"target\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"node_modules\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".git\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".svn\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".hg\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bazel-\00" }>
@.vstr.12 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"could not read file\00" }>
@.vstr.13 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"scan root does not exist\00" }>
@.vstr.14 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"could not walk source tree\00" }>

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

declare i64 @fs_walk(i64, i64)

declare i64 @fs_list_ok(i64)

declare i64 @fs_list_count(i64)

declare i64 @fs_list_entry_at(i64, i64)

declare i64 @fs_dir_exists(i64)

define i64 @UseScanResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @UseScanResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UseScanResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @UseScanResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UseScanResult.__field_get_uses(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %uses = load i64, ptr %f.ptr, align 8
  ret i64 %uses
}

define i64 @UseScanResult.__field_set_uses(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @empty_scan() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 1, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %call, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @use_scan_ok(i64 %0) !dbg !6 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !7
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %ok = load i64, ptr %field, align 8, !dbg !5
  ret i64 %ok, !dbg !5
}

define i64 @use_scan_error_msg(i64 %0) !dbg !11 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !7
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  %error_msg = load i64, ptr %field, align 8, !dbg !5
  ret i64 %error_msg, !dbg !5
}

define i64 @use_scan_count(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !7
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  %uses = load i64, ptr %field, align 8, !dbg !5
  %call = call i64 @List.len(i64 %uses), !dbg !5
  ret i64 %call, !dbg !5
}

declare i64 @List.len(i64)

define i64 @use_scan_at(i64 %0, i64 %1) !dbg !13 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %i = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %i, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !17, !tbaa !7
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !17
  %uses = load i64, ptr %field, align 8, !dbg !17
  %xs = alloca i64, align 8, !dbg !17
  store i64 %uses, ptr %xs, align 8, !dbg !17
    #dbg_declare(ptr %xs, !15, !DIExpression(), !18)
  %i2 = load i64, ptr %i, align 8, !dbg !17, !tbaa !7
  %lt = icmp slt i64 %i2, 0, !dbg !17
  %lt.i64 = zext i1 %lt to i64, !dbg !17
  %or.l = trunc i64 %lt.i64 to i1, !dbg !17
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !17

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !17, !tbaa !7
  %tlen = call i64 @__typed_list_len(i64 %uses), !dbg !17
  %ge = icmp sge i64 %i3, %tlen, !dbg !17
  %ge.i64 = zext i1 %ge to i64, !dbg !17
  br label %or.merge, !dbg !17

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !17
  %cond = trunc i64 %or to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !19

else:                                             ; preds = %or.merge
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !20, !tbaa !7
  %tget = call i64 @__typed_list_get_8(i64 %uses, i64 %i4), !dbg !20
  ret i64 %tget, !dbg !20
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @use_scan_contains(i64 %0, i64 %1) !dbg !21 {
entry:
  %r = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %r, align 8, !dbg !20
  %name = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %name, align 8, !dbg !20
  %r1 = load i64, ptr %r, align 8, !dbg !25, !tbaa !7
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %uses = load i64, ptr %field, align 8, !dbg !25
  %xs = alloca i64, align 8, !dbg !25
  store i64 %uses, ptr %xs, align 8, !dbg !25
    #dbg_declare(ptr %xs, !23, !DIExpression(), !26)
  %i = alloca i64, align 8, !dbg !27
  store i64 0, ptr %i, align 8, !dbg !27, !tbaa !7
    #dbg_declare(ptr %i, !24, !DIExpression(), !28)
  br label %while.cond, !dbg !29

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !29, !tbaa !7
  %tlen = call i64 @__typed_list_len(i64 %uses), !dbg !29
  %lt = icmp slt i64 %i2, %tlen, !dbg !29
  %lt.i64 = zext i1 %lt to i64, !dbg !29
  %cond = trunc i64 %lt.i64 to i1, !dbg !29
  br i1 %cond, label %while.body, label %while.end, !dbg !29

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !29, !tbaa !7
  %tget = call i64 @__typed_list_get_8(i64 %uses, i64 %i3), !dbg !29
  %name4 = load i64, ptr %name, align 8, !dbg !29, !tbaa !7
  %streq = call i64 @str_eq(i64 %tget, i64 %name4), !dbg !29
  %cond5 = trunc i64 %streq to i1, !dbg !29
  br i1 %cond5, label %then, label %else, !dbg !29

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !30

then:                                             ; preds = %while.body
  ret i64 1, !dbg !31

else:                                             ; preds = %while.body
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %i6 = load i64, ptr %i, align 8, !dbg !32, !tbaa !7
  %add = add i64 %i6, 1, !dbg !32
  store i64 %add, ptr %i, align 8, !dbg !32, !tbaa !7
  br label %while.cond, !dbg !32
}

declare i64 @str_eq(i64, i64)

define internal i64 @scan_text_into(i64 %0, i64 %1) !dbg !33 {
entry:
  %text = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %text, align 8, !dbg !30
  %out = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %out, align 8, !dbg !30
  %text1 = load i64, ptr %text, align 8, !dbg !47, !tbaa !7
  %call = call i64 @len(i64 %text1), !dbg !47
  %n = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %n, align 8, !dbg !47
    #dbg_declare(ptr %n, !35, !DIExpression(), !48)
  %i = alloca i64, align 8, !dbg !49
  store i64 0, ptr %i, align 8, !dbg !49, !tbaa !7
    #dbg_declare(ptr %i, !36, !DIExpression(), !50)
  %line_start = alloca i64, align 8, !dbg !51
  store i64 1, ptr %line_start, align 8, !dbg !51, !tbaa !7
    #dbg_declare(ptr %line_start, !37, !DIExpression(), !52)
  %in_basic = alloca i64, align 8, !dbg !53
  store i64 0, ptr %in_basic, align 8, !dbg !53, !tbaa !7
    #dbg_declare(ptr %in_basic, !38, !DIExpression(), !54)
  %in_raw = alloca i64, align 8, !dbg !55
  store i64 0, ptr %in_raw, align 8, !dbg !55, !tbaa !7
    #dbg_declare(ptr %in_raw, !39, !DIExpression(), !56)
  %in_line_comment = alloca i64, align 8, !dbg !57
  store i64 0, ptr %in_line_comment, align 8, !dbg !57, !tbaa !7
    #dbg_declare(ptr %in_line_comment, !40, !DIExpression(), !58)
  %block_depth = alloca i64, align 8, !dbg !59
  store i64 0, ptr %block_depth, align 8, !dbg !59, !tbaa !7
    #dbg_declare(ptr %block_depth, !41, !DIExpression(), !60)
  %escape = alloca i64, align 8, !dbg !61
  store i64 0, ptr %escape, align 8, !dbg !61, !tbaa !7
    #dbg_declare(ptr %escape, !42, !DIExpression(), !62)
  br label %while.cond, !dbg !63

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !63, !tbaa !7
  %lt = icmp slt i64 %i2, %call, !dbg !63
  %lt.i64 = zext i1 %lt to i64, !dbg !63
  %cond = trunc i64 %lt.i64 to i1, !dbg !63
  br i1 %cond, label %while.body, label %while.end, !dbg !63

while.body:                                       ; preds = %while.cond
  %text3 = load i64, ptr %text, align 8, !dbg !64, !tbaa !7
  %i4 = load i64, ptr %i, align 8, !dbg !64, !tbaa !7
  %chr = call i64 @byte_at(i64 %text3, i64 %i4), !dbg !64
  %ch = alloca i64, align 8, !dbg !64
  store i64 %chr, ptr %ch, align 8, !dbg !64
    #dbg_declare(ptr %ch, !43, !DIExpression(), !65)
  %in_line_comment5 = load i64, ptr %in_line_comment, align 8, !dbg !64, !tbaa !7
  %cond6 = trunc i64 %in_line_comment5 to i1, !dbg !64
  br i1 %cond6, label %then, label %else, !dbg !64

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !66

then:                                             ; preds = %while.body
  %eq = icmp eq i64 %chr, 10, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond7, label %then8, label %else9, !dbg !64

else:                                             ; preds = %while.body
  %block_depth12 = load i64, ptr %block_depth, align 8, !dbg !67, !tbaa !7
  %gt = icmp sgt i64 %block_depth12, 0, !dbg !67
  %gt.i64 = zext i1 %gt to i64, !dbg !67
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !67
  br i1 %cond13, label %then14, label %else15, !dbg !67

merge:                                            ; preds = %merge16, %merge10
  %ifval282 = phi i64 [ %add, %merge10 ], [ %ifval281, %merge16 ], !dbg !66
  br label %while.cond, !dbg !66

then8:                                            ; preds = %then
  store i64 0, ptr %in_line_comment, align 8, !dbg !68, !tbaa !7
  store i64 1, ptr %line_start, align 8, !dbg !69, !tbaa !7
  br label %merge10, !dbg !69

else9:                                            ; preds = %then
  br label %merge10, !dbg !69

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ 1, %then8 ], [ 0, %else9 ], !dbg !69
  %i11 = load i64, ptr %i, align 8, !dbg !67, !tbaa !7
  %add = add i64 %i11, 1, !dbg !67
  store i64 %add, ptr %i, align 8, !dbg !67, !tbaa !7
  br label %merge, !dbg !67

then14:                                           ; preds = %else
  %i17 = load i64, ptr %i, align 8, !dbg !67, !tbaa !7
  %add18 = add i64 %i17, 1, !dbg !67
  %lt19 = icmp slt i64 %add18, %call, !dbg !67
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !67
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !67
  br i1 %cond21, label %then22, label %else23, !dbg !67

else15:                                           ; preds = %else
  %in_basic84 = load i64, ptr %in_basic, align 8, !dbg !70, !tbaa !7
  %cond85 = trunc i64 %in_basic84 to i1, !dbg !70
  br i1 %cond85, label %then86, label %else87, !dbg !70

merge16:                                          ; preds = %merge88, %merge24
  %ifval281 = phi i64 [ %ifval83, %merge24 ], [ %ifval280, %merge88 ], !dbg !66
  br label %merge, !dbg !66

then22:                                           ; preds = %then14
  %eq25 = icmp eq i64 %chr, 47, !dbg !67
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !67
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !67
  br i1 %cond27, label %then28, label %else29, !dbg !67

else23:                                           ; preds = %then14
  %i81 = load i64, ptr %i, align 8, !dbg !70, !tbaa !7
  %add82 = add i64 %i81, 1, !dbg !70
  store i64 %add82, ptr %i, align 8, !dbg !70, !tbaa !7
  br label %merge24, !dbg !70

merge24:                                          ; preds = %else23, %merge30
  %ifval83 = phi i64 [ %ifval80, %merge30 ], [ %add82, %else23 ], !dbg !70
  br label %merge16, !dbg !70

then28:                                           ; preds = %then22
  %text31 = load i64, ptr %text, align 8, !dbg !67, !tbaa !7
  %i32 = load i64, ptr %i, align 8, !dbg !67, !tbaa !7
  %add33 = add i64 %i32, 1, !dbg !67
  %chr34 = call i64 @byte_at(i64 %text31, i64 %add33), !dbg !67
  %eq35 = icmp eq i64 %chr34, 42, !dbg !67
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !67
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !67
  br i1 %cond37, label %then38, label %else39, !dbg !67

else29:                                           ; preds = %then22
  %eq48 = icmp eq i64 %chr, 42, !dbg !71
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !71
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !71
  br i1 %cond50, label %then51, label %else52, !dbg !71

merge30:                                          ; preds = %merge53, %merge40
  %ifval80 = phi i64 [ %ifval47, %merge40 ], [ %ifval79, %merge53 ], !dbg !72
  br label %merge24, !dbg !72

then38:                                           ; preds = %then28
  %block_depth41 = load i64, ptr %block_depth, align 8, !dbg !73, !tbaa !7
  %add42 = add i64 %block_depth41, 1, !dbg !73
  store i64 %add42, ptr %block_depth, align 8, !dbg !73, !tbaa !7
  %i43 = load i64, ptr %i, align 8, !dbg !74, !tbaa !7
  %add44 = add i64 %i43, 2, !dbg !74
  store i64 %add44, ptr %i, align 8, !dbg !74, !tbaa !7
  br label %merge40, !dbg !74

else39:                                           ; preds = %then28
  %i45 = load i64, ptr %i, align 8, !dbg !71, !tbaa !7
  %add46 = add i64 %i45, 1, !dbg !71
  store i64 %add46, ptr %i, align 8, !dbg !71, !tbaa !7
  br label %merge40, !dbg !71

merge40:                                          ; preds = %else39, %then38
  %ifval47 = phi i64 [ %add44, %then38 ], [ %add46, %else39 ], !dbg !71
  br label %merge30, !dbg !71

then51:                                           ; preds = %else29
  %text54 = load i64, ptr %text, align 8, !dbg !71, !tbaa !7
  %i55 = load i64, ptr %i, align 8, !dbg !71, !tbaa !7
  %add56 = add i64 %i55, 1, !dbg !71
  %chr57 = call i64 @byte_at(i64 %text54, i64 %add56), !dbg !71
  %eq58 = icmp eq i64 %chr57, 47, !dbg !71
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !71
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !71
  br i1 %cond60, label %then61, label %else62, !dbg !71

else52:                                           ; preds = %else29
  %eq70 = icmp eq i64 %chr, 10, !dbg !75
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !75
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !75
  br i1 %cond72, label %then73, label %else74, !dbg !75

merge53:                                          ; preds = %merge75, %merge63
  %ifval79 = phi i64 [ %ifval69, %merge63 ], [ %add78, %merge75 ], !dbg !72
  br label %merge30, !dbg !72

then61:                                           ; preds = %then51
  %block_depth64 = load i64, ptr %block_depth, align 8, !dbg !76, !tbaa !7
  %sub = sub i64 %block_depth64, 1, !dbg !76
  store i64 %sub, ptr %block_depth, align 8, !dbg !76, !tbaa !7
  %i65 = load i64, ptr %i, align 8, !dbg !77, !tbaa !7
  %add66 = add i64 %i65, 2, !dbg !77
  store i64 %add66, ptr %i, align 8, !dbg !77, !tbaa !7
  br label %merge63, !dbg !77

else62:                                           ; preds = %then51
  %i67 = load i64, ptr %i, align 8, !dbg !75, !tbaa !7
  %add68 = add i64 %i67, 1, !dbg !75
  store i64 %add68, ptr %i, align 8, !dbg !75, !tbaa !7
  br label %merge63, !dbg !75

merge63:                                          ; preds = %else62, %then61
  %ifval69 = phi i64 [ %add66, %then61 ], [ %add68, %else62 ], !dbg !75
  br label %merge53, !dbg !75

then73:                                           ; preds = %else52
  store i64 1, ptr %line_start, align 8, !dbg !78, !tbaa !7
  br label %merge75, !dbg !78

else74:                                           ; preds = %else52
  br label %merge75, !dbg !78

merge75:                                          ; preds = %else74, %then73
  %ifval76 = phi i64 [ 1, %then73 ], [ 0, %else74 ], !dbg !78
  %i77 = load i64, ptr %i, align 8, !dbg !72, !tbaa !7
  %add78 = add i64 %i77, 1, !dbg !72
  store i64 %add78, ptr %i, align 8, !dbg !72, !tbaa !7
  br label %merge53, !dbg !72

then86:                                           ; preds = %else15
  %escape89 = load i64, ptr %escape, align 8, !dbg !70, !tbaa !7
  %cond90 = trunc i64 %escape89 to i1, !dbg !70
  br i1 %cond90, label %then91, label %else92, !dbg !70

else87:                                           ; preds = %else15
  %in_raw117 = load i64, ptr %in_raw, align 8, !dbg !79, !tbaa !7
  %cond118 = trunc i64 %in_raw117 to i1, !dbg !79
  br i1 %cond118, label %then119, label %else120, !dbg !79

merge88:                                          ; preds = %merge121, %merge93
  %ifval280 = phi i64 [ %ifval116, %merge93 ], [ %ifval279, %merge121 ], !dbg !66
  br label %merge16, !dbg !66

then91:                                           ; preds = %then86
  store i64 0, ptr %escape, align 8, !dbg !80, !tbaa !7
  %i94 = load i64, ptr %i, align 8, !dbg !81, !tbaa !7
  %add95 = add i64 %i94, 1, !dbg !81
  store i64 %add95, ptr %i, align 8, !dbg !81, !tbaa !7
  br label %merge93, !dbg !81

else92:                                           ; preds = %then86
  %eq96 = icmp eq i64 %chr, 92, !dbg !81
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !81
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !81
  br i1 %cond98, label %then99, label %else100, !dbg !81

merge93:                                          ; preds = %merge101, %then91
  %ifval116 = phi i64 [ %add95, %then91 ], [ %ifval115, %merge101 ], !dbg !79
  br label %merge88, !dbg !79

then99:                                           ; preds = %else92
  store i64 1, ptr %escape, align 8, !dbg !82, !tbaa !7
  %i102 = load i64, ptr %i, align 8, !dbg !83, !tbaa !7
  %add103 = add i64 %i102, 1, !dbg !83
  store i64 %add103, ptr %i, align 8, !dbg !83, !tbaa !7
  br label %merge101, !dbg !83

else100:                                          ; preds = %else92
  %eq104 = icmp eq i64 %chr, 34, !dbg !83
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !83
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !83
  br i1 %cond106, label %then107, label %else108, !dbg !83

merge101:                                         ; preds = %merge109, %then99
  %ifval115 = phi i64 [ %add103, %then99 ], [ %ifval114, %merge109 ], !dbg !79
  br label %merge93, !dbg !79

then107:                                          ; preds = %else100
  store i64 0, ptr %in_basic, align 8, !dbg !84, !tbaa !7
  %i110 = load i64, ptr %i, align 8, !dbg !85, !tbaa !7
  %add111 = add i64 %i110, 1, !dbg !85
  store i64 %add111, ptr %i, align 8, !dbg !85, !tbaa !7
  br label %merge109, !dbg !85

else108:                                          ; preds = %else100
  %i112 = load i64, ptr %i, align 8, !dbg !79, !tbaa !7
  %add113 = add i64 %i112, 1, !dbg !79
  store i64 %add113, ptr %i, align 8, !dbg !79, !tbaa !7
  br label %merge109, !dbg !79

merge109:                                         ; preds = %else108, %then107
  %ifval114 = phi i64 [ %add111, %then107 ], [ %add113, %else108 ], !dbg !79
  br label %merge101, !dbg !79

then119:                                          ; preds = %else87
  %eq122 = icmp eq i64 %chr, 34, !dbg !79
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !79
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !79
  br i1 %cond124, label %then125, label %else126, !dbg !79

else120:                                          ; preds = %else87
  %eq131 = icmp eq i64 %chr, 34, !dbg !86
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !86
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !86
  br i1 %cond133, label %then134, label %else135, !dbg !86

merge121:                                         ; preds = %merge136, %merge127
  %ifval279 = phi i64 [ %add130, %merge127 ], [ %ifval278, %merge136 ], !dbg !66
  br label %merge88, !dbg !66

then125:                                          ; preds = %then119
  store i64 0, ptr %in_raw, align 8, !dbg !87, !tbaa !7
  br label %merge127, !dbg !87

else126:                                          ; preds = %then119
  br label %merge127, !dbg !87

merge127:                                         ; preds = %else126, %then125
  %ifval128 = phi i64 [ 0, %then125 ], [ 0, %else126 ], !dbg !87
  %i129 = load i64, ptr %i, align 8, !dbg !86, !tbaa !7
  %add130 = add i64 %i129, 1, !dbg !86
  store i64 %add130, ptr %i, align 8, !dbg !86, !tbaa !7
  br label %merge121, !dbg !86

then134:                                          ; preds = %else120
  store i64 1, ptr %in_basic, align 8, !dbg !88, !tbaa !7
  store i64 0, ptr %line_start, align 8, !dbg !89, !tbaa !7
  %i137 = load i64, ptr %i, align 8, !dbg !90, !tbaa !7
  %add138 = add i64 %i137, 1, !dbg !90
  store i64 %add138, ptr %i, align 8, !dbg !90, !tbaa !7
  br label %merge136, !dbg !90

else135:                                          ; preds = %else120
  %eq139 = icmp eq i64 %chr, 114, !dbg !90
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !90
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !90
  br i1 %cond141, label %then142, label %else143, !dbg !90

merge136:                                         ; preds = %merge144, %then134
  %ifval278 = phi i64 [ %add138, %then134 ], [ %ifval277, %merge144 ], !dbg !66
  br label %merge121, !dbg !66

then142:                                          ; preds = %else135
  %i145 = load i64, ptr %i, align 8, !dbg !90, !tbaa !7
  %add146 = add i64 %i145, 1, !dbg !90
  %lt147 = icmp slt i64 %add146, %call, !dbg !90
  %lt.i64148 = zext i1 %lt147 to i64, !dbg !90
  %cond149 = trunc i64 %lt.i64148 to i1, !dbg !90
  br i1 %cond149, label %then150, label %else151, !dbg !90

else143:                                          ; preds = %else135
  %eq171 = icmp eq i64 %chr, 47, !dbg !91
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !91
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !91
  br i1 %cond173, label %then174, label %else175, !dbg !91

merge144:                                         ; preds = %merge176, %merge152
  %ifval277 = phi i64 [ %ifval170, %merge152 ], [ %ifval276, %merge176 ], !dbg !66
  br label %merge136, !dbg !66

then150:                                          ; preds = %then142
  %text153 = load i64, ptr %text, align 8, !dbg !90, !tbaa !7
  %i154 = load i64, ptr %i, align 8, !dbg !90, !tbaa !7
  %add155 = add i64 %i154, 1, !dbg !90
  %chr156 = call i64 @byte_at(i64 %text153, i64 %add155), !dbg !90
  %eq157 = icmp eq i64 %chr156, 34, !dbg !90
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !90
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !90
  br i1 %cond159, label %then160, label %else161, !dbg !90

else151:                                          ; preds = %then142
  %i168 = load i64, ptr %i, align 8, !dbg !91, !tbaa !7
  %add169 = add i64 %i168, 1, !dbg !91
  store i64 %add169, ptr %i, align 8, !dbg !91, !tbaa !7
  br label %merge152, !dbg !91

merge152:                                         ; preds = %else151, %merge162
  %ifval170 = phi i64 [ %ifval167, %merge162 ], [ %add169, %else151 ], !dbg !91
  br label %merge144, !dbg !91

then160:                                          ; preds = %then150
  store i64 1, ptr %in_raw, align 8, !dbg !92, !tbaa !7
  store i64 0, ptr %line_start, align 8, !dbg !93, !tbaa !7
  %i163 = load i64, ptr %i, align 8, !dbg !94, !tbaa !7
  %add164 = add i64 %i163, 2, !dbg !94
  store i64 %add164, ptr %i, align 8, !dbg !94, !tbaa !7
  br label %merge162, !dbg !94

else161:                                          ; preds = %then150
  store i64 0, ptr %line_start, align 8, !dbg !95, !tbaa !7
  %i165 = load i64, ptr %i, align 8, !dbg !96, !tbaa !7
  %add166 = add i64 %i165, 1, !dbg !96
  store i64 %add166, ptr %i, align 8, !dbg !96, !tbaa !7
  br label %merge162, !dbg !96

merge162:                                         ; preds = %else161, %then160
  %ifval167 = phi i64 [ %add164, %then160 ], [ %add166, %else161 ], !dbg !96
  br label %merge152, !dbg !96

then174:                                          ; preds = %else143
  %i177 = load i64, ptr %i, align 8, !dbg !91, !tbaa !7
  %add178 = add i64 %i177, 1, !dbg !91
  %lt179 = icmp slt i64 %add178, %call, !dbg !91
  %lt.i64180 = zext i1 %lt179 to i64, !dbg !91
  %cond181 = trunc i64 %lt.i64180 to i1, !dbg !91
  br i1 %cond181, label %then182, label %else183, !dbg !91

else175:                                          ; preds = %else143
  %eq216 = icmp eq i64 %chr, 10, !dbg !97
  %eq.i64217 = zext i1 %eq216 to i64, !dbg !97
  %cond218 = trunc i64 %eq.i64217 to i1, !dbg !97
  br i1 %cond218, label %then219, label %else220, !dbg !97

merge176:                                         ; preds = %merge221, %merge184
  %ifval276 = phi i64 [ %ifval215, %merge184 ], [ %ifval275, %merge221 ], !dbg !66
  br label %merge144, !dbg !66

then182:                                          ; preds = %then174
  %text185 = load i64, ptr %text, align 8, !dbg !91, !tbaa !7
  %i186 = load i64, ptr %i, align 8, !dbg !91, !tbaa !7
  %add187 = add i64 %i186, 1, !dbg !91
  %chr188 = call i64 @byte_at(i64 %text185, i64 %add187), !dbg !91
  %eq189 = icmp eq i64 %chr188, 47, !dbg !91
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !91
  %cond191 = trunc i64 %eq.i64190 to i1, !dbg !91
  br i1 %cond191, label %then192, label %else193, !dbg !91

else183:                                          ; preds = %then174
  %i213 = load i64, ptr %i, align 8, !dbg !97, !tbaa !7
  %add214 = add i64 %i213, 1, !dbg !97
  store i64 %add214, ptr %i, align 8, !dbg !97, !tbaa !7
  br label %merge184, !dbg !97

merge184:                                         ; preds = %else183, %merge194
  %ifval215 = phi i64 [ %ifval212, %merge194 ], [ %add214, %else183 ], !dbg !97
  br label %merge176, !dbg !97

then192:                                          ; preds = %then182
  store i64 1, ptr %in_line_comment, align 8, !dbg !98, !tbaa !7
  %i195 = load i64, ptr %i, align 8, !dbg !99, !tbaa !7
  %add196 = add i64 %i195, 2, !dbg !99
  store i64 %add196, ptr %i, align 8, !dbg !99, !tbaa !7
  br label %merge194, !dbg !99

else193:                                          ; preds = %then182
  %text197 = load i64, ptr %text, align 8, !dbg !99, !tbaa !7
  %i198 = load i64, ptr %i, align 8, !dbg !99, !tbaa !7
  %add199 = add i64 %i198, 1, !dbg !99
  %chr200 = call i64 @byte_at(i64 %text197, i64 %add199), !dbg !99
  %eq201 = icmp eq i64 %chr200, 42, !dbg !99
  %eq.i64202 = zext i1 %eq201 to i64, !dbg !99
  %cond203 = trunc i64 %eq.i64202 to i1, !dbg !99
  br i1 %cond203, label %then204, label %else205, !dbg !99

merge194:                                         ; preds = %merge206, %then192
  %ifval212 = phi i64 [ %add196, %then192 ], [ %ifval211, %merge206 ], !dbg !100
  br label %merge184, !dbg !100

then204:                                          ; preds = %else193
  store i64 1, ptr %block_depth, align 8, !dbg !101, !tbaa !7
  %i207 = load i64, ptr %i, align 8, !dbg !102, !tbaa !7
  %add208 = add i64 %i207, 2, !dbg !102
  store i64 %add208, ptr %i, align 8, !dbg !102, !tbaa !7
  br label %merge206, !dbg !102

else205:                                          ; preds = %else193
  store i64 0, ptr %line_start, align 8, !dbg !103, !tbaa !7
  %i209 = load i64, ptr %i, align 8, !dbg !100, !tbaa !7
  %add210 = add i64 %i209, 1, !dbg !100
  store i64 %add210, ptr %i, align 8, !dbg !100, !tbaa !7
  br label %merge206, !dbg !100

merge206:                                         ; preds = %else205, %then204
  %ifval211 = phi i64 [ %add208, %then204 ], [ %add210, %else205 ], !dbg !100
  br label %merge194, !dbg !100

then219:                                          ; preds = %else175
  store i64 1, ptr %line_start, align 8, !dbg !104, !tbaa !7
  %i222 = load i64, ptr %i, align 8, !dbg !105, !tbaa !7
  %add223 = add i64 %i222, 1, !dbg !105
  store i64 %add223, ptr %i, align 8, !dbg !105, !tbaa !7
  br label %merge221, !dbg !105

else220:                                          ; preds = %else175
  %eq224 = icmp eq i64 %chr, 32, !dbg !105
  %eq.i64225 = zext i1 %eq224 to i64, !dbg !105
  %or.l = trunc i64 %eq.i64225 to i1, !dbg !105
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !105

merge221:                                         ; preds = %merge231, %then219
  %ifval275 = phi i64 [ %add223, %then219 ], [ %ifval274, %merge231 ], !dbg !66
  br label %merge176, !dbg !66

or.rhs:                                           ; preds = %else220
  %eq226 = icmp eq i64 %chr, 9, !dbg !105
  %eq.i64227 = zext i1 %eq226 to i64, !dbg !105
  br label %or.merge, !dbg !105

or.merge:                                         ; preds = %or.rhs, %else220
  %or = phi i64 [ 1, %else220 ], [ %eq.i64227, %or.rhs ], !dbg !105
  %cond228 = trunc i64 %or to i1, !dbg !105
  br i1 %cond228, label %then229, label %else230, !dbg !105

then229:                                          ; preds = %or.merge
  %i232 = load i64, ptr %i, align 8, !dbg !106, !tbaa !7
  %add233 = add i64 %i232, 1, !dbg !106
  store i64 %add233, ptr %i, align 8, !dbg !106, !tbaa !7
  br label %merge231, !dbg !106

else230:                                          ; preds = %or.merge
  %line_start234 = load i64, ptr %line_start, align 8, !dbg !106, !tbaa !7
  %and.l = trunc i64 %line_start234 to i1, !dbg !106
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !106

merge231:                                         ; preds = %merge241, %then229
  %ifval274 = phi i64 [ %add233, %then229 ], [ %ifval273, %merge241 ], !dbg !66
  br label %merge221, !dbg !66

and.rhs:                                          ; preds = %else230
  %text235 = load i64, ptr %text, align 8, !dbg !106, !tbaa !7
  %i236 = load i64, ptr %i, align 8, !dbg !106, !tbaa !7
  %call237 = call i64 @is_use_keyword_at(i64 %text235, i64 %i236), !dbg !106
  %and.r = trunc i64 %call237 to i1, !dbg !106
  br label %and.merge, !dbg !106

and.merge:                                        ; preds = %and.rhs, %else230
  %and = phi i64 [ 0, %else230 ], [ %call237, %and.rhs ], !dbg !106
  %cond238 = trunc i64 %and to i1, !dbg !106
  br i1 %cond238, label %then239, label %else240, !dbg !106

then239:                                          ; preds = %and.merge
  %i242 = load i64, ptr %i, align 8, !dbg !107, !tbaa !7
  %add243 = add i64 %i242, 4, !dbg !107
  %after = alloca i64, align 8, !dbg !107
  store i64 %add243, ptr %after, align 8, !dbg !107
    #dbg_declare(ptr %after, !44, !DIExpression(), !108)
  %text244 = load i64, ptr %text, align 8, !dbg !109, !tbaa !7
  %call245 = call i64 @path_end(i64 %text244, i64 %add243), !dbg !109
  %end = alloca i64, align 8, !dbg !109
  store i64 %call245, ptr %end, align 8, !dbg !109
    #dbg_declare(ptr %end, !45, !DIExpression(), !110)
  %gt246 = icmp sgt i64 %call245, %add243, !dbg !109
  %gt.i64247 = zext i1 %gt246 to i64, !dbg !109
  %cond248 = trunc i64 %gt.i64247 to i1, !dbg !109
  br i1 %cond248, label %then249, label %else250, !dbg !109

else240:                                          ; preds = %and.merge
  store i64 0, ptr %line_start, align 8, !dbg !111, !tbaa !7
  %i271 = load i64, ptr %i, align 8, !dbg !66, !tbaa !7
  %add272 = add i64 %i271, 1, !dbg !66
  store i64 %add272, ptr %i, align 8, !dbg !66, !tbaa !7
  br label %merge241, !dbg !66

merge241:                                         ; preds = %else240, %merge251
  %ifval273 = phi i64 [ 0, %merge251 ], [ %add272, %else240 ], !dbg !66
  br label %merge231, !dbg !66

then249:                                          ; preds = %then239
  %text252 = load i64, ptr %text, align 8, !dbg !112, !tbaa !7
  %call253 = call i64 @slice(i64 %text252, i64 %add243, i64 %call245), !dbg !112
  %path = alloca i64, align 8, !dbg !112
  store i64 %call253, ptr %path, align 8, !dbg !112
    #dbg_declare(ptr %path, !46, !DIExpression(), !113)
  %call254 = call i64 @len(i64 %call253), !dbg !112
  %gt255 = icmp sgt i64 %call254, 0, !dbg !112
  %gt.i64256 = zext i1 %gt255 to i64, !dbg !112
  %cond257 = trunc i64 %gt.i64256 to i1, !dbg !112
  br i1 %cond257, label %then258, label %else259, !dbg !112

else250:                                          ; preds = %then239
  br label %merge251, !dbg !112

merge251:                                         ; preds = %else250, %merge260
  %ifval270 = phi i64 [ %ifval269, %merge260 ], [ 0, %else250 ], !dbg !112
  store i64 %call245, ptr %i, align 8, !dbg !114, !tbaa !7
  store i64 0, ptr %line_start, align 8, !dbg !115, !tbaa !7
  br label %merge241, !dbg !115

then258:                                          ; preds = %then249
  %out261 = load i64, ptr %out, align 8, !dbg !112, !tbaa !7
  %call262 = call i64 @list_has(i64 %out261, i64 %call253), !dbg !112
  %not.cmp = icmp eq i64 %call262, 0, !dbg !112
  %not = zext i1 %not.cmp to i64, !dbg !112
  %cond263 = trunc i64 %not to i1, !dbg !112
  br i1 %cond263, label %then264, label %else265, !dbg !112

else259:                                          ; preds = %then249
  br label %merge260, !dbg !112

merge260:                                         ; preds = %else259, %merge266
  %ifval269 = phi i64 [ %ifval268, %merge266 ], [ 0, %else259 ], !dbg !112
  br label %merge251, !dbg !112

then264:                                          ; preds = %then258
  %out267 = load i64, ptr %out, align 8, !dbg !112, !tbaa !7
  %2 = call i64 @__typed_list_push_8(i64 %out267, i64 %call253), !dbg !112
  br label %merge266, !dbg !112

else265:                                          ; preds = %then258
  br label %merge266, !dbg !112

merge266:                                         ; preds = %else265, %then264
  %ifval268 = phi i64 [ %2, %then264 ], [ 0, %else265 ], !dbg !112
  br label %merge260, !dbg !112
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @is_use_keyword_at(i64 %0, i64 %1) !dbg !116 {
entry:
  %text = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %text, align 8, !dbg !119
  %p = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %p, align 8, !dbg !119
  %p1 = load i64, ptr %p, align 8, !dbg !119, !tbaa !7
  %add = add i64 %p1, 4, !dbg !119
  %text2 = load i64, ptr %text, align 8, !dbg !119, !tbaa !7
  %call = call i64 @len(i64 %text2), !dbg !119
  %gt = icmp sgt i64 %add, %call, !dbg !119
  %gt.i64 = zext i1 %gt to i64, !dbg !119
  %cond = trunc i64 %gt.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  ret i64 0, !dbg !123

else:                                             ; preds = %entry
  br label %merge, !dbg !123

merge:                                            ; preds = %else
  %text3 = load i64, ptr %text, align 8, !dbg !123, !tbaa !7
  %p4 = load i64, ptr %p, align 8, !dbg !123, !tbaa !7
  %chr = call i64 @byte_at(i64 %text3, i64 %p4), !dbg !123
  %ne = icmp ne i64 %chr, 117, !dbg !123
  %ne.i64 = zext i1 %ne to i64, !dbg !123
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !123
  br i1 %cond5, label %then6, label %else7, !dbg !123

then6:                                            ; preds = %merge
  ret i64 0, !dbg !124

else7:                                            ; preds = %merge
  br label %merge8, !dbg !124

merge8:                                           ; preds = %else7
  %text9 = load i64, ptr %text, align 8, !dbg !124, !tbaa !7
  %p10 = load i64, ptr %p, align 8, !dbg !124, !tbaa !7
  %add11 = add i64 %p10, 1, !dbg !124
  %chr12 = call i64 @byte_at(i64 %text9, i64 %add11), !dbg !124
  %ne13 = icmp ne i64 %chr12, 115, !dbg !124
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !124
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !124
  br i1 %cond15, label %then16, label %else17, !dbg !124

then16:                                           ; preds = %merge8
  ret i64 0, !dbg !125

else17:                                           ; preds = %merge8
  br label %merge18, !dbg !125

merge18:                                          ; preds = %else17
  %text19 = load i64, ptr %text, align 8, !dbg !125, !tbaa !7
  %p20 = load i64, ptr %p, align 8, !dbg !125, !tbaa !7
  %add21 = add i64 %p20, 2, !dbg !125
  %chr22 = call i64 @byte_at(i64 %text19, i64 %add21), !dbg !125
  %ne23 = icmp ne i64 %chr22, 101, !dbg !125
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !125
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !125
  br i1 %cond25, label %then26, label %else27, !dbg !125

then26:                                           ; preds = %merge18
  ret i64 0, !dbg !126

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !126

merge28:                                          ; preds = %else27
  %text29 = load i64, ptr %text, align 8, !dbg !126, !tbaa !7
  %p30 = load i64, ptr %p, align 8, !dbg !126, !tbaa !7
  %add31 = add i64 %p30, 3, !dbg !126
  %chr32 = call i64 @byte_at(i64 %text29, i64 %add31), !dbg !126
  %ne33 = icmp ne i64 %chr32, 32, !dbg !126
  %ne.i6434 = zext i1 %ne33 to i64, !dbg !126
  %cond35 = trunc i64 %ne.i6434 to i1, !dbg !126
  br i1 %cond35, label %then36, label %else37, !dbg !126

then36:                                           ; preds = %merge28
  ret i64 0, !dbg !127

else37:                                           ; preds = %merge28
  br label %merge38, !dbg !127

merge38:                                          ; preds = %else37
  %p39 = load i64, ptr %p, align 8, !dbg !127, !tbaa !7
  %add40 = add i64 %p39, 4, !dbg !127
  %text41 = load i64, ptr %text, align 8, !dbg !127, !tbaa !7
  %call42 = call i64 @len(i64 %text41), !dbg !127
  %ge = icmp sge i64 %add40, %call42, !dbg !127
  %ge.i64 = zext i1 %ge to i64, !dbg !127
  %cond43 = trunc i64 %ge.i64 to i1, !dbg !127
  br i1 %cond43, label %then44, label %else45, !dbg !127

then44:                                           ; preds = %merge38
  ret i64 0, !dbg !128

else45:                                           ; preds = %merge38
  br label %merge46, !dbg !128

merge46:                                          ; preds = %else45
  %text47 = load i64, ptr %text, align 8, !dbg !129, !tbaa !7
  %p48 = load i64, ptr %p, align 8, !dbg !129, !tbaa !7
  %add49 = add i64 %p48, 4, !dbg !129
  %chr50 = call i64 @byte_at(i64 %text47, i64 %add49), !dbg !129
  %c = alloca i64, align 8, !dbg !129
  store i64 %chr50, ptr %c, align 8, !dbg !129
    #dbg_declare(ptr %c, !118, !DIExpression(), !130)
  %call51 = call i64 @is_path_char(i64 %chr50), !dbg !129
  %cond52 = trunc i64 %call51 to i1, !dbg !129
  br i1 %cond52, label %then53, label %else54, !dbg !129

then53:                                           ; preds = %merge46
  ret i64 1, !dbg !131

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !131

merge55:                                          ; preds = %else54
  ret i64 0, !dbg !132
}

define internal i64 @path_end(i64 %0, i64 %1) !dbg !133 {
entry:
  %text = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %text, align 8, !dbg !136
  %start = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %start, align 8, !dbg !136
  %i = alloca i64, align 8, !dbg !138
  %start1 = load i64, ptr %start, align 8, !dbg !138, !tbaa !7
  store i64 %start1, ptr %i, align 8, !dbg !138, !tbaa !7
    #dbg_declare(ptr %i, !135, !DIExpression(), !139)
  br label %while.cond, !dbg !140

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !140, !tbaa !7
  %text3 = load i64, ptr %text, align 8, !dbg !140, !tbaa !7
  %call = call i64 @len(i64 %text3), !dbg !140
  %lt = icmp slt i64 %i2, %call, !dbg !140
  %lt.i64 = zext i1 %lt to i64, !dbg !140
  %cond = trunc i64 %lt.i64 to i1, !dbg !140
  br i1 %cond, label %while.body, label %while.end, !dbg !140

while.body:                                       ; preds = %while.cond
  %text4 = load i64, ptr %text, align 8, !dbg !140, !tbaa !7
  %i5 = load i64, ptr %i, align 8, !dbg !140, !tbaa !7
  %chr = call i64 @byte_at(i64 %text4, i64 %i5), !dbg !140
  %call6 = call i64 @is_path_char(i64 %chr), !dbg !140
  %cond7 = trunc i64 %call6 to i1, !dbg !140
  br i1 %cond7, label %then, label %else, !dbg !140

while.end:                                        ; preds = %while.cond
  %i10 = load i64, ptr %i, align 8, !dbg !141, !tbaa !7
  ret i64 %i10, !dbg !141

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !142, !tbaa !7
  %add = add i64 %i8, 1, !dbg !142
  store i64 %add, ptr %i, align 8, !dbg !142, !tbaa !7
  br label %merge, !dbg !142

else:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !143, !tbaa !7
  ret i64 %i9, !dbg !143

merge:                                            ; preds = %then
  br label %while.cond, !dbg !143
}

declare i64 @slice(i64, i64, i64)

define internal i64 @list_has(i64 %0, i64 %1) !dbg !120 {
entry:
  %xs = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %xs, align 8, !dbg !66
  %v = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %v, align 8, !dbg !66
  %i = alloca i64, align 8, !dbg !144
  store i64 0, ptr %i, align 8, !dbg !144, !tbaa !7
    #dbg_declare(ptr %i, !122, !DIExpression(), !145)
  br label %while.cond, !dbg !146

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !146, !tbaa !7
  %xs2 = load i64, ptr %xs, align 8, !dbg !146, !tbaa !7
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !146
  %lt = icmp slt i64 %i1, %tlen, !dbg !146
  %lt.i64 = zext i1 %lt to i64, !dbg !146
  %cond = trunc i64 %lt.i64 to i1, !dbg !146
  br i1 %cond, label %while.body, label %while.end, !dbg !146

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !146, !tbaa !7
  %i4 = load i64, ptr %i, align 8, !dbg !146, !tbaa !7
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !146
  %v5 = load i64, ptr %v, align 8, !dbg !146, !tbaa !7
  %streq = call i64 @str_eq(i64 %tget, i64 %v5), !dbg !146
  %cond6 = trunc i64 %streq to i1, !dbg !146
  br i1 %cond6, label %then, label %else, !dbg !146

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !119

then:                                             ; preds = %while.body
  ret i64 1, !dbg !147

else:                                             ; preds = %while.body
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !148, !tbaa !7
  %add = add i64 %i7, 1, !dbg !148
  store i64 %add, ptr %i, align 8, !dbg !148, !tbaa !7
  br label %while.cond, !dbg !148
}

declare i64 @__typed_list_push_8(i64, i64)

define internal i64 @is_path_char(i64 %0) !dbg !137 {
entry:
  %b = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %b, align 8, !dbg !132
  %b1 = load i64, ptr %b, align 8, !dbg !132, !tbaa !7
  %ge = icmp sge i64 %b1, 48, !dbg !132
  %ge.i64 = zext i1 %ge to i64, !dbg !132
  %cond = trunc i64 %ge.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !132, !tbaa !7
  %le = icmp sle i64 %b2, 57, !dbg !132
  %le.i64 = zext i1 %le to i64, !dbg !132
  %cond3 = trunc i64 %le.i64 to i1, !dbg !132
  br i1 %cond3, label %then4, label %else5, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !149
  %b7 = load i64, ptr %b, align 8, !dbg !149, !tbaa !7
  %ge8 = icmp sge i64 %b7, 65, !dbg !149
  %ge.i649 = zext i1 %ge8 to i64, !dbg !149
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !149
  br i1 %cond10, label %then11, label %else12, !dbg !149

then4:                                            ; preds = %then
  ret i64 1, !dbg !149

else5:                                            ; preds = %then
  br label %merge6, !dbg !149

merge6:                                           ; preds = %else5
  br label %merge, !dbg !149

then11:                                           ; preds = %merge
  %b14 = load i64, ptr %b, align 8, !dbg !149, !tbaa !7
  %le15 = icmp sle i64 %b14, 90, !dbg !149
  %le.i6416 = zext i1 %le15 to i64, !dbg !149
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !149
  br i1 %cond17, label %then18, label %else19, !dbg !149

else12:                                           ; preds = %merge
  br label %merge13, !dbg !150

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !150
  %b22 = load i64, ptr %b, align 8, !dbg !150, !tbaa !7
  %ge23 = icmp sge i64 %b22, 97, !dbg !150
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !150
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !150
  br i1 %cond25, label %then26, label %else27, !dbg !150

then18:                                           ; preds = %then11
  ret i64 1, !dbg !150

else19:                                           ; preds = %then11
  br label %merge20, !dbg !150

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !150

then26:                                           ; preds = %merge13
  %b29 = load i64, ptr %b, align 8, !dbg !150, !tbaa !7
  %le30 = icmp sle i64 %b29, 122, !dbg !150
  %le.i6431 = zext i1 %le30 to i64, !dbg !150
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !150
  br i1 %cond32, label %then33, label %else34, !dbg !150

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !151

merge28:                                          ; preds = %else27, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else27 ], !dbg !151
  %b37 = load i64, ptr %b, align 8, !dbg !151, !tbaa !7
  %eq = icmp eq i64 %b37, 95, !dbg !151
  %eq.i64 = zext i1 %eq to i64, !dbg !151
  %cond38 = trunc i64 %eq.i64 to i1, !dbg !151
  br i1 %cond38, label %then39, label %else40, !dbg !151

then33:                                           ; preds = %then26
  ret i64 1, !dbg !151

else34:                                           ; preds = %then26
  br label %merge35, !dbg !151

merge35:                                          ; preds = %else34
  br label %merge28, !dbg !151

then39:                                           ; preds = %merge28
  ret i64 1, !dbg !152

else40:                                           ; preds = %merge28
  br label %merge41, !dbg !152

merge41:                                          ; preds = %else40
  %b42 = load i64, ptr %b, align 8, !dbg !152, !tbaa !7
  %eq43 = icmp eq i64 %b42, 46, !dbg !152
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !152
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !152
  br i1 %cond45, label %then46, label %else47, !dbg !152

then46:                                           ; preds = %merge41
  ret i64 1, !dbg !153

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !153

merge48:                                          ; preds = %else47
  ret i64 0, !dbg !136
}

define internal i64 @scan_relative_entry(i64 %0, i64 %1) !dbg !154 {
entry:
  %root = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %root, align 8, !dbg !141
  %path = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %path, align 8, !dbg !141
  %path1 = load i64, ptr %path, align 8, !dbg !141, !tbaa !7
  %call = call i64 @len(i64 %path1), !dbg !141
  %root2 = load i64, ptr %root, align 8, !dbg !141, !tbaa !7
  %call3 = call i64 @len(i64 %root2), !dbg !141
  %le = icmp sle i64 %call, %call3, !dbg !141
  %le.i64 = zext i1 %le to i64, !dbg !141
  %cond = trunc i64 %le.i64 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %path4 = load i64, ptr %path, align 8, !dbg !155, !tbaa !7
  %root5 = load i64, ptr %root, align 8, !dbg !155, !tbaa !7
  %call6 = call i64 @len(i64 %root5), !dbg !155
  %call7 = call i64 @slice(i64 %path4, i64 0, i64 %call6), !dbg !155
  %root8 = load i64, ptr %root, align 8, !dbg !155, !tbaa !7
  %streq = call i64 @str_eq(i64 %call7, i64 %root8), !dbg !155
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !155
  %strne = zext i1 %strne.cmp to i64, !dbg !155
  %cond9 = trunc i64 %strne to i1, !dbg !155
  br i1 %cond9, label %then10, label %else11, !dbg !155

then10:                                           ; preds = %merge
  %path13 = load i64, ptr %path, align 8, !dbg !156, !tbaa !7
  ret i64 %path13, !dbg !156

else11:                                           ; preds = %merge
  br label %merge12, !dbg !156

merge12:                                          ; preds = %else11
  %path14 = load i64, ptr %path, align 8, !dbg !156, !tbaa !7
  %root15 = load i64, ptr %root, align 8, !dbg !156, !tbaa !7
  %call16 = call i64 @len(i64 %root15), !dbg !156
  %chr = call i64 @byte_at(i64 %path14, i64 %call16), !dbg !156
  %eq = icmp eq i64 %chr, 47, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond17, label %then18, label %else19, !dbg !156

then18:                                           ; preds = %merge12
  %path21 = load i64, ptr %path, align 8, !dbg !157, !tbaa !7
  %root22 = load i64, ptr %root, align 8, !dbg !157, !tbaa !7
  %call23 = call i64 @len(i64 %root22), !dbg !157
  %add = add i64 %call23, 1, !dbg !157
  %path24 = load i64, ptr %path, align 8, !dbg !157, !tbaa !7
  %call25 = call i64 @len(i64 %path24), !dbg !157
  %call26 = call i64 @slice(i64 %path21, i64 %add, i64 %call25), !dbg !157
  ret i64 %call26, !dbg !157

else19:                                           ; preds = %merge12
  br label %merge20, !dbg !157

merge20:                                          ; preds = %else19
  %path27 = load i64, ptr %path, align 8, !dbg !158, !tbaa !7
  %root28 = load i64, ptr %root, align 8, !dbg !158, !tbaa !7
  %call29 = call i64 @len(i64 %root28), !dbg !158
  %path30 = load i64, ptr %path, align 8, !dbg !158, !tbaa !7
  %call31 = call i64 @len(i64 %path30), !dbg !158
  %call32 = call i64 @slice(i64 %path27, i64 %call29, i64 %call31), !dbg !158
  ret i64 %call32, !dbg !158
}

define internal i64 @scan_starts_with(i64 %0, i64 %1) !dbg !159 {
entry:
  %text = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %text, align 8, !dbg !158
  %prefix = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %prefix, align 8, !dbg !158
  %text1 = load i64, ptr %text, align 8, !dbg !158, !tbaa !7
  %call = call i64 @len(i64 %text1), !dbg !158
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !158, !tbaa !7
  %call3 = call i64 @len(i64 %prefix2), !dbg !158
  %lt = icmp slt i64 %call, %call3, !dbg !158
  %lt.i64 = zext i1 %lt to i64, !dbg !158
  %cond = trunc i64 %lt.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  ret i64 0, !dbg !160

else:                                             ; preds = %entry
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %text4 = load i64, ptr %text, align 8, !dbg !161, !tbaa !7
  %prefix5 = load i64, ptr %prefix, align 8, !dbg !161, !tbaa !7
  %call6 = call i64 @len(i64 %prefix5), !dbg !161
  %call7 = call i64 @slice(i64 %text4, i64 0, i64 %call6), !dbg !161
  %prefix8 = load i64, ptr %prefix, align 8, !dbg !161, !tbaa !7
  %streq = call i64 @str_eq(i64 %call7, i64 %prefix8), !dbg !161
  ret i64 %streq, !dbg !161
}

define internal i64 @scan_should_skip_rel(i64 %0) !dbg !162 {
entry:
  %rel = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %rel, align 8, !dbg !161
  %start = alloca i64, align 8, !dbg !168
  store i64 0, ptr %start, align 8, !dbg !168, !tbaa !7
    #dbg_declare(ptr %start, !164, !DIExpression(), !169)
  br label %while.cond, !dbg !170

while.cond:                                       ; preds = %merge84, %entry
  %start1 = load i64, ptr %start, align 8, !dbg !170, !tbaa !7
  %rel2 = load i64, ptr %rel, align 8, !dbg !170, !tbaa !7
  %call = call i64 @len(i64 %rel2), !dbg !170
  %le = icmp sle i64 %start1, %call, !dbg !170
  %le.i64 = zext i1 %le to i64, !dbg !170
  %cond = trunc i64 %le.i64 to i1, !dbg !170
  br i1 %cond, label %while.body, label %while.end, !dbg !170

while.body:                                       ; preds = %while.cond
  %end = alloca i64, align 8, !dbg !171
  %start3 = load i64, ptr %start, align 8, !dbg !171, !tbaa !7
  store i64 %start3, ptr %end, align 8, !dbg !171, !tbaa !7
    #dbg_declare(ptr %end, !165, !DIExpression(), !172)
  br label %while.cond4, !dbg !173

while.end:                                        ; preds = %then82, %while.cond
  ret i64 0, !dbg !174

while.cond4:                                      ; preds = %merge, %while.body
  %end7 = load i64, ptr %end, align 8, !dbg !173, !tbaa !7
  %rel8 = load i64, ptr %rel, align 8, !dbg !173, !tbaa !7
  %call9 = call i64 @len(i64 %rel8), !dbg !173
  %lt = icmp slt i64 %end7, %call9, !dbg !173
  %lt.i64 = zext i1 %lt to i64, !dbg !173
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !173
  br i1 %cond10, label %while.body5, label %while.end6, !dbg !173

while.body5:                                      ; preds = %while.cond4
  %rel11 = load i64, ptr %rel, align 8, !dbg !173, !tbaa !7
  %end12 = load i64, ptr %end, align 8, !dbg !173, !tbaa !7
  %chr = call i64 @byte_at(i64 %rel11, i64 %end12), !dbg !173
  %eq = icmp eq i64 %chr, 47, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %cond13, label %then, label %else, !dbg !173

while.end6:                                       ; preds = %then, %while.cond4
  %rel15 = load i64, ptr %rel, align 8, !dbg !175, !tbaa !7
  %start16 = load i64, ptr %start, align 8, !dbg !175, !tbaa !7
  %end17 = load i64, ptr %end, align 8, !dbg !175, !tbaa !7
  %call18 = call i64 @slice(i64 %rel15, i64 %start16, i64 %end17), !dbg !175
  %seg = alloca i64, align 8, !dbg !175
  store i64 %call18, ptr %seg, align 8, !dbg !175
    #dbg_declare(ptr %seg, !166, !DIExpression(), !176)
  %end19 = load i64, ptr %end, align 8, !dbg !177, !tbaa !7
  %rel20 = load i64, ptr %rel, align 8, !dbg !177, !tbaa !7
  %call21 = call i64 @len(i64 %rel20), !dbg !177
  %eq22 = icmp eq i64 %end19, %call21, !dbg !177
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !177
  %is_last = alloca i64, align 8, !dbg !177
  store i64 %eq.i6423, ptr %is_last, align 8, !dbg !177
    #dbg_declare(ptr %is_last, !167, !DIExpression(), !178)
  %not.cmp = icmp eq i64 %eq.i6423, 0, !dbg !177
  %not = zext i1 %not.cmp to i64, !dbg !177
  %and.l = trunc i64 %not to i1, !dbg !177
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !177

then:                                             ; preds = %while.body5
  br label %while.end6, !dbg !179

else:                                             ; preds = %while.body5
  br label %merge, !dbg !179

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !179
  %end14 = load i64, ptr %end, align 8, !dbg !180, !tbaa !7
  %add = add i64 %end14, 1, !dbg !180
  store i64 %add, ptr %end, align 8, !dbg !180, !tbaa !7
  br label %while.cond4, !dbg !180

post.break:                                       ; No predecessors!
  br label %merge, !dbg !179

and.rhs:                                          ; preds = %while.end6
  %streq = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !177
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !177
  %strne = zext i1 %strne.cmp to i64, !dbg !177
  %and.r = trunc i64 %strne to i1, !dbg !177
  br label %and.merge, !dbg !177

and.merge:                                        ; preds = %and.rhs, %while.end6
  %and = phi i64 [ 0, %while.end6 ], [ %strne, %and.rhs ], !dbg !177
  %and.l24 = trunc i64 %and to i1, !dbg !177
  br i1 %and.l24, label %and.rhs25, label %and.merge26, !dbg !177

and.rhs25:                                        ; preds = %and.merge
  %streq27 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !177
  %strne.cmp28 = icmp eq i64 %streq27, 0, !dbg !177
  %strne29 = zext i1 %strne.cmp28 to i64, !dbg !177
  %and.r30 = trunc i64 %strne29 to i1, !dbg !177
  br label %and.merge26, !dbg !177

and.merge26:                                      ; preds = %and.rhs25, %and.merge
  %and31 = phi i64 [ 0, %and.merge ], [ %strne29, %and.rhs25 ], !dbg !177
  %cond32 = trunc i64 %and31 to i1, !dbg !177
  br i1 %cond32, label %then33, label %else34, !dbg !177

then33:                                           ; preds = %and.merge26
  %streq36 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !177
  %or.l = trunc i64 %streq36 to i1, !dbg !177
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !177

else34:                                           ; preds = %and.merge26
  br label %merge35, !dbg !181

merge35:                                          ; preds = %else34, %merge79
  %ifval80 = phi i64 [ 0, %merge79 ], [ 0, %else34 ], !dbg !181
  %cond81 = trunc i64 %eq.i6423 to i1, !dbg !181
  br i1 %cond81, label %then82, label %else83, !dbg !181

or.rhs:                                           ; preds = %then33
  %streq37 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !177
  br label %or.merge, !dbg !177

or.merge:                                         ; preds = %or.rhs, %then33
  %or = phi i64 [ 1, %then33 ], [ %streq37, %or.rhs ], !dbg !177
  %or.l38 = trunc i64 %or to i1, !dbg !177
  br i1 %or.l38, label %or.merge40, label %or.rhs39, !dbg !177

or.rhs39:                                         ; preds = %or.merge
  %streq41 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !177
  br label %or.merge40, !dbg !177

or.merge40:                                       ; preds = %or.rhs39, %or.merge
  %or42 = phi i64 [ 1, %or.merge ], [ %streq41, %or.rhs39 ], !dbg !177
  %cond43 = trunc i64 %or42 to i1, !dbg !177
  br i1 %cond43, label %then44, label %else45, !dbg !177

then44:                                           ; preds = %or.merge40
  ret i64 1, !dbg !182

else45:                                           ; preds = %or.merge40
  br label %merge46, !dbg !182

merge46:                                          ; preds = %else45
  %streq47 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !182
  %or.l48 = trunc i64 %streq47 to i1, !dbg !182
  br i1 %or.l48, label %or.merge50, label %or.rhs49, !dbg !182

or.rhs49:                                         ; preds = %merge46
  %streq51 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !182
  br label %or.merge50, !dbg !182

or.merge50:                                       ; preds = %or.rhs49, %merge46
  %or52 = phi i64 [ 1, %merge46 ], [ %streq51, %or.rhs49 ], !dbg !182
  %or.l53 = trunc i64 %or52 to i1, !dbg !182
  br i1 %or.l53, label %or.merge55, label %or.rhs54, !dbg !182

or.rhs54:                                         ; preds = %or.merge50
  %streq56 = call i64 @str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !182
  br label %or.merge55, !dbg !182

or.merge55:                                       ; preds = %or.rhs54, %or.merge50
  %or57 = phi i64 [ 1, %or.merge50 ], [ %streq56, %or.rhs54 ], !dbg !182
  %cond58 = trunc i64 %or57 to i1, !dbg !182
  br i1 %cond58, label %then59, label %else60, !dbg !182

then59:                                           ; preds = %or.merge55
  ret i64 1, !dbg !183

else60:                                           ; preds = %or.merge55
  br label %merge61, !dbg !183

merge61:                                          ; preds = %else60
  %call62 = call i64 @scan_starts_with(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !183
  %cond63 = trunc i64 %call62 to i1, !dbg !183
  br i1 %cond63, label %then64, label %else65, !dbg !183

then64:                                           ; preds = %merge61
  ret i64 1, !dbg !184

else65:                                           ; preds = %merge61
  br label %merge66, !dbg !184

merge66:                                          ; preds = %else65
  %call67 = call i64 @len(i64 %call18), !dbg !184
  %gt = icmp sgt i64 %call67, 0, !dbg !184
  %gt.i64 = zext i1 %gt to i64, !dbg !184
  %and.l68 = trunc i64 %gt.i64 to i1, !dbg !184
  br i1 %and.l68, label %and.rhs69, label %and.merge70, !dbg !184

and.rhs69:                                        ; preds = %merge66
  %chr71 = call i64 @byte_at(i64 %call18, i64 0), !dbg !184
  %eq72 = icmp eq i64 %chr71, 46, !dbg !184
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !184
  %and.r74 = trunc i64 %eq.i6473 to i1, !dbg !184
  br label %and.merge70, !dbg !184

and.merge70:                                      ; preds = %and.rhs69, %merge66
  %and75 = phi i64 [ 0, %merge66 ], [ %eq.i6473, %and.rhs69 ], !dbg !184
  %cond76 = trunc i64 %and75 to i1, !dbg !184
  br i1 %cond76, label %then77, label %else78, !dbg !184

then77:                                           ; preds = %and.merge70
  ret i64 1, !dbg !181

else78:                                           ; preds = %and.merge70
  br label %merge79, !dbg !181

merge79:                                          ; preds = %else78
  br label %merge35, !dbg !181

then82:                                           ; preds = %merge35
  br label %while.end, !dbg !185

else83:                                           ; preds = %merge35
  br label %merge84, !dbg !185

merge84:                                          ; preds = %else83, %post.break85
  %ifval86 = phi i64 [ 0, %post.break85 ], [ 0, %else83 ], !dbg !185
  %end87 = load i64, ptr %end, align 8, !dbg !186, !tbaa !7
  %add88 = add i64 %end87, 1, !dbg !186
  store i64 %add88, ptr %start, align 8, !dbg !186, !tbaa !7
  br label %while.cond, !dbg !186

post.break85:                                     ; No predecessors!
  br label %merge84, !dbg !185
}

define i64 @scan_uses_in_file(i64 %0) !dbg !187 {
entry:
  %path = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %path, align 8, !dbg !174
  %path1 = load i64, ptr %path, align 8, !dbg !192, !tbaa !7
  %call = call i64 @fs_read_file(i64 %path1), !dbg !192
  %rd = alloca i64, align 8, !dbg !192
  store i64 %call, ptr %rd, align 8, !dbg !192
    #dbg_declare(ptr %rd, !189, !DIExpression(), !193)
  %call2 = call i64 @fs_read_ok(i64 %call), !dbg !192
  %not.cmp = icmp eq i64 %call2, 0, !dbg !192
  %not = zext i1 %not.cmp to i64, !dbg !192
  %cond = trunc i64 %not to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  %r = alloca i64, align 8, !dbg !194
  %call3 = call i64 @empty_scan(), !dbg !194
  store i64 %call3, ptr %r, align 8, !dbg !194, !tbaa !7
    #dbg_declare(ptr %r, !190, !DIExpression(), !195)
  %r4 = load i64, ptr %r, align 8, !dbg !196, !tbaa !7
  %s.ptr = inttoptr i64 %r4 to ptr, !dbg !196
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !196
  store i64 0, ptr %field, align 8, !dbg !196
  %r5 = load i64, ptr %r, align 8, !dbg !197, !tbaa !7
  %s.ptr6 = inttoptr i64 %r5 to ptr, !dbg !197
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !197
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !197
  %r8 = load i64, ptr %r, align 8, !dbg !198, !tbaa !7
  ret i64 %r8, !dbg !198

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else
  %r9 = alloca i64, align 8, !dbg !199
  %call10 = call i64 @empty_scan(), !dbg !199
  store i64 %call10, ptr %r9, align 8, !dbg !199, !tbaa !7
    #dbg_declare(ptr %r9, !191, !DIExpression(), !200)
  %call11 = call i64 @fs_read_contents(i64 %call), !dbg !199
  %r12 = load i64, ptr %r9, align 8, !dbg !199, !tbaa !7
  %s.ptr13 = inttoptr i64 %r12 to ptr, !dbg !199
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !199
  %uses = load i64, ptr %field14, align 8, !dbg !199
  %call15 = call i64 @scan_text_into(i64 %call11, i64 %uses), !dbg !199
  %r16 = load i64, ptr %r9, align 8, !dbg !201, !tbaa !7
  %s.ptr17 = inttoptr i64 %r16 to ptr, !dbg !201
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !201
  %uses19 = load i64, ptr %field18, align 8, !dbg !201
  %call20 = call i64 @drop_stdlib(i64 %uses19), !dbg !201
  %r21 = load i64, ptr %r9, align 8, !dbg !201, !tbaa !7
  %s.ptr22 = inttoptr i64 %r21 to ptr, !dbg !201
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !201
  store i64 %call20, ptr %field23, align 8, !dbg !201
  %r24 = load i64, ptr %r9, align 8, !dbg !202, !tbaa !7
  ret i64 %r24, !dbg !202
}

define internal i64 @drop_stdlib(i64 %0) !dbg !203 {
entry:
  %xs = alloca i64, align 8, !dbg !202
  store i64 %0, ptr %xs, align 8, !dbg !202
  %out = alloca i64, align 8, !dbg !208
  %call = call i64 @List.new(), !dbg !208
  store i64 %call, ptr %out, align 8, !dbg !208, !tbaa !7
    #dbg_declare(ptr %out, !205, !DIExpression(), !209)
  %i = alloca i64, align 8, !dbg !210
  store i64 0, ptr %i, align 8, !dbg !210, !tbaa !7
    #dbg_declare(ptr %i, !206, !DIExpression(), !211)
  br label %while.cond, !dbg !212

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !212, !tbaa !7
  %xs2 = load i64, ptr %xs, align 8, !dbg !212, !tbaa !7
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !212
  %lt = icmp slt i64 %i1, %tlen, !dbg !212
  %lt.i64 = zext i1 %lt to i64, !dbg !212
  %cond = trunc i64 %lt.i64 to i1, !dbg !212
  br i1 %cond, label %while.body, label %while.end, !dbg !212

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !213, !tbaa !7
  %i4 = load i64, ptr %i, align 8, !dbg !213, !tbaa !7
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !213
  %v = alloca i64, align 8, !dbg !213
  store i64 %tget, ptr %v, align 8, !dbg !213
    #dbg_declare(ptr %v, !207, !DIExpression(), !214)
  %call5 = call i64 @len(i64 %tget), !dbg !213
  %lt6 = icmp slt i64 %call5, 4, !dbg !213
  %lt.i647 = zext i1 %lt6 to i64, !dbg !213
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !213
  br i1 %cond8, label %then, label %else, !dbg !213

while.end:                                        ; preds = %while.cond
  %out38 = load i64, ptr %out, align 8, !dbg !215, !tbaa !7
  ret i64 %out38, !dbg !215

then:                                             ; preds = %while.body
  %out9 = load i64, ptr %out, align 8, !dbg !213, !tbaa !7
  %call10 = call i64 @List.push(i64 %out9, i64 %tget), !dbg !213
  br label %merge, !dbg !213

else:                                             ; preds = %while.body
  %chr = call i64 @byte_at(i64 %tget, i64 0), !dbg !213
  %eq = icmp eq i64 %chr, 115, !dbg !213
  %eq.i64 = zext i1 %eq to i64, !dbg !213
  %and.l = trunc i64 %eq.i64 to i1, !dbg !213
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !213

merge:                                            ; preds = %merge33, %then
  %ifval36 = phi i64 [ %call10, %then ], [ %ifval, %merge33 ], !dbg !213
  %i37 = load i64, ptr %i, align 8, !dbg !216, !tbaa !7
  %add = add i64 %i37, 1, !dbg !216
  store i64 %add, ptr %i, align 8, !dbg !216, !tbaa !7
  br label %while.cond, !dbg !216

and.rhs:                                          ; preds = %else
  %chr11 = call i64 @byte_at(i64 %tget, i64 1), !dbg !213
  %eq12 = icmp eq i64 %chr11, 116, !dbg !213
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !213
  %and.r = trunc i64 %eq.i6413 to i1, !dbg !213
  br label %and.merge, !dbg !213

and.merge:                                        ; preds = %and.rhs, %else
  %and = phi i64 [ 0, %else ], [ %eq.i6413, %and.rhs ], !dbg !213
  %and.l14 = trunc i64 %and to i1, !dbg !213
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !213

and.rhs15:                                        ; preds = %and.merge
  %chr17 = call i64 @byte_at(i64 %tget, i64 2), !dbg !213
  %eq18 = icmp eq i64 %chr17, 100, !dbg !213
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !213
  %and.r20 = trunc i64 %eq.i6419 to i1, !dbg !213
  br label %and.merge16, !dbg !213

and.merge16:                                      ; preds = %and.rhs15, %and.merge
  %and21 = phi i64 [ 0, %and.merge ], [ %eq.i6419, %and.rhs15 ], !dbg !213
  %and.l22 = trunc i64 %and21 to i1, !dbg !213
  br i1 %and.l22, label %and.rhs23, label %and.merge24, !dbg !213

and.rhs23:                                        ; preds = %and.merge16
  %chr25 = call i64 @byte_at(i64 %tget, i64 3), !dbg !213
  %eq26 = icmp eq i64 %chr25, 46, !dbg !213
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !213
  %and.r28 = trunc i64 %eq.i6427 to i1, !dbg !213
  br label %and.merge24, !dbg !213

and.merge24:                                      ; preds = %and.rhs23, %and.merge16
  %and29 = phi i64 [ 0, %and.merge16 ], [ %eq.i6427, %and.rhs23 ], !dbg !213
  %cond30 = trunc i64 %and29 to i1, !dbg !213
  br i1 %cond30, label %then31, label %else32, !dbg !213

then31:                                           ; preds = %and.merge24
  br label %merge33, !dbg !213

else32:                                           ; preds = %and.merge24
  %out34 = load i64, ptr %out, align 8, !dbg !213, !tbaa !7
  %call35 = call i64 @List.push(i64 %out34, i64 %tget), !dbg !213
  br label %merge33, !dbg !213

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ 0, %then31 ], [ %call35, %else32 ], !dbg !213
  br label %merge, !dbg !213
}

declare i64 @List.push(i64, i64)

define i64 @scan_uses_in_tree(i64 %0) !dbg !217 {
entry:
  %root = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %root, align 8, !dbg !215
  %r = alloca i64, align 8, !dbg !227
  %call = call i64 @empty_scan(), !dbg !227
  store i64 %call, ptr %r, align 8, !dbg !227, !tbaa !7
    #dbg_declare(ptr %r, !219, !DIExpression(), !228)
  %root1 = load i64, ptr %root, align 8, !dbg !227, !tbaa !7
  %call2 = call i64 @fs_dir_exists(i64 %root1), !dbg !227
  %not.cmp = icmp eq i64 %call2, 0, !dbg !227
  %not = zext i1 %not.cmp to i64, !dbg !227
  %cond = trunc i64 %not to i1, !dbg !227
  br i1 %cond, label %then, label %else, !dbg !227

then:                                             ; preds = %entry
  %r3 = load i64, ptr %r, align 8, !dbg !229, !tbaa !7
  %s.ptr = inttoptr i64 %r3 to ptr, !dbg !229
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !229
  store i64 0, ptr %field, align 8, !dbg !229
  %r4 = load i64, ptr %r, align 8, !dbg !230, !tbaa !7
  %s.ptr5 = inttoptr i64 %r4 to ptr, !dbg !230
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !230
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !230
  %r7 = load i64, ptr %r, align 8, !dbg !231, !tbaa !7
  ret i64 %r7, !dbg !231

else:                                             ; preds = %entry
  br label %merge, !dbg !231

merge:                                            ; preds = %else
  %root8 = load i64, ptr %root, align 8, !dbg !232, !tbaa !7
  %call9 = call i64 @fs_walk(i64 %root8, i64 64), !dbg !232
  %ld = alloca i64, align 8, !dbg !232
  store i64 %call9, ptr %ld, align 8, !dbg !232
    #dbg_declare(ptr %ld, !220, !DIExpression(), !233)
  %call10 = call i64 @fs_list_ok(i64 %call9), !dbg !232
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !232
  %not12 = zext i1 %not.cmp11 to i64, !dbg !232
  %cond13 = trunc i64 %not12 to i1, !dbg !232
  br i1 %cond13, label %then14, label %else15, !dbg !232

then14:                                           ; preds = %merge
  %r17 = load i64, ptr %r, align 8, !dbg !234, !tbaa !7
  %s.ptr18 = inttoptr i64 %r17 to ptr, !dbg !234
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !234
  store i64 0, ptr %field19, align 8, !dbg !234
  %r20 = load i64, ptr %r, align 8, !dbg !235, !tbaa !7
  %s.ptr21 = inttoptr i64 %r20 to ptr, !dbg !235
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !235
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !235
  %r23 = load i64, ptr %r, align 8, !dbg !236, !tbaa !7
  ret i64 %r23, !dbg !236

else15:                                           ; preds = %merge
  br label %merge16, !dbg !236

merge16:                                          ; preds = %else15
  %combined = alloca i64, align 8, !dbg !237
  %call24 = call i64 @List.new(), !dbg !237
  store i64 %call24, ptr %combined, align 8, !dbg !237, !tbaa !7
    #dbg_declare(ptr %combined, !221, !DIExpression(), !238)
  %call25 = call i64 @fs_list_count(i64 %call9), !dbg !239
  %n = alloca i64, align 8, !dbg !239
  store i64 %call25, ptr %n, align 8, !dbg !239
    #dbg_declare(ptr %n, !222, !DIExpression(), !240)
  %i = alloca i64, align 8, !dbg !241
  store i64 0, ptr %i, align 8, !dbg !241, !tbaa !7
    #dbg_declare(ptr %i, !223, !DIExpression(), !242)
  br label %while.cond, !dbg !243

while.cond:                                       ; preds = %merge39, %merge16
  %i26 = load i64, ptr %i, align 8, !dbg !243, !tbaa !7
  %lt = icmp slt i64 %i26, %call25, !dbg !243
  %lt.i64 = zext i1 %lt to i64, !dbg !243
  %cond27 = trunc i64 %lt.i64 to i1, !dbg !243
  br i1 %cond27, label %while.body, label %while.end, !dbg !243

while.body:                                       ; preds = %while.cond
  %i28 = load i64, ptr %i, align 8, !dbg !244, !tbaa !7
  %call29 = call i64 @fs_list_entry_at(i64 %call9, i64 %i28), !dbg !244
  %path = alloca i64, align 8, !dbg !244
  store i64 %call29, ptr %path, align 8, !dbg !244
    #dbg_declare(ptr %path, !224, !DIExpression(), !245)
  %root30 = load i64, ptr %root, align 8, !dbg !246, !tbaa !7
  %call31 = call i64 @scan_relative_entry(i64 %root30, i64 %call29), !dbg !246
  %rel = alloca i64, align 8, !dbg !246
  store i64 %call31, ptr %rel, align 8, !dbg !246
    #dbg_declare(ptr %rel, !225, !DIExpression(), !247)
  %call32 = call i64 @ends_with_vl(i64 %call29), !dbg !246
  %and.l = trunc i64 %call32 to i1, !dbg !246
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !246

while.end:                                        ; preds = %while.cond
  %combined51 = load i64, ptr %combined, align 8, !dbg !248, !tbaa !7
  %ref52 = load ptr, ptr %combined, align 8, !dbg !248, !tbaa !249
  %call53 = call i64 @drop_stdlib(ptr %ref52), !dbg !248
  %r54 = load i64, ptr %r, align 8, !dbg !248, !tbaa !7
  %s.ptr55 = inttoptr i64 %r54 to ptr, !dbg !248
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !248
  store i64 %call53, ptr %field56, align 8, !dbg !248
  %r57 = load i64, ptr %r, align 8, !dbg !251, !tbaa !7
  ret i64 %r57, !dbg !251

and.rhs:                                          ; preds = %while.body
  %call33 = call i64 @scan_should_skip_rel(i64 %call31), !dbg !246
  %not.cmp34 = icmp eq i64 %call33, 0, !dbg !246
  %not35 = zext i1 %not.cmp34 to i64, !dbg !246
  %and.r = trunc i64 %not35 to i1, !dbg !246
  br label %and.merge, !dbg !246

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %not35, %and.rhs ], !dbg !246
  %cond36 = trunc i64 %and to i1, !dbg !246
  br i1 %cond36, label %then37, label %else38, !dbg !246

then37:                                           ; preds = %and.merge
  %call40 = call i64 @fs_read_file(i64 %call29), !dbg !252
  %rd = alloca i64, align 8, !dbg !252
  store i64 %call40, ptr %rd, align 8, !dbg !252
    #dbg_declare(ptr %rd, !226, !DIExpression(), !253)
  %call41 = call i64 @fs_read_ok(i64 %call40), !dbg !252
  %cond42 = trunc i64 %call41 to i1, !dbg !252
  br i1 %cond42, label %then43, label %else44, !dbg !252

else38:                                           ; preds = %and.merge
  br label %merge39, !dbg !252

merge39:                                          ; preds = %else38, %merge45
  %ifval49 = phi i64 [ %ifval, %merge45 ], [ 0, %else38 ], !dbg !252
  %i50 = load i64, ptr %i, align 8, !dbg !254, !tbaa !7
  %add = add i64 %i50, 1, !dbg !254
  store i64 %add, ptr %i, align 8, !dbg !254, !tbaa !7
  br label %while.cond, !dbg !254

then43:                                           ; preds = %then37
  %call46 = call i64 @fs_read_contents(i64 %call40), !dbg !252
  %combined47 = load i64, ptr %combined, align 8, !dbg !252, !tbaa !7
  %ref = load ptr, ptr %combined, align 8, !dbg !252, !tbaa !249
  %call48 = call i64 @scan_text_into(i64 %call46, ptr %ref), !dbg !252
  br label %merge45, !dbg !252

else44:                                           ; preds = %then37
  br label %merge45, !dbg !252

merge45:                                          ; preds = %else44, %then43
  %ifval = phi i64 [ %call48, %then43 ], [ 0, %else44 ], !dbg !252
  br label %merge39, !dbg !252
}

define internal i64 @ends_with_vl(i64 %0) !dbg !255 {
entry:
  %s = alloca i64, align 8, !dbg !251
  store i64 %0, ptr %s, align 8, !dbg !251
  %s1 = load i64, ptr %s, align 8, !dbg !258, !tbaa !7
  %call = call i64 @len(i64 %s1), !dbg !258
  %n = alloca i64, align 8, !dbg !258
  store i64 %call, ptr %n, align 8, !dbg !258
    #dbg_declare(ptr %n, !257, !DIExpression(), !259)
  %lt = icmp slt i64 %call, 3, !dbg !258
  %lt.i64 = zext i1 %lt to i64, !dbg !258
  %cond = trunc i64 %lt.i64 to i1, !dbg !258
  br i1 %cond, label %then, label %else, !dbg !258

then:                                             ; preds = %entry
  ret i64 0, !dbg !260

else:                                             ; preds = %entry
  br label %merge, !dbg !260

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !260, !tbaa !7
  %sub = sub i64 %call, 3, !dbg !260
  %chr = call i64 @byte_at(i64 %s2, i64 %sub), !dbg !260
  %ne = icmp ne i64 %chr, 46, !dbg !260
  %ne.i64 = zext i1 %ne to i64, !dbg !260
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !260
  br i1 %cond3, label %then4, label %else5, !dbg !260

then4:                                            ; preds = %merge
  ret i64 0, !dbg !261

else5:                                            ; preds = %merge
  br label %merge6, !dbg !261

merge6:                                           ; preds = %else5
  %s7 = load i64, ptr %s, align 8, !dbg !261, !tbaa !7
  %sub8 = sub i64 %call, 2, !dbg !261
  %chr9 = call i64 @byte_at(i64 %s7, i64 %sub8), !dbg !261
  %ne10 = icmp ne i64 %chr9, 118, !dbg !261
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !261
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !261
  br i1 %cond12, label %then13, label %else14, !dbg !261

then13:                                           ; preds = %merge6
  ret i64 0, !dbg !262

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !262

merge15:                                          ; preds = %else14
  %s16 = load i64, ptr %s, align 8, !dbg !262, !tbaa !7
  %sub17 = sub i64 %call, 1, !dbg !262
  %chr18 = call i64 @byte_at(i64 %s16, i64 %sub17), !dbg !262
  %ne19 = icmp ne i64 %chr18, 108, !dbg !262
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !262
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !262
  br i1 %cond21, label %then22, label %else23, !dbg !262

then22:                                           ; preds = %merge15
  ret i64 0, !dbg !263

else23:                                           ; preds = %merge15
  br label %merge24, !dbg !263

merge24:                                          ; preds = %else23
  ret i64 1, !dbg !264
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/use_scan.vl", directory: ".")
!2 = distinct !DISubprogram(name: "empty_scan", linkageName: "empty_scan", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 32, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "use_scan_ok", linkageName: "use_scan_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !{!8, !8, i64 0}
!8 = !{!"vela_i64", !9, i64 0}
!9 = !{!"omnipotent_char", !10, i64 0}
!10 = !{!"Vela TBAA"}
!11 = distinct !DISubprogram(name: "use_scan_error_msg", linkageName: "use_scan_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = distinct !DISubprogram(name: "use_scan_count", linkageName: "use_scan_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = distinct !DISubprogram(name: "use_scan_at", linkageName: "use_scan_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!14 = !{!15}
!15 = !DILocalVariable(name: "xs", scope: !13, file: !1, line: 45, type: !16)
!16 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!17 = !DILocation(line: 45, column: 5, scope: !13)
!18 = !DILocation(line: 45, scope: !13)
!19 = !DILocation(line: 46, column: 33, scope: !13)
!20 = !DILocation(line: 47, column: 5, scope: !13)
!21 = distinct !DISubprogram(name: "use_scan_contains", linkageName: "use_scan_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "xs", scope: !21, file: !1, line: 51, type: !16)
!24 = !DILocalVariable(name: "i", scope: !21, file: !1, line: 52, type: !16)
!25 = !DILocation(line: 51, column: 5, scope: !21)
!26 = !DILocation(line: 51, scope: !21)
!27 = !DILocation(line: 52, column: 5, scope: !21)
!28 = !DILocation(line: 52, scope: !21)
!29 = !DILocation(line: 53, column: 5, scope: !21)
!30 = !DILocation(line: 57, column: 5, scope: !21)
!31 = !DILocation(line: 54, column: 28, scope: !21)
!32 = !DILocation(line: 55, column: 11, scope: !21)
!33 = distinct !DISubprogram(name: "scan_text_into", linkageName: "scan_text_into", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46}
!35 = !DILocalVariable(name: "n", scope: !33, file: !1, line: 70, type: !16)
!36 = !DILocalVariable(name: "i", scope: !33, file: !1, line: 71, type: !16)
!37 = !DILocalVariable(name: "line_start", scope: !33, file: !1, line: 72, type: !16)
!38 = !DILocalVariable(name: "in_basic", scope: !33, file: !1, line: 73, type: !16)
!39 = !DILocalVariable(name: "in_raw", scope: !33, file: !1, line: 74, type: !16)
!40 = !DILocalVariable(name: "in_line_comment", scope: !33, file: !1, line: 75, type: !16)
!41 = !DILocalVariable(name: "block_depth", scope: !33, file: !1, line: 76, type: !16)
!42 = !DILocalVariable(name: "escape", scope: !33, file: !1, line: 77, type: !16)
!43 = !DILocalVariable(name: "ch", scope: !33, file: !1, line: 79, type: !16)
!44 = !DILocalVariable(name: "after", scope: !33, file: !1, line: 167, type: !16)
!45 = !DILocalVariable(name: "end", scope: !33, file: !1, line: 168, type: !16)
!46 = !DILocalVariable(name: "path", scope: !33, file: !1, line: 170, type: !16)
!47 = !DILocation(line: 70, column: 5, scope: !33)
!48 = !DILocation(line: 70, scope: !33)
!49 = !DILocation(line: 71, column: 5, scope: !33)
!50 = !DILocation(line: 71, scope: !33)
!51 = !DILocation(line: 72, column: 5, scope: !33)
!52 = !DILocation(line: 72, scope: !33)
!53 = !DILocation(line: 73, column: 5, scope: !33)
!54 = !DILocation(line: 73, scope: !33)
!55 = !DILocation(line: 74, column: 5, scope: !33)
!56 = !DILocation(line: 74, scope: !33)
!57 = !DILocation(line: 75, column: 5, scope: !33)
!58 = !DILocation(line: 75, scope: !33)
!59 = !DILocation(line: 76, column: 5, scope: !33)
!60 = !DILocation(line: 76, scope: !33)
!61 = !DILocation(line: 77, column: 5, scope: !33)
!62 = !DILocation(line: 77, scope: !33)
!63 = !DILocation(line: 78, column: 5, scope: !33)
!64 = !DILocation(line: 79, column: 9, scope: !33)
!65 = !DILocation(line: 79, scope: !33)
!66 = !DILocation(line: 181, column: 19, scope: !33)
!67 = !DILocation(line: 85, column: 15, scope: !33)
!68 = !DILocation(line: 82, column: 33, scope: !33)
!69 = !DILocation(line: 83, column: 28, scope: !33)
!70 = !DILocation(line: 107, column: 19, scope: !33)
!71 = !DILocation(line: 93, column: 27, scope: !33)
!72 = !DILocation(line: 104, column: 23, scope: !33)
!73 = !DILocation(line: 90, column: 37, scope: !33)
!74 = !DILocation(line: 91, column: 27, scope: !33)
!75 = !DILocation(line: 100, column: 27, scope: !33)
!76 = !DILocation(line: 97, column: 37, scope: !33)
!77 = !DILocation(line: 98, column: 27, scope: !33)
!78 = !DILocation(line: 103, column: 46, scope: !33)
!79 = !DILocation(line: 120, column: 19, scope: !33)
!80 = !DILocation(line: 111, column: 24, scope: !33)
!81 = !DILocation(line: 112, column: 19, scope: !33)
!82 = !DILocation(line: 114, column: 24, scope: !33)
!83 = !DILocation(line: 115, column: 19, scope: !33)
!84 = !DILocation(line: 117, column: 26, scope: !33)
!85 = !DILocation(line: 118, column: 19, scope: !33)
!86 = !DILocation(line: 126, column: 15, scope: !33)
!87 = !DILocation(line: 124, column: 24, scope: !33)
!88 = !DILocation(line: 130, column: 26, scope: !33)
!89 = !DILocation(line: 131, column: 28, scope: !33)
!90 = !DILocation(line: 132, column: 19, scope: !33)
!91 = !DILocation(line: 144, column: 23, scope: !33)
!92 = !DILocation(line: 136, column: 32, scope: !33)
!93 = !DILocation(line: 137, column: 36, scope: !33)
!94 = !DILocation(line: 138, column: 27, scope: !33)
!95 = !DILocation(line: 140, column: 36, scope: !33)
!96 = !DILocation(line: 141, column: 27, scope: !33)
!97 = !DILocation(line: 159, column: 23, scope: !33)
!98 = !DILocation(line: 149, column: 41, scope: !33)
!99 = !DILocation(line: 150, column: 27, scope: !33)
!100 = !DILocation(line: 156, column: 27, scope: !33)
!101 = !DILocation(line: 152, column: 37, scope: !33)
!102 = !DILocation(line: 153, column: 27, scope: !33)
!103 = !DILocation(line: 155, column: 36, scope: !33)
!104 = !DILocation(line: 162, column: 28, scope: !33)
!105 = !DILocation(line: 163, column: 19, scope: !33)
!106 = !DILocation(line: 165, column: 19, scope: !33)
!107 = !DILocation(line: 167, column: 17, scope: !33)
!108 = !DILocation(line: 167, scope: !33)
!109 = !DILocation(line: 168, column: 17, scope: !33)
!110 = !DILocation(line: 168, scope: !33)
!111 = !DILocation(line: 180, column: 28, scope: !33)
!112 = !DILocation(line: 170, column: 21, scope: !33)
!113 = !DILocation(line: 170, scope: !33)
!114 = !DILocation(line: 177, column: 19, scope: !33)
!115 = !DILocation(line: 178, column: 28, scope: !33)
!116 = distinct !DISubprogram(name: "is_use_keyword_at", linkageName: "is_use_keyword_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118}
!118 = !DILocalVariable(name: "c", scope: !116, file: !1, line: 204, type: !16)
!119 = !DILocation(line: 193, column: 5, scope: !120)
!120 = distinct !DISubprogram(name: "list_has", linkageName: "list_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122}
!122 = !DILocalVariable(name: "i", scope: !120, file: !1, line: 188, type: !16)
!123 = !DILocation(line: 198, column: 29, scope: !116)
!124 = !DILocation(line: 199, column: 25, scope: !116)
!125 = !DILocation(line: 200, column: 29, scope: !116)
!126 = !DILocation(line: 201, column: 29, scope: !116)
!127 = !DILocation(line: 202, column: 28, scope: !116)
!128 = !DILocation(line: 203, column: 30, scope: !116)
!129 = !DILocation(line: 204, column: 5, scope: !116)
!130 = !DILocation(line: 204, scope: !116)
!131 = !DILocation(line: 205, column: 26, scope: !116)
!132 = !DILocation(line: 206, column: 5, scope: !116)
!133 = distinct !DISubprogram(name: "path_end", linkageName: "path_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135}
!135 = !DILocalVariable(name: "i", scope: !133, file: !1, line: 221, type: !16)
!136 = !DILocation(line: 215, column: 5, scope: !137)
!137 = distinct !DISubprogram(name: "is_path_char", linkageName: "is_path_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 221, column: 5, scope: !133)
!139 = !DILocation(line: 221, scope: !133)
!140 = !DILocation(line: 222, column: 5, scope: !133)
!141 = !DILocation(line: 229, column: 5, scope: !133)
!142 = !DILocation(line: 224, column: 15, scope: !133)
!143 = !DILocation(line: 226, column: 13, scope: !133)
!144 = !DILocation(line: 188, column: 5, scope: !120)
!145 = !DILocation(line: 188, scope: !120)
!146 = !DILocation(line: 189, column: 5, scope: !120)
!147 = !DILocation(line: 190, column: 25, scope: !120)
!148 = !DILocation(line: 191, column: 11, scope: !120)
!149 = !DILocation(line: 210, column: 31, scope: !137)
!150 = !DILocation(line: 211, column: 31, scope: !137)
!151 = !DILocation(line: 212, column: 32, scope: !137)
!152 = !DILocation(line: 213, column: 18, scope: !137)
!153 = !DILocation(line: 214, column: 18, scope: !137)
!154 = distinct !DISubprogram(name: "scan_relative_entry", linkageName: "scan_relative_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 233, column: 35, scope: !154)
!156 = !DILocation(line: 234, column: 44, scope: !154)
!157 = !DILocation(line: 236, column: 9, scope: !154)
!158 = !DILocation(line: 238, column: 5, scope: !154)
!159 = distinct !DISubprogram(name: "scan_starts_with", linkageName: "scan_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 242, column: 36, scope: !159)
!161 = !DILocation(line: 243, column: 5, scope: !159)
!162 = distinct !DISubprogram(name: "scan_should_skip_rel", linkageName: "scan_should_skip_rel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167}
!164 = !DILocalVariable(name: "start", scope: !162, file: !1, line: 247, type: !16)
!165 = !DILocalVariable(name: "end", scope: !162, file: !1, line: 249, type: !16)
!166 = !DILocalVariable(name: "seg", scope: !162, file: !1, line: 254, type: !16)
!167 = !DILocalVariable(name: "is_last", scope: !162, file: !1, line: 255, type: !16)
!168 = !DILocation(line: 247, column: 5, scope: !162)
!169 = !DILocation(line: 247, scope: !162)
!170 = !DILocation(line: 248, column: 5, scope: !162)
!171 = !DILocation(line: 249, column: 9, scope: !162)
!172 = !DILocation(line: 249, scope: !162)
!173 = !DILocation(line: 250, column: 9, scope: !162)
!174 = !DILocation(line: 265, column: 5, scope: !162)
!175 = !DILocation(line: 254, column: 9, scope: !162)
!176 = !DILocation(line: 254, scope: !162)
!177 = !DILocation(line: 255, column: 9, scope: !162)
!178 = !DILocation(line: 255, scope: !162)
!179 = !DILocation(line: 251, column: 33, scope: !162)
!180 = !DILocation(line: 252, column: 17, scope: !162)
!181 = !DILocation(line: 260, column: 49, scope: !162)
!182 = !DILocation(line: 257, column: 78, scope: !162)
!183 = !DILocation(line: 258, column: 65, scope: !162)
!184 = !DILocation(line: 259, column: 50, scope: !162)
!185 = !DILocation(line: 262, column: 22, scope: !162)
!186 = !DILocation(line: 263, column: 15, scope: !162)
!187 = distinct !DISubprogram(name: "scan_uses_in_file", linkageName: "scan_uses_in_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189, !190, !191}
!189 = !DILocalVariable(name: "rd", scope: !187, file: !1, line: 271, type: !16)
!190 = !DILocalVariable(name: "r", scope: !187, file: !1, line: 273, type: !16)
!191 = !DILocalVariable(name: "r", scope: !187, file: !1, line: 278, type: !16)
!192 = !DILocation(line: 271, column: 5, scope: !187)
!193 = !DILocation(line: 271, scope: !187)
!194 = !DILocation(line: 273, column: 9, scope: !187)
!195 = !DILocation(line: 273, scope: !187)
!196 = !DILocation(line: 274, column: 14, scope: !187)
!197 = !DILocation(line: 275, column: 21, scope: !187)
!198 = !DILocation(line: 276, column: 9, scope: !187)
!199 = !DILocation(line: 278, column: 5, scope: !187)
!200 = !DILocation(line: 278, scope: !187)
!201 = !DILocation(line: 280, column: 12, scope: !187)
!202 = !DILocation(line: 281, column: 5, scope: !187)
!203 = distinct !DISubprogram(name: "drop_stdlib", linkageName: "drop_stdlib", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !204)
!204 = !{!205, !206, !207}
!205 = !DILocalVariable(name: "out", scope: !203, file: !1, line: 287, type: !16)
!206 = !DILocalVariable(name: "i", scope: !203, file: !1, line: 288, type: !16)
!207 = !DILocalVariable(name: "v", scope: !203, file: !1, line: 290, type: !16)
!208 = !DILocation(line: 287, column: 5, scope: !203)
!209 = !DILocation(line: 287, scope: !203)
!210 = !DILocation(line: 288, column: 5, scope: !203)
!211 = !DILocation(line: 288, scope: !203)
!212 = !DILocation(line: 289, column: 5, scope: !203)
!213 = !DILocation(line: 290, column: 9, scope: !203)
!214 = !DILocation(line: 290, scope: !203)
!215 = !DILocation(line: 302, column: 5, scope: !203)
!216 = !DILocation(line: 300, column: 11, scope: !203)
!217 = distinct !DISubprogram(name: "scan_uses_in_tree", linkageName: "scan_uses_in_tree", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220, !221, !222, !223, !224, !225, !226}
!219 = !DILocalVariable(name: "r", scope: !217, file: !1, line: 306, type: !16)
!220 = !DILocalVariable(name: "ld", scope: !217, file: !1, line: 312, type: !16)
!221 = !DILocalVariable(name: "combined", scope: !217, file: !1, line: 318, type: !16)
!222 = !DILocalVariable(name: "n", scope: !217, file: !1, line: 319, type: !16)
!223 = !DILocalVariable(name: "i", scope: !217, file: !1, line: 320, type: !16)
!224 = !DILocalVariable(name: "path", scope: !217, file: !1, line: 322, type: !16)
!225 = !DILocalVariable(name: "rel", scope: !217, file: !1, line: 323, type: !16)
!226 = !DILocalVariable(name: "rd", scope: !217, file: !1, line: 325, type: !16)
!227 = !DILocation(line: 306, column: 5, scope: !217)
!228 = !DILocation(line: 306, scope: !217)
!229 = !DILocation(line: 308, column: 14, scope: !217)
!230 = !DILocation(line: 309, column: 21, scope: !217)
!231 = !DILocation(line: 310, column: 9, scope: !217)
!232 = !DILocation(line: 312, column: 5, scope: !217)
!233 = !DILocation(line: 312, scope: !217)
!234 = !DILocation(line: 314, column: 14, scope: !217)
!235 = !DILocation(line: 315, column: 21, scope: !217)
!236 = !DILocation(line: 316, column: 9, scope: !217)
!237 = !DILocation(line: 318, column: 5, scope: !217)
!238 = !DILocation(line: 318, scope: !217)
!239 = !DILocation(line: 319, column: 5, scope: !217)
!240 = !DILocation(line: 319, scope: !217)
!241 = !DILocation(line: 320, column: 5, scope: !217)
!242 = !DILocation(line: 320, scope: !217)
!243 = !DILocation(line: 321, column: 5, scope: !217)
!244 = !DILocation(line: 322, column: 9, scope: !217)
!245 = !DILocation(line: 322, scope: !217)
!246 = !DILocation(line: 323, column: 9, scope: !217)
!247 = !DILocation(line: 323, scope: !217)
!248 = !DILocation(line: 332, column: 12, scope: !217)
!249 = !{!250, !250, i64 0}
!250 = !{!"vela_ptr", !9, i64 0}
!251 = !DILocation(line: 333, column: 5, scope: !217)
!252 = !DILocation(line: 325, column: 13, scope: !217)
!253 = !DILocation(line: 325, scope: !217)
!254 = !DILocation(line: 330, column: 11, scope: !217)
!255 = distinct !DISubprogram(name: "ends_with_vl", linkageName: "ends_with_vl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257}
!257 = !DILocalVariable(name: "n", scope: !255, file: !1, line: 337, type: !16)
!258 = !DILocation(line: 337, column: 5, scope: !255)
!259 = !DILocation(line: 337, scope: !255)
!260 = !DILocation(line: 338, column: 16, scope: !255)
!261 = !DILocation(line: 339, column: 25, scope: !255)
!262 = !DILocation(line: 340, column: 26, scope: !255)
!263 = !DILocation(line: 341, column: 26, scope: !255)
!264 = !DILocation(line: 342, column: 5, scope: !255)

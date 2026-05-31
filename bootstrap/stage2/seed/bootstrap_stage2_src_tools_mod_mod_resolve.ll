; ModuleID = 'bootstrap/stage2/src/tools/mod/mod_resolve.vl'
source_filename = "bootstrap/stage2/src/tools/mod/mod_resolve.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"\22versions\22\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"failed to parse manifest\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"root\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"no registry versions found for \00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

declare i64 @println(i64)

declare i64 @eprintln(i64)

define internal i64 @mr_cat2(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @mr_cat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %c, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !11
  %c3 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !11
  ret i64 %call4, !dbg !11
}

define internal i64 @mr_cat4(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !12 {
entry:
  %a = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %a, align 8, !dbg !11
  %b = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %b, align 8, !dbg !11
  %c = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %c, align 8, !dbg !11
  %d = alloca i64, align 8, !dbg !11
  store i64 %3, ptr %d, align 8, !dbg !11
  %a1 = load i64, ptr %a, align 8, !dbg !13, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !13, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !13
  %c3 = load i64, ptr %c, align 8, !dbg !13, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !13
  %d5 = load i64, ptr %d, align 8, !dbg !13, !tbaa !6
  %call6 = call i64 @__vela_string_concat(i64 %call4, i64 %d5), !dbg !13
  ret i64 %call6, !dbg !13
}

define i64 @ModResolveResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %ok = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %ok, !dbg !13
}

define i64 @ModResolveResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @ModResolveResult.__field_get_resolved_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  %resolved_names = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %resolved_names, !dbg !13
}

define i64 @ModResolveResult.__field_set_resolved_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @ModResolveResult.__field_get_resolved_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  %resolved_versions = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %resolved_versions, !dbg !13
}

define i64 @ModResolveResult.__field_set_resolved_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @ModResolveResult.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !13
  %errors = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %errors, !dbg !13
}

define i64 @ModResolveResult.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @ModResolveResult.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !13
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %warnings, !dbg !13
}

define i64 @ModResolveResult.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @mod_resolve_ok(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %ok = load i64, ptr %field, align 8, !dbg !15
  ret i64 %ok, !dbg !15
}

define i64 @mod_resolve_count(i64 %0) !dbg !16 {
entry:
  %r = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %r, align 8, !dbg !15
  %r1 = load i64, ptr %r, align 8, !dbg !20, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !20
  %resolved_names = load i64, ptr %field, align 8, !dbg !20
  %names = alloca i64, align 8, !dbg !20
  store i64 %resolved_names, ptr %names, align 8, !dbg !20
    #dbg_declare(ptr %names, !18, !DIExpression(), !21)
  %tlen = call i64 @__typed_list_len(i64 %resolved_names), !dbg !22
  ret i64 %tlen, !dbg !22
}

declare i64 @__typed_list_len(i64)

define i64 @mod_resolve_name_at(i64 %0, i64 %1) !dbg !23 {
entry:
  %r = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %r, align 8, !dbg !22
  %i = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %i, align 8, !dbg !22
  %r1 = load i64, ptr %r, align 8, !dbg !26, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !26
  %resolved_names = load i64, ptr %field, align 8, !dbg !26
  %names = alloca i64, align 8, !dbg !26
  store i64 %resolved_names, ptr %names, align 8, !dbg !26
    #dbg_declare(ptr %names, !25, !DIExpression(), !27)
  %i2 = load i64, ptr %i, align 8, !dbg !28, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %resolved_names, i64 %i2), !dbg !28
  ret i64 %tget, !dbg !28
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @mod_resolve_version_at(i64 %0, i64 %1) !dbg !29 {
entry:
  %r = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %r, align 8, !dbg !28
  %i = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %i, align 8, !dbg !28
  %r1 = load i64, ptr %r, align 8, !dbg !32, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !32
  %resolved_versions = load i64, ptr %field, align 8, !dbg !32
  %vers = alloca i64, align 8, !dbg !32
  store i64 %resolved_versions, ptr %vers, align 8, !dbg !32
    #dbg_declare(ptr %vers, !31, !DIExpression(), !33)
  %i2 = load i64, ptr %i, align 8, !dbg !34, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %resolved_versions, i64 %i2), !dbg !34
  ret i64 %tget, !dbg !34
}

define i64 @mod_resolve_error_count(i64 %0) !dbg !35 {
entry:
  %r = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %r, align 8, !dbg !34
  %r1 = load i64, ptr %r, align 8, !dbg !38, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !38
  %errors = load i64, ptr %field, align 8, !dbg !38
  %errs = alloca i64, align 8, !dbg !38
  store i64 %errors, ptr %errs, align 8, !dbg !38
    #dbg_declare(ptr %errs, !37, !DIExpression(), !39)
  %tlen = call i64 @__typed_list_len(i64 %errors), !dbg !40
  ret i64 %tlen, !dbg !40
}

define i64 @mod_resolve_error_at(i64 %0, i64 %1) !dbg !41 {
entry:
  %r = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %r, align 8, !dbg !40
  %i = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %i, align 8, !dbg !40
  %r1 = load i64, ptr %r, align 8, !dbg !44, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !44
  %errors = load i64, ptr %field, align 8, !dbg !44
  %errs = alloca i64, align 8, !dbg !44
  store i64 %errors, ptr %errs, align 8, !dbg !44
    #dbg_declare(ptr %errs, !43, !DIExpression(), !45)
  %i2 = load i64, ptr %i, align 8, !dbg !46, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %errors, i64 %i2), !dbg !46
  ret i64 %tget, !dbg !46
}

define i64 @mod_resolve_warning_count(i64 %0) !dbg !47 {
entry:
  %r = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %r, align 8, !dbg !46
  %r1 = load i64, ptr %r, align 8, !dbg !50, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !50
  %warnings = load i64, ptr %field, align 8, !dbg !50
  %warns = alloca i64, align 8, !dbg !50
  store i64 %warnings, ptr %warns, align 8, !dbg !50
    #dbg_declare(ptr %warns, !49, !DIExpression(), !51)
  %tlen = call i64 @__typed_list_len(i64 %warnings), !dbg !52
  ret i64 %tlen, !dbg !52
}

define i64 @mod_resolve_warning_at(i64 %0, i64 %1) !dbg !53 {
entry:
  %r = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %r, align 8, !dbg !52
  %i = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %i, align 8, !dbg !52
  %r1 = load i64, ptr %r, align 8, !dbg !56, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !56
  %warnings = load i64, ptr %field, align 8, !dbg !56
  %warns = alloca i64, align 8, !dbg !56
  store i64 %warnings, ptr %warns, align 8, !dbg !56
    #dbg_declare(ptr %warns, !55, !DIExpression(), !57)
  %i2 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %warnings, i64 %i2), !dbg !58
  ret i64 %tget, !dbg !58
}

define internal i64 @mod_resolve_empty_result() !dbg !59 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 0, ptr %field, align 8, !dbg !60
  %call = call i64 @List.new(), !dbg !60
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %call, ptr %field1, align 8, !dbg !60
  %call2 = call i64 @List.new(), !dbg !60
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 %call2, ptr %field3, align 8, !dbg !60
  %call4 = call i64 @List.new(), !dbg !60
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 %call4, ptr %field5, align 8, !dbg !60
  %call6 = call i64 @List.new(), !dbg !60
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !60
  store i64 %call6, ptr %field7, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  ret i64 %struct.i64, !dbg !60
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @registry_index_parse_all_versions(i64 %0) !dbg !61 {
entry:
  %body = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %body, align 8, !dbg !60
  %result = alloca i64, align 8, !dbg !79
  %call = call i64 @List.new(), !dbg !79
  store i64 %call, ptr %result, align 8, !dbg !79, !tbaa !6
    #dbg_declare(ptr %result, !63, !DIExpression(), !80)
  %body1 = load i64, ptr %body, align 8, !dbg !81, !tbaa !6
  %call2 = call i64 @len(i64 %body1), !dbg !81
  %n = alloca i64, align 8, !dbg !81
  store i64 %call2, ptr %n, align 8, !dbg !81
    #dbg_declare(ptr %n, !64, !DIExpression(), !82)
  %eq = icmp eq i64 %call2, 0, !dbg !81
  %eq.i64 = zext i1 %eq to i64, !dbg !81
  %cond = trunc i64 %eq.i64 to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !83, !tbaa !6
  ret i64 %result3, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %key = alloca i64, align 8, !dbg !84
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %key, align 8, !dbg !84
    #dbg_declare(ptr %key, !65, !DIExpression(), !85)
  %call4 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !86
  %klen = alloca i64, align 8, !dbg !86
  store i64 %call4, ptr %klen, align 8, !dbg !86
    #dbg_declare(ptr %klen, !66, !DIExpression(), !87)
  %gt = icmp sgt i64 %call4, %call2, !dbg !86
  %gt.i64 = zext i1 %gt to i64, !dbg !86
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !86
  br i1 %cond5, label %then6, label %else7, !dbg !86

then6:                                            ; preds = %merge
  %result9 = load i64, ptr %result, align 8, !dbg !88, !tbaa !6
  ret i64 %result9, !dbg !88

else7:                                            ; preds = %merge
  br label %merge8, !dbg !88

merge8:                                           ; preds = %else7
  %key_pos = alloca i64, align 8, !dbg !89
  store i64 -1, ptr %key_pos, align 8, !dbg !89, !tbaa !6
    #dbg_declare(ptr %key_pos, !67, !DIExpression(), !90)
  %i = alloca i64, align 8, !dbg !91
  store i64 0, ptr %i, align 8, !dbg !91, !tbaa !6
    #dbg_declare(ptr %i, !68, !DIExpression(), !92)
  %sub = sub i64 %call2, %call4, !dbg !93
  %limit = alloca i64, align 8, !dbg !93
  store i64 %sub, ptr %limit, align 8, !dbg !93
    #dbg_declare(ptr %limit, !69, !DIExpression(), !94)
  br label %while.cond, !dbg !95

while.cond:                                       ; preds = %merge19, %merge8
  %i10 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %le = icmp sle i64 %i10, %sub, !dbg !95
  %le.i64 = zext i1 %le to i64, !dbg !95
  %cond11 = trunc i64 %le.i64 to i1, !dbg !95
  br i1 %cond11, label %while.body, label %while.end, !dbg !95

while.body:                                       ; preds = %while.cond
  %body12 = load i64, ptr %body, align 8, !dbg !95, !tbaa !6
  %i13 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %i14 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %add = add i64 %i14, %call4, !dbg !95
  %call15 = call i64 @slice(i64 %body12, i64 %i13, i64 %add), !dbg !95
  %streq = call i64 @str_eq(i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !95
  %cond16 = trunc i64 %streq to i1, !dbg !95
  br i1 %cond16, label %then17, label %else18, !dbg !95

while.end:                                        ; preds = %while.cond
  %key_pos24 = load i64, ptr %key_pos, align 8, !dbg !96, !tbaa !6
  %lt = icmp slt i64 %key_pos24, 0, !dbg !96
  %lt.i64 = zext i1 %lt to i64, !dbg !96
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !96
  br i1 %cond25, label %then26, label %else27, !dbg !96

then17:                                           ; preds = %while.body
  %i20 = load i64, ptr %i, align 8, !dbg !97, !tbaa !6
  store i64 %i20, ptr %key_pos, align 8, !dbg !97, !tbaa !6
  %add21 = add i64 %call2, 1, !dbg !98
  store i64 %add21, ptr %i, align 8, !dbg !98, !tbaa !6
  br label %merge19, !dbg !98

else18:                                           ; preds = %while.body
  %i22 = load i64, ptr %i, align 8, !dbg !96, !tbaa !6
  %add23 = add i64 %i22, 1, !dbg !96
  store i64 %add23, ptr %i, align 8, !dbg !96, !tbaa !6
  br label %merge19, !dbg !96

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %add21, %then17 ], [ %add23, %else18 ], !dbg !96
  br label %while.cond, !dbg !96

then26:                                           ; preds = %while.end
  %result29 = load i64, ptr %result, align 8, !dbg !99, !tbaa !6
  ret i64 %result29, !dbg !99

else27:                                           ; preds = %while.end
  br label %merge28, !dbg !99

merge28:                                          ; preds = %else27
  %p = alloca i64, align 8, !dbg !100
  %key_pos30 = load i64, ptr %key_pos, align 8, !dbg !100, !tbaa !6
  %add31 = add i64 %key_pos30, %call4, !dbg !100
  store i64 %add31, ptr %p, align 8, !dbg !100, !tbaa !6
    #dbg_declare(ptr %p, !70, !DIExpression(), !101)
  %bracket = alloca i64, align 8, !dbg !102
  store i64 -1, ptr %bracket, align 8, !dbg !102, !tbaa !6
    #dbg_declare(ptr %bracket, !71, !DIExpression(), !103)
  br label %while.cond32, !dbg !104

while.cond32:                                     ; preds = %merge46, %merge28
  %p35 = load i64, ptr %p, align 8, !dbg !104, !tbaa !6
  %lt36 = icmp slt i64 %p35, %call2, !dbg !104
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !104
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !104
  br i1 %cond38, label %while.body33, label %while.end34, !dbg !104

while.body33:                                     ; preds = %while.cond32
  %body39 = load i64, ptr %body, align 8, !dbg !105, !tbaa !6
  %p40 = load i64, ptr %p, align 8, !dbg !105, !tbaa !6
  %chr = call i64 @byte_at(i64 %body39, i64 %p40), !dbg !105
  %c = alloca i64, align 8, !dbg !105
  store i64 %chr, ptr %c, align 8, !dbg !105
    #dbg_declare(ptr %c, !72, !DIExpression(), !106)
  %eq41 = icmp eq i64 %chr, 91, !dbg !105
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !105
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !105
  br i1 %cond43, label %then44, label %else45, !dbg !105

while.end34:                                      ; preds = %while.cond32
  %bracket79 = load i64, ptr %bracket, align 8, !dbg !107, !tbaa !6
  %lt80 = icmp slt i64 %bracket79, 0, !dbg !107
  %lt.i6481 = zext i1 %lt80 to i64, !dbg !107
  %cond82 = trunc i64 %lt.i6481 to i1, !dbg !107
  br i1 %cond82, label %then83, label %else84, !dbg !107

then44:                                           ; preds = %while.body33
  %p47 = load i64, ptr %p, align 8, !dbg !108, !tbaa !6
  store i64 %p47, ptr %bracket, align 8, !dbg !108, !tbaa !6
  %add48 = add i64 %call2, 1, !dbg !109
  store i64 %add48, ptr %p, align 8, !dbg !109, !tbaa !6
  br label %merge46, !dbg !109

else45:                                           ; preds = %while.body33
  %eq49 = icmp eq i64 %chr, 32, !dbg !109
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !109
  %or.l = trunc i64 %eq.i6450 to i1, !dbg !109
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !109

merge46:                                          ; preds = %merge74, %then44
  %ifval78 = phi i64 [ %add48, %then44 ], [ %add76, %merge74 ], !dbg !107
  br label %while.cond32, !dbg !107

or.rhs:                                           ; preds = %else45
  %eq51 = icmp eq i64 %chr, 9, !dbg !109
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !109
  br label %or.merge, !dbg !109

or.merge:                                         ; preds = %or.rhs, %else45
  %or = phi i64 [ 1, %else45 ], [ %eq.i6452, %or.rhs ], !dbg !109
  %or.l53 = trunc i64 %or to i1, !dbg !109
  br i1 %or.l53, label %or.merge55, label %or.rhs54, !dbg !109

or.rhs54:                                         ; preds = %or.merge
  %eq56 = icmp eq i64 %chr, 10, !dbg !109
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !109
  br label %or.merge55, !dbg !109

or.merge55:                                       ; preds = %or.rhs54, %or.merge
  %or58 = phi i64 [ 1, %or.merge ], [ %eq.i6457, %or.rhs54 ], !dbg !109
  %or.l59 = trunc i64 %or58 to i1, !dbg !109
  br i1 %or.l59, label %or.merge61, label %or.rhs60, !dbg !109

or.rhs60:                                         ; preds = %or.merge55
  %eq62 = icmp eq i64 %chr, 13, !dbg !109
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !109
  br label %or.merge61, !dbg !109

or.merge61:                                       ; preds = %or.rhs60, %or.merge55
  %or64 = phi i64 [ 1, %or.merge55 ], [ %eq.i6463, %or.rhs60 ], !dbg !109
  %or.l65 = trunc i64 %or64 to i1, !dbg !109
  br i1 %or.l65, label %or.merge67, label %or.rhs66, !dbg !109

or.rhs66:                                         ; preds = %or.merge61
  %eq68 = icmp eq i64 %chr, 58, !dbg !109
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !109
  br label %or.merge67, !dbg !109

or.merge67:                                       ; preds = %or.rhs66, %or.merge61
  %or70 = phi i64 [ 1, %or.merge61 ], [ %eq.i6469, %or.rhs66 ], !dbg !109
  %cond71 = trunc i64 %or70 to i1, !dbg !109
  br i1 %cond71, label %then72, label %else73, !dbg !109

then72:                                           ; preds = %or.merge67
  %p75 = load i64, ptr %p, align 8, !dbg !110, !tbaa !6
  %add76 = add i64 %p75, 1, !dbg !110
  store i64 %add76, ptr %p, align 8, !dbg !110, !tbaa !6
  br label %merge74, !dbg !110

else73:                                           ; preds = %or.merge67
  %result77 = load i64, ptr %result, align 8, !dbg !107, !tbaa !6
  ret i64 %result77, !dbg !107

merge74:                                          ; preds = %then72
  br label %merge46, !dbg !107

then83:                                           ; preds = %while.end34
  %result86 = load i64, ptr %result, align 8, !dbg !111, !tbaa !6
  ret i64 %result86, !dbg !111

else84:                                           ; preds = %while.end34
  br label %merge85, !dbg !111

merge85:                                          ; preds = %else84
  %j = alloca i64, align 8, !dbg !112
  %bracket87 = load i64, ptr %bracket, align 8, !dbg !112, !tbaa !6
  %add88 = add i64 %bracket87, 1, !dbg !112
  store i64 %add88, ptr %j, align 8, !dbg !112, !tbaa !6
    #dbg_declare(ptr %j, !73, !DIExpression(), !113)
  br label %while.cond89, !dbg !114

while.cond89:                                     ; preds = %merge112, %merge85
  %j92 = load i64, ptr %j, align 8, !dbg !114, !tbaa !6
  %lt93 = icmp slt i64 %j92, %call2, !dbg !114
  %lt.i6494 = zext i1 %lt93 to i64, !dbg !114
  %cond95 = trunc i64 %lt.i6494 to i1, !dbg !114
  br i1 %cond95, label %while.body90, label %while.end91, !dbg !114

while.body90:                                     ; preds = %while.cond89
  %body96 = load i64, ptr %body, align 8, !dbg !115, !tbaa !6
  %j97 = load i64, ptr %j, align 8, !dbg !115, !tbaa !6
  %chr98 = call i64 @byte_at(i64 %body96, i64 %j97), !dbg !115
  %c99 = alloca i64, align 8, !dbg !115
  store i64 %chr98, ptr %c99, align 8, !dbg !115
    #dbg_declare(ptr %c99, !74, !DIExpression(), !116)
  %eq100 = icmp eq i64 %chr98, 93, !dbg !115
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !115
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !115
  br i1 %cond102, label %then103, label %else104, !dbg !115

while.end91:                                      ; preds = %while.cond89
  %result185 = load i64, ptr %result, align 8, !dbg !117, !tbaa !6
  ret i64 %result185, !dbg !117

then103:                                          ; preds = %while.body90
  %result106 = load i64, ptr %result, align 8, !dbg !118, !tbaa !6
  ret i64 %result106, !dbg !118

else104:                                          ; preds = %while.body90
  br label %merge105, !dbg !118

merge105:                                         ; preds = %else104
  %eq107 = icmp eq i64 %chr98, 34, !dbg !118
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !118
  %cond109 = trunc i64 %eq.i64108 to i1, !dbg !118
  br i1 %cond109, label %then110, label %else111, !dbg !118

then110:                                          ; preds = %merge105
  %j113 = load i64, ptr %j, align 8, !dbg !119, !tbaa !6
  %add114 = add i64 %j113, 1, !dbg !119
  %start = alloca i64, align 8, !dbg !119
  store i64 %add114, ptr %start, align 8, !dbg !119
    #dbg_declare(ptr %start, !75, !DIExpression(), !120)
  %k = alloca i64, align 8, !dbg !121
  store i64 %add114, ptr %k, align 8, !dbg !121, !tbaa !6
    #dbg_declare(ptr %k, !76, !DIExpression(), !122)
  %close_pos = alloca i64, align 8, !dbg !123
  store i64 -1, ptr %close_pos, align 8, !dbg !123, !tbaa !6
    #dbg_declare(ptr %close_pos, !77, !DIExpression(), !124)
  br label %while.cond115, !dbg !125

else111:                                          ; preds = %merge105
  %eq151 = icmp eq i64 %chr98, 32, !dbg !126
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !126
  %or.l153 = trunc i64 %eq.i64152 to i1, !dbg !126
  br i1 %or.l153, label %or.merge155, label %or.rhs154, !dbg !126

merge112:                                         ; preds = %merge180, %merge142
  %ifval184 = phi i64 [ %add150, %merge142 ], [ %add182, %merge180 ], !dbg !127
  br label %while.cond89, !dbg !127

while.cond115:                                    ; preds = %merge130, %then110
  %k118 = load i64, ptr %k, align 8, !dbg !125, !tbaa !6
  %lt119 = icmp slt i64 %k118, %call2, !dbg !125
  %lt.i64120 = zext i1 %lt119 to i64, !dbg !125
  %cond121 = trunc i64 %lt.i64120 to i1, !dbg !125
  br i1 %cond121, label %while.body116, label %while.end117, !dbg !125

while.body116:                                    ; preds = %while.cond115
  %body122 = load i64, ptr %body, align 8, !dbg !125, !tbaa !6
  %k123 = load i64, ptr %k, align 8, !dbg !125, !tbaa !6
  %chr124 = call i64 @byte_at(i64 %body122, i64 %k123), !dbg !125
  %eq125 = icmp eq i64 %chr124, 34, !dbg !125
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !125
  %cond127 = trunc i64 %eq.i64126 to i1, !dbg !125
  br i1 %cond127, label %then128, label %else129, !dbg !125

while.end117:                                     ; preds = %while.cond115
  %close_pos136 = load i64, ptr %close_pos, align 8, !dbg !128, !tbaa !6
  %lt137 = icmp slt i64 %close_pos136, 0, !dbg !128
  %lt.i64138 = zext i1 %lt137 to i64, !dbg !128
  %cond139 = trunc i64 %lt.i64138 to i1, !dbg !128
  br i1 %cond139, label %then140, label %else141, !dbg !128

then128:                                          ; preds = %while.body116
  %k131 = load i64, ptr %k, align 8, !dbg !129, !tbaa !6
  store i64 %k131, ptr %close_pos, align 8, !dbg !129, !tbaa !6
  %add132 = add i64 %call2, 1, !dbg !130
  store i64 %add132, ptr %k, align 8, !dbg !130, !tbaa !6
  br label %merge130, !dbg !130

else129:                                          ; preds = %while.body116
  %k133 = load i64, ptr %k, align 8, !dbg !128, !tbaa !6
  %add134 = add i64 %k133, 1, !dbg !128
  store i64 %add134, ptr %k, align 8, !dbg !128, !tbaa !6
  br label %merge130, !dbg !128

merge130:                                         ; preds = %else129, %then128
  %ifval135 = phi i64 [ %add132, %then128 ], [ %add134, %else129 ], !dbg !128
  br label %while.cond115, !dbg !128

then140:                                          ; preds = %while.end117
  %result143 = load i64, ptr %result, align 8, !dbg !131, !tbaa !6
  ret i64 %result143, !dbg !131

else141:                                          ; preds = %while.end117
  br label %merge142, !dbg !131

merge142:                                         ; preds = %else141
  %body144 = load i64, ptr %body, align 8, !dbg !132, !tbaa !6
  %close_pos145 = load i64, ptr %close_pos, align 8, !dbg !132, !tbaa !6
  %call146 = call i64 @slice(i64 %body144, i64 %add114, i64 %close_pos145), !dbg !132
  %ver = alloca i64, align 8, !dbg !132
  store i64 %call146, ptr %ver, align 8, !dbg !132
    #dbg_declare(ptr %ver, !78, !DIExpression(), !133)
  %result147 = load i64, ptr %result, align 8, !dbg !132, !tbaa !6
  %call148 = call i64 @List.push(i64 %result147, i64 %call146), !dbg !132
  %close_pos149 = load i64, ptr %close_pos, align 8, !dbg !126, !tbaa !6
  %add150 = add i64 %close_pos149, 1, !dbg !126
  store i64 %add150, ptr %j, align 8, !dbg !126, !tbaa !6
  br label %merge112, !dbg !126

or.rhs154:                                        ; preds = %else111
  %eq156 = icmp eq i64 %chr98, 9, !dbg !126
  %eq.i64157 = zext i1 %eq156 to i64, !dbg !126
  br label %or.merge155, !dbg !126

or.merge155:                                      ; preds = %or.rhs154, %else111
  %or158 = phi i64 [ 1, %else111 ], [ %eq.i64157, %or.rhs154 ], !dbg !126
  %or.l159 = trunc i64 %or158 to i1, !dbg !126
  br i1 %or.l159, label %or.merge161, label %or.rhs160, !dbg !126

or.rhs160:                                        ; preds = %or.merge155
  %eq162 = icmp eq i64 %chr98, 10, !dbg !126
  %eq.i64163 = zext i1 %eq162 to i64, !dbg !126
  br label %or.merge161, !dbg !126

or.merge161:                                      ; preds = %or.rhs160, %or.merge155
  %or164 = phi i64 [ 1, %or.merge155 ], [ %eq.i64163, %or.rhs160 ], !dbg !126
  %or.l165 = trunc i64 %or164 to i1, !dbg !126
  br i1 %or.l165, label %or.merge167, label %or.rhs166, !dbg !126

or.rhs166:                                        ; preds = %or.merge161
  %eq168 = icmp eq i64 %chr98, 13, !dbg !126
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !126
  br label %or.merge167, !dbg !126

or.merge167:                                      ; preds = %or.rhs166, %or.merge161
  %or170 = phi i64 [ 1, %or.merge161 ], [ %eq.i64169, %or.rhs166 ], !dbg !126
  %or.l171 = trunc i64 %or170 to i1, !dbg !126
  br i1 %or.l171, label %or.merge173, label %or.rhs172, !dbg !126

or.rhs172:                                        ; preds = %or.merge167
  %eq174 = icmp eq i64 %chr98, 44, !dbg !126
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !126
  br label %or.merge173, !dbg !126

or.merge173:                                      ; preds = %or.rhs172, %or.merge167
  %or176 = phi i64 [ 1, %or.merge167 ], [ %eq.i64175, %or.rhs172 ], !dbg !126
  %cond177 = trunc i64 %or176 to i1, !dbg !126
  br i1 %cond177, label %then178, label %else179, !dbg !126

then178:                                          ; preds = %or.merge173
  %j181 = load i64, ptr %j, align 8, !dbg !134, !tbaa !6
  %add182 = add i64 %j181, 1, !dbg !134
  store i64 %add182, ptr %j, align 8, !dbg !134, !tbaa !6
  br label %merge180, !dbg !134

else179:                                          ; preds = %or.merge173
  %result183 = load i64, ptr %result, align 8, !dbg !127, !tbaa !6
  ret i64 %result183, !dbg !127

merge180:                                         ; preds = %then178
  br label %merge112, !dbg !127
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @byte_at(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @mod_resolve_fetch_versions(i64 %0, i64 %1) !dbg !135 {
entry:
  %base_url = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %base_url, align 8, !dbg !117
  %pkg = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %pkg, align 8, !dbg !117
  %empty = alloca i64, align 8, !dbg !140
  %call = call i64 @List.new(), !dbg !140
  store i64 %call, ptr %empty, align 8, !dbg !140, !tbaa !6
    #dbg_declare(ptr %empty, !137, !DIExpression(), !141)
  %base_url1 = load i64, ptr %base_url, align 8, !dbg !140, !tbaa !6
  %streq = call i64 @str_eq(i64 %base_url1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !140
  %cond = trunc i64 %streq to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  %empty2 = load i64, ptr %empty, align 8, !dbg !142, !tbaa !6
  ret i64 %empty2, !dbg !142

else:                                             ; preds = %entry
  br label %merge, !dbg !142

merge:                                            ; preds = %else
  %pkg3 = load i64, ptr %pkg, align 8, !dbg !142, !tbaa !6
  %call4 = call i64 @registry_client_validate_pkg_name(i64 %pkg3), !dbg !142
  %not.cmp = icmp eq i64 %call4, 0, !dbg !142
  %not = zext i1 %not.cmp to i64, !dbg !142
  %cond5 = trunc i64 %not to i1, !dbg !142
  br i1 %cond5, label %then6, label %else7, !dbg !142

then6:                                            ; preds = %merge
  %empty9 = load i64, ptr %empty, align 8, !dbg !143, !tbaa !6
  ret i64 %empty9, !dbg !143

else7:                                            ; preds = %merge
  br label %merge8, !dbg !143

merge8:                                           ; preds = %else7
  %base_url10 = load i64, ptr %base_url, align 8, !dbg !144, !tbaa !6
  %pkg11 = load i64, ptr %pkg, align 8, !dbg !144, !tbaa !6
  %call12 = call i64 @registry_client_fetch_index(i64 %base_url10, i64 %pkg11), !dbg !144
  %resp = alloca i64, align 8, !dbg !144
  store i64 %call12, ptr %resp, align 8, !dbg !144
    #dbg_declare(ptr %resp, !138, !DIExpression(), !145)
  %call13 = call i64 @registry_fetch_result_ok(i64 %call12), !dbg !144
  %not.cmp14 = icmp eq i64 %call13, 0, !dbg !144
  %not15 = zext i1 %not.cmp14 to i64, !dbg !144
  %cond16 = trunc i64 %not15 to i1, !dbg !144
  br i1 %cond16, label %then17, label %else18, !dbg !144

then17:                                           ; preds = %merge8
  %empty20 = load i64, ptr %empty, align 8, !dbg !146, !tbaa !6
  ret i64 %empty20, !dbg !146

else18:                                           ; preds = %merge8
  br label %merge19, !dbg !146

merge19:                                          ; preds = %else18
  %call21 = call i64 @registry_fetch_result_body(i64 %call12), !dbg !147
  %body = alloca i64, align 8, !dbg !147
  store i64 %call21, ptr %body, align 8, !dbg !147
    #dbg_declare(ptr %body, !139, !DIExpression(), !148)
  %call22 = call i64 @registry_index_parse_all_versions(i64 %call21), !dbg !149
  ret i64 %call22, !dbg !149
}

declare i64 @registry_client_validate_pkg_name(i64)

declare i64 @registry_client_fetch_index(i64, i64)

declare i64 @registry_fetch_result_ok(i64)

declare i64 @registry_fetch_result_body(i64)

define i64 @mod_resolve_from_manifest(i64 %0, i64 %1) !dbg !150 {
entry:
  %manifest_text = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %manifest_text, align 8, !dbg !149
  %registry_url = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %registry_url, align 8, !dbg !149
  %result = alloca i64, align 8, !dbg !174
  %call = call i64 @mod_resolve_empty_result(), !dbg !174
  store i64 %call, ptr %result, align 8, !dbg !174, !tbaa !6
    #dbg_declare(ptr %result, !152, !DIExpression(), !175)
  %manifest_text1 = load i64, ptr %manifest_text, align 8, !dbg !176, !tbaa !6
  %call2 = call i64 @parse_manifest_from_text(i64 %manifest_text1), !dbg !176
  %parsed = alloca i64, align 8, !dbg !176
  store i64 %call2, ptr %parsed, align 8, !dbg !176
    #dbg_declare(ptr %parsed, !153, !DIExpression(), !177)
  %call3 = call i64 @manifest_parse_ok(i64 %call2), !dbg !176
  %not.cmp = icmp eq i64 %call3, 0, !dbg !176
  %not = zext i1 %not.cmp to i64, !dbg !176
  %cond = trunc i64 %not to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %result4 = load i64, ptr %result, align 8, !dbg !176, !tbaa !6
  %s.ptr = inttoptr i64 %result4 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !176
  %errors = load i64, ptr %field, align 8, !dbg !176
  %call5 = call i64 @List.push(i64 %errors, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !176
  %result6 = load i64, ptr %result, align 8, !dbg !178, !tbaa !6
  ret i64 %result6, !dbg !178

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else
  %call7 = call i64 @manifest_parse_dep_count(i64 %call2), !dbg !179
  %dep_count = alloca i64, align 8, !dbg !179
  store i64 %call7, ptr %dep_count, align 8, !dbg !179
    #dbg_declare(ptr %dep_count, !154, !DIExpression(), !180)
  %eq = icmp eq i64 %call7, 0, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond8, label %then9, label %else10, !dbg !179

then9:                                            ; preds = %merge
  %result12 = load i64, ptr %result, align 8, !dbg !181, !tbaa !6
  %s.ptr13 = inttoptr i64 %result12 to ptr, !dbg !181
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !181
  store i64 1, ptr %field14, align 8, !dbg !181
  %result15 = load i64, ptr %result, align 8, !dbg !182, !tbaa !6
  ret i64 %result15, !dbg !182

else10:                                           ; preds = %merge
  br label %merge11, !dbg !182

merge11:                                          ; preds = %else10
  %graph = alloca i64, align 8, !dbg !183
  %call16 = call i64 @create_dep_graph(), !dbg !183
  store i64 %call16, ptr %graph, align 8, !dbg !183, !tbaa !6
    #dbg_declare(ptr %graph, !155, !DIExpression(), !184)
  %di = alloca i64, align 8, !dbg !185
  store i64 0, ptr %di, align 8, !dbg !185, !tbaa !6
    #dbg_declare(ptr %di, !156, !DIExpression(), !186)
  br label %while.cond, !dbg !187

while.cond:                                       ; preds = %merge66, %merge11
  %di17 = load i64, ptr %di, align 8, !dbg !187, !tbaa !6
  %lt = icmp slt i64 %di17, %call7, !dbg !187
  %lt.i64 = zext i1 %lt to i64, !dbg !187
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !187
  br i1 %cond18, label %while.body, label %while.end, !dbg !187

while.body:                                       ; preds = %while.cond
  %di19 = load i64, ptr %di, align 8, !dbg !188, !tbaa !6
  %call20 = call i64 @manifest_parse_dep_name(i64 %call2, i64 %di19), !dbg !188
  %dep_name = alloca i64, align 8, !dbg !188
  store i64 %call20, ptr %dep_name, align 8, !dbg !188
    #dbg_declare(ptr %dep_name, !157, !DIExpression(), !189)
  %di21 = load i64, ptr %di, align 8, !dbg !190, !tbaa !6
  %call22 = call i64 @manifest_parse_dep_version(i64 %call2, i64 %di21), !dbg !190
  %dep_ver = alloca i64, align 8, !dbg !190
  store i64 %call22, ptr %dep_ver, align 8, !dbg !190
    #dbg_declare(ptr %dep_ver, !158, !DIExpression(), !191)
  %reg_pkg = alloca i64, align 8, !dbg !192
  store i64 %call20, ptr %reg_pkg, align 8, !dbg !192, !tbaa !6
    #dbg_declare(ptr %reg_pkg, !159, !DIExpression(), !193)
  %call23 = call i64 @len(i64 %call20), !dbg !192
  %gt = icmp sgt i64 %call23, 0, !dbg !192
  %gt.i64 = zext i1 %gt to i64, !dbg !192
  %cond24 = trunc i64 %gt.i64 to i1, !dbg !192
  br i1 %cond24, label %then25, label %else26, !dbg !192

while.end:                                        ; preds = %while.cond
  %graph82 = load i64, ptr %graph, align 8, !dbg !194, !tbaa !6
  %ref83 = load ptr, ptr %graph, align 8, !dbg !194, !tbaa !195
  %call84 = call i64 @resolve_all(ptr %ref83), !dbg !194
  %resolution = alloca i64, align 8, !dbg !194
  store i64 %call84, ptr %resolution, align 8, !dbg !194
    #dbg_declare(ptr %resolution, !164, !DIExpression(), !197)
  %s.ptr85 = inttoptr i64 %call84 to ptr, !dbg !194
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 0, !dbg !194
  %success = load i64, ptr %field86, align 8, !dbg !194
  %cond87 = trunc i64 %success to i1, !dbg !194
  br i1 %cond87, label %then88, label %else89, !dbg !194

then25:                                           ; preds = %while.body
  %chr = call i64 @byte_at(i64 %call20, i64 0), !dbg !192
  %eq28 = icmp eq i64 %chr, 64, !dbg !192
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !192
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !192
  br i1 %cond30, label %then31, label %else32, !dbg !192

else26:                                           ; preds = %while.body
  br label %merge27, !dbg !198

merge27:                                          ; preds = %else26, %merge33
  %ifval36 = phi i64 [ %ifval, %merge33 ], [ 0, %else26 ], !dbg !198
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !199
  %reg_pkg37 = load i64, ptr %reg_pkg, align 8, !dbg !199, !tbaa !6
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !199
  store i64 %reg_pkg37, ptr %field38, align 8, !dbg !199
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !199
  store i64 %call22, ptr %field39, align 8, !dbg !199
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !199
  store i64 0, ptr %field40, align 8, !dbg !199
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field41, align 8, !dbg !199
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !199
  %req = alloca i64, align 8, !dbg !199
  store i64 %struct.i64, ptr %req, align 8, !dbg !199
    #dbg_declare(ptr %req, !160, !DIExpression(), !200)
  %graph42 = load i64, ptr %graph, align 8, !dbg !199, !tbaa !6
  %ref = load ptr, ptr %graph, align 8, !dbg !199, !tbaa !195
  %call43 = call i64 @add_requirement(ptr %ref, i64 %struct.i64), !dbg !199
  %registry_url44 = load i64, ptr %registry_url, align 8, !dbg !201, !tbaa !6
  %reg_pkg45 = load i64, ptr %reg_pkg, align 8, !dbg !201, !tbaa !6
  %call46 = call i64 @mod_resolve_fetch_versions(i64 %registry_url44, i64 %reg_pkg45), !dbg !201
  %versions = alloca i64, align 8, !dbg !201
  store i64 %call46, ptr %versions, align 8, !dbg !201
    #dbg_declare(ptr %versions, !161, !DIExpression(), !202)
  %vi = alloca i64, align 8, !dbg !203
  store i64 0, ptr %vi, align 8, !dbg !203, !tbaa !6
    #dbg_declare(ptr %vi, !162, !DIExpression(), !204)
  br label %while.cond47, !dbg !205

then31:                                           ; preds = %then25
  %call34 = call i64 @len(i64 %call20), !dbg !198
  %call35 = call i64 @slice(i64 %call20, i64 1, i64 %call34), !dbg !198
  store i64 %call35, ptr %reg_pkg, align 8, !dbg !198, !tbaa !6
  br label %merge33, !dbg !198

else32:                                           ; preds = %then25
  br label %merge33, !dbg !198

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ %call35, %then31 ], [ 0, %else32 ], !dbg !198
  br label %merge27, !dbg !198

while.cond47:                                     ; preds = %while.body48, %merge27
  %vi50 = load i64, ptr %vi, align 8, !dbg !205, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %call46), !dbg !205
  %lt51 = icmp slt i64 %vi50, %tlen, !dbg !205
  %lt.i6452 = zext i1 %lt51 to i64, !dbg !205
  %cond53 = trunc i64 %lt.i6452 to i1, !dbg !205
  br i1 %cond53, label %while.body48, label %while.end49, !dbg !205

while.body48:                                     ; preds = %while.cond47
  %vi54 = load i64, ptr %vi, align 8, !dbg !206, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %call46, i64 %vi54), !dbg !206
  %v = alloca i64, align 8, !dbg !206
  store i64 %tget, ptr %v, align 8, !dbg !206
    #dbg_declare(ptr %v, !163, !DIExpression(), !207)
  %graph55 = load i64, ptr %graph, align 8, !dbg !206, !tbaa !6
  %ref56 = load ptr, ptr %graph, align 8, !dbg !206, !tbaa !195
  %reg_pkg57 = load i64, ptr %reg_pkg, align 8, !dbg !206, !tbaa !6
  %call58 = call i64 @add_available(ptr %ref56, i64 %reg_pkg57, i64 %tget), !dbg !206
  %vi59 = load i64, ptr %vi, align 8, !dbg !208, !tbaa !6
  %add = add i64 %vi59, 1, !dbg !208
  store i64 %add, ptr %vi, align 8, !dbg !208, !tbaa !6
  br label %while.cond47, !dbg !208

while.end49:                                      ; preds = %while.cond47
  %tlen60 = call i64 @__typed_list_len(i64 %call46), !dbg !208
  %eq61 = icmp eq i64 %tlen60, 0, !dbg !208
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !208
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !208
  br i1 %cond63, label %then64, label %else65, !dbg !208

then64:                                           ; preds = %while.end49
  %registry_url67 = load i64, ptr %registry_url, align 8, !dbg !208, !tbaa !6
  %streq = call i64 @str_eq(i64 %registry_url67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !208
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !208
  %strne = zext i1 %strne.cmp to i64, !dbg !208
  %cond68 = trunc i64 %strne to i1, !dbg !208
  br i1 %cond68, label %then69, label %else70, !dbg !208

else65:                                           ; preds = %while.end49
  br label %merge66, !dbg !208

merge66:                                          ; preds = %else65, %merge71
  %ifval79 = phi i64 [ %ifval78, %merge71 ], [ 0, %else65 ], !dbg !208
  %di80 = load i64, ptr %di, align 8, !dbg !209, !tbaa !6
  %add81 = add i64 %di80, 1, !dbg !209
  store i64 %add81, ptr %di, align 8, !dbg !209, !tbaa !6
  br label %while.cond, !dbg !209

then69:                                           ; preds = %then64
  %result72 = load i64, ptr %result, align 8, !dbg !208, !tbaa !6
  %s.ptr73 = inttoptr i64 %result72 to ptr, !dbg !208
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 4, !dbg !208
  %warnings = load i64, ptr %field74, align 8, !dbg !208
  %reg_pkg75 = load i64, ptr %reg_pkg, align 8, !dbg !208, !tbaa !6
  %call76 = call i64 @mr_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %reg_pkg75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !208
  %call77 = call i64 @List.push(i64 %warnings, i64 %call76), !dbg !208
  br label %merge71, !dbg !208

else70:                                           ; preds = %then64
  br label %merge71, !dbg !208

merge71:                                          ; preds = %else70, %then69
  %ifval78 = phi i64 [ %call77, %then69 ], [ 0, %else70 ], !dbg !208
  br label %merge66, !dbg !208

then88:                                           ; preds = %while.end
  %result91 = load i64, ptr %result, align 8, !dbg !210, !tbaa !6
  %s.ptr92 = inttoptr i64 %result91 to ptr, !dbg !210
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 0, !dbg !210
  store i64 1, ptr %field93, align 8, !dbg !210
  %s.ptr94 = inttoptr i64 %call84 to ptr, !dbg !211
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 1, !dbg !211
  %resolved = load i64, ptr %field95, align 8, !dbg !211
  %resolved96 = alloca i64, align 8, !dbg !211
  store i64 %resolved, ptr %resolved96, align 8, !dbg !211
    #dbg_declare(ptr %resolved96, !165, !DIExpression(), !212)
  %ri = alloca i64, align 8, !dbg !213
  store i64 0, ptr %ri, align 8, !dbg !213, !tbaa !6
    #dbg_declare(ptr %ri, !166, !DIExpression(), !214)
  br label %while.cond97, !dbg !215

else89:                                           ; preds = %while.end
  %result121 = load i64, ptr %result, align 8, !dbg !216, !tbaa !6
  %s.ptr122 = inttoptr i64 %result121 to ptr, !dbg !216
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 0, !dbg !216
  store i64 0, ptr %field123, align 8, !dbg !216
  br label %merge90, !dbg !216

merge90:                                          ; preds = %else89, %while.end99
  %ifval124 = phi i64 [ 0, %while.end99 ], [ 0, %else89 ], !dbg !216
  %s.ptr125 = inttoptr i64 %call84 to ptr, !dbg !217
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 3, !dbg !217
  %errors127 = load i64, ptr %field126, align 8, !dbg !217
  %res_errors = alloca i64, align 8, !dbg !217
  store i64 %errors127, ptr %res_errors, align 8, !dbg !217
    #dbg_declare(ptr %res_errors, !168, !DIExpression(), !218)
  %ei = alloca i64, align 8, !dbg !219
  store i64 0, ptr %ei, align 8, !dbg !219, !tbaa !6
    #dbg_declare(ptr %ei, !169, !DIExpression(), !220)
  br label %while.cond128, !dbg !221

while.cond97:                                     ; preds = %while.body98, %then88
  %ri100 = load i64, ptr %ri, align 8, !dbg !215, !tbaa !6
  %tlen101 = call i64 @__typed_list_len(i64 %resolved), !dbg !215
  %lt102 = icmp slt i64 %ri100, %tlen101, !dbg !215
  %lt.i64103 = zext i1 %lt102 to i64, !dbg !215
  %cond104 = trunc i64 %lt.i64103 to i1, !dbg !215
  br i1 %cond104, label %while.body98, label %while.end99, !dbg !215

while.body98:                                     ; preds = %while.cond97
  %ri105 = load i64, ptr %ri, align 8, !dbg !222, !tbaa !6
  %tget106 = call i64 @__typed_list_get_8(i64 %resolved, i64 %ri105), !dbg !222
  %dep = alloca i64, align 8, !dbg !222
  store i64 %tget106, ptr %dep, align 8, !dbg !222
    #dbg_declare(ptr %dep, !167, !DIExpression(), !223)
  %result107 = load i64, ptr %result, align 8, !dbg !222, !tbaa !6
  %s.ptr108 = inttoptr i64 %result107 to ptr, !dbg !222
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 1, !dbg !222
  %resolved_names = load i64, ptr %field109, align 8, !dbg !222
  %s.ptr110 = inttoptr i64 %tget106 to ptr, !dbg !222
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !222
  %package_name = load i64, ptr %field111, align 8, !dbg !222
  %call112 = call i64 @List.push(i64 %resolved_names, i64 %package_name), !dbg !222
  %result113 = load i64, ptr %result, align 8, !dbg !222, !tbaa !6
  %s.ptr114 = inttoptr i64 %result113 to ptr, !dbg !222
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 2, !dbg !222
  %resolved_versions = load i64, ptr %field115, align 8, !dbg !222
  %s.ptr116 = inttoptr i64 %tget106 to ptr, !dbg !222
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 1, !dbg !222
  %version = load i64, ptr %field117, align 8, !dbg !222
  %call118 = call i64 @List.push(i64 %resolved_versions, i64 %version), !dbg !222
  %ri119 = load i64, ptr %ri, align 8, !dbg !224, !tbaa !6
  %add120 = add i64 %ri119, 1, !dbg !224
  store i64 %add120, ptr %ri, align 8, !dbg !224, !tbaa !6
  br label %while.cond97, !dbg !224

while.end99:                                      ; preds = %while.cond97
  br label %merge90, !dbg !224

while.cond128:                                    ; preds = %while.body129, %merge90
  %ei131 = load i64, ptr %ei, align 8, !dbg !221, !tbaa !6
  %tlen132 = call i64 @__typed_list_len(i64 %errors127), !dbg !221
  %lt133 = icmp slt i64 %ei131, %tlen132, !dbg !221
  %lt.i64134 = zext i1 %lt133 to i64, !dbg !221
  %cond135 = trunc i64 %lt.i64134 to i1, !dbg !221
  br i1 %cond135, label %while.body129, label %while.end130, !dbg !221

while.body129:                                    ; preds = %while.cond128
  %ei136 = load i64, ptr %ei, align 8, !dbg !225, !tbaa !6
  %tget137 = call i64 @__typed_list_get_8(i64 %errors127, i64 %ei136), !dbg !225
  %e = alloca i64, align 8, !dbg !225
  store i64 %tget137, ptr %e, align 8, !dbg !225
    #dbg_declare(ptr %e, !170, !DIExpression(), !226)
  %result138 = load i64, ptr %result, align 8, !dbg !225, !tbaa !6
  %s.ptr139 = inttoptr i64 %result138 to ptr, !dbg !225
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 3, !dbg !225
  %errors141 = load i64, ptr %field140, align 8, !dbg !225
  %call142 = call i64 @List.push(i64 %errors141, i64 %tget137), !dbg !225
  %ei143 = load i64, ptr %ei, align 8, !dbg !227, !tbaa !6
  %add144 = add i64 %ei143, 1, !dbg !227
  store i64 %add144, ptr %ei, align 8, !dbg !227, !tbaa !6
  br label %while.cond128, !dbg !227

while.end130:                                     ; preds = %while.cond128
  %s.ptr145 = inttoptr i64 %call84 to ptr, !dbg !228
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 2, !dbg !228
  %warnings147 = load i64, ptr %field146, align 8, !dbg !228
  %res_warnings = alloca i64, align 8, !dbg !228
  store i64 %warnings147, ptr %res_warnings, align 8, !dbg !228
    #dbg_declare(ptr %res_warnings, !171, !DIExpression(), !229)
  %wi = alloca i64, align 8, !dbg !230
  store i64 0, ptr %wi, align 8, !dbg !230, !tbaa !6
    #dbg_declare(ptr %wi, !172, !DIExpression(), !231)
  br label %while.cond148, !dbg !232

while.cond148:                                    ; preds = %while.body149, %while.end130
  %wi151 = load i64, ptr %wi, align 8, !dbg !232, !tbaa !6
  %tlen152 = call i64 @__typed_list_len(i64 %warnings147), !dbg !232
  %lt153 = icmp slt i64 %wi151, %tlen152, !dbg !232
  %lt.i64154 = zext i1 %lt153 to i64, !dbg !232
  %cond155 = trunc i64 %lt.i64154 to i1, !dbg !232
  br i1 %cond155, label %while.body149, label %while.end150, !dbg !232

while.body149:                                    ; preds = %while.cond148
  %wi156 = load i64, ptr %wi, align 8, !dbg !233, !tbaa !6
  %tget157 = call i64 @__typed_list_get_8(i64 %warnings147, i64 %wi156), !dbg !233
  %w = alloca i64, align 8, !dbg !233
  store i64 %tget157, ptr %w, align 8, !dbg !233
    #dbg_declare(ptr %w, !173, !DIExpression(), !234)
  %result158 = load i64, ptr %result, align 8, !dbg !233, !tbaa !6
  %s.ptr159 = inttoptr i64 %result158 to ptr, !dbg !233
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 4, !dbg !233
  %warnings161 = load i64, ptr %field160, align 8, !dbg !233
  %call162 = call i64 @List.push(i64 %warnings161, i64 %tget157), !dbg !233
  %wi163 = load i64, ptr %wi, align 8, !dbg !235, !tbaa !6
  %add164 = add i64 %wi163, 1, !dbg !235
  store i64 %add164, ptr %wi, align 8, !dbg !235, !tbaa !6
  br label %while.cond148, !dbg !235

while.end150:                                     ; preds = %while.cond148
  %result165 = load i64, ptr %result, align 8, !dbg !236, !tbaa !6
  ret i64 %result165, !dbg !236
}

declare i64 @parse_manifest_from_text(i64)

declare i64 @manifest_parse_ok(i64)

declare i64 @manifest_parse_dep_count(i64)

declare i64 @create_dep_graph()

declare i64 @manifest_parse_dep_name(i64, i64)

declare i64 @manifest_parse_dep_version(i64, i64)

declare i64 @add_requirement(i64, i64)

declare i64 @add_available(i64, i64, i64)

declare i64 @resolve_all(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_resolve.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mr_cat2", linkageName: "mr_cat2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 19, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "mr_cat3", linkageName: "mr_cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 23, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "mr_cat4", linkageName: "mr_cat4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 27, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "mod_resolve_ok", linkageName: "mod_resolve_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 42, column: 52, scope: !14)
!16 = distinct !DISubprogram(name: "mod_resolve_count", linkageName: "mod_resolve_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "names", scope: !16, file: !1, line: 45, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocation(line: 45, column: 5, scope: !16)
!21 = !DILocation(line: 45, scope: !16)
!22 = !DILocation(line: 46, column: 5, scope: !16)
!23 = distinct !DISubprogram(name: "mod_resolve_name_at", linkageName: "mod_resolve_name_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25}
!25 = !DILocalVariable(name: "names", scope: !23, file: !1, line: 50, type: !19)
!26 = !DILocation(line: 50, column: 5, scope: !23)
!27 = !DILocation(line: 50, scope: !23)
!28 = !DILocation(line: 51, column: 5, scope: !23)
!29 = distinct !DISubprogram(name: "mod_resolve_version_at", linkageName: "mod_resolve_version_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "vers", scope: !29, file: !1, line: 55, type: !19)
!32 = !DILocation(line: 55, column: 5, scope: !29)
!33 = !DILocation(line: 55, scope: !29)
!34 = !DILocation(line: 56, column: 5, scope: !29)
!35 = distinct !DISubprogram(name: "mod_resolve_error_count", linkageName: "mod_resolve_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "errs", scope: !35, file: !1, line: 60, type: !19)
!38 = !DILocation(line: 60, column: 5, scope: !35)
!39 = !DILocation(line: 60, scope: !35)
!40 = !DILocation(line: 61, column: 5, scope: !35)
!41 = distinct !DISubprogram(name: "mod_resolve_error_at", linkageName: "mod_resolve_error_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "errs", scope: !41, file: !1, line: 65, type: !19)
!44 = !DILocation(line: 65, column: 5, scope: !41)
!45 = !DILocation(line: 65, scope: !41)
!46 = !DILocation(line: 66, column: 5, scope: !41)
!47 = distinct !DISubprogram(name: "mod_resolve_warning_count", linkageName: "mod_resolve_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49}
!49 = !DILocalVariable(name: "warns", scope: !47, file: !1, line: 70, type: !19)
!50 = !DILocation(line: 70, column: 5, scope: !47)
!51 = !DILocation(line: 70, scope: !47)
!52 = !DILocation(line: 71, column: 5, scope: !47)
!53 = distinct !DISubprogram(name: "mod_resolve_warning_at", linkageName: "mod_resolve_warning_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "warns", scope: !53, file: !1, line: 75, type: !19)
!56 = !DILocation(line: 75, column: 5, scope: !53)
!57 = !DILocation(line: 75, scope: !53)
!58 = !DILocation(line: 76, column: 5, scope: !53)
!59 = distinct !DISubprogram(name: "mod_resolve_empty_result", linkageName: "mod_resolve_empty_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 80, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "registry_index_parse_all_versions", linkageName: "registry_index_parse_all_versions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78}
!63 = !DILocalVariable(name: "result", scope: !61, file: !1, line: 97, type: !19)
!64 = !DILocalVariable(name: "n", scope: !61, file: !1, line: 98, type: !19)
!65 = !DILocalVariable(name: "key", scope: !61, file: !1, line: 102, type: !19)
!66 = !DILocalVariable(name: "klen", scope: !61, file: !1, line: 103, type: !19)
!67 = !DILocalVariable(name: "key_pos", scope: !61, file: !1, line: 106, type: !19)
!68 = !DILocalVariable(name: "i", scope: !61, file: !1, line: 107, type: !19)
!69 = !DILocalVariable(name: "limit", scope: !61, file: !1, line: 108, type: !19)
!70 = !DILocalVariable(name: "p", scope: !61, file: !1, line: 120, type: !19)
!71 = !DILocalVariable(name: "bracket", scope: !61, file: !1, line: 121, type: !19)
!72 = !DILocalVariable(name: "c", scope: !61, file: !1, line: 123, type: !19)
!73 = !DILocalVariable(name: "j", scope: !61, file: !1, line: 138, type: !19)
!74 = !DILocalVariable(name: "c", scope: !61, file: !1, line: 140, type: !19)
!75 = !DILocalVariable(name: "start", scope: !61, file: !1, line: 143, type: !19)
!76 = !DILocalVariable(name: "k", scope: !61, file: !1, line: 144, type: !19)
!77 = !DILocalVariable(name: "close_pos", scope: !61, file: !1, line: 145, type: !19)
!78 = !DILocalVariable(name: "ver", scope: !61, file: !1, line: 155, type: !19)
!79 = !DILocation(line: 97, column: 5, scope: !61)
!80 = !DILocation(line: 97, scope: !61)
!81 = !DILocation(line: 98, column: 5, scope: !61)
!82 = !DILocation(line: 98, scope: !61)
!83 = !DILocation(line: 99, column: 17, scope: !61)
!84 = !DILocation(line: 102, column: 5, scope: !61)
!85 = !DILocation(line: 102, scope: !61)
!86 = !DILocation(line: 103, column: 5, scope: !61)
!87 = !DILocation(line: 103, scope: !61)
!88 = !DILocation(line: 104, column: 19, scope: !61)
!89 = !DILocation(line: 106, column: 5, scope: !61)
!90 = !DILocation(line: 106, scope: !61)
!91 = !DILocation(line: 107, column: 5, scope: !61)
!92 = !DILocation(line: 107, scope: !61)
!93 = !DILocation(line: 108, column: 5, scope: !61)
!94 = !DILocation(line: 108, scope: !61)
!95 = !DILocation(line: 109, column: 5, scope: !61)
!96 = !DILocation(line: 114, column: 15, scope: !61)
!97 = !DILocation(line: 111, column: 21, scope: !61)
!98 = !DILocation(line: 112, column: 15, scope: !61)
!99 = !DILocation(line: 117, column: 22, scope: !61)
!100 = !DILocation(line: 120, column: 5, scope: !61)
!101 = !DILocation(line: 120, scope: !61)
!102 = !DILocation(line: 121, column: 5, scope: !61)
!103 = !DILocation(line: 121, scope: !61)
!104 = !DILocation(line: 122, column: 5, scope: !61)
!105 = !DILocation(line: 123, column: 9, scope: !61)
!106 = !DILocation(line: 123, scope: !61)
!107 = !DILocation(line: 131, column: 17, scope: !61)
!108 = !DILocation(line: 125, column: 21, scope: !61)
!109 = !DILocation(line: 126, column: 15, scope: !61)
!110 = !DILocation(line: 129, column: 19, scope: !61)
!111 = !DILocation(line: 135, column: 22, scope: !61)
!112 = !DILocation(line: 138, column: 5, scope: !61)
!113 = !DILocation(line: 138, scope: !61)
!114 = !DILocation(line: 139, column: 5, scope: !61)
!115 = !DILocation(line: 140, column: 9, scope: !61)
!116 = !DILocation(line: 140, scope: !61)
!117 = !DILocation(line: 166, column: 5, scope: !61)
!118 = !DILocation(line: 141, column: 22, scope: !61)
!119 = !DILocation(line: 143, column: 13, scope: !61)
!120 = !DILocation(line: 143, scope: !61)
!121 = !DILocation(line: 144, column: 13, scope: !61)
!122 = !DILocation(line: 144, scope: !61)
!123 = !DILocation(line: 145, column: 13, scope: !61)
!124 = !DILocation(line: 145, scope: !61)
!125 = !DILocation(line: 146, column: 13, scope: !61)
!126 = !DILocation(line: 157, column: 15, scope: !61)
!127 = !DILocation(line: 162, column: 17, scope: !61)
!128 = !DILocation(line: 151, column: 23, scope: !61)
!129 = !DILocation(line: 148, column: 31, scope: !61)
!130 = !DILocation(line: 149, column: 23, scope: !61)
!131 = !DILocation(line: 154, column: 32, scope: !61)
!132 = !DILocation(line: 155, column: 13, scope: !61)
!133 = !DILocation(line: 155, scope: !61)
!134 = !DILocation(line: 160, column: 19, scope: !61)
!135 = distinct !DISubprogram(name: "mod_resolve_fetch_versions", linkageName: "mod_resolve_fetch_versions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139}
!137 = !DILocalVariable(name: "empty", scope: !135, file: !1, line: 176, type: !19)
!138 = !DILocalVariable(name: "resp", scope: !135, file: !1, line: 179, type: !19)
!139 = !DILocalVariable(name: "body", scope: !135, file: !1, line: 181, type: !19)
!140 = !DILocation(line: 176, column: 5, scope: !135)
!141 = !DILocation(line: 176, scope: !135)
!142 = !DILocation(line: 177, column: 25, scope: !135)
!143 = !DILocation(line: 178, column: 53, scope: !135)
!144 = !DILocation(line: 179, column: 5, scope: !135)
!145 = !DILocation(line: 179, scope: !135)
!146 = !DILocation(line: 180, column: 46, scope: !135)
!147 = !DILocation(line: 181, column: 5, scope: !135)
!148 = !DILocation(line: 181, scope: !135)
!149 = !DILocation(line: 182, column: 5, scope: !135)
!150 = distinct !DISubprogram(name: "mod_resolve_from_manifest", linkageName: "mod_resolve_from_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173}
!152 = !DILocalVariable(name: "result", scope: !150, file: !1, line: 193, type: !19)
!153 = !DILocalVariable(name: "parsed", scope: !150, file: !1, line: 196, type: !19)
!154 = !DILocalVariable(name: "dep_count", scope: !150, file: !1, line: 202, type: !19)
!155 = !DILocalVariable(name: "graph", scope: !150, file: !1, line: 210, type: !19)
!156 = !DILocalVariable(name: "di", scope: !150, file: !1, line: 212, type: !19)
!157 = !DILocalVariable(name: "dep_name", scope: !150, file: !1, line: 214, type: !19)
!158 = !DILocalVariable(name: "dep_ver", scope: !150, file: !1, line: 215, type: !19)
!159 = !DILocalVariable(name: "reg_pkg", scope: !150, file: !1, line: 218, type: !19)
!160 = !DILocalVariable(name: "req", scope: !150, file: !1, line: 226, type: !19)
!161 = !DILocalVariable(name: "versions", scope: !150, file: !1, line: 235, type: !19)
!162 = !DILocalVariable(name: "vi", scope: !150, file: !1, line: 236, type: !19)
!163 = !DILocalVariable(name: "v", scope: !150, file: !1, line: 238, type: !19)
!164 = !DILocalVariable(name: "resolution", scope: !150, file: !1, line: 254, type: !19)
!165 = !DILocalVariable(name: "resolved", scope: !150, file: !1, line: 259, type: !19)
!166 = !DILocalVariable(name: "ri", scope: !150, file: !1, line: 260, type: !19)
!167 = !DILocalVariable(name: "dep", scope: !150, file: !1, line: 262, type: !19)
!168 = !DILocalVariable(name: "res_errors", scope: !150, file: !1, line: 272, type: !19)
!169 = !DILocalVariable(name: "ei", scope: !150, file: !1, line: 273, type: !19)
!170 = !DILocalVariable(name: "e", scope: !150, file: !1, line: 275, type: !19)
!171 = !DILocalVariable(name: "res_warnings", scope: !150, file: !1, line: 281, type: !19)
!172 = !DILocalVariable(name: "wi", scope: !150, file: !1, line: 282, type: !19)
!173 = !DILocalVariable(name: "w", scope: !150, file: !1, line: 284, type: !19)
!174 = !DILocation(line: 193, column: 5, scope: !150)
!175 = !DILocation(line: 193, scope: !150)
!176 = !DILocation(line: 196, column: 5, scope: !150)
!177 = !DILocation(line: 196, scope: !150)
!178 = !DILocation(line: 199, column: 9, scope: !150)
!179 = !DILocation(line: 202, column: 5, scope: !150)
!180 = !DILocation(line: 202, scope: !150)
!181 = !DILocation(line: 205, column: 19, scope: !150)
!182 = !DILocation(line: 206, column: 9, scope: !150)
!183 = !DILocation(line: 210, column: 5, scope: !150)
!184 = !DILocation(line: 210, scope: !150)
!185 = !DILocation(line: 212, column: 5, scope: !150)
!186 = !DILocation(line: 212, scope: !150)
!187 = !DILocation(line: 213, column: 5, scope: !150)
!188 = !DILocation(line: 214, column: 9, scope: !150)
!189 = !DILocation(line: 214, scope: !150)
!190 = !DILocation(line: 215, column: 9, scope: !150)
!191 = !DILocation(line: 215, scope: !150)
!192 = !DILocation(line: 218, column: 9, scope: !150)
!193 = !DILocation(line: 218, scope: !150)
!194 = !DILocation(line: 254, column: 5, scope: !150)
!195 = !{!196, !196, i64 0}
!196 = !{!"vela_ptr", !8, i64 0}
!197 = !DILocation(line: 254, scope: !150)
!198 = !DILocation(line: 221, column: 25, scope: !150)
!199 = !DILocation(line: 226, column: 9, scope: !150)
!200 = !DILocation(line: 226, scope: !150)
!201 = !DILocation(line: 235, column: 9, scope: !150)
!202 = !DILocation(line: 235, scope: !150)
!203 = !DILocation(line: 236, column: 9, scope: !150)
!204 = !DILocation(line: 236, scope: !150)
!205 = !DILocation(line: 237, column: 9, scope: !150)
!206 = !DILocation(line: 238, column: 13, scope: !150)
!207 = !DILocation(line: 238, scope: !150)
!208 = !DILocation(line: 240, column: 16, scope: !150)
!209 = !DILocation(line: 250, column: 12, scope: !150)
!210 = !DILocation(line: 257, column: 19, scope: !150)
!211 = !DILocation(line: 259, column: 9, scope: !150)
!212 = !DILocation(line: 259, scope: !150)
!213 = !DILocation(line: 260, column: 9, scope: !150)
!214 = !DILocation(line: 260, scope: !150)
!215 = !DILocation(line: 261, column: 9, scope: !150)
!216 = !DILocation(line: 268, column: 19, scope: !150)
!217 = !DILocation(line: 272, column: 5, scope: !150)
!218 = !DILocation(line: 272, scope: !150)
!219 = !DILocation(line: 273, column: 5, scope: !150)
!220 = !DILocation(line: 273, scope: !150)
!221 = !DILocation(line: 274, column: 5, scope: !150)
!222 = !DILocation(line: 262, column: 13, scope: !150)
!223 = !DILocation(line: 262, scope: !150)
!224 = !DILocation(line: 265, column: 16, scope: !150)
!225 = !DILocation(line: 275, column: 9, scope: !150)
!226 = !DILocation(line: 275, scope: !150)
!227 = !DILocation(line: 277, column: 12, scope: !150)
!228 = !DILocation(line: 281, column: 5, scope: !150)
!229 = !DILocation(line: 281, scope: !150)
!230 = !DILocation(line: 282, column: 5, scope: !150)
!231 = !DILocation(line: 282, scope: !150)
!232 = !DILocation(line: 283, column: 5, scope: !150)
!233 = !DILocation(line: 284, column: 9, scope: !150)
!234 = !DILocation(line: 284, scope: !150)
!235 = !DILocation(line: 286, column: 12, scope: !150)
!236 = !DILocation(line: 289, column: 5, scope: !150)

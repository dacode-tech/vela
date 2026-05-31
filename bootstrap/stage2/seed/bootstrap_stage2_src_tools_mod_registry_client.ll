; ModuleID = 'bootstrap/stage2/src/tools/mod/registry_client.vl'
source_filename = "bootstrap/stage2/src/tools/mod/registry_client.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.9 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"/v1/packages/\00" }>
@.vstr.10 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"/index.json\00" }>
@.vstr.11 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"/v1/packages/\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.16 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"registry: \00" }>
@.vstr.17 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" not found\00" }>
@.vstr.18 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"registry: HTTP \00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.20 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"registry: invalid pkg name '\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.22 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"registry: invalid pkg name '\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.24 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"registry: invalid version '\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.26 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"registry: invalid filename '\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"\22versions\22\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @RegistryFetchResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @RegistryFetchResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegistryFetchResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @RegistryFetchResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegistryFetchResult.__field_get_status_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %status_code = load i64, ptr %f.ptr, align 8
  ret i64 %status_code
}

define i64 @RegistryFetchResult.__field_set_status_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegistryFetchResult.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @RegistryFetchResult.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegistryFetchResult.__field_get_content_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %content_type = load i64, ptr %f.ptr, align 8
  ret i64 %content_type
}

define i64 @RegistryFetchResult.__field_set_content_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @registry_fetch_result_ok(i64 %0) !dbg !2 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %ok = load i64, ptr %field, align 8, !dbg !5
  ret i64 %ok, !dbg !5
}

define i64 @registry_fetch_result_error_msg(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %error_msg = load i64, ptr %field, align 8, !dbg !11
  ret i64 %error_msg, !dbg !11
}

define i64 @registry_fetch_result_status_code(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %r, align 8, !dbg !11
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  %status_code = load i64, ptr %field, align 8, !dbg !13
  ret i64 %status_code, !dbg !13
}

define i64 @registry_fetch_result_body(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  %body = load i64, ptr %field, align 8, !dbg !15
  ret i64 %body, !dbg !15
}

define i64 @registry_fetch_result_content_type(i64 %0) !dbg !16 {
entry:
  %r = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %r, align 8, !dbg !15
  %r1 = load i64, ptr %r, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !17
  %content_type = load i64, ptr %field, align 8, !dbg !17
  ret i64 %content_type, !dbg !17
}

define i64 @registry_fetch_ok(i64 %0, i64 %1, i64 %2) !dbg !18 {
entry:
  %body = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %body, align 8, !dbg !17
  %content_type = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %content_type, align 8, !dbg !17
  %status_code = alloca i64, align 8, !dbg !17
  store i64 %2, ptr %status_code, align 8, !dbg !17
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 1, ptr %field, align 8, !dbg !19
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !19
  %status_code2 = load i64, ptr %status_code, align 8, !dbg !19, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 %status_code2, ptr %field3, align 8, !dbg !19
  %body4 = load i64, ptr %body, align 8, !dbg !19, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !19
  store i64 %body4, ptr %field5, align 8, !dbg !19
  %content_type6 = load i64, ptr %content_type, align 8, !dbg !19, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !19
  store i64 %content_type6, ptr %field7, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  ret i64 %struct.i64, !dbg !19
}

declare noalias ptr @malloc(i32)

define i64 @registry_fetch_err(i64 %0) !dbg !20 {
entry:
  %msg = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %msg, align 8, !dbg !19
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 0, ptr %field, align 8, !dbg !21
  %msg1 = load i64, ptr %msg, align 8, !dbg !21, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 %msg1, ptr %field2, align 8, !dbg !21
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 0, ptr %field3, align 8, !dbg !21
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !21
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !21
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !21
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  ret i64 %struct.i64, !dbg !21
}

define i64 @registry_fetch_err_with_status(i64 %0, i64 %1) !dbg !22 {
entry:
  %msg = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %msg, align 8, !dbg !21
  %status_code = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %status_code, align 8, !dbg !21
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 0, ptr %field, align 8, !dbg !23
  %msg1 = load i64, ptr %msg, align 8, !dbg !23, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %msg1, ptr %field2, align 8, !dbg !23
  %status_code3 = load i64, ptr %status_code, align 8, !dbg !23, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %status_code3, ptr %field4, align 8, !dbg !23
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !23
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  ret i64 %struct.i64, !dbg !23
}

define internal i64 @rclient_cat2(i64 %0, i64 %1) !dbg !24 {
entry:
  %a = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %a, align 8, !dbg !23
  %b = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %b, align 8, !dbg !23
  %a1 = load i64, ptr %a, align 8, !dbg !25, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !25, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !25
  ret i64 %call, !dbg !25
}

define internal i64 @rclient_cat3(i64 %0, i64 %1, i64 %2) !dbg !26 {
entry:
  %a = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %a, align 8, !dbg !25
  %b = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %b, align 8, !dbg !25
  %c = alloca i64, align 8, !dbg !25
  store i64 %2, ptr %c, align 8, !dbg !25
  %a1 = load i64, ptr %a, align 8, !dbg !27, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !27, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !27
  %c3 = load i64, ptr %c, align 8, !dbg !27, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !27
  ret i64 %call4, !dbg !27
}

define internal i64 @rclient_cat4(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !28 {
entry:
  %a = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %a, align 8, !dbg !27
  %b = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %b, align 8, !dbg !27
  %c = alloca i64, align 8, !dbg !27
  store i64 %2, ptr %c, align 8, !dbg !27
  %d = alloca i64, align 8, !dbg !27
  store i64 %3, ptr %d, align 8, !dbg !27
  %a1 = load i64, ptr %a, align 8, !dbg !29, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !29, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !29
  %c3 = load i64, ptr %c, align 8, !dbg !29, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !29
  %d5 = load i64, ptr %d, align 8, !dbg !29, !tbaa !6
  %call6 = call i64 @__vela_string_concat(i64 %call4, i64 %d5), !dbg !29
  ret i64 %call6, !dbg !29
}

define internal i64 @rclient_is_alnum(i64 %0) !dbg !30 {
entry:
  %c = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %c, align 8, !dbg !29
  %c1 = load i64, ptr %c, align 8, !dbg !29, !tbaa !6
  %ge = icmp sge i64 %c1, 48, !dbg !29
  %ge.i64 = zext i1 %ge to i64, !dbg !29
  %cond = trunc i64 %ge.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !29, !tbaa !6
  %le = icmp sle i64 %c2, 57, !dbg !29
  %le.i64 = zext i1 %le to i64, !dbg !29
  %cond3 = trunc i64 %le.i64 to i1, !dbg !29
  br i1 %cond3, label %then4, label %else5, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !31
  %c7 = load i64, ptr %c, align 8, !dbg !31, !tbaa !6
  %ge8 = icmp sge i64 %c7, 65, !dbg !31
  %ge.i649 = zext i1 %ge8 to i64, !dbg !31
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !31
  br i1 %cond10, label %then11, label %else12, !dbg !31

then4:                                            ; preds = %then
  ret i64 1, !dbg !31

else5:                                            ; preds = %then
  br label %merge6, !dbg !31

merge6:                                           ; preds = %else5
  br label %merge, !dbg !31

then11:                                           ; preds = %merge
  %c14 = load i64, ptr %c, align 8, !dbg !31, !tbaa !6
  %le15 = icmp sle i64 %c14, 90, !dbg !31
  %le.i6416 = zext i1 %le15 to i64, !dbg !31
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !31
  br i1 %cond17, label %then18, label %else19, !dbg !31

else12:                                           ; preds = %merge
  br label %merge13, !dbg !32

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !32
  %c22 = load i64, ptr %c, align 8, !dbg !32, !tbaa !6
  %ge23 = icmp sge i64 %c22, 97, !dbg !32
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !32
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !32
  br i1 %cond25, label %then26, label %else27, !dbg !32

then18:                                           ; preds = %then11
  ret i64 1, !dbg !32

else19:                                           ; preds = %then11
  br label %merge20, !dbg !32

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !32

then26:                                           ; preds = %merge13
  %c29 = load i64, ptr %c, align 8, !dbg !32, !tbaa !6
  %le30 = icmp sle i64 %c29, 122, !dbg !32
  %le.i6431 = zext i1 %le30 to i64, !dbg !32
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !32
  br i1 %cond32, label %then33, label %else34, !dbg !32

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !33

merge28:                                          ; preds = %else27, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else27 ], !dbg !33
  ret i64 0, !dbg !34

then33:                                           ; preds = %then26
  ret i64 1, !dbg !33

else34:                                           ; preds = %then26
  br label %merge35, !dbg !33

merge35:                                          ; preds = %else34
  br label %merge28, !dbg !33
}

define internal i64 @rclient_is_pkg_char(i64 %0) !dbg !35 {
entry:
  %c = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %c, align 8, !dbg !34
  %c1 = load i64, ptr %c, align 8, !dbg !34, !tbaa !6
  %call = call i64 @rclient_is_alnum(i64 %c1), !dbg !34
  %cond = trunc i64 %call to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i64 1, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %c2 = load i64, ptr %c, align 8, !dbg !36, !tbaa !6
  %eq = icmp eq i64 %c2, 95, !dbg !36
  %eq.i64 = zext i1 %eq to i64, !dbg !36
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !36
  br i1 %cond3, label %then4, label %else5, !dbg !36

then4:                                            ; preds = %merge
  ret i64 1, !dbg !37

else5:                                            ; preds = %merge
  br label %merge6, !dbg !37

merge6:                                           ; preds = %else5
  %c7 = load i64, ptr %c, align 8, !dbg !37, !tbaa !6
  %eq8 = icmp eq i64 %c7, 45, !dbg !37
  %eq.i649 = zext i1 %eq8 to i64, !dbg !37
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !37
  br i1 %cond10, label %then11, label %else12, !dbg !37

then11:                                           ; preds = %merge6
  ret i64 1, !dbg !38

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !38

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !39
}

define internal i64 @rclient_is_ver_char(i64 %0) !dbg !40 {
entry:
  %c = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %c, align 8, !dbg !39
  %c1 = load i64, ptr %c, align 8, !dbg !39, !tbaa !6
  %call = call i64 @rclient_is_alnum(i64 %c1), !dbg !39
  %cond = trunc i64 %call to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 1, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %c2 = load i64, ptr %c, align 8, !dbg !41, !tbaa !6
  %eq = icmp eq i64 %c2, 95, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond3, label %then4, label %else5, !dbg !41

then4:                                            ; preds = %merge
  ret i64 1, !dbg !42

else5:                                            ; preds = %merge
  br label %merge6, !dbg !42

merge6:                                           ; preds = %else5
  %c7 = load i64, ptr %c, align 8, !dbg !42, !tbaa !6
  %eq8 = icmp eq i64 %c7, 46, !dbg !42
  %eq.i649 = zext i1 %eq8 to i64, !dbg !42
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !42
  br i1 %cond10, label %then11, label %else12, !dbg !42

then11:                                           ; preds = %merge6
  ret i64 1, !dbg !43

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !43

merge13:                                          ; preds = %else12
  %c14 = load i64, ptr %c, align 8, !dbg !43, !tbaa !6
  %eq15 = icmp eq i64 %c14, 43, !dbg !43
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !43
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !43
  br i1 %cond17, label %then18, label %else19, !dbg !43

then18:                                           ; preds = %merge13
  ret i64 1, !dbg !44

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !44

merge20:                                          ; preds = %else19
  %c21 = load i64, ptr %c, align 8, !dbg !44, !tbaa !6
  %eq22 = icmp eq i64 %c21, 45, !dbg !44
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !44
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !44
  br i1 %cond24, label %then25, label %else26, !dbg !44

then25:                                           ; preds = %merge20
  ret i64 1, !dbg !45

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !45

merge27:                                          ; preds = %else26
  ret i64 0, !dbg !46
}

define internal i64 @rclient_is_file_char(i64 %0) !dbg !47 {
entry:
  %c = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %c, align 8, !dbg !46
  %c1 = load i64, ptr %c, align 8, !dbg !46, !tbaa !6
  %call = call i64 @rclient_is_alnum(i64 %c1), !dbg !46
  %cond = trunc i64 %call to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret i64 1, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %c2 = load i64, ptr %c, align 8, !dbg !48, !tbaa !6
  %eq = icmp eq i64 %c2, 95, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond3, label %then4, label %else5, !dbg !48

then4:                                            ; preds = %merge
  ret i64 1, !dbg !49

else5:                                            ; preds = %merge
  br label %merge6, !dbg !49

merge6:                                           ; preds = %else5
  %c7 = load i64, ptr %c, align 8, !dbg !49, !tbaa !6
  %eq8 = icmp eq i64 %c7, 46, !dbg !49
  %eq.i649 = zext i1 %eq8 to i64, !dbg !49
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !49
  br i1 %cond10, label %then11, label %else12, !dbg !49

then11:                                           ; preds = %merge6
  ret i64 1, !dbg !50

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !50

merge13:                                          ; preds = %else12
  %c14 = load i64, ptr %c, align 8, !dbg !50, !tbaa !6
  %eq15 = icmp eq i64 %c14, 47, !dbg !50
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !50
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !50
  br i1 %cond17, label %then18, label %else19, !dbg !50

then18:                                           ; preds = %merge13
  ret i64 1, !dbg !51

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !51

merge20:                                          ; preds = %else19
  %c21 = load i64, ptr %c, align 8, !dbg !51, !tbaa !6
  %eq22 = icmp eq i64 %c21, 45, !dbg !51
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !51
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !51
  br i1 %cond24, label %then25, label %else26, !dbg !51

then25:                                           ; preds = %merge20
  ret i64 1, !dbg !52

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !52

merge27:                                          ; preds = %else26
  ret i64 0, !dbg !53
}

define i64 @registry_client_validate_pkg_name(i64 %0) !dbg !54 {
entry:
  %name = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %name, align 8, !dbg !53
  %name1 = load i64, ptr %name, align 8, !dbg !64, !tbaa !6
  %call = call i64 @len(i64 %name1), !dbg !64
  %n = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %n, align 8, !dbg !64
    #dbg_declare(ptr %n, !56, !DIExpression(), !65)
  %eq = icmp eq i64 %call, 0, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret i64 0, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %seg_start = alloca i64, align 8, !dbg !67
  store i64 0, ptr %seg_start, align 8, !dbg !67, !tbaa !6
    #dbg_declare(ptr %seg_start, !58, !DIExpression(), !68)
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69, !tbaa !6
    #dbg_declare(ptr %i, !59, !DIExpression(), !70)
  br label %while.cond, !dbg !71

while.cond:                                       ; preds = %merge24, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !71, !tbaa !6
  %le = icmp sle i64 %i2, %call, !dbg !71
  %le.i64 = zext i1 %le to i64, !dbg !71
  %cond3 = trunc i64 %le.i64 to i1, !dbg !71
  br i1 %cond3, label %while.body, label %while.end, !dbg !71

while.body:                                       ; preds = %while.cond
  %at_term = alloca i64, align 8, !dbg !72
  store i64 0, ptr %at_term, align 8, !dbg !72, !tbaa !6
    #dbg_declare(ptr %at_term, !60, !DIExpression(), !73)
  %i4 = load i64, ptr %i, align 8, !dbg !72, !tbaa !6
  %eq5 = icmp eq i64 %i4, %call, !dbg !72
  %eq.i646 = zext i1 %eq5 to i64, !dbg !72
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !72
  br i1 %cond7, label %then8, label %else9, !dbg !72

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !74

then8:                                            ; preds = %while.body
  store i64 1, ptr %at_term, align 8, !dbg !75, !tbaa !6
  br label %merge10, !dbg !75

else9:                                            ; preds = %while.body
  %name11 = load i64, ptr %name, align 8, !dbg !75, !tbaa !6
  %i12 = load i64, ptr %i, align 8, !dbg !75, !tbaa !6
  %chr = call i64 @byte_at(i64 %name11, i64 %i12), !dbg !75
  %eq13 = icmp eq i64 %chr, 47, !dbg !75
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !75
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !75
  br i1 %cond15, label %then16, label %else17, !dbg !75

merge10:                                          ; preds = %merge18, %then8
  %ifval19 = phi i64 [ 1, %then8 ], [ %ifval, %merge18 ], !dbg !76
  %at_term20 = load i64, ptr %at_term, align 8, !dbg !76, !tbaa !6
  %cond21 = trunc i64 %at_term20 to i1, !dbg !76
  br i1 %cond21, label %then22, label %else23, !dbg !76

then16:                                           ; preds = %else9
  store i64 1, ptr %at_term, align 8, !dbg !76, !tbaa !6
  br label %merge18, !dbg !76

else17:                                           ; preds = %else9
  br label %merge18, !dbg !76

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !76
  br label %merge10, !dbg !76

then22:                                           ; preds = %merge10
  %i25 = load i64, ptr %i, align 8, !dbg !77, !tbaa !6
  %seg_start26 = load i64, ptr %seg_start, align 8, !dbg !77, !tbaa !6
  %sub = sub i64 %i25, %seg_start26, !dbg !77
  %seg_len = alloca i64, align 8, !dbg !77
  store i64 %sub, ptr %seg_len, align 8, !dbg !77
    #dbg_declare(ptr %seg_len, !61, !DIExpression(), !78)
  %eq27 = icmp eq i64 %sub, 0, !dbg !77
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !77
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !77
  br i1 %cond29, label %then30, label %else31, !dbg !77

else23:                                           ; preds = %merge10
  br label %merge24, !dbg !79

merge24:                                          ; preds = %else23, %while.end50
  %ifval63 = phi i64 [ %add62, %while.end50 ], [ 0, %else23 ], !dbg !79
  %i64 = load i64, ptr %i, align 8, !dbg !80, !tbaa !6
  %add65 = add i64 %i64, 1, !dbg !80
  store i64 %add65, ptr %i, align 8, !dbg !80, !tbaa !6
  br label %while.cond, !dbg !80

then30:                                           ; preds = %then22
  ret i64 0, !dbg !81

else31:                                           ; preds = %then22
  br label %merge32, !dbg !81

merge32:                                          ; preds = %else31
  %name33 = load i64, ptr %name, align 8, !dbg !82, !tbaa !6
  %seg_start34 = load i64, ptr %seg_start, align 8, !dbg !82, !tbaa !6
  %i35 = load i64, ptr %i, align 8, !dbg !82, !tbaa !6
  %call36 = call i64 @slice(i64 %name33, i64 %seg_start34, i64 %i35), !dbg !82
  %seg = alloca i64, align 8, !dbg !82
  store i64 %call36, ptr %seg, align 8, !dbg !82
    #dbg_declare(ptr %seg, !62, !DIExpression(), !83)
  %streq = call i64 @str_eq(i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !82
  %cond37 = trunc i64 %streq to i1, !dbg !82
  br i1 %cond37, label %then38, label %else39, !dbg !82

then38:                                           ; preds = %merge32
  ret i64 0, !dbg !84

else39:                                           ; preds = %merge32
  br label %merge40, !dbg !84

merge40:                                          ; preds = %else39
  %chr41 = call i64 @byte_at(i64 %call36, i64 0), !dbg !84
  %eq42 = icmp eq i64 %chr41, 46, !dbg !84
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !84
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !84
  br i1 %cond44, label %then45, label %else46, !dbg !84

then45:                                           ; preds = %merge40
  ret i64 0, !dbg !85

else46:                                           ; preds = %merge40
  br label %merge47, !dbg !85

merge47:                                          ; preds = %else46
  %j = alloca i64, align 8, !dbg !86
  store i64 0, ptr %j, align 8, !dbg !86, !tbaa !6
    #dbg_declare(ptr %j, !63, !DIExpression(), !87)
  br label %while.cond48, !dbg !88

while.cond48:                                     ; preds = %merge59, %merge47
  %j51 = load i64, ptr %j, align 8, !dbg !88, !tbaa !6
  %lt = icmp slt i64 %j51, %sub, !dbg !88
  %lt.i64 = zext i1 %lt to i64, !dbg !88
  %cond52 = trunc i64 %lt.i64 to i1, !dbg !88
  br i1 %cond52, label %while.body49, label %while.end50, !dbg !88

while.body49:                                     ; preds = %while.cond48
  %j53 = load i64, ptr %j, align 8, !dbg !88, !tbaa !6
  %chr54 = call i64 @byte_at(i64 %call36, i64 %j53), !dbg !88
  %call55 = call i64 @rclient_is_pkg_char(i64 %chr54), !dbg !88
  %not.cmp = icmp eq i64 %call55, 0, !dbg !88
  %not = zext i1 %not.cmp to i64, !dbg !88
  %cond56 = trunc i64 %not to i1, !dbg !88
  br i1 %cond56, label %then57, label %else58, !dbg !88

while.end50:                                      ; preds = %while.cond48
  %i61 = load i64, ptr %i, align 8, !dbg !79, !tbaa !6
  %add62 = add i64 %i61, 1, !dbg !79
  store i64 %add62, ptr %seg_start, align 8, !dbg !79, !tbaa !6
  br label %merge24, !dbg !79

then57:                                           ; preds = %while.body49
  ret i64 0, !dbg !89

else58:                                           ; preds = %while.body49
  br label %merge59, !dbg !89

merge59:                                          ; preds = %else58
  %j60 = load i64, ptr %j, align 8, !dbg !90, !tbaa !6
  %add = add i64 %j60, 1, !dbg !90
  store i64 %add, ptr %j, align 8, !dbg !90, !tbaa !6
  br label %while.cond48, !dbg !90
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @registry_client_validate_version(i64 %0) !dbg !91 {
entry:
  %ver = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %ver, align 8, !dbg !74
  %ver1 = load i64, ptr %ver, align 8, !dbg !95, !tbaa !6
  %call = call i64 @len(i64 %ver1), !dbg !95
  %n = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %n, align 8, !dbg !95
    #dbg_declare(ptr %n, !93, !DIExpression(), !96)
  %eq = icmp eq i64 %call, 0, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret i64 0, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %ver2 = load i64, ptr %ver, align 8, !dbg !97, !tbaa !6
  %chr = call i64 @byte_at(i64 %ver2, i64 0), !dbg !97
  %eq3 = icmp eq i64 %chr, 46, !dbg !97
  %eq.i644 = zext i1 %eq3 to i64, !dbg !97
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !97
  br i1 %cond5, label %then6, label %else7, !dbg !97

then6:                                            ; preds = %merge
  ret i64 0, !dbg !98

else7:                                            ; preds = %merge
  br label %merge8, !dbg !98

merge8:                                           ; preds = %else7
  %ver9 = load i64, ptr %ver, align 8, !dbg !98, !tbaa !6
  %streq = call i64 @str_eq(i64 %ver9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !98
  %cond10 = trunc i64 %streq to i1, !dbg !98
  br i1 %cond10, label %then11, label %else12, !dbg !98

then11:                                           ; preds = %merge8
  ret i64 0, !dbg !99

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !99

merge13:                                          ; preds = %else12
  %ver14 = load i64, ptr %ver, align 8, !dbg !99, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %ver14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !99
  %cond16 = trunc i64 %streq15 to i1, !dbg !99
  br i1 %cond16, label %then17, label %else18, !dbg !99

then17:                                           ; preds = %merge13
  ret i64 0, !dbg !100

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !100

merge19:                                          ; preds = %else18
  %i = alloca i64, align 8, !dbg !101
  store i64 0, ptr %i, align 8, !dbg !101, !tbaa !6
    #dbg_declare(ptr %i, !94, !DIExpression(), !102)
  br label %while.cond, !dbg !103

while.cond:                                       ; preds = %merge29, %merge19
  %i20 = load i64, ptr %i, align 8, !dbg !103, !tbaa !6
  %lt = icmp slt i64 %i20, %call, !dbg !103
  %lt.i64 = zext i1 %lt to i64, !dbg !103
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !103
  br i1 %cond21, label %while.body, label %while.end, !dbg !103

while.body:                                       ; preds = %while.cond
  %ver22 = load i64, ptr %ver, align 8, !dbg !103, !tbaa !6
  %i23 = load i64, ptr %i, align 8, !dbg !103, !tbaa !6
  %chr24 = call i64 @byte_at(i64 %ver22, i64 %i23), !dbg !103
  %call25 = call i64 @rclient_is_ver_char(i64 %chr24), !dbg !103
  %not.cmp = icmp eq i64 %call25, 0, !dbg !103
  %not = zext i1 %not.cmp to i64, !dbg !103
  %cond26 = trunc i64 %not to i1, !dbg !103
  br i1 %cond26, label %then27, label %else28, !dbg !103

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !104

then27:                                           ; preds = %while.body
  ret i64 0, !dbg !105

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !105

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 8, !dbg !106, !tbaa !6
  %add = add i64 %i30, 1, !dbg !106
  store i64 %add, ptr %i, align 8, !dbg !106, !tbaa !6
  br label %while.cond, !dbg !106
}

define i64 @registry_client_validate_filename(i64 %0) !dbg !107 {
entry:
  %name = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %name, align 8, !dbg !104
  %name1 = load i64, ptr %name, align 8, !dbg !116, !tbaa !6
  %call = call i64 @len(i64 %name1), !dbg !116
  %n = alloca i64, align 8, !dbg !116
  store i64 %call, ptr %n, align 8, !dbg !116
    #dbg_declare(ptr %n, !109, !DIExpression(), !117)
  %eq = icmp eq i64 %call, 0, !dbg !116
  %eq.i64 = zext i1 %eq to i64, !dbg !116
  %cond = trunc i64 %eq.i64 to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %entry
  ret i64 0, !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !118

merge:                                            ; preds = %else
  %k = alloca i64, align 8, !dbg !119
  store i64 0, ptr %k, align 8, !dbg !119, !tbaa !6
    #dbg_declare(ptr %k, !110, !DIExpression(), !120)
  br label %while.cond, !dbg !121

while.cond:                                       ; preds = %merge10, %merge
  %k2 = load i64, ptr %k, align 8, !dbg !121, !tbaa !6
  %lt = icmp slt i64 %k2, %call, !dbg !121
  %lt.i64 = zext i1 %lt to i64, !dbg !121
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !121
  br i1 %cond3, label %while.body, label %while.end, !dbg !121

while.body:                                       ; preds = %while.cond
  %name4 = load i64, ptr %name, align 8, !dbg !121, !tbaa !6
  %k5 = load i64, ptr %k, align 8, !dbg !121, !tbaa !6
  %chr = call i64 @byte_at(i64 %name4, i64 %k5), !dbg !121
  %call6 = call i64 @rclient_is_file_char(i64 %chr), !dbg !121
  %not.cmp = icmp eq i64 %call6, 0, !dbg !121
  %not = zext i1 %not.cmp to i64, !dbg !121
  %cond7 = trunc i64 %not to i1, !dbg !121
  br i1 %cond7, label %then8, label %else9, !dbg !121

while.end:                                        ; preds = %while.cond
  %seg_start = alloca i64, align 8, !dbg !122
  store i64 0, ptr %seg_start, align 8, !dbg !122, !tbaa !6
    #dbg_declare(ptr %seg_start, !111, !DIExpression(), !123)
  %i = alloca i64, align 8, !dbg !124
  store i64 0, ptr %i, align 8, !dbg !124, !tbaa !6
    #dbg_declare(ptr %i, !112, !DIExpression(), !125)
  br label %while.cond12, !dbg !126

then8:                                            ; preds = %while.body
  ret i64 0, !dbg !127

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !127

merge10:                                          ; preds = %else9
  %k11 = load i64, ptr %k, align 8, !dbg !128, !tbaa !6
  %add = add i64 %k11, 1, !dbg !128
  store i64 %add, ptr %k, align 8, !dbg !128, !tbaa !6
  br label %while.cond, !dbg !128

while.cond12:                                     ; preds = %merge38, %while.end
  %i15 = load i64, ptr %i, align 8, !dbg !126, !tbaa !6
  %le = icmp sle i64 %i15, %call, !dbg !126
  %le.i64 = zext i1 %le to i64, !dbg !126
  %cond16 = trunc i64 %le.i64 to i1, !dbg !126
  br i1 %cond16, label %while.body13, label %while.end14, !dbg !126

while.body13:                                     ; preds = %while.cond12
  %at_term = alloca i64, align 8, !dbg !129
  store i64 0, ptr %at_term, align 8, !dbg !129, !tbaa !6
    #dbg_declare(ptr %at_term, !113, !DIExpression(), !130)
  %i17 = load i64, ptr %i, align 8, !dbg !129, !tbaa !6
  %eq18 = icmp eq i64 %i17, %call, !dbg !129
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !129
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !129
  br i1 %cond20, label %then21, label %else22, !dbg !129

while.end14:                                      ; preds = %while.cond12
  ret i64 1, !dbg !131

then21:                                           ; preds = %while.body13
  store i64 1, ptr %at_term, align 8, !dbg !132, !tbaa !6
  br label %merge23, !dbg !132

else22:                                           ; preds = %while.body13
  %name24 = load i64, ptr %name, align 8, !dbg !132, !tbaa !6
  %i25 = load i64, ptr %i, align 8, !dbg !132, !tbaa !6
  %chr26 = call i64 @byte_at(i64 %name24, i64 %i25), !dbg !132
  %eq27 = icmp eq i64 %chr26, 47, !dbg !132
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !132
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !132
  br i1 %cond29, label %then30, label %else31, !dbg !132

merge23:                                          ; preds = %merge32, %then21
  %ifval33 = phi i64 [ 1, %then21 ], [ %ifval, %merge32 ], !dbg !133
  %at_term34 = load i64, ptr %at_term, align 8, !dbg !133, !tbaa !6
  %cond35 = trunc i64 %at_term34 to i1, !dbg !133
  br i1 %cond35, label %then36, label %else37, !dbg !133

then30:                                           ; preds = %else22
  store i64 1, ptr %at_term, align 8, !dbg !133, !tbaa !6
  br label %merge32, !dbg !133

else31:                                           ; preds = %else22
  br label %merge32, !dbg !133

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ 1, %then30 ], [ 0, %else31 ], !dbg !133
  br label %merge23, !dbg !133

then36:                                           ; preds = %merge23
  %i39 = load i64, ptr %i, align 8, !dbg !134, !tbaa !6
  %seg_start40 = load i64, ptr %seg_start, align 8, !dbg !134, !tbaa !6
  %sub = sub i64 %i39, %seg_start40, !dbg !134
  %seg_len = alloca i64, align 8, !dbg !134
  store i64 %sub, ptr %seg_len, align 8, !dbg !134
    #dbg_declare(ptr %seg_len, !114, !DIExpression(), !135)
  %eq41 = icmp eq i64 %sub, 0, !dbg !134
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !134
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !134
  br i1 %cond43, label %then44, label %else45, !dbg !134

else37:                                           ; preds = %merge23
  br label %merge38, !dbg !136

merge38:                                          ; preds = %else37, %merge61
  %ifval64 = phi i64 [ %add63, %merge61 ], [ 0, %else37 ], !dbg !136
  %i65 = load i64, ptr %i, align 8, !dbg !137, !tbaa !6
  %add66 = add i64 %i65, 1, !dbg !137
  store i64 %add66, ptr %i, align 8, !dbg !137, !tbaa !6
  br label %while.cond12, !dbg !137

then44:                                           ; preds = %then36
  ret i64 0, !dbg !138

else45:                                           ; preds = %then36
  br label %merge46, !dbg !138

merge46:                                          ; preds = %else45
  %name47 = load i64, ptr %name, align 8, !dbg !139, !tbaa !6
  %seg_start48 = load i64, ptr %seg_start, align 8, !dbg !139, !tbaa !6
  %i49 = load i64, ptr %i, align 8, !dbg !139, !tbaa !6
  %call50 = call i64 @slice(i64 %name47, i64 %seg_start48, i64 %i49), !dbg !139
  %seg = alloca i64, align 8, !dbg !139
  store i64 %call50, ptr %seg, align 8, !dbg !139
    #dbg_declare(ptr %seg, !115, !DIExpression(), !140)
  %streq = call i64 @str_eq(i64 %call50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !139
  %cond51 = trunc i64 %streq to i1, !dbg !139
  br i1 %cond51, label %then52, label %else53, !dbg !139

then52:                                           ; preds = %merge46
  ret i64 0, !dbg !141

else53:                                           ; preds = %merge46
  br label %merge54, !dbg !141

merge54:                                          ; preds = %else53
  %chr55 = call i64 @byte_at(i64 %call50, i64 0), !dbg !141
  %eq56 = icmp eq i64 %chr55, 46, !dbg !141
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !141
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !141
  br i1 %cond58, label %then59, label %else60, !dbg !141

then59:                                           ; preds = %merge54
  ret i64 0, !dbg !142

else60:                                           ; preds = %merge54
  br label %merge61, !dbg !142

merge61:                                          ; preds = %else60
  %i62 = load i64, ptr %i, align 8, !dbg !136, !tbaa !6
  %add63 = add i64 %i62, 1, !dbg !136
  store i64 %add63, ptr %seg_start, align 8, !dbg !136, !tbaa !6
  br label %merge38, !dbg !136
}

define internal i64 @rclient_strip_trailing_slash(i64 %0) !dbg !143 {
entry:
  %base = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %base, align 8, !dbg !131
  %base1 = load i64, ptr %base, align 8, !dbg !146, !tbaa !6
  %call = call i64 @len(i64 %base1), !dbg !146
  %n = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %n, align 8, !dbg !146
    #dbg_declare(ptr %n, !145, !DIExpression(), !147)
  %eq = icmp eq i64 %call, 0, !dbg !146
  %eq.i64 = zext i1 %eq to i64, !dbg !146
  %cond = trunc i64 %eq.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %base2 = load i64, ptr %base, align 8, !dbg !148, !tbaa !6
  ret i64 %base2, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %base3 = load i64, ptr %base, align 8, !dbg !148, !tbaa !6
  %sub = sub i64 %call, 1, !dbg !148
  %chr = call i64 @byte_at(i64 %base3, i64 %sub), !dbg !148
  %eq4 = icmp eq i64 %chr, 47, !dbg !148
  %eq.i645 = zext i1 %eq4 to i64, !dbg !148
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !148
  br i1 %cond6, label %then7, label %else8, !dbg !148

then7:                                            ; preds = %merge
  %base10 = load i64, ptr %base, align 8, !dbg !149, !tbaa !6
  %sub11 = sub i64 %call, 1, !dbg !149
  %call12 = call i64 @slice(i64 %base10, i64 0, i64 %sub11), !dbg !149
  ret i64 %call12, !dbg !149

else8:                                            ; preds = %merge
  br label %merge9, !dbg !149

merge9:                                           ; preds = %else8
  %base13 = load i64, ptr %base, align 8, !dbg !150, !tbaa !6
  ret i64 %base13, !dbg !150
}

define i64 @registry_client_make_index_url(i64 %0, i64 %1) !dbg !151 {
entry:
  %base_url = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %base_url, align 8, !dbg !150
  %pkg = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %pkg, align 8, !dbg !150
  %base_url1 = load i64, ptr %base_url, align 8, !dbg !154, !tbaa !6
  %call = call i64 @rclient_strip_trailing_slash(i64 %base_url1), !dbg !154
  %base = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %base, align 8, !dbg !154
    #dbg_declare(ptr %base, !153, !DIExpression(), !155)
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !156, !tbaa !6
  %call3 = call i64 @rclient_cat4(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %pkg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !156
  ret i64 %call3, !dbg !156
}

define i64 @registry_client_make_file_url(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !157 {
entry:
  %base_url = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %base_url, align 8, !dbg !156
  %pkg = alloca i64, align 8, !dbg !156
  store i64 %1, ptr %pkg, align 8, !dbg !156
  %ver = alloca i64, align 8, !dbg !156
  store i64 %2, ptr %ver, align 8, !dbg !156
  %filename = alloca i64, align 8, !dbg !156
  store i64 %3, ptr %filename, align 8, !dbg !156
  %base_url1 = load i64, ptr %base_url, align 8, !dbg !161, !tbaa !6
  %call = call i64 @rclient_strip_trailing_slash(i64 %base_url1), !dbg !161
  %base = alloca i64, align 8, !dbg !161
  store i64 %call, ptr %base, align 8, !dbg !161
    #dbg_declare(ptr %base, !159, !DIExpression(), !162)
  %s = alloca i64, align 8, !dbg !163
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !163, !tbaa !6
  %call3 = call i64 @rclient_cat3(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %pkg2), !dbg !163
  store i64 %call3, ptr %s, align 8, !dbg !163, !tbaa !6
    #dbg_declare(ptr %s, !160, !DIExpression(), !164)
  %s4 = load i64, ptr %s, align 8, !dbg !165, !tbaa !6
  %call5 = call i64 @rclient_cat2(i64 %s4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !165
  store i64 %call5, ptr %s, align 8, !dbg !165, !tbaa !6
  %s6 = load i64, ptr %s, align 8, !dbg !166, !tbaa !6
  %ver7 = load i64, ptr %ver, align 8, !dbg !166, !tbaa !6
  %call8 = call i64 @rclient_cat2(i64 %s6, i64 %ver7), !dbg !166
  store i64 %call8, ptr %s, align 8, !dbg !166, !tbaa !6
  %s9 = load i64, ptr %s, align 8, !dbg !167, !tbaa !6
  %call10 = call i64 @rclient_cat2(i64 %s9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !167
  store i64 %call10, ptr %s, align 8, !dbg !167, !tbaa !6
  %s11 = load i64, ptr %s, align 8, !dbg !168, !tbaa !6
  %filename12 = load i64, ptr %filename, align 8, !dbg !168, !tbaa !6
  %call13 = call i64 @rclient_cat2(i64 %s11, i64 %filename12), !dbg !168
  store i64 %call13, ptr %s, align 8, !dbg !168, !tbaa !6
  %s14 = load i64, ptr %s, align 8, !dbg !169, !tbaa !6
  ret i64 %s14, !dbg !169
}

define internal i64 @rclient_translate_response(i64 %0, i64 %1) !dbg !170 {
entry:
  %resp = alloca i64, align 8, !dbg !169
  store i64 %0, ptr %resp, align 8, !dbg !169
  %is_index = alloca i64, align 8, !dbg !169
  store i64 %1, ptr %is_index, align 8, !dbg !169
  %resp1 = load i64, ptr %resp, align 8, !dbg !177, !tbaa !6
  %call = call i64 @http_response_ok(i64 %resp1), !dbg !177
  %ok = alloca i64, align 8, !dbg !177
  store i64 %call, ptr %ok, align 8, !dbg !177
    #dbg_declare(ptr %ok, !172, !DIExpression(), !178)
  %resp2 = load i64, ptr %resp, align 8, !dbg !179, !tbaa !6
  %call3 = call i64 @http_response_status_code(i64 %resp2), !dbg !179
  %code = alloca i64, align 8, !dbg !179
  store i64 %call3, ptr %code, align 8, !dbg !179
    #dbg_declare(ptr %code, !173, !DIExpression(), !180)
  %resp4 = load i64, ptr %resp, align 8, !dbg !181, !tbaa !6
  %call5 = call i64 @http_response_error_msg(i64 %resp4), !dbg !181
  %emsg = alloca i64, align 8, !dbg !181
  store i64 %call5, ptr %emsg, align 8, !dbg !181
    #dbg_declare(ptr %emsg, !174, !DIExpression(), !182)
  %resp6 = load i64, ptr %resp, align 8, !dbg !183, !tbaa !6
  %call7 = call i64 @http_response_body(i64 %resp6), !dbg !183
  %body = alloca i64, align 8, !dbg !183
  store i64 %call7, ptr %body, align 8, !dbg !183
    #dbg_declare(ptr %body, !175, !DIExpression(), !184)
  %resp8 = load i64, ptr %resp, align 8, !dbg !185, !tbaa !6
  %call9 = call i64 @http_response_content_type(i64 %resp8), !dbg !185
  %ct = alloca i64, align 8, !dbg !185
  store i64 %call9, ptr %ct, align 8, !dbg !185
    #dbg_declare(ptr %ct, !176, !DIExpression(), !186)
  %is_index10 = load i64, ptr %is_index, align 8, !dbg !187, !tbaa !6
  %call11 = call i64 @registry_client_translate_fields(i64 %is_index10, i64 %call, i64 %call3, i64 %call5, i64 %call7, i64 %call9), !dbg !187
  ret i64 %call11, !dbg !187
}

declare i64 @http_response_ok(i64)

declare i64 @http_response_status_code(i64)

declare i64 @http_response_error_msg(i64)

declare i64 @http_response_body(i64)

declare i64 @http_response_content_type(i64)

define i64 @registry_client_translate_fields(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !188 {
entry:
  %is_index = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %is_index, align 8, !dbg !187
  %ok = alloca i64, align 8, !dbg !187
  store i64 %1, ptr %ok, align 8, !dbg !187
  %status_code = alloca i64, align 8, !dbg !187
  store i64 %2, ptr %status_code, align 8, !dbg !187
  %error_msg = alloca i64, align 8, !dbg !187
  store i64 %3, ptr %error_msg, align 8, !dbg !187
  %body = alloca i64, align 8, !dbg !187
  store i64 %4, ptr %body, align 8, !dbg !187
  %content_type = alloca i64, align 8, !dbg !187
  store i64 %5, ptr %content_type, align 8, !dbg !187
  %ok1 = load i64, ptr %ok, align 8, !dbg !187, !tbaa !6
  %cond = trunc i64 %ok1 to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

then:                                             ; preds = %entry
  %body2 = load i64, ptr %body, align 8, !dbg !194, !tbaa !6
  %content_type3 = load i64, ptr %content_type, align 8, !dbg !194, !tbaa !6
  %status_code4 = load i64, ptr %status_code, align 8, !dbg !194, !tbaa !6
  %call = call i64 @registry_fetch_ok(i64 %body2, i64 %content_type3, i64 %status_code4), !dbg !194
  ret i64 %call, !dbg !194

else:                                             ; preds = %entry
  br label %merge, !dbg !194

merge:                                            ; preds = %else
  %status_code5 = load i64, ptr %status_code, align 8, !dbg !194, !tbaa !6
  %eq = icmp eq i64 %status_code5, 404, !dbg !194
  %eq.i64 = zext i1 %eq to i64, !dbg !194
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !194
  br i1 %cond6, label %then7, label %else8, !dbg !194

then7:                                            ; preds = %merge
  %subject = alloca i64, align 8, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %subject, align 8, !dbg !195, !tbaa !6
    #dbg_declare(ptr %subject, !190, !DIExpression(), !196)
  %is_index10 = load i64, ptr %is_index, align 8, !dbg !195, !tbaa !6
  %not.cmp = icmp eq i64 %is_index10, 0, !dbg !195
  %not = zext i1 %not.cmp to i64, !dbg !195
  %cond11 = trunc i64 %not to i1, !dbg !195
  br i1 %cond11, label %then12, label %else13, !dbg !195

else8:                                            ; preds = %merge
  br label %merge9, !dbg !197

merge9:                                           ; preds = %else8
  %status_code18 = load i64, ptr %status_code, align 8, !dbg !198, !tbaa !6
  %call19 = call i64 @__vela_i64_to_string(i64 %status_code18), !dbg !198
  %code_str = alloca i64, align 8, !dbg !198
  store i64 %call19, ptr %code_str, align 8, !dbg !198
    #dbg_declare(ptr %code_str, !192, !DIExpression(), !199)
  %error_msg20 = load i64, ptr %error_msg, align 8, !dbg !200, !tbaa !6
  %call21 = call i64 @rclient_cat4(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %error_msg20), !dbg !200
  %err = alloca i64, align 8, !dbg !200
  store i64 %call21, ptr %err, align 8, !dbg !200
    #dbg_declare(ptr %err, !193, !DIExpression(), !201)
  %status_code22 = load i64, ptr %status_code, align 8, !dbg !202, !tbaa !6
  %call23 = call i64 @registry_fetch_err_with_status(i64 %call21, i64 %status_code22), !dbg !202
  ret i64 %call23, !dbg !202

then12:                                           ; preds = %then7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %subject, align 8, !dbg !203, !tbaa !6
  br label %merge14, !dbg !203

else13:                                           ; preds = %then7
  br label %merge14, !dbg !203

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), %then12 ], [ 0, %else13 ], !dbg !203
  %subject15 = load i64, ptr %subject, align 8, !dbg !204, !tbaa !6
  %call16 = call i64 @rclient_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %subject15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !204
  %nf_msg = alloca i64, align 8, !dbg !204
  store i64 %call16, ptr %nf_msg, align 8, !dbg !204
    #dbg_declare(ptr %nf_msg, !191, !DIExpression(), !205)
  %call17 = call i64 @registry_fetch_err_with_status(i64 %call16, i64 404), !dbg !197
  ret i64 %call17, !dbg !197
}

define i64 @registry_client_fetch_index(i64 %0, i64 %1) !dbg !206 {
entry:
  %base_url = alloca i64, align 8, !dbg !202
  store i64 %0, ptr %base_url, align 8, !dbg !202
  %pkg = alloca i64, align 8, !dbg !202
  store i64 %1, ptr %pkg, align 8, !dbg !202
  %pkg1 = load i64, ptr %pkg, align 8, !dbg !202, !tbaa !6
  %call = call i64 @registry_client_validate_pkg_name(i64 %pkg1), !dbg !202
  %not.cmp = icmp eq i64 %call, 0, !dbg !202
  %not = zext i1 %not.cmp to i64, !dbg !202
  %cond = trunc i64 %not to i1, !dbg !202
  br i1 %cond, label %then, label %else, !dbg !202

then:                                             ; preds = %entry
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !210, !tbaa !6
  %call3 = call i64 @rclient_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %pkg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !210
  %call4 = call i64 @registry_fetch_err(i64 %call3), !dbg !210
  ret i64 %call4, !dbg !210

else:                                             ; preds = %entry
  br label %merge, !dbg !210

merge:                                            ; preds = %else
  %base_url5 = load i64, ptr %base_url, align 8, !dbg !211, !tbaa !6
  %pkg6 = load i64, ptr %pkg, align 8, !dbg !211, !tbaa !6
  %call7 = call i64 @registry_client_make_index_url(i64 %base_url5, i64 %pkg6), !dbg !211
  %url = alloca i64, align 8, !dbg !211
  store i64 %call7, ptr %url, align 8, !dbg !211
    #dbg_declare(ptr %url, !208, !DIExpression(), !212)
  %call8 = call i64 @http_get(i64 %call7), !dbg !213
  %resp = alloca i64, align 8, !dbg !213
  store i64 %call8, ptr %resp, align 8, !dbg !213
    #dbg_declare(ptr %resp, !209, !DIExpression(), !214)
  %call9 = call i64 @rclient_translate_response(i64 %call8, i64 1), !dbg !215
  ret i64 %call9, !dbg !215
}

declare i64 @http_get(i64)

define i64 @registry_client_fetch_file(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !216 {
entry:
  %base_url = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %base_url, align 8, !dbg !215
  %pkg = alloca i64, align 8, !dbg !215
  store i64 %1, ptr %pkg, align 8, !dbg !215
  %ver = alloca i64, align 8, !dbg !215
  store i64 %2, ptr %ver, align 8, !dbg !215
  %filename = alloca i64, align 8, !dbg !215
  store i64 %3, ptr %filename, align 8, !dbg !215
  %pkg1 = load i64, ptr %pkg, align 8, !dbg !215, !tbaa !6
  %call = call i64 @registry_client_validate_pkg_name(i64 %pkg1), !dbg !215
  %not.cmp = icmp eq i64 %call, 0, !dbg !215
  %not = zext i1 %not.cmp to i64, !dbg !215
  %cond = trunc i64 %not to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %entry
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !220, !tbaa !6
  %call3 = call i64 @rclient_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %pkg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !220
  %call4 = call i64 @registry_fetch_err(i64 %call3), !dbg !220
  ret i64 %call4, !dbg !220

else:                                             ; preds = %entry
  br label %merge, !dbg !220

merge:                                            ; preds = %else
  %ver5 = load i64, ptr %ver, align 8, !dbg !220, !tbaa !6
  %call6 = call i64 @registry_client_validate_version(i64 %ver5), !dbg !220
  %not.cmp7 = icmp eq i64 %call6, 0, !dbg !220
  %not8 = zext i1 %not.cmp7 to i64, !dbg !220
  %cond9 = trunc i64 %not8 to i1, !dbg !220
  br i1 %cond9, label %then10, label %else11, !dbg !220

then10:                                           ; preds = %merge
  %ver13 = load i64, ptr %ver, align 8, !dbg !221, !tbaa !6
  %call14 = call i64 @rclient_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %ver13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !221
  %call15 = call i64 @registry_fetch_err(i64 %call14), !dbg !221
  ret i64 %call15, !dbg !221

else11:                                           ; preds = %merge
  br label %merge12, !dbg !221

merge12:                                          ; preds = %else11
  %filename16 = load i64, ptr %filename, align 8, !dbg !221, !tbaa !6
  %call17 = call i64 @registry_client_validate_filename(i64 %filename16), !dbg !221
  %not.cmp18 = icmp eq i64 %call17, 0, !dbg !221
  %not19 = zext i1 %not.cmp18 to i64, !dbg !221
  %cond20 = trunc i64 %not19 to i1, !dbg !221
  br i1 %cond20, label %then21, label %else22, !dbg !221

then21:                                           ; preds = %merge12
  %filename24 = load i64, ptr %filename, align 8, !dbg !222, !tbaa !6
  %call25 = call i64 @rclient_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %filename24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !222
  %call26 = call i64 @registry_fetch_err(i64 %call25), !dbg !222
  ret i64 %call26, !dbg !222

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !222

merge23:                                          ; preds = %else22
  %base_url27 = load i64, ptr %base_url, align 8, !dbg !223, !tbaa !6
  %pkg28 = load i64, ptr %pkg, align 8, !dbg !223, !tbaa !6
  %ver29 = load i64, ptr %ver, align 8, !dbg !223, !tbaa !6
  %filename30 = load i64, ptr %filename, align 8, !dbg !223, !tbaa !6
  %call31 = call i64 @registry_client_make_file_url(i64 %base_url27, i64 %pkg28, i64 %ver29, i64 %filename30), !dbg !223
  %url = alloca i64, align 8, !dbg !223
  store i64 %call31, ptr %url, align 8, !dbg !223
    #dbg_declare(ptr %url, !218, !DIExpression(), !224)
  %call32 = call i64 @http_get(i64 %call31), !dbg !225
  %resp = alloca i64, align 8, !dbg !225
  store i64 %call32, ptr %resp, align 8, !dbg !225
    #dbg_declare(ptr %resp, !219, !DIExpression(), !226)
  %call33 = call i64 @rclient_translate_response(i64 %call32, i64 0), !dbg !227
  ret i64 %call33, !dbg !227
}

define i64 @registry_index_parse_latest(i64 %0) !dbg !228 {
entry:
  %body = alloca i64, align 8, !dbg !227
  store i64 %0, ptr %body, align 8, !dbg !227
  %body1 = load i64, ptr %body, align 8, !dbg !245, !tbaa !6
  %call = call i64 @len(i64 %body1), !dbg !245
  %n = alloca i64, align 8, !dbg !245
  store i64 %call, ptr %n, align 8, !dbg !245
    #dbg_declare(ptr %n, !230, !DIExpression(), !246)
  %eq = icmp eq i64 %call, 0, !dbg !245
  %eq.i64 = zext i1 %eq to i64, !dbg !245
  %cond = trunc i64 %eq.i64 to i1, !dbg !245
  br i1 %cond, label %then, label %else, !dbg !245

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !247

else:                                             ; preds = %entry
  br label %merge, !dbg !247

merge:                                            ; preds = %else
  %key = alloca i64, align 8, !dbg !248
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %key, align 8, !dbg !248
    #dbg_declare(ptr %key, !231, !DIExpression(), !249)
  %call2 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !250
  %klen = alloca i64, align 8, !dbg !250
  store i64 %call2, ptr %klen, align 8, !dbg !250
    #dbg_declare(ptr %klen, !232, !DIExpression(), !251)
  %gt = icmp sgt i64 %call2, %call, !dbg !250
  %gt.i64 = zext i1 %gt to i64, !dbg !250
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !250
  br i1 %cond3, label %then4, label %else5, !dbg !250

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !252

else5:                                            ; preds = %merge
  br label %merge6, !dbg !252

merge6:                                           ; preds = %else5
  %key_pos = alloca i64, align 8, !dbg !253
  store i64 -1, ptr %key_pos, align 8, !dbg !253, !tbaa !6
    #dbg_declare(ptr %key_pos, !233, !DIExpression(), !254)
  %i = alloca i64, align 8, !dbg !255
  store i64 0, ptr %i, align 8, !dbg !255, !tbaa !6
    #dbg_declare(ptr %i, !234, !DIExpression(), !256)
  %sub = sub i64 %call, %call2, !dbg !257
  %limit = alloca i64, align 8, !dbg !257
  store i64 %sub, ptr %limit, align 8, !dbg !257
    #dbg_declare(ptr %limit, !235, !DIExpression(), !258)
  br label %while.cond, !dbg !259

while.cond:                                       ; preds = %merge16, %merge6
  %i7 = load i64, ptr %i, align 8, !dbg !259, !tbaa !6
  %le = icmp sle i64 %i7, %sub, !dbg !259
  %le.i64 = zext i1 %le to i64, !dbg !259
  %cond8 = trunc i64 %le.i64 to i1, !dbg !259
  br i1 %cond8, label %while.body, label %while.end, !dbg !259

while.body:                                       ; preds = %while.cond
  %body9 = load i64, ptr %body, align 8, !dbg !259, !tbaa !6
  %i10 = load i64, ptr %i, align 8, !dbg !259, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !259, !tbaa !6
  %add = add i64 %i11, %call2, !dbg !259
  %call12 = call i64 @slice(i64 %body9, i64 %i10, i64 %add), !dbg !259
  %streq = call i64 @str_eq(i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !259
  %cond13 = trunc i64 %streq to i1, !dbg !259
  br i1 %cond13, label %then14, label %else15, !dbg !259

while.end:                                        ; preds = %while.cond
  %key_pos21 = load i64, ptr %key_pos, align 8, !dbg !260, !tbaa !6
  %lt = icmp slt i64 %key_pos21, 0, !dbg !260
  %lt.i64 = zext i1 %lt to i64, !dbg !260
  %cond22 = trunc i64 %lt.i64 to i1, !dbg !260
  br i1 %cond22, label %then23, label %else24, !dbg !260

then14:                                           ; preds = %while.body
  %i17 = load i64, ptr %i, align 8, !dbg !261, !tbaa !6
  store i64 %i17, ptr %key_pos, align 8, !dbg !261, !tbaa !6
  %add18 = add i64 %call, 1, !dbg !262
  store i64 %add18, ptr %i, align 8, !dbg !262, !tbaa !6
  br label %merge16, !dbg !262

else15:                                           ; preds = %while.body
  %i19 = load i64, ptr %i, align 8, !dbg !260, !tbaa !6
  %add20 = add i64 %i19, 1, !dbg !260
  store i64 %add20, ptr %i, align 8, !dbg !260, !tbaa !6
  br label %merge16, !dbg !260

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %add18, %then14 ], [ %add20, %else15 ], !dbg !260
  br label %while.cond, !dbg !260

then23:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !263

else24:                                           ; preds = %while.end
  br label %merge25, !dbg !263

merge25:                                          ; preds = %else24
  %p = alloca i64, align 8, !dbg !264
  %key_pos26 = load i64, ptr %key_pos, align 8, !dbg !264, !tbaa !6
  %add27 = add i64 %key_pos26, %call2, !dbg !264
  store i64 %add27, ptr %p, align 8, !dbg !264, !tbaa !6
    #dbg_declare(ptr %p, !236, !DIExpression(), !265)
  %bracket = alloca i64, align 8, !dbg !266
  store i64 -1, ptr %bracket, align 8, !dbg !266, !tbaa !6
    #dbg_declare(ptr %bracket, !237, !DIExpression(), !267)
  br label %while.cond28, !dbg !268

while.cond28:                                     ; preds = %merge42, %merge25
  %p31 = load i64, ptr %p, align 8, !dbg !268, !tbaa !6
  %lt32 = icmp slt i64 %p31, %call, !dbg !268
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !268
  %cond34 = trunc i64 %lt.i6433 to i1, !dbg !268
  br i1 %cond34, label %while.body29, label %while.end30, !dbg !268

while.body29:                                     ; preds = %while.cond28
  %body35 = load i64, ptr %body, align 8, !dbg !269, !tbaa !6
  %p36 = load i64, ptr %p, align 8, !dbg !269, !tbaa !6
  %chr = call i64 @byte_at(i64 %body35, i64 %p36), !dbg !269
  %c = alloca i64, align 8, !dbg !269
  store i64 %chr, ptr %c, align 8, !dbg !269
    #dbg_declare(ptr %c, !238, !DIExpression(), !270)
  %eq37 = icmp eq i64 %chr, 91, !dbg !269
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !269
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !269
  br i1 %cond39, label %then40, label %else41, !dbg !269

while.end30:                                      ; preds = %while.cond28
  %bracket74 = load i64, ptr %bracket, align 8, !dbg !271, !tbaa !6
  %lt75 = icmp slt i64 %bracket74, 0, !dbg !271
  %lt.i6476 = zext i1 %lt75 to i64, !dbg !271
  %cond77 = trunc i64 %lt.i6476 to i1, !dbg !271
  br i1 %cond77, label %then78, label %else79, !dbg !271

then40:                                           ; preds = %while.body29
  %p43 = load i64, ptr %p, align 8, !dbg !272, !tbaa !6
  store i64 %p43, ptr %bracket, align 8, !dbg !272, !tbaa !6
  %add44 = add i64 %call, 1, !dbg !273
  store i64 %add44, ptr %p, align 8, !dbg !273, !tbaa !6
  br label %merge42, !dbg !273

else41:                                           ; preds = %while.body29
  %eq45 = icmp eq i64 %chr, 32, !dbg !273
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !273
  %or.l = trunc i64 %eq.i6446 to i1, !dbg !273
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !273

merge42:                                          ; preds = %merge70, %then40
  %ifval73 = phi i64 [ %add44, %then40 ], [ %add72, %merge70 ], !dbg !271
  br label %while.cond28, !dbg !271

or.rhs:                                           ; preds = %else41
  %eq47 = icmp eq i64 %chr, 9, !dbg !273
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !273
  br label %or.merge, !dbg !273

or.merge:                                         ; preds = %or.rhs, %else41
  %or = phi i64 [ 1, %else41 ], [ %eq.i6448, %or.rhs ], !dbg !273
  %or.l49 = trunc i64 %or to i1, !dbg !273
  br i1 %or.l49, label %or.merge51, label %or.rhs50, !dbg !273

or.rhs50:                                         ; preds = %or.merge
  %eq52 = icmp eq i64 %chr, 10, !dbg !273
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !273
  br label %or.merge51, !dbg !273

or.merge51:                                       ; preds = %or.rhs50, %or.merge
  %or54 = phi i64 [ 1, %or.merge ], [ %eq.i6453, %or.rhs50 ], !dbg !273
  %or.l55 = trunc i64 %or54 to i1, !dbg !273
  br i1 %or.l55, label %or.merge57, label %or.rhs56, !dbg !273

or.rhs56:                                         ; preds = %or.merge51
  %eq58 = icmp eq i64 %chr, 13, !dbg !273
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !273
  br label %or.merge57, !dbg !273

or.merge57:                                       ; preds = %or.rhs56, %or.merge51
  %or60 = phi i64 [ 1, %or.merge51 ], [ %eq.i6459, %or.rhs56 ], !dbg !273
  %or.l61 = trunc i64 %or60 to i1, !dbg !273
  br i1 %or.l61, label %or.merge63, label %or.rhs62, !dbg !273

or.rhs62:                                         ; preds = %or.merge57
  %eq64 = icmp eq i64 %chr, 58, !dbg !273
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !273
  br label %or.merge63, !dbg !273

or.merge63:                                       ; preds = %or.rhs62, %or.merge57
  %or66 = phi i64 [ 1, %or.merge57 ], [ %eq.i6465, %or.rhs62 ], !dbg !273
  %cond67 = trunc i64 %or66 to i1, !dbg !273
  br i1 %cond67, label %then68, label %else69, !dbg !273

then68:                                           ; preds = %or.merge63
  %p71 = load i64, ptr %p, align 8, !dbg !274, !tbaa !6
  %add72 = add i64 %p71, 1, !dbg !274
  store i64 %add72, ptr %p, align 8, !dbg !274, !tbaa !6
  br label %merge70, !dbg !274

else69:                                           ; preds = %or.merge63
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !271

merge70:                                          ; preds = %then68
  br label %merge42, !dbg !271

then78:                                           ; preds = %while.end30
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !275

else79:                                           ; preds = %while.end30
  br label %merge80, !dbg !275

merge80:                                          ; preds = %else79
  %last = alloca i64, align 8, !dbg !276
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %last, align 8, !dbg !276, !tbaa !6
    #dbg_declare(ptr %last, !239, !DIExpression(), !277)
  %j = alloca i64, align 8, !dbg !278
  %bracket81 = load i64, ptr %bracket, align 8, !dbg !278, !tbaa !6
  %add82 = add i64 %bracket81, 1, !dbg !278
  store i64 %add82, ptr %j, align 8, !dbg !278, !tbaa !6
    #dbg_declare(ptr %j, !240, !DIExpression(), !279)
  br label %while.cond83, !dbg !280

while.cond83:                                     ; preds = %merge106, %merge80
  %j86 = load i64, ptr %j, align 8, !dbg !280, !tbaa !6
  %lt87 = icmp slt i64 %j86, %call, !dbg !280
  %lt.i6488 = zext i1 %lt87 to i64, !dbg !280
  %cond89 = trunc i64 %lt.i6488 to i1, !dbg !280
  br i1 %cond89, label %while.body84, label %while.end85, !dbg !280

while.body84:                                     ; preds = %while.cond83
  %body90 = load i64, ptr %body, align 8, !dbg !281, !tbaa !6
  %j91 = load i64, ptr %j, align 8, !dbg !281, !tbaa !6
  %chr92 = call i64 @byte_at(i64 %body90, i64 %j91), !dbg !281
  %c93 = alloca i64, align 8, !dbg !281
  store i64 %chr92, ptr %c93, align 8, !dbg !281
    #dbg_declare(ptr %c93, !241, !DIExpression(), !282)
  %eq94 = icmp eq i64 %chr92, 93, !dbg !281
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !281
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !281
  br i1 %cond96, label %then97, label %else98, !dbg !281

while.end85:                                      ; preds = %while.cond83
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !283

then97:                                           ; preds = %while.body84
  %last100 = load i64, ptr %last, align 8, !dbg !284, !tbaa !6
  ret i64 %last100, !dbg !284

else98:                                           ; preds = %while.body84
  br label %merge99, !dbg !284

merge99:                                          ; preds = %else98
  %eq101 = icmp eq i64 %chr92, 34, !dbg !284
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !284
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !284
  br i1 %cond103, label %then104, label %else105, !dbg !284

then104:                                          ; preds = %merge99
  %j107 = load i64, ptr %j, align 8, !dbg !285, !tbaa !6
  %add108 = add i64 %j107, 1, !dbg !285
  %start = alloca i64, align 8, !dbg !285
  store i64 %add108, ptr %start, align 8, !dbg !285
    #dbg_declare(ptr %start, !242, !DIExpression(), !286)
  %k = alloca i64, align 8, !dbg !287
  store i64 %add108, ptr %k, align 8, !dbg !287, !tbaa !6
    #dbg_declare(ptr %k, !243, !DIExpression(), !288)
  %close_pos = alloca i64, align 8, !dbg !289
  store i64 -1, ptr %close_pos, align 8, !dbg !289, !tbaa !6
    #dbg_declare(ptr %close_pos, !244, !DIExpression(), !290)
  br label %while.cond109, !dbg !291

else105:                                          ; preds = %merge99
  %eq142 = icmp eq i64 %chr92, 32, !dbg !292
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !292
  %or.l144 = trunc i64 %eq.i64143 to i1, !dbg !292
  br i1 %or.l144, label %or.merge146, label %or.rhs145, !dbg !292

merge106:                                         ; preds = %merge171, %merge136
  %ifval174 = phi i64 [ %add141, %merge136 ], [ %add173, %merge171 ], !dbg !293
  br label %while.cond83, !dbg !293

while.cond109:                                    ; preds = %merge124, %then104
  %k112 = load i64, ptr %k, align 8, !dbg !291, !tbaa !6
  %lt113 = icmp slt i64 %k112, %call, !dbg !291
  %lt.i64114 = zext i1 %lt113 to i64, !dbg !291
  %cond115 = trunc i64 %lt.i64114 to i1, !dbg !291
  br i1 %cond115, label %while.body110, label %while.end111, !dbg !291

while.body110:                                    ; preds = %while.cond109
  %body116 = load i64, ptr %body, align 8, !dbg !291, !tbaa !6
  %k117 = load i64, ptr %k, align 8, !dbg !291, !tbaa !6
  %chr118 = call i64 @byte_at(i64 %body116, i64 %k117), !dbg !291
  %eq119 = icmp eq i64 %chr118, 34, !dbg !291
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !291
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !291
  br i1 %cond121, label %then122, label %else123, !dbg !291

while.end111:                                     ; preds = %while.cond109
  %close_pos130 = load i64, ptr %close_pos, align 8, !dbg !294, !tbaa !6
  %lt131 = icmp slt i64 %close_pos130, 0, !dbg !294
  %lt.i64132 = zext i1 %lt131 to i64, !dbg !294
  %cond133 = trunc i64 %lt.i64132 to i1, !dbg !294
  br i1 %cond133, label %then134, label %else135, !dbg !294

then122:                                          ; preds = %while.body110
  %k125 = load i64, ptr %k, align 8, !dbg !295, !tbaa !6
  store i64 %k125, ptr %close_pos, align 8, !dbg !295, !tbaa !6
  %add126 = add i64 %call, 1, !dbg !296
  store i64 %add126, ptr %k, align 8, !dbg !296, !tbaa !6
  br label %merge124, !dbg !296

else123:                                          ; preds = %while.body110
  %k127 = load i64, ptr %k, align 8, !dbg !294, !tbaa !6
  %add128 = add i64 %k127, 1, !dbg !294
  store i64 %add128, ptr %k, align 8, !dbg !294, !tbaa !6
  br label %merge124, !dbg !294

merge124:                                         ; preds = %else123, %then122
  %ifval129 = phi i64 [ %add126, %then122 ], [ %add128, %else123 ], !dbg !294
  br label %while.cond109, !dbg !294

then134:                                          ; preds = %while.end111
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !297

else135:                                          ; preds = %while.end111
  br label %merge136, !dbg !297

merge136:                                         ; preds = %else135
  %body137 = load i64, ptr %body, align 8, !dbg !298, !tbaa !6
  %close_pos138 = load i64, ptr %close_pos, align 8, !dbg !298, !tbaa !6
  %call139 = call i64 @slice(i64 %body137, i64 %add108, i64 %close_pos138), !dbg !298
  store i64 %call139, ptr %last, align 8, !dbg !298, !tbaa !6
  %close_pos140 = load i64, ptr %close_pos, align 8, !dbg !292, !tbaa !6
  %add141 = add i64 %close_pos140, 1, !dbg !292
  store i64 %add141, ptr %j, align 8, !dbg !292, !tbaa !6
  br label %merge106, !dbg !292

or.rhs145:                                        ; preds = %else105
  %eq147 = icmp eq i64 %chr92, 9, !dbg !292
  %eq.i64148 = zext i1 %eq147 to i64, !dbg !292
  br label %or.merge146, !dbg !292

or.merge146:                                      ; preds = %or.rhs145, %else105
  %or149 = phi i64 [ 1, %else105 ], [ %eq.i64148, %or.rhs145 ], !dbg !292
  %or.l150 = trunc i64 %or149 to i1, !dbg !292
  br i1 %or.l150, label %or.merge152, label %or.rhs151, !dbg !292

or.rhs151:                                        ; preds = %or.merge146
  %eq153 = icmp eq i64 %chr92, 10, !dbg !292
  %eq.i64154 = zext i1 %eq153 to i64, !dbg !292
  br label %or.merge152, !dbg !292

or.merge152:                                      ; preds = %or.rhs151, %or.merge146
  %or155 = phi i64 [ 1, %or.merge146 ], [ %eq.i64154, %or.rhs151 ], !dbg !292
  %or.l156 = trunc i64 %or155 to i1, !dbg !292
  br i1 %or.l156, label %or.merge158, label %or.rhs157, !dbg !292

or.rhs157:                                        ; preds = %or.merge152
  %eq159 = icmp eq i64 %chr92, 13, !dbg !292
  %eq.i64160 = zext i1 %eq159 to i64, !dbg !292
  br label %or.merge158, !dbg !292

or.merge158:                                      ; preds = %or.rhs157, %or.merge152
  %or161 = phi i64 [ 1, %or.merge152 ], [ %eq.i64160, %or.rhs157 ], !dbg !292
  %or.l162 = trunc i64 %or161 to i1, !dbg !292
  br i1 %or.l162, label %or.merge164, label %or.rhs163, !dbg !292

or.rhs163:                                        ; preds = %or.merge158
  %eq165 = icmp eq i64 %chr92, 44, !dbg !292
  %eq.i64166 = zext i1 %eq165 to i64, !dbg !292
  br label %or.merge164, !dbg !292

or.merge164:                                      ; preds = %or.rhs163, %or.merge158
  %or167 = phi i64 [ 1, %or.merge158 ], [ %eq.i64166, %or.rhs163 ], !dbg !292
  %cond168 = trunc i64 %or167 to i1, !dbg !292
  br i1 %cond168, label %then169, label %else170, !dbg !292

then169:                                          ; preds = %or.merge164
  %j172 = load i64, ptr %j, align 8, !dbg !299, !tbaa !6
  %add173 = add i64 %j172, 1, !dbg !299
  store i64 %add173, ptr %j, align 8, !dbg !299, !tbaa !6
  br label %merge171, !dbg !299

else170:                                          ; preds = %or.merge164
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !293

merge171:                                         ; preds = %then169
  br label %merge106, !dbg !293
}

define i64 @registry_resolve_latest_version(i64 %0, i64 %1) !dbg !300 {
entry:
  %base_url = alloca i64, align 8, !dbg !283
  store i64 %0, ptr %base_url, align 8, !dbg !283
  %pkg = alloca i64, align 8, !dbg !283
  store i64 %1, ptr %pkg, align 8, !dbg !283
  %base_url1 = load i64, ptr %base_url, align 8, !dbg !283, !tbaa !6
  %streq = call i64 @str_eq(i64 %base_url1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !283
  %cond = trunc i64 %streq to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !305

else:                                             ; preds = %entry
  br label %merge, !dbg !305

merge:                                            ; preds = %else
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !305, !tbaa !6
  %call = call i64 @registry_client_validate_pkg_name(i64 %pkg2), !dbg !305
  %not.cmp = icmp eq i64 %call, 0, !dbg !305
  %not = zext i1 %not.cmp to i64, !dbg !305
  %cond3 = trunc i64 %not to i1, !dbg !305
  br i1 %cond3, label %then4, label %else5, !dbg !305

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !306

else5:                                            ; preds = %merge
  br label %merge6, !dbg !306

merge6:                                           ; preds = %else5
  %base_url7 = load i64, ptr %base_url, align 8, !dbg !307, !tbaa !6
  %pkg8 = load i64, ptr %pkg, align 8, !dbg !307, !tbaa !6
  %call9 = call i64 @registry_client_make_index_url(i64 %base_url7, i64 %pkg8), !dbg !307
  %url = alloca i64, align 8, !dbg !307
  store i64 %call9, ptr %url, align 8, !dbg !307
    #dbg_declare(ptr %url, !302, !DIExpression(), !308)
  %call10 = call i64 @http_get(i64 %call9), !dbg !309
  %resp = alloca i64, align 8, !dbg !309
  store i64 %call10, ptr %resp, align 8, !dbg !309
    #dbg_declare(ptr %resp, !303, !DIExpression(), !310)
  %call11 = call i64 @http_response_ok(i64 %call10), !dbg !309
  %not.cmp12 = icmp eq i64 %call11, 0, !dbg !309
  %not13 = zext i1 %not.cmp12 to i64, !dbg !309
  %cond14 = trunc i64 %not13 to i1, !dbg !309
  br i1 %cond14, label %then15, label %else16, !dbg !309

then15:                                           ; preds = %merge6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !311

else16:                                           ; preds = %merge6
  br label %merge17, !dbg !311

merge17:                                          ; preds = %else16
  %call18 = call i64 @http_response_body(i64 %call10), !dbg !312
  %body = alloca i64, align 8, !dbg !312
  store i64 %call18, ptr %body, align 8, !dbg !312
    #dbg_declare(ptr %body, !304, !DIExpression(), !313)
  %call19 = call i64 @registry_index_parse_latest(i64 %call18), !dbg !314
  ret i64 %call19, !dbg !314
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/registry_client.vl", directory: ".")
!2 = distinct !DISubprogram(name: "registry_fetch_result_ok", linkageName: "registry_fetch_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 55, column: 65, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "registry_fetch_result_error_msg", linkageName: "registry_fetch_result_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 56, column: 74, scope: !10)
!12 = distinct !DISubprogram(name: "registry_fetch_result_status_code", linkageName: "registry_fetch_result_status_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 57, column: 73, scope: !12)
!14 = distinct !DISubprogram(name: "registry_fetch_result_body", linkageName: "registry_fetch_result_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 58, column: 69, scope: !14)
!16 = distinct !DISubprogram(name: "registry_fetch_result_content_type", linkageName: "registry_fetch_result_content_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 59, column: 77, scope: !16)
!18 = distinct !DISubprogram(name: "registry_fetch_ok", linkageName: "registry_fetch_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 64, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "registry_fetch_err", linkageName: "registry_fetch_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 74, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "registry_fetch_err_with_status", linkageName: "registry_fetch_err_with_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 84, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "rclient_cat2", linkageName: "rclient_cat2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 95, column: 48, scope: !24)
!26 = distinct !DISubprogram(name: "rclient_cat3", linkageName: "rclient_cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 97, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "rclient_cat4", linkageName: "rclient_cat4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 100, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "rclient_is_alnum", linkageName: "rclient_is_alnum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 108, column: 22, scope: !30)
!32 = !DILocation(line: 111, column: 22, scope: !30)
!33 = !DILocation(line: 114, column: 23, scope: !30)
!34 = !DILocation(line: 116, column: 5, scope: !30)
!35 = distinct !DISubprogram(name: "rclient_is_pkg_char", linkageName: "rclient_is_pkg_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 121, column: 30, scope: !35)
!37 = !DILocation(line: 122, column: 18, scope: !35)
!38 = !DILocation(line: 123, column: 18, scope: !35)
!39 = !DILocation(line: 124, column: 5, scope: !35)
!40 = distinct !DISubprogram(name: "rclient_is_ver_char", linkageName: "rclient_is_ver_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 129, column: 30, scope: !40)
!42 = !DILocation(line: 130, column: 18, scope: !40)
!43 = !DILocation(line: 131, column: 18, scope: !40)
!44 = !DILocation(line: 132, column: 18, scope: !40)
!45 = !DILocation(line: 133, column: 18, scope: !40)
!46 = !DILocation(line: 134, column: 5, scope: !40)
!47 = distinct !DISubprogram(name: "rclient_is_file_char", linkageName: "rclient_is_file_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 139, column: 30, scope: !47)
!49 = !DILocation(line: 140, column: 18, scope: !47)
!50 = !DILocation(line: 141, column: 18, scope: !47)
!51 = !DILocation(line: 142, column: 18, scope: !47)
!52 = !DILocation(line: 143, column: 18, scope: !47)
!53 = !DILocation(line: 144, column: 5, scope: !47)
!54 = distinct !DISubprogram(name: "registry_client_validate_pkg_name", linkageName: "registry_client_validate_pkg_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !58, !59, !60, !61, !62, !63}
!56 = !DILocalVariable(name: "n", scope: !54, file: !1, line: 153, type: !57)
!57 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!58 = !DILocalVariable(name: "seg_start", scope: !54, file: !1, line: 155, type: !57)
!59 = !DILocalVariable(name: "i", scope: !54, file: !1, line: 156, type: !57)
!60 = !DILocalVariable(name: "at_term", scope: !54, file: !1, line: 158, type: !57)
!61 = !DILocalVariable(name: "seg_len", scope: !54, file: !1, line: 165, type: !57)
!62 = !DILocalVariable(name: "seg", scope: !54, file: !1, line: 167, type: !57)
!63 = !DILocalVariable(name: "j", scope: !54, file: !1, line: 170, type: !57)
!64 = !DILocation(line: 153, column: 5, scope: !54)
!65 = !DILocation(line: 153, scope: !54)
!66 = !DILocation(line: 154, column: 17, scope: !54)
!67 = !DILocation(line: 155, column: 5, scope: !54)
!68 = !DILocation(line: 155, scope: !54)
!69 = !DILocation(line: 156, column: 5, scope: !54)
!70 = !DILocation(line: 156, scope: !54)
!71 = !DILocation(line: 157, column: 5, scope: !54)
!72 = !DILocation(line: 158, column: 9, scope: !54)
!73 = !DILocation(line: 158, scope: !54)
!74 = !DILocation(line: 179, column: 5, scope: !54)
!75 = !DILocation(line: 160, column: 21, scope: !54)
!76 = !DILocation(line: 162, column: 40, scope: !54)
!77 = !DILocation(line: 165, column: 13, scope: !54)
!78 = !DILocation(line: 165, scope: !54)
!79 = !DILocation(line: 175, column: 23, scope: !54)
!80 = !DILocation(line: 177, column: 11, scope: !54)
!81 = !DILocation(line: 166, column: 31, scope: !54)
!82 = !DILocation(line: 167, column: 13, scope: !54)
!83 = !DILocation(line: 167, scope: !54)
!84 = !DILocation(line: 168, column: 30, scope: !54)
!85 = !DILocation(line: 169, column: 31, scope: !54)
!86 = !DILocation(line: 170, column: 13, scope: !54)
!87 = !DILocation(line: 170, scope: !54)
!88 = !DILocation(line: 171, column: 13, scope: !54)
!89 = !DILocation(line: 172, column: 54, scope: !54)
!90 = !DILocation(line: 173, column: 19, scope: !54)
!91 = distinct !DISubprogram(name: "registry_client_validate_version", linkageName: "registry_client_validate_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "n", scope: !91, file: !1, line: 183, type: !57)
!94 = !DILocalVariable(name: "i", scope: !91, file: !1, line: 188, type: !57)
!95 = !DILocation(line: 183, column: 5, scope: !91)
!96 = !DILocation(line: 183, scope: !91)
!97 = !DILocation(line: 184, column: 17, scope: !91)
!98 = !DILocation(line: 185, column: 23, scope: !91)
!99 = !DILocation(line: 186, column: 21, scope: !91)
!100 = !DILocation(line: 187, column: 22, scope: !91)
!101 = !DILocation(line: 188, column: 5, scope: !91)
!102 = !DILocation(line: 188, scope: !91)
!103 = !DILocation(line: 189, column: 5, scope: !91)
!104 = !DILocation(line: 193, column: 5, scope: !91)
!105 = !DILocation(line: 190, column: 46, scope: !91)
!106 = !DILocation(line: 191, column: 11, scope: !91)
!107 = distinct !DISubprogram(name: "registry_client_validate_filename", linkageName: "registry_client_validate_filename", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110, !111, !112, !113, !114, !115}
!109 = !DILocalVariable(name: "n", scope: !107, file: !1, line: 200, type: !57)
!110 = !DILocalVariable(name: "k", scope: !107, file: !1, line: 203, type: !57)
!111 = !DILocalVariable(name: "seg_start", scope: !107, file: !1, line: 209, type: !57)
!112 = !DILocalVariable(name: "i", scope: !107, file: !1, line: 210, type: !57)
!113 = !DILocalVariable(name: "at_term", scope: !107, file: !1, line: 212, type: !57)
!114 = !DILocalVariable(name: "seg_len", scope: !107, file: !1, line: 219, type: !57)
!115 = !DILocalVariable(name: "seg", scope: !107, file: !1, line: 221, type: !57)
!116 = !DILocation(line: 200, column: 5, scope: !107)
!117 = !DILocation(line: 200, scope: !107)
!118 = !DILocation(line: 201, column: 17, scope: !107)
!119 = !DILocation(line: 203, column: 5, scope: !107)
!120 = !DILocation(line: 203, scope: !107)
!121 = !DILocation(line: 204, column: 5, scope: !107)
!122 = !DILocation(line: 209, column: 5, scope: !107)
!123 = !DILocation(line: 209, scope: !107)
!124 = !DILocation(line: 210, column: 5, scope: !107)
!125 = !DILocation(line: 210, scope: !107)
!126 = !DILocation(line: 211, column: 5, scope: !107)
!127 = !DILocation(line: 205, column: 48, scope: !107)
!128 = !DILocation(line: 206, column: 11, scope: !107)
!129 = !DILocation(line: 212, column: 9, scope: !107)
!130 = !DILocation(line: 212, scope: !107)
!131 = !DILocation(line: 228, column: 5, scope: !107)
!132 = !DILocation(line: 214, column: 21, scope: !107)
!133 = !DILocation(line: 216, column: 40, scope: !107)
!134 = !DILocation(line: 219, column: 13, scope: !107)
!135 = !DILocation(line: 219, scope: !107)
!136 = !DILocation(line: 224, column: 23, scope: !107)
!137 = !DILocation(line: 226, column: 11, scope: !107)
!138 = !DILocation(line: 220, column: 31, scope: !107)
!139 = !DILocation(line: 221, column: 13, scope: !107)
!140 = !DILocation(line: 221, scope: !107)
!141 = !DILocation(line: 222, column: 30, scope: !107)
!142 = !DILocation(line: 223, column: 31, scope: !107)
!143 = distinct !DISubprogram(name: "rclient_strip_trailing_slash", linkageName: "rclient_strip_trailing_slash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "n", scope: !143, file: !1, line: 236, type: !57)
!146 = !DILocation(line: 236, column: 5, scope: !143)
!147 = !DILocation(line: 236, scope: !143)
!148 = !DILocation(line: 237, column: 17, scope: !143)
!149 = !DILocation(line: 239, column: 9, scope: !143)
!150 = !DILocation(line: 241, column: 5, scope: !143)
!151 = distinct !DISubprogram(name: "registry_client_make_index_url", linkageName: "registry_client_make_index_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153}
!153 = !DILocalVariable(name: "base", scope: !151, file: !1, line: 247, type: !57)
!154 = !DILocation(line: 247, column: 5, scope: !151)
!155 = !DILocation(line: 247, scope: !151)
!156 = !DILocation(line: 248, column: 5, scope: !151)
!157 = distinct !DISubprogram(name: "registry_client_make_file_url", linkageName: "registry_client_make_file_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160}
!159 = !DILocalVariable(name: "base", scope: !157, file: !1, line: 257, type: !57)
!160 = !DILocalVariable(name: "s", scope: !157, file: !1, line: 258, type: !57)
!161 = !DILocation(line: 257, column: 5, scope: !157)
!162 = !DILocation(line: 257, scope: !157)
!163 = !DILocation(line: 258, column: 5, scope: !157)
!164 = !DILocation(line: 258, scope: !157)
!165 = !DILocation(line: 259, column: 7, scope: !157)
!166 = !DILocation(line: 260, column: 7, scope: !157)
!167 = !DILocation(line: 261, column: 7, scope: !157)
!168 = !DILocation(line: 262, column: 7, scope: !157)
!169 = !DILocation(line: 263, column: 5, scope: !157)
!170 = distinct !DISubprogram(name: "rclient_translate_response", linkageName: "rclient_translate_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173, !174, !175, !176}
!172 = !DILocalVariable(name: "ok", scope: !170, file: !1, line: 271, type: !57)
!173 = !DILocalVariable(name: "code", scope: !170, file: !1, line: 272, type: !57)
!174 = !DILocalVariable(name: "emsg", scope: !170, file: !1, line: 273, type: !57)
!175 = !DILocalVariable(name: "body", scope: !170, file: !1, line: 274, type: !57)
!176 = !DILocalVariable(name: "ct", scope: !170, file: !1, line: 275, type: !57)
!177 = !DILocation(line: 271, column: 5, scope: !170)
!178 = !DILocation(line: 271, scope: !170)
!179 = !DILocation(line: 272, column: 5, scope: !170)
!180 = !DILocation(line: 272, scope: !170)
!181 = !DILocation(line: 273, column: 5, scope: !170)
!182 = !DILocation(line: 273, scope: !170)
!183 = !DILocation(line: 274, column: 5, scope: !170)
!184 = !DILocation(line: 274, scope: !170)
!185 = !DILocation(line: 275, column: 5, scope: !170)
!186 = !DILocation(line: 275, scope: !170)
!187 = !DILocation(line: 276, column: 5, scope: !170)
!188 = distinct !DISubprogram(name: "registry_client_translate_fields", linkageName: "registry_client_translate_fields", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193}
!190 = !DILocalVariable(name: "subject", scope: !188, file: !1, line: 293, type: !57)
!191 = !DILocalVariable(name: "nf_msg", scope: !188, file: !1, line: 295, type: !57)
!192 = !DILocalVariable(name: "code_str", scope: !188, file: !1, line: 298, type: !57)
!193 = !DILocalVariable(name: "err", scope: !188, file: !1, line: 299, type: !57)
!194 = !DILocation(line: 290, column: 9, scope: !188)
!195 = !DILocation(line: 293, column: 9, scope: !188)
!196 = !DILocation(line: 293, scope: !188)
!197 = !DILocation(line: 296, column: 9, scope: !188)
!198 = !DILocation(line: 298, column: 5, scope: !188)
!199 = !DILocation(line: 298, scope: !188)
!200 = !DILocation(line: 299, column: 5, scope: !188)
!201 = !DILocation(line: 299, scope: !188)
!202 = !DILocation(line: 300, column: 5, scope: !188)
!203 = !DILocation(line: 294, column: 35, scope: !188)
!204 = !DILocation(line: 295, column: 9, scope: !188)
!205 = !DILocation(line: 295, scope: !188)
!206 = distinct !DISubprogram(name: "registry_client_fetch_index", linkageName: "registry_client_fetch_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209}
!208 = !DILocalVariable(name: "url", scope: !206, file: !1, line: 309, type: !57)
!209 = !DILocalVariable(name: "resp", scope: !206, file: !1, line: 310, type: !57)
!210 = !DILocation(line: 307, column: 9, scope: !206)
!211 = !DILocation(line: 309, column: 5, scope: !206)
!212 = !DILocation(line: 309, scope: !206)
!213 = !DILocation(line: 310, column: 5, scope: !206)
!214 = !DILocation(line: 310, scope: !206)
!215 = !DILocation(line: 311, column: 5, scope: !206)
!216 = distinct !DISubprogram(name: "registry_client_fetch_file", linkageName: "registry_client_fetch_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219}
!218 = !DILocalVariable(name: "url", scope: !216, file: !1, line: 329, type: !57)
!219 = !DILocalVariable(name: "resp", scope: !216, file: !1, line: 330, type: !57)
!220 = !DILocation(line: 321, column: 9, scope: !216)
!221 = !DILocation(line: 324, column: 9, scope: !216)
!222 = !DILocation(line: 327, column: 9, scope: !216)
!223 = !DILocation(line: 329, column: 5, scope: !216)
!224 = !DILocation(line: 329, scope: !216)
!225 = !DILocation(line: 330, column: 5, scope: !216)
!226 = !DILocation(line: 330, scope: !216)
!227 = !DILocation(line: 331, column: 5, scope: !216)
!228 = distinct !DISubprogram(name: "registry_index_parse_latest", linkageName: "registry_index_parse_latest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244}
!230 = !DILocalVariable(name: "n", scope: !228, file: !1, line: 341, type: !57)
!231 = !DILocalVariable(name: "key", scope: !228, file: !1, line: 343, type: !57)
!232 = !DILocalVariable(name: "klen", scope: !228, file: !1, line: 344, type: !57)
!233 = !DILocalVariable(name: "key_pos", scope: !228, file: !1, line: 346, type: !57)
!234 = !DILocalVariable(name: "i", scope: !228, file: !1, line: 347, type: !57)
!235 = !DILocalVariable(name: "limit", scope: !228, file: !1, line: 348, type: !57)
!236 = !DILocalVariable(name: "p", scope: !228, file: !1, line: 358, type: !57)
!237 = !DILocalVariable(name: "bracket", scope: !228, file: !1, line: 359, type: !57)
!238 = !DILocalVariable(name: "c", scope: !228, file: !1, line: 361, type: !57)
!239 = !DILocalVariable(name: "last", scope: !228, file: !1, line: 374, type: !57)
!240 = !DILocalVariable(name: "j", scope: !228, file: !1, line: 375, type: !57)
!241 = !DILocalVariable(name: "c", scope: !228, file: !1, line: 377, type: !57)
!242 = !DILocalVariable(name: "start", scope: !228, file: !1, line: 380, type: !57)
!243 = !DILocalVariable(name: "k", scope: !228, file: !1, line: 381, type: !57)
!244 = !DILocalVariable(name: "close_pos", scope: !228, file: !1, line: 382, type: !57)
!245 = !DILocation(line: 341, column: 5, scope: !228)
!246 = !DILocation(line: 341, scope: !228)
!247 = !DILocation(line: 342, column: 17, scope: !228)
!248 = !DILocation(line: 343, column: 5, scope: !228)
!249 = !DILocation(line: 343, scope: !228)
!250 = !DILocation(line: 344, column: 5, scope: !228)
!251 = !DILocation(line: 344, scope: !228)
!252 = !DILocation(line: 345, column: 19, scope: !228)
!253 = !DILocation(line: 346, column: 5, scope: !228)
!254 = !DILocation(line: 346, scope: !228)
!255 = !DILocation(line: 347, column: 5, scope: !228)
!256 = !DILocation(line: 347, scope: !228)
!257 = !DILocation(line: 348, column: 5, scope: !228)
!258 = !DILocation(line: 348, scope: !228)
!259 = !DILocation(line: 349, column: 5, scope: !228)
!260 = !DILocation(line: 354, column: 15, scope: !228)
!261 = !DILocation(line: 351, column: 21, scope: !228)
!262 = !DILocation(line: 352, column: 15, scope: !228)
!263 = !DILocation(line: 357, column: 22, scope: !228)
!264 = !DILocation(line: 358, column: 5, scope: !228)
!265 = !DILocation(line: 358, scope: !228)
!266 = !DILocation(line: 359, column: 5, scope: !228)
!267 = !DILocation(line: 359, scope: !228)
!268 = !DILocation(line: 360, column: 5, scope: !228)
!269 = !DILocation(line: 361, column: 9, scope: !228)
!270 = !DILocation(line: 361, scope: !228)
!271 = !DILocation(line: 369, column: 17, scope: !228)
!272 = !DILocation(line: 363, column: 21, scope: !228)
!273 = !DILocation(line: 364, column: 15, scope: !228)
!274 = !DILocation(line: 367, column: 19, scope: !228)
!275 = !DILocation(line: 373, column: 22, scope: !228)
!276 = !DILocation(line: 374, column: 5, scope: !228)
!277 = !DILocation(line: 374, scope: !228)
!278 = !DILocation(line: 375, column: 5, scope: !228)
!279 = !DILocation(line: 375, scope: !228)
!280 = !DILocation(line: 376, column: 5, scope: !228)
!281 = !DILocation(line: 377, column: 9, scope: !228)
!282 = !DILocation(line: 377, scope: !228)
!283 = !DILocation(line: 402, column: 5, scope: !228)
!284 = !DILocation(line: 378, column: 22, scope: !228)
!285 = !DILocation(line: 380, column: 13, scope: !228)
!286 = !DILocation(line: 380, scope: !228)
!287 = !DILocation(line: 381, column: 13, scope: !228)
!288 = !DILocation(line: 381, scope: !228)
!289 = !DILocation(line: 382, column: 13, scope: !228)
!290 = !DILocation(line: 382, scope: !228)
!291 = !DILocation(line: 383, column: 13, scope: !228)
!292 = !DILocation(line: 393, column: 15, scope: !228)
!293 = !DILocation(line: 398, column: 17, scope: !228)
!294 = !DILocation(line: 388, column: 23, scope: !228)
!295 = !DILocation(line: 385, column: 31, scope: !228)
!296 = !DILocation(line: 386, column: 23, scope: !228)
!297 = !DILocation(line: 391, column: 32, scope: !228)
!298 = !DILocation(line: 392, column: 18, scope: !228)
!299 = !DILocation(line: 396, column: 19, scope: !228)
!300 = distinct !DISubprogram(name: "registry_resolve_latest_version", linkageName: "registry_resolve_latest_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !301)
!301 = !{!302, !303, !304}
!302 = !DILocalVariable(name: "url", scope: !300, file: !1, line: 412, type: !57)
!303 = !DILocalVariable(name: "resp", scope: !300, file: !1, line: 413, type: !57)
!304 = !DILocalVariable(name: "body", scope: !300, file: !1, line: 415, type: !57)
!305 = !DILocation(line: 410, column: 25, scope: !300)
!306 = !DILocation(line: 411, column: 53, scope: !300)
!307 = !DILocation(line: 412, column: 5, scope: !300)
!308 = !DILocation(line: 412, scope: !300)
!309 = !DILocation(line: 413, column: 5, scope: !300)
!310 = !DILocation(line: 413, scope: !300)
!311 = !DILocation(line: 414, column: 38, scope: !300)
!312 = !DILocation(line: 415, column: 5, scope: !300)
!313 = !DILocation(line: 415, scope: !300)
!314 = !DILocation(line: 416, column: 5, scope: !300)

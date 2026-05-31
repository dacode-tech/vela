; ModuleID = 'bootstrap/stage2/src/tools/registry/wire.vl'
source_filename = "bootstrap/stage2/src/tools/registry/wire.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"OK\00" }>
@.vstr.3 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Bad Request\00" }>
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Not Found\00" }>
@.vstr.5 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Method Not Allowed\00" }>
@.vstr.6 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"URI Too Long\00" }>
@.vstr.7 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"Internal Server Error\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Unknown\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"incomplete request\00" }>
@.vstr.16 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"malformed request line\00" }>
@.vstr.17 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"malformed request line\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"GET\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"HEAD\00" }>
@.vstr.20 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"method not allowed: \00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"HTTP/1.0\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"HTTP/1.1\00" }>
@.vstr.23 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unsupported HTTP version: \00" }>
@.vstr.24 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"empty path\00" }>
@.vstr.25 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"path too long: \00" }>
@.vstr.26 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"path must start with '/'\00" }>
@.vstr.27 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"path contains NUL byte\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"HTTP/1.1 \00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0D\0A\00" }>
@.vstr.32 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Content-Type: \00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0D\0A\00" }>
@.vstr.34 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"Content-Length: \00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0D\0A\00" }>
@.vstr.36 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"Connection: close\0D\0A\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0D\0A\00" }>
@.vstr.38 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"404 Not Found: \00" }>
@.vstr.39 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"text/plain\00" }>
@.vstr.40 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"400 Bad Request: \00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"text/plain\00" }>
@.vstr.42 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"text/plain\00" }>
@.vstr.43 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"405 Method Not Allowed\00" }>
@.vstr.44 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"text/plain\00" }>
@.vstr.45 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"414 URI Too Long\00" }>
@.vstr.46 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"500 Internal Server Error: \00" }>
@.vstr.47 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"text/plain\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @HttpRequest.__field_get_method(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %method = load i64, ptr %f.ptr, align 8
  ret i64 %method
}

define i64 @HttpRequest.__field_set_method(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HttpRequest.__field_get_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @HttpRequest.__field_set_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HttpRequest.__field_get_has_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_body = load i64, ptr %f.ptr, align 8
  ret i64 %has_body
}

define i64 @HttpRequest.__field_set_has_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HttpRequestParseResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @HttpRequestParseResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HttpRequestParseResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @HttpRequestParseResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HttpRequestParseResult.__field_get_request(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %request = load i64, ptr %f.ptr, align 8
  ret i64 %request
}

define i64 @HttpRequestParseResult.__field_set_request(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @rwire_max_path_bytes() !dbg !2 {
entry:
  ret i64 4096, !dbg !5
}

define i64 @rwire_request_method(i64 %0) !dbg !6 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !7, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !7
  %method = load i64, ptr %field, align 8, !dbg !7
  ret i64 %method, !dbg !7
}

define i64 @rwire_request_path(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %r, align 8, !dbg !7
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  %path = load i64, ptr %field, align 8, !dbg !13
  ret i64 %path, !dbg !13
}

define i64 @rwire_request_has_body(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %has_body = load i64, ptr %field, align 8, !dbg !15
  ret i64 %has_body, !dbg !15
}

define i64 @rwire_parse_ok(i64 %0) !dbg !16 {
entry:
  %r = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %r, align 8, !dbg !15
  %r1 = load i64, ptr %r, align 8, !dbg !17, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %ok = load i64, ptr %field, align 8, !dbg !17
  ret i64 %ok, !dbg !17
}

define i64 @rwire_parse_error_msg(i64 %0) !dbg !18 {
entry:
  %r = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %r, align 8, !dbg !17
  %r1 = load i64, ptr %r, align 8, !dbg !19, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %error_msg = load i64, ptr %field, align 8, !dbg !19
  ret i64 %error_msg, !dbg !19
}

define i64 @rwire_parse_request_get(i64 %0) !dbg !20 {
entry:
  %r = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %r, align 8, !dbg !19
  %r1 = load i64, ptr %r, align 8, !dbg !21, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !21
  %request = load i64, ptr %field, align 8, !dbg !21
  ret i64 %request, !dbg !21
}

define internal i64 @rcat2(i64 %0, i64 %1) !dbg !22 {
entry:
  %a = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %a, align 8, !dbg !21
  %b = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %b, align 8, !dbg !21
  %a1 = load i64, ptr %a, align 8, !dbg !23, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !23, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !23
  ret i64 %call, !dbg !23
}

define internal i64 @rcat3(i64 %0, i64 %1, i64 %2) !dbg !24 {
entry:
  %a = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %a, align 8, !dbg !23
  %b = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %b, align 8, !dbg !23
  %c = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %c, align 8, !dbg !23
  %a1 = load i64, ptr %a, align 8, !dbg !25, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !25, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !25
  %c3 = load i64, ptr %c, align 8, !dbg !25, !tbaa !8
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !25
  ret i64 %call4, !dbg !25
}

define internal i64 @rcat4(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !26 {
entry:
  %a = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %a, align 8, !dbg !25
  %b = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %b, align 8, !dbg !25
  %c = alloca i64, align 8, !dbg !25
  store i64 %2, ptr %c, align 8, !dbg !25
  %d = alloca i64, align 8, !dbg !25
  store i64 %3, ptr %d, align 8, !dbg !25
  %a1 = load i64, ptr %a, align 8, !dbg !31, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !31, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !31
  %ab = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %ab, align 8, !dbg !31
    #dbg_declare(ptr %ab, !28, !DIExpression(), !32)
  %c3 = load i64, ptr %c, align 8, !dbg !33, !tbaa !8
  %d4 = load i64, ptr %d, align 8, !dbg !33, !tbaa !8
  %call5 = call i64 @__vela_string_concat(i64 %c3, i64 %d4), !dbg !33
  %cd = alloca i64, align 8, !dbg !33
  store i64 %call5, ptr %cd, align 8, !dbg !33
    #dbg_declare(ptr %cd, !30, !DIExpression(), !34)
  %call6 = call i64 @__vela_string_concat(i64 %call, i64 %call5), !dbg !35
  ret i64 %call6, !dbg !35
}

define internal i64 @rwire_empty_request() !dbg !36 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !37
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !37
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 0, ptr %field2, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  ret i64 %struct.i64, !dbg !37
}

declare noalias ptr @malloc(i32)

define internal i64 @rwire_status_text(i64 %0) !dbg !38 {
entry:
  %code = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %code, align 8, !dbg !37
  %code1 = load i64, ptr %code, align 8, !dbg !37, !tbaa !8
  %eq = icmp eq i64 %code1, 200, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !39, !tbaa !8
  %eq3 = icmp eq i64 %code2, 400, !dbg !39
  %eq.i644 = zext i1 %eq3 to i64, !dbg !39
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !39
  br i1 %cond5, label %then6, label %else7, !dbg !39

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !40

else7:                                            ; preds = %merge
  br label %merge8, !dbg !40

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !40, !tbaa !8
  %eq10 = icmp eq i64 %code9, 404, !dbg !40
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !40
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !40
  br i1 %cond12, label %then13, label %else14, !dbg !40

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !41

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !41

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !41, !tbaa !8
  %eq17 = icmp eq i64 %code16, 405, !dbg !41
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !41
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !41
  br i1 %cond19, label %then20, label %else21, !dbg !41

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !42

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !42

merge22:                                          ; preds = %else21
  %code23 = load i64, ptr %code, align 8, !dbg !42, !tbaa !8
  %eq24 = icmp eq i64 %code23, 414, !dbg !42
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !42
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !42
  br i1 %cond26, label %then27, label %else28, !dbg !42

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !43

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !43

merge29:                                          ; preds = %else28
  %code30 = load i64, ptr %code, align 8, !dbg !43, !tbaa !8
  %eq31 = icmp eq i64 %code30, 500, !dbg !43
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !43
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !43
  br i1 %cond33, label %then34, label %else35, !dbg !43

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !44

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !44

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !45
}

define internal i64 @rwire_find_header_end(i64 %0) !dbg !46 {
entry:
  %buf = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %buf, align 8, !dbg !45
  %buf1 = load i64, ptr %buf, align 8, !dbg !51, !tbaa !8
  %call = call i64 @len(i64 %buf1), !dbg !51
  %n = alloca i64, align 8, !dbg !51
  store i64 %call, ptr %n, align 8, !dbg !51
    #dbg_declare(ptr %n, !48, !DIExpression(), !52)
  %lt = icmp slt i64 %call, 4, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i64 -1, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !54
  store i64 0, ptr %i, align 8, !dbg !54, !tbaa !8
    #dbg_declare(ptr %i, !49, !DIExpression(), !55)
  %sub = sub i64 %call, 3, !dbg !56
  %limit = alloca i64, align 8, !dbg !56
  store i64 %sub, ptr %limit, align 8, !dbg !56
    #dbg_declare(ptr %limit, !50, !DIExpression(), !57)
  br label %while.cond, !dbg !58

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !58, !tbaa !8
  %lt3 = icmp slt i64 %i2, %sub, !dbg !58
  %lt.i644 = zext i1 %lt3 to i64, !dbg !58
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !58
  br i1 %cond5, label %while.body, label %while.end, !dbg !58

while.body:                                       ; preds = %while.cond
  %buf6 = load i64, ptr %buf, align 8, !dbg !58, !tbaa !8
  %i7 = load i64, ptr %i, align 8, !dbg !58, !tbaa !8
  %chr = call i64 @byte_at(i64 %buf6, i64 %i7), !dbg !58
  %eq = icmp eq i64 %chr, 13, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond8, label %then9, label %else10, !dbg !58

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !59

then9:                                            ; preds = %while.body
  %buf12 = load i64, ptr %buf, align 8, !dbg !58, !tbaa !8
  %i13 = load i64, ptr %i, align 8, !dbg !58, !tbaa !8
  %add = add i64 %i13, 1, !dbg !58
  %chr14 = call i64 @byte_at(i64 %buf12, i64 %add), !dbg !58
  %eq15 = icmp eq i64 %chr14, 10, !dbg !58
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !58
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !58
  br i1 %cond17, label %then18, label %else19, !dbg !58

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !60

merge11:                                          ; preds = %else10, %merge20
  %ifval44 = phi i64 [ %ifval43, %merge20 ], [ 0, %else10 ], !dbg !60
  %i45 = load i64, ptr %i, align 8, !dbg !61, !tbaa !8
  %add46 = add i64 %i45, 1, !dbg !61
  store i64 %add46, ptr %i, align 8, !dbg !61, !tbaa !8
  br label %while.cond, !dbg !61

then18:                                           ; preds = %then9
  %buf21 = load i64, ptr %buf, align 8, !dbg !58, !tbaa !8
  %i22 = load i64, ptr %i, align 8, !dbg !58, !tbaa !8
  %add23 = add i64 %i22, 2, !dbg !58
  %chr24 = call i64 @byte_at(i64 %buf21, i64 %add23), !dbg !58
  %eq25 = icmp eq i64 %chr24, 13, !dbg !58
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !58
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !58
  br i1 %cond27, label %then28, label %else29, !dbg !58

else19:                                           ; preds = %then9
  br label %merge20, !dbg !60

merge20:                                          ; preds = %else19, %merge30
  %ifval43 = phi i64 [ %ifval, %merge30 ], [ 0, %else19 ], !dbg !60
  br label %merge11, !dbg !60

then28:                                           ; preds = %then18
  %buf31 = load i64, ptr %buf, align 8, !dbg !58, !tbaa !8
  %i32 = load i64, ptr %i, align 8, !dbg !58, !tbaa !8
  %add33 = add i64 %i32, 3, !dbg !58
  %chr34 = call i64 @byte_at(i64 %buf31, i64 %add33), !dbg !58
  %eq35 = icmp eq i64 %chr34, 10, !dbg !58
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !58
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !58
  br i1 %cond37, label %then38, label %else39, !dbg !58

else29:                                           ; preds = %then18
  br label %merge30, !dbg !60

merge30:                                          ; preds = %else29, %merge40
  %ifval = phi i64 [ 0, %merge40 ], [ 0, %else29 ], !dbg !60
  br label %merge20, !dbg !60

then38:                                           ; preds = %then28
  %i41 = load i64, ptr %i, align 8, !dbg !60, !tbaa !8
  %add42 = add i64 %i41, 4, !dbg !60
  ret i64 %add42, !dbg !60

else39:                                           ; preds = %then28
  br label %merge40, !dbg !60

merge40:                                          ; preds = %else39
  br label %merge30, !dbg !60
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @rwire_find_crlf(i64 %0, i64 %1, i64 %2) !dbg !62 {
entry:
  %buf = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %buf, align 8, !dbg !59
  %start = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %start, align 8, !dbg !59
  %header_end = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %header_end, align 8, !dbg !59
  %i = alloca i64, align 8, !dbg !66
  %start1 = load i64, ptr %start, align 8, !dbg !66, !tbaa !8
  store i64 %start1, ptr %i, align 8, !dbg !66, !tbaa !8
    #dbg_declare(ptr %i, !64, !DIExpression(), !67)
  %header_end2 = load i64, ptr %header_end, align 8, !dbg !68, !tbaa !8
  %sub = sub i64 %header_end2, 1, !dbg !68
  %limit = alloca i64, align 8, !dbg !68
  store i64 %sub, ptr %limit, align 8, !dbg !68
    #dbg_declare(ptr %limit, !65, !DIExpression(), !69)
  br label %while.cond, !dbg !70

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !70, !tbaa !8
  %lt = icmp slt i64 %i3, %sub, !dbg !70
  %lt.i64 = zext i1 %lt to i64, !dbg !70
  %cond = trunc i64 %lt.i64 to i1, !dbg !70
  br i1 %cond, label %while.body, label %while.end, !dbg !70

while.body:                                       ; preds = %while.cond
  %buf4 = load i64, ptr %buf, align 8, !dbg !70, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !70, !tbaa !8
  %chr = call i64 @byte_at(i64 %buf4, i64 %i5), !dbg !70
  %eq = icmp eq i64 %chr, 13, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %cond6, label %then, label %else, !dbg !70

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !71

then:                                             ; preds = %while.body
  %buf7 = load i64, ptr %buf, align 8, !dbg !70, !tbaa !8
  %i8 = load i64, ptr %i, align 8, !dbg !70, !tbaa !8
  %add = add i64 %i8, 1, !dbg !70
  %chr9 = call i64 @byte_at(i64 %buf7, i64 %add), !dbg !70
  %eq10 = icmp eq i64 %chr9, 10, !dbg !70
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !70
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !70
  br i1 %cond12, label %then13, label %else14, !dbg !70

else:                                             ; preds = %while.body
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else ], !dbg !72
  %i17 = load i64, ptr %i, align 8, !dbg !73, !tbaa !8
  %add18 = add i64 %i17, 1, !dbg !73
  store i64 %add18, ptr %i, align 8, !dbg !73, !tbaa !8
  br label %while.cond, !dbg !73

then13:                                           ; preds = %then
  %i16 = load i64, ptr %i, align 8, !dbg !72, !tbaa !8
  ret i64 %i16, !dbg !72

else14:                                           ; preds = %then
  br label %merge15, !dbg !72

merge15:                                          ; preds = %else14
  br label %merge, !dbg !72
}

define i64 @RequestLineParts.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !71
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %ok = load i64, ptr %f.ptr, align 8, !dbg !71
  ret i64 %ok, !dbg !71
}

define i64 @RequestLineParts.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !71
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  store i64 %1, ptr %f.ptr, align 8, !dbg !71
  ret i64 0, !dbg !71
}

define i64 @RequestLineParts.__field_get_method(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !71
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !71
  %method = load i64, ptr %f.ptr, align 8, !dbg !71
  ret i64 %method, !dbg !71
}

define i64 @RequestLineParts.__field_set_method(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !71
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !71
  store i64 %1, ptr %f.ptr, align 8, !dbg !71
  ret i64 0, !dbg !71
}

define i64 @RequestLineParts.__field_get_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !71
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !71
  %path = load i64, ptr %f.ptr, align 8, !dbg !71
  ret i64 %path, !dbg !71
}

define i64 @RequestLineParts.__field_set_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !71
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !71
  store i64 %1, ptr %f.ptr, align 8, !dbg !71
  ret i64 0, !dbg !71
}

define i64 @RequestLineParts.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !71
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !71
  %version = load i64, ptr %f.ptr, align 8, !dbg !71
  ret i64 %version, !dbg !71
}

define i64 @RequestLineParts.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !71
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !71
  store i64 %1, ptr %f.ptr, align 8, !dbg !71
  ret i64 0, !dbg !71
}

define internal i64 @rwire_split_request_line(i64 %0) !dbg !74 {
entry:
  %line = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %line, align 8, !dbg !71
  %line1 = load i64, ptr %line, align 8, !dbg !83, !tbaa !8
  %call = call i64 @len(i64 %line1), !dbg !83
  %n = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %n, align 8, !dbg !83
    #dbg_declare(ptr %n, !76, !DIExpression(), !84)
  %first_sp = alloca i64, align 8, !dbg !85
  store i64 -1, ptr %first_sp, align 8, !dbg !85, !tbaa !8
    #dbg_declare(ptr %first_sp, !77, !DIExpression(), !86)
  %second_sp = alloca i64, align 8, !dbg !87
  store i64 -1, ptr %second_sp, align 8, !dbg !87, !tbaa !8
    #dbg_declare(ptr %second_sp, !78, !DIExpression(), !88)
  %i = alloca i64, align 8, !dbg !89
  store i64 0, ptr %i, align 8, !dbg !89, !tbaa !8
    #dbg_declare(ptr %i, !79, !DIExpression(), !90)
  br label %while.cond, !dbg !91

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !91, !tbaa !8
  %lt = icmp slt i64 %i2, %call, !dbg !91
  %lt.i64 = zext i1 %lt to i64, !dbg !91
  %cond = trunc i64 %lt.i64 to i1, !dbg !91
  br i1 %cond, label %while.body, label %while.end, !dbg !91

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !91, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !91, !tbaa !8
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !91
  %eq = icmp eq i64 %chr, 32, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %cond5, label %then, label %else, !dbg !91

while.end:                                        ; preds = %while.cond
  %first_sp25 = load i64, ptr %first_sp, align 8, !dbg !92, !tbaa !8
  %lt26 = icmp slt i64 %first_sp25, 0, !dbg !92
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !92
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !92
  br i1 %cond28, label %then29, label %else30, !dbg !92

then:                                             ; preds = %while.body
  %first_sp6 = load i64, ptr %first_sp, align 8, !dbg !91, !tbaa !8
  %lt7 = icmp slt i64 %first_sp6, 0, !dbg !91
  %lt.i648 = zext i1 %lt7 to i64, !dbg !91
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !91
  br i1 %cond9, label %then10, label %else11, !dbg !91

else:                                             ; preds = %while.body
  br label %merge, !dbg !93

merge:                                            ; preds = %else, %merge12
  %ifval23 = phi i64 [ %ifval22, %merge12 ], [ 0, %else ], !dbg !93
  %i24 = load i64, ptr %i, align 8, !dbg !92, !tbaa !8
  %add = add i64 %i24, 1, !dbg !92
  store i64 %add, ptr %i, align 8, !dbg !92, !tbaa !8
  br label %while.cond, !dbg !92

then10:                                           ; preds = %then
  %i13 = load i64, ptr %i, align 8, !dbg !94, !tbaa !8
  store i64 %i13, ptr %first_sp, align 8, !dbg !94, !tbaa !8
  br label %merge12, !dbg !94

else11:                                           ; preds = %then
  %second_sp14 = load i64, ptr %second_sp, align 8, !dbg !94, !tbaa !8
  %lt15 = icmp slt i64 %second_sp14, 0, !dbg !94
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !94
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !94
  br i1 %cond17, label %then18, label %else19, !dbg !94

merge12:                                          ; preds = %merge20, %then10
  %ifval22 = phi i64 [ %i13, %then10 ], [ %ifval, %merge20 ], !dbg !93
  br label %merge, !dbg !93

then18:                                           ; preds = %else11
  %i21 = load i64, ptr %i, align 8, !dbg !93, !tbaa !8
  store i64 %i21, ptr %second_sp, align 8, !dbg !93, !tbaa !8
  br label %merge20, !dbg !93

else19:                                           ; preds = %else11
  br label %merge20, !dbg !93

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %i21, %then18 ], [ 0, %else19 ], !dbg !93
  br label %merge12, !dbg !93

then29:                                           ; preds = %while.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !95
  store i64 0, ptr %field, align 8, !dbg !95
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field32, align 8, !dbg !95
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field33, align 8, !dbg !95
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field34, align 8, !dbg !95
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !95
  ret i64 %struct.i64, !dbg !95

else30:                                           ; preds = %while.end
  br label %merge31, !dbg !95

merge31:                                          ; preds = %else30
  %second_sp35 = load i64, ptr %second_sp, align 8, !dbg !95, !tbaa !8
  %lt36 = icmp slt i64 %second_sp35, 0, !dbg !95
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !95
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !95
  br i1 %cond38, label %then39, label %else40, !dbg !95

then39:                                           ; preds = %merge31
  %struct42 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 0, !dbg !96
  store i64 0, ptr %field43, align 8, !dbg !96
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 1, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field44, align 8, !dbg !96
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 2, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field45, align 8, !dbg !96
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 3, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field46, align 8, !dbg !96
  %struct.i6447 = ptrtoint ptr %struct42 to i64, !dbg !96
  ret i64 %struct.i6447, !dbg !96

else40:                                           ; preds = %merge31
  br label %merge41, !dbg !96

merge41:                                          ; preds = %else40
  %line48 = load i64, ptr %line, align 8, !dbg !97, !tbaa !8
  %first_sp49 = load i64, ptr %first_sp, align 8, !dbg !97, !tbaa !8
  %call50 = call i64 @slice(i64 %line48, i64 0, i64 %first_sp49), !dbg !97
  %method = alloca i64, align 8, !dbg !97
  store i64 %call50, ptr %method, align 8, !dbg !97
    #dbg_declare(ptr %method, !80, !DIExpression(), !98)
  %line51 = load i64, ptr %line, align 8, !dbg !99, !tbaa !8
  %first_sp52 = load i64, ptr %first_sp, align 8, !dbg !99, !tbaa !8
  %add53 = add i64 %first_sp52, 1, !dbg !99
  %second_sp54 = load i64, ptr %second_sp, align 8, !dbg !99, !tbaa !8
  %call55 = call i64 @slice(i64 %line51, i64 %add53, i64 %second_sp54), !dbg !99
  %path = alloca i64, align 8, !dbg !99
  store i64 %call55, ptr %path, align 8, !dbg !99
    #dbg_declare(ptr %path, !81, !DIExpression(), !100)
  %line56 = load i64, ptr %line, align 8, !dbg !101, !tbaa !8
  %second_sp57 = load i64, ptr %second_sp, align 8, !dbg !101, !tbaa !8
  %add58 = add i64 %second_sp57, 1, !dbg !101
  %call59 = call i64 @slice(i64 %line56, i64 %add58, i64 %call), !dbg !101
  %version = alloca i64, align 8, !dbg !101
  store i64 %call59, ptr %version, align 8, !dbg !101
    #dbg_declare(ptr %version, !82, !DIExpression(), !102)
  %struct60 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 0, !dbg !103
  store i64 1, ptr %field61, align 8, !dbg !103
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 1, !dbg !103
  store i64 %call50, ptr %field62, align 8, !dbg !103
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 2, !dbg !103
  store i64 %call55, ptr %field63, align 8, !dbg !103
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 3, !dbg !103
  store i64 %call59, ptr %field64, align 8, !dbg !103
  %struct.i6465 = ptrtoint ptr %struct60 to i64, !dbg !103
  ret i64 %struct.i6465, !dbg !103
}

declare i64 @slice(i64, i64, i64)

define internal i64 @rwire_strip_query(i64 %0) !dbg !104 {
entry:
  %path = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %path, align 8, !dbg !103
  %path1 = load i64, ptr %path, align 8, !dbg !108, !tbaa !8
  %call = call i64 @len(i64 %path1), !dbg !108
  %n = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %n, align 8, !dbg !108
    #dbg_declare(ptr %n, !106, !DIExpression(), !109)
  %i = alloca i64, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !110, !tbaa !8
    #dbg_declare(ptr %i, !107, !DIExpression(), !111)
  br label %while.cond, !dbg !112

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !112, !tbaa !8
  %lt = icmp slt i64 %i2, %call, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond, label %while.body, label %while.end, !dbg !112

while.body:                                       ; preds = %while.cond
  %path3 = load i64, ptr %path, align 8, !dbg !112, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !112, !tbaa !8
  %chr = call i64 @byte_at(i64 %path3, i64 %i4), !dbg !112
  %eq = icmp eq i64 %chr, 63, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond5, label %then, label %else, !dbg !112

while.end:                                        ; preds = %while.cond
  %path10 = load i64, ptr %path, align 8, !dbg !113, !tbaa !8
  ret i64 %path10, !dbg !113

then:                                             ; preds = %while.body
  %path6 = load i64, ptr %path, align 8, !dbg !114, !tbaa !8
  %i7 = load i64, ptr %i, align 8, !dbg !114, !tbaa !8
  %call8 = call i64 @slice(i64 %path6, i64 0, i64 %i7), !dbg !114
  ret i64 %call8, !dbg !114

else:                                             ; preds = %while.body
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !115, !tbaa !8
  %add = add i64 %i9, 1, !dbg !115
  store i64 %add, ptr %i, align 8, !dbg !115, !tbaa !8
  br label %while.cond, !dbg !115
}

define internal i64 @rwire_path_has_nul(i64 %0) !dbg !116 {
entry:
  %path = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %path, align 8, !dbg !113
  %path1 = load i64, ptr %path, align 8, !dbg !120, !tbaa !8
  %call = call i64 @len(i64 %path1), !dbg !120
  %n = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %n, align 8, !dbg !120
    #dbg_declare(ptr %n, !118, !DIExpression(), !121)
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122, !tbaa !8
    #dbg_declare(ptr %i, !119, !DIExpression(), !123)
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !124, !tbaa !8
  %lt = icmp slt i64 %i2, %call, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %path3 = load i64, ptr %path, align 8, !dbg !124, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !124, !tbaa !8
  %chr = call i64 @byte_at(i64 %path3, i64 %i4), !dbg !124
  %eq = icmp eq i64 %chr, 0, !dbg !124
  %eq.i64 = zext i1 %eq to i64, !dbg !124
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !124
  br i1 %cond5, label %then, label %else, !dbg !124

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !125

then:                                             ; preds = %while.body
  ret i64 1, !dbg !126

else:                                             ; preds = %while.body
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %i6 = load i64, ptr %i, align 8, !dbg !127, !tbaa !8
  %add = add i64 %i6, 1, !dbg !127
  store i64 %add, ptr %i, align 8, !dbg !127, !tbaa !8
  br label %while.cond, !dbg !127
}

define i64 @rwire_parse_request(i64 %0) !dbg !128 {
entry:
  %buf = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %buf, align 8, !dbg !125
  %buf1 = load i64, ptr %buf, align 8, !dbg !136, !tbaa !8
  %call = call i64 @rwire_find_header_end(i64 %buf1), !dbg !136
  %header_end = alloca i64, align 8, !dbg !136
  store i64 %call, ptr %header_end, align 8, !dbg !136
    #dbg_declare(ptr %header_end, !130, !DIExpression(), !137)
  %lt = icmp slt i64 %call, 0, !dbg !136
  %lt.i64 = zext i1 %lt to i64, !dbg !136
  %cond = trunc i64 %lt.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !138
  store i64 0, ptr %field, align 8, !dbg !138
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !138
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !138
  %call3 = call i64 @rwire_empty_request(), !dbg !138
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !138
  store i64 %call3, ptr %field4, align 8, !dbg !138
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !138
  ret i64 %struct.i64, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %buf5 = load i64, ptr %buf, align 8, !dbg !139, !tbaa !8
  %call6 = call i64 @rwire_find_crlf(i64 %buf5, i64 0, i64 %call), !dbg !139
  %line_end = alloca i64, align 8, !dbg !139
  store i64 %call6, ptr %line_end, align 8, !dbg !139
    #dbg_declare(ptr %line_end, !131, !DIExpression(), !140)
  %lt7 = icmp slt i64 %call6, 0, !dbg !139
  %lt.i648 = zext i1 %lt7 to i64, !dbg !139
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !139
  br i1 %cond9, label %then10, label %else11, !dbg !139

then10:                                           ; preds = %merge
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !141
  store i64 0, ptr %field14, align 8, !dbg !141
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !141
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !141
  %call16 = call i64 @rwire_empty_request(), !dbg !141
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct13, i32 0, i32 2, !dbg !141
  store i64 %call16, ptr %field17, align 8, !dbg !141
  %struct.i6418 = ptrtoint ptr %struct13 to i64, !dbg !141
  ret i64 %struct.i6418, !dbg !141

else11:                                           ; preds = %merge
  br label %merge12, !dbg !141

merge12:                                          ; preds = %else11
  %buf19 = load i64, ptr %buf, align 8, !dbg !142, !tbaa !8
  %call20 = call i64 @slice(i64 %buf19, i64 0, i64 %call6), !dbg !142
  %request_line = alloca i64, align 8, !dbg !142
  store i64 %call20, ptr %request_line, align 8, !dbg !142
    #dbg_declare(ptr %request_line, !132, !DIExpression(), !143)
  %call21 = call i64 @rwire_split_request_line(i64 %call20), !dbg !144
  %parts = alloca i64, align 8, !dbg !144
  store i64 %call21, ptr %parts, align 8, !dbg !144
    #dbg_declare(ptr %parts, !133, !DIExpression(), !145)
  %s.ptr = inttoptr i64 %call21 to ptr, !dbg !144
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !144
  %ok = load i64, ptr %field22, align 8, !dbg !144
  %not.cmp = icmp eq i64 %ok, 0, !dbg !144
  %not = zext i1 %not.cmp to i64, !dbg !144
  %cond23 = trunc i64 %not to i1, !dbg !144
  br i1 %cond23, label %then24, label %else25, !dbg !144

then24:                                           ; preds = %merge12
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !146
  store i64 0, ptr %field28, align 8, !dbg !146
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !146
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field29, align 8, !dbg !146
  %call30 = call i64 @rwire_empty_request(), !dbg !146
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !146
  store i64 %call30, ptr %field31, align 8, !dbg !146
  %struct.i6432 = ptrtoint ptr %struct27 to i64, !dbg !146
  ret i64 %struct.i6432, !dbg !146

else25:                                           ; preds = %merge12
  br label %merge26, !dbg !146

merge26:                                          ; preds = %else25
  %s.ptr33 = inttoptr i64 %call21 to ptr, !dbg !146
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !146
  %method = load i64, ptr %field34, align 8, !dbg !146
  %streq = call i64 @str_eq(i64 %method, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !146
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !146
  %strne = zext i1 %strne.cmp to i64, !dbg !146
  %cond35 = trunc i64 %strne to i1, !dbg !146
  br i1 %cond35, label %then36, label %else37, !dbg !146

then36:                                           ; preds = %merge26
  %s.ptr39 = inttoptr i64 %call21 to ptr, !dbg !146
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !146
  %method41 = load i64, ptr %field40, align 8, !dbg !146
  %streq42 = call i64 @str_eq(i64 %method41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !146
  %strne.cmp43 = icmp eq i64 %streq42, 0, !dbg !146
  %strne44 = zext i1 %strne.cmp43 to i64, !dbg !146
  %cond45 = trunc i64 %strne44 to i1, !dbg !146
  br i1 %cond45, label %then46, label %else47, !dbg !146

else37:                                           ; preds = %merge26
  br label %merge38, !dbg !147

merge38:                                          ; preds = %else37, %merge48
  %ifval = phi i64 [ 0, %merge48 ], [ 0, %else37 ], !dbg !147
  %s.ptr59 = inttoptr i64 %call21 to ptr, !dbg !147
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 3, !dbg !147
  %version = load i64, ptr %field60, align 8, !dbg !147
  %streq61 = call i64 @str_eq(i64 %version, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !147
  %strne.cmp62 = icmp eq i64 %streq61, 0, !dbg !147
  %strne63 = zext i1 %strne.cmp62 to i64, !dbg !147
  %cond64 = trunc i64 %strne63 to i1, !dbg !147
  br i1 %cond64, label %then65, label %else66, !dbg !147

then46:                                           ; preds = %then36
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !147
  store i64 0, ptr %field50, align 8, !dbg !147
  %s.ptr51 = inttoptr i64 %call21 to ptr, !dbg !147
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 1, !dbg !147
  %method53 = load i64, ptr %field52, align 8, !dbg !147
  %call54 = call i64 @rcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %method53), !dbg !147
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !147
  store i64 %call54, ptr %field55, align 8, !dbg !147
  %call56 = call i64 @rwire_empty_request(), !dbg !147
  %field57 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !147
  store i64 %call56, ptr %field57, align 8, !dbg !147
  %struct.i6458 = ptrtoint ptr %struct49 to i64, !dbg !147
  ret i64 %struct.i6458, !dbg !147

else47:                                           ; preds = %then36
  br label %merge48, !dbg !147

merge48:                                          ; preds = %else47
  br label %merge38, !dbg !147

then65:                                           ; preds = %merge38
  %s.ptr68 = inttoptr i64 %call21 to ptr, !dbg !147
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !147
  %version70 = load i64, ptr %field69, align 8, !dbg !147
  %streq71 = call i64 @str_eq(i64 %version70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !147
  %strne.cmp72 = icmp eq i64 %streq71, 0, !dbg !147
  %strne73 = zext i1 %strne.cmp72 to i64, !dbg !147
  %cond74 = trunc i64 %strne73 to i1, !dbg !147
  br i1 %cond74, label %then75, label %else76, !dbg !147

else66:                                           ; preds = %merge38
  br label %merge67, !dbg !148

merge67:                                          ; preds = %else66, %merge77
  %ifval88 = phi i64 [ 0, %merge77 ], [ 0, %else66 ], !dbg !148
  %s.ptr89 = inttoptr i64 %call21 to ptr, !dbg !149
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 2, !dbg !149
  %path = load i64, ptr %field90, align 8, !dbg !149
  %raw_path = alloca i64, align 8, !dbg !149
  store i64 %path, ptr %raw_path, align 8, !dbg !149
    #dbg_declare(ptr %raw_path, !134, !DIExpression(), !150)
  %call91 = call i64 @len(i64 %path), !dbg !149
  %eq = icmp eq i64 %call91, 0, !dbg !149
  %eq.i64 = zext i1 %eq to i64, !dbg !149
  %cond92 = trunc i64 %eq.i64 to i1, !dbg !149
  br i1 %cond92, label %then93, label %else94, !dbg !149

then75:                                           ; preds = %then65
  %struct78 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !148
  %field79 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 0, !dbg !148
  store i64 0, ptr %field79, align 8, !dbg !148
  %s.ptr80 = inttoptr i64 %call21 to ptr, !dbg !148
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 3, !dbg !148
  %version82 = load i64, ptr %field81, align 8, !dbg !148
  %call83 = call i64 @rcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %version82), !dbg !148
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 1, !dbg !148
  store i64 %call83, ptr %field84, align 8, !dbg !148
  %call85 = call i64 @rwire_empty_request(), !dbg !148
  %field86 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 2, !dbg !148
  store i64 %call85, ptr %field86, align 8, !dbg !148
  %struct.i6487 = ptrtoint ptr %struct78 to i64, !dbg !148
  ret i64 %struct.i6487, !dbg !148

else76:                                           ; preds = %then65
  br label %merge77, !dbg !148

merge77:                                          ; preds = %else76
  br label %merge67, !dbg !148

then93:                                           ; preds = %merge67
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !151
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !151
  store i64 0, ptr %field97, align 8, !dbg !151
  %field98 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !151
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field98, align 8, !dbg !151
  %call99 = call i64 @rwire_empty_request(), !dbg !151
  %field100 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 2, !dbg !151
  store i64 %call99, ptr %field100, align 8, !dbg !151
  %struct.i64101 = ptrtoint ptr %struct96 to i64, !dbg !151
  ret i64 %struct.i64101, !dbg !151

else94:                                           ; preds = %merge67
  br label %merge95, !dbg !151

merge95:                                          ; preds = %else94
  %call102 = call i64 @len(i64 %path), !dbg !151
  %call103 = call i64 @rwire_max_path_bytes(), !dbg !151
  %gt = icmp sgt i64 %call102, %call103, !dbg !151
  %gt.i64 = zext i1 %gt to i64, !dbg !151
  %cond104 = trunc i64 %gt.i64 to i1, !dbg !151
  br i1 %cond104, label %then105, label %else106, !dbg !151

then105:                                          ; preds = %merge95
  %struct108 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %field109 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct108, i32 0, i32 0, !dbg !152
  store i64 0, ptr %field109, align 8, !dbg !152
  %call110 = call i64 @len(i64 %path), !dbg !152
  %call111 = call i64 @__vela_i64_to_string(i64 %call110), !dbg !152
  %call112 = call i64 @rcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call111), !dbg !152
  %field113 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct108, i32 0, i32 1, !dbg !152
  store i64 %call112, ptr %field113, align 8, !dbg !152
  %call114 = call i64 @rwire_empty_request(), !dbg !152
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct108, i32 0, i32 2, !dbg !152
  store i64 %call114, ptr %field115, align 8, !dbg !152
  %struct.i64116 = ptrtoint ptr %struct108 to i64, !dbg !152
  ret i64 %struct.i64116, !dbg !152

else106:                                          ; preds = %merge95
  br label %merge107, !dbg !152

merge107:                                         ; preds = %else106
  %chr = call i64 @byte_at(i64 %path, i64 0), !dbg !152
  %ne = icmp ne i64 %chr, 47, !dbg !152
  %ne.i64 = zext i1 %ne to i64, !dbg !152
  %cond117 = trunc i64 %ne.i64 to i1, !dbg !152
  br i1 %cond117, label %then118, label %else119, !dbg !152

then118:                                          ; preds = %merge107
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %field122 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !153
  store i64 0, ptr %field122, align 8, !dbg !153
  %field123 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !153
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field123, align 8, !dbg !153
  %call124 = call i64 @rwire_empty_request(), !dbg !153
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !153
  store i64 %call124, ptr %field125, align 8, !dbg !153
  %struct.i64126 = ptrtoint ptr %struct121 to i64, !dbg !153
  ret i64 %struct.i64126, !dbg !153

else119:                                          ; preds = %merge107
  br label %merge120, !dbg !153

merge120:                                         ; preds = %else119
  %call127 = call i64 @rwire_path_has_nul(i64 %path), !dbg !153
  %cond128 = trunc i64 %call127 to i1, !dbg !153
  br i1 %cond128, label %then129, label %else130, !dbg !153

then129:                                          ; preds = %merge120
  %struct132 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %field133 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 0, !dbg !154
  store i64 0, ptr %field133, align 8, !dbg !154
  %field134 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 1, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field134, align 8, !dbg !154
  %call135 = call i64 @rwire_empty_request(), !dbg !154
  %field136 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 2, !dbg !154
  store i64 %call135, ptr %field136, align 8, !dbg !154
  %struct.i64137 = ptrtoint ptr %struct132 to i64, !dbg !154
  ret i64 %struct.i64137, !dbg !154

else130:                                          ; preds = %merge120
  br label %merge131, !dbg !154

merge131:                                         ; preds = %else130
  %call138 = call i64 @rwire_strip_query(i64 %path), !dbg !155
  %path_no_query = alloca i64, align 8, !dbg !155
  store i64 %call138, ptr %path_no_query, align 8, !dbg !155
    #dbg_declare(ptr %path_no_query, !135, !DIExpression(), !156)
  %struct139 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !157
  %field140 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct139, i32 0, i32 0, !dbg !157
  store i64 1, ptr %field140, align 8, !dbg !157
  %field141 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct139, i32 0, i32 1, !dbg !157
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field141, align 8, !dbg !157
  %struct142 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !157
  %s.ptr143 = inttoptr i64 %call21 to ptr, !dbg !157
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 1, !dbg !157
  %method145 = load i64, ptr %field144, align 8, !dbg !157
  %field146 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct142, i32 0, i32 0, !dbg !157
  store i64 %method145, ptr %field146, align 8, !dbg !157
  %field147 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct142, i32 0, i32 1, !dbg !157
  store i64 %call138, ptr %field147, align 8, !dbg !157
  %field148 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct142, i32 0, i32 2, !dbg !157
  store i64 0, ptr %field148, align 8, !dbg !157
  %struct.i64149 = ptrtoint ptr %struct142 to i64, !dbg !157
  %field150 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct139, i32 0, i32 2, !dbg !157
  store i64 %struct.i64149, ptr %field150, align 8, !dbg !157
  %struct.i64151 = ptrtoint ptr %struct139 to i64, !dbg !157
  ret i64 %struct.i64151, !dbg !157
}

declare i64 @str_eq(i64, i64)

define i64 @rwire_encode_response_with_length(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !158 {
entry:
  %status_code = alloca i64, align 8, !dbg !157
  store i64 %0, ptr %status_code, align 8, !dbg !157
  %content_type = alloca i64, align 8, !dbg !157
  store i64 %1, ptr %content_type, align 8, !dbg !157
  %content_length = alloca i64, align 8, !dbg !157
  store i64 %2, ptr %content_length, align 8, !dbg !157
  %body = alloca i64, align 8, !dbg !157
  store i64 %3, ptr %body, align 8, !dbg !157
  %status_code1 = load i64, ptr %status_code, align 8, !dbg !164, !tbaa !8
  %call = call i64 @__vela_i64_to_string(i64 %status_code1), !dbg !164
  %status_str = alloca i64, align 8, !dbg !164
  store i64 %call, ptr %status_str, align 8, !dbg !164
    #dbg_declare(ptr %status_str, !160, !DIExpression(), !165)
  %content_length2 = load i64, ptr %content_length, align 8, !dbg !166, !tbaa !8
  %call3 = call i64 @__vela_i64_to_string(i64 %content_length2), !dbg !166
  %len_str = alloca i64, align 8, !dbg !166
  store i64 %call3, ptr %len_str, align 8, !dbg !166
    #dbg_declare(ptr %len_str, !161, !DIExpression(), !167)
  %status_code4 = load i64, ptr %status_code, align 8, !dbg !168, !tbaa !8
  %call5 = call i64 @rwire_status_text(i64 %status_code4), !dbg !168
  %reason = alloca i64, align 8, !dbg !168
  store i64 %call5, ptr %reason, align 8, !dbg !168
    #dbg_declare(ptr %reason, !162, !DIExpression(), !169)
  %s = alloca i64, align 8, !dbg !170
  %call6 = call i64 @rcat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !170
  store i64 %call6, ptr %s, align 8, !dbg !170, !tbaa !8
    #dbg_declare(ptr %s, !163, !DIExpression(), !171)
  %s7 = load i64, ptr %s, align 8, !dbg !172, !tbaa !8
  %call8 = call i64 @rcat3(i64 %s7, i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !172
  store i64 %call8, ptr %s, align 8, !dbg !172, !tbaa !8
  %s9 = load i64, ptr %s, align 8, !dbg !173, !tbaa !8
  %content_type10 = load i64, ptr %content_type, align 8, !dbg !173, !tbaa !8
  %call11 = call i64 @rcat4(i64 %s9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %content_type10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !173
  store i64 %call11, ptr %s, align 8, !dbg !173, !tbaa !8
  %s12 = load i64, ptr %s, align 8, !dbg !174, !tbaa !8
  %call13 = call i64 @rcat4(i64 %s12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !174
  store i64 %call13, ptr %s, align 8, !dbg !174, !tbaa !8
  %s14 = load i64, ptr %s, align 8, !dbg !175, !tbaa !8
  %call15 = call i64 @rcat2(i64 %s14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !175
  store i64 %call15, ptr %s, align 8, !dbg !175, !tbaa !8
  %s16 = load i64, ptr %s, align 8, !dbg !176, !tbaa !8
  %call17 = call i64 @rcat2(i64 %s16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !176
  store i64 %call17, ptr %s, align 8, !dbg !176, !tbaa !8
  %s18 = load i64, ptr %s, align 8, !dbg !177, !tbaa !8
  %body19 = load i64, ptr %body, align 8, !dbg !177, !tbaa !8
  %call20 = call i64 @rcat2(i64 %s18, i64 %body19), !dbg !177
  store i64 %call20, ptr %s, align 8, !dbg !177, !tbaa !8
  %s21 = load i64, ptr %s, align 8, !dbg !178, !tbaa !8
  ret i64 %s21, !dbg !178
}

define i64 @rwire_encode_response(i64 %0, i64 %1, i64 %2) !dbg !179 {
entry:
  %status_code = alloca i64, align 8, !dbg !178
  store i64 %0, ptr %status_code, align 8, !dbg !178
  %content_type = alloca i64, align 8, !dbg !178
  store i64 %1, ptr %content_type, align 8, !dbg !178
  %body = alloca i64, align 8, !dbg !178
  store i64 %2, ptr %body, align 8, !dbg !178
  %status_code1 = load i64, ptr %status_code, align 8, !dbg !180, !tbaa !8
  %content_type2 = load i64, ptr %content_type, align 8, !dbg !180, !tbaa !8
  %body3 = load i64, ptr %body, align 8, !dbg !180, !tbaa !8
  %call = call i64 @len(i64 %body3), !dbg !180
  %body4 = load i64, ptr %body, align 8, !dbg !180, !tbaa !8
  %call5 = call i64 @rwire_encode_response_with_length(i64 %status_code1, i64 %content_type2, i64 %call, i64 %body4), !dbg !180
  ret i64 %call5, !dbg !180
}

define i64 @rwire_status_404(i64 %0) !dbg !181 {
entry:
  %reason_path = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %reason_path, align 8, !dbg !180
  %reason_path1 = load i64, ptr %reason_path, align 8, !dbg !184, !tbaa !8
  %call = call i64 @rcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %reason_path1), !dbg !184
  %body = alloca i64, align 8, !dbg !184
  store i64 %call, ptr %body, align 8, !dbg !184
    #dbg_declare(ptr %body, !183, !DIExpression(), !185)
  %call2 = call i64 @rwire_encode_response(i64 404, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %call), !dbg !186
  ret i64 %call2, !dbg !186
}

define i64 @rwire_status_400(i64 %0) !dbg !187 {
entry:
  %reason = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %reason, align 8, !dbg !186
  %reason1 = load i64, ptr %reason, align 8, !dbg !190, !tbaa !8
  %call = call i64 @rcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 %reason1), !dbg !190
  %body = alloca i64, align 8, !dbg !190
  store i64 %call, ptr %body, align 8, !dbg !190
    #dbg_declare(ptr %body, !189, !DIExpression(), !191)
  %call2 = call i64 @rwire_encode_response(i64 400, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %call), !dbg !192
  ret i64 %call2, !dbg !192
}

define i64 @rwire_status_405() !dbg !193 {
entry:
  %call = call i64 @rwire_encode_response(i64 405, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !194
  ret i64 %call, !dbg !194
}

define i64 @rwire_status_414() !dbg !195 {
entry:
  %call = call i64 @rwire_encode_response(i64 414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !196
  ret i64 %call, !dbg !196
}

define i64 @rwire_status_500(i64 %0) !dbg !197 {
entry:
  %reason = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %reason, align 8, !dbg !196
  %reason1 = load i64, ptr %reason, align 8, !dbg !200, !tbaa !8
  %call = call i64 @rcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %reason1), !dbg !200
  %body = alloca i64, align 8, !dbg !200
  store i64 %call, ptr %body, align 8, !dbg !200
    #dbg_declare(ptr %body, !199, !DIExpression(), !201)
  %call2 = call i64 @rwire_encode_response(i64 500, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %call), !dbg !202
  ret i64 %call2, !dbg !202
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/registry/wire.vl", directory: ".")
!2 = distinct !DISubprogram(name: "rwire_max_path_bytes", linkageName: "rwire_max_path_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 44, column: 37, scope: !2)
!6 = distinct !DISubprogram(name: "rwire_request_method", linkageName: "rwire_request_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 50, column: 55, scope: !6)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = distinct !DISubprogram(name: "rwire_request_path", linkageName: "rwire_request_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 51, column: 53, scope: !12)
!14 = distinct !DISubprogram(name: "rwire_request_has_body", linkageName: "rwire_request_has_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 52, column: 55, scope: !14)
!16 = distinct !DISubprogram(name: "rwire_parse_ok", linkageName: "rwire_parse_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 54, column: 58, scope: !16)
!18 = distinct !DISubprogram(name: "rwire_parse_error_msg", linkageName: "rwire_parse_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 55, column: 67, scope: !18)
!20 = distinct !DISubprogram(name: "rwire_parse_request_get", linkageName: "rwire_parse_request_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 56, column: 74, scope: !20)
!22 = distinct !DISubprogram(name: "rcat2", linkageName: "rcat2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 62, column: 41, scope: !22)
!24 = distinct !DISubprogram(name: "rcat3", linkageName: "rcat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 65, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "rcat4", linkageName: "rcat4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !30}
!28 = !DILocalVariable(name: "ab", scope: !26, file: !1, line: 69, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocalVariable(name: "cd", scope: !26, file: !1, line: 70, type: !29)
!31 = !DILocation(line: 69, column: 5, scope: !26)
!32 = !DILocation(line: 69, scope: !26)
!33 = !DILocation(line: 70, column: 5, scope: !26)
!34 = !DILocation(line: 70, scope: !26)
!35 = !DILocation(line: 71, column: 5, scope: !26)
!36 = distinct !DISubprogram(name: "rwire_empty_request", linkageName: "rwire_empty_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 75, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "rwire_status_text", linkageName: "rwire_status_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 79, column: 22, scope: !38)
!40 = !DILocation(line: 80, column: 22, scope: !38)
!41 = !DILocation(line: 81, column: 22, scope: !38)
!42 = !DILocation(line: 82, column: 22, scope: !38)
!43 = !DILocation(line: 83, column: 22, scope: !38)
!44 = !DILocation(line: 84, column: 22, scope: !38)
!45 = !DILocation(line: 85, column: 5, scope: !38)
!46 = distinct !DISubprogram(name: "rwire_find_header_end", linkageName: "rwire_find_header_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50}
!48 = !DILocalVariable(name: "n", scope: !46, file: !1, line: 91, type: !29)
!49 = !DILocalVariable(name: "i", scope: !46, file: !1, line: 93, type: !29)
!50 = !DILocalVariable(name: "limit", scope: !46, file: !1, line: 94, type: !29)
!51 = !DILocation(line: 91, column: 5, scope: !46)
!52 = !DILocation(line: 91, scope: !46)
!53 = !DILocation(line: 92, column: 16, scope: !46)
!54 = !DILocation(line: 93, column: 5, scope: !46)
!55 = !DILocation(line: 93, scope: !46)
!56 = !DILocation(line: 94, column: 5, scope: !46)
!57 = !DILocation(line: 94, scope: !46)
!58 = !DILocation(line: 95, column: 5, scope: !46)
!59 = !DILocation(line: 105, column: 5, scope: !46)
!60 = !DILocation(line: 99, column: 43, scope: !46)
!61 = !DILocation(line: 103, column: 11, scope: !46)
!62 = distinct !DISubprogram(name: "rwire_find_crlf", linkageName: "rwire_find_crlf", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65}
!64 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 110, type: !29)
!65 = !DILocalVariable(name: "limit", scope: !62, file: !1, line: 111, type: !29)
!66 = !DILocation(line: 110, column: 5, scope: !62)
!67 = !DILocation(line: 110, scope: !62)
!68 = !DILocation(line: 111, column: 5, scope: !62)
!69 = !DILocation(line: 111, scope: !62)
!70 = !DILocation(line: 112, column: 5, scope: !62)
!71 = !DILocation(line: 118, column: 5, scope: !62)
!72 = !DILocation(line: 114, column: 35, scope: !62)
!73 = !DILocation(line: 116, column: 11, scope: !62)
!74 = distinct !DISubprogram(name: "rwire_split_request_line", linkageName: "rwire_split_request_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79, !80, !81, !82}
!76 = !DILocalVariable(name: "n", scope: !74, file: !1, line: 133, type: !29)
!77 = !DILocalVariable(name: "first_sp", scope: !74, file: !1, line: 134, type: !29)
!78 = !DILocalVariable(name: "second_sp", scope: !74, file: !1, line: 135, type: !29)
!79 = !DILocalVariable(name: "i", scope: !74, file: !1, line: 136, type: !29)
!80 = !DILocalVariable(name: "method", scope: !74, file: !1, line: 155, type: !29)
!81 = !DILocalVariable(name: "path", scope: !74, file: !1, line: 156, type: !29)
!82 = !DILocalVariable(name: "version", scope: !74, file: !1, line: 157, type: !29)
!83 = !DILocation(line: 133, column: 5, scope: !74)
!84 = !DILocation(line: 133, scope: !74)
!85 = !DILocation(line: 134, column: 5, scope: !74)
!86 = !DILocation(line: 134, scope: !74)
!87 = !DILocation(line: 135, column: 5, scope: !74)
!88 = !DILocation(line: 135, scope: !74)
!89 = !DILocation(line: 136, column: 5, scope: !74)
!90 = !DILocation(line: 136, scope: !74)
!91 = !DILocation(line: 137, column: 5, scope: !74)
!92 = !DILocation(line: 147, column: 11, scope: !74)
!93 = !DILocation(line: 143, column: 31, scope: !74)
!94 = !DILocation(line: 140, column: 26, scope: !74)
!95 = !DILocation(line: 150, column: 9, scope: !74)
!96 = !DILocation(line: 153, column: 9, scope: !74)
!97 = !DILocation(line: 155, column: 5, scope: !74)
!98 = !DILocation(line: 155, scope: !74)
!99 = !DILocation(line: 156, column: 5, scope: !74)
!100 = !DILocation(line: 156, scope: !74)
!101 = !DILocation(line: 157, column: 5, scope: !74)
!102 = !DILocation(line: 157, scope: !74)
!103 = !DILocation(line: 158, column: 5, scope: !74)
!104 = distinct !DISubprogram(name: "rwire_strip_query", linkageName: "rwire_strip_query", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107}
!106 = !DILocalVariable(name: "n", scope: !104, file: !1, line: 163, type: !29)
!107 = !DILocalVariable(name: "i", scope: !104, file: !1, line: 164, type: !29)
!108 = !DILocation(line: 163, column: 5, scope: !104)
!109 = !DILocation(line: 163, scope: !104)
!110 = !DILocation(line: 164, column: 5, scope: !104)
!111 = !DILocation(line: 164, scope: !104)
!112 = !DILocation(line: 165, column: 5, scope: !104)
!113 = !DILocation(line: 169, column: 5, scope: !104)
!114 = !DILocation(line: 166, column: 28, scope: !104)
!115 = !DILocation(line: 167, column: 11, scope: !104)
!116 = distinct !DISubprogram(name: "rwire_path_has_nul", linkageName: "rwire_path_has_nul", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119}
!118 = !DILocalVariable(name: "n", scope: !116, file: !1, line: 173, type: !29)
!119 = !DILocalVariable(name: "i", scope: !116, file: !1, line: 174, type: !29)
!120 = !DILocation(line: 173, column: 5, scope: !116)
!121 = !DILocation(line: 173, scope: !116)
!122 = !DILocation(line: 174, column: 5, scope: !116)
!123 = !DILocation(line: 174, scope: !116)
!124 = !DILocation(line: 175, column: 5, scope: !116)
!125 = !DILocation(line: 179, column: 5, scope: !116)
!126 = !DILocation(line: 176, column: 27, scope: !116)
!127 = !DILocation(line: 177, column: 11, scope: !116)
!128 = distinct !DISubprogram(name: "rwire_parse_request", linkageName: "rwire_parse_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132, !133, !134, !135}
!130 = !DILocalVariable(name: "header_end", scope: !128, file: !1, line: 194, type: !29)
!131 = !DILocalVariable(name: "line_end", scope: !128, file: !1, line: 204, type: !29)
!132 = !DILocalVariable(name: "request_line", scope: !128, file: !1, line: 212, type: !29)
!133 = !DILocalVariable(name: "parts", scope: !128, file: !1, line: 213, type: !29)
!134 = !DILocalVariable(name: "raw_path", scope: !128, file: !1, line: 246, type: !29)
!135 = !DILocalVariable(name: "path_no_query", scope: !128, file: !1, line: 279, type: !29)
!136 = !DILocation(line: 194, column: 5, scope: !128)
!137 = !DILocation(line: 194, scope: !128)
!138 = !DILocation(line: 196, column: 9, scope: !128)
!139 = !DILocation(line: 204, column: 5, scope: !128)
!140 = !DILocation(line: 204, scope: !128)
!141 = !DILocation(line: 206, column: 9, scope: !128)
!142 = !DILocation(line: 212, column: 5, scope: !128)
!143 = !DILocation(line: 212, scope: !128)
!144 = !DILocation(line: 213, column: 5, scope: !128)
!145 = !DILocation(line: 213, scope: !128)
!146 = !DILocation(line: 215, column: 9, scope: !128)
!147 = !DILocation(line: 225, column: 13, scope: !128)
!148 = !DILocation(line: 236, column: 13, scope: !128)
!149 = !DILocation(line: 246, column: 5, scope: !128)
!150 = !DILocation(line: 246, scope: !128)
!151 = !DILocation(line: 248, column: 9, scope: !128)
!152 = !DILocation(line: 255, column: 9, scope: !128)
!153 = !DILocation(line: 262, column: 9, scope: !128)
!154 = !DILocation(line: 269, column: 9, scope: !128)
!155 = !DILocation(line: 279, column: 5, scope: !128)
!156 = !DILocation(line: 279, scope: !128)
!157 = !DILocation(line: 280, column: 5, scope: !128)
!158 = distinct !DISubprogram(name: "rwire_encode_response_with_length", linkageName: "rwire_encode_response_with_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162, !163}
!160 = !DILocalVariable(name: "status_str", scope: !158, file: !1, line: 309, type: !29)
!161 = !DILocalVariable(name: "len_str", scope: !158, file: !1, line: 310, type: !29)
!162 = !DILocalVariable(name: "reason", scope: !158, file: !1, line: 311, type: !29)
!163 = !DILocalVariable(name: "s", scope: !158, file: !1, line: 313, type: !29)
!164 = !DILocation(line: 309, column: 5, scope: !158)
!165 = !DILocation(line: 309, scope: !158)
!166 = !DILocation(line: 310, column: 5, scope: !158)
!167 = !DILocation(line: 310, scope: !158)
!168 = !DILocation(line: 311, column: 5, scope: !158)
!169 = !DILocation(line: 311, scope: !158)
!170 = !DILocation(line: 313, column: 5, scope: !158)
!171 = !DILocation(line: 313, scope: !158)
!172 = !DILocation(line: 314, column: 7, scope: !158)
!173 = !DILocation(line: 315, column: 7, scope: !158)
!174 = !DILocation(line: 316, column: 7, scope: !158)
!175 = !DILocation(line: 317, column: 7, scope: !158)
!176 = !DILocation(line: 318, column: 7, scope: !158)
!177 = !DILocation(line: 319, column: 7, scope: !158)
!178 = !DILocation(line: 320, column: 5, scope: !158)
!179 = distinct !DISubprogram(name: "rwire_encode_response", linkageName: "rwire_encode_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!180 = !DILocation(line: 324, column: 5, scope: !179)
!181 = distinct !DISubprogram(name: "rwire_status_404", linkageName: "rwire_status_404", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183}
!183 = !DILocalVariable(name: "body", scope: !181, file: !1, line: 331, type: !29)
!184 = !DILocation(line: 331, column: 5, scope: !181)
!185 = !DILocation(line: 331, scope: !181)
!186 = !DILocation(line: 332, column: 5, scope: !181)
!187 = distinct !DISubprogram(name: "rwire_status_400", linkageName: "rwire_status_400", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189}
!189 = !DILocalVariable(name: "body", scope: !187, file: !1, line: 336, type: !29)
!190 = !DILocation(line: 336, column: 5, scope: !187)
!191 = !DILocation(line: 336, scope: !187)
!192 = !DILocation(line: 337, column: 5, scope: !187)
!193 = distinct !DISubprogram(name: "rwire_status_405", linkageName: "rwire_status_405", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!194 = !DILocation(line: 341, column: 5, scope: !193)
!195 = distinct !DISubprogram(name: "rwire_status_414", linkageName: "rwire_status_414", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!196 = !DILocation(line: 345, column: 5, scope: !195)
!197 = distinct !DISubprogram(name: "rwire_status_500", linkageName: "rwire_status_500", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !198)
!198 = !{!199}
!199 = !DILocalVariable(name: "body", scope: !197, file: !1, line: 349, type: !29)
!200 = !DILocation(line: 349, column: 5, scope: !197)
!201 = !DILocation(line: 349, scope: !197)
!202 = !DILocation(line: 350, column: 5, scope: !197)

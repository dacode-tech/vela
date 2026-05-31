; ModuleID = 'bootstrap/stage2/src/tools/worker/wire.vl'
source_filename = "bootstrap/stage2/src/tools/worker/wire.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"PING\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"PING\0A\0A\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"unit=\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"source=\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"size=\00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ERR\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"OK\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"size=\00" }>
@.vstr.17 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"PING\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"PING\0A\0A\00" }>
@.vstr.23 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"incomplete request\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"PING\00" }>
@.vstr.26 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"unsupported op: \00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"malformed header line: \00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"unit\00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"source\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"size\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"PING\00" }>
@.vstr.35 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"PING must not carry a unit header\00" }>
@.vstr.36 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"PING must not carry a source header\00" }>
@.vstr.37 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid size header: \00" }>
@.vstr.38 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"PING size must be 0\00" }>
@.vstr.39 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"PING body must be empty\00" }>
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"missing required header: unit\00" }>
@.vstr.45 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"missing required header: source\00" }>
@.vstr.46 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"missing required header: size\00" }>
@.vstr.47 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid size header: \00" }>
@.vstr.48 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid size header: \00" }>
@.vstr.49 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"source too large: \00" }>
@.vstr.50 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" bytes (max: \00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.52 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"incomplete request\00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"incomplete response\00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"OK\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ERR\00" }>
@.vstr.59 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"unsupported response verb: \00" }>
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"malformed response header line: \00" }>
@.vstr.62 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"size\00" }>
@.vstr.63 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"missing required response header: size\00" }>
@.vstr.64 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"invalid response size header: \00" }>
@.vstr.65 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"invalid response size header: \00" }>
@.vstr.66 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"incomplete response\00" }>
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @WireRequest.__field_get_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @WireRequest.__field_set_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireRequest.__field_get_unit(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %unit = load i64, ptr %f.ptr, align 8
  ret i64 %unit
}

define i64 @WireRequest.__field_set_unit(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireRequest.__field_get_source(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %source = load i64, ptr %f.ptr, align 8
  ret i64 %source
}

define i64 @WireRequest.__field_set_source(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireRequest.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @WireRequest.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireRequest.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @WireRequest.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireResponse.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @WireResponse.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireResponse.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @WireResponse.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireResponse.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @WireResponse.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireParseResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @WireParseResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireParseResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @WireParseResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WireParseResult.__field_get_request(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %request = load i64, ptr %f.ptr, align 8
  ret i64 %request
}

define i64 @WireParseResult.__field_set_request(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @wire_max_source_bytes() !dbg !2 {
entry:
  ret i64 16777216, !dbg !5
}

define i64 @wire_request_op(i64 %0) !dbg !6 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !7, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !7
  %op = load i64, ptr %field, align 8, !dbg !7
  ret i64 %op, !dbg !7
}

define i64 @wire_request_unit(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %r, align 8, !dbg !7
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  %unit = load i64, ptr %field, align 8, !dbg !13
  ret i64 %unit, !dbg !13
}

define i64 @wire_request_source(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %source = load i64, ptr %field, align 8, !dbg !15
  ret i64 %source, !dbg !15
}

define i64 @wire_request_size(i64 %0) !dbg !16 {
entry:
  %r = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %r, align 8, !dbg !15
  %r1 = load i64, ptr %r, align 8, !dbg !17, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !17
  %size = load i64, ptr %field, align 8, !dbg !17
  ret i64 %size, !dbg !17
}

define i64 @wire_request_body(i64 %0) !dbg !18 {
entry:
  %r = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %r, align 8, !dbg !17
  %r1 = load i64, ptr %r, align 8, !dbg !19, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !19
  %body = load i64, ptr %field, align 8, !dbg !19
  ret i64 %body, !dbg !19
}

define i64 @wire_parse_ok(i64 %0) !dbg !20 {
entry:
  %r = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %r, align 8, !dbg !19
  %r1 = load i64, ptr %r, align 8, !dbg !21, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %ok = load i64, ptr %field, align 8, !dbg !21
  ret i64 %ok, !dbg !21
}

define i64 @wire_parse_error_msg(i64 %0) !dbg !22 {
entry:
  %r = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %r, align 8, !dbg !21
  %r1 = load i64, ptr %r, align 8, !dbg !23, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !23
  %error_msg = load i64, ptr %field, align 8, !dbg !23
  ret i64 %error_msg, !dbg !23
}

define i64 @wire_parse_request_get(i64 %0) !dbg !24 {
entry:
  %r = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %r, align 8, !dbg !23
  %r1 = load i64, ptr %r, align 8, !dbg !25, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %request = load i64, ptr %field, align 8, !dbg !25
  ret i64 %request, !dbg !25
}

define i64 @wire_response_ok(i64 %0) !dbg !26 {
entry:
  %r = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %r, align 8, !dbg !25
  %r1 = load i64, ptr %r, align 8, !dbg !27, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %ok = load i64, ptr %field, align 8, !dbg !27
  ret i64 %ok, !dbg !27
}

define i64 @wire_response_size(i64 %0) !dbg !28 {
entry:
  %r = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %r, align 8, !dbg !27
  %r1 = load i64, ptr %r, align 8, !dbg !29, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  %size = load i64, ptr %field, align 8, !dbg !29
  ret i64 %size, !dbg !29
}

define i64 @wire_response_body(i64 %0) !dbg !30 {
entry:
  %r = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %r, align 8, !dbg !29
  %r1 = load i64, ptr %r, align 8, !dbg !31, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !31
  %body = load i64, ptr %field, align 8, !dbg !31
  ret i64 %body, !dbg !31
}

define i64 @WireResponseParseResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !31
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %ok = load i64, ptr %f.ptr, align 8, !dbg !31
  ret i64 %ok, !dbg !31
}

define i64 @WireResponseParseResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !31
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  store i64 %1, ptr %f.ptr, align 8, !dbg !31
  ret i64 0, !dbg !31
}

define i64 @WireResponseParseResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !31
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !31
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !31
  ret i64 %error_msg, !dbg !31
}

define i64 @WireResponseParseResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !31
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !31
  store i64 %1, ptr %f.ptr, align 8, !dbg !31
  ret i64 0, !dbg !31
}

define i64 @WireResponseParseResult.__field_get_response(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !31
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !31
  %response = load i64, ptr %f.ptr, align 8, !dbg !31
  ret i64 %response, !dbg !31
}

define i64 @WireResponseParseResult.__field_set_response(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !31
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !31
  store i64 %1, ptr %f.ptr, align 8, !dbg !31
  ret i64 0, !dbg !31
}

define i64 @wire_response_parse_ok(i64 %0) !dbg !32 {
entry:
  %r = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %r, align 8, !dbg !31
  %r1 = load i64, ptr %r, align 8, !dbg !33, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !33
  %ok = load i64, ptr %field, align 8, !dbg !33
  ret i64 %ok, !dbg !33
}

define i64 @wire_response_parse_error_msg(i64 %0) !dbg !34 {
entry:
  %r = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %r, align 8, !dbg !33
  %r1 = load i64, ptr %r, align 8, !dbg !35, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !35
  %error_msg = load i64, ptr %field, align 8, !dbg !35
  ret i64 %error_msg, !dbg !35
}

define i64 @wire_response_parse_get(i64 %0) !dbg !36 {
entry:
  %r = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %r, align 8, !dbg !35
  %r1 = load i64, ptr %r, align 8, !dbg !37, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %response = load i64, ptr %field, align 8, !dbg !37
  ret i64 %response, !dbg !37
}

define internal i64 @wcat2(i64 %0, i64 %1) !dbg !38 {
entry:
  %a = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %a, align 8, !dbg !37
  %b = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %b, align 8, !dbg !37
  %a1 = load i64, ptr %a, align 8, !dbg !39, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !39, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !39
  ret i64 %call, !dbg !39
}

define internal i64 @wcat3(i64 %0, i64 %1, i64 %2) !dbg !40 {
entry:
  %a = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %a, align 8, !dbg !39
  %b = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %b, align 8, !dbg !39
  %c = alloca i64, align 8, !dbg !39
  store i64 %2, ptr %c, align 8, !dbg !39
  %a1 = load i64, ptr %a, align 8, !dbg !41, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !41, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !41
  %c3 = load i64, ptr %c, align 8, !dbg !41, !tbaa !8
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !41
  ret i64 %call4, !dbg !41
}

define internal i64 @wcat5(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !42 {
entry:
  %a = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %a, align 8, !dbg !41
  %b = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %b, align 8, !dbg !41
  %c = alloca i64, align 8, !dbg !41
  store i64 %2, ptr %c, align 8, !dbg !41
  %d = alloca i64, align 8, !dbg !41
  store i64 %3, ptr %d, align 8, !dbg !41
  %e = alloca i64, align 8, !dbg !41
  store i64 %4, ptr %e, align 8, !dbg !41
  %a1 = load i64, ptr %a, align 8, !dbg !48, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !48, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !48
  %ab = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %ab, align 8, !dbg !48
    #dbg_declare(ptr %ab, !44, !DIExpression(), !49)
  %c3 = load i64, ptr %c, align 8, !dbg !50, !tbaa !8
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !50
  %abc = alloca i64, align 8, !dbg !50
  store i64 %call4, ptr %abc, align 8, !dbg !50
    #dbg_declare(ptr %abc, !46, !DIExpression(), !51)
  %d5 = load i64, ptr %d, align 8, !dbg !52, !tbaa !8
  %e6 = load i64, ptr %e, align 8, !dbg !52, !tbaa !8
  %call7 = call i64 @__vela_string_concat(i64 %d5, i64 %e6), !dbg !52
  %de = alloca i64, align 8, !dbg !52
  store i64 %call7, ptr %de, align 8, !dbg !52
    #dbg_declare(ptr %de, !47, !DIExpression(), !53)
  %call8 = call i64 @__vela_string_concat(i64 %call4, i64 %call7), !dbg !54
  ret i64 %call8, !dbg !54
}

define internal i64 @wire_empty_request() !dbg !55 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !56
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !56
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !56
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 0, ptr %field3, align 8, !dbg !56
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  ret i64 %struct.i64, !dbg !56
}

declare noalias ptr @malloc(i32)

define internal i64 @wire_is_decimal(i64 %0) !dbg !57 {
entry:
  %s = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %s, align 8, !dbg !56
  %s1 = load i64, ptr %s, align 8, !dbg !62, !tbaa !8
  %call = call i64 @len(i64 %s1), !dbg !62
  %n = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %n, align 8, !dbg !62
    #dbg_declare(ptr %n, !59, !DIExpression(), !63)
  %eq = icmp eq i64 %call, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i64 0, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65, !tbaa !8
    #dbg_declare(ptr %i, !60, !DIExpression(), !66)
  br label %while.cond, !dbg !67

while.cond:                                       ; preds = %merge15, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !67, !tbaa !8
  %lt = icmp slt i64 %i2, %call, !dbg !67
  %lt.i64 = zext i1 %lt to i64, !dbg !67
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !67
  br i1 %cond3, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !68, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !68, !tbaa !8
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !68
  %c = alloca i64, align 8, !dbg !68
  store i64 %chr, ptr %c, align 8, !dbg !68
    #dbg_declare(ptr %c, !61, !DIExpression(), !69)
  %lt6 = icmp slt i64 %chr, 48, !dbg !68
  %lt.i647 = zext i1 %lt6 to i64, !dbg !68
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !68
  br i1 %cond8, label %then9, label %else10, !dbg !68

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !70

then9:                                            ; preds = %while.body
  ret i64 0, !dbg !71

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !71

merge11:                                          ; preds = %else10
  %gt = icmp sgt i64 %chr, 57, !dbg !71
  %gt.i64 = zext i1 %gt to i64, !dbg !71
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !71
  br i1 %cond12, label %then13, label %else14, !dbg !71

then13:                                           ; preds = %merge11
  ret i64 0, !dbg !72

else14:                                           ; preds = %merge11
  br label %merge15, !dbg !72

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 8, !dbg !73, !tbaa !8
  %add = add i64 %i16, 1, !dbg !73
  store i64 %add, ptr %i, align 8, !dbg !73, !tbaa !8
  br label %while.cond, !dbg !73
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @wire_parse_decimal(i64 %0) !dbg !74 {
entry:
  %s = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %s, align 8, !dbg !70
  %v = alloca i64, align 8, !dbg !79
  store i64 0, ptr %v, align 8, !dbg !79, !tbaa !8
    #dbg_declare(ptr %v, !76, !DIExpression(), !80)
  %s1 = load i64, ptr %s, align 8, !dbg !81, !tbaa !8
  %call = call i64 @len(i64 %s1), !dbg !81
  %n = alloca i64, align 8, !dbg !81
  store i64 %call, ptr %n, align 8, !dbg !81
    #dbg_declare(ptr %n, !77, !DIExpression(), !82)
  %i = alloca i64, align 8, !dbg !83
  store i64 0, ptr %i, align 8, !dbg !83, !tbaa !8
    #dbg_declare(ptr %i, !78, !DIExpression(), !84)
  br label %while.cond, !dbg !85

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !85, !tbaa !8
  %lt = icmp slt i64 %i2, %call, !dbg !85
  %lt.i64 = zext i1 %lt to i64, !dbg !85
  %cond = trunc i64 %lt.i64 to i1, !dbg !85
  br i1 %cond, label %while.body, label %while.end, !dbg !85

while.body:                                       ; preds = %while.cond
  %v3 = load i64, ptr %v, align 8, !dbg !86, !tbaa !8
  %mul = mul i64 %v3, 10, !dbg !86
  %s4 = load i64, ptr %s, align 8, !dbg !86, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !86, !tbaa !8
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !86
  %sub = sub i64 %chr, 48, !dbg !86
  %add = add i64 %mul, %sub, !dbg !86
  store i64 %add, ptr %v, align 8, !dbg !86, !tbaa !8
  %i6 = load i64, ptr %i, align 8, !dbg !87, !tbaa !8
  %add7 = add i64 %i6, 1, !dbg !87
  store i64 %add7, ptr %i, align 8, !dbg !87, !tbaa !8
  br label %while.cond, !dbg !87

while.end:                                        ; preds = %while.cond
  %v8 = load i64, ptr %v, align 8, !dbg !88, !tbaa !8
  ret i64 %v8, !dbg !88
}

define i64 @wire_find_header_end(i64 %0) !dbg !89 {
entry:
  %buf = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %buf, align 8, !dbg !88
  %buf1 = load i64, ptr %buf, align 8, !dbg !94, !tbaa !8
  %call = call i64 @len(i64 %buf1), !dbg !94
  %n = alloca i64, align 8, !dbg !94
  store i64 %call, ptr %n, align 8, !dbg !94
    #dbg_declare(ptr %n, !91, !DIExpression(), !95)
  %lt = icmp slt i64 %call, 2, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  ret i64 -1, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !97
  store i64 0, ptr %i, align 8, !dbg !97, !tbaa !8
    #dbg_declare(ptr %i, !92, !DIExpression(), !98)
  %sub = sub i64 %call, 1, !dbg !99
  %limit = alloca i64, align 8, !dbg !99
  store i64 %sub, ptr %limit, align 8, !dbg !99
    #dbg_declare(ptr %limit, !93, !DIExpression(), !100)
  br label %while.cond, !dbg !101

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !101, !tbaa !8
  %lt3 = icmp slt i64 %i2, %sub, !dbg !101
  %lt.i644 = zext i1 %lt3 to i64, !dbg !101
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !101
  br i1 %cond5, label %while.body, label %while.end, !dbg !101

while.body:                                       ; preds = %while.cond
  %buf6 = load i64, ptr %buf, align 8, !dbg !101, !tbaa !8
  %i7 = load i64, ptr %i, align 8, !dbg !101, !tbaa !8
  %chr = call i64 @byte_at(i64 %buf6, i64 %i7), !dbg !101
  %eq = icmp eq i64 %chr, 10, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond8, label %then9, label %else10, !dbg !101

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !102

then9:                                            ; preds = %while.body
  %buf12 = load i64, ptr %buf, align 8, !dbg !101, !tbaa !8
  %i13 = load i64, ptr %i, align 8, !dbg !101, !tbaa !8
  %add = add i64 %i13, 1, !dbg !101
  %chr14 = call i64 @byte_at(i64 %buf12, i64 %add), !dbg !101
  %eq15 = icmp eq i64 %chr14, 10, !dbg !101
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !101
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !101
  br i1 %cond17, label %then18, label %else19, !dbg !101

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !103

merge11:                                          ; preds = %else10, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else10 ], !dbg !103
  %i23 = load i64, ptr %i, align 8, !dbg !104, !tbaa !8
  %add24 = add i64 %i23, 1, !dbg !104
  store i64 %add24, ptr %i, align 8, !dbg !104, !tbaa !8
  br label %while.cond, !dbg !104

then18:                                           ; preds = %then9
  %i21 = load i64, ptr %i, align 8, !dbg !103, !tbaa !8
  %add22 = add i64 %i21, 2, !dbg !103
  ret i64 %add22, !dbg !103

else19:                                           ; preds = %then9
  br label %merge20, !dbg !103

merge20:                                          ; preds = %else19
  br label %merge11, !dbg !103
}

define i64 @wire_encode_request(i64 %0) !dbg !105 {
entry:
  %req = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %req, align 8, !dbg !102
  %req1 = load i64, ptr %req, align 8, !dbg !102, !tbaa !8
  %s.ptr = inttoptr i64 %req1 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !102
  %op = load i64, ptr %field, align 8, !dbg !102
  %streq = call i64 @str_eq(i64 %op, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !102
  %cond = trunc i64 %streq to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %req2 = load i64, ptr %req, align 8, !dbg !110, !tbaa !8
  %s.ptr3 = inttoptr i64 %req2 to ptr, !dbg !110
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !110
  %size = load i64, ptr %field4, align 8, !dbg !110
  %call = call i64 @__vela_i64_to_string(i64 %size), !dbg !110
  %size_str = alloca i64, align 8, !dbg !110
  store i64 %call, ptr %size_str, align 8, !dbg !110
    #dbg_declare(ptr %size_str, !107, !DIExpression(), !111)
  %s = alloca i64, align 8, !dbg !112
  %req5 = load i64, ptr %req, align 8, !dbg !112, !tbaa !8
  %s.ptr6 = inttoptr i64 %req5 to ptr, !dbg !112
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !112
  %op8 = load i64, ptr %field7, align 8, !dbg !112
  %call9 = call i64 @wcat2(i64 %op8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !112
  store i64 %call9, ptr %s, align 8, !dbg !112, !tbaa !8
    #dbg_declare(ptr %s, !108, !DIExpression(), !113)
  %s10 = load i64, ptr %s, align 8, !dbg !114, !tbaa !8
  %req11 = load i64, ptr %req, align 8, !dbg !114, !tbaa !8
  %s.ptr12 = inttoptr i64 %req11 to ptr, !dbg !114
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !114
  %unit = load i64, ptr %field13, align 8, !dbg !114
  %call14 = call i64 @wcat3(i64 %s10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %unit), !dbg !114
  store i64 %call14, ptr %s, align 8, !dbg !114, !tbaa !8
  %s15 = load i64, ptr %s, align 8, !dbg !115, !tbaa !8
  %call16 = call i64 @wcat2(i64 %s15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !115
  store i64 %call16, ptr %s, align 8, !dbg !115, !tbaa !8
  %s17 = load i64, ptr %s, align 8, !dbg !116, !tbaa !8
  %req18 = load i64, ptr %req, align 8, !dbg !116, !tbaa !8
  %s.ptr19 = inttoptr i64 %req18 to ptr, !dbg !116
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !116
  %source = load i64, ptr %field20, align 8, !dbg !116
  %call21 = call i64 @wcat3(i64 %s17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %source), !dbg !116
  store i64 %call21, ptr %s, align 8, !dbg !116, !tbaa !8
  %s22 = load i64, ptr %s, align 8, !dbg !117, !tbaa !8
  %call23 = call i64 @wcat2(i64 %s22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !117
  store i64 %call23, ptr %s, align 8, !dbg !117, !tbaa !8
  %s24 = load i64, ptr %s, align 8, !dbg !118, !tbaa !8
  %call25 = call i64 @wcat3(i64 %s24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call), !dbg !118
  store i64 %call25, ptr %s, align 8, !dbg !118, !tbaa !8
  %s26 = load i64, ptr %s, align 8, !dbg !119, !tbaa !8
  %call27 = call i64 @wcat2(i64 %s26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !119
  store i64 %call27, ptr %s, align 8, !dbg !119, !tbaa !8
  %s28 = load i64, ptr %s, align 8, !dbg !120, !tbaa !8
  %req29 = load i64, ptr %req, align 8, !dbg !120, !tbaa !8
  %s.ptr30 = inttoptr i64 %req29 to ptr, !dbg !120
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !120
  %body = load i64, ptr %field31, align 8, !dbg !120
  %call32 = call i64 @wcat2(i64 %s28, i64 %body), !dbg !120
  store i64 %call32, ptr %s, align 8, !dbg !120, !tbaa !8
  %s33 = load i64, ptr %s, align 8, !dbg !121, !tbaa !8
  ret i64 %s33, !dbg !121
}

declare i64 @str_eq(i64, i64)

define i64 @wire_encode_response(i64 %0) !dbg !122 {
entry:
  %resp = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %resp, align 8, !dbg !121
  %verb = alloca i64, align 8, !dbg !127
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %verb, align 8, !dbg !127, !tbaa !8
    #dbg_declare(ptr %verb, !124, !DIExpression(), !128)
  %resp1 = load i64, ptr %resp, align 8, !dbg !127, !tbaa !8
  %s.ptr = inttoptr i64 %resp1 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !127
  %ok = load i64, ptr %field, align 8, !dbg !127
  %cond = trunc i64 %ok to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %verb, align 8, !dbg !129, !tbaa !8
  br label %merge, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !129
  %resp2 = load i64, ptr %resp, align 8, !dbg !130, !tbaa !8
  %s.ptr3 = inttoptr i64 %resp2 to ptr, !dbg !130
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !130
  %size = load i64, ptr %field4, align 8, !dbg !130
  %call = call i64 @__vela_i64_to_string(i64 %size), !dbg !130
  %size_str = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %size_str, align 8, !dbg !130
    #dbg_declare(ptr %size_str, !125, !DIExpression(), !131)
  %s = alloca i64, align 8, !dbg !132
  %verb5 = load i64, ptr %verb, align 8, !dbg !132, !tbaa !8
  %call6 = call i64 @wcat2(i64 %verb5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !132
  store i64 %call6, ptr %s, align 8, !dbg !132, !tbaa !8
    #dbg_declare(ptr %s, !126, !DIExpression(), !133)
  %s7 = load i64, ptr %s, align 8, !dbg !134, !tbaa !8
  %call8 = call i64 @wcat3(i64 %s7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call), !dbg !134
  store i64 %call8, ptr %s, align 8, !dbg !134, !tbaa !8
  %s9 = load i64, ptr %s, align 8, !dbg !135, !tbaa !8
  %call10 = call i64 @wcat2(i64 %s9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !135
  store i64 %call10, ptr %s, align 8, !dbg !135, !tbaa !8
  %s11 = load i64, ptr %s, align 8, !dbg !136, !tbaa !8
  %resp12 = load i64, ptr %resp, align 8, !dbg !136, !tbaa !8
  %s.ptr13 = inttoptr i64 %resp12 to ptr, !dbg !136
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !136
  %body = load i64, ptr %field14, align 8, !dbg !136
  %call15 = call i64 @wcat2(i64 %s11, i64 %body), !dbg !136
  store i64 %call15, ptr %s, align 8, !dbg !136, !tbaa !8
  %s16 = load i64, ptr %s, align 8, !dbg !137, !tbaa !8
  ret i64 %s16, !dbg !137
}

define i64 @wire_make_err_response(i64 %0) !dbg !138 {
entry:
  %msg = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %msg, align 8, !dbg !137
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !139
  store i64 0, ptr %field, align 8, !dbg !139
  %msg1 = load i64, ptr %msg, align 8, !dbg !139, !tbaa !8
  %call = call i64 @len(i64 %msg1), !dbg !139
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !139
  store i64 %call, ptr %field2, align 8, !dbg !139
  %msg3 = load i64, ptr %msg, align 8, !dbg !139, !tbaa !8
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !139
  store i64 %msg3, ptr %field4, align 8, !dbg !139
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !139
  ret i64 %struct.i64, !dbg !139
}

define i64 @wire_make_ok_response(i64 %0) !dbg !140 {
entry:
  %body = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %body, align 8, !dbg !139
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !141
  store i64 1, ptr %field, align 8, !dbg !141
  %body1 = load i64, ptr %body, align 8, !dbg !141, !tbaa !8
  %call = call i64 @len(i64 %body1), !dbg !141
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !141
  store i64 %call, ptr %field2, align 8, !dbg !141
  %body3 = load i64, ptr %body, align 8, !dbg !141, !tbaa !8
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !141
  store i64 %body3, ptr %field4, align 8, !dbg !141
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !141
  ret i64 %struct.i64, !dbg !141
}

define i64 @wire_make_ping_request() !dbg !142 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !143
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !143
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !143
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !143
  store i64 0, ptr %field3, align 8, !dbg !143
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !143
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !143
  ret i64 %struct.i64, !dbg !143
}

define i64 @wire_encode_ping_request() !dbg !144 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !145
}

define internal i64 @wire_next_line(i64 %0, i64 %1, i64 %2) !dbg !146 {
entry:
  %buf = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %buf, align 8, !dbg !145
  %start = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %start, align 8, !dbg !145
  %header_end = alloca i64, align 8, !dbg !145
  store i64 %2, ptr %header_end, align 8, !dbg !145
  %i = alloca i64, align 8, !dbg !150
  %start1 = load i64, ptr %start, align 8, !dbg !150, !tbaa !8
  store i64 %start1, ptr %i, align 8, !dbg !150, !tbaa !8
    #dbg_declare(ptr %i, !148, !DIExpression(), !151)
  %header_end2 = load i64, ptr %header_end, align 8, !dbg !152, !tbaa !8
  %sub = sub i64 %header_end2, 1, !dbg !152
  %limit = alloca i64, align 8, !dbg !152
  store i64 %sub, ptr %limit, align 8, !dbg !152
    #dbg_declare(ptr %limit, !149, !DIExpression(), !153)
  br label %while.cond, !dbg !154

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !154, !tbaa !8
  %lt = icmp slt i64 %i3, %sub, !dbg !154
  %lt.i64 = zext i1 %lt to i64, !dbg !154
  %cond = trunc i64 %lt.i64 to i1, !dbg !154
  br i1 %cond, label %while.body, label %while.end, !dbg !154

while.body:                                       ; preds = %while.cond
  %buf4 = load i64, ptr %buf, align 8, !dbg !154, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !154, !tbaa !8
  %chr = call i64 @byte_at(i64 %buf4, i64 %i5), !dbg !154
  %eq = icmp eq i64 %chr, 10, !dbg !154
  %eq.i64 = zext i1 %eq to i64, !dbg !154
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !154
  br i1 %cond6, label %then, label %else, !dbg !154

while.end:                                        ; preds = %while.cond
  %header_end9 = load i64, ptr %header_end, align 8, !dbg !155, !tbaa !8
  %sub10 = sub i64 %header_end9, 1, !dbg !155
  ret i64 %sub10, !dbg !155

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !156, !tbaa !8
  ret i64 %i7, !dbg !156

else:                                             ; preds = %while.body
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !157, !tbaa !8
  %add = add i64 %i8, 1, !dbg !157
  store i64 %add, ptr %i, align 8, !dbg !157, !tbaa !8
  br label %while.cond, !dbg !157
}

define internal i64 @wire_split_kv(i64 %0) !dbg !158 {
entry:
  %line = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %line, align 8, !dbg !155
  %line1 = load i64, ptr %line, align 8, !dbg !162, !tbaa !8
  %call = call i64 @len(i64 %line1), !dbg !162
  %n = alloca i64, align 8, !dbg !162
  store i64 %call, ptr %n, align 8, !dbg !162
    #dbg_declare(ptr %n, !160, !DIExpression(), !163)
  %i = alloca i64, align 8, !dbg !164
  store i64 0, ptr %i, align 8, !dbg !164, !tbaa !8
    #dbg_declare(ptr %i, !161, !DIExpression(), !165)
  br label %while.cond, !dbg !166

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !166, !tbaa !8
  %lt = icmp slt i64 %i2, %call, !dbg !166
  %lt.i64 = zext i1 %lt to i64, !dbg !166
  %cond = trunc i64 %lt.i64 to i1, !dbg !166
  br i1 %cond, label %while.body, label %while.end, !dbg !166

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !166, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !166, !tbaa !8
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !166
  %eq = icmp eq i64 %chr, 61, !dbg !166
  %eq.i64 = zext i1 %eq to i64, !dbg !166
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !166
  br i1 %cond5, label %then, label %else, !dbg !166

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !167

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !168, !tbaa !8
  ret i64 %i6, !dbg !168

else:                                             ; preds = %while.body
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !169, !tbaa !8
  %add = add i64 %i7, 1, !dbg !169
  store i64 %add, ptr %i, align 8, !dbg !169, !tbaa !8
  br label %while.cond, !dbg !169
}

define i64 @wire_parse_request(i64 %0) !dbg !170 {
entry:
  %buf = alloca i64, align 8, !dbg !167
  store i64 %0, ptr %buf, align 8, !dbg !167
  %buf1 = load i64, ptr %buf, align 8, !dbg !194, !tbaa !8
  %call = call i64 @wire_find_header_end(i64 %buf1), !dbg !194
  %header_end = alloca i64, align 8, !dbg !194
  store i64 %call, ptr %header_end, align 8, !dbg !194
    #dbg_declare(ptr %header_end, !172, !DIExpression(), !195)
  %lt = icmp slt i64 %call, 0, !dbg !194
  %lt.i64 = zext i1 %lt to i64, !dbg !194
  %cond = trunc i64 %lt.i64 to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !196
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !196
  store i64 0, ptr %field, align 8, !dbg !196
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !196
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !196
  %call3 = call i64 @wire_empty_request(), !dbg !196
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !196
  store i64 %call3, ptr %field4, align 8, !dbg !196
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !196
  ret i64 %struct.i64, !dbg !196

else:                                             ; preds = %entry
  br label %merge, !dbg !196

merge:                                            ; preds = %else
  %buf5 = load i64, ptr %buf, align 8, !dbg !197, !tbaa !8
  %call6 = call i64 @wire_next_line(i64 %buf5, i64 0, i64 %call), !dbg !197
  %verb_eol = alloca i64, align 8, !dbg !197
  store i64 %call6, ptr %verb_eol, align 8, !dbg !197
    #dbg_declare(ptr %verb_eol, !173, !DIExpression(), !198)
  %buf7 = load i64, ptr %buf, align 8, !dbg !199, !tbaa !8
  %call8 = call i64 @slice(i64 %buf7, i64 0, i64 %call6), !dbg !199
  %verb = alloca i64, align 8, !dbg !199
  store i64 %call8, ptr %verb, align 8, !dbg !199
    #dbg_declare(ptr %verb, !174, !DIExpression(), !200)
  %streq = call i64 @str_eq(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !199
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !199
  %strne = zext i1 %strne.cmp to i64, !dbg !199
  %and.l = trunc i64 %strne to i1, !dbg !199
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !199

and.rhs:                                          ; preds = %merge
  %streq9 = call i64 @str_eq(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !199
  %strne.cmp10 = icmp eq i64 %streq9, 0, !dbg !199
  %strne11 = zext i1 %strne.cmp10 to i64, !dbg !199
  %and.r = trunc i64 %strne11 to i1, !dbg !199
  br label %and.merge, !dbg !199

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %strne11, %and.rhs ], !dbg !199
  %cond12 = trunc i64 %and to i1, !dbg !199
  br i1 %cond12, label %then13, label %else14, !dbg !199

then13:                                           ; preds = %and.merge
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !201
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !201
  store i64 0, ptr %field17, align 8, !dbg !201
  %call18 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %call8), !dbg !201
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !201
  store i64 %call18, ptr %field19, align 8, !dbg !201
  %call20 = call i64 @wire_empty_request(), !dbg !201
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !201
  store i64 %call20, ptr %field21, align 8, !dbg !201
  %struct.i6422 = ptrtoint ptr %struct16 to i64, !dbg !201
  ret i64 %struct.i6422, !dbg !201

else14:                                           ; preds = %and.merge
  br label %merge15, !dbg !201

merge15:                                          ; preds = %else14
  %unit = alloca i64, align 8, !dbg !202
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %unit, align 8, !dbg !202, !tbaa !8
    #dbg_declare(ptr %unit, !175, !DIExpression(), !203)
  %source = alloca i64, align 8, !dbg !204
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %source, align 8, !dbg !204, !tbaa !8
    #dbg_declare(ptr %source, !176, !DIExpression(), !205)
  %size_str = alloca i64, align 8, !dbg !206
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %size_str, align 8, !dbg !206, !tbaa !8
    #dbg_declare(ptr %size_str, !177, !DIExpression(), !207)
  %have_unit = alloca i64, align 8, !dbg !208
  store i64 0, ptr %have_unit, align 8, !dbg !208, !tbaa !8
    #dbg_declare(ptr %have_unit, !178, !DIExpression(), !209)
  %have_source = alloca i64, align 8, !dbg !210
  store i64 0, ptr %have_source, align 8, !dbg !210, !tbaa !8
    #dbg_declare(ptr %have_source, !179, !DIExpression(), !211)
  %have_size = alloca i64, align 8, !dbg !212
  store i64 0, ptr %have_size, align 8, !dbg !212, !tbaa !8
    #dbg_declare(ptr %have_size, !180, !DIExpression(), !213)
  %pos = alloca i64, align 8, !dbg !214
  %add = add i64 %call6, 1, !dbg !214
  store i64 %add, ptr %pos, align 8, !dbg !214, !tbaa !8
    #dbg_declare(ptr %pos, !181, !DIExpression(), !215)
  br label %while.cond, !dbg !216

while.cond:                                       ; preds = %merge62, %then32, %merge15
  %pos23 = load i64, ptr %pos, align 8, !dbg !216, !tbaa !8
  %sub = sub i64 %call, 1, !dbg !216
  %lt24 = icmp slt i64 %pos23, %sub, !dbg !216
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !216
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !216
  br i1 %cond26, label %while.body, label %while.end, !dbg !216

while.body:                                       ; preds = %while.cond
  %buf27 = load i64, ptr %buf, align 8, !dbg !217, !tbaa !8
  %pos28 = load i64, ptr %pos, align 8, !dbg !217, !tbaa !8
  %call29 = call i64 @wire_next_line(i64 %buf27, i64 %pos28, i64 %call), !dbg !217
  %eol = alloca i64, align 8, !dbg !217
  store i64 %call29, ptr %eol, align 8, !dbg !217
    #dbg_declare(ptr %eol, !182, !DIExpression(), !218)
  %pos30 = load i64, ptr %pos, align 8, !dbg !217, !tbaa !8
  %eq = icmp eq i64 %call29, %pos30, !dbg !217
  %eq.i64 = zext i1 %eq to i64, !dbg !217
  %cond31 = trunc i64 %eq.i64 to i1, !dbg !217
  br i1 %cond31, label %then32, label %else33, !dbg !217

while.end:                                        ; preds = %while.cond
  %streq77 = call i64 @str_eq(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !219
  %cond78 = trunc i64 %streq77 to i1, !dbg !219
  br i1 %cond78, label %then79, label %else80, !dbg !219

then32:                                           ; preds = %while.body
  %add35 = add i64 %call29, 1, !dbg !220
  store i64 %add35, ptr %pos, align 8, !dbg !220, !tbaa !8
  br label %while.cond, !dbg !221

else33:                                           ; preds = %while.body
  br label %merge34, !dbg !221

merge34:                                          ; preds = %else33, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else33 ], !dbg !221
  %buf36 = load i64, ptr %buf, align 8, !dbg !222, !tbaa !8
  %pos37 = load i64, ptr %pos, align 8, !dbg !222, !tbaa !8
  %call38 = call i64 @slice(i64 %buf36, i64 %pos37, i64 %call29), !dbg !222
  %line = alloca i64, align 8, !dbg !222
  store i64 %call38, ptr %line, align 8, !dbg !222
    #dbg_declare(ptr %line, !183, !DIExpression(), !223)
  %call39 = call i64 @wire_split_kv(i64 %call38), !dbg !224
  %eq40 = alloca i64, align 8, !dbg !224
  store i64 %call39, ptr %eq40, align 8, !dbg !224
    #dbg_declare(ptr %eq40, !184, !DIExpression(), !225)
  %lt41 = icmp slt i64 %call39, 0, !dbg !224
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !224
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !224
  br i1 %cond43, label %then44, label %else45, !dbg !224

post.cont:                                        ; No predecessors!
  br label %merge34, !dbg !221

then44:                                           ; preds = %merge34
  %struct47 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !226
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 0, !dbg !226
  store i64 0, ptr %field48, align 8, !dbg !226
  %call49 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call38), !dbg !226
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 1, !dbg !226
  store i64 %call49, ptr %field50, align 8, !dbg !226
  %call51 = call i64 @wire_empty_request(), !dbg !226
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 2, !dbg !226
  store i64 %call51, ptr %field52, align 8, !dbg !226
  %struct.i6453 = ptrtoint ptr %struct47 to i64, !dbg !226
  ret i64 %struct.i6453, !dbg !226

else45:                                           ; preds = %merge34
  br label %merge46, !dbg !226

merge46:                                          ; preds = %else45
  %call54 = call i64 @slice(i64 %call38, i64 0, i64 %call39), !dbg !227
  %key = alloca i64, align 8, !dbg !227
  store i64 %call54, ptr %key, align 8, !dbg !227
    #dbg_declare(ptr %key, !185, !DIExpression(), !228)
  %add55 = add i64 %call39, 1, !dbg !229
  %call56 = call i64 @len(i64 %call38), !dbg !229
  %call57 = call i64 @slice(i64 %call38, i64 %add55, i64 %call56), !dbg !229
  %value = alloca i64, align 8, !dbg !229
  store i64 %call57, ptr %value, align 8, !dbg !229
    #dbg_declare(ptr %value, !186, !DIExpression(), !230)
  %streq58 = call i64 @str_eq(i64 %call54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !229
  %cond59 = trunc i64 %streq58 to i1, !dbg !229
  br i1 %cond59, label %then60, label %else61, !dbg !229

then60:                                           ; preds = %merge46
  store i64 %call57, ptr %unit, align 8, !dbg !231, !tbaa !8
  store i64 1, ptr %have_unit, align 8, !dbg !232, !tbaa !8
  br label %merge62, !dbg !232

else61:                                           ; preds = %merge46
  %streq63 = call i64 @str_eq(i64 %call54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !232
  %cond64 = trunc i64 %streq63 to i1, !dbg !232
  br i1 %cond64, label %then65, label %else66, !dbg !232

merge62:                                          ; preds = %merge67, %then60
  %ifval75 = phi i64 [ 1, %then60 ], [ %ifval74, %merge67 ], !dbg !233
  %add76 = add i64 %call29, 1, !dbg !219
  store i64 %add76, ptr %pos, align 8, !dbg !219, !tbaa !8
  br label %while.cond, !dbg !219

then65:                                           ; preds = %else61
  store i64 %call57, ptr %source, align 8, !dbg !234, !tbaa !8
  store i64 1, ptr %have_source, align 8, !dbg !235, !tbaa !8
  br label %merge67, !dbg !235

else66:                                           ; preds = %else61
  %streq68 = call i64 @str_eq(i64 %call54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !235
  %cond69 = trunc i64 %streq68 to i1, !dbg !235
  br i1 %cond69, label %then70, label %else71, !dbg !235

merge67:                                          ; preds = %merge72, %then65
  %ifval74 = phi i64 [ 1, %then65 ], [ %ifval73, %merge72 ], !dbg !233
  br label %merge62, !dbg !233

then70:                                           ; preds = %else66
  store i64 %call57, ptr %size_str, align 8, !dbg !236, !tbaa !8
  store i64 1, ptr %have_size, align 8, !dbg !233, !tbaa !8
  br label %merge72, !dbg !233

else71:                                           ; preds = %else66
  br label %merge72, !dbg !233

merge72:                                          ; preds = %else71, %then70
  %ifval73 = phi i64 [ 1, %then70 ], [ 0, %else71 ], !dbg !233
  br label %merge67, !dbg !233

then79:                                           ; preds = %while.end
  %have_unit82 = load i64, ptr %have_unit, align 8, !dbg !219, !tbaa !8
  %cond83 = trunc i64 %have_unit82 to i1, !dbg !219
  br i1 %cond83, label %then84, label %else85, !dbg !219

else80:                                           ; preds = %while.end
  br label %merge81, !dbg !237

merge81:                                          ; preds = %else80
  %have_unit163 = load i64, ptr %have_unit, align 8, !dbg !237, !tbaa !8
  %not.cmp164 = icmp eq i64 %have_unit163, 0, !dbg !237
  %not165 = zext i1 %not.cmp164 to i64, !dbg !237
  %cond166 = trunc i64 %not165 to i1, !dbg !237
  br i1 %cond166, label %then167, label %else168, !dbg !237

then84:                                           ; preds = %then79
  %struct87 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !238
  %field88 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 0, !dbg !238
  store i64 0, ptr %field88, align 8, !dbg !238
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 1, !dbg !238
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %field89, align 8, !dbg !238
  %call90 = call i64 @wire_empty_request(), !dbg !238
  %field91 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 2, !dbg !238
  store i64 %call90, ptr %field91, align 8, !dbg !238
  %struct.i6492 = ptrtoint ptr %struct87 to i64, !dbg !238
  ret i64 %struct.i6492, !dbg !238

else85:                                           ; preds = %then79
  br label %merge86, !dbg !238

merge86:                                          ; preds = %else85
  %have_source93 = load i64, ptr %have_source, align 8, !dbg !238, !tbaa !8
  %cond94 = trunc i64 %have_source93 to i1, !dbg !238
  br i1 %cond94, label %then95, label %else96, !dbg !238

then95:                                           ; preds = %merge86
  %struct98 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !239
  %field99 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct98, i32 0, i32 0, !dbg !239
  store i64 0, ptr %field99, align 8, !dbg !239
  %field100 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct98, i32 0, i32 1, !dbg !239
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %field100, align 8, !dbg !239
  %call101 = call i64 @wire_empty_request(), !dbg !239
  %field102 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct98, i32 0, i32 2, !dbg !239
  store i64 %call101, ptr %field102, align 8, !dbg !239
  %struct.i64103 = ptrtoint ptr %struct98 to i64, !dbg !239
  ret i64 %struct.i64103, !dbg !239

else96:                                           ; preds = %merge86
  br label %merge97, !dbg !239

merge97:                                          ; preds = %else96
  %have_size104 = load i64, ptr %have_size, align 8, !dbg !239, !tbaa !8
  %cond105 = trunc i64 %have_size104 to i1, !dbg !239
  br i1 %cond105, label %then106, label %else107, !dbg !239

then106:                                          ; preds = %merge97
  %size_str109 = load i64, ptr %size_str, align 8, !dbg !239, !tbaa !8
  %call110 = call i64 @wire_is_decimal(i64 %size_str109), !dbg !239
  %not.cmp = icmp eq i64 %call110, 0, !dbg !239
  %not = zext i1 %not.cmp to i64, !dbg !239
  %cond111 = trunc i64 %not to i1, !dbg !239
  br i1 %cond111, label %then112, label %else113, !dbg !239

else107:                                          ; preds = %merge97
  br label %merge108, !dbg !240

merge108:                                         ; preds = %else107, %merge128
  %ifval135 = phi i64 [ 0, %merge128 ], [ 0, %else107 ], !dbg !240
  %buf136 = load i64, ptr %buf, align 8, !dbg !241, !tbaa !8
  %call137 = call i64 @len(i64 %buf136), !dbg !241
  %sub138 = sub i64 %call137, %call, !dbg !241
  %ping_body_avail = alloca i64, align 8, !dbg !241
  store i64 %sub138, ptr %ping_body_avail, align 8, !dbg !241
    #dbg_declare(ptr %ping_body_avail, !188, !DIExpression(), !242)
  %ne139 = icmp ne i64 %sub138, 0, !dbg !241
  %ne.i64140 = zext i1 %ne139 to i64, !dbg !241
  %cond141 = trunc i64 %ne.i64140 to i1, !dbg !241
  br i1 %cond141, label %then142, label %else143, !dbg !241

then112:                                          ; preds = %then106
  %struct115 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !243
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct115, i32 0, i32 0, !dbg !243
  store i64 0, ptr %field116, align 8, !dbg !243
  %size_str117 = load i64, ptr %size_str, align 8, !dbg !243, !tbaa !8
  %call118 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %size_str117), !dbg !243
  %field119 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct115, i32 0, i32 1, !dbg !243
  store i64 %call118, ptr %field119, align 8, !dbg !243
  %call120 = call i64 @wire_empty_request(), !dbg !243
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct115, i32 0, i32 2, !dbg !243
  store i64 %call120, ptr %field121, align 8, !dbg !243
  %struct.i64122 = ptrtoint ptr %struct115 to i64, !dbg !243
  ret i64 %struct.i64122, !dbg !243

else113:                                          ; preds = %then106
  br label %merge114, !dbg !243

merge114:                                         ; preds = %else113
  %size_str123 = load i64, ptr %size_str, align 8, !dbg !244, !tbaa !8
  %call124 = call i64 @wire_parse_decimal(i64 %size_str123), !dbg !244
  %ping_size = alloca i64, align 8, !dbg !244
  store i64 %call124, ptr %ping_size, align 8, !dbg !244
    #dbg_declare(ptr %ping_size, !187, !DIExpression(), !245)
  %ne = icmp ne i64 %call124, 0, !dbg !244
  %ne.i64 = zext i1 %ne to i64, !dbg !244
  %cond125 = trunc i64 %ne.i64 to i1, !dbg !244
  br i1 %cond125, label %then126, label %else127, !dbg !244

then126:                                          ; preds = %merge114
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !240
  %field130 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !240
  store i64 0, ptr %field130, align 8, !dbg !240
  %field131 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !240
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %field131, align 8, !dbg !240
  %call132 = call i64 @wire_empty_request(), !dbg !240
  %field133 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct129, i32 0, i32 2, !dbg !240
  store i64 %call132, ptr %field133, align 8, !dbg !240
  %struct.i64134 = ptrtoint ptr %struct129 to i64, !dbg !240
  ret i64 %struct.i64134, !dbg !240

else127:                                          ; preds = %merge114
  br label %merge128, !dbg !240

merge128:                                         ; preds = %else127
  br label %merge108, !dbg !240

then142:                                          ; preds = %merge108
  %struct145 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !246
  %field146 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct145, i32 0, i32 0, !dbg !246
  store i64 0, ptr %field146, align 8, !dbg !246
  %field147 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct145, i32 0, i32 1, !dbg !246
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %field147, align 8, !dbg !246
  %call148 = call i64 @wire_empty_request(), !dbg !246
  %field149 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct145, i32 0, i32 2, !dbg !246
  store i64 %call148, ptr %field149, align 8, !dbg !246
  %struct.i64150 = ptrtoint ptr %struct145 to i64, !dbg !246
  ret i64 %struct.i64150, !dbg !246

else143:                                          ; preds = %merge108
  br label %merge144, !dbg !246

merge144:                                         ; preds = %else143
  %struct151 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %field152 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct151, i32 0, i32 0, !dbg !237
  store i64 1, ptr %field152, align 8, !dbg !237
  %field153 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct151, i32 0, i32 1, !dbg !237
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %field153, align 8, !dbg !237
  %struct154 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 0, !dbg !237
  store i64 %call8, ptr %field155, align 8, !dbg !237
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 1, !dbg !237
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %field156, align 8, !dbg !237
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 2, !dbg !237
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %field157, align 8, !dbg !237
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 3, !dbg !237
  store i64 0, ptr %field158, align 8, !dbg !237
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct154, i32 0, i32 4, !dbg !237
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %field159, align 8, !dbg !237
  %struct.i64160 = ptrtoint ptr %struct154 to i64, !dbg !237
  %field161 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct151, i32 0, i32 2, !dbg !237
  store i64 %struct.i64160, ptr %field161, align 8, !dbg !237
  %struct.i64162 = ptrtoint ptr %struct151 to i64, !dbg !237
  ret i64 %struct.i64162, !dbg !237

then167:                                          ; preds = %merge81
  %struct170 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !247
  %field171 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct170, i32 0, i32 0, !dbg !247
  store i64 0, ptr %field171, align 8, !dbg !247
  %field172 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct170, i32 0, i32 1, !dbg !247
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %field172, align 8, !dbg !247
  %call173 = call i64 @wire_empty_request(), !dbg !247
  %field174 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct170, i32 0, i32 2, !dbg !247
  store i64 %call173, ptr %field174, align 8, !dbg !247
  %struct.i64175 = ptrtoint ptr %struct170 to i64, !dbg !247
  ret i64 %struct.i64175, !dbg !247

else168:                                          ; preds = %merge81
  br label %merge169, !dbg !247

merge169:                                         ; preds = %else168
  %have_source176 = load i64, ptr %have_source, align 8, !dbg !247, !tbaa !8
  %not.cmp177 = icmp eq i64 %have_source176, 0, !dbg !247
  %not178 = zext i1 %not.cmp177 to i64, !dbg !247
  %cond179 = trunc i64 %not178 to i1, !dbg !247
  br i1 %cond179, label %then180, label %else181, !dbg !247

then180:                                          ; preds = %merge169
  %struct183 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !248
  %field184 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct183, i32 0, i32 0, !dbg !248
  store i64 0, ptr %field184, align 8, !dbg !248
  %field185 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct183, i32 0, i32 1, !dbg !248
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %field185, align 8, !dbg !248
  %call186 = call i64 @wire_empty_request(), !dbg !248
  %field187 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct183, i32 0, i32 2, !dbg !248
  store i64 %call186, ptr %field187, align 8, !dbg !248
  %struct.i64188 = ptrtoint ptr %struct183 to i64, !dbg !248
  ret i64 %struct.i64188, !dbg !248

else181:                                          ; preds = %merge169
  br label %merge182, !dbg !248

merge182:                                         ; preds = %else181
  %have_size189 = load i64, ptr %have_size, align 8, !dbg !248, !tbaa !8
  %not.cmp190 = icmp eq i64 %have_size189, 0, !dbg !248
  %not191 = zext i1 %not.cmp190 to i64, !dbg !248
  %cond192 = trunc i64 %not191 to i1, !dbg !248
  br i1 %cond192, label %then193, label %else194, !dbg !248

then193:                                          ; preds = %merge182
  %struct196 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !249
  %field197 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct196, i32 0, i32 0, !dbg !249
  store i64 0, ptr %field197, align 8, !dbg !249
  %field198 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct196, i32 0, i32 1, !dbg !249
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %field198, align 8, !dbg !249
  %call199 = call i64 @wire_empty_request(), !dbg !249
  %field200 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct196, i32 0, i32 2, !dbg !249
  store i64 %call199, ptr %field200, align 8, !dbg !249
  %struct.i64201 = ptrtoint ptr %struct196 to i64, !dbg !249
  ret i64 %struct.i64201, !dbg !249

else194:                                          ; preds = %merge182
  br label %merge195, !dbg !249

merge195:                                         ; preds = %else194
  %size_str202 = load i64, ptr %size_str, align 8, !dbg !249, !tbaa !8
  %call203 = call i64 @wire_is_decimal(i64 %size_str202), !dbg !249
  %not.cmp204 = icmp eq i64 %call203, 0, !dbg !249
  %not205 = zext i1 %not.cmp204 to i64, !dbg !249
  %cond206 = trunc i64 %not205 to i1, !dbg !249
  br i1 %cond206, label %then207, label %else208, !dbg !249

then207:                                          ; preds = %merge195
  %struct210 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !250
  %field211 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct210, i32 0, i32 0, !dbg !250
  store i64 0, ptr %field211, align 8, !dbg !250
  %size_str212 = load i64, ptr %size_str, align 8, !dbg !250, !tbaa !8
  %call213 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %size_str212), !dbg !250
  %field214 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct210, i32 0, i32 1, !dbg !250
  store i64 %call213, ptr %field214, align 8, !dbg !250
  %call215 = call i64 @wire_empty_request(), !dbg !250
  %field216 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct210, i32 0, i32 2, !dbg !250
  store i64 %call215, ptr %field216, align 8, !dbg !250
  %struct.i64217 = ptrtoint ptr %struct210 to i64, !dbg !250
  ret i64 %struct.i64217, !dbg !250

else208:                                          ; preds = %merge195
  br label %merge209, !dbg !250

merge209:                                         ; preds = %else208
  %size_str218 = load i64, ptr %size_str, align 8, !dbg !251, !tbaa !8
  %call219 = call i64 @wire_parse_decimal(i64 %size_str218), !dbg !251
  %declared_size = alloca i64, align 8, !dbg !251
  store i64 %call219, ptr %declared_size, align 8, !dbg !251
    #dbg_declare(ptr %declared_size, !189, !DIExpression(), !252)
  %lt220 = icmp slt i64 %call219, 0, !dbg !251
  %lt.i64221 = zext i1 %lt220 to i64, !dbg !251
  %cond222 = trunc i64 %lt.i64221 to i1, !dbg !251
  br i1 %cond222, label %then223, label %else224, !dbg !251

then223:                                          ; preds = %merge209
  %struct226 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %field227 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct226, i32 0, i32 0, !dbg !253
  store i64 0, ptr %field227, align 8, !dbg !253
  %size_str228 = load i64, ptr %size_str, align 8, !dbg !253, !tbaa !8
  %call229 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %size_str228), !dbg !253
  %field230 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct226, i32 0, i32 1, !dbg !253
  store i64 %call229, ptr %field230, align 8, !dbg !253
  %call231 = call i64 @wire_empty_request(), !dbg !253
  %field232 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct226, i32 0, i32 2, !dbg !253
  store i64 %call231, ptr %field232, align 8, !dbg !253
  %struct.i64233 = ptrtoint ptr %struct226 to i64, !dbg !253
  ret i64 %struct.i64233, !dbg !253

else224:                                          ; preds = %merge209
  br label %merge225, !dbg !253

merge225:                                         ; preds = %else224
  %call234 = call i64 @wire_max_source_bytes(), !dbg !254
  %max_bytes = alloca i64, align 8, !dbg !254
  store i64 %call234, ptr %max_bytes, align 8, !dbg !254
    #dbg_declare(ptr %max_bytes, !190, !DIExpression(), !255)
  %gt = icmp sgt i64 %call219, %call234, !dbg !254
  %gt.i64 = zext i1 %gt to i64, !dbg !254
  %cond235 = trunc i64 %gt.i64 to i1, !dbg !254
  br i1 %cond235, label %then236, label %else237, !dbg !254

then236:                                          ; preds = %merge225
  %call239 = call i64 @__vela_i64_to_string(i64 %call219), !dbg !256
  %call240 = call i64 @__vela_i64_to_string(i64 %call234), !dbg !256
  %call241 = call i64 @wcat5(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %call239, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %call240, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !256
  %msg = alloca i64, align 8, !dbg !256
  store i64 %call241, ptr %msg, align 8, !dbg !256
    #dbg_declare(ptr %msg, !191, !DIExpression(), !257)
  %struct242 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !258
  %field243 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct242, i32 0, i32 0, !dbg !258
  store i64 0, ptr %field243, align 8, !dbg !258
  %field244 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct242, i32 0, i32 1, !dbg !258
  store i64 %call241, ptr %field244, align 8, !dbg !258
  %call245 = call i64 @wire_empty_request(), !dbg !258
  %field246 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct242, i32 0, i32 2, !dbg !258
  store i64 %call245, ptr %field246, align 8, !dbg !258
  %struct.i64247 = ptrtoint ptr %struct242 to i64, !dbg !258
  ret i64 %struct.i64247, !dbg !258

else237:                                          ; preds = %merge225
  br label %merge238, !dbg !258

merge238:                                         ; preds = %else237
  %buf248 = load i64, ptr %buf, align 8, !dbg !259, !tbaa !8
  %call249 = call i64 @len(i64 %buf248), !dbg !259
  %sub250 = sub i64 %call249, %call, !dbg !259
  %available_body = alloca i64, align 8, !dbg !259
  store i64 %sub250, ptr %available_body, align 8, !dbg !259
    #dbg_declare(ptr %available_body, !192, !DIExpression(), !260)
  %lt251 = icmp slt i64 %sub250, %call219, !dbg !259
  %lt.i64252 = zext i1 %lt251 to i64, !dbg !259
  %cond253 = trunc i64 %lt.i64252 to i1, !dbg !259
  br i1 %cond253, label %then254, label %else255, !dbg !259

then254:                                          ; preds = %merge238
  %struct257 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %field258 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct257, i32 0, i32 0, !dbg !261
  store i64 0, ptr %field258, align 8, !dbg !261
  %field259 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct257, i32 0, i32 1, !dbg !261
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %field259, align 8, !dbg !261
  %struct260 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %field261 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct260, i32 0, i32 0, !dbg !261
  store i64 %call8, ptr %field261, align 8, !dbg !261
  %unit262 = load i64, ptr %unit, align 8, !dbg !261, !tbaa !8
  %field263 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct260, i32 0, i32 1, !dbg !261
  store i64 %unit262, ptr %field263, align 8, !dbg !261
  %source264 = load i64, ptr %source, align 8, !dbg !261, !tbaa !8
  %field265 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct260, i32 0, i32 2, !dbg !261
  store i64 %source264, ptr %field265, align 8, !dbg !261
  %field266 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct260, i32 0, i32 3, !dbg !261
  store i64 %call219, ptr %field266, align 8, !dbg !261
  %field267 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct260, i32 0, i32 4, !dbg !261
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %field267, align 8, !dbg !261
  %struct.i64268 = ptrtoint ptr %struct260 to i64, !dbg !261
  %field269 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct257, i32 0, i32 2, !dbg !261
  store i64 %struct.i64268, ptr %field269, align 8, !dbg !261
  %struct.i64270 = ptrtoint ptr %struct257 to i64, !dbg !261
  ret i64 %struct.i64270, !dbg !261

else255:                                          ; preds = %merge238
  br label %merge256, !dbg !261

merge256:                                         ; preds = %else255
  %buf271 = load i64, ptr %buf, align 8, !dbg !262, !tbaa !8
  %add272 = add i64 %call, %call219, !dbg !262
  %call273 = call i64 @slice(i64 %buf271, i64 %call, i64 %add272), !dbg !262
  %body = alloca i64, align 8, !dbg !262
  store i64 %call273, ptr %body, align 8, !dbg !262
    #dbg_declare(ptr %body, !193, !DIExpression(), !263)
  %struct274 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !264
  %field275 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct274, i32 0, i32 0, !dbg !264
  store i64 1, ptr %field275, align 8, !dbg !264
  %field276 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct274, i32 0, i32 1, !dbg !264
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), ptr %field276, align 8, !dbg !264
  %struct277 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !264
  %field278 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct277, i32 0, i32 0, !dbg !264
  store i64 %call8, ptr %field278, align 8, !dbg !264
  %unit279 = load i64, ptr %unit, align 8, !dbg !264, !tbaa !8
  %field280 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct277, i32 0, i32 1, !dbg !264
  store i64 %unit279, ptr %field280, align 8, !dbg !264
  %source281 = load i64, ptr %source, align 8, !dbg !264, !tbaa !8
  %field282 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct277, i32 0, i32 2, !dbg !264
  store i64 %source281, ptr %field282, align 8, !dbg !264
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct277, i32 0, i32 3, !dbg !264
  store i64 %call219, ptr %field283, align 8, !dbg !264
  %field284 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct277, i32 0, i32 4, !dbg !264
  store i64 %call273, ptr %field284, align 8, !dbg !264
  %struct.i64285 = ptrtoint ptr %struct277 to i64, !dbg !264
  %field286 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct274, i32 0, i32 2, !dbg !264
  store i64 %struct.i64285, ptr %field286, align 8, !dbg !264
  %struct.i64287 = ptrtoint ptr %struct274 to i64, !dbg !264
  ret i64 %struct.i64287, !dbg !264
}

declare i64 @slice(i64, i64, i64)

define internal i64 @wire_empty_response() !dbg !265 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !266
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !266
  store i64 0, ptr %field, align 8, !dbg !266
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !266
  store i64 0, ptr %field1, align 8, !dbg !266
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !266
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !266
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !266
  ret i64 %struct.i64, !dbg !266
}

define i64 @wire_parse_response(i64 %0) !dbg !267 {
entry:
  %buf = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %buf, align 8, !dbg !266
  %buf1 = load i64, ptr %buf, align 8, !dbg !284, !tbaa !8
  %call = call i64 @wire_find_header_end(i64 %buf1), !dbg !284
  %header_end = alloca i64, align 8, !dbg !284
  store i64 %call, ptr %header_end, align 8, !dbg !284
    #dbg_declare(ptr %header_end, !269, !DIExpression(), !285)
  %lt = icmp slt i64 %call, 0, !dbg !284
  %lt.i64 = zext i1 %lt to i64, !dbg !284
  %cond = trunc i64 %lt.i64 to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !286
  store i64 0, ptr %field, align 8, !dbg !286
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !286
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !286
  %call3 = call i64 @wire_empty_response(), !dbg !286
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !286
  store i64 %call3, ptr %field4, align 8, !dbg !286
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !286
  ret i64 %struct.i64, !dbg !286

else:                                             ; preds = %entry
  br label %merge, !dbg !286

merge:                                            ; preds = %else
  %buf5 = load i64, ptr %buf, align 8, !dbg !287, !tbaa !8
  %call6 = call i64 @wire_next_line(i64 %buf5, i64 0, i64 %call), !dbg !287
  %verb_eol = alloca i64, align 8, !dbg !287
  store i64 %call6, ptr %verb_eol, align 8, !dbg !287
    #dbg_declare(ptr %verb_eol, !270, !DIExpression(), !288)
  %buf7 = load i64, ptr %buf, align 8, !dbg !289, !tbaa !8
  %call8 = call i64 @slice(i64 %buf7, i64 0, i64 %call6), !dbg !289
  %verb = alloca i64, align 8, !dbg !289
  store i64 %call8, ptr %verb, align 8, !dbg !289
    #dbg_declare(ptr %verb, !271, !DIExpression(), !290)
  %verb_ok_flag = alloca i64, align 8, !dbg !291
  store i64 0, ptr %verb_ok_flag, align 8, !dbg !291, !tbaa !8
    #dbg_declare(ptr %verb_ok_flag, !272, !DIExpression(), !292)
  %streq = call i64 @str_eq(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !291
  %cond9 = trunc i64 %streq to i1, !dbg !291
  br i1 %cond9, label %then10, label %else11, !dbg !291

then10:                                           ; preds = %merge
  store i64 1, ptr %verb_ok_flag, align 8, !dbg !293, !tbaa !8
  br label %merge12, !dbg !293

else11:                                           ; preds = %merge
  %streq13 = call i64 @str_eq(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !293
  %cond14 = trunc i64 %streq13 to i1, !dbg !293
  br i1 %cond14, label %then15, label %else16, !dbg !293

merge12:                                          ; preds = %merge17, %then10
  %ifval = phi i64 [ 1, %then10 ], [ 0, %merge17 ], !dbg !294
  %size_str = alloca i64, align 8, !dbg !295
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), ptr %size_str, align 8, !dbg !295, !tbaa !8
    #dbg_declare(ptr %size_str, !273, !DIExpression(), !296)
  %have_size = alloca i64, align 8, !dbg !297
  store i64 0, ptr %have_size, align 8, !dbg !297, !tbaa !8
    #dbg_declare(ptr %have_size, !274, !DIExpression(), !298)
  %pos = alloca i64, align 8, !dbg !299
  %add = add i64 %call6, 1, !dbg !299
  store i64 %add, ptr %pos, align 8, !dbg !299, !tbaa !8
    #dbg_declare(ptr %pos, !275, !DIExpression(), !300)
  br label %while.cond, !dbg !301

then15:                                           ; preds = %else11
  store i64 0, ptr %verb_ok_flag, align 8, !dbg !302, !tbaa !8
  br label %merge17, !dbg !302

else16:                                           ; preds = %else11
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !294
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !294
  store i64 0, ptr %field19, align 8, !dbg !294
  %call20 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %call8), !dbg !294
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !294
  store i64 %call20, ptr %field21, align 8, !dbg !294
  %call22 = call i64 @wire_empty_response(), !dbg !294
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 2, !dbg !294
  store i64 %call22, ptr %field23, align 8, !dbg !294
  %struct.i6424 = ptrtoint ptr %struct18 to i64, !dbg !294
  ret i64 %struct.i6424, !dbg !294

merge17:                                          ; preds = %then15
  br label %merge12, !dbg !294

while.cond:                                       ; preds = %merge65, %then34, %merge12
  %pos25 = load i64, ptr %pos, align 8, !dbg !301, !tbaa !8
  %sub = sub i64 %call, 1, !dbg !301
  %lt26 = icmp slt i64 %pos25, %sub, !dbg !301
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !301
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !301
  br i1 %cond28, label %while.body, label %while.end, !dbg !301

while.body:                                       ; preds = %while.cond
  %buf29 = load i64, ptr %buf, align 8, !dbg !303, !tbaa !8
  %pos30 = load i64, ptr %pos, align 8, !dbg !303, !tbaa !8
  %call31 = call i64 @wire_next_line(i64 %buf29, i64 %pos30, i64 %call), !dbg !303
  %eol = alloca i64, align 8, !dbg !303
  store i64 %call31, ptr %eol, align 8, !dbg !303
    #dbg_declare(ptr %eol, !276, !DIExpression(), !304)
  %pos32 = load i64, ptr %pos, align 8, !dbg !303, !tbaa !8
  %eq = icmp eq i64 %call31, %pos32, !dbg !303
  %eq.i64 = zext i1 %eq to i64, !dbg !303
  %cond33 = trunc i64 %eq.i64 to i1, !dbg !303
  br i1 %cond33, label %then34, label %else35, !dbg !303

while.end:                                        ; preds = %while.cond
  %have_size68 = load i64, ptr %have_size, align 8, !dbg !305, !tbaa !8
  %not.cmp = icmp eq i64 %have_size68, 0, !dbg !305
  %not = zext i1 %not.cmp to i64, !dbg !305
  %cond69 = trunc i64 %not to i1, !dbg !305
  br i1 %cond69, label %then70, label %else71, !dbg !305

then34:                                           ; preds = %while.body
  %add37 = add i64 %call31, 1, !dbg !306
  store i64 %add37, ptr %pos, align 8, !dbg !306, !tbaa !8
  br label %while.cond, !dbg !307

else35:                                           ; preds = %while.body
  br label %merge36, !dbg !307

merge36:                                          ; preds = %else35, %post.cont
  %ifval38 = phi i64 [ 0, %post.cont ], [ 0, %else35 ], !dbg !307
  %buf39 = load i64, ptr %buf, align 8, !dbg !308, !tbaa !8
  %pos40 = load i64, ptr %pos, align 8, !dbg !308, !tbaa !8
  %call41 = call i64 @slice(i64 %buf39, i64 %pos40, i64 %call31), !dbg !308
  %line = alloca i64, align 8, !dbg !308
  store i64 %call41, ptr %line, align 8, !dbg !308
    #dbg_declare(ptr %line, !277, !DIExpression(), !309)
  %call42 = call i64 @wire_split_kv(i64 %call41), !dbg !310
  %eq43 = alloca i64, align 8, !dbg !310
  store i64 %call42, ptr %eq43, align 8, !dbg !310
    #dbg_declare(ptr %eq43, !278, !DIExpression(), !311)
  %lt44 = icmp slt i64 %call42, 0, !dbg !310
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !310
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !310
  br i1 %cond46, label %then47, label %else48, !dbg !310

post.cont:                                        ; No predecessors!
  br label %merge36, !dbg !307

then47:                                           ; preds = %merge36
  %struct50 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !312
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct50, i32 0, i32 0, !dbg !312
  store i64 0, ptr %field51, align 8, !dbg !312
  %call52 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %call41), !dbg !312
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct50, i32 0, i32 1, !dbg !312
  store i64 %call52, ptr %field53, align 8, !dbg !312
  %call54 = call i64 @wire_empty_response(), !dbg !312
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct50, i32 0, i32 2, !dbg !312
  store i64 %call54, ptr %field55, align 8, !dbg !312
  %struct.i6456 = ptrtoint ptr %struct50 to i64, !dbg !312
  ret i64 %struct.i6456, !dbg !312

else48:                                           ; preds = %merge36
  br label %merge49, !dbg !312

merge49:                                          ; preds = %else48
  %call57 = call i64 @slice(i64 %call41, i64 0, i64 %call42), !dbg !313
  %key = alloca i64, align 8, !dbg !313
  store i64 %call57, ptr %key, align 8, !dbg !313
    #dbg_declare(ptr %key, !279, !DIExpression(), !314)
  %add58 = add i64 %call42, 1, !dbg !315
  %call59 = call i64 @len(i64 %call41), !dbg !315
  %call60 = call i64 @slice(i64 %call41, i64 %add58, i64 %call59), !dbg !315
  %value = alloca i64, align 8, !dbg !315
  store i64 %call60, ptr %value, align 8, !dbg !315
    #dbg_declare(ptr %value, !280, !DIExpression(), !316)
  %streq61 = call i64 @str_eq(i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !315
  %cond62 = trunc i64 %streq61 to i1, !dbg !315
  br i1 %cond62, label %then63, label %else64, !dbg !315

then63:                                           ; preds = %merge49
  store i64 %call60, ptr %size_str, align 8, !dbg !317, !tbaa !8
  store i64 1, ptr %have_size, align 8, !dbg !318, !tbaa !8
  br label %merge65, !dbg !318

else64:                                           ; preds = %merge49
  br label %merge65, !dbg !318

merge65:                                          ; preds = %else64, %then63
  %ifval66 = phi i64 [ 1, %then63 ], [ 0, %else64 ], !dbg !318
  %add67 = add i64 %call31, 1, !dbg !305
  store i64 %add67, ptr %pos, align 8, !dbg !305, !tbaa !8
  br label %while.cond, !dbg !305

then70:                                           ; preds = %while.end
  %struct73 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !319
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct73, i32 0, i32 0, !dbg !319
  store i64 0, ptr %field74, align 8, !dbg !319
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct73, i32 0, i32 1, !dbg !319
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), ptr %field75, align 8, !dbg !319
  %call76 = call i64 @wire_empty_response(), !dbg !319
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct73, i32 0, i32 2, !dbg !319
  store i64 %call76, ptr %field77, align 8, !dbg !319
  %struct.i6478 = ptrtoint ptr %struct73 to i64, !dbg !319
  ret i64 %struct.i6478, !dbg !319

else71:                                           ; preds = %while.end
  br label %merge72, !dbg !319

merge72:                                          ; preds = %else71
  %size_str79 = load i64, ptr %size_str, align 8, !dbg !319, !tbaa !8
  %call80 = call i64 @wire_is_decimal(i64 %size_str79), !dbg !319
  %not.cmp81 = icmp eq i64 %call80, 0, !dbg !319
  %not82 = zext i1 %not.cmp81 to i64, !dbg !319
  %cond83 = trunc i64 %not82 to i1, !dbg !319
  br i1 %cond83, label %then84, label %else85, !dbg !319

then84:                                           ; preds = %merge72
  %struct87 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !320
  %field88 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 0, !dbg !320
  store i64 0, ptr %field88, align 8, !dbg !320
  %size_str89 = load i64, ptr %size_str, align 8, !dbg !320, !tbaa !8
  %call90 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 %size_str89), !dbg !320
  %field91 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 1, !dbg !320
  store i64 %call90, ptr %field91, align 8, !dbg !320
  %call92 = call i64 @wire_empty_response(), !dbg !320
  %field93 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 2, !dbg !320
  store i64 %call92, ptr %field93, align 8, !dbg !320
  %struct.i6494 = ptrtoint ptr %struct87 to i64, !dbg !320
  ret i64 %struct.i6494, !dbg !320

else85:                                           ; preds = %merge72
  br label %merge86, !dbg !320

merge86:                                          ; preds = %else85
  %size_str95 = load i64, ptr %size_str, align 8, !dbg !321, !tbaa !8
  %call96 = call i64 @wire_parse_decimal(i64 %size_str95), !dbg !321
  %declared_size = alloca i64, align 8, !dbg !321
  store i64 %call96, ptr %declared_size, align 8, !dbg !321
    #dbg_declare(ptr %declared_size, !281, !DIExpression(), !322)
  %lt97 = icmp slt i64 %call96, 0, !dbg !321
  %lt.i6498 = zext i1 %lt97 to i64, !dbg !321
  %cond99 = trunc i64 %lt.i6498 to i1, !dbg !321
  br i1 %cond99, label %then100, label %else101, !dbg !321

then100:                                          ; preds = %merge86
  %struct103 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !323
  %field104 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct103, i32 0, i32 0, !dbg !323
  store i64 0, ptr %field104, align 8, !dbg !323
  %size_str105 = load i64, ptr %size_str, align 8, !dbg !323, !tbaa !8
  %call106 = call i64 @wcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 %size_str105), !dbg !323
  %field107 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct103, i32 0, i32 1, !dbg !323
  store i64 %call106, ptr %field107, align 8, !dbg !323
  %call108 = call i64 @wire_empty_response(), !dbg !323
  %field109 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct103, i32 0, i32 2, !dbg !323
  store i64 %call108, ptr %field109, align 8, !dbg !323
  %struct.i64110 = ptrtoint ptr %struct103 to i64, !dbg !323
  ret i64 %struct.i64110, !dbg !323

else101:                                          ; preds = %merge86
  br label %merge102, !dbg !323

merge102:                                         ; preds = %else101
  %buf111 = load i64, ptr %buf, align 8, !dbg !324, !tbaa !8
  %call112 = call i64 @len(i64 %buf111), !dbg !324
  %sub113 = sub i64 %call112, %call, !dbg !324
  %available_body = alloca i64, align 8, !dbg !324
  store i64 %sub113, ptr %available_body, align 8, !dbg !324
    #dbg_declare(ptr %available_body, !282, !DIExpression(), !325)
  %lt114 = icmp slt i64 %sub113, %call96, !dbg !324
  %lt.i64115 = zext i1 %lt114 to i64, !dbg !324
  %cond116 = trunc i64 %lt.i64115 to i1, !dbg !324
  br i1 %cond116, label %then117, label %else118, !dbg !324

then117:                                          ; preds = %merge102
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !326
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !326
  store i64 0, ptr %field121, align 8, !dbg !326
  %field122 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !326
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), ptr %field122, align 8, !dbg !326
  %struct123 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !326
  %verb_ok_flag124 = load i64, ptr %verb_ok_flag, align 8, !dbg !326, !tbaa !8
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct123, i32 0, i32 0, !dbg !326
  store i64 %verb_ok_flag124, ptr %field125, align 8, !dbg !326
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct123, i32 0, i32 1, !dbg !326
  store i64 %call96, ptr %field126, align 8, !dbg !326
  %field127 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct123, i32 0, i32 2, !dbg !326
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %field127, align 8, !dbg !326
  %struct.i64128 = ptrtoint ptr %struct123 to i64, !dbg !326
  %field129 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !326
  store i64 %struct.i64128, ptr %field129, align 8, !dbg !326
  %struct.i64130 = ptrtoint ptr %struct120 to i64, !dbg !326
  ret i64 %struct.i64130, !dbg !326

else118:                                          ; preds = %merge102
  br label %merge119, !dbg !326

merge119:                                         ; preds = %else118
  %buf131 = load i64, ptr %buf, align 8, !dbg !327, !tbaa !8
  %add132 = add i64 %call, %call96, !dbg !327
  %call133 = call i64 @slice(i64 %buf131, i64 %call, i64 %add132), !dbg !327
  %body = alloca i64, align 8, !dbg !327
  store i64 %call133, ptr %body, align 8, !dbg !327
    #dbg_declare(ptr %body, !283, !DIExpression(), !328)
  %struct134 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !329
  %field135 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct134, i32 0, i32 0, !dbg !329
  store i64 1, ptr %field135, align 8, !dbg !329
  %field136 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct134, i32 0, i32 1, !dbg !329
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), ptr %field136, align 8, !dbg !329
  %struct137 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !329
  %verb_ok_flag138 = load i64, ptr %verb_ok_flag, align 8, !dbg !329, !tbaa !8
  %field139 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct137, i32 0, i32 0, !dbg !329
  store i64 %verb_ok_flag138, ptr %field139, align 8, !dbg !329
  %field140 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct137, i32 0, i32 1, !dbg !329
  store i64 %call96, ptr %field140, align 8, !dbg !329
  %field141 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct137, i32 0, i32 2, !dbg !329
  store i64 %call133, ptr %field141, align 8, !dbg !329
  %struct.i64142 = ptrtoint ptr %struct137 to i64, !dbg !329
  %field143 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct134, i32 0, i32 2, !dbg !329
  store i64 %struct.i64142, ptr %field143, align 8, !dbg !329
  %struct.i64144 = ptrtoint ptr %struct134 to i64, !dbg !329
  ret i64 %struct.i64144, !dbg !329
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/worker/wire.vl", directory: ".")
!2 = distinct !DISubprogram(name: "wire_max_source_bytes", linkageName: "wire_max_source_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 65, column: 38, scope: !2)
!6 = distinct !DISubprogram(name: "wire_request_op", linkageName: "wire_request_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 71, column: 50, scope: !6)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = distinct !DISubprogram(name: "wire_request_unit", linkageName: "wire_request_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 72, column: 52, scope: !12)
!14 = distinct !DISubprogram(name: "wire_request_source", linkageName: "wire_request_source", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 73, column: 54, scope: !14)
!16 = distinct !DISubprogram(name: "wire_request_size", linkageName: "wire_request_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 74, column: 49, scope: !16)
!18 = distinct !DISubprogram(name: "wire_request_body", linkageName: "wire_request_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 75, column: 52, scope: !18)
!20 = distinct !DISubprogram(name: "wire_parse_ok", linkageName: "wire_parse_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 77, column: 50, scope: !20)
!22 = distinct !DISubprogram(name: "wire_parse_error_msg", linkageName: "wire_parse_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 78, column: 59, scope: !22)
!24 = distinct !DISubprogram(name: "wire_parse_request_get", linkageName: "wire_parse_request_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 79, column: 66, scope: !24)
!26 = distinct !DISubprogram(name: "wire_response_ok", linkageName: "wire_response_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 81, column: 50, scope: !26)
!28 = distinct !DISubprogram(name: "wire_response_size", linkageName: "wire_response_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 82, column: 51, scope: !28)
!30 = distinct !DISubprogram(name: "wire_response_body", linkageName: "wire_response_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 83, column: 54, scope: !30)
!32 = distinct !DISubprogram(name: "wire_response_parse_ok", linkageName: "wire_response_parse_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 91, column: 67, scope: !32)
!34 = distinct !DISubprogram(name: "wire_response_parse_error_msg", linkageName: "wire_response_parse_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 92, column: 76, scope: !34)
!36 = distinct !DISubprogram(name: "wire_response_parse_get", linkageName: "wire_response_parse_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 93, column: 76, scope: !36)
!38 = distinct !DISubprogram(name: "wcat2", linkageName: "wcat2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 99, column: 41, scope: !38)
!40 = distinct !DISubprogram(name: "wcat3", linkageName: "wcat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 102, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "wcat5", linkageName: "wcat5", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !46, !47}
!44 = !DILocalVariable(name: "ab", scope: !42, file: !1, line: 106, type: !45)
!45 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!46 = !DILocalVariable(name: "abc", scope: !42, file: !1, line: 107, type: !45)
!47 = !DILocalVariable(name: "de", scope: !42, file: !1, line: 108, type: !45)
!48 = !DILocation(line: 106, column: 5, scope: !42)
!49 = !DILocation(line: 106, scope: !42)
!50 = !DILocation(line: 107, column: 5, scope: !42)
!51 = !DILocation(line: 107, scope: !42)
!52 = !DILocation(line: 108, column: 5, scope: !42)
!53 = !DILocation(line: 108, scope: !42)
!54 = !DILocation(line: 109, column: 5, scope: !42)
!55 = distinct !DISubprogram(name: "wire_empty_request", linkageName: "wire_empty_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 113, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "wire_is_decimal", linkageName: "wire_is_decimal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59, !60, !61}
!59 = !DILocalVariable(name: "n", scope: !57, file: !1, line: 117, type: !45)
!60 = !DILocalVariable(name: "i", scope: !57, file: !1, line: 119, type: !45)
!61 = !DILocalVariable(name: "c", scope: !57, file: !1, line: 121, type: !45)
!62 = !DILocation(line: 117, column: 5, scope: !57)
!63 = !DILocation(line: 117, scope: !57)
!64 = !DILocation(line: 118, column: 17, scope: !57)
!65 = !DILocation(line: 119, column: 5, scope: !57)
!66 = !DILocation(line: 119, scope: !57)
!67 = !DILocation(line: 120, column: 5, scope: !57)
!68 = !DILocation(line: 121, column: 9, scope: !57)
!69 = !DILocation(line: 121, scope: !57)
!70 = !DILocation(line: 126, column: 5, scope: !57)
!71 = !DILocation(line: 122, column: 21, scope: !57)
!72 = !DILocation(line: 123, column: 21, scope: !57)
!73 = !DILocation(line: 124, column: 11, scope: !57)
!74 = distinct !DISubprogram(name: "wire_parse_decimal", linkageName: "wire_parse_decimal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78}
!76 = !DILocalVariable(name: "v", scope: !74, file: !1, line: 130, type: !45)
!77 = !DILocalVariable(name: "n", scope: !74, file: !1, line: 131, type: !45)
!78 = !DILocalVariable(name: "i", scope: !74, file: !1, line: 132, type: !45)
!79 = !DILocation(line: 130, column: 5, scope: !74)
!80 = !DILocation(line: 130, scope: !74)
!81 = !DILocation(line: 131, column: 5, scope: !74)
!82 = !DILocation(line: 131, scope: !74)
!83 = !DILocation(line: 132, column: 5, scope: !74)
!84 = !DILocation(line: 132, scope: !74)
!85 = !DILocation(line: 133, column: 5, scope: !74)
!86 = !DILocation(line: 134, column: 11, scope: !74)
!87 = !DILocation(line: 135, column: 11, scope: !74)
!88 = !DILocation(line: 137, column: 5, scope: !74)
!89 = distinct !DISubprogram(name: "wire_find_header_end", linkageName: "wire_find_header_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92, !93}
!91 = !DILocalVariable(name: "n", scope: !89, file: !1, line: 148, type: !45)
!92 = !DILocalVariable(name: "i", scope: !89, file: !1, line: 150, type: !45)
!93 = !DILocalVariable(name: "limit", scope: !89, file: !1, line: 151, type: !45)
!94 = !DILocation(line: 148, column: 5, scope: !89)
!95 = !DILocation(line: 148, scope: !89)
!96 = !DILocation(line: 149, column: 16, scope: !89)
!97 = !DILocation(line: 150, column: 5, scope: !89)
!98 = !DILocation(line: 150, scope: !89)
!99 = !DILocation(line: 151, column: 5, scope: !89)
!100 = !DILocation(line: 151, scope: !89)
!101 = !DILocation(line: 152, column: 5, scope: !89)
!102 = !DILocation(line: 158, column: 5, scope: !89)
!103 = !DILocation(line: 154, column: 35, scope: !89)
!104 = !DILocation(line: 156, column: 11, scope: !89)
!105 = distinct !DISubprogram(name: "wire_encode_request", linkageName: "wire_encode_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108}
!107 = !DILocalVariable(name: "size_str", scope: !105, file: !1, line: 173, type: !45)
!108 = !DILocalVariable(name: "s", scope: !105, file: !1, line: 174, type: !45)
!109 = !DILocation(line: 171, column: 9, scope: !105)
!110 = !DILocation(line: 173, column: 5, scope: !105)
!111 = !DILocation(line: 173, scope: !105)
!112 = !DILocation(line: 174, column: 5, scope: !105)
!113 = !DILocation(line: 174, scope: !105)
!114 = !DILocation(line: 175, column: 7, scope: !105)
!115 = !DILocation(line: 176, column: 7, scope: !105)
!116 = !DILocation(line: 177, column: 7, scope: !105)
!117 = !DILocation(line: 178, column: 7, scope: !105)
!118 = !DILocation(line: 179, column: 7, scope: !105)
!119 = !DILocation(line: 180, column: 7, scope: !105)
!120 = !DILocation(line: 181, column: 7, scope: !105)
!121 = !DILocation(line: 182, column: 5, scope: !105)
!122 = distinct !DISubprogram(name: "wire_encode_response", linkageName: "wire_encode_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126}
!124 = !DILocalVariable(name: "verb", scope: !122, file: !1, line: 186, type: !45)
!125 = !DILocalVariable(name: "size_str", scope: !122, file: !1, line: 188, type: !45)
!126 = !DILocalVariable(name: "s", scope: !122, file: !1, line: 189, type: !45)
!127 = !DILocation(line: 186, column: 5, scope: !122)
!128 = !DILocation(line: 186, scope: !122)
!129 = !DILocation(line: 187, column: 23, scope: !122)
!130 = !DILocation(line: 188, column: 5, scope: !122)
!131 = !DILocation(line: 188, scope: !122)
!132 = !DILocation(line: 189, column: 5, scope: !122)
!133 = !DILocation(line: 189, scope: !122)
!134 = !DILocation(line: 190, column: 7, scope: !122)
!135 = !DILocation(line: 191, column: 7, scope: !122)
!136 = !DILocation(line: 192, column: 7, scope: !122)
!137 = !DILocation(line: 193, column: 5, scope: !122)
!138 = distinct !DISubprogram(name: "wire_make_err_response", linkageName: "wire_make_err_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 197, column: 5, scope: !138)
!140 = distinct !DISubprogram(name: "wire_make_ok_response", linkageName: "wire_make_ok_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 201, column: 5, scope: !140)
!142 = distinct !DISubprogram(name: "wire_make_ping_request", linkageName: "wire_make_ping_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 205, column: 5, scope: !142)
!144 = distinct !DISubprogram(name: "wire_encode_ping_request", linkageName: "wire_encode_ping_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 209, column: 5, scope: !144)
!146 = distinct !DISubprogram(name: "wire_next_line", linkageName: "wire_next_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149}
!148 = !DILocalVariable(name: "i", scope: !146, file: !1, line: 219, type: !45)
!149 = !DILocalVariable(name: "limit", scope: !146, file: !1, line: 220, type: !45)
!150 = !DILocation(line: 219, column: 5, scope: !146)
!151 = !DILocation(line: 219, scope: !146)
!152 = !DILocation(line: 220, column: 5, scope: !146)
!153 = !DILocation(line: 220, scope: !146)
!154 = !DILocation(line: 221, column: 5, scope: !146)
!155 = !DILocation(line: 226, column: 5, scope: !146)
!156 = !DILocation(line: 222, column: 27, scope: !146)
!157 = !DILocation(line: 223, column: 11, scope: !146)
!158 = distinct !DISubprogram(name: "wire_split_kv", linkageName: "wire_split_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161}
!160 = !DILocalVariable(name: "n", scope: !158, file: !1, line: 231, type: !45)
!161 = !DILocalVariable(name: "i", scope: !158, file: !1, line: 232, type: !45)
!162 = !DILocation(line: 231, column: 5, scope: !158)
!163 = !DILocation(line: 231, scope: !158)
!164 = !DILocation(line: 232, column: 5, scope: !158)
!165 = !DILocation(line: 232, scope: !158)
!166 = !DILocation(line: 233, column: 5, scope: !158)
!167 = !DILocation(line: 237, column: 5, scope: !158)
!168 = !DILocation(line: 234, column: 28, scope: !158)
!169 = !DILocation(line: 235, column: 11, scope: !158)
!170 = distinct !DISubprogram(name: "wire_parse_request", linkageName: "wire_parse_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193}
!172 = !DILocalVariable(name: "header_end", scope: !170, file: !1, line: 254, type: !45)
!173 = !DILocalVariable(name: "verb_eol", scope: !170, file: !1, line: 264, type: !45)
!174 = !DILocalVariable(name: "verb", scope: !170, file: !1, line: 265, type: !45)
!175 = !DILocalVariable(name: "unit", scope: !170, file: !1, line: 274, type: !45)
!176 = !DILocalVariable(name: "source", scope: !170, file: !1, line: 275, type: !45)
!177 = !DILocalVariable(name: "size_str", scope: !170, file: !1, line: 276, type: !45)
!178 = !DILocalVariable(name: "have_unit", scope: !170, file: !1, line: 277, type: !45)
!179 = !DILocalVariable(name: "have_source", scope: !170, file: !1, line: 278, type: !45)
!180 = !DILocalVariable(name: "have_size", scope: !170, file: !1, line: 279, type: !45)
!181 = !DILocalVariable(name: "pos", scope: !170, file: !1, line: 284, type: !45)
!182 = !DILocalVariable(name: "eol", scope: !170, file: !1, line: 286, type: !45)
!183 = !DILocalVariable(name: "line", scope: !170, file: !1, line: 293, type: !45)
!184 = !DILocalVariable(name: "eq", scope: !170, file: !1, line: 294, type: !45)
!185 = !DILocalVariable(name: "key", scope: !170, file: !1, line: 302, type: !45)
!186 = !DILocalVariable(name: "value", scope: !170, file: !1, line: 303, type: !45)
!187 = !DILocalVariable(name: "ping_size", scope: !170, file: !1, line: 342, type: !45)
!188 = !DILocalVariable(name: "ping_body_avail", scope: !170, file: !1, line: 351, type: !45)
!189 = !DILocalVariable(name: "declared_size", scope: !170, file: !1, line: 401, type: !45)
!190 = !DILocalVariable(name: "max_bytes", scope: !170, file: !1, line: 409, type: !45)
!191 = !DILocalVariable(name: "msg", scope: !170, file: !1, line: 411, type: !45)
!192 = !DILocalVariable(name: "available_body", scope: !170, file: !1, line: 419, type: !45)
!193 = !DILocalVariable(name: "body", scope: !170, file: !1, line: 436, type: !45)
!194 = !DILocation(line: 254, column: 5, scope: !170)
!195 = !DILocation(line: 254, scope: !170)
!196 = !DILocation(line: 256, column: 9, scope: !170)
!197 = !DILocation(line: 264, column: 5, scope: !170)
!198 = !DILocation(line: 264, scope: !170)
!199 = !DILocation(line: 265, column: 5, scope: !170)
!200 = !DILocation(line: 265, scope: !170)
!201 = !DILocation(line: 267, column: 9, scope: !170)
!202 = !DILocation(line: 274, column: 5, scope: !170)
!203 = !DILocation(line: 274, scope: !170)
!204 = !DILocation(line: 275, column: 5, scope: !170)
!205 = !DILocation(line: 275, scope: !170)
!206 = !DILocation(line: 276, column: 5, scope: !170)
!207 = !DILocation(line: 276, scope: !170)
!208 = !DILocation(line: 277, column: 5, scope: !170)
!209 = !DILocation(line: 277, scope: !170)
!210 = !DILocation(line: 278, column: 5, scope: !170)
!211 = !DILocation(line: 278, scope: !170)
!212 = !DILocation(line: 279, column: 5, scope: !170)
!213 = !DILocation(line: 279, scope: !170)
!214 = !DILocation(line: 284, column: 5, scope: !170)
!215 = !DILocation(line: 284, scope: !170)
!216 = !DILocation(line: 285, column: 5, scope: !170)
!217 = !DILocation(line: 286, column: 9, scope: !170)
!218 = !DILocation(line: 286, scope: !170)
!219 = !DILocation(line: 315, column: 13, scope: !170)
!220 = !DILocation(line: 290, column: 17, scope: !170)
!221 = !DILocation(line: 291, column: 13, scope: !170)
!222 = !DILocation(line: 293, column: 9, scope: !170)
!223 = !DILocation(line: 293, scope: !170)
!224 = !DILocation(line: 294, column: 9, scope: !170)
!225 = !DILocation(line: 294, scope: !170)
!226 = !DILocation(line: 296, column: 13, scope: !170)
!227 = !DILocation(line: 302, column: 9, scope: !170)
!228 = !DILocation(line: 302, scope: !170)
!229 = !DILocation(line: 303, column: 9, scope: !170)
!230 = !DILocation(line: 303, scope: !170)
!231 = !DILocation(line: 305, column: 18, scope: !170)
!232 = !DILocation(line: 306, column: 23, scope: !170)
!233 = !DILocation(line: 312, column: 23, scope: !170)
!234 = !DILocation(line: 308, column: 20, scope: !170)
!235 = !DILocation(line: 309, column: 25, scope: !170)
!236 = !DILocation(line: 311, column: 22, scope: !170)
!237 = !DILocation(line: 359, column: 9, scope: !170)
!238 = !DILocation(line: 321, column: 13, scope: !170)
!239 = !DILocation(line: 328, column: 13, scope: !170)
!240 = !DILocation(line: 344, column: 17, scope: !170)
!241 = !DILocation(line: 351, column: 9, scope: !170)
!242 = !DILocation(line: 351, scope: !170)
!243 = !DILocation(line: 336, column: 17, scope: !170)
!244 = !DILocation(line: 342, column: 13, scope: !170)
!245 = !DILocation(line: 342, scope: !170)
!246 = !DILocation(line: 353, column: 13, scope: !170)
!247 = !DILocation(line: 373, column: 9, scope: !170)
!248 = !DILocation(line: 380, column: 9, scope: !170)
!249 = !DILocation(line: 387, column: 9, scope: !170)
!250 = !DILocation(line: 395, column: 9, scope: !170)
!251 = !DILocation(line: 401, column: 5, scope: !170)
!252 = !DILocation(line: 401, scope: !170)
!253 = !DILocation(line: 403, column: 9, scope: !170)
!254 = !DILocation(line: 409, column: 5, scope: !170)
!255 = !DILocation(line: 409, scope: !170)
!256 = !DILocation(line: 411, column: 9, scope: !170)
!257 = !DILocation(line: 411, scope: !170)
!258 = !DILocation(line: 412, column: 9, scope: !170)
!259 = !DILocation(line: 419, column: 5, scope: !170)
!260 = !DILocation(line: 419, scope: !170)
!261 = !DILocation(line: 423, column: 9, scope: !170)
!262 = !DILocation(line: 436, column: 5, scope: !170)
!263 = !DILocation(line: 436, scope: !170)
!264 = !DILocation(line: 437, column: 5, scope: !170)
!265 = distinct !DISubprogram(name: "wire_empty_response", linkageName: "wire_empty_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!266 = !DILocation(line: 462, column: 5, scope: !265)
!267 = distinct !DISubprogram(name: "wire_parse_response", linkageName: "wire_parse_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !268)
!268 = !{!269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283}
!269 = !DILocalVariable(name: "header_end", scope: !267, file: !1, line: 466, type: !45)
!270 = !DILocalVariable(name: "verb_eol", scope: !267, file: !1, line: 475, type: !45)
!271 = !DILocalVariable(name: "verb", scope: !267, file: !1, line: 476, type: !45)
!272 = !DILocalVariable(name: "verb_ok_flag", scope: !267, file: !1, line: 477, type: !45)
!273 = !DILocalVariable(name: "size_str", scope: !267, file: !1, line: 490, type: !45)
!274 = !DILocalVariable(name: "have_size", scope: !267, file: !1, line: 491, type: !45)
!275 = !DILocalVariable(name: "pos", scope: !267, file: !1, line: 492, type: !45)
!276 = !DILocalVariable(name: "eol", scope: !267, file: !1, line: 494, type: !45)
!277 = !DILocalVariable(name: "line", scope: !267, file: !1, line: 499, type: !45)
!278 = !DILocalVariable(name: "eq", scope: !267, file: !1, line: 500, type: !45)
!279 = !DILocalVariable(name: "key", scope: !267, file: !1, line: 508, type: !45)
!280 = !DILocalVariable(name: "value", scope: !267, file: !1, line: 509, type: !45)
!281 = !DILocalVariable(name: "declared_size", scope: !267, file: !1, line: 531, type: !45)
!282 = !DILocalVariable(name: "available_body", scope: !267, file: !1, line: 540, type: !45)
!283 = !DILocalVariable(name: "body", scope: !267, file: !1, line: 553, type: !45)
!284 = !DILocation(line: 466, column: 5, scope: !267)
!285 = !DILocation(line: 466, scope: !267)
!286 = !DILocation(line: 468, column: 9, scope: !267)
!287 = !DILocation(line: 475, column: 5, scope: !267)
!288 = !DILocation(line: 475, scope: !267)
!289 = !DILocation(line: 476, column: 5, scope: !267)
!290 = !DILocation(line: 476, scope: !267)
!291 = !DILocation(line: 477, column: 5, scope: !267)
!292 = !DILocation(line: 477, scope: !267)
!293 = !DILocation(line: 479, column: 22, scope: !267)
!294 = !DILocation(line: 483, column: 9, scope: !267)
!295 = !DILocation(line: 490, column: 5, scope: !267)
!296 = !DILocation(line: 490, scope: !267)
!297 = !DILocation(line: 491, column: 5, scope: !267)
!298 = !DILocation(line: 491, scope: !267)
!299 = !DILocation(line: 492, column: 5, scope: !267)
!300 = !DILocation(line: 492, scope: !267)
!301 = !DILocation(line: 493, column: 5, scope: !267)
!302 = !DILocation(line: 481, column: 22, scope: !267)
!303 = !DILocation(line: 494, column: 9, scope: !267)
!304 = !DILocation(line: 494, scope: !267)
!305 = !DILocation(line: 514, column: 13, scope: !267)
!306 = !DILocation(line: 496, column: 17, scope: !267)
!307 = !DILocation(line: 497, column: 13, scope: !267)
!308 = !DILocation(line: 499, column: 9, scope: !267)
!309 = !DILocation(line: 499, scope: !267)
!310 = !DILocation(line: 500, column: 9, scope: !267)
!311 = !DILocation(line: 500, scope: !267)
!312 = !DILocation(line: 502, column: 13, scope: !267)
!313 = !DILocation(line: 508, column: 9, scope: !267)
!314 = !DILocation(line: 508, scope: !267)
!315 = !DILocation(line: 509, column: 9, scope: !267)
!316 = !DILocation(line: 509, scope: !267)
!317 = !DILocation(line: 511, column: 22, scope: !267)
!318 = !DILocation(line: 512, column: 23, scope: !267)
!319 = !DILocation(line: 518, column: 9, scope: !267)
!320 = !DILocation(line: 525, column: 9, scope: !267)
!321 = !DILocation(line: 531, column: 5, scope: !267)
!322 = !DILocation(line: 531, scope: !267)
!323 = !DILocation(line: 533, column: 9, scope: !267)
!324 = !DILocation(line: 540, column: 5, scope: !267)
!325 = !DILocation(line: 540, scope: !267)
!326 = !DILocation(line: 542, column: 9, scope: !267)
!327 = !DILocation(line: 553, column: 5, scope: !267)
!328 = !DILocation(line: 553, scope: !267)
!329 = !DILocation(line: 554, column: 5, scope: !267)

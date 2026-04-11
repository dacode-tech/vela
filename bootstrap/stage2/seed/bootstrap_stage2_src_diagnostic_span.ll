; ModuleID = 'bootstrap/stage2/src/diagnostic/span.vl'
source_filename = "bootstrap/stage2/src/diagnostic/span.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define i64 @Span.__field_get_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %file = load i64, ptr %f.ptr, align 8
  ret i64 %file
}

define i64 @Span.__field_set_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_start_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %start_line = load i64, ptr %f.ptr, align 8
  ret i64 %start_line
}

define i64 @Span.__field_set_start_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_start_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %start_col = load i64, ptr %f.ptr, align 8
  ret i64 %start_col
}

define i64 @Span.__field_set_start_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_start_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %start_offset = load i64, ptr %f.ptr, align 8
  ret i64 %start_offset
}

define i64 @Span.__field_set_start_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_end_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %end_line = load i64, ptr %f.ptr, align 8
  ret i64 %end_line
}

define i64 @Span.__field_set_end_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_end_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %end_col = load i64, ptr %f.ptr, align 8
  ret i64 %end_col
}

define i64 @Span.__field_set_end_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_end_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %end_offset = load i64, ptr %f.ptr, align 8
  ret i64 %end_offset
}

define i64 @Span.__field_set_end_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Span.from_pos(i64 %0) !dbg !2 {
entry:
  %pos = alloca i64, align 8
  store i64 %0, ptr %pos, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %pos1 = load i64, ptr %pos, align 8, !dbg !5
  %xm.ptr = inttoptr i64 %pos1 to ptr, !dbg !5
  %fget = call i64 @Pos.__field_get_file(ptr %xm.ptr), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %fget, ptr %field, align 8, !dbg !5
  %pos2 = load i64, ptr %pos, align 8, !dbg !5
  %xm.ptr3 = inttoptr i64 %pos2 to ptr, !dbg !5
  %fget4 = call i64 @Pos.__field_get_line(ptr %xm.ptr3), !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %fget4, ptr %field5, align 8, !dbg !5
  %pos6 = load i64, ptr %pos, align 8, !dbg !5
  %xm.ptr7 = inttoptr i64 %pos6 to ptr, !dbg !5
  %fget8 = call i64 @Pos.__field_get_col(ptr %xm.ptr7), !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %fget8, ptr %field9, align 8, !dbg !5
  %pos10 = load i64, ptr %pos, align 8, !dbg !5
  %xm.ptr11 = inttoptr i64 %pos10 to ptr, !dbg !5
  %fget12 = call i64 @Pos.__field_get_offset(ptr %xm.ptr11), !dbg !5
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %fget12, ptr %field13, align 8, !dbg !5
  %pos14 = load i64, ptr %pos, align 8, !dbg !5
  %xm.ptr15 = inttoptr i64 %pos14 to ptr, !dbg !5
  %fget16 = call i64 @Pos.__field_get_line(ptr %xm.ptr15), !dbg !5
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %fget16, ptr %field17, align 8, !dbg !5
  %pos18 = load i64, ptr %pos, align 8, !dbg !5
  %xm.ptr19 = inttoptr i64 %pos18 to ptr, !dbg !5
  %fget20 = call i64 @Pos.__field_get_col(ptr %xm.ptr19), !dbg !5
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 %fget20, ptr %field21, align 8, !dbg !5
  %pos22 = load i64, ptr %pos, align 8, !dbg !5
  %xm.ptr23 = inttoptr i64 %pos22 to ptr, !dbg !5
  %fget24 = call i64 @Pos.__field_get_offset(ptr %xm.ptr23), !dbg !5
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 %fget24, ptr %field25, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @Pos.__field_get_file(i64)

declare i64 @Pos.__field_get_line(i64)

declare i64 @Pos.__field_get_col(i64)

declare i64 @Pos.__field_get_offset(i64)

define ptr @Span.from_positions(i64 %0, i64 %1) !dbg !6 {
entry:
  %start = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %start, align 8, !dbg !5
  %end = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %end, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %start1 = load i64, ptr %start, align 8, !dbg !7
  %xm.ptr = inttoptr i64 %start1 to ptr, !dbg !7
  %fget = call i64 @Pos.__field_get_file(ptr %xm.ptr), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %fget, ptr %field, align 8, !dbg !7
  %start2 = load i64, ptr %start, align 8, !dbg !7
  %xm.ptr3 = inttoptr i64 %start2 to ptr, !dbg !7
  %fget4 = call i64 @Pos.__field_get_line(ptr %xm.ptr3), !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 %fget4, ptr %field5, align 8, !dbg !7
  %start6 = load i64, ptr %start, align 8, !dbg !7
  %xm.ptr7 = inttoptr i64 %start6 to ptr, !dbg !7
  %fget8 = call i64 @Pos.__field_get_col(ptr %xm.ptr7), !dbg !7
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 %fget8, ptr %field9, align 8, !dbg !7
  %start10 = load i64, ptr %start, align 8, !dbg !7
  %xm.ptr11 = inttoptr i64 %start10 to ptr, !dbg !7
  %fget12 = call i64 @Pos.__field_get_offset(ptr %xm.ptr11), !dbg !7
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 %fget12, ptr %field13, align 8, !dbg !7
  %end14 = load i64, ptr %end, align 8, !dbg !7
  %xm.ptr15 = inttoptr i64 %end14 to ptr, !dbg !7
  %fget16 = call i64 @Pos.__field_get_line(ptr %xm.ptr15), !dbg !7
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 %fget16, ptr %field17, align 8, !dbg !7
  %end18 = load i64, ptr %end, align 8, !dbg !7
  %xm.ptr19 = inttoptr i64 %end18 to ptr, !dbg !7
  %fget20 = call i64 @Pos.__field_get_col(ptr %xm.ptr19), !dbg !7
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !7
  store i64 %fget20, ptr %field21, align 8, !dbg !7
  %end22 = load i64, ptr %end, align 8, !dbg !7
  %xm.ptr23 = inttoptr i64 %end22 to ptr, !dbg !7
  %fget24 = call i64 @Pos.__field_get_offset(ptr %xm.ptr23), !dbg !7
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !7
  store i64 %fget24, ptr %field25, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @Span.format(ptr %0) !dbg !8 {
entry:
  %self = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %self, align 8, !dbg !7
  %self1 = load ptr, ptr %self, align 8, !dbg !9
  %field = call i64 @Span.__field_get_file(ptr %self1), !dbg !9
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !9
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !9
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !9
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !9
  %self2 = load ptr, ptr %self, align 8, !dbg !9
  %field3 = call i64 @Span.__field_get_start_line(ptr %self2), !dbg !9
  %istr4 = call ptr @__vela_i64_to_string(i64 %field3), !dbg !9
  %istr.i645 = ptrtoint ptr %istr4 to i64, !dbg !9
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i645), !dbg !9
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !9
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !9
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !9
  %self10 = load ptr, ptr %self, align 8, !dbg !9
  %field11 = call i64 @Span.__field_get_start_col(ptr %self10), !dbg !9
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !9
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !9
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !9
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !9
  %ret.ptr = inttoptr i64 %concat.i6415 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @Span.unknown() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 0, ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 0, ptr %field2, align 8, !dbg !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 0, ptr %field3, align 8, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 0, ptr %field4, align 8, !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 0, ptr %field5, align 8, !dbg !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !11
  store i64 0, ptr %field6, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

define i64 @Span.start_pos(ptr %0) !dbg !12 {
entry:
  %self = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %self, align 8, !dbg !11
  %self1 = load ptr, ptr %self, align 8, !dbg !13
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !13
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %file = load i64, ptr %field, align 8, !dbg !13
  %self2 = load ptr, ptr %self, align 8, !dbg !13
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !13
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !13
  %start_line = load i64, ptr %field5, align 8, !dbg !13
  %self6 = load ptr, ptr %self, align 8, !dbg !13
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !13
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !13
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !13
  %start_col = load i64, ptr %field9, align 8, !dbg !13
  %self10 = load ptr, ptr %self, align 8, !dbg !13
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !13
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !13
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !13
  %start_offset = load i64, ptr %field13, align 8, !dbg !13
  %call = call i64 @Pos.new(i64 %file, i64 %start_line, i64 %start_col, i64 %start_offset), !dbg !13
  ret i64 %call, !dbg !13
}

declare i64 @Pos.new(i64, i64, i64, i64)

define i64 @Span.end_pos(ptr %0) !dbg !14 {
entry:
  %self = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %self, align 8, !dbg !13
  %self1 = load ptr, ptr %self, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %file = load i64, ptr %field, align 8, !dbg !15
  %self2 = load ptr, ptr %self, align 8, !dbg !15
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !15
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !15
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !15
  %end_line = load i64, ptr %field5, align 8, !dbg !15
  %self6 = load ptr, ptr %self, align 8, !dbg !15
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !15
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !15
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 5, !dbg !15
  %end_col = load i64, ptr %field9, align 8, !dbg !15
  %self10 = load ptr, ptr %self, align 8, !dbg !15
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !15
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !15
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 6, !dbg !15
  %end_offset = load i64, ptr %field13, align 8, !dbg !15
  %call = call i64 @Pos.new(i64 %file, i64 %end_line, i64 %end_col, i64 %end_offset), !dbg !15
  ret i64 %call, !dbg !15
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/diagnostic/span.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Span.from_pos", linkageName: "Span.from_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 18, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Span.from_positions", linkageName: "Span.from_positions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 30, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "Span.format", linkageName: "Span.format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 42, column: 9, scope: !8)
!10 = distinct !DISubprogram(name: "Span.unknown", linkageName: "Span.unknown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 46, column: 9, scope: !10)
!12 = distinct !DISubprogram(name: "Span.start_pos", linkageName: "Span.start_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 54, column: 9, scope: !12)
!14 = distinct !DISubprogram(name: "Span.end_pos", linkageName: "Span.end_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 58, column: 9, scope: !14)

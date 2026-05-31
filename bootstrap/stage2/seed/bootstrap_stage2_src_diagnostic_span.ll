; ModuleID = 'bootstrap/stage2/src/diagnostic/span.vl'
source_filename = "bootstrap/stage2/src/diagnostic/span.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define i64 @Span.__field_get_file(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %file = load i64, ptr %f.ptr, align 8
  ret i64 %file
}

define i64 @Span.__field_set_file(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_start_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %start_line = load i64, ptr %f.ptr, align 8
  ret i64 %start_line
}

define i64 @Span.__field_set_start_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_start_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %start_col = load i64, ptr %f.ptr, align 8
  ret i64 %start_col
}

define i64 @Span.__field_set_start_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_start_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %start_offset = load i64, ptr %f.ptr, align 8
  ret i64 %start_offset
}

define i64 @Span.__field_set_start_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_end_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %end_line = load i64, ptr %f.ptr, align 8
  ret i64 %end_line
}

define i64 @Span.__field_set_end_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_end_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %end_col = load i64, ptr %f.ptr, align 8
  ret i64 %end_col
}

define i64 @Span.__field_set_end_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.__field_get_end_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %end_offset = load i64, ptr %f.ptr, align 8
  ret i64 %end_offset
}

define i64 @Span.__field_set_end_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Span.from_pos(i64 %0) !dbg !2 {
entry:
  %pos = alloca i64, align 8
  store i64 %0, ptr %pos, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %pos1 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %pos1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %file = load i64, ptr %field, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %file, ptr %field2, align 8, !dbg !5
  %pos3 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %s.ptr4 = inttoptr i64 %pos3 to ptr, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !5
  %line = load i64, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %line, ptr %field6, align 8, !dbg !5
  %pos7 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %s.ptr8 = inttoptr i64 %pos7 to ptr, !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !5
  %col = load i64, ptr %field9, align 8, !dbg !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %col, ptr %field10, align 8, !dbg !5
  %pos11 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %s.ptr12 = inttoptr i64 %pos11 to ptr, !dbg !5
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !5
  %offset = load i64, ptr %field13, align 8, !dbg !5
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %offset, ptr %field14, align 8, !dbg !5
  %pos15 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %s.ptr16 = inttoptr i64 %pos15 to ptr, !dbg !5
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !5
  %line18 = load i64, ptr %field17, align 8, !dbg !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %line18, ptr %field19, align 8, !dbg !5
  %pos20 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %s.ptr21 = inttoptr i64 %pos20 to ptr, !dbg !5
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !5
  %col23 = load i64, ptr %field22, align 8, !dbg !5
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 %col23, ptr %field24, align 8, !dbg !5
  %pos25 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %s.ptr26 = inttoptr i64 %pos25 to ptr, !dbg !5
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !5
  %offset28 = load i64, ptr %field27, align 8, !dbg !5
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 %offset28, ptr %field29, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @Span.from_positions(i64 %0, i64 %1) !dbg !10 {
entry:
  %start = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %start, align 8, !dbg !5
  %end = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %end, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %start1 = load i64, ptr %start, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %start1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %file = load i64, ptr %field, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %file, ptr %field2, align 8, !dbg !11
  %start3 = load i64, ptr %start, align 8, !dbg !11, !tbaa !6
  %s.ptr4 = inttoptr i64 %start3 to ptr, !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !11
  %line = load i64, ptr %field5, align 8, !dbg !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %line, ptr %field6, align 8, !dbg !11
  %start7 = load i64, ptr %start, align 8, !dbg !11, !tbaa !6
  %s.ptr8 = inttoptr i64 %start7 to ptr, !dbg !11
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !11
  %col = load i64, ptr %field9, align 8, !dbg !11
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %col, ptr %field10, align 8, !dbg !11
  %start11 = load i64, ptr %start, align 8, !dbg !11, !tbaa !6
  %s.ptr12 = inttoptr i64 %start11 to ptr, !dbg !11
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !11
  %offset = load i64, ptr %field13, align 8, !dbg !11
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %offset, ptr %field14, align 8, !dbg !11
  %end15 = load i64, ptr %end, align 8, !dbg !11, !tbaa !6
  %s.ptr16 = inttoptr i64 %end15 to ptr, !dbg !11
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !11
  %line18 = load i64, ptr %field17, align 8, !dbg !11
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 %line18, ptr %field19, align 8, !dbg !11
  %end20 = load i64, ptr %end, align 8, !dbg !11, !tbaa !6
  %s.ptr21 = inttoptr i64 %end20 to ptr, !dbg !11
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !11
  %col23 = load i64, ptr %field22, align 8, !dbg !11
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 %col23, ptr %field24, align 8, !dbg !11
  %end25 = load i64, ptr %end, align 8, !dbg !11, !tbaa !6
  %s.ptr26 = inttoptr i64 %end25 to ptr, !dbg !11
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !11
  %offset28 = load i64, ptr %field27, align 8, !dbg !11
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !11
  store i64 %offset28, ptr %field29, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @Span.format(i64 %0) !dbg !12 {
entry:
  %self = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %self, align 8, !dbg !11
  %self1 = load i64, ptr %self, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %file = load i64, ptr %field, align 8, !dbg !13
  %concat = call i64 @__vela_string_concat(i64 %file, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !13
  %self2 = load i64, ptr %self, align 8, !dbg !13, !tbaa !6
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !13
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !13
  %start_line = load i64, ptr %field4, align 8, !dbg !13
  %istr = call i64 @__vela_i64_to_string(i64 %start_line), !dbg !13
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !13
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !13
  %self7 = load i64, ptr %self, align 8, !dbg !13, !tbaa !6
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !13
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !13
  %start_col = load i64, ptr %field9, align 8, !dbg !13
  %istr10 = call i64 @__vela_i64_to_string(i64 %start_col), !dbg !13
  %concat11 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr10), !dbg !13
  ret i64 %concat11, !dbg !13
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @Span.unknown() !dbg !14 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !15
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 0, ptr %field1, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 0, ptr %field2, align 8, !dbg !15
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 0, ptr %field3, align 8, !dbg !15
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 0, ptr %field4, align 8, !dbg !15
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !15
  store i64 0, ptr %field5, align 8, !dbg !15
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !15
  store i64 0, ptr %field6, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

define i64 @Span.start_pos(i64 %0) !dbg !16 {
entry:
  %self = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %self, align 8, !dbg !15
  %self1 = load i64, ptr %self, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %file = load i64, ptr %field, align 8, !dbg !17
  %self2 = load i64, ptr %self, align 8, !dbg !17, !tbaa !6
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !17
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !17
  %start_line = load i64, ptr %field4, align 8, !dbg !17
  %self5 = load i64, ptr %self, align 8, !dbg !17, !tbaa !6
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !17
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !17
  %start_col = load i64, ptr %field7, align 8, !dbg !17
  %self8 = load i64, ptr %self, align 8, !dbg !17, !tbaa !6
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !17
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !17
  %start_offset = load i64, ptr %field10, align 8, !dbg !17
  %call = call i64 @Pos.new(i64 %file, i64 %start_line, i64 %start_col, i64 %start_offset), !dbg !17
  ret i64 %call, !dbg !17
}

declare i64 @Pos.new(i64, i64, i64, i64)

define i64 @Span.end_pos(i64 %0) !dbg !18 {
entry:
  %self = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %self, align 8, !dbg !17
  %self1 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %file = load i64, ptr %field, align 8, !dbg !19
  %self2 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !19
  %end_line = load i64, ptr %field4, align 8, !dbg !19
  %self5 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !19
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !19
  %end_col = load i64, ptr %field7, align 8, !dbg !19
  %self8 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !19
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 6, !dbg !19
  %end_offset = load i64, ptr %field10, align 8, !dbg !19
  %call = call i64 @Pos.new(i64 %file, i64 %end_line, i64 %end_col, i64 %end_offset), !dbg !19
  ret i64 %call, !dbg !19
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/diagnostic/span.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Span.from_pos", linkageName: "Span.from_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 18, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "Span.from_positions", linkageName: "Span.from_positions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 30, column: 9, scope: !10)
!12 = distinct !DISubprogram(name: "Span.format", linkageName: "Span.format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 42, column: 9, scope: !12)
!14 = distinct !DISubprogram(name: "Span.unknown", linkageName: "Span.unknown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 46, column: 9, scope: !14)
!16 = distinct !DISubprogram(name: "Span.start_pos", linkageName: "Span.start_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 54, column: 9, scope: !16)
!18 = distinct !DISubprogram(name: "Span.end_pos", linkageName: "Span.end_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 58, column: 9, scope: !18)

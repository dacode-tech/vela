; ModuleID = 'bootstrap/stage2/src/checker/type_helpers.vl'
source_filename = "bootstrap/stage2/src/checker/type_helpers.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>

define ptr @mk_void() !dbg !2 {
entry:
  %etag = call ptr @Type.Void(), !dbg !5
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !5
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare ptr @Type.Void()

define ptr @mk_error() !dbg !6 {
entry:
  %etag = call ptr @Type.Error(), !dbg !7
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !7
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

declare ptr @Type.Error()

define ptr @mk_i8() !dbg !8 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !9
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !9
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !9
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

declare ptr @Type.Prim(i64)

declare noalias ptr @malloc(i32)

define ptr @mk_i16() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !11
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !11
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

define ptr @mk_i32() !dbg !12 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !13
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !13
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13
}

define ptr @mk_i64() !dbg !14 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !15
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !15
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15
}

define ptr @mk_u8() !dbg !16 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !17
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !17
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !17
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

define ptr @mk_u16() !dbg !18 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !19
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !19
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19
}

define ptr @mk_u32() !dbg !20 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !21
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !21
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21
}

define ptr @mk_u64() !dbg !22 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !23
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !23
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !23
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !23
  ret ptr %ret.ptr, !dbg !23
}

define ptr @mk_f32() !dbg !24 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !25
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !25
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !25
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !25
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !25
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !25
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25
}

define ptr @mk_f64() !dbg !26 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !27
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !27
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !27
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27
}

define ptr @mk_bool() !dbg !28 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !29
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !29
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !29
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29
}

define ptr @mk_string() !dbg !30 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !31
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !31
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31
}

define ptr @mk_byte() !dbg !32 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !33
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !33
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !33
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !33
  ret ptr %ret.ptr, !dbg !33
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/type_helpers.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mk_void", linkageName: "mk_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 8, column: 25, scope: !2)
!6 = distinct !DISubprogram(name: "mk_error", linkageName: "mk_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 9, column: 26, scope: !6)
!8 = distinct !DISubprogram(name: "mk_i8", linkageName: "mk_i8", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 10, column: 23, scope: !8)
!10 = distinct !DISubprogram(name: "mk_i16", linkageName: "mk_i16", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 11, column: 24, scope: !10)
!12 = distinct !DISubprogram(name: "mk_i32", linkageName: "mk_i32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 12, column: 24, scope: !12)
!14 = distinct !DISubprogram(name: "mk_i64", linkageName: "mk_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 13, column: 24, scope: !14)
!16 = distinct !DISubprogram(name: "mk_u8", linkageName: "mk_u8", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 14, column: 23, scope: !16)
!18 = distinct !DISubprogram(name: "mk_u16", linkageName: "mk_u16", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 15, column: 24, scope: !18)
!20 = distinct !DISubprogram(name: "mk_u32", linkageName: "mk_u32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 16, column: 24, scope: !20)
!22 = distinct !DISubprogram(name: "mk_u64", linkageName: "mk_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 17, column: 24, scope: !22)
!24 = distinct !DISubprogram(name: "mk_f32", linkageName: "mk_f32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 18, column: 24, scope: !24)
!26 = distinct !DISubprogram(name: "mk_f64", linkageName: "mk_f64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 19, column: 24, scope: !26)
!28 = distinct !DISubprogram(name: "mk_bool", linkageName: "mk_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 20, column: 25, scope: !28)
!30 = distinct !DISubprogram(name: "mk_string", linkageName: "mk_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 21, column: 27, scope: !30)
!32 = distinct !DISubprogram(name: "mk_byte", linkageName: "mk_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 22, column: 25, scope: !32)

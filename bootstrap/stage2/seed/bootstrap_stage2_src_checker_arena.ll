; ModuleID = 'bootstrap/stage2/src/checker/arena.vl'
source_filename = "bootstrap/stage2/src/checker/arena.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_U64 = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.2 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Arena.create\00" }>
@.vstr.3 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Arena.create\00" }>
@.vstr.4 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Arena.destroy\00" }>
@.vstr.5 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Arena.destroy\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.7 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Arena.alloc\00" }>
@.vstr.8 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Arena.alloc\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.11 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Arena.alloc_slice\00" }>
@.vstr.12 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Arena.alloc_slice\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.14 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Arena.reset\00" }>
@.vstr.15 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Arena.reset\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"method '\00" }>
@.vstr.17 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"' requires Arena receiver, got '\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"create\00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"destroy\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.22 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"alloc_slice\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"reset\00" }>
@.vstr.24 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"unknown Arena method '\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.26 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"Arena.create() does not take type arguments\00" }>
@.vstr.27 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"Arena.create() takes no arguments, got \00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.29 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"Arena.destroy() does not take type arguments\00" }>
@.vstr.30 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"Arena.destroy() takes no arguments, got \00" }>
@.vstr.31 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Arena.destroy\00" }>
@.vstr.32 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Arena.alloc\00" }>
@.vstr.33 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cannot allocate type '\00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"' in arena\00" }>
@.vstr.35 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"Arena.alloc_slice() requires 1 type argument, got \00" }>
@.vstr.36 = internal constant <{ i64, [58 x i8] }> <{ i64 57, [58 x i8] c"Arena.alloc_slice<T>(size) requires 1 size argument, got \00" }>
@.vstr.37 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cannot allocate type '\00" }>
@.vstr.38 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"' in arena\00" }>
@.vstr.39 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"Arena.alloc_slice() requires 2 arguments (type, size), got \00" }>
@.vstr.40 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cannot allocate type '\00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"' in arena\00" }>
@.vstr.42 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"Arena.alloc_slice() requires a valid type as first argument\00" }>
@.vstr.43 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"Arena.reset() does not take type arguments\00" }>
@.vstr.44 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"Arena.reset() takes no arguments, got \00" }>
@.vstr.45 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Arena.reset\00" }>
@.vstr.46 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.48 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.49 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"Arena type not registered\00" }>
@.vstr.50 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"() requires &mut Arena, got &Arena\00" }>
@.vstr.51 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"() requires exactly 1 type argument, got \00" }>
@.vstr.52 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"<T>() takes no value arguments, got \00" }>
@.vstr.53 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"() requires exactly 1 type argument, got \00" }>
@.vstr.54 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"() requires a valid type argument\00" }>

define internal i64 @make_arena_type() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call, ptr %field1, align 8, !dbg !5
  %call2 = call i64 @List.new(), !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %call2, ptr %field3, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %shl = shl i64 %struct.i64, 8, !dbg !5
  %enum = or i64 %shl, 5, !dbg !5
  ret i64 %enum, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @Checker.register_arena_type(i64 %0) !dbg !6 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %call = call i64 @make_arena_type(), !dbg !16
  %arena_type = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %arena_type, align 8, !dbg !16
    #dbg_declare(ptr %arena_type, !8, !DIExpression(), !17)
  %self1 = load i64, ptr %self, align 8, !dbg !16, !tbaa !18
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !16
  %types = load i64, ptr %field, align 8, !dbg !16
  %call2 = call i64 @Map.set(i64 %types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call), !dbg !16
  %self3 = load i64, ptr %self, align 8, !dbg !16, !tbaa !18
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !16
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !16
  %funcs = load i64, ptr %field5, align 8, !dbg !16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !16
  %call7 = call i64 @List.new(), !dbg !16
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %call7, ptr %field8, align 8, !dbg !16
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 %call, ptr %field9, align 8, !dbg !16
  %call10 = call i64 @List.new(), !dbg !16
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !16
  store i64 %call10, ptr %field11, align 8, !dbg !16
  %call12 = call i64 @List.new(), !dbg !16
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !16
  store i64 %call12, ptr %field13, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %call14 = call i64 @Map.set(i64 %funcs, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %struct.i64), !dbg !16
  %destroy_params = alloca i64, align 8, !dbg !22
  %call15 = call i64 @List.new(), !dbg !22
  store i64 %call15, ptr %destroy_params, align 8, !dbg !22, !tbaa !18
    #dbg_declare(ptr %destroy_params, !10, !DIExpression(), !23)
  %destroy_params16 = load i64, ptr %destroy_params, align 8, !dbg !22, !tbaa !18
  %struct17 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct17, i32 0, i32 0, !dbg !22
  store i64 1, ptr %field18, align 8, !dbg !22
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %struct17, i32 0, i32 1, !dbg !22
  store i64 %call, ptr %field19, align 8, !dbg !22
  %struct.i6420 = ptrtoint ptr %struct17 to i64, !dbg !22
  %shl = shl i64 %struct.i6420, 8, !dbg !22
  %enum = or i64 %shl, 2, !dbg !22
  %call21 = call i64 @List.push(i64 %destroy_params16, i64 %enum), !dbg !22
  %self22 = load i64, ptr %self, align 8, !dbg !22, !tbaa !18
  %s.ptr23 = inttoptr i64 %self22 to ptr, !dbg !22
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 4, !dbg !22
  %funcs25 = load i64, ptr %field24, align 8, !dbg !22
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field27, align 8, !dbg !22
  %destroy_params28 = load i64, ptr %destroy_params, align 8, !dbg !22, !tbaa !18
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !22
  store i64 %destroy_params28, ptr %field29, align 8, !dbg !22
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !22, !tbaa !18
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !22
  store i64 %TYPE_VOID, ptr %field30, align 8, !dbg !22
  %call31 = call i64 @List.new(), !dbg !22
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !22
  store i64 %call31, ptr %field32, align 8, !dbg !22
  %call33 = call i64 @List.new(), !dbg !22
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 4, !dbg !22
  store i64 %call33, ptr %field34, align 8, !dbg !22
  %struct.i6435 = ptrtoint ptr %struct26 to i64, !dbg !22
  %call36 = call i64 @Map.set(i64 %funcs25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %struct.i6435), !dbg !22
  %alloc_params = alloca i64, align 8, !dbg !24
  %call37 = call i64 @List.new(), !dbg !24
  store i64 %call37, ptr %alloc_params, align 8, !dbg !24, !tbaa !18
    #dbg_declare(ptr %alloc_params, !11, !DIExpression(), !25)
  %alloc_params38 = load i64, ptr %alloc_params, align 8, !dbg !24, !tbaa !18
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !24
  store i64 0, ptr %field40, align 8, !dbg !24
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !24
  store i64 %call, ptr %field41, align 8, !dbg !24
  %struct.i6442 = ptrtoint ptr %struct39 to i64, !dbg !24
  %shl43 = shl i64 %struct.i6442, 8, !dbg !24
  %enum44 = or i64 %shl43, 2, !dbg !24
  %call45 = call i64 @List.push(i64 %alloc_params38, i64 %enum44), !dbg !24
  %alloc_tparams = alloca i64, align 8, !dbg !26
  %call46 = call i64 @List.new(), !dbg !26
  store i64 %call46, ptr %alloc_tparams, align 8, !dbg !26, !tbaa !18
    #dbg_declare(ptr %alloc_tparams, !12, !DIExpression(), !27)
  %alloc_tparams47 = load i64, ptr %alloc_tparams, align 8, !dbg !26, !tbaa !18
  %call48 = call i64 @List.push(i64 %alloc_tparams47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !26
  %self49 = load i64, ptr %self, align 8, !dbg !26, !tbaa !18
  %s.ptr50 = inttoptr i64 %self49 to ptr, !dbg !26
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 4, !dbg !26
  %funcs52 = load i64, ptr %field51, align 8, !dbg !26
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !26
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field54, align 8, !dbg !26
  %alloc_params55 = load i64, ptr %alloc_params, align 8, !dbg !26, !tbaa !18
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !26
  store i64 %alloc_params55, ptr %field56, align 8, !dbg !26
  %struct57 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %struct57, i32 0, i32 0, !dbg !26
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field58, align 8, !dbg !26
  %call59 = call i64 @List.new(), !dbg !26
  %field60 = getelementptr inbounds nuw { i64, i64 }, ptr %struct57, i32 0, i32 1, !dbg !26
  store i64 %call59, ptr %field60, align 8, !dbg !26
  %struct.i6461 = ptrtoint ptr %struct57 to i64, !dbg !26
  %shl62 = shl i64 %struct.i6461, 8, !dbg !26
  %enum63 = or i64 %shl62, 9, !dbg !26
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 2, !dbg !26
  store i64 %enum63, ptr %field64, align 8, !dbg !26
  %alloc_tparams65 = load i64, ptr %alloc_tparams, align 8, !dbg !26, !tbaa !18
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 3, !dbg !26
  store i64 %alloc_tparams65, ptr %field66, align 8, !dbg !26
  %call67 = call i64 @List.new(), !dbg !26
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 4, !dbg !26
  store i64 %call67, ptr %field68, align 8, !dbg !26
  %struct.i6469 = ptrtoint ptr %struct53 to i64, !dbg !26
  %call70 = call i64 @Map.set(i64 %funcs52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %struct.i6469), !dbg !26
  %slice_params = alloca i64, align 8, !dbg !28
  %call71 = call i64 @List.new(), !dbg !28
  store i64 %call71, ptr %slice_params, align 8, !dbg !28, !tbaa !18
    #dbg_declare(ptr %slice_params, !13, !DIExpression(), !29)
  %slice_params72 = load i64, ptr %slice_params, align 8, !dbg !28, !tbaa !18
  %struct73 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field74 = getelementptr inbounds nuw { i64, i64 }, ptr %struct73, i32 0, i32 0, !dbg !28
  store i64 0, ptr %field74, align 8, !dbg !28
  %field75 = getelementptr inbounds nuw { i64, i64 }, ptr %struct73, i32 0, i32 1, !dbg !28
  store i64 %call, ptr %field75, align 8, !dbg !28
  %struct.i6476 = ptrtoint ptr %struct73 to i64, !dbg !28
  %shl77 = shl i64 %struct.i6476, 8, !dbg !28
  %enum78 = or i64 %shl77, 2, !dbg !28
  %call79 = call i64 @List.push(i64 %slice_params72, i64 %enum78), !dbg !28
  %slice_params80 = load i64, ptr %slice_params, align 8, !dbg !28, !tbaa !18
  %TYPE_U64 = load i64, ptr @TYPE_U64, align 8, !dbg !28, !tbaa !18
  %call81 = call i64 @List.push(i64 %slice_params80, i64 %TYPE_U64), !dbg !28
  %slice_tparams = alloca i64, align 8, !dbg !30
  %call82 = call i64 @List.new(), !dbg !30
  store i64 %call82, ptr %slice_tparams, align 8, !dbg !30, !tbaa !18
    #dbg_declare(ptr %slice_tparams, !14, !DIExpression(), !31)
  %slice_tparams83 = load i64, ptr %slice_tparams, align 8, !dbg !30, !tbaa !18
  %call84 = call i64 @List.push(i64 %slice_tparams83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !30
  %self85 = load i64, ptr %self, align 8, !dbg !30, !tbaa !18
  %s.ptr86 = inttoptr i64 %self85 to ptr, !dbg !30
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 4, !dbg !30
  %funcs88 = load i64, ptr %field87, align 8, !dbg !30
  %struct89 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 0, !dbg !30
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field90, align 8, !dbg !30
  %slice_params91 = load i64, ptr %slice_params, align 8, !dbg !30, !tbaa !18
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 1, !dbg !30
  store i64 %slice_params91, ptr %field92, align 8, !dbg !30
  %struct93 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field94 = getelementptr inbounds nuw { i64, i64 }, ptr %struct93, i32 0, i32 0, !dbg !30
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field94, align 8, !dbg !30
  %call95 = call i64 @List.new(), !dbg !30
  %field96 = getelementptr inbounds nuw { i64, i64 }, ptr %struct93, i32 0, i32 1, !dbg !30
  store i64 %call95, ptr %field96, align 8, !dbg !30
  %struct.i6497 = ptrtoint ptr %struct93 to i64, !dbg !30
  %shl98 = shl i64 %struct.i6497, 8, !dbg !30
  %enum99 = or i64 %shl98, 9, !dbg !30
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 2, !dbg !30
  store i64 %enum99, ptr %field100, align 8, !dbg !30
  %slice_tparams101 = load i64, ptr %slice_tparams, align 8, !dbg !30, !tbaa !18
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 3, !dbg !30
  store i64 %slice_tparams101, ptr %field102, align 8, !dbg !30
  %call103 = call i64 @List.new(), !dbg !30
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 4, !dbg !30
  store i64 %call103, ptr %field104, align 8, !dbg !30
  %struct.i64105 = ptrtoint ptr %struct89 to i64, !dbg !30
  %call106 = call i64 @Map.set(i64 %funcs88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %struct.i64105), !dbg !30
  %reset_params = alloca i64, align 8, !dbg !32
  %call107 = call i64 @List.new(), !dbg !32
  store i64 %call107, ptr %reset_params, align 8, !dbg !32, !tbaa !18
    #dbg_declare(ptr %reset_params, !15, !DIExpression(), !33)
  %reset_params108 = load i64, ptr %reset_params, align 8, !dbg !32, !tbaa !18
  %struct109 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field110 = getelementptr inbounds nuw { i64, i64 }, ptr %struct109, i32 0, i32 0, !dbg !32
  store i64 1, ptr %field110, align 8, !dbg !32
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %struct109, i32 0, i32 1, !dbg !32
  store i64 %call, ptr %field111, align 8, !dbg !32
  %struct.i64112 = ptrtoint ptr %struct109 to i64, !dbg !32
  %shl113 = shl i64 %struct.i64112, 8, !dbg !32
  %enum114 = or i64 %shl113, 2, !dbg !32
  %call115 = call i64 @List.push(i64 %reset_params108, i64 %enum114), !dbg !32
  %self116 = load i64, ptr %self, align 8, !dbg !32, !tbaa !18
  %s.ptr117 = inttoptr i64 %self116 to ptr, !dbg !32
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 4, !dbg !32
  %funcs119 = load i64, ptr %field118, align 8, !dbg !32
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !32
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field121, align 8, !dbg !32
  %reset_params122 = load i64, ptr %reset_params, align 8, !dbg !32, !tbaa !18
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !32
  store i64 %reset_params122, ptr %field123, align 8, !dbg !32
  %TYPE_VOID124 = load i64, ptr @TYPE_VOID, align 8, !dbg !32, !tbaa !18
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !32
  store i64 %TYPE_VOID124, ptr %field125, align 8, !dbg !32
  %call126 = call i64 @List.new(), !dbg !32
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 3, !dbg !32
  store i64 %call126, ptr %field127, align 8, !dbg !32
  %call128 = call i64 @List.new(), !dbg !32
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct120, i32 0, i32 4, !dbg !32
  store i64 %call128, ptr %field129, align 8, !dbg !32
  %struct.i64130 = ptrtoint ptr %struct120 to i64, !dbg !32
  %call131 = call i64 @Map.set(i64 %funcs119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %struct.i64130), !dbg !32
  ret i64 %call131, !dbg !32
}

declare i64 @Map.set(i64, i64, i64)

declare i64 @List.push(i64, i64)

define i64 @Checker.check_arena_method_call(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !34 {
entry:
  %self = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %self, align 8, !dbg !32
  %call = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %call, align 8, !dbg !32
  %receiver_type = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %receiver_type, align 8, !dbg !32
  %method_name = alloca i64, align 8, !dbg !32
  store i64 %3, ptr %method_name, align 8, !dbg !32
  %self1 = load i64, ptr %self, align 8, !dbg !32, !tbaa !18
  %receiver_type2 = load i64, ptr %receiver_type, align 8, !dbg !32, !tbaa !18
  %call3 = call i64 @Checker.is_arena_type(i64 %self1, i64 %receiver_type2), !dbg !32
  %not.cmp = icmp eq i64 %call3, 0, !dbg !32
  %not = zext i1 %not.cmp to i64, !dbg !32
  %cond = trunc i64 %not to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !32, !tbaa !18
  %call5 = load i64, ptr %call, align 8, !dbg !32, !tbaa !18
  %s.ptr = inttoptr i64 %call5 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !32
  %lp_pos = load i64, ptr %field, align 8, !dbg !32
  %method_name6 = load i64, ptr %method_name, align 8, !dbg !32, !tbaa !18
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %method_name6), !dbg !32
  %concat7 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !32
  %receiver_type8 = load i64, ptr %receiver_type, align 8, !dbg !32, !tbaa !18
  %call9 = call i64 @type_name(i64 %receiver_type8), !dbg !32
  %concat10 = call i64 @__vela_string_concat(i64 %concat7, i64 %call9), !dbg !32
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !32
  %call12 = call i64 @Checker.error(i64 %self4, i64 %lp_pos, i64 %concat11), !dbg !32
  ret i64 11, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %method_name13 = load i64, ptr %method_name, align 8, !dbg !35, !tbaa !18
  %streq = call i64 @str_eq(i64 %method_name13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !35
  %cond14 = trunc i64 %streq to i1, !dbg !35
  br i1 %cond14, label %then15, label %else16, !dbg !35

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !36, !tbaa !18
  %call19 = load i64, ptr %call, align 8, !dbg !36, !tbaa !18
  %call20 = call i64 @Checker.check_arena_create(i64 %self18, i64 %call19), !dbg !36
  ret i64 %call20, !dbg !36

else16:                                           ; preds = %merge
  br label %merge17, !dbg !36

merge17:                                          ; preds = %else16
  %method_name21 = load i64, ptr %method_name, align 8, !dbg !36, !tbaa !18
  %streq22 = call i64 @str_eq(i64 %method_name21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !36
  %cond23 = trunc i64 %streq22 to i1, !dbg !36
  br i1 %cond23, label %then24, label %else25, !dbg !36

then24:                                           ; preds = %merge17
  %self27 = load i64, ptr %self, align 8, !dbg !37, !tbaa !18
  %call28 = load i64, ptr %call, align 8, !dbg !37, !tbaa !18
  %receiver_type29 = load i64, ptr %receiver_type, align 8, !dbg !37, !tbaa !18
  %call30 = call i64 @Checker.check_arena_destroy(i64 %self27, i64 %call28, i64 %receiver_type29), !dbg !37
  ret i64 %call30, !dbg !37

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !37

merge26:                                          ; preds = %else25
  %method_name31 = load i64, ptr %method_name, align 8, !dbg !37, !tbaa !18
  %streq32 = call i64 @str_eq(i64 %method_name31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !37
  %cond33 = trunc i64 %streq32 to i1, !dbg !37
  br i1 %cond33, label %then34, label %else35, !dbg !37

then34:                                           ; preds = %merge26
  %self37 = load i64, ptr %self, align 8, !dbg !38, !tbaa !18
  %call38 = load i64, ptr %call, align 8, !dbg !38, !tbaa !18
  %receiver_type39 = load i64, ptr %receiver_type, align 8, !dbg !38, !tbaa !18
  %call40 = call i64 @Checker.check_arena_alloc(i64 %self37, i64 %call38, i64 %receiver_type39), !dbg !38
  ret i64 %call40, !dbg !38

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !38

merge36:                                          ; preds = %else35
  %method_name41 = load i64, ptr %method_name, align 8, !dbg !38, !tbaa !18
  %streq42 = call i64 @str_eq(i64 %method_name41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !38
  %cond43 = trunc i64 %streq42 to i1, !dbg !38
  br i1 %cond43, label %then44, label %else45, !dbg !38

then44:                                           ; preds = %merge36
  %self47 = load i64, ptr %self, align 8, !dbg !39, !tbaa !18
  %call48 = load i64, ptr %call, align 8, !dbg !39, !tbaa !18
  %receiver_type49 = load i64, ptr %receiver_type, align 8, !dbg !39, !tbaa !18
  %call50 = call i64 @Checker.check_arena_alloc_slice(i64 %self47, i64 %call48, i64 %receiver_type49), !dbg !39
  ret i64 %call50, !dbg !39

else45:                                           ; preds = %merge36
  br label %merge46, !dbg !39

merge46:                                          ; preds = %else45
  %method_name51 = load i64, ptr %method_name, align 8, !dbg !39, !tbaa !18
  %streq52 = call i64 @str_eq(i64 %method_name51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !39
  %cond53 = trunc i64 %streq52 to i1, !dbg !39
  br i1 %cond53, label %then54, label %else55, !dbg !39

then54:                                           ; preds = %merge46
  %self57 = load i64, ptr %self, align 8, !dbg !40, !tbaa !18
  %call58 = load i64, ptr %call, align 8, !dbg !40, !tbaa !18
  %receiver_type59 = load i64, ptr %receiver_type, align 8, !dbg !40, !tbaa !18
  %call60 = call i64 @Checker.check_arena_reset(i64 %self57, i64 %call58, i64 %receiver_type59), !dbg !40
  ret i64 %call60, !dbg !40

else55:                                           ; preds = %merge46
  br label %merge56, !dbg !40

merge56:                                          ; preds = %else55
  %self61 = load i64, ptr %self, align 8, !dbg !40, !tbaa !18
  %call62 = load i64, ptr %call, align 8, !dbg !40, !tbaa !18
  %s.ptr63 = inttoptr i64 %call62 to ptr, !dbg !40
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !40
  %lp_pos65 = load i64, ptr %field64, align 8, !dbg !40
  %method_name66 = load i64, ptr %method_name, align 8, !dbg !40, !tbaa !18
  %concat67 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %method_name66), !dbg !40
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !40
  %call69 = call i64 @Checker.error(i64 %self61, i64 %lp_pos65, i64 %concat68), !dbg !40
  ret i64 11, !dbg !41
}

define i64 @Checker.is_arena_type(i64 %0, i64 %1) !dbg !42 {
entry:
  %self = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %self, align 8, !dbg !43
  %t = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %t, align 8, !dbg !43
  %t1 = load i64, ptr %t, align 8, !dbg !43, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res, align 8, !dbg !43
  %tag = and i64 %t1, 255, !dbg !43
  %match.cmp = icmp eq i64 %tag, 5, !dbg !43
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !43

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  ret i64 %match.val, !dbg !45

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !43
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  %name = load i64, ptr %field, align 8, !dbg !46
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !46
  ret i64 %streq, !dbg !46

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !46
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !46

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %t1, 8, !dbg !46
  %self6 = load i64, ptr %self, align 8, !dbg !47, !tbaa !18
  %s.ptr7 = inttoptr i64 %payload5 to ptr, !dbg !47
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !47
  %elem = load i64, ptr %field8, align 8, !dbg !47
  %call = call i64 @Checker.is_arena_type(i64 %self6, i64 %elem), !dbg !47
  ret i64 %call, !dbg !47

match.next4:                                      ; preds = %match.next
  br label %match.arm9, !dbg !47

match.arm9:                                       ; preds = %match.next4
  ret i64 0, !dbg !45
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @type_name(i64)

declare i64 @str_eq(i64, i64)

define i64 @Checker.check_arena_create(i64 %0, i64 %1) !dbg !48 {
entry:
  %self = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %self, align 8, !dbg !41
  %call = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %call, align 8, !dbg !41
  %call1 = load i64, ptr %call, align 8, !dbg !41, !tbaa !18
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !41
  %type_args = load i64, ptr %field, align 8, !dbg !41
  %call2 = call i64 @List.len(i64 %type_args), !dbg !41
  %ne = icmp ne i64 %call2, 0, !dbg !41
  %ne.i64 = zext i1 %ne to i64, !dbg !41
  %cond = trunc i64 %ne.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call4 = load i64, ptr %call, align 8, !dbg !41, !tbaa !18
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !41
  %lp_pos = load i64, ptr %field6, align 8, !dbg !41
  %call7 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !41
  br label %merge, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !41
  %call8 = load i64, ptr %call, align 8, !dbg !41, !tbaa !18
  %s.ptr9 = inttoptr i64 %call8 to ptr, !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !41
  %args = load i64, ptr %field10, align 8, !dbg !41
  %call11 = call i64 @List.len(i64 %args), !dbg !41
  %ne12 = icmp ne i64 %call11, 0, !dbg !41
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !41
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !41
  br i1 %cond14, label %then15, label %else16, !dbg !41

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call19 = load i64, ptr %call, align 8, !dbg !41, !tbaa !18
  %s.ptr20 = inttoptr i64 %call19 to ptr, !dbg !41
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !41
  %lp_pos22 = load i64, ptr %field21, align 8, !dbg !41
  %call23 = load i64, ptr %call, align 8, !dbg !41, !tbaa !18
  %s.ptr24 = inttoptr i64 %call23 to ptr, !dbg !41
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !41
  %args26 = load i64, ptr %field25, align 8, !dbg !41
  %call27 = call i64 @List.len(i64 %args26), !dbg !41
  %istr = call i64 @__vela_i64_to_string(i64 %call27), !dbg !41
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %istr), !dbg !41
  %call28 = call i64 @Checker.error(i64 %self18, i64 %lp_pos22, i64 %concat), !dbg !41
  br label %merge17, !dbg !41

else16:                                           ; preds = %merge
  br label %merge17, !dbg !41

merge17:                                          ; preds = %else16, %then15
  %ifval29 = phi i64 [ %call28, %then15 ], [ 0, %else16 ], !dbg !41
  %self30 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %s.ptr31 = inttoptr i64 %self30 to ptr, !dbg !51
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !51
  %types = load i64, ptr %field32, align 8, !dbg !51
  %call33 = call i64 @Map.get(i64 %types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !51
  %found = alloca i64, align 8, !dbg !51
  store i64 %call33, ptr %found, align 8, !dbg !51
    #dbg_declare(ptr %found, !50, !DIExpression(), !52)
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %call33, 255, !dbg !51
  %tag.val = call i64 @Option.Some(), !dbg !51
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  ret i64 %match.val, !dbg !53

match.arm:                                        ; preds = %merge17
  %payload = ashr i64 %call33, 8, !dbg !51
  ret i64 %payload, !dbg !54

match.next:                                       ; preds = %merge17
  %tag.val35 = call i64 @Option.None(), !dbg !54
  %match.cmp36 = icmp eq i64 %tag, %tag.val35, !dbg !54
  br i1 %match.cmp36, label %match.arm34, label %match.end, !dbg !54

match.arm34:                                      ; preds = %match.next
  ret i64 11, !dbg !53
}

define i64 @Checker.check_arena_destroy(i64 %0, i64 %1, i64 %2) !dbg !55 {
entry:
  %self = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %self, align 8, !dbg !53
  %call = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %call, align 8, !dbg !53
  %receiver_type = alloca i64, align 8, !dbg !53
  store i64 %2, ptr %receiver_type, align 8, !dbg !53
  %call1 = load i64, ptr %call, align 8, !dbg !53, !tbaa !18
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !53
  %type_args = load i64, ptr %field, align 8, !dbg !53
  %call2 = call i64 @List.len(i64 %type_args), !dbg !53
  %ne = icmp ne i64 %call2, 0, !dbg !53
  %ne.i64 = zext i1 %ne to i64, !dbg !53
  %cond = trunc i64 %ne.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !53, !tbaa !18
  %call4 = load i64, ptr %call, align 8, !dbg !53, !tbaa !18
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !53
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !53
  %lp_pos = load i64, ptr %field6, align 8, !dbg !53
  %call7 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !53
  br label %merge, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !53
  %call8 = load i64, ptr %call, align 8, !dbg !53, !tbaa !18
  %s.ptr9 = inttoptr i64 %call8 to ptr, !dbg !53
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !53
  %args = load i64, ptr %field10, align 8, !dbg !53
  %call11 = call i64 @List.len(i64 %args), !dbg !53
  %ne12 = icmp ne i64 %call11, 0, !dbg !53
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !53
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !53
  br i1 %cond14, label %then15, label %else16, !dbg !53

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !53, !tbaa !18
  %call19 = load i64, ptr %call, align 8, !dbg !53, !tbaa !18
  %s.ptr20 = inttoptr i64 %call19 to ptr, !dbg !53
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !53
  %lp_pos22 = load i64, ptr %field21, align 8, !dbg !53
  %call23 = load i64, ptr %call, align 8, !dbg !53, !tbaa !18
  %s.ptr24 = inttoptr i64 %call23 to ptr, !dbg !53
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !53
  %args26 = load i64, ptr %field25, align 8, !dbg !53
  %call27 = call i64 @List.len(i64 %args26), !dbg !53
  %istr = call i64 @__vela_i64_to_string(i64 %call27), !dbg !53
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %istr), !dbg !53
  %call28 = call i64 @Checker.error(i64 %self18, i64 %lp_pos22, i64 %concat), !dbg !53
  br label %merge17, !dbg !53

else16:                                           ; preds = %merge
  br label %merge17, !dbg !53

merge17:                                          ; preds = %else16, %then15
  %ifval29 = phi i64 [ %call28, %then15 ], [ 0, %else16 ], !dbg !53
  %self30 = load i64, ptr %self, align 8, !dbg !53, !tbaa !18
  %call31 = load i64, ptr %call, align 8, !dbg !53, !tbaa !18
  %receiver_type32 = load i64, ptr %receiver_type, align 8, !dbg !53, !tbaa !18
  %call33 = call i64 @Checker.require_mutable_receiver(i64 %self30, i64 %call31, i64 %receiver_type32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !53
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !56, !tbaa !18
  ret i64 %TYPE_VOID, !dbg !56
}

define i64 @Checker.check_arena_alloc(i64 %0, i64 %1, i64 %2) !dbg !57 {
entry:
  %self = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %self, align 8, !dbg !56
  %call = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %call, align 8, !dbg !56
  %receiver_type = alloca i64, align 8, !dbg !56
  store i64 %2, ptr %receiver_type, align 8, !dbg !56
  %self1 = load i64, ptr %self, align 8, !dbg !60, !tbaa !18
  %call2 = load i64, ptr %call, align 8, !dbg !60, !tbaa !18
  %call3 = call i64 @Checker.resolve_arena_type_arg(i64 %self1, i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !60
  %resolved = alloca i64, align 8, !dbg !60
  store i64 %call3, ptr %resolved, align 8, !dbg !60
    #dbg_declare(ptr %resolved, !59, !DIExpression(), !61)
  %match.res = alloca i64, align 8, !dbg !60
  store i64 0, ptr %match.res, align 8, !dbg !60
  %tag = and i64 %call3, 255, !dbg !60
  %tag.val = call i64 @Option.Some(), !dbg !60
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !60
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !60

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !62
  ret i64 %match.val, !dbg !62

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call3, 8, !dbg !60
  %self4 = load i64, ptr %self, align 8, !dbg !60, !tbaa !18
  %call5 = call i64 @Checker.is_allocatable(i64 %self4, i64 %payload), !dbg !60
  %not.cmp = icmp eq i64 %call5, 0, !dbg !60
  %not = zext i1 %not.cmp to i64, !dbg !60
  %cond = trunc i64 %not to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

match.next:                                       ; preds = %entry
  %tag.val14 = call i64 @Option.None(), !dbg !63
  %match.cmp15 = icmp eq i64 %tag, %tag.val14, !dbg !63
  br i1 %match.cmp15, label %match.arm13, label %match.end, !dbg !63

then:                                             ; preds = %match.arm
  %self6 = load i64, ptr %self, align 8, !dbg !60, !tbaa !18
  %call7 = load i64, ptr %call, align 8, !dbg !60, !tbaa !18
  %s.ptr = inttoptr i64 %call7 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !60
  %lp_pos = load i64, ptr %field, align 8, !dbg !60
  %call8 = call i64 @type_name(i64 %payload), !dbg !60
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call8), !dbg !60
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !60
  %call10 = call i64 @Checker.error(i64 %self6, i64 %lp_pos, i64 %concat9), !dbg !60
  ret i64 11, !dbg !64

else:                                             ; preds = %match.arm
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !63
  store i64 0, ptr %field11, align 8, !dbg !63
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !63
  store i64 %payload, ptr %field12, align 8, !dbg !63
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !63
  %shl = shl i64 %struct.i64, 8, !dbg !63
  %enum = or i64 %shl, 2, !dbg !63
  ret i64 %enum, !dbg !63

match.arm13:                                      ; preds = %match.next
  ret i64 11, !dbg !62
}

define i64 @Checker.check_arena_alloc_slice(i64 %0, i64 %1, i64 %2) !dbg !65 {
entry:
  %self = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %self, align 8, !dbg !62
  %call = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %call, align 8, !dbg !62
  %receiver_type = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %receiver_type, align 8, !dbg !62
  %call1 = load i64, ptr %call, align 8, !dbg !62, !tbaa !18
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !62
  %type_args = load i64, ptr %field, align 8, !dbg !62
  %call2 = call i64 @List.len(i64 %type_args), !dbg !62
  %gt = icmp sgt i64 %call2, 0, !dbg !62
  %gt.i64 = zext i1 %gt to i64, !dbg !62
  %cond = trunc i64 %gt.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %call3 = load i64, ptr %call, align 8, !dbg !62, !tbaa !18
  %s.ptr4 = inttoptr i64 %call3 to ptr, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !62
  %type_args6 = load i64, ptr %field5, align 8, !dbg !62
  %call7 = call i64 @List.len(i64 %type_args6), !dbg !62
  %ne = icmp ne i64 %call7, 1, !dbg !62
  %ne.i64 = zext i1 %ne to i64, !dbg !62
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !62
  br i1 %cond8, label %then9, label %else10, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %call67 = load i64, ptr %call, align 8, !dbg !69, !tbaa !18
  %s.ptr68 = inttoptr i64 %call67 to ptr, !dbg !69
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 2, !dbg !69
  %args70 = load i64, ptr %field69, align 8, !dbg !69
  %call71 = call i64 @List.len(i64 %args70), !dbg !69
  %ne72 = icmp ne i64 %call71, 2, !dbg !69
  %ne.i6473 = zext i1 %ne72 to i64, !dbg !69
  %cond74 = trunc i64 %ne.i6473 to i1, !dbg !69
  br i1 %cond74, label %then75, label %else76, !dbg !69

then9:                                            ; preds = %then
  %self12 = load i64, ptr %self, align 8, !dbg !62, !tbaa !18
  %call13 = load i64, ptr %call, align 8, !dbg !62, !tbaa !18
  %s.ptr14 = inttoptr i64 %call13 to ptr, !dbg !62
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !62
  %lp_pos = load i64, ptr %field15, align 8, !dbg !62
  %call16 = load i64, ptr %call, align 8, !dbg !62, !tbaa !18
  %s.ptr17 = inttoptr i64 %call16 to ptr, !dbg !62
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !62
  %type_args19 = load i64, ptr %field18, align 8, !dbg !62
  %call20 = call i64 @List.len(i64 %type_args19), !dbg !62
  %istr = call i64 @__vela_i64_to_string(i64 %call20), !dbg !62
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %istr), !dbg !62
  %call21 = call i64 @Checker.error(i64 %self12, i64 %lp_pos, i64 %concat), !dbg !62
  ret i64 11, !dbg !70

else10:                                           ; preds = %then
  br label %merge11, !dbg !70

merge11:                                          ; preds = %else10
  %call22 = load i64, ptr %call, align 8, !dbg !70, !tbaa !18
  %s.ptr23 = inttoptr i64 %call22 to ptr, !dbg !70
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !70
  %args = load i64, ptr %field24, align 8, !dbg !70
  %call25 = call i64 @List.len(i64 %args), !dbg !70
  %ne26 = icmp ne i64 %call25, 1, !dbg !70
  %ne.i6427 = zext i1 %ne26 to i64, !dbg !70
  %cond28 = trunc i64 %ne.i6427 to i1, !dbg !70
  br i1 %cond28, label %then29, label %else30, !dbg !70

then29:                                           ; preds = %merge11
  %self32 = load i64, ptr %self, align 8, !dbg !70, !tbaa !18
  %call33 = load i64, ptr %call, align 8, !dbg !70, !tbaa !18
  %s.ptr34 = inttoptr i64 %call33 to ptr, !dbg !70
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !70
  %lp_pos36 = load i64, ptr %field35, align 8, !dbg !70
  %call37 = load i64, ptr %call, align 8, !dbg !70, !tbaa !18
  %s.ptr38 = inttoptr i64 %call37 to ptr, !dbg !70
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !70
  %args40 = load i64, ptr %field39, align 8, !dbg !70
  %call41 = call i64 @List.len(i64 %args40), !dbg !70
  %istr42 = call i64 @__vela_i64_to_string(i64 %call41), !dbg !70
  %concat43 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %istr42), !dbg !70
  %call44 = call i64 @Checker.error(i64 %self32, i64 %lp_pos36, i64 %concat43), !dbg !70
  ret i64 11, !dbg !71

else30:                                           ; preds = %merge11
  br label %merge31, !dbg !71

merge31:                                          ; preds = %else30
  %self45 = load i64, ptr %self, align 8, !dbg !72, !tbaa !18
  %call46 = load i64, ptr %call, align 8, !dbg !72, !tbaa !18
  %s.ptr47 = inttoptr i64 %call46 to ptr, !dbg !72
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 4, !dbg !72
  %type_args49 = load i64, ptr %field48, align 8, !dbg !72
  %idx = call i64 @List.__index(i64 %type_args49, i64 0), !dbg !72
  %call50 = call i64 @Checker.resolve_type(i64 %self45, i64 %idx), !dbg !72
  %alloc_type = alloca i64, align 8, !dbg !72
  store i64 %call50, ptr %alloc_type, align 8, !dbg !72
    #dbg_declare(ptr %alloc_type, !67, !DIExpression(), !73)
  %self51 = load i64, ptr %self, align 8, !dbg !72, !tbaa !18
  %call52 = call i64 @Checker.is_allocatable(i64 %self51, i64 %call50), !dbg !72
  %not.cmp = icmp eq i64 %call52, 0, !dbg !72
  %not = zext i1 %not.cmp to i64, !dbg !72
  %cond53 = trunc i64 %not to i1, !dbg !72
  br i1 %cond53, label %then54, label %else55, !dbg !72

then54:                                           ; preds = %merge31
  %self57 = load i64, ptr %self, align 8, !dbg !72, !tbaa !18
  %call58 = load i64, ptr %call, align 8, !dbg !72, !tbaa !18
  %s.ptr59 = inttoptr i64 %call58 to ptr, !dbg !72
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !72
  %lp_pos61 = load i64, ptr %field60, align 8, !dbg !72
  %call62 = call i64 @type_name(i64 %call50), !dbg !72
  %concat63 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %call62), !dbg !72
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !72
  %call65 = call i64 @Checker.error(i64 %self57, i64 %lp_pos61, i64 %concat64), !dbg !72
  ret i64 11, !dbg !74

else55:                                           ; preds = %merge31
  br label %merge56, !dbg !74

merge56:                                          ; preds = %else55
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !69
  %field66 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !69
  store i64 %call50, ptr %field66, align 8, !dbg !69
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !69
  %shl = shl i64 %struct.i64, 8, !dbg !69
  %enum = or i64 %shl, 3, !dbg !69
  ret i64 %enum, !dbg !69

then75:                                           ; preds = %merge
  %self78 = load i64, ptr %self, align 8, !dbg !69, !tbaa !18
  %call79 = load i64, ptr %call, align 8, !dbg !69, !tbaa !18
  %s.ptr80 = inttoptr i64 %call79 to ptr, !dbg !69
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 1, !dbg !69
  %lp_pos82 = load i64, ptr %field81, align 8, !dbg !69
  %call83 = load i64, ptr %call, align 8, !dbg !69, !tbaa !18
  %s.ptr84 = inttoptr i64 %call83 to ptr, !dbg !69
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 2, !dbg !69
  %args86 = load i64, ptr %field85, align 8, !dbg !69
  %call87 = call i64 @List.len(i64 %args86), !dbg !69
  %istr88 = call i64 @__vela_i64_to_string(i64 %call87), !dbg !69
  %concat89 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %istr88), !dbg !69
  %call90 = call i64 @Checker.error(i64 %self78, i64 %lp_pos82, i64 %concat89), !dbg !69
  ret i64 11, !dbg !75

else76:                                           ; preds = %merge
  br label %merge77, !dbg !75

merge77:                                          ; preds = %else76
  %self91 = load i64, ptr %self, align 8, !dbg !76, !tbaa !18
  %call92 = load i64, ptr %call, align 8, !dbg !76, !tbaa !18
  %s.ptr93 = inttoptr i64 %call92 to ptr, !dbg !76
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !76
  %args95 = load i64, ptr %field94, align 8, !dbg !76
  %idx96 = call i64 @List.__index(i64 %args95, i64 0), !dbg !76
  %call97 = call i64 @Checker.resolve_type_arg_from_expr(i64 %self91, i64 %idx96), !dbg !76
  %type_from_arg = alloca i64, align 8, !dbg !76
  store i64 %call97, ptr %type_from_arg, align 8, !dbg !76
    #dbg_declare(ptr %type_from_arg, !68, !DIExpression(), !77)
  %match.res = alloca i64, align 8, !dbg !76
  store i64 0, ptr %match.res, align 8, !dbg !76
  %tag = and i64 %call97, 255, !dbg !76
  %tag.val = call i64 @Option.Some(), !dbg !76
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !76
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !76

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  ret i64 %match.val, !dbg !78

match.arm:                                        ; preds = %merge77
  %payload = ashr i64 %call97, 8, !dbg !76
  %self98 = load i64, ptr %self, align 8, !dbg !76, !tbaa !18
  %call99 = call i64 @Checker.is_allocatable(i64 %self98, i64 %payload), !dbg !76
  %not.cmp100 = icmp eq i64 %call99, 0, !dbg !76
  %not101 = zext i1 %not.cmp100 to i64, !dbg !76
  %cond102 = trunc i64 %not101 to i1, !dbg !76
  br i1 %cond102, label %then103, label %else104, !dbg !76

match.next:                                       ; preds = %merge77
  %tag.val121 = call i64 @Option.None(), !dbg !79
  %match.cmp122 = icmp eq i64 %tag, %tag.val121, !dbg !79
  br i1 %match.cmp122, label %match.arm120, label %match.end, !dbg !79

then103:                                          ; preds = %match.arm
  %self106 = load i64, ptr %self, align 8, !dbg !76, !tbaa !18
  %call107 = load i64, ptr %call, align 8, !dbg !76, !tbaa !18
  %s.ptr108 = inttoptr i64 %call107 to ptr, !dbg !76
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 1, !dbg !76
  %lp_pos110 = load i64, ptr %field109, align 8, !dbg !76
  %call111 = call i64 @type_name(i64 %payload), !dbg !76
  %concat112 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 %call111), !dbg !76
  %concat113 = call i64 @__vela_string_concat(i64 %concat112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !76
  %call114 = call i64 @Checker.error(i64 %self106, i64 %lp_pos110, i64 %concat113), !dbg !76
  ret i64 11, !dbg !80

else104:                                          ; preds = %match.arm
  br label %merge105, !dbg !80

merge105:                                         ; preds = %else104
  %struct115 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field116 = getelementptr inbounds nuw { i64 }, ptr %struct115, i32 0, i32 0, !dbg !79
  store i64 %payload, ptr %field116, align 8, !dbg !79
  %struct.i64117 = ptrtoint ptr %struct115 to i64, !dbg !79
  %shl118 = shl i64 %struct.i64117, 8, !dbg !79
  %enum119 = or i64 %shl118, 3, !dbg !79
  ret i64 %enum119, !dbg !79

match.arm120:                                     ; preds = %match.next
  %self123 = load i64, ptr %self, align 8, !dbg !79, !tbaa !18
  %call124 = load i64, ptr %call, align 8, !dbg !79, !tbaa !18
  %s.ptr125 = inttoptr i64 %call124 to ptr, !dbg !79
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 1, !dbg !79
  %lp_pos127 = load i64, ptr %field126, align 8, !dbg !79
  %call128 = call i64 @Checker.error(i64 %self123, i64 %lp_pos127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !79
  ret i64 11, !dbg !78
}

define i64 @Checker.check_arena_reset(i64 %0, i64 %1, i64 %2) !dbg !44 {
entry:
  %self = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %self, align 8, !dbg !78
  %call = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %call, align 8, !dbg !78
  %receiver_type = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %receiver_type, align 8, !dbg !78
  %call1 = load i64, ptr %call, align 8, !dbg !78, !tbaa !18
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !78
  %type_args = load i64, ptr %field, align 8, !dbg !78
  %call2 = call i64 @List.len(i64 %type_args), !dbg !78
  %ne = icmp ne i64 %call2, 0, !dbg !78
  %ne.i64 = zext i1 %ne to i64, !dbg !78
  %cond = trunc i64 %ne.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !78, !tbaa !18
  %call4 = load i64, ptr %call, align 8, !dbg !78, !tbaa !18
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !78
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !78
  %lp_pos = load i64, ptr %field6, align 8, !dbg !78
  %call7 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !78
  br label %merge, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !78
  %call8 = load i64, ptr %call, align 8, !dbg !78, !tbaa !18
  %s.ptr9 = inttoptr i64 %call8 to ptr, !dbg !78
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !78
  %args = load i64, ptr %field10, align 8, !dbg !78
  %call11 = call i64 @List.len(i64 %args), !dbg !78
  %ne12 = icmp ne i64 %call11, 0, !dbg !78
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !78
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !78
  br i1 %cond14, label %then15, label %else16, !dbg !78

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !78, !tbaa !18
  %call19 = load i64, ptr %call, align 8, !dbg !78, !tbaa !18
  %s.ptr20 = inttoptr i64 %call19 to ptr, !dbg !78
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !78
  %lp_pos22 = load i64, ptr %field21, align 8, !dbg !78
  %call23 = load i64, ptr %call, align 8, !dbg !78, !tbaa !18
  %s.ptr24 = inttoptr i64 %call23 to ptr, !dbg !78
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !78
  %args26 = load i64, ptr %field25, align 8, !dbg !78
  %call27 = call i64 @List.len(i64 %args26), !dbg !78
  %istr = call i64 @__vela_i64_to_string(i64 %call27), !dbg !78
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %istr), !dbg !78
  %call28 = call i64 @Checker.error(i64 %self18, i64 %lp_pos22, i64 %concat), !dbg !78
  br label %merge17, !dbg !78

else16:                                           ; preds = %merge
  br label %merge17, !dbg !78

merge17:                                          ; preds = %else16, %then15
  %ifval29 = phi i64 [ %call28, %then15 ], [ 0, %else16 ], !dbg !78
  %self30 = load i64, ptr %self, align 8, !dbg !78, !tbaa !18
  %call31 = load i64, ptr %call, align 8, !dbg !78, !tbaa !18
  %receiver_type32 = load i64, ptr %receiver_type, align 8, !dbg !78, !tbaa !18
  %call33 = call i64 @Checker.require_mutable_receiver(i64 %self30, i64 %call31, i64 %receiver_type32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !78
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !43, !tbaa !18
  ret i64 %TYPE_VOID, !dbg !43
}

declare i64 @List.len(i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @Checker.require_mutable_receiver(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !81 {
entry:
  %self = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %self, align 8, !dbg !82
  %call = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %call, align 8, !dbg !82
  %receiver_type = alloca i64, align 8, !dbg !82
  store i64 %2, ptr %receiver_type, align 8, !dbg !82
  %method_label = alloca i64, align 8, !dbg !82
  store i64 %3, ptr %method_label, align 8, !dbg !82
  %receiver_type1 = load i64, ptr %receiver_type, align 8, !dbg !82, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !82
  store i64 0, ptr %match.res, align 8, !dbg !82
  %tag = and i64 %receiver_type1, 255, !dbg !82
  %match.cmp = icmp eq i64 %tag, 2, !dbg !82
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !82

match.end:                                        ; preds = %match.arm12, %match.arm8, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !82
  ret i64 %match.val, !dbg !82

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %receiver_type1, 8, !dbg !82
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !82
  %mutable = load i64, ptr %field, align 8, !dbg !82
  %not.cmp = icmp eq i64 %mutable, 0, !dbg !82
  %not = zext i1 %not.cmp to i64, !dbg !82
  %cond = trunc i64 %not to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

match.next:                                       ; preds = %entry
  %match.cmp9 = icmp eq i64 %tag, 5, !dbg !82
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !82

then:                                             ; preds = %match.arm
  %self2 = load i64, ptr %self, align 8, !dbg !82, !tbaa !18
  %call3 = load i64, ptr %call, align 8, !dbg !82, !tbaa !18
  %s.ptr4 = inttoptr i64 %call3 to ptr, !dbg !82
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !82
  %lp_pos = load i64, ptr %field5, align 8, !dbg !82
  %method_label6 = load i64, ptr %method_label, align 8, !dbg !82, !tbaa !18
  %concat = call i64 @__vela_string_concat(i64 %method_label6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !82
  %call7 = call i64 @Checker.error(i64 %self2, i64 %lp_pos, i64 %concat), !dbg !82
  br label %merge, !dbg !82

else:                                             ; preds = %match.arm
  br label %merge, !dbg !82

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !82
  store i64 %ifval, ptr %match.res, align 8, !dbg !82
  br label %match.end, !dbg !82

match.arm8:                                       ; preds = %match.next
  %payload11 = ashr i64 %receiver_type1, 8, !dbg !82
  br label %match.end, !dbg !82

match.next10:                                     ; preds = %match.next
  br label %match.arm12, !dbg !82

match.arm12:                                      ; preds = %match.next10
  br label %match.end, !dbg !82
}

define i64 @Checker.resolve_arena_type_arg(i64 %0, i64 %1, i64 %2) !dbg !86 {
entry:
  %self = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %self, align 8, !dbg !82
  %call = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %call, align 8, !dbg !82
  %method_label = alloca i64, align 8, !dbg !82
  store i64 %2, ptr %method_label, align 8, !dbg !82
  %call1 = load i64, ptr %call, align 8, !dbg !82, !tbaa !18
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !82
  %type_args = load i64, ptr %field, align 8, !dbg !82
  %call2 = call i64 @List.len(i64 %type_args), !dbg !82
  %gt = icmp sgt i64 %call2, 0, !dbg !82
  %gt.i64 = zext i1 %gt to i64, !dbg !82
  %cond = trunc i64 %gt.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  %call3 = load i64, ptr %call, align 8, !dbg !82, !tbaa !18
  %s.ptr4 = inttoptr i64 %call3 to ptr, !dbg !82
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !82
  %type_args6 = load i64, ptr %field5, align 8, !dbg !82
  %call7 = call i64 @List.len(i64 %type_args6), !dbg !82
  %ne = icmp ne i64 %call7, 1, !dbg !82
  %ne.i64 = zext i1 %ne to i64, !dbg !82
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !82
  br i1 %cond8, label %then9, label %else10, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %call56 = load i64, ptr %call, align 8, !dbg !90, !tbaa !18
  %s.ptr57 = inttoptr i64 %call56 to ptr, !dbg !90
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 2, !dbg !90
  %args59 = load i64, ptr %field58, align 8, !dbg !90
  %call60 = call i64 @List.len(i64 %args59), !dbg !90
  %ne61 = icmp ne i64 %call60, 1, !dbg !90
  %ne.i6462 = zext i1 %ne61 to i64, !dbg !90
  %cond63 = trunc i64 %ne.i6462 to i1, !dbg !90
  br i1 %cond63, label %then64, label %else65, !dbg !90

then9:                                            ; preds = %then
  %self12 = load i64, ptr %self, align 8, !dbg !82, !tbaa !18
  %call13 = load i64, ptr %call, align 8, !dbg !82, !tbaa !18
  %s.ptr14 = inttoptr i64 %call13 to ptr, !dbg !82
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !82
  %lp_pos = load i64, ptr %field15, align 8, !dbg !82
  %method_label16 = load i64, ptr %method_label, align 8, !dbg !82, !tbaa !18
  %concat = call i64 @__vela_string_concat(i64 %method_label16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !82
  %call17 = load i64, ptr %call, align 8, !dbg !82, !tbaa !18
  %s.ptr18 = inttoptr i64 %call17 to ptr, !dbg !82
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !82
  %type_args20 = load i64, ptr %field19, align 8, !dbg !82
  %call21 = call i64 @List.len(i64 %type_args20), !dbg !82
  %istr = call i64 @__vela_i64_to_string(i64 %call21), !dbg !82
  %concat22 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !82
  %call23 = call i64 @Checker.error(i64 %self12, i64 %lp_pos, i64 %concat22), !dbg !82
  %etag = call i64 @Option.None(), !dbg !91
  ret i64 %etag, !dbg !91

else10:                                           ; preds = %then
  br label %merge11, !dbg !91

merge11:                                          ; preds = %else10
  %call24 = load i64, ptr %call, align 8, !dbg !91, !tbaa !18
  %s.ptr25 = inttoptr i64 %call24 to ptr, !dbg !91
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !91
  %args = load i64, ptr %field26, align 8, !dbg !91
  %call27 = call i64 @List.len(i64 %args), !dbg !91
  %ne28 = icmp ne i64 %call27, 0, !dbg !91
  %ne.i6429 = zext i1 %ne28 to i64, !dbg !91
  %cond30 = trunc i64 %ne.i6429 to i1, !dbg !91
  br i1 %cond30, label %then31, label %else32, !dbg !91

then31:                                           ; preds = %merge11
  %self34 = load i64, ptr %self, align 8, !dbg !91, !tbaa !18
  %call35 = load i64, ptr %call, align 8, !dbg !91, !tbaa !18
  %s.ptr36 = inttoptr i64 %call35 to ptr, !dbg !91
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !91
  %lp_pos38 = load i64, ptr %field37, align 8, !dbg !91
  %method_label39 = load i64, ptr %method_label, align 8, !dbg !91, !tbaa !18
  %concat40 = call i64 @__vela_string_concat(i64 %method_label39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !91
  %call41 = load i64, ptr %call, align 8, !dbg !91, !tbaa !18
  %s.ptr42 = inttoptr i64 %call41 to ptr, !dbg !91
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !91
  %args44 = load i64, ptr %field43, align 8, !dbg !91
  %call45 = call i64 @List.len(i64 %args44), !dbg !91
  %istr46 = call i64 @__vela_i64_to_string(i64 %call45), !dbg !91
  %concat47 = call i64 @__vela_string_concat(i64 %concat40, i64 %istr46), !dbg !91
  %call48 = call i64 @Checker.error(i64 %self34, i64 %lp_pos38, i64 %concat47), !dbg !91
  %etag49 = call i64 @Option.None(), !dbg !92
  ret i64 %etag49, !dbg !92

else32:                                           ; preds = %merge11
  br label %merge33, !dbg !92

merge33:                                          ; preds = %else32
  %self50 = load i64, ptr %self, align 8, !dbg !93, !tbaa !18
  %call51 = load i64, ptr %call, align 8, !dbg !93, !tbaa !18
  %s.ptr52 = inttoptr i64 %call51 to ptr, !dbg !93
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 4, !dbg !93
  %type_args54 = load i64, ptr %field53, align 8, !dbg !93
  %idx = call i64 @List.__index(i64 %type_args54, i64 0), !dbg !93
  %call55 = call i64 @Checker.resolve_type(i64 %self50, i64 %idx), !dbg !93
  %resolved = alloca i64, align 8, !dbg !93
  store i64 %call55, ptr %resolved, align 8, !dbg !93
    #dbg_declare(ptr %resolved, !88, !DIExpression(), !94)
  %tag = call i64 @Option.Some(), !dbg !90
  %shl = shl i64 %call55, 8, !dbg !90
  %enum = or i64 %shl, %tag, !dbg !90
  ret i64 %enum, !dbg !90

then64:                                           ; preds = %merge
  %self67 = load i64, ptr %self, align 8, !dbg !90, !tbaa !18
  %call68 = load i64, ptr %call, align 8, !dbg !90, !tbaa !18
  %s.ptr69 = inttoptr i64 %call68 to ptr, !dbg !90
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 1, !dbg !90
  %lp_pos71 = load i64, ptr %field70, align 8, !dbg !90
  %method_label72 = load i64, ptr %method_label, align 8, !dbg !90, !tbaa !18
  %concat73 = call i64 @__vela_string_concat(i64 %method_label72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !90
  %call74 = load i64, ptr %call, align 8, !dbg !90, !tbaa !18
  %s.ptr75 = inttoptr i64 %call74 to ptr, !dbg !90
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 2, !dbg !90
  %args77 = load i64, ptr %field76, align 8, !dbg !90
  %call78 = call i64 @List.len(i64 %args77), !dbg !90
  %istr79 = call i64 @__vela_i64_to_string(i64 %call78), !dbg !90
  %concat80 = call i64 @__vela_string_concat(i64 %concat73, i64 %istr79), !dbg !90
  %call81 = call i64 @Checker.error(i64 %self67, i64 %lp_pos71, i64 %concat80), !dbg !90
  %etag82 = call i64 @Option.None(), !dbg !95
  ret i64 %etag82, !dbg !95

else65:                                           ; preds = %merge
  br label %merge66, !dbg !95

merge66:                                          ; preds = %else65
  %self83 = load i64, ptr %self, align 8, !dbg !96, !tbaa !18
  %call84 = load i64, ptr %call, align 8, !dbg !96, !tbaa !18
  %s.ptr85 = inttoptr i64 %call84 to ptr, !dbg !96
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 2, !dbg !96
  %args87 = load i64, ptr %field86, align 8, !dbg !96
  %idx88 = call i64 @List.__index(i64 %args87, i64 0), !dbg !96
  %call89 = call i64 @Checker.resolve_type_arg_from_expr(i64 %self83, i64 %idx88), !dbg !96
  %from_expr = alloca i64, align 8, !dbg !96
  store i64 %call89, ptr %from_expr, align 8, !dbg !96
    #dbg_declare(ptr %from_expr, !89, !DIExpression(), !97)
  %match.res = alloca i64, align 8, !dbg !96
  store i64 0, ptr %match.res, align 8, !dbg !96
  %tag90 = and i64 %call89, 255, !dbg !96
  %tag.val = call i64 @Option.Some(), !dbg !96
  %match.cmp = icmp eq i64 %tag90, %tag.val, !dbg !96
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !96

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !98
  ret i64 %match.val, !dbg !98

match.arm:                                        ; preds = %merge66
  %payload = ashr i64 %call89, 8, !dbg !96
  %tag91 = call i64 @Option.Some(), !dbg !99
  %shl92 = shl i64 %payload, 8, !dbg !99
  %enum93 = or i64 %shl92, %tag91, !dbg !99
  ret i64 %enum93, !dbg !99

match.next:                                       ; preds = %merge66
  %tag.val95 = call i64 @Option.None(), !dbg !99
  %match.cmp96 = icmp eq i64 %tag90, %tag.val95, !dbg !99
  br i1 %match.cmp96, label %match.arm94, label %match.end, !dbg !99

match.arm94:                                      ; preds = %match.next
  %self97 = load i64, ptr %self, align 8, !dbg !99, !tbaa !18
  %call98 = load i64, ptr %call, align 8, !dbg !99, !tbaa !18
  %s.ptr99 = inttoptr i64 %call98 to ptr, !dbg !99
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 1, !dbg !99
  %lp_pos101 = load i64, ptr %field100, align 8, !dbg !99
  %method_label102 = load i64, ptr %method_label, align 8, !dbg !99, !tbaa !18
  %concat103 = call i64 @__vela_string_concat(i64 %method_label102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !99
  %call104 = call i64 @Checker.error(i64 %self97, i64 %lp_pos101, i64 %concat103), !dbg !99
  %etag105 = call i64 @Option.None(), !dbg !98
  ret i64 %etag105, !dbg !98
}

define i64 @Checker.is_allocatable(i64 %0, i64 %1) !dbg !100 {
entry:
  %self = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %self, align 8, !dbg !101
  %t = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %t, align 8, !dbg !101
  %t1 = load i64, ptr %t, align 8, !dbg !101, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res, align 8, !dbg !101
  %tag = and i64 %t1, 255, !dbg !101
  %match.cmp = icmp eq i64 %tag, 1, !dbg !101
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !101

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !103
  ret i64 %match.val, !dbg !103

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !104

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 11, !dbg !104
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !104

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !105

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 7, !dbg !105
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !105

match.arm5:                                       ; preds = %match.next4
  %payload = ashr i64 %t1, 8, !dbg !105
  ret i64 0, !dbg !106

match.next7:                                      ; preds = %match.next4
  br label %match.arm8, !dbg !106

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !103
}

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @List.__index(i64, i64)

define i64 @Checker.resolve_type_arg_from_expr(i64 %0, i64 %1) !dbg !107 {
entry:
  %self = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %self, align 8, !dbg !98
  %e = alloca i64, align 8, !dbg !98
  store i64 %1, ptr %e, align 8, !dbg !98
  %e1 = load i64, ptr %e, align 8, !dbg !98, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !98
  store i64 0, ptr %match.res, align 8, !dbg !98
  %tag = and i64 %e1, 255, !dbg !98
  %match.cmp = icmp eq i64 %tag, 0, !dbg !98
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !98

match.end:                                        ; preds = %match.end25
  %match.val40 = load i64, ptr %match.res, align 8, !dbg !111
  ret i64 %match.val40, !dbg !111

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !98
  %self2 = load i64, ptr %self, align 8, !dbg !112, !tbaa !18
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !112
  %type_aliases = load i64, ptr %field, align 8, !dbg !112
  %s.ptr3 = inttoptr i64 %payload to ptr, !dbg !112
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !112
  %name = load i64, ptr %field4, align 8, !dbg !112
  %call = call i64 @Map.get(i64 %type_aliases, i64 %name), !dbg !112
  %alias = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %alias, align 8, !dbg !112
    #dbg_declare(ptr %alias, !109, !DIExpression(), !113)
  %match.res5 = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res5, align 8, !dbg !112
  %tag6 = and i64 %call, 255, !dbg !112
  %tag.val = call i64 @Option.Some(), !dbg !112
  %match.cmp9 = icmp eq i64 %tag6, %tag.val, !dbg !112
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !112

match.next:                                       ; preds = %entry
  br label %match.arm38, !dbg !114

match.end7:                                       ; preds = %match.arm13, %match.next10
  %match.val = load i64, ptr %match.res5, align 8, !dbg !115
  %self16 = load i64, ptr %self, align 8, !dbg !116, !tbaa !18
  %s.ptr17 = inttoptr i64 %self16 to ptr, !dbg !116
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !116
  %types = load i64, ptr %field18, align 8, !dbg !116
  %s.ptr19 = inttoptr i64 %payload to ptr, !dbg !116
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !116
  %name21 = load i64, ptr %field20, align 8, !dbg !116
  %call22 = call i64 @Map.get(i64 %types, i64 %name21), !dbg !116
  %found = alloca i64, align 8, !dbg !116
  store i64 %call22, ptr %found, align 8, !dbg !116
    #dbg_declare(ptr %found, !110, !DIExpression(), !117)
  %match.res23 = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res23, align 8, !dbg !116
  %tag24 = and i64 %call22, 255, !dbg !116
  %tag.val27 = call i64 @Option.Some(), !dbg !116
  %match.cmp28 = icmp eq i64 %tag24, %tag.val27, !dbg !116
  br i1 %match.cmp28, label %match.arm26, label %match.next29, !dbg !116

match.arm8:                                       ; preds = %match.arm
  %payload11 = ashr i64 %call, 8, !dbg !112
  %tag12 = call i64 @Option.Some(), !dbg !115
  %shl = shl i64 %payload11, 8, !dbg !115
  %enum = or i64 %shl, %tag12, !dbg !115
  ret i64 %enum, !dbg !115

match.next10:                                     ; preds = %match.arm
  %tag.val14 = call i64 @Option.None(), !dbg !115
  %match.cmp15 = icmp eq i64 %tag6, %tag.val14, !dbg !115
  br i1 %match.cmp15, label %match.arm13, label %match.end7, !dbg !115

match.arm13:                                      ; preds = %match.next10
  br label %match.end7, !dbg !115

match.end25:                                      ; preds = %match.next29
  %match.val37 = load i64, ptr %match.res23, align 8, !dbg !114
  store i64 %match.val37, ptr %match.res, align 8, !dbg !114
  br label %match.end, !dbg !114

match.arm26:                                      ; preds = %match.end7
  %payload30 = ashr i64 %call22, 8, !dbg !116
  %tag31 = call i64 @Option.Some(), !dbg !118
  %shl32 = shl i64 %payload30, 8, !dbg !118
  %enum33 = or i64 %shl32, %tag31, !dbg !118
  ret i64 %enum33, !dbg !118

match.next29:                                     ; preds = %match.end7
  %tag.val35 = call i64 @Option.None(), !dbg !118
  %match.cmp36 = icmp eq i64 %tag24, %tag.val35, !dbg !118
  br i1 %match.cmp36, label %match.arm34, label %match.end25, !dbg !118

match.arm34:                                      ; preds = %match.next29
  %etag = call i64 @Option.None(), !dbg !114
  ret i64 %etag, !dbg !114

match.arm38:                                      ; preds = %match.next
  %etag39 = call i64 @Option.None(), !dbg !111
  ret i64 %etag39, !dbg !111
}

define i64 @Checker.is_mutable_arena_ref(i64 %0, i64 %1) !dbg !102 {
entry:
  %self = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %self, align 8, !dbg !45
  %t = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %t, align 8, !dbg !45
  %t1 = load i64, ptr %t, align 8, !dbg !45, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !45
  store i64 0, ptr %match.res, align 8, !dbg !45
  %tag = and i64 %t1, 255, !dbg !45
  %match.cmp = icmp eq i64 %tag, 2, !dbg !45
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !45

match.end:                                        ; preds = %match.end6
  %match.val15 = load i64, ptr %match.res, align 8, !dbg !101
  ret i64 %match.val15, !dbg !101

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !45
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %mutable = load i64, ptr %field, align 8, !dbg !45
  %not.cmp = icmp eq i64 %mutable, 0, !dbg !45
  %not = zext i1 %not.cmp to i64, !dbg !45
  %cond = trunc i64 %not to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

match.next:                                       ; preds = %entry
  br label %match.arm14, !dbg !119

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !120

else:                                             ; preds = %match.arm
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !120
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !120
  %elem = load i64, ptr %field3, align 8, !dbg !120
  %match.res4 = alloca i64, align 8, !dbg !120
  store i64 0, ptr %match.res4, align 8, !dbg !120
  %tag5 = and i64 %elem, 255, !dbg !120
  %match.cmp8 = icmp eq i64 %tag5, 5, !dbg !120
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !120

match.end6:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res4, align 8, !dbg !119
  store i64 %match.val, ptr %match.res, align 8, !dbg !119
  br label %match.end, !dbg !119

match.arm7:                                       ; preds = %merge
  %payload10 = ashr i64 %elem, 8, !dbg !120
  %s.ptr11 = inttoptr i64 %payload10 to ptr, !dbg !121
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !121
  %name = load i64, ptr %field12, align 8, !dbg !121
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !121
  ret i64 %streq, !dbg !121

match.next9:                                      ; preds = %merge
  br label %match.arm13, !dbg !121

match.arm13:                                      ; preds = %match.next9
  ret i64 0, !dbg !119

match.arm14:                                      ; preds = %match.next
  ret i64 0, !dbg !101
}

define i64 @Checker.track_arena_scope(i64 %0, i64 %1, i64 %2) !dbg !122 {
entry:
  %self = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %self, align 8, !dbg !103
  %name = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %name, align 8, !dbg !103
  %pos = alloca i64, align 8, !dbg !103
  store i64 %2, ptr %pos, align 8, !dbg !103
  %self1 = load i64, ptr %self, align 8, !dbg !125, !tbaa !18
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !125
  %types = load i64, ptr %field, align 8, !dbg !125
  %call = call i64 @Map.get(i64 %types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !125
  %found = alloca i64, align 8, !dbg !125
  store i64 %call, ptr %found, align 8, !dbg !125
    #dbg_declare(ptr %found, !124, !DIExpression(), !126)
  %match.res = alloca i64, align 8, !dbg !125
  store i64 0, ptr %match.res, align 8, !dbg !125
  %tag = and i64 %call, 255, !dbg !125
  %tag.val = call i64 @Option.Some(), !dbg !125
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !125
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !125

match.end:                                        ; preds = %match.arm11, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !125
  ret i64 %match.val, !dbg !125

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !125
  %self2 = load i64, ptr %self, align 8, !dbg !125, !tbaa !18
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !125
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !125
  %scope = load i64, ptr %field4, align 8, !dbg !125
  %name5 = load i64, ptr %name, align 8, !dbg !125, !tbaa !18
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %name6 = load i64, ptr %name, align 8, !dbg !125, !tbaa !18
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 %name6, ptr %field7, align 8, !dbg !125
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !125
  store i64 %payload, ptr %field8, align 8, !dbg !125
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !125
  store i64 1, ptr %field9, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  %call10 = call i64 @Scope.define(i64 %scope, i64 %name5, i64 %struct.i64), !dbg !125
  store i64 %call10, ptr %match.res, align 8, !dbg !125
  br label %match.end, !dbg !125

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @Option.None(), !dbg !125
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !125
  br i1 %match.cmp13, label %match.arm11, label %match.end, !dbg !125

match.arm11:                                      ; preds = %match.next
  %self14 = load i64, ptr %self, align 8, !dbg !125, !tbaa !18
  %pos15 = load i64, ptr %pos, align 8, !dbg !125, !tbaa !18
  %call16 = call i64 @Checker.error(i64 %self14, i64 %pos15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !125
  store i64 %call16, ptr %match.res, align 8, !dbg !125
  br label %match.end, !dbg !125
}

declare i64 @Scope.define(i64, i64, i64)

define i64 @Checker.has_type(i64 %0, i64 %1) !dbg !127 {
entry:
  %self = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %self, align 8, !dbg !125
  %name = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %name, align 8, !dbg !125
  %self1 = load i64, ptr %self, align 8, !dbg !130, !tbaa !18
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !130
  %types = load i64, ptr %field, align 8, !dbg !130
  %name2 = load i64, ptr %name, align 8, !dbg !130, !tbaa !18
  %call = call i64 @Map.get(i64 %types, i64 %name2), !dbg !130
  %found = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %found, align 8, !dbg !130
    #dbg_declare(ptr %found, !129, !DIExpression(), !131)
  %match.res = alloca i64, align 8, !dbg !130
  store i64 0, ptr %match.res, align 8, !dbg !130
  %tag = and i64 %call, 255, !dbg !130
  %tag.val = call i64 @Option.Some(), !dbg !130
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !130
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !130

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !132
  ret i64 %match.val, !dbg !132

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !130
  ret i64 1, !dbg !133

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !133
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !133
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !133

match.arm3:                                       ; preds = %match.next
  ret i64 0, !dbg !132
}

define i64 @Checker.has_func(i64 %0, i64 %1) !dbg !134 {
entry:
  %self = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %self, align 8, !dbg !132
  %name = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %name, align 8, !dbg !132
  %self1 = load i64, ptr %self, align 8, !dbg !137, !tbaa !18
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !137
  %funcs = load i64, ptr %field, align 8, !dbg !137
  %name2 = load i64, ptr %name, align 8, !dbg !137, !tbaa !18
  %call = call i64 @Map.get(i64 %funcs, i64 %name2), !dbg !137
  %found = alloca i64, align 8, !dbg !137
  store i64 %call, ptr %found, align 8, !dbg !137
    #dbg_declare(ptr %found, !136, !DIExpression(), !138)
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %tag = and i64 %call, 255, !dbg !137
  %tag.val = call i64 @Option.Some(), !dbg !137
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !139
  ret i64 %match.val, !dbg !139

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !137
  ret i64 1, !dbg !140

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !140
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !140
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !140

match.arm3:                                       ; preds = %match.next
  ret i64 0, !dbg !139
}

define i64 @Checker.get_func_ret_type(i64 %0, i64 %1) !dbg !83 {
entry:
  %self = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %self, align 8, !dbg !139
  %name = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %name, align 8, !dbg !139
  %self1 = load i64, ptr %self, align 8, !dbg !141, !tbaa !18
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !141
  %funcs = load i64, ptr %field, align 8, !dbg !141
  %name2 = load i64, ptr %name, align 8, !dbg !141, !tbaa !18
  %call = call i64 @Map.get(i64 %funcs, i64 %name2), !dbg !141
  %found = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %found, align 8, !dbg !141
    #dbg_declare(ptr %found, !85, !DIExpression(), !142)
  %match.res = alloca i64, align 8, !dbg !141
  store i64 0, ptr %match.res, align 8, !dbg !141
  %tag = and i64 %call, 255, !dbg !141
  %tag.val = call i64 @Option.Some(), !dbg !141
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !141
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !141

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !82
  ret i64 %match.val, !dbg !82

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !141
  %call3 = call i64 @FuncTypeInfo.__field_get_ret(i64 %payload), !dbg !143
  ret i64 %call3, !dbg !143

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !143
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !143
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !143

match.arm4:                                       ; preds = %match.next
  ret i64 11, !dbg !82
}

declare i64 @FuncTypeInfo.__field_get_ret(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/arena.vl", directory: ".")
!2 = distinct !DISubprogram(name: "make_arena_type", linkageName: "make_arena_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 24, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "Checker.register_arena_type", linkageName: "Checker.register_arena_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13, !14, !15}
!8 = !DILocalVariable(name: "arena_type", scope: !6, file: !1, line: 40, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "destroy_params", scope: !6, file: !1, line: 53, type: !9)
!11 = !DILocalVariable(name: "alloc_params", scope: !6, file: !1, line: 65, type: !9)
!12 = !DILocalVariable(name: "alloc_tparams", scope: !6, file: !1, line: 67, type: !9)
!13 = !DILocalVariable(name: "slice_params", scope: !6, file: !1, line: 78, type: !9)
!14 = !DILocalVariable(name: "slice_tparams", scope: !6, file: !1, line: 81, type: !9)
!15 = !DILocalVariable(name: "reset_params", scope: !6, file: !1, line: 92, type: !9)
!16 = !DILocation(line: 40, column: 9, scope: !6)
!17 = !DILocation(line: 40, scope: !6)
!18 = !{!19, !19, i64 0}
!19 = !{!"vela_i64", !20, i64 0}
!20 = !{!"omnipotent_char", !21, i64 0}
!21 = !{!"Vela TBAA"}
!22 = !DILocation(line: 53, column: 9, scope: !6)
!23 = !DILocation(line: 53, scope: !6)
!24 = !DILocation(line: 65, column: 9, scope: !6)
!25 = !DILocation(line: 65, scope: !6)
!26 = !DILocation(line: 67, column: 9, scope: !6)
!27 = !DILocation(line: 67, scope: !6)
!28 = !DILocation(line: 78, column: 9, scope: !6)
!29 = !DILocation(line: 78, scope: !6)
!30 = !DILocation(line: 81, column: 9, scope: !6)
!31 = !DILocation(line: 81, scope: !6)
!32 = !DILocation(line: 92, column: 9, scope: !6)
!33 = !DILocation(line: 92, scope: !6)
!34 = distinct !DISubprogram(name: "Checker.check_arena_method_call", linkageName: "Checker.check_arena_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 112, column: 13, scope: !34)
!36 = !DILocation(line: 115, column: 13, scope: !34)
!37 = !DILocation(line: 118, column: 13, scope: !34)
!38 = !DILocation(line: 121, column: 13, scope: !34)
!39 = !DILocation(line: 124, column: 13, scope: !34)
!40 = !DILocation(line: 127, column: 13, scope: !34)
!41 = !DILocation(line: 131, column: 9, scope: !34)
!42 = distinct !DISubprogram(name: "Checker.is_arena_type", linkageName: "Checker.is_arena_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 227, column: 9, scope: !44)
!44 = distinct !DISubprogram(name: "Checker.check_arena_reset", linkageName: "Checker.check_arena_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 243, column: 17, scope: !42)
!46 = !DILocation(line: 237, column: 17, scope: !42)
!47 = !DILocation(line: 240, column: 17, scope: !42)
!48 = distinct !DISubprogram(name: "Checker.check_arena_create", linkageName: "Checker.check_arena_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50}
!50 = !DILocalVariable(name: "found", scope: !48, file: !1, line: 145, type: !9)
!51 = !DILocation(line: 145, column: 9, scope: !48)
!52 = !DILocation(line: 145, scope: !48)
!53 = !DILocation(line: 148, column: 30, scope: !48)
!54 = !DILocation(line: 147, column: 33, scope: !48)
!55 = distinct !DISubprogram(name: "Checker.check_arena_destroy", linkageName: "Checker.check_arena_destroy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 160, column: 9, scope: !55)
!57 = distinct !DISubprogram(name: "Checker.check_arena_alloc", linkageName: "Checker.check_arena_alloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "resolved", scope: !57, file: !1, line: 164, type: !9)
!60 = !DILocation(line: 164, column: 9, scope: !57)
!61 = !DILocation(line: 164, scope: !57)
!62 = !DILocation(line: 174, column: 17, scope: !57)
!63 = !DILocation(line: 171, column: 17, scope: !57)
!64 = !DILocation(line: 169, column: 21, scope: !57)
!65 = distinct !DISubprogram(name: "Checker.check_arena_alloc_slice", linkageName: "Checker.check_arena_alloc_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68}
!67 = !DILocalVariable(name: "alloc_type", scope: !65, file: !1, line: 190, type: !9)
!68 = !DILocalVariable(name: "type_from_arg", scope: !65, file: !1, line: 203, type: !9)
!69 = !DILocation(line: 195, column: 13, scope: !65)
!70 = !DILocation(line: 184, column: 17, scope: !65)
!71 = !DILocation(line: 188, column: 17, scope: !65)
!72 = !DILocation(line: 190, column: 13, scope: !65)
!73 = !DILocation(line: 190, scope: !65)
!74 = !DILocation(line: 193, column: 17, scope: !65)
!75 = !DILocation(line: 201, column: 13, scope: !65)
!76 = !DILocation(line: 203, column: 9, scope: !65)
!77 = !DILocation(line: 203, scope: !65)
!78 = !DILocation(line: 214, column: 17, scope: !65)
!79 = !DILocation(line: 210, column: 17, scope: !65)
!80 = !DILocation(line: 208, column: 21, scope: !65)
!81 = distinct !DISubprogram(name: "Checker.require_mutable_receiver", linkageName: "Checker.require_mutable_receiver", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 323, column: 30, scope: !83)
!83 = distinct !DISubprogram(name: "Checker.get_func_ret_type", linkageName: "Checker.get_func_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85}
!85 = !DILocalVariable(name: "found", scope: !83, file: !1, line: 319, type: !9)
!86 = distinct !DISubprogram(name: "Checker.resolve_arena_type_arg", linkageName: "Checker.resolve_arena_type_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89}
!88 = !DILocalVariable(name: "resolved", scope: !86, file: !1, line: 358, type: !9)
!89 = !DILocalVariable(name: "from_expr", scope: !86, file: !1, line: 367, type: !9)
!90 = !DILocation(line: 359, column: 13, scope: !86)
!91 = !DILocation(line: 352, column: 17, scope: !86)
!92 = !DILocation(line: 356, column: 17, scope: !86)
!93 = !DILocation(line: 358, column: 13, scope: !86)
!94 = !DILocation(line: 358, scope: !86)
!95 = !DILocation(line: 365, column: 13, scope: !86)
!96 = !DILocation(line: 367, column: 9, scope: !86)
!97 = !DILocation(line: 367, scope: !86)
!98 = !DILocation(line: 374, column: 17, scope: !86)
!99 = !DILocation(line: 370, column: 17, scope: !86)
!100 = distinct !DISubprogram(name: "Checker.is_allocatable", linkageName: "Checker.is_allocatable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 261, column: 20, scope: !102)
!102 = distinct !DISubprogram(name: "Checker.is_mutable_arena_ref", linkageName: "Checker.is_mutable_arena_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 271, column: 20, scope: !100)
!104 = !DILocation(line: 268, column: 28, scope: !100)
!105 = !DILocation(line: 269, column: 29, scope: !100)
!106 = !DILocation(line: 270, column: 31, scope: !100)
!107 = distinct !DISubprogram(name: "Checker.resolve_type_arg_from_expr", linkageName: "Checker.resolve_type_arg_from_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110}
!109 = !DILocalVariable(name: "alias", scope: !107, file: !1, line: 384, type: !9)
!110 = !DILocalVariable(name: "found", scope: !107, file: !1, line: 389, type: !9)
!111 = !DILocation(line: 396, column: 17, scope: !107)
!112 = !DILocation(line: 384, column: 17, scope: !107)
!113 = !DILocation(line: 384, scope: !107)
!114 = !DILocation(line: 392, column: 38, scope: !107)
!115 = !DILocation(line: 386, column: 41, scope: !107)
!116 = !DILocation(line: 389, column: 17, scope: !107)
!117 = !DILocation(line: 389, scope: !107)
!118 = !DILocation(line: 391, column: 41, scope: !107)
!119 = !DILocation(line: 258, column: 28, scope: !102)
!120 = !DILocation(line: 252, column: 21, scope: !102)
!121 = !DILocation(line: 256, column: 25, scope: !102)
!122 = distinct !DISubprogram(name: "Checker.track_arena_scope", linkageName: "Checker.track_arena_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124}
!124 = !DILocalVariable(name: "found", scope: !122, file: !1, line: 283, type: !9)
!125 = !DILocation(line: 283, column: 9, scope: !122)
!126 = !DILocation(line: 283, scope: !122)
!127 = distinct !DISubprogram(name: "Checker.has_type", linkageName: "Checker.has_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129}
!129 = !DILocalVariable(name: "found", scope: !127, file: !1, line: 303, type: !9)
!130 = !DILocation(line: 303, column: 9, scope: !127)
!131 = !DILocation(line: 303, scope: !127)
!132 = !DILocation(line: 306, column: 30, scope: !127)
!133 = !DILocation(line: 305, column: 33, scope: !127)
!134 = distinct !DISubprogram(name: "Checker.has_func", linkageName: "Checker.has_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136}
!136 = !DILocalVariable(name: "found", scope: !134, file: !1, line: 311, type: !9)
!137 = !DILocation(line: 311, column: 9, scope: !134)
!138 = !DILocation(line: 311, scope: !134)
!139 = !DILocation(line: 314, column: 30, scope: !134)
!140 = !DILocation(line: 313, column: 33, scope: !134)
!141 = !DILocation(line: 319, column: 9, scope: !83)
!142 = !DILocation(line: 319, scope: !83)
!143 = !DILocation(line: 322, column: 34, scope: !83)

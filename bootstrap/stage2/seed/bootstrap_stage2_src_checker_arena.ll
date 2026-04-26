; ModuleID = 'bootstrap/stage2/src/checker/arena.vl'
source_filename = "bootstrap/stage2/src/checker/arena.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Type = type { i8, i64 }
%Expr = type { i8, i64 }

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
@.vstr.18 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"type_name(receiver_type)}\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"create\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"destroy\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.23 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"alloc_slice\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"reset\00" }>
@.vstr.25 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"unknown Arena method '\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.27 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"Arena.create() does not take type arguments\00" }>
@.vstr.28 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"Arena.create() takes no arguments, got \00" }>
@.vstr.29 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.31 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"Arena.destroy() does not take type arguments\00" }>
@.vstr.32 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"Arena.destroy() takes no arguments, got \00" }>
@.vstr.33 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.34 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Arena.destroy\00" }>
@.vstr.35 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Arena.alloc\00" }>
@.vstr.36 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cannot allocate type '\00" }>
@.vstr.37 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"type_name(&alloc_type)}\00" }>
@.vstr.38 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"' in arena\00" }>
@.vstr.39 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"Arena.alloc_slice() requires 1 type argument, got \00" }>
@.vstr.40 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"call.type_args.len()}\00" }>
@.vstr.41 = internal constant <{ i64, [58 x i8] }> <{ i64 57, [58 x i8] c"Arena.alloc_slice<T>(size) requires 1 size argument, got \00" }>
@.vstr.42 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.43 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cannot allocate type '\00" }>
@.vstr.44 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"type_name(&alloc_type)}\00" }>
@.vstr.45 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"' in arena\00" }>
@.vstr.46 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"Arena.alloc_slice() requires 2 arguments (type, size), got \00" }>
@.vstr.47 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.48 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cannot allocate type '\00" }>
@.vstr.49 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"type_name(&alloc_type)}\00" }>
@.vstr.50 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"' in arena\00" }>
@.vstr.51 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"Arena.alloc_slice() requires a valid type as first argument\00" }>
@.vstr.52 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"Arena.reset() does not take type arguments\00" }>
@.vstr.53 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"Arena.reset() takes no arguments, got \00" }>
@.vstr.54 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.55 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Arena.reset\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.57 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.58 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.59 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"Arena type not registered\00" }>
@.vstr.60 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"() requires &mut Arena, got &Arena\00" }>
@.vstr.61 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"() requires exactly 1 type argument, got \00" }>
@.vstr.62 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"call.type_args.len()}\00" }>
@.vstr.63 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"<T>() takes no value arguments, got \00" }>
@.vstr.64 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.65 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"() requires exactly 1 type argument, got \00" }>
@.vstr.66 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.67 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"() requires a valid type argument\00" }>

define internal ptr @make_arena_type() !dbg !2 {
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
  %enum.ptr = call ptr @Type.Struct(i64 %struct.i64), !dbg !5
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !5
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare ptr @Type.Struct(i64)

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define void @Checker.register_arena_type(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %call = call ptr @make_arena_type(), !dbg !16
  %r.nat = ptrtoint ptr %call to i64, !dbg !16
  %arena_type = alloca i64, align 8, !dbg !16
  store i64 %r.nat, ptr %arena_type, align 8, !dbg !16
    #dbg_declare(ptr %arena_type, !8, !DIExpression(), !17)
  %self1 = load i64, ptr %self, align 8, !dbg !16
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !16
  %fget = call i64 @Checker.__field_get_types(ptr %xm.ptr), !dbg !16
  %call2 = call i64 @Map.set(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %r.nat), !dbg !16
  %self3 = load i64, ptr %self, align 8, !dbg !16
  %xm.ptr4 = inttoptr i64 %self3 to ptr, !dbg !16
  %fget5 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr4), !dbg !16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !16
  %call6 = call i64 @List.new(), !dbg !16
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %call6, ptr %field7, align 8, !dbg !16
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 %r.nat, ptr %field8, align 8, !dbg !16
  %call9 = call i64 @List.new(), !dbg !16
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !16
  store i64 %call9, ptr %field10, align 8, !dbg !16
  %call11 = call i64 @List.new(), !dbg !16
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !16
  store i64 %call11, ptr %field12, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %call13 = call i64 @Map.set(i64 %fget5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %struct.i64), !dbg !16
  %destroy_params = alloca i64, align 8, !dbg !18
  %call14 = call i64 @List.new(), !dbg !18
  store i64 %call14, ptr %destroy_params, align 8, !dbg !18
    #dbg_declare(ptr %destroy_params, !10, !DIExpression(), !19)
  %destroy_params15 = load i64, ptr %destroy_params, align 8, !dbg !18
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !18
  store i64 1, ptr %field17, align 8, !dbg !18
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !18
  store i64 %r.nat, ptr %field18, align 8, !dbg !18
  %struct.i6419 = ptrtoint ptr %struct16 to i64, !dbg !18
  %enum.ptr = call ptr @Type.Ref(i64 %struct.i6419), !dbg !18
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !18
  %call20 = call i64 @List.push(i64 %destroy_params15, i64 %enum.i64), !dbg !18
  %self21 = load i64, ptr %self, align 8, !dbg !18
  %xm.ptr22 = inttoptr i64 %self21 to ptr, !dbg !18
  %fget23 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr22), !dbg !18
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !18
  %destroy_params26 = load i64, ptr %destroy_params, align 8, !dbg !18
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !18
  store i64 %destroy_params26, ptr %field27, align 8, !dbg !18
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !18
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !18
  store i64 %TYPE_VOID, ptr %field28, align 8, !dbg !18
  %call29 = call i64 @List.new(), !dbg !18
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 3, !dbg !18
  store i64 %call29, ptr %field30, align 8, !dbg !18
  %call31 = call i64 @List.new(), !dbg !18
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 4, !dbg !18
  store i64 %call31, ptr %field32, align 8, !dbg !18
  %struct.i6433 = ptrtoint ptr %struct24 to i64, !dbg !18
  %call34 = call i64 @Map.set(i64 %fget23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %struct.i6433), !dbg !18
  %alloc_params = alloca i64, align 8, !dbg !20
  %call35 = call i64 @List.new(), !dbg !20
  store i64 %call35, ptr %alloc_params, align 8, !dbg !20
    #dbg_declare(ptr %alloc_params, !11, !DIExpression(), !21)
  %alloc_params36 = load i64, ptr %alloc_params, align 8, !dbg !20
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !20
  store i64 0, ptr %field38, align 8, !dbg !20
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !20
  store i64 %r.nat, ptr %field39, align 8, !dbg !20
  %struct.i6440 = ptrtoint ptr %struct37 to i64, !dbg !20
  %enum.ptr41 = call ptr @Type.Ref(i64 %struct.i6440), !dbg !20
  %enum.i6442 = ptrtoint ptr %enum.ptr41 to i64, !dbg !20
  %call43 = call i64 @List.push(i64 %alloc_params36, i64 %enum.i6442), !dbg !20
  %alloc_tparams = alloca i64, align 8, !dbg !22
  %call44 = call i64 @List.new(), !dbg !22
  store i64 %call44, ptr %alloc_tparams, align 8, !dbg !22
    #dbg_declare(ptr %alloc_tparams, !12, !DIExpression(), !23)
  %alloc_tparams45 = load i64, ptr %alloc_tparams, align 8, !dbg !22
  %call46 = call i64 @List.push(i64 %alloc_tparams45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !22
  %self47 = load i64, ptr %self, align 8, !dbg !22
  %xm.ptr48 = inttoptr i64 %self47 to ptr, !dbg !22
  %fget49 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr48), !dbg !22
  %struct50 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 0, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field51, align 8, !dbg !22
  %alloc_params52 = load i64, ptr %alloc_params, align 8, !dbg !22
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 1, !dbg !22
  store i64 %alloc_params52, ptr %field53, align 8, !dbg !22
  %struct54 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field55 = getelementptr inbounds nuw { i64, i64 }, ptr %struct54, i32 0, i32 0, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field55, align 8, !dbg !22
  %call56 = call i64 @List.new(), !dbg !22
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %struct54, i32 0, i32 1, !dbg !22
  store i64 %call56, ptr %field57, align 8, !dbg !22
  %struct.i6458 = ptrtoint ptr %struct54 to i64, !dbg !22
  %enum.ptr59 = call ptr @Type.TypeParam(i64 %struct.i6458), !dbg !22
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !22
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 2, !dbg !22
  store i64 %enum.i6460, ptr %field61, align 8, !dbg !22
  %alloc_tparams62 = load i64, ptr %alloc_tparams, align 8, !dbg !22
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 3, !dbg !22
  store i64 %alloc_tparams62, ptr %field63, align 8, !dbg !22
  %call64 = call i64 @List.new(), !dbg !22
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct50, i32 0, i32 4, !dbg !22
  store i64 %call64, ptr %field65, align 8, !dbg !22
  %struct.i6466 = ptrtoint ptr %struct50 to i64, !dbg !22
  %call67 = call i64 @Map.set(i64 %fget49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %struct.i6466), !dbg !22
  %slice_params = alloca i64, align 8, !dbg !24
  %call68 = call i64 @List.new(), !dbg !24
  store i64 %call68, ptr %slice_params, align 8, !dbg !24
    #dbg_declare(ptr %slice_params, !13, !DIExpression(), !25)
  %slice_params69 = load i64, ptr %slice_params, align 8, !dbg !24
  %struct70 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %field71 = getelementptr inbounds nuw { i64, i64 }, ptr %struct70, i32 0, i32 0, !dbg !24
  store i64 0, ptr %field71, align 8, !dbg !24
  %field72 = getelementptr inbounds nuw { i64, i64 }, ptr %struct70, i32 0, i32 1, !dbg !24
  store i64 %r.nat, ptr %field72, align 8, !dbg !24
  %struct.i6473 = ptrtoint ptr %struct70 to i64, !dbg !24
  %enum.ptr74 = call ptr @Type.Ref(i64 %struct.i6473), !dbg !24
  %enum.i6475 = ptrtoint ptr %enum.ptr74 to i64, !dbg !24
  %call76 = call i64 @List.push(i64 %slice_params69, i64 %enum.i6475), !dbg !24
  %slice_params77 = load i64, ptr %slice_params, align 8, !dbg !24
  %TYPE_U64 = load i64, ptr @TYPE_U64, align 8, !dbg !24
  %call78 = call i64 @List.push(i64 %slice_params77, i64 %TYPE_U64), !dbg !24
  %slice_tparams = alloca i64, align 8, !dbg !26
  %call79 = call i64 @List.new(), !dbg !26
  store i64 %call79, ptr %slice_tparams, align 8, !dbg !26
    #dbg_declare(ptr %slice_tparams, !14, !DIExpression(), !27)
  %slice_tparams80 = load i64, ptr %slice_tparams, align 8, !dbg !26
  %call81 = call i64 @List.push(i64 %slice_tparams80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !26
  %self82 = load i64, ptr %self, align 8, !dbg !26
  %xm.ptr83 = inttoptr i64 %self82 to ptr, !dbg !26
  %fget84 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr83), !dbg !26
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !26
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field86, align 8, !dbg !26
  %slice_params87 = load i64, ptr %slice_params, align 8, !dbg !26
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !26
  store i64 %slice_params87, ptr %field88, align 8, !dbg !26
  %struct89 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct89, i32 0, i32 0, !dbg !26
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field90, align 8, !dbg !26
  %call91 = call i64 @List.new(), !dbg !26
  %field92 = getelementptr inbounds nuw { i64, i64 }, ptr %struct89, i32 0, i32 1, !dbg !26
  store i64 %call91, ptr %field92, align 8, !dbg !26
  %struct.i6493 = ptrtoint ptr %struct89 to i64, !dbg !26
  %enum.ptr94 = call ptr @Type.TypeParam(i64 %struct.i6493), !dbg !26
  %enum.i6495 = ptrtoint ptr %enum.ptr94 to i64, !dbg !26
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 2, !dbg !26
  store i64 %enum.i6495, ptr %field96, align 8, !dbg !26
  %slice_tparams97 = load i64, ptr %slice_tparams, align 8, !dbg !26
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 3, !dbg !26
  store i64 %slice_tparams97, ptr %field98, align 8, !dbg !26
  %call99 = call i64 @List.new(), !dbg !26
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 4, !dbg !26
  store i64 %call99, ptr %field100, align 8, !dbg !26
  %struct.i64101 = ptrtoint ptr %struct85 to i64, !dbg !26
  %call102 = call i64 @Map.set(i64 %fget84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %struct.i64101), !dbg !26
  %reset_params = alloca i64, align 8, !dbg !28
  %call103 = call i64 @List.new(), !dbg !28
  store i64 %call103, ptr %reset_params, align 8, !dbg !28
    #dbg_declare(ptr %reset_params, !15, !DIExpression(), !29)
  %reset_params104 = load i64, ptr %reset_params, align 8, !dbg !28
  %struct105 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field106 = getelementptr inbounds nuw { i64, i64 }, ptr %struct105, i32 0, i32 0, !dbg !28
  store i64 1, ptr %field106, align 8, !dbg !28
  %field107 = getelementptr inbounds nuw { i64, i64 }, ptr %struct105, i32 0, i32 1, !dbg !28
  store i64 %r.nat, ptr %field107, align 8, !dbg !28
  %struct.i64108 = ptrtoint ptr %struct105 to i64, !dbg !28
  %enum.ptr109 = call ptr @Type.Ref(i64 %struct.i64108), !dbg !28
  %enum.i64110 = ptrtoint ptr %enum.ptr109 to i64, !dbg !28
  %call111 = call i64 @List.push(i64 %reset_params104, i64 %enum.i64110), !dbg !28
  %self112 = load i64, ptr %self, align 8, !dbg !28
  %xm.ptr113 = inttoptr i64 %self112 to ptr, !dbg !28
  %fget114 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr113), !dbg !28
  %struct115 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 0, !dbg !28
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field116, align 8, !dbg !28
  %reset_params117 = load i64, ptr %reset_params, align 8, !dbg !28
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 1, !dbg !28
  store i64 %reset_params117, ptr %field118, align 8, !dbg !28
  %TYPE_VOID119 = load i64, ptr @TYPE_VOID, align 8, !dbg !28
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 2, !dbg !28
  store i64 %TYPE_VOID119, ptr %field120, align 8, !dbg !28
  %call121 = call i64 @List.new(), !dbg !28
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 3, !dbg !28
  store i64 %call121, ptr %field122, align 8, !dbg !28
  %call123 = call i64 @List.new(), !dbg !28
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 4, !dbg !28
  store i64 %call123, ptr %field124, align 8, !dbg !28
  %struct.i64125 = ptrtoint ptr %struct115 to i64, !dbg !28
  %call126 = call i64 @Map.set(i64 %fget114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %struct.i64125), !dbg !28
  ret void, !dbg !28
}

declare i64 @Map.set(i64, i64, i64)

declare i64 @Checker.__field_get_types(i64)

declare i64 @Checker.__field_get_funcs(i64)

declare i64 @List.push(i64, i64)

declare ptr @Type.Ref(i64)

declare ptr @Type.TypeParam(i64)

define ptr @Checker.check_arena_method_call(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !30 {
entry:
  %self = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %self, align 8, !dbg !28
  %call = alloca ptr, align 8, !dbg !28
  store ptr %1, ptr %call, align 8, !dbg !28
  %receiver_type = alloca ptr, align 8, !dbg !28
  store ptr %2, ptr %receiver_type, align 8, !dbg !28
  %method_name = alloca ptr, align 8, !dbg !28
  store ptr %3, ptr %method_name, align 8, !dbg !28
  %self1 = load i64, ptr %self, align 8, !dbg !28
  %receiver_type2 = load ptr, ptr %receiver_type, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %receiver_type2 to i64, !dbg !28
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !28
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !28
  %call4 = call i1 @Checker.is_arena_type(ptr %a.ptr, ptr %a.ptr3), !dbg !28
  %p.nat = zext i1 %call4 to i64, !dbg !28
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !28
  %not = zext i1 %not.cmp to i64, !dbg !28
  %cond = trunc i64 %not to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !28
  %call6 = load i64, ptr %call, align 8, !dbg !28
  %xm.ptr = inttoptr i64 %call6 to ptr, !dbg !28
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !28
  %method_name7 = load ptr, ptr %method_name, align 8, !dbg !28
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %method_name7), !dbg !28
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !28
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !28
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !28
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !28
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !28
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !28
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !28
  %call14 = call i64 @Checker.error(i64 %self5, i64 %fget, i64 %concat.i6413), !dbg !28
  %etag = call ptr @Type.Error(), !dbg !31
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !31
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %method_name15 = load ptr, ptr %method_name, align 8, !dbg !31
  %v.i6416 = ptrtoint ptr %method_name15 to i64, !dbg !31
  %streq = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !31
  %cond17 = trunc i64 %streq to i1, !dbg !31
  br i1 %cond17, label %then18, label %else19, !dbg !31

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !32
  %call22 = load i64, ptr %call, align 8, !dbg !32
  %a.ptr23 = inttoptr i64 %self21 to ptr, !dbg !32
  %a.ptr24 = inttoptr i64 %call22 to ptr, !dbg !32
  %call25 = call i64 @Checker.check_arena_create(ptr %a.ptr23, ptr %a.ptr24), !dbg !32
  %ret.ptr26 = inttoptr i64 %call25 to ptr, !dbg !32
  ret ptr %ret.ptr26, !dbg !32

else19:                                           ; preds = %merge
  br label %merge20, !dbg !32

merge20:                                          ; preds = %else19
  %method_name27 = load ptr, ptr %method_name, align 8, !dbg !32
  %v.i6428 = ptrtoint ptr %method_name27 to i64, !dbg !32
  %streq29 = call i64 @str_eq(i64 %v.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !32
  %cond30 = trunc i64 %streq29 to i1, !dbg !32
  br i1 %cond30, label %then31, label %else32, !dbg !32

then31:                                           ; preds = %merge20
  %self34 = load i64, ptr %self, align 8, !dbg !33
  %call35 = load i64, ptr %call, align 8, !dbg !33
  %receiver_type36 = load ptr, ptr %receiver_type, align 8, !dbg !33
  %v.i6437 = ptrtoint ptr %receiver_type36 to i64, !dbg !33
  %a.ptr38 = inttoptr i64 %self34 to ptr, !dbg !33
  %a.ptr39 = inttoptr i64 %call35 to ptr, !dbg !33
  %a.ptr40 = inttoptr i64 %v.i6437 to ptr, !dbg !33
  %call41 = call i64 @Checker.check_arena_destroy(ptr %a.ptr38, ptr %a.ptr39, ptr %a.ptr40), !dbg !33
  %ret.ptr42 = inttoptr i64 %call41 to ptr, !dbg !33
  ret ptr %ret.ptr42, !dbg !33

else32:                                           ; preds = %merge20
  br label %merge33, !dbg !33

merge33:                                          ; preds = %else32
  %method_name43 = load ptr, ptr %method_name, align 8, !dbg !33
  %v.i6444 = ptrtoint ptr %method_name43 to i64, !dbg !33
  %streq45 = call i64 @str_eq(i64 %v.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !33
  %cond46 = trunc i64 %streq45 to i1, !dbg !33
  br i1 %cond46, label %then47, label %else48, !dbg !33

then47:                                           ; preds = %merge33
  %self50 = load i64, ptr %self, align 8, !dbg !34
  %call51 = load i64, ptr %call, align 8, !dbg !34
  %receiver_type52 = load ptr, ptr %receiver_type, align 8, !dbg !34
  %v.i6453 = ptrtoint ptr %receiver_type52 to i64, !dbg !34
  %a.ptr54 = inttoptr i64 %self50 to ptr, !dbg !34
  %a.ptr55 = inttoptr i64 %call51 to ptr, !dbg !34
  %a.ptr56 = inttoptr i64 %v.i6453 to ptr, !dbg !34
  %call57 = call i64 @Checker.check_arena_alloc(ptr %a.ptr54, ptr %a.ptr55, ptr %a.ptr56), !dbg !34
  %ret.ptr58 = inttoptr i64 %call57 to ptr, !dbg !34
  ret ptr %ret.ptr58, !dbg !34

else48:                                           ; preds = %merge33
  br label %merge49, !dbg !34

merge49:                                          ; preds = %else48
  %method_name59 = load ptr, ptr %method_name, align 8, !dbg !34
  %v.i6460 = ptrtoint ptr %method_name59 to i64, !dbg !34
  %streq61 = call i64 @str_eq(i64 %v.i6460, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !34
  %cond62 = trunc i64 %streq61 to i1, !dbg !34
  br i1 %cond62, label %then63, label %else64, !dbg !34

then63:                                           ; preds = %merge49
  %self66 = load i64, ptr %self, align 8, !dbg !35
  %call67 = load i64, ptr %call, align 8, !dbg !35
  %receiver_type68 = load ptr, ptr %receiver_type, align 8, !dbg !35
  %v.i6469 = ptrtoint ptr %receiver_type68 to i64, !dbg !35
  %a.ptr70 = inttoptr i64 %self66 to ptr, !dbg !35
  %a.ptr71 = inttoptr i64 %call67 to ptr, !dbg !35
  %a.ptr72 = inttoptr i64 %v.i6469 to ptr, !dbg !35
  %call73 = call i64 @Checker.check_arena_alloc_slice(ptr %a.ptr70, ptr %a.ptr71, ptr %a.ptr72), !dbg !35
  %ret.ptr74 = inttoptr i64 %call73 to ptr, !dbg !35
  ret ptr %ret.ptr74, !dbg !35

else64:                                           ; preds = %merge49
  br label %merge65, !dbg !35

merge65:                                          ; preds = %else64
  %method_name75 = load ptr, ptr %method_name, align 8, !dbg !35
  %v.i6476 = ptrtoint ptr %method_name75 to i64, !dbg !35
  %streq77 = call i64 @str_eq(i64 %v.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !35
  %cond78 = trunc i64 %streq77 to i1, !dbg !35
  br i1 %cond78, label %then79, label %else80, !dbg !35

then79:                                           ; preds = %merge65
  %self82 = load i64, ptr %self, align 8, !dbg !36
  %call83 = load i64, ptr %call, align 8, !dbg !36
  %receiver_type84 = load ptr, ptr %receiver_type, align 8, !dbg !36
  %v.i6485 = ptrtoint ptr %receiver_type84 to i64, !dbg !36
  %a.ptr86 = inttoptr i64 %self82 to ptr, !dbg !36
  %a.ptr87 = inttoptr i64 %call83 to ptr, !dbg !36
  %a.ptr88 = inttoptr i64 %v.i6485 to ptr, !dbg !36
  %call89 = call i64 @Checker.check_arena_reset(ptr %a.ptr86, ptr %a.ptr87, ptr %a.ptr88), !dbg !36
  %ret.ptr90 = inttoptr i64 %call89 to ptr, !dbg !36
  ret ptr %ret.ptr90, !dbg !36

else80:                                           ; preds = %merge65
  br label %merge81, !dbg !36

merge81:                                          ; preds = %else80
  %self91 = load i64, ptr %self, align 8, !dbg !36
  %call92 = load i64, ptr %call, align 8, !dbg !36
  %xm.ptr93 = inttoptr i64 %call92 to ptr, !dbg !36
  %fget94 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr93), !dbg !36
  %method_name95 = load ptr, ptr %method_name, align 8, !dbg !36
  %concat96 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %method_name95), !dbg !36
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !36
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !36
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !36
  %call100 = call i64 @Checker.error(i64 %self91, i64 %fget94, i64 %concat.i6499), !dbg !36
  %etag101 = call ptr @Type.Error(), !dbg !37
  %enum.i64102 = ptrtoint ptr %etag101 to i64, !dbg !37
  %ret.ptr103 = inttoptr i64 %enum.i64102 to ptr, !dbg !37
  ret ptr %ret.ptr103, !dbg !37
}

define i1 @Checker.is_arena_type(ptr %0, ptr %1) !dbg !38 {
entry:
  %self = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %self, align 8, !dbg !39
  %t = alloca ptr, align 8, !dbg !39
  store ptr %1, ptr %t, align 8, !dbg !39
  %t1 = load ptr, ptr %t, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !39
  %match.res = alloca i64, align 8, !dbg !39
  store i64 0, ptr %match.res, align 8, !dbg !39
  %is.null = icmp eq i64 %v.i64, 0, !dbg !39
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !39

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !39
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !39
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !39
  br label %tag.done, !dbg !39

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !39
  br label %tag.done, !dbg !39

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !39
  %ctor.ptr = call ptr @Type.Struct(), !dbg !39
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !39
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !39
  %ctag = zext i8 %ctag.i8 to i64, !dbg !39
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !39
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !39

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  %r.i118 = trunc i64 %match.val to i1, !dbg !41
  ret i1 %r.i118, !dbg !41

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !39
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !39
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !39
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  %name = load i64, ptr %field, align 8, !dbg !42
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !42
  %r.i1 = trunc i64 %streq to i1, !dbg !42
  ret i1 %r.i1, !dbg !42

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Ref(), !dbg !42
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !42
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !42
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !42
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !42
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !42

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !42
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !42
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !42
  %self12 = load i64, ptr %self, align 8, !dbg !43
  %s.ptr13 = inttoptr i64 %payload11 to ptr, !dbg !43
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !43
  %elem = load i64, ptr %field14, align 8, !dbg !43
  %a.ptr = inttoptr i64 %self12 to ptr, !dbg !43
  %a.ptr15 = inttoptr i64 %elem to ptr, !dbg !43
  %call = call i1 @Checker.is_arena_type(ptr %a.ptr, ptr %a.ptr15), !dbg !43
  %p.nat = zext i1 %call to i64, !dbg !43
  %r.i116 = trunc i64 %p.nat to i1, !dbg !43
  ret i1 %r.i116, !dbg !43

match.next8:                                      ; preds = %match.next
  br label %match.arm17, !dbg !43

match.arm17:                                      ; preds = %match.next8
  ret i1 false, !dbg !41
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @Type.Error()

declare i64 @str_eq(ptr, ptr)

define i64 @Checker.check_arena_create(ptr %0, ptr %1) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %self, align 8, !dbg !37
  %call = alloca ptr, align 8, !dbg !37
  store ptr %1, ptr %call, align 8, !dbg !37
  %call1 = load i64, ptr %call, align 8, !dbg !37
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !37
  %fget = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr), !dbg !37
  %call2 = call i64 @List.len(i64 %fget), !dbg !37
  %ne = icmp ne i64 %call2, 0, !dbg !37
  %ne.i64 = zext i1 %ne to i64, !dbg !37
  %cond = trunc i64 %ne.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !37
  %call4 = load i64, ptr %call, align 8, !dbg !37
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !37
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !37
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !37
  br label %merge, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !37
  %call8 = load i64, ptr %call, align 8, !dbg !37
  %xm.ptr9 = inttoptr i64 %call8 to ptr, !dbg !37
  %fget10 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr9), !dbg !37
  %call11 = call i64 @List.len(i64 %fget10), !dbg !37
  %ne12 = icmp ne i64 %call11, 0, !dbg !37
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !37
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !37
  br i1 %cond14, label %then15, label %else16, !dbg !37

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !37
  %call19 = load i64, ptr %call, align 8, !dbg !37
  %xm.ptr20 = inttoptr i64 %call19 to ptr, !dbg !37
  %fget21 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr20), !dbg !37
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !37
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !37
  %call22 = call i64 @Checker.error(i64 %self18, i64 %fget21, i64 %concat.i64), !dbg !37
  br label %merge17, !dbg !37

else16:                                           ; preds = %merge
  br label %merge17, !dbg !37

merge17:                                          ; preds = %else16, %then15
  %ifval23 = phi i64 [ %call22, %then15 ], [ 0, %else16 ], !dbg !37
  %self24 = load i64, ptr %self, align 8, !dbg !47
  %xm.ptr25 = inttoptr i64 %self24 to ptr, !dbg !47
  %fget26 = call i64 @Checker.__field_get_types(ptr %xm.ptr25), !dbg !47
  %call27 = call i64 @Map.get(i64 %fget26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !47
  %found = alloca i64, align 8, !dbg !47
  store i64 %call27, ptr %found, align 8, !dbg !47
    #dbg_declare(ptr %found, !46, !DIExpression(), !48)
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %call27, 255, !dbg !47
  %tag.val = call i64 @Option.Some(), !dbg !47
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !49
  ret i64 %match.val, !dbg !49

match.arm:                                        ; preds = %merge17
  %payload = ashr i64 %call27, 8, !dbg !47
  ret i64 %payload, !dbg !50

match.next:                                       ; preds = %merge17
  %tag.val29 = call i64 @Option.None(), !dbg !50
  %match.cmp30 = icmp eq i64 %tag, %tag.val29, !dbg !50
  br i1 %match.cmp30, label %match.arm28, label %match.end, !dbg !50

match.arm28:                                      ; preds = %match.next
  %etag = call ptr @Type.Error(), !dbg !49
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !49
  ret i64 %enum.i64, !dbg !49
}

define i64 @Checker.check_arena_destroy(ptr %0, ptr %1, ptr %2) !dbg !51 {
entry:
  %self = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %self, align 8, !dbg !49
  %call = alloca ptr, align 8, !dbg !49
  store ptr %1, ptr %call, align 8, !dbg !49
  %receiver_type = alloca ptr, align 8, !dbg !49
  store ptr %2, ptr %receiver_type, align 8, !dbg !49
  %call1 = load i64, ptr %call, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !49
  %fget = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr), !dbg !49
  %call2 = call i64 @List.len(i64 %fget), !dbg !49
  %ne = icmp ne i64 %call2, 0, !dbg !49
  %ne.i64 = zext i1 %ne to i64, !dbg !49
  %cond = trunc i64 %ne.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !49
  %call4 = load i64, ptr %call, align 8, !dbg !49
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !49
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !49
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !49
  br label %merge, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !49
  %call8 = load i64, ptr %call, align 8, !dbg !49
  %xm.ptr9 = inttoptr i64 %call8 to ptr, !dbg !49
  %fget10 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr9), !dbg !49
  %call11 = call i64 @List.len(i64 %fget10), !dbg !49
  %ne12 = icmp ne i64 %call11, 0, !dbg !49
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !49
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !49
  br i1 %cond14, label %then15, label %else16, !dbg !49

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !49
  %call19 = load i64, ptr %call, align 8, !dbg !49
  %xm.ptr20 = inttoptr i64 %call19 to ptr, !dbg !49
  %fget21 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr20), !dbg !49
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !49
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !49
  %call22 = call i64 @Checker.error(i64 %self18, i64 %fget21, i64 %concat.i64), !dbg !49
  br label %merge17, !dbg !49

else16:                                           ; preds = %merge
  br label %merge17, !dbg !49

merge17:                                          ; preds = %else16, %then15
  %ifval23 = phi i64 [ %call22, %then15 ], [ 0, %else16 ], !dbg !49
  %self24 = load i64, ptr %self, align 8, !dbg !49
  %call25 = load i64, ptr %call, align 8, !dbg !49
  %receiver_type26 = load ptr, ptr %receiver_type, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %receiver_type26 to i64, !dbg !49
  %a.ptr = inttoptr i64 %self24 to ptr, !dbg !49
  %a.ptr27 = inttoptr i64 %call25 to ptr, !dbg !49
  %a.ptr28 = inttoptr i64 %v.i64 to ptr, !dbg !49
  call void @Checker.require_mutable_receiver(ptr %a.ptr, ptr %a.ptr27, ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !52
  ret i64 %TYPE_VOID, !dbg !52
}

define i64 @Checker.check_arena_alloc(ptr %0, ptr %1, ptr %2) !dbg !53 {
entry:
  %self = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %self, align 8, !dbg !52
  %call = alloca ptr, align 8, !dbg !52
  store ptr %1, ptr %call, align 8, !dbg !52
  %receiver_type = alloca ptr, align 8, !dbg !52
  store ptr %2, ptr %receiver_type, align 8, !dbg !52
  %self1 = load i64, ptr %self, align 8, !dbg !56
  %call2 = load i64, ptr %call, align 8, !dbg !56
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !56
  %a.ptr3 = inttoptr i64 %call2 to ptr, !dbg !56
  %call4 = call ptr @Checker.resolve_arena_type_arg(ptr %a.ptr, ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !56
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !56
  %resolved = alloca i64, align 8, !dbg !56
  store i64 %r.nat, ptr %resolved, align 8, !dbg !56
    #dbg_declare(ptr %resolved, !55, !DIExpression(), !57)
  %match.res = alloca i64, align 8, !dbg !56
  store i64 0, ptr %match.res, align 8, !dbg !56
  %tag = and i64 %r.nat, 255, !dbg !56
  %tag.val = call i64 @Option.Some(), !dbg !56
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !56
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !56

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !58
  ret i64 %match.val, !dbg !58

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %r.nat, 8, !dbg !56
  %self5 = load i64, ptr %self, align 8, !dbg !56
  %a.ptr6 = inttoptr i64 %self5 to ptr, !dbg !56
  %a.ptr7 = inttoptr i64 %payload to ptr, !dbg !56
  %call8 = call i1 @Checker.is_allocatable(ptr %a.ptr6, ptr %a.ptr7), !dbg !56
  %p.nat = zext i1 %call8 to i64, !dbg !56
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !56
  %not = zext i1 %not.cmp to i64, !dbg !56
  %cond = trunc i64 %not to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

match.next:                                       ; preds = %entry
  %tag.val17 = call i64 @Option.None(), !dbg !59
  %match.cmp18 = icmp eq i64 %tag, %tag.val17, !dbg !59
  br i1 %match.cmp18, label %match.arm16, label %match.end, !dbg !59

then:                                             ; preds = %match.arm
  %self9 = load i64, ptr %self, align 8, !dbg !56
  %call10 = load i64, ptr %call, align 8, !dbg !56
  %xm.ptr = inttoptr i64 %call10 to ptr, !dbg !56
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !56
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !56
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !56
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !56
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !56
  %call13 = call i64 @Checker.error(i64 %self9, i64 %fget, i64 %concat.i6412), !dbg !56
  %etag = call ptr @Type.Error(), !dbg !60
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !60
  ret i64 %enum.i64, !dbg !60

else:                                             ; preds = %match.arm
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 0, ptr %field, align 8, !dbg !59
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %payload, ptr %field14, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  %enum.ptr = call ptr @Type.Ref(i64 %struct.i64), !dbg !59
  %enum.i6415 = ptrtoint ptr %enum.ptr to i64, !dbg !59
  ret i64 %enum.i6415, !dbg !59

match.arm16:                                      ; preds = %match.next
  %etag19 = call ptr @Type.Error(), !dbg !58
  %enum.i6420 = ptrtoint ptr %etag19 to i64, !dbg !58
  ret i64 %enum.i6420, !dbg !58
}

define i64 @Checker.check_arena_alloc_slice(ptr %0, ptr %1, ptr %2) !dbg !61 {
entry:
  %self = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %self, align 8, !dbg !58
  %call = alloca ptr, align 8, !dbg !58
  store ptr %1, ptr %call, align 8, !dbg !58
  %receiver_type = alloca ptr, align 8, !dbg !58
  store ptr %2, ptr %receiver_type, align 8, !dbg !58
  %call1 = load i64, ptr %call, align 8, !dbg !58
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !58
  %fget = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr), !dbg !58
  %call2 = call i64 @List.len(i64 %fget), !dbg !58
  %gt = icmp sgt i64 %call2, 0, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  %call3 = load i64, ptr %call, align 8, !dbg !58
  %xm.ptr4 = inttoptr i64 %call3 to ptr, !dbg !58
  %fget5 = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr4), !dbg !58
  %call6 = call i64 @List.len(i64 %fget5), !dbg !58
  %ne = icmp ne i64 %call6, 1, !dbg !58
  %ne.i64 = zext i1 %ne to i64, !dbg !58
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !58
  br i1 %cond7, label %then8, label %else9, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %call59 = load i64, ptr %call, align 8, !dbg !65
  %xm.ptr60 = inttoptr i64 %call59 to ptr, !dbg !65
  %fget61 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr60), !dbg !65
  %call62 = call i64 @List.len(i64 %fget61), !dbg !65
  %ne63 = icmp ne i64 %call62, 2, !dbg !65
  %ne.i6464 = zext i1 %ne63 to i64, !dbg !65
  %cond65 = trunc i64 %ne.i6464 to i1, !dbg !65
  br i1 %cond65, label %then66, label %else67, !dbg !65

then8:                                            ; preds = %then
  %self11 = load i64, ptr %self, align 8, !dbg !58
  %call12 = load i64, ptr %call, align 8, !dbg !58
  %xm.ptr13 = inttoptr i64 %call12 to ptr, !dbg !58
  %fget14 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr13), !dbg !58
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !58
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !58
  %call15 = call i64 @Checker.error(i64 %self11, i64 %fget14, i64 %concat.i64), !dbg !58
  %etag = call ptr @Type.Error(), !dbg !66
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !66
  ret i64 %enum.i64, !dbg !66

else9:                                            ; preds = %then
  br label %merge10, !dbg !66

merge10:                                          ; preds = %else9
  %call16 = load i64, ptr %call, align 8, !dbg !66
  %xm.ptr17 = inttoptr i64 %call16 to ptr, !dbg !66
  %fget18 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr17), !dbg !66
  %call19 = call i64 @List.len(i64 %fget18), !dbg !66
  %ne20 = icmp ne i64 %call19, 1, !dbg !66
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !66
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !66
  br i1 %cond22, label %then23, label %else24, !dbg !66

then23:                                           ; preds = %merge10
  %self26 = load i64, ptr %self, align 8, !dbg !66
  %call27 = load i64, ptr %call, align 8, !dbg !66
  %xm.ptr28 = inttoptr i64 %call27 to ptr, !dbg !66
  %fget29 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr28), !dbg !66
  %concat30 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !66
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !66
  %call32 = call i64 @Checker.error(i64 %self26, i64 %fget29, i64 %concat.i6431), !dbg !66
  %etag33 = call ptr @Type.Error(), !dbg !67
  %enum.i6434 = ptrtoint ptr %etag33 to i64, !dbg !67
  ret i64 %enum.i6434, !dbg !67

else24:                                           ; preds = %merge10
  br label %merge25, !dbg !67

merge25:                                          ; preds = %else24
  %self35 = load i64, ptr %self, align 8, !dbg !68
  %call36 = load i64, ptr %call, align 8, !dbg !68
  %xm.ptr37 = inttoptr i64 %call36 to ptr, !dbg !68
  %fget38 = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr37), !dbg !68
  %idx = call i64 @List.__index(i64 %fget38, i64 0), !dbg !68
  %call39 = call i64 @Checker.resolve_type(i64 %self35, i64 %idx), !dbg !68
  %alloc_type = alloca i64, align 8, !dbg !68
  store i64 %call39, ptr %alloc_type, align 8, !dbg !68
    #dbg_declare(ptr %alloc_type, !63, !DIExpression(), !69)
  %self40 = load i64, ptr %self, align 8, !dbg !68
  %a.ptr = inttoptr i64 %self40 to ptr, !dbg !68
  %a.ptr41 = inttoptr i64 %call39 to ptr, !dbg !68
  %call42 = call i1 @Checker.is_allocatable(ptr %a.ptr, ptr %a.ptr41), !dbg !68
  %p.nat = zext i1 %call42 to i64, !dbg !68
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !68
  %not = zext i1 %not.cmp to i64, !dbg !68
  %cond43 = trunc i64 %not to i1, !dbg !68
  br i1 %cond43, label %then44, label %else45, !dbg !68

then44:                                           ; preds = %merge25
  %self47 = load i64, ptr %self, align 8, !dbg !68
  %call48 = load i64, ptr %call, align 8, !dbg !68
  %xm.ptr49 = inttoptr i64 %call48 to ptr, !dbg !68
  %fget50 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr49), !dbg !68
  %concat51 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !68
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !68
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !68
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !68
  %call55 = call i64 @Checker.error(i64 %self47, i64 %fget50, i64 %concat.i6454), !dbg !68
  %etag56 = call ptr @Type.Error(), !dbg !70
  %enum.i6457 = ptrtoint ptr %etag56 to i64, !dbg !70
  ret i64 %enum.i6457, !dbg !70

else45:                                           ; preds = %merge25
  br label %merge46, !dbg !70

merge46:                                          ; preds = %else45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !65
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %call39, ptr %field, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  %enum.ptr = call ptr @Type.Slice(i64 %struct.i64), !dbg !65
  %enum.i6458 = ptrtoint ptr %enum.ptr to i64, !dbg !65
  ret i64 %enum.i6458, !dbg !65

then66:                                           ; preds = %merge
  %self69 = load i64, ptr %self, align 8, !dbg !65
  %call70 = load i64, ptr %call, align 8, !dbg !65
  %xm.ptr71 = inttoptr i64 %call70 to ptr, !dbg !65
  %fget72 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr71), !dbg !65
  %concat73 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !65
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !65
  %call75 = call i64 @Checker.error(i64 %self69, i64 %fget72, i64 %concat.i6474), !dbg !65
  %etag76 = call ptr @Type.Error(), !dbg !71
  %enum.i6477 = ptrtoint ptr %etag76 to i64, !dbg !71
  ret i64 %enum.i6477, !dbg !71

else67:                                           ; preds = %merge
  br label %merge68, !dbg !71

merge68:                                          ; preds = %else67
  %self78 = load i64, ptr %self, align 8, !dbg !72
  %call79 = load i64, ptr %call, align 8, !dbg !72
  %xm.ptr80 = inttoptr i64 %call79 to ptr, !dbg !72
  %fget81 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr80), !dbg !72
  %idx82 = call i64 @List.__index(i64 %fget81, i64 0), !dbg !72
  %a.ptr83 = inttoptr i64 %self78 to ptr, !dbg !72
  %a.ptr84 = inttoptr i64 %idx82 to ptr, !dbg !72
  %call85 = call ptr @Checker.resolve_type_arg_from_expr(ptr %a.ptr83, ptr %a.ptr84), !dbg !72
  %r.nat = ptrtoint ptr %call85 to i64, !dbg !72
  %type_from_arg = alloca i64, align 8, !dbg !72
  store i64 %r.nat, ptr %type_from_arg, align 8, !dbg !72
    #dbg_declare(ptr %type_from_arg, !64, !DIExpression(), !73)
  %match.res = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res, align 8, !dbg !72
  %tag = and i64 %r.nat, 255, !dbg !72
  %tag.val = call i64 @Option.Some(), !dbg !72
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !72
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !72

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !74
  ret i64 %match.val, !dbg !74

match.arm:                                        ; preds = %merge68
  %payload = ashr i64 %r.nat, 8, !dbg !72
  %self86 = load i64, ptr %self, align 8, !dbg !72
  %a.ptr87 = inttoptr i64 %self86 to ptr, !dbg !72
  %a.ptr88 = inttoptr i64 %payload to ptr, !dbg !72
  %call89 = call i1 @Checker.is_allocatable(ptr %a.ptr87, ptr %a.ptr88), !dbg !72
  %p.nat90 = zext i1 %call89 to i64, !dbg !72
  %not.cmp91 = icmp eq i64 %p.nat90, 0, !dbg !72
  %not92 = zext i1 %not.cmp91 to i64, !dbg !72
  %cond93 = trunc i64 %not92 to i1, !dbg !72
  br i1 %cond93, label %then94, label %else95, !dbg !72

match.next:                                       ; preds = %merge68
  %tag.val114 = call i64 @Option.None(), !dbg !75
  %match.cmp115 = icmp eq i64 %tag, %tag.val114, !dbg !75
  br i1 %match.cmp115, label %match.arm113, label %match.end, !dbg !75

then94:                                           ; preds = %match.arm
  %self97 = load i64, ptr %self, align 8, !dbg !72
  %call98 = load i64, ptr %call, align 8, !dbg !72
  %xm.ptr99 = inttoptr i64 %call98 to ptr, !dbg !72
  %fget100 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr99), !dbg !72
  %concat101 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !72
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !72
  %concat103 = call ptr @__vela_string_concat(i64 %concat.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !72
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !72
  %call105 = call i64 @Checker.error(i64 %self97, i64 %fget100, i64 %concat.i64104), !dbg !72
  %etag106 = call ptr @Type.Error(), !dbg !76
  %enum.i64107 = ptrtoint ptr %etag106 to i64, !dbg !76
  ret i64 %enum.i64107, !dbg !76

else95:                                           ; preds = %match.arm
  br label %merge96, !dbg !76

merge96:                                          ; preds = %else95
  %struct108 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !75
  %field109 = getelementptr inbounds nuw { i64 }, ptr %struct108, i32 0, i32 0, !dbg !75
  store i64 %payload, ptr %field109, align 8, !dbg !75
  %struct.i64110 = ptrtoint ptr %struct108 to i64, !dbg !75
  %enum.ptr111 = call ptr @Type.Slice(i64 %struct.i64110), !dbg !75
  %enum.i64112 = ptrtoint ptr %enum.ptr111 to i64, !dbg !75
  ret i64 %enum.i64112, !dbg !75

match.arm113:                                     ; preds = %match.next
  %self116 = load i64, ptr %self, align 8, !dbg !75
  %call117 = load i64, ptr %call, align 8, !dbg !75
  %xm.ptr118 = inttoptr i64 %call117 to ptr, !dbg !75
  %fget119 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr118), !dbg !75
  %call120 = call i64 @Checker.error(i64 %self116, i64 %fget119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !75
  %etag121 = call ptr @Type.Error(), !dbg !74
  %enum.i64122 = ptrtoint ptr %etag121 to i64, !dbg !74
  ret i64 %enum.i64122, !dbg !74
}

define i64 @Checker.check_arena_reset(ptr %0, ptr %1, ptr %2) !dbg !40 {
entry:
  %self = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %self, align 8, !dbg !74
  %call = alloca ptr, align 8, !dbg !74
  store ptr %1, ptr %call, align 8, !dbg !74
  %receiver_type = alloca ptr, align 8, !dbg !74
  store ptr %2, ptr %receiver_type, align 8, !dbg !74
  %call1 = load i64, ptr %call, align 8, !dbg !74
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !74
  %fget = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr), !dbg !74
  %call2 = call i64 @List.len(i64 %fget), !dbg !74
  %ne = icmp ne i64 %call2, 0, !dbg !74
  %ne.i64 = zext i1 %ne to i64, !dbg !74
  %cond = trunc i64 %ne.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !74
  %call4 = load i64, ptr %call, align 8, !dbg !74
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !74
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !74
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !74
  br label %merge, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !74
  %call8 = load i64, ptr %call, align 8, !dbg !74
  %xm.ptr9 = inttoptr i64 %call8 to ptr, !dbg !74
  %fget10 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr9), !dbg !74
  %call11 = call i64 @List.len(i64 %fget10), !dbg !74
  %ne12 = icmp ne i64 %call11, 0, !dbg !74
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !74
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !74
  br i1 %cond14, label %then15, label %else16, !dbg !74

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !74
  %call19 = load i64, ptr %call, align 8, !dbg !74
  %xm.ptr20 = inttoptr i64 %call19 to ptr, !dbg !74
  %fget21 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr20), !dbg !74
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !74
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !74
  %call22 = call i64 @Checker.error(i64 %self18, i64 %fget21, i64 %concat.i64), !dbg !74
  br label %merge17, !dbg !74

else16:                                           ; preds = %merge
  br label %merge17, !dbg !74

merge17:                                          ; preds = %else16, %then15
  %ifval23 = phi i64 [ %call22, %then15 ], [ 0, %else16 ], !dbg !74
  %self24 = load i64, ptr %self, align 8, !dbg !74
  %call25 = load i64, ptr %call, align 8, !dbg !74
  %receiver_type26 = load ptr, ptr %receiver_type, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %receiver_type26 to i64, !dbg !74
  %a.ptr = inttoptr i64 %self24 to ptr, !dbg !74
  %a.ptr27 = inttoptr i64 %call25 to ptr, !dbg !74
  %a.ptr28 = inttoptr i64 %v.i64 to ptr, !dbg !74
  call void @Checker.require_mutable_receiver(ptr %a.ptr, ptr %a.ptr27, ptr %a.ptr28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !74
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !39
  ret i64 %TYPE_VOID, !dbg !39
}

declare i64 @List.len(i64)

declare i64 @CallExpr.__field_get_type_args(i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define void @Checker.require_mutable_receiver(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !77 {
entry:
  %self = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %self, align 8, !dbg !78
  %call = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %call, align 8, !dbg !78
  %receiver_type = alloca ptr, align 8, !dbg !78
  store ptr %2, ptr %receiver_type, align 8, !dbg !78
  %method_label = alloca ptr, align 8, !dbg !78
  store ptr %3, ptr %method_label, align 8, !dbg !78
  %receiver_type1 = load ptr, ptr %receiver_type, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %receiver_type1 to i64, !dbg !78
  %match.res = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res, align 8, !dbg !78
  %is.null = icmp eq i64 %v.i64, 0, !dbg !78
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !78

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !78
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !78
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !78
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !78
  br label %tag.done, !dbg !78

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !78
  br label %tag.done, !dbg !78

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !78
  %ctor.ptr = call ptr @Type.Ref(), !dbg !78
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !78
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !78
  %ctag = zext i8 %ctag.i8 to i64, !dbg !78
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !78
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !78

match.end:                                        ; preds = %match.arm16, %match.arm6, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  ret void, !dbg !78

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !78
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !78
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !78
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !78
  %mutable = load i64, ptr %field, align 8, !dbg !78
  %not.cmp = icmp eq i64 %mutable, 0, !dbg !78
  %not = zext i1 %not.cmp to i64, !dbg !78
  %cond = trunc i64 %not to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

match.next:                                       ; preds = %tag.done
  %ctor.ptr7 = call ptr @Type.Struct(), !dbg !78
  %ctag.ptr8 = getelementptr inbounds nuw %Type, ptr %ctor.ptr7, i32 0, i32 0, !dbg !78
  %ctag.i89 = load i8, ptr %ctag.ptr8, align 1, !dbg !78
  %ctag10 = zext i8 %ctag.i89 to i64, !dbg !78
  %match.cmp11 = icmp eq i64 %tag, %ctag10, !dbg !78
  br i1 %match.cmp11, label %match.arm6, label %match.next12, !dbg !78

then:                                             ; preds = %match.arm
  %self2 = load i64, ptr %self, align 8, !dbg !78
  %call3 = load i64, ptr %call, align 8, !dbg !78
  %xm.ptr = inttoptr i64 %call3 to ptr, !dbg !78
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !78
  %method_label4 = load ptr, ptr %method_label, align 8, !dbg !78
  %concat = call ptr @__vela_string_concat(ptr %method_label4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !78
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !78
  %call5 = call i64 @Checker.error(i64 %self2, i64 %fget, i64 %concat.i64), !dbg !78
  br label %merge, !dbg !78

else:                                             ; preds = %match.arm
  br label %merge, !dbg !78

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !78
  store i64 %ifval, ptr %match.res, align 8, !dbg !78
  br label %match.end, !dbg !78

match.arm6:                                       ; preds = %match.next
  %subj.ptr213 = inttoptr i64 %v.i64 to ptr, !dbg !78
  %pay.ptr14 = getelementptr inbounds nuw %Type, ptr %subj.ptr213, i32 0, i32 1, !dbg !78
  %payload15 = load i64, ptr %pay.ptr14, align 8, !dbg !78
  br label %match.end, !dbg !78

match.next12:                                     ; preds = %match.next
  br label %match.arm16, !dbg !78

match.arm16:                                      ; preds = %match.next12
  br label %match.end, !dbg !78
}

define ptr @Checker.resolve_arena_type_arg(ptr %0, ptr %1, ptr %2) !dbg !82 {
entry:
  %self = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %self, align 8, !dbg !78
  %call = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %call, align 8, !dbg !78
  %method_label = alloca ptr, align 8, !dbg !78
  store ptr %2, ptr %method_label, align 8, !dbg !78
  %call1 = load i64, ptr %call, align 8, !dbg !78
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !78
  %fget = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr), !dbg !78
  %call2 = call i64 @List.len(i64 %fget), !dbg !78
  %gt = icmp sgt i64 %call2, 0, !dbg !78
  %gt.i64 = zext i1 %gt to i64, !dbg !78
  %cond = trunc i64 %gt.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  %call3 = load i64, ptr %call, align 8, !dbg !78
  %xm.ptr4 = inttoptr i64 %call3 to ptr, !dbg !78
  %fget5 = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr4), !dbg !78
  %call6 = call i64 @List.len(i64 %fget5), !dbg !78
  %ne = icmp ne i64 %call6, 1, !dbg !78
  %ne.i64 = zext i1 %ne to i64, !dbg !78
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !78
  br i1 %cond7, label %then8, label %else9, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %call47 = load i64, ptr %call, align 8, !dbg !86
  %xm.ptr48 = inttoptr i64 %call47 to ptr, !dbg !86
  %fget49 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr48), !dbg !86
  %call50 = call i64 @List.len(i64 %fget49), !dbg !86
  %ne51 = icmp ne i64 %call50, 1, !dbg !86
  %ne.i6452 = zext i1 %ne51 to i64, !dbg !86
  %cond53 = trunc i64 %ne.i6452 to i1, !dbg !86
  br i1 %cond53, label %then54, label %else55, !dbg !86

then8:                                            ; preds = %then
  %self11 = load i64, ptr %self, align 8, !dbg !78
  %call12 = load i64, ptr %call, align 8, !dbg !78
  %xm.ptr13 = inttoptr i64 %call12 to ptr, !dbg !78
  %fget14 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr13), !dbg !78
  %method_label15 = load ptr, ptr %method_label, align 8, !dbg !78
  %concat = call ptr @__vela_string_concat(ptr %method_label15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !78
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !78
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !78
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !78
  %call18 = call i64 @Checker.error(i64 %self11, i64 %fget14, i64 %concat.i6417), !dbg !78
  %etag = call i64 @Option.None(), !dbg !87
  %ret.ptr = inttoptr i64 %etag to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87

else9:                                            ; preds = %then
  br label %merge10, !dbg !87

merge10:                                          ; preds = %else9
  %call19 = load i64, ptr %call, align 8, !dbg !87
  %xm.ptr20 = inttoptr i64 %call19 to ptr, !dbg !87
  %fget21 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr20), !dbg !87
  %call22 = call i64 @List.len(i64 %fget21), !dbg !87
  %ne23 = icmp ne i64 %call22, 0, !dbg !87
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !87
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !87
  br i1 %cond25, label %then26, label %else27, !dbg !87

then26:                                           ; preds = %merge10
  %self29 = load i64, ptr %self, align 8, !dbg !87
  %call30 = load i64, ptr %call, align 8, !dbg !87
  %xm.ptr31 = inttoptr i64 %call30 to ptr, !dbg !87
  %fget32 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr31), !dbg !87
  %method_label33 = load ptr, ptr %method_label, align 8, !dbg !87
  %concat34 = call ptr @__vela_string_concat(ptr %method_label33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !87
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !87
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !87
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !87
  %call38 = call i64 @Checker.error(i64 %self29, i64 %fget32, i64 %concat.i6437), !dbg !87
  %etag39 = call i64 @Option.None(), !dbg !88
  %ret.ptr40 = inttoptr i64 %etag39 to ptr, !dbg !88
  ret ptr %ret.ptr40, !dbg !88

else27:                                           ; preds = %merge10
  br label %merge28, !dbg !88

merge28:                                          ; preds = %else27
  %self41 = load i64, ptr %self, align 8, !dbg !89
  %call42 = load i64, ptr %call, align 8, !dbg !89
  %xm.ptr43 = inttoptr i64 %call42 to ptr, !dbg !89
  %fget44 = call i64 @CallExpr.__field_get_type_args(ptr %xm.ptr43), !dbg !89
  %idx = call i64 @List.__index(i64 %fget44, i64 0), !dbg !89
  %call45 = call i64 @Checker.resolve_type(i64 %self41, i64 %idx), !dbg !89
  %resolved = alloca i64, align 8, !dbg !89
  store i64 %call45, ptr %resolved, align 8, !dbg !89
    #dbg_declare(ptr %resolved, !84, !DIExpression(), !90)
  %tag = call i64 @Option.Some(), !dbg !86
  %shl = shl i64 %call45, 8, !dbg !86
  %enum = or i64 %shl, %tag, !dbg !86
  %ret.ptr46 = inttoptr i64 %enum to ptr, !dbg !86
  ret ptr %ret.ptr46, !dbg !86

then54:                                           ; preds = %merge
  %self57 = load i64, ptr %self, align 8, !dbg !86
  %call58 = load i64, ptr %call, align 8, !dbg !86
  %xm.ptr59 = inttoptr i64 %call58 to ptr, !dbg !86
  %fget60 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr59), !dbg !86
  %method_label61 = load ptr, ptr %method_label, align 8, !dbg !86
  %concat62 = call ptr @__vela_string_concat(ptr %method_label61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !86
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !86
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !86
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !86
  %call66 = call i64 @Checker.error(i64 %self57, i64 %fget60, i64 %concat.i6465), !dbg !86
  %etag67 = call i64 @Option.None(), !dbg !91
  %ret.ptr68 = inttoptr i64 %etag67 to ptr, !dbg !91
  ret ptr %ret.ptr68, !dbg !91

else55:                                           ; preds = %merge
  br label %merge56, !dbg !91

merge56:                                          ; preds = %else55
  %self69 = load i64, ptr %self, align 8, !dbg !92
  %call70 = load i64, ptr %call, align 8, !dbg !92
  %xm.ptr71 = inttoptr i64 %call70 to ptr, !dbg !92
  %fget72 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr71), !dbg !92
  %idx73 = call i64 @List.__index(i64 %fget72, i64 0), !dbg !92
  %a.ptr = inttoptr i64 %self69 to ptr, !dbg !92
  %a.ptr74 = inttoptr i64 %idx73 to ptr, !dbg !92
  %call75 = call ptr @Checker.resolve_type_arg_from_expr(ptr %a.ptr, ptr %a.ptr74), !dbg !92
  %r.nat = ptrtoint ptr %call75 to i64, !dbg !92
  %from_expr = alloca i64, align 8, !dbg !92
  store i64 %r.nat, ptr %from_expr, align 8, !dbg !92
    #dbg_declare(ptr %from_expr, !85, !DIExpression(), !93)
  %match.res = alloca i64, align 8, !dbg !92
  store i64 0, ptr %match.res, align 8, !dbg !92
  %tag76 = and i64 %r.nat, 255, !dbg !92
  %tag.val = call i64 @Option.Some(), !dbg !92
  %match.cmp = icmp eq i64 %tag76, %tag.val, !dbg !92
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !92

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !94
  %ret.ptr94 = inttoptr i64 %match.val to ptr, !dbg !94
  ret ptr %ret.ptr94, !dbg !94

match.arm:                                        ; preds = %merge56
  %payload = ashr i64 %r.nat, 8, !dbg !92
  %tag77 = call i64 @Option.Some(), !dbg !95
  %shl78 = shl i64 %payload, 8, !dbg !95
  %enum79 = or i64 %shl78, %tag77, !dbg !95
  %ret.ptr80 = inttoptr i64 %enum79 to ptr, !dbg !95
  ret ptr %ret.ptr80, !dbg !95

match.next:                                       ; preds = %merge56
  %tag.val82 = call i64 @Option.None(), !dbg !95
  %match.cmp83 = icmp eq i64 %tag76, %tag.val82, !dbg !95
  br i1 %match.cmp83, label %match.arm81, label %match.end, !dbg !95

match.arm81:                                      ; preds = %match.next
  %self84 = load i64, ptr %self, align 8, !dbg !95
  %call85 = load i64, ptr %call, align 8, !dbg !95
  %xm.ptr86 = inttoptr i64 %call85 to ptr, !dbg !95
  %fget87 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr86), !dbg !95
  %method_label88 = load ptr, ptr %method_label, align 8, !dbg !95
  %concat89 = call ptr @__vela_string_concat(ptr %method_label88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !95
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !95
  %call91 = call i64 @Checker.error(i64 %self84, i64 %fget87, i64 %concat.i6490), !dbg !95
  %etag92 = call i64 @Option.None(), !dbg !94
  %ret.ptr93 = inttoptr i64 %etag92 to ptr, !dbg !94
  ret ptr %ret.ptr93, !dbg !94
}

define i1 @Checker.is_allocatable(ptr %0, ptr %1) !dbg !96 {
entry:
  %self = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %self, align 8, !dbg !97
  %t = alloca ptr, align 8, !dbg !97
  store ptr %1, ptr %t, align 8, !dbg !97
  %t1 = load ptr, ptr %t, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !97
  %match.res = alloca i64, align 8, !dbg !97
  store i64 0, ptr %match.res, align 8, !dbg !97
  %is.null = icmp eq i64 %v.i64, 0, !dbg !97
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !97

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !97
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !97
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !97
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !97
  br label %tag.done, !dbg !97

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !97
  br label %tag.done, !dbg !97

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !97
  %ctor.ptr = call ptr @Type.Void(), !dbg !97
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !97
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !97
  %ctag = zext i8 %ctag.i8 to i64, !dbg !97
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !97
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !97

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !99
  %r.i1 = trunc i64 %match.val to i1, !dbg !99
  ret i1 %r.i1, !dbg !99

match.arm:                                        ; preds = %tag.done
  ret i1 false, !dbg !100

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Error(), !dbg !100
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !100
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !100
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !100
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !100
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !100

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !101

match.next8:                                      ; preds = %match.next
  %ctor.ptr10 = call ptr @Type.Func(), !dbg !101
  %ctag.ptr11 = getelementptr inbounds nuw %Type, ptr %ctor.ptr10, i32 0, i32 0, !dbg !101
  %ctag.i812 = load i8, ptr %ctag.ptr11, align 1, !dbg !101
  %ctag13 = zext i8 %ctag.i812 to i64, !dbg !101
  %match.cmp14 = icmp eq i64 %tag, %ctag13, !dbg !101
  br i1 %match.cmp14, label %match.arm9, label %match.next15, !dbg !101

match.arm9:                                       ; preds = %match.next8
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !101
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !101
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !101
  ret i1 false, !dbg !102

match.next15:                                     ; preds = %match.next8
  br label %match.arm16, !dbg !102

match.arm16:                                      ; preds = %match.next15
  ret i1 true, !dbg !99
}

declare i64 @Checker.resolve_type(i64, i64)

declare i64 @List.__index(i64, i64)

declare ptr @Type.Slice(i64)

define ptr @Checker.resolve_type_arg_from_expr(ptr %0, ptr %1) !dbg !103 {
entry:
  %self = alloca ptr, align 8, !dbg !94
  store ptr %0, ptr %self, align 8, !dbg !94
  %e = alloca ptr, align 8, !dbg !94
  store ptr %1, ptr %e, align 8, !dbg !94
  %e1 = load ptr, ptr %e, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !94
  %match.res = alloca i64, align 8, !dbg !94
  store i64 0, ptr %match.res, align 8, !dbg !94
  %is.null = icmp eq i64 %v.i64, 0, !dbg !94
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !94

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !94
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !94
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !94
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !94
  br label %tag.done, !dbg !94

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !94
  br label %tag.done, !dbg !94

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !94
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !94
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !94
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !94
  %ctag = zext i8 %ctag.i8 to i64, !dbg !94
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !94
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !94

match.end:                                        ; preds = %match.end24
  %match.val42 = load i64, ptr %match.res, align 8, !dbg !107
  %ret.ptr43 = inttoptr i64 %match.val42 to ptr, !dbg !107
  ret ptr %ret.ptr43, !dbg !107

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !94
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !94
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !94
  %self2 = load i64, ptr %self, align 8, !dbg !108
  %xm.ptr = inttoptr i64 %self2 to ptr, !dbg !108
  %fget = call i64 @Checker.__field_get_type_aliases(ptr %xm.ptr), !dbg !108
  %xm.ptr3 = inttoptr i64 %payload to ptr, !dbg !108
  %fget4 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr3), !dbg !108
  %call = call i64 @Map.get(i64 %fget, i64 %fget4), !dbg !108
  %alias = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %alias, align 8, !dbg !108
    #dbg_declare(ptr %alias, !105, !DIExpression(), !109)
  %match.res5 = alloca i64, align 8, !dbg !108
  store i64 0, ptr %match.res5, align 8, !dbg !108
  %tag6 = and i64 %call, 255, !dbg !108
  %tag.val = call i64 @Option.Some(), !dbg !108
  %match.cmp9 = icmp eq i64 %tag6, %tag.val, !dbg !108
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !108

match.next:                                       ; preds = %tag.done
  br label %match.arm39, !dbg !110

match.end7:                                       ; preds = %match.arm13, %match.next10
  %match.val = load i64, ptr %match.res5, align 8, !dbg !111
  %self16 = load i64, ptr %self, align 8, !dbg !112
  %xm.ptr17 = inttoptr i64 %self16 to ptr, !dbg !112
  %fget18 = call i64 @Checker.__field_get_types(ptr %xm.ptr17), !dbg !112
  %xm.ptr19 = inttoptr i64 %payload to ptr, !dbg !112
  %fget20 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr19), !dbg !112
  %call21 = call i64 @Map.get(i64 %fget18, i64 %fget20), !dbg !112
  %found = alloca i64, align 8, !dbg !112
  store i64 %call21, ptr %found, align 8, !dbg !112
    #dbg_declare(ptr %found, !106, !DIExpression(), !113)
  %match.res22 = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res22, align 8, !dbg !112
  %tag23 = and i64 %call21, 255, !dbg !112
  %tag.val26 = call i64 @Option.Some(), !dbg !112
  %match.cmp27 = icmp eq i64 %tag23, %tag.val26, !dbg !112
  br i1 %match.cmp27, label %match.arm25, label %match.next28, !dbg !112

match.arm8:                                       ; preds = %match.arm
  %payload11 = ashr i64 %call, 8, !dbg !108
  %tag12 = call i64 @Option.Some(), !dbg !111
  %shl = shl i64 %payload11, 8, !dbg !111
  %enum = or i64 %shl, %tag12, !dbg !111
  %ret.ptr = inttoptr i64 %enum to ptr, !dbg !111
  ret ptr %ret.ptr, !dbg !111

match.next10:                                     ; preds = %match.arm
  %tag.val14 = call i64 @Option.None(), !dbg !111
  %match.cmp15 = icmp eq i64 %tag6, %tag.val14, !dbg !111
  br i1 %match.cmp15, label %match.arm13, label %match.end7, !dbg !111

match.arm13:                                      ; preds = %match.next10
  br label %match.end7, !dbg !111

match.end24:                                      ; preds = %match.next28
  %match.val38 = load i64, ptr %match.res22, align 8, !dbg !110
  store i64 %match.val38, ptr %match.res, align 8, !dbg !110
  br label %match.end, !dbg !110

match.arm25:                                      ; preds = %match.end7
  %payload29 = ashr i64 %call21, 8, !dbg !112
  %tag30 = call i64 @Option.Some(), !dbg !114
  %shl31 = shl i64 %payload29, 8, !dbg !114
  %enum32 = or i64 %shl31, %tag30, !dbg !114
  %ret.ptr33 = inttoptr i64 %enum32 to ptr, !dbg !114
  ret ptr %ret.ptr33, !dbg !114

match.next28:                                     ; preds = %match.end7
  %tag.val35 = call i64 @Option.None(), !dbg !114
  %match.cmp36 = icmp eq i64 %tag23, %tag.val35, !dbg !114
  br i1 %match.cmp36, label %match.arm34, label %match.end24, !dbg !114

match.arm34:                                      ; preds = %match.next28
  %etag = call i64 @Option.None(), !dbg !110
  %ret.ptr37 = inttoptr i64 %etag to ptr, !dbg !110
  ret ptr %ret.ptr37, !dbg !110

match.arm39:                                      ; preds = %match.next
  %etag40 = call i64 @Option.None(), !dbg !107
  %ret.ptr41 = inttoptr i64 %etag40 to ptr, !dbg !107
  ret ptr %ret.ptr41, !dbg !107
}

define i1 @Checker.is_mutable_arena_ref(ptr %0, ptr %1) !dbg !98 {
entry:
  %self = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %self, align 8, !dbg !41
  %t = alloca ptr, align 8, !dbg !41
  store ptr %1, ptr %t, align 8, !dbg !41
  %t1 = load ptr, ptr %t, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !41
  %match.res = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  %is.null = icmp eq i64 %v.i64, 0, !dbg !41
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !41

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !41
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !41
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !41
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !41
  br label %tag.done, !dbg !41

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !41
  br label %tag.done, !dbg !41

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !41
  %ctor.ptr = call ptr @Type.Ref(), !dbg !41
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !41
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !41
  %ctag = zext i8 %ctag.i8 to i64, !dbg !41
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !41
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !41

match.end:                                        ; preds = %match.end15
  %match.val30 = load i64, ptr %match.res, align 8, !dbg !97
  %r.i131 = trunc i64 %match.val30 to i1, !dbg !97
  ret i1 %r.i131, !dbg !97

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !41
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !41
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !41
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %mutable = load i64, ptr %field, align 8, !dbg !41
  %not.cmp = icmp eq i64 %mutable, 0, !dbg !41
  %not = zext i1 %not.cmp to i64, !dbg !41
  %cond = trunc i64 %not to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

match.next:                                       ; preds = %tag.done
  br label %match.arm29, !dbg !115

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !116

else:                                             ; preds = %match.arm
  br label %merge, !dbg !116

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !116
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !116
  %elem = load i64, ptr %field3, align 8, !dbg !116
  %match.res4 = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res4, align 8, !dbg !116
  %is.null5 = icmp eq i64 %elem, 0, !dbg !116
  br i1 %is.null5, label %tag.null7, label %tag.gep6, !dbg !116

tag.gep6:                                         ; preds = %merge
  %subj.ptr9 = inttoptr i64 %elem to ptr, !dbg !116
  %tag.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr9, i32 0, i32 0, !dbg !116
  %tag.i811 = load i8, ptr %tag.ptr10, align 1, !dbg !116
  %tag.ext12 = zext i8 %tag.i811 to i64, !dbg !116
  br label %tag.done8, !dbg !116

tag.null7:                                        ; preds = %merge
  %tag.mask13 = and i64 %elem, 255, !dbg !116
  br label %tag.done8, !dbg !116

tag.done8:                                        ; preds = %tag.null7, %tag.gep6
  %tag14 = phi i64 [ %tag.ext12, %tag.gep6 ], [ %tag.mask13, %tag.null7 ], !dbg !116
  %ctor.ptr17 = call ptr @Type.Struct(), !dbg !116
  %ctag.ptr18 = getelementptr inbounds nuw %Type, ptr %ctor.ptr17, i32 0, i32 0, !dbg !116
  %ctag.i819 = load i8, ptr %ctag.ptr18, align 1, !dbg !116
  %ctag20 = zext i8 %ctag.i819 to i64, !dbg !116
  %match.cmp21 = icmp eq i64 %tag14, %ctag20, !dbg !116
  br i1 %match.cmp21, label %match.arm16, label %match.next22, !dbg !116

match.end15:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res4, align 8, !dbg !115
  store i64 %match.val, ptr %match.res, align 8, !dbg !115
  br label %match.end, !dbg !115

match.arm16:                                      ; preds = %tag.done8
  %subj.ptr223 = inttoptr i64 %elem to ptr, !dbg !116
  %pay.ptr24 = getelementptr inbounds nuw %Type, ptr %subj.ptr223, i32 0, i32 1, !dbg !116
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !116
  %s.ptr26 = inttoptr i64 %payload25 to ptr, !dbg !117
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !117
  %name = load i64, ptr %field27, align 8, !dbg !117
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !117
  %r.i1 = trunc i64 %streq to i1, !dbg !117
  ret i1 %r.i1, !dbg !117

match.next22:                                     ; preds = %tag.done8
  br label %match.arm28, !dbg !117

match.arm28:                                      ; preds = %match.next22
  ret i1 false, !dbg !115

match.arm29:                                      ; preds = %match.next
  ret i1 false, !dbg !97
}

declare i64 @Type.Void()

declare ptr @Type.Func(i64)

define void @Checker.track_arena_scope(ptr %0, ptr %1, i64 %2) !dbg !118 {
entry:
  %self = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %self, align 8, !dbg !99
  %name = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %name, align 8, !dbg !99
  %pos = alloca i64, align 8, !dbg !99
  store i64 %2, ptr %pos, align 8, !dbg !99
  %self1 = load i64, ptr %self, align 8, !dbg !121
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !121
  %fget = call i64 @Checker.__field_get_types(ptr %xm.ptr), !dbg !121
  %call = call i64 @Map.get(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !121
  %found = alloca i64, align 8, !dbg !121
  store i64 %call, ptr %found, align 8, !dbg !121
    #dbg_declare(ptr %found, !120, !DIExpression(), !122)
  %match.res = alloca i64, align 8, !dbg !121
  store i64 0, ptr %match.res, align 8, !dbg !121
  %tag = and i64 %call, 255, !dbg !121
  %tag.val = call i64 @Option.Some(), !dbg !121
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !121
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !121

match.end:                                        ; preds = %match.arm11, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !121
  ret void, !dbg !121

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !121
  %self2 = load i64, ptr %self, align 8, !dbg !121
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !121
  %fget4 = call i64 @Checker.__field_get_scope(ptr %xm.ptr3), !dbg !121
  %name5 = load ptr, ptr %name, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !121
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !121
  %name6 = load ptr, ptr %name, align 8, !dbg !121
  %v.i647 = ptrtoint ptr %name6 to i64, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !121
  store i64 %v.i647, ptr %field, align 8, !dbg !121
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !121
  store i64 %payload, ptr %field8, align 8, !dbg !121
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !121
  store i64 1, ptr %field9, align 8, !dbg !121
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !121
  %call10 = call i64 @Scope.define(i64 %fget4, i64 %v.i64, i64 %struct.i64), !dbg !121
  store i64 %call10, ptr %match.res, align 8, !dbg !121
  br label %match.end, !dbg !121

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @Option.None(), !dbg !121
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !121
  br i1 %match.cmp13, label %match.arm11, label %match.end, !dbg !121

match.arm11:                                      ; preds = %match.next
  %self14 = load i64, ptr %self, align 8, !dbg !121
  %pos15 = load i64, ptr %pos, align 8, !dbg !121
  %call16 = call i64 @Checker.error(i64 %self14, i64 %pos15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !121
  store i64 %call16, ptr %match.res, align 8, !dbg !121
  br label %match.end, !dbg !121
}

declare i64 @Scope.define(i64, i64, i64)

declare i64 @Checker.__field_get_scope(i64)

define i1 @Checker.has_type(ptr %0, ptr %1) !dbg !123 {
entry:
  %self = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %self, align 8, !dbg !121
  %name = alloca ptr, align 8, !dbg !121
  store ptr %1, ptr %name, align 8, !dbg !121
  %self1 = load i64, ptr %self, align 8, !dbg !126
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !126
  %fget = call i64 @Checker.__field_get_types(ptr %xm.ptr), !dbg !126
  %name2 = load ptr, ptr %name, align 8, !dbg !126
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !126
  %call = call i64 @Map.get(i64 %fget, i64 %v.i64), !dbg !126
  %found = alloca i64, align 8, !dbg !126
  store i64 %call, ptr %found, align 8, !dbg !126
    #dbg_declare(ptr %found, !125, !DIExpression(), !127)
  %match.res = alloca i64, align 8, !dbg !126
  store i64 0, ptr %match.res, align 8, !dbg !126
  %tag = and i64 %call, 255, !dbg !126
  %tag.val = call i64 @Option.Some(), !dbg !126
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !126
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !126

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !128
  %r.i1 = trunc i64 %match.val to i1, !dbg !128
  ret i1 %r.i1, !dbg !128

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !126
  ret i1 true, !dbg !129

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !129
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !129
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !129

match.arm3:                                       ; preds = %match.next
  ret i1 false, !dbg !128
}

define i1 @Checker.has_func(ptr %0, ptr %1) !dbg !130 {
entry:
  %self = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %self, align 8, !dbg !128
  %name = alloca ptr, align 8, !dbg !128
  store ptr %1, ptr %name, align 8, !dbg !128
  %self1 = load i64, ptr %self, align 8, !dbg !133
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !133
  %fget = call i64 @Checker.__field_get_funcs(ptr %xm.ptr), !dbg !133
  %name2 = load ptr, ptr %name, align 8, !dbg !133
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !133
  %call = call i64 @Map.get(i64 %fget, i64 %v.i64), !dbg !133
  %found = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %found, align 8, !dbg !133
    #dbg_declare(ptr %found, !132, !DIExpression(), !134)
  %match.res = alloca i64, align 8, !dbg !133
  store i64 0, ptr %match.res, align 8, !dbg !133
  %tag = and i64 %call, 255, !dbg !133
  %tag.val = call i64 @Option.Some(), !dbg !133
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !133
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !133

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !135
  %r.i1 = trunc i64 %match.val to i1, !dbg !135
  ret i1 %r.i1, !dbg !135

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !133
  ret i1 true, !dbg !136

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !136
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !136
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !136

match.arm3:                                       ; preds = %match.next
  ret i1 false, !dbg !135
}

define ptr @Checker.get_func_ret_type(ptr %0, ptr %1) !dbg !79 {
entry:
  %self = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %self, align 8, !dbg !135
  %name = alloca ptr, align 8, !dbg !135
  store ptr %1, ptr %name, align 8, !dbg !135
  %self1 = load i64, ptr %self, align 8, !dbg !137
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !137
  %fget = call i64 @Checker.__field_get_funcs(ptr %xm.ptr), !dbg !137
  %name2 = load ptr, ptr %name, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !137
  %call = call i64 @Map.get(i64 %fget, i64 %v.i64), !dbg !137
  %found = alloca i64, align 8, !dbg !137
  store i64 %call, ptr %found, align 8, !dbg !137
    #dbg_declare(ptr %found, !81, !DIExpression(), !138)
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %tag = and i64 %call, 255, !dbg !137
  %tag.val = call i64 @Option.Some(), !dbg !137
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  %ret.ptr8 = inttoptr i64 %match.val to ptr, !dbg !78
  ret ptr %ret.ptr8, !dbg !78

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !137
  %call3 = call i64 @FuncTypeInfo.__field_get_ret(i64 %payload), !dbg !139
  %ret.ptr = inttoptr i64 %call3 to ptr, !dbg !139
  ret ptr %ret.ptr, !dbg !139

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !139
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !139
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !139

match.arm4:                                       ; preds = %match.next
  %etag = call ptr @Type.Error(), !dbg !78
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !78
  %ret.ptr7 = inttoptr i64 %enum.i64 to ptr, !dbg !78
  ret ptr %ret.ptr7, !dbg !78
}

declare i64 @FuncTypeInfo.__field_get_ret(i64)

declare ptr @Expr.Ident(i64)

declare i64 @Checker.__field_get_type_aliases(i64)

declare i64 @IdentExpr.__field_get_name(i64)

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
!18 = !DILocation(line: 53, column: 9, scope: !6)
!19 = !DILocation(line: 53, scope: !6)
!20 = !DILocation(line: 65, column: 9, scope: !6)
!21 = !DILocation(line: 65, scope: !6)
!22 = !DILocation(line: 67, column: 9, scope: !6)
!23 = !DILocation(line: 67, scope: !6)
!24 = !DILocation(line: 78, column: 9, scope: !6)
!25 = !DILocation(line: 78, scope: !6)
!26 = !DILocation(line: 81, column: 9, scope: !6)
!27 = !DILocation(line: 81, scope: !6)
!28 = !DILocation(line: 92, column: 9, scope: !6)
!29 = !DILocation(line: 92, scope: !6)
!30 = distinct !DISubprogram(name: "Checker.check_arena_method_call", linkageName: "Checker.check_arena_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 112, column: 13, scope: !30)
!32 = !DILocation(line: 115, column: 13, scope: !30)
!33 = !DILocation(line: 118, column: 13, scope: !30)
!34 = !DILocation(line: 121, column: 13, scope: !30)
!35 = !DILocation(line: 124, column: 13, scope: !30)
!36 = !DILocation(line: 127, column: 13, scope: !30)
!37 = !DILocation(line: 131, column: 9, scope: !30)
!38 = distinct !DISubprogram(name: "Checker.is_arena_type", linkageName: "Checker.is_arena_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 227, column: 9, scope: !40)
!40 = distinct !DISubprogram(name: "Checker.check_arena_reset", linkageName: "Checker.check_arena_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 243, column: 17, scope: !38)
!42 = !DILocation(line: 237, column: 17, scope: !38)
!43 = !DILocation(line: 240, column: 17, scope: !38)
!44 = distinct !DISubprogram(name: "Checker.check_arena_create", linkageName: "Checker.check_arena_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "found", scope: !44, file: !1, line: 145, type: !9)
!47 = !DILocation(line: 145, column: 9, scope: !44)
!48 = !DILocation(line: 145, scope: !44)
!49 = !DILocation(line: 148, column: 30, scope: !44)
!50 = !DILocation(line: 147, column: 33, scope: !44)
!51 = distinct !DISubprogram(name: "Checker.check_arena_destroy", linkageName: "Checker.check_arena_destroy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 160, column: 9, scope: !51)
!53 = distinct !DISubprogram(name: "Checker.check_arena_alloc", linkageName: "Checker.check_arena_alloc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "resolved", scope: !53, file: !1, line: 164, type: !9)
!56 = !DILocation(line: 164, column: 9, scope: !53)
!57 = !DILocation(line: 164, scope: !53)
!58 = !DILocation(line: 174, column: 17, scope: !53)
!59 = !DILocation(line: 171, column: 17, scope: !53)
!60 = !DILocation(line: 169, column: 21, scope: !53)
!61 = distinct !DISubprogram(name: "Checker.check_arena_alloc_slice", linkageName: "Checker.check_arena_alloc_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64}
!63 = !DILocalVariable(name: "alloc_type", scope: !61, file: !1, line: 190, type: !9)
!64 = !DILocalVariable(name: "type_from_arg", scope: !61, file: !1, line: 203, type: !9)
!65 = !DILocation(line: 195, column: 13, scope: !61)
!66 = !DILocation(line: 184, column: 17, scope: !61)
!67 = !DILocation(line: 188, column: 17, scope: !61)
!68 = !DILocation(line: 190, column: 13, scope: !61)
!69 = !DILocation(line: 190, scope: !61)
!70 = !DILocation(line: 193, column: 17, scope: !61)
!71 = !DILocation(line: 201, column: 13, scope: !61)
!72 = !DILocation(line: 203, column: 9, scope: !61)
!73 = !DILocation(line: 203, scope: !61)
!74 = !DILocation(line: 214, column: 17, scope: !61)
!75 = !DILocation(line: 210, column: 17, scope: !61)
!76 = !DILocation(line: 208, column: 21, scope: !61)
!77 = distinct !DISubprogram(name: "Checker.require_mutable_receiver", linkageName: "Checker.require_mutable_receiver", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 323, column: 30, scope: !79)
!79 = distinct !DISubprogram(name: "Checker.get_func_ret_type", linkageName: "Checker.get_func_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81}
!81 = !DILocalVariable(name: "found", scope: !79, file: !1, line: 319, type: !9)
!82 = distinct !DISubprogram(name: "Checker.resolve_arena_type_arg", linkageName: "Checker.resolve_arena_type_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85}
!84 = !DILocalVariable(name: "resolved", scope: !82, file: !1, line: 358, type: !9)
!85 = !DILocalVariable(name: "from_expr", scope: !82, file: !1, line: 367, type: !9)
!86 = !DILocation(line: 359, column: 13, scope: !82)
!87 = !DILocation(line: 352, column: 17, scope: !82)
!88 = !DILocation(line: 356, column: 17, scope: !82)
!89 = !DILocation(line: 358, column: 13, scope: !82)
!90 = !DILocation(line: 358, scope: !82)
!91 = !DILocation(line: 365, column: 13, scope: !82)
!92 = !DILocation(line: 367, column: 9, scope: !82)
!93 = !DILocation(line: 367, scope: !82)
!94 = !DILocation(line: 374, column: 17, scope: !82)
!95 = !DILocation(line: 370, column: 17, scope: !82)
!96 = distinct !DISubprogram(name: "Checker.is_allocatable", linkageName: "Checker.is_allocatable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 261, column: 20, scope: !98)
!98 = distinct !DISubprogram(name: "Checker.is_mutable_arena_ref", linkageName: "Checker.is_mutable_arena_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 271, column: 20, scope: !96)
!100 = !DILocation(line: 268, column: 28, scope: !96)
!101 = !DILocation(line: 269, column: 29, scope: !96)
!102 = !DILocation(line: 270, column: 31, scope: !96)
!103 = distinct !DISubprogram(name: "Checker.resolve_type_arg_from_expr", linkageName: "Checker.resolve_type_arg_from_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106}
!105 = !DILocalVariable(name: "alias", scope: !103, file: !1, line: 384, type: !9)
!106 = !DILocalVariable(name: "found", scope: !103, file: !1, line: 389, type: !9)
!107 = !DILocation(line: 396, column: 17, scope: !103)
!108 = !DILocation(line: 384, column: 17, scope: !103)
!109 = !DILocation(line: 384, scope: !103)
!110 = !DILocation(line: 392, column: 38, scope: !103)
!111 = !DILocation(line: 386, column: 41, scope: !103)
!112 = !DILocation(line: 389, column: 17, scope: !103)
!113 = !DILocation(line: 389, scope: !103)
!114 = !DILocation(line: 391, column: 41, scope: !103)
!115 = !DILocation(line: 258, column: 28, scope: !98)
!116 = !DILocation(line: 252, column: 21, scope: !98)
!117 = !DILocation(line: 256, column: 25, scope: !98)
!118 = distinct !DISubprogram(name: "Checker.track_arena_scope", linkageName: "Checker.track_arena_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120}
!120 = !DILocalVariable(name: "found", scope: !118, file: !1, line: 283, type: !9)
!121 = !DILocation(line: 283, column: 9, scope: !118)
!122 = !DILocation(line: 283, scope: !118)
!123 = distinct !DISubprogram(name: "Checker.has_type", linkageName: "Checker.has_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "found", scope: !123, file: !1, line: 303, type: !9)
!126 = !DILocation(line: 303, column: 9, scope: !123)
!127 = !DILocation(line: 303, scope: !123)
!128 = !DILocation(line: 306, column: 30, scope: !123)
!129 = !DILocation(line: 305, column: 33, scope: !123)
!130 = distinct !DISubprogram(name: "Checker.has_func", linkageName: "Checker.has_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132}
!132 = !DILocalVariable(name: "found", scope: !130, file: !1, line: 311, type: !9)
!133 = !DILocation(line: 311, column: 9, scope: !130)
!134 = !DILocation(line: 311, scope: !130)
!135 = !DILocation(line: 314, column: 30, scope: !130)
!136 = !DILocation(line: 313, column: 33, scope: !130)
!137 = !DILocation(line: 319, column: 9, scope: !79)
!138 = !DILocation(line: 319, scope: !79)
!139 = !DILocation(line: 322, column: 34, scope: !79)

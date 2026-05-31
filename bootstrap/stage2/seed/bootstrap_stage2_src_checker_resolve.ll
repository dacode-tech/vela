; ModuleID = 'bootstrap/stage2/src/checker/resolve.vl'
source_filename = "bootstrap/stage2/src/checker/resolve.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.2 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"List expects 1 type argument\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.4 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"Map expects 2 type arguments\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.6 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"Option expects 1 type argument\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.8 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"Result expects 2 type arguments\00" }>
@.vstr.9 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unknown generic type\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"byte\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Self\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"Self used outside impl context\00" }>
@.vstr.27 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"unknown type '\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>

define i64 @Checker.resolve_type(i64 %0, i64 %1) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %te = alloca i64, align 8
  store i64 %1, ptr %te, align 8
  %te1 = load i64, ptr %te, align 8, !tbaa !26
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %te1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next90
  %match.val = load i64, ptr %match.res, align 8, !dbg !30
  ret i64 %match.val, !dbg !30

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8
  %self2 = load i64, ptr %self, align 8, !dbg !31, !tbaa !26
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %name = load i64, ptr %field, align 8, !dbg !31
  %s.ptr3 = inttoptr i64 %payload to ptr, !dbg !31
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !31
  %pos = load i64, ptr %field4, align 8, !dbg !31
  %call = call i64 @Checker.resolve_builtin_or_named(i64 %self2, i64 %name, i64 %pos), !dbg !31
  ret i64 %call, !dbg !31

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !31

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %te1, 8, !dbg !31
  %args = alloca i64, align 8, !dbg !32
  %call9 = call i64 @List.new(), !dbg !32
  store i64 %call9, ptr %args, align 8, !dbg !32, !tbaa !26
    #dbg_declare(ptr %args, !6, !DIExpression(), !33)
  %call10 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload8), !dbg !34
  %ta_list = alloca i64, align 8, !dbg !34
  store i64 %call10, ptr %ta_list, align 8, !dbg !34
    #dbg_declare(ptr %ta_list, !8, !DIExpression(), !35)
  %call11 = call i64 @List.len(i64 %call10), !dbg !36
  %ta_count = alloca i64, align 8, !dbg !36
  store i64 %call11, ptr %ta_count, align 8, !dbg !36
    #dbg_declare(ptr %ta_count, !9, !DIExpression(), !37)
  %tai = alloca i64, align 8, !dbg !38
  store i64 0, ptr %tai, align 8, !dbg !38, !tbaa !26
    #dbg_declare(ptr %tai, !10, !DIExpression(), !39)
  br label %while.cond, !dbg !40

match.next7:                                      ; preds = %match.next
  %match.cmp27 = icmp eq i64 %tag, 2, !dbg !41
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !41

while.cond:                                       ; preds = %while.body, %match.arm5
  %tai12 = load i64, ptr %tai, align 8, !dbg !40, !tbaa !26
  %lt = icmp slt i64 %tai12, %call11, !dbg !40
  %lt.i64 = zext i1 %lt to i64, !dbg !40
  %cond = trunc i64 %lt.i64 to i1, !dbg !40
  br i1 %cond, label %while.body, label %while.end, !dbg !40

while.body:                                       ; preds = %while.cond
  %tai13 = load i64, ptr %tai, align 8, !dbg !42, !tbaa !26
  %idx = call i64 @List.__index(i64 %call10, i64 %tai13), !dbg !42
  %a = alloca i64, align 8, !dbg !42
  store i64 %idx, ptr %a, align 8, !dbg !42
    #dbg_declare(ptr %a, !11, !DIExpression(), !43)
  %args14 = load i64, ptr %args, align 8, !dbg !42, !tbaa !26
  %self15 = load i64, ptr %self, align 8, !dbg !42, !tbaa !26
  %call16 = call i64 @Checker.resolve_type(i64 %self15, i64 %idx), !dbg !42
  %call17 = call i64 @List.push(i64 %args14, i64 %call16), !dbg !42
  %tai18 = load i64, ptr %tai, align 8, !dbg !44, !tbaa !26
  %add = add i64 %tai18, 1, !dbg !44
  store i64 %add, ptr %tai, align 8, !dbg !44, !tbaa !26
  br label %while.cond, !dbg !44

while.end:                                        ; preds = %while.cond
  %call19 = call i64 @GenericTypeExpr.__field_get_name(i64 %payload8), !dbg !45
  %gname = alloca i64, align 8, !dbg !45
  store i64 %call19, ptr %gname, align 8, !dbg !45
    #dbg_declare(ptr %gname, !12, !DIExpression(), !46)
  %call20 = call i64 @GenericTypeExpr.__field_get_pos(i64 %payload8), !dbg !47
  %gpos = alloca i64, align 8, !dbg !47
  store i64 %call20, ptr %gpos, align 8, !dbg !47
    #dbg_declare(ptr %gpos, !13, !DIExpression(), !48)
  %self21 = load i64, ptr %self, align 8, !dbg !47, !tbaa !26
  %call22 = call i64 @Checker.check_generic_arity(i64 %self21, i64 %call19, i64 %call11, i64 %call20), !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %call19, ptr %field23, align 8, !dbg !41
  %args24 = load i64, ptr %args, align 8, !dbg !41, !tbaa !26
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %args24, ptr %field25, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %shl = shl i64 %struct.i64, 8, !dbg !41
  %enum = or i64 %shl, 8, !dbg !41
  ret i64 %enum, !dbg !41

match.arm26:                                      ; preds = %match.next7
  %payload29 = ashr i64 %te1, 8, !dbg !41
  %self30 = load i64, ptr %self, align 8, !dbg !49, !tbaa !26
  %s.ptr31 = inttoptr i64 %payload29 to ptr, !dbg !49
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !49
  %elem = load i64, ptr %field32, align 8, !dbg !49
  %call33 = call i64 @Checker.resolve_type(i64 %self30, i64 %elem), !dbg !49
  %elem34 = alloca i64, align 8, !dbg !49
  store i64 %call33, ptr %elem34, align 8, !dbg !49
    #dbg_declare(ptr %elem34, !14, !DIExpression(), !50)
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %s.ptr36 = inttoptr i64 %payload29 to ptr, !dbg !51
  %field37 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !51
  %mutable = load i64, ptr %field37, align 8, !dbg !51
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !51
  store i64 %mutable, ptr %field38, align 8, !dbg !51
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !51
  store i64 %call33, ptr %field39, align 8, !dbg !51
  %struct.i6440 = ptrtoint ptr %struct35 to i64, !dbg !51
  %shl41 = shl i64 %struct.i6440, 8, !dbg !51
  %enum42 = or i64 %shl41, 2, !dbg !51
  ret i64 %enum42, !dbg !51

match.next28:                                     ; preds = %match.next7
  %match.cmp44 = icmp eq i64 %tag, 3, !dbg !51
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !51

match.arm43:                                      ; preds = %match.next28
  %payload46 = ashr i64 %te1, 8, !dbg !51
  %call47 = call i64 @RawPtrTypeExpr.__field_get_elem(i64 %payload46), !dbg !52
  %rp_elem_te = alloca i64, align 8, !dbg !52
  store i64 %call47, ptr %rp_elem_te, align 8, !dbg !52
    #dbg_declare(ptr %rp_elem_te, !15, !DIExpression(), !53)
  %call48 = call i64 @RawPtrTypeExpr.__field_get_mutable(i64 %payload46), !dbg !54
  %rp_mut = alloca i64, align 8, !dbg !54
  store i64 %call48, ptr %rp_mut, align 8, !dbg !54
    #dbg_declare(ptr %rp_mut, !16, !DIExpression(), !55)
  %self49 = load i64, ptr %self, align 8, !dbg !56, !tbaa !26
  %call50 = call i64 @Checker.resolve_type(i64 %self49, i64 %call47), !dbg !56
  %rp_elem = alloca i64, align 8, !dbg !56
  store i64 %call50, ptr %rp_elem, align 8, !dbg !56
    #dbg_declare(ptr %rp_elem, !17, !DIExpression(), !57)
  %struct51 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field52 = getelementptr inbounds nuw { i64, i64 }, ptr %struct51, i32 0, i32 0, !dbg !58
  store i64 %call48, ptr %field52, align 8, !dbg !58
  %field53 = getelementptr inbounds nuw { i64, i64 }, ptr %struct51, i32 0, i32 1, !dbg !58
  store i64 %call50, ptr %field53, align 8, !dbg !58
  %struct.i6454 = ptrtoint ptr %struct51 to i64, !dbg !58
  %shl55 = shl i64 %struct.i6454, 8, !dbg !58
  %enum56 = or i64 %shl55, 2, !dbg !58
  ret i64 %enum56, !dbg !58

match.next45:                                     ; preds = %match.next28
  %match.cmp58 = icmp eq i64 %tag, 4, !dbg !58
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !58

match.arm57:                                      ; preds = %match.next45
  %payload60 = ashr i64 %te1, 8, !dbg !58
  %self61 = load i64, ptr %self, align 8, !dbg !59, !tbaa !26
  %s.ptr62 = inttoptr i64 %payload60 to ptr, !dbg !59
  %field63 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !59
  %elem64 = load i64, ptr %field63, align 8, !dbg !59
  %call65 = call i64 @Checker.resolve_type(i64 %self61, i64 %elem64), !dbg !59
  %elem66 = alloca i64, align 8, !dbg !59
  store i64 %call65, ptr %elem66, align 8, !dbg !59
    #dbg_declare(ptr %elem66, !18, !DIExpression(), !60)
  %struct67 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !61
  %field68 = getelementptr inbounds nuw { i64 }, ptr %struct67, i32 0, i32 0, !dbg !61
  store i64 %call65, ptr %field68, align 8, !dbg !61
  %struct.i6469 = ptrtoint ptr %struct67 to i64, !dbg !61
  %shl70 = shl i64 %struct.i6469, 8, !dbg !61
  %enum71 = or i64 %shl70, 3, !dbg !61
  ret i64 %enum71, !dbg !61

match.next59:                                     ; preds = %match.next45
  %match.cmp73 = icmp eq i64 %tag, 5, !dbg !61
  br i1 %match.cmp73, label %match.arm72, label %match.next74, !dbg !61

match.arm72:                                      ; preds = %match.next59
  %payload75 = ashr i64 %te1, 8, !dbg !61
  %self76 = load i64, ptr %self, align 8, !dbg !62, !tbaa !26
  %s.ptr77 = inttoptr i64 %payload75 to ptr, !dbg !62
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 2, !dbg !62
  %elem79 = load i64, ptr %field78, align 8, !dbg !62
  %call80 = call i64 @Checker.resolve_type(i64 %self76, i64 %elem79), !dbg !62
  %elem81 = alloca i64, align 8, !dbg !62
  store i64 %call80, ptr %elem81, align 8, !dbg !62
    #dbg_declare(ptr %elem81, !19, !DIExpression(), !63)
  %struct82 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %field83 = getelementptr inbounds nuw { i64, i64 }, ptr %struct82, i32 0, i32 0, !dbg !64
  store i64 0, ptr %field83, align 8, !dbg !64
  %field84 = getelementptr inbounds nuw { i64, i64 }, ptr %struct82, i32 0, i32 1, !dbg !64
  store i64 %call80, ptr %field84, align 8, !dbg !64
  %struct.i6485 = ptrtoint ptr %struct82 to i64, !dbg !64
  %shl86 = shl i64 %struct.i6485, 8, !dbg !64
  %enum87 = or i64 %shl86, 4, !dbg !64
  ret i64 %enum87, !dbg !64

match.next74:                                     ; preds = %match.next59
  %match.cmp89 = icmp eq i64 %tag, 6, !dbg !64
  br i1 %match.cmp89, label %match.arm88, label %match.next90, !dbg !64

match.arm88:                                      ; preds = %match.next74
  %payload91 = ashr i64 %te1, 8, !dbg !64
  %params = alloca i64, align 8, !dbg !65
  %call92 = call i64 @List.new(), !dbg !65
  store i64 %call92, ptr %params, align 8, !dbg !65, !tbaa !26
    #dbg_declare(ptr %params, !20, !DIExpression(), !66)
  %call93 = call i64 @FuncTypeExpr.__field_get_params(i64 %payload91), !dbg !67
  %fp_list = alloca i64, align 8, !dbg !67
  store i64 %call93, ptr %fp_list, align 8, !dbg !67
    #dbg_declare(ptr %fp_list, !21, !DIExpression(), !68)
  %call94 = call i64 @List.len(i64 %call93), !dbg !69
  %fp_count = alloca i64, align 8, !dbg !69
  store i64 %call94, ptr %fp_count, align 8, !dbg !69
    #dbg_declare(ptr %fp_count, !22, !DIExpression(), !70)
  %fpi = alloca i64, align 8, !dbg !71
  store i64 0, ptr %fpi, align 8, !dbg !71, !tbaa !26
    #dbg_declare(ptr %fpi, !23, !DIExpression(), !72)
  br label %while.cond95, !dbg !73

match.next90:                                     ; preds = %match.next74
  %match.cmp128 = icmp eq i64 %tag, 7, !dbg !74
  br i1 %match.cmp128, label %match.arm127, label %match.end, !dbg !74

while.cond95:                                     ; preds = %while.body96, %match.arm88
  %fpi98 = load i64, ptr %fpi, align 8, !dbg !73, !tbaa !26
  %lt99 = icmp slt i64 %fpi98, %call94, !dbg !73
  %lt.i64100 = zext i1 %lt99 to i64, !dbg !73
  %cond101 = trunc i64 %lt.i64100 to i1, !dbg !73
  br i1 %cond101, label %while.body96, label %while.end97, !dbg !73

while.body96:                                     ; preds = %while.cond95
  %fpi102 = load i64, ptr %fpi, align 8, !dbg !75, !tbaa !26
  %idx103 = call i64 @List.__index(i64 %call93, i64 %fpi102), !dbg !75
  %p = alloca i64, align 8, !dbg !75
  store i64 %idx103, ptr %p, align 8, !dbg !75
    #dbg_declare(ptr %p, !24, !DIExpression(), !76)
  %params104 = load i64, ptr %params, align 8, !dbg !75, !tbaa !26
  %self105 = load i64, ptr %self, align 8, !dbg !75, !tbaa !26
  %call106 = call i64 @Checker.resolve_type(i64 %self105, i64 %idx103), !dbg !75
  %call107 = call i64 @List.push(i64 %params104, i64 %call106), !dbg !75
  %fpi108 = load i64, ptr %fpi, align 8, !dbg !77, !tbaa !26
  %add109 = add i64 %fpi108, 1, !dbg !77
  store i64 %add109, ptr %fpi, align 8, !dbg !77, !tbaa !26
  br label %while.cond95, !dbg !77

while.end97:                                      ; preds = %while.cond95
  %self110 = load i64, ptr %self, align 8, !dbg !78, !tbaa !26
  %s.ptr111 = inttoptr i64 %payload91 to ptr, !dbg !78
  %field112 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 2, !dbg !78
  %ret = load i64, ptr %field112, align 8, !dbg !78
  %call113 = call i64 @Checker.resolve_type(i64 %self110, i64 %ret), !dbg !78
  %ret114 = alloca i64, align 8, !dbg !78
  store i64 %call113, ptr %ret114, align 8, !dbg !78
    #dbg_declare(ptr %ret114, !25, !DIExpression(), !79)
  %struct115 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 0, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field116, align 8, !dbg !74
  %params117 = load i64, ptr %params, align 8, !dbg !74, !tbaa !26
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 1, !dbg !74
  store i64 %params117, ptr %field118, align 8, !dbg !74
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 2, !dbg !74
  store i64 %call113, ptr %field119, align 8, !dbg !74
  %call120 = call i64 @List.new(), !dbg !74
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 3, !dbg !74
  store i64 %call120, ptr %field121, align 8, !dbg !74
  %call122 = call i64 @List.new(), !dbg !74
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct115, i32 0, i32 4, !dbg !74
  store i64 %call122, ptr %field123, align 8, !dbg !74
  %struct.i64124 = ptrtoint ptr %struct115 to i64, !dbg !74
  %shl125 = shl i64 %struct.i64124, 8, !dbg !74
  %enum126 = or i64 %shl125, 7, !dbg !74
  ret i64 %enum126, !dbg !74

match.arm127:                                     ; preds = %match.next90
  %call129 = call i64 @mk_void(), !dbg !30
  ret i64 %call129, !dbg !30
}

define i64 @Checker.resolve_builtin_or_named(i64 %0, i64 %1, i64 %2) !dbg !80 {
entry:
  %self = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %self, align 8, !dbg !84
  %name = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %name, align 8, !dbg !84
  %pos = alloca i64, align 8, !dbg !84
  store i64 %2, ptr %pos, align 8, !dbg !84
  %name1 = load i64, ptr %name, align 8, !dbg !84, !tbaa !26
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !84
  %cond = trunc i64 %streq to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  %call = call i64 @mk_i8(), !dbg !89
  ret i64 %call, !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !89, !tbaa !26
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !89
  %cond4 = trunc i64 %streq3 to i1, !dbg !89
  br i1 %cond4, label %then5, label %else6, !dbg !89

then5:                                            ; preds = %merge
  %call8 = call i64 @mk_i16(), !dbg !90
  ret i64 %call8, !dbg !90

else6:                                            ; preds = %merge
  br label %merge7, !dbg !90

merge7:                                           ; preds = %else6
  %name9 = load i64, ptr %name, align 8, !dbg !90, !tbaa !26
  %streq10 = call i64 @str_eq(i64 %name9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !90
  %cond11 = trunc i64 %streq10 to i1, !dbg !90
  br i1 %cond11, label %then12, label %else13, !dbg !90

then12:                                           ; preds = %merge7
  %call15 = call i64 @mk_i32(), !dbg !91
  ret i64 %call15, !dbg !91

else13:                                           ; preds = %merge7
  br label %merge14, !dbg !91

merge14:                                          ; preds = %else13
  %name16 = load i64, ptr %name, align 8, !dbg !91, !tbaa !26
  %streq17 = call i64 @str_eq(i64 %name16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !91
  %cond18 = trunc i64 %streq17 to i1, !dbg !91
  br i1 %cond18, label %then19, label %else20, !dbg !91

then19:                                           ; preds = %merge14
  %call22 = call i64 @mk_i64(), !dbg !92
  ret i64 %call22, !dbg !92

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !92

merge21:                                          ; preds = %else20
  %name23 = load i64, ptr %name, align 8, !dbg !92, !tbaa !26
  %streq24 = call i64 @str_eq(i64 %name23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !92
  %cond25 = trunc i64 %streq24 to i1, !dbg !92
  br i1 %cond25, label %then26, label %else27, !dbg !92

then26:                                           ; preds = %merge21
  %call29 = call i64 @mk_u8(), !dbg !93
  ret i64 %call29, !dbg !93

else27:                                           ; preds = %merge21
  br label %merge28, !dbg !93

merge28:                                          ; preds = %else27
  %name30 = load i64, ptr %name, align 8, !dbg !93, !tbaa !26
  %streq31 = call i64 @str_eq(i64 %name30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !93
  %cond32 = trunc i64 %streq31 to i1, !dbg !93
  br i1 %cond32, label %then33, label %else34, !dbg !93

then33:                                           ; preds = %merge28
  %call36 = call i64 @mk_u16(), !dbg !94
  ret i64 %call36, !dbg !94

else34:                                           ; preds = %merge28
  br label %merge35, !dbg !94

merge35:                                          ; preds = %else34
  %name37 = load i64, ptr %name, align 8, !dbg !94, !tbaa !26
  %streq38 = call i64 @str_eq(i64 %name37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !94
  %cond39 = trunc i64 %streq38 to i1, !dbg !94
  br i1 %cond39, label %then40, label %else41, !dbg !94

then40:                                           ; preds = %merge35
  %call43 = call i64 @mk_u32(), !dbg !95
  ret i64 %call43, !dbg !95

else41:                                           ; preds = %merge35
  br label %merge42, !dbg !95

merge42:                                          ; preds = %else41
  %name44 = load i64, ptr %name, align 8, !dbg !95, !tbaa !26
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !95
  %cond46 = trunc i64 %streq45 to i1, !dbg !95
  br i1 %cond46, label %then47, label %else48, !dbg !95

then47:                                           ; preds = %merge42
  %call50 = call i64 @mk_u64(), !dbg !96
  ret i64 %call50, !dbg !96

else48:                                           ; preds = %merge42
  br label %merge49, !dbg !96

merge49:                                          ; preds = %else48
  %name51 = load i64, ptr %name, align 8, !dbg !96, !tbaa !26
  %streq52 = call i64 @str_eq(i64 %name51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !96
  %cond53 = trunc i64 %streq52 to i1, !dbg !96
  br i1 %cond53, label %then54, label %else55, !dbg !96

then54:                                           ; preds = %merge49
  %call57 = call i64 @mk_f32(), !dbg !97
  ret i64 %call57, !dbg !97

else55:                                           ; preds = %merge49
  br label %merge56, !dbg !97

merge56:                                          ; preds = %else55
  %name58 = load i64, ptr %name, align 8, !dbg !97, !tbaa !26
  %streq59 = call i64 @str_eq(i64 %name58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !97
  %cond60 = trunc i64 %streq59 to i1, !dbg !97
  br i1 %cond60, label %then61, label %else62, !dbg !97

then61:                                           ; preds = %merge56
  %call64 = call i64 @mk_f64(), !dbg !98
  ret i64 %call64, !dbg !98

else62:                                           ; preds = %merge56
  br label %merge63, !dbg !98

merge63:                                          ; preds = %else62
  %name65 = load i64, ptr %name, align 8, !dbg !98, !tbaa !26
  %streq66 = call i64 @str_eq(i64 %name65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !98
  %cond67 = trunc i64 %streq66 to i1, !dbg !98
  br i1 %cond67, label %then68, label %else69, !dbg !98

then68:                                           ; preds = %merge63
  %call71 = call i64 @mk_bool(), !dbg !99
  ret i64 %call71, !dbg !99

else69:                                           ; preds = %merge63
  br label %merge70, !dbg !99

merge70:                                          ; preds = %else69
  %name72 = load i64, ptr %name, align 8, !dbg !99, !tbaa !26
  %streq73 = call i64 @str_eq(i64 %name72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !99
  %cond74 = trunc i64 %streq73 to i1, !dbg !99
  br i1 %cond74, label %then75, label %else76, !dbg !99

then75:                                           ; preds = %merge70
  %call78 = call i64 @mk_string(), !dbg !100
  ret i64 %call78, !dbg !100

else76:                                           ; preds = %merge70
  br label %merge77, !dbg !100

merge77:                                          ; preds = %else76
  %name79 = load i64, ptr %name, align 8, !dbg !100, !tbaa !26
  %streq80 = call i64 @str_eq(i64 %name79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !100
  %cond81 = trunc i64 %streq80 to i1, !dbg !100
  br i1 %cond81, label %then82, label %else83, !dbg !100

then82:                                           ; preds = %merge77
  %call85 = call i64 @mk_byte(), !dbg !101
  ret i64 %call85, !dbg !101

else83:                                           ; preds = %merge77
  br label %merge84, !dbg !101

merge84:                                          ; preds = %else83
  %name86 = load i64, ptr %name, align 8, !dbg !101, !tbaa !26
  %streq87 = call i64 @str_eq(i64 %name86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !101
  %cond88 = trunc i64 %streq87 to i1, !dbg !101
  br i1 %cond88, label %then89, label %else90, !dbg !101

then89:                                           ; preds = %merge84
  %call92 = call i64 @mk_void(), !dbg !102
  ret i64 %call92, !dbg !102

else90:                                           ; preds = %merge84
  br label %merge91, !dbg !102

merge91:                                          ; preds = %else90
  %name93 = load i64, ptr %name, align 8, !dbg !102, !tbaa !26
  %streq94 = call i64 @str_eq(i64 %name93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !102
  %cond95 = trunc i64 %streq94 to i1, !dbg !102
  br i1 %cond95, label %then96, label %else97, !dbg !102

then96:                                           ; preds = %merge91
  %self99 = load i64, ptr %self, align 8, !dbg !102, !tbaa !26
  %s.ptr = inttoptr i64 %self99 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !102
  %self_type_name = load i64, ptr %field, align 8, !dbg !102
  %streq100 = call i64 @str_eq(i64 %self_type_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !102
  %strne.cmp = icmp eq i64 %streq100, 0, !dbg !102
  %strne = zext i1 %strne.cmp to i64, !dbg !102
  %cond101 = trunc i64 %strne to i1, !dbg !102
  br i1 %cond101, label %then102, label %else103, !dbg !102

else97:                                           ; preds = %merge91
  br label %merge98, !dbg !103

merge98:                                          ; preds = %else97
  %self116 = load i64, ptr %self, align 8, !dbg !104, !tbaa !26
  %s.ptr117 = inttoptr i64 %self116 to ptr, !dbg !104
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 10, !dbg !104
  %type_aliases = load i64, ptr %field118, align 8, !dbg !104
  %name119 = load i64, ptr %name, align 8, !dbg !104, !tbaa !26
  %call120 = call i64 @Map.get(i64 %type_aliases, i64 %name119), !dbg !104
  %alias = alloca i64, align 8, !dbg !104
  store i64 %call120, ptr %alias, align 8, !dbg !104
    #dbg_declare(ptr %alias, !82, !DIExpression(), !105)
  %match.res = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res, align 8, !dbg !104
  %tag = and i64 %call120, 255, !dbg !104
  %tag.val = call i64 @Option.Some(), !dbg !104
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !104
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !104

then102:                                          ; preds = %then96
  %self105 = load i64, ptr %self, align 8, !dbg !106, !tbaa !26
  %self106 = load i64, ptr %self, align 8, !dbg !106, !tbaa !26
  %s.ptr107 = inttoptr i64 %self106 to ptr, !dbg !106
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 13, !dbg !106
  %self_type_name109 = load i64, ptr %field108, align 8, !dbg !106
  %pos110 = load i64, ptr %pos, align 8, !dbg !106, !tbaa !26
  %call111 = call i64 @Checker.resolve_builtin_or_named(i64 %self105, i64 %self_type_name109, i64 %pos110), !dbg !106
  ret i64 %call111, !dbg !106

else103:                                          ; preds = %then96
  br label %merge104, !dbg !106

merge104:                                         ; preds = %else103
  %self112 = load i64, ptr %self, align 8, !dbg !106, !tbaa !26
  %pos113 = load i64, ptr %pos, align 8, !dbg !106, !tbaa !26
  %call114 = call i64 @Checker.error(i64 %self112, i64 %pos113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !106
  %call115 = call i64 @mk_error(), !dbg !103
  ret i64 %call115, !dbg !103

match.end:                                        ; preds = %match.arm121, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !107
  %self124 = load i64, ptr %self, align 8, !dbg !108, !tbaa !26
  %s.ptr125 = inttoptr i64 %self124 to ptr, !dbg !108
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 3, !dbg !108
  %types = load i64, ptr %field126, align 8, !dbg !108
  %name127 = load i64, ptr %name, align 8, !dbg !108, !tbaa !26
  %call128 = call i64 @Map.get(i64 %types, i64 %name127), !dbg !108
  %found = alloca i64, align 8, !dbg !108
  store i64 %call128, ptr %found, align 8, !dbg !108
    #dbg_declare(ptr %found, !83, !DIExpression(), !109)
  %match.res129 = alloca i64, align 8, !dbg !108
  store i64 0, ptr %match.res129, align 8, !dbg !108
  %tag130 = and i64 %call128, 255, !dbg !108
  %tag.val133 = call i64 @Option.Some(), !dbg !108
  %match.cmp134 = icmp eq i64 %tag130, %tag.val133, !dbg !108
  br i1 %match.cmp134, label %match.arm132, label %match.next135, !dbg !108

match.arm:                                        ; preds = %merge98
  %payload = ashr i64 %call120, 8, !dbg !104
  ret i64 %payload, !dbg !107

match.next:                                       ; preds = %merge98
  %tag.val122 = call i64 @Option.None(), !dbg !107
  %match.cmp123 = icmp eq i64 %tag, %tag.val122, !dbg !107
  br i1 %match.cmp123, label %match.arm121, label %match.end, !dbg !107

match.arm121:                                     ; preds = %match.next
  br label %match.end, !dbg !107

match.end131:                                     ; preds = %match.next135
  %match.val146 = load i64, ptr %match.res129, align 8, !dbg !110
  ret i64 %match.val146, !dbg !110

match.arm132:                                     ; preds = %match.end
  %payload136 = ashr i64 %call128, 8, !dbg !108
  ret i64 %payload136, !dbg !111

match.next135:                                    ; preds = %match.end
  %tag.val138 = call i64 @Option.None(), !dbg !111
  %match.cmp139 = icmp eq i64 %tag130, %tag.val138, !dbg !111
  br i1 %match.cmp139, label %match.arm137, label %match.end131, !dbg !111

match.arm137:                                     ; preds = %match.next135
  %self140 = load i64, ptr %self, align 8, !dbg !111, !tbaa !26
  %pos141 = load i64, ptr %pos, align 8, !dbg !111, !tbaa !26
  %name142 = load i64, ptr %name, align 8, !dbg !111, !tbaa !26
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %name142), !dbg !111
  %concat143 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !111
  %call144 = call i64 @Checker.error(i64 %self140, i64 %pos141, i64 %concat143), !dbg !111
  %call145 = call i64 @mk_error(), !dbg !110
  ret i64 %call145, !dbg !110
}

declare i64 @List.new()

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_pos(i64)

define i64 @Checker.check_generic_arity(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !85 {
entry:
  %self = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %self, align 8, !dbg !30
  %name = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %name, align 8, !dbg !30
  %arg_count = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %arg_count, align 8, !dbg !30
  %pos = alloca i64, align 8, !dbg !30
  store i64 %3, ptr %pos, align 8, !dbg !30
  %name1 = load i64, ptr %name, align 8, !dbg !30, !tbaa !26
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !30
  %cond = trunc i64 %streq to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  %arg_count2 = load i64, ptr %arg_count, align 8, !dbg !30, !tbaa !26
  %ne = icmp ne i64 %arg_count2, 1, !dbg !30
  %ne.i64 = zext i1 %ne to i64, !dbg !30
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !30
  br i1 %cond3, label %then4, label %else5, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !112

merge:                                            ; preds = %else
  %name9 = load i64, ptr %name, align 8, !dbg !112, !tbaa !26
  %streq10 = call i64 @str_eq(i64 %name9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !112
  %cond11 = trunc i64 %streq10 to i1, !dbg !112
  br i1 %cond11, label %then12, label %else13, !dbg !112

then4:                                            ; preds = %then
  %self7 = load i64, ptr %self, align 8, !dbg !30, !tbaa !26
  %pos8 = load i64, ptr %pos, align 8, !dbg !30, !tbaa !26
  %call = call i64 @Checker.error(i64 %self7, i64 %pos8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !30
  br label %merge6, !dbg !30

else5:                                            ; preds = %then
  br label %merge6, !dbg !30

merge6:                                           ; preds = %else5, %then4
  %ifval = phi i64 [ %call, %then4 ], [ 0, %else5 ], !dbg !30
  ret i64 0, !dbg !112

then12:                                           ; preds = %merge
  %arg_count15 = load i64, ptr %arg_count, align 8, !dbg !112, !tbaa !26
  %ne16 = icmp ne i64 %arg_count15, 2, !dbg !112
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !112
  %cond18 = trunc i64 %ne.i6417 to i1, !dbg !112
  br i1 %cond18, label %then19, label %else20, !dbg !112

else13:                                           ; preds = %merge
  br label %merge14, !dbg !113

merge14:                                          ; preds = %else13
  %name26 = load i64, ptr %name, align 8, !dbg !113, !tbaa !26
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !113
  %cond28 = trunc i64 %streq27 to i1, !dbg !113
  br i1 %cond28, label %then29, label %else30, !dbg !113

then19:                                           ; preds = %then12
  %self22 = load i64, ptr %self, align 8, !dbg !112, !tbaa !26
  %pos23 = load i64, ptr %pos, align 8, !dbg !112, !tbaa !26
  %call24 = call i64 @Checker.error(i64 %self22, i64 %pos23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !112
  br label %merge21, !dbg !112

else20:                                           ; preds = %then12
  br label %merge21, !dbg !112

merge21:                                          ; preds = %else20, %then19
  %ifval25 = phi i64 [ %call24, %then19 ], [ 0, %else20 ], !dbg !112
  ret i64 0, !dbg !113

then29:                                           ; preds = %merge14
  %arg_count32 = load i64, ptr %arg_count, align 8, !dbg !113, !tbaa !26
  %ne33 = icmp ne i64 %arg_count32, 1, !dbg !113
  %ne.i6434 = zext i1 %ne33 to i64, !dbg !113
  %cond35 = trunc i64 %ne.i6434 to i1, !dbg !113
  br i1 %cond35, label %then36, label %else37, !dbg !113

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !114

merge31:                                          ; preds = %else30
  %name43 = load i64, ptr %name, align 8, !dbg !114, !tbaa !26
  %streq44 = call i64 @str_eq(i64 %name43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !114
  %cond45 = trunc i64 %streq44 to i1, !dbg !114
  br i1 %cond45, label %then46, label %else47, !dbg !114

then36:                                           ; preds = %then29
  %self39 = load i64, ptr %self, align 8, !dbg !113, !tbaa !26
  %pos40 = load i64, ptr %pos, align 8, !dbg !113, !tbaa !26
  %call41 = call i64 @Checker.error(i64 %self39, i64 %pos40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !113
  br label %merge38, !dbg !113

else37:                                           ; preds = %then29
  br label %merge38, !dbg !113

merge38:                                          ; preds = %else37, %then36
  %ifval42 = phi i64 [ %call41, %then36 ], [ 0, %else37 ], !dbg !113
  ret i64 0, !dbg !114

then46:                                           ; preds = %merge31
  %arg_count49 = load i64, ptr %arg_count, align 8, !dbg !114, !tbaa !26
  %ne50 = icmp ne i64 %arg_count49, 2, !dbg !114
  %ne.i6451 = zext i1 %ne50 to i64, !dbg !114
  %cond52 = trunc i64 %ne.i6451 to i1, !dbg !114
  br i1 %cond52, label %then53, label %else54, !dbg !114

else47:                                           ; preds = %merge31
  br label %merge48, !dbg !115

merge48:                                          ; preds = %else47
  %self60 = load i64, ptr %self, align 8, !dbg !116, !tbaa !26
  %s.ptr = inttoptr i64 %self60 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !116
  %types = load i64, ptr %field, align 8, !dbg !116
  %name61 = load i64, ptr %name, align 8, !dbg !116, !tbaa !26
  %call62 = call i64 @Map.get(i64 %types, i64 %name61), !dbg !116
  %found = alloca i64, align 8, !dbg !116
  store i64 %call62, ptr %found, align 8, !dbg !116
    #dbg_declare(ptr %found, !87, !DIExpression(), !117)
  %match.res = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res, align 8, !dbg !116
  %tag = and i64 %call62, 255, !dbg !116
  %tag.val = call i64 @Option.Some(), !dbg !116
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !116
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !116

then53:                                           ; preds = %then46
  %self56 = load i64, ptr %self, align 8, !dbg !114, !tbaa !26
  %pos57 = load i64, ptr %pos, align 8, !dbg !114, !tbaa !26
  %call58 = call i64 @Checker.error(i64 %self56, i64 %pos57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !114
  br label %merge55, !dbg !114

else54:                                           ; preds = %then46
  br label %merge55, !dbg !114

merge55:                                          ; preds = %else54, %then53
  %ifval59 = phi i64 [ %call58, %then53 ], [ 0, %else54 ], !dbg !114
  ret i64 0, !dbg !115

match.end:                                        ; preds = %match.arm63, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !118
  %self66 = load i64, ptr %self, align 8, !dbg !119, !tbaa !26
  %s.ptr67 = inttoptr i64 %self66 to ptr, !dbg !119
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 5, !dbg !119
  %traits = load i64, ptr %field68, align 8, !dbg !119
  %name69 = load i64, ptr %name, align 8, !dbg !119, !tbaa !26
  %call70 = call i64 @Map.get(i64 %traits, i64 %name69), !dbg !119
  %found_trait = alloca i64, align 8, !dbg !119
  store i64 %call70, ptr %found_trait, align 8, !dbg !119
    #dbg_declare(ptr %found_trait, !88, !DIExpression(), !120)
  %match.res71 = alloca i64, align 8, !dbg !119
  store i64 0, ptr %match.res71, align 8, !dbg !119
  %tag72 = and i64 %call70, 255, !dbg !119
  %tag.val75 = call i64 @Option.Some(), !dbg !119
  %match.cmp76 = icmp eq i64 %tag72, %tag.val75, !dbg !119
  br i1 %match.cmp76, label %match.arm74, label %match.next77, !dbg !119

match.arm:                                        ; preds = %merge48
  %payload = ashr i64 %call62, 8, !dbg !116
  ret i64 0, !dbg !118

match.next:                                       ; preds = %merge48
  %tag.val64 = call i64 @Option.None(), !dbg !118
  %match.cmp65 = icmp eq i64 %tag, %tag.val64, !dbg !118
  br i1 %match.cmp65, label %match.arm63, label %match.end, !dbg !118

match.arm63:                                      ; preds = %match.next
  br label %match.end, !dbg !118

match.end73:                                      ; preds = %match.arm79, %match.next77
  %match.val85 = load i64, ptr %match.res71, align 8, !dbg !84
  ret i64 %match.val85, !dbg !84

match.arm74:                                      ; preds = %match.end
  %payload78 = ashr i64 %call70, 8, !dbg !119
  ret i64 0, !dbg !84

match.next77:                                     ; preds = %match.end
  %tag.val80 = call i64 @Option.None(), !dbg !84
  %match.cmp81 = icmp eq i64 %tag72, %tag.val80, !dbg !84
  br i1 %match.cmp81, label %match.arm79, label %match.end73, !dbg !84

match.arm79:                                      ; preds = %match.next77
  %self82 = load i64, ptr %self, align 8, !dbg !84, !tbaa !26
  %pos83 = load i64, ptr %pos, align 8, !dbg !84, !tbaa !26
  %call84 = call i64 @Checker.error(i64 %self82, i64 %pos83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !84
  store i64 %call84, ptr %match.res71, align 8, !dbg !84
  br label %match.end73, !dbg !84
}

declare noalias ptr @malloc(i32)

declare i64 @RawPtrTypeExpr.__field_get_elem(i64)

declare i64 @RawPtrTypeExpr.__field_get_mutable(i64)

declare i64 @FuncTypeExpr.__field_get_params(i64)

declare i64 @mk_void()

declare i64 @str_eq(i64, i64)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @mk_i8()

declare i64 @mk_i16()

declare i64 @mk_i32()

declare i64 @mk_i64()

declare i64 @mk_u8()

declare i64 @mk_u16()

declare i64 @mk_u32()

declare i64 @mk_u64()

declare i64 @mk_f32()

declare i64 @mk_f64()

declare i64 @mk_bool()

declare i64 @mk_string()

declare i64 @mk_byte()

declare i64 @mk_error()

declare i64 @__vela_string_concat(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/resolve.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.resolve_type", linkageName: "Checker.resolve_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25}
!6 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 30, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "ta_list", scope: !2, file: !1, line: 31, type: !7)
!9 = !DILocalVariable(name: "ta_count", scope: !2, file: !1, line: 32, type: !7)
!10 = !DILocalVariable(name: "tai", scope: !2, file: !1, line: 33, type: !7)
!11 = !DILocalVariable(name: "a", scope: !2, file: !1, line: 35, type: !7)
!12 = !DILocalVariable(name: "gname", scope: !2, file: !1, line: 40, type: !7)
!13 = !DILocalVariable(name: "gpos", scope: !2, file: !1, line: 41, type: !7)
!14 = !DILocalVariable(name: "elem", scope: !2, file: !1, line: 46, type: !7)
!15 = !DILocalVariable(name: "rp_elem_te", scope: !2, file: !1, line: 52, type: !7)
!16 = !DILocalVariable(name: "rp_mut", scope: !2, file: !1, line: 53, type: !7)
!17 = !DILocalVariable(name: "rp_elem", scope: !2, file: !1, line: 54, type: !7)
!18 = !DILocalVariable(name: "elem", scope: !2, file: !1, line: 58, type: !7)
!19 = !DILocalVariable(name: "elem", scope: !2, file: !1, line: 62, type: !7)
!20 = !DILocalVariable(name: "params", scope: !2, file: !1, line: 66, type: !7)
!21 = !DILocalVariable(name: "fp_list", scope: !2, file: !1, line: 67, type: !7)
!22 = !DILocalVariable(name: "fp_count", scope: !2, file: !1, line: 68, type: !7)
!23 = !DILocalVariable(name: "fpi", scope: !2, file: !1, line: 69, type: !7)
!24 = !DILocalVariable(name: "p", scope: !2, file: !1, line: 71, type: !7)
!25 = !DILocalVariable(name: "ret", scope: !2, file: !1, line: 75, type: !7)
!26 = !{!27, !27, i64 0}
!27 = !{!"vela_i64", !28, i64 0}
!28 = !{!"omnipotent_char", !29, i64 0}
!29 = !{!"Vela TBAA"}
!30 = !DILocation(line: 85, column: 17, scope: !2)
!31 = !DILocation(line: 26, column: 17, scope: !2)
!32 = !DILocation(line: 30, column: 17, scope: !2)
!33 = !DILocation(line: 30, scope: !2)
!34 = !DILocation(line: 31, column: 17, scope: !2)
!35 = !DILocation(line: 31, scope: !2)
!36 = !DILocation(line: 32, column: 17, scope: !2)
!37 = !DILocation(line: 32, scope: !2)
!38 = !DILocation(line: 33, column: 17, scope: !2)
!39 = !DILocation(line: 33, scope: !2)
!40 = !DILocation(line: 34, column: 17, scope: !2)
!41 = !DILocation(line: 43, column: 17, scope: !2)
!42 = !DILocation(line: 35, column: 21, scope: !2)
!43 = !DILocation(line: 35, scope: !2)
!44 = !DILocation(line: 37, column: 25, scope: !2)
!45 = !DILocation(line: 40, column: 17, scope: !2)
!46 = !DILocation(line: 40, scope: !2)
!47 = !DILocation(line: 41, column: 17, scope: !2)
!48 = !DILocation(line: 41, scope: !2)
!49 = !DILocation(line: 46, column: 17, scope: !2)
!50 = !DILocation(line: 46, scope: !2)
!51 = !DILocation(line: 47, column: 17, scope: !2)
!52 = !DILocation(line: 52, column: 17, scope: !2)
!53 = !DILocation(line: 52, scope: !2)
!54 = !DILocation(line: 53, column: 17, scope: !2)
!55 = !DILocation(line: 53, scope: !2)
!56 = !DILocation(line: 54, column: 17, scope: !2)
!57 = !DILocation(line: 54, scope: !2)
!58 = !DILocation(line: 55, column: 17, scope: !2)
!59 = !DILocation(line: 58, column: 17, scope: !2)
!60 = !DILocation(line: 58, scope: !2)
!61 = !DILocation(line: 59, column: 17, scope: !2)
!62 = !DILocation(line: 62, column: 17, scope: !2)
!63 = !DILocation(line: 62, scope: !2)
!64 = !DILocation(line: 63, column: 17, scope: !2)
!65 = !DILocation(line: 66, column: 17, scope: !2)
!66 = !DILocation(line: 66, scope: !2)
!67 = !DILocation(line: 67, column: 17, scope: !2)
!68 = !DILocation(line: 67, scope: !2)
!69 = !DILocation(line: 68, column: 17, scope: !2)
!70 = !DILocation(line: 68, scope: !2)
!71 = !DILocation(line: 69, column: 17, scope: !2)
!72 = !DILocation(line: 69, scope: !2)
!73 = !DILocation(line: 70, column: 17, scope: !2)
!74 = !DILocation(line: 76, column: 17, scope: !2)
!75 = !DILocation(line: 71, column: 21, scope: !2)
!76 = !DILocation(line: 71, scope: !2)
!77 = !DILocation(line: 73, column: 25, scope: !2)
!78 = !DILocation(line: 75, column: 17, scope: !2)
!79 = !DILocation(line: 75, scope: !2)
!80 = distinct !DISubprogram(name: "Checker.resolve_builtin_or_named", linkageName: "Checker.resolve_builtin_or_named", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "alias", scope: !80, file: !1, line: 147, type: !7)
!83 = !DILocalVariable(name: "found", scope: !80, file: !1, line: 154, type: !7)
!84 = !DILocation(line: 116, column: 33, scope: !85)
!85 = distinct !DISubprogram(name: "Checker.check_generic_arity", linkageName: "Checker.check_generic_arity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88}
!87 = !DILocalVariable(name: "found", scope: !85, file: !1, line: 109, type: !7)
!88 = !DILocalVariable(name: "found_trait", scope: !85, file: !1, line: 114, type: !7)
!89 = !DILocation(line: 124, column: 27, scope: !80)
!90 = !DILocation(line: 125, column: 28, scope: !80)
!91 = !DILocation(line: 126, column: 28, scope: !80)
!92 = !DILocation(line: 127, column: 28, scope: !80)
!93 = !DILocation(line: 128, column: 27, scope: !80)
!94 = !DILocation(line: 129, column: 28, scope: !80)
!95 = !DILocation(line: 130, column: 28, scope: !80)
!96 = !DILocation(line: 131, column: 28, scope: !80)
!97 = !DILocation(line: 132, column: 28, scope: !80)
!98 = !DILocation(line: 133, column: 28, scope: !80)
!99 = !DILocation(line: 134, column: 29, scope: !80)
!100 = !DILocation(line: 135, column: 31, scope: !80)
!101 = !DILocation(line: 136, column: 29, scope: !80)
!102 = !DILocation(line: 137, column: 29, scope: !80)
!103 = !DILocation(line: 143, column: 13, scope: !80)
!104 = !DILocation(line: 147, column: 9, scope: !80)
!105 = !DILocation(line: 147, scope: !80)
!106 = !DILocation(line: 140, column: 17, scope: !80)
!107 = !DILocation(line: 149, column: 33, scope: !80)
!108 = !DILocation(line: 154, column: 9, scope: !80)
!109 = !DILocation(line: 154, scope: !80)
!110 = !DILocation(line: 159, column: 17, scope: !80)
!111 = !DILocation(line: 156, column: 33, scope: !80)
!112 = !DILocation(line: 94, column: 13, scope: !85)
!113 = !DILocation(line: 98, column: 13, scope: !85)
!114 = !DILocation(line: 102, column: 13, scope: !85)
!115 = !DILocation(line: 106, column: 13, scope: !85)
!116 = !DILocation(line: 109, column: 9, scope: !85)
!117 = !DILocation(line: 109, scope: !85)
!118 = !DILocation(line: 111, column: 33, scope: !85)
!119 = !DILocation(line: 114, column: 9, scope: !85)
!120 = !DILocation(line: 114, scope: !85)

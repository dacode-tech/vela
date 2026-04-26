; ModuleID = 'bootstrap/stage2/src/checker/resolve.vl'
source_filename = "bootstrap/stage2/src/checker/resolve.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }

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

define ptr @Checker.resolve_type(ptr %0, ptr %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %te = alloca ptr, align 8
  store ptr %1, ptr %te, align 8
  %te1 = load ptr, ptr %te, align 8
  %v.i64 = ptrtoint ptr %te1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @TypeExpr.Named()
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next143
  %match.val = load i64, ptr %match.res, align 8, !dbg !26
  %ret.ptr196 = inttoptr i64 %match.val to ptr, !dbg !26
  ret ptr %ret.ptr196, !dbg !26

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %self2 = load i64, ptr %self, align 8, !dbg !27
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !27
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !27
  %xm.ptr3 = inttoptr i64 %payload to ptr, !dbg !27
  %fget4 = call i64 @NamedTypeExpr.__field_get_pos(ptr %xm.ptr3), !dbg !27
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !27
  %a.ptr5 = inttoptr i64 %fget to ptr, !dbg !27
  %a.ptr6 = inttoptr i64 %fget4 to ptr, !dbg !27
  %call = call i64 @Checker.resolve_builtin_or_named(ptr %a.ptr, ptr %a.ptr5, ptr %a.ptr6), !dbg !27
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @TypeExpr.Generic(), !dbg !27
  %ctag.ptr9 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr8, i32 0, i32 0, !dbg !27
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !27
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !27
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !27
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !27

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr15 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr214, i32 0, i32 1, !dbg !27
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !27
  %args = alloca i64, align 8, !dbg !28
  %call17 = call i64 @List.new(), !dbg !28
  store i64 %call17, ptr %args, align 8, !dbg !28
    #dbg_declare(ptr %args, !6, !DIExpression(), !29)
  %call18 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload16), !dbg !30
  %ta_list = alloca i64, align 8, !dbg !30
  store i64 %call18, ptr %ta_list, align 8, !dbg !30
    #dbg_declare(ptr %ta_list, !8, !DIExpression(), !31)
  %call19 = call i64 @List.len(i64 %call18), !dbg !32
  %ta_count = alloca i64, align 8, !dbg !32
  store i64 %call19, ptr %ta_count, align 8, !dbg !32
    #dbg_declare(ptr %ta_count, !9, !DIExpression(), !33)
  %tai = alloca i64, align 8, !dbg !34
  store i64 0, ptr %tai, align 8, !dbg !34
    #dbg_declare(ptr %tai, !10, !DIExpression(), !35)
  br label %while.cond, !dbg !36

match.next13:                                     ; preds = %match.next
  %ctor.ptr39 = call ptr @TypeExpr.Ref(), !dbg !37
  %ctag.ptr40 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr39, i32 0, i32 0, !dbg !37
  %ctag.i841 = load i8, ptr %ctag.ptr40, align 1, !dbg !37
  %ctag42 = zext i8 %ctag.i841 to i64, !dbg !37
  %match.cmp43 = icmp eq i64 %tag, %ctag42, !dbg !37
  br i1 %match.cmp43, label %match.arm38, label %match.next44, !dbg !37

while.cond:                                       ; preds = %while.body, %match.arm7
  %tai20 = load i64, ptr %tai, align 8, !dbg !36
  %lt = icmp slt i64 %tai20, %call19, !dbg !36
  %lt.i64 = zext i1 %lt to i64, !dbg !36
  %cond = trunc i64 %lt.i64 to i1, !dbg !36
  br i1 %cond, label %while.body, label %while.end, !dbg !36

while.body:                                       ; preds = %while.cond
  %tai21 = load i64, ptr %tai, align 8, !dbg !38
  %idx = call i64 @List.__index(i64 %call18, i64 %tai21), !dbg !38
  %a = alloca i64, align 8, !dbg !38
  store i64 %idx, ptr %a, align 8, !dbg !38
    #dbg_declare(ptr %a, !11, !DIExpression(), !39)
  %args22 = load i64, ptr %args, align 8, !dbg !38
  %self23 = load i64, ptr %self, align 8, !dbg !38
  %a.ptr24 = inttoptr i64 %self23 to ptr, !dbg !38
  %a.ptr25 = inttoptr i64 %idx to ptr, !dbg !38
  %call26 = call ptr @Checker.resolve_type(ptr %a.ptr24, ptr %a.ptr25), !dbg !38
  %r.nat = ptrtoint ptr %call26 to i64, !dbg !38
  %call27 = call i64 @List.push(i64 %args22, i64 %r.nat), !dbg !38
  %tai28 = load i64, ptr %tai, align 8, !dbg !40
  %add = add i64 %tai28, 1, !dbg !40
  store i64 %add, ptr %tai, align 8, !dbg !40
  br label %while.cond, !dbg !40

while.end:                                        ; preds = %while.cond
  %call29 = call i64 @GenericTypeExpr.__field_get_name(i64 %payload16), !dbg !41
  %gname = alloca i64, align 8, !dbg !41
  store i64 %call29, ptr %gname, align 8, !dbg !41
    #dbg_declare(ptr %gname, !12, !DIExpression(), !42)
  %call30 = call i64 @GenericTypeExpr.__field_get_pos(i64 %payload16), !dbg !43
  %gpos = alloca i64, align 8, !dbg !43
  store i64 %call30, ptr %gpos, align 8, !dbg !43
    #dbg_declare(ptr %gpos, !13, !DIExpression(), !44)
  %self31 = load i64, ptr %self, align 8, !dbg !43
  %a.ptr32 = inttoptr i64 %self31 to ptr, !dbg !43
  %a.ptr33 = inttoptr i64 %call29 to ptr, !dbg !43
  %a.ptr34 = inttoptr i64 %call30 to ptr, !dbg !43
  call void @Checker.check_generic_arity(ptr %a.ptr32, ptr %a.ptr33, i64 %call19, ptr %a.ptr34), !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %call29, ptr %field, align 8, !dbg !37
  %args35 = load i64, ptr %args, align 8, !dbg !37
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 %args35, ptr %field36, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %enum.ptr = call ptr @Type.GenericInst(i64 %struct.i64), !dbg !37
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !37
  %ret.ptr37 = inttoptr i64 %enum.i64 to ptr, !dbg !37
  ret ptr %ret.ptr37, !dbg !37

match.arm38:                                      ; preds = %match.next13
  %subj.ptr245 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr46 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr245, i32 0, i32 1, !dbg !37
  %payload47 = load i64, ptr %pay.ptr46, align 8, !dbg !37
  %self48 = load i64, ptr %self, align 8, !dbg !45
  %xm.ptr49 = inttoptr i64 %payload47 to ptr, !dbg !45
  %fget50 = call i64 @RefTypeExpr.__field_get_elem(ptr %xm.ptr49), !dbg !45
  %a.ptr51 = inttoptr i64 %self48 to ptr, !dbg !45
  %a.ptr52 = inttoptr i64 %fget50 to ptr, !dbg !45
  %call53 = call ptr @Checker.resolve_type(ptr %a.ptr51, ptr %a.ptr52), !dbg !45
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !45
  %elem = alloca i64, align 8, !dbg !45
  store i64 %r.nat54, ptr %elem, align 8, !dbg !45
    #dbg_declare(ptr %elem, !14, !DIExpression(), !46)
  %struct55 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %xm.ptr56 = inttoptr i64 %payload47 to ptr, !dbg !47
  %fget57 = call i64 @RefTypeExpr.__field_get_mutable(ptr %xm.ptr56), !dbg !47
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %struct55, i32 0, i32 0, !dbg !47
  store i64 %fget57, ptr %field58, align 8, !dbg !47
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %struct55, i32 0, i32 1, !dbg !47
  store i64 %r.nat54, ptr %field59, align 8, !dbg !47
  %struct.i6460 = ptrtoint ptr %struct55 to i64, !dbg !47
  %enum.ptr61 = call ptr @Type.Ref(i64 %struct.i6460), !dbg !47
  %enum.i6462 = ptrtoint ptr %enum.ptr61 to i64, !dbg !47
  %ret.ptr63 = inttoptr i64 %enum.i6462 to ptr, !dbg !47
  ret ptr %ret.ptr63, !dbg !47

match.next44:                                     ; preds = %match.next13
  %ctor.ptr65 = call ptr @TypeExpr.RawPtr(), !dbg !47
  %ctag.ptr66 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr65, i32 0, i32 0, !dbg !47
  %ctag.i867 = load i8, ptr %ctag.ptr66, align 1, !dbg !47
  %ctag68 = zext i8 %ctag.i867 to i64, !dbg !47
  %match.cmp69 = icmp eq i64 %tag, %ctag68, !dbg !47
  br i1 %match.cmp69, label %match.arm64, label %match.next70, !dbg !47

match.arm64:                                      ; preds = %match.next44
  %subj.ptr271 = inttoptr i64 %v.i64 to ptr, !dbg !47
  %pay.ptr72 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr271, i32 0, i32 1, !dbg !47
  %payload73 = load i64, ptr %pay.ptr72, align 8, !dbg !47
  %call74 = call i64 @RawPtrTypeExpr.__field_get_elem(i64 %payload73), !dbg !48
  %rp_elem_te = alloca i64, align 8, !dbg !48
  store i64 %call74, ptr %rp_elem_te, align 8, !dbg !48
    #dbg_declare(ptr %rp_elem_te, !15, !DIExpression(), !49)
  %call75 = call i64 @RawPtrTypeExpr.__field_get_mutable(i64 %payload73), !dbg !50
  %rp_mut = alloca i64, align 8, !dbg !50
  store i64 %call75, ptr %rp_mut, align 8, !dbg !50
    #dbg_declare(ptr %rp_mut, !16, !DIExpression(), !51)
  %self76 = load i64, ptr %self, align 8, !dbg !52
  %a.ptr77 = inttoptr i64 %self76 to ptr, !dbg !52
  %a.ptr78 = inttoptr i64 %call74 to ptr, !dbg !52
  %call79 = call ptr @Checker.resolve_type(ptr %a.ptr77, ptr %a.ptr78), !dbg !52
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !52
  %rp_elem = alloca i64, align 8, !dbg !52
  store i64 %r.nat80, ptr %rp_elem, align 8, !dbg !52
    #dbg_declare(ptr %rp_elem, !17, !DIExpression(), !53)
  %struct81 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %field82 = getelementptr inbounds nuw { i64, i64 }, ptr %struct81, i32 0, i32 0, !dbg !54
  store i64 %call75, ptr %field82, align 8, !dbg !54
  %field83 = getelementptr inbounds nuw { i64, i64 }, ptr %struct81, i32 0, i32 1, !dbg !54
  store i64 %r.nat80, ptr %field83, align 8, !dbg !54
  %struct.i6484 = ptrtoint ptr %struct81 to i64, !dbg !54
  %enum.ptr85 = call ptr @Type.Ref(i64 %struct.i6484), !dbg !54
  %enum.i6486 = ptrtoint ptr %enum.ptr85 to i64, !dbg !54
  %ret.ptr87 = inttoptr i64 %enum.i6486 to ptr, !dbg !54
  ret ptr %ret.ptr87, !dbg !54

match.next70:                                     ; preds = %match.next44
  %ctor.ptr89 = call ptr @TypeExpr.Slice(), !dbg !54
  %ctag.ptr90 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr89, i32 0, i32 0, !dbg !54
  %ctag.i891 = load i8, ptr %ctag.ptr90, align 1, !dbg !54
  %ctag92 = zext i8 %ctag.i891 to i64, !dbg !54
  %match.cmp93 = icmp eq i64 %tag, %ctag92, !dbg !54
  br i1 %match.cmp93, label %match.arm88, label %match.next94, !dbg !54

match.arm88:                                      ; preds = %match.next70
  %subj.ptr295 = inttoptr i64 %v.i64 to ptr, !dbg !54
  %pay.ptr96 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr295, i32 0, i32 1, !dbg !54
  %payload97 = load i64, ptr %pay.ptr96, align 8, !dbg !54
  %self98 = load i64, ptr %self, align 8, !dbg !55
  %xm.ptr99 = inttoptr i64 %payload97 to ptr, !dbg !55
  %fget100 = call i64 @SliceTypeExpr.__field_get_elem(ptr %xm.ptr99), !dbg !55
  %a.ptr101 = inttoptr i64 %self98 to ptr, !dbg !55
  %a.ptr102 = inttoptr i64 %fget100 to ptr, !dbg !55
  %call103 = call ptr @Checker.resolve_type(ptr %a.ptr101, ptr %a.ptr102), !dbg !55
  %r.nat104 = ptrtoint ptr %call103 to i64, !dbg !55
  %elem105 = alloca i64, align 8, !dbg !55
  store i64 %r.nat104, ptr %elem105, align 8, !dbg !55
    #dbg_declare(ptr %elem105, !18, !DIExpression(), !56)
  %struct106 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !57
  %field107 = getelementptr inbounds nuw { i64 }, ptr %struct106, i32 0, i32 0, !dbg !57
  store i64 %r.nat104, ptr %field107, align 8, !dbg !57
  %struct.i64108 = ptrtoint ptr %struct106 to i64, !dbg !57
  %enum.ptr109 = call ptr @Type.Slice(i64 %struct.i64108), !dbg !57
  %enum.i64110 = ptrtoint ptr %enum.ptr109 to i64, !dbg !57
  %ret.ptr111 = inttoptr i64 %enum.i64110 to ptr, !dbg !57
  ret ptr %ret.ptr111, !dbg !57

match.next94:                                     ; preds = %match.next70
  %ctor.ptr113 = call ptr @TypeExpr.Array(), !dbg !57
  %ctag.ptr114 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr113, i32 0, i32 0, !dbg !57
  %ctag.i8115 = load i8, ptr %ctag.ptr114, align 1, !dbg !57
  %ctag116 = zext i8 %ctag.i8115 to i64, !dbg !57
  %match.cmp117 = icmp eq i64 %tag, %ctag116, !dbg !57
  br i1 %match.cmp117, label %match.arm112, label %match.next118, !dbg !57

match.arm112:                                     ; preds = %match.next94
  %subj.ptr2119 = inttoptr i64 %v.i64 to ptr, !dbg !57
  %pay.ptr120 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2119, i32 0, i32 1, !dbg !57
  %payload121 = load i64, ptr %pay.ptr120, align 8, !dbg !57
  %self122 = load i64, ptr %self, align 8, !dbg !58
  %xm.ptr123 = inttoptr i64 %payload121 to ptr, !dbg !58
  %fget124 = call i64 @ArrayTypeExpr.__field_get_elem(ptr %xm.ptr123), !dbg !58
  %a.ptr125 = inttoptr i64 %self122 to ptr, !dbg !58
  %a.ptr126 = inttoptr i64 %fget124 to ptr, !dbg !58
  %call127 = call ptr @Checker.resolve_type(ptr %a.ptr125, ptr %a.ptr126), !dbg !58
  %r.nat128 = ptrtoint ptr %call127 to i64, !dbg !58
  %elem129 = alloca i64, align 8, !dbg !58
  store i64 %r.nat128, ptr %elem129, align 8, !dbg !58
    #dbg_declare(ptr %elem129, !19, !DIExpression(), !59)
  %struct130 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %field131 = getelementptr inbounds nuw { i64, i64 }, ptr %struct130, i32 0, i32 0, !dbg !60
  store i64 0, ptr %field131, align 8, !dbg !60
  %field132 = getelementptr inbounds nuw { i64, i64 }, ptr %struct130, i32 0, i32 1, !dbg !60
  store i64 %r.nat128, ptr %field132, align 8, !dbg !60
  %struct.i64133 = ptrtoint ptr %struct130 to i64, !dbg !60
  %enum.ptr134 = call ptr @Type.Array(i64 %struct.i64133), !dbg !60
  %enum.i64135 = ptrtoint ptr %enum.ptr134 to i64, !dbg !60
  %ret.ptr136 = inttoptr i64 %enum.i64135 to ptr, !dbg !60
  ret ptr %ret.ptr136, !dbg !60

match.next118:                                    ; preds = %match.next94
  %ctor.ptr138 = call ptr @TypeExpr.Func(), !dbg !60
  %ctag.ptr139 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr138, i32 0, i32 0, !dbg !60
  %ctag.i8140 = load i8, ptr %ctag.ptr139, align 1, !dbg !60
  %ctag141 = zext i8 %ctag.i8140 to i64, !dbg !60
  %match.cmp142 = icmp eq i64 %tag, %ctag141, !dbg !60
  br i1 %match.cmp142, label %match.arm137, label %match.next143, !dbg !60

match.arm137:                                     ; preds = %match.next118
  %subj.ptr2144 = inttoptr i64 %v.i64 to ptr, !dbg !60
  %pay.ptr145 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2144, i32 0, i32 1, !dbg !60
  %payload146 = load i64, ptr %pay.ptr145, align 8, !dbg !60
  %params = alloca i64, align 8, !dbg !61
  %call147 = call i64 @List.new(), !dbg !61
  store i64 %call147, ptr %params, align 8, !dbg !61
    #dbg_declare(ptr %params, !20, !DIExpression(), !62)
  %call148 = call i64 @FuncTypeExpr.__field_get_params(i64 %payload146), !dbg !63
  %fp_list = alloca i64, align 8, !dbg !63
  store i64 %call148, ptr %fp_list, align 8, !dbg !63
    #dbg_declare(ptr %fp_list, !21, !DIExpression(), !64)
  %call149 = call i64 @List.len(i64 %call148), !dbg !65
  %fp_count = alloca i64, align 8, !dbg !65
  store i64 %call149, ptr %fp_count, align 8, !dbg !65
    #dbg_declare(ptr %fp_count, !22, !DIExpression(), !66)
  %fpi = alloca i64, align 8, !dbg !67
  store i64 0, ptr %fpi, align 8, !dbg !67
    #dbg_declare(ptr %fpi, !23, !DIExpression(), !68)
  br label %while.cond150, !dbg !69

match.next143:                                    ; preds = %match.next118
  %ctor.ptr189 = call ptr @TypeExpr.Infer(), !dbg !70
  %ctag.ptr190 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr189, i32 0, i32 0, !dbg !70
  %ctag.i8191 = load i8, ptr %ctag.ptr190, align 1, !dbg !70
  %ctag192 = zext i8 %ctag.i8191 to i64, !dbg !70
  %match.cmp193 = icmp eq i64 %tag, %ctag192, !dbg !70
  br i1 %match.cmp193, label %match.arm188, label %match.end, !dbg !70

while.cond150:                                    ; preds = %while.body151, %match.arm137
  %fpi153 = load i64, ptr %fpi, align 8, !dbg !69
  %lt154 = icmp slt i64 %fpi153, %call149, !dbg !69
  %lt.i64155 = zext i1 %lt154 to i64, !dbg !69
  %cond156 = trunc i64 %lt.i64155 to i1, !dbg !69
  br i1 %cond156, label %while.body151, label %while.end152, !dbg !69

while.body151:                                    ; preds = %while.cond150
  %fpi157 = load i64, ptr %fpi, align 8, !dbg !71
  %idx158 = call i64 @List.__index(i64 %call148, i64 %fpi157), !dbg !71
  %p = alloca i64, align 8, !dbg !71
  store i64 %idx158, ptr %p, align 8, !dbg !71
    #dbg_declare(ptr %p, !24, !DIExpression(), !72)
  %params159 = load i64, ptr %params, align 8, !dbg !71
  %self160 = load i64, ptr %self, align 8, !dbg !71
  %a.ptr161 = inttoptr i64 %self160 to ptr, !dbg !71
  %a.ptr162 = inttoptr i64 %idx158 to ptr, !dbg !71
  %call163 = call ptr @Checker.resolve_type(ptr %a.ptr161, ptr %a.ptr162), !dbg !71
  %r.nat164 = ptrtoint ptr %call163 to i64, !dbg !71
  %call165 = call i64 @List.push(i64 %params159, i64 %r.nat164), !dbg !71
  %fpi166 = load i64, ptr %fpi, align 8, !dbg !73
  %add167 = add i64 %fpi166, 1, !dbg !73
  store i64 %add167, ptr %fpi, align 8, !dbg !73
  br label %while.cond150, !dbg !73

while.end152:                                     ; preds = %while.cond150
  %self168 = load i64, ptr %self, align 8, !dbg !74
  %xm.ptr169 = inttoptr i64 %payload146 to ptr, !dbg !74
  %fget170 = call i64 @FuncTypeExpr.__field_get_ret(ptr %xm.ptr169), !dbg !74
  %a.ptr171 = inttoptr i64 %self168 to ptr, !dbg !74
  %a.ptr172 = inttoptr i64 %fget170 to ptr, !dbg !74
  %call173 = call ptr @Checker.resolve_type(ptr %a.ptr171, ptr %a.ptr172), !dbg !74
  %r.nat174 = ptrtoint ptr %call173 to i64, !dbg !74
  %ret = alloca i64, align 8, !dbg !74
  store i64 %r.nat174, ptr %ret, align 8, !dbg !74
    #dbg_declare(ptr %ret, !25, !DIExpression(), !75)
  %struct175 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct175, i32 0, i32 0, !dbg !70
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field176, align 8, !dbg !70
  %params177 = load i64, ptr %params, align 8, !dbg !70
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct175, i32 0, i32 1, !dbg !70
  store i64 %params177, ptr %field178, align 8, !dbg !70
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct175, i32 0, i32 2, !dbg !70
  store i64 %r.nat174, ptr %field179, align 8, !dbg !70
  %call180 = call i64 @List.new(), !dbg !70
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct175, i32 0, i32 3, !dbg !70
  store i64 %call180, ptr %field181, align 8, !dbg !70
  %call182 = call i64 @List.new(), !dbg !70
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct175, i32 0, i32 4, !dbg !70
  store i64 %call182, ptr %field183, align 8, !dbg !70
  %struct.i64184 = ptrtoint ptr %struct175 to i64, !dbg !70
  %enum.ptr185 = call ptr @Type.Func(i64 %struct.i64184), !dbg !70
  %enum.i64186 = ptrtoint ptr %enum.ptr185 to i64, !dbg !70
  %ret.ptr187 = inttoptr i64 %enum.i64186 to ptr, !dbg !70
  ret ptr %ret.ptr187, !dbg !70

match.arm188:                                     ; preds = %match.next143
  %call194 = call i64 @mk_void(), !dbg !26
  %ret.ptr195 = inttoptr i64 %call194 to ptr, !dbg !26
  ret ptr %ret.ptr195, !dbg !26
}

declare ptr @TypeExpr.Named(i64)

define i64 @Checker.resolve_builtin_or_named(ptr %0, ptr %1, i64 %2) !dbg !76 {
entry:
  %self = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %self, align 8, !dbg !80
  %name = alloca ptr, align 8, !dbg !80
  store ptr %1, ptr %name, align 8, !dbg !80
  %pos = alloca i64, align 8, !dbg !80
  store i64 %2, ptr %pos, align 8, !dbg !80
  %name1 = load ptr, ptr %name, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !80
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !80
  %cond = trunc i64 %streq to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  %call = call i64 @mk_i8(), !dbg !85
  ret i64 %call, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !85
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !85
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !85
  %cond5 = trunc i64 %streq4 to i1, !dbg !85
  br i1 %cond5, label %then6, label %else7, !dbg !85

then6:                                            ; preds = %merge
  %call9 = call i64 @mk_i16(), !dbg !86
  ret i64 %call9, !dbg !86

else7:                                            ; preds = %merge
  br label %merge8, !dbg !86

merge8:                                           ; preds = %else7
  %name10 = load ptr, ptr %name, align 8, !dbg !86
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !86
  %streq12 = call i64 @str_eq(i64 %v.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !86
  %cond13 = trunc i64 %streq12 to i1, !dbg !86
  br i1 %cond13, label %then14, label %else15, !dbg !86

then14:                                           ; preds = %merge8
  %call17 = call i64 @mk_i32(), !dbg !87
  ret i64 %call17, !dbg !87

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !87

merge16:                                          ; preds = %else15
  %name18 = load ptr, ptr %name, align 8, !dbg !87
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !87
  %streq20 = call i64 @str_eq(i64 %v.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !87
  %cond21 = trunc i64 %streq20 to i1, !dbg !87
  br i1 %cond21, label %then22, label %else23, !dbg !87

then22:                                           ; preds = %merge16
  %call25 = call i64 @mk_i64(), !dbg !88
  ret i64 %call25, !dbg !88

else23:                                           ; preds = %merge16
  br label %merge24, !dbg !88

merge24:                                          ; preds = %else23
  %name26 = load ptr, ptr %name, align 8, !dbg !88
  %v.i6427 = ptrtoint ptr %name26 to i64, !dbg !88
  %streq28 = call i64 @str_eq(i64 %v.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !88
  %cond29 = trunc i64 %streq28 to i1, !dbg !88
  br i1 %cond29, label %then30, label %else31, !dbg !88

then30:                                           ; preds = %merge24
  %call33 = call i64 @mk_u8(), !dbg !89
  ret i64 %call33, !dbg !89

else31:                                           ; preds = %merge24
  br label %merge32, !dbg !89

merge32:                                          ; preds = %else31
  %name34 = load ptr, ptr %name, align 8, !dbg !89
  %v.i6435 = ptrtoint ptr %name34 to i64, !dbg !89
  %streq36 = call i64 @str_eq(i64 %v.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !89
  %cond37 = trunc i64 %streq36 to i1, !dbg !89
  br i1 %cond37, label %then38, label %else39, !dbg !89

then38:                                           ; preds = %merge32
  %call41 = call i64 @mk_u16(), !dbg !90
  ret i64 %call41, !dbg !90

else39:                                           ; preds = %merge32
  br label %merge40, !dbg !90

merge40:                                          ; preds = %else39
  %name42 = load ptr, ptr %name, align 8, !dbg !90
  %v.i6443 = ptrtoint ptr %name42 to i64, !dbg !90
  %streq44 = call i64 @str_eq(i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !90
  %cond45 = trunc i64 %streq44 to i1, !dbg !90
  br i1 %cond45, label %then46, label %else47, !dbg !90

then46:                                           ; preds = %merge40
  %call49 = call i64 @mk_u32(), !dbg !91
  ret i64 %call49, !dbg !91

else47:                                           ; preds = %merge40
  br label %merge48, !dbg !91

merge48:                                          ; preds = %else47
  %name50 = load ptr, ptr %name, align 8, !dbg !91
  %v.i6451 = ptrtoint ptr %name50 to i64, !dbg !91
  %streq52 = call i64 @str_eq(i64 %v.i6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !91
  %cond53 = trunc i64 %streq52 to i1, !dbg !91
  br i1 %cond53, label %then54, label %else55, !dbg !91

then54:                                           ; preds = %merge48
  %call57 = call i64 @mk_u64(), !dbg !92
  ret i64 %call57, !dbg !92

else55:                                           ; preds = %merge48
  br label %merge56, !dbg !92

merge56:                                          ; preds = %else55
  %name58 = load ptr, ptr %name, align 8, !dbg !92
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !92
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !92
  %cond61 = trunc i64 %streq60 to i1, !dbg !92
  br i1 %cond61, label %then62, label %else63, !dbg !92

then62:                                           ; preds = %merge56
  %call65 = call i64 @mk_f32(), !dbg !93
  ret i64 %call65, !dbg !93

else63:                                           ; preds = %merge56
  br label %merge64, !dbg !93

merge64:                                          ; preds = %else63
  %name66 = load ptr, ptr %name, align 8, !dbg !93
  %v.i6467 = ptrtoint ptr %name66 to i64, !dbg !93
  %streq68 = call i64 @str_eq(i64 %v.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !93
  %cond69 = trunc i64 %streq68 to i1, !dbg !93
  br i1 %cond69, label %then70, label %else71, !dbg !93

then70:                                           ; preds = %merge64
  %call73 = call i64 @mk_f64(), !dbg !94
  ret i64 %call73, !dbg !94

else71:                                           ; preds = %merge64
  br label %merge72, !dbg !94

merge72:                                          ; preds = %else71
  %name74 = load ptr, ptr %name, align 8, !dbg !94
  %v.i6475 = ptrtoint ptr %name74 to i64, !dbg !94
  %streq76 = call i64 @str_eq(i64 %v.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !94
  %cond77 = trunc i64 %streq76 to i1, !dbg !94
  br i1 %cond77, label %then78, label %else79, !dbg !94

then78:                                           ; preds = %merge72
  %call81 = call i64 @mk_bool(), !dbg !95
  ret i64 %call81, !dbg !95

else79:                                           ; preds = %merge72
  br label %merge80, !dbg !95

merge80:                                          ; preds = %else79
  %name82 = load ptr, ptr %name, align 8, !dbg !95
  %v.i6483 = ptrtoint ptr %name82 to i64, !dbg !95
  %streq84 = call i64 @str_eq(i64 %v.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !95
  %cond85 = trunc i64 %streq84 to i1, !dbg !95
  br i1 %cond85, label %then86, label %else87, !dbg !95

then86:                                           ; preds = %merge80
  %call89 = call i64 @mk_string(), !dbg !96
  ret i64 %call89, !dbg !96

else87:                                           ; preds = %merge80
  br label %merge88, !dbg !96

merge88:                                          ; preds = %else87
  %name90 = load ptr, ptr %name, align 8, !dbg !96
  %v.i6491 = ptrtoint ptr %name90 to i64, !dbg !96
  %streq92 = call i64 @str_eq(i64 %v.i6491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !96
  %cond93 = trunc i64 %streq92 to i1, !dbg !96
  br i1 %cond93, label %then94, label %else95, !dbg !96

then94:                                           ; preds = %merge88
  %call97 = call i64 @mk_byte(), !dbg !97
  ret i64 %call97, !dbg !97

else95:                                           ; preds = %merge88
  br label %merge96, !dbg !97

merge96:                                          ; preds = %else95
  %name98 = load ptr, ptr %name, align 8, !dbg !97
  %v.i6499 = ptrtoint ptr %name98 to i64, !dbg !97
  %streq100 = call i64 @str_eq(i64 %v.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !97
  %cond101 = trunc i64 %streq100 to i1, !dbg !97
  br i1 %cond101, label %then102, label %else103, !dbg !97

then102:                                          ; preds = %merge96
  %call105 = call i64 @mk_void(), !dbg !98
  ret i64 %call105, !dbg !98

else103:                                          ; preds = %merge96
  br label %merge104, !dbg !98

merge104:                                         ; preds = %else103
  %name106 = load ptr, ptr %name, align 8, !dbg !98
  %v.i64107 = ptrtoint ptr %name106 to i64, !dbg !98
  %streq108 = call i64 @str_eq(i64 %v.i64107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !98
  %cond109 = trunc i64 %streq108 to i1, !dbg !98
  br i1 %cond109, label %then110, label %else111, !dbg !98

then110:                                          ; preds = %merge104
  %self113 = load i64, ptr %self, align 8, !dbg !98
  %xm.ptr = inttoptr i64 %self113 to ptr, !dbg !98
  %fget = call i64 @Checker.__field_get_self_type_name(ptr %xm.ptr), !dbg !98
  %streq114 = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !98
  %strne.cmp = icmp eq i64 %streq114, 0, !dbg !98
  %strne = zext i1 %strne.cmp to i64, !dbg !98
  %cond115 = trunc i64 %strne to i1, !dbg !98
  br i1 %cond115, label %then116, label %else117, !dbg !98

else111:                                          ; preds = %merge104
  br label %merge112, !dbg !99

merge112:                                         ; preds = %else111
  %self131 = load i64, ptr %self, align 8, !dbg !100
  %xm.ptr132 = inttoptr i64 %self131 to ptr, !dbg !100
  %fget133 = call i64 @Checker.__field_get_type_aliases(ptr %xm.ptr132), !dbg !100
  %name134 = load ptr, ptr %name, align 8, !dbg !100
  %v.i64135 = ptrtoint ptr %name134 to i64, !dbg !100
  %call136 = call i64 @Map.get(i64 %fget133, i64 %v.i64135), !dbg !100
  %alias = alloca i64, align 8, !dbg !100
  store i64 %call136, ptr %alias, align 8, !dbg !100
    #dbg_declare(ptr %alias, !78, !DIExpression(), !101)
  %match.res = alloca i64, align 8, !dbg !100
  store i64 0, ptr %match.res, align 8, !dbg !100
  %tag = and i64 %call136, 255, !dbg !100
  %tag.val = call i64 @Option.Some(), !dbg !100
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !100
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !100

then116:                                          ; preds = %then110
  %self119 = load i64, ptr %self, align 8, !dbg !102
  %self120 = load i64, ptr %self, align 8, !dbg !102
  %xm.ptr121 = inttoptr i64 %self120 to ptr, !dbg !102
  %fget122 = call i64 @Checker.__field_get_self_type_name(ptr %xm.ptr121), !dbg !102
  %pos123 = load i64, ptr %pos, align 8, !dbg !102
  %a.ptr = inttoptr i64 %self119 to ptr, !dbg !102
  %a.ptr124 = inttoptr i64 %fget122 to ptr, !dbg !102
  %a.ptr125 = inttoptr i64 %pos123 to ptr, !dbg !102
  %call126 = call ptr @Checker.resolve_builtin_or_named(ptr %a.ptr, ptr %a.ptr124, ptr %a.ptr125), !dbg !102
  %r.nat = ptrtoint ptr %call126 to i64, !dbg !102
  ret i64 %r.nat, !dbg !102

else117:                                          ; preds = %then110
  br label %merge118, !dbg !102

merge118:                                         ; preds = %else117
  %self127 = load i64, ptr %self, align 8, !dbg !102
  %pos128 = load i64, ptr %pos, align 8, !dbg !102
  %call129 = call i64 @Checker.error(i64 %self127, i64 %pos128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !102
  %call130 = call i64 @mk_error(), !dbg !99
  ret i64 %call130, !dbg !99

match.end:                                        ; preds = %match.arm137, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !103
  %self140 = load i64, ptr %self, align 8, !dbg !104
  %xm.ptr141 = inttoptr i64 %self140 to ptr, !dbg !104
  %fget142 = call i64 @Checker.__field_get_types(ptr %xm.ptr141), !dbg !104
  %name143 = load ptr, ptr %name, align 8, !dbg !104
  %v.i64144 = ptrtoint ptr %name143 to i64, !dbg !104
  %call145 = call i64 @Map.get(i64 %fget142, i64 %v.i64144), !dbg !104
  %found = alloca i64, align 8, !dbg !104
  store i64 %call145, ptr %found, align 8, !dbg !104
    #dbg_declare(ptr %found, !79, !DIExpression(), !105)
  %match.res146 = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res146, align 8, !dbg !104
  %tag147 = and i64 %call145, 255, !dbg !104
  %tag.val150 = call i64 @Option.Some(), !dbg !104
  %match.cmp151 = icmp eq i64 %tag147, %tag.val150, !dbg !104
  br i1 %match.cmp151, label %match.arm149, label %match.next152, !dbg !104

match.arm:                                        ; preds = %merge112
  %payload = ashr i64 %call136, 8, !dbg !100
  ret i64 %payload, !dbg !103

match.next:                                       ; preds = %merge112
  %tag.val138 = call i64 @Option.None(), !dbg !103
  %match.cmp139 = icmp eq i64 %tag, %tag.val138, !dbg !103
  br i1 %match.cmp139, label %match.arm137, label %match.end, !dbg !103

match.arm137:                                     ; preds = %match.next
  br label %match.end, !dbg !103

match.end148:                                     ; preds = %match.next152
  %match.val164 = load i64, ptr %match.res146, align 8, !dbg !106
  ret i64 %match.val164, !dbg !106

match.arm149:                                     ; preds = %match.end
  %payload153 = ashr i64 %call145, 8, !dbg !104
  ret i64 %payload153, !dbg !107

match.next152:                                    ; preds = %match.end
  %tag.val155 = call i64 @Option.None(), !dbg !107
  %match.cmp156 = icmp eq i64 %tag147, %tag.val155, !dbg !107
  br i1 %match.cmp156, label %match.arm154, label %match.end148, !dbg !107

match.arm154:                                     ; preds = %match.next152
  %self157 = load i64, ptr %self, align 8, !dbg !107
  %pos158 = load i64, ptr %pos, align 8, !dbg !107
  %name159 = load ptr, ptr %name, align 8, !dbg !107
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %name159), !dbg !107
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !107
  %concat160 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !107
  %concat.i64161 = ptrtoint ptr %concat160 to i64, !dbg !107
  %call162 = call i64 @Checker.error(i64 %self157, i64 %pos158, i64 %concat.i64161), !dbg !107
  %call163 = call i64 @mk_error(), !dbg !106
  ret i64 %call163, !dbg !106
}

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @NamedTypeExpr.__field_get_pos(i64)

declare ptr @TypeExpr.Generic(i64)

declare i64 @List.new()

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_pos(i64)

define void @Checker.check_generic_arity(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !81 {
entry:
  %self = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %self, align 8, !dbg !26
  %name = alloca ptr, align 8, !dbg !26
  store ptr %1, ptr %name, align 8, !dbg !26
  %arg_count = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %arg_count, align 8, !dbg !26
  %pos = alloca i64, align 8, !dbg !26
  store i64 %3, ptr %pos, align 8, !dbg !26
  %name1 = load ptr, ptr %name, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !26
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !26
  %cond = trunc i64 %streq to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %arg_count2 = load i64, ptr %arg_count, align 8, !dbg !26
  %ne = icmp ne i64 %arg_count2, 1, !dbg !26
  %ne.i64 = zext i1 %ne to i64, !dbg !26
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !26
  br i1 %cond3, label %then4, label %else5, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  %name9 = load ptr, ptr %name, align 8, !dbg !108
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !108
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !108
  %cond12 = trunc i64 %streq11 to i1, !dbg !108
  br i1 %cond12, label %then13, label %else14, !dbg !108

then4:                                            ; preds = %then
  %self7 = load i64, ptr %self, align 8, !dbg !26
  %pos8 = load i64, ptr %pos, align 8, !dbg !26
  %call = call i64 @Checker.error(i64 %self7, i64 %pos8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !26
  br label %merge6, !dbg !26

else5:                                            ; preds = %then
  br label %merge6, !dbg !26

merge6:                                           ; preds = %else5, %then4
  %ifval = phi i64 [ %call, %then4 ], [ 0, %else5 ], !dbg !26
  ret void, !dbg !108

then13:                                           ; preds = %merge
  %arg_count16 = load i64, ptr %arg_count, align 8, !dbg !108
  %ne17 = icmp ne i64 %arg_count16, 2, !dbg !108
  %ne.i6418 = zext i1 %ne17 to i64, !dbg !108
  %cond19 = trunc i64 %ne.i6418 to i1, !dbg !108
  br i1 %cond19, label %then20, label %else21, !dbg !108

else14:                                           ; preds = %merge
  br label %merge15, !dbg !109

merge15:                                          ; preds = %else14
  %name27 = load ptr, ptr %name, align 8, !dbg !109
  %v.i6428 = ptrtoint ptr %name27 to i64, !dbg !109
  %streq29 = call i64 @str_eq(i64 %v.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !109
  %cond30 = trunc i64 %streq29 to i1, !dbg !109
  br i1 %cond30, label %then31, label %else32, !dbg !109

then20:                                           ; preds = %then13
  %self23 = load i64, ptr %self, align 8, !dbg !108
  %pos24 = load i64, ptr %pos, align 8, !dbg !108
  %call25 = call i64 @Checker.error(i64 %self23, i64 %pos24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !108
  br label %merge22, !dbg !108

else21:                                           ; preds = %then13
  br label %merge22, !dbg !108

merge22:                                          ; preds = %else21, %then20
  %ifval26 = phi i64 [ %call25, %then20 ], [ 0, %else21 ], !dbg !108
  ret void, !dbg !109

then31:                                           ; preds = %merge15
  %arg_count34 = load i64, ptr %arg_count, align 8, !dbg !109
  %ne35 = icmp ne i64 %arg_count34, 1, !dbg !109
  %ne.i6436 = zext i1 %ne35 to i64, !dbg !109
  %cond37 = trunc i64 %ne.i6436 to i1, !dbg !109
  br i1 %cond37, label %then38, label %else39, !dbg !109

else32:                                           ; preds = %merge15
  br label %merge33, !dbg !110

merge33:                                          ; preds = %else32
  %name45 = load ptr, ptr %name, align 8, !dbg !110
  %v.i6446 = ptrtoint ptr %name45 to i64, !dbg !110
  %streq47 = call i64 @str_eq(i64 %v.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !110
  %cond48 = trunc i64 %streq47 to i1, !dbg !110
  br i1 %cond48, label %then49, label %else50, !dbg !110

then38:                                           ; preds = %then31
  %self41 = load i64, ptr %self, align 8, !dbg !109
  %pos42 = load i64, ptr %pos, align 8, !dbg !109
  %call43 = call i64 @Checker.error(i64 %self41, i64 %pos42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !109
  br label %merge40, !dbg !109

else39:                                           ; preds = %then31
  br label %merge40, !dbg !109

merge40:                                          ; preds = %else39, %then38
  %ifval44 = phi i64 [ %call43, %then38 ], [ 0, %else39 ], !dbg !109
  ret void, !dbg !110

then49:                                           ; preds = %merge33
  %arg_count52 = load i64, ptr %arg_count, align 8, !dbg !110
  %ne53 = icmp ne i64 %arg_count52, 2, !dbg !110
  %ne.i6454 = zext i1 %ne53 to i64, !dbg !110
  %cond55 = trunc i64 %ne.i6454 to i1, !dbg !110
  br i1 %cond55, label %then56, label %else57, !dbg !110

else50:                                           ; preds = %merge33
  br label %merge51, !dbg !111

merge51:                                          ; preds = %else50
  %self63 = load i64, ptr %self, align 8, !dbg !112
  %xm.ptr = inttoptr i64 %self63 to ptr, !dbg !112
  %fget = call i64 @Checker.__field_get_types(ptr %xm.ptr), !dbg !112
  %name64 = load ptr, ptr %name, align 8, !dbg !112
  %v.i6465 = ptrtoint ptr %name64 to i64, !dbg !112
  %call66 = call i64 @Map.get(i64 %fget, i64 %v.i6465), !dbg !112
  %found = alloca i64, align 8, !dbg !112
  store i64 %call66, ptr %found, align 8, !dbg !112
    #dbg_declare(ptr %found, !83, !DIExpression(), !113)
  %match.res = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res, align 8, !dbg !112
  %tag = and i64 %call66, 255, !dbg !112
  %tag.val = call i64 @Option.Some(), !dbg !112
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !112
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !112

then56:                                           ; preds = %then49
  %self59 = load i64, ptr %self, align 8, !dbg !110
  %pos60 = load i64, ptr %pos, align 8, !dbg !110
  %call61 = call i64 @Checker.error(i64 %self59, i64 %pos60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !110
  br label %merge58, !dbg !110

else57:                                           ; preds = %then49
  br label %merge58, !dbg !110

merge58:                                          ; preds = %else57, %then56
  %ifval62 = phi i64 [ %call61, %then56 ], [ 0, %else57 ], !dbg !110
  ret void, !dbg !111

match.end:                                        ; preds = %match.arm67, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !114
  %self70 = load i64, ptr %self, align 8, !dbg !115
  %xm.ptr71 = inttoptr i64 %self70 to ptr, !dbg !115
  %fget72 = call i64 @Checker.__field_get_traits(ptr %xm.ptr71), !dbg !115
  %name73 = load ptr, ptr %name, align 8, !dbg !115
  %v.i6474 = ptrtoint ptr %name73 to i64, !dbg !115
  %call75 = call i64 @Map.get(i64 %fget72, i64 %v.i6474), !dbg !115
  %found_trait = alloca i64, align 8, !dbg !115
  store i64 %call75, ptr %found_trait, align 8, !dbg !115
    #dbg_declare(ptr %found_trait, !84, !DIExpression(), !116)
  %match.res76 = alloca i64, align 8, !dbg !115
  store i64 0, ptr %match.res76, align 8, !dbg !115
  %tag77 = and i64 %call75, 255, !dbg !115
  %tag.val80 = call i64 @Option.Some(), !dbg !115
  %match.cmp81 = icmp eq i64 %tag77, %tag.val80, !dbg !115
  br i1 %match.cmp81, label %match.arm79, label %match.next82, !dbg !115

match.arm:                                        ; preds = %merge51
  %payload = ashr i64 %call66, 8, !dbg !112
  ret void, !dbg !114

match.next:                                       ; preds = %merge51
  %tag.val68 = call i64 @Option.None(), !dbg !114
  %match.cmp69 = icmp eq i64 %tag, %tag.val68, !dbg !114
  br i1 %match.cmp69, label %match.arm67, label %match.end, !dbg !114

match.arm67:                                      ; preds = %match.next
  br label %match.end, !dbg !114

match.end78:                                      ; preds = %match.arm84, %match.next82
  %match.val90 = load i64, ptr %match.res76, align 8, !dbg !80
  ret void, !dbg !80

match.arm79:                                      ; preds = %match.end
  %payload83 = ashr i64 %call75, 8, !dbg !115
  ret void, !dbg !80

match.next82:                                     ; preds = %match.end
  %tag.val85 = call i64 @Option.None(), !dbg !80
  %match.cmp86 = icmp eq i64 %tag77, %tag.val85, !dbg !80
  br i1 %match.cmp86, label %match.arm84, label %match.end78, !dbg !80

match.arm84:                                      ; preds = %match.next82
  %self87 = load i64, ptr %self, align 8, !dbg !80
  %pos88 = load i64, ptr %pos, align 8, !dbg !80
  %call89 = call i64 @Checker.error(i64 %self87, i64 %pos88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !80
  store i64 %call89, ptr %match.res76, align 8, !dbg !80
  br label %match.end78, !dbg !80
}

declare ptr @Type.GenericInst(i64)

declare noalias ptr @malloc(i32)

declare ptr @TypeExpr.Ref(i64)

declare i64 @RefTypeExpr.__field_get_elem(i64)

declare ptr @Type.Ref(i64)

declare i64 @RefTypeExpr.__field_get_mutable(i64)

declare i64 @TypeExpr.RawPtr()

declare i64 @RawPtrTypeExpr.__field_get_elem(i64)

declare i64 @RawPtrTypeExpr.__field_get_mutable(i64)

declare ptr @TypeExpr.Slice(i64)

declare i64 @SliceTypeExpr.__field_get_elem(i64)

declare ptr @Type.Slice(i64)

declare ptr @TypeExpr.Array(i64)

declare i64 @ArrayTypeExpr.__field_get_elem(i64)

declare ptr @Type.Array(i64)

declare ptr @TypeExpr.Func(i64)

declare i64 @FuncTypeExpr.__field_get_params(i64)

declare i64 @FuncTypeExpr.__field_get_ret(i64)

declare ptr @Type.Func(i64)

declare i64 @TypeExpr.Infer()

declare i64 @mk_void()

declare i64 @str_eq(ptr, ptr)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_types(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @Checker.__field_get_traits(i64)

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

declare i64 @Checker.__field_get_self_type_name(i64)

declare i64 @mk_error()

declare i64 @Checker.__field_get_type_aliases(i64)

declare ptr @__vela_string_concat(ptr, ptr)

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
!26 = !DILocation(line: 85, column: 17, scope: !2)
!27 = !DILocation(line: 26, column: 17, scope: !2)
!28 = !DILocation(line: 30, column: 17, scope: !2)
!29 = !DILocation(line: 30, scope: !2)
!30 = !DILocation(line: 31, column: 17, scope: !2)
!31 = !DILocation(line: 31, scope: !2)
!32 = !DILocation(line: 32, column: 17, scope: !2)
!33 = !DILocation(line: 32, scope: !2)
!34 = !DILocation(line: 33, column: 17, scope: !2)
!35 = !DILocation(line: 33, scope: !2)
!36 = !DILocation(line: 34, column: 17, scope: !2)
!37 = !DILocation(line: 43, column: 17, scope: !2)
!38 = !DILocation(line: 35, column: 21, scope: !2)
!39 = !DILocation(line: 35, scope: !2)
!40 = !DILocation(line: 37, column: 25, scope: !2)
!41 = !DILocation(line: 40, column: 17, scope: !2)
!42 = !DILocation(line: 40, scope: !2)
!43 = !DILocation(line: 41, column: 17, scope: !2)
!44 = !DILocation(line: 41, scope: !2)
!45 = !DILocation(line: 46, column: 17, scope: !2)
!46 = !DILocation(line: 46, scope: !2)
!47 = !DILocation(line: 47, column: 17, scope: !2)
!48 = !DILocation(line: 52, column: 17, scope: !2)
!49 = !DILocation(line: 52, scope: !2)
!50 = !DILocation(line: 53, column: 17, scope: !2)
!51 = !DILocation(line: 53, scope: !2)
!52 = !DILocation(line: 54, column: 17, scope: !2)
!53 = !DILocation(line: 54, scope: !2)
!54 = !DILocation(line: 55, column: 17, scope: !2)
!55 = !DILocation(line: 58, column: 17, scope: !2)
!56 = !DILocation(line: 58, scope: !2)
!57 = !DILocation(line: 59, column: 17, scope: !2)
!58 = !DILocation(line: 62, column: 17, scope: !2)
!59 = !DILocation(line: 62, scope: !2)
!60 = !DILocation(line: 63, column: 17, scope: !2)
!61 = !DILocation(line: 66, column: 17, scope: !2)
!62 = !DILocation(line: 66, scope: !2)
!63 = !DILocation(line: 67, column: 17, scope: !2)
!64 = !DILocation(line: 67, scope: !2)
!65 = !DILocation(line: 68, column: 17, scope: !2)
!66 = !DILocation(line: 68, scope: !2)
!67 = !DILocation(line: 69, column: 17, scope: !2)
!68 = !DILocation(line: 69, scope: !2)
!69 = !DILocation(line: 70, column: 17, scope: !2)
!70 = !DILocation(line: 76, column: 17, scope: !2)
!71 = !DILocation(line: 71, column: 21, scope: !2)
!72 = !DILocation(line: 71, scope: !2)
!73 = !DILocation(line: 73, column: 25, scope: !2)
!74 = !DILocation(line: 75, column: 17, scope: !2)
!75 = !DILocation(line: 75, scope: !2)
!76 = distinct !DISubprogram(name: "Checker.resolve_builtin_or_named", linkageName: "Checker.resolve_builtin_or_named", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79}
!78 = !DILocalVariable(name: "alias", scope: !76, file: !1, line: 147, type: !7)
!79 = !DILocalVariable(name: "found", scope: !76, file: !1, line: 154, type: !7)
!80 = !DILocation(line: 116, column: 33, scope: !81)
!81 = distinct !DISubprogram(name: "Checker.check_generic_arity", linkageName: "Checker.check_generic_arity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84}
!83 = !DILocalVariable(name: "found", scope: !81, file: !1, line: 109, type: !7)
!84 = !DILocalVariable(name: "found_trait", scope: !81, file: !1, line: 114, type: !7)
!85 = !DILocation(line: 124, column: 27, scope: !76)
!86 = !DILocation(line: 125, column: 28, scope: !76)
!87 = !DILocation(line: 126, column: 28, scope: !76)
!88 = !DILocation(line: 127, column: 28, scope: !76)
!89 = !DILocation(line: 128, column: 27, scope: !76)
!90 = !DILocation(line: 129, column: 28, scope: !76)
!91 = !DILocation(line: 130, column: 28, scope: !76)
!92 = !DILocation(line: 131, column: 28, scope: !76)
!93 = !DILocation(line: 132, column: 28, scope: !76)
!94 = !DILocation(line: 133, column: 28, scope: !76)
!95 = !DILocation(line: 134, column: 29, scope: !76)
!96 = !DILocation(line: 135, column: 31, scope: !76)
!97 = !DILocation(line: 136, column: 29, scope: !76)
!98 = !DILocation(line: 137, column: 29, scope: !76)
!99 = !DILocation(line: 143, column: 13, scope: !76)
!100 = !DILocation(line: 147, column: 9, scope: !76)
!101 = !DILocation(line: 147, scope: !76)
!102 = !DILocation(line: 140, column: 17, scope: !76)
!103 = !DILocation(line: 149, column: 33, scope: !76)
!104 = !DILocation(line: 154, column: 9, scope: !76)
!105 = !DILocation(line: 154, scope: !76)
!106 = !DILocation(line: 159, column: 17, scope: !76)
!107 = !DILocation(line: 156, column: 33, scope: !76)
!108 = !DILocation(line: 94, column: 13, scope: !81)
!109 = !DILocation(line: 98, column: 13, scope: !81)
!110 = !DILocation(line: 102, column: 13, scope: !81)
!111 = !DILocation(line: 106, column: 13, scope: !81)
!112 = !DILocation(line: 109, column: 9, scope: !81)
!113 = !DILocation(line: 109, scope: !81)
!114 = !DILocation(line: 111, column: 33, scope: !81)
!115 = !DILocation(line: 114, column: 9, scope: !81)
!116 = !DILocation(line: 114, scope: !81)

; ModuleID = 'bootstrap/stage2/src/stdlib/hash.vl'
source_filename = "bootstrap/stage2/src/stdlib/hash.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fnv1a\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"djb2\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"sdbm\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.4 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"HashState(seed=\00" }>
@.vstr.5 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c", bytes_hashed=\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

declare i64 @println(i64)

define i64 @HashState.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @HashState.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HashState.__field_get_seed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %seed = load i64, ptr %f.ptr, align 8
  ret i64 %seed
}

define i64 @HashState.__field_set_seed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HashState.__field_get_bytes_hashed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %bytes_hashed = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_hashed
}

define i64 @HashState.__field_set_bytes_hashed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InternEntry.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @InternEntry.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InternEntry.__field_get_hash_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %hash_val = load i64, ptr %f.ptr, align 8
  ret i64 %hash_val
}

define i64 @InternEntry.__field_set_hash_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InternPool.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @InternPool.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InternPool.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @InternPool.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HashConfig.__field_get_seed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %seed = load i64, ptr %f.ptr, align 8
  ret i64 %seed
}

define i64 @HashConfig.__field_set_seed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HashConfig.__field_get_algorithm(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %algorithm = load i64, ptr %f.ptr, align 8
  ret i64 %algorithm
}

define i64 @HashConfig.__field_set_algorithm(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @hash_fnv1a(i64 %0) !dbg !2 {
entry:
  %data = alloca i64, align 8
  store i64 %0, ptr %data, align 8
  %h = alloca i64, align 8, !dbg !9
  store i64 -3750763034362895579, ptr %h, align 8, !dbg !9, !tbaa !10
    #dbg_declare(ptr %h, !6, !DIExpression(), !14)
  %data1 = load i64, ptr %data, align 8, !dbg !15, !tbaa !10
  %call = call i64 @len(i64 %data1), !dbg !15
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15
  br label %for.cond, !dbg !15

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !15
  %cmp = icmp slt i64 %i2, %call, !dbg !15
  br i1 %cmp, label %for.body, label %for.end, !dbg !15

for.body:                                         ; preds = %for.cond
  %data3 = load i64, ptr %data, align 8, !dbg !16, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !16, !tbaa !10
  %chr = call i64 @byte_at(i64 %data3, i64 %i4), !dbg !16
  %b = alloca i64, align 8, !dbg !16
  store i64 %chr, ptr %b, align 8, !dbg !16
    #dbg_declare(ptr %b, !8, !DIExpression(), !17)
  %h5 = load i64, ptr %h, align 8, !dbg !18, !tbaa !10
  %xor = xor i64 %h5, %chr, !dbg !18
  store i64 %xor, ptr %h, align 8, !dbg !18, !tbaa !10
  %h6 = load i64, ptr %h, align 8, !dbg !19, !tbaa !10
  %mul = mul i64 %h6, 1099511628211, !dbg !19
  store i64 %mul, ptr %h, align 8, !dbg !19, !tbaa !10
  br label %for.inc, !dbg !19

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !19
  %i.next = add i64 %i.cur, 1, !dbg !19
  store i64 %i.next, ptr %i, align 8, !dbg !19
  br label %for.cond, !dbg !19

for.end:                                          ; preds = %for.cond
  %h7 = load i64, ptr %h, align 8, !dbg !19, !tbaa !10
  %lt = icmp slt i64 %h7, 0, !dbg !19
  %lt.i64 = zext i1 %lt to i64, !dbg !19
  %cond = trunc i64 %lt.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %for.end
  %h8 = load i64, ptr %h, align 8, !dbg !20, !tbaa !10
  %sub = sub i64 0, %h8, !dbg !20
  store i64 %sub, ptr %h, align 8, !dbg !20, !tbaa !10
  br label %merge, !dbg !20

else:                                             ; preds = %for.end
  br label %merge, !dbg !20

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !20
  %h9 = load i64, ptr %h, align 8, !dbg !21, !tbaa !10
  ret i64 %h9, !dbg !21
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @hash_djb2(i64 %0) !dbg !22 {
entry:
  %data = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %data, align 8, !dbg !21
  %h = alloca i64, align 8, !dbg !26
  store i64 5381, ptr %h, align 8, !dbg !26, !tbaa !10
    #dbg_declare(ptr %h, !24, !DIExpression(), !27)
  %data1 = load i64, ptr %data, align 8, !dbg !28, !tbaa !10
  %call = call i64 @len(i64 %data1), !dbg !28
  %i = alloca i64, align 8, !dbg !28
  store i64 0, ptr %i, align 8, !dbg !28
  br label %for.cond, !dbg !28

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !28
  %cmp = icmp slt i64 %i2, %call, !dbg !28
  br i1 %cmp, label %for.body, label %for.end, !dbg !28

for.body:                                         ; preds = %for.cond
  %data3 = load i64, ptr %data, align 8, !dbg !29, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !29, !tbaa !10
  %chr = call i64 @byte_at(i64 %data3, i64 %i4), !dbg !29
  %c = alloca i64, align 8, !dbg !29
  store i64 %chr, ptr %c, align 8, !dbg !29
    #dbg_declare(ptr %c, !25, !DIExpression(), !30)
  %h5 = load i64, ptr %h, align 8, !dbg !31, !tbaa !10
  %mul = mul i64 %h5, 33, !dbg !31
  %add = add i64 %mul, %chr, !dbg !31
  store i64 %add, ptr %h, align 8, !dbg !31, !tbaa !10
  br label %for.inc, !dbg !31

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !31
  %i.next = add i64 %i.cur, 1, !dbg !31
  store i64 %i.next, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.end:                                          ; preds = %for.cond
  %h6 = load i64, ptr %h, align 8, !dbg !31, !tbaa !10
  %lt = icmp slt i64 %h6, 0, !dbg !31
  %lt.i64 = zext i1 %lt to i64, !dbg !31
  %cond = trunc i64 %lt.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %for.end
  %h7 = load i64, ptr %h, align 8, !dbg !32, !tbaa !10
  %sub = sub i64 0, %h7, !dbg !32
  store i64 %sub, ptr %h, align 8, !dbg !32, !tbaa !10
  br label %merge, !dbg !32

else:                                             ; preds = %for.end
  br label %merge, !dbg !32

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !32
  %h8 = load i64, ptr %h, align 8, !dbg !33, !tbaa !10
  ret i64 %h8, !dbg !33
}

define i64 @hash_sdbm(i64 %0) !dbg !34 {
entry:
  %data = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %data, align 8, !dbg !33
  %h = alloca i64, align 8, !dbg !38
  store i64 0, ptr %h, align 8, !dbg !38, !tbaa !10
    #dbg_declare(ptr %h, !36, !DIExpression(), !39)
  %data1 = load i64, ptr %data, align 8, !dbg !40, !tbaa !10
  %call = call i64 @len(i64 %data1), !dbg !40
  %i = alloca i64, align 8, !dbg !40
  store i64 0, ptr %i, align 8, !dbg !40
  br label %for.cond, !dbg !40

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !40
  %cmp = icmp slt i64 %i2, %call, !dbg !40
  br i1 %cmp, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %for.cond
  %data3 = load i64, ptr %data, align 8, !dbg !41, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !41, !tbaa !10
  %chr = call i64 @byte_at(i64 %data3, i64 %i4), !dbg !41
  %c = alloca i64, align 8, !dbg !41
  store i64 %chr, ptr %c, align 8, !dbg !41
    #dbg_declare(ptr %c, !37, !DIExpression(), !42)
  %h5 = load i64, ptr %h, align 8, !dbg !43, !tbaa !10
  %mul = mul i64 %h5, 65599, !dbg !43
  %add = add i64 %chr, %mul, !dbg !43
  store i64 %add, ptr %h, align 8, !dbg !43, !tbaa !10
  br label %for.inc, !dbg !43

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !43
  %i.next = add i64 %i.cur, 1, !dbg !43
  store i64 %i.next, ptr %i, align 8, !dbg !43
  br label %for.cond, !dbg !43

for.end:                                          ; preds = %for.cond
  %h6 = load i64, ptr %h, align 8, !dbg !43, !tbaa !10
  %lt = icmp slt i64 %h6, 0, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %for.end
  %h7 = load i64, ptr %h, align 8, !dbg !44, !tbaa !10
  %sub = sub i64 0, %h7, !dbg !44
  store i64 %sub, ptr %h, align 8, !dbg !44, !tbaa !10
  br label %merge, !dbg !44

else:                                             ; preds = %for.end
  br label %merge, !dbg !44

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !44
  %h8 = load i64, ptr %h, align 8, !dbg !45, !tbaa !10
  ret i64 %h8, !dbg !45
}

define i64 @hash_combine(i64 %0, i64 %1) !dbg !46 {
entry:
  %h1 = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %h1, align 8, !dbg !45
  %h2 = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %h2, align 8, !dbg !45
  %magic = alloca i64, align 8, !dbg !50
  store i64 2654435769, ptr %magic, align 8, !dbg !50
    #dbg_declare(ptr %magic, !48, !DIExpression(), !51)
  %result = alloca i64, align 8, !dbg !52
  %h11 = load i64, ptr %h1, align 8, !dbg !52, !tbaa !10
  store i64 %h11, ptr %result, align 8, !dbg !52, !tbaa !10
    #dbg_declare(ptr %result, !49, !DIExpression(), !53)
  %result2 = load i64, ptr %result, align 8, !dbg !54, !tbaa !10
  %h23 = load i64, ptr %h2, align 8, !dbg !54, !tbaa !10
  %add = add i64 %h23, 2654435769, !dbg !54
  %result4 = load i64, ptr %result, align 8, !dbg !54, !tbaa !10
  %shl = shl i64 %result4, 6, !dbg !54
  %add5 = add i64 %add, %shl, !dbg !54
  %result6 = load i64, ptr %result, align 8, !dbg !54, !tbaa !10
  %shr = ashr i64 %result6, 2, !dbg !54
  %add7 = add i64 %add5, %shr, !dbg !54
  %xor = xor i64 %result2, %add7, !dbg !54
  store i64 %xor, ptr %result, align 8, !dbg !54, !tbaa !10
  %result8 = load i64, ptr %result, align 8, !dbg !54, !tbaa !10
  %lt = icmp slt i64 %result8, 0, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  %result9 = load i64, ptr %result, align 8, !dbg !55, !tbaa !10
  %sub = sub i64 0, %result9, !dbg !55
  store i64 %sub, ptr %result, align 8, !dbg !55, !tbaa !10
  br label %merge, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !55
  %result10 = load i64, ptr %result, align 8, !dbg !56, !tbaa !10
  ret i64 %result10, !dbg !56
}

define i64 @hash_string(i64 %0) !dbg !57 {
entry:
  %s = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %s, align 8, !dbg !56
  %s1 = load i64, ptr %s, align 8, !dbg !58, !tbaa !10
  %call = call i64 @hash_fnv1a(i64 %s1), !dbg !58
  ret i64 %call, !dbg !58
}

define i64 @hash_i64(i64 %0) !dbg !59 {
entry:
  %val = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %val, align 8, !dbg !58
  %v = alloca i64, align 8, !dbg !62
  %val1 = load i64, ptr %val, align 8, !dbg !62, !tbaa !10
  store i64 %val1, ptr %v, align 8, !dbg !62, !tbaa !10
    #dbg_declare(ptr %v, !61, !DIExpression(), !63)
  %v2 = load i64, ptr %v, align 8, !dbg !64, !tbaa !10
  %v3 = load i64, ptr %v, align 8, !dbg !64, !tbaa !10
  %shr = ashr i64 %v3, 30, !dbg !64
  %xor = xor i64 %v2, %shr, !dbg !64
  store i64 %xor, ptr %v, align 8, !dbg !64, !tbaa !10
  %v4 = load i64, ptr %v, align 8, !dbg !65, !tbaa !10
  %mul = mul i64 %v4, 3248187027, !dbg !65
  store i64 %mul, ptr %v, align 8, !dbg !65, !tbaa !10
  %v5 = load i64, ptr %v, align 8, !dbg !66, !tbaa !10
  %v6 = load i64, ptr %v, align 8, !dbg !66, !tbaa !10
  %shr7 = ashr i64 %v6, 27, !dbg !66
  %xor8 = xor i64 %v5, %shr7, !dbg !66
  store i64 %xor8, ptr %v, align 8, !dbg !66, !tbaa !10
  %v9 = load i64, ptr %v, align 8, !dbg !67, !tbaa !10
  %mul10 = mul i64 %v9, 2462633645, !dbg !67
  store i64 %mul10, ptr %v, align 8, !dbg !67, !tbaa !10
  %v11 = load i64, ptr %v, align 8, !dbg !68, !tbaa !10
  %v12 = load i64, ptr %v, align 8, !dbg !68, !tbaa !10
  %shr13 = ashr i64 %v12, 31, !dbg !68
  %xor14 = xor i64 %v11, %shr13, !dbg !68
  store i64 %xor14, ptr %v, align 8, !dbg !68, !tbaa !10
  %v15 = load i64, ptr %v, align 8, !dbg !68, !tbaa !10
  %lt = icmp slt i64 %v15, 0, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  %v16 = load i64, ptr %v, align 8, !dbg !69, !tbaa !10
  %sub = sub i64 0, %v16, !dbg !69
  store i64 %sub, ptr %v, align 8, !dbg !69, !tbaa !10
  br label %merge, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !69
  %v17 = load i64, ptr %v, align 8, !dbg !70, !tbaa !10
  ret i64 %v17, !dbg !70
}

define i64 @hash_state_create(i64 %0) !dbg !71 {
entry:
  %seed = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %seed, align 8, !dbg !70
  %initial = alloca i64, align 8, !dbg !74
  store i64 -3750763034362895579, ptr %initial, align 8, !dbg !74, !tbaa !10
    #dbg_declare(ptr %initial, !73, !DIExpression(), !75)
  %seed1 = load i64, ptr %seed, align 8, !dbg !74, !tbaa !10
  %ne = icmp ne i64 %seed1, 0, !dbg !74
  %ne.i64 = zext i1 %ne to i64, !dbg !74
  %cond = trunc i64 %ne.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  %initial2 = load i64, ptr %initial, align 8, !dbg !76, !tbaa !10
  %seed3 = load i64, ptr %seed, align 8, !dbg !76, !tbaa !10
  %xor = xor i64 %initial2, %seed3, !dbg !76
  store i64 %xor, ptr %initial, align 8, !dbg !76, !tbaa !10
  br label %merge, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %xor, %then ], [ 0, %else ], !dbg !76
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %initial4 = load i64, ptr %initial, align 8, !dbg !77, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 %initial4, ptr %field, align 8, !dbg !77
  %seed5 = load i64, ptr %seed, align 8, !dbg !77, !tbaa !10
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 %seed5, ptr %field6, align 8, !dbg !77
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 0, ptr %field7, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !77
  ret i64 %struct.i64, !dbg !77
}

declare noalias ptr @malloc(i32)

define i64 @hash_state_update(i64 %0, i64 %1) !dbg !78 {
entry:
  %state = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %state, align 8, !dbg !77
  %data = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %data, align 8, !dbg !77
  %h = alloca i64, align 8, !dbg !82
  %state1 = load i64, ptr %state, align 8, !dbg !82, !tbaa !10
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !82
  %state2 = load i64, ptr %field, align 8, !dbg !82
  store i64 %state2, ptr %h, align 8, !dbg !82, !tbaa !10
    #dbg_declare(ptr %h, !80, !DIExpression(), !83)
  %data3 = load i64, ptr %data, align 8, !dbg !84, !tbaa !10
  %call = call i64 @len(i64 %data3), !dbg !84
  %i = alloca i64, align 8, !dbg !84
  store i64 0, ptr %i, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !84
  %cmp = icmp slt i64 %i4, %call, !dbg !84
  br i1 %cmp, label %for.body, label %for.end, !dbg !84

for.body:                                         ; preds = %for.cond
  %data5 = load i64, ptr %data, align 8, !dbg !85, !tbaa !10
  %i6 = load i64, ptr %i, align 8, !dbg !85, !tbaa !10
  %chr = call i64 @byte_at(i64 %data5, i64 %i6), !dbg !85
  %b = alloca i64, align 8, !dbg !85
  store i64 %chr, ptr %b, align 8, !dbg !85
    #dbg_declare(ptr %b, !81, !DIExpression(), !86)
  %h7 = load i64, ptr %h, align 8, !dbg !87, !tbaa !10
  %xor = xor i64 %h7, %chr, !dbg !87
  store i64 %xor, ptr %h, align 8, !dbg !87, !tbaa !10
  %h8 = load i64, ptr %h, align 8, !dbg !88, !tbaa !10
  %mul = mul i64 %h8, 1099511628211, !dbg !88
  store i64 %mul, ptr %h, align 8, !dbg !88, !tbaa !10
  br label %for.inc, !dbg !88

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !88
  %i.next = add i64 %i.cur, 1, !dbg !88
  store i64 %i.next, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.end:                                          ; preds = %for.cond
  %h9 = load i64, ptr %h, align 8, !dbg !89, !tbaa !10
  %state10 = load i64, ptr %state, align 8, !dbg !89, !tbaa !10
  %s.ptr11 = inttoptr i64 %state10 to ptr, !dbg !89
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !89
  store i64 %h9, ptr %field12, align 8, !dbg !89
  %state13 = load i64, ptr %state, align 8, !dbg !90, !tbaa !10
  %s.ptr14 = inttoptr i64 %state13 to ptr, !dbg !90
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !90
  %bytes_hashed = load i64, ptr %field15, align 8, !dbg !90
  %data16 = load i64, ptr %data, align 8, !dbg !90, !tbaa !10
  %call17 = call i64 @len(i64 %data16), !dbg !90
  %add = add i64 %bytes_hashed, %call17, !dbg !90
  %state18 = load i64, ptr %state, align 8, !dbg !90, !tbaa !10
  %s.ptr19 = inttoptr i64 %state18 to ptr, !dbg !90
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !90
  store i64 %add, ptr %field20, align 8, !dbg !90
  ret i64 %add, !dbg !90
}

define i64 @hash_state_finish(i64 %0) !dbg !91 {
entry:
  %state = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %state, align 8, !dbg !90
  %h = alloca i64, align 8, !dbg !94
  %state1 = load i64, ptr %state, align 8, !dbg !94, !tbaa !10
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !94
  %state2 = load i64, ptr %field, align 8, !dbg !94
  store i64 %state2, ptr %h, align 8, !dbg !94, !tbaa !10
    #dbg_declare(ptr %h, !93, !DIExpression(), !95)
  %h3 = load i64, ptr %h, align 8, !dbg !96, !tbaa !10
  %h4 = load i64, ptr %h, align 8, !dbg !96, !tbaa !10
  %shr = ashr i64 %h4, 33, !dbg !96
  %xor = xor i64 %h3, %shr, !dbg !96
  store i64 %xor, ptr %h, align 8, !dbg !96, !tbaa !10
  %h5 = load i64, ptr %h, align 8, !dbg !97, !tbaa !10
  %mul = mul i64 %h5, 7109078467725044481, !dbg !97
  store i64 %mul, ptr %h, align 8, !dbg !97, !tbaa !10
  %h6 = load i64, ptr %h, align 8, !dbg !98, !tbaa !10
  %h7 = load i64, ptr %h, align 8, !dbg !98, !tbaa !10
  %shr8 = ashr i64 %h7, 29, !dbg !98
  %xor9 = xor i64 %h6, %shr8, !dbg !98
  store i64 %xor9, ptr %h, align 8, !dbg !98, !tbaa !10
  %h10 = load i64, ptr %h, align 8, !dbg !98, !tbaa !10
  %lt = icmp slt i64 %h10, 0, !dbg !98
  %lt.i64 = zext i1 %lt to i64, !dbg !98
  %cond = trunc i64 %lt.i64 to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  %h11 = load i64, ptr %h, align 8, !dbg !99, !tbaa !10
  %sub = sub i64 0, %h11, !dbg !99
  store i64 %sub, ptr %h, align 8, !dbg !99, !tbaa !10
  br label %merge, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !99
  %h12 = load i64, ptr %h, align 8, !dbg !100, !tbaa !10
  ret i64 %h12, !dbg !100
}

define i64 @hash_intern_create() !dbg !101 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !102
  %call = call i64 @List.new(), !dbg !102
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !102
  store i64 %call, ptr %field, align 8, !dbg !102
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !102
  store i64 0, ptr %field1, align 8, !dbg !102
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !102
  ret i64 %struct.i64, !dbg !102
}

declare i64 @List.new()

define i64 @hash_intern_add(i64 %0, i64 %1) !dbg !103 {
entry:
  %pool = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %pool, align 8, !dbg !102
  %s = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %s, align 8, !dbg !102
  %pool1 = load i64, ptr %pool, align 8, !dbg !108, !tbaa !10
  %s.ptr = inttoptr i64 %pool1 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !108
  %entries = load i64, ptr %field, align 8, !dbg !108
  %call = call i64 @List.len(i64 %entries), !dbg !108
  %i = alloca i64, align 8, !dbg !108
  store i64 0, ptr %i, align 8, !dbg !108
  br label %for.cond, !dbg !108

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !108
  %cmp = icmp slt i64 %i2, %call, !dbg !108
  br i1 %cmp, label %for.body, label %for.end, !dbg !108

for.body:                                         ; preds = %for.cond
  %pool3 = load i64, ptr %pool, align 8, !dbg !109, !tbaa !10
  %s.ptr4 = inttoptr i64 %pool3 to ptr, !dbg !109
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !109
  %entries6 = load i64, ptr %field5, align 8, !dbg !109
  %i7 = load i64, ptr %i, align 8, !dbg !109, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %entries6, i64 %i7), !dbg !109
  %entry8 = alloca i64, align 8, !dbg !109
  store i64 %tget, ptr %entry8, align 8, !dbg !109
    #dbg_declare(ptr %entry8, !105, !DIExpression(), !110)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !109
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !109
  %value = load i64, ptr %field10, align 8, !dbg !109
  %s11 = load i64, ptr %s, align 8, !dbg !109, !tbaa !10
  %streq = call i64 @str_eq(i64 %value, i64 %s11), !dbg !109
  %cond = trunc i64 %streq to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !111
  %i.next = add i64 %i.cur, 1, !dbg !111
  store i64 %i.next, ptr %i, align 8, !dbg !111
  br label %for.cond, !dbg !111

for.end:                                          ; preds = %for.cond
  %s14 = load i64, ptr %s, align 8, !dbg !112, !tbaa !10
  %call15 = call i64 @hash_fnv1a(i64 %s14), !dbg !112
  %h = alloca i64, align 8, !dbg !112
  store i64 %call15, ptr %h, align 8, !dbg !112
    #dbg_declare(ptr %h, !106, !DIExpression(), !113)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !114
  %s16 = load i64, ptr %s, align 8, !dbg !114, !tbaa !10
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !114
  store i64 %s16, ptr %field17, align 8, !dbg !114
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !114
  store i64 %call15, ptr %field18, align 8, !dbg !114
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !114
  %entry19 = alloca i64, align 8, !dbg !114
  store i64 %struct.i64, ptr %entry19, align 8, !dbg !114
    #dbg_declare(ptr %entry19, !107, !DIExpression(), !115)
  %pool20 = load i64, ptr %pool, align 8, !dbg !114, !tbaa !10
  %s.ptr21 = inttoptr i64 %pool20 to ptr, !dbg !114
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !114
  %entries23 = load i64, ptr %field22, align 8, !dbg !114
  %call24 = call i64 @List.push(i64 %entries23, i64 %struct.i64), !dbg !114
  %pool25 = load i64, ptr %pool, align 8, !dbg !116, !tbaa !10
  %s.ptr26 = inttoptr i64 %pool25 to ptr, !dbg !116
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !116
  %count = load i64, ptr %field27, align 8, !dbg !116
  %add = add i64 %count, 1, !dbg !116
  %pool28 = load i64, ptr %pool, align 8, !dbg !116, !tbaa !10
  %s.ptr29 = inttoptr i64 %pool28 to ptr, !dbg !116
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !116
  store i64 %add, ptr %field30, align 8, !dbg !116
  ret i64 %call15, !dbg !117

then:                                             ; preds = %for.body
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !111
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !111
  %hash_val = load i64, ptr %field13, align 8, !dbg !111
  ret i64 %hash_val, !dbg !111

else:                                             ; preds = %for.body
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  br label %for.inc, !dbg !111
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @hash_intern_has(i64 %0, i64 %1) !dbg !118 {
entry:
  %pool = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %pool, align 8, !dbg !117
  %s = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %s, align 8, !dbg !117
  %pool1 = load i64, ptr %pool, align 8, !dbg !121, !tbaa !10
  %s.ptr = inttoptr i64 %pool1 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !121
  %entries = load i64, ptr %field, align 8, !dbg !121
  %call = call i64 @List.len(i64 %entries), !dbg !121
  %i = alloca i64, align 8, !dbg !121
  store i64 0, ptr %i, align 8, !dbg !121
  br label %for.cond, !dbg !121

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !121
  %cmp = icmp slt i64 %i2, %call, !dbg !121
  br i1 %cmp, label %for.body, label %for.end, !dbg !121

for.body:                                         ; preds = %for.cond
  %pool3 = load i64, ptr %pool, align 8, !dbg !122, !tbaa !10
  %s.ptr4 = inttoptr i64 %pool3 to ptr, !dbg !122
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !122
  %entries6 = load i64, ptr %field5, align 8, !dbg !122
  %i7 = load i64, ptr %i, align 8, !dbg !122, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %entries6, i64 %i7), !dbg !122
  %entry8 = alloca i64, align 8, !dbg !122
  store i64 %tget, ptr %entry8, align 8, !dbg !122
    #dbg_declare(ptr %entry8, !120, !DIExpression(), !123)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !122
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !122
  %value = load i64, ptr %field10, align 8, !dbg !122
  %s11 = load i64, ptr %s, align 8, !dbg !122, !tbaa !10
  %streq = call i64 @str_eq(i64 %value, i64 %s11), !dbg !122
  %cond = trunc i64 %streq to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !124
  %i.next = add i64 %i.cur, 1, !dbg !124
  store i64 %i.next, ptr %i, align 8, !dbg !124
  br label %for.cond, !dbg !124

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !125

then:                                             ; preds = %for.body
  ret i64 1, !dbg !124

else:                                             ; preds = %for.body
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  br label %for.inc, !dbg !124
}

define i64 @hash_intern_count(i64 %0) !dbg !126 {
entry:
  %pool = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %pool, align 8, !dbg !125
  %pool1 = load i64, ptr %pool, align 8, !dbg !127, !tbaa !10
  %s.ptr = inttoptr i64 %pool1 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !127
  %count = load i64, ptr %field, align 8, !dbg !127
  ret i64 %count, !dbg !127
}

define i64 @hash_algorithm_name(i64 %0) !dbg !128 {
entry:
  %algo = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %algo, align 8, !dbg !127
  %algo1 = load i64, ptr %algo, align 8, !dbg !127, !tbaa !10
  %eq = icmp eq i64 %algo1, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %algo2 = load i64, ptr %algo, align 8, !dbg !129, !tbaa !10
  %eq3 = icmp eq i64 %algo2, 1, !dbg !129
  %eq.i644 = zext i1 %eq3 to i64, !dbg !129
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !129
  br i1 %cond5, label %then6, label %else7, !dbg !129

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !130

else7:                                            ; preds = %merge
  br label %merge8, !dbg !130

merge8:                                           ; preds = %else7
  %algo9 = load i64, ptr %algo, align 8, !dbg !130, !tbaa !10
  %eq10 = icmp eq i64 %algo9, 2, !dbg !130
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !130
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !130
  br i1 %cond12, label %then13, label %else14, !dbg !130

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !131

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !131

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !132
}

define i64 @hash_default_config() !dbg !133 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !134
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !134
  store i64 0, ptr %field, align 8, !dbg !134
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !134
  store i64 0, ptr %field1, align 8, !dbg !134
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !134
  ret i64 %struct.i64, !dbg !134
}

define i64 @hash_format_state_text(i64 %0) !dbg !135 {
entry:
  %state = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %state, align 8, !dbg !134
  %state1 = load i64, ptr %state, align 8, !dbg !136, !tbaa !10
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !136
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !136
  %seed = load i64, ptr %field, align 8, !dbg !136
  %istr = call i64 @__vela_i64_to_string(i64 %seed), !dbg !136
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr), !dbg !136
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !136
  %state3 = load i64, ptr %state, align 8, !dbg !136, !tbaa !10
  %s.ptr4 = inttoptr i64 %state3 to ptr, !dbg !136
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !136
  %bytes_hashed = load i64, ptr %field5, align 8, !dbg !136
  %istr6 = call i64 @__vela_i64_to_string(i64 %bytes_hashed), !dbg !136
  %concat7 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr6), !dbg !136
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !136
  ret i64 %concat8, !dbg !136
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @hash_fnv1a_seeded(i64 %0, i64 %1) !dbg !137 {
entry:
  %data = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %data, align 8, !dbg !136
  %seed = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %seed, align 8, !dbg !136
  %h = alloca i64, align 8, !dbg !141
  %seed1 = load i64, ptr %seed, align 8, !dbg !141, !tbaa !10
  %xor = xor i64 -3750763034362895579, %seed1, !dbg !141
  store i64 %xor, ptr %h, align 8, !dbg !141, !tbaa !10
    #dbg_declare(ptr %h, !139, !DIExpression(), !142)
  %data2 = load i64, ptr %data, align 8, !dbg !143, !tbaa !10
  %call = call i64 @len(i64 %data2), !dbg !143
  %i = alloca i64, align 8, !dbg !143
  store i64 0, ptr %i, align 8, !dbg !143
  br label %for.cond, !dbg !143

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !143
  %cmp = icmp slt i64 %i3, %call, !dbg !143
  br i1 %cmp, label %for.body, label %for.end, !dbg !143

for.body:                                         ; preds = %for.cond
  %data4 = load i64, ptr %data, align 8, !dbg !144, !tbaa !10
  %i5 = load i64, ptr %i, align 8, !dbg !144, !tbaa !10
  %chr = call i64 @byte_at(i64 %data4, i64 %i5), !dbg !144
  %b = alloca i64, align 8, !dbg !144
  store i64 %chr, ptr %b, align 8, !dbg !144
    #dbg_declare(ptr %b, !140, !DIExpression(), !145)
  %h6 = load i64, ptr %h, align 8, !dbg !146, !tbaa !10
  %xor7 = xor i64 %h6, %chr, !dbg !146
  store i64 %xor7, ptr %h, align 8, !dbg !146, !tbaa !10
  %h8 = load i64, ptr %h, align 8, !dbg !147, !tbaa !10
  %mul = mul i64 %h8, 1099511628211, !dbg !147
  store i64 %mul, ptr %h, align 8, !dbg !147, !tbaa !10
  br label %for.inc, !dbg !147

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !147
  %i.next = add i64 %i.cur, 1, !dbg !147
  store i64 %i.next, ptr %i, align 8, !dbg !147
  br label %for.cond, !dbg !147

for.end:                                          ; preds = %for.cond
  %h9 = load i64, ptr %h, align 8, !dbg !147, !tbaa !10
  %lt = icmp slt i64 %h9, 0, !dbg !147
  %lt.i64 = zext i1 %lt to i64, !dbg !147
  %cond = trunc i64 %lt.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %for.end
  %h10 = load i64, ptr %h, align 8, !dbg !148, !tbaa !10
  %sub = sub i64 0, %h10, !dbg !148
  store i64 %sub, ptr %h, align 8, !dbg !148, !tbaa !10
  br label %merge, !dbg !148

else:                                             ; preds = %for.end
  br label %merge, !dbg !148

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !148
  %h11 = load i64, ptr %h, align 8, !dbg !149, !tbaa !10
  ret i64 %h11, !dbg !149
}

define internal i64 @hash_valid_algorithm(i64 %0) !dbg !150 {
entry:
  %algo = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %algo, align 8, !dbg !149
  %algo1 = load i64, ptr %algo, align 8, !dbg !149, !tbaa !10
  %lt = icmp slt i64 %algo1, 0, !dbg !149
  %lt.i64 = zext i1 %lt to i64, !dbg !149
  %cond = trunc i64 %lt.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  ret i64 0, !dbg !151

else:                                             ; preds = %entry
  br label %merge, !dbg !151

merge:                                            ; preds = %else
  %algo2 = load i64, ptr %algo, align 8, !dbg !151, !tbaa !10
  %gt = icmp sgt i64 %algo2, 2, !dbg !151
  %gt.i64 = zext i1 %gt to i64, !dbg !151
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !151
  br i1 %cond3, label %then4, label %else5, !dbg !151

then4:                                            ; preds = %merge
  ret i64 0, !dbg !152

else5:                                            ; preds = %merge
  br label %merge6, !dbg !152

merge6:                                           ; preds = %else5
  ret i64 1, !dbg !153
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/hash.vl", directory: ".")
!2 = distinct !DISubprogram(name: "hash_fnv1a", linkageName: "hash_fnv1a", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "h", scope: !2, file: !1, line: 61, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "b", scope: !2, file: !1, line: 63, type: !7)
!9 = !DILocation(line: 61, column: 5, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 61, scope: !2)
!15 = !DILocation(line: 62, column: 5, scope: !2)
!16 = !DILocation(line: 63, column: 9, scope: !2)
!17 = !DILocation(line: 63, scope: !2)
!18 = !DILocation(line: 64, column: 11, scope: !2)
!19 = !DILocation(line: 65, column: 11, scope: !2)
!20 = !DILocation(line: 68, column: 11, scope: !2)
!21 = !DILocation(line: 70, column: 5, scope: !2)
!22 = distinct !DISubprogram(name: "hash_djb2", linkageName: "hash_djb2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "h", scope: !22, file: !1, line: 76, type: !7)
!25 = !DILocalVariable(name: "c", scope: !22, file: !1, line: 78, type: !7)
!26 = !DILocation(line: 76, column: 5, scope: !22)
!27 = !DILocation(line: 76, scope: !22)
!28 = !DILocation(line: 77, column: 5, scope: !22)
!29 = !DILocation(line: 78, column: 9, scope: !22)
!30 = !DILocation(line: 78, scope: !22)
!31 = !DILocation(line: 79, column: 11, scope: !22)
!32 = !DILocation(line: 82, column: 11, scope: !22)
!33 = !DILocation(line: 84, column: 5, scope: !22)
!34 = distinct !DISubprogram(name: "hash_sdbm", linkageName: "hash_sdbm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37}
!36 = !DILocalVariable(name: "h", scope: !34, file: !1, line: 90, type: !7)
!37 = !DILocalVariable(name: "c", scope: !34, file: !1, line: 92, type: !7)
!38 = !DILocation(line: 90, column: 5, scope: !34)
!39 = !DILocation(line: 90, scope: !34)
!40 = !DILocation(line: 91, column: 5, scope: !34)
!41 = !DILocation(line: 92, column: 9, scope: !34)
!42 = !DILocation(line: 92, scope: !34)
!43 = !DILocation(line: 93, column: 11, scope: !34)
!44 = !DILocation(line: 96, column: 11, scope: !34)
!45 = !DILocation(line: 98, column: 5, scope: !34)
!46 = distinct !DISubprogram(name: "hash_combine", linkageName: "hash_combine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49}
!48 = !DILocalVariable(name: "magic", scope: !46, file: !1, line: 109, type: !7)
!49 = !DILocalVariable(name: "result", scope: !46, file: !1, line: 110, type: !7)
!50 = !DILocation(line: 109, column: 5, scope: !46)
!51 = !DILocation(line: 109, scope: !46)
!52 = !DILocation(line: 110, column: 5, scope: !46)
!53 = !DILocation(line: 110, scope: !46)
!54 = !DILocation(line: 111, column: 12, scope: !46)
!55 = !DILocation(line: 113, column: 16, scope: !46)
!56 = !DILocation(line: 115, column: 5, scope: !46)
!57 = distinct !DISubprogram(name: "hash_string", linkageName: "hash_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 121, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "hash_i64", linkageName: "hash_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "v", scope: !59, file: !1, line: 128, type: !7)
!62 = !DILocation(line: 128, column: 5, scope: !59)
!63 = !DILocation(line: 128, scope: !59)
!64 = !DILocation(line: 129, column: 7, scope: !59)
!65 = !DILocation(line: 130, column: 7, scope: !59)
!66 = !DILocation(line: 131, column: 7, scope: !59)
!67 = !DILocation(line: 132, column: 7, scope: !59)
!68 = !DILocation(line: 133, column: 7, scope: !59)
!69 = !DILocation(line: 135, column: 11, scope: !59)
!70 = !DILocation(line: 137, column: 5, scope: !59)
!71 = distinct !DISubprogram(name: "hash_state_create", linkageName: "hash_state_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "initial", scope: !71, file: !1, line: 148, type: !7)
!74 = !DILocation(line: 148, column: 5, scope: !71)
!75 = !DILocation(line: 148, scope: !71)
!76 = !DILocation(line: 150, column: 17, scope: !71)
!77 = !DILocation(line: 152, column: 5, scope: !71)
!78 = distinct !DISubprogram(name: "hash_state_update", linkageName: "hash_state_update", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81}
!80 = !DILocalVariable(name: "h", scope: !78, file: !1, line: 162, type: !7)
!81 = !DILocalVariable(name: "b", scope: !78, file: !1, line: 164, type: !7)
!82 = !DILocation(line: 162, column: 5, scope: !78)
!83 = !DILocation(line: 162, scope: !78)
!84 = !DILocation(line: 163, column: 5, scope: !78)
!85 = !DILocation(line: 164, column: 9, scope: !78)
!86 = !DILocation(line: 164, scope: !78)
!87 = !DILocation(line: 165, column: 11, scope: !78)
!88 = !DILocation(line: 166, column: 11, scope: !78)
!89 = !DILocation(line: 168, column: 17, scope: !78)
!90 = !DILocation(line: 169, column: 24, scope: !78)
!91 = distinct !DISubprogram(name: "hash_state_finish", linkageName: "hash_state_finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93}
!93 = !DILocalVariable(name: "h", scope: !91, file: !1, line: 175, type: !7)
!94 = !DILocation(line: 175, column: 5, scope: !91)
!95 = !DILocation(line: 175, scope: !91)
!96 = !DILocation(line: 177, column: 7, scope: !91)
!97 = !DILocation(line: 178, column: 7, scope: !91)
!98 = !DILocation(line: 179, column: 7, scope: !91)
!99 = !DILocation(line: 181, column: 11, scope: !91)
!100 = !DILocation(line: 183, column: 5, scope: !91)
!101 = distinct !DISubprogram(name: "hash_intern_create", linkageName: "hash_intern_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 193, column: 5, scope: !101)
!103 = distinct !DISubprogram(name: "hash_intern_add", linkageName: "hash_intern_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106, !107}
!105 = !DILocalVariable(name: "entry", scope: !103, file: !1, line: 204, type: !7)
!106 = !DILocalVariable(name: "h", scope: !103, file: !1, line: 210, type: !7)
!107 = !DILocalVariable(name: "entry", scope: !103, file: !1, line: 211, type: !7)
!108 = !DILocation(line: 203, column: 5, scope: !103)
!109 = !DILocation(line: 204, column: 9, scope: !103)
!110 = !DILocation(line: 204, scope: !103)
!111 = !DILocation(line: 206, column: 13, scope: !103)
!112 = !DILocation(line: 210, column: 5, scope: !103)
!113 = !DILocation(line: 210, scope: !103)
!114 = !DILocation(line: 211, column: 5, scope: !103)
!115 = !DILocation(line: 211, scope: !103)
!116 = !DILocation(line: 216, column: 16, scope: !103)
!117 = !DILocation(line: 217, column: 5, scope: !103)
!118 = distinct !DISubprogram(name: "hash_intern_has", linkageName: "hash_intern_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120}
!120 = !DILocalVariable(name: "entry", scope: !118, file: !1, line: 223, type: !7)
!121 = !DILocation(line: 222, column: 5, scope: !118)
!122 = !DILocation(line: 223, column: 9, scope: !118)
!123 = !DILocation(line: 223, scope: !118)
!124 = !DILocation(line: 225, column: 13, scope: !118)
!125 = !DILocation(line: 228, column: 5, scope: !118)
!126 = distinct !DISubprogram(name: "hash_intern_count", linkageName: "hash_intern_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 233, column: 5, scope: !126)
!128 = distinct !DISubprogram(name: "hash_algorithm_name", linkageName: "hash_algorithm_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 244, column: 9, scope: !128)
!130 = !DILocation(line: 247, column: 9, scope: !128)
!131 = !DILocation(line: 250, column: 9, scope: !128)
!132 = !DILocation(line: 252, column: 5, scope: !128)
!133 = distinct !DISubprogram(name: "hash_default_config", linkageName: "hash_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 257, column: 5, scope: !133)
!135 = distinct !DISubprogram(name: "hash_format_state_text", linkageName: "hash_format_state_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!136 = !DILocation(line: 265, column: 5, scope: !135)
!137 = distinct !DISubprogram(name: "hash_fnv1a_seeded", linkageName: "hash_fnv1a_seeded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140}
!139 = !DILocalVariable(name: "h", scope: !137, file: !1, line: 275, type: !7)
!140 = !DILocalVariable(name: "b", scope: !137, file: !1, line: 277, type: !7)
!141 = !DILocation(line: 275, column: 5, scope: !137)
!142 = !DILocation(line: 275, scope: !137)
!143 = !DILocation(line: 276, column: 5, scope: !137)
!144 = !DILocation(line: 277, column: 9, scope: !137)
!145 = !DILocation(line: 277, scope: !137)
!146 = !DILocation(line: 278, column: 11, scope: !137)
!147 = !DILocation(line: 279, column: 11, scope: !137)
!148 = !DILocation(line: 282, column: 11, scope: !137)
!149 = !DILocation(line: 284, column: 5, scope: !137)
!150 = distinct !DISubprogram(name: "hash_valid_algorithm", linkageName: "hash_valid_algorithm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!151 = !DILocation(line: 290, column: 9, scope: !150)
!152 = !DILocation(line: 293, column: 9, scope: !150)
!153 = !DILocation(line: 295, column: 5, scope: !150)

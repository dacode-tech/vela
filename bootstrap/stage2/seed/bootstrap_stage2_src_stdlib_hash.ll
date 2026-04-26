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

declare void @println(ptr)

define i64 @HashState.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @HashState.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HashState.__field_get_seed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %seed = load i64, ptr %f.ptr, align 8
  ret i64 %seed
}

define i64 @HashState.__field_set_seed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HashState.__field_get_bytes_hashed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %bytes_hashed = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_hashed
}

define i64 @HashState.__field_set_bytes_hashed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InternEntry.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @InternEntry.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InternEntry.__field_get_hash_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %hash_val = load i64, ptr %f.ptr, align 8
  ret i64 %hash_val
}

define i64 @InternEntry.__field_set_hash_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InternPool.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @InternPool.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @InternPool.__field_get_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @InternPool.__field_set_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HashConfig.__field_get_seed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %seed = load i64, ptr %f.ptr, align 8
  ret i64 %seed
}

define i64 @HashConfig.__field_set_seed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HashConfig.__field_get_algorithm(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %algorithm = load i64, ptr %f.ptr, align 8
  ret i64 %algorithm
}

define i64 @HashConfig.__field_set_algorithm(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @hash_fnv1a(ptr %0) !dbg !2 {
entry:
  %data = alloca ptr, align 8
  store ptr %0, ptr %data, align 8
  %h = alloca i64, align 8, !dbg !9
  store i64 -3750763034362895579, ptr %h, align 8, !dbg !9
    #dbg_declare(ptr %h, !6, !DIExpression(), !10)
  %data1 = load ptr, ptr %data, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !11
  %call = call i64 @len(i64 %v.i64), !dbg !11
  %i = alloca i64, align 8, !dbg !11
  store i64 0, ptr %i, align 8, !dbg !11
  br label %for.cond, !dbg !11

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !11
  %cmp = icmp slt i64 %i2, %call, !dbg !11
  br i1 %cmp, label %for.body, label %for.end, !dbg !11

for.body:                                         ; preds = %for.cond
  %data3 = load ptr, ptr %data, align 8, !dbg !12
  %v.i644 = ptrtoint ptr %data3 to i64, !dbg !12
  %i5 = load i64, ptr %i, align 8, !dbg !12
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !12
  %b = alloca i64, align 8, !dbg !12
  store i64 %chr, ptr %b, align 8, !dbg !12
    #dbg_declare(ptr %b, !8, !DIExpression(), !13)
  %h6 = load i64, ptr %h, align 8, !dbg !14
  %xor = xor i64 %h6, %chr, !dbg !14
  store i64 %xor, ptr %h, align 8, !dbg !14
  %h7 = load i64, ptr %h, align 8, !dbg !15
  %mul = mul i64 %h7, 1099511628211, !dbg !15
  store i64 %mul, ptr %h, align 8, !dbg !15
  br label %for.inc, !dbg !15

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !15
  %i.next = add i64 %i.cur, 1, !dbg !15
  store i64 %i.next, ptr %i, align 8, !dbg !15
  br label %for.cond, !dbg !15

for.end:                                          ; preds = %for.cond
  %h8 = load i64, ptr %h, align 8, !dbg !15
  %lt = icmp slt i64 %h8, 0, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %for.end
  %h9 = load i64, ptr %h, align 8, !dbg !16
  %sub = sub i64 0, %h9, !dbg !16
  store i64 %sub, ptr %h, align 8, !dbg !16
  br label %merge, !dbg !16

else:                                             ; preds = %for.end
  br label %merge, !dbg !16

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !16
  %h10 = load i64, ptr %h, align 8, !dbg !17
  ret i64 %h10, !dbg !17
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @hash_djb2(ptr %0) !dbg !18 {
entry:
  %data = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %data, align 8, !dbg !17
  %h = alloca i64, align 8, !dbg !22
  store i64 5381, ptr %h, align 8, !dbg !22
    #dbg_declare(ptr %h, !20, !DIExpression(), !23)
  %data1 = load ptr, ptr %data, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !24
  %call = call i64 @len(i64 %v.i64), !dbg !24
  %i = alloca i64, align 8, !dbg !24
  store i64 0, ptr %i, align 8, !dbg !24
  br label %for.cond, !dbg !24

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !24
  %cmp = icmp slt i64 %i2, %call, !dbg !24
  br i1 %cmp, label %for.body, label %for.end, !dbg !24

for.body:                                         ; preds = %for.cond
  %data3 = load ptr, ptr %data, align 8, !dbg !25
  %v.i644 = ptrtoint ptr %data3 to i64, !dbg !25
  %i5 = load i64, ptr %i, align 8, !dbg !25
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !25
  %c = alloca i64, align 8, !dbg !25
  store i64 %chr, ptr %c, align 8, !dbg !25
    #dbg_declare(ptr %c, !21, !DIExpression(), !26)
  %h6 = load i64, ptr %h, align 8, !dbg !27
  %mul = mul i64 %h6, 33, !dbg !27
  %add = add i64 %mul, %chr, !dbg !27
  store i64 %add, ptr %h, align 8, !dbg !27
  br label %for.inc, !dbg !27

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !27
  %i.next = add i64 %i.cur, 1, !dbg !27
  store i64 %i.next, ptr %i, align 8, !dbg !27
  br label %for.cond, !dbg !27

for.end:                                          ; preds = %for.cond
  %h7 = load i64, ptr %h, align 8, !dbg !27
  %lt = icmp slt i64 %h7, 0, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %cond = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %for.end
  %h8 = load i64, ptr %h, align 8, !dbg !28
  %sub = sub i64 0, %h8, !dbg !28
  store i64 %sub, ptr %h, align 8, !dbg !28
  br label %merge, !dbg !28

else:                                             ; preds = %for.end
  br label %merge, !dbg !28

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !28
  %h9 = load i64, ptr %h, align 8, !dbg !29
  ret i64 %h9, !dbg !29
}

define i64 @hash_sdbm(ptr %0) !dbg !30 {
entry:
  %data = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %data, align 8, !dbg !29
  %h = alloca i64, align 8, !dbg !34
  store i64 0, ptr %h, align 8, !dbg !34
    #dbg_declare(ptr %h, !32, !DIExpression(), !35)
  %data1 = load ptr, ptr %data, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !36
  %call = call i64 @len(i64 %v.i64), !dbg !36
  %i = alloca i64, align 8, !dbg !36
  store i64 0, ptr %i, align 8, !dbg !36
  br label %for.cond, !dbg !36

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !36
  %cmp = icmp slt i64 %i2, %call, !dbg !36
  br i1 %cmp, label %for.body, label %for.end, !dbg !36

for.body:                                         ; preds = %for.cond
  %data3 = load ptr, ptr %data, align 8, !dbg !37
  %v.i644 = ptrtoint ptr %data3 to i64, !dbg !37
  %i5 = load i64, ptr %i, align 8, !dbg !37
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !37
  %c = alloca i64, align 8, !dbg !37
  store i64 %chr, ptr %c, align 8, !dbg !37
    #dbg_declare(ptr %c, !33, !DIExpression(), !38)
  %h6 = load i64, ptr %h, align 8, !dbg !39
  %mul = mul i64 %h6, 65599, !dbg !39
  %add = add i64 %chr, %mul, !dbg !39
  store i64 %add, ptr %h, align 8, !dbg !39
  br label %for.inc, !dbg !39

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !39
  %i.next = add i64 %i.cur, 1, !dbg !39
  store i64 %i.next, ptr %i, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.end:                                          ; preds = %for.cond
  %h7 = load i64, ptr %h, align 8, !dbg !39
  %lt = icmp slt i64 %h7, 0, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %for.end
  %h8 = load i64, ptr %h, align 8, !dbg !40
  %sub = sub i64 0, %h8, !dbg !40
  store i64 %sub, ptr %h, align 8, !dbg !40
  br label %merge, !dbg !40

else:                                             ; preds = %for.end
  br label %merge, !dbg !40

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !40
  %h9 = load i64, ptr %h, align 8, !dbg !41
  ret i64 %h9, !dbg !41
}

define i64 @hash_combine(i64 %0, i64 %1) !dbg !42 {
entry:
  %h1 = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %h1, align 8, !dbg !41
  %h2 = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %h2, align 8, !dbg !41
  %magic = alloca i64, align 8, !dbg !46
  store i64 2654435769, ptr %magic, align 8, !dbg !46
    #dbg_declare(ptr %magic, !44, !DIExpression(), !47)
  %result = alloca i64, align 8, !dbg !48
  %h11 = load i64, ptr %h1, align 8, !dbg !48
  store i64 %h11, ptr %result, align 8, !dbg !48
    #dbg_declare(ptr %result, !45, !DIExpression(), !49)
  %result2 = load i64, ptr %result, align 8, !dbg !50
  %h23 = load i64, ptr %h2, align 8, !dbg !50
  %add = add i64 %h23, 2654435769, !dbg !50
  %result4 = load i64, ptr %result, align 8, !dbg !50
  %shl = shl i64 %result4, 6, !dbg !50
  %add5 = add i64 %add, %shl, !dbg !50
  %result6 = load i64, ptr %result, align 8, !dbg !50
  %shr = ashr i64 %result6, 2, !dbg !50
  %add7 = add i64 %add5, %shr, !dbg !50
  %xor = xor i64 %result2, %add7, !dbg !50
  store i64 %xor, ptr %result, align 8, !dbg !50
  %result8 = load i64, ptr %result, align 8, !dbg !50
  %lt = icmp slt i64 %result8, 0, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  %result9 = load i64, ptr %result, align 8, !dbg !51
  %sub = sub i64 0, %result9, !dbg !51
  store i64 %sub, ptr %result, align 8, !dbg !51
  br label %merge, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !51
  %result10 = load i64, ptr %result, align 8, !dbg !52
  ret i64 %result10, !dbg !52
}

define i64 @hash_string(ptr %0) !dbg !53 {
entry:
  %s = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %s, align 8, !dbg !52
  %s1 = load ptr, ptr %s, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !54
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !54
  %call = call i64 @hash_fnv1a(ptr %a.ptr), !dbg !54
  ret i64 %call, !dbg !54
}

define i64 @hash_i64(i64 %0) !dbg !55 {
entry:
  %val = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %val, align 8, !dbg !54
  %v = alloca i64, align 8, !dbg !58
  %val1 = load i64, ptr %val, align 8, !dbg !58
  store i64 %val1, ptr %v, align 8, !dbg !58
    #dbg_declare(ptr %v, !57, !DIExpression(), !59)
  %v2 = load i64, ptr %v, align 8, !dbg !60
  %v3 = load i64, ptr %v, align 8, !dbg !60
  %shr = ashr i64 %v3, 30, !dbg !60
  %xor = xor i64 %v2, %shr, !dbg !60
  store i64 %xor, ptr %v, align 8, !dbg !60
  %v4 = load i64, ptr %v, align 8, !dbg !61
  %mul = mul i64 %v4, 3248187027, !dbg !61
  store i64 %mul, ptr %v, align 8, !dbg !61
  %v5 = load i64, ptr %v, align 8, !dbg !62
  %v6 = load i64, ptr %v, align 8, !dbg !62
  %shr7 = ashr i64 %v6, 27, !dbg !62
  %xor8 = xor i64 %v5, %shr7, !dbg !62
  store i64 %xor8, ptr %v, align 8, !dbg !62
  %v9 = load i64, ptr %v, align 8, !dbg !63
  %mul10 = mul i64 %v9, 2462633645, !dbg !63
  store i64 %mul10, ptr %v, align 8, !dbg !63
  %v11 = load i64, ptr %v, align 8, !dbg !64
  %v12 = load i64, ptr %v, align 8, !dbg !64
  %shr13 = ashr i64 %v12, 31, !dbg !64
  %xor14 = xor i64 %v11, %shr13, !dbg !64
  store i64 %xor14, ptr %v, align 8, !dbg !64
  %v15 = load i64, ptr %v, align 8, !dbg !64
  %lt = icmp slt i64 %v15, 0, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  %v16 = load i64, ptr %v, align 8, !dbg !65
  %sub = sub i64 0, %v16, !dbg !65
  store i64 %sub, ptr %v, align 8, !dbg !65
  br label %merge, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !65
  %v17 = load i64, ptr %v, align 8, !dbg !66
  ret i64 %v17, !dbg !66
}

define ptr @hash_state_create(i64 %0) !dbg !67 {
entry:
  %seed = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %seed, align 8, !dbg !66
  %initial = alloca i64, align 8, !dbg !70
  store i64 -3750763034362895579, ptr %initial, align 8, !dbg !70
    #dbg_declare(ptr %initial, !69, !DIExpression(), !71)
  %seed1 = load i64, ptr %seed, align 8, !dbg !70
  %ne = icmp ne i64 %seed1, 0, !dbg !70
  %ne.i64 = zext i1 %ne to i64, !dbg !70
  %cond = trunc i64 %ne.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  %initial2 = load i64, ptr %initial, align 8, !dbg !72
  %seed3 = load i64, ptr %seed, align 8, !dbg !72
  %xor = xor i64 %initial2, %seed3, !dbg !72
  store i64 %xor, ptr %initial, align 8, !dbg !72
  br label %merge, !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %xor, %then ], [ 0, %else ], !dbg !72
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %initial4 = load i64, ptr %initial, align 8, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 %initial4, ptr %field, align 8, !dbg !73
  %seed5 = load i64, ptr %seed, align 8, !dbg !73
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 %seed5, ptr %field6, align 8, !dbg !73
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 0, ptr %field7, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

declare noalias ptr @malloc(i32)

define void @hash_state_update(ptr %0, ptr %1) !dbg !74 {
entry:
  %state = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %state, align 8, !dbg !73
  %data = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %data, align 8, !dbg !73
  %h = alloca i64, align 8, !dbg !78
  %state1 = load ptr, ptr %state, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !78
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !78
  %state2 = load i64, ptr %field, align 8, !dbg !78
  store i64 %state2, ptr %h, align 8, !dbg !78
    #dbg_declare(ptr %h, !76, !DIExpression(), !79)
  %data3 = load ptr, ptr %data, align 8, !dbg !80
  %v.i644 = ptrtoint ptr %data3 to i64, !dbg !80
  %call = call i64 @len(i64 %v.i644), !dbg !80
  %i = alloca i64, align 8, !dbg !80
  store i64 0, ptr %i, align 8, !dbg !80
  br label %for.cond, !dbg !80

for.cond:                                         ; preds = %for.inc, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !80
  %cmp = icmp slt i64 %i5, %call, !dbg !80
  br i1 %cmp, label %for.body, label %for.end, !dbg !80

for.body:                                         ; preds = %for.cond
  %data6 = load ptr, ptr %data, align 8, !dbg !81
  %v.i647 = ptrtoint ptr %data6 to i64, !dbg !81
  %i8 = load i64, ptr %i, align 8, !dbg !81
  %chr = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !81
  %b = alloca i64, align 8, !dbg !81
  store i64 %chr, ptr %b, align 8, !dbg !81
    #dbg_declare(ptr %b, !77, !DIExpression(), !82)
  %h9 = load i64, ptr %h, align 8, !dbg !83
  %xor = xor i64 %h9, %chr, !dbg !83
  store i64 %xor, ptr %h, align 8, !dbg !83
  %h10 = load i64, ptr %h, align 8, !dbg !84
  %mul = mul i64 %h10, 1099511628211, !dbg !84
  store i64 %mul, ptr %h, align 8, !dbg !84
  br label %for.inc, !dbg !84

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !84
  %i.next = add i64 %i.cur, 1, !dbg !84
  store i64 %i.next, ptr %i, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.end:                                          ; preds = %for.cond
  %h11 = load i64, ptr %h, align 8, !dbg !85
  %state12 = load ptr, ptr %state, align 8, !dbg !85
  %v.i6413 = ptrtoint ptr %state12 to i64, !dbg !85
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !85
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !85
  store i64 %h11, ptr %field15, align 8, !dbg !85
  %state16 = load ptr, ptr %state, align 8, !dbg !86
  %v.i6417 = ptrtoint ptr %state16 to i64, !dbg !86
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !86
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !86
  %bytes_hashed = load i64, ptr %field19, align 8, !dbg !86
  %data20 = load ptr, ptr %data, align 8, !dbg !86
  %v.i6421 = ptrtoint ptr %data20 to i64, !dbg !86
  %call22 = call i64 @len(i64 %v.i6421), !dbg !86
  %add = add i64 %bytes_hashed, %call22, !dbg !86
  %state23 = load ptr, ptr %state, align 8, !dbg !86
  %v.i6424 = ptrtoint ptr %state23 to i64, !dbg !86
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !86
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !86
  store i64 %add, ptr %field26, align 8, !dbg !86
  ret void, !dbg !86
}

define i64 @hash_state_finish(ptr %0) !dbg !87 {
entry:
  %state = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %state, align 8, !dbg !86
  %h = alloca i64, align 8, !dbg !90
  %state1 = load ptr, ptr %state, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !90
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !90
  %state2 = load i64, ptr %field, align 8, !dbg !90
  store i64 %state2, ptr %h, align 8, !dbg !90
    #dbg_declare(ptr %h, !89, !DIExpression(), !91)
  %h3 = load i64, ptr %h, align 8, !dbg !92
  %h4 = load i64, ptr %h, align 8, !dbg !92
  %shr = ashr i64 %h4, 33, !dbg !92
  %xor = xor i64 %h3, %shr, !dbg !92
  store i64 %xor, ptr %h, align 8, !dbg !92
  %h5 = load i64, ptr %h, align 8, !dbg !93
  %mul = mul i64 %h5, 7109078467725044481, !dbg !93
  store i64 %mul, ptr %h, align 8, !dbg !93
  %h6 = load i64, ptr %h, align 8, !dbg !94
  %h7 = load i64, ptr %h, align 8, !dbg !94
  %shr8 = ashr i64 %h7, 29, !dbg !94
  %xor9 = xor i64 %h6, %shr8, !dbg !94
  store i64 %xor9, ptr %h, align 8, !dbg !94
  %h10 = load i64, ptr %h, align 8, !dbg !94
  %lt = icmp slt i64 %h10, 0, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  %h11 = load i64, ptr %h, align 8, !dbg !95
  %sub = sub i64 0, %h11, !dbg !95
  store i64 %sub, ptr %h, align 8, !dbg !95
  br label %merge, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !95
  %h12 = load i64, ptr %h, align 8, !dbg !96
  ret i64 %h12, !dbg !96
}

define ptr @hash_intern_create() !dbg !97 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !98
  %call = call i64 @List.new(), !dbg !98
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !98
  store i64 %call, ptr %field, align 8, !dbg !98
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !98
  store i64 0, ptr %field1, align 8, !dbg !98
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !98
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !98
  ret ptr %ret.ptr, !dbg !98
}

declare i64 @List.new()

define i64 @hash_intern_add(ptr %0, ptr %1) !dbg !99 {
entry:
  %pool = alloca ptr, align 8, !dbg !98
  store ptr %0, ptr %pool, align 8, !dbg !98
  %s = alloca ptr, align 8, !dbg !98
  store ptr %1, ptr %s, align 8, !dbg !98
  %pool1 = load ptr, ptr %pool, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %pool1 to i64, !dbg !104
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !104
  %entries = load i64, ptr %field, align 8, !dbg !104
  %call = call i64 @List.len(i64 %entries), !dbg !104
  %i = alloca i64, align 8, !dbg !104
  store i64 0, ptr %i, align 8, !dbg !104
  br label %for.cond, !dbg !104

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !104
  %cmp = icmp slt i64 %i2, %call, !dbg !104
  br i1 %cmp, label %for.body, label %for.end, !dbg !104

for.body:                                         ; preds = %for.cond
  %pool3 = load ptr, ptr %pool, align 8, !dbg !105
  %v.i644 = ptrtoint ptr %pool3 to i64, !dbg !105
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !105
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !105
  %entries7 = load i64, ptr %field6, align 8, !dbg !105
  %i8 = load i64, ptr %i, align 8, !dbg !105
  %idx = call i64 @List.__index(i64 %entries7, i64 %i8), !dbg !105
  %entry9 = alloca i64, align 8, !dbg !105
  store i64 %idx, ptr %entry9, align 8, !dbg !105
    #dbg_declare(ptr %entry9, !101, !DIExpression(), !106)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !105
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !105
  %value = load i64, ptr %field11, align 8, !dbg !105
  %s12 = load ptr, ptr %s, align 8, !dbg !105
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !105
  %streq = call i64 @str_eq(i64 %value, i64 %v.i6413), !dbg !105
  %cond = trunc i64 %streq to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !107
  %i.next = add i64 %i.cur, 1, !dbg !107
  store i64 %i.next, ptr %i, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.end:                                          ; preds = %for.cond
  %s16 = load ptr, ptr %s, align 8, !dbg !108
  %v.i6417 = ptrtoint ptr %s16 to i64, !dbg !108
  %a.ptr = inttoptr i64 %v.i6417 to ptr, !dbg !108
  %call18 = call i64 @hash_fnv1a(ptr %a.ptr), !dbg !108
  %h = alloca i64, align 8, !dbg !108
  store i64 %call18, ptr %h, align 8, !dbg !108
    #dbg_declare(ptr %h, !102, !DIExpression(), !109)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !110
  %s19 = load ptr, ptr %s, align 8, !dbg !110
  %v.i6420 = ptrtoint ptr %s19 to i64, !dbg !110
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !110
  store i64 %v.i6420, ptr %field21, align 8, !dbg !110
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !110
  store i64 %call18, ptr %field22, align 8, !dbg !110
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !110
  %entry23 = alloca i64, align 8, !dbg !110
  store i64 %struct.i64, ptr %entry23, align 8, !dbg !110
    #dbg_declare(ptr %entry23, !103, !DIExpression(), !111)
  %pool24 = load ptr, ptr %pool, align 8, !dbg !110
  %v.i6425 = ptrtoint ptr %pool24 to i64, !dbg !110
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !110
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !110
  %entries28 = load i64, ptr %field27, align 8, !dbg !110
  %call29 = call i64 @List.push(i64 %entries28, i64 %struct.i64), !dbg !110
  %pool30 = load ptr, ptr %pool, align 8, !dbg !112
  %v.i6431 = ptrtoint ptr %pool30 to i64, !dbg !112
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !112
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !112
  %count = load i64, ptr %field33, align 8, !dbg !112
  %add = add i64 %count, 1, !dbg !112
  %pool34 = load ptr, ptr %pool, align 8, !dbg !112
  %v.i6435 = ptrtoint ptr %pool34 to i64, !dbg !112
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !112
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !112
  store i64 %add, ptr %field37, align 8, !dbg !112
  ret i64 %call18, !dbg !113

then:                                             ; preds = %for.body
  %s.ptr14 = inttoptr i64 %idx to ptr, !dbg !107
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !107
  %hash_val = load i64, ptr %field15, align 8, !dbg !107
  ret i64 %hash_val, !dbg !107

else:                                             ; preds = %for.body
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  br label %for.inc, !dbg !107
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @List.push(i64, i64)

define i1 @hash_intern_has(ptr %0, ptr %1) !dbg !114 {
entry:
  %pool = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %pool, align 8, !dbg !113
  %s = alloca ptr, align 8, !dbg !113
  store ptr %1, ptr %s, align 8, !dbg !113
  %pool1 = load ptr, ptr %pool, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %pool1 to i64, !dbg !117
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !117
  %entries = load i64, ptr %field, align 8, !dbg !117
  %call = call i64 @List.len(i64 %entries), !dbg !117
  %i = alloca i64, align 8, !dbg !117
  store i64 0, ptr %i, align 8, !dbg !117
  br label %for.cond, !dbg !117

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !117
  %cmp = icmp slt i64 %i2, %call, !dbg !117
  br i1 %cmp, label %for.body, label %for.end, !dbg !117

for.body:                                         ; preds = %for.cond
  %pool3 = load ptr, ptr %pool, align 8, !dbg !118
  %v.i644 = ptrtoint ptr %pool3 to i64, !dbg !118
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !118
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !118
  %entries7 = load i64, ptr %field6, align 8, !dbg !118
  %i8 = load i64, ptr %i, align 8, !dbg !118
  %idx = call i64 @List.__index(i64 %entries7, i64 %i8), !dbg !118
  %entry9 = alloca i64, align 8, !dbg !118
  store i64 %idx, ptr %entry9, align 8, !dbg !118
    #dbg_declare(ptr %entry9, !116, !DIExpression(), !119)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !118
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !118
  %value = load i64, ptr %field11, align 8, !dbg !118
  %s12 = load ptr, ptr %s, align 8, !dbg !118
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !118
  %streq = call i64 @str_eq(i64 %value, i64 %v.i6413), !dbg !118
  %cond = trunc i64 %streq to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !120
  %i.next = add i64 %i.cur, 1, !dbg !120
  store i64 %i.next, ptr %i, align 8, !dbg !120
  br label %for.cond, !dbg !120

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !121

then:                                             ; preds = %for.body
  ret i1 true, !dbg !120

else:                                             ; preds = %for.body
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  br label %for.inc, !dbg !120
}

define i64 @hash_intern_count(ptr %0) !dbg !122 {
entry:
  %pool = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %pool, align 8, !dbg !121
  %pool1 = load ptr, ptr %pool, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %pool1 to i64, !dbg !123
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !123
  %count = load i64, ptr %field, align 8, !dbg !123
  ret i64 %count, !dbg !123
}

define ptr @hash_algorithm_name(i64 %0) !dbg !124 {
entry:
  %algo = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %algo, align 8, !dbg !123
  %algo1 = load i64, ptr %algo, align 8, !dbg !123
  %eq = icmp eq i64 %algo1, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %algo2 = load i64, ptr %algo, align 8, !dbg !125
  %eq3 = icmp eq i64 %algo2, 1, !dbg !125
  %eq.i644 = zext i1 %eq3 to i64, !dbg !125
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !125
  br i1 %cond5, label %then6, label %else7, !dbg !125

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !126

else7:                                            ; preds = %merge
  br label %merge8, !dbg !126

merge8:                                           ; preds = %else7
  %algo9 = load i64, ptr %algo, align 8, !dbg !126
  %eq10 = icmp eq i64 %algo9, 2, !dbg !126
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !126
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !126
  br i1 %cond12, label %then13, label %else14, !dbg !126

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !127

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !127

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !128
}

define ptr @hash_default_config() !dbg !129 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !130
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !130
  store i64 0, ptr %field, align 8, !dbg !130
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !130
  store i64 0, ptr %field1, align 8, !dbg !130
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !130
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !130
  ret ptr %ret.ptr, !dbg !130
}

define ptr @hash_format_state_text(ptr %0) !dbg !131 {
entry:
  %state = alloca ptr, align 8, !dbg !130
  store ptr %0, ptr %state, align 8, !dbg !130
  %state1 = load ptr, ptr %state, align 8, !dbg !132
  %field = call i64 @HashState.__field_get_seed(ptr %state1), !dbg !132
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !132
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !132
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !132
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !132
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !132
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !132
  %state4 = load ptr, ptr %state, align 8, !dbg !132
  %field5 = call i64 @HashState.__field_get_bytes_hashed(ptr %state4), !dbg !132
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !132
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !132
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !132
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !132
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !132
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !132
  %ret.ptr = inttoptr i64 %concat.i6411 to ptr, !dbg !132
  ret ptr %ret.ptr, !dbg !132
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define internal i64 @hash_fnv1a_seeded(ptr %0, i64 %1) !dbg !133 {
entry:
  %data = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %data, align 8, !dbg !132
  %seed = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %seed, align 8, !dbg !132
  %h = alloca i64, align 8, !dbg !137
  %seed1 = load i64, ptr %seed, align 8, !dbg !137
  %xor = xor i64 -3750763034362895579, %seed1, !dbg !137
  store i64 %xor, ptr %h, align 8, !dbg !137
    #dbg_declare(ptr %h, !135, !DIExpression(), !138)
  %data2 = load ptr, ptr %data, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %data2 to i64, !dbg !139
  %call = call i64 @len(i64 %v.i64), !dbg !139
  %i = alloca i64, align 8, !dbg !139
  store i64 0, ptr %i, align 8, !dbg !139
  br label %for.cond, !dbg !139

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !139
  %cmp = icmp slt i64 %i3, %call, !dbg !139
  br i1 %cmp, label %for.body, label %for.end, !dbg !139

for.body:                                         ; preds = %for.cond
  %data4 = load ptr, ptr %data, align 8, !dbg !140
  %v.i645 = ptrtoint ptr %data4 to i64, !dbg !140
  %i6 = load i64, ptr %i, align 8, !dbg !140
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !140
  %b = alloca i64, align 8, !dbg !140
  store i64 %chr, ptr %b, align 8, !dbg !140
    #dbg_declare(ptr %b, !136, !DIExpression(), !141)
  %h7 = load i64, ptr %h, align 8, !dbg !142
  %xor8 = xor i64 %h7, %chr, !dbg !142
  store i64 %xor8, ptr %h, align 8, !dbg !142
  %h9 = load i64, ptr %h, align 8, !dbg !143
  %mul = mul i64 %h9, 1099511628211, !dbg !143
  store i64 %mul, ptr %h, align 8, !dbg !143
  br label %for.inc, !dbg !143

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !143
  %i.next = add i64 %i.cur, 1, !dbg !143
  store i64 %i.next, ptr %i, align 8, !dbg !143
  br label %for.cond, !dbg !143

for.end:                                          ; preds = %for.cond
  %h10 = load i64, ptr %h, align 8, !dbg !143
  %lt = icmp slt i64 %h10, 0, !dbg !143
  %lt.i64 = zext i1 %lt to i64, !dbg !143
  %cond = trunc i64 %lt.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %for.end
  %h11 = load i64, ptr %h, align 8, !dbg !144
  %sub = sub i64 0, %h11, !dbg !144
  store i64 %sub, ptr %h, align 8, !dbg !144
  br label %merge, !dbg !144

else:                                             ; preds = %for.end
  br label %merge, !dbg !144

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !144
  %h12 = load i64, ptr %h, align 8, !dbg !145
  ret i64 %h12, !dbg !145
}

define internal i1 @hash_valid_algorithm(i64 %0) !dbg !146 {
entry:
  %algo = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %algo, align 8, !dbg !145
  %algo1 = load i64, ptr %algo, align 8, !dbg !145
  %lt = icmp slt i64 %algo1, 0, !dbg !145
  %lt.i64 = zext i1 %lt to i64, !dbg !145
  %cond = trunc i64 %lt.i64 to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  ret i1 false, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %algo2 = load i64, ptr %algo, align 8, !dbg !147
  %gt = icmp sgt i64 %algo2, 2, !dbg !147
  %gt.i64 = zext i1 %gt to i64, !dbg !147
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !147
  br i1 %cond3, label %then4, label %else5, !dbg !147

then4:                                            ; preds = %merge
  ret i1 false, !dbg !148

else5:                                            ; preds = %merge
  br label %merge6, !dbg !148

merge6:                                           ; preds = %else5
  ret i1 true, !dbg !149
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
!10 = !DILocation(line: 61, scope: !2)
!11 = !DILocation(line: 62, column: 5, scope: !2)
!12 = !DILocation(line: 63, column: 9, scope: !2)
!13 = !DILocation(line: 63, scope: !2)
!14 = !DILocation(line: 64, column: 11, scope: !2)
!15 = !DILocation(line: 65, column: 11, scope: !2)
!16 = !DILocation(line: 68, column: 11, scope: !2)
!17 = !DILocation(line: 70, column: 5, scope: !2)
!18 = distinct !DISubprogram(name: "hash_djb2", linkageName: "hash_djb2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21}
!20 = !DILocalVariable(name: "h", scope: !18, file: !1, line: 76, type: !7)
!21 = !DILocalVariable(name: "c", scope: !18, file: !1, line: 78, type: !7)
!22 = !DILocation(line: 76, column: 5, scope: !18)
!23 = !DILocation(line: 76, scope: !18)
!24 = !DILocation(line: 77, column: 5, scope: !18)
!25 = !DILocation(line: 78, column: 9, scope: !18)
!26 = !DILocation(line: 78, scope: !18)
!27 = !DILocation(line: 79, column: 11, scope: !18)
!28 = !DILocation(line: 82, column: 11, scope: !18)
!29 = !DILocation(line: 84, column: 5, scope: !18)
!30 = distinct !DISubprogram(name: "hash_sdbm", linkageName: "hash_sdbm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33}
!32 = !DILocalVariable(name: "h", scope: !30, file: !1, line: 90, type: !7)
!33 = !DILocalVariable(name: "c", scope: !30, file: !1, line: 92, type: !7)
!34 = !DILocation(line: 90, column: 5, scope: !30)
!35 = !DILocation(line: 90, scope: !30)
!36 = !DILocation(line: 91, column: 5, scope: !30)
!37 = !DILocation(line: 92, column: 9, scope: !30)
!38 = !DILocation(line: 92, scope: !30)
!39 = !DILocation(line: 93, column: 11, scope: !30)
!40 = !DILocation(line: 96, column: 11, scope: !30)
!41 = !DILocation(line: 98, column: 5, scope: !30)
!42 = distinct !DISubprogram(name: "hash_combine", linkageName: "hash_combine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45}
!44 = !DILocalVariable(name: "magic", scope: !42, file: !1, line: 109, type: !7)
!45 = !DILocalVariable(name: "result", scope: !42, file: !1, line: 110, type: !7)
!46 = !DILocation(line: 109, column: 5, scope: !42)
!47 = !DILocation(line: 109, scope: !42)
!48 = !DILocation(line: 110, column: 5, scope: !42)
!49 = !DILocation(line: 110, scope: !42)
!50 = !DILocation(line: 111, column: 12, scope: !42)
!51 = !DILocation(line: 113, column: 16, scope: !42)
!52 = !DILocation(line: 115, column: 5, scope: !42)
!53 = distinct !DISubprogram(name: "hash_string", linkageName: "hash_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 121, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "hash_i64", linkageName: "hash_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "v", scope: !55, file: !1, line: 128, type: !7)
!58 = !DILocation(line: 128, column: 5, scope: !55)
!59 = !DILocation(line: 128, scope: !55)
!60 = !DILocation(line: 129, column: 7, scope: !55)
!61 = !DILocation(line: 130, column: 7, scope: !55)
!62 = !DILocation(line: 131, column: 7, scope: !55)
!63 = !DILocation(line: 132, column: 7, scope: !55)
!64 = !DILocation(line: 133, column: 7, scope: !55)
!65 = !DILocation(line: 135, column: 11, scope: !55)
!66 = !DILocation(line: 137, column: 5, scope: !55)
!67 = distinct !DISubprogram(name: "hash_state_create", linkageName: "hash_state_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69}
!69 = !DILocalVariable(name: "initial", scope: !67, file: !1, line: 148, type: !7)
!70 = !DILocation(line: 148, column: 5, scope: !67)
!71 = !DILocation(line: 148, scope: !67)
!72 = !DILocation(line: 150, column: 17, scope: !67)
!73 = !DILocation(line: 152, column: 5, scope: !67)
!74 = distinct !DISubprogram(name: "hash_state_update", linkageName: "hash_state_update", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77}
!76 = !DILocalVariable(name: "h", scope: !74, file: !1, line: 162, type: !7)
!77 = !DILocalVariable(name: "b", scope: !74, file: !1, line: 164, type: !7)
!78 = !DILocation(line: 162, column: 5, scope: !74)
!79 = !DILocation(line: 162, scope: !74)
!80 = !DILocation(line: 163, column: 5, scope: !74)
!81 = !DILocation(line: 164, column: 9, scope: !74)
!82 = !DILocation(line: 164, scope: !74)
!83 = !DILocation(line: 165, column: 11, scope: !74)
!84 = !DILocation(line: 166, column: 11, scope: !74)
!85 = !DILocation(line: 168, column: 17, scope: !74)
!86 = !DILocation(line: 169, column: 24, scope: !74)
!87 = distinct !DISubprogram(name: "hash_state_finish", linkageName: "hash_state_finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89}
!89 = !DILocalVariable(name: "h", scope: !87, file: !1, line: 175, type: !7)
!90 = !DILocation(line: 175, column: 5, scope: !87)
!91 = !DILocation(line: 175, scope: !87)
!92 = !DILocation(line: 177, column: 7, scope: !87)
!93 = !DILocation(line: 178, column: 7, scope: !87)
!94 = !DILocation(line: 179, column: 7, scope: !87)
!95 = !DILocation(line: 181, column: 11, scope: !87)
!96 = !DILocation(line: 183, column: 5, scope: !87)
!97 = distinct !DISubprogram(name: "hash_intern_create", linkageName: "hash_intern_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 193, column: 5, scope: !97)
!99 = distinct !DISubprogram(name: "hash_intern_add", linkageName: "hash_intern_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103}
!101 = !DILocalVariable(name: "entry", scope: !99, file: !1, line: 204, type: !7)
!102 = !DILocalVariable(name: "h", scope: !99, file: !1, line: 210, type: !7)
!103 = !DILocalVariable(name: "entry", scope: !99, file: !1, line: 211, type: !7)
!104 = !DILocation(line: 203, column: 5, scope: !99)
!105 = !DILocation(line: 204, column: 9, scope: !99)
!106 = !DILocation(line: 204, scope: !99)
!107 = !DILocation(line: 206, column: 13, scope: !99)
!108 = !DILocation(line: 210, column: 5, scope: !99)
!109 = !DILocation(line: 210, scope: !99)
!110 = !DILocation(line: 211, column: 5, scope: !99)
!111 = !DILocation(line: 211, scope: !99)
!112 = !DILocation(line: 216, column: 16, scope: !99)
!113 = !DILocation(line: 217, column: 5, scope: !99)
!114 = distinct !DISubprogram(name: "hash_intern_has", linkageName: "hash_intern_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116}
!116 = !DILocalVariable(name: "entry", scope: !114, file: !1, line: 223, type: !7)
!117 = !DILocation(line: 222, column: 5, scope: !114)
!118 = !DILocation(line: 223, column: 9, scope: !114)
!119 = !DILocation(line: 223, scope: !114)
!120 = !DILocation(line: 225, column: 13, scope: !114)
!121 = !DILocation(line: 228, column: 5, scope: !114)
!122 = distinct !DISubprogram(name: "hash_intern_count", linkageName: "hash_intern_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 233, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "hash_algorithm_name", linkageName: "hash_algorithm_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 244, column: 9, scope: !124)
!126 = !DILocation(line: 247, column: 9, scope: !124)
!127 = !DILocation(line: 250, column: 9, scope: !124)
!128 = !DILocation(line: 252, column: 5, scope: !124)
!129 = distinct !DISubprogram(name: "hash_default_config", linkageName: "hash_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 257, column: 5, scope: !129)
!131 = distinct !DISubprogram(name: "hash_format_state_text", linkageName: "hash_format_state_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = !DILocation(line: 265, column: 5, scope: !131)
!133 = distinct !DISubprogram(name: "hash_fnv1a_seeded", linkageName: "hash_fnv1a_seeded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136}
!135 = !DILocalVariable(name: "h", scope: !133, file: !1, line: 275, type: !7)
!136 = !DILocalVariable(name: "b", scope: !133, file: !1, line: 277, type: !7)
!137 = !DILocation(line: 275, column: 5, scope: !133)
!138 = !DILocation(line: 275, scope: !133)
!139 = !DILocation(line: 276, column: 5, scope: !133)
!140 = !DILocation(line: 277, column: 9, scope: !133)
!141 = !DILocation(line: 277, scope: !133)
!142 = !DILocation(line: 278, column: 11, scope: !133)
!143 = !DILocation(line: 279, column: 11, scope: !133)
!144 = !DILocation(line: 282, column: 11, scope: !133)
!145 = !DILocation(line: 284, column: 5, scope: !133)
!146 = distinct !DISubprogram(name: "hash_valid_algorithm", linkageName: "hash_valid_algorithm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 290, column: 9, scope: !146)
!148 = !DILocation(line: 293, column: 9, scope: !146)
!149 = !DILocation(line: 295, column: 5, scope: !146)

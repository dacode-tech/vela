; ModuleID = 'bootstrap/stage2/src/stdlib/collections.vl'
source_filename = "bootstrap/stage2/src/stdlib/collections.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"collections=\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" elements=\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" bytes=\00" }>

declare void @println(ptr)

define i64 @CollectionConfig.__field_get_default_capacity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %default_capacity = load i64, ptr %f.ptr, align 8
  ret i64 %default_capacity
}

define i64 @CollectionConfig.__field_set_default_capacity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionConfig.__field_get_growth_factor(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %growth_factor = load i64, ptr %f.ptr, align 8
  ret i64 %growth_factor
}

define i64 @CollectionConfig.__field_set_growth_factor(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionConfig.__field_get_max_capacity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %max_capacity = load i64, ptr %f.ptr, align 8
  ret i64 %max_capacity
}

define i64 @CollectionConfig.__field_set_max_capacity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SetEntry.__field_get_key(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %key = load i64, ptr %f.ptr, align 8
  ret i64 %key
}

define i64 @SetEntry.__field_set_key(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SetEntry.__field_get_hash_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %hash_value = load i64, ptr %f.ptr, align 8
  ret i64 %hash_value
}

define i64 @SetEntry.__field_set_hash_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringSet.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @StringSet.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringSet.__field_get_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @StringSet.__field_set_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @QueueEntry.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @QueueEntry.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @QueueEntry.__field_get_priority(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %priority = load i64, ptr %f.ptr, align 8
  ret i64 %priority
}

define i64 @QueueEntry.__field_set_priority(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PriorityQueue.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @PriorityQueue.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PriorityQueue.__field_get_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @PriorityQueue.__field_set_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_items(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %items = load i64, ptr %f.ptr, align 8
  ret i64 %items
}

define i64 @RingBuffer.__field_set_items(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_capacity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %capacity = load i64, ptr %f.ptr, align 8
  ret i64 %capacity
}

define i64 @RingBuffer.__field_set_capacity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_head(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %head = load i64, ptr %f.ptr, align 8
  ret i64 %head
}

define i64 @RingBuffer.__field_set_head(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_tail(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %tail = load i64, ptr %f.ptr, align 8
  ret i64 %tail
}

define i64 @RingBuffer.__field_set_tail(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @RingBuffer.__field_set_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionStats.__field_get_total_collections(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %total_collections = load i64, ptr %f.ptr, align 8
  ret i64 %total_collections
}

define i64 @CollectionStats.__field_set_total_collections(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionStats.__field_get_total_elements(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %total_elements = load i64, ptr %f.ptr, align 8
  ret i64 %total_elements
}

define i64 @CollectionStats.__field_set_total_elements(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionStats.__field_get_total_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %total_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %total_bytes
}

define i64 @CollectionStats.__field_set_total_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @coll_simple_hash(ptr %0) !dbg !2 {
entry:
  %s = alloca ptr, align 8
  store ptr %0, ptr %s, align 8
  %h = alloca i64, align 8, !dbg !9
  store i64 5381, ptr %h, align 8, !dbg !9
    #dbg_declare(ptr %h, !6, !DIExpression(), !10)
  %s1 = load ptr, ptr %s, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !11
  %call = call i64 @len(i64 %v.i64), !dbg !11
  %i = alloca i64, align 8, !dbg !11
  store i64 0, ptr %i, align 8, !dbg !11
  br label %for.cond, !dbg !11

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !11
  %cmp = icmp slt i64 %i2, %call, !dbg !11
  br i1 %cmp, label %for.body, label %for.end, !dbg !11

for.body:                                         ; preds = %for.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !12
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !12
  %i5 = load i64, ptr %i, align 8, !dbg !12
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !12
  %c = alloca i64, align 8, !dbg !12
  store i64 %chr, ptr %c, align 8, !dbg !12
    #dbg_declare(ptr %c, !8, !DIExpression(), !13)
  %h6 = load i64, ptr %h, align 8, !dbg !14
  %mul = mul i64 %h6, 33, !dbg !14
  %add = add i64 %mul, %chr, !dbg !14
  store i64 %add, ptr %h, align 8, !dbg !14
  br label %for.inc, !dbg !14

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !14
  %i.next = add i64 %i.cur, 1, !dbg !14
  store i64 %i.next, ptr %i, align 8, !dbg !14
  br label %for.cond, !dbg !14

for.end:                                          ; preds = %for.cond
  %h7 = load i64, ptr %h, align 8, !dbg !14
  %lt = icmp slt i64 %h7, 0, !dbg !14
  %lt.i64 = zext i1 %lt to i64, !dbg !14
  %cond = trunc i64 %lt.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %for.end
  %h8 = load i64, ptr %h, align 8, !dbg !15
  %sub = sub i64 0, %h8, !dbg !15
  store i64 %sub, ptr %h, align 8, !dbg !15
  br label %merge, !dbg !15

else:                                             ; preds = %for.end
  br label %merge, !dbg !15

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !15
  %h9 = load i64, ptr %h, align 8, !dbg !16
  ret i64 %h9, !dbg !16
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define ptr @coll_default_config() !dbg !17 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !18
  store i64 16, ptr %field, align 8, !dbg !18
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !18
  store i64 2, ptr %field1, align 8, !dbg !18
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !18
  store i64 1048576, ptr %field2, align 8, !dbg !18
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !18
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18
}

declare noalias ptr @malloc(i32)

define ptr @coll_set_create() !dbg !19 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %call = call i64 @List.new(), !dbg !20
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 %call, ptr %field, align 8, !dbg !20
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 0, ptr %field1, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !20
  ret ptr %ret.ptr, !dbg !20
}

declare i64 @List.new()

define internal i64 @coll_set_find_index(ptr %0, ptr %1) !dbg !21 {
entry:
  %set = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %set, align 8, !dbg !20
  %key = alloca ptr, align 8, !dbg !20
  store ptr %1, ptr %key, align 8, !dbg !20
  %set1 = load ptr, ptr %set, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %entries = load i64, ptr %field, align 8, !dbg !24
  %call = call i64 @List.len(i64 %entries), !dbg !24
  %i = alloca i64, align 8, !dbg !24
  store i64 0, ptr %i, align 8, !dbg !24
  br label %for.cond, !dbg !24

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !24
  %cmp = icmp slt i64 %i2, %call, !dbg !24
  br i1 %cmp, label %for.body, label %for.end, !dbg !24

for.body:                                         ; preds = %for.cond
  %set3 = load ptr, ptr %set, align 8, !dbg !25
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !25
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !25
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !25
  %entries7 = load i64, ptr %field6, align 8, !dbg !25
  %i8 = load i64, ptr %i, align 8, !dbg !25
  %idx = call i64 @List.__index(i64 %entries7, i64 %i8), !dbg !25
  %entry9 = alloca i64, align 8, !dbg !25
  store i64 %idx, ptr %entry9, align 8, !dbg !25
    #dbg_declare(ptr %entry9, !23, !DIExpression(), !26)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !25
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !25
  %key12 = load i64, ptr %field11, align 8, !dbg !25
  %key13 = load ptr, ptr %key, align 8, !dbg !25
  %v.i6414 = ptrtoint ptr %key13 to i64, !dbg !25
  %streq = call i64 @str_eq(i64 %key12, i64 %v.i6414), !dbg !25
  %cond = trunc i64 %streq to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !27
  %i.next = add i64 %i.cur, 1, !dbg !27
  store i64 %i.next, ptr %i, align 8, !dbg !27
  br label %for.cond, !dbg !27

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !28

then:                                             ; preds = %for.body
  %i15 = load i64, ptr %i, align 8, !dbg !27
  ret i64 %i15, !dbg !27

else:                                             ; preds = %for.body
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  br label %for.inc, !dbg !27
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define i1 @coll_set_has(ptr %0, ptr %1) !dbg !29 {
entry:
  %set = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %set, align 8, !dbg !28
  %key = alloca ptr, align 8, !dbg !28
  store ptr %1, ptr %key, align 8, !dbg !28
  %set1 = load ptr, ptr %set, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !32
  %key2 = load ptr, ptr %key, align 8, !dbg !32
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !32
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !32
  %call = call i64 @coll_set_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !32
  %idx = alloca i64, align 8, !dbg !32
  store i64 %call, ptr %idx, align 8, !dbg !32
    #dbg_declare(ptr %idx, !31, !DIExpression(), !33)
  %ge = icmp sge i64 %call, 0, !dbg !32
  %ge.i64 = zext i1 %ge to i64, !dbg !32
  %cond = trunc i64 %ge.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret i1 true, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  ret i1 false, !dbg !35
}

define i1 @coll_set_add(ptr %0, ptr %1) !dbg !36 {
entry:
  %set = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %set, align 8, !dbg !35
  %key = alloca ptr, align 8, !dbg !35
  store ptr %1, ptr %key, align 8, !dbg !35
  %set1 = load ptr, ptr %set, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !35
  %key2 = load ptr, ptr %key, align 8, !dbg !35
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !35
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !35
  %call = call i1 @coll_set_has(ptr %a.ptr, ptr %a.ptr4), !dbg !35
  %p.nat = zext i1 %call to i64, !dbg !35
  %cond = trunc i64 %p.nat to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  ret i1 false, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %key5 = load ptr, ptr %key, align 8, !dbg !41
  %v.i646 = ptrtoint ptr %key5 to i64, !dbg !41
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !41
  %call8 = call i64 @coll_simple_hash(ptr %a.ptr7), !dbg !41
  %h = alloca i64, align 8, !dbg !41
  store i64 %call8, ptr %h, align 8, !dbg !41
    #dbg_declare(ptr %h, !38, !DIExpression(), !42)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %key9 = load ptr, ptr %key, align 8, !dbg !43
  %v.i6410 = ptrtoint ptr %key9 to i64, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %v.i6410, ptr %field, align 8, !dbg !43
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %call8, ptr %field11, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %entry12 = alloca i64, align 8, !dbg !43
  store i64 %struct.i64, ptr %entry12, align 8, !dbg !43
    #dbg_declare(ptr %entry12, !39, !DIExpression(), !44)
  %set13 = load ptr, ptr %set, align 8, !dbg !43
  %v.i6414 = ptrtoint ptr %set13 to i64, !dbg !43
  %s.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !43
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !43
  %entries = load i64, ptr %field15, align 8, !dbg !43
  %call16 = call i64 @List.push(i64 %entries, i64 %struct.i64), !dbg !43
  %set17 = load ptr, ptr %set, align 8, !dbg !45
  %v.i6418 = ptrtoint ptr %set17 to i64, !dbg !45
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !45
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !45
  %count = load i64, ptr %field20, align 8, !dbg !45
  %add = add i64 %count, 1, !dbg !45
  %set21 = load ptr, ptr %set, align 8, !dbg !45
  %v.i6422 = ptrtoint ptr %set21 to i64, !dbg !45
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !45
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !45
  store i64 %add, ptr %field24, align 8, !dbg !45
  ret i1 true, !dbg !46
}

declare i64 @List.push(i64, i64)

define i1 @coll_set_remove(ptr %0, ptr %1) !dbg !47 {
entry:
  %set = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %set, align 8, !dbg !46
  %key = alloca ptr, align 8, !dbg !46
  store ptr %1, ptr %key, align 8, !dbg !46
  %set1 = load ptr, ptr %set, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !52
  %key2 = load ptr, ptr %key, align 8, !dbg !52
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !52
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !52
  %call = call i64 @coll_set_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !52
  %idx = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %idx, align 8, !dbg !52
    #dbg_declare(ptr %idx, !49, !DIExpression(), !53)
  %lt = icmp slt i64 %call, 0, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %cond = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i1 false, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %new_entries = alloca i64, align 8, !dbg !55
  %call5 = call i64 @List.new(), !dbg !55
  store i64 %call5, ptr %new_entries, align 8, !dbg !55
    #dbg_declare(ptr %new_entries, !50, !DIExpression(), !56)
  %set6 = load ptr, ptr %set, align 8, !dbg !57
  %v.i647 = ptrtoint ptr %set6 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i647 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %entries = load i64, ptr %field, align 8, !dbg !57
  %call8 = call i64 @List.len(i64 %entries), !dbg !57
  %i = alloca i64, align 8, !dbg !57
  store i64 0, ptr %i, align 8, !dbg !57
  br label %for.cond, !dbg !57

for.cond:                                         ; preds = %for.inc, %merge
  %i9 = load i64, ptr %i, align 8, !dbg !57
  %cmp = icmp slt i64 %i9, %call8, !dbg !57
  br i1 %cmp, label %for.body, label %for.end, !dbg !57

for.body:                                         ; preds = %for.cond
  %i64_idx = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %i64_idx, align 8, !dbg !58
    #dbg_declare(ptr %i64_idx, !51, !DIExpression(), !59)
  %i10 = load i64, ptr %i, align 8, !dbg !58
  %ne = icmp ne i64 %i10, %call, !dbg !58
  %ne.i64 = zext i1 %ne to i64, !dbg !58
  %cond11 = trunc i64 %ne.i64 to i1, !dbg !58
  br i1 %cond11, label %then12, label %else13, !dbg !58

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %i, align 8, !dbg !58
  %i.next = add i64 %i.cur, 1, !dbg !58
  store i64 %i.next, ptr %i, align 8, !dbg !58
  br label %for.cond, !dbg !58

for.end:                                          ; preds = %for.cond
  %new_entries24 = load i64, ptr %new_entries, align 8, !dbg !60
  %set25 = load ptr, ptr %set, align 8, !dbg !60
  %v.i6426 = ptrtoint ptr %set25 to i64, !dbg !60
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !60
  %field28 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !60
  store i64 %new_entries24, ptr %field28, align 8, !dbg !60
  %set29 = load ptr, ptr %set, align 8, !dbg !61
  %v.i6430 = ptrtoint ptr %set29 to i64, !dbg !61
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !61
  %field32 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !61
  %count = load i64, ptr %field32, align 8, !dbg !61
  %sub = sub i64 %count, 1, !dbg !61
  %set33 = load ptr, ptr %set, align 8, !dbg !61
  %v.i6434 = ptrtoint ptr %set33 to i64, !dbg !61
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !61
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !61
  store i64 %sub, ptr %field36, align 8, !dbg !61
  ret i1 true, !dbg !62

then12:                                           ; preds = %for.body
  %new_entries15 = load i64, ptr %new_entries, align 8, !dbg !58
  %set16 = load ptr, ptr %set, align 8, !dbg !58
  %v.i6417 = ptrtoint ptr %set16 to i64, !dbg !58
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !58
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !58
  %entries20 = load i64, ptr %field19, align 8, !dbg !58
  %i21 = load i64, ptr %i, align 8, !dbg !58
  %idx22 = call i64 @List.__index(i64 %entries20, i64 %i21), !dbg !58
  %call23 = call i64 @List.push(i64 %new_entries15, i64 %idx22), !dbg !58
  br label %merge14, !dbg !58

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !58

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %call23, %then12 ], [ 0, %else13 ], !dbg !58
  br label %for.inc, !dbg !58
}

define i64 @coll_set_count(ptr %0) !dbg !63 {
entry:
  %set = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %set, align 8, !dbg !62
  %set1 = load ptr, ptr %set, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !64
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !64
  %count = load i64, ptr %field, align 8, !dbg !64
  ret i64 %count, !dbg !64
}

define ptr @coll_queue_create() !dbg !65 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %call = call i64 @List.new(), !dbg !66
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %call, ptr %field, align 8, !dbg !66
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 0, ptr %field1, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66
}

define void @coll_queue_push(ptr %0, ptr %1, i64 %2) !dbg !67 {
entry:
  %q = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %q, align 8, !dbg !66
  %value = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %value, align 8, !dbg !66
  %priority = alloca i64, align 8, !dbg !66
  store i64 %2, ptr %priority, align 8, !dbg !66
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %value1 = load ptr, ptr %value, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %value1 to i64, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %v.i64, ptr %field, align 8, !dbg !70
  %priority2 = load i64, ptr %priority, align 8, !dbg !70
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 %priority2, ptr %field3, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  %entry4 = alloca i64, align 8, !dbg !70
  store i64 %struct.i64, ptr %entry4, align 8, !dbg !70
    #dbg_declare(ptr %entry4, !69, !DIExpression(), !71)
  %q5 = load ptr, ptr %q, align 8, !dbg !70
  %v.i646 = ptrtoint ptr %q5 to i64, !dbg !70
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !70
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  %entries = load i64, ptr %field7, align 8, !dbg !70
  %call = call i64 @List.push(i64 %entries, i64 %struct.i64), !dbg !70
  %q8 = load ptr, ptr %q, align 8, !dbg !72
  %v.i649 = ptrtoint ptr %q8 to i64, !dbg !72
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !72
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !72
  %count = load i64, ptr %field11, align 8, !dbg !72
  %add = add i64 %count, 1, !dbg !72
  %q12 = load ptr, ptr %q, align 8, !dbg !72
  %v.i6413 = ptrtoint ptr %q12 to i64, !dbg !72
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !72
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !72
  store i64 %add, ptr %field15, align 8, !dbg !72
  ret void, !dbg !72
}

define ptr @coll_queue_peek(ptr %0) !dbg !73 {
entry:
  %q = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %q, align 8, !dbg !72
  %q1 = load ptr, ptr %q, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %q1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !72
  %count = load i64, ptr %field, align 8, !dbg !72
  %eq = icmp eq i64 %count, 0, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %cond = trunc i64 %eq.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %best_idx = alloca i64, align 8, !dbg !79
  store i64 0, ptr %best_idx, align 8, !dbg !79
    #dbg_declare(ptr %best_idx, !75, !DIExpression(), !80)
  %best_pri = alloca i64, align 8, !dbg !81
  %q2 = load ptr, ptr %q, align 8, !dbg !81
  %v.i643 = ptrtoint ptr %q2 to i64, !dbg !81
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !81
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !81
  %entries = load i64, ptr %field5, align 8, !dbg !81
  %idx = call i64 @List.__index(i64 %entries, i64 0), !dbg !81
  %s.ptr6 = inttoptr i64 %idx to ptr, !dbg !81
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !81
  %priority = load i64, ptr %field7, align 8, !dbg !81
  store i64 %priority, ptr %best_pri, align 8, !dbg !81
    #dbg_declare(ptr %best_pri, !76, !DIExpression(), !82)
  %q8 = load ptr, ptr %q, align 8, !dbg !83
  %v.i649 = ptrtoint ptr %q8 to i64, !dbg !83
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !83
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !83
  %entries12 = load i64, ptr %field11, align 8, !dbg !83
  %call = call i64 @List.len(i64 %entries12), !dbg !83
  %i = alloca i64, align 8, !dbg !83
  store i64 1, ptr %i, align 8, !dbg !83
  br label %for.cond, !dbg !83

for.cond:                                         ; preds = %for.inc, %merge
  %i13 = load i64, ptr %i, align 8, !dbg !83
  %cmp = icmp slt i64 %i13, %call, !dbg !83
  br i1 %cmp, label %for.body, label %for.end, !dbg !83

for.body:                                         ; preds = %for.cond
  %q14 = load ptr, ptr %q, align 8, !dbg !84
  %v.i6415 = ptrtoint ptr %q14 to i64, !dbg !84
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !84
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !84
  %entries18 = load i64, ptr %field17, align 8, !dbg !84
  %i19 = load i64, ptr %i, align 8, !dbg !84
  %idx20 = call i64 @List.__index(i64 %entries18, i64 %i19), !dbg !84
  %s.ptr21 = inttoptr i64 %idx20 to ptr, !dbg !84
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !84
  %priority23 = load i64, ptr %field22, align 8, !dbg !84
  %pri = alloca i64, align 8, !dbg !84
  store i64 %priority23, ptr %pri, align 8, !dbg !84
    #dbg_declare(ptr %pri, !77, !DIExpression(), !85)
  %best_pri24 = load i64, ptr %best_pri, align 8, !dbg !84
  %gt = icmp sgt i64 %priority23, %best_pri24, !dbg !84
  %gt.i64 = zext i1 %gt to i64, !dbg !84
  %cond25 = trunc i64 %gt.i64 to i1, !dbg !84
  br i1 %cond25, label %then26, label %else27, !dbg !84

for.inc:                                          ; preds = %merge28
  %i.cur = load i64, ptr %i, align 8, !dbg !86
  %i.next = add i64 %i.cur, 1, !dbg !86
  store i64 %i.next, ptr %i, align 8, !dbg !86
  br label %for.cond, !dbg !86

for.end:                                          ; preds = %for.cond
  %q30 = load ptr, ptr %q, align 8, !dbg !87
  %v.i6431 = ptrtoint ptr %q30 to i64, !dbg !87
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !87
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !87
  %entries34 = load i64, ptr %field33, align 8, !dbg !87
  %best_idx35 = load i64, ptr %best_idx, align 8, !dbg !87
  %idx36 = call i64 @List.__index(i64 %entries34, i64 %best_idx35), !dbg !87
  %s.ptr37 = inttoptr i64 %idx36 to ptr, !dbg !87
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !87
  %value = load i64, ptr %field38, align 8, !dbg !87
  %ret.ptr = inttoptr i64 %value to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87

then26:                                           ; preds = %for.body
  store i64 %priority23, ptr %best_pri, align 8, !dbg !88
  %i29 = load i64, ptr %i, align 8, !dbg !86
  store i64 %i29, ptr %best_idx, align 8, !dbg !86
  br label %merge28, !dbg !86

else27:                                           ; preds = %for.body
  br label %merge28, !dbg !86

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %i29, %then26 ], [ 0, %else27 ], !dbg !86
  br label %for.inc, !dbg !86
}

define ptr @coll_queue_pop(ptr %0) !dbg !89 {
entry:
  %q = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %q, align 8, !dbg !87
  %q1 = load ptr, ptr %q, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %q1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !87
  %count = load i64, ptr %field, align 8, !dbg !87
  %eq = icmp eq i64 %count, 0, !dbg !87
  %eq.i64 = zext i1 %eq to i64, !dbg !87
  %cond = trunc i64 %eq.i64 to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %best_idx = alloca i64, align 8, !dbg !97
  store i64 0, ptr %best_idx, align 8, !dbg !97
    #dbg_declare(ptr %best_idx, !91, !DIExpression(), !98)
  %best_pri = alloca i64, align 8, !dbg !99
  %q2 = load ptr, ptr %q, align 8, !dbg !99
  %v.i643 = ptrtoint ptr %q2 to i64, !dbg !99
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !99
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !99
  %entries = load i64, ptr %field5, align 8, !dbg !99
  %idx = call i64 @List.__index(i64 %entries, i64 0), !dbg !99
  %s.ptr6 = inttoptr i64 %idx to ptr, !dbg !99
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !99
  %priority = load i64, ptr %field7, align 8, !dbg !99
  store i64 %priority, ptr %best_pri, align 8, !dbg !99
    #dbg_declare(ptr %best_pri, !92, !DIExpression(), !100)
  %q8 = load ptr, ptr %q, align 8, !dbg !101
  %v.i649 = ptrtoint ptr %q8 to i64, !dbg !101
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !101
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !101
  %entries12 = load i64, ptr %field11, align 8, !dbg !101
  %call = call i64 @List.len(i64 %entries12), !dbg !101
  %i = alloca i64, align 8, !dbg !101
  store i64 1, ptr %i, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.cond:                                         ; preds = %for.inc, %merge
  %i13 = load i64, ptr %i, align 8, !dbg !101
  %cmp = icmp slt i64 %i13, %call, !dbg !101
  br i1 %cmp, label %for.body, label %for.end, !dbg !101

for.body:                                         ; preds = %for.cond
  %q14 = load ptr, ptr %q, align 8, !dbg !102
  %v.i6415 = ptrtoint ptr %q14 to i64, !dbg !102
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !102
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !102
  %entries18 = load i64, ptr %field17, align 8, !dbg !102
  %i19 = load i64, ptr %i, align 8, !dbg !102
  %idx20 = call i64 @List.__index(i64 %entries18, i64 %i19), !dbg !102
  %s.ptr21 = inttoptr i64 %idx20 to ptr, !dbg !102
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !102
  %priority23 = load i64, ptr %field22, align 8, !dbg !102
  %pri = alloca i64, align 8, !dbg !102
  store i64 %priority23, ptr %pri, align 8, !dbg !102
    #dbg_declare(ptr %pri, !93, !DIExpression(), !103)
  %best_pri24 = load i64, ptr %best_pri, align 8, !dbg !102
  %gt = icmp sgt i64 %priority23, %best_pri24, !dbg !102
  %gt.i64 = zext i1 %gt to i64, !dbg !102
  %cond25 = trunc i64 %gt.i64 to i1, !dbg !102
  br i1 %cond25, label %then26, label %else27, !dbg !102

for.inc:                                          ; preds = %merge28
  %i.cur = load i64, ptr %i, align 8, !dbg !104
  %i.next = add i64 %i.cur, 1, !dbg !104
  store i64 %i.next, ptr %i, align 8, !dbg !104
  br label %for.cond, !dbg !104

for.end:                                          ; preds = %for.cond
  %q30 = load ptr, ptr %q, align 8, !dbg !105
  %v.i6431 = ptrtoint ptr %q30 to i64, !dbg !105
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !105
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !105
  %entries34 = load i64, ptr %field33, align 8, !dbg !105
  %best_idx35 = load i64, ptr %best_idx, align 8, !dbg !105
  %idx36 = call i64 @List.__index(i64 %entries34, i64 %best_idx35), !dbg !105
  %s.ptr37 = inttoptr i64 %idx36 to ptr, !dbg !105
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !105
  %value = load i64, ptr %field38, align 8, !dbg !105
  %result = alloca i64, align 8, !dbg !105
  store i64 %value, ptr %result, align 8, !dbg !105
    #dbg_declare(ptr %result, !94, !DIExpression(), !106)
  %new_entries = alloca i64, align 8, !dbg !107
  %call39 = call i64 @List.new(), !dbg !107
  store i64 %call39, ptr %new_entries, align 8, !dbg !107
    #dbg_declare(ptr %new_entries, !95, !DIExpression(), !108)
  %q40 = load ptr, ptr %q, align 8, !dbg !109
  %v.i6441 = ptrtoint ptr %q40 to i64, !dbg !109
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !109
  %field43 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !109
  %entries44 = load i64, ptr %field43, align 8, !dbg !109
  %call45 = call i64 @List.len(i64 %entries44), !dbg !109
  %i46 = alloca i64, align 8, !dbg !109
  store i64 0, ptr %i46, align 8, !dbg !109
  br label %for.cond47, !dbg !109

then26:                                           ; preds = %for.body
  store i64 %priority23, ptr %best_pri, align 8, !dbg !110
  %i29 = load i64, ptr %i, align 8, !dbg !104
  store i64 %i29, ptr %best_idx, align 8, !dbg !104
  br label %merge28, !dbg !104

else27:                                           ; preds = %for.body
  br label %merge28, !dbg !104

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %i29, %then26 ], [ 0, %else27 ], !dbg !104
  br label %for.inc, !dbg !104

for.cond47:                                       ; preds = %for.inc49, %for.end
  %i51 = load i64, ptr %i46, align 8, !dbg !109
  %cmp52 = icmp slt i64 %i51, %call45, !dbg !109
  br i1 %cmp52, label %for.body48, label %for.end50, !dbg !109

for.body48:                                       ; preds = %for.cond47
  %i53 = load i64, ptr %i46, align 8, !dbg !109
  %best_idx54 = load i64, ptr %best_idx, align 8, !dbg !109
  %ne = icmp ne i64 %i53, %best_idx54, !dbg !109
  %ne.i64 = zext i1 %ne to i64, !dbg !109
  %cond55 = trunc i64 %ne.i64 to i1, !dbg !109
  br i1 %cond55, label %then56, label %else57, !dbg !109

for.inc49:                                        ; preds = %merge58
  %i.cur69 = load i64, ptr %i46, align 8, !dbg !109
  %i.next70 = add i64 %i.cur69, 1, !dbg !109
  store i64 %i.next70, ptr %i46, align 8, !dbg !109
  br label %for.cond47, !dbg !109

for.end50:                                        ; preds = %for.cond47
  %new_entries71 = load i64, ptr %new_entries, align 8, !dbg !111
  %q72 = load ptr, ptr %q, align 8, !dbg !111
  %v.i6473 = ptrtoint ptr %q72 to i64, !dbg !111
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !111
  %field75 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !111
  store i64 %new_entries71, ptr %field75, align 8, !dbg !111
  %q76 = load ptr, ptr %q, align 8, !dbg !112
  %v.i6477 = ptrtoint ptr %q76 to i64, !dbg !112
  %s.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !112
  %field79 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr78, i32 0, i32 1, !dbg !112
  %count80 = load i64, ptr %field79, align 8, !dbg !112
  %sub = sub i64 %count80, 1, !dbg !112
  %q81 = load ptr, ptr %q, align 8, !dbg !112
  %v.i6482 = ptrtoint ptr %q81 to i64, !dbg !112
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !112
  %field84 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !112
  store i64 %sub, ptr %field84, align 8, !dbg !112
  %ret.ptr = inttoptr i64 %value to ptr, !dbg !113
  ret ptr %ret.ptr, !dbg !113

then56:                                           ; preds = %for.body48
  %new_entries59 = load i64, ptr %new_entries, align 8, !dbg !109
  %q60 = load ptr, ptr %q, align 8, !dbg !109
  %v.i6461 = ptrtoint ptr %q60 to i64, !dbg !109
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !109
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !109
  %entries64 = load i64, ptr %field63, align 8, !dbg !109
  %i65 = load i64, ptr %i46, align 8, !dbg !109
  %idx66 = call i64 @List.__index(i64 %entries64, i64 %i65), !dbg !109
  %call67 = call i64 @List.push(i64 %new_entries59, i64 %idx66), !dbg !109
  br label %merge58, !dbg !109

else57:                                           ; preds = %for.body48
  br label %merge58, !dbg !109

merge58:                                          ; preds = %else57, %then56
  %ifval68 = phi i64 [ %call67, %then56 ], [ 0, %else57 ], !dbg !109
  br label %for.inc49, !dbg !109
}

define i64 @coll_queue_count(ptr %0) !dbg !114 {
entry:
  %q = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %q, align 8, !dbg !113
  %q1 = load ptr, ptr %q, align 8, !dbg !115
  %v.i64 = ptrtoint ptr %q1 to i64, !dbg !115
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !115
  %count = load i64, ptr %field, align 8, !dbg !115
  ret i64 %count, !dbg !115
}

define ptr @coll_ring_create(i64 %0) !dbg !116 {
entry:
  %capacity = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %capacity, align 8, !dbg !115
  %cap = alloca i64, align 8, !dbg !120
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !120
  store i64 %capacity1, ptr %cap, align 8, !dbg !120
    #dbg_declare(ptr %cap, !118, !DIExpression(), !121)
  %cap2 = load i64, ptr %cap, align 8, !dbg !120
  %lt = icmp slt i64 %cap2, 1, !dbg !120
  %lt.i64 = zext i1 %lt to i64, !dbg !120
  %cond = trunc i64 %lt.i64 to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  store i64 1, ptr %cap, align 8, !dbg !122
  br label %merge, !dbg !122

else:                                             ; preds = %entry
  br label %merge, !dbg !122

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !122
  %items = alloca i64, align 8, !dbg !123
  %call = call i64 @List.new(), !dbg !123
  store i64 %call, ptr %items, align 8, !dbg !123
    #dbg_declare(ptr %items, !119, !DIExpression(), !124)
  %cap3 = load i64, ptr %cap, align 8, !dbg !125
  %i = alloca i64, align 8, !dbg !125
  store i64 0, ptr %i, align 8, !dbg !125
  br label %for.cond, !dbg !125

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !125
  %cmp = icmp slt i64 %i4, %cap3, !dbg !125
  br i1 %cmp, label %for.body, label %for.end, !dbg !125

for.body:                                         ; preds = %for.cond
  %items5 = load i64, ptr %items, align 8, !dbg !125
  %call6 = call i64 @List.push(i64 %items5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !125
  br label %for.inc, !dbg !125

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !125
  %i.next = add i64 %i.cur, 1, !dbg !125
  store i64 %i.next, ptr %i, align 8, !dbg !125
  br label %for.cond, !dbg !125

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !126
  %items7 = load i64, ptr %items, align 8, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !126
  store i64 %items7, ptr %field, align 8, !dbg !126
  %cap8 = load i64, ptr %cap, align 8, !dbg !126
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !126
  store i64 %cap8, ptr %field9, align 8, !dbg !126
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !126
  store i64 0, ptr %field10, align 8, !dbg !126
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !126
  store i64 0, ptr %field11, align 8, !dbg !126
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !126
  store i64 0, ptr %field12, align 8, !dbg !126
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !126
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !126
  ret ptr %ret.ptr, !dbg !126
}

define i1 @coll_ring_full(ptr %0) !dbg !127 {
entry:
  %rb = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %rb, align 8, !dbg !126
  %rb1 = load ptr, ptr %rb, align 8, !dbg !128
  %v.i64 = ptrtoint ptr %rb1 to i64, !dbg !128
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !128
  %count = load i64, ptr %field, align 8, !dbg !128
  %rb2 = load ptr, ptr %rb, align 8, !dbg !128
  %v.i643 = ptrtoint ptr %rb2 to i64, !dbg !128
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !128
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !128
  %capacity = load i64, ptr %field5, align 8, !dbg !128
  %eq = icmp eq i64 %count, %capacity, !dbg !128
  %eq.i64 = zext i1 %eq to i64, !dbg !128
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !128
  ret i1 %r.i1, !dbg !128
}

define i64 @coll_ring_count(ptr %0) !dbg !129 {
entry:
  %rb = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %rb, align 8, !dbg !128
  %rb1 = load ptr, ptr %rb, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %rb1 to i64, !dbg !130
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !130
  %count = load i64, ptr %field, align 8, !dbg !130
  ret i64 %count, !dbg !130
}

define i1 @coll_ring_push(ptr %0, ptr %1) !dbg !131 {
entry:
  %rb = alloca ptr, align 8, !dbg !130
  store ptr %0, ptr %rb, align 8, !dbg !130
  %item = alloca ptr, align 8, !dbg !130
  store ptr %1, ptr %item, align 8, !dbg !130
  %rb1 = load ptr, ptr %rb, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %rb1 to i64, !dbg !130
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !130
  %count = load i64, ptr %field, align 8, !dbg !130
  %rb2 = load ptr, ptr %rb, align 8, !dbg !130
  %v.i643 = ptrtoint ptr %rb2 to i64, !dbg !130
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !130
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !130
  %capacity = load i64, ptr %field5, align 8, !dbg !130
  %eq = icmp eq i64 %count, %capacity, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %entry
  ret i1 false, !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %new_items = alloca i64, align 8, !dbg !135
  %call = call i64 @List.new(), !dbg !135
  store i64 %call, ptr %new_items, align 8, !dbg !135
    #dbg_declare(ptr %new_items, !133, !DIExpression(), !136)
  %rb6 = load ptr, ptr %rb, align 8, !dbg !137
  %v.i647 = ptrtoint ptr %rb6 to i64, !dbg !137
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !137
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !137
  %capacity10 = load i64, ptr %field9, align 8, !dbg !137
  %i = alloca i64, align 8, !dbg !137
  store i64 0, ptr %i, align 8, !dbg !137
  br label %for.cond, !dbg !137

for.cond:                                         ; preds = %for.inc, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !137
  %cmp = icmp slt i64 %i11, %capacity10, !dbg !137
  br i1 %cmp, label %for.body, label %for.end, !dbg !137

for.body:                                         ; preds = %for.cond
  %i12 = load i64, ptr %i, align 8, !dbg !137
  %rb13 = load ptr, ptr %rb, align 8, !dbg !137
  %v.i6414 = ptrtoint ptr %rb13 to i64, !dbg !137
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !137
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !137
  %tail = load i64, ptr %field16, align 8, !dbg !137
  %eq17 = icmp eq i64 %i12, %tail, !dbg !137
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !137
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !137
  br i1 %cond19, label %then20, label %else21, !dbg !137

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %i, align 8, !dbg !137
  %i.next = add i64 %i.cur, 1, !dbg !137
  store i64 %i.next, ptr %i, align 8, !dbg !137
  br label %for.cond, !dbg !137

for.end:                                          ; preds = %for.cond
  %new_items34 = load i64, ptr %new_items, align 8, !dbg !138
  %rb35 = load ptr, ptr %rb, align 8, !dbg !138
  %v.i6436 = ptrtoint ptr %rb35 to i64, !dbg !138
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !138
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !138
  store i64 %new_items34, ptr %field38, align 8, !dbg !138
  %rb39 = load ptr, ptr %rb, align 8, !dbg !139
  %v.i6440 = ptrtoint ptr %rb39 to i64, !dbg !139
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !139
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !139
  %tail43 = load i64, ptr %field42, align 8, !dbg !139
  %add = add i64 %tail43, 1, !dbg !139
  %rb44 = load ptr, ptr %rb, align 8, !dbg !139
  %v.i6445 = ptrtoint ptr %rb44 to i64, !dbg !139
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !139
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 1, !dbg !139
  %capacity48 = load i64, ptr %field47, align 8, !dbg !139
  %rem = srem i64 %add, %capacity48, !dbg !139
  %rb49 = load ptr, ptr %rb, align 8, !dbg !139
  %v.i6450 = ptrtoint ptr %rb49 to i64, !dbg !139
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !139
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !139
  store i64 %rem, ptr %field52, align 8, !dbg !139
  %rb53 = load ptr, ptr %rb, align 8, !dbg !140
  %v.i6454 = ptrtoint ptr %rb53 to i64, !dbg !140
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !140
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 4, !dbg !140
  %count57 = load i64, ptr %field56, align 8, !dbg !140
  %add58 = add i64 %count57, 1, !dbg !140
  %rb59 = load ptr, ptr %rb, align 8, !dbg !140
  %v.i6460 = ptrtoint ptr %rb59 to i64, !dbg !140
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !140
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 4, !dbg !140
  store i64 %add58, ptr %field62, align 8, !dbg !140
  ret i1 true, !dbg !141

then20:                                           ; preds = %for.body
  %new_items23 = load i64, ptr %new_items, align 8, !dbg !137
  %item24 = load ptr, ptr %item, align 8, !dbg !137
  %v.i6425 = ptrtoint ptr %item24 to i64, !dbg !137
  %call26 = call i64 @List.push(i64 %new_items23, i64 %v.i6425), !dbg !137
  br label %merge22, !dbg !137

else21:                                           ; preds = %for.body
  %new_items27 = load i64, ptr %new_items, align 8, !dbg !137
  %rb28 = load ptr, ptr %rb, align 8, !dbg !137
  %v.i6429 = ptrtoint ptr %rb28 to i64, !dbg !137
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !137
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !137
  %items = load i64, ptr %field31, align 8, !dbg !137
  %i32 = load i64, ptr %i, align 8, !dbg !137
  %idx = call i64 @List.__index(i64 %items, i64 %i32), !dbg !137
  %call33 = call i64 @List.push(i64 %new_items27, i64 %idx), !dbg !137
  br label %merge22, !dbg !137

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %call26, %then20 ], [ %call33, %else21 ], !dbg !137
  br label %for.inc, !dbg !137
}

define ptr @coll_ring_pop(ptr %0) !dbg !142 {
entry:
  %rb = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %rb, align 8, !dbg !141
  %rb1 = load ptr, ptr %rb, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %rb1 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !141
  %count = load i64, ptr %field, align 8, !dbg !141
  %eq = icmp eq i64 %count, 0, !dbg !141
  %eq.i64 = zext i1 %eq to i64, !dbg !141
  %cond = trunc i64 %eq.i64 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !145

else:                                             ; preds = %entry
  br label %merge, !dbg !145

merge:                                            ; preds = %else
  %rb2 = load ptr, ptr %rb, align 8, !dbg !146
  %v.i643 = ptrtoint ptr %rb2 to i64, !dbg !146
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !146
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !146
  %items = load i64, ptr %field5, align 8, !dbg !146
  %rb6 = load ptr, ptr %rb, align 8, !dbg !146
  %v.i647 = ptrtoint ptr %rb6 to i64, !dbg !146
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !146
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !146
  %head = load i64, ptr %field9, align 8, !dbg !146
  %idx = call i64 @List.__index(i64 %items, i64 %head), !dbg !146
  %result = alloca i64, align 8, !dbg !146
  store i64 %idx, ptr %result, align 8, !dbg !146
    #dbg_declare(ptr %result, !144, !DIExpression(), !147)
  %rb10 = load ptr, ptr %rb, align 8, !dbg !148
  %v.i6411 = ptrtoint ptr %rb10 to i64, !dbg !148
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !148
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !148
  %head14 = load i64, ptr %field13, align 8, !dbg !148
  %add = add i64 %head14, 1, !dbg !148
  %rb15 = load ptr, ptr %rb, align 8, !dbg !148
  %v.i6416 = ptrtoint ptr %rb15 to i64, !dbg !148
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !148
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !148
  %capacity = load i64, ptr %field18, align 8, !dbg !148
  %rem = srem i64 %add, %capacity, !dbg !148
  %rb19 = load ptr, ptr %rb, align 8, !dbg !148
  %v.i6420 = ptrtoint ptr %rb19 to i64, !dbg !148
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !148
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !148
  store i64 %rem, ptr %field22, align 8, !dbg !148
  %rb23 = load ptr, ptr %rb, align 8, !dbg !149
  %v.i6424 = ptrtoint ptr %rb23 to i64, !dbg !149
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !149
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !149
  %count27 = load i64, ptr %field26, align 8, !dbg !149
  %sub = sub i64 %count27, 1, !dbg !149
  %rb28 = load ptr, ptr %rb, align 8, !dbg !149
  %v.i6429 = ptrtoint ptr %rb28 to i64, !dbg !149
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !149
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !149
  store i64 %sub, ptr %field31, align 8, !dbg !149
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !150
  ret ptr %ret.ptr, !dbg !150
}

define ptr @coll_stats_create() !dbg !151 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !152
  store i64 0, ptr %field, align 8, !dbg !152
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !152
  store i64 0, ptr %field1, align 8, !dbg !152
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !152
  store i64 0, ptr %field2, align 8, !dbg !152
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !152
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !152
  ret ptr %ret.ptr, !dbg !152
}

define ptr @coll_format_stats_text(ptr %0) !dbg !153 {
entry:
  %stats = alloca ptr, align 8, !dbg !152
  store ptr %0, ptr %stats, align 8, !dbg !152
  %stats1 = load ptr, ptr %stats, align 8, !dbg !154
  %field = call i64 @CollectionStats.__field_get_total_collections(ptr %stats1), !dbg !154
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !154
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !154
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !154
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !154
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !154
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !154
  %stats4 = load ptr, ptr %stats, align 8, !dbg !154
  %field5 = call i64 @CollectionStats.__field_get_total_elements(ptr %stats4), !dbg !154
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !154
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !154
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !154
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !154
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !154
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !154
  %stats12 = load ptr, ptr %stats, align 8, !dbg !154
  %field13 = call i64 @CollectionStats.__field_get_total_bytes(ptr %stats12), !dbg !154
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !154
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !154
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !154
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !154
  %ret.ptr = inttoptr i64 %concat.i6417 to ptr, !dbg !154
  ret ptr %ret.ptr, !dbg !154
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/collections.vl", directory: ".")
!2 = distinct !DISubprogram(name: "coll_simple_hash", linkageName: "coll_simple_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "h", scope: !2, file: !1, line: 55, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "c", scope: !2, file: !1, line: 57, type: !7)
!9 = !DILocation(line: 55, column: 5, scope: !2)
!10 = !DILocation(line: 55, scope: !2)
!11 = !DILocation(line: 56, column: 5, scope: !2)
!12 = !DILocation(line: 57, column: 9, scope: !2)
!13 = !DILocation(line: 57, scope: !2)
!14 = !DILocation(line: 58, column: 11, scope: !2)
!15 = !DILocation(line: 61, column: 11, scope: !2)
!16 = !DILocation(line: 63, column: 5, scope: !2)
!17 = distinct !DISubprogram(name: "coll_default_config", linkageName: "coll_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 71, column: 5, scope: !17)
!19 = distinct !DISubprogram(name: "coll_set_create", linkageName: "coll_set_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 83, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "coll_set_find_index", linkageName: "coll_set_find_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23}
!23 = !DILocalVariable(name: "entry", scope: !21, file: !1, line: 91, type: !7)
!24 = !DILocation(line: 90, column: 5, scope: !21)
!25 = !DILocation(line: 91, column: 9, scope: !21)
!26 = !DILocation(line: 91, scope: !21)
!27 = !DILocation(line: 93, column: 13, scope: !21)
!28 = !DILocation(line: 96, column: 5, scope: !21)
!29 = distinct !DISubprogram(name: "coll_set_has", linkageName: "coll_set_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "idx", scope: !29, file: !1, line: 100, type: !7)
!32 = !DILocation(line: 100, column: 5, scope: !29)
!33 = !DILocation(line: 100, scope: !29)
!34 = !DILocation(line: 102, column: 9, scope: !29)
!35 = !DILocation(line: 104, column: 5, scope: !29)
!36 = distinct !DISubprogram(name: "coll_set_add", linkageName: "coll_set_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "h", scope: !36, file: !1, line: 111, type: !7)
!39 = !DILocalVariable(name: "entry", scope: !36, file: !1, line: 112, type: !7)
!40 = !DILocation(line: 109, column: 9, scope: !36)
!41 = !DILocation(line: 111, column: 5, scope: !36)
!42 = !DILocation(line: 111, scope: !36)
!43 = !DILocation(line: 112, column: 5, scope: !36)
!44 = !DILocation(line: 112, scope: !36)
!45 = !DILocation(line: 117, column: 15, scope: !36)
!46 = !DILocation(line: 118, column: 5, scope: !36)
!47 = distinct !DISubprogram(name: "coll_set_remove", linkageName: "coll_set_remove", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51}
!49 = !DILocalVariable(name: "idx", scope: !47, file: !1, line: 122, type: !7)
!50 = !DILocalVariable(name: "new_entries", scope: !47, file: !1, line: 127, type: !7)
!51 = !DILocalVariable(name: "i64_idx", scope: !47, file: !1, line: 129, type: !7)
!52 = !DILocation(line: 122, column: 5, scope: !47)
!53 = !DILocation(line: 122, scope: !47)
!54 = !DILocation(line: 124, column: 9, scope: !47)
!55 = !DILocation(line: 127, column: 5, scope: !47)
!56 = !DILocation(line: 127, scope: !47)
!57 = !DILocation(line: 128, column: 5, scope: !47)
!58 = !DILocation(line: 129, column: 9, scope: !47)
!59 = !DILocation(line: 129, scope: !47)
!60 = !DILocation(line: 134, column: 17, scope: !47)
!61 = !DILocation(line: 135, column: 15, scope: !47)
!62 = !DILocation(line: 136, column: 5, scope: !47)
!63 = distinct !DISubprogram(name: "coll_set_count", linkageName: "coll_set_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 140, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "coll_queue_create", linkageName: "coll_queue_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 148, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "coll_queue_push", linkageName: "coll_queue_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69}
!69 = !DILocalVariable(name: "entry", scope: !67, file: !1, line: 155, type: !7)
!70 = !DILocation(line: 155, column: 5, scope: !67)
!71 = !DILocation(line: 155, scope: !67)
!72 = !DILocation(line: 160, column: 13, scope: !67)
!73 = distinct !DISubprogram(name: "coll_queue_peek", linkageName: "coll_queue_peek", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76, !77}
!75 = !DILocalVariable(name: "best_idx", scope: !73, file: !1, line: 167, type: !7)
!76 = !DILocalVariable(name: "best_pri", scope: !73, file: !1, line: 168, type: !7)
!77 = !DILocalVariable(name: "pri", scope: !73, file: !1, line: 170, type: !7)
!78 = !DILocation(line: 165, column: 9, scope: !73)
!79 = !DILocation(line: 167, column: 5, scope: !73)
!80 = !DILocation(line: 167, scope: !73)
!81 = !DILocation(line: 168, column: 5, scope: !73)
!82 = !DILocation(line: 168, scope: !73)
!83 = !DILocation(line: 169, column: 5, scope: !73)
!84 = !DILocation(line: 170, column: 9, scope: !73)
!85 = !DILocation(line: 170, scope: !73)
!86 = !DILocation(line: 173, column: 22, scope: !73)
!87 = !DILocation(line: 176, column: 5, scope: !73)
!88 = !DILocation(line: 172, column: 22, scope: !73)
!89 = distinct !DISubprogram(name: "coll_queue_pop", linkageName: "coll_queue_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91, !92, !93, !94, !95}
!91 = !DILocalVariable(name: "best_idx", scope: !89, file: !1, line: 184, type: !7)
!92 = !DILocalVariable(name: "best_pri", scope: !89, file: !1, line: 185, type: !7)
!93 = !DILocalVariable(name: "pri", scope: !89, file: !1, line: 187, type: !7)
!94 = !DILocalVariable(name: "result", scope: !89, file: !1, line: 193, type: !7)
!95 = !DILocalVariable(name: "new_entries", scope: !89, file: !1, line: 195, type: !7)
!96 = !DILocation(line: 181, column: 9, scope: !89)
!97 = !DILocation(line: 184, column: 5, scope: !89)
!98 = !DILocation(line: 184, scope: !89)
!99 = !DILocation(line: 185, column: 5, scope: !89)
!100 = !DILocation(line: 185, scope: !89)
!101 = !DILocation(line: 186, column: 5, scope: !89)
!102 = !DILocation(line: 187, column: 9, scope: !89)
!103 = !DILocation(line: 187, scope: !89)
!104 = !DILocation(line: 190, column: 22, scope: !89)
!105 = !DILocation(line: 193, column: 5, scope: !89)
!106 = !DILocation(line: 193, scope: !89)
!107 = !DILocation(line: 195, column: 5, scope: !89)
!108 = !DILocation(line: 195, scope: !89)
!109 = !DILocation(line: 196, column: 5, scope: !89)
!110 = !DILocation(line: 189, column: 22, scope: !89)
!111 = !DILocation(line: 201, column: 15, scope: !89)
!112 = !DILocation(line: 202, column: 13, scope: !89)
!113 = !DILocation(line: 203, column: 5, scope: !89)
!114 = distinct !DISubprogram(name: "coll_queue_count", linkageName: "coll_queue_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 207, column: 5, scope: !114)
!116 = distinct !DISubprogram(name: "coll_ring_create", linkageName: "coll_ring_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119}
!118 = !DILocalVariable(name: "cap", scope: !116, file: !1, line: 215, type: !7)
!119 = !DILocalVariable(name: "items", scope: !116, file: !1, line: 217, type: !7)
!120 = !DILocation(line: 215, column: 5, scope: !116)
!121 = !DILocation(line: 215, scope: !116)
!122 = !DILocation(line: 216, column: 22, scope: !116)
!123 = !DILocation(line: 217, column: 5, scope: !116)
!124 = !DILocation(line: 217, scope: !116)
!125 = !DILocation(line: 218, column: 5, scope: !116)
!126 = !DILocation(line: 221, column: 5, scope: !116)
!127 = distinct !DISubprogram(name: "coll_ring_full", linkageName: "coll_ring_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = !DILocation(line: 231, column: 5, scope: !127)
!129 = distinct !DISubprogram(name: "coll_ring_count", linkageName: "coll_ring_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 235, column: 5, scope: !129)
!131 = distinct !DISubprogram(name: "coll_ring_push", linkageName: "coll_ring_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133}
!133 = !DILocalVariable(name: "new_items", scope: !131, file: !1, line: 243, type: !7)
!134 = !DILocation(line: 240, column: 9, scope: !131)
!135 = !DILocation(line: 243, column: 5, scope: !131)
!136 = !DILocation(line: 243, scope: !131)
!137 = !DILocation(line: 244, column: 5, scope: !131)
!138 = !DILocation(line: 251, column: 14, scope: !131)
!139 = !DILocation(line: 252, column: 13, scope: !131)
!140 = !DILocation(line: 253, column: 14, scope: !131)
!141 = !DILocation(line: 254, column: 5, scope: !131)
!142 = distinct !DISubprogram(name: "coll_ring_pop", linkageName: "coll_ring_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144}
!144 = !DILocalVariable(name: "result", scope: !142, file: !1, line: 261, type: !7)
!145 = !DILocation(line: 259, column: 9, scope: !142)
!146 = !DILocation(line: 261, column: 5, scope: !142)
!147 = !DILocation(line: 261, scope: !142)
!148 = !DILocation(line: 262, column: 13, scope: !142)
!149 = !DILocation(line: 263, column: 14, scope: !142)
!150 = !DILocation(line: 264, column: 5, scope: !142)
!151 = distinct !DISubprogram(name: "coll_stats_create", linkageName: "coll_stats_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 272, column: 5, scope: !151)
!153 = distinct !DISubprogram(name: "coll_format_stats_text", linkageName: "coll_format_stats_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 280, column: 5, scope: !153)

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

declare i64 @println(i64)

define i64 @CollectionConfig.__field_get_default_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %default_capacity = load i64, ptr %f.ptr, align 8
  ret i64 %default_capacity
}

define i64 @CollectionConfig.__field_set_default_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionConfig.__field_get_growth_factor(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %growth_factor = load i64, ptr %f.ptr, align 8
  ret i64 %growth_factor
}

define i64 @CollectionConfig.__field_set_growth_factor(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionConfig.__field_get_max_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %max_capacity = load i64, ptr %f.ptr, align 8
  ret i64 %max_capacity
}

define i64 @CollectionConfig.__field_set_max_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SetEntry.__field_get_key(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %key = load i64, ptr %f.ptr, align 8
  ret i64 %key
}

define i64 @SetEntry.__field_set_key(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SetEntry.__field_get_hash_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %hash_value = load i64, ptr %f.ptr, align 8
  ret i64 %hash_value
}

define i64 @SetEntry.__field_set_hash_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringSet.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @StringSet.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringSet.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @StringSet.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @QueueEntry.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @QueueEntry.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @QueueEntry.__field_get_priority(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %priority = load i64, ptr %f.ptr, align 8
  ret i64 %priority
}

define i64 @QueueEntry.__field_set_priority(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PriorityQueue.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @PriorityQueue.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PriorityQueue.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @PriorityQueue.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_items(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %items = load i64, ptr %f.ptr, align 8
  ret i64 %items
}

define i64 @RingBuffer.__field_set_items(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %capacity = load i64, ptr %f.ptr, align 8
  ret i64 %capacity
}

define i64 @RingBuffer.__field_set_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_head(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %head = load i64, ptr %f.ptr, align 8
  ret i64 %head
}

define i64 @RingBuffer.__field_set_head(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_tail(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %tail = load i64, ptr %f.ptr, align 8
  ret i64 %tail
}

define i64 @RingBuffer.__field_set_tail(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RingBuffer.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @RingBuffer.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionStats.__field_get_total_collections(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %total_collections = load i64, ptr %f.ptr, align 8
  ret i64 %total_collections
}

define i64 @CollectionStats.__field_set_total_collections(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionStats.__field_get_total_elements(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %total_elements = load i64, ptr %f.ptr, align 8
  ret i64 %total_elements
}

define i64 @CollectionStats.__field_set_total_elements(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CollectionStats.__field_get_total_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %total_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %total_bytes
}

define i64 @CollectionStats.__field_set_total_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @coll_simple_hash(i64 %0) !dbg !2 {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 8
  %h = alloca i64, align 8, !dbg !9
  store i64 5381, ptr %h, align 8, !dbg !9, !tbaa !10
    #dbg_declare(ptr %h, !6, !DIExpression(), !14)
  %s1 = load i64, ptr %s, align 8, !dbg !15, !tbaa !10
  %call = call i64 @len(i64 %s1), !dbg !15
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15
  br label %for.cond, !dbg !15

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !15
  %cmp = icmp slt i64 %i2, %call, !dbg !15
  br i1 %cmp, label %for.body, label %for.end, !dbg !15

for.body:                                         ; preds = %for.cond
  %s3 = load i64, ptr %s, align 8, !dbg !16, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !16, !tbaa !10
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !16
  %c = alloca i64, align 8, !dbg !16
  store i64 %chr, ptr %c, align 8, !dbg !16
    #dbg_declare(ptr %c, !8, !DIExpression(), !17)
  %h5 = load i64, ptr %h, align 8, !dbg !18, !tbaa !10
  %mul = mul i64 %h5, 33, !dbg !18
  %add = add i64 %mul, %chr, !dbg !18
  store i64 %add, ptr %h, align 8, !dbg !18, !tbaa !10
  br label %for.inc, !dbg !18

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !18
  %i.next = add i64 %i.cur, 1, !dbg !18
  store i64 %i.next, ptr %i, align 8, !dbg !18
  br label %for.cond, !dbg !18

for.end:                                          ; preds = %for.cond
  %h6 = load i64, ptr %h, align 8, !dbg !18, !tbaa !10
  %lt = icmp slt i64 %h6, 0, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %for.end
  %h7 = load i64, ptr %h, align 8, !dbg !19, !tbaa !10
  %sub = sub i64 0, %h7, !dbg !19
  store i64 %sub, ptr %h, align 8, !dbg !19, !tbaa !10
  br label %merge, !dbg !19

else:                                             ; preds = %for.end
  br label %merge, !dbg !19

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !19
  %h8 = load i64, ptr %h, align 8, !dbg !20, !tbaa !10
  ret i64 %h8, !dbg !20
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @coll_default_config() !dbg !21 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 16, ptr %field, align 8, !dbg !22
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 2, ptr %field1, align 8, !dbg !22
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 1048576, ptr %field2, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  ret i64 %struct.i64, !dbg !22
}

declare noalias ptr @malloc(i32)

define i64 @coll_set_create() !dbg !23 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %call = call i64 @List.new(), !dbg !24
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %call, ptr %field, align 8, !dbg !24
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 0, ptr %field1, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  ret i64 %struct.i64, !dbg !24
}

declare i64 @List.new()

define internal i64 @coll_set_find_index(i64 %0, i64 %1) !dbg !25 {
entry:
  %set = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %set, align 8, !dbg !24
  %key = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %key, align 8, !dbg !24
  %set1 = load i64, ptr %set, align 8, !dbg !28, !tbaa !10
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !28
  %entries = load i64, ptr %field, align 8, !dbg !28
  %call = call i64 @List.len(i64 %entries), !dbg !28
  %i = alloca i64, align 8, !dbg !28
  store i64 0, ptr %i, align 8, !dbg !28
  br label %for.cond, !dbg !28

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !28
  %cmp = icmp slt i64 %i2, %call, !dbg !28
  br i1 %cmp, label %for.body, label %for.end, !dbg !28

for.body:                                         ; preds = %for.cond
  %set3 = load i64, ptr %set, align 8, !dbg !29, !tbaa !10
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !29
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !29
  %entries6 = load i64, ptr %field5, align 8, !dbg !29
  %i7 = load i64, ptr %i, align 8, !dbg !29, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %entries6, i64 %i7), !dbg !29
  %entry8 = alloca i64, align 8, !dbg !29
  store i64 %tget, ptr %entry8, align 8, !dbg !29
    #dbg_declare(ptr %entry8, !27, !DIExpression(), !30)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !29
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !29
  %key11 = load i64, ptr %field10, align 8, !dbg !29
  %key12 = load i64, ptr %key, align 8, !dbg !29, !tbaa !10
  %streq = call i64 @str_eq(i64 %key11, i64 %key12), !dbg !29
  %cond = trunc i64 %streq to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !31
  %i.next = add i64 %i.cur, 1, !dbg !31
  store i64 %i.next, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !32

then:                                             ; preds = %for.body
  %i13 = load i64, ptr %i, align 8, !dbg !31, !tbaa !10
  ret i64 %i13, !dbg !31

else:                                             ; preds = %for.body
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  br label %for.inc, !dbg !31
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @coll_set_has(i64 %0, i64 %1) !dbg !33 {
entry:
  %set = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %set, align 8, !dbg !32
  %key = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %key, align 8, !dbg !32
  %set1 = load i64, ptr %set, align 8, !dbg !36, !tbaa !10
  %key2 = load i64, ptr %key, align 8, !dbg !36, !tbaa !10
  %call = call i64 @coll_set_find_index(i64 %set1, i64 %key2), !dbg !36
  %idx = alloca i64, align 8, !dbg !36
  store i64 %call, ptr %idx, align 8, !dbg !36
    #dbg_declare(ptr %idx, !35, !DIExpression(), !37)
  %ge = icmp sge i64 %call, 0, !dbg !36
  %ge.i64 = zext i1 %ge to i64, !dbg !36
  %cond = trunc i64 %ge.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i64 1, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  ret i64 0, !dbg !39
}

define i64 @coll_set_add(i64 %0, i64 %1) !dbg !40 {
entry:
  %set = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %set, align 8, !dbg !39
  %key = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %key, align 8, !dbg !39
  %set1 = load i64, ptr %set, align 8, !dbg !39, !tbaa !10
  %key2 = load i64, ptr %key, align 8, !dbg !39, !tbaa !10
  %call = call i64 @coll_set_has(i64 %set1, i64 %key2), !dbg !39
  %cond = trunc i64 %call to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 0, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %key3 = load i64, ptr %key, align 8, !dbg !45, !tbaa !10
  %call4 = call i64 @coll_simple_hash(i64 %key3), !dbg !45
  %h = alloca i64, align 8, !dbg !45
  store i64 %call4, ptr %h, align 8, !dbg !45
    #dbg_declare(ptr %h, !42, !DIExpression(), !46)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %key5 = load i64, ptr %key, align 8, !dbg !47, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %key5, ptr %field, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %call4, ptr %field6, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  %entry7 = alloca i64, align 8, !dbg !47
  store i64 %struct.i64, ptr %entry7, align 8, !dbg !47
    #dbg_declare(ptr %entry7, !43, !DIExpression(), !48)
  %set8 = load i64, ptr %set, align 8, !dbg !47, !tbaa !10
  %s.ptr = inttoptr i64 %set8 to ptr, !dbg !47
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %entries = load i64, ptr %field9, align 8, !dbg !47
  %call10 = call i64 @List.push(i64 %entries, i64 %struct.i64), !dbg !47
  %set11 = load i64, ptr %set, align 8, !dbg !49, !tbaa !10
  %s.ptr12 = inttoptr i64 %set11 to ptr, !dbg !49
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !49
  %count = load i64, ptr %field13, align 8, !dbg !49
  %add = add i64 %count, 1, !dbg !49
  %set14 = load i64, ptr %set, align 8, !dbg !49, !tbaa !10
  %s.ptr15 = inttoptr i64 %set14 to ptr, !dbg !49
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !49
  store i64 %add, ptr %field16, align 8, !dbg !49
  ret i64 1, !dbg !50
}

declare i64 @List.push(i64, i64)

define i64 @coll_set_remove(i64 %0, i64 %1) !dbg !51 {
entry:
  %set = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %set, align 8, !dbg !50
  %key = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %key, align 8, !dbg !50
  %set1 = load i64, ptr %set, align 8, !dbg !56, !tbaa !10
  %key2 = load i64, ptr %key, align 8, !dbg !56, !tbaa !10
  %call = call i64 @coll_set_find_index(i64 %set1, i64 %key2), !dbg !56
  %idx = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %idx, align 8, !dbg !56
    #dbg_declare(ptr %idx, !53, !DIExpression(), !57)
  %lt = icmp slt i64 %call, 0, !dbg !56
  %lt.i64 = zext i1 %lt to i64, !dbg !56
  %cond = trunc i64 %lt.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i64 0, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %new_entries = alloca i64, align 8, !dbg !59
  %call3 = call i64 @List.new(), !dbg !59
  store i64 %call3, ptr %new_entries, align 8, !dbg !59, !tbaa !10
    #dbg_declare(ptr %new_entries, !54, !DIExpression(), !60)
  %set4 = load i64, ptr %set, align 8, !dbg !61, !tbaa !10
  %s.ptr = inttoptr i64 %set4 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %entries = load i64, ptr %field, align 8, !dbg !61
  %call5 = call i64 @List.len(i64 %entries), !dbg !61
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
  br label %for.cond, !dbg !61

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !61
  %cmp = icmp slt i64 %i6, %call5, !dbg !61
  br i1 %cmp, label %for.body, label %for.end, !dbg !61

for.body:                                         ; preds = %for.cond
  %i64_idx = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %i64_idx, align 8, !dbg !62
    #dbg_declare(ptr %i64_idx, !55, !DIExpression(), !63)
  %i7 = load i64, ptr %i, align 8, !dbg !62, !tbaa !10
  %ne = icmp ne i64 %i7, %call, !dbg !62
  %ne.i64 = zext i1 %ne to i64, !dbg !62
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !62
  br i1 %cond8, label %then9, label %else10, !dbg !62

for.inc:                                          ; preds = %merge11
  %i.cur = load i64, ptr %i, align 8, !dbg !62
  %i.next = add i64 %i.cur, 1, !dbg !62
  store i64 %i.next, ptr %i, align 8, !dbg !62
  br label %for.cond, !dbg !62

for.end:                                          ; preds = %for.cond
  %new_entries19 = load i64, ptr %new_entries, align 8, !dbg !64, !tbaa !10
  %set20 = load i64, ptr %set, align 8, !dbg !64, !tbaa !10
  %s.ptr21 = inttoptr i64 %set20 to ptr, !dbg !64
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !64
  store i64 %new_entries19, ptr %field22, align 8, !dbg !64
  %set23 = load i64, ptr %set, align 8, !dbg !65, !tbaa !10
  %s.ptr24 = inttoptr i64 %set23 to ptr, !dbg !65
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !65
  %count = load i64, ptr %field25, align 8, !dbg !65
  %sub = sub i64 %count, 1, !dbg !65
  %set26 = load i64, ptr %set, align 8, !dbg !65, !tbaa !10
  %s.ptr27 = inttoptr i64 %set26 to ptr, !dbg !65
  %field28 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !65
  store i64 %sub, ptr %field28, align 8, !dbg !65
  ret i64 1, !dbg !66

then9:                                            ; preds = %for.body
  %new_entries12 = load i64, ptr %new_entries, align 8, !dbg !62, !tbaa !10
  %set13 = load i64, ptr %set, align 8, !dbg !62, !tbaa !10
  %s.ptr14 = inttoptr i64 %set13 to ptr, !dbg !62
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !62
  %entries16 = load i64, ptr %field15, align 8, !dbg !62
  %i17 = load i64, ptr %i, align 8, !dbg !62, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %entries16, i64 %i17), !dbg !62
  %call18 = call i64 @List.push(i64 %new_entries12, i64 %tget), !dbg !62
  br label %merge11, !dbg !62

else10:                                           ; preds = %for.body
  br label %merge11, !dbg !62

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %call18, %then9 ], [ 0, %else10 ], !dbg !62
  br label %for.inc, !dbg !62
}

define i64 @coll_set_count(i64 %0) !dbg !67 {
entry:
  %set = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %set, align 8, !dbg !66
  %set1 = load i64, ptr %set, align 8, !dbg !68, !tbaa !10
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  %count = load i64, ptr %field, align 8, !dbg !68
  ret i64 %count, !dbg !68
}

define i64 @coll_queue_create() !dbg !69 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %call = call i64 @List.new(), !dbg !70
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %call, ptr %field, align 8, !dbg !70
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 0, ptr %field1, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  ret i64 %struct.i64, !dbg !70
}

define i64 @coll_queue_push(i64 %0, i64 %1, i64 %2) !dbg !71 {
entry:
  %q = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %q, align 8, !dbg !70
  %value = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %value, align 8, !dbg !70
  %priority = alloca i64, align 8, !dbg !70
  store i64 %2, ptr %priority, align 8, !dbg !70
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %value1 = load i64, ptr %value, align 8, !dbg !74, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !74
  store i64 %value1, ptr %field, align 8, !dbg !74
  %priority2 = load i64, ptr %priority, align 8, !dbg !74, !tbaa !10
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !74
  store i64 %priority2, ptr %field3, align 8, !dbg !74
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !74
  %entry4 = alloca i64, align 8, !dbg !74
  store i64 %struct.i64, ptr %entry4, align 8, !dbg !74
    #dbg_declare(ptr %entry4, !73, !DIExpression(), !75)
  %q5 = load i64, ptr %q, align 8, !dbg !74, !tbaa !10
  %s.ptr = inttoptr i64 %q5 to ptr, !dbg !74
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !74
  %entries = load i64, ptr %field6, align 8, !dbg !74
  %call = call i64 @List.push(i64 %entries, i64 %struct.i64), !dbg !74
  %q7 = load i64, ptr %q, align 8, !dbg !76, !tbaa !10
  %s.ptr8 = inttoptr i64 %q7 to ptr, !dbg !76
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !76
  %count = load i64, ptr %field9, align 8, !dbg !76
  %add = add i64 %count, 1, !dbg !76
  %q10 = load i64, ptr %q, align 8, !dbg !76, !tbaa !10
  %s.ptr11 = inttoptr i64 %q10 to ptr, !dbg !76
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !76
  store i64 %add, ptr %field12, align 8, !dbg !76
  ret i64 %add, !dbg !76
}

define i64 @coll_queue_peek(i64 %0) !dbg !77 {
entry:
  %q = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %q, align 8, !dbg !76
  %q1 = load i64, ptr %q, align 8, !dbg !76, !tbaa !10
  %s.ptr = inttoptr i64 %q1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !76
  %count = load i64, ptr %field, align 8, !dbg !76
  %eq = icmp eq i64 %count, 0, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %cond = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %best_idx = alloca i64, align 8, !dbg !83
  store i64 0, ptr %best_idx, align 8, !dbg !83, !tbaa !10
    #dbg_declare(ptr %best_idx, !79, !DIExpression(), !84)
  %best_pri = alloca i64, align 8, !dbg !85
  %q2 = load i64, ptr %q, align 8, !dbg !85, !tbaa !10
  %s.ptr3 = inttoptr i64 %q2 to ptr, !dbg !85
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !85
  %entries = load i64, ptr %field4, align 8, !dbg !85
  %tget = call i64 @__typed_list_get_8(i64 %entries, i64 0), !dbg !85
  %s.ptr5 = inttoptr i64 %tget to ptr, !dbg !85
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !85
  %priority = load i64, ptr %field6, align 8, !dbg !85
  store i64 %priority, ptr %best_pri, align 8, !dbg !85, !tbaa !10
    #dbg_declare(ptr %best_pri, !80, !DIExpression(), !86)
  %q7 = load i64, ptr %q, align 8, !dbg !87, !tbaa !10
  %s.ptr8 = inttoptr i64 %q7 to ptr, !dbg !87
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !87
  %entries10 = load i64, ptr %field9, align 8, !dbg !87
  %call = call i64 @List.len(i64 %entries10), !dbg !87
  %i = alloca i64, align 8, !dbg !87
  store i64 1, ptr %i, align 8, !dbg !87
  br label %for.cond, !dbg !87

for.cond:                                         ; preds = %for.inc, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !87
  %cmp = icmp slt i64 %i11, %call, !dbg !87
  br i1 %cmp, label %for.body, label %for.end, !dbg !87

for.body:                                         ; preds = %for.cond
  %q12 = load i64, ptr %q, align 8, !dbg !88, !tbaa !10
  %s.ptr13 = inttoptr i64 %q12 to ptr, !dbg !88
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !88
  %entries15 = load i64, ptr %field14, align 8, !dbg !88
  %i16 = load i64, ptr %i, align 8, !dbg !88, !tbaa !10
  %tget17 = call i64 @__typed_list_get_8(i64 %entries15, i64 %i16), !dbg !88
  %s.ptr18 = inttoptr i64 %tget17 to ptr, !dbg !88
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !88
  %priority20 = load i64, ptr %field19, align 8, !dbg !88
  %pri = alloca i64, align 8, !dbg !88
  store i64 %priority20, ptr %pri, align 8, !dbg !88
    #dbg_declare(ptr %pri, !81, !DIExpression(), !89)
  %best_pri21 = load i64, ptr %best_pri, align 8, !dbg !88, !tbaa !10
  %gt = icmp sgt i64 %priority20, %best_pri21, !dbg !88
  %gt.i64 = zext i1 %gt to i64, !dbg !88
  %cond22 = trunc i64 %gt.i64 to i1, !dbg !88
  br i1 %cond22, label %then23, label %else24, !dbg !88

for.inc:                                          ; preds = %merge25
  %i.cur = load i64, ptr %i, align 8, !dbg !90
  %i.next = add i64 %i.cur, 1, !dbg !90
  store i64 %i.next, ptr %i, align 8, !dbg !90
  br label %for.cond, !dbg !90

for.end:                                          ; preds = %for.cond
  %q27 = load i64, ptr %q, align 8, !dbg !91, !tbaa !10
  %s.ptr28 = inttoptr i64 %q27 to ptr, !dbg !91
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !91
  %entries30 = load i64, ptr %field29, align 8, !dbg !91
  %best_idx31 = load i64, ptr %best_idx, align 8, !dbg !91, !tbaa !10
  %tget32 = call i64 @__typed_list_get_8(i64 %entries30, i64 %best_idx31), !dbg !91
  %s.ptr33 = inttoptr i64 %tget32 to ptr, !dbg !91
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !91
  %value = load i64, ptr %field34, align 8, !dbg !91
  ret i64 %value, !dbg !91

then23:                                           ; preds = %for.body
  store i64 %priority20, ptr %best_pri, align 8, !dbg !92, !tbaa !10
  %i26 = load i64, ptr %i, align 8, !dbg !90, !tbaa !10
  store i64 %i26, ptr %best_idx, align 8, !dbg !90, !tbaa !10
  br label %merge25, !dbg !90

else24:                                           ; preds = %for.body
  br label %merge25, !dbg !90

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %i26, %then23 ], [ 0, %else24 ], !dbg !90
  br label %for.inc, !dbg !90
}

define i64 @coll_queue_pop(i64 %0) !dbg !93 {
entry:
  %q = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %q, align 8, !dbg !91
  %q1 = load i64, ptr %q, align 8, !dbg !91, !tbaa !10
  %s.ptr = inttoptr i64 %q1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  %count = load i64, ptr %field, align 8, !dbg !91
  %eq = icmp eq i64 %count, 0, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %cond = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %best_idx = alloca i64, align 8, !dbg !101
  store i64 0, ptr %best_idx, align 8, !dbg !101, !tbaa !10
    #dbg_declare(ptr %best_idx, !95, !DIExpression(), !102)
  %best_pri = alloca i64, align 8, !dbg !103
  %q2 = load i64, ptr %q, align 8, !dbg !103, !tbaa !10
  %s.ptr3 = inttoptr i64 %q2 to ptr, !dbg !103
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !103
  %entries = load i64, ptr %field4, align 8, !dbg !103
  %tget = call i64 @__typed_list_get_8(i64 %entries, i64 0), !dbg !103
  %s.ptr5 = inttoptr i64 %tget to ptr, !dbg !103
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !103
  %priority = load i64, ptr %field6, align 8, !dbg !103
  store i64 %priority, ptr %best_pri, align 8, !dbg !103, !tbaa !10
    #dbg_declare(ptr %best_pri, !96, !DIExpression(), !104)
  %q7 = load i64, ptr %q, align 8, !dbg !105, !tbaa !10
  %s.ptr8 = inttoptr i64 %q7 to ptr, !dbg !105
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !105
  %entries10 = load i64, ptr %field9, align 8, !dbg !105
  %call = call i64 @List.len(i64 %entries10), !dbg !105
  %i = alloca i64, align 8, !dbg !105
  store i64 1, ptr %i, align 8, !dbg !105
  br label %for.cond, !dbg !105

for.cond:                                         ; preds = %for.inc, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !105
  %cmp = icmp slt i64 %i11, %call, !dbg !105
  br i1 %cmp, label %for.body, label %for.end, !dbg !105

for.body:                                         ; preds = %for.cond
  %q12 = load i64, ptr %q, align 8, !dbg !106, !tbaa !10
  %s.ptr13 = inttoptr i64 %q12 to ptr, !dbg !106
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !106
  %entries15 = load i64, ptr %field14, align 8, !dbg !106
  %i16 = load i64, ptr %i, align 8, !dbg !106, !tbaa !10
  %tget17 = call i64 @__typed_list_get_8(i64 %entries15, i64 %i16), !dbg !106
  %s.ptr18 = inttoptr i64 %tget17 to ptr, !dbg !106
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !106
  %priority20 = load i64, ptr %field19, align 8, !dbg !106
  %pri = alloca i64, align 8, !dbg !106
  store i64 %priority20, ptr %pri, align 8, !dbg !106
    #dbg_declare(ptr %pri, !97, !DIExpression(), !107)
  %best_pri21 = load i64, ptr %best_pri, align 8, !dbg !106, !tbaa !10
  %gt = icmp sgt i64 %priority20, %best_pri21, !dbg !106
  %gt.i64 = zext i1 %gt to i64, !dbg !106
  %cond22 = trunc i64 %gt.i64 to i1, !dbg !106
  br i1 %cond22, label %then23, label %else24, !dbg !106

for.inc:                                          ; preds = %merge25
  %i.cur = load i64, ptr %i, align 8, !dbg !108
  %i.next = add i64 %i.cur, 1, !dbg !108
  store i64 %i.next, ptr %i, align 8, !dbg !108
  br label %for.cond, !dbg !108

for.end:                                          ; preds = %for.cond
  %q27 = load i64, ptr %q, align 8, !dbg !109, !tbaa !10
  %s.ptr28 = inttoptr i64 %q27 to ptr, !dbg !109
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !109
  %entries30 = load i64, ptr %field29, align 8, !dbg !109
  %best_idx31 = load i64, ptr %best_idx, align 8, !dbg !109, !tbaa !10
  %tget32 = call i64 @__typed_list_get_8(i64 %entries30, i64 %best_idx31), !dbg !109
  %s.ptr33 = inttoptr i64 %tget32 to ptr, !dbg !109
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !109
  %value = load i64, ptr %field34, align 8, !dbg !109
  %result = alloca i64, align 8, !dbg !109
  store i64 %value, ptr %result, align 8, !dbg !109
    #dbg_declare(ptr %result, !98, !DIExpression(), !110)
  %new_entries = alloca i64, align 8, !dbg !111
  %call35 = call i64 @List.new(), !dbg !111
  store i64 %call35, ptr %new_entries, align 8, !dbg !111, !tbaa !10
    #dbg_declare(ptr %new_entries, !99, !DIExpression(), !112)
  %q36 = load i64, ptr %q, align 8, !dbg !113, !tbaa !10
  %s.ptr37 = inttoptr i64 %q36 to ptr, !dbg !113
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !113
  %entries39 = load i64, ptr %field38, align 8, !dbg !113
  %call40 = call i64 @List.len(i64 %entries39), !dbg !113
  %i41 = alloca i64, align 8, !dbg !113
  store i64 0, ptr %i41, align 8, !dbg !113
  br label %for.cond42, !dbg !113

then23:                                           ; preds = %for.body
  store i64 %priority20, ptr %best_pri, align 8, !dbg !114, !tbaa !10
  %i26 = load i64, ptr %i, align 8, !dbg !108, !tbaa !10
  store i64 %i26, ptr %best_idx, align 8, !dbg !108, !tbaa !10
  br label %merge25, !dbg !108

else24:                                           ; preds = %for.body
  br label %merge25, !dbg !108

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %i26, %then23 ], [ 0, %else24 ], !dbg !108
  br label %for.inc, !dbg !108

for.cond42:                                       ; preds = %for.inc44, %for.end
  %i46 = load i64, ptr %i41, align 8, !dbg !113
  %cmp47 = icmp slt i64 %i46, %call40, !dbg !113
  br i1 %cmp47, label %for.body43, label %for.end45, !dbg !113

for.body43:                                       ; preds = %for.cond42
  %i48 = load i64, ptr %i41, align 8, !dbg !113, !tbaa !10
  %best_idx49 = load i64, ptr %best_idx, align 8, !dbg !113, !tbaa !10
  %ne = icmp ne i64 %i48, %best_idx49, !dbg !113
  %ne.i64 = zext i1 %ne to i64, !dbg !113
  %cond50 = trunc i64 %ne.i64 to i1, !dbg !113
  br i1 %cond50, label %then51, label %else52, !dbg !113

for.inc44:                                        ; preds = %merge53
  %i.cur63 = load i64, ptr %i41, align 8, !dbg !113
  %i.next64 = add i64 %i.cur63, 1, !dbg !113
  store i64 %i.next64, ptr %i41, align 8, !dbg !113
  br label %for.cond42, !dbg !113

for.end45:                                        ; preds = %for.cond42
  %new_entries65 = load i64, ptr %new_entries, align 8, !dbg !115, !tbaa !10
  %q66 = load i64, ptr %q, align 8, !dbg !115, !tbaa !10
  %s.ptr67 = inttoptr i64 %q66 to ptr, !dbg !115
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !115
  store i64 %new_entries65, ptr %field68, align 8, !dbg !115
  %q69 = load i64, ptr %q, align 8, !dbg !116, !tbaa !10
  %s.ptr70 = inttoptr i64 %q69 to ptr, !dbg !116
  %field71 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr70, i32 0, i32 1, !dbg !116
  %count72 = load i64, ptr %field71, align 8, !dbg !116
  %sub = sub i64 %count72, 1, !dbg !116
  %q73 = load i64, ptr %q, align 8, !dbg !116, !tbaa !10
  %s.ptr74 = inttoptr i64 %q73 to ptr, !dbg !116
  %field75 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !116
  store i64 %sub, ptr %field75, align 8, !dbg !116
  ret i64 %value, !dbg !117

then51:                                           ; preds = %for.body43
  %new_entries54 = load i64, ptr %new_entries, align 8, !dbg !113, !tbaa !10
  %q55 = load i64, ptr %q, align 8, !dbg !113, !tbaa !10
  %s.ptr56 = inttoptr i64 %q55 to ptr, !dbg !113
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !113
  %entries58 = load i64, ptr %field57, align 8, !dbg !113
  %i59 = load i64, ptr %i41, align 8, !dbg !113, !tbaa !10
  %tget60 = call i64 @__typed_list_get_8(i64 %entries58, i64 %i59), !dbg !113
  %call61 = call i64 @List.push(i64 %new_entries54, i64 %tget60), !dbg !113
  br label %merge53, !dbg !113

else52:                                           ; preds = %for.body43
  br label %merge53, !dbg !113

merge53:                                          ; preds = %else52, %then51
  %ifval62 = phi i64 [ %call61, %then51 ], [ 0, %else52 ], !dbg !113
  br label %for.inc44, !dbg !113
}

define i64 @coll_queue_count(i64 %0) !dbg !118 {
entry:
  %q = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %q, align 8, !dbg !117
  %q1 = load i64, ptr %q, align 8, !dbg !119, !tbaa !10
  %s.ptr = inttoptr i64 %q1 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !119
  %count = load i64, ptr %field, align 8, !dbg !119
  ret i64 %count, !dbg !119
}

define i64 @coll_ring_create(i64 %0) !dbg !120 {
entry:
  %capacity = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %capacity, align 8, !dbg !119
  %cap = alloca i64, align 8, !dbg !124
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !124, !tbaa !10
  store i64 %capacity1, ptr %cap, align 8, !dbg !124, !tbaa !10
    #dbg_declare(ptr %cap, !122, !DIExpression(), !125)
  %cap2 = load i64, ptr %cap, align 8, !dbg !124, !tbaa !10
  %lt = icmp slt i64 %cap2, 1, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  store i64 1, ptr %cap, align 8, !dbg !126, !tbaa !10
  br label %merge, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !126
  %items = alloca i64, align 8, !dbg !127
  %call = call i64 @List.new(), !dbg !127
  store i64 %call, ptr %items, align 8, !dbg !127, !tbaa !10
    #dbg_declare(ptr %items, !123, !DIExpression(), !128)
  %cap3 = load i64, ptr %cap, align 8, !dbg !129, !tbaa !10
  %i = alloca i64, align 8, !dbg !129
  store i64 0, ptr %i, align 8, !dbg !129
  br label %for.cond, !dbg !129

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !129
  %cmp = icmp slt i64 %i4, %cap3, !dbg !129
  br i1 %cmp, label %for.body, label %for.end, !dbg !129

for.body:                                         ; preds = %for.cond
  %items5 = load i64, ptr %items, align 8, !dbg !129, !tbaa !10
  %call6 = call i64 @List.push(i64 %items5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !129
  br label %for.inc, !dbg !129

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !129
  %i.next = add i64 %i.cur, 1, !dbg !129
  store i64 %i.next, ptr %i, align 8, !dbg !129
  br label %for.cond, !dbg !129

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !130
  %items7 = load i64, ptr %items, align 8, !dbg !130, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !130
  store i64 %items7, ptr %field, align 8, !dbg !130
  %cap8 = load i64, ptr %cap, align 8, !dbg !130, !tbaa !10
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !130
  store i64 %cap8, ptr %field9, align 8, !dbg !130
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !130
  store i64 0, ptr %field10, align 8, !dbg !130
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !130
  store i64 0, ptr %field11, align 8, !dbg !130
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !130
  store i64 0, ptr %field12, align 8, !dbg !130
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !130
  ret i64 %struct.i64, !dbg !130
}

define i64 @coll_ring_full(i64 %0) !dbg !131 {
entry:
  %rb = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %rb, align 8, !dbg !130
  %rb1 = load i64, ptr %rb, align 8, !dbg !132, !tbaa !10
  %s.ptr = inttoptr i64 %rb1 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !132
  %count = load i64, ptr %field, align 8, !dbg !132
  %rb2 = load i64, ptr %rb, align 8, !dbg !132, !tbaa !10
  %s.ptr3 = inttoptr i64 %rb2 to ptr, !dbg !132
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !132
  %capacity = load i64, ptr %field4, align 8, !dbg !132
  %eq = icmp eq i64 %count, %capacity, !dbg !132
  %eq.i64 = zext i1 %eq to i64, !dbg !132
  ret i64 %eq.i64, !dbg !132
}

define i64 @coll_ring_count(i64 %0) !dbg !133 {
entry:
  %rb = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %rb, align 8, !dbg !132
  %rb1 = load i64, ptr %rb, align 8, !dbg !134, !tbaa !10
  %s.ptr = inttoptr i64 %rb1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !134
  %count = load i64, ptr %field, align 8, !dbg !134
  ret i64 %count, !dbg !134
}

define i64 @coll_ring_push(i64 %0, i64 %1) !dbg !135 {
entry:
  %rb = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %rb, align 8, !dbg !134
  %item = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %item, align 8, !dbg !134
  %rb1 = load i64, ptr %rb, align 8, !dbg !134, !tbaa !10
  %s.ptr = inttoptr i64 %rb1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !134
  %count = load i64, ptr %field, align 8, !dbg !134
  %rb2 = load i64, ptr %rb, align 8, !dbg !134, !tbaa !10
  %s.ptr3 = inttoptr i64 %rb2 to ptr, !dbg !134
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !134
  %capacity = load i64, ptr %field4, align 8, !dbg !134
  %eq = icmp eq i64 %count, %capacity, !dbg !134
  %eq.i64 = zext i1 %eq to i64, !dbg !134
  %cond = trunc i64 %eq.i64 to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  ret i64 0, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %new_items = alloca i64, align 8, !dbg !139
  %call = call i64 @List.new(), !dbg !139
  store i64 %call, ptr %new_items, align 8, !dbg !139, !tbaa !10
    #dbg_declare(ptr %new_items, !137, !DIExpression(), !140)
  %rb5 = load i64, ptr %rb, align 8, !dbg !141, !tbaa !10
  %s.ptr6 = inttoptr i64 %rb5 to ptr, !dbg !141
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !141
  %capacity8 = load i64, ptr %field7, align 8, !dbg !141
  %i = alloca i64, align 8, !dbg !141
  store i64 0, ptr %i, align 8, !dbg !141
  br label %for.cond, !dbg !141

for.cond:                                         ; preds = %for.inc, %merge
  %i9 = load i64, ptr %i, align 8, !dbg !141
  %cmp = icmp slt i64 %i9, %capacity8, !dbg !141
  br i1 %cmp, label %for.body, label %for.end, !dbg !141

for.body:                                         ; preds = %for.cond
  %i10 = load i64, ptr %i, align 8, !dbg !141, !tbaa !10
  %rb11 = load i64, ptr %rb, align 8, !dbg !141, !tbaa !10
  %s.ptr12 = inttoptr i64 %rb11 to ptr, !dbg !141
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !141
  %tail = load i64, ptr %field13, align 8, !dbg !141
  %eq14 = icmp eq i64 %i10, %tail, !dbg !141
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !141
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !141
  br i1 %cond16, label %then17, label %else18, !dbg !141

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %i, align 8, !dbg !141
  %i.next = add i64 %i.cur, 1, !dbg !141
  store i64 %i.next, ptr %i, align 8, !dbg !141
  br label %for.cond, !dbg !141

for.end:                                          ; preds = %for.cond
  %new_items29 = load i64, ptr %new_items, align 8, !dbg !142, !tbaa !10
  %rb30 = load i64, ptr %rb, align 8, !dbg !142, !tbaa !10
  %s.ptr31 = inttoptr i64 %rb30 to ptr, !dbg !142
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !142
  store i64 %new_items29, ptr %field32, align 8, !dbg !142
  %rb33 = load i64, ptr %rb, align 8, !dbg !143, !tbaa !10
  %s.ptr34 = inttoptr i64 %rb33 to ptr, !dbg !143
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !143
  %tail36 = load i64, ptr %field35, align 8, !dbg !143
  %add = add i64 %tail36, 1, !dbg !143
  %rb37 = load i64, ptr %rb, align 8, !dbg !143, !tbaa !10
  %s.ptr38 = inttoptr i64 %rb37 to ptr, !dbg !143
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !143
  %capacity40 = load i64, ptr %field39, align 8, !dbg !143
  %rem = srem i64 %add, %capacity40, !dbg !143
  %rb41 = load i64, ptr %rb, align 8, !dbg !143, !tbaa !10
  %s.ptr42 = inttoptr i64 %rb41 to ptr, !dbg !143
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !143
  store i64 %rem, ptr %field43, align 8, !dbg !143
  %rb44 = load i64, ptr %rb, align 8, !dbg !144, !tbaa !10
  %s.ptr45 = inttoptr i64 %rb44 to ptr, !dbg !144
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 4, !dbg !144
  %count47 = load i64, ptr %field46, align 8, !dbg !144
  %add48 = add i64 %count47, 1, !dbg !144
  %rb49 = load i64, ptr %rb, align 8, !dbg !144, !tbaa !10
  %s.ptr50 = inttoptr i64 %rb49 to ptr, !dbg !144
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 4, !dbg !144
  store i64 %add48, ptr %field51, align 8, !dbg !144
  ret i64 1, !dbg !145

then17:                                           ; preds = %for.body
  %new_items20 = load i64, ptr %new_items, align 8, !dbg !141, !tbaa !10
  %item21 = load i64, ptr %item, align 8, !dbg !141, !tbaa !10
  %call22 = call i64 @List.push(i64 %new_items20, i64 %item21), !dbg !141
  br label %merge19, !dbg !141

else18:                                           ; preds = %for.body
  %new_items23 = load i64, ptr %new_items, align 8, !dbg !141, !tbaa !10
  %rb24 = load i64, ptr %rb, align 8, !dbg !141, !tbaa !10
  %s.ptr25 = inttoptr i64 %rb24 to ptr, !dbg !141
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !141
  %items = load i64, ptr %field26, align 8, !dbg !141
  %i27 = load i64, ptr %i, align 8, !dbg !141, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %items, i64 %i27), !dbg !141
  %call28 = call i64 @List.push(i64 %new_items23, i64 %tget), !dbg !141
  br label %merge19, !dbg !141

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %call22, %then17 ], [ %call28, %else18 ], !dbg !141
  br label %for.inc, !dbg !141
}

define i64 @coll_ring_pop(i64 %0) !dbg !146 {
entry:
  %rb = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %rb, align 8, !dbg !145
  %rb1 = load i64, ptr %rb, align 8, !dbg !145, !tbaa !10
  %s.ptr = inttoptr i64 %rb1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !145
  %count = load i64, ptr %field, align 8, !dbg !145
  %eq = icmp eq i64 %count, 0, !dbg !145
  %eq.i64 = zext i1 %eq to i64, !dbg !145
  %cond = trunc i64 %eq.i64 to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else
  %rb2 = load i64, ptr %rb, align 8, !dbg !150, !tbaa !10
  %s.ptr3 = inttoptr i64 %rb2 to ptr, !dbg !150
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !150
  %items = load i64, ptr %field4, align 8, !dbg !150
  %rb5 = load i64, ptr %rb, align 8, !dbg !150, !tbaa !10
  %s.ptr6 = inttoptr i64 %rb5 to ptr, !dbg !150
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !150
  %head = load i64, ptr %field7, align 8, !dbg !150
  %tget = call i64 @__typed_list_get_8(i64 %items, i64 %head), !dbg !150
  %result = alloca i64, align 8, !dbg !150
  store i64 %tget, ptr %result, align 8, !dbg !150
    #dbg_declare(ptr %result, !148, !DIExpression(), !151)
  %rb8 = load i64, ptr %rb, align 8, !dbg !152, !tbaa !10
  %s.ptr9 = inttoptr i64 %rb8 to ptr, !dbg !152
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !152
  %head11 = load i64, ptr %field10, align 8, !dbg !152
  %add = add i64 %head11, 1, !dbg !152
  %rb12 = load i64, ptr %rb, align 8, !dbg !152, !tbaa !10
  %s.ptr13 = inttoptr i64 %rb12 to ptr, !dbg !152
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !152
  %capacity = load i64, ptr %field14, align 8, !dbg !152
  %rem = srem i64 %add, %capacity, !dbg !152
  %rb15 = load i64, ptr %rb, align 8, !dbg !152, !tbaa !10
  %s.ptr16 = inttoptr i64 %rb15 to ptr, !dbg !152
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !152
  store i64 %rem, ptr %field17, align 8, !dbg !152
  %rb18 = load i64, ptr %rb, align 8, !dbg !153, !tbaa !10
  %s.ptr19 = inttoptr i64 %rb18 to ptr, !dbg !153
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !153
  %count21 = load i64, ptr %field20, align 8, !dbg !153
  %sub = sub i64 %count21, 1, !dbg !153
  %rb22 = load i64, ptr %rb, align 8, !dbg !153, !tbaa !10
  %s.ptr23 = inttoptr i64 %rb22 to ptr, !dbg !153
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 4, !dbg !153
  store i64 %sub, ptr %field24, align 8, !dbg !153
  ret i64 %tget, !dbg !154
}

define i64 @coll_stats_create() !dbg !155 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !156
  store i64 0, ptr %field, align 8, !dbg !156
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !156
  store i64 0, ptr %field1, align 8, !dbg !156
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !156
  store i64 0, ptr %field2, align 8, !dbg !156
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !156
  ret i64 %struct.i64, !dbg !156
}

define i64 @coll_format_stats_text(i64 %0) !dbg !157 {
entry:
  %stats = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %stats, align 8, !dbg !156
  %stats1 = load i64, ptr %stats, align 8, !dbg !158, !tbaa !10
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !158
  %total_collections = load i64, ptr %field, align 8, !dbg !158
  %istr = call i64 @__vela_i64_to_string(i64 %total_collections), !dbg !158
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr), !dbg !158
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !158
  %stats3 = load i64, ptr %stats, align 8, !dbg !158, !tbaa !10
  %s.ptr4 = inttoptr i64 %stats3 to ptr, !dbg !158
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !158
  %total_elements = load i64, ptr %field5, align 8, !dbg !158
  %istr6 = call i64 @__vela_i64_to_string(i64 %total_elements), !dbg !158
  %concat7 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr6), !dbg !158
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !158
  %stats9 = load i64, ptr %stats, align 8, !dbg !158, !tbaa !10
  %s.ptr10 = inttoptr i64 %stats9 to ptr, !dbg !158
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !158
  %total_bytes = load i64, ptr %field11, align 8, !dbg !158
  %istr12 = call i64 @__vela_i64_to_string(i64 %total_bytes), !dbg !158
  %concat13 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr12), !dbg !158
  ret i64 %concat13, !dbg !158
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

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
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 55, scope: !2)
!15 = !DILocation(line: 56, column: 5, scope: !2)
!16 = !DILocation(line: 57, column: 9, scope: !2)
!17 = !DILocation(line: 57, scope: !2)
!18 = !DILocation(line: 58, column: 11, scope: !2)
!19 = !DILocation(line: 61, column: 11, scope: !2)
!20 = !DILocation(line: 63, column: 5, scope: !2)
!21 = distinct !DISubprogram(name: "coll_default_config", linkageName: "coll_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 71, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "coll_set_create", linkageName: "coll_set_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 83, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "coll_set_find_index", linkageName: "coll_set_find_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27}
!27 = !DILocalVariable(name: "entry", scope: !25, file: !1, line: 91, type: !7)
!28 = !DILocation(line: 90, column: 5, scope: !25)
!29 = !DILocation(line: 91, column: 9, scope: !25)
!30 = !DILocation(line: 91, scope: !25)
!31 = !DILocation(line: 93, column: 13, scope: !25)
!32 = !DILocation(line: 96, column: 5, scope: !25)
!33 = distinct !DISubprogram(name: "coll_set_has", linkageName: "coll_set_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "idx", scope: !33, file: !1, line: 100, type: !7)
!36 = !DILocation(line: 100, column: 5, scope: !33)
!37 = !DILocation(line: 100, scope: !33)
!38 = !DILocation(line: 102, column: 9, scope: !33)
!39 = !DILocation(line: 104, column: 5, scope: !33)
!40 = distinct !DISubprogram(name: "coll_set_add", linkageName: "coll_set_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43}
!42 = !DILocalVariable(name: "h", scope: !40, file: !1, line: 111, type: !7)
!43 = !DILocalVariable(name: "entry", scope: !40, file: !1, line: 112, type: !7)
!44 = !DILocation(line: 109, column: 9, scope: !40)
!45 = !DILocation(line: 111, column: 5, scope: !40)
!46 = !DILocation(line: 111, scope: !40)
!47 = !DILocation(line: 112, column: 5, scope: !40)
!48 = !DILocation(line: 112, scope: !40)
!49 = !DILocation(line: 117, column: 15, scope: !40)
!50 = !DILocation(line: 118, column: 5, scope: !40)
!51 = distinct !DISubprogram(name: "coll_set_remove", linkageName: "coll_set_remove", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55}
!53 = !DILocalVariable(name: "idx", scope: !51, file: !1, line: 122, type: !7)
!54 = !DILocalVariable(name: "new_entries", scope: !51, file: !1, line: 127, type: !7)
!55 = !DILocalVariable(name: "i64_idx", scope: !51, file: !1, line: 129, type: !7)
!56 = !DILocation(line: 122, column: 5, scope: !51)
!57 = !DILocation(line: 122, scope: !51)
!58 = !DILocation(line: 124, column: 9, scope: !51)
!59 = !DILocation(line: 127, column: 5, scope: !51)
!60 = !DILocation(line: 127, scope: !51)
!61 = !DILocation(line: 128, column: 5, scope: !51)
!62 = !DILocation(line: 129, column: 9, scope: !51)
!63 = !DILocation(line: 129, scope: !51)
!64 = !DILocation(line: 134, column: 17, scope: !51)
!65 = !DILocation(line: 135, column: 15, scope: !51)
!66 = !DILocation(line: 136, column: 5, scope: !51)
!67 = distinct !DISubprogram(name: "coll_set_count", linkageName: "coll_set_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 140, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "coll_queue_create", linkageName: "coll_queue_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 148, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "coll_queue_push", linkageName: "coll_queue_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "entry", scope: !71, file: !1, line: 155, type: !7)
!74 = !DILocation(line: 155, column: 5, scope: !71)
!75 = !DILocation(line: 155, scope: !71)
!76 = !DILocation(line: 160, column: 13, scope: !71)
!77 = distinct !DISubprogram(name: "coll_queue_peek", linkageName: "coll_queue_peek", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81}
!79 = !DILocalVariable(name: "best_idx", scope: !77, file: !1, line: 167, type: !7)
!80 = !DILocalVariable(name: "best_pri", scope: !77, file: !1, line: 168, type: !7)
!81 = !DILocalVariable(name: "pri", scope: !77, file: !1, line: 170, type: !7)
!82 = !DILocation(line: 165, column: 9, scope: !77)
!83 = !DILocation(line: 167, column: 5, scope: !77)
!84 = !DILocation(line: 167, scope: !77)
!85 = !DILocation(line: 168, column: 5, scope: !77)
!86 = !DILocation(line: 168, scope: !77)
!87 = !DILocation(line: 169, column: 5, scope: !77)
!88 = !DILocation(line: 170, column: 9, scope: !77)
!89 = !DILocation(line: 170, scope: !77)
!90 = !DILocation(line: 173, column: 22, scope: !77)
!91 = !DILocation(line: 176, column: 5, scope: !77)
!92 = !DILocation(line: 172, column: 22, scope: !77)
!93 = distinct !DISubprogram(name: "coll_queue_pop", linkageName: "coll_queue_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97, !98, !99}
!95 = !DILocalVariable(name: "best_idx", scope: !93, file: !1, line: 184, type: !7)
!96 = !DILocalVariable(name: "best_pri", scope: !93, file: !1, line: 185, type: !7)
!97 = !DILocalVariable(name: "pri", scope: !93, file: !1, line: 187, type: !7)
!98 = !DILocalVariable(name: "result", scope: !93, file: !1, line: 193, type: !7)
!99 = !DILocalVariable(name: "new_entries", scope: !93, file: !1, line: 195, type: !7)
!100 = !DILocation(line: 181, column: 9, scope: !93)
!101 = !DILocation(line: 184, column: 5, scope: !93)
!102 = !DILocation(line: 184, scope: !93)
!103 = !DILocation(line: 185, column: 5, scope: !93)
!104 = !DILocation(line: 185, scope: !93)
!105 = !DILocation(line: 186, column: 5, scope: !93)
!106 = !DILocation(line: 187, column: 9, scope: !93)
!107 = !DILocation(line: 187, scope: !93)
!108 = !DILocation(line: 190, column: 22, scope: !93)
!109 = !DILocation(line: 193, column: 5, scope: !93)
!110 = !DILocation(line: 193, scope: !93)
!111 = !DILocation(line: 195, column: 5, scope: !93)
!112 = !DILocation(line: 195, scope: !93)
!113 = !DILocation(line: 196, column: 5, scope: !93)
!114 = !DILocation(line: 189, column: 22, scope: !93)
!115 = !DILocation(line: 201, column: 15, scope: !93)
!116 = !DILocation(line: 202, column: 13, scope: !93)
!117 = !DILocation(line: 203, column: 5, scope: !93)
!118 = distinct !DISubprogram(name: "coll_queue_count", linkageName: "coll_queue_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 207, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "coll_ring_create", linkageName: "coll_ring_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123}
!122 = !DILocalVariable(name: "cap", scope: !120, file: !1, line: 215, type: !7)
!123 = !DILocalVariable(name: "items", scope: !120, file: !1, line: 217, type: !7)
!124 = !DILocation(line: 215, column: 5, scope: !120)
!125 = !DILocation(line: 215, scope: !120)
!126 = !DILocation(line: 216, column: 22, scope: !120)
!127 = !DILocation(line: 217, column: 5, scope: !120)
!128 = !DILocation(line: 217, scope: !120)
!129 = !DILocation(line: 218, column: 5, scope: !120)
!130 = !DILocation(line: 221, column: 5, scope: !120)
!131 = distinct !DISubprogram(name: "coll_ring_full", linkageName: "coll_ring_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = !DILocation(line: 231, column: 5, scope: !131)
!133 = distinct !DISubprogram(name: "coll_ring_count", linkageName: "coll_ring_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 235, column: 5, scope: !133)
!135 = distinct !DISubprogram(name: "coll_ring_push", linkageName: "coll_ring_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137}
!137 = !DILocalVariable(name: "new_items", scope: !135, file: !1, line: 243, type: !7)
!138 = !DILocation(line: 240, column: 9, scope: !135)
!139 = !DILocation(line: 243, column: 5, scope: !135)
!140 = !DILocation(line: 243, scope: !135)
!141 = !DILocation(line: 244, column: 5, scope: !135)
!142 = !DILocation(line: 251, column: 14, scope: !135)
!143 = !DILocation(line: 252, column: 13, scope: !135)
!144 = !DILocation(line: 253, column: 14, scope: !135)
!145 = !DILocation(line: 254, column: 5, scope: !135)
!146 = distinct !DISubprogram(name: "coll_ring_pop", linkageName: "coll_ring_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148}
!148 = !DILocalVariable(name: "result", scope: !146, file: !1, line: 261, type: !7)
!149 = !DILocation(line: 259, column: 9, scope: !146)
!150 = !DILocation(line: 261, column: 5, scope: !146)
!151 = !DILocation(line: 261, scope: !146)
!152 = !DILocation(line: 262, column: 13, scope: !146)
!153 = !DILocation(line: 263, column: 14, scope: !146)
!154 = !DILocation(line: 264, column: 5, scope: !146)
!155 = distinct !DISubprogram(name: "coll_stats_create", linkageName: "coll_stats_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 272, column: 5, scope: !155)
!157 = distinct !DISubprogram(name: "coll_format_stats_text", linkageName: "coll_format_stats_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = !DILocation(line: 280, column: 5, scope: !157)

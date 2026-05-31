; ModuleID = 'bootstrap/stage2/src/tools/mod/build_remote_health.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_remote_health.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.4 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" workers down\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"worker-\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.10 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"brt: ERR for unit \00" }>
@.vstr.11 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"failed to read source\00" }>
@.vstr.12 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"failed to write out_ll\00" }>
@.vstr.13 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"brt: connect failed\00" }>
@.vstr.14 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"brt: send failed\00" }>
@.vstr.15 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"peer closed\00" }>
@.vstr.16 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"response read loop bound\00" }>
@.vstr.17 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"brt: bad response for unit\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @ClusterHealth.__field_get_worker_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %worker_count = load i64, ptr %f.ptr, align 8
  ret i64 %worker_count
}

define i64 @ClusterHealth.__field_set_worker_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClusterHealth.__field_get_down(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %down = load i64, ptr %f.ptr, align 8
  ret i64 %down
}

define i64 @ClusterHealth.__field_set_down(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClusterHealth.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @ClusterHealth.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @brh_cat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @brh_cat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %c, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !11
  %c3 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !11
  ret i64 %call4, !dbg !11
}

define internal i64 @brh_list_i64_set(i64 %0, i64 %1, i64 %2) !dbg !12 {
entry:
  %xs = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %xs, align 8, !dbg !11
  %i = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %i, align 8, !dbg !11
  %v = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %v, align 8, !dbg !11
  %out = alloca i64, align 8, !dbg !19
  %call = call i64 @List.new(), !dbg !19
  store i64 %call, ptr %out, align 8, !dbg !19, !tbaa !6
    #dbg_declare(ptr %out, !14, !DIExpression(), !20)
  %k = alloca i64, align 8, !dbg !21
  store i64 0, ptr %k, align 8, !dbg !21, !tbaa !6
    #dbg_declare(ptr %k, !16, !DIExpression(), !22)
  %xs1 = load i64, ptr %xs, align 8, !dbg !23, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %xs1), !dbg !23
  %n = alloca i64, align 8, !dbg !23
  store i64 %tlen, ptr %n, align 8, !dbg !23
    #dbg_declare(ptr %n, !17, !DIExpression(), !24)
  br label %while.cond, !dbg !25

while.cond:                                       ; preds = %merge, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !25, !tbaa !6
  %lt = icmp slt i64 %k2, %tlen, !dbg !25
  %lt.i64 = zext i1 %lt to i64, !dbg !25
  %cond = trunc i64 %lt.i64 to i1, !dbg !25
  br i1 %cond, label %while.body, label %while.end, !dbg !25

while.body:                                       ; preds = %while.cond
  %k3 = load i64, ptr %k, align 8, !dbg !25, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !25, !tbaa !6
  %eq = icmp eq i64 %k3, %i4, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond5, label %then, label %else, !dbg !25

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !26, !tbaa !6
  ret i64 %out14, !dbg !26

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !25, !tbaa !6
  %v7 = load i64, ptr %v, align 8, !dbg !25, !tbaa !6
  %call8 = call i64 @List.push(i64 %out6, i64 %v7), !dbg !25
  br label %merge, !dbg !25

else:                                             ; preds = %while.body
  %xs9 = load i64, ptr %xs, align 8, !dbg !27, !tbaa !6
  %k10 = load i64, ptr %k, align 8, !dbg !27, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %xs9, i64 %k10), !dbg !27
  %cur = alloca i64, align 8, !dbg !27
  store i64 %tget, ptr %cur, align 8, !dbg !27
    #dbg_declare(ptr %cur, !18, !DIExpression(), !28)
  %out11 = load i64, ptr %out, align 8, !dbg !27, !tbaa !6
  %call12 = call i64 @List.push(i64 %out11, i64 %tget), !dbg !27
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call12, %else ], !dbg !27
  %k13 = load i64, ptr %k, align 8, !dbg !29, !tbaa !6
  %add = add i64 %k13, 1, !dbg !29
  store i64 %add, ptr %k, align 8, !dbg !29, !tbaa !6
  br label %while.cond, !dbg !29
}

declare i64 @List.new()

declare i64 @__typed_list_len(i64)

declare i64 @List.push(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @brh_list_str_set(i64 %0, i64 %1, i64 %2) !dbg !30 {
entry:
  %xs = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %xs, align 8, !dbg !26
  %i = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %i, align 8, !dbg !26
  %v = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %v, align 8, !dbg !26
  %out = alloca i64, align 8, !dbg !36
  %call = call i64 @List.new(), !dbg !36
  store i64 %call, ptr %out, align 8, !dbg !36, !tbaa !6
    #dbg_declare(ptr %out, !32, !DIExpression(), !37)
  %k = alloca i64, align 8, !dbg !38
  store i64 0, ptr %k, align 8, !dbg !38, !tbaa !6
    #dbg_declare(ptr %k, !33, !DIExpression(), !39)
  %xs1 = load i64, ptr %xs, align 8, !dbg !40, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %xs1), !dbg !40
  %n = alloca i64, align 8, !dbg !40
  store i64 %tlen, ptr %n, align 8, !dbg !40
    #dbg_declare(ptr %n, !34, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !42, !tbaa !6
  %lt = icmp slt i64 %k2, %tlen, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %k3 = load i64, ptr %k, align 8, !dbg !42, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !42, !tbaa !6
  %eq = icmp eq i64 %k3, %i4, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond5, label %then, label %else, !dbg !42

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !43, !tbaa !6
  ret i64 %out14, !dbg !43

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !42, !tbaa !6
  %v7 = load i64, ptr %v, align 8, !dbg !42, !tbaa !6
  %call8 = call i64 @List.push(i64 %out6, i64 %v7), !dbg !42
  br label %merge, !dbg !42

else:                                             ; preds = %while.body
  %xs9 = load i64, ptr %xs, align 8, !dbg !44, !tbaa !6
  %k10 = load i64, ptr %k, align 8, !dbg !44, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %xs9, i64 %k10), !dbg !44
  %cur = alloca i64, align 8, !dbg !44
  store i64 %tget, ptr %cur, align 8, !dbg !44
    #dbg_declare(ptr %cur, !35, !DIExpression(), !45)
  %out11 = load i64, ptr %out, align 8, !dbg !44, !tbaa !6
  %call12 = call i64 @List.push(i64 %out11, i64 %tget), !dbg !44
  br label %merge, !dbg !44

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call12, %else ], !dbg !44
  %k13 = load i64, ptr %k, align 8, !dbg !46, !tbaa !6
  %add = add i64 %k13, 1, !dbg !46
  store i64 %add, ptr %k, align 8, !dbg !46, !tbaa !6
  br label %while.cond, !dbg !46
}

define i64 @cluster_health_new(i64 %0) !dbg !47 {
entry:
  %wcount = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %wcount, align 8, !dbg !43
  %down = alloca i64, align 8, !dbg !52
  %call = call i64 @List.new(), !dbg !52
  store i64 %call, ptr %down, align 8, !dbg !52, !tbaa !6
    #dbg_declare(ptr %down, !49, !DIExpression(), !53)
  %reason = alloca i64, align 8, !dbg !54
  %call1 = call i64 @List.new(), !dbg !54
  store i64 %call1, ptr %reason, align 8, !dbg !54, !tbaa !6
    #dbg_declare(ptr %reason, !50, !DIExpression(), !55)
  %i = alloca i64, align 8, !dbg !56
  store i64 0, ptr %i, align 8, !dbg !56, !tbaa !6
    #dbg_declare(ptr %i, !51, !DIExpression(), !57)
  br label %while.cond, !dbg !58

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %wcount3 = load i64, ptr %wcount, align 8, !dbg !58, !tbaa !6
  %lt = icmp slt i64 %i2, %wcount3, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond, label %while.body, label %while.end, !dbg !58

while.body:                                       ; preds = %while.cond
  %down4 = load i64, ptr %down, align 8, !dbg !58, !tbaa !6
  %call5 = call i64 @List.push(i64 %down4, i64 0), !dbg !58
  %reason6 = load i64, ptr %reason, align 8, !dbg !58, !tbaa !6
  %call7 = call i64 @List.push(i64 %reason6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !58
  %i8 = load i64, ptr %i, align 8, !dbg !59, !tbaa !6
  %add = add i64 %i8, 1, !dbg !59
  store i64 %add, ptr %i, align 8, !dbg !59, !tbaa !6
  br label %while.cond, !dbg !59

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %wcount9 = load i64, ptr %wcount, align 8, !dbg !60, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %wcount9, ptr %field, align 8, !dbg !60
  %down10 = load i64, ptr %down, align 8, !dbg !60, !tbaa !6
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %down10, ptr %field11, align 8, !dbg !60
  %reason12 = load i64, ptr %reason, align 8, !dbg !60, !tbaa !6
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 %reason12, ptr %field13, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  ret i64 %struct.i64, !dbg !60
}

declare noalias ptr @malloc(i32)

define i64 @cluster_health_worker_count(i64 %0) !dbg !61 {
entry:
  %h = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %h, align 8, !dbg !60
  %h1 = load i64, ptr %h, align 8, !dbg !62, !tbaa !6
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %worker_count = load i64, ptr %field, align 8, !dbg !62
  ret i64 %worker_count, !dbg !62
}

define i64 @cluster_health_is_down(i64 %0, i64 %1) !dbg !63 {
entry:
  %h = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %h, align 8, !dbg !62
  %i = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %i, align 8, !dbg !62
  %i1 = load i64, ptr %i, align 8, !dbg !62, !tbaa !6
  %lt = icmp slt i64 %i1, 0, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i64 0, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %i2 = load i64, ptr %i, align 8, !dbg !66, !tbaa !6
  %h3 = load i64, ptr %h, align 8, !dbg !66, !tbaa !6
  %s.ptr = inttoptr i64 %h3 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %worker_count = load i64, ptr %field, align 8, !dbg !66
  %ge = icmp sge i64 %i2, %worker_count, !dbg !66
  %ge.i64 = zext i1 %ge to i64, !dbg !66
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !66
  br i1 %cond4, label %then5, label %else6, !dbg !66

then5:                                            ; preds = %merge
  ret i64 0, !dbg !67

else6:                                            ; preds = %merge
  br label %merge7, !dbg !67

merge7:                                           ; preds = %else6
  %h8 = load i64, ptr %h, align 8, !dbg !68, !tbaa !6
  %s.ptr9 = inttoptr i64 %h8 to ptr, !dbg !68
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !68
  %down = load i64, ptr %field10, align 8, !dbg !68
  %i11 = load i64, ptr %i, align 8, !dbg !68, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %down, i64 %i11), !dbg !68
  %v = alloca i64, align 8, !dbg !68
  store i64 %tget, ptr %v, align 8, !dbg !68
    #dbg_declare(ptr %v, !65, !DIExpression(), !69)
  %ne = icmp ne i64 %tget, 0, !dbg !70
  %ne.i64 = zext i1 %ne to i64, !dbg !70
  ret i64 %ne.i64, !dbg !70
}

define i64 @cluster_health_reason_at(i64 %0, i64 %1) !dbg !71 {
entry:
  %h = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %h, align 8, !dbg !70
  %i = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %i, align 8, !dbg !70
  %i1 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %lt = icmp slt i64 %i1, 0, !dbg !70
  %lt.i64 = zext i1 %lt to i64, !dbg !70
  %cond = trunc i64 %lt.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %i2 = load i64, ptr %i, align 8, !dbg !74, !tbaa !6
  %h3 = load i64, ptr %h, align 8, !dbg !74, !tbaa !6
  %s.ptr = inttoptr i64 %h3 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !74
  %worker_count = load i64, ptr %field, align 8, !dbg !74
  %ge = icmp sge i64 %i2, %worker_count, !dbg !74
  %ge.i64 = zext i1 %ge to i64, !dbg !74
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !74
  br i1 %cond4, label %then5, label %else6, !dbg !74

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !75

else6:                                            ; preds = %merge
  br label %merge7, !dbg !75

merge7:                                           ; preds = %else6
  %h8 = load i64, ptr %h, align 8, !dbg !76, !tbaa !6
  %s.ptr9 = inttoptr i64 %h8 to ptr, !dbg !76
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !76
  %reason = load i64, ptr %field10, align 8, !dbg !76
  %i11 = load i64, ptr %i, align 8, !dbg !76, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %reason, i64 %i11), !dbg !76
  %r = alloca i64, align 8, !dbg !76
  store i64 %tget, ptr %r, align 8, !dbg !76
    #dbg_declare(ptr %r, !73, !DIExpression(), !77)
  ret i64 %tget, !dbg !78
}

define i64 @cluster_health_down_count(i64 %0) !dbg !79 {
entry:
  %h = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %h, align 8, !dbg !78
  %n = alloca i64, align 8, !dbg !84
  store i64 0, ptr %n, align 8, !dbg !84, !tbaa !6
    #dbg_declare(ptr %n, !81, !DIExpression(), !85)
  %i = alloca i64, align 8, !dbg !86
  store i64 0, ptr %i, align 8, !dbg !86, !tbaa !6
    #dbg_declare(ptr %i, !82, !DIExpression(), !87)
  br label %while.cond, !dbg !88

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !88, !tbaa !6
  %h2 = load i64, ptr %h, align 8, !dbg !88, !tbaa !6
  %s.ptr = inttoptr i64 %h2 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !88
  %worker_count = load i64, ptr %field, align 8, !dbg !88
  %lt = icmp slt i64 %i1, %worker_count, !dbg !88
  %lt.i64 = zext i1 %lt to i64, !dbg !88
  %cond = trunc i64 %lt.i64 to i1, !dbg !88
  br i1 %cond, label %while.body, label %while.end, !dbg !88

while.body:                                       ; preds = %while.cond
  %h3 = load i64, ptr %h, align 8, !dbg !89, !tbaa !6
  %s.ptr4 = inttoptr i64 %h3 to ptr, !dbg !89
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !89
  %down = load i64, ptr %field5, align 8, !dbg !89
  %i6 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %down, i64 %i6), !dbg !89
  %v = alloca i64, align 8, !dbg !89
  store i64 %tget, ptr %v, align 8, !dbg !89
    #dbg_declare(ptr %v, !83, !DIExpression(), !90)
  %ne = icmp ne i64 %tget, 0, !dbg !89
  %ne.i64 = zext i1 %ne to i64, !dbg !89
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !89
  br i1 %cond7, label %then, label %else, !dbg !89

while.end:                                        ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !91, !tbaa !6
  ret i64 %n11, !dbg !91

then:                                             ; preds = %while.body
  %n8 = load i64, ptr %n, align 8, !dbg !92, !tbaa !6
  %add = add i64 %n8, 1, !dbg !92
  store i64 %add, ptr %n, align 8, !dbg !92, !tbaa !6
  br label %merge, !dbg !92

else:                                             ; preds = %while.body
  br label %merge, !dbg !92

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !92
  %i9 = load i64, ptr %i, align 8, !dbg !93, !tbaa !6
  %add10 = add i64 %i9, 1, !dbg !93
  store i64 %add10, ptr %i, align 8, !dbg !93, !tbaa !6
  br label %while.cond, !dbg !93
}

define i64 @cluster_health_first_healthy_from(i64 %0, i64 %1) !dbg !94 {
entry:
  %h = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %h, align 8, !dbg !91
  %start = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %start, align 8, !dbg !91
  %h1 = load i64, ptr %h, align 8, !dbg !91, !tbaa !6
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %worker_count = load i64, ptr %field, align 8, !dbg !91
  %le = icmp sle i64 %worker_count, 0, !dbg !91
  %le.i64 = zext i1 %le to i64, !dbg !91
  %cond = trunc i64 %le.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  ret i64 -1, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %s = alloca i64, align 8, !dbg !101
  %start2 = load i64, ptr %start, align 8, !dbg !101, !tbaa !6
  store i64 %start2, ptr %s, align 8, !dbg !101, !tbaa !6
    #dbg_declare(ptr %s, !96, !DIExpression(), !102)
  %s3 = load i64, ptr %s, align 8, !dbg !101, !tbaa !6
  %lt = icmp slt i64 %s3, 0, !dbg !101
  %lt.i64 = zext i1 %lt to i64, !dbg !101
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !101
  br i1 %cond4, label %then5, label %else6, !dbg !101

then5:                                            ; preds = %merge
  store i64 0, ptr %s, align 8, !dbg !103, !tbaa !6
  br label %merge7, !dbg !103

else6:                                            ; preds = %merge
  br label %merge7, !dbg !103

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ 0, %then5 ], [ 0, %else6 ], !dbg !103
  %k = alloca i64, align 8, !dbg !104
  store i64 0, ptr %k, align 8, !dbg !104, !tbaa !6
    #dbg_declare(ptr %k, !97, !DIExpression(), !105)
  br label %while.cond, !dbg !106

while.cond:                                       ; preds = %merge28, %merge7
  %k8 = load i64, ptr %k, align 8, !dbg !106, !tbaa !6
  %h9 = load i64, ptr %h, align 8, !dbg !106, !tbaa !6
  %s.ptr10 = inttoptr i64 %h9 to ptr, !dbg !106
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !106
  %worker_count12 = load i64, ptr %field11, align 8, !dbg !106
  %lt13 = icmp slt i64 %k8, %worker_count12, !dbg !106
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !106
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !106
  br i1 %cond15, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %s16 = load i64, ptr %s, align 8, !dbg !107, !tbaa !6
  %k17 = load i64, ptr %k, align 8, !dbg !107, !tbaa !6
  %add = add i64 %s16, %k17, !dbg !107
  %h18 = load i64, ptr %h, align 8, !dbg !107, !tbaa !6
  %s.ptr19 = inttoptr i64 %h18 to ptr, !dbg !107
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !107
  %worker_count21 = load i64, ptr %field20, align 8, !dbg !107
  %rem = srem i64 %add, %worker_count21, !dbg !107
  %idx = alloca i64, align 8, !dbg !107
  store i64 %rem, ptr %idx, align 8, !dbg !107
    #dbg_declare(ptr %idx, !98, !DIExpression(), !108)
  %h22 = load i64, ptr %h, align 8, !dbg !109, !tbaa !6
  %s.ptr23 = inttoptr i64 %h22 to ptr, !dbg !109
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !109
  %down = load i64, ptr %field24, align 8, !dbg !109
  %tget = call i64 @__typed_list_get_8(i64 %down, i64 %rem), !dbg !109
  %v = alloca i64, align 8, !dbg !109
  store i64 %tget, ptr %v, align 8, !dbg !109
    #dbg_declare(ptr %v, !99, !DIExpression(), !110)
  %eq = icmp eq i64 %tget, 0, !dbg !109
  %eq.i64 = zext i1 %eq to i64, !dbg !109
  %cond25 = trunc i64 %eq.i64 to i1, !dbg !109
  br i1 %cond25, label %then26, label %else27, !dbg !109

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !111

then26:                                           ; preds = %while.body
  ret i64 %rem, !dbg !112

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !112

merge28:                                          ; preds = %else27
  %k29 = load i64, ptr %k, align 8, !dbg !113, !tbaa !6
  %add30 = add i64 %k29, 1, !dbg !113
  store i64 %add30, ptr %k, align 8, !dbg !113, !tbaa !6
  br label %while.cond, !dbg !113
}

define i64 @cluster_health_mark_down(i64 %0, i64 %1, i64 %2) !dbg !114 {
entry:
  %h = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %h, align 8, !dbg !111
  %i = alloca i64, align 8, !dbg !111
  store i64 %1, ptr %i, align 8, !dbg !111
  %reason = alloca i64, align 8, !dbg !111
  store i64 %2, ptr %reason, align 8, !dbg !111
  %i1 = load i64, ptr %i, align 8, !dbg !111, !tbaa !6
  %lt = icmp slt i64 %i1, 0, !dbg !111
  %lt.i64 = zext i1 %lt to i64, !dbg !111
  %cond = trunc i64 %lt.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  ret i64 0, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %i2 = load i64, ptr %i, align 8, !dbg !117, !tbaa !6
  %h3 = load i64, ptr %h, align 8, !dbg !117, !tbaa !6
  %s.ptr = inttoptr i64 %h3 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !117
  %worker_count = load i64, ptr %field, align 8, !dbg !117
  %ge = icmp sge i64 %i2, %worker_count, !dbg !117
  %ge.i64 = zext i1 %ge to i64, !dbg !117
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !117
  br i1 %cond4, label %then5, label %else6, !dbg !117

then5:                                            ; preds = %merge
  ret i64 0, !dbg !118

else6:                                            ; preds = %merge
  br label %merge7, !dbg !118

merge7:                                           ; preds = %else6
  %h8 = load i64, ptr %h, align 8, !dbg !119, !tbaa !6
  %s.ptr9 = inttoptr i64 %h8 to ptr, !dbg !119
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !119
  %down = load i64, ptr %field10, align 8, !dbg !119
  %i11 = load i64, ptr %i, align 8, !dbg !119, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %down, i64 %i11), !dbg !119
  %cur = alloca i64, align 8, !dbg !119
  store i64 %tget, ptr %cur, align 8, !dbg !119
    #dbg_declare(ptr %cur, !116, !DIExpression(), !120)
  %ne = icmp ne i64 %tget, 0, !dbg !119
  %ne.i64 = zext i1 %ne to i64, !dbg !119
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !119
  br i1 %cond12, label %then13, label %else14, !dbg !119

then13:                                           ; preds = %merge7
  ret i64 0, !dbg !121

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !121

merge15:                                          ; preds = %else14
  %h16 = load i64, ptr %h, align 8, !dbg !122, !tbaa !6
  %s.ptr17 = inttoptr i64 %h16 to ptr, !dbg !122
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !122
  %down19 = load i64, ptr %field18, align 8, !dbg !122
  %i20 = load i64, ptr %i, align 8, !dbg !122, !tbaa !6
  %call = call i64 @brh_list_i64_set(i64 %down19, i64 %i20, i64 1), !dbg !122
  %h21 = load i64, ptr %h, align 8, !dbg !122, !tbaa !6
  %s.ptr22 = inttoptr i64 %h21 to ptr, !dbg !122
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !122
  store i64 %call, ptr %field23, align 8, !dbg !122
  %h24 = load i64, ptr %h, align 8, !dbg !123, !tbaa !6
  %s.ptr25 = inttoptr i64 %h24 to ptr, !dbg !123
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !123
  %reason27 = load i64, ptr %field26, align 8, !dbg !123
  %i28 = load i64, ptr %i, align 8, !dbg !123, !tbaa !6
  %reason29 = load i64, ptr %reason, align 8, !dbg !123, !tbaa !6
  %call30 = call i64 @brh_list_str_set(i64 %reason27, i64 %i28, i64 %reason29), !dbg !123
  %h31 = load i64, ptr %h, align 8, !dbg !123, !tbaa !6
  %s.ptr32 = inttoptr i64 %h31 to ptr, !dbg !123
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !123
  store i64 %call30, ptr %field33, align 8, !dbg !123
  ret i64 %call30, !dbg !123
}

define i64 @cluster_health_format_summary(i64 %0) !dbg !124 {
entry:
  %h = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %h, align 8, !dbg !123
  %h1 = load i64, ptr %h, align 8, !dbg !133, !tbaa !6
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !133
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !133
  %worker_count = load i64, ptr %field, align 8, !dbg !133
  %total = alloca i64, align 8, !dbg !133
  store i64 %worker_count, ptr %total, align 8, !dbg !133
    #dbg_declare(ptr %total, !126, !DIExpression(), !134)
  %h2 = load i64, ptr %h, align 8, !dbg !135, !tbaa !6
  %call = call i64 @cluster_health_down_count(i64 %h2), !dbg !135
  %down_n = alloca i64, align 8, !dbg !135
  store i64 %call, ptr %down_n, align 8, !dbg !135
    #dbg_declare(ptr %down_n, !127, !DIExpression(), !136)
  %s = alloca i64, align 8, !dbg !137
  %call3 = call i64 @__vela_i64_to_string(i64 %call), !dbg !137
  %call4 = call i64 @__vela_i64_to_string(i64 %worker_count), !dbg !137
  %call5 = call i64 @brh_cat3(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call4), !dbg !137
  store i64 %call5, ptr %s, align 8, !dbg !137, !tbaa !6
    #dbg_declare(ptr %s, !128, !DIExpression(), !138)
  %s6 = load i64, ptr %s, align 8, !dbg !139, !tbaa !6
  %call7 = call i64 @brh_cat(i64 %s6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !139
  store i64 %call7, ptr %s, align 8, !dbg !139, !tbaa !6
  %eq = icmp eq i64 %call, 0, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  %cond = trunc i64 %eq.i64 to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  %s8 = load i64, ptr %s, align 8, !dbg !140, !tbaa !6
  ret i64 %s8, !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %s9 = load i64, ptr %s, align 8, !dbg !141, !tbaa !6
  %call10 = call i64 @brh_cat(i64 %s9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !141
  store i64 %call10, ptr %s, align 8, !dbg !141, !tbaa !6
  %first = alloca i64, align 8, !dbg !142
  store i64 1, ptr %first, align 8, !dbg !142, !tbaa !6
    #dbg_declare(ptr %first, !129, !DIExpression(), !143)
  %i = alloca i64, align 8, !dbg !144
  store i64 0, ptr %i, align 8, !dbg !144, !tbaa !6
    #dbg_declare(ptr %i, !130, !DIExpression(), !145)
  br label %while.cond, !dbg !146

while.cond:                                       ; preds = %merge20, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !146, !tbaa !6
  %lt = icmp slt i64 %i11, %worker_count, !dbg !146
  %lt.i64 = zext i1 %lt to i64, !dbg !146
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !146
  br i1 %cond12, label %while.body, label %while.end, !dbg !146

while.body:                                       ; preds = %while.cond
  %h13 = load i64, ptr %h, align 8, !dbg !147, !tbaa !6
  %s.ptr14 = inttoptr i64 %h13 to ptr, !dbg !147
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !147
  %down = load i64, ptr %field15, align 8, !dbg !147
  %i16 = load i64, ptr %i, align 8, !dbg !147, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %down, i64 %i16), !dbg !147
  %v = alloca i64, align 8, !dbg !147
  store i64 %tget, ptr %v, align 8, !dbg !147
    #dbg_declare(ptr %v, !131, !DIExpression(), !148)
  %ne = icmp ne i64 %tget, 0, !dbg !147
  %ne.i64 = zext i1 %ne to i64, !dbg !147
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !147
  br i1 %cond17, label %then18, label %else19, !dbg !147

while.end:                                        ; preds = %while.cond
  %s49 = load i64, ptr %s, align 8, !dbg !149, !tbaa !6
  ret i64 %s49, !dbg !149

then18:                                           ; preds = %while.body
  %first21 = load i64, ptr %first, align 8, !dbg !147, !tbaa !6
  %not.cmp = icmp eq i64 %first21, 0, !dbg !147
  %not = zext i1 %not.cmp to i64, !dbg !147
  %cond22 = trunc i64 %not to i1, !dbg !147
  br i1 %cond22, label %then23, label %else24, !dbg !147

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !150

merge20:                                          ; preds = %else19, %merge41
  %ifval47 = phi i64 [ %ifval46, %merge41 ], [ 0, %else19 ], !dbg !150
  %i48 = load i64, ptr %i, align 8, !dbg !151, !tbaa !6
  %add = add i64 %i48, 1, !dbg !151
  store i64 %add, ptr %i, align 8, !dbg !151, !tbaa !6
  br label %while.cond, !dbg !151

then23:                                           ; preds = %then18
  %s26 = load i64, ptr %s, align 8, !dbg !152, !tbaa !6
  %call27 = call i64 @brh_cat(i64 %s26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !152
  store i64 %call27, ptr %s, align 8, !dbg !152, !tbaa !6
  br label %merge25, !dbg !152

else24:                                           ; preds = %then18
  br label %merge25, !dbg !152

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call27, %then23 ], [ 0, %else24 ], !dbg !152
  store i64 0, ptr %first, align 8, !dbg !153, !tbaa !6
  %s28 = load i64, ptr %s, align 8, !dbg !154, !tbaa !6
  %i29 = load i64, ptr %i, align 8, !dbg !154, !tbaa !6
  %call30 = call i64 @__vela_i64_to_string(i64 %i29), !dbg !154
  %call31 = call i64 @brh_cat3(i64 %s28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call30), !dbg !154
  store i64 %call31, ptr %s, align 8, !dbg !154, !tbaa !6
  %h32 = load i64, ptr %h, align 8, !dbg !155, !tbaa !6
  %s.ptr33 = inttoptr i64 %h32 to ptr, !dbg !155
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !155
  %reason = load i64, ptr %field34, align 8, !dbg !155
  %i35 = load i64, ptr %i, align 8, !dbg !155, !tbaa !6
  %tget36 = call i64 @__typed_list_get_8(i64 %reason, i64 %i35), !dbg !155
  %r = alloca i64, align 8, !dbg !155
  store i64 %tget36, ptr %r, align 8, !dbg !155
    #dbg_declare(ptr %r, !132, !DIExpression(), !156)
  %call37 = call i64 @len(i64 %tget36), !dbg !155
  %gt = icmp sgt i64 %call37, 0, !dbg !155
  %gt.i64 = zext i1 %gt to i64, !dbg !155
  %cond38 = trunc i64 %gt.i64 to i1, !dbg !155
  br i1 %cond38, label %then39, label %else40, !dbg !155

then39:                                           ; preds = %merge25
  %s42 = load i64, ptr %s, align 8, !dbg !157, !tbaa !6
  %call43 = call i64 @brh_cat3(i64 %s42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %tget36), !dbg !157
  store i64 %call43, ptr %s, align 8, !dbg !157, !tbaa !6
  %s44 = load i64, ptr %s, align 8, !dbg !150, !tbaa !6
  %call45 = call i64 @brh_cat(i64 %s44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !150
  store i64 %call45, ptr %s, align 8, !dbg !150, !tbaa !6
  br label %merge41, !dbg !150

else40:                                           ; preds = %merge25
  br label %merge41, !dbg !150

merge41:                                          ; preds = %else40, %then39
  %ifval46 = phi i64 [ %call45, %then39 ], [ 0, %else40 ], !dbg !150
  br label %merge20, !dbg !150
}

declare i64 @len(i64)

define internal i64 @brh_msg_starts_with(i64 %0, i64 %1) !dbg !158 {
entry:
  %msg = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %msg, align 8, !dbg !149
  %prefix = alloca i64, align 8, !dbg !149
  store i64 %1, ptr %prefix, align 8, !dbg !149
  %msg1 = load i64, ptr %msg, align 8, !dbg !149, !tbaa !6
  %call = call i64 @len(i64 %msg1), !dbg !149
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !149, !tbaa !6
  %call3 = call i64 @len(i64 %prefix2), !dbg !149
  %lt = icmp slt i64 %call, %call3, !dbg !149
  %lt.i64 = zext i1 %lt to i64, !dbg !149
  %cond = trunc i64 %lt.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  ret i64 0, !dbg !159

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %msg4 = load i64, ptr %msg, align 8, !dbg !160, !tbaa !6
  %prefix5 = load i64, ptr %prefix, align 8, !dbg !160, !tbaa !6
  %call6 = call i64 @len(i64 %prefix5), !dbg !160
  %call7 = call i64 @slice(i64 %msg4, i64 0, i64 %call6), !dbg !160
  %prefix8 = load i64, ptr %prefix, align 8, !dbg !160, !tbaa !6
  %streq = call i64 @str_eq(i64 %call7, i64 %prefix8), !dbg !160
  ret i64 %streq, !dbg !160
}

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @brh_msg_contains(i64 %0, i64 %1) !dbg !161 {
entry:
  %msg = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %msg, align 8, !dbg !160
  %needle = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %needle, align 8, !dbg !160
  %needle1 = load i64, ptr %needle, align 8, !dbg !160, !tbaa !6
  %call = call i64 @len(i64 %needle1), !dbg !160
  %eq = icmp eq i64 %call, 0, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i64 1, !dbg !165

else:                                             ; preds = %entry
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %msg2 = load i64, ptr %msg, align 8, !dbg !165, !tbaa !6
  %call3 = call i64 @len(i64 %msg2), !dbg !165
  %needle4 = load i64, ptr %needle, align 8, !dbg !165, !tbaa !6
  %call5 = call i64 @len(i64 %needle4), !dbg !165
  %lt = icmp slt i64 %call3, %call5, !dbg !165
  %lt.i64 = zext i1 %lt to i64, !dbg !165
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !165
  br i1 %cond6, label %then7, label %else8, !dbg !165

then7:                                            ; preds = %merge
  ret i64 0, !dbg !166

else8:                                            ; preds = %merge
  br label %merge9, !dbg !166

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !167
  store i64 0, ptr %i, align 8, !dbg !167, !tbaa !6
    #dbg_declare(ptr %i, !163, !DIExpression(), !168)
  %msg10 = load i64, ptr %msg, align 8, !dbg !169, !tbaa !6
  %call11 = call i64 @len(i64 %msg10), !dbg !169
  %needle12 = load i64, ptr %needle, align 8, !dbg !169, !tbaa !6
  %call13 = call i64 @len(i64 %needle12), !dbg !169
  %sub = sub i64 %call11, %call13, !dbg !169
  %add = add i64 %sub, 1, !dbg !169
  %limit = alloca i64, align 8, !dbg !169
  store i64 %add, ptr %limit, align 8, !dbg !169
    #dbg_declare(ptr %limit, !164, !DIExpression(), !170)
  br label %while.cond, !dbg !171

while.cond:                                       ; preds = %merge29, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !171, !tbaa !6
  %lt15 = icmp slt i64 %i14, %add, !dbg !171
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !171
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !171
  br i1 %cond17, label %while.body, label %while.end, !dbg !171

while.body:                                       ; preds = %while.cond
  %msg18 = load i64, ptr %msg, align 8, !dbg !171, !tbaa !6
  %i19 = load i64, ptr %i, align 8, !dbg !171, !tbaa !6
  %i20 = load i64, ptr %i, align 8, !dbg !171, !tbaa !6
  %needle21 = load i64, ptr %needle, align 8, !dbg !171, !tbaa !6
  %call22 = call i64 @len(i64 %needle21), !dbg !171
  %add23 = add i64 %i20, %call22, !dbg !171
  %call24 = call i64 @slice(i64 %msg18, i64 %i19, i64 %add23), !dbg !171
  %needle25 = load i64, ptr %needle, align 8, !dbg !171, !tbaa !6
  %streq = call i64 @str_eq(i64 %call24, i64 %needle25), !dbg !171
  %cond26 = trunc i64 %streq to i1, !dbg !171
  br i1 %cond26, label %then27, label %else28, !dbg !171

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !172

then27:                                           ; preds = %while.body
  ret i64 1, !dbg !173

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !173

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 8, !dbg !174, !tbaa !6
  %add31 = add i64 %i30, 1, !dbg !174
  store i64 %add31, ptr %i, align 8, !dbg !174, !tbaa !6
  br label %while.cond, !dbg !174
}

define i64 @cluster_health_is_network_failure(i64 %0) !dbg !175 {
entry:
  %msg = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %msg, align 8, !dbg !172
  %msg1 = load i64, ptr %msg, align 8, !dbg !172, !tbaa !6
  %call = call i64 @brh_msg_starts_with(i64 %msg1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !172
  %cond = trunc i64 %call to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

then:                                             ; preds = %entry
  ret i64 0, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !176

merge:                                            ; preds = %else
  %msg2 = load i64, ptr %msg, align 8, !dbg !176, !tbaa !6
  %call3 = call i64 @brh_msg_contains(i64 %msg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !176
  %cond4 = trunc i64 %call3 to i1, !dbg !176
  br i1 %cond4, label %then5, label %else6, !dbg !176

then5:                                            ; preds = %merge
  ret i64 0, !dbg !177

else6:                                            ; preds = %merge
  br label %merge7, !dbg !177

merge7:                                           ; preds = %else6
  %msg8 = load i64, ptr %msg, align 8, !dbg !177, !tbaa !6
  %call9 = call i64 @brh_msg_contains(i64 %msg8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !177
  %cond10 = trunc i64 %call9 to i1, !dbg !177
  br i1 %cond10, label %then11, label %else12, !dbg !177

then11:                                           ; preds = %merge7
  ret i64 0, !dbg !178

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !178

merge13:                                          ; preds = %else12
  %msg14 = load i64, ptr %msg, align 8, !dbg !178, !tbaa !6
  %call15 = call i64 @brh_msg_starts_with(i64 %msg14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !178
  %cond16 = trunc i64 %call15 to i1, !dbg !178
  br i1 %cond16, label %then17, label %else18, !dbg !178

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !179

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !179

merge19:                                          ; preds = %else18
  %msg20 = load i64, ptr %msg, align 8, !dbg !179, !tbaa !6
  %call21 = call i64 @brh_msg_starts_with(i64 %msg20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !179
  %cond22 = trunc i64 %call21 to i1, !dbg !179
  br i1 %cond22, label %then23, label %else24, !dbg !179

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !180

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !180

merge25:                                          ; preds = %else24
  %msg26 = load i64, ptr %msg, align 8, !dbg !180, !tbaa !6
  %call27 = call i64 @brh_msg_contains(i64 %msg26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !180
  %cond28 = trunc i64 %call27 to i1, !dbg !180
  br i1 %cond28, label %then29, label %else30, !dbg !180

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !181

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !181

merge31:                                          ; preds = %else30
  %msg32 = load i64, ptr %msg, align 8, !dbg !181, !tbaa !6
  %call33 = call i64 @brh_msg_contains(i64 %msg32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !181
  %cond34 = trunc i64 %call33 to i1, !dbg !181
  br i1 %cond34, label %then35, label %else36, !dbg !181

then35:                                           ; preds = %merge31
  ret i64 1, !dbg !182

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !182

merge37:                                          ; preds = %else36
  %msg38 = load i64, ptr %msg, align 8, !dbg !182, !tbaa !6
  %call39 = call i64 @brh_msg_starts_with(i64 %msg38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !182
  %cond40 = trunc i64 %call39 to i1, !dbg !182
  br i1 %cond40, label %then41, label %else42, !dbg !182

then41:                                           ; preds = %merge37
  ret i64 1, !dbg !183

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !183

merge43:                                          ; preds = %else42
  ret i64 0, !dbg !184
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_remote_health.vl", directory: ".")
!2 = distinct !DISubprogram(name: "brh_cat", linkageName: "brh_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 38, column: 43, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "brh_cat3", linkageName: "brh_cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 40, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "brh_list_i64_set", linkageName: "brh_list_i64_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14, !16, !17, !18}
!14 = !DILocalVariable(name: "out", scope: !12, file: !1, line: 47, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "k", scope: !12, file: !1, line: 48, type: !15)
!17 = !DILocalVariable(name: "n", scope: !12, file: !1, line: 49, type: !15)
!18 = !DILocalVariable(name: "cur", scope: !12, file: !1, line: 52, type: !15)
!19 = !DILocation(line: 47, column: 5, scope: !12)
!20 = !DILocation(line: 47, scope: !12)
!21 = !DILocation(line: 48, column: 5, scope: !12)
!22 = !DILocation(line: 48, scope: !12)
!23 = !DILocation(line: 49, column: 5, scope: !12)
!24 = !DILocation(line: 49, scope: !12)
!25 = !DILocation(line: 50, column: 5, scope: !12)
!26 = !DILocation(line: 57, column: 5, scope: !12)
!27 = !DILocation(line: 52, column: 13, scope: !12)
!28 = !DILocation(line: 52, scope: !12)
!29 = !DILocation(line: 55, column: 11, scope: !12)
!30 = distinct !DISubprogram(name: "brh_list_str_set", linkageName: "brh_list_str_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33, !34, !35}
!32 = !DILocalVariable(name: "out", scope: !30, file: !1, line: 61, type: !15)
!33 = !DILocalVariable(name: "k", scope: !30, file: !1, line: 62, type: !15)
!34 = !DILocalVariable(name: "n", scope: !30, file: !1, line: 63, type: !15)
!35 = !DILocalVariable(name: "cur", scope: !30, file: !1, line: 66, type: !15)
!36 = !DILocation(line: 61, column: 5, scope: !30)
!37 = !DILocation(line: 61, scope: !30)
!38 = !DILocation(line: 62, column: 5, scope: !30)
!39 = !DILocation(line: 62, scope: !30)
!40 = !DILocation(line: 63, column: 5, scope: !30)
!41 = !DILocation(line: 63, scope: !30)
!42 = !DILocation(line: 64, column: 5, scope: !30)
!43 = !DILocation(line: 71, column: 5, scope: !30)
!44 = !DILocation(line: 66, column: 13, scope: !30)
!45 = !DILocation(line: 66, scope: !30)
!46 = !DILocation(line: 69, column: 11, scope: !30)
!47 = distinct !DISubprogram(name: "cluster_health_new", linkageName: "cluster_health_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51}
!49 = !DILocalVariable(name: "down", scope: !47, file: !1, line: 79, type: !15)
!50 = !DILocalVariable(name: "reason", scope: !47, file: !1, line: 80, type: !15)
!51 = !DILocalVariable(name: "i", scope: !47, file: !1, line: 81, type: !15)
!52 = !DILocation(line: 79, column: 5, scope: !47)
!53 = !DILocation(line: 79, scope: !47)
!54 = !DILocation(line: 80, column: 5, scope: !47)
!55 = !DILocation(line: 80, scope: !47)
!56 = !DILocation(line: 81, column: 5, scope: !47)
!57 = !DILocation(line: 81, scope: !47)
!58 = !DILocation(line: 82, column: 5, scope: !47)
!59 = !DILocation(line: 85, column: 11, scope: !47)
!60 = !DILocation(line: 87, column: 5, scope: !47)
!61 = distinct !DISubprogram(name: "cluster_health_worker_count", linkageName: "cluster_health_worker_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 99, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "cluster_health_is_down", linkageName: "cluster_health_is_down", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65}
!65 = !DILocalVariable(name: "v", scope: !63, file: !1, line: 105, type: !15)
!66 = !DILocation(line: 103, column: 16, scope: !63)
!67 = !DILocation(line: 104, column: 30, scope: !63)
!68 = !DILocation(line: 105, column: 5, scope: !63)
!69 = !DILocation(line: 105, scope: !63)
!70 = !DILocation(line: 106, column: 5, scope: !63)
!71 = distinct !DISubprogram(name: "cluster_health_reason_at", linkageName: "cluster_health_reason_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "r", scope: !71, file: !1, line: 112, type: !15)
!74 = !DILocation(line: 110, column: 16, scope: !71)
!75 = !DILocation(line: 111, column: 30, scope: !71)
!76 = !DILocation(line: 112, column: 5, scope: !71)
!77 = !DILocation(line: 112, scope: !71)
!78 = !DILocation(line: 113, column: 5, scope: !71)
!79 = distinct !DISubprogram(name: "cluster_health_down_count", linkageName: "cluster_health_down_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83}
!81 = !DILocalVariable(name: "n", scope: !79, file: !1, line: 117, type: !15)
!82 = !DILocalVariable(name: "i", scope: !79, file: !1, line: 118, type: !15)
!83 = !DILocalVariable(name: "v", scope: !79, file: !1, line: 120, type: !15)
!84 = !DILocation(line: 117, column: 5, scope: !79)
!85 = !DILocation(line: 117, scope: !79)
!86 = !DILocation(line: 118, column: 5, scope: !79)
!87 = !DILocation(line: 118, scope: !79)
!88 = !DILocation(line: 119, column: 5, scope: !79)
!89 = !DILocation(line: 120, column: 9, scope: !79)
!90 = !DILocation(line: 120, scope: !79)
!91 = !DILocation(line: 124, column: 5, scope: !79)
!92 = !DILocation(line: 121, column: 23, scope: !79)
!93 = !DILocation(line: 122, column: 11, scope: !79)
!94 = distinct !DISubprogram(name: "cluster_health_first_healthy_from", linkageName: "cluster_health_first_healthy_from", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97, !98, !99}
!96 = !DILocalVariable(name: "s", scope: !94, file: !1, line: 131, type: !15)
!97 = !DILocalVariable(name: "k", scope: !94, file: !1, line: 133, type: !15)
!98 = !DILocalVariable(name: "idx", scope: !94, file: !1, line: 135, type: !15)
!99 = !DILocalVariable(name: "v", scope: !94, file: !1, line: 136, type: !15)
!100 = !DILocation(line: 130, column: 30, scope: !94)
!101 = !DILocation(line: 131, column: 5, scope: !94)
!102 = !DILocation(line: 131, scope: !94)
!103 = !DILocation(line: 132, column: 18, scope: !94)
!104 = !DILocation(line: 133, column: 5, scope: !94)
!105 = !DILocation(line: 133, scope: !94)
!106 = !DILocation(line: 134, column: 5, scope: !94)
!107 = !DILocation(line: 135, column: 9, scope: !94)
!108 = !DILocation(line: 135, scope: !94)
!109 = !DILocation(line: 136, column: 9, scope: !94)
!110 = !DILocation(line: 136, scope: !94)
!111 = !DILocation(line: 140, column: 5, scope: !94)
!112 = !DILocation(line: 137, column: 21, scope: !94)
!113 = !DILocation(line: 138, column: 11, scope: !94)
!114 = distinct !DISubprogram(name: "cluster_health_mark_down", linkageName: "cluster_health_mark_down", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116}
!116 = !DILocalVariable(name: "cur", scope: !114, file: !1, line: 150, type: !15)
!117 = !DILocation(line: 148, column: 16, scope: !114)
!118 = !DILocation(line: 149, column: 30, scope: !114)
!119 = !DILocation(line: 150, column: 5, scope: !114)
!120 = !DILocation(line: 150, scope: !114)
!121 = !DILocation(line: 151, column: 19, scope: !114)
!122 = !DILocation(line: 152, column: 12, scope: !114)
!123 = !DILocation(line: 153, column: 14, scope: !114)
!124 = distinct !DISubprogram(name: "cluster_health_format_summary", linkageName: "cluster_health_format_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127, !128, !129, !130, !131, !132}
!126 = !DILocalVariable(name: "total", scope: !124, file: !1, line: 164, type: !15)
!127 = !DILocalVariable(name: "down_n", scope: !124, file: !1, line: 165, type: !15)
!128 = !DILocalVariable(name: "s", scope: !124, file: !1, line: 166, type: !15)
!129 = !DILocalVariable(name: "first", scope: !124, file: !1, line: 170, type: !15)
!130 = !DILocalVariable(name: "i", scope: !124, file: !1, line: 171, type: !15)
!131 = !DILocalVariable(name: "v", scope: !124, file: !1, line: 173, type: !15)
!132 = !DILocalVariable(name: "r", scope: !124, file: !1, line: 180, type: !15)
!133 = !DILocation(line: 164, column: 5, scope: !124)
!134 = !DILocation(line: 164, scope: !124)
!135 = !DILocation(line: 165, column: 5, scope: !124)
!136 = !DILocation(line: 165, scope: !124)
!137 = !DILocation(line: 166, column: 5, scope: !124)
!138 = !DILocation(line: 166, scope: !124)
!139 = !DILocation(line: 167, column: 7, scope: !124)
!140 = !DILocation(line: 168, column: 22, scope: !124)
!141 = !DILocation(line: 169, column: 7, scope: !124)
!142 = !DILocation(line: 170, column: 5, scope: !124)
!143 = !DILocation(line: 170, scope: !124)
!144 = !DILocation(line: 171, column: 5, scope: !124)
!145 = !DILocation(line: 171, scope: !124)
!146 = !DILocation(line: 172, column: 5, scope: !124)
!147 = !DILocation(line: 173, column: 9, scope: !124)
!148 = !DILocation(line: 173, scope: !124)
!149 = !DILocation(line: 188, column: 5, scope: !124)
!150 = !DILocation(line: 183, column: 19, scope: !124)
!151 = !DILocation(line: 186, column: 11, scope: !124)
!152 = !DILocation(line: 176, column: 19, scope: !124)
!153 = !DILocation(line: 178, column: 19, scope: !124)
!154 = !DILocation(line: 179, column: 15, scope: !124)
!155 = !DILocation(line: 180, column: 13, scope: !124)
!156 = !DILocation(line: 180, scope: !124)
!157 = !DILocation(line: 182, column: 19, scope: !124)
!158 = distinct !DISubprogram(name: "brh_msg_starts_with", linkageName: "brh_msg_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 200, column: 35, scope: !158)
!160 = !DILocation(line: 201, column: 5, scope: !158)
!161 = distinct !DISubprogram(name: "brh_msg_contains", linkageName: "brh_msg_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164}
!163 = !DILocalVariable(name: "i", scope: !161, file: !1, line: 207, type: !15)
!164 = !DILocalVariable(name: "limit", scope: !161, file: !1, line: 208, type: !15)
!165 = !DILocation(line: 205, column: 28, scope: !161)
!166 = !DILocation(line: 206, column: 35, scope: !161)
!167 = !DILocation(line: 207, column: 5, scope: !161)
!168 = !DILocation(line: 207, scope: !161)
!169 = !DILocation(line: 208, column: 5, scope: !161)
!170 = !DILocation(line: 208, scope: !161)
!171 = !DILocation(line: 209, column: 5, scope: !161)
!172 = !DILocation(line: 213, column: 5, scope: !161)
!173 = !DILocation(line: 210, column: 55, scope: !161)
!174 = !DILocation(line: 211, column: 11, scope: !161)
!175 = distinct !DISubprogram(name: "cluster_health_is_network_failure", linkageName: "cluster_health_is_network_failure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = !DILocation(line: 218, column: 57, scope: !175)
!177 = !DILocation(line: 219, column: 57, scope: !175)
!178 = !DILocation(line: 220, column: 58, scope: !175)
!179 = !DILocation(line: 222, column: 58, scope: !175)
!180 = !DILocation(line: 223, column: 55, scope: !175)
!181 = !DILocation(line: 224, column: 47, scope: !175)
!182 = !DILocation(line: 225, column: 60, scope: !175)
!183 = !DILocation(line: 226, column: 65, scope: !175)
!184 = !DILocation(line: 227, column: 5, scope: !175)

; ModuleID = 'bootstrap/stage2/src/checker/mmio.vl'
source_filename = "bootstrap/stage2/src/checker/mmio.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.1 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"': unknown backing type '\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.3 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': field '\00" }>
@.vstr.5 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"' has negative bit index\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.7 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': field '\00" }>
@.vstr.8 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"' exceeds backing type width\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': field '\00" }>
@.vstr.11 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"' has lo > hi\00" }>
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.13 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': field '\00" }>
@.vstr.14 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"' overlaps with a previously declared field\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.16 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"': bit coverage does not match backing type width\00" }>
@.vstr.17 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"register '\00" }>
@.vstr.18 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"': unknown bitfield type '\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"periph '\00" }>
@.vstr.21 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"': duplicate entry '\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"periph '\00" }>
@.vstr.24 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': entry '\00" }>
@.vstr.25 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"' references unknown bitfield type '\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.27 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>

declare i64 @__vela_string_concat(i64, i64)

define i64 @BitfieldInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @BitfieldInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldInfo.__field_get_backing_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %backing_type = load i64, ptr %f.ptr, align 8
  ret i64 %backing_type
}

define i64 @BitfieldInfo.__field_set_backing_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldInfo.__field_get_backing_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %backing_width = load i64, ptr %f.ptr, align 8
  ret i64 %backing_width
}

define i64 @BitfieldInfo.__field_set_backing_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldInfo.__field_get_field_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %field_count = load i64, ptr %f.ptr, align 8
  ret i64 %field_count
}

define i64 @BitfieldInfo.__field_set_field_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Checker.register_bitfield(i64 %0, i64 %1) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %d = alloca i64, align 8
  store i64 %1, ptr %d, align 8
  %d1 = load i64, ptr %d, align 8, !dbg !25, !tbaa !26
  %call = call i64 @BitfieldDecl.__field_get_pos(i64 %d1), !dbg !25
  %pos = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %pos, align 8, !dbg !25
    #dbg_declare(ptr %pos, !6, !DIExpression(), !30)
  %d2 = load i64, ptr %d, align 8, !dbg !31, !tbaa !26
  %call3 = call i64 @BitfieldDecl.__field_get_name(i64 %d2), !dbg !31
  %name = alloca i64, align 8, !dbg !31
  store i64 %call3, ptr %name, align 8, !dbg !31
    #dbg_declare(ptr %name, !8, !DIExpression(), !32)
  %d4 = load i64, ptr %d, align 8, !dbg !33, !tbaa !26
  %call5 = call i64 @BitfieldDecl.__field_get_backing_type(i64 %d4), !dbg !33
  %btype = alloca i64, align 8, !dbg !33
  store i64 %call5, ptr %btype, align 8, !dbg !33
    #dbg_declare(ptr %btype, !9, !DIExpression(), !34)
  %self6 = load i64, ptr %self, align 8, !dbg !35, !tbaa !26
  %call7 = call i64 @Checker.backing_type_width(i64 %self6, i64 %call5), !dbg !35
  %width = alloca i64, align 8, !dbg !35
  store i64 %call7, ptr %width, align 8, !dbg !35
    #dbg_declare(ptr %width, !10, !DIExpression(), !36)
  %eq = icmp eq i64 %call7, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %self8 = load i64, ptr %self, align 8, !dbg !35, !tbaa !26
  %call9 = call i64 @__vela_string_concat(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !35
  %call10 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call9), !dbg !35
  %call11 = call i64 @__vela_string_concat(i64 %call3, i64 %call10), !dbg !35
  %call12 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call11), !dbg !35
  %call13 = call i64 @Checker.error(i64 %self8, i64 %call, i64 %call12), !dbg !35
  ret i64 0, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %d14 = load i64, ptr %d, align 8, !dbg !38, !tbaa !26
  %call15 = call i64 @BitfieldDecl.__field_get_fields(i64 %d14), !dbg !38
  %fields = alloca i64, align 8, !dbg !38
  store i64 %call15, ptr %fields, align 8, !dbg !38
    #dbg_declare(ptr %fields, !11, !DIExpression(), !39)
  %call16 = call i64 @List.len(i64 %call15), !dbg !40
  %fcount = alloca i64, align 8, !dbg !40
  store i64 %call16, ptr %fcount, align 8, !dbg !40
    #dbg_declare(ptr %fcount, !12, !DIExpression(), !41)
  %used = alloca i64, align 8, !dbg !42
  store i64 0, ptr %used, align 8, !dbg !42, !tbaa !26
    #dbg_declare(ptr %used, !13, !DIExpression(), !43)
  %fi = alloca i64, align 8, !dbg !44
  store i64 0, ptr %fi, align 8, !dbg !44, !tbaa !26
    #dbg_declare(ptr %fi, !14, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %while.end68, %then53, %then39, %then28, %merge
  %fi17 = load i64, ptr %fi, align 8, !dbg !46, !tbaa !26
  %lt = icmp slt i64 %fi17, %call16, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond18, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %fi19 = load i64, ptr %fi, align 8, !dbg !47, !tbaa !26
  %idx = call i64 @List.__index(i64 %call15, i64 %fi19), !dbg !47
  %f = alloca i64, align 8, !dbg !47
  store i64 %idx, ptr %f, align 8, !dbg !47
    #dbg_declare(ptr %f, !15, !DIExpression(), !48)
  %call20 = call i64 @BitfieldFieldDecl.__field_get_name(i64 %idx), !dbg !49
  %fname = alloca i64, align 8, !dbg !49
  store i64 %call20, ptr %fname, align 8, !dbg !49
    #dbg_declare(ptr %fname, !16, !DIExpression(), !50)
  %call21 = call i64 @BitfieldFieldDecl.__field_get_hi(i64 %idx), !dbg !51
  %hi = alloca i64, align 8, !dbg !51
  store i64 %call21, ptr %hi, align 8, !dbg !51
    #dbg_declare(ptr %hi, !17, !DIExpression(), !52)
  %call22 = call i64 @BitfieldFieldDecl.__field_get_lo(i64 %idx), !dbg !53
  %lo = alloca i64, align 8, !dbg !53
  store i64 %call22, ptr %lo, align 8, !dbg !53
    #dbg_declare(ptr %lo, !18, !DIExpression(), !54)
  %lt23 = icmp slt i64 %call22, 0, !dbg !53
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !53
  %or.l = trunc i64 %lt.i6424 to i1, !dbg !53
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !53

while.end:                                        ; preds = %while.cond
  %covered = alloca i64, align 8, !dbg !55
  store i64 0, ptr %covered, align 8, !dbg !55, !tbaa !26
    #dbg_declare(ptr %covered, !22, !DIExpression(), !56)
  %ci = alloca i64, align 8, !dbg !57
  store i64 0, ptr %ci, align 8, !dbg !57, !tbaa !26
    #dbg_declare(ptr %ci, !23, !DIExpression(), !58)
  br label %while.cond96, !dbg !59

or.rhs:                                           ; preds = %while.body
  %lt25 = icmp slt i64 %call21, 0, !dbg !53
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !53
  br label %or.merge, !dbg !53

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %lt.i6426, %or.rhs ], !dbg !53
  %cond27 = trunc i64 %or to i1, !dbg !53
  br i1 %cond27, label %then28, label %else29, !dbg !53

then28:                                           ; preds = %or.merge
  %self31 = load i64, ptr %self, align 8, !dbg !53, !tbaa !26
  %call32 = call i64 @__vela_string_concat(i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !53
  %call33 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call32), !dbg !53
  %call34 = call i64 @__vela_string_concat(i64 %call3, i64 %call33), !dbg !53
  %call35 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call34), !dbg !53
  %call36 = call i64 @Checker.error(i64 %self31, i64 %call, i64 %call35), !dbg !53
  %fi37 = load i64, ptr %fi, align 8, !dbg !60, !tbaa !26
  %add = add i64 %fi37, 1, !dbg !60
  store i64 %add, ptr %fi, align 8, !dbg !60, !tbaa !26
  br label %while.cond, !dbg !61

else29:                                           ; preds = %or.merge
  br label %merge30, !dbg !61

merge30:                                          ; preds = %else29, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else29 ], !dbg !61
  %ge = icmp sge i64 %call21, %call7, !dbg !61
  %ge.i64 = zext i1 %ge to i64, !dbg !61
  %cond38 = trunc i64 %ge.i64 to i1, !dbg !61
  br i1 %cond38, label %then39, label %else40, !dbg !61

post.cont:                                        ; No predecessors!
  br label %merge30, !dbg !61

then39:                                           ; preds = %merge30
  %self42 = load i64, ptr %self, align 8, !dbg !61, !tbaa !26
  %call43 = call i64 @__vela_string_concat(i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !61
  %call44 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call43), !dbg !61
  %call45 = call i64 @__vela_string_concat(i64 %call3, i64 %call44), !dbg !61
  %call46 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call45), !dbg !61
  %call47 = call i64 @Checker.error(i64 %self42, i64 %call, i64 %call46), !dbg !61
  %fi48 = load i64, ptr %fi, align 8, !dbg !62, !tbaa !26
  %add49 = add i64 %fi48, 1, !dbg !62
  store i64 %add49, ptr %fi, align 8, !dbg !62, !tbaa !26
  br label %while.cond, !dbg !63

else40:                                           ; preds = %merge30
  br label %merge41, !dbg !63

merge41:                                          ; preds = %else40, %post.cont50
  %ifval51 = phi i64 [ 0, %post.cont50 ], [ 0, %else40 ], !dbg !63
  %gt = icmp sgt i64 %call22, %call21, !dbg !63
  %gt.i64 = zext i1 %gt to i64, !dbg !63
  %cond52 = trunc i64 %gt.i64 to i1, !dbg !63
  br i1 %cond52, label %then53, label %else54, !dbg !63

post.cont50:                                      ; No predecessors!
  br label %merge41, !dbg !63

then53:                                           ; preds = %merge41
  %self56 = load i64, ptr %self, align 8, !dbg !63, !tbaa !26
  %call57 = call i64 @__vela_string_concat(i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !63
  %call58 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call57), !dbg !63
  %call59 = call i64 @__vela_string_concat(i64 %call3, i64 %call58), !dbg !63
  %call60 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call59), !dbg !63
  %call61 = call i64 @Checker.error(i64 %self56, i64 %call, i64 %call60), !dbg !63
  %fi62 = load i64, ptr %fi, align 8, !dbg !64, !tbaa !26
  %add63 = add i64 %fi62, 1, !dbg !64
  store i64 %add63, ptr %fi, align 8, !dbg !64, !tbaa !26
  br label %while.cond, !dbg !65

else54:                                           ; preds = %merge41
  br label %merge55, !dbg !65

merge55:                                          ; preds = %else54, %post.cont64
  %ifval65 = phi i64 [ 0, %post.cont64 ], [ 0, %else54 ], !dbg !65
  %overlapped = alloca i64, align 8, !dbg !66
  store i64 0, ptr %overlapped, align 8, !dbg !66, !tbaa !26
    #dbg_declare(ptr %overlapped, !19, !DIExpression(), !67)
  %bit = alloca i64, align 8, !dbg !68
  store i64 %call22, ptr %bit, align 8, !dbg !68, !tbaa !26
    #dbg_declare(ptr %bit, !20, !DIExpression(), !69)
  br label %while.cond66, !dbg !70

post.cont64:                                      ; No predecessors!
  br label %merge55, !dbg !65

while.cond66:                                     ; preds = %merge76, %merge55
  %bit69 = load i64, ptr %bit, align 8, !dbg !70, !tbaa !26
  %le = icmp sle i64 %bit69, %call21, !dbg !70
  %le.i64 = zext i1 %le to i64, !dbg !70
  %cond70 = trunc i64 %le.i64 to i1, !dbg !70
  br i1 %cond70, label %while.body67, label %while.end68, !dbg !70

while.body67:                                     ; preds = %while.cond66
  %bit71 = load i64, ptr %bit, align 8, !dbg !71, !tbaa !26
  %shl = shl i64 1, %bit71, !dbg !71
  %mask = alloca i64, align 8, !dbg !71
  store i64 %shl, ptr %mask, align 8, !dbg !71
    #dbg_declare(ptr %mask, !21, !DIExpression(), !72)
  %used72 = load i64, ptr %used, align 8, !dbg !71, !tbaa !26
  %and = and i64 %used72, %shl, !dbg !71
  %ne = icmp ne i64 %and, 0, !dbg !71
  %ne.i64 = zext i1 %ne to i64, !dbg !71
  %cond73 = trunc i64 %ne.i64 to i1, !dbg !71
  br i1 %cond73, label %then74, label %else75, !dbg !71

while.end68:                                      ; preds = %while.cond66
  %fi94 = load i64, ptr %fi, align 8, !dbg !73, !tbaa !26
  %add95 = add i64 %fi94, 1, !dbg !73
  store i64 %add95, ptr %fi, align 8, !dbg !73, !tbaa !26
  br label %while.cond, !dbg !73

then74:                                           ; preds = %while.body67
  %overlapped77 = load i64, ptr %overlapped, align 8, !dbg !71, !tbaa !26
  %not.cmp = icmp eq i64 %overlapped77, 0, !dbg !71
  %not = zext i1 %not.cmp to i64, !dbg !71
  %cond78 = trunc i64 %not to i1, !dbg !71
  br i1 %cond78, label %then79, label %else80, !dbg !71

else75:                                           ; preds = %while.body67
  br label %merge76, !dbg !74

merge76:                                          ; preds = %else75, %merge81
  %ifval89 = phi i64 [ %ifval88, %merge81 ], [ 0, %else75 ], !dbg !74
  %used90 = load i64, ptr %used, align 8, !dbg !75, !tbaa !26
  %or91 = or i64 %used90, %shl, !dbg !75
  store i64 %or91, ptr %used, align 8, !dbg !75, !tbaa !26
  %bit92 = load i64, ptr %bit, align 8, !dbg !76, !tbaa !26
  %add93 = add i64 %bit92, 1, !dbg !76
  store i64 %add93, ptr %bit, align 8, !dbg !76, !tbaa !26
  br label %while.cond66, !dbg !76

then79:                                           ; preds = %then74
  %self82 = load i64, ptr %self, align 8, !dbg !71, !tbaa !26
  %call83 = call i64 @__vela_string_concat(i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !71
  %call84 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call83), !dbg !71
  %call85 = call i64 @__vela_string_concat(i64 %call3, i64 %call84), !dbg !71
  %call86 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call85), !dbg !71
  %call87 = call i64 @Checker.error(i64 %self82, i64 %call, i64 %call86), !dbg !71
  store i64 1, ptr %overlapped, align 8, !dbg !74, !tbaa !26
  br label %merge81, !dbg !74

else80:                                           ; preds = %then74
  br label %merge81, !dbg !74

merge81:                                          ; preds = %else80, %then79
  %ifval88 = phi i64 [ 1, %then79 ], [ 0, %else80 ], !dbg !74
  br label %merge76, !dbg !74

while.cond96:                                     ; preds = %merge113, %while.end
  %ci99 = load i64, ptr %ci, align 8, !dbg !59, !tbaa !26
  %lt100 = icmp slt i64 %ci99, %call7, !dbg !59
  %lt.i64101 = zext i1 %lt100 to i64, !dbg !59
  %cond102 = trunc i64 %lt.i64101 to i1, !dbg !59
  br i1 %cond102, label %while.body97, label %while.end98, !dbg !59

while.body97:                                     ; preds = %while.cond96
  %ci103 = load i64, ptr %ci, align 8, !dbg !77, !tbaa !26
  %shl104 = shl i64 1, %ci103, !dbg !77
  %mask105 = alloca i64, align 8, !dbg !77
  store i64 %shl104, ptr %mask105, align 8, !dbg !77
    #dbg_declare(ptr %mask105, !24, !DIExpression(), !78)
  %used106 = load i64, ptr %used, align 8, !dbg !77, !tbaa !26
  %and107 = and i64 %used106, %shl104, !dbg !77
  %ne108 = icmp ne i64 %and107, 0, !dbg !77
  %ne.i64109 = zext i1 %ne108 to i64, !dbg !77
  %cond110 = trunc i64 %ne.i64109 to i1, !dbg !77
  br i1 %cond110, label %then111, label %else112, !dbg !77

while.end98:                                      ; preds = %while.cond96
  %covered119 = load i64, ptr %covered, align 8, !dbg !79, !tbaa !26
  %ne120 = icmp ne i64 %covered119, %call7, !dbg !79
  %ne.i64121 = zext i1 %ne120 to i64, !dbg !79
  %cond122 = trunc i64 %ne.i64121 to i1, !dbg !79
  br i1 %cond122, label %then123, label %else124, !dbg !79

then111:                                          ; preds = %while.body97
  %covered114 = load i64, ptr %covered, align 8, !dbg !80, !tbaa !26
  %add115 = add i64 %covered114, 1, !dbg !80
  store i64 %add115, ptr %covered, align 8, !dbg !80, !tbaa !26
  br label %merge113, !dbg !80

else112:                                          ; preds = %while.body97
  br label %merge113, !dbg !80

merge113:                                         ; preds = %else112, %then111
  %ifval116 = phi i64 [ %add115, %then111 ], [ 0, %else112 ], !dbg !80
  %ci117 = load i64, ptr %ci, align 8, !dbg !79, !tbaa !26
  %add118 = add i64 %ci117, 1, !dbg !79
  store i64 %add118, ptr %ci, align 8, !dbg !79, !tbaa !26
  br label %while.cond96, !dbg !79

then123:                                          ; preds = %while.end98
  %self126 = load i64, ptr %self, align 8, !dbg !79, !tbaa !26
  %call127 = call i64 @__vela_string_concat(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !79
  %call128 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call127), !dbg !79
  %call129 = call i64 @Checker.error(i64 %self126, i64 %call, i64 %call128), !dbg !79
  br label %merge125, !dbg !79

else124:                                          ; preds = %while.end98
  br label %merge125, !dbg !79

merge125:                                         ; preds = %else124, %then123
  %ifval130 = phi i64 [ %call129, %then123 ], [ 0, %else124 ], !dbg !79
  %self131 = load i64, ptr %self, align 8, !dbg !79, !tbaa !26
  %s.ptr = inttoptr i64 %self131 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !79
  %bitfields = load i64, ptr %field, align 8, !dbg !79
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !79
  store i64 %call3, ptr %field132, align 8, !dbg !79
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !79
  store i64 %call5, ptr %field133, align 8, !dbg !79
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !79
  store i64 %call7, ptr %field134, align 8, !dbg !79
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !79
  store i64 %call16, ptr %field135, align 8, !dbg !79
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !79
  %call136 = call i64 @Map.set(i64 %bitfields, i64 %call3, i64 %struct.i64), !dbg !79
  ret i64 %call136, !dbg !79
}

declare i64 @BitfieldDecl.__field_get_pos(i64)

declare i64 @BitfieldDecl.__field_get_name(i64)

declare i64 @BitfieldDecl.__field_get_backing_type(i64)

define i64 @Checker.backing_type_width(i64 %0, i64 %1) !dbg !81 {
entry:
  %self = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %self, align 8, !dbg !82
  %name = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %name, align 8, !dbg !82
  %name1 = load i64, ptr %name, align 8, !dbg !82, !tbaa !26
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !82
  %cond = trunc i64 %streq to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  ret i64 8, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !97, !tbaa !26
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !97
  %cond4 = trunc i64 %streq3 to i1, !dbg !97
  br i1 %cond4, label %then5, label %else6, !dbg !97

then5:                                            ; preds = %merge
  ret i64 16, !dbg !98

else6:                                            ; preds = %merge
  br label %merge7, !dbg !98

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !98, !tbaa !26
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !98
  %cond10 = trunc i64 %streq9 to i1, !dbg !98
  br i1 %cond10, label %then11, label %else12, !dbg !98

then11:                                           ; preds = %merge7
  ret i64 32, !dbg !99

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !99

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !99, !tbaa !26
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !99
  %cond16 = trunc i64 %streq15 to i1, !dbg !99
  br i1 %cond16, label %then17, label %else18, !dbg !99

then17:                                           ; preds = %merge13
  ret i64 64, !dbg !100

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !100

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !100, !tbaa !26
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !100
  %cond22 = trunc i64 %streq21 to i1, !dbg !100
  br i1 %cond22, label %then23, label %else24, !dbg !100

then23:                                           ; preds = %merge19
  ret i64 8, !dbg !101

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !101

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !101, !tbaa !26
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !101
  %cond28 = trunc i64 %streq27 to i1, !dbg !101
  br i1 %cond28, label %then29, label %else30, !dbg !101

then29:                                           ; preds = %merge25
  ret i64 16, !dbg !102

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !102

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !102, !tbaa !26
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !102
  %cond34 = trunc i64 %streq33 to i1, !dbg !102
  br i1 %cond34, label %then35, label %else36, !dbg !102

then35:                                           ; preds = %merge31
  ret i64 32, !dbg !103

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !103

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !103, !tbaa !26
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !103
  %cond40 = trunc i64 %streq39 to i1, !dbg !103
  br i1 %cond40, label %then41, label %else42, !dbg !103

then41:                                           ; preds = %merge37
  ret i64 64, !dbg !104

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !104

merge43:                                          ; preds = %else42
  ret i64 0, !dbg !105
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @BitfieldDecl.__field_get_fields(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @BitfieldFieldDecl.__field_get_name(i64)

declare i64 @BitfieldFieldDecl.__field_get_hi(i64)

declare i64 @BitfieldFieldDecl.__field_get_lo(i64)

declare i64 @Map.set(i64, i64, i64)

declare noalias ptr @malloc(i32)

define i64 @Checker.validate_register(i64 %0, i64 %1) !dbg !106 {
entry:
  %self = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %self, align 8, !dbg !79
  %d = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %d, align 8, !dbg !79
  %d1 = load i64, ptr %d, align 8, !dbg !112, !tbaa !26
  %call = call i64 @RegisterDecl.__field_get_pos(i64 %d1), !dbg !112
  %pos = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %pos, align 8, !dbg !112
    #dbg_declare(ptr %pos, !108, !DIExpression(), !113)
  %d2 = load i64, ptr %d, align 8, !dbg !114, !tbaa !26
  %call3 = call i64 @RegisterDecl.__field_get_name(i64 %d2), !dbg !114
  %name = alloca i64, align 8, !dbg !114
  store i64 %call3, ptr %name, align 8, !dbg !114
    #dbg_declare(ptr %name, !109, !DIExpression(), !115)
  %d4 = load i64, ptr %d, align 8, !dbg !116, !tbaa !26
  %call5 = call i64 @RegisterDecl.__field_get_bitfield_type(i64 %d4), !dbg !116
  %bf_type = alloca i64, align 8, !dbg !116
  store i64 %call5, ptr %bf_type, align 8, !dbg !116
    #dbg_declare(ptr %bf_type, !110, !DIExpression(), !117)
  %self6 = load i64, ptr %self, align 8, !dbg !118, !tbaa !26
  %s.ptr = inttoptr i64 %self6 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !118
  %bitfields = load i64, ptr %field, align 8, !dbg !118
  %call7 = call i64 @Map.get(i64 %bitfields, i64 %call5), !dbg !118
  %found = alloca i64, align 8, !dbg !118
  store i64 %call7, ptr %found, align 8, !dbg !118
    #dbg_declare(ptr %found, !111, !DIExpression(), !119)
  %match.res = alloca i64, align 8, !dbg !118
  store i64 0, ptr %match.res, align 8, !dbg !118
  %tag = and i64 %call7, 255, !dbg !118
  %tag.val = call i64 @Option.Some(), !dbg !118
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !118
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !118

match.end:                                        ; preds = %match.arm8, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !118
  ret i64 %match.val, !dbg !118

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call7, 8, !dbg !118
  br label %match.end, !dbg !118

match.next:                                       ; preds = %entry
  %tag.val9 = call i64 @Option.None(), !dbg !118
  %match.cmp10 = icmp eq i64 %tag, %tag.val9, !dbg !118
  br i1 %match.cmp10, label %match.arm8, label %match.end, !dbg !118

match.arm8:                                       ; preds = %match.next
  %self11 = load i64, ptr %self, align 8, !dbg !118, !tbaa !26
  %call12 = call i64 @__vela_string_concat(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !118
  %call13 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call12), !dbg !118
  %call14 = call i64 @__vela_string_concat(i64 %call3, i64 %call13), !dbg !118
  %call15 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call14), !dbg !118
  %call16 = call i64 @Checker.error(i64 %self11, i64 %call, i64 %call15), !dbg !118
  store i64 %call16, ptr %match.res, align 8, !dbg !118
  br label %match.end, !dbg !118
}

declare i64 @RegisterDecl.__field_get_pos(i64)

declare i64 @RegisterDecl.__field_get_name(i64)

declare i64 @RegisterDecl.__field_get_bitfield_type(i64)

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @Checker.validate_periph(i64 %0, i64 %1) !dbg !83 {
entry:
  %self = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %self, align 8, !dbg !118
  %d = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %d, align 8, !dbg !118
  %d1 = load i64, ptr %d, align 8, !dbg !120, !tbaa !26
  %call = call i64 @PeriphDecl.__field_get_pos(i64 %d1), !dbg !120
  %pos = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %pos, align 8, !dbg !120
    #dbg_declare(ptr %pos, !85, !DIExpression(), !121)
  %d2 = load i64, ptr %d, align 8, !dbg !122, !tbaa !26
  %call3 = call i64 @PeriphDecl.__field_get_name(i64 %d2), !dbg !122
  %name = alloca i64, align 8, !dbg !122
  store i64 %call3, ptr %name, align 8, !dbg !122
    #dbg_declare(ptr %name, !86, !DIExpression(), !123)
  %d4 = load i64, ptr %d, align 8, !dbg !124, !tbaa !26
  %call5 = call i64 @PeriphDecl.__field_get_entries(i64 %d4), !dbg !124
  %entries = alloca i64, align 8, !dbg !124
  store i64 %call5, ptr %entries, align 8, !dbg !124
    #dbg_declare(ptr %entries, !87, !DIExpression(), !125)
  %call6 = call i64 @List.len(i64 %call5), !dbg !126
  %ecount = alloca i64, align 8, !dbg !126
  store i64 %call6, ptr %ecount, align 8, !dbg !126
    #dbg_declare(ptr %ecount, !88, !DIExpression(), !127)
  %seen_names = alloca i64, align 8, !dbg !128
  %call7 = call i64 @Map.new(), !dbg !128
  store i64 %call7, ptr %seen_names, align 8, !dbg !128, !tbaa !26
    #dbg_declare(ptr %seen_names, !89, !DIExpression(), !129)
  %ei = alloca i64, align 8, !dbg !130
  store i64 0, ptr %ei, align 8, !dbg !130, !tbaa !26
    #dbg_declare(ptr %ei, !90, !DIExpression(), !131)
  br label %while.cond, !dbg !132

while.cond:                                       ; preds = %match.end31, %entry
  %ei8 = load i64, ptr %ei, align 8, !dbg !132, !tbaa !26
  %lt = icmp slt i64 %ei8, %call6, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond, label %while.body, label %while.end, !dbg !132

while.body:                                       ; preds = %while.cond
  %ei9 = load i64, ptr %ei, align 8, !dbg !133, !tbaa !26
  %idx = call i64 @List.__index(i64 %call5, i64 %ei9), !dbg !133
  %entry10 = alloca i64, align 8, !dbg !133
  store i64 %idx, ptr %entry10, align 8, !dbg !133
    #dbg_declare(ptr %entry10, !91, !DIExpression(), !134)
  %call11 = call i64 @PeriphRegEntry.__field_get_name(i64 %idx), !dbg !135
  %ename = alloca i64, align 8, !dbg !135
  store i64 %call11, ptr %ename, align 8, !dbg !135
    #dbg_declare(ptr %ename, !92, !DIExpression(), !136)
  %call12 = call i64 @PeriphRegEntry.__field_get_pos(i64 %idx), !dbg !137
  %epos = alloca i64, align 8, !dbg !137
  store i64 %call12, ptr %epos, align 8, !dbg !137
    #dbg_declare(ptr %epos, !93, !DIExpression(), !138)
  %call13 = call i64 @PeriphRegEntry.__field_get_bitfield_type(i64 %idx), !dbg !139
  %etype = alloca i64, align 8, !dbg !139
  store i64 %call13, ptr %etype, align 8, !dbg !139
    #dbg_declare(ptr %etype, !94, !DIExpression(), !140)
  %seen_names14 = load i64, ptr %seen_names, align 8, !dbg !141, !tbaa !26
  %call15 = call i64 @Map.get(i64 %seen_names14, i64 %call11), !dbg !141
  %dup = alloca i64, align 8, !dbg !141
  store i64 %call15, ptr %dup, align 8, !dbg !141
    #dbg_declare(ptr %dup, !95, !DIExpression(), !142)
  %match.res = alloca i64, align 8, !dbg !141
  store i64 0, ptr %match.res, align 8, !dbg !141
  %tag = and i64 %call15, 255, !dbg !141
  %tag.val = call i64 @Option.Some(), !dbg !141
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !141
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !141

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !82

match.end:                                        ; preds = %match.arm22, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !141
  %self27 = load i64, ptr %self, align 8, !dbg !143, !tbaa !26
  %s.ptr = inttoptr i64 %self27 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !143
  %bitfields = load i64, ptr %field, align 8, !dbg !143
  %call28 = call i64 @Map.get(i64 %bitfields, i64 %call13), !dbg !143
  %found = alloca i64, align 8, !dbg !143
  store i64 %call28, ptr %found, align 8, !dbg !143
    #dbg_declare(ptr %found, !96, !DIExpression(), !144)
  %match.res29 = alloca i64, align 8, !dbg !143
  store i64 0, ptr %match.res29, align 8, !dbg !143
  %tag30 = and i64 %call28, 255, !dbg !143
  %tag.val33 = call i64 @Option.Some(), !dbg !143
  %match.cmp34 = icmp eq i64 %tag30, %tag.val33, !dbg !143
  br i1 %match.cmp34, label %match.arm32, label %match.next35, !dbg !143

match.arm:                                        ; preds = %while.body
  %payload = ashr i64 %call15, 8, !dbg !141
  %self16 = load i64, ptr %self, align 8, !dbg !141, !tbaa !26
  %call17 = call i64 @__vela_string_concat(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !141
  %call18 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call17), !dbg !141
  %call19 = call i64 @__vela_string_concat(i64 %call3, i64 %call18), !dbg !141
  %call20 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %call19), !dbg !141
  %call21 = call i64 @Checker.error(i64 %self16, i64 %call12, i64 %call20), !dbg !141
  store i64 %call21, ptr %match.res, align 8, !dbg !141
  br label %match.end, !dbg !141

match.next:                                       ; preds = %while.body
  %tag.val23 = call i64 @Option.None(), !dbg !141
  %match.cmp24 = icmp eq i64 %tag, %tag.val23, !dbg !141
  br i1 %match.cmp24, label %match.arm22, label %match.end, !dbg !141

match.arm22:                                      ; preds = %match.next
  %seen_names25 = load i64, ptr %seen_names, align 8, !dbg !141, !tbaa !26
  %call26 = call i64 @Map.set(i64 %seen_names25, i64 %call11, i64 1), !dbg !141
  store i64 %call26, ptr %match.res, align 8, !dbg !141
  br label %match.end, !dbg !141

match.end31:                                      ; preds = %match.arm37, %match.next35, %match.arm32
  %match.val48 = load i64, ptr %match.res29, align 8, !dbg !143
  %ei49 = load i64, ptr %ei, align 8, !dbg !82, !tbaa !26
  %add = add i64 %ei49, 1, !dbg !82
  store i64 %add, ptr %ei, align 8, !dbg !82, !tbaa !26
  br label %while.cond, !dbg !82

match.arm32:                                      ; preds = %match.end
  %payload36 = ashr i64 %call28, 8, !dbg !143
  br label %match.end31, !dbg !143

match.next35:                                     ; preds = %match.end
  %tag.val38 = call i64 @Option.None(), !dbg !143
  %match.cmp39 = icmp eq i64 %tag30, %tag.val38, !dbg !143
  br i1 %match.cmp39, label %match.arm37, label %match.end31, !dbg !143

match.arm37:                                      ; preds = %match.next35
  %self40 = load i64, ptr %self, align 8, !dbg !143, !tbaa !26
  %call41 = call i64 @__vela_string_concat(i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !143
  %call42 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call41), !dbg !143
  %call43 = call i64 @__vela_string_concat(i64 %call11, i64 %call42), !dbg !143
  %call44 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call43), !dbg !143
  %call45 = call i64 @__vela_string_concat(i64 %call3, i64 %call44), !dbg !143
  %call46 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %call45), !dbg !143
  %call47 = call i64 @Checker.error(i64 %self40, i64 %call12, i64 %call46), !dbg !143
  store i64 %call47, ptr %match.res29, align 8, !dbg !143
  br label %match.end31, !dbg !143
}

declare i64 @PeriphDecl.__field_get_pos(i64)

declare i64 @PeriphDecl.__field_get_name(i64)

declare i64 @PeriphDecl.__field_get_entries(i64)

declare i64 @Map.new()

declare i64 @PeriphRegEntry.__field_get_name(i64)

declare i64 @PeriphRegEntry.__field_get_pos(i64)

declare i64 @PeriphRegEntry.__field_get_bitfield_type(i64)

declare i64 @str_eq(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/mmio.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.register_bitfield", linkageName: "Checker.register_bitfield", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24}
!6 = !DILocalVariable(name: "pos", scope: !2, file: !1, line: 33, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "name", scope: !2, file: !1, line: 34, type: !7)
!9 = !DILocalVariable(name: "btype", scope: !2, file: !1, line: 35, type: !7)
!10 = !DILocalVariable(name: "width", scope: !2, file: !1, line: 38, type: !7)
!11 = !DILocalVariable(name: "fields", scope: !2, file: !1, line: 45, type: !7)
!12 = !DILocalVariable(name: "fcount", scope: !2, file: !1, line: 46, type: !7)
!13 = !DILocalVariable(name: "used", scope: !2, file: !1, line: 49, type: !7)
!14 = !DILocalVariable(name: "fi", scope: !2, file: !1, line: 50, type: !7)
!15 = !DILocalVariable(name: "f", scope: !2, file: !1, line: 52, type: !7)
!16 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 53, type: !7)
!17 = !DILocalVariable(name: "hi", scope: !2, file: !1, line: 54, type: !7)
!18 = !DILocalVariable(name: "lo", scope: !2, file: !1, line: 55, type: !7)
!19 = !DILocalVariable(name: "overlapped", scope: !2, file: !1, line: 75, type: !7)
!20 = !DILocalVariable(name: "bit", scope: !2, file: !1, line: 76, type: !7)
!21 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 78, type: !7)
!22 = !DILocalVariable(name: "covered", scope: !2, file: !1, line: 92, type: !7)
!23 = !DILocalVariable(name: "ci", scope: !2, file: !1, line: 93, type: !7)
!24 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 95, type: !7)
!25 = !DILocation(line: 33, column: 9, scope: !2)
!26 = !{!27, !27, i64 0}
!27 = !{!"vela_i64", !28, i64 0}
!28 = !{!"omnipotent_char", !29, i64 0}
!29 = !{!"Vela TBAA"}
!30 = !DILocation(line: 33, scope: !2)
!31 = !DILocation(line: 34, column: 9, scope: !2)
!32 = !DILocation(line: 34, scope: !2)
!33 = !DILocation(line: 35, column: 9, scope: !2)
!34 = !DILocation(line: 35, scope: !2)
!35 = !DILocation(line: 38, column: 9, scope: !2)
!36 = !DILocation(line: 38, scope: !2)
!37 = !DILocation(line: 41, column: 13, scope: !2)
!38 = !DILocation(line: 45, column: 9, scope: !2)
!39 = !DILocation(line: 45, scope: !2)
!40 = !DILocation(line: 46, column: 9, scope: !2)
!41 = !DILocation(line: 46, scope: !2)
!42 = !DILocation(line: 49, column: 9, scope: !2)
!43 = !DILocation(line: 49, scope: !2)
!44 = !DILocation(line: 50, column: 9, scope: !2)
!45 = !DILocation(line: 50, scope: !2)
!46 = !DILocation(line: 51, column: 9, scope: !2)
!47 = !DILocation(line: 52, column: 13, scope: !2)
!48 = !DILocation(line: 52, scope: !2)
!49 = !DILocation(line: 53, column: 13, scope: !2)
!50 = !DILocation(line: 53, scope: !2)
!51 = !DILocation(line: 54, column: 13, scope: !2)
!52 = !DILocation(line: 54, scope: !2)
!53 = !DILocation(line: 55, column: 13, scope: !2)
!54 = !DILocation(line: 55, scope: !2)
!55 = !DILocation(line: 92, column: 9, scope: !2)
!56 = !DILocation(line: 92, scope: !2)
!57 = !DILocation(line: 93, column: 9, scope: !2)
!58 = !DILocation(line: 93, scope: !2)
!59 = !DILocation(line: 94, column: 9, scope: !2)
!60 = !DILocation(line: 60, column: 20, scope: !2)
!61 = !DILocation(line: 61, column: 17, scope: !2)
!62 = !DILocation(line: 65, column: 20, scope: !2)
!63 = !DILocation(line: 66, column: 17, scope: !2)
!64 = !DILocation(line: 70, column: 20, scope: !2)
!65 = !DILocation(line: 71, column: 17, scope: !2)
!66 = !DILocation(line: 75, column: 13, scope: !2)
!67 = !DILocation(line: 75, scope: !2)
!68 = !DILocation(line: 76, column: 13, scope: !2)
!69 = !DILocation(line: 76, scope: !2)
!70 = !DILocation(line: 77, column: 13, scope: !2)
!71 = !DILocation(line: 78, column: 17, scope: !2)
!72 = !DILocation(line: 78, scope: !2)
!73 = !DILocation(line: 88, column: 16, scope: !2)
!74 = !DILocation(line: 82, column: 36, scope: !2)
!75 = !DILocation(line: 85, column: 22, scope: !2)
!76 = !DILocation(line: 86, column: 21, scope: !2)
!77 = !DILocation(line: 95, column: 13, scope: !2)
!78 = !DILocation(line: 95, scope: !2)
!79 = !DILocation(line: 99, column: 16, scope: !2)
!80 = !DILocation(line: 97, column: 25, scope: !2)
!81 = distinct !DISubprogram(name: "Checker.backing_type_width", linkageName: "Checker.backing_type_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 173, column: 16, scope: !83)
!83 = distinct !DISubprogram(name: "Checker.validate_periph", linkageName: "Checker.validate_periph", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96}
!85 = !DILocalVariable(name: "pos", scope: !83, file: !1, line: 137, type: !7)
!86 = !DILocalVariable(name: "name", scope: !83, file: !1, line: 138, type: !7)
!87 = !DILocalVariable(name: "entries", scope: !83, file: !1, line: 140, type: !7)
!88 = !DILocalVariable(name: "ecount", scope: !83, file: !1, line: 141, type: !7)
!89 = !DILocalVariable(name: "seen_names", scope: !83, file: !1, line: 144, type: !7)
!90 = !DILocalVariable(name: "ei", scope: !83, file: !1, line: 146, type: !7)
!91 = !DILocalVariable(name: "entry", scope: !83, file: !1, line: 148, type: !7)
!92 = !DILocalVariable(name: "ename", scope: !83, file: !1, line: 149, type: !7)
!93 = !DILocalVariable(name: "epos", scope: !83, file: !1, line: 150, type: !7)
!94 = !DILocalVariable(name: "etype", scope: !83, file: !1, line: 151, type: !7)
!95 = !DILocalVariable(name: "dup", scope: !83, file: !1, line: 154, type: !7)
!96 = !DILocalVariable(name: "found", scope: !83, file: !1, line: 165, type: !7)
!97 = !DILocation(line: 182, column: 27, scope: !81)
!98 = !DILocation(line: 183, column: 28, scope: !81)
!99 = !DILocation(line: 184, column: 28, scope: !81)
!100 = !DILocation(line: 185, column: 28, scope: !81)
!101 = !DILocation(line: 186, column: 27, scope: !81)
!102 = !DILocation(line: 187, column: 28, scope: !81)
!103 = !DILocation(line: 188, column: 28, scope: !81)
!104 = !DILocation(line: 189, column: 28, scope: !81)
!105 = !DILocation(line: 190, column: 9, scope: !81)
!106 = distinct !DISubprogram(name: "Checker.validate_register", linkageName: "Checker.validate_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110, !111}
!108 = !DILocalVariable(name: "pos", scope: !106, file: !1, line: 119, type: !7)
!109 = !DILocalVariable(name: "name", scope: !106, file: !1, line: 120, type: !7)
!110 = !DILocalVariable(name: "bf_type", scope: !106, file: !1, line: 121, type: !7)
!111 = !DILocalVariable(name: "found", scope: !106, file: !1, line: 123, type: !7)
!112 = !DILocation(line: 119, column: 9, scope: !106)
!113 = !DILocation(line: 119, scope: !106)
!114 = !DILocation(line: 120, column: 9, scope: !106)
!115 = !DILocation(line: 120, scope: !106)
!116 = !DILocation(line: 121, column: 9, scope: !106)
!117 = !DILocation(line: 121, scope: !106)
!118 = !DILocation(line: 123, column: 9, scope: !106)
!119 = !DILocation(line: 123, scope: !106)
!120 = !DILocation(line: 137, column: 9, scope: !83)
!121 = !DILocation(line: 137, scope: !83)
!122 = !DILocation(line: 138, column: 9, scope: !83)
!123 = !DILocation(line: 138, scope: !83)
!124 = !DILocation(line: 140, column: 9, scope: !83)
!125 = !DILocation(line: 140, scope: !83)
!126 = !DILocation(line: 141, column: 9, scope: !83)
!127 = !DILocation(line: 141, scope: !83)
!128 = !DILocation(line: 144, column: 9, scope: !83)
!129 = !DILocation(line: 144, scope: !83)
!130 = !DILocation(line: 146, column: 9, scope: !83)
!131 = !DILocation(line: 146, scope: !83)
!132 = !DILocation(line: 147, column: 9, scope: !83)
!133 = !DILocation(line: 148, column: 13, scope: !83)
!134 = !DILocation(line: 148, scope: !83)
!135 = !DILocation(line: 149, column: 13, scope: !83)
!136 = !DILocation(line: 149, scope: !83)
!137 = !DILocation(line: 150, column: 13, scope: !83)
!138 = !DILocation(line: 150, scope: !83)
!139 = !DILocation(line: 151, column: 13, scope: !83)
!140 = !DILocation(line: 151, scope: !83)
!141 = !DILocation(line: 154, column: 13, scope: !83)
!142 = !DILocation(line: 154, scope: !83)
!143 = !DILocation(line: 165, column: 13, scope: !83)
!144 = !DILocation(line: 165, scope: !83)

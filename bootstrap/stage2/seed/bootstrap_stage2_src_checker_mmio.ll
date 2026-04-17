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

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @BitfieldInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @BitfieldInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldInfo.__field_get_backing_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %backing_type = load i64, ptr %f.ptr, align 8
  ret i64 %backing_type
}

define i64 @BitfieldInfo.__field_set_backing_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldInfo.__field_get_backing_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %backing_width = load i64, ptr %f.ptr, align 8
  ret i64 %backing_width
}

define i64 @BitfieldInfo.__field_set_backing_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldInfo.__field_get_field_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %field_count = load i64, ptr %f.ptr, align 8
  ret i64 %field_count
}

define i64 @BitfieldInfo.__field_set_field_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define void @Checker.register_bitfield(ptr %0, ptr %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %d = alloca ptr, align 8
  store ptr %1, ptr %d, align 8
  %d1 = load i64, ptr %d, align 8, !dbg !25
  %call = call i64 @BitfieldDecl.__field_get_pos(i64 %d1), !dbg !25
  %pos = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %pos, align 8, !dbg !25
    #dbg_declare(ptr %pos, !6, !DIExpression(), !26)
  %d2 = load i64, ptr %d, align 8, !dbg !27
  %call3 = call i64 @BitfieldDecl.__field_get_name(i64 %d2), !dbg !27
  %name = alloca i64, align 8, !dbg !27
  store i64 %call3, ptr %name, align 8, !dbg !27
    #dbg_declare(ptr %name, !8, !DIExpression(), !28)
  %d4 = load i64, ptr %d, align 8, !dbg !29
  %call5 = call i64 @BitfieldDecl.__field_get_backing_type(i64 %d4), !dbg !29
  %btype = alloca i64, align 8, !dbg !29
  store i64 %call5, ptr %btype, align 8, !dbg !29
    #dbg_declare(ptr %btype, !9, !DIExpression(), !30)
  %self6 = load i64, ptr %self, align 8, !dbg !31
  %a.ptr = inttoptr i64 %self6 to ptr, !dbg !31
  %a.ptr7 = inttoptr i64 %call5 to ptr, !dbg !31
  %call8 = call i64 @Checker.backing_type_width(ptr %a.ptr, ptr %a.ptr7), !dbg !31
  %width = alloca i64, align 8, !dbg !31
  store i64 %call8, ptr %width, align 8, !dbg !31
    #dbg_declare(ptr %width, !10, !DIExpression(), !32)
  %eq = icmp eq i64 %call8, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %self9 = load i64, ptr %self, align 8, !dbg !31
  %a.ptr10 = inttoptr i64 %call5 to ptr, !dbg !31
  %call11 = call ptr @__vela_string_concat(ptr %a.ptr10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !31
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !31
  %a.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !31
  %call13 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr12), !dbg !31
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !31
  %a.ptr15 = inttoptr i64 %call3 to ptr, !dbg !31
  %a.ptr16 = inttoptr i64 %r.nat14 to ptr, !dbg !31
  %call17 = call ptr @__vela_string_concat(ptr %a.ptr15, ptr %a.ptr16), !dbg !31
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !31
  %a.ptr19 = inttoptr i64 %r.nat18 to ptr, !dbg !31
  %call20 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), ptr %a.ptr19), !dbg !31
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !31
  %call22 = call i64 @Checker.error(i64 %self9, i64 %call, i64 %r.nat21), !dbg !31
  ret void, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %d23 = load i64, ptr %d, align 8, !dbg !34
  %call24 = call i64 @BitfieldDecl.__field_get_fields(i64 %d23), !dbg !34
  %fields = alloca i64, align 8, !dbg !34
  store i64 %call24, ptr %fields, align 8, !dbg !34
    #dbg_declare(ptr %fields, !11, !DIExpression(), !35)
  %call25 = call i64 @List.len(i64 %call24), !dbg !36
  %fcount = alloca i64, align 8, !dbg !36
  store i64 %call25, ptr %fcount, align 8, !dbg !36
    #dbg_declare(ptr %fcount, !12, !DIExpression(), !37)
  %used = alloca i64, align 8, !dbg !38
  store i64 0, ptr %used, align 8, !dbg !38
    #dbg_declare(ptr %used, !13, !DIExpression(), !39)
  %fi = alloca i64, align 8, !dbg !40
  store i64 0, ptr %fi, align 8, !dbg !40
    #dbg_declare(ptr %fi, !14, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %while.end104, %then80, %then57, %then37, %merge
  %fi26 = load i64, ptr %fi, align 8, !dbg !42
  %lt = icmp slt i64 %fi26, %call25, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond27 = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond27, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %fi28 = load i64, ptr %fi, align 8, !dbg !43
  %idx = call i64 @List.__index(i64 %call24, i64 %fi28), !dbg !43
  %f = alloca i64, align 8, !dbg !43
  store i64 %idx, ptr %f, align 8, !dbg !43
    #dbg_declare(ptr %f, !15, !DIExpression(), !44)
  %call29 = call i64 @BitfieldFieldDecl.__field_get_name(i64 %idx), !dbg !45
  %fname = alloca i64, align 8, !dbg !45
  store i64 %call29, ptr %fname, align 8, !dbg !45
    #dbg_declare(ptr %fname, !16, !DIExpression(), !46)
  %call30 = call i64 @BitfieldFieldDecl.__field_get_hi(i64 %idx), !dbg !47
  %hi = alloca i64, align 8, !dbg !47
  store i64 %call30, ptr %hi, align 8, !dbg !47
    #dbg_declare(ptr %hi, !17, !DIExpression(), !48)
  %call31 = call i64 @BitfieldFieldDecl.__field_get_lo(i64 %idx), !dbg !49
  %lo = alloca i64, align 8, !dbg !49
  store i64 %call31, ptr %lo, align 8, !dbg !49
    #dbg_declare(ptr %lo, !18, !DIExpression(), !50)
  %lt32 = icmp slt i64 %call31, 0, !dbg !49
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !49
  %or.l = trunc i64 %lt.i6433 to i1, !dbg !49
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !49

while.end:                                        ; preds = %while.cond
  %covered = alloca i64, align 8, !dbg !51
  store i64 0, ptr %covered, align 8, !dbg !51
    #dbg_declare(ptr %covered, !22, !DIExpression(), !52)
  %ci = alloca i64, align 8, !dbg !53
  store i64 0, ptr %ci, align 8, !dbg !53
    #dbg_declare(ptr %ci, !23, !DIExpression(), !54)
  br label %while.cond141, !dbg !55

or.rhs:                                           ; preds = %while.body
  %lt34 = icmp slt i64 %call30, 0, !dbg !49
  %lt.i6435 = zext i1 %lt34 to i64, !dbg !49
  br label %or.merge, !dbg !49

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %lt.i6435, %or.rhs ], !dbg !49
  %cond36 = trunc i64 %or to i1, !dbg !49
  br i1 %cond36, label %then37, label %else38, !dbg !49

then37:                                           ; preds = %or.merge
  %self40 = load i64, ptr %self, align 8, !dbg !49
  %a.ptr41 = inttoptr i64 %call29 to ptr, !dbg !49
  %call42 = call ptr @__vela_string_concat(ptr %a.ptr41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !49
  %a.ptr44 = inttoptr i64 %r.nat43 to ptr, !dbg !49
  %call45 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr %a.ptr44), !dbg !49
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !49
  %a.ptr47 = inttoptr i64 %call3 to ptr, !dbg !49
  %a.ptr48 = inttoptr i64 %r.nat46 to ptr, !dbg !49
  %call49 = call ptr @__vela_string_concat(ptr %a.ptr47, ptr %a.ptr48), !dbg !49
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !49
  %a.ptr51 = inttoptr i64 %r.nat50 to ptr, !dbg !49
  %call52 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr51), !dbg !49
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !49
  %call54 = call i64 @Checker.error(i64 %self40, i64 %call, i64 %r.nat53), !dbg !49
  %fi55 = load i64, ptr %fi, align 8, !dbg !56
  %add = add i64 %fi55, 1, !dbg !56
  store i64 %add, ptr %fi, align 8, !dbg !56
  br label %while.cond, !dbg !57

else38:                                           ; preds = %or.merge
  br label %merge39, !dbg !57

merge39:                                          ; preds = %else38, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else38 ], !dbg !57
  %ge = icmp sge i64 %call30, %call8, !dbg !57
  %ge.i64 = zext i1 %ge to i64, !dbg !57
  %cond56 = trunc i64 %ge.i64 to i1, !dbg !57
  br i1 %cond56, label %then57, label %else58, !dbg !57

post.cont:                                        ; No predecessors!
  br label %merge39, !dbg !57

then57:                                           ; preds = %merge39
  %self60 = load i64, ptr %self, align 8, !dbg !57
  %a.ptr61 = inttoptr i64 %call29 to ptr, !dbg !57
  %call62 = call ptr @__vela_string_concat(ptr %a.ptr61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !57
  %r.nat63 = ptrtoint ptr %call62 to i64, !dbg !57
  %a.ptr64 = inttoptr i64 %r.nat63 to ptr, !dbg !57
  %call65 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), ptr %a.ptr64), !dbg !57
  %r.nat66 = ptrtoint ptr %call65 to i64, !dbg !57
  %a.ptr67 = inttoptr i64 %call3 to ptr, !dbg !57
  %a.ptr68 = inttoptr i64 %r.nat66 to ptr, !dbg !57
  %call69 = call ptr @__vela_string_concat(ptr %a.ptr67, ptr %a.ptr68), !dbg !57
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !57
  %a.ptr71 = inttoptr i64 %r.nat70 to ptr, !dbg !57
  %call72 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), ptr %a.ptr71), !dbg !57
  %r.nat73 = ptrtoint ptr %call72 to i64, !dbg !57
  %call74 = call i64 @Checker.error(i64 %self60, i64 %call, i64 %r.nat73), !dbg !57
  %fi75 = load i64, ptr %fi, align 8, !dbg !58
  %add76 = add i64 %fi75, 1, !dbg !58
  store i64 %add76, ptr %fi, align 8, !dbg !58
  br label %while.cond, !dbg !59

else58:                                           ; preds = %merge39
  br label %merge59, !dbg !59

merge59:                                          ; preds = %else58, %post.cont77
  %ifval78 = phi i64 [ 0, %post.cont77 ], [ 0, %else58 ], !dbg !59
  %gt = icmp sgt i64 %call31, %call30, !dbg !59
  %gt.i64 = zext i1 %gt to i64, !dbg !59
  %cond79 = trunc i64 %gt.i64 to i1, !dbg !59
  br i1 %cond79, label %then80, label %else81, !dbg !59

post.cont77:                                      ; No predecessors!
  br label %merge59, !dbg !59

then80:                                           ; preds = %merge59
  %self83 = load i64, ptr %self, align 8, !dbg !59
  %a.ptr84 = inttoptr i64 %call29 to ptr, !dbg !59
  %call85 = call ptr @__vela_string_concat(ptr %a.ptr84, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !59
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !59
  %a.ptr87 = inttoptr i64 %r.nat86 to ptr, !dbg !59
  %call88 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), ptr %a.ptr87), !dbg !59
  %r.nat89 = ptrtoint ptr %call88 to i64, !dbg !59
  %a.ptr90 = inttoptr i64 %call3 to ptr, !dbg !59
  %a.ptr91 = inttoptr i64 %r.nat89 to ptr, !dbg !59
  %call92 = call ptr @__vela_string_concat(ptr %a.ptr90, ptr %a.ptr91), !dbg !59
  %r.nat93 = ptrtoint ptr %call92 to i64, !dbg !59
  %a.ptr94 = inttoptr i64 %r.nat93 to ptr, !dbg !59
  %call95 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), ptr %a.ptr94), !dbg !59
  %r.nat96 = ptrtoint ptr %call95 to i64, !dbg !59
  %call97 = call i64 @Checker.error(i64 %self83, i64 %call, i64 %r.nat96), !dbg !59
  %fi98 = load i64, ptr %fi, align 8, !dbg !60
  %add99 = add i64 %fi98, 1, !dbg !60
  store i64 %add99, ptr %fi, align 8, !dbg !60
  br label %while.cond, !dbg !61

else81:                                           ; preds = %merge59
  br label %merge82, !dbg !61

merge82:                                          ; preds = %else81, %post.cont100
  %ifval101 = phi i64 [ 0, %post.cont100 ], [ 0, %else81 ], !dbg !61
  %overlapped = alloca i64, align 8, !dbg !62
  store i64 0, ptr %overlapped, align 8, !dbg !62
    #dbg_declare(ptr %overlapped, !19, !DIExpression(), !63)
  %bit = alloca i64, align 8, !dbg !64
  store i64 %call31, ptr %bit, align 8, !dbg !64
    #dbg_declare(ptr %bit, !20, !DIExpression(), !65)
  br label %while.cond102, !dbg !66

post.cont100:                                     ; No predecessors!
  br label %merge82, !dbg !61

while.cond102:                                    ; preds = %merge112, %merge82
  %bit105 = load i64, ptr %bit, align 8, !dbg !66
  %le = icmp sle i64 %bit105, %call30, !dbg !66
  %le.i64 = zext i1 %le to i64, !dbg !66
  %cond106 = trunc i64 %le.i64 to i1, !dbg !66
  br i1 %cond106, label %while.body103, label %while.end104, !dbg !66

while.body103:                                    ; preds = %while.cond102
  %bit107 = load i64, ptr %bit, align 8, !dbg !67
  %shl = shl i64 1, %bit107, !dbg !67
  %mask = alloca i64, align 8, !dbg !67
  store i64 %shl, ptr %mask, align 8, !dbg !67
    #dbg_declare(ptr %mask, !21, !DIExpression(), !68)
  %used108 = load i64, ptr %used, align 8, !dbg !67
  %and = and i64 %used108, %shl, !dbg !67
  %ne = icmp ne i64 %and, 0, !dbg !67
  %ne.i64 = zext i1 %ne to i64, !dbg !67
  %cond109 = trunc i64 %ne.i64 to i1, !dbg !67
  br i1 %cond109, label %then110, label %else111, !dbg !67

while.end104:                                     ; preds = %while.cond102
  %fi139 = load i64, ptr %fi, align 8, !dbg !69
  %add140 = add i64 %fi139, 1, !dbg !69
  store i64 %add140, ptr %fi, align 8, !dbg !69
  br label %while.cond, !dbg !69

then110:                                          ; preds = %while.body103
  %overlapped113 = load i64, ptr %overlapped, align 8, !dbg !67
  %not.cmp = icmp eq i64 %overlapped113, 0, !dbg !67
  %not = zext i1 %not.cmp to i64, !dbg !67
  %cond114 = trunc i64 %not to i1, !dbg !67
  br i1 %cond114, label %then115, label %else116, !dbg !67

else111:                                          ; preds = %while.body103
  br label %merge112, !dbg !70

merge112:                                         ; preds = %else111, %merge117
  %ifval134 = phi i64 [ %ifval133, %merge117 ], [ 0, %else111 ], !dbg !70
  %used135 = load i64, ptr %used, align 8, !dbg !71
  %or136 = or i64 %used135, %shl, !dbg !71
  store i64 %or136, ptr %used, align 8, !dbg !71
  %bit137 = load i64, ptr %bit, align 8, !dbg !72
  %add138 = add i64 %bit137, 1, !dbg !72
  store i64 %add138, ptr %bit, align 8, !dbg !72
  br label %while.cond102, !dbg !72

then115:                                          ; preds = %then110
  %self118 = load i64, ptr %self, align 8, !dbg !67
  %a.ptr119 = inttoptr i64 %call29 to ptr, !dbg !67
  %call120 = call ptr @__vela_string_concat(ptr %a.ptr119, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !67
  %r.nat121 = ptrtoint ptr %call120 to i64, !dbg !67
  %a.ptr122 = inttoptr i64 %r.nat121 to ptr, !dbg !67
  %call123 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), ptr %a.ptr122), !dbg !67
  %r.nat124 = ptrtoint ptr %call123 to i64, !dbg !67
  %a.ptr125 = inttoptr i64 %call3 to ptr, !dbg !67
  %a.ptr126 = inttoptr i64 %r.nat124 to ptr, !dbg !67
  %call127 = call ptr @__vela_string_concat(ptr %a.ptr125, ptr %a.ptr126), !dbg !67
  %r.nat128 = ptrtoint ptr %call127 to i64, !dbg !67
  %a.ptr129 = inttoptr i64 %r.nat128 to ptr, !dbg !67
  %call130 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), ptr %a.ptr129), !dbg !67
  %r.nat131 = ptrtoint ptr %call130 to i64, !dbg !67
  %call132 = call i64 @Checker.error(i64 %self118, i64 %call, i64 %r.nat131), !dbg !67
  store i64 1, ptr %overlapped, align 8, !dbg !70
  br label %merge117, !dbg !70

else116:                                          ; preds = %then110
  br label %merge117, !dbg !70

merge117:                                         ; preds = %else116, %then115
  %ifval133 = phi i64 [ 1, %then115 ], [ 0, %else116 ], !dbg !70
  br label %merge112, !dbg !70

while.cond141:                                    ; preds = %merge158, %while.end
  %ci144 = load i64, ptr %ci, align 8, !dbg !55
  %lt145 = icmp slt i64 %ci144, %call8, !dbg !55
  %lt.i64146 = zext i1 %lt145 to i64, !dbg !55
  %cond147 = trunc i64 %lt.i64146 to i1, !dbg !55
  br i1 %cond147, label %while.body142, label %while.end143, !dbg !55

while.body142:                                    ; preds = %while.cond141
  %ci148 = load i64, ptr %ci, align 8, !dbg !73
  %shl149 = shl i64 1, %ci148, !dbg !73
  %mask150 = alloca i64, align 8, !dbg !73
  store i64 %shl149, ptr %mask150, align 8, !dbg !73
    #dbg_declare(ptr %mask150, !24, !DIExpression(), !74)
  %used151 = load i64, ptr %used, align 8, !dbg !73
  %and152 = and i64 %used151, %shl149, !dbg !73
  %ne153 = icmp ne i64 %and152, 0, !dbg !73
  %ne.i64154 = zext i1 %ne153 to i64, !dbg !73
  %cond155 = trunc i64 %ne.i64154 to i1, !dbg !73
  br i1 %cond155, label %then156, label %else157, !dbg !73

while.end143:                                     ; preds = %while.cond141
  %covered164 = load i64, ptr %covered, align 8, !dbg !75
  %ne165 = icmp ne i64 %covered164, %call8, !dbg !75
  %ne.i64166 = zext i1 %ne165 to i64, !dbg !75
  %cond167 = trunc i64 %ne.i64166 to i1, !dbg !75
  br i1 %cond167, label %then168, label %else169, !dbg !75

then156:                                          ; preds = %while.body142
  %covered159 = load i64, ptr %covered, align 8, !dbg !76
  %add160 = add i64 %covered159, 1, !dbg !76
  store i64 %add160, ptr %covered, align 8, !dbg !76
  br label %merge158, !dbg !76

else157:                                          ; preds = %while.body142
  br label %merge158, !dbg !76

merge158:                                         ; preds = %else157, %then156
  %ifval161 = phi i64 [ %add160, %then156 ], [ 0, %else157 ], !dbg !76
  %ci162 = load i64, ptr %ci, align 8, !dbg !75
  %add163 = add i64 %ci162, 1, !dbg !75
  store i64 %add163, ptr %ci, align 8, !dbg !75
  br label %while.cond141, !dbg !75

then168:                                          ; preds = %while.end143
  %self171 = load i64, ptr %self, align 8, !dbg !75
  %a.ptr172 = inttoptr i64 %call3 to ptr, !dbg !75
  %call173 = call ptr @__vela_string_concat(ptr %a.ptr172, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !75
  %r.nat174 = ptrtoint ptr %call173 to i64, !dbg !75
  %a.ptr175 = inttoptr i64 %r.nat174 to ptr, !dbg !75
  %call176 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), ptr %a.ptr175), !dbg !75
  %r.nat177 = ptrtoint ptr %call176 to i64, !dbg !75
  %call178 = call i64 @Checker.error(i64 %self171, i64 %call, i64 %r.nat177), !dbg !75
  br label %merge170, !dbg !75

else169:                                          ; preds = %while.end143
  br label %merge170, !dbg !75

merge170:                                         ; preds = %else169, %then168
  %ifval179 = phi i64 [ %call178, %then168 ], [ 0, %else169 ], !dbg !75
  %self180 = load i64, ptr %self, align 8, !dbg !75
  %xm.ptr = inttoptr i64 %self180 to ptr, !dbg !75
  %fget = call i64 @Checker.__field_get_bitfields(ptr %xm.ptr), !dbg !75
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 %call3, ptr %field, align 8, !dbg !75
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 %call5, ptr %field181, align 8, !dbg !75
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !75
  store i64 %call8, ptr %field182, align 8, !dbg !75
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !75
  store i64 %call25, ptr %field183, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  %call184 = call i64 @Map.set(i64 %fget, i64 %call3, i64 %struct.i64), !dbg !75
  ret void, !dbg !75
}

declare i64 @BitfieldDecl.__field_get_pos(i64)

declare i64 @BitfieldDecl.__field_get_name(i64)

declare i64 @BitfieldDecl.__field_get_backing_type(i64)

define i64 @Checker.backing_type_width(ptr %0, ptr %1) !dbg !77 {
entry:
  %self = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %self, align 8, !dbg !78
  %name = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %name, align 8, !dbg !78
  %name1 = load ptr, ptr %name, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !78
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !78
  %cond = trunc i64 %streq to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret i64 8, !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !93
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !93
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !93
  %cond5 = trunc i64 %streq4 to i1, !dbg !93
  br i1 %cond5, label %then6, label %else7, !dbg !93

then6:                                            ; preds = %merge
  ret i64 16, !dbg !94

else7:                                            ; preds = %merge
  br label %merge8, !dbg !94

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !94
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !94
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !94
  %cond12 = trunc i64 %streq11 to i1, !dbg !94
  br i1 %cond12, label %then13, label %else14, !dbg !94

then13:                                           ; preds = %merge8
  ret i64 32, !dbg !95

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !95

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !95
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !95
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !95
  %cond19 = trunc i64 %streq18 to i1, !dbg !95
  br i1 %cond19, label %then20, label %else21, !dbg !95

then20:                                           ; preds = %merge15
  ret i64 64, !dbg !96

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !96

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !96
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !96
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !96
  %cond26 = trunc i64 %streq25 to i1, !dbg !96
  br i1 %cond26, label %then27, label %else28, !dbg !96

then27:                                           ; preds = %merge22
  ret i64 8, !dbg !97

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !97

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !97
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !97
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !97
  %cond33 = trunc i64 %streq32 to i1, !dbg !97
  br i1 %cond33, label %then34, label %else35, !dbg !97

then34:                                           ; preds = %merge29
  ret i64 16, !dbg !98

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !98

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !98
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !98
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !98
  %cond40 = trunc i64 %streq39 to i1, !dbg !98
  br i1 %cond40, label %then41, label %else42, !dbg !98

then41:                                           ; preds = %merge36
  ret i64 32, !dbg !99

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !99

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !99
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !99
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !99
  %cond47 = trunc i64 %streq46 to i1, !dbg !99
  br i1 %cond47, label %then48, label %else49, !dbg !99

then48:                                           ; preds = %merge43
  ret i64 64, !dbg !100

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !100

merge50:                                          ; preds = %else49
  ret i64 0, !dbg !101
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @BitfieldDecl.__field_get_fields(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @BitfieldFieldDecl.__field_get_name(i64)

declare i64 @BitfieldFieldDecl.__field_get_hi(i64)

declare i64 @BitfieldFieldDecl.__field_get_lo(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @Checker.__field_get_bitfields(i64)

declare noalias ptr @malloc(i32)

define void @Checker.validate_register(ptr %0, ptr %1) !dbg !102 {
entry:
  %self = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %self, align 8, !dbg !75
  %d = alloca ptr, align 8, !dbg !75
  store ptr %1, ptr %d, align 8, !dbg !75
  %d1 = load i64, ptr %d, align 8, !dbg !108
  %call = call i64 @RegisterDecl.__field_get_pos(i64 %d1), !dbg !108
  %pos = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %pos, align 8, !dbg !108
    #dbg_declare(ptr %pos, !104, !DIExpression(), !109)
  %d2 = load i64, ptr %d, align 8, !dbg !110
  %call3 = call i64 @RegisterDecl.__field_get_name(i64 %d2), !dbg !110
  %name = alloca i64, align 8, !dbg !110
  store i64 %call3, ptr %name, align 8, !dbg !110
    #dbg_declare(ptr %name, !105, !DIExpression(), !111)
  %d4 = load i64, ptr %d, align 8, !dbg !112
  %call5 = call i64 @RegisterDecl.__field_get_bitfield_type(i64 %d4), !dbg !112
  %bf_type = alloca i64, align 8, !dbg !112
  store i64 %call5, ptr %bf_type, align 8, !dbg !112
    #dbg_declare(ptr %bf_type, !106, !DIExpression(), !113)
  %self6 = load i64, ptr %self, align 8, !dbg !114
  %xm.ptr = inttoptr i64 %self6 to ptr, !dbg !114
  %fget = call i64 @Checker.__field_get_bitfields(ptr %xm.ptr), !dbg !114
  %call7 = call i64 @Map.get(i64 %fget, i64 %call5), !dbg !114
  %found = alloca i64, align 8, !dbg !114
  store i64 %call7, ptr %found, align 8, !dbg !114
    #dbg_declare(ptr %found, !107, !DIExpression(), !115)
  %match.res = alloca i64, align 8, !dbg !114
  store i64 0, ptr %match.res, align 8, !dbg !114
  %tag = and i64 %call7, 255, !dbg !114
  %tag.val = call i64 @Option.Some(), !dbg !114
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !114
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !114

match.end:                                        ; preds = %match.arm8, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !114
  ret void, !dbg !114

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call7, 8, !dbg !114
  br label %match.end, !dbg !114

match.next:                                       ; preds = %entry
  %tag.val9 = call i64 @Option.None(), !dbg !114
  %match.cmp10 = icmp eq i64 %tag, %tag.val9, !dbg !114
  br i1 %match.cmp10, label %match.arm8, label %match.end, !dbg !114

match.arm8:                                       ; preds = %match.next
  %self11 = load i64, ptr %self, align 8, !dbg !114
  %a.ptr = inttoptr i64 %call5 to ptr, !dbg !114
  %call12 = call ptr @__vela_string_concat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !114
  %a.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !114
  %call14 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), ptr %a.ptr13), !dbg !114
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !114
  %a.ptr16 = inttoptr i64 %call3 to ptr, !dbg !114
  %a.ptr17 = inttoptr i64 %r.nat15 to ptr, !dbg !114
  %call18 = call ptr @__vela_string_concat(ptr %a.ptr16, ptr %a.ptr17), !dbg !114
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !114
  %a.ptr20 = inttoptr i64 %r.nat19 to ptr, !dbg !114
  %call21 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), ptr %a.ptr20), !dbg !114
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !114
  %call23 = call i64 @Checker.error(i64 %self11, i64 %call, i64 %r.nat22), !dbg !114
  store i64 %call23, ptr %match.res, align 8, !dbg !114
  br label %match.end, !dbg !114
}

declare i64 @RegisterDecl.__field_get_pos(i64)

declare i64 @RegisterDecl.__field_get_name(i64)

declare i64 @RegisterDecl.__field_get_bitfield_type(i64)

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define void @Checker.validate_periph(ptr %0, ptr %1) !dbg !79 {
entry:
  %self = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %self, align 8, !dbg !114
  %d = alloca ptr, align 8, !dbg !114
  store ptr %1, ptr %d, align 8, !dbg !114
  %d1 = load i64, ptr %d, align 8, !dbg !116
  %call = call i64 @PeriphDecl.__field_get_pos(i64 %d1), !dbg !116
  %pos = alloca i64, align 8, !dbg !116
  store i64 %call, ptr %pos, align 8, !dbg !116
    #dbg_declare(ptr %pos, !81, !DIExpression(), !117)
  %d2 = load i64, ptr %d, align 8, !dbg !118
  %call3 = call i64 @PeriphDecl.__field_get_name(i64 %d2), !dbg !118
  %name = alloca i64, align 8, !dbg !118
  store i64 %call3, ptr %name, align 8, !dbg !118
    #dbg_declare(ptr %name, !82, !DIExpression(), !119)
  %d4 = load i64, ptr %d, align 8, !dbg !120
  %call5 = call i64 @PeriphDecl.__field_get_entries(i64 %d4), !dbg !120
  %entries = alloca i64, align 8, !dbg !120
  store i64 %call5, ptr %entries, align 8, !dbg !120
    #dbg_declare(ptr %entries, !83, !DIExpression(), !121)
  %call6 = call i64 @List.len(i64 %call5), !dbg !122
  %ecount = alloca i64, align 8, !dbg !122
  store i64 %call6, ptr %ecount, align 8, !dbg !122
    #dbg_declare(ptr %ecount, !84, !DIExpression(), !123)
  %seen_names = alloca i64, align 8, !dbg !124
  %call7 = call i64 @Map.new(), !dbg !124
  store i64 %call7, ptr %seen_names, align 8, !dbg !124
    #dbg_declare(ptr %seen_names, !85, !DIExpression(), !125)
  %ei = alloca i64, align 8, !dbg !126
  store i64 0, ptr %ei, align 8, !dbg !126
    #dbg_declare(ptr %ei, !86, !DIExpression(), !127)
  br label %while.cond, !dbg !128

while.cond:                                       ; preds = %match.end38, %entry
  %ei8 = load i64, ptr %ei, align 8, !dbg !128
  %lt = icmp slt i64 %ei8, %call6, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond, label %while.body, label %while.end, !dbg !128

while.body:                                       ; preds = %while.cond
  %ei9 = load i64, ptr %ei, align 8, !dbg !129
  %idx = call i64 @List.__index(i64 %call5, i64 %ei9), !dbg !129
  %entry10 = alloca i64, align 8, !dbg !129
  store i64 %idx, ptr %entry10, align 8, !dbg !129
    #dbg_declare(ptr %entry10, !87, !DIExpression(), !130)
  %call11 = call i64 @PeriphRegEntry.__field_get_name(i64 %idx), !dbg !131
  %ename = alloca i64, align 8, !dbg !131
  store i64 %call11, ptr %ename, align 8, !dbg !131
    #dbg_declare(ptr %ename, !88, !DIExpression(), !132)
  %call12 = call i64 @PeriphRegEntry.__field_get_pos(i64 %idx), !dbg !133
  %epos = alloca i64, align 8, !dbg !133
  store i64 %call12, ptr %epos, align 8, !dbg !133
    #dbg_declare(ptr %epos, !89, !DIExpression(), !134)
  %call13 = call i64 @PeriphRegEntry.__field_get_bitfield_type(i64 %idx), !dbg !135
  %etype = alloca i64, align 8, !dbg !135
  store i64 %call13, ptr %etype, align 8, !dbg !135
    #dbg_declare(ptr %etype, !90, !DIExpression(), !136)
  %seen_names14 = load i64, ptr %seen_names, align 8, !dbg !137
  %call15 = call i64 @Map.get(i64 %seen_names14, i64 %call11), !dbg !137
  %dup = alloca i64, align 8, !dbg !137
  store i64 %call15, ptr %dup, align 8, !dbg !137
    #dbg_declare(ptr %dup, !91, !DIExpression(), !138)
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %tag = and i64 %call15, 255, !dbg !137
  %tag.val = call i64 @Option.Some(), !dbg !137
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

while.end:                                        ; preds = %while.cond
  ret void, !dbg !78

match.end:                                        ; preds = %match.arm29, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !137
  %self34 = load i64, ptr %self, align 8, !dbg !139
  %xm.ptr = inttoptr i64 %self34 to ptr, !dbg !139
  %fget = call i64 @Checker.__field_get_bitfields(ptr %xm.ptr), !dbg !139
  %call35 = call i64 @Map.get(i64 %fget, i64 %call13), !dbg !139
  %found = alloca i64, align 8, !dbg !139
  store i64 %call35, ptr %found, align 8, !dbg !139
    #dbg_declare(ptr %found, !92, !DIExpression(), !140)
  %match.res36 = alloca i64, align 8, !dbg !139
  store i64 0, ptr %match.res36, align 8, !dbg !139
  %tag37 = and i64 %call35, 255, !dbg !139
  %tag.val40 = call i64 @Option.Some(), !dbg !139
  %match.cmp41 = icmp eq i64 %tag37, %tag.val40, !dbg !139
  br i1 %match.cmp41, label %match.arm39, label %match.next42, !dbg !139

match.arm:                                        ; preds = %while.body
  %payload = ashr i64 %call15, 8, !dbg !137
  %self16 = load i64, ptr %self, align 8, !dbg !137
  %a.ptr = inttoptr i64 %call11 to ptr, !dbg !137
  %call17 = call ptr @__vela_string_concat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !137
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !137
  %a.ptr18 = inttoptr i64 %r.nat to ptr, !dbg !137
  %call19 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), ptr %a.ptr18), !dbg !137
  %r.nat20 = ptrtoint ptr %call19 to i64, !dbg !137
  %a.ptr21 = inttoptr i64 %call3 to ptr, !dbg !137
  %a.ptr22 = inttoptr i64 %r.nat20 to ptr, !dbg !137
  %call23 = call ptr @__vela_string_concat(ptr %a.ptr21, ptr %a.ptr22), !dbg !137
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !137
  %a.ptr25 = inttoptr i64 %r.nat24 to ptr, !dbg !137
  %call26 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), ptr %a.ptr25), !dbg !137
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !137
  %call28 = call i64 @Checker.error(i64 %self16, i64 %call12, i64 %r.nat27), !dbg !137
  store i64 %call28, ptr %match.res, align 8, !dbg !137
  br label %match.end, !dbg !137

match.next:                                       ; preds = %while.body
  %tag.val30 = call i64 @Option.None(), !dbg !137
  %match.cmp31 = icmp eq i64 %tag, %tag.val30, !dbg !137
  br i1 %match.cmp31, label %match.arm29, label %match.end, !dbg !137

match.arm29:                                      ; preds = %match.next
  %seen_names32 = load i64, ptr %seen_names, align 8, !dbg !137
  %call33 = call i64 @Map.set(i64 %seen_names32, i64 %call11, i64 1), !dbg !137
  store i64 %call33, ptr %match.res, align 8, !dbg !137
  br label %match.end, !dbg !137

match.end38:                                      ; preds = %match.arm44, %match.next42, %match.arm39
  %match.val69 = load i64, ptr %match.res36, align 8, !dbg !139
  %ei70 = load i64, ptr %ei, align 8, !dbg !78
  %add = add i64 %ei70, 1, !dbg !78
  store i64 %add, ptr %ei, align 8, !dbg !78
  br label %while.cond, !dbg !78

match.arm39:                                      ; preds = %match.end
  %payload43 = ashr i64 %call35, 8, !dbg !139
  br label %match.end38, !dbg !139

match.next42:                                     ; preds = %match.end
  %tag.val45 = call i64 @Option.None(), !dbg !139
  %match.cmp46 = icmp eq i64 %tag37, %tag.val45, !dbg !139
  br i1 %match.cmp46, label %match.arm44, label %match.end38, !dbg !139

match.arm44:                                      ; preds = %match.next42
  %self47 = load i64, ptr %self, align 8, !dbg !139
  %a.ptr48 = inttoptr i64 %call13 to ptr, !dbg !139
  %call49 = call ptr @__vela_string_concat(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !139
  %r.nat50 = ptrtoint ptr %call49 to i64, !dbg !139
  %a.ptr51 = inttoptr i64 %r.nat50 to ptr, !dbg !139
  %call52 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), ptr %a.ptr51), !dbg !139
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !139
  %a.ptr54 = inttoptr i64 %call11 to ptr, !dbg !139
  %a.ptr55 = inttoptr i64 %r.nat53 to ptr, !dbg !139
  %call56 = call ptr @__vela_string_concat(ptr %a.ptr54, ptr %a.ptr55), !dbg !139
  %r.nat57 = ptrtoint ptr %call56 to i64, !dbg !139
  %a.ptr58 = inttoptr i64 %r.nat57 to ptr, !dbg !139
  %call59 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr58), !dbg !139
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !139
  %a.ptr61 = inttoptr i64 %call3 to ptr, !dbg !139
  %a.ptr62 = inttoptr i64 %r.nat60 to ptr, !dbg !139
  %call63 = call ptr @__vela_string_concat(ptr %a.ptr61, ptr %a.ptr62), !dbg !139
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !139
  %a.ptr65 = inttoptr i64 %r.nat64 to ptr, !dbg !139
  %call66 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), ptr %a.ptr65), !dbg !139
  %r.nat67 = ptrtoint ptr %call66 to i64, !dbg !139
  %call68 = call i64 @Checker.error(i64 %self47, i64 %call12, i64 %r.nat67), !dbg !139
  store i64 %call68, ptr %match.res36, align 8, !dbg !139
  br label %match.end38, !dbg !139
}

declare i64 @PeriphDecl.__field_get_pos(i64)

declare i64 @PeriphDecl.__field_get_name(i64)

declare i64 @PeriphDecl.__field_get_entries(i64)

declare i64 @Map.new()

declare i64 @PeriphRegEntry.__field_get_name(i64)

declare i64 @PeriphRegEntry.__field_get_pos(i64)

declare i64 @PeriphRegEntry.__field_get_bitfield_type(i64)

declare i64 @str_eq(ptr, ptr)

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
!26 = !DILocation(line: 33, scope: !2)
!27 = !DILocation(line: 34, column: 9, scope: !2)
!28 = !DILocation(line: 34, scope: !2)
!29 = !DILocation(line: 35, column: 9, scope: !2)
!30 = !DILocation(line: 35, scope: !2)
!31 = !DILocation(line: 38, column: 9, scope: !2)
!32 = !DILocation(line: 38, scope: !2)
!33 = !DILocation(line: 41, column: 13, scope: !2)
!34 = !DILocation(line: 45, column: 9, scope: !2)
!35 = !DILocation(line: 45, scope: !2)
!36 = !DILocation(line: 46, column: 9, scope: !2)
!37 = !DILocation(line: 46, scope: !2)
!38 = !DILocation(line: 49, column: 9, scope: !2)
!39 = !DILocation(line: 49, scope: !2)
!40 = !DILocation(line: 50, column: 9, scope: !2)
!41 = !DILocation(line: 50, scope: !2)
!42 = !DILocation(line: 51, column: 9, scope: !2)
!43 = !DILocation(line: 52, column: 13, scope: !2)
!44 = !DILocation(line: 52, scope: !2)
!45 = !DILocation(line: 53, column: 13, scope: !2)
!46 = !DILocation(line: 53, scope: !2)
!47 = !DILocation(line: 54, column: 13, scope: !2)
!48 = !DILocation(line: 54, scope: !2)
!49 = !DILocation(line: 55, column: 13, scope: !2)
!50 = !DILocation(line: 55, scope: !2)
!51 = !DILocation(line: 92, column: 9, scope: !2)
!52 = !DILocation(line: 92, scope: !2)
!53 = !DILocation(line: 93, column: 9, scope: !2)
!54 = !DILocation(line: 93, scope: !2)
!55 = !DILocation(line: 94, column: 9, scope: !2)
!56 = !DILocation(line: 60, column: 20, scope: !2)
!57 = !DILocation(line: 61, column: 17, scope: !2)
!58 = !DILocation(line: 65, column: 20, scope: !2)
!59 = !DILocation(line: 66, column: 17, scope: !2)
!60 = !DILocation(line: 70, column: 20, scope: !2)
!61 = !DILocation(line: 71, column: 17, scope: !2)
!62 = !DILocation(line: 75, column: 13, scope: !2)
!63 = !DILocation(line: 75, scope: !2)
!64 = !DILocation(line: 76, column: 13, scope: !2)
!65 = !DILocation(line: 76, scope: !2)
!66 = !DILocation(line: 77, column: 13, scope: !2)
!67 = !DILocation(line: 78, column: 17, scope: !2)
!68 = !DILocation(line: 78, scope: !2)
!69 = !DILocation(line: 88, column: 16, scope: !2)
!70 = !DILocation(line: 82, column: 36, scope: !2)
!71 = !DILocation(line: 85, column: 22, scope: !2)
!72 = !DILocation(line: 86, column: 21, scope: !2)
!73 = !DILocation(line: 95, column: 13, scope: !2)
!74 = !DILocation(line: 95, scope: !2)
!75 = !DILocation(line: 99, column: 16, scope: !2)
!76 = !DILocation(line: 97, column: 25, scope: !2)
!77 = distinct !DISubprogram(name: "Checker.backing_type_width", linkageName: "Checker.backing_type_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 173, column: 16, scope: !79)
!79 = distinct !DISubprogram(name: "Checker.validate_periph", linkageName: "Checker.validate_periph", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92}
!81 = !DILocalVariable(name: "pos", scope: !79, file: !1, line: 137, type: !7)
!82 = !DILocalVariable(name: "name", scope: !79, file: !1, line: 138, type: !7)
!83 = !DILocalVariable(name: "entries", scope: !79, file: !1, line: 140, type: !7)
!84 = !DILocalVariable(name: "ecount", scope: !79, file: !1, line: 141, type: !7)
!85 = !DILocalVariable(name: "seen_names", scope: !79, file: !1, line: 144, type: !7)
!86 = !DILocalVariable(name: "ei", scope: !79, file: !1, line: 146, type: !7)
!87 = !DILocalVariable(name: "entry", scope: !79, file: !1, line: 148, type: !7)
!88 = !DILocalVariable(name: "ename", scope: !79, file: !1, line: 149, type: !7)
!89 = !DILocalVariable(name: "epos", scope: !79, file: !1, line: 150, type: !7)
!90 = !DILocalVariable(name: "etype", scope: !79, file: !1, line: 151, type: !7)
!91 = !DILocalVariable(name: "dup", scope: !79, file: !1, line: 154, type: !7)
!92 = !DILocalVariable(name: "found", scope: !79, file: !1, line: 165, type: !7)
!93 = !DILocation(line: 182, column: 27, scope: !77)
!94 = !DILocation(line: 183, column: 28, scope: !77)
!95 = !DILocation(line: 184, column: 28, scope: !77)
!96 = !DILocation(line: 185, column: 28, scope: !77)
!97 = !DILocation(line: 186, column: 27, scope: !77)
!98 = !DILocation(line: 187, column: 28, scope: !77)
!99 = !DILocation(line: 188, column: 28, scope: !77)
!100 = !DILocation(line: 189, column: 28, scope: !77)
!101 = !DILocation(line: 190, column: 9, scope: !77)
!102 = distinct !DISubprogram(name: "Checker.validate_register", linkageName: "Checker.validate_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106, !107}
!104 = !DILocalVariable(name: "pos", scope: !102, file: !1, line: 119, type: !7)
!105 = !DILocalVariable(name: "name", scope: !102, file: !1, line: 120, type: !7)
!106 = !DILocalVariable(name: "bf_type", scope: !102, file: !1, line: 121, type: !7)
!107 = !DILocalVariable(name: "found", scope: !102, file: !1, line: 123, type: !7)
!108 = !DILocation(line: 119, column: 9, scope: !102)
!109 = !DILocation(line: 119, scope: !102)
!110 = !DILocation(line: 120, column: 9, scope: !102)
!111 = !DILocation(line: 120, scope: !102)
!112 = !DILocation(line: 121, column: 9, scope: !102)
!113 = !DILocation(line: 121, scope: !102)
!114 = !DILocation(line: 123, column: 9, scope: !102)
!115 = !DILocation(line: 123, scope: !102)
!116 = !DILocation(line: 137, column: 9, scope: !79)
!117 = !DILocation(line: 137, scope: !79)
!118 = !DILocation(line: 138, column: 9, scope: !79)
!119 = !DILocation(line: 138, scope: !79)
!120 = !DILocation(line: 140, column: 9, scope: !79)
!121 = !DILocation(line: 140, scope: !79)
!122 = !DILocation(line: 141, column: 9, scope: !79)
!123 = !DILocation(line: 141, scope: !79)
!124 = !DILocation(line: 144, column: 9, scope: !79)
!125 = !DILocation(line: 144, scope: !79)
!126 = !DILocation(line: 146, column: 9, scope: !79)
!127 = !DILocation(line: 146, scope: !79)
!128 = !DILocation(line: 147, column: 9, scope: !79)
!129 = !DILocation(line: 148, column: 13, scope: !79)
!130 = !DILocation(line: 148, scope: !79)
!131 = !DILocation(line: 149, column: 13, scope: !79)
!132 = !DILocation(line: 149, scope: !79)
!133 = !DILocation(line: 150, column: 13, scope: !79)
!134 = !DILocation(line: 150, scope: !79)
!135 = !DILocation(line: 151, column: 13, scope: !79)
!136 = !DILocation(line: 151, scope: !79)
!137 = !DILocation(line: 154, column: 13, scope: !79)
!138 = !DILocation(line: 154, scope: !79)
!139 = !DILocation(line: 165, column: 13, scope: !79)
!140 = !DILocation(line: 165, scope: !79)

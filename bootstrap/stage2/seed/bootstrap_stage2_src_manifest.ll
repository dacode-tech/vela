; ModuleID = 'bootstrap/stage2/src/manifest.vl'
source_filename = "bootstrap/stage2/src/manifest.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"vela: warning: could not open --struct-types \00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"vela: loaded \00" }>
@.vstr.6 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c" struct-field entries for \00" }>
@.vstr.7 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c" types (P-LIVE-050)\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i32 @__libc_open(i64, i32, i32)

declare i64 @__libc_read(i32, i64, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_lseek(i32, i64, i32)

declare i64 @__vela_page_alloc(i64)

declare void @eprint(ptr)

declare void @eprintln(ptr)

declare ptr @__vela_i64_to_string(i64)

define ptr @read_struct_types_file(i64 %0, ptr %1) !dbg !2 {
entry:
  %path_cstr = alloca i64, align 8
  store i64 %0, ptr %path_cstr, align 8
  %path = alloca ptr, align 8
  store ptr %1, ptr %path, align 8
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !11
  %call = call i32 @__libc_open(i64 %path_cstr1, i32 0, i32 0), !dbg !11
  %p.nat = sext i32 %call to i64, !dbg !11
  %fd = alloca i64, align 8, !dbg !11
  store i64 %p.nat, ptr %fd, align 8, !dbg !11
    #dbg_declare(ptr %fd, !6, !DIExpression(), !12)
  %lt = icmp slt i64 %p.nat, 0, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !11
  %path2 = load ptr, ptr %path, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %path2 to i64, !dbg !11
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !11
  call void @eprintln(ptr %a.ptr), !dbg !11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.nat to i32, !dbg !14
  %call3 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !14
  %size = alloca i64, align 8, !dbg !14
  store i64 %call3, ptr %size, align 8, !dbg !14
    #dbg_declare(ptr %size, !8, !DIExpression(), !15)
  %a.i324 = trunc i64 %p.nat to i32, !dbg !14
  %call5 = call i64 @__libc_lseek(i32 %a.i324, i64 0, i32 0), !dbg !14
  %le = icmp sle i64 %call3, 0, !dbg !14
  %le.i64 = zext i1 %le to i64, !dbg !14
  %cond6 = trunc i64 %le.i64 to i1, !dbg !14
  br i1 %cond6, label %then7, label %else8, !dbg !14

then7:                                            ; preds = %merge
  %a.i3210 = trunc i64 %p.nat to i32, !dbg !14
  %call11 = call i32 @__libc_close(i32 %a.i3210), !dbg !14
  %p.nat12 = sext i32 %call11 to i64, !dbg !14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !16

else8:                                            ; preds = %merge
  br label %merge9, !dbg !16

merge9:                                           ; preds = %else8
  %add = add i64 %call3, 1, !dbg !17
  %call13 = call i64 @__vela_page_alloc(i64 %add), !dbg !17
  %buf = alloca i64, align 8, !dbg !17
  store i64 %call13, ptr %buf, align 8, !dbg !17
    #dbg_declare(ptr %buf, !9, !DIExpression(), !18)
  %eq = icmp eq i64 %call13, 0, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond14, label %then15, label %else16, !dbg !17

then15:                                           ; preds = %merge9
  %a.i3218 = trunc i64 %p.nat to i32, !dbg !17
  %call19 = call i32 @__libc_close(i32 %a.i3218), !dbg !17
  %p.nat20 = sext i32 %call19 to i64, !dbg !17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !19

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !19

merge17:                                          ; preds = %else16
  %a.i3221 = trunc i64 %p.nat to i32, !dbg !20
  %call22 = call i64 @__libc_read(i32 %a.i3221, i64 %call13, i64 %call3), !dbg !20
  %n = alloca i64, align 8, !dbg !20
  store i64 %call22, ptr %n, align 8, !dbg !20
    #dbg_declare(ptr %n, !10, !DIExpression(), !21)
  %a.i3223 = trunc i64 %p.nat to i32, !dbg !20
  %call24 = call i32 @__libc_close(i32 %a.i3223), !dbg !20
  %p.nat25 = sext i32 %call24 to i64, !dbg !20
  %lt26 = icmp slt i64 %call22, 0, !dbg !22
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !22
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !22
  br i1 %cond28, label %then29, label %else30, !dbg !22

then29:                                           ; preds = %merge17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !23

else30:                                           ; preds = %merge17
  br label %merge31, !dbg !23

merge31:                                          ; preds = %else30
  %add32 = add i64 %call13, %call22, !dbg !23
  %mul = mul i64 0, %add32, !dbg !23
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call13, i64 %call22), !dbg !24
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24
}

declare ptr @__vela_string_from_ptr_len(ptr, i64)

define void @load_struct_types_manifest(ptr %0, ptr %1) !dbg !25 {
entry:
  %ctx = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %ctx, align 8, !dbg !24
  %content = alloca ptr, align 8, !dbg !24
  store ptr %1, ptr %content, align 8, !dbg !24
  %content1 = load ptr, ptr %content, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !37
  %call = call i64 @len(i64 %v.i64), !dbg !37
  %clen = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %clen, align 8, !dbg !37
    #dbg_declare(ptr %clen, !27, !DIExpression(), !38)
  %eq = icmp eq i64 %call, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret void, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %max_index_types = alloca i64, align 8, !dbg !40
  %call2 = call i64 @List.new(), !dbg !40
  store i64 %call2, ptr %max_index_types, align 8, !dbg !40
    #dbg_declare(ptr %max_index_types, !28, !DIExpression(), !41)
  %max_index_values = alloca i64, align 8, !dbg !42
  %call3 = call i64 @List.new(), !dbg !42
  store i64 %call3, ptr %max_index_values, align 8, !dbg !42
    #dbg_declare(ptr %max_index_values, !29, !DIExpression(), !43)
  %line_start = alloca i64, align 8, !dbg !44
  store i64 0, ptr %line_start, align 8, !dbg !44
    #dbg_declare(ptr %line_start, !30, !DIExpression(), !45)
  %pos = alloca i64, align 8, !dbg !46
  store i64 0, ptr %pos, align 8, !dbg !46
    #dbg_declare(ptr %pos, !31, !DIExpression(), !47)
  %loaded = alloca i64, align 8, !dbg !48
  store i64 0, ptr %loaded, align 8, !dbg !48
    #dbg_declare(ptr %loaded, !32, !DIExpression(), !49)
  br label %while.cond, !dbg !50

while.cond:                                       ; preds = %merge29, %merge
  %pos4 = load i64, ptr %pos, align 8, !dbg !50
  %le = icmp sle i64 %pos4, %call, !dbg !50
  %le.i64 = zext i1 %le to i64, !dbg !50
  %cond5 = trunc i64 %le.i64 to i1, !dbg !50
  br i1 %cond5, label %while.body, label %while.end, !dbg !50

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !51
  store i64 0, ptr %is_nl, align 8, !dbg !51
    #dbg_declare(ptr %is_nl, !33, !DIExpression(), !52)
  %pos6 = load i64, ptr %pos, align 8, !dbg !51
  %lt = icmp slt i64 %pos6, %call, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond7, label %then8, label %else9, !dbg !51

while.end:                                        ; preds = %while.cond
  %ti = alloca i64, align 8, !dbg !53
  store i64 0, ptr %ti, align 8, !dbg !53
    #dbg_declare(ptr %ti, !36, !DIExpression(), !54)
  br label %while.cond60, !dbg !55

then8:                                            ; preds = %while.body
  %content11 = load ptr, ptr %content, align 8, !dbg !51
  %v.i6412 = ptrtoint ptr %content11 to i64, !dbg !51
  %pos13 = load i64, ptr %pos, align 8, !dbg !51
  %call14 = call i64 @byte_at(i64 %v.i6412, i64 %pos13), !dbg !51
  %eq15 = icmp eq i64 %call14, 10, !dbg !51
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !51
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !51
  br i1 %cond17, label %then18, label %else19, !dbg !51

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !56

merge10:                                          ; preds = %else9, %merge20
  %ifval21 = phi i64 [ %ifval, %merge20 ], [ 0, %else9 ], !dbg !56
  %pos22 = load i64, ptr %pos, align 8, !dbg !57
  %eq23 = icmp eq i64 %pos22, %call, !dbg !57
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !57
  %at_end = alloca i64, align 8, !dbg !57
  store i64 %eq.i6424, ptr %at_end, align 8, !dbg !57
    #dbg_declare(ptr %at_end, !34, !DIExpression(), !58)
  %is_nl25 = load i64, ptr %is_nl, align 8, !dbg !57
  %or.l = trunc i64 %is_nl25 to i1, !dbg !57
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !57

then18:                                           ; preds = %then8
  store i64 1, ptr %is_nl, align 8, !dbg !56
  br label %merge20, !dbg !56

else19:                                           ; preds = %then8
  br label %merge20, !dbg !56

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ 1, %then18 ], [ 0, %else19 ], !dbg !56
  br label %merge10, !dbg !56

or.rhs:                                           ; preds = %merge10
  br label %or.merge, !dbg !57

or.merge:                                         ; preds = %or.rhs, %merge10
  %or = phi i64 [ 1, %merge10 ], [ %eq.i6424, %or.rhs ], !dbg !57
  %cond26 = trunc i64 %or to i1, !dbg !57
  br i1 %cond26, label %then27, label %else28, !dbg !57

then27:                                           ; preds = %or.merge
  %pos30 = load i64, ptr %pos, align 8, !dbg !57
  %line_start31 = load i64, ptr %line_start, align 8, !dbg !57
  %gt = icmp sgt i64 %pos30, %line_start31, !dbg !57
  %gt.i64 = zext i1 %gt to i64, !dbg !57
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !57
  br i1 %cond32, label %then33, label %else34, !dbg !57

else28:                                           ; preds = %or.merge
  br label %merge29, !dbg !59

merge29:                                          ; preds = %else28, %merge35
  %ifval57 = phi i64 [ %add56, %merge35 ], [ 0, %else28 ], !dbg !59
  %pos58 = load i64, ptr %pos, align 8, !dbg !60
  %add59 = add i64 %pos58, 1, !dbg !60
  store i64 %add59, ptr %pos, align 8, !dbg !60
  br label %while.cond, !dbg !60

then33:                                           ; preds = %then27
  %content36 = load ptr, ptr %content, align 8, !dbg !61
  %v.i6437 = ptrtoint ptr %content36 to i64, !dbg !61
  %line_start38 = load i64, ptr %line_start, align 8, !dbg !61
  %pos39 = load i64, ptr %pos, align 8, !dbg !61
  %call40 = call ptr @slice(i64 %v.i6437, i64 %line_start38, i64 %pos39), !dbg !61
  %r.nat = ptrtoint ptr %call40 to i64, !dbg !61
  %line = alloca i64, align 8, !dbg !61
  store i64 %r.nat, ptr %line, align 8, !dbg !61
    #dbg_declare(ptr %line, !35, !DIExpression(), !62)
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !61
  %max_index_types42 = load i64, ptr %max_index_types, align 8, !dbg !61
  %max_index_values43 = load i64, ptr %max_index_values, align 8, !dbg !61
  %a.ptr = inttoptr i64 %ctx41 to ptr, !dbg !61
  %a.ptr44 = inttoptr i64 %r.nat to ptr, !dbg !61
  %a.ptr45 = inttoptr i64 %max_index_types42 to ptr, !dbg !61
  %a.ptr46 = inttoptr i64 %max_index_values43 to ptr, !dbg !61
  %call47 = call i1 @parse_one_line(ptr %a.ptr, ptr %a.ptr44, ptr %a.ptr45, ptr %a.ptr46), !dbg !61
  %p.nat = zext i1 %call47 to i64, !dbg !61
  %cond48 = trunc i64 %p.nat to i1, !dbg !61
  br i1 %cond48, label %then49, label %else50, !dbg !61

else34:                                           ; preds = %then27
  br label %merge35, !dbg !63

merge35:                                          ; preds = %else34, %merge51
  %ifval54 = phi i64 [ %ifval53, %merge51 ], [ 0, %else34 ], !dbg !63
  %pos55 = load i64, ptr %pos, align 8, !dbg !59
  %add56 = add i64 %pos55, 1, !dbg !59
  store i64 %add56, ptr %line_start, align 8, !dbg !59
  br label %merge29, !dbg !59

then49:                                           ; preds = %then33
  %loaded52 = load i64, ptr %loaded, align 8, !dbg !63
  %add = add i64 %loaded52, 1, !dbg !63
  store i64 %add, ptr %loaded, align 8, !dbg !63
  br label %merge51, !dbg !63

else50:                                           ; preds = %then33
  br label %merge51, !dbg !63

merge51:                                          ; preds = %else50, %then49
  %ifval53 = phi i64 [ %add, %then49 ], [ 0, %else50 ], !dbg !63
  br label %merge35, !dbg !63

while.cond60:                                     ; preds = %while.body61, %while.end
  %ti63 = load i64, ptr %ti, align 8, !dbg !55
  %max_index_types64 = load i64, ptr %max_index_types, align 8, !dbg !55
  %call65 = call i64 @List.len(i64 %max_index_types64), !dbg !55
  %lt66 = icmp slt i64 %ti63, %call65, !dbg !55
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !55
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !55
  br i1 %cond68, label %while.body61, label %while.end62, !dbg !55

while.body61:                                     ; preds = %while.cond60
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !55
  %max_index_types70 = load i64, ptr %max_index_types, align 8, !dbg !55
  %ti71 = load i64, ptr %ti, align 8, !dbg !55
  %idx = call i64 @List.__index(i64 %max_index_types70, i64 %ti71), !dbg !55
  %max_index_values72 = load i64, ptr %max_index_values, align 8, !dbg !55
  %ti73 = load i64, ptr %ti, align 8, !dbg !55
  %idx74 = call i64 @List.__index(i64 %max_index_values72, i64 %ti73), !dbg !55
  %add75 = add i64 %idx74, 1, !dbg !55
  %call76 = call i64 @CodegenCtx.register_struct_count(i64 %ctx69, i64 %idx, i64 %add75), !dbg !55
  %ti77 = load i64, ptr %ti, align 8, !dbg !64
  %add78 = add i64 %ti77, 1, !dbg !64
  store i64 %add78, ptr %ti, align 8, !dbg !64
  br label %while.cond60, !dbg !64

while.end62:                                      ; preds = %while.cond60
  %loaded79 = load i64, ptr %loaded, align 8, !dbg !64
  %gt80 = icmp sgt i64 %loaded79, 0, !dbg !64
  %gt.i6481 = zext i1 %gt80 to i64, !dbg !64
  %cond82 = trunc i64 %gt.i6481 to i1, !dbg !64
  br i1 %cond82, label %then83, label %else84, !dbg !64

then83:                                           ; preds = %while.end62
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %loaded86 = load i64, ptr %loaded, align 8, !dbg !64
  %call87 = call ptr @__vela_i64_to_string(i64 %loaded86), !dbg !64
  %r.nat88 = ptrtoint ptr %call87 to i64, !dbg !64
  %a.ptr89 = inttoptr i64 %r.nat88 to ptr, !dbg !64
  call void @eprint(ptr %a.ptr89), !dbg !64
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %max_index_types90 = load i64, ptr %max_index_types, align 8, !dbg !64
  %call91 = call i64 @List.len(i64 %max_index_types90), !dbg !64
  %call92 = call ptr @__vela_i64_to_string(i64 %call91), !dbg !64
  %r.nat93 = ptrtoint ptr %call92 to i64, !dbg !64
  %a.ptr94 = inttoptr i64 %r.nat93 to ptr, !dbg !64
  call void @eprint(ptr %a.ptr94), !dbg !64
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !64
  br label %merge85, !dbg !64

else84:                                           ; preds = %while.end62
  br label %merge85, !dbg !64

merge85:                                          ; preds = %else84, %then83
  %ifval95 = phi i64 [ 0, %then83 ], [ 0, %else84 ], !dbg !64
  ret void, !dbg !64
}

declare i64 @len(ptr)

declare i64 @List.new()

declare i64 @byte_at(ptr, i64)

declare ptr @slice(ptr, i64, i64)

define internal i1 @parse_one_line(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !65 {
entry:
  %ctx = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %ctx, align 8, !dbg !64
  %line = alloca ptr, align 8, !dbg !64
  store ptr %1, ptr %line, align 8, !dbg !64
  %types = alloca ptr, align 8, !dbg !64
  store ptr %2, ptr %types, align 8, !dbg !64
  %counts = alloca ptr, align 8, !dbg !64
  store ptr %3, ptr %counts, align 8, !dbg !64
  %line1 = load ptr, ptr %line, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !80
  %call = call i64 @len(i64 %v.i64), !dbg !80
  %llen = alloca i64, align 8, !dbg !80
  store i64 %call, ptr %llen, align 8, !dbg !80
    #dbg_declare(ptr %llen, !67, !DIExpression(), !81)
  %eq = icmp eq i64 %call, 0, !dbg !80
  %eq.i64 = zext i1 %eq to i64, !dbg !80
  %cond = trunc i64 %eq.i64 to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  ret i1 false, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !82
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !82
  %call4 = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !82
  %eq5 = icmp eq i64 %call4, 35, !dbg !82
  %eq.i646 = zext i1 %eq5 to i64, !dbg !82
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !82
  br i1 %cond7, label %then8, label %else9, !dbg !82

then8:                                            ; preds = %merge
  ret i1 false, !dbg !83

else9:                                            ; preds = %merge
  br label %merge10, !dbg !83

merge10:                                          ; preds = %else9
  %fields = alloca i64, align 8, !dbg !84
  %call11 = call i64 @List.new(), !dbg !84
  store i64 %call11, ptr %fields, align 8, !dbg !84
    #dbg_declare(ptr %fields, !68, !DIExpression(), !85)
  %fstart = alloca i64, align 8, !dbg !86
  store i64 0, ptr %fstart, align 8, !dbg !86
    #dbg_declare(ptr %fstart, !69, !DIExpression(), !87)
  %i = alloca i64, align 8, !dbg !88
  store i64 0, ptr %i, align 8, !dbg !88
    #dbg_declare(ptr %i, !70, !DIExpression(), !89)
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %merge36, %merge10
  %i12 = load i64, ptr %i, align 8, !dbg !90
  %le = icmp sle i64 %i12, %call, !dbg !90
  %le.i64 = zext i1 %le to i64, !dbg !90
  %cond13 = trunc i64 %le.i64 to i1, !dbg !90
  br i1 %cond13, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %i14 = load i64, ptr %i, align 8, !dbg !91
  %eq15 = icmp eq i64 %i14, %call, !dbg !91
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !91
  %at_end = alloca i64, align 8, !dbg !91
  store i64 %eq.i6416, ptr %at_end, align 8, !dbg !91
    #dbg_declare(ptr %at_end, !71, !DIExpression(), !92)
  %is_tab = alloca i64, align 8, !dbg !93
  store i64 0, ptr %is_tab, align 8, !dbg !93
    #dbg_declare(ptr %is_tab, !72, !DIExpression(), !94)
  %not.cmp = icmp eq i64 %eq.i6416, 0, !dbg !93
  %not = zext i1 %not.cmp to i64, !dbg !93
  %cond17 = trunc i64 %not to i1, !dbg !93
  br i1 %cond17, label %then18, label %else19, !dbg !93

while.end:                                        ; preds = %while.cond
  %fields57 = load i64, ptr %fields, align 8, !dbg !95
  %call58 = call i64 @List.len(i64 %fields57), !dbg !95
  %lt = icmp slt i64 %call58, 4, !dbg !95
  %lt.i64 = zext i1 %lt to i64, !dbg !95
  %cond59 = trunc i64 %lt.i64 to i1, !dbg !95
  br i1 %cond59, label %then60, label %else61, !dbg !95

then18:                                           ; preds = %while.body
  %line21 = load ptr, ptr %line, align 8, !dbg !93
  %v.i6422 = ptrtoint ptr %line21 to i64, !dbg !93
  %i23 = load i64, ptr %i, align 8, !dbg !93
  %call24 = call i64 @byte_at(i64 %v.i6422, i64 %i23), !dbg !93
  %eq25 = icmp eq i64 %call24, 9, !dbg !93
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !93
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !93
  br i1 %cond27, label %then28, label %else29, !dbg !93

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !96

merge20:                                          ; preds = %else19, %merge30
  %ifval31 = phi i64 [ %ifval, %merge30 ], [ 0, %else19 ], !dbg !96
  %is_tab32 = load i64, ptr %is_tab, align 8, !dbg !96
  %or.l = trunc i64 %is_tab32 to i1, !dbg !96
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !96

then28:                                           ; preds = %then18
  store i64 1, ptr %is_tab, align 8, !dbg !96
  br label %merge30, !dbg !96

else29:                                           ; preds = %then18
  br label %merge30, !dbg !96

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ 1, %then28 ], [ 0, %else29 ], !dbg !96
  br label %merge20, !dbg !96

or.rhs:                                           ; preds = %merge20
  br label %or.merge, !dbg !96

or.merge:                                         ; preds = %or.rhs, %merge20
  %or = phi i64 [ 1, %merge20 ], [ %eq.i6416, %or.rhs ], !dbg !96
  %cond33 = trunc i64 %or to i1, !dbg !96
  br i1 %cond33, label %then34, label %else35, !dbg !96

then34:                                           ; preds = %or.merge
  %i37 = load i64, ptr %i, align 8, !dbg !96
  %fstart38 = load i64, ptr %fstart, align 8, !dbg !96
  %gt = icmp sgt i64 %i37, %fstart38, !dbg !96
  %gt.i64 = zext i1 %gt to i64, !dbg !96
  %cond39 = trunc i64 %gt.i64 to i1, !dbg !96
  br i1 %cond39, label %then40, label %else41, !dbg !96

else35:                                           ; preds = %or.merge
  br label %merge36, !dbg !97

merge36:                                          ; preds = %else35, %merge42
  %ifval54 = phi i64 [ %add, %merge42 ], [ 0, %else35 ], !dbg !97
  %i55 = load i64, ptr %i, align 8, !dbg !95
  %add56 = add i64 %i55, 1, !dbg !95
  store i64 %add56, ptr %i, align 8, !dbg !95
  br label %while.cond, !dbg !95

then40:                                           ; preds = %then34
  %fields43 = load i64, ptr %fields, align 8, !dbg !96
  %line44 = load ptr, ptr %line, align 8, !dbg !96
  %v.i6445 = ptrtoint ptr %line44 to i64, !dbg !96
  %fstart46 = load i64, ptr %fstart, align 8, !dbg !96
  %i47 = load i64, ptr %i, align 8, !dbg !96
  %call48 = call ptr @slice(i64 %v.i6445, i64 %fstart46, i64 %i47), !dbg !96
  %r.nat = ptrtoint ptr %call48 to i64, !dbg !96
  %call49 = call i64 @List.push(i64 %fields43, i64 %r.nat), !dbg !96
  br label %merge42, !dbg !96

else41:                                           ; preds = %then34
  %fields50 = load i64, ptr %fields, align 8, !dbg !96
  %call51 = call i64 @List.push(i64 %fields50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !96
  br label %merge42, !dbg !96

merge42:                                          ; preds = %else41, %then40
  %ifval52 = phi i64 [ %call49, %then40 ], [ %call51, %else41 ], !dbg !96
  %i53 = load i64, ptr %i, align 8, !dbg !97
  %add = add i64 %i53, 1, !dbg !97
  store i64 %add, ptr %fstart, align 8, !dbg !97
  br label %merge36, !dbg !97

then60:                                           ; preds = %while.end
  ret i1 false, !dbg !98

else61:                                           ; preds = %while.end
  br label %merge62, !dbg !98

merge62:                                          ; preds = %else61
  %fields63 = load i64, ptr %fields, align 8, !dbg !99
  %idx = call i64 @List.__index(i64 %fields63, i64 0), !dbg !99
  %ty = alloca i64, align 8, !dbg !99
  store i64 %idx, ptr %ty, align 8, !dbg !99
    #dbg_declare(ptr %ty, !73, !DIExpression(), !100)
  %fields64 = load i64, ptr %fields, align 8, !dbg !101
  %idx65 = call i64 @List.__index(i64 %fields64, i64 1), !dbg !101
  %fld = alloca i64, align 8, !dbg !101
  store i64 %idx65, ptr %fld, align 8, !dbg !101
    #dbg_declare(ptr %fld, !74, !DIExpression(), !102)
  %fields66 = load i64, ptr %fields, align 8, !dbg !103
  %idx67 = call i64 @List.__index(i64 %fields66, i64 2), !dbg !103
  %ftype = alloca i64, align 8, !dbg !103
  store i64 %idx67, ptr %ftype, align 8, !dbg !103
    #dbg_declare(ptr %ftype, !75, !DIExpression(), !104)
  %fields68 = load i64, ptr %fields, align 8, !dbg !105
  %idx69 = call i64 @List.__index(i64 %fields68, i64 3), !dbg !105
  %idx_str = alloca i64, align 8, !dbg !105
  store i64 %idx69, ptr %idx_str, align 8, !dbg !105
    #dbg_declare(ptr %idx_str, !76, !DIExpression(), !106)
  %call70 = call i64 @List.len(i64 %idx), !dbg !105
  %eq71 = icmp eq i64 %call70, 0, !dbg !105
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !105
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !105
  br i1 %cond73, label %then74, label %else75, !dbg !105

then74:                                           ; preds = %merge62
  ret i1 false, !dbg !107

else75:                                           ; preds = %merge62
  br label %merge76, !dbg !107

merge76:                                          ; preds = %else75
  %call77 = call i64 @List.len(i64 %idx65), !dbg !107
  %eq78 = icmp eq i64 %call77, 0, !dbg !107
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !107
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !107
  br i1 %cond80, label %then81, label %else82, !dbg !107

then81:                                           ; preds = %merge76
  ret i1 false, !dbg !108

else82:                                           ; preds = %merge76
  br label %merge83, !dbg !108

merge83:                                          ; preds = %else82
  %a.ptr = inttoptr i64 %idx69 to ptr, !dbg !109
  %call84 = call i64 @parse_u64_str(ptr %a.ptr), !dbg !109
  %idx85 = alloca i64, align 8, !dbg !109
  store i64 %call84, ptr %idx85, align 8, !dbg !109
    #dbg_declare(ptr %idx85, !77, !DIExpression(), !110)
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !109
  %call87 = call i64 @CodegenCtx.register_struct_field(i64 %ctx86, i64 %idx, i64 %idx65, i64 %call84, i64 %idx67), !dbg !109
  %ti = alloca i64, align 8, !dbg !111
  store i64 0, ptr %ti, align 8, !dbg !111
    #dbg_declare(ptr %ti, !78, !DIExpression(), !112)
  %found = alloca i64, align 8, !dbg !113
  store i64 0, ptr %found, align 8, !dbg !113
    #dbg_declare(ptr %found, !79, !DIExpression(), !114)
  br label %while.cond88, !dbg !115

while.cond88:                                     ; preds = %merge105, %merge83
  %ti91 = load i64, ptr %ti, align 8, !dbg !115
  %types92 = load i64, ptr %types, align 8, !dbg !115
  %call93 = call i64 @List.len(i64 %types92), !dbg !115
  %lt94 = icmp slt i64 %ti91, %call93, !dbg !115
  %lt.i6495 = zext i1 %lt94 to i64, !dbg !115
  %cond96 = trunc i64 %lt.i6495 to i1, !dbg !115
  br i1 %cond96, label %while.body89, label %while.end90, !dbg !115

while.body89:                                     ; preds = %while.cond88
  %types97 = load i64, ptr %types, align 8, !dbg !115
  %ti98 = load i64, ptr %ti, align 8, !dbg !115
  %idx99 = call i64 @List.__index(i64 %types97, i64 %ti98), !dbg !115
  %eq100 = icmp eq i64 %idx99, %idx, !dbg !115
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !115
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !115
  br i1 %cond102, label %then103, label %else104, !dbg !115

while.end90:                                      ; preds = %while.cond88
  %found124 = load i64, ptr %found, align 8, !dbg !116
  %not.cmp125 = icmp eq i64 %found124, 0, !dbg !116
  %not126 = zext i1 %not.cmp125 to i64, !dbg !116
  %cond127 = trunc i64 %not126 to i1, !dbg !116
  br i1 %cond127, label %then128, label %else129, !dbg !116

then103:                                          ; preds = %while.body89
  %counts106 = load i64, ptr %counts, align 8, !dbg !115
  %ti107 = load i64, ptr %ti, align 8, !dbg !115
  %idx108 = call i64 @List.__index(i64 %counts106, i64 %ti107), !dbg !115
  %lt109 = icmp slt i64 %idx108, %call84, !dbg !115
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !115
  %cond111 = trunc i64 %lt.i64110 to i1, !dbg !115
  br i1 %cond111, label %then112, label %else113, !dbg !115

else104:                                          ; preds = %while.body89
  %ti121 = load i64, ptr %ti, align 8, !dbg !116
  %add122 = add i64 %ti121, 1, !dbg !116
  store i64 %add122, ptr %ti, align 8, !dbg !116
  br label %merge105, !dbg !116

merge105:                                         ; preds = %else104, %merge114
  %ifval123 = phi i64 [ %call120, %merge114 ], [ %add122, %else104 ], !dbg !116
  br label %while.cond88, !dbg !116

then112:                                          ; preds = %then103
  %counts115 = load i64, ptr %counts, align 8, !dbg !117
  %ti116 = load i64, ptr %ti, align 8, !dbg !117
  %idx117 = call i64 @List.__index(i64 %counts115, i64 %ti116), !dbg !117
  br label %merge114, !dbg !117

else113:                                          ; preds = %then103
  br label %merge114, !dbg !117

merge114:                                         ; preds = %else113, %then112
  %ifval118 = phi i64 [ %call84, %then112 ], [ 0, %else113 ], !dbg !117
  store i64 1, ptr %found, align 8, !dbg !118
  %types119 = load i64, ptr %types, align 8, !dbg !119
  %call120 = call i64 @List.len(i64 %types119), !dbg !119
  store i64 %call120, ptr %ti, align 8, !dbg !119
  br label %merge105, !dbg !119

then128:                                          ; preds = %while.end90
  %types131 = load i64, ptr %types, align 8, !dbg !116
  %call132 = call i64 @List.push(i64 %types131, i64 %idx), !dbg !116
  %counts133 = load i64, ptr %counts, align 8, !dbg !116
  %call134 = call i64 @List.push(i64 %counts133, i64 %call84), !dbg !116
  br label %merge130, !dbg !116

else129:                                          ; preds = %while.end90
  br label %merge130, !dbg !116

merge130:                                         ; preds = %else129, %then128
  %ifval135 = phi i64 [ %call134, %then128 ], [ 0, %else129 ], !dbg !116
  ret i1 true, !dbg !120
}

declare i64 @List.len(i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define internal i64 @parse_u64_str(ptr %0) !dbg !121 {
entry:
  %s = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %s, align 8, !dbg !120
  %n = alloca i64, align 8, !dbg !127
  store i64 0, ptr %n, align 8, !dbg !127
    #dbg_declare(ptr %n, !123, !DIExpression(), !128)
  %i = alloca i64, align 8, !dbg !129
  store i64 0, ptr %i, align 8, !dbg !129
    #dbg_declare(ptr %i, !124, !DIExpression(), !130)
  %s1 = load ptr, ptr %s, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !131
  %call = call i64 @len(i64 %v.i64), !dbg !131
  %slen = alloca i64, align 8, !dbg !131
  store i64 %call, ptr %slen, align 8, !dbg !131
    #dbg_declare(ptr %slen, !125, !DIExpression(), !132)
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !133
  %lt = icmp slt i64 %i2, %call, !dbg !133
  %lt.i64 = zext i1 %lt to i64, !dbg !133
  %cond = trunc i64 %lt.i64 to i1, !dbg !133
  br i1 %cond, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !134
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !134
  %i5 = load i64, ptr %i, align 8, !dbg !134
  %call6 = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !134
  %b = alloca i64, align 8, !dbg !134
  store i64 %call6, ptr %b, align 8, !dbg !134
    #dbg_declare(ptr %b, !126, !DIExpression(), !135)
  %lt7 = icmp slt i64 %call6, 48, !dbg !134
  %lt.i648 = zext i1 %lt7 to i64, !dbg !134
  %or.l = trunc i64 %lt.i648 to i1, !dbg !134
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !134

while.end:                                        ; preds = %while.cond
  %n14 = load i64, ptr %n, align 8, !dbg !136
  ret i64 %n14, !dbg !136

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call6, 57, !dbg !134
  %gt.i64 = zext i1 %gt to i64, !dbg !134
  br label %or.merge, !dbg !134

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !134
  %cond9 = trunc i64 %or to i1, !dbg !134
  br i1 %cond9, label %then, label %else, !dbg !134

then:                                             ; preds = %or.merge
  %n10 = load i64, ptr %n, align 8, !dbg !137
  ret i64 %n10, !dbg !137

else:                                             ; preds = %or.merge
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %n11 = load i64, ptr %n, align 8, !dbg !138
  %mul = mul i64 %n11, 10, !dbg !138
  %sub = sub i64 %call6, 48, !dbg !138
  %add = add i64 %mul, %sub, !dbg !138
  store i64 %add, ptr %n, align 8, !dbg !138
  %i12 = load i64, ptr %i, align 8, !dbg !139
  %add13 = add i64 %i12, 1, !dbg !139
  store i64 %add13, ptr %i, align 8, !dbg !139
  br label %while.cond, !dbg !139
}

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/manifest.vl", directory: ".")
!2 = distinct !DISubprogram(name: "read_struct_types_file", linkageName: "read_struct_types_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "fd", scope: !2, file: !1, line: 34, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "size", scope: !2, file: !1, line: 40, type: !7)
!9 = !DILocalVariable(name: "buf", scope: !2, file: !1, line: 46, type: !7)
!10 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 51, type: !7)
!11 = !DILocation(line: 34, column: 5, scope: !2)
!12 = !DILocation(line: 34, scope: !2)
!13 = !DILocation(line: 38, column: 9, scope: !2)
!14 = !DILocation(line: 40, column: 5, scope: !2)
!15 = !DILocation(line: 40, scope: !2)
!16 = !DILocation(line: 44, column: 9, scope: !2)
!17 = !DILocation(line: 46, column: 5, scope: !2)
!18 = !DILocation(line: 46, scope: !2)
!19 = !DILocation(line: 49, column: 9, scope: !2)
!20 = !DILocation(line: 51, column: 5, scope: !2)
!21 = !DILocation(line: 51, scope: !2)
!22 = !DILocation(line: 56, column: 16, scope: !2)
!23 = !DILocation(line: 54, column: 9, scope: !2)
!24 = !DILocation(line: 57, column: 5, scope: !2)
!25 = distinct !DISubprogram(name: "load_struct_types_manifest", linkageName: "load_struct_types_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28, !29, !30, !31, !32, !33, !34, !35, !36}
!27 = !DILocalVariable(name: "clen", scope: !25, file: !1, line: 64, type: !7)
!28 = !DILocalVariable(name: "max_index_types", scope: !25, file: !1, line: 67, type: !7)
!29 = !DILocalVariable(name: "max_index_values", scope: !25, file: !1, line: 68, type: !7)
!30 = !DILocalVariable(name: "line_start", scope: !25, file: !1, line: 70, type: !7)
!31 = !DILocalVariable(name: "pos", scope: !25, file: !1, line: 71, type: !7)
!32 = !DILocalVariable(name: "loaded", scope: !25, file: !1, line: 72, type: !7)
!33 = !DILocalVariable(name: "is_nl", scope: !25, file: !1, line: 74, type: !7)
!34 = !DILocalVariable(name: "at_end", scope: !25, file: !1, line: 80, type: !7)
!35 = !DILocalVariable(name: "line", scope: !25, file: !1, line: 83, type: !7)
!36 = !DILocalVariable(name: "ti", scope: !25, file: !1, line: 93, type: !7)
!37 = !DILocation(line: 64, column: 5, scope: !25)
!38 = !DILocation(line: 64, scope: !25)
!39 = !DILocation(line: 65, column: 20, scope: !25)
!40 = !DILocation(line: 67, column: 5, scope: !25)
!41 = !DILocation(line: 67, scope: !25)
!42 = !DILocation(line: 68, column: 5, scope: !25)
!43 = !DILocation(line: 68, scope: !25)
!44 = !DILocation(line: 70, column: 5, scope: !25)
!45 = !DILocation(line: 70, scope: !25)
!46 = !DILocation(line: 71, column: 5, scope: !25)
!47 = !DILocation(line: 71, scope: !25)
!48 = !DILocation(line: 72, column: 5, scope: !25)
!49 = !DILocation(line: 72, scope: !25)
!50 = !DILocation(line: 73, column: 5, scope: !25)
!51 = !DILocation(line: 74, column: 9, scope: !25)
!52 = !DILocation(line: 74, scope: !25)
!53 = !DILocation(line: 93, column: 5, scope: !25)
!54 = !DILocation(line: 93, scope: !25)
!55 = !DILocation(line: 94, column: 5, scope: !25)
!56 = !DILocation(line: 77, column: 23, scope: !25)
!57 = !DILocation(line: 80, column: 9, scope: !25)
!58 = !DILocation(line: 80, scope: !25)
!59 = !DILocation(line: 88, column: 24, scope: !25)
!60 = !DILocation(line: 90, column: 13, scope: !25)
!61 = !DILocation(line: 83, column: 17, scope: !25)
!62 = !DILocation(line: 83, scope: !25)
!63 = !DILocation(line: 85, column: 28, scope: !25)
!64 = !DILocation(line: 96, column: 12, scope: !25)
!65 = distinct !DISubprogram(name: "parse_one_line", linkageName: "parse_one_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79}
!67 = !DILocalVariable(name: "llen", scope: !65, file: !1, line: 109, type: !7)
!68 = !DILocalVariable(name: "fields", scope: !65, file: !1, line: 113, type: !7)
!69 = !DILocalVariable(name: "fstart", scope: !65, file: !1, line: 114, type: !7)
!70 = !DILocalVariable(name: "i", scope: !65, file: !1, line: 115, type: !7)
!71 = !DILocalVariable(name: "at_end", scope: !65, file: !1, line: 117, type: !7)
!72 = !DILocalVariable(name: "is_tab", scope: !65, file: !1, line: 118, type: !7)
!73 = !DILocalVariable(name: "ty", scope: !65, file: !1, line: 135, type: !7)
!74 = !DILocalVariable(name: "fld", scope: !65, file: !1, line: 136, type: !7)
!75 = !DILocalVariable(name: "ftype", scope: !65, file: !1, line: 137, type: !7)
!76 = !DILocalVariable(name: "idx_str", scope: !65, file: !1, line: 138, type: !7)
!77 = !DILocalVariable(name: "idx", scope: !65, file: !1, line: 141, type: !7)
!78 = !DILocalVariable(name: "ti", scope: !65, file: !1, line: 145, type: !7)
!79 = !DILocalVariable(name: "found", scope: !65, file: !1, line: 146, type: !7)
!80 = !DILocation(line: 109, column: 5, scope: !65)
!81 = !DILocation(line: 109, scope: !65)
!82 = !DILocation(line: 110, column: 20, scope: !65)
!83 = !DILocation(line: 111, column: 32, scope: !65)
!84 = !DILocation(line: 113, column: 5, scope: !65)
!85 = !DILocation(line: 113, scope: !65)
!86 = !DILocation(line: 114, column: 5, scope: !65)
!87 = !DILocation(line: 114, scope: !65)
!88 = !DILocation(line: 115, column: 5, scope: !65)
!89 = !DILocation(line: 115, scope: !65)
!90 = !DILocation(line: 116, column: 5, scope: !65)
!91 = !DILocation(line: 117, column: 9, scope: !65)
!92 = !DILocation(line: 117, scope: !65)
!93 = !DILocation(line: 118, column: 9, scope: !65)
!94 = !DILocation(line: 118, scope: !65)
!95 = !DILocation(line: 132, column: 11, scope: !65)
!96 = !DILocation(line: 121, column: 24, scope: !65)
!97 = !DILocation(line: 130, column: 20, scope: !65)
!98 = !DILocation(line: 134, column: 27, scope: !65)
!99 = !DILocation(line: 135, column: 5, scope: !65)
!100 = !DILocation(line: 135, scope: !65)
!101 = !DILocation(line: 136, column: 5, scope: !65)
!102 = !DILocation(line: 136, scope: !65)
!103 = !DILocation(line: 137, column: 5, scope: !65)
!104 = !DILocation(line: 137, scope: !65)
!105 = !DILocation(line: 138, column: 5, scope: !65)
!106 = !DILocation(line: 138, scope: !65)
!107 = !DILocation(line: 139, column: 24, scope: !65)
!108 = !DILocation(line: 140, column: 25, scope: !65)
!109 = !DILocation(line: 141, column: 5, scope: !65)
!110 = !DILocation(line: 141, scope: !65)
!111 = !DILocation(line: 145, column: 5, scope: !65)
!112 = !DILocation(line: 145, scope: !65)
!113 = !DILocation(line: 146, column: 5, scope: !65)
!114 = !DILocation(line: 146, scope: !65)
!115 = !DILocation(line: 147, column: 5, scope: !65)
!116 = !DILocation(line: 155, column: 16, scope: !65)
!117 = !DILocation(line: 150, column: 28, scope: !65)
!118 = !DILocation(line: 152, column: 19, scope: !65)
!119 = !DILocation(line: 153, column: 16, scope: !65)
!120 = !DILocation(line: 162, column: 5, scope: !65)
!121 = distinct !DISubprogram(name: "parse_u64_str", linkageName: "parse_u64_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124, !125, !126}
!123 = !DILocalVariable(name: "n", scope: !121, file: !1, line: 166, type: !7)
!124 = !DILocalVariable(name: "i", scope: !121, file: !1, line: 167, type: !7)
!125 = !DILocalVariable(name: "slen", scope: !121, file: !1, line: 168, type: !7)
!126 = !DILocalVariable(name: "b", scope: !121, file: !1, line: 170, type: !7)
!127 = !DILocation(line: 166, column: 5, scope: !121)
!128 = !DILocation(line: 166, scope: !121)
!129 = !DILocation(line: 167, column: 5, scope: !121)
!130 = !DILocation(line: 167, scope: !121)
!131 = !DILocation(line: 168, column: 5, scope: !121)
!132 = !DILocation(line: 168, scope: !121)
!133 = !DILocation(line: 169, column: 5, scope: !121)
!134 = !DILocation(line: 170, column: 9, scope: !121)
!135 = !DILocation(line: 170, scope: !121)
!136 = !DILocation(line: 177, column: 5, scope: !121)
!137 = !DILocation(line: 172, column: 13, scope: !121)
!138 = !DILocation(line: 174, column: 11, scope: !121)
!139 = !DILocation(line: 175, column: 11, scope: !121)

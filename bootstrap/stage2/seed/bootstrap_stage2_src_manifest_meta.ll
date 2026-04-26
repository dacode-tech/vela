; ModuleID = 'bootstrap/stage2/src/manifest_meta.vl'
source_filename = "bootstrap/stage2/src/manifest_meta.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela: warning: could not open --dep-meta \00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"vela: loaded vlmeta: fn=\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" struct=\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" enum=\00" }>
@.vstr.8 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" skipped=\00" }>
@.vstr.9 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c" (P-LIVE-050 Phase 5b)\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&ref\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i32 @__libc_open(i64, i32, i32)

declare i64 @__libc_read(i32, i64, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_lseek(i32, i64, i32)

declare i64 @__vela_page_alloc(i64)

declare void @eprint(ptr)

declare void @eprintln(ptr)

declare ptr @__vela_i64_to_string(i64)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @strlen(ptr)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @abi_is_typed()

define ptr @read_dep_meta_file(i64 %0, ptr %1) !dbg !2 {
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
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !11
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

define void @load_vlmeta(ptr %0, ptr %1) !dbg !25 {
entry:
  %ctx = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %ctx, align 8, !dbg !24
  %content = alloca ptr, align 8, !dbg !24
  store ptr %1, ptr %content, align 8, !dbg !24
  %content1 = load ptr, ptr %content, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !38
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !38
  %call = call i64 @strlen(ptr %a.ptr), !dbg !38
  %clen = alloca i64, align 8, !dbg !38
  store i64 %call, ptr %clen, align 8, !dbg !38
    #dbg_declare(ptr %clen, !27, !DIExpression(), !39)
  %eq = icmp eq i64 %call, 0, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret void, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %loaded_fn = alloca i64, align 8, !dbg !41
  store i64 0, ptr %loaded_fn, align 8, !dbg !41
    #dbg_declare(ptr %loaded_fn, !28, !DIExpression(), !42)
  %loaded_struct = alloca i64, align 8, !dbg !43
  store i64 0, ptr %loaded_struct, align 8, !dbg !43
    #dbg_declare(ptr %loaded_struct, !29, !DIExpression(), !44)
  %loaded_enum = alloca i64, align 8, !dbg !45
  store i64 0, ptr %loaded_enum, align 8, !dbg !45
    #dbg_declare(ptr %loaded_enum, !30, !DIExpression(), !46)
  %skipped = alloca i64, align 8, !dbg !47
  store i64 0, ptr %skipped, align 8, !dbg !47
    #dbg_declare(ptr %skipped, !31, !DIExpression(), !48)
  %line_start = alloca i64, align 8, !dbg !49
  store i64 0, ptr %line_start, align 8, !dbg !49
    #dbg_declare(ptr %line_start, !32, !DIExpression(), !50)
  %pos = alloca i64, align 8, !dbg !51
  store i64 0, ptr %pos, align 8, !dbg !51
    #dbg_declare(ptr %pos, !33, !DIExpression(), !52)
  br label %while.cond, !dbg !53

while.cond:                                       ; preds = %merge27, %merge
  %pos2 = load i64, ptr %pos, align 8, !dbg !53
  %le = icmp sle i64 %pos2, %call, !dbg !53
  %le.i64 = zext i1 %le to i64, !dbg !53
  %cond3 = trunc i64 %le.i64 to i1, !dbg !53
  br i1 %cond3, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %is_nl = alloca i64, align 8, !dbg !54
  store i64 0, ptr %is_nl, align 8, !dbg !54
    #dbg_declare(ptr %is_nl, !34, !DIExpression(), !55)
  %pos4 = load i64, ptr %pos, align 8, !dbg !54
  %lt = icmp slt i64 %pos4, %call, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond5, label %then6, label %else7, !dbg !54

while.end:                                        ; preds = %while.cond
  %loaded_fn84 = load i64, ptr %loaded_fn, align 8, !dbg !56
  %gt85 = icmp sgt i64 %loaded_fn84, 0, !dbg !56
  %gt.i6486 = zext i1 %gt85 to i64, !dbg !56
  %or.l87 = trunc i64 %gt.i6486 to i1, !dbg !56
  br i1 %or.l87, label %or.merge89, label %or.rhs88, !dbg !56

then6:                                            ; preds = %while.body
  %content9 = load ptr, ptr %content, align 8, !dbg !54
  %v.i6410 = ptrtoint ptr %content9 to i64, !dbg !54
  %pos11 = load i64, ptr %pos, align 8, !dbg !54
  %call12 = call i64 @byte_at(i64 %v.i6410, i64 %pos11), !dbg !54
  %eq13 = icmp eq i64 %call12, 10, !dbg !54
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !54
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !54
  br i1 %cond15, label %then16, label %else17, !dbg !54

else7:                                            ; preds = %while.body
  br label %merge8, !dbg !57

merge8:                                           ; preds = %else7, %merge18
  %ifval19 = phi i64 [ %ifval, %merge18 ], [ 0, %else7 ], !dbg !57
  %pos20 = load i64, ptr %pos, align 8, !dbg !58
  %eq21 = icmp eq i64 %pos20, %call, !dbg !58
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !58
  %at_end = alloca i64, align 8, !dbg !58
  store i64 %eq.i6422, ptr %at_end, align 8, !dbg !58
    #dbg_declare(ptr %at_end, !35, !DIExpression(), !59)
  %is_nl23 = load i64, ptr %is_nl, align 8, !dbg !58
  %or.l = trunc i64 %is_nl23 to i1, !dbg !58
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !58

then16:                                           ; preds = %then6
  store i64 1, ptr %is_nl, align 8, !dbg !57
  br label %merge18, !dbg !57

else17:                                           ; preds = %then6
  br label %merge18, !dbg !57

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !57
  br label %merge8, !dbg !57

or.rhs:                                           ; preds = %merge8
  br label %or.merge, !dbg !58

or.merge:                                         ; preds = %or.rhs, %merge8
  %or = phi i64 [ 1, %merge8 ], [ %eq.i6422, %or.rhs ], !dbg !58
  %cond24 = trunc i64 %or to i1, !dbg !58
  br i1 %cond24, label %then25, label %else26, !dbg !58

then25:                                           ; preds = %or.merge
  %pos28 = load i64, ptr %pos, align 8, !dbg !58
  %line_start29 = load i64, ptr %line_start, align 8, !dbg !58
  %gt = icmp sgt i64 %pos28, %line_start29, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond30, label %then31, label %else32, !dbg !58

else26:                                           ; preds = %or.merge
  br label %merge27, !dbg !60

merge27:                                          ; preds = %else26, %merge33
  %ifval81 = phi i64 [ %add80, %merge33 ], [ 0, %else26 ], !dbg !60
  %pos82 = load i64, ptr %pos, align 8, !dbg !56
  %add83 = add i64 %pos82, 1, !dbg !56
  store i64 %add83, ptr %pos, align 8, !dbg !56
  br label %while.cond, !dbg !56

then31:                                           ; preds = %then25
  %content34 = load ptr, ptr %content, align 8, !dbg !61
  %v.i6435 = ptrtoint ptr %content34 to i64, !dbg !61
  %line_start36 = load i64, ptr %line_start, align 8, !dbg !61
  %pos37 = load i64, ptr %pos, align 8, !dbg !61
  %call38 = call ptr @slice(i64 %v.i6435, i64 %line_start36, i64 %pos37), !dbg !61
  %r.nat = ptrtoint ptr %call38 to i64, !dbg !61
  %line = alloca i64, align 8, !dbg !61
  store i64 %r.nat, ptr %line, align 8, !dbg !61
    #dbg_declare(ptr %line, !36, !DIExpression(), !62)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !63
  %a.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !63
  %a.ptr41 = inttoptr i64 %r.nat to ptr, !dbg !63
  %call42 = call i64 @parse_vlmeta_line(ptr %a.ptr40, ptr %a.ptr41), !dbg !63
  %r = alloca i64, align 8, !dbg !63
  store i64 %call42, ptr %r, align 8, !dbg !63
    #dbg_declare(ptr %r, !37, !DIExpression(), !64)
  %eq43 = icmp eq i64 %call42, 1, !dbg !63
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !63
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !63
  br i1 %cond45, label %then46, label %else47, !dbg !63

else32:                                           ; preds = %then25
  br label %merge33, !dbg !65

merge33:                                          ; preds = %else32, %merge74
  %ifval78 = phi i64 [ %ifval77, %merge74 ], [ 0, %else32 ], !dbg !65
  %pos79 = load i64, ptr %pos, align 8, !dbg !60
  %add80 = add i64 %pos79, 1, !dbg !60
  store i64 %add80, ptr %line_start, align 8, !dbg !60
  br label %merge27, !dbg !60

then46:                                           ; preds = %then31
  %loaded_fn49 = load i64, ptr %loaded_fn, align 8, !dbg !66
  %add = add i64 %loaded_fn49, 1, !dbg !66
  store i64 %add, ptr %loaded_fn, align 8, !dbg !66
  br label %merge48, !dbg !66

else47:                                           ; preds = %then31
  br label %merge48, !dbg !66

merge48:                                          ; preds = %else47, %then46
  %ifval50 = phi i64 [ %add, %then46 ], [ 0, %else47 ], !dbg !66
  %eq51 = icmp eq i64 %call42, 2, !dbg !66
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !66
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !66
  br i1 %cond53, label %then54, label %else55, !dbg !66

then54:                                           ; preds = %merge48
  %loaded_struct57 = load i64, ptr %loaded_struct, align 8, !dbg !67
  %add58 = add i64 %loaded_struct57, 1, !dbg !67
  store i64 %add58, ptr %loaded_struct, align 8, !dbg !67
  br label %merge56, !dbg !67

else55:                                           ; preds = %merge48
  br label %merge56, !dbg !67

merge56:                                          ; preds = %else55, %then54
  %ifval59 = phi i64 [ %add58, %then54 ], [ 0, %else55 ], !dbg !67
  %eq60 = icmp eq i64 %call42, 3, !dbg !67
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !67
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !67
  br i1 %cond62, label %then63, label %else64, !dbg !67

then63:                                           ; preds = %merge56
  %loaded_enum66 = load i64, ptr %loaded_enum, align 8, !dbg !68
  %add67 = add i64 %loaded_enum66, 1, !dbg !68
  store i64 %add67, ptr %loaded_enum, align 8, !dbg !68
  br label %merge65, !dbg !68

else64:                                           ; preds = %merge56
  br label %merge65, !dbg !68

merge65:                                          ; preds = %else64, %then63
  %ifval68 = phi i64 [ %add67, %then63 ], [ 0, %else64 ], !dbg !68
  %eq69 = icmp eq i64 %call42, 4, !dbg !68
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !68
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !68
  br i1 %cond71, label %then72, label %else73, !dbg !68

then72:                                           ; preds = %merge65
  %skipped75 = load i64, ptr %skipped, align 8, !dbg !65
  %add76 = add i64 %skipped75, 1, !dbg !65
  store i64 %add76, ptr %skipped, align 8, !dbg !65
  br label %merge74, !dbg !65

else73:                                           ; preds = %merge65
  br label %merge74, !dbg !65

merge74:                                          ; preds = %else73, %then72
  %ifval77 = phi i64 [ %add76, %then72 ], [ 0, %else73 ], !dbg !65
  br label %merge33, !dbg !65

or.rhs88:                                         ; preds = %while.end
  %loaded_struct90 = load i64, ptr %loaded_struct, align 8, !dbg !56
  %gt91 = icmp sgt i64 %loaded_struct90, 0, !dbg !56
  %gt.i6492 = zext i1 %gt91 to i64, !dbg !56
  br label %or.merge89, !dbg !56

or.merge89:                                       ; preds = %or.rhs88, %while.end
  %or93 = phi i64 [ 1, %while.end ], [ %gt.i6492, %or.rhs88 ], !dbg !56
  %or.l94 = trunc i64 %or93 to i1, !dbg !56
  br i1 %or.l94, label %or.merge96, label %or.rhs95, !dbg !56

or.rhs95:                                         ; preds = %or.merge89
  %loaded_enum97 = load i64, ptr %loaded_enum, align 8, !dbg !56
  %gt98 = icmp sgt i64 %loaded_enum97, 0, !dbg !56
  %gt.i6499 = zext i1 %gt98 to i64, !dbg !56
  br label %or.merge96, !dbg !56

or.merge96:                                       ; preds = %or.rhs95, %or.merge89
  %or100 = phi i64 [ 1, %or.merge89 ], [ %gt.i6499, %or.rhs95 ], !dbg !56
  %or.l101 = trunc i64 %or100 to i1, !dbg !56
  br i1 %or.l101, label %or.merge103, label %or.rhs102, !dbg !56

or.rhs102:                                        ; preds = %or.merge96
  %skipped104 = load i64, ptr %skipped, align 8, !dbg !56
  %gt105 = icmp sgt i64 %skipped104, 0, !dbg !56
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !56
  br label %or.merge103, !dbg !56

or.merge103:                                      ; preds = %or.rhs102, %or.merge96
  %or107 = phi i64 [ 1, %or.merge96 ], [ %gt.i64106, %or.rhs102 ], !dbg !56
  %cond108 = trunc i64 %or107 to i1, !dbg !56
  br i1 %cond108, label %then109, label %else110, !dbg !56

then109:                                          ; preds = %or.merge103
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !56
  %loaded_fn112 = load i64, ptr %loaded_fn, align 8, !dbg !56
  %call113 = call ptr @__vela_i64_to_string(i64 %loaded_fn112), !dbg !56
  %r.nat114 = ptrtoint ptr %call113 to i64, !dbg !56
  %a.ptr115 = inttoptr i64 %r.nat114 to ptr, !dbg !56
  call void @eprint(ptr %a.ptr115), !dbg !56
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !56
  %loaded_struct116 = load i64, ptr %loaded_struct, align 8, !dbg !56
  %call117 = call ptr @__vela_i64_to_string(i64 %loaded_struct116), !dbg !56
  %r.nat118 = ptrtoint ptr %call117 to i64, !dbg !56
  %a.ptr119 = inttoptr i64 %r.nat118 to ptr, !dbg !56
  call void @eprint(ptr %a.ptr119), !dbg !56
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !56
  %loaded_enum120 = load i64, ptr %loaded_enum, align 8, !dbg !56
  %call121 = call ptr @__vela_i64_to_string(i64 %loaded_enum120), !dbg !56
  %r.nat122 = ptrtoint ptr %call121 to i64, !dbg !56
  %a.ptr123 = inttoptr i64 %r.nat122 to ptr, !dbg !56
  call void @eprint(ptr %a.ptr123), !dbg !56
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !56
  %skipped124 = load i64, ptr %skipped, align 8, !dbg !56
  %call125 = call ptr @__vela_i64_to_string(i64 %skipped124), !dbg !56
  %r.nat126 = ptrtoint ptr %call125 to i64, !dbg !56
  %a.ptr127 = inttoptr i64 %r.nat126 to ptr, !dbg !56
  call void @eprint(ptr %a.ptr127), !dbg !56
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !56
  br label %merge111, !dbg !56

else110:                                          ; preds = %or.merge103
  br label %merge111, !dbg !56

merge111:                                         ; preds = %else110, %then109
  %ifval128 = phi i64 [ 0, %then109 ], [ 0, %else110 ], !dbg !56
  ret void, !dbg !56
}

declare i64 @byte_at(ptr, i64)

declare ptr @slice(ptr, i64, i64)

define internal i64 @parse_vlmeta_line(ptr %0, ptr %1) !dbg !69 {
entry:
  %ctx = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %ctx, align 8, !dbg !56
  %line_in = alloca ptr, align 8, !dbg !56
  store ptr %1, ptr %line_in, align 8, !dbg !56
  %llen = alloca i64, align 8, !dbg !77
  %line_in1 = load ptr, ptr %line_in, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %line_in1 to i64, !dbg !77
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %call = call i64 @strlen(ptr %a.ptr), !dbg !77
  store i64 %call, ptr %llen, align 8, !dbg !77
    #dbg_declare(ptr %llen, !71, !DIExpression(), !78)
  %llen2 = load i64, ptr %llen, align 8, !dbg !77
  %eq = icmp eq i64 %llen2, 0, !dbg !77
  %eq.i64 = zext i1 %eq to i64, !dbg !77
  %cond = trunc i64 %eq.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i64 0, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %line_in3 = load ptr, ptr %line_in, align 8, !dbg !79
  %v.i644 = ptrtoint ptr %line_in3 to i64, !dbg !79
  %call5 = call i64 @byte_at(i64 %v.i644, i64 0), !dbg !79
  %eq6 = icmp eq i64 %call5, 35, !dbg !79
  %eq.i647 = zext i1 %eq6 to i64, !dbg !79
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !79
  br i1 %cond8, label %then9, label %else10, !dbg !79

then9:                                            ; preds = %merge
  ret i64 0, !dbg !80

else10:                                           ; preds = %merge
  br label %merge11, !dbg !80

merge11:                                          ; preds = %else10
  %line = alloca ptr, align 8, !dbg !81
  %line_in12 = load ptr, ptr %line_in, align 8, !dbg !81
  %v.i6413 = ptrtoint ptr %line_in12 to i64, !dbg !81
  store i64 %v.i6413, ptr %line, align 8, !dbg !81
    #dbg_declare(ptr %line, !72, !DIExpression(), !82)
  %llen14 = load i64, ptr %llen, align 8, !dbg !81
  %gt = icmp sgt i64 %llen14, 0, !dbg !81
  %gt.i64 = zext i1 %gt to i64, !dbg !81
  %cond15 = trunc i64 %gt.i64 to i1, !dbg !81
  br i1 %cond15, label %then16, label %else17, !dbg !81

then16:                                           ; preds = %merge11
  %line_in19 = load ptr, ptr %line_in, align 8, !dbg !81
  %v.i6420 = ptrtoint ptr %line_in19 to i64, !dbg !81
  %llen21 = load i64, ptr %llen, align 8, !dbg !81
  %sub = sub i64 %llen21, 1, !dbg !81
  %call22 = call i64 @byte_at(i64 %v.i6420, i64 %sub), !dbg !81
  %eq23 = icmp eq i64 %call22, 13, !dbg !81
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !81
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !81
  br i1 %cond25, label %then26, label %else27, !dbg !81

else17:                                           ; preds = %merge11
  br label %merge18, !dbg !83

merge18:                                          ; preds = %else17, %merge28
  %ifval43 = phi i64 [ %ifval, %merge28 ], [ 0, %else17 ], !dbg !83
  %fields = alloca i64, align 8, !dbg !84
  %line44 = load ptr, ptr %line, align 8, !dbg !84
  %v.i6445 = ptrtoint ptr %line44 to i64, !dbg !84
  %llen46 = load i64, ptr %llen, align 8, !dbg !84
  %a.ptr47 = inttoptr i64 %v.i6445 to ptr, !dbg !84
  %call48 = call ptr @split_tabs(ptr %a.ptr47, i64 %llen46), !dbg !84
  %r.nat49 = ptrtoint ptr %call48 to i64, !dbg !84
  store i64 %r.nat49, ptr %fields, align 8, !dbg !84
    #dbg_declare(ptr %fields, !73, !DIExpression(), !85)
  %fields50 = load i64, ptr %fields, align 8, !dbg !86
  %call51 = call i64 @List.len(i64 %fields50), !dbg !86
  %fc = alloca i64, align 8, !dbg !86
  store i64 %call51, ptr %fc, align 8, !dbg !86
    #dbg_declare(ptr %fc, !74, !DIExpression(), !87)
  %lt = icmp slt i64 %call51, 2, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond52 = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond52, label %then53, label %else54, !dbg !86

then26:                                           ; preds = %then16
  %line_in29 = load ptr, ptr %line_in, align 8, !dbg !88
  %v.i6430 = ptrtoint ptr %line_in29 to i64, !dbg !88
  %llen31 = load i64, ptr %llen, align 8, !dbg !88
  %sub32 = sub i64 %llen31, 1, !dbg !88
  %call33 = call ptr @slice(i64 %v.i6430, i64 0, i64 %sub32), !dbg !88
  %r.nat = ptrtoint ptr %call33 to i64, !dbg !88
  store i64 %r.nat, ptr %line, align 8, !dbg !88
  %llen34 = load i64, ptr %llen, align 8, !dbg !89
  %sub35 = sub i64 %llen34, 1, !dbg !89
  store i64 %sub35, ptr %llen, align 8, !dbg !89
  %llen36 = load i64, ptr %llen, align 8, !dbg !89
  %eq37 = icmp eq i64 %llen36, 0, !dbg !89
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !89
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !89
  br i1 %cond39, label %then40, label %else41, !dbg !89

else27:                                           ; preds = %then16
  br label %merge28, !dbg !83

merge28:                                          ; preds = %else27, %merge42
  %ifval = phi i64 [ 0, %merge42 ], [ 0, %else27 ], !dbg !83
  br label %merge18, !dbg !83

then40:                                           ; preds = %then26
  ret i64 0, !dbg !83

else41:                                           ; preds = %then26
  br label %merge42, !dbg !83

merge42:                                          ; preds = %else41
  br label %merge28, !dbg !83

then53:                                           ; preds = %merge18
  ret i64 0, !dbg !90

else54:                                           ; preds = %merge18
  br label %merge55, !dbg !90

merge55:                                          ; preds = %else54
  %fields56 = load i64, ptr %fields, align 8, !dbg !91
  %idx = call i64 @List.__index(i64 %fields56, i64 0), !dbg !91
  %kind = alloca i64, align 8, !dbg !91
  store i64 %idx, ptr %kind, align 8, !dbg !91
    #dbg_declare(ptr %kind, !75, !DIExpression(), !92)
  %fields57 = load i64, ptr %fields, align 8, !dbg !93
  %idx58 = call i64 @List.__index(i64 %fields57, i64 1), !dbg !93
  %name = alloca i64, align 8, !dbg !93
  store i64 %idx58, ptr %name, align 8, !dbg !93
    #dbg_declare(ptr %name, !76, !DIExpression(), !94)
  %a.ptr59 = inttoptr i64 %idx58 to ptr, !dbg !93
  %call60 = call i64 @strlen(ptr %a.ptr59), !dbg !93
  %eq61 = icmp eq i64 %call60, 0, !dbg !93
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !93
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !93
  br i1 %cond63, label %then64, label %else65, !dbg !93

then64:                                           ; preds = %merge55
  ret i64 0, !dbg !95

else65:                                           ; preds = %merge55
  br label %merge66, !dbg !95

merge66:                                          ; preds = %else65
  %streq = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !95
  %cond67 = trunc i64 %streq to i1, !dbg !95
  br i1 %cond67, label %then68, label %else69, !dbg !95

then68:                                           ; preds = %merge66
  %lt71 = icmp slt i64 %call51, 3, !dbg !95
  %lt.i6472 = zext i1 %lt71 to i64, !dbg !95
  %cond73 = trunc i64 %lt.i6472 to i1, !dbg !95
  br i1 %cond73, label %then74, label %else75, !dbg !95

else69:                                           ; preds = %merge66
  br label %merge70, !dbg !96

merge70:                                          ; preds = %else69
  %streq83 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !96
  %cond84 = trunc i64 %streq83 to i1, !dbg !96
  br i1 %cond84, label %then85, label %else86, !dbg !96

then74:                                           ; preds = %then68
  ret i64 0, !dbg !97

else75:                                           ; preds = %then68
  br label %merge76, !dbg !97

merge76:                                          ; preds = %else75
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !96
  %fields78 = load i64, ptr %fields, align 8, !dbg !96
  %a.ptr79 = inttoptr i64 %ctx77 to ptr, !dbg !96
  %a.ptr80 = inttoptr i64 %idx58 to ptr, !dbg !96
  %a.ptr81 = inttoptr i64 %fields78 to ptr, !dbg !96
  %call82 = call i64 @load_fn_record(ptr %a.ptr79, ptr %a.ptr80, ptr %a.ptr81), !dbg !96
  ret i64 %call82, !dbg !96

then85:                                           ; preds = %merge70
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !98
  %fields89 = load i64, ptr %fields, align 8, !dbg !98
  %a.ptr90 = inttoptr i64 %ctx88 to ptr, !dbg !98
  %a.ptr91 = inttoptr i64 %idx58 to ptr, !dbg !98
  %a.ptr92 = inttoptr i64 %fields89 to ptr, !dbg !98
  %call93 = call i64 @load_struct_record(ptr %a.ptr90, ptr %a.ptr91, ptr %a.ptr92), !dbg !98
  ret i64 %call93, !dbg !98

else86:                                           ; preds = %merge70
  br label %merge87, !dbg !98

merge87:                                          ; preds = %else86
  %streq94 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !98
  %cond95 = trunc i64 %streq94 to i1, !dbg !98
  br i1 %cond95, label %then96, label %else97, !dbg !98

then96:                                           ; preds = %merge87
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !99
  %fields100 = load i64, ptr %fields, align 8, !dbg !99
  %a.ptr101 = inttoptr i64 %ctx99 to ptr, !dbg !99
  %a.ptr102 = inttoptr i64 %idx58 to ptr, !dbg !99
  %a.ptr103 = inttoptr i64 %fields100 to ptr, !dbg !99
  %call104 = call i64 @load_enum_record(ptr %a.ptr101, ptr %a.ptr102, ptr %a.ptr103), !dbg !99
  ret i64 %call104, !dbg !99

else97:                                           ; preds = %merge87
  br label %merge98, !dbg !99

merge98:                                          ; preds = %else97
  ret i64 0, !dbg !100
}

define internal ptr @split_tabs(ptr %0, i64 %1) !dbg !101 {
entry:
  %line = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %line, align 8, !dbg !100
  %llen = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %llen, align 8, !dbg !100
  %fields = alloca i64, align 8, !dbg !108
  %call = call i64 @List.new(), !dbg !108
  store i64 %call, ptr %fields, align 8, !dbg !108
    #dbg_declare(ptr %fields, !103, !DIExpression(), !109)
  %fstart = alloca i64, align 8, !dbg !110
  store i64 0, ptr %fstart, align 8, !dbg !110
    #dbg_declare(ptr %fstart, !104, !DIExpression(), !111)
  %i = alloca i64, align 8, !dbg !112
  store i64 0, ptr %i, align 8, !dbg !112
    #dbg_declare(ptr %i, !105, !DIExpression(), !113)
  br label %while.cond, !dbg !114

while.cond:                                       ; preds = %merge20, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !114
  %llen2 = load i64, ptr %llen, align 8, !dbg !114
  %le = icmp sle i64 %i1, %llen2, !dbg !114
  %le.i64 = zext i1 %le to i64, !dbg !114
  %cond = trunc i64 %le.i64 to i1, !dbg !114
  br i1 %cond, label %while.body, label %while.end, !dbg !114

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !115
  %llen4 = load i64, ptr %llen, align 8, !dbg !115
  %eq = icmp eq i64 %i3, %llen4, !dbg !115
  %eq.i64 = zext i1 %eq to i64, !dbg !115
  %at_end = alloca i64, align 8, !dbg !115
  store i64 %eq.i64, ptr %at_end, align 8, !dbg !115
    #dbg_declare(ptr %at_end, !106, !DIExpression(), !116)
  %is_tab = alloca i64, align 8, !dbg !117
  store i64 0, ptr %is_tab, align 8, !dbg !117
    #dbg_declare(ptr %is_tab, !107, !DIExpression(), !118)
  %not.cmp = icmp eq i64 %eq.i64, 0, !dbg !117
  %not = zext i1 %not.cmp to i64, !dbg !117
  %cond5 = trunc i64 %not to i1, !dbg !117
  br i1 %cond5, label %then, label %else, !dbg !117

while.end:                                        ; preds = %while.cond
  %fields41 = load i64, ptr %fields, align 8, !dbg !119
  %ret.ptr = inttoptr i64 %fields41 to ptr, !dbg !119
  ret ptr %ret.ptr, !dbg !119

then:                                             ; preds = %while.body
  %line6 = load ptr, ptr %line, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %line6 to i64, !dbg !117
  %i7 = load i64, ptr %i, align 8, !dbg !117
  %call8 = call i64 @byte_at(i64 %v.i64, i64 %i7), !dbg !117
  %eq9 = icmp eq i64 %call8, 9, !dbg !117
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !117
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !117
  br i1 %cond11, label %then12, label %else13, !dbg !117

else:                                             ; preds = %while.body
  br label %merge, !dbg !120

merge:                                            ; preds = %else, %merge14
  %ifval15 = phi i64 [ %ifval, %merge14 ], [ 0, %else ], !dbg !120
  %is_tab16 = load i64, ptr %is_tab, align 8, !dbg !120
  %or.l = trunc i64 %is_tab16 to i1, !dbg !120
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !120

then12:                                           ; preds = %then
  store i64 1, ptr %is_tab, align 8, !dbg !120
  br label %merge14, !dbg !120

else13:                                           ; preds = %then
  br label %merge14, !dbg !120

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 1, %then12 ], [ 0, %else13 ], !dbg !120
  br label %merge, !dbg !120

or.rhs:                                           ; preds = %merge
  br label %or.merge, !dbg !120

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i64, %or.rhs ], !dbg !120
  %cond17 = trunc i64 %or to i1, !dbg !120
  br i1 %cond17, label %then18, label %else19, !dbg !120

then18:                                           ; preds = %or.merge
  %i21 = load i64, ptr %i, align 8, !dbg !120
  %fstart22 = load i64, ptr %fstart, align 8, !dbg !120
  %gt = icmp sgt i64 %i21, %fstart22, !dbg !120
  %gt.i64 = zext i1 %gt to i64, !dbg !120
  %cond23 = trunc i64 %gt.i64 to i1, !dbg !120
  br i1 %cond23, label %then24, label %else25, !dbg !120

else19:                                           ; preds = %or.merge
  br label %merge20, !dbg !121

merge20:                                          ; preds = %else19, %merge26
  %ifval38 = phi i64 [ %add, %merge26 ], [ 0, %else19 ], !dbg !121
  %i39 = load i64, ptr %i, align 8, !dbg !122
  %add40 = add i64 %i39, 1, !dbg !122
  store i64 %add40, ptr %i, align 8, !dbg !122
  br label %while.cond, !dbg !122

then24:                                           ; preds = %then18
  %fields27 = load i64, ptr %fields, align 8, !dbg !120
  %line28 = load ptr, ptr %line, align 8, !dbg !120
  %v.i6429 = ptrtoint ptr %line28 to i64, !dbg !120
  %fstart30 = load i64, ptr %fstart, align 8, !dbg !120
  %i31 = load i64, ptr %i, align 8, !dbg !120
  %call32 = call ptr @slice(i64 %v.i6429, i64 %fstart30, i64 %i31), !dbg !120
  %r.nat = ptrtoint ptr %call32 to i64, !dbg !120
  %call33 = call i64 @List.push(i64 %fields27, i64 %r.nat), !dbg !120
  br label %merge26, !dbg !120

else25:                                           ; preds = %then18
  %fields34 = load i64, ptr %fields, align 8, !dbg !120
  %call35 = call i64 @List.push(i64 %fields34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !120
  br label %merge26, !dbg !120

merge26:                                          ; preds = %else25, %then24
  %ifval36 = phi i64 [ %call33, %then24 ], [ %call35, %else25 ], !dbg !120
  %i37 = load i64, ptr %i, align 8, !dbg !121
  %add = add i64 %i37, 1, !dbg !121
  store i64 %add, ptr %fstart, align 8, !dbg !121
  br label %merge20, !dbg !121
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define internal i64 @load_fn_record(ptr %0, ptr %1, ptr %2) !dbg !123 {
entry:
  %ctx = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %ctx, align 8, !dbg !137
  %name = alloca ptr, align 8, !dbg !137
  store ptr %1, ptr %name, align 8, !dbg !137
  %fields = alloca ptr, align 8, !dbg !137
  store ptr %2, ptr %fields, align 8, !dbg !137
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !142
  %name2 = load ptr, ptr %name, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !142
  %call = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx1, i64 %v.i64), !dbg !142
  %existing = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %existing, align 8, !dbg !142
    #dbg_declare(ptr %existing, !125, !DIExpression(), !143)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !142
  %call3 = call i64 @strlen(ptr %a.ptr), !dbg !142
  %gt = icmp sgt i64 %call3, 0, !dbg !142
  %gt.i64 = zext i1 %gt to i64, !dbg !142
  %cond = trunc i64 %gt.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i64 4, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %fields4 = load i64, ptr %fields, align 8, !dbg !145
  %idx = call i64 @List.__index(i64 %fields4, i64 2), !dbg !145
  %ret_raw = alloca i64, align 8, !dbg !145
  store i64 %idx, ptr %ret_raw, align 8, !dbg !145
    #dbg_declare(ptr %ret_raw, !126, !DIExpression(), !146)
  %a.ptr5 = inttoptr i64 %idx to ptr, !dbg !145
  %call6 = call i64 @strlen(ptr %a.ptr5), !dbg !145
  %eq = icmp eq i64 %call6, 0, !dbg !145
  %eq.i64 = zext i1 %eq to i64, !dbg !145
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !145
  br i1 %cond7, label %then8, label %else9, !dbg !145

then8:                                            ; preds = %merge
  ret i64 0, !dbg !147

else9:                                            ; preds = %merge
  br label %merge10, !dbg !147

merge10:                                          ; preds = %else9
  %ret_norm = alloca ptr, align 8, !dbg !148
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %ret_norm, align 8, !dbg !148
    #dbg_declare(ptr %ret_norm, !127, !DIExpression(), !149)
  %streq = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !148
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !148
  %strne = zext i1 %strne.cmp to i64, !dbg !148
  %cond11 = trunc i64 %strne to i1, !dbg !148
  br i1 %cond11, label %then12, label %else13, !dbg !148

then12:                                           ; preds = %merge10
  %a.ptr15 = inttoptr i64 %idx to ptr, !dbg !150
  %call16 = call ptr @normalize_type_name(ptr %a.ptr15), !dbg !150
  %r.nat = ptrtoint ptr %call16 to i64, !dbg !150
  store i64 %r.nat, ptr %ret_norm, align 8, !dbg !150
  br label %merge14, !dbg !150

else13:                                           ; preds = %merge10
  br label %merge14, !dbg !150

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %r.nat, %then12 ], [ 0, %else13 ], !dbg !150
  %ret_norm17 = load ptr, ptr %ret_norm, align 8, !dbg !150
  %v.i6418 = ptrtoint ptr %ret_norm17 to i64, !dbg !150
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !150
  %call20 = call i64 @strlen(ptr %a.ptr19), !dbg !150
  %gt21 = icmp sgt i64 %call20, 0, !dbg !150
  %gt.i6422 = zext i1 %gt21 to i64, !dbg !150
  %cond23 = trunc i64 %gt.i6422 to i1, !dbg !150
  br i1 %cond23, label %then24, label %else25, !dbg !150

then24:                                           ; preds = %merge14
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !150
  %name28 = load ptr, ptr %name, align 8, !dbg !150
  %v.i6429 = ptrtoint ptr %name28 to i64, !dbg !150
  %ret_norm30 = load ptr, ptr %ret_norm, align 8, !dbg !150
  %v.i6431 = ptrtoint ptr %ret_norm30 to i64, !dbg !150
  %call32 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx27, i64 %v.i6429, i64 %v.i6431), !dbg !150
  br label %merge26, !dbg !150

else25:                                           ; preds = %merge14
  br label %merge26, !dbg !150

merge26:                                          ; preds = %else25, %then24
  %ifval33 = phi i64 [ %call32, %then24 ], [ 0, %else25 ], !dbg !150
  %fields34 = load i64, ptr %fields, align 8, !dbg !151
  %call35 = call i64 @List.len(i64 %fields34), !dbg !151
  %fc = alloca i64, align 8, !dbg !151
  store i64 %call35, ptr %fc, align 8, !dbg !151
    #dbg_declare(ptr %fc, !128, !DIExpression(), !152)
  %sub = sub i64 %call35, 3, !dbg !153
  %param_count = alloca i64, align 8, !dbg !153
  store i64 %sub, ptr %param_count, align 8, !dbg !153
    #dbg_declare(ptr %param_count, !129, !DIExpression(), !154)
  %typed_params = alloca i64, align 8, !dbg !155
  %call36 = call i64 @List.new(), !dbg !155
  store i64 %call36, ptr %typed_params, align 8, !dbg !155
    #dbg_declare(ptr %typed_params, !130, !DIExpression(), !156)
  %pi = alloca i64, align 8, !dbg !157
  store i64 0, ptr %pi, align 8, !dbg !157
    #dbg_declare(ptr %pi, !131, !DIExpression(), !158)
  br label %while.cond, !dbg !159

while.cond:                                       ; preds = %merge62, %merge26
  %pi37 = load i64, ptr %pi, align 8, !dbg !159
  %lt = icmp slt i64 %pi37, %sub, !dbg !159
  %lt.i64 = zext i1 %lt to i64, !dbg !159
  %cond38 = trunc i64 %lt.i64 to i1, !dbg !159
  br i1 %cond38, label %while.body, label %while.end, !dbg !159

while.body:                                       ; preds = %while.cond
  %fields39 = load i64, ptr %fields, align 8, !dbg !160
  %pi40 = load i64, ptr %pi, align 8, !dbg !160
  %add = add i64 %pi40, 3, !dbg !160
  %idx41 = call i64 @List.__index(i64 %fields39, i64 %add), !dbg !160
  %ptype_raw = alloca i64, align 8, !dbg !160
  store i64 %idx41, ptr %ptype_raw, align 8, !dbg !160
    #dbg_declare(ptr %ptype_raw, !132, !DIExpression(), !161)
  %ptype = alloca ptr, align 8, !dbg !162
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %ptype, align 8, !dbg !162
    #dbg_declare(ptr %ptype, !133, !DIExpression(), !163)
  %streq42 = call i64 @str_eq(i64 %idx41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !162
  %strne.cmp43 = icmp eq i64 %streq42, 0, !dbg !162
  %strne44 = zext i1 %strne.cmp43 to i64, !dbg !162
  %cond45 = trunc i64 %strne44 to i1, !dbg !162
  br i1 %cond45, label %then46, label %else47, !dbg !162

while.end:                                        ; preds = %while.cond
  %call85 = call i64 @abi_is_typed(), !dbg !164
  %ne = icmp ne i64 %call85, 0, !dbg !164
  %ne.i64 = zext i1 %ne to i64, !dbg !164
  %cond86 = trunc i64 %ne.i64 to i1, !dbg !164
  br i1 %cond86, label %then87, label %else88, !dbg !164

then46:                                           ; preds = %while.body
  %a.ptr49 = inttoptr i64 %idx41 to ptr, !dbg !165
  %call50 = call ptr @normalize_type_name(ptr %a.ptr49), !dbg !165
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !165
  store i64 %r.nat51, ptr %ptype, align 8, !dbg !165
  br label %merge48, !dbg !165

else47:                                           ; preds = %while.body
  br label %merge48, !dbg !165

merge48:                                          ; preds = %else47, %then46
  %ifval52 = phi i64 [ %r.nat51, %then46 ], [ 0, %else47 ], !dbg !165
  %ptype53 = load ptr, ptr %ptype, align 8, !dbg !165
  %v.i6454 = ptrtoint ptr %ptype53 to i64, !dbg !165
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !165
  %call56 = call i64 @strlen(ptr %a.ptr55), !dbg !165
  %gt57 = icmp sgt i64 %call56, 0, !dbg !165
  %gt.i6458 = zext i1 %gt57 to i64, !dbg !165
  %cond59 = trunc i64 %gt.i6458 to i1, !dbg !165
  br i1 %cond59, label %then60, label %else61, !dbg !165

then60:                                           ; preds = %merge48
  %name63 = load ptr, ptr %name, align 8, !dbg !166
  %v.i6464 = ptrtoint ptr %name63 to i64, !dbg !166
  %pi65 = load i64, ptr %pi, align 8, !dbg !166
  %call66 = call ptr @__vela_i64_to_string(i64 %pi65), !dbg !166
  %r.nat67 = ptrtoint ptr %call66 to i64, !dbg !166
  %a.ptr68 = inttoptr i64 %v.i6464 to ptr, !dbg !166
  %a.ptr69 = inttoptr i64 %r.nat67 to ptr, !dbg !166
  %call70 = call ptr @vela_str_concat3(ptr %a.ptr68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), ptr %a.ptr69), !dbg !166
  %r.nat71 = ptrtoint ptr %call70 to i64, !dbg !166
  %key = alloca i64, align 8, !dbg !166
  store i64 %r.nat71, ptr %key, align 8, !dbg !166
    #dbg_declare(ptr %key, !134, !DIExpression(), !167)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !166
  %ptype73 = load ptr, ptr %ptype, align 8, !dbg !166
  %v.i6474 = ptrtoint ptr %ptype73 to i64, !dbg !166
  %call75 = call i64 @CodegenCtx.register_fn_ret_type(i64 %ctx72, i64 %r.nat71, i64 %v.i6474), !dbg !166
  br label %merge62, !dbg !166

else61:                                           ; preds = %merge48
  br label %merge62, !dbg !166

merge62:                                          ; preds = %else61, %then60
  %ifval76 = phi i64 [ %call75, %then60 ], [ 0, %else61 ], !dbg !166
  %typed_params77 = load i64, ptr %typed_params, align 8, !dbg !166
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !166
  %ptype79 = load ptr, ptr %ptype, align 8, !dbg !166
  %v.i6480 = ptrtoint ptr %ptype79 to i64, !dbg !166
  %call81 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx78, i64 %v.i6480), !dbg !166
  %call82 = call i64 @List.push(i64 %typed_params77, i64 %call81), !dbg !166
  %pi83 = load i64, ptr %pi, align 8, !dbg !164
  %add84 = add i64 %pi83, 1, !dbg !164
  store i64 %add84, ptr %pi, align 8, !dbg !164
  br label %while.cond, !dbg !164

then87:                                           ; preds = %while.end
  %typed_ret = alloca i64, align 8, !dbg !168
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !168
  %xm.ptr = inttoptr i64 %ctx90 to ptr, !dbg !168
  %fget = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr), !dbg !168
  store i64 %fget, ptr %typed_ret, align 8, !dbg !168
    #dbg_declare(ptr %typed_ret, !135, !DIExpression(), !169)
  %ret_norm91 = load ptr, ptr %ret_norm, align 8, !dbg !168
  %v.i6492 = ptrtoint ptr %ret_norm91 to i64, !dbg !168
  %a.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !168
  %call94 = call i64 @strlen(ptr %a.ptr93), !dbg !168
  %gt95 = icmp sgt i64 %call94, 0, !dbg !168
  %gt.i6496 = zext i1 %gt95 to i64, !dbg !168
  %cond97 = trunc i64 %gt.i6496 to i1, !dbg !168
  br i1 %cond97, label %then98, label %else99, !dbg !168

else88:                                           ; preds = %while.end
  br label %merge89, !dbg !170

merge89:                                          ; preds = %else88, %merge127
  %ifval134 = phi i64 [ %ifval133, %merge127 ], [ 0, %else88 ], !dbg !170
  ret i64 1, !dbg !171

then98:                                           ; preds = %then87
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !172
  %ret_norm102 = load ptr, ptr %ret_norm, align 8, !dbg !172
  %v.i64103 = ptrtoint ptr %ret_norm102 to i64, !dbg !172
  %call104 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx101, i64 %v.i64103), !dbg !172
  store i64 %call104, ptr %typed_ret, align 8, !dbg !172
  br label %merge100, !dbg !172

else99:                                           ; preds = %then87
  br label %merge100, !dbg !172

merge100:                                         ; preds = %else99, %then98
  %ifval105 = phi i64 [ %call104, %then98 ], [ 0, %else99 ], !dbg !172
  %typed_fn_ty = alloca i64, align 8, !dbg !173
  store i64 0, ptr %typed_fn_ty, align 8, !dbg !173
    #dbg_declare(ptr %typed_fn_ty, !136, !DIExpression(), !174)
  %gt106 = icmp sgt i64 %sub, 0, !dbg !173
  %gt.i64107 = zext i1 %gt106 to i64, !dbg !173
  %cond108 = trunc i64 %gt.i64107 to i1, !dbg !173
  br i1 %cond108, label %then109, label %else110, !dbg !173

then109:                                          ; preds = %merge100
  %typed_ret112 = load i64, ptr %typed_ret, align 8, !dbg !175
  %typed_params113 = load i64, ptr %typed_params, align 8, !dbg !175
  %call114 = call i64 @vela_make_fn_type_typed(i64 %typed_ret112, i64 %typed_params113, i64 0), !dbg !175
  store i64 %call114, ptr %typed_fn_ty, align 8, !dbg !175
  br label %merge111, !dbg !175

else110:                                          ; preds = %merge100
  %typed_ret115 = load i64, ptr %typed_ret, align 8, !dbg !170
  %call116 = call i64 @vela_make_fn_type_typed(i64 %typed_ret115, i64 0, i64 0), !dbg !170
  store i64 %call116, ptr %typed_fn_ty, align 8, !dbg !170
  br label %merge111, !dbg !170

merge111:                                         ; preds = %else110, %then109
  %ifval117 = phi i64 [ %call114, %then109 ], [ %call116, %else110 ], !dbg !170
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !170
  %name119 = load ptr, ptr %name, align 8, !dbg !170
  %v.i64120 = ptrtoint ptr %name119 to i64, !dbg !170
  %call121 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx118, i64 %v.i64120), !dbg !170
  %eq122 = icmp eq i64 %call121, 0, !dbg !170
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !170
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !170
  br i1 %cond124, label %then125, label %else126, !dbg !170

then125:                                          ; preds = %merge111
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !170
  %name129 = load ptr, ptr %name, align 8, !dbg !170
  %v.i64130 = ptrtoint ptr %name129 to i64, !dbg !170
  %typed_fn_ty131 = load i64, ptr %typed_fn_ty, align 8, !dbg !170
  %call132 = call i64 @CodegenCtx.register_fn_type(i64 %ctx128, i64 %v.i64130, i64 %typed_fn_ty131), !dbg !170
  br label %merge127, !dbg !170

else126:                                          ; preds = %merge111
  br label %merge127, !dbg !170

merge127:                                         ; preds = %else126, %then125
  %ifval133 = phi i64 [ %call132, %then125 ], [ 0, %else126 ], !dbg !170
  br label %merge89, !dbg !170
}

define internal i64 @load_struct_record(ptr %0, ptr %1, ptr %2) !dbg !176 {
entry:
  %ctx = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %ctx, align 8, !dbg !171
  %name = alloca ptr, align 8, !dbg !171
  store ptr %1, ptr %name, align 8, !dbg !171
  %fields = alloca ptr, align 8, !dbg !171
  store ptr %2, ptr %fields, align 8, !dbg !171
  %fields1 = load i64, ptr %fields, align 8, !dbg !184
  %call = call i64 @List.len(i64 %fields1), !dbg !184
  %fc = alloca i64, align 8, !dbg !184
  store i64 %call, ptr %fc, align 8, !dbg !184
    #dbg_declare(ptr %fc, !178, !DIExpression(), !185)
  %lt = icmp slt i64 %call, 3, !dbg !184
  %lt.i64 = zext i1 %lt to i64, !dbg !184
  %cond = trunc i64 %lt.i64 to i1, !dbg !184
  br i1 %cond, label %then, label %else, !dbg !184

then:                                             ; preds = %entry
  ret i64 4, !dbg !186

else:                                             ; preds = %entry
  br label %merge, !dbg !186

merge:                                            ; preds = %else
  %fields2 = load i64, ptr %fields, align 8, !dbg !187
  %idx = call i64 @List.__index(i64 %fields2, i64 2), !dbg !187
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !187
  %call3 = call i64 @parse_field_pair(ptr %a.ptr), !dbg !187
  %first = alloca i64, align 8, !dbg !187
  store i64 %call3, ptr %first, align 8, !dbg !187
    #dbg_declare(ptr %first, !179, !DIExpression(), !188)
  %xm.ptr = inttoptr i64 %call3 to ptr, !dbg !187
  %fget = call i64 @FieldPair.__field_get_name(ptr %xm.ptr), !dbg !187
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !187
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !187
  %gt = icmp sgt i64 %call5, 0, !dbg !187
  %gt.i64 = zext i1 %gt to i64, !dbg !187
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !187
  br i1 %cond6, label %then7, label %else8, !dbg !187

then7:                                            ; preds = %merge
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !187
  %name11 = load ptr, ptr %name, align 8, !dbg !187
  %v.i64 = ptrtoint ptr %name11 to i64, !dbg !187
  %xm.ptr12 = inttoptr i64 %call3 to ptr, !dbg !187
  %fget13 = call i64 @FieldPair.__field_get_name(ptr %xm.ptr12), !dbg !187
  %call14 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx10, i64 %v.i64, i64 %fget13), !dbg !187
  %ne = icmp ne i64 %call14, -1, !dbg !187
  %ne.i64 = zext i1 %ne to i64, !dbg !187
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !187
  br i1 %cond15, label %then16, label %else17, !dbg !187

else8:                                            ; preds = %merge
  br label %merge9, !dbg !189

merge9:                                           ; preds = %else8, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else8 ], !dbg !189
  %sub = sub i64 %call, 2, !dbg !190
  %field_count = alloca i64, align 8, !dbg !190
  store i64 %sub, ptr %field_count, align 8, !dbg !190
    #dbg_declare(ptr %field_count, !180, !DIExpression(), !191)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !190
  %name20 = load ptr, ptr %name, align 8, !dbg !190
  %v.i6421 = ptrtoint ptr %name20 to i64, !dbg !190
  %call22 = call i64 @CodegenCtx.register_struct_count(i64 %ctx19, i64 %v.i6421, i64 %sub), !dbg !190
  %i = alloca i64, align 8, !dbg !192
  store i64 0, ptr %i, align 8, !dbg !192
    #dbg_declare(ptr %i, !181, !DIExpression(), !193)
  br label %while.cond, !dbg !194

then16:                                           ; preds = %then7
  ret i64 4, !dbg !189

else17:                                           ; preds = %then7
  br label %merge18, !dbg !189

merge18:                                          ; preds = %else17
  br label %merge9, !dbg !189

while.cond:                                       ; preds = %merge41, %merge9
  %i23 = load i64, ptr %i, align 8, !dbg !194
  %lt24 = icmp slt i64 %i23, %sub, !dbg !194
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !194
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !194
  br i1 %cond26, label %while.body, label %while.end, !dbg !194

while.body:                                       ; preds = %while.cond
  %fields27 = load i64, ptr %fields, align 8, !dbg !195
  %i28 = load i64, ptr %i, align 8, !dbg !195
  %add = add i64 %i28, 2, !dbg !195
  %idx29 = call i64 @List.__index(i64 %fields27, i64 %add), !dbg !195
  %a.ptr30 = inttoptr i64 %idx29 to ptr, !dbg !195
  %call31 = call i64 @parse_field_pair(ptr %a.ptr30), !dbg !195
  %pair = alloca i64, align 8, !dbg !195
  store i64 %call31, ptr %pair, align 8, !dbg !195
    #dbg_declare(ptr %pair, !182, !DIExpression(), !196)
  %xm.ptr32 = inttoptr i64 %call31 to ptr, !dbg !195
  %fget33 = call i64 @FieldPair.__field_get_name(ptr %xm.ptr32), !dbg !195
  %a.ptr34 = inttoptr i64 %fget33 to ptr, !dbg !195
  %call35 = call i64 @strlen(ptr %a.ptr34), !dbg !195
  %gt36 = icmp sgt i64 %call35, 0, !dbg !195
  %gt.i6437 = zext i1 %gt36 to i64, !dbg !195
  %cond38 = trunc i64 %gt.i6437 to i1, !dbg !195
  br i1 %cond38, label %then39, label %else40, !dbg !195

while.end:                                        ; preds = %while.cond
  ret i64 2, !dbg !197

then39:                                           ; preds = %while.body
  %ftype = alloca i64, align 8, !dbg !198
  %xm.ptr42 = inttoptr i64 %call31 to ptr, !dbg !198
  %fget43 = call i64 @FieldPair.__field_get_type_str(ptr %xm.ptr42), !dbg !198
  store i64 %fget43, ptr %ftype, align 8, !dbg !198
    #dbg_declare(ptr %ftype, !183, !DIExpression(), !199)
  %ftype44 = load i64, ptr %ftype, align 8, !dbg !198
  %streq = call i64 @str_eq(i64 %ftype44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !198
  %cond45 = trunc i64 %streq to i1, !dbg !198
  br i1 %cond45, label %then46, label %else47, !dbg !198

else40:                                           ; preds = %while.body
  br label %merge41, !dbg !200

merge41:                                          ; preds = %else40, %merge58
  %ifval83 = phi i64 [ %call82, %merge58 ], [ 0, %else40 ], !dbg !200
  %i84 = load i64, ptr %i, align 8, !dbg !201
  %add85 = add i64 %i84, 1, !dbg !201
  store i64 %add85, ptr %i, align 8, !dbg !201
  br label %while.cond, !dbg !201

then46:                                           ; preds = %then39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %ftype, align 8, !dbg !202
  br label %merge48, !dbg !202

else47:                                           ; preds = %then39
  br label %merge48, !dbg !202

merge48:                                          ; preds = %else47, %then46
  %ifval49 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), %then46 ], [ 0, %else47 ], !dbg !202
  %ftype50 = load i64, ptr %ftype, align 8, !dbg !202
  %a.ptr51 = inttoptr i64 %ftype50 to ptr, !dbg !202
  %call52 = call i64 @strlen(ptr %a.ptr51), !dbg !202
  %gt53 = icmp sgt i64 %call52, 0, !dbg !202
  %gt.i6454 = zext i1 %gt53 to i64, !dbg !202
  %cond55 = trunc i64 %gt.i6454 to i1, !dbg !202
  br i1 %cond55, label %then56, label %else57, !dbg !202

then56:                                           ; preds = %merge48
  %ftype59 = load i64, ptr %ftype, align 8, !dbg !202
  %a.ptr60 = inttoptr i64 %ftype59 to ptr, !dbg !202
  %call61 = call i64 @byte_at(ptr %a.ptr60, i64 0), !dbg !202
  %eq = icmp eq i64 %call61, 38, !dbg !202
  %eq.i64 = zext i1 %eq to i64, !dbg !202
  %cond62 = trunc i64 %eq.i64 to i1, !dbg !202
  br i1 %cond62, label %then63, label %else64, !dbg !202

else57:                                           ; preds = %merge48
  br label %merge58, !dbg !200

merge58:                                          ; preds = %else57, %merge65
  %ifval74 = phi i64 [ %r.nat73, %merge65 ], [ 0, %else57 ], !dbg !200
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !200
  %name76 = load ptr, ptr %name, align 8, !dbg !200
  %v.i6477 = ptrtoint ptr %name76 to i64, !dbg !200
  %xm.ptr78 = inttoptr i64 %call31 to ptr, !dbg !200
  %fget79 = call i64 @FieldPair.__field_get_name(ptr %xm.ptr78), !dbg !200
  %i80 = load i64, ptr %i, align 8, !dbg !200
  %ftype81 = load i64, ptr %ftype, align 8, !dbg !200
  %call82 = call i64 @CodegenCtx.register_struct_field(i64 %ctx75, i64 %v.i6477, i64 %fget79, i64 %i80, i64 %ftype81), !dbg !200
  br label %merge41, !dbg !200

then63:                                           ; preds = %then56
  %ftype66 = load i64, ptr %ftype, align 8, !dbg !203
  %a.ptr67 = inttoptr i64 %ftype66 to ptr, !dbg !203
  %call68 = call ptr @strip_ref_prefix(ptr %a.ptr67), !dbg !203
  %r.nat = ptrtoint ptr %call68 to i64, !dbg !203
  store i64 %r.nat, ptr %ftype, align 8, !dbg !203
  br label %merge65, !dbg !203

else64:                                           ; preds = %then56
  br label %merge65, !dbg !203

merge65:                                          ; preds = %else64, %then63
  %ifval69 = phi i64 [ %r.nat, %then63 ], [ 0, %else64 ], !dbg !203
  %ftype70 = load i64, ptr %ftype, align 8, !dbg !200
  %a.ptr71 = inttoptr i64 %ftype70 to ptr, !dbg !200
  %call72 = call ptr @normalize_generic(ptr %a.ptr71), !dbg !200
  %r.nat73 = ptrtoint ptr %call72 to i64, !dbg !200
  store i64 %r.nat73, ptr %ftype, align 8, !dbg !200
  br label %merge58, !dbg !200
}

define internal i64 @load_enum_record(ptr %0, ptr %1, ptr %2) !dbg !204 {
entry:
  %ctx = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %ctx, align 8, !dbg !210
  %name = alloca ptr, align 8, !dbg !210
  store ptr %1, ptr %name, align 8, !dbg !210
  %fields = alloca ptr, align 8, !dbg !210
  store ptr %2, ptr %fields, align 8, !dbg !210
  %fields1 = load i64, ptr %fields, align 8, !dbg !215
  %call = call i64 @List.len(i64 %fields1), !dbg !215
  %fc = alloca i64, align 8, !dbg !215
  store i64 %call, ptr %fc, align 8, !dbg !215
    #dbg_declare(ptr %fc, !206, !DIExpression(), !216)
  %lt = icmp slt i64 %call, 3, !dbg !215
  %lt.i64 = zext i1 %lt to i64, !dbg !215
  %cond = trunc i64 %lt.i64 to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %entry
  ret i64 4, !dbg !217

else:                                             ; preds = %entry
  br label %merge, !dbg !217

merge:                                            ; preds = %else
  %fields2 = load i64, ptr %fields, align 8, !dbg !218
  %idx = call i64 @List.__index(i64 %fields2, i64 2), !dbg !218
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !218
  %call3 = call i64 @parse_variant_pair(ptr %a.ptr), !dbg !218
  %first = alloca i64, align 8, !dbg !218
  store i64 %call3, ptr %first, align 8, !dbg !218
    #dbg_declare(ptr %first, !207, !DIExpression(), !219)
  %xm.ptr = inttoptr i64 %call3 to ptr, !dbg !218
  %fget = call i64 @VariantPair.__field_get_name(ptr %xm.ptr), !dbg !218
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !218
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !218
  %gt = icmp sgt i64 %call5, 0, !dbg !218
  %gt.i64 = zext i1 %gt to i64, !dbg !218
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !218
  br i1 %cond6, label %then7, label %else8, !dbg !218

then7:                                            ; preds = %merge
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !218
  %name11 = load ptr, ptr %name, align 8, !dbg !218
  %v.i64 = ptrtoint ptr %name11 to i64, !dbg !218
  %xm.ptr12 = inttoptr i64 %call3 to ptr, !dbg !218
  %fget13 = call i64 @VariantPair.__field_get_name(ptr %xm.ptr12), !dbg !218
  %call14 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx10, i64 %v.i64, i64 %fget13), !dbg !218
  %ne = icmp ne i64 %call14, -1, !dbg !218
  %ne.i64 = zext i1 %ne to i64, !dbg !218
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !218
  br i1 %cond15, label %then16, label %else17, !dbg !218

else8:                                            ; preds = %merge
  br label %merge9, !dbg !220

merge9:                                           ; preds = %else8, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else8 ], !dbg !220
  %i = alloca i64, align 8, !dbg !221
  store i64 0, ptr %i, align 8, !dbg !221
    #dbg_declare(ptr %i, !208, !DIExpression(), !222)
  br label %while.cond, !dbg !223

then16:                                           ; preds = %then7
  ret i64 4, !dbg !220

else17:                                           ; preds = %then7
  br label %merge18, !dbg !220

merge18:                                          ; preds = %else17
  br label %merge9, !dbg !220

while.cond:                                       ; preds = %merge38, %merge9
  %i19 = load i64, ptr %i, align 8, !dbg !223
  %add = add i64 %i19, 2, !dbg !223
  %lt20 = icmp slt i64 %add, %call, !dbg !223
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !223
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !223
  br i1 %cond22, label %while.body, label %while.end, !dbg !223

while.body:                                       ; preds = %while.cond
  %fields23 = load i64, ptr %fields, align 8, !dbg !224
  %i24 = load i64, ptr %i, align 8, !dbg !224
  %add25 = add i64 %i24, 2, !dbg !224
  %idx26 = call i64 @List.__index(i64 %fields23, i64 %add25), !dbg !224
  %a.ptr27 = inttoptr i64 %idx26 to ptr, !dbg !224
  %call28 = call i64 @parse_variant_pair(ptr %a.ptr27), !dbg !224
  %pair = alloca i64, align 8, !dbg !224
  store i64 %call28, ptr %pair, align 8, !dbg !224
    #dbg_declare(ptr %pair, !209, !DIExpression(), !225)
  %xm.ptr29 = inttoptr i64 %call28 to ptr, !dbg !224
  %fget30 = call i64 @VariantPair.__field_get_name(ptr %xm.ptr29), !dbg !224
  %a.ptr31 = inttoptr i64 %fget30 to ptr, !dbg !224
  %call32 = call i64 @strlen(ptr %a.ptr31), !dbg !224
  %gt33 = icmp sgt i64 %call32, 0, !dbg !224
  %gt.i6434 = zext i1 %gt33 to i64, !dbg !224
  %cond35 = trunc i64 %gt.i6434 to i1, !dbg !224
  br i1 %cond35, label %then36, label %else37, !dbg !224

while.end:                                        ; preds = %while.cond
  ret i64 3, !dbg !226

then36:                                           ; preds = %while.body
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !224
  %name40 = load ptr, ptr %name, align 8, !dbg !224
  %v.i6441 = ptrtoint ptr %name40 to i64, !dbg !224
  %xm.ptr42 = inttoptr i64 %call28 to ptr, !dbg !224
  %fget43 = call i64 @VariantPair.__field_get_name(ptr %xm.ptr42), !dbg !224
  %xm.ptr44 = inttoptr i64 %call28 to ptr, !dbg !224
  %fget45 = call i64 @VariantPair.__field_get_tag(ptr %xm.ptr44), !dbg !224
  %xm.ptr46 = inttoptr i64 %call28 to ptr, !dbg !224
  %fget47 = call i64 @VariantPair.__field_get_payload(ptr %xm.ptr46), !dbg !224
  %call48 = call i64 @CodegenCtx.register_enum_tag(i64 %ctx39, i64 %v.i6441, i64 %fget43, i64 %fget45, i64 %fget47), !dbg !224
  br label %merge38, !dbg !224

else37:                                           ; preds = %while.body
  br label %merge38, !dbg !224

merge38:                                          ; preds = %else37, %then36
  %ifval49 = phi i64 [ %call48, %then36 ], [ 0, %else37 ], !dbg !224
  %i50 = load i64, ptr %i, align 8, !dbg !227
  %add51 = add i64 %i50, 1, !dbg !227
  store i64 %add51, ptr %i, align 8, !dbg !227
  br label %while.cond, !dbg !227
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal ptr @normalize_type_name(ptr %0) !dbg !138 {
entry:
  %name = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %name, align 8, !dbg !119
  %name1 = load ptr, ptr %name, align 8, !dbg !228
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !228
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !228
  %call = call i64 @strlen(ptr %a.ptr), !dbg !228
  %nlen = alloca i64, align 8, !dbg !228
  store i64 %call, ptr %nlen, align 8, !dbg !228
    #dbg_declare(ptr %nlen, !140, !DIExpression(), !229)
  %eq = icmp eq i64 %call, 0, !dbg !228
  %eq.i64 = zext i1 %eq to i64, !dbg !228
  %cond = trunc i64 %eq.i64 to i1, !dbg !228
  br i1 %cond, label %then, label %else, !dbg !228

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !230

else:                                             ; preds = %entry
  br label %merge, !dbg !230

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !230
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !230
  %call4 = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !230
  %eq5 = icmp eq i64 %call4, 38, !dbg !230
  %eq.i646 = zext i1 %eq5 to i64, !dbg !230
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !230
  br i1 %cond7, label %then8, label %else9, !dbg !230

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !231

else9:                                            ; preds = %merge
  br label %merge10, !dbg !231

merge10:                                          ; preds = %else9
  %i = alloca i64, align 8, !dbg !232
  store i64 0, ptr %i, align 8, !dbg !232
    #dbg_declare(ptr %i, !141, !DIExpression(), !233)
  br label %while.cond, !dbg !234

while.cond:                                       ; preds = %merge22, %merge10
  %i11 = load i64, ptr %i, align 8, !dbg !234
  %lt = icmp slt i64 %i11, %call, !dbg !234
  %lt.i64 = zext i1 %lt to i64, !dbg !234
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !234
  br i1 %cond12, label %while.body, label %while.end, !dbg !234

while.body:                                       ; preds = %while.cond
  %name13 = load ptr, ptr %name, align 8, !dbg !234
  %v.i6414 = ptrtoint ptr %name13 to i64, !dbg !234
  %i15 = load i64, ptr %i, align 8, !dbg !234
  %call16 = call i64 @byte_at(i64 %v.i6414, i64 %i15), !dbg !234
  %eq17 = icmp eq i64 %call16, 60, !dbg !234
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !234
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !234
  br i1 %cond19, label %then20, label %else21, !dbg !234

while.end:                                        ; preds = %while.cond
  %name28 = load ptr, ptr %name, align 8, !dbg !137
  %v.i6429 = ptrtoint ptr %name28 to i64, !dbg !137
  %ret.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !137
  ret ptr %ret.ptr30, !dbg !137

then20:                                           ; preds = %while.body
  %name23 = load ptr, ptr %name, align 8, !dbg !235
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !235
  %i25 = load i64, ptr %i, align 8, !dbg !235
  %call26 = call ptr @slice(i64 %v.i6424, i64 0, i64 %i25), !dbg !235
  %r.nat = ptrtoint ptr %call26 to i64, !dbg !235
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !235
  ret ptr %ret.ptr, !dbg !235

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !235

merge22:                                          ; preds = %else21
  %i27 = load i64, ptr %i, align 8, !dbg !236
  %add = add i64 %i27, 1, !dbg !236
  store i64 %add, ptr %i, align 8, !dbg !236
  br label %while.cond, !dbg !236
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

declare i64 @CodegenCtx.register_fn_ret_type(i64, i64, i64)

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_void(i64)

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

declare i64 @CodegenCtx.register_fn_type(i64, i64, i64)

define internal i64 @parse_field_pair(ptr %0) !dbg !237 {
entry:
  %s = alloca ptr, align 8, !dbg !226
  store ptr %0, ptr %s, align 8, !dbg !226
  %s1 = load ptr, ptr %s, align 8, !dbg !245
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !245
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !245
  %call = call i64 @strlen(ptr %a.ptr), !dbg !245
  %slen = alloca i64, align 8, !dbg !245
  store i64 %call, ptr %slen, align 8, !dbg !245
    #dbg_declare(ptr %slen, !239, !DIExpression(), !246)
  %colon = alloca i64, align 8, !dbg !247
  store i64 0, ptr %colon, align 8, !dbg !247
    #dbg_declare(ptr %colon, !240, !DIExpression(), !248)
  %found = alloca i64, align 8, !dbg !249
  store i64 0, ptr %found, align 8, !dbg !249
    #dbg_declare(ptr %found, !241, !DIExpression(), !250)
  %i = alloca i64, align 8, !dbg !251
  store i64 0, ptr %i, align 8, !dbg !251
    #dbg_declare(ptr %i, !242, !DIExpression(), !252)
  br label %while.cond, !dbg !253

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !253
  %lt = icmp slt i64 %i2, %call, !dbg !253
  %lt.i64 = zext i1 %lt to i64, !dbg !253
  %cond = trunc i64 %lt.i64 to i1, !dbg !253
  br i1 %cond, label %while.body, label %while.end, !dbg !253

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !253
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !253
  %i5 = load i64, ptr %i, align 8, !dbg !253
  %call6 = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !253
  %eq = icmp eq i64 %call6, 58, !dbg !253
  %eq.i64 = zext i1 %eq to i64, !dbg !253
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !253
  br i1 %cond7, label %then, label %else, !dbg !253

while.end:                                        ; preds = %while.cond
  %found10 = load i64, ptr %found, align 8, !dbg !254
  %not.cmp = icmp eq i64 %found10, 0, !dbg !254
  %not = zext i1 %not.cmp to i64, !dbg !254
  %cond11 = trunc i64 %not to i1, !dbg !254
  br i1 %cond11, label %then12, label %else13, !dbg !254

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !255
  store i64 %i8, ptr %colon, align 8, !dbg !255
  store i64 1, ptr %found, align 8, !dbg !256
  store i64 %call, ptr %i, align 8, !dbg !257
  br label %merge, !dbg !257

else:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !254
  %add = add i64 %i9, 1, !dbg !254
  store i64 %add, ptr %i, align 8, !dbg !254
  br label %merge, !dbg !254

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ %add, %else ], !dbg !254
  br label %while.cond, !dbg !254

then12:                                           ; preds = %while.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !258
  %s15 = load ptr, ptr %s, align 8, !dbg !258
  %v.i6416 = ptrtoint ptr %s15 to i64, !dbg !258
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !258
  store i64 %v.i6416, ptr %field, align 8, !dbg !258
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !258
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !258
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !258
  ret i64 %struct.i64, !dbg !258

else13:                                           ; preds = %while.end
  br label %merge14, !dbg !258

merge14:                                          ; preds = %else13
  %s18 = load ptr, ptr %s, align 8, !dbg !259
  %v.i6419 = ptrtoint ptr %s18 to i64, !dbg !259
  %colon20 = load i64, ptr %colon, align 8, !dbg !259
  %call21 = call ptr @slice(i64 %v.i6419, i64 0, i64 %colon20), !dbg !259
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !259
  %fname = alloca i64, align 8, !dbg !259
  store i64 %r.nat, ptr %fname, align 8, !dbg !259
    #dbg_declare(ptr %fname, !243, !DIExpression(), !260)
  %ftype = alloca ptr, align 8, !dbg !261
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %ftype, align 8, !dbg !261
    #dbg_declare(ptr %ftype, !244, !DIExpression(), !262)
  %colon22 = load i64, ptr %colon, align 8, !dbg !261
  %add23 = add i64 %colon22, 1, !dbg !261
  %lt24 = icmp slt i64 %add23, %call, !dbg !261
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !261
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !261
  br i1 %cond26, label %then27, label %else28, !dbg !261

then27:                                           ; preds = %merge14
  %s30 = load ptr, ptr %s, align 8, !dbg !263
  %v.i6431 = ptrtoint ptr %s30 to i64, !dbg !263
  %colon32 = load i64, ptr %colon, align 8, !dbg !263
  %add33 = add i64 %colon32, 1, !dbg !263
  %call34 = call ptr @slice(i64 %v.i6431, i64 %add33, i64 %call), !dbg !263
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !263
  store i64 %r.nat35, ptr %ftype, align 8, !dbg !263
  br label %merge29, !dbg !263

else28:                                           ; preds = %merge14
  br label %merge29, !dbg !263

merge29:                                          ; preds = %else28, %then27
  %ifval36 = phi i64 [ %r.nat35, %then27 ], [ 0, %else28 ], !dbg !263
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !264
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !264
  store i64 %r.nat, ptr %field38, align 8, !dbg !264
  %ftype39 = load ptr, ptr %ftype, align 8, !dbg !264
  %v.i6440 = ptrtoint ptr %ftype39 to i64, !dbg !264
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !264
  store i64 %v.i6440, ptr %field41, align 8, !dbg !264
  %struct.i6442 = ptrtoint ptr %struct37 to i64, !dbg !264
  ret i64 %struct.i6442, !dbg !264
}

define i64 @FieldPair.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !226
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !226
  %name = load i64, ptr %f.ptr, align 8, !dbg !226
  ret i64 %name, !dbg !226
}

declare i64 @CodegenCtx.lookup_struct_field_index(i64, i64, i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

define i64 @FieldPair.__field_get_type_str(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !226
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !226
  %type_str = load i64, ptr %f.ptr, align 8, !dbg !226
  ret i64 %type_str, !dbg !226
}

define internal ptr @strip_ref_prefix(ptr %0) !dbg !265 {
entry:
  %s = alloca ptr, align 8, !dbg !197
  store ptr %0, ptr %s, align 8, !dbg !197
  %s1 = load ptr, ptr %s, align 8, !dbg !269
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !269
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !269
  %call = call i64 @strlen(ptr %a.ptr), !dbg !269
  %slen = alloca i64, align 8, !dbg !269
  store i64 %call, ptr %slen, align 8, !dbg !269
    #dbg_declare(ptr %slen, !267, !DIExpression(), !270)
  %eq = icmp eq i64 %call, 0, !dbg !269
  %eq.i64 = zext i1 %eq to i64, !dbg !269
  %cond = trunc i64 %eq.i64 to i1, !dbg !269
  br i1 %cond, label %then, label %else, !dbg !269

then:                                             ; preds = %entry
  %s2 = load ptr, ptr %s, align 8, !dbg !271
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !271
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !271
  ret ptr %ret.ptr, !dbg !271

else:                                             ; preds = %entry
  br label %merge, !dbg !271

merge:                                            ; preds = %else
  %s4 = load ptr, ptr %s, align 8, !dbg !271
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !271
  %call6 = call i64 @byte_at(i64 %v.i645, i64 0), !dbg !271
  %ne = icmp ne i64 %call6, 38, !dbg !271
  %ne.i64 = zext i1 %ne to i64, !dbg !271
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !271
  br i1 %cond7, label %then8, label %else9, !dbg !271

then8:                                            ; preds = %merge
  %s11 = load ptr, ptr %s, align 8, !dbg !272
  %v.i6412 = ptrtoint ptr %s11 to i64, !dbg !272
  %ret.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !272
  ret ptr %ret.ptr13, !dbg !272

else9:                                            ; preds = %merge
  br label %merge10, !dbg !272

merge10:                                          ; preds = %else9
  %start = alloca i64, align 8, !dbg !273
  store i64 1, ptr %start, align 8, !dbg !273
    #dbg_declare(ptr %start, !268, !DIExpression(), !274)
  %start14 = load i64, ptr %start, align 8, !dbg !273
  %add = add i64 %start14, 4, !dbg !273
  %le = icmp sle i64 %add, %call, !dbg !273
  %le.i64 = zext i1 %le to i64, !dbg !273
  %cond15 = trunc i64 %le.i64 to i1, !dbg !273
  br i1 %cond15, label %then16, label %else17, !dbg !273

then16:                                           ; preds = %merge10
  %s19 = load ptr, ptr %s, align 8, !dbg !273
  %v.i6420 = ptrtoint ptr %s19 to i64, !dbg !273
  %start21 = load i64, ptr %start, align 8, !dbg !273
  %call22 = call i64 @byte_at(i64 %v.i6420, i64 %start21), !dbg !273
  %eq23 = icmp eq i64 %call22, 109, !dbg !273
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !273
  %and.l = trunc i64 %eq.i6424 to i1, !dbg !273
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !273

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !275

merge18:                                          ; preds = %else17, %merge59
  %ifval62 = phi i64 [ %ifval, %merge59 ], [ 0, %else17 ], !dbg !275
  %s63 = load ptr, ptr %s, align 8, !dbg !276
  %v.i6464 = ptrtoint ptr %s63 to i64, !dbg !276
  %start65 = load i64, ptr %start, align 8, !dbg !276
  %call66 = call ptr @slice(i64 %v.i6464, i64 %start65, i64 %call), !dbg !276
  %r.nat = ptrtoint ptr %call66 to i64, !dbg !276
  %ret.ptr67 = inttoptr i64 %r.nat to ptr, !dbg !276
  ret ptr %ret.ptr67, !dbg !276

and.rhs:                                          ; preds = %then16
  %s25 = load ptr, ptr %s, align 8, !dbg !273
  %v.i6426 = ptrtoint ptr %s25 to i64, !dbg !273
  %start27 = load i64, ptr %start, align 8, !dbg !273
  %add28 = add i64 %start27, 1, !dbg !273
  %call29 = call i64 @byte_at(i64 %v.i6426, i64 %add28), !dbg !273
  %eq30 = icmp eq i64 %call29, 117, !dbg !273
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !273
  %and.r = trunc i64 %eq.i6431 to i1, !dbg !273
  br label %and.merge, !dbg !273

and.merge:                                        ; preds = %and.rhs, %then16
  %and = phi i64 [ 0, %then16 ], [ %eq.i6431, %and.rhs ], !dbg !273
  %and.l32 = trunc i64 %and to i1, !dbg !273
  br i1 %and.l32, label %and.rhs33, label %and.merge34, !dbg !273

and.rhs33:                                        ; preds = %and.merge
  %s35 = load ptr, ptr %s, align 8, !dbg !273
  %v.i6436 = ptrtoint ptr %s35 to i64, !dbg !273
  %start37 = load i64, ptr %start, align 8, !dbg !273
  %add38 = add i64 %start37, 2, !dbg !273
  %call39 = call i64 @byte_at(i64 %v.i6436, i64 %add38), !dbg !273
  %eq40 = icmp eq i64 %call39, 116, !dbg !273
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !273
  %and.r42 = trunc i64 %eq.i6441 to i1, !dbg !273
  br label %and.merge34, !dbg !273

and.merge34:                                      ; preds = %and.rhs33, %and.merge
  %and43 = phi i64 [ 0, %and.merge ], [ %eq.i6441, %and.rhs33 ], !dbg !273
  %and.l44 = trunc i64 %and43 to i1, !dbg !273
  br i1 %and.l44, label %and.rhs45, label %and.merge46, !dbg !273

and.rhs45:                                        ; preds = %and.merge34
  %s47 = load ptr, ptr %s, align 8, !dbg !273
  %v.i6448 = ptrtoint ptr %s47 to i64, !dbg !273
  %start49 = load i64, ptr %start, align 8, !dbg !273
  %add50 = add i64 %start49, 3, !dbg !273
  %call51 = call i64 @byte_at(i64 %v.i6448, i64 %add50), !dbg !273
  %eq52 = icmp eq i64 %call51, 32, !dbg !273
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !273
  %and.r54 = trunc i64 %eq.i6453 to i1, !dbg !273
  br label %and.merge46, !dbg !273

and.merge46:                                      ; preds = %and.rhs45, %and.merge34
  %and55 = phi i64 [ 0, %and.merge34 ], [ %eq.i6453, %and.rhs45 ], !dbg !273
  %cond56 = trunc i64 %and55 to i1, !dbg !273
  br i1 %cond56, label %then57, label %else58, !dbg !273

then57:                                           ; preds = %and.merge46
  %start60 = load i64, ptr %start, align 8, !dbg !275
  %add61 = add i64 %start60, 4, !dbg !275
  store i64 %add61, ptr %start, align 8, !dbg !275
  br label %merge59, !dbg !275

else58:                                           ; preds = %and.merge46
  br label %merge59, !dbg !275

merge59:                                          ; preds = %else58, %then57
  %ifval = phi i64 [ %add61, %then57 ], [ 0, %else58 ], !dbg !275
  br label %merge18, !dbg !275
}

define internal ptr @normalize_generic(ptr %0) !dbg !211 {
entry:
  %s = alloca ptr, align 8, !dbg !276
  store ptr %0, ptr %s, align 8, !dbg !276
  %s1 = load ptr, ptr %s, align 8, !dbg !277
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !277
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !277
  %call = call i64 @strlen(ptr %a.ptr), !dbg !277
  %slen = alloca i64, align 8, !dbg !277
  store i64 %call, ptr %slen, align 8, !dbg !277
    #dbg_declare(ptr %slen, !213, !DIExpression(), !278)
  %i = alloca i64, align 8, !dbg !279
  store i64 0, ptr %i, align 8, !dbg !279
    #dbg_declare(ptr %i, !214, !DIExpression(), !280)
  br label %while.cond, !dbg !281

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !281
  %lt = icmp slt i64 %i2, %call, !dbg !281
  %lt.i64 = zext i1 %lt to i64, !dbg !281
  %cond = trunc i64 %lt.i64 to i1, !dbg !281
  br i1 %cond, label %while.body, label %while.end, !dbg !281

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !281
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !281
  %i5 = load i64, ptr %i, align 8, !dbg !281
  %call6 = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !281
  %eq = icmp eq i64 %call6, 60, !dbg !281
  %eq.i64 = zext i1 %eq to i64, !dbg !281
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !281
  br i1 %cond7, label %then, label %else, !dbg !281

while.end:                                        ; preds = %while.cond
  %s13 = load ptr, ptr %s, align 8, !dbg !210
  %v.i6414 = ptrtoint ptr %s13 to i64, !dbg !210
  %ret.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !210
  ret ptr %ret.ptr15, !dbg !210

then:                                             ; preds = %while.body
  %s8 = load ptr, ptr %s, align 8, !dbg !282
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !282
  %i10 = load i64, ptr %i, align 8, !dbg !282
  %call11 = call ptr @slice(i64 %v.i649, i64 0, i64 %i10), !dbg !282
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !282
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !282
  ret ptr %ret.ptr, !dbg !282

else:                                             ; preds = %while.body
  br label %merge, !dbg !282

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !283
  %add = add i64 %i12, 1, !dbg !283
  store i64 %add, ptr %i, align 8, !dbg !283
  br label %while.cond, !dbg !283
}

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64, i64)

define internal i64 @parse_variant_pair(ptr %0) !dbg !284 {
entry:
  %s = alloca ptr, align 8, !dbg !264
  store ptr %0, ptr %s, align 8, !dbg !264
  %s1 = load ptr, ptr %s, align 8, !dbg !296
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !296
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !296
  %call = call i64 @strlen(ptr %a.ptr), !dbg !296
  %slen = alloca i64, align 8, !dbg !296
  store i64 %call, ptr %slen, align 8, !dbg !296
    #dbg_declare(ptr %slen, !286, !DIExpression(), !297)
  %eq = alloca i64, align 8, !dbg !298
  store i64 0, ptr %eq, align 8, !dbg !298
    #dbg_declare(ptr %eq, !287, !DIExpression(), !299)
  %found = alloca i64, align 8, !dbg !300
  store i64 0, ptr %found, align 8, !dbg !300
    #dbg_declare(ptr %found, !288, !DIExpression(), !301)
  %i = alloca i64, align 8, !dbg !302
  store i64 0, ptr %i, align 8, !dbg !302
    #dbg_declare(ptr %i, !289, !DIExpression(), !303)
  br label %while.cond, !dbg !304

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !304
  %lt = icmp slt i64 %i2, %call, !dbg !304
  %lt.i64 = zext i1 %lt to i64, !dbg !304
  %cond = trunc i64 %lt.i64 to i1, !dbg !304
  br i1 %cond, label %while.body, label %while.end, !dbg !304

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !304
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !304
  %i5 = load i64, ptr %i, align 8, !dbg !304
  %call6 = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !304
  %eq7 = icmp eq i64 %call6, 61, !dbg !304
  %eq.i64 = zext i1 %eq7 to i64, !dbg !304
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !304
  br i1 %cond8, label %then, label %else, !dbg !304

while.end:                                        ; preds = %while.cond
  %found11 = load i64, ptr %found, align 8, !dbg !305
  %not.cmp = icmp eq i64 %found11, 0, !dbg !305
  %not = zext i1 %not.cmp to i64, !dbg !305
  %cond12 = trunc i64 %not to i1, !dbg !305
  br i1 %cond12, label %then13, label %else14, !dbg !305

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !306
  store i64 %i9, ptr %eq, align 8, !dbg !306
  store i64 1, ptr %found, align 8, !dbg !307
  store i64 %call, ptr %i, align 8, !dbg !308
  br label %merge, !dbg !308

else:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !305
  %add = add i64 %i10, 1, !dbg !305
  store i64 %add, ptr %i, align 8, !dbg !305
  br label %merge, !dbg !305

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ %add, %else ], !dbg !305
  br label %while.cond, !dbg !305

then13:                                           ; preds = %while.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !309
  %s16 = load ptr, ptr %s, align 8, !dbg !309
  %v.i6417 = ptrtoint ptr %s16 to i64, !dbg !309
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !309
  store i64 %v.i6417, ptr %field, align 8, !dbg !309
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !309
  store i64 0, ptr %field18, align 8, !dbg !309
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !309
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field19, align 8, !dbg !309
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !309
  ret i64 %struct.i64, !dbg !309

else14:                                           ; preds = %while.end
  br label %merge15, !dbg !309

merge15:                                          ; preds = %else14
  %s20 = load ptr, ptr %s, align 8, !dbg !310
  %v.i6421 = ptrtoint ptr %s20 to i64, !dbg !310
  %eq22 = load i64, ptr %eq, align 8, !dbg !310
  %call23 = call ptr @slice(i64 %v.i6421, i64 0, i64 %eq22), !dbg !310
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !310
  %vname = alloca i64, align 8, !dbg !310
  store i64 %r.nat, ptr %vname, align 8, !dbg !310
    #dbg_declare(ptr %vname, !290, !DIExpression(), !311)
  %tag = alloca i64, align 8, !dbg !312
  store i64 0, ptr %tag, align 8, !dbg !312
    #dbg_declare(ptr %tag, !291, !DIExpression(), !313)
  %payload = alloca ptr, align 8, !dbg !314
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %payload, align 8, !dbg !314
    #dbg_declare(ptr %payload, !292, !DIExpression(), !315)
  %eq24 = load i64, ptr %eq, align 8, !dbg !314
  %add25 = add i64 %eq24, 1, !dbg !314
  %lt26 = icmp slt i64 %add25, %call, !dbg !314
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !314
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !314
  br i1 %cond28, label %then29, label %else30, !dbg !314

then29:                                           ; preds = %merge15
  %at_pos = alloca i64, align 8, !dbg !316
  %eq32 = load i64, ptr %eq, align 8, !dbg !316
  %add33 = add i64 %eq32, 1, !dbg !316
  store i64 %add33, ptr %at_pos, align 8, !dbg !316
    #dbg_declare(ptr %at_pos, !293, !DIExpression(), !317)
  %at_found = alloca i64, align 8, !dbg !318
  store i64 0, ptr %at_found, align 8, !dbg !318
    #dbg_declare(ptr %at_found, !294, !DIExpression(), !319)
  %j = alloca i64, align 8, !dbg !320
  %eq34 = load i64, ptr %eq, align 8, !dbg !320
  %add35 = add i64 %eq34, 1, !dbg !320
  store i64 %add35, ptr %j, align 8, !dbg !320
    #dbg_declare(ptr %j, !295, !DIExpression(), !321)
  br label %while.cond36, !dbg !322

else30:                                           ; preds = %merge15
  br label %merge31, !dbg !323

merge31:                                          ; preds = %else30, %merge61
  %ifval95 = phi i64 [ %ifval94, %merge61 ], [ 0, %else30 ], !dbg !323
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !324
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !324
  store i64 %r.nat, ptr %field97, align 8, !dbg !324
  %tag98 = load i64, ptr %tag, align 8, !dbg !324
  %field99 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !324
  store i64 %tag98, ptr %field99, align 8, !dbg !324
  %payload100 = load ptr, ptr %payload, align 8, !dbg !324
  %v.i64101 = ptrtoint ptr %payload100 to i64, !dbg !324
  %field102 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct96, i32 0, i32 2, !dbg !324
  store i64 %v.i64101, ptr %field102, align 8, !dbg !324
  %struct.i64103 = ptrtoint ptr %struct96 to i64, !dbg !324
  ret i64 %struct.i64103, !dbg !324

while.cond36:                                     ; preds = %merge52, %then29
  %j39 = load i64, ptr %j, align 8, !dbg !322
  %lt40 = icmp slt i64 %j39, %call, !dbg !322
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !322
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !322
  br i1 %cond42, label %while.body37, label %while.end38, !dbg !322

while.body37:                                     ; preds = %while.cond36
  %s43 = load ptr, ptr %s, align 8, !dbg !322
  %v.i6444 = ptrtoint ptr %s43 to i64, !dbg !322
  %j45 = load i64, ptr %j, align 8, !dbg !322
  %call46 = call i64 @byte_at(i64 %v.i6444, i64 %j45), !dbg !322
  %eq47 = icmp eq i64 %call46, 64, !dbg !322
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !322
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !322
  br i1 %cond49, label %then50, label %else51, !dbg !322

while.end38:                                      ; preds = %while.cond36
  %at_found57 = load i64, ptr %at_found, align 8, !dbg !325
  %cond58 = trunc i64 %at_found57 to i1, !dbg !325
  br i1 %cond58, label %then59, label %else60, !dbg !325

then50:                                           ; preds = %while.body37
  %j53 = load i64, ptr %j, align 8, !dbg !326
  store i64 %j53, ptr %at_pos, align 8, !dbg !326
  store i64 1, ptr %at_found, align 8, !dbg !327
  store i64 %call, ptr %j, align 8, !dbg !328
  br label %merge52, !dbg !328

else51:                                           ; preds = %while.body37
  %j54 = load i64, ptr %j, align 8, !dbg !325
  %add55 = add i64 %j54, 1, !dbg !325
  store i64 %add55, ptr %j, align 8, !dbg !325
  br label %merge52, !dbg !325

merge52:                                          ; preds = %else51, %then50
  %ifval56 = phi i64 [ %call, %then50 ], [ %add55, %else51 ], !dbg !325
  br label %while.cond36, !dbg !325

then59:                                           ; preds = %while.end38
  %s62 = load ptr, ptr %s, align 8, !dbg !329
  %v.i6463 = ptrtoint ptr %s62 to i64, !dbg !329
  %eq64 = load i64, ptr %eq, align 8, !dbg !329
  %add65 = add i64 %eq64, 1, !dbg !329
  %at_pos66 = load i64, ptr %at_pos, align 8, !dbg !329
  %call67 = call ptr @slice(i64 %v.i6463, i64 %add65, i64 %at_pos66), !dbg !329
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !329
  %a.ptr69 = inttoptr i64 %r.nat68 to ptr, !dbg !329
  %call70 = call i64 @parse_u64_str(ptr %a.ptr69), !dbg !329
  store i64 %call70, ptr %tag, align 8, !dbg !329
  %at_pos71 = load i64, ptr %at_pos, align 8, !dbg !329
  %add72 = add i64 %at_pos71, 1, !dbg !329
  %lt73 = icmp slt i64 %add72, %call, !dbg !329
  %lt.i6474 = zext i1 %lt73 to i64, !dbg !329
  %cond75 = trunc i64 %lt.i6474 to i1, !dbg !329
  br i1 %cond75, label %then76, label %else77, !dbg !329

else60:                                           ; preds = %while.end38
  %s86 = load ptr, ptr %s, align 8, !dbg !323
  %v.i6487 = ptrtoint ptr %s86 to i64, !dbg !323
  %eq88 = load i64, ptr %eq, align 8, !dbg !323
  %add89 = add i64 %eq88, 1, !dbg !323
  %call90 = call ptr @slice(i64 %v.i6487, i64 %add89, i64 %call), !dbg !323
  %r.nat91 = ptrtoint ptr %call90 to i64, !dbg !323
  %a.ptr92 = inttoptr i64 %r.nat91 to ptr, !dbg !323
  %call93 = call i64 @parse_u64_str(ptr %a.ptr92), !dbg !323
  store i64 %call93, ptr %tag, align 8, !dbg !323
  br label %merge61, !dbg !323

merge61:                                          ; preds = %else60, %merge78
  %ifval94 = phi i64 [ %ifval85, %merge78 ], [ %call93, %else60 ], !dbg !323
  br label %merge31, !dbg !323

then76:                                           ; preds = %then59
  %s79 = load ptr, ptr %s, align 8, !dbg !330
  %v.i6480 = ptrtoint ptr %s79 to i64, !dbg !330
  %at_pos81 = load i64, ptr %at_pos, align 8, !dbg !330
  %add82 = add i64 %at_pos81, 1, !dbg !330
  %call83 = call ptr @slice(i64 %v.i6480, i64 %add82, i64 %call), !dbg !330
  %r.nat84 = ptrtoint ptr %call83 to i64, !dbg !330
  store i64 %r.nat84, ptr %payload, align 8, !dbg !330
  br label %merge78, !dbg !330

else77:                                           ; preds = %then59
  br label %merge78, !dbg !330

merge78:                                          ; preds = %else77, %then76
  %ifval85 = phi i64 [ %r.nat84, %then76 ], [ 0, %else77 ], !dbg !330
  br label %merge61, !dbg !330
}

define i64 @VariantPair.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !264
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !264
  %name = load i64, ptr %f.ptr, align 8, !dbg !264
  ret i64 %name, !dbg !264
}

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CodegenCtx.register_enum_tag(i64, i64, i64, i64, i64)

define i64 @VariantPair.__field_get_tag(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !264
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !264
  %tag = load i64, ptr %f.ptr, align 8, !dbg !264
  ret i64 %tag, !dbg !264
}

define i64 @VariantPair.__field_get_payload(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !264
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !264
  %payload = load i64, ptr %f.ptr, align 8, !dbg !264
  ret i64 %payload, !dbg !264
}

define i64 @FieldPair.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !226
  store i64 %1, ptr %f.ptr, align 8, !dbg !226
  ret i64 0, !dbg !226
}

define i64 @FieldPair.__field_set_type_str(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !226
  store i64 %1, ptr %f.ptr, align 8, !dbg !226
  ret i64 0, !dbg !226
}

declare noalias ptr @malloc(i32)

define i64 @VariantPair.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !264
  store i64 %1, ptr %f.ptr, align 8, !dbg !264
  ret i64 0, !dbg !264
}

define i64 @VariantPair.__field_set_tag(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !264
  store i64 %1, ptr %f.ptr, align 8, !dbg !264
  ret i64 0, !dbg !264
}

define i64 @VariantPair.__field_set_payload(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !264
  store i64 %1, ptr %f.ptr, align 8, !dbg !264
  ret i64 0, !dbg !264
}

define internal i64 @parse_u64_str(ptr %0) !dbg !331 {
entry:
  %s = alloca ptr, align 8, !dbg !324
  store ptr %0, ptr %s, align 8, !dbg !324
  %n = alloca i64, align 8, !dbg !337
  store i64 0, ptr %n, align 8, !dbg !337
    #dbg_declare(ptr %n, !333, !DIExpression(), !338)
  %i = alloca i64, align 8, !dbg !339
  store i64 0, ptr %i, align 8, !dbg !339
    #dbg_declare(ptr %i, !334, !DIExpression(), !340)
  %s1 = load ptr, ptr %s, align 8, !dbg !341
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !341
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !341
  %call = call i64 @strlen(ptr %a.ptr), !dbg !341
  %slen = alloca i64, align 8, !dbg !341
  store i64 %call, ptr %slen, align 8, !dbg !341
    #dbg_declare(ptr %slen, !335, !DIExpression(), !342)
  br label %while.cond, !dbg !343

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !343
  %lt = icmp slt i64 %i2, %call, !dbg !343
  %lt.i64 = zext i1 %lt to i64, !dbg !343
  %cond = trunc i64 %lt.i64 to i1, !dbg !343
  br i1 %cond, label %while.body, label %while.end, !dbg !343

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !344
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !344
  %i5 = load i64, ptr %i, align 8, !dbg !344
  %call6 = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !344
  %b = alloca i64, align 8, !dbg !344
  store i64 %call6, ptr %b, align 8, !dbg !344
    #dbg_declare(ptr %b, !336, !DIExpression(), !345)
  %lt7 = icmp slt i64 %call6, 48, !dbg !344
  %lt.i648 = zext i1 %lt7 to i64, !dbg !344
  %or.l = trunc i64 %lt.i648 to i1, !dbg !344
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !344

while.end:                                        ; preds = %while.cond
  %n14 = load i64, ptr %n, align 8, !dbg !346
  ret i64 %n14, !dbg !346

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call6, 57, !dbg !344
  %gt.i64 = zext i1 %gt to i64, !dbg !344
  br label %or.merge, !dbg !344

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !344
  %cond9 = trunc i64 %or to i1, !dbg !344
  br i1 %cond9, label %then, label %else, !dbg !344

then:                                             ; preds = %or.merge
  %n10 = load i64, ptr %n, align 8, !dbg !347
  ret i64 %n10, !dbg !347

else:                                             ; preds = %or.merge
  br label %merge, !dbg !347

merge:                                            ; preds = %else
  %n11 = load i64, ptr %n, align 8, !dbg !348
  %mul = mul i64 %n11, 10, !dbg !348
  %sub = sub i64 %call6, 48, !dbg !348
  %add = add i64 %mul, %sub, !dbg !348
  store i64 %add, ptr %n, align 8, !dbg !348
  %i12 = load i64, ptr %i, align 8, !dbg !349
  %add13 = add i64 %i12, 1, !dbg !349
  store i64 %add13, ptr %i, align 8, !dbg !349
  br label %while.cond, !dbg !349
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/manifest_meta.vl", directory: ".")
!2 = distinct !DISubprogram(name: "read_dep_meta_file", linkageName: "read_dep_meta_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "fd", scope: !2, file: !1, line: 59, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "size", scope: !2, file: !1, line: 65, type: !7)
!9 = !DILocalVariable(name: "buf", scope: !2, file: !1, line: 71, type: !7)
!10 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 76, type: !7)
!11 = !DILocation(line: 59, column: 5, scope: !2)
!12 = !DILocation(line: 59, scope: !2)
!13 = !DILocation(line: 63, column: 9, scope: !2)
!14 = !DILocation(line: 65, column: 5, scope: !2)
!15 = !DILocation(line: 65, scope: !2)
!16 = !DILocation(line: 69, column: 9, scope: !2)
!17 = !DILocation(line: 71, column: 5, scope: !2)
!18 = !DILocation(line: 71, scope: !2)
!19 = !DILocation(line: 74, column: 9, scope: !2)
!20 = !DILocation(line: 76, column: 5, scope: !2)
!21 = !DILocation(line: 76, scope: !2)
!22 = !DILocation(line: 81, column: 16, scope: !2)
!23 = !DILocation(line: 79, column: 9, scope: !2)
!24 = !DILocation(line: 82, column: 5, scope: !2)
!25 = distinct !DISubprogram(name: "load_vlmeta", linkageName: "load_vlmeta", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37}
!27 = !DILocalVariable(name: "clen", scope: !25, file: !1, line: 92, type: !7)
!28 = !DILocalVariable(name: "loaded_fn", scope: !25, file: !1, line: 95, type: !7)
!29 = !DILocalVariable(name: "loaded_struct", scope: !25, file: !1, line: 96, type: !7)
!30 = !DILocalVariable(name: "loaded_enum", scope: !25, file: !1, line: 97, type: !7)
!31 = !DILocalVariable(name: "skipped", scope: !25, file: !1, line: 98, type: !7)
!32 = !DILocalVariable(name: "line_start", scope: !25, file: !1, line: 100, type: !7)
!33 = !DILocalVariable(name: "pos", scope: !25, file: !1, line: 101, type: !7)
!34 = !DILocalVariable(name: "is_nl", scope: !25, file: !1, line: 103, type: !7)
!35 = !DILocalVariable(name: "at_end", scope: !25, file: !1, line: 109, type: !7)
!36 = !DILocalVariable(name: "line", scope: !25, file: !1, line: 112, type: !7)
!37 = !DILocalVariable(name: "r", scope: !25, file: !1, line: 113, type: !7)
!38 = !DILocation(line: 92, column: 5, scope: !25)
!39 = !DILocation(line: 92, scope: !25)
!40 = !DILocation(line: 93, column: 20, scope: !25)
!41 = !DILocation(line: 95, column: 5, scope: !25)
!42 = !DILocation(line: 95, scope: !25)
!43 = !DILocation(line: 96, column: 5, scope: !25)
!44 = !DILocation(line: 96, scope: !25)
!45 = !DILocation(line: 97, column: 5, scope: !25)
!46 = !DILocation(line: 97, scope: !25)
!47 = !DILocation(line: 98, column: 5, scope: !25)
!48 = !DILocation(line: 98, scope: !25)
!49 = !DILocation(line: 100, column: 5, scope: !25)
!50 = !DILocation(line: 100, scope: !25)
!51 = !DILocation(line: 101, column: 5, scope: !25)
!52 = !DILocation(line: 101, scope: !25)
!53 = !DILocation(line: 102, column: 5, scope: !25)
!54 = !DILocation(line: 103, column: 9, scope: !25)
!55 = !DILocation(line: 103, scope: !25)
!56 = !DILocation(line: 121, column: 13, scope: !25)
!57 = !DILocation(line: 106, column: 23, scope: !25)
!58 = !DILocation(line: 109, column: 9, scope: !25)
!59 = !DILocation(line: 109, scope: !25)
!60 = !DILocation(line: 119, column: 24, scope: !25)
!61 = !DILocation(line: 112, column: 17, scope: !25)
!62 = !DILocation(line: 112, scope: !25)
!63 = !DILocation(line: 113, column: 17, scope: !25)
!64 = !DILocation(line: 113, scope: !25)
!65 = !DILocation(line: 117, column: 37, scope: !25)
!66 = !DILocation(line: 114, column: 39, scope: !25)
!67 = !DILocation(line: 115, column: 43, scope: !25)
!68 = !DILocation(line: 116, column: 41, scope: !25)
!69 = distinct !DISubprogram(name: "parse_vlmeta_line", linkageName: "parse_vlmeta_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74, !75, !76}
!71 = !DILocalVariable(name: "llen", scope: !69, file: !1, line: 142, type: !7)
!72 = !DILocalVariable(name: "line", scope: !69, file: !1, line: 146, type: !7)
!73 = !DILocalVariable(name: "fields", scope: !69, file: !1, line: 155, type: !7)
!74 = !DILocalVariable(name: "fc", scope: !69, file: !1, line: 156, type: !7)
!75 = !DILocalVariable(name: "kind", scope: !69, file: !1, line: 158, type: !7)
!76 = !DILocalVariable(name: "name", scope: !69, file: !1, line: 159, type: !7)
!77 = !DILocation(line: 142, column: 5, scope: !69)
!78 = !DILocation(line: 142, scope: !69)
!79 = !DILocation(line: 143, column: 20, scope: !69)
!80 = !DILocation(line: 144, column: 35, scope: !69)
!81 = !DILocation(line: 146, column: 5, scope: !69)
!82 = !DILocation(line: 146, scope: !69)
!83 = !DILocation(line: 151, column: 28, scope: !69)
!84 = !DILocation(line: 155, column: 5, scope: !69)
!85 = !DILocation(line: 155, scope: !69)
!86 = !DILocation(line: 156, column: 5, scope: !69)
!87 = !DILocation(line: 156, scope: !69)
!88 = !DILocation(line: 149, column: 18, scope: !69)
!89 = !DILocation(line: 150, column: 18, scope: !69)
!90 = !DILocation(line: 157, column: 17, scope: !69)
!91 = !DILocation(line: 158, column: 5, scope: !69)
!92 = !DILocation(line: 158, scope: !69)
!93 = !DILocation(line: 159, column: 5, scope: !69)
!94 = !DILocation(line: 159, scope: !69)
!95 = !DILocation(line: 160, column: 28, scope: !69)
!96 = !DILocation(line: 164, column: 9, scope: !69)
!97 = !DILocation(line: 163, column: 21, scope: !69)
!98 = !DILocation(line: 167, column: 9, scope: !69)
!99 = !DILocation(line: 170, column: 9, scope: !69)
!100 = !DILocation(line: 172, column: 5, scope: !69)
!101 = distinct !DISubprogram(name: "split_tabs", linkageName: "split_tabs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107}
!103 = !DILocalVariable(name: "fields", scope: !101, file: !1, line: 177, type: !7)
!104 = !DILocalVariable(name: "fstart", scope: !101, file: !1, line: 178, type: !7)
!105 = !DILocalVariable(name: "i", scope: !101, file: !1, line: 179, type: !7)
!106 = !DILocalVariable(name: "at_end", scope: !101, file: !1, line: 181, type: !7)
!107 = !DILocalVariable(name: "is_tab", scope: !101, file: !1, line: 182, type: !7)
!108 = !DILocation(line: 177, column: 5, scope: !101)
!109 = !DILocation(line: 177, scope: !101)
!110 = !DILocation(line: 178, column: 5, scope: !101)
!111 = !DILocation(line: 178, scope: !101)
!112 = !DILocation(line: 179, column: 5, scope: !101)
!113 = !DILocation(line: 179, scope: !101)
!114 = !DILocation(line: 180, column: 5, scope: !101)
!115 = !DILocation(line: 181, column: 9, scope: !101)
!116 = !DILocation(line: 181, scope: !101)
!117 = !DILocation(line: 182, column: 9, scope: !101)
!118 = !DILocation(line: 182, scope: !101)
!119 = !DILocation(line: 198, column: 5, scope: !101)
!120 = !DILocation(line: 185, column: 24, scope: !101)
!121 = !DILocation(line: 194, column: 20, scope: !101)
!122 = !DILocation(line: 196, column: 11, scope: !101)
!123 = distinct !DISubprogram(name: "load_fn_record", linkageName: "load_fn_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136}
!125 = !DILocalVariable(name: "existing", scope: !123, file: !1, line: 232, type: !7)
!126 = !DILocalVariable(name: "ret_raw", scope: !123, file: !1, line: 235, type: !7)
!127 = !DILocalVariable(name: "ret_norm", scope: !123, file: !1, line: 238, type: !7)
!128 = !DILocalVariable(name: "fc", scope: !123, file: !1, line: 248, type: !7)
!129 = !DILocalVariable(name: "param_count", scope: !123, file: !1, line: 249, type: !7)
!130 = !DILocalVariable(name: "typed_params", scope: !123, file: !1, line: 250, type: !7)
!131 = !DILocalVariable(name: "pi", scope: !123, file: !1, line: 251, type: !7)
!132 = !DILocalVariable(name: "ptype_raw", scope: !123, file: !1, line: 253, type: !7)
!133 = !DILocalVariable(name: "ptype", scope: !123, file: !1, line: 254, type: !7)
!134 = !DILocalVariable(name: "key", scope: !123, file: !1, line: 259, type: !7)
!135 = !DILocalVariable(name: "typed_ret", scope: !123, file: !1, line: 269, type: !7)
!136 = !DILocalVariable(name: "typed_fn_ty", scope: !123, file: !1, line: 273, type: !7)
!137 = !DILocation(line: 224, column: 5, scope: !138)
!138 = distinct !DISubprogram(name: "normalize_type_name", linkageName: "normalize_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141}
!140 = !DILocalVariable(name: "nlen", scope: !138, file: !1, line: 211, type: !7)
!141 = !DILocalVariable(name: "i", scope: !138, file: !1, line: 217, type: !7)
!142 = !DILocation(line: 232, column: 5, scope: !123)
!143 = !DILocation(line: 232, scope: !123)
!144 = !DILocation(line: 233, column: 31, scope: !123)
!145 = !DILocation(line: 235, column: 5, scope: !123)
!146 = !DILocation(line: 235, scope: !123)
!147 = !DILocation(line: 236, column: 31, scope: !123)
!148 = !DILocation(line: 238, column: 5, scope: !123)
!149 = !DILocation(line: 238, scope: !123)
!150 = !DILocation(line: 240, column: 18, scope: !123)
!151 = !DILocation(line: 248, column: 5, scope: !123)
!152 = !DILocation(line: 248, scope: !123)
!153 = !DILocation(line: 249, column: 5, scope: !123)
!154 = !DILocation(line: 249, scope: !123)
!155 = !DILocation(line: 250, column: 5, scope: !123)
!156 = !DILocation(line: 250, scope: !123)
!157 = !DILocation(line: 251, column: 5, scope: !123)
!158 = !DILocation(line: 251, scope: !123)
!159 = !DILocation(line: 252, column: 5, scope: !123)
!160 = !DILocation(line: 253, column: 9, scope: !123)
!161 = !DILocation(line: 253, scope: !123)
!162 = !DILocation(line: 254, column: 9, scope: !123)
!163 = !DILocation(line: 254, scope: !123)
!164 = !DILocation(line: 265, column: 12, scope: !123)
!165 = !DILocation(line: 256, column: 19, scope: !123)
!166 = !DILocation(line: 259, column: 13, scope: !123)
!167 = !DILocation(line: 259, scope: !123)
!168 = !DILocation(line: 269, column: 9, scope: !123)
!169 = !DILocation(line: 269, scope: !123)
!170 = !DILocation(line: 277, column: 25, scope: !123)
!171 = !DILocation(line: 284, column: 5, scope: !123)
!172 = !DILocation(line: 271, column: 23, scope: !123)
!173 = !DILocation(line: 273, column: 9, scope: !123)
!174 = !DILocation(line: 273, scope: !123)
!175 = !DILocation(line: 275, column: 25, scope: !123)
!176 = distinct !DISubprogram(name: "load_struct_record", linkageName: "load_struct_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179, !180, !181, !182, !183}
!178 = !DILocalVariable(name: "fc", scope: !176, file: !1, line: 289, type: !7)
!179 = !DILocalVariable(name: "first", scope: !176, file: !1, line: 292, type: !7)
!180 = !DILocalVariable(name: "field_count", scope: !176, file: !1, line: 298, type: !7)
!181 = !DILocalVariable(name: "i", scope: !176, file: !1, line: 300, type: !7)
!182 = !DILocalVariable(name: "pair", scope: !176, file: !1, line: 302, type: !7)
!183 = !DILocalVariable(name: "ftype", scope: !176, file: !1, line: 304, type: !7)
!184 = !DILocation(line: 289, column: 5, scope: !176)
!185 = !DILocation(line: 289, scope: !176)
!186 = !DILocation(line: 290, column: 17, scope: !176)
!187 = !DILocation(line: 292, column: 5, scope: !176)
!188 = !DILocation(line: 292, scope: !176)
!189 = !DILocation(line: 295, column: 13, scope: !176)
!190 = !DILocation(line: 298, column: 5, scope: !176)
!191 = !DILocation(line: 298, scope: !176)
!192 = !DILocation(line: 300, column: 5, scope: !176)
!193 = !DILocation(line: 300, scope: !176)
!194 = !DILocation(line: 301, column: 5, scope: !176)
!195 = !DILocation(line: 302, column: 9, scope: !176)
!196 = !DILocation(line: 302, scope: !176)
!197 = !DILocation(line: 322, column: 5, scope: !176)
!198 = !DILocation(line: 304, column: 13, scope: !176)
!199 = !DILocation(line: 304, scope: !176)
!200 = !DILocation(line: 316, column: 23, scope: !176)
!201 = !DILocation(line: 320, column: 11, scope: !176)
!202 = !DILocation(line: 305, column: 48, scope: !176)
!203 = !DILocation(line: 314, column: 27, scope: !176)
!204 = distinct !DISubprogram(name: "load_enum_record", linkageName: "load_enum_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206, !207, !208, !209}
!206 = !DILocalVariable(name: "fc", scope: !204, file: !1, line: 354, type: !7)
!207 = !DILocalVariable(name: "first", scope: !204, file: !1, line: 357, type: !7)
!208 = !DILocalVariable(name: "i", scope: !204, file: !1, line: 363, type: !7)
!209 = !DILocalVariable(name: "pair", scope: !204, file: !1, line: 365, type: !7)
!210 = !DILocation(line: 349, column: 5, scope: !211)
!211 = distinct !DISubprogram(name: "normalize_generic", linkageName: "normalize_generic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !212)
!212 = !{!213, !214}
!213 = !DILocalVariable(name: "slen", scope: !211, file: !1, line: 341, type: !7)
!214 = !DILocalVariable(name: "i", scope: !211, file: !1, line: 342, type: !7)
!215 = !DILocation(line: 354, column: 5, scope: !204)
!216 = !DILocation(line: 354, scope: !204)
!217 = !DILocation(line: 355, column: 17, scope: !204)
!218 = !DILocation(line: 357, column: 5, scope: !204)
!219 = !DILocation(line: 357, scope: !204)
!220 = !DILocation(line: 360, column: 13, scope: !204)
!221 = !DILocation(line: 363, column: 5, scope: !204)
!222 = !DILocation(line: 363, scope: !204)
!223 = !DILocation(line: 364, column: 5, scope: !204)
!224 = !DILocation(line: 365, column: 9, scope: !204)
!225 = !DILocation(line: 365, scope: !204)
!226 = !DILocation(line: 373, column: 5, scope: !204)
!227 = !DILocation(line: 371, column: 11, scope: !204)
!228 = !DILocation(line: 211, column: 5, scope: !138)
!229 = !DILocation(line: 211, scope: !138)
!230 = !DILocation(line: 212, column: 20, scope: !138)
!231 = !DILocation(line: 215, column: 32, scope: !138)
!232 = !DILocation(line: 217, column: 5, scope: !138)
!233 = !DILocation(line: 217, scope: !138)
!234 = !DILocation(line: 218, column: 5, scope: !138)
!235 = !DILocation(line: 220, column: 13, scope: !138)
!236 = !DILocation(line: 222, column: 11, scope: !138)
!237 = distinct !DISubprogram(name: "parse_field_pair", linkageName: "parse_field_pair", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239, !240, !241, !242, !243, !244}
!239 = !DILocalVariable(name: "slen", scope: !237, file: !1, line: 386, type: !7)
!240 = !DILocalVariable(name: "colon", scope: !237, file: !1, line: 387, type: !7)
!241 = !DILocalVariable(name: "found", scope: !237, file: !1, line: 388, type: !7)
!242 = !DILocalVariable(name: "i", scope: !237, file: !1, line: 389, type: !7)
!243 = !DILocalVariable(name: "fname", scope: !237, file: !1, line: 402, type: !7)
!244 = !DILocalVariable(name: "ftype", scope: !237, file: !1, line: 403, type: !7)
!245 = !DILocation(line: 386, column: 5, scope: !237)
!246 = !DILocation(line: 386, scope: !237)
!247 = !DILocation(line: 387, column: 5, scope: !237)
!248 = !DILocation(line: 387, scope: !237)
!249 = !DILocation(line: 388, column: 5, scope: !237)
!250 = !DILocation(line: 388, scope: !237)
!251 = !DILocation(line: 389, column: 5, scope: !237)
!252 = !DILocation(line: 389, scope: !237)
!253 = !DILocation(line: 390, column: 5, scope: !237)
!254 = !DILocation(line: 396, column: 15, scope: !237)
!255 = !DILocation(line: 392, column: 19, scope: !237)
!256 = !DILocation(line: 393, column: 19, scope: !237)
!257 = !DILocation(line: 394, column: 15, scope: !237)
!258 = !DILocation(line: 400, column: 9, scope: !237)
!259 = !DILocation(line: 402, column: 5, scope: !237)
!260 = !DILocation(line: 402, scope: !237)
!261 = !DILocation(line: 403, column: 5, scope: !237)
!262 = !DILocation(line: 403, scope: !237)
!263 = !DILocation(line: 405, column: 15, scope: !237)
!264 = !DILocation(line: 407, column: 5, scope: !237)
!265 = distinct !DISubprogram(name: "strip_ref_prefix", linkageName: "strip_ref_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !266)
!266 = !{!267, !268}
!267 = !DILocalVariable(name: "slen", scope: !265, file: !1, line: 326, type: !7)
!268 = !DILocalVariable(name: "start", scope: !265, file: !1, line: 330, type: !7)
!269 = !DILocation(line: 326, column: 5, scope: !265)
!270 = !DILocation(line: 326, scope: !265)
!271 = !DILocation(line: 327, column: 20, scope: !265)
!272 = !DILocation(line: 328, column: 29, scope: !265)
!273 = !DILocation(line: 330, column: 5, scope: !265)
!274 = !DILocation(line: 330, scope: !265)
!275 = !DILocation(line: 334, column: 19, scope: !265)
!276 = !DILocation(line: 337, column: 5, scope: !265)
!277 = !DILocation(line: 341, column: 5, scope: !211)
!278 = !DILocation(line: 341, scope: !211)
!279 = !DILocation(line: 342, column: 5, scope: !211)
!280 = !DILocation(line: 342, scope: !211)
!281 = !DILocation(line: 343, column: 5, scope: !211)
!282 = !DILocation(line: 345, column: 13, scope: !211)
!283 = !DILocation(line: 347, column: 11, scope: !211)
!284 = distinct !DISubprogram(name: "parse_variant_pair", linkageName: "parse_variant_pair", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !285)
!285 = !{!286, !287, !288, !289, !290, !291, !292, !293, !294, !295}
!286 = !DILocalVariable(name: "slen", scope: !284, file: !1, line: 417, type: !7)
!287 = !DILocalVariable(name: "eq", scope: !284, file: !1, line: 418, type: !7)
!288 = !DILocalVariable(name: "found", scope: !284, file: !1, line: 419, type: !7)
!289 = !DILocalVariable(name: "i", scope: !284, file: !1, line: 420, type: !7)
!290 = !DILocalVariable(name: "vname", scope: !284, file: !1, line: 433, type: !7)
!291 = !DILocalVariable(name: "tag", scope: !284, file: !1, line: 434, type: !7)
!292 = !DILocalVariable(name: "payload", scope: !284, file: !1, line: 435, type: !7)
!293 = !DILocalVariable(name: "at_pos", scope: !284, file: !1, line: 439, type: !7)
!294 = !DILocalVariable(name: "at_found", scope: !284, file: !1, line: 440, type: !7)
!295 = !DILocalVariable(name: "j", scope: !284, file: !1, line: 441, type: !7)
!296 = !DILocation(line: 417, column: 5, scope: !284)
!297 = !DILocation(line: 417, scope: !284)
!298 = !DILocation(line: 418, column: 5, scope: !284)
!299 = !DILocation(line: 418, scope: !284)
!300 = !DILocation(line: 419, column: 5, scope: !284)
!301 = !DILocation(line: 419, scope: !284)
!302 = !DILocation(line: 420, column: 5, scope: !284)
!303 = !DILocation(line: 420, scope: !284)
!304 = !DILocation(line: 421, column: 5, scope: !284)
!305 = !DILocation(line: 427, column: 15, scope: !284)
!306 = !DILocation(line: 423, column: 16, scope: !284)
!307 = !DILocation(line: 424, column: 19, scope: !284)
!308 = !DILocation(line: 425, column: 15, scope: !284)
!309 = !DILocation(line: 431, column: 9, scope: !284)
!310 = !DILocation(line: 433, column: 5, scope: !284)
!311 = !DILocation(line: 433, scope: !284)
!312 = !DILocation(line: 434, column: 5, scope: !284)
!313 = !DILocation(line: 434, scope: !284)
!314 = !DILocation(line: 435, column: 5, scope: !284)
!315 = !DILocation(line: 435, scope: !284)
!316 = !DILocation(line: 439, column: 9, scope: !284)
!317 = !DILocation(line: 439, scope: !284)
!318 = !DILocation(line: 440, column: 9, scope: !284)
!319 = !DILocation(line: 440, scope: !284)
!320 = !DILocation(line: 441, column: 9, scope: !284)
!321 = !DILocation(line: 441, scope: !284)
!322 = !DILocation(line: 442, column: 9, scope: !284)
!323 = !DILocation(line: 457, column: 17, scope: !284)
!324 = !DILocation(line: 460, column: 5, scope: !284)
!325 = !DILocation(line: 448, column: 19, scope: !284)
!326 = !DILocation(line: 444, column: 24, scope: !284)
!327 = !DILocation(line: 445, column: 26, scope: !284)
!328 = !DILocation(line: 446, column: 19, scope: !284)
!329 = !DILocation(line: 452, column: 17, scope: !284)
!330 = !DILocation(line: 454, column: 25, scope: !284)
!331 = distinct !DISubprogram(name: "parse_u64_str", linkageName: "parse_u64_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !332)
!332 = !{!333, !334, !335, !336}
!333 = !DILocalVariable(name: "n", scope: !331, file: !1, line: 464, type: !7)
!334 = !DILocalVariable(name: "i", scope: !331, file: !1, line: 465, type: !7)
!335 = !DILocalVariable(name: "slen", scope: !331, file: !1, line: 466, type: !7)
!336 = !DILocalVariable(name: "b", scope: !331, file: !1, line: 468, type: !7)
!337 = !DILocation(line: 464, column: 5, scope: !331)
!338 = !DILocation(line: 464, scope: !331)
!339 = !DILocation(line: 465, column: 5, scope: !331)
!340 = !DILocation(line: 465, scope: !331)
!341 = !DILocation(line: 466, column: 5, scope: !331)
!342 = !DILocation(line: 466, scope: !331)
!343 = !DILocation(line: 467, column: 5, scope: !331)
!344 = !DILocation(line: 468, column: 9, scope: !331)
!345 = !DILocation(line: 468, scope: !331)
!346 = !DILocation(line: 475, column: 5, scope: !331)
!347 = !DILocation(line: 470, column: 13, scope: !331)
!348 = !DILocation(line: 472, column: 11, scope: !331)
!349 = !DILocation(line: 473, column: 11, scope: !331)

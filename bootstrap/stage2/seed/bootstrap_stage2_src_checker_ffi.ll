; ModuleID = 'bootstrap/stage2/src/checker/ffi.vl'
source_filename = "bootstrap/stage2/src/checker/ffi.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.1 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"FFI: unsupported abi \22\00" }>
@.vstr.2 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"\22 (only \22C\22 supported)\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"isolated:\00" }>
@.vstr.5 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"FFI: malformed @isolated config string: \00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"capabilities:\00" }>
@.vstr.9 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"FFI: malformed capabilities config string: \00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"FFI: foreign fn \22\00" }>
@.vstr.13 = internal constant <{ i64, [82 x i8] }> <{ i64 81, [82 x i8] c"\22 inside capabilities(on_violation: trap) must return Result<T, SandboxViolation>\00" }>
@.vstr.14 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"FFI: duplicate foreign function \22\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.16 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"FFI: duplicate foreign function \22\00" }>
@.vstr.17 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"\22 (conflicts with existing function)\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"other\00" }>

declare ptr @__vela_string_concat(ptr, ptr)

define void @Checker.register_foreign_block(ptr %0, ptr %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %fb = alloca ptr, align 8
  store ptr %1, ptr %fb, align 8
  %fb1 = load i64, ptr %fb, align 8, !dbg !30
  %call = call i64 @ForeignBlockDecl.__field_get_pos(i64 %fb1), !dbg !30
  %pos = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %pos, align 8, !dbg !30
    #dbg_declare(ptr %pos, !6, !DIExpression(), !31)
  %fb2 = load i64, ptr %fb, align 8, !dbg !32
  %call3 = call i64 @ForeignBlockDecl.__field_get_abi(i64 %fb2), !dbg !32
  %abi = alloca i64, align 8, !dbg !32
  store i64 %call3, ptr %abi, align 8, !dbg !32
    #dbg_declare(ptr %abi, !8, !DIExpression(), !33)
  %fb4 = load i64, ptr %fb, align 8, !dbg !34
  %call5 = call i64 @ForeignBlockDecl.__field_get_link_lib(i64 %fb4), !dbg !34
  %link_lib = alloca i64, align 8, !dbg !34
  store i64 %call5, ptr %link_lib, align 8, !dbg !34
    #dbg_declare(ptr %link_lib, !9, !DIExpression(), !35)
  %fb6 = load i64, ptr %fb, align 8, !dbg !36
  %call7 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb6), !dbg !36
  %funcs = alloca i64, align 8, !dbg !36
  store i64 %call7, ptr %funcs, align 8, !dbg !36
    #dbg_declare(ptr %funcs, !10, !DIExpression(), !37)
  %call8 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !36
  %eq = icmp eq i64 %call8, 0, !dbg !36
  %eq.i64 = zext i1 %eq to i64, !dbg !36
  %cond = trunc i64 %eq.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  %self9 = load i64, ptr %self, align 8, !dbg !36
  %a.ptr = inttoptr i64 %call3 to ptr, !dbg !36
  %call10 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !36
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !36
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !36
  %call12 = call ptr @__vela_string_concat(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !36
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !36
  %call14 = call i64 @Checker.error(i64 %self9, i64 %call, i64 %r.nat13), !dbg !36
  br label %merge, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call14, %then ], [ 0, %else ], !dbg !36
  %module = alloca i64, align 8, !dbg !38
  %call15 = call i64 @new_foreign_module(i64 %call3, i64 %call5), !dbg !38
  store i64 %call15, ptr %module, align 8, !dbg !38
    #dbg_declare(ptr %module, !11, !DIExpression(), !39)
  %call16 = call i64 @calling_conv_from_abi(i64 %call3), !dbg !40
  %cc = alloca i64, align 8, !dbg !40
  store i64 %call16, ptr %cc, align 8, !dbg !40
    #dbg_declare(ptr %cc, !12, !DIExpression(), !41)
  %fb17 = load i64, ptr %fb, align 8, !dbg !42
  %call18 = call i64 @ForeignBlockDecl.__field_get_annotations(i64 %fb17), !dbg !42
  %annots = alloca i64, align 8, !dbg !42
  store i64 %call18, ptr %annots, align 8, !dbg !42
    #dbg_declare(ptr %annots, !13, !DIExpression(), !43)
  %iso_encoded = alloca ptr, align 8, !dbg !44
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %iso_encoded, align 8, !dbg !44
    #dbg_declare(ptr %iso_encoded, !14, !DIExpression(), !45)
  %call19 = call i64 @List.len(i64 %call18), !dbg !46
  %acount = alloca i64, align 8, !dbg !46
  store i64 %call19, ptr %acount, align 8, !dbg !46
    #dbg_declare(ptr %acount, !15, !DIExpression(), !47)
  %ai = alloca i64, align 8, !dbg !48
  store i64 0, ptr %ai, align 8, !dbg !48
    #dbg_declare(ptr %ai, !16, !DIExpression(), !49)
  br label %while.cond, !dbg !50

while.cond:                                       ; preds = %merge27, %merge
  %ai20 = load i64, ptr %ai, align 8, !dbg !50
  %lt = icmp slt i64 %ai20, %call19, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond21, label %while.body, label %while.end, !dbg !50

while.body:                                       ; preds = %while.cond
  %ai22 = load i64, ptr %ai, align 8, !dbg !51
  %idx = call i64 @List.__index(i64 %call18, i64 %ai22), !dbg !51
  %a = alloca i64, align 8, !dbg !51
  store i64 %idx, ptr %a, align 8, !dbg !51
    #dbg_declare(ptr %a, !17, !DIExpression(), !52)
  %call23 = call i64 @__ffi_str_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !51
  %cond24 = trunc i64 %call23 to i1, !dbg !51
  br i1 %cond24, label %then25, label %else26, !dbg !51

while.end:                                        ; preds = %merge32, %while.cond
  %iso_encoded41 = load ptr, ptr %iso_encoded, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %iso_encoded41 to i64, !dbg !53
  %call42 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !53
  %eq43 = icmp eq i64 %call42, 0, !dbg !53
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !53
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !53
  br i1 %cond45, label %then46, label %else47, !dbg !53

then25:                                           ; preds = %while.body
  %call28 = call i64 @__ffi_validate_isolated_encoded(i64 %idx), !dbg !51
  %cond29 = trunc i64 %call28 to i1, !dbg !51
  br i1 %cond29, label %then30, label %else31, !dbg !51

else26:                                           ; preds = %while.body
  br label %merge27, !dbg !54

merge27:                                          ; preds = %else26, %post.break
  %ifval39 = phi i64 [ 0, %post.break ], [ 0, %else26 ], !dbg !54
  %ai40 = load i64, ptr %ai, align 8, !dbg !53
  %add = add i64 %ai40, 1, !dbg !53
  store i64 %add, ptr %ai, align 8, !dbg !53
  br label %while.cond, !dbg !53

then30:                                           ; preds = %then25
  store i64 %idx, ptr %iso_encoded, align 8, !dbg !55
  br label %merge32, !dbg !55

else31:                                           ; preds = %then25
  %self33 = load i64, ptr %self, align 8, !dbg !55
  %a.ptr34 = inttoptr i64 %idx to ptr, !dbg !55
  %call35 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr34), !dbg !55
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !55
  %call37 = call i64 @Checker.error(i64 %self33, i64 %call, i64 %r.nat36), !dbg !55
  br label %merge32, !dbg !55

merge32:                                          ; preds = %else31, %then30
  %ifval38 = phi i64 [ %idx, %then30 ], [ %call37, %else31 ], !dbg !55
  br label %while.end, !dbg !54

post.break:                                       ; No predecessors!
  br label %merge27, !dbg !54

then46:                                           ; preds = %while.end
  %module49 = load i64, ptr %module, align 8, !dbg !53
  %iso_encoded50 = load ptr, ptr %iso_encoded, align 8, !dbg !53
  %v.i6451 = ptrtoint ptr %iso_encoded50 to i64, !dbg !53
  %call52 = call i64 @foreign_module_set_isolated(i64 %module49, i64 %v.i6451), !dbg !53
  br label %merge48, !dbg !53

else47:                                           ; preds = %while.end
  br label %merge48, !dbg !53

merge48:                                          ; preds = %else47, %then46
  %ifval53 = phi i64 [ %call52, %then46 ], [ 0, %else47 ], !dbg !53
  %caps_encoded = alloca ptr, align 8, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %caps_encoded, align 8, !dbg !56
    #dbg_declare(ptr %caps_encoded, !18, !DIExpression(), !57)
  %caps_is_trap = alloca i64, align 8, !dbg !58
  store i64 0, ptr %caps_is_trap, align 8, !dbg !58
    #dbg_declare(ptr %caps_is_trap, !19, !DIExpression(), !59)
  %ci = alloca i64, align 8, !dbg !60
  store i64 0, ptr %ci, align 8, !dbg !60
    #dbg_declare(ptr %ci, !20, !DIExpression(), !61)
  br label %while.cond54, !dbg !62

while.cond54:                                     ; preds = %merge67, %merge48
  %ci57 = load i64, ptr %ci, align 8, !dbg !62
  %lt58 = icmp slt i64 %ci57, %call19, !dbg !62
  %lt.i6459 = zext i1 %lt58 to i64, !dbg !62
  %cond60 = trunc i64 %lt.i6459 to i1, !dbg !62
  br i1 %cond60, label %while.body55, label %while.end56, !dbg !62

while.body55:                                     ; preds = %while.cond54
  %ci61 = load i64, ptr %ci, align 8, !dbg !63
  %idx62 = call i64 @List.__index(i64 %call18, i64 %ci61), !dbg !63
  %ca = alloca i64, align 8, !dbg !63
  store i64 %idx62, ptr %ca, align 8, !dbg !63
    #dbg_declare(ptr %ca, !21, !DIExpression(), !64)
  %call63 = call i64 @__ffi_str_starts_with(i64 %idx62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !63
  %cond64 = trunc i64 %call63 to i1, !dbg !63
  br i1 %cond64, label %then65, label %else66, !dbg !63

while.end56:                                      ; preds = %merge72, %while.cond54
  %call84 = call i64 @List.len(i64 %call7), !dbg !65
  %fcount = alloca i64, align 8, !dbg !65
  store i64 %call84, ptr %fcount, align 8, !dbg !65
    #dbg_declare(ptr %fcount, !22, !DIExpression(), !66)
  %fi = alloca i64, align 8, !dbg !67
  store i64 0, ptr %fi, align 8, !dbg !67
    #dbg_declare(ptr %fi, !23, !DIExpression(), !68)
  br label %while.cond85, !dbg !69

then65:                                           ; preds = %while.body55
  %call68 = call i64 @__ffi_validate_capabilities_encoded(i64 %idx62), !dbg !63
  %cond69 = trunc i64 %call68 to i1, !dbg !63
  br i1 %cond69, label %then70, label %else71, !dbg !63

else66:                                           ; preds = %while.body55
  br label %merge67, !dbg !70

merge67:                                          ; preds = %else66, %post.break80
  %ifval81 = phi i64 [ 0, %post.break80 ], [ 0, %else66 ], !dbg !70
  %ci82 = load i64, ptr %ci, align 8, !dbg !71
  %add83 = add i64 %ci82, 1, !dbg !71
  store i64 %add83, ptr %ci, align 8, !dbg !71
  br label %while.cond54, !dbg !71

then70:                                           ; preds = %then65
  store i64 %idx62, ptr %caps_encoded, align 8, !dbg !72
  %call73 = call i64 @__ffi_caps_is_trap_mode(i64 %idx62), !dbg !73
  store i64 %call73, ptr %caps_is_trap, align 8, !dbg !73
  br label %merge72, !dbg !73

else71:                                           ; preds = %then65
  %self74 = load i64, ptr %self, align 8, !dbg !73
  %a.ptr75 = inttoptr i64 %idx62 to ptr, !dbg !73
  %call76 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), ptr %a.ptr75), !dbg !73
  %r.nat77 = ptrtoint ptr %call76 to i64, !dbg !73
  %call78 = call i64 @Checker.error(i64 %self74, i64 %call, i64 %r.nat77), !dbg !73
  br label %merge72, !dbg !73

merge72:                                          ; preds = %else71, %then70
  %ifval79 = phi i64 [ %call73, %then70 ], [ %call78, %else71 ], !dbg !73
  br label %while.end56, !dbg !70

post.break80:                                     ; No predecessors!
  br label %merge67, !dbg !70

while.cond85:                                     ; preds = %merge129, %while.end56
  %fi88 = load i64, ptr %fi, align 8, !dbg !69
  %lt89 = icmp slt i64 %fi88, %call84, !dbg !69
  %lt.i6490 = zext i1 %lt89 to i64, !dbg !69
  %cond91 = trunc i64 %lt.i6490 to i1, !dbg !69
  br i1 %cond91, label %while.body86, label %while.end87, !dbg !69

while.body86:                                     ; preds = %while.cond85
  %fi92 = load i64, ptr %fi, align 8, !dbg !74
  %idx93 = call i64 @List.__index(i64 %call7, i64 %fi92), !dbg !74
  %fn_decl = alloca i64, align 8, !dbg !74
  store i64 %idx93, ptr %fn_decl, align 8, !dbg !74
    #dbg_declare(ptr %fn_decl, !24, !DIExpression(), !75)
  %self94 = load i64, ptr %self, align 8, !dbg !76
  %module95 = load i64, ptr %module, align 8, !dbg !76
  %a.ptr96 = inttoptr i64 %self94 to ptr, !dbg !76
  %a.ptr97 = inttoptr i64 %module95 to ptr, !dbg !76
  %a.ptr98 = inttoptr i64 %call16 to ptr, !dbg !76
  %a.ptr99 = inttoptr i64 %idx93 to ptr, !dbg !76
  %call100 = call i1 @Checker.register_foreign_fn(ptr %a.ptr96, ptr %a.ptr97, ptr %a.ptr98, ptr %a.ptr99), !dbg !76
  %p.nat = zext i1 %call100 to i64, !dbg !76
  %ok = alloca i64, align 8, !dbg !76
  store i64 %p.nat, ptr %ok, align 8, !dbg !76
    #dbg_declare(ptr %ok, !25, !DIExpression(), !77)
  %and.l = trunc i64 %p.nat to i1, !dbg !76
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !76

while.end87:                                      ; preds = %while.cond85
  %self172 = load i64, ptr %self, align 8, !dbg !78
  %xm.ptr173 = inttoptr i64 %self172 to ptr, !dbg !78
  %fget174 = call i64 @Checker.__field_get_foreign_modules(ptr %xm.ptr173), !dbg !78
  %module175 = load i64, ptr %module, align 8, !dbg !78
  %call176 = call i64 @List.push(i64 %fget174, i64 %module175), !dbg !78
  ret void, !dbg !78

and.rhs:                                          ; preds = %while.body86
  %iso_encoded101 = load ptr, ptr %iso_encoded, align 8, !dbg !76
  %v.i64102 = ptrtoint ptr %iso_encoded101 to i64, !dbg !76
  %call103 = call i64 @str_eq(i64 %v.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !76
  %eq104 = icmp eq i64 %call103, 0, !dbg !76
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !76
  %and.r = trunc i64 %eq.i64105 to i1, !dbg !76
  br label %and.merge, !dbg !76

and.merge:                                        ; preds = %and.rhs, %while.body86
  %and = phi i64 [ 0, %while.body86 ], [ %eq.i64105, %and.rhs ], !dbg !76
  %cond106 = trunc i64 %and to i1, !dbg !76
  br i1 %cond106, label %then107, label %else108, !dbg !76

then107:                                          ; preds = %and.merge
  %call110 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx93), !dbg !79
  %fname = alloca i64, align 8, !dbg !79
  store i64 %call110, ptr %fname, align 8, !dbg !79
    #dbg_declare(ptr %fname, !26, !DIExpression(), !80)
  %self111 = load i64, ptr %self, align 8, !dbg !79
  %xm.ptr = inttoptr i64 %self111 to ptr, !dbg !79
  %fget = call i64 @Checker.__field_get_isolated_foreign_fns(ptr %xm.ptr), !dbg !79
  %iso_encoded112 = load ptr, ptr %iso_encoded, align 8, !dbg !79
  %v.i64113 = ptrtoint ptr %iso_encoded112 to i64, !dbg !79
  %call114 = call i64 @Map.set(i64 %fget, i64 %call110, i64 %v.i64113), !dbg !79
  br label %merge109, !dbg !79

else108:                                          ; preds = %and.merge
  br label %merge109, !dbg !79

merge109:                                         ; preds = %else108, %then107
  %ifval115 = phi i64 [ %call114, %then107 ], [ 0, %else108 ], !dbg !79
  %and.l116 = trunc i64 %p.nat to i1, !dbg !79
  br i1 %and.l116, label %and.rhs117, label %and.merge118, !dbg !79

and.rhs117:                                       ; preds = %merge109
  %caps_encoded119 = load ptr, ptr %caps_encoded, align 8, !dbg !79
  %v.i64120 = ptrtoint ptr %caps_encoded119 to i64, !dbg !79
  %call121 = call i64 @str_eq(i64 %v.i64120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !79
  %eq122 = icmp eq i64 %call121, 0, !dbg !79
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !79
  %and.r124 = trunc i64 %eq.i64123 to i1, !dbg !79
  br label %and.merge118, !dbg !79

and.merge118:                                     ; preds = %and.rhs117, %merge109
  %and125 = phi i64 [ 0, %merge109 ], [ %eq.i64123, %and.rhs117 ], !dbg !79
  %cond126 = trunc i64 %and125 to i1, !dbg !79
  br i1 %cond126, label %then127, label %else128, !dbg !79

then127:                                          ; preds = %and.merge118
  %call130 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx93), !dbg !81
  %fname2 = alloca i64, align 8, !dbg !81
  store i64 %call130, ptr %fname2, align 8, !dbg !81
    #dbg_declare(ptr %fname2, !27, !DIExpression(), !82)
  %caps_is_trap131 = load i64, ptr %caps_is_trap, align 8, !dbg !81
  %cond132 = trunc i64 %caps_is_trap131 to i1, !dbg !81
  br i1 %cond132, label %then133, label %else134, !dbg !81

else128:                                          ; preds = %and.merge118
  br label %merge129, !dbg !83

merge129:                                         ; preds = %else128, %merge135
  %ifval169 = phi i64 [ %ifval168, %merge135 ], [ 0, %else128 ], !dbg !83
  %fi170 = load i64, ptr %fi, align 8, !dbg !78
  %add171 = add i64 %fi170, 1, !dbg !78
  store i64 %add171, ptr %fi, align 8, !dbg !78
  br label %while.cond85, !dbg !78

then133:                                          ; preds = %then127
  %call136 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx93), !dbg !84
  %fret2 = alloca i64, align 8, !dbg !84
  store i64 %call136, ptr %fret2, align 8, !dbg !84
    #dbg_declare(ptr %fret2, !28, !DIExpression(), !85)
  %ret_ok = alloca i64, align 8, !dbg !86
  store i64 0, ptr %ret_ok, align 8, !dbg !86
    #dbg_declare(ptr %ret_ok, !29, !DIExpression(), !87)
  %match.res = alloca i64, align 8, !dbg !86
  store i64 0, ptr %match.res, align 8, !dbg !86
  %tag = and i64 %call136, 255, !dbg !86
  %tag.val = call i64 @Option.Some(), !dbg !86
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !86
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !86

else134:                                          ; preds = %then127
  %self162 = load i64, ptr %self, align 8, !dbg !83
  %xm.ptr163 = inttoptr i64 %self162 to ptr, !dbg !83
  %fget164 = call i64 @Checker.__field_get_capabilities_foreign_fns(ptr %xm.ptr163), !dbg !83
  %caps_encoded165 = load ptr, ptr %caps_encoded, align 8, !dbg !83
  %v.i64166 = ptrtoint ptr %caps_encoded165 to i64, !dbg !83
  %call167 = call i64 @Map.set(i64 %fget164, i64 %call130, i64 %v.i64166), !dbg !83
  br label %merge135, !dbg !83

merge135:                                         ; preds = %else134, %merge145
  %ifval168 = phi i64 [ %ifval161, %merge145 ], [ %call167, %else134 ], !dbg !83
  br label %merge129, !dbg !83

match.end:                                        ; preds = %match.arm138, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !83
  %ret_ok141 = load i64, ptr %ret_ok, align 8, !dbg !83
  %cond142 = trunc i64 %ret_ok141 to i1, !dbg !83
  br i1 %cond142, label %then143, label %else144, !dbg !83

match.arm:                                        ; preds = %then133
  %payload = ashr i64 %call136, 8, !dbg !86
  %call137 = call i64 @type_is_result_with_sandbox_violation(i64 %payload), !dbg !83
  store i64 %call137, ptr %ret_ok, align 8, !dbg !83
  store i64 %call137, ptr %match.res, align 8, !dbg !83
  br label %match.end, !dbg !83

match.next:                                       ; preds = %then133
  %tag.val139 = call i64 @Option.None(), !dbg !83
  %match.cmp140 = icmp eq i64 %tag, %tag.val139, !dbg !83
  br i1 %match.cmp140, label %match.arm138, label %match.end, !dbg !83

match.arm138:                                     ; preds = %match.next
  br label %match.end, !dbg !83

then143:                                          ; preds = %match.end
  %self146 = load i64, ptr %self, align 8, !dbg !83
  %xm.ptr147 = inttoptr i64 %self146 to ptr, !dbg !83
  %fget148 = call i64 @Checker.__field_get_capabilities_foreign_fns(ptr %xm.ptr147), !dbg !83
  %caps_encoded149 = load ptr, ptr %caps_encoded, align 8, !dbg !83
  %v.i64150 = ptrtoint ptr %caps_encoded149 to i64, !dbg !83
  %call151 = call i64 @Map.set(i64 %fget148, i64 %call130, i64 %v.i64150), !dbg !83
  br label %merge145, !dbg !83

else144:                                          ; preds = %match.end
  %self152 = load i64, ptr %self, align 8, !dbg !83
  %call153 = call i64 @ForeignFnDecl.__field_get_pos(i64 %idx93), !dbg !83
  %a.ptr154 = inttoptr i64 %call130 to ptr, !dbg !83
  %call155 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), ptr %a.ptr154), !dbg !83
  %r.nat156 = ptrtoint ptr %call155 to i64, !dbg !83
  %a.ptr157 = inttoptr i64 %r.nat156 to ptr, !dbg !83
  %call158 = call ptr @__vela_string_concat(ptr %a.ptr157, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [82 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !83
  %r.nat159 = ptrtoint ptr %call158 to i64, !dbg !83
  %call160 = call i64 @Checker.error(i64 %self152, i64 %call153, i64 %r.nat159), !dbg !83
  br label %merge145, !dbg !83

merge145:                                         ; preds = %else144, %then143
  %ifval161 = phi i64 [ %call151, %then143 ], [ %call160, %else144 ], !dbg !83
  br label %merge135, !dbg !83
}

declare i64 @ForeignBlockDecl.__field_get_pos(i64)

declare i64 @ForeignBlockDecl.__field_get_abi(i64)

declare i64 @ForeignBlockDecl.__field_get_link_lib(i64)

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @new_foreign_module(i64, i64)

declare i64 @calling_conv_from_abi(i64)

declare i64 @ForeignBlockDecl.__field_get_annotations(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @__ffi_str_starts_with(i64, i64)

declare i64 @__ffi_validate_isolated_encoded(i64)

declare i64 @foreign_module_set_isolated(i64, i64)

declare i64 @__ffi_validate_capabilities_encoded(i64)

declare i64 @__ffi_caps_is_trap_mode(i64)

define i1 @Checker.register_foreign_fn(ptr %0, ptr %1, i64 %2, ptr %3) !dbg !88 {
entry:
  %self = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %self, align 8, !dbg !78
  %module = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %module, align 8, !dbg !78
  %cc = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %cc, align 8, !dbg !78
  %fn_decl = alloca ptr, align 8, !dbg !78
  store ptr %3, ptr %fn_decl, align 8, !dbg !78
  %fn_decl1 = load i64, ptr %fn_decl, align 8, !dbg !108
  %call = call i64 @ForeignFnDecl.__field_get_name(i64 %fn_decl1), !dbg !108
  %fname = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %fname, align 8, !dbg !108
    #dbg_declare(ptr %fname, !90, !DIExpression(), !109)
  %fn_decl2 = load i64, ptr %fn_decl, align 8, !dbg !110
  %call3 = call i64 @ForeignFnDecl.__field_get_pos(i64 %fn_decl2), !dbg !110
  %fpos = alloca i64, align 8, !dbg !110
  store i64 %call3, ptr %fpos, align 8, !dbg !110
    #dbg_declare(ptr %fpos, !91, !DIExpression(), !111)
  %fn_decl4 = load i64, ptr %fn_decl, align 8, !dbg !112
  %call5 = call i64 @ForeignFnDecl.__field_get_params(i64 %fn_decl4), !dbg !112
  %fparams = alloca i64, align 8, !dbg !112
  store i64 %call5, ptr %fparams, align 8, !dbg !112
    #dbg_declare(ptr %fparams, !92, !DIExpression(), !113)
  %fn_decl6 = load i64, ptr %fn_decl, align 8, !dbg !114
  %call7 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %fn_decl6), !dbg !114
  %fret = alloca i64, align 8, !dbg !114
  store i64 %call7, ptr %fret, align 8, !dbg !114
    #dbg_declare(ptr %fret, !93, !DIExpression(), !115)
  %self8 = load i64, ptr %self, align 8, !dbg !116
  %xm.ptr = inttoptr i64 %self8 to ptr, !dbg !116
  %fget = call i64 @Checker.__field_get_foreign_fns(ptr %xm.ptr), !dbg !116
  %call9 = call i64 @Map.get(i64 %fget, i64 %call), !dbg !116
  %dup_foreign = alloca i64, align 8, !dbg !116
  store i64 %call9, ptr %dup_foreign, align 8, !dbg !116
    #dbg_declare(ptr %dup_foreign, !94, !DIExpression(), !117)
  %match.res = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res, align 8, !dbg !116
  %tag = and i64 %call9, 255, !dbg !116
  %tag.val = call i64 @Option.Some(), !dbg !116
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !116
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !116

match.end:                                        ; preds = %match.arm16, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !118
  %self19 = load i64, ptr %self, align 8, !dbg !119
  %xm.ptr20 = inttoptr i64 %self19 to ptr, !dbg !119
  %fget21 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr20), !dbg !119
  %call22 = call i64 @Map.get(i64 %fget21, i64 %call), !dbg !119
  %dup_fn = alloca i64, align 8, !dbg !119
  store i64 %call22, ptr %dup_fn, align 8, !dbg !119
    #dbg_declare(ptr %dup_fn, !95, !DIExpression(), !120)
  %match.res23 = alloca i64, align 8, !dbg !119
  store i64 0, ptr %match.res23, align 8, !dbg !119
  %tag24 = and i64 %call22, 255, !dbg !119
  %tag.val27 = call i64 @Option.Some(), !dbg !119
  %match.cmp28 = icmp eq i64 %tag24, %tag.val27, !dbg !119
  br i1 %match.cmp28, label %match.arm26, label %match.next29, !dbg !119

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call9, 8, !dbg !116
  %self10 = load i64, ptr %self, align 8, !dbg !116
  %a.ptr = inttoptr i64 %call to ptr, !dbg !116
  %call11 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !116
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !116
  %a.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !116
  %call13 = call ptr @__vela_string_concat(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !116
  %call15 = call i64 @Checker.error(i64 %self10, i64 %call3, i64 %r.nat14), !dbg !116
  ret i1 false, !dbg !118

match.next:                                       ; preds = %entry
  %tag.val17 = call i64 @Option.None(), !dbg !118
  %match.cmp18 = icmp eq i64 %tag, %tag.val17, !dbg !118
  br i1 %match.cmp18, label %match.arm16, label %match.end, !dbg !118

match.arm16:                                      ; preds = %match.next
  br label %match.end, !dbg !118

match.end25:                                      ; preds = %match.arm39, %match.next29
  %match.val42 = load i64, ptr %match.res23, align 8, !dbg !121
  %ffi_fn = alloca i64, align 8, !dbg !122
  %cc43 = load i64, ptr %cc, align 8, !dbg !122
  %call44 = call i64 @new_ffi_func(i64 %call, i64 %cc43), !dbg !122
  store i64 %call44, ptr %ffi_fn, align 8, !dbg !122
    #dbg_declare(ptr %ffi_fn, !96, !DIExpression(), !123)
  %param_types = alloca i64, align 8, !dbg !124
  %call45 = call i64 @List.new(), !dbg !124
  store i64 %call45, ptr %param_types, align 8, !dbg !124
    #dbg_declare(ptr %param_types, !97, !DIExpression(), !125)
  %call46 = call i64 @List.len(i64 %call5), !dbg !126
  %pcount = alloca i64, align 8, !dbg !126
  store i64 %call46, ptr %pcount, align 8, !dbg !126
    #dbg_declare(ptr %pcount, !98, !DIExpression(), !127)
  %pi = alloca i64, align 8, !dbg !128
  store i64 0, ptr %pi, align 8, !dbg !128
    #dbg_declare(ptr %pi, !99, !DIExpression(), !129)
  br label %while.cond, !dbg !130

match.arm26:                                      ; preds = %match.end
  %payload30 = ashr i64 %call22, 8, !dbg !119
  %self31 = load i64, ptr %self, align 8, !dbg !119
  %a.ptr32 = inttoptr i64 %call to ptr, !dbg !119
  %call33 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), ptr %a.ptr32), !dbg !119
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !119
  %a.ptr35 = inttoptr i64 %r.nat34 to ptr, !dbg !119
  %call36 = call ptr @__vela_string_concat(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !119
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !119
  %call38 = call i64 @Checker.error(i64 %self31, i64 %call3, i64 %r.nat37), !dbg !119
  ret i1 false, !dbg !121

match.next29:                                     ; preds = %match.end
  %tag.val40 = call i64 @Option.None(), !dbg !121
  %match.cmp41 = icmp eq i64 %tag24, %tag.val40, !dbg !121
  br i1 %match.cmp41, label %match.arm39, label %match.end25, !dbg !121

match.arm39:                                      ; preds = %match.next29
  br label %match.end25, !dbg !121

while.cond:                                       ; preds = %while.body, %match.end25
  %pi47 = load i64, ptr %pi, align 8, !dbg !130
  %lt = icmp slt i64 %pi47, %call46, !dbg !130
  %lt.i64 = zext i1 %lt to i64, !dbg !130
  %cond = trunc i64 %lt.i64 to i1, !dbg !130
  br i1 %cond, label %while.body, label %while.end, !dbg !130

while.body:                                       ; preds = %while.cond
  %pi48 = load i64, ptr %pi, align 8, !dbg !131
  %idx = call i64 @List.__index(i64 %call5, i64 %pi48), !dbg !131
  %p = alloca i64, align 8, !dbg !131
  store i64 %idx, ptr %p, align 8, !dbg !131
    #dbg_declare(ptr %p, !100, !DIExpression(), !132)
  %call49 = call i64 @Param.__field_get_name(i64 %idx), !dbg !133
  %pname = alloca i64, align 8, !dbg !133
  store i64 %call49, ptr %pname, align 8, !dbg !133
    #dbg_declare(ptr %pname, !101, !DIExpression(), !134)
  %call50 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !135
  %pte = alloca i64, align 8, !dbg !135
  store i64 %call50, ptr %pte, align 8, !dbg !135
    #dbg_declare(ptr %pte, !102, !DIExpression(), !136)
  %self51 = load i64, ptr %self, align 8, !dbg !137
  %call52 = call i64 @Checker.resolve_type(i64 %self51, i64 %call50), !dbg !137
  %ptype = alloca i64, align 8, !dbg !137
  store i64 %call52, ptr %ptype, align 8, !dbg !137
    #dbg_declare(ptr %ptype, !103, !DIExpression(), !138)
  %self53 = load i64, ptr %self, align 8, !dbg !139
  %a.ptr54 = inttoptr i64 %self53 to ptr, !dbg !139
  %a.ptr55 = inttoptr i64 %call50 to ptr, !dbg !139
  %call56 = call i1 @Checker.raw_ptr_is_const(ptr %a.ptr54, ptr %a.ptr55), !dbg !139
  %p.nat = zext i1 %call56 to i64, !dbg !139
  %pconst = alloca i64, align 8, !dbg !139
  store i64 %p.nat, ptr %pconst, align 8, !dbg !139
    #dbg_declare(ptr %pconst, !104, !DIExpression(), !140)
  %ffi_fn57 = load i64, ptr %ffi_fn, align 8, !dbg !139
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !139
  store i64 %call49, ptr %field, align 8, !dbg !139
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !139
  store i64 %call52, ptr %field58, align 8, !dbg !139
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !139
  store i64 %p.nat, ptr %field59, align 8, !dbg !139
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !139
  %call60 = call i64 @ffi_func_add_param(i64 %ffi_fn57, i64 %struct.i64), !dbg !139
  %param_types61 = load i64, ptr %param_types, align 8, !dbg !139
  %call62 = call i64 @List.push(i64 %param_types61, i64 %call52), !dbg !139
  %pi63 = load i64, ptr %pi, align 8, !dbg !141
  %add = add i64 %pi63, 1, !dbg !141
  store i64 %add, ptr %pi, align 8, !dbg !141
  br label %while.cond, !dbg !141

while.end:                                        ; preds = %while.cond
  %ret = alloca i64, align 8, !dbg !142
  %call64 = call i64 @mk_void(), !dbg !142
  store i64 %call64, ptr %ret, align 8, !dbg !142
    #dbg_declare(ptr %ret, !105, !DIExpression(), !143)
  %match.res65 = alloca i64, align 8, !dbg !142
  store i64 0, ptr %match.res65, align 8, !dbg !142
  %tag66 = and i64 %call7, 255, !dbg !142
  %tag.val69 = call i64 @Option.Some(), !dbg !142
  %match.cmp70 = icmp eq i64 %tag66, %tag.val69, !dbg !142
  br i1 %match.cmp70, label %match.arm68, label %match.next71, !dbg !142

match.end67:                                      ; preds = %match.arm75, %match.next71, %match.arm68
  %match.val78 = load i64, ptr %match.res65, align 8, !dbg !144
  %ffi_fn2 = alloca i64, align 8, !dbg !145
  %struct79 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %ffi_fn80 = load i64, ptr %ffi_fn, align 8, !dbg !145
  %call81 = call i64 @FfiFuncDecl.__field_get_name(i64 %ffi_fn80), !dbg !145
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 0, !dbg !145
  store i64 %call81, ptr %field82, align 8, !dbg !145
  %ffi_fn83 = load i64, ptr %ffi_fn, align 8, !dbg !145
  %call84 = call i64 @FfiFuncDecl.__field_get_link_name(i64 %ffi_fn83), !dbg !145
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 1, !dbg !145
  store i64 %call84, ptr %field85, align 8, !dbg !145
  %ffi_fn86 = load i64, ptr %ffi_fn, align 8, !dbg !145
  %call87 = call i64 @FfiFuncDecl.__field_get_params(i64 %ffi_fn86), !dbg !145
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 2, !dbg !145
  store i64 %call87, ptr %field88, align 8, !dbg !145
  %ret89 = load i64, ptr %ret, align 8, !dbg !145
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 3, !dbg !145
  store i64 %ret89, ptr %field90, align 8, !dbg !145
  %ffi_fn91 = load i64, ptr %ffi_fn, align 8, !dbg !145
  %call92 = call i64 @FfiFuncDecl.__field_get_is_variadic(i64 %ffi_fn91), !dbg !145
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 4, !dbg !145
  store i64 %call92, ptr %field93, align 8, !dbg !145
  %ffi_fn94 = load i64, ptr %ffi_fn, align 8, !dbg !145
  %call95 = call i64 @FfiFuncDecl.__field_get_calling_conv(i64 %ffi_fn94), !dbg !145
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 5, !dbg !145
  store i64 %call95, ptr %field96, align 8, !dbg !145
  %struct.i6497 = ptrtoint ptr %struct79 to i64, !dbg !145
  store i64 %struct.i6497, ptr %ffi_fn2, align 8, !dbg !145
    #dbg_declare(ptr %ffi_fn2, !106, !DIExpression(), !146)
  %struct98 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 0, !dbg !147
  store i64 %call, ptr %field99, align 8, !dbg !147
  %param_types100 = load i64, ptr %param_types, align 8, !dbg !147
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 1, !dbg !147
  store i64 %param_types100, ptr %field101, align 8, !dbg !147
  %ret102 = load i64, ptr %ret, align 8, !dbg !147
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 2, !dbg !147
  store i64 %ret102, ptr %field103, align 8, !dbg !147
  %call104 = call i64 @List.new(), !dbg !147
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 3, !dbg !147
  store i64 %call104, ptr %field105, align 8, !dbg !147
  %call106 = call i64 @List.new(), !dbg !147
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 4, !dbg !147
  store i64 %call106, ptr %field107, align 8, !dbg !147
  %struct.i64108 = ptrtoint ptr %struct98 to i64, !dbg !147
  %func_info = alloca i64, align 8, !dbg !147
  store i64 %struct.i64108, ptr %func_info, align 8, !dbg !147
    #dbg_declare(ptr %func_info, !107, !DIExpression(), !148)
  %self109 = load i64, ptr %self, align 8, !dbg !147
  %xm.ptr110 = inttoptr i64 %self109 to ptr, !dbg !147
  %fget111 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr110), !dbg !147
  %call112 = call i64 @Map.set(i64 %fget111, i64 %call, i64 %struct.i64108), !dbg !147
  %self113 = load i64, ptr %self, align 8, !dbg !147
  %xm.ptr114 = inttoptr i64 %self113 to ptr, !dbg !147
  %fget115 = call i64 @Checker.__field_get_scope(ptr %xm.ptr114), !dbg !147
  %struct116 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %field117 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct116, i32 0, i32 0, !dbg !147
  store i64 %call, ptr %field117, align 8, !dbg !147
  %enum.ptr = call ptr @Type.Func(i64 %struct.i64108), !dbg !147
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !147
  %field118 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct116, i32 0, i32 1, !dbg !147
  store i64 %enum.i64, ptr %field118, align 8, !dbg !147
  %field119 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct116, i32 0, i32 2, !dbg !147
  store i64 0, ptr %field119, align 8, !dbg !147
  %struct.i64120 = ptrtoint ptr %struct116 to i64, !dbg !147
  %call121 = call i64 @Scope.define(i64 %fget115, i64 %call, i64 %struct.i64120), !dbg !147
  %self122 = load i64, ptr %self, align 8, !dbg !147
  %xm.ptr123 = inttoptr i64 %self122 to ptr, !dbg !147
  %fget124 = call i64 @Checker.__field_get_foreign_fns(ptr %xm.ptr123), !dbg !147
  %call125 = call i64 @Map.set(i64 %fget124, i64 %call, i64 1), !dbg !147
  %self126 = load i64, ptr %self, align 8, !dbg !147
  %xm.ptr127 = inttoptr i64 %self126 to ptr, !dbg !147
  %fget128 = call i64 @Checker.__field_get_func_ret_kinds(ptr %xm.ptr127), !dbg !147
  %call129 = call i64 @Map.set(i64 %fget128, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !147
  %module130 = load i64, ptr %module, align 8, !dbg !147
  %ffi_fn2131 = load i64, ptr %ffi_fn2, align 8, !dbg !147
  %call132 = call i64 @foreign_module_add_func(i64 %module130, i64 %ffi_fn2131), !dbg !147
  ret i1 true, !dbg !149

match.arm68:                                      ; preds = %while.end
  %payload72 = ashr i64 %call7, 8, !dbg !142
  %self73 = load i64, ptr %self, align 8, !dbg !144
  %call74 = call i64 @Checker.resolve_type(i64 %self73, i64 %payload72), !dbg !144
  store i64 %call74, ptr %ret, align 8, !dbg !144
  store i64 %call74, ptr %match.res65, align 8, !dbg !144
  br label %match.end67, !dbg !144

match.next71:                                     ; preds = %while.end
  %tag.val76 = call i64 @Option.None(), !dbg !144
  %match.cmp77 = icmp eq i64 %tag66, %tag.val76, !dbg !144
  br i1 %match.cmp77, label %match.arm75, label %match.end67, !dbg !144

match.arm75:                                      ; preds = %match.next71
  br label %match.end67, !dbg !144
}

declare i64 @ForeignFnDecl.__field_get_name(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @Checker.__field_get_isolated_foreign_fns(i64)

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @type_is_result_with_sandbox_violation(i64)

declare i64 @Option.None()

declare i64 @Checker.__field_get_capabilities_foreign_fns(i64)

declare i64 @ForeignFnDecl.__field_get_pos(i64)

declare i64 @List.push(i64, i64)

declare i64 @Checker.__field_get_foreign_modules(i64)

declare i64 @ForeignFnDecl.__field_get_params(i64)

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_foreign_fns(i64)

declare i64 @Checker.__field_get_funcs(i64)

declare i64 @new_ffi_func(i64, i64)

declare i64 @List.new()

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

define i1 @Checker.raw_ptr_is_const(ptr %0, ptr %1) !dbg !150 {
entry:
  %self = alloca ptr, align 8, !dbg !149
  store ptr %0, ptr %self, align 8, !dbg !149
  %te = alloca ptr, align 8, !dbg !149
  store ptr %1, ptr %te, align 8, !dbg !149
  %te1 = load ptr, ptr %te, align 8, !dbg !149
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !149
  %match.res = alloca i64, align 8, !dbg !149
  store i64 0, ptr %match.res, align 8, !dbg !149
  %is.null = icmp eq i64 %v.i64, 0, !dbg !149
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !149

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !149
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !149
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !149
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !149
  br label %tag.done, !dbg !149

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !149
  br label %tag.done, !dbg !149

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !149
  %ctor.ptr = call ptr @TypeExpr.RawPtr(), !dbg !149
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !149
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !149
  %ctag = zext i8 %ctag.i8 to i64, !dbg !149
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !149
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !149

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !153
  %r.i1 = trunc i64 %match.val to i1, !dbg !153
  ret i1 %r.i1, !dbg !153

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !149
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !149
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !149
  %call = call i64 @RawPtrTypeExpr.__field_get_mutable(i64 %payload), !dbg !154
  %is_mut = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %is_mut, align 8, !dbg !154
    #dbg_declare(ptr %is_mut, !152, !DIExpression(), !155)
  %cond = trunc i64 %call to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !156

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !157

else:                                             ; preds = %match.arm
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  ret i1 true, !dbg !156

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !153
}

declare i64 @ffi_func_add_param(i64, i64)

declare noalias ptr @malloc(i32)

declare i64 @mk_void()

declare i64 @FfiFuncDecl.__field_get_name(i64)

declare i64 @FfiFuncDecl.__field_get_link_name(i64)

declare i64 @FfiFuncDecl.__field_get_params(i64)

declare i64 @FfiFuncDecl.__field_get_is_variadic(i64)

declare i64 @FfiFuncDecl.__field_get_calling_conv(i64)

declare i64 @Scope.define(i64, i64, i64)

declare i64 @Checker.__field_get_scope(i64)

declare ptr @Type.Func(i64)

declare i64 @Checker.__field_get_func_ret_kinds(i64)

declare i64 @foreign_module_add_func(i64, i64)

declare i64 @TypeExpr.RawPtr()

declare i64 @RawPtrTypeExpr.__field_get_mutable(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/ffi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Checker.register_foreign_block", linkageName: "Checker.register_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29}
!6 = !DILocalVariable(name: "pos", scope: !2, file: !1, line: 31, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "abi", scope: !2, file: !1, line: 32, type: !7)
!9 = !DILocalVariable(name: "link_lib", scope: !2, file: !1, line: 33, type: !7)
!10 = !DILocalVariable(name: "funcs", scope: !2, file: !1, line: 34, type: !7)
!11 = !DILocalVariable(name: "module", scope: !2, file: !1, line: 44, type: !7)
!12 = !DILocalVariable(name: "cc", scope: !2, file: !1, line: 45, type: !7)
!13 = !DILocalVariable(name: "annots", scope: !2, file: !1, line: 52, type: !7)
!14 = !DILocalVariable(name: "iso_encoded", scope: !2, file: !1, line: 53, type: !7)
!15 = !DILocalVariable(name: "acount", scope: !2, file: !1, line: 54, type: !7)
!16 = !DILocalVariable(name: "ai", scope: !2, file: !1, line: 55, type: !7)
!17 = !DILocalVariable(name: "a", scope: !2, file: !1, line: 57, type: !7)
!18 = !DILocalVariable(name: "caps_encoded", scope: !2, file: !1, line: 76, type: !7)
!19 = !DILocalVariable(name: "caps_is_trap", scope: !2, file: !1, line: 77, type: !7)
!20 = !DILocalVariable(name: "ci", scope: !2, file: !1, line: 78, type: !7)
!21 = !DILocalVariable(name: "ca", scope: !2, file: !1, line: 80, type: !7)
!22 = !DILocalVariable(name: "fcount", scope: !2, file: !1, line: 94, type: !7)
!23 = !DILocalVariable(name: "fi", scope: !2, file: !1, line: 95, type: !7)
!24 = !DILocalVariable(name: "fn_decl", scope: !2, file: !1, line: 97, type: !7)
!25 = !DILocalVariable(name: "ok", scope: !2, file: !1, line: 98, type: !7)
!26 = !DILocalVariable(name: "fname", scope: !2, file: !1, line: 103, type: !7)
!27 = !DILocalVariable(name: "fname2", scope: !2, file: !1, line: 108, type: !7)
!28 = !DILocalVariable(name: "fret2", scope: !2, file: !1, line: 114, type: !7)
!29 = !DILocalVariable(name: "ret_ok", scope: !2, file: !1, line: 115, type: !7)
!30 = !DILocation(line: 31, column: 9, scope: !2)
!31 = !DILocation(line: 31, scope: !2)
!32 = !DILocation(line: 32, column: 9, scope: !2)
!33 = !DILocation(line: 32, scope: !2)
!34 = !DILocation(line: 33, column: 9, scope: !2)
!35 = !DILocation(line: 33, scope: !2)
!36 = !DILocation(line: 34, column: 9, scope: !2)
!37 = !DILocation(line: 34, scope: !2)
!38 = !DILocation(line: 44, column: 9, scope: !2)
!39 = !DILocation(line: 44, scope: !2)
!40 = !DILocation(line: 45, column: 9, scope: !2)
!41 = !DILocation(line: 45, scope: !2)
!42 = !DILocation(line: 52, column: 9, scope: !2)
!43 = !DILocation(line: 52, scope: !2)
!44 = !DILocation(line: 53, column: 9, scope: !2)
!45 = !DILocation(line: 53, scope: !2)
!46 = !DILocation(line: 54, column: 9, scope: !2)
!47 = !DILocation(line: 54, scope: !2)
!48 = !DILocation(line: 55, column: 9, scope: !2)
!49 = !DILocation(line: 55, scope: !2)
!50 = !DILocation(line: 56, column: 9, scope: !2)
!51 = !DILocation(line: 57, column: 13, scope: !2)
!52 = !DILocation(line: 57, scope: !2)
!53 = !DILocation(line: 67, column: 16, scope: !2)
!54 = !DILocation(line: 65, column: 17, scope: !2)
!55 = !DILocation(line: 60, column: 33, scope: !2)
!56 = !DILocation(line: 76, column: 9, scope: !2)
!57 = !DILocation(line: 76, scope: !2)
!58 = !DILocation(line: 77, column: 9, scope: !2)
!59 = !DILocation(line: 77, scope: !2)
!60 = !DILocation(line: 78, column: 9, scope: !2)
!61 = !DILocation(line: 78, scope: !2)
!62 = !DILocation(line: 79, column: 9, scope: !2)
!63 = !DILocation(line: 80, column: 13, scope: !2)
!64 = !DILocation(line: 80, scope: !2)
!65 = !DILocation(line: 94, column: 9, scope: !2)
!66 = !DILocation(line: 94, scope: !2)
!67 = !DILocation(line: 95, column: 9, scope: !2)
!68 = !DILocation(line: 95, scope: !2)
!69 = !DILocation(line: 96, column: 9, scope: !2)
!70 = !DILocation(line: 89, column: 17, scope: !2)
!71 = !DILocation(line: 91, column: 16, scope: !2)
!72 = !DILocation(line: 83, column: 34, scope: !2)
!73 = !DILocation(line: 84, column: 34, scope: !2)
!74 = !DILocation(line: 97, column: 13, scope: !2)
!75 = !DILocation(line: 97, scope: !2)
!76 = !DILocation(line: 98, column: 13, scope: !2)
!77 = !DILocation(line: 98, scope: !2)
!78 = !DILocation(line: 135, column: 16, scope: !2)
!79 = !DILocation(line: 103, column: 17, scope: !2)
!80 = !DILocation(line: 103, scope: !2)
!81 = !DILocation(line: 108, column: 17, scope: !2)
!82 = !DILocation(line: 108, scope: !2)
!83 = !DILocation(line: 118, column: 36, scope: !2)
!84 = !DILocation(line: 114, column: 21, scope: !2)
!85 = !DILocation(line: 114, scope: !2)
!86 = !DILocation(line: 115, column: 21, scope: !2)
!87 = !DILocation(line: 115, scope: !2)
!88 = distinct !DISubprogram(name: "Checker.register_foreign_fn", linkageName: "Checker.register_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107}
!90 = !DILocalVariable(name: "fname", scope: !88, file: !1, line: 143, type: !7)
!91 = !DILocalVariable(name: "fpos", scope: !88, file: !1, line: 144, type: !7)
!92 = !DILocalVariable(name: "fparams", scope: !88, file: !1, line: 145, type: !7)
!93 = !DILocalVariable(name: "fret", scope: !88, file: !1, line: 146, type: !7)
!94 = !DILocalVariable(name: "dup_foreign", scope: !88, file: !1, line: 149, type: !7)
!95 = !DILocalVariable(name: "dup_fn", scope: !88, file: !1, line: 159, type: !7)
!96 = !DILocalVariable(name: "ffi_fn", scope: !88, file: !1, line: 170, type: !7)
!97 = !DILocalVariable(name: "param_types", scope: !88, file: !1, line: 171, type: !7)
!98 = !DILocalVariable(name: "pcount", scope: !88, file: !1, line: 173, type: !7)
!99 = !DILocalVariable(name: "pi", scope: !88, file: !1, line: 174, type: !7)
!100 = !DILocalVariable(name: "p", scope: !88, file: !1, line: 176, type: !7)
!101 = !DILocalVariable(name: "pname", scope: !88, file: !1, line: 177, type: !7)
!102 = !DILocalVariable(name: "pte", scope: !88, file: !1, line: 178, type: !7)
!103 = !DILocalVariable(name: "ptype", scope: !88, file: !1, line: 179, type: !7)
!104 = !DILocalVariable(name: "pconst", scope: !88, file: !1, line: 180, type: !7)
!105 = !DILocalVariable(name: "ret", scope: !88, file: !1, line: 189, type: !7)
!106 = !DILocalVariable(name: "ffi_fn2", scope: !88, file: !1, line: 200, type: !7)
!107 = !DILocalVariable(name: "func_info", scope: !88, file: !1, line: 210, type: !7)
!108 = !DILocation(line: 143, column: 9, scope: !88)
!109 = !DILocation(line: 143, scope: !88)
!110 = !DILocation(line: 144, column: 9, scope: !88)
!111 = !DILocation(line: 144, scope: !88)
!112 = !DILocation(line: 145, column: 9, scope: !88)
!113 = !DILocation(line: 145, scope: !88)
!114 = !DILocation(line: 146, column: 9, scope: !88)
!115 = !DILocation(line: 146, scope: !88)
!116 = !DILocation(line: 149, column: 9, scope: !88)
!117 = !DILocation(line: 149, scope: !88)
!118 = !DILocation(line: 155, column: 17, scope: !88)
!119 = !DILocation(line: 159, column: 9, scope: !88)
!120 = !DILocation(line: 159, scope: !88)
!121 = !DILocation(line: 165, column: 17, scope: !88)
!122 = !DILocation(line: 170, column: 9, scope: !88)
!123 = !DILocation(line: 170, scope: !88)
!124 = !DILocation(line: 171, column: 9, scope: !88)
!125 = !DILocation(line: 171, scope: !88)
!126 = !DILocation(line: 173, column: 9, scope: !88)
!127 = !DILocation(line: 173, scope: !88)
!128 = !DILocation(line: 174, column: 9, scope: !88)
!129 = !DILocation(line: 174, scope: !88)
!130 = !DILocation(line: 175, column: 9, scope: !88)
!131 = !DILocation(line: 176, column: 13, scope: !88)
!132 = !DILocation(line: 176, scope: !88)
!133 = !DILocation(line: 177, column: 13, scope: !88)
!134 = !DILocation(line: 177, scope: !88)
!135 = !DILocation(line: 178, column: 13, scope: !88)
!136 = !DILocation(line: 178, scope: !88)
!137 = !DILocation(line: 179, column: 13, scope: !88)
!138 = !DILocation(line: 179, scope: !88)
!139 = !DILocation(line: 180, column: 13, scope: !88)
!140 = !DILocation(line: 180, scope: !88)
!141 = !DILocation(line: 185, column: 16, scope: !88)
!142 = !DILocation(line: 189, column: 9, scope: !88)
!143 = !DILocation(line: 189, scope: !88)
!144 = !DILocation(line: 192, column: 21, scope: !88)
!145 = !DILocation(line: 200, column: 9, scope: !88)
!146 = !DILocation(line: 200, scope: !88)
!147 = !DILocation(line: 210, column: 9, scope: !88)
!148 = !DILocation(line: 210, scope: !88)
!149 = !DILocation(line: 225, column: 9, scope: !88)
!150 = distinct !DISubprogram(name: "Checker.raw_ptr_is_const", linkageName: "Checker.raw_ptr_is_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152}
!152 = !DILocalVariable(name: "is_mut", scope: !150, file: !1, line: 233, type: !7)
!153 = !DILocation(line: 237, column: 20, scope: !150)
!154 = !DILocation(line: 233, column: 17, scope: !150)
!155 = !DILocation(line: 233, scope: !150)
!156 = !DILocation(line: 235, column: 17, scope: !150)
!157 = !DILocation(line: 234, column: 29, scope: !150)

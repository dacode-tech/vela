; ModuleID = 'bootstrap/stage2/src/checker/ffi.vl'
source_filename = "bootstrap/stage2/src/checker/ffi.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

declare i64 @__vela_string_concat(i64, i64)

define i64 @Checker.register_foreign_block(i64 %0, i64 %1) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %fb = alloca i64, align 8
  store i64 %1, ptr %fb, align 8
  %fb1 = load i64, ptr %fb, align 8, !dbg !30, !tbaa !31
  %call = call i64 @ForeignBlockDecl.__field_get_pos(i64 %fb1), !dbg !30
  %pos = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %pos, align 8, !dbg !30
    #dbg_declare(ptr %pos, !6, !DIExpression(), !35)
  %fb2 = load i64, ptr %fb, align 8, !dbg !36, !tbaa !31
  %call3 = call i64 @ForeignBlockDecl.__field_get_abi(i64 %fb2), !dbg !36
  %abi = alloca i64, align 8, !dbg !36
  store i64 %call3, ptr %abi, align 8, !dbg !36
    #dbg_declare(ptr %abi, !8, !DIExpression(), !37)
  %fb4 = load i64, ptr %fb, align 8, !dbg !38, !tbaa !31
  %call5 = call i64 @ForeignBlockDecl.__field_get_link_lib(i64 %fb4), !dbg !38
  %link_lib = alloca i64, align 8, !dbg !38
  store i64 %call5, ptr %link_lib, align 8, !dbg !38
    #dbg_declare(ptr %link_lib, !9, !DIExpression(), !39)
  %fb6 = load i64, ptr %fb, align 8, !dbg !40, !tbaa !31
  %call7 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb6), !dbg !40
  %funcs = alloca i64, align 8, !dbg !40
  store i64 %call7, ptr %funcs, align 8, !dbg !40
    #dbg_declare(ptr %funcs, !10, !DIExpression(), !41)
  %call8 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !40
  %eq = icmp eq i64 %call8, 0, !dbg !40
  %eq.i64 = zext i1 %eq to i64, !dbg !40
  %cond = trunc i64 %eq.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  %self9 = load i64, ptr %self, align 8, !dbg !40, !tbaa !31
  %call10 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call3), !dbg !40
  %call11 = call i64 @__vela_string_concat(i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !40
  %call12 = call i64 @Checker.error(i64 %self9, i64 %call, i64 %call11), !dbg !40
  br label %merge, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !40
  %module = alloca i64, align 8, !dbg !42
  %call13 = call i64 @new_foreign_module(i64 %call3, i64 %call5), !dbg !42
  store i64 %call13, ptr %module, align 8, !dbg !42, !tbaa !31
    #dbg_declare(ptr %module, !11, !DIExpression(), !43)
  %call14 = call i64 @calling_conv_from_abi(i64 %call3), !dbg !44
  %cc = alloca i64, align 8, !dbg !44
  store i64 %call14, ptr %cc, align 8, !dbg !44
    #dbg_declare(ptr %cc, !12, !DIExpression(), !45)
  %fb15 = load i64, ptr %fb, align 8, !dbg !46, !tbaa !31
  %call16 = call i64 @ForeignBlockDecl.__field_get_annotations(i64 %fb15), !dbg !46
  %annots = alloca i64, align 8, !dbg !46
  store i64 %call16, ptr %annots, align 8, !dbg !46
    #dbg_declare(ptr %annots, !13, !DIExpression(), !47)
  %iso_encoded = alloca i64, align 8, !dbg !48
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %iso_encoded, align 8, !dbg !48, !tbaa !31
    #dbg_declare(ptr %iso_encoded, !14, !DIExpression(), !49)
  %call17 = call i64 @List.len(i64 %call16), !dbg !50
  %acount = alloca i64, align 8, !dbg !50
  store i64 %call17, ptr %acount, align 8, !dbg !50
    #dbg_declare(ptr %acount, !15, !DIExpression(), !51)
  %ai = alloca i64, align 8, !dbg !52
  store i64 0, ptr %ai, align 8, !dbg !52, !tbaa !31
    #dbg_declare(ptr %ai, !16, !DIExpression(), !53)
  br label %while.cond, !dbg !54

while.cond:                                       ; preds = %merge25, %merge
  %ai18 = load i64, ptr %ai, align 8, !dbg !54, !tbaa !31
  %lt = icmp slt i64 %ai18, %call17, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond19, label %while.body, label %while.end, !dbg !54

while.body:                                       ; preds = %while.cond
  %ai20 = load i64, ptr %ai, align 8, !dbg !55, !tbaa !31
  %idx = call i64 @List.__index(i64 %call16, i64 %ai20), !dbg !55
  %a = alloca i64, align 8, !dbg !55
  store i64 %idx, ptr %a, align 8, !dbg !55
    #dbg_declare(ptr %a, !17, !DIExpression(), !56)
  %call21 = call i64 @__ffi_str_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !55
  %cond22 = trunc i64 %call21 to i1, !dbg !55
  br i1 %cond22, label %then23, label %else24, !dbg !55

while.end:                                        ; preds = %merge30, %while.cond
  %iso_encoded37 = load i64, ptr %iso_encoded, align 8, !dbg !57, !tbaa !31
  %call38 = call i64 @str_eq(i64 %iso_encoded37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !57
  %eq39 = icmp eq i64 %call38, 0, !dbg !57
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !57
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !57
  br i1 %cond41, label %then42, label %else43, !dbg !57

then23:                                           ; preds = %while.body
  %call26 = call i64 @__ffi_validate_isolated_encoded(i64 %idx), !dbg !55
  %cond27 = trunc i64 %call26 to i1, !dbg !55
  br i1 %cond27, label %then28, label %else29, !dbg !55

else24:                                           ; preds = %while.body
  br label %merge25, !dbg !58

merge25:                                          ; preds = %else24, %post.break
  %ifval35 = phi i64 [ 0, %post.break ], [ 0, %else24 ], !dbg !58
  %ai36 = load i64, ptr %ai, align 8, !dbg !57, !tbaa !31
  %add = add i64 %ai36, 1, !dbg !57
  store i64 %add, ptr %ai, align 8, !dbg !57, !tbaa !31
  br label %while.cond, !dbg !57

then28:                                           ; preds = %then23
  store i64 %idx, ptr %iso_encoded, align 8, !dbg !59, !tbaa !31
  br label %merge30, !dbg !59

else29:                                           ; preds = %then23
  %self31 = load i64, ptr %self, align 8, !dbg !59, !tbaa !31
  %call32 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %idx), !dbg !59
  %call33 = call i64 @Checker.error(i64 %self31, i64 %call, i64 %call32), !dbg !59
  br label %merge30, !dbg !59

merge30:                                          ; preds = %else29, %then28
  %ifval34 = phi i64 [ %idx, %then28 ], [ %call33, %else29 ], !dbg !59
  br label %while.end, !dbg !58

post.break:                                       ; No predecessors!
  br label %merge25, !dbg !58

then42:                                           ; preds = %while.end
  %module45 = load i64, ptr %module, align 8, !dbg !57, !tbaa !31
  %ref = load ptr, ptr %module, align 8, !dbg !57, !tbaa !60
  %iso_encoded46 = load i64, ptr %iso_encoded, align 8, !dbg !57, !tbaa !31
  %call47 = call i64 @foreign_module_set_isolated(ptr %ref, i64 %iso_encoded46), !dbg !57
  br label %merge44, !dbg !57

else43:                                           ; preds = %while.end
  br label %merge44, !dbg !57

merge44:                                          ; preds = %else43, %then42
  %ifval48 = phi i64 [ %call47, %then42 ], [ 0, %else43 ], !dbg !57
  %caps_encoded = alloca i64, align 8, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %caps_encoded, align 8, !dbg !62, !tbaa !31
    #dbg_declare(ptr %caps_encoded, !18, !DIExpression(), !63)
  %caps_is_trap = alloca i64, align 8, !dbg !64
  store i64 0, ptr %caps_is_trap, align 8, !dbg !64, !tbaa !31
    #dbg_declare(ptr %caps_is_trap, !19, !DIExpression(), !65)
  %ci = alloca i64, align 8, !dbg !66
  store i64 0, ptr %ci, align 8, !dbg !66, !tbaa !31
    #dbg_declare(ptr %ci, !20, !DIExpression(), !67)
  br label %while.cond49, !dbg !68

while.cond49:                                     ; preds = %merge62, %merge44
  %ci52 = load i64, ptr %ci, align 8, !dbg !68, !tbaa !31
  %lt53 = icmp slt i64 %ci52, %call17, !dbg !68
  %lt.i6454 = zext i1 %lt53 to i64, !dbg !68
  %cond55 = trunc i64 %lt.i6454 to i1, !dbg !68
  br i1 %cond55, label %while.body50, label %while.end51, !dbg !68

while.body50:                                     ; preds = %while.cond49
  %ci56 = load i64, ptr %ci, align 8, !dbg !69, !tbaa !31
  %idx57 = call i64 @List.__index(i64 %call16, i64 %ci56), !dbg !69
  %ca = alloca i64, align 8, !dbg !69
  store i64 %idx57, ptr %ca, align 8, !dbg !69
    #dbg_declare(ptr %ca, !21, !DIExpression(), !70)
  %call58 = call i64 @__ffi_str_starts_with(i64 %idx57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !69
  %cond59 = trunc i64 %call58 to i1, !dbg !69
  br i1 %cond59, label %then60, label %else61, !dbg !69

while.end51:                                      ; preds = %merge67, %while.cond49
  %call77 = call i64 @List.len(i64 %call7), !dbg !71
  %fcount = alloca i64, align 8, !dbg !71
  store i64 %call77, ptr %fcount, align 8, !dbg !71
    #dbg_declare(ptr %fcount, !22, !DIExpression(), !72)
  %fi = alloca i64, align 8, !dbg !73
  store i64 0, ptr %fi, align 8, !dbg !73, !tbaa !31
    #dbg_declare(ptr %fi, !23, !DIExpression(), !74)
  br label %while.cond78, !dbg !75

then60:                                           ; preds = %while.body50
  %call63 = call i64 @__ffi_validate_capabilities_encoded(i64 %idx57), !dbg !69
  %cond64 = trunc i64 %call63 to i1, !dbg !69
  br i1 %cond64, label %then65, label %else66, !dbg !69

else61:                                           ; preds = %while.body50
  br label %merge62, !dbg !76

merge62:                                          ; preds = %else61, %post.break73
  %ifval74 = phi i64 [ 0, %post.break73 ], [ 0, %else61 ], !dbg !76
  %ci75 = load i64, ptr %ci, align 8, !dbg !77, !tbaa !31
  %add76 = add i64 %ci75, 1, !dbg !77
  store i64 %add76, ptr %ci, align 8, !dbg !77, !tbaa !31
  br label %while.cond49, !dbg !77

then65:                                           ; preds = %then60
  store i64 %idx57, ptr %caps_encoded, align 8, !dbg !78, !tbaa !31
  %call68 = call i64 @__ffi_caps_is_trap_mode(i64 %idx57), !dbg !79
  store i64 %call68, ptr %caps_is_trap, align 8, !dbg !79, !tbaa !31
  br label %merge67, !dbg !79

else66:                                           ; preds = %then60
  %self69 = load i64, ptr %self, align 8, !dbg !79, !tbaa !31
  %call70 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %idx57), !dbg !79
  %call71 = call i64 @Checker.error(i64 %self69, i64 %call, i64 %call70), !dbg !79
  br label %merge67, !dbg !79

merge67:                                          ; preds = %else66, %then65
  %ifval72 = phi i64 [ %call68, %then65 ], [ %call71, %else66 ], !dbg !79
  br label %while.end51, !dbg !76

post.break73:                                     ; No predecessors!
  br label %merge62, !dbg !76

while.cond78:                                     ; preds = %merge116, %while.end51
  %fi81 = load i64, ptr %fi, align 8, !dbg !75, !tbaa !31
  %lt82 = icmp slt i64 %fi81, %call77, !dbg !75
  %lt.i6483 = zext i1 %lt82 to i64, !dbg !75
  %cond84 = trunc i64 %lt.i6483 to i1, !dbg !75
  br i1 %cond84, label %while.body79, label %while.end80, !dbg !75

while.body79:                                     ; preds = %while.cond78
  %fi85 = load i64, ptr %fi, align 8, !dbg !80, !tbaa !31
  %idx86 = call i64 @List.__index(i64 %call7, i64 %fi85), !dbg !80
  %fn_decl = alloca i64, align 8, !dbg !80
  store i64 %idx86, ptr %fn_decl, align 8, !dbg !80
    #dbg_declare(ptr %fn_decl, !24, !DIExpression(), !81)
  %self87 = load i64, ptr %self, align 8, !dbg !82, !tbaa !31
  %module88 = load i64, ptr %module, align 8, !dbg !82, !tbaa !31
  %ref89 = load ptr, ptr %module, align 8, !dbg !82, !tbaa !60
  %call90 = call i64 @Checker.register_foreign_fn(i64 %self87, ptr %ref89, i64 %call14, i64 %idx86), !dbg !82
  %ok = alloca i64, align 8, !dbg !82
  store i64 %call90, ptr %ok, align 8, !dbg !82
    #dbg_declare(ptr %ok, !25, !DIExpression(), !83)
  %and.l = trunc i64 %call90 to i1, !dbg !82
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !82

while.end80:                                      ; preds = %while.cond78
  %self154 = load i64, ptr %self, align 8, !dbg !84, !tbaa !31
  %s.ptr155 = inttoptr i64 %self154 to ptr, !dbg !84
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 22, !dbg !84
  %foreign_modules = load i64, ptr %field156, align 8, !dbg !84
  %module157 = load i64, ptr %module, align 8, !dbg !84, !tbaa !31
  %call158 = call i64 @List.push(i64 %foreign_modules, i64 %module157), !dbg !84
  ret i64 %call158, !dbg !84

and.rhs:                                          ; preds = %while.body79
  %iso_encoded91 = load i64, ptr %iso_encoded, align 8, !dbg !82, !tbaa !31
  %call92 = call i64 @str_eq(i64 %iso_encoded91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !82
  %eq93 = icmp eq i64 %call92, 0, !dbg !82
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !82
  %and.r = trunc i64 %eq.i6494 to i1, !dbg !82
  br label %and.merge, !dbg !82

and.merge:                                        ; preds = %and.rhs, %while.body79
  %and = phi i64 [ 0, %while.body79 ], [ %eq.i6494, %and.rhs ], !dbg !82
  %cond95 = trunc i64 %and to i1, !dbg !82
  br i1 %cond95, label %then96, label %else97, !dbg !82

then96:                                           ; preds = %and.merge
  %call99 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx86), !dbg !85
  %fname = alloca i64, align 8, !dbg !85
  store i64 %call99, ptr %fname, align 8, !dbg !85
    #dbg_declare(ptr %fname, !26, !DIExpression(), !86)
  %self100 = load i64, ptr %self, align 8, !dbg !85, !tbaa !31
  %s.ptr = inttoptr i64 %self100 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !85
  %isolated_foreign_fns = load i64, ptr %field, align 8, !dbg !85
  %iso_encoded101 = load i64, ptr %iso_encoded, align 8, !dbg !85, !tbaa !31
  %call102 = call i64 @Map.set(i64 %isolated_foreign_fns, i64 %call99, i64 %iso_encoded101), !dbg !85
  br label %merge98, !dbg !85

else97:                                           ; preds = %and.merge
  br label %merge98, !dbg !85

merge98:                                          ; preds = %else97, %then96
  %ifval103 = phi i64 [ %call102, %then96 ], [ 0, %else97 ], !dbg !85
  %and.l104 = trunc i64 %call90 to i1, !dbg !85
  br i1 %and.l104, label %and.rhs105, label %and.merge106, !dbg !85

and.rhs105:                                       ; preds = %merge98
  %caps_encoded107 = load i64, ptr %caps_encoded, align 8, !dbg !85, !tbaa !31
  %call108 = call i64 @str_eq(i64 %caps_encoded107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !85
  %eq109 = icmp eq i64 %call108, 0, !dbg !85
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !85
  %and.r111 = trunc i64 %eq.i64110 to i1, !dbg !85
  br label %and.merge106, !dbg !85

and.merge106:                                     ; preds = %and.rhs105, %merge98
  %and112 = phi i64 [ 0, %merge98 ], [ %eq.i64110, %and.rhs105 ], !dbg !85
  %cond113 = trunc i64 %and112 to i1, !dbg !85
  br i1 %cond113, label %then114, label %else115, !dbg !85

then114:                                          ; preds = %and.merge106
  %call117 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx86), !dbg !87
  %fname2 = alloca i64, align 8, !dbg !87
  store i64 %call117, ptr %fname2, align 8, !dbg !87
    #dbg_declare(ptr %fname2, !27, !DIExpression(), !88)
  %caps_is_trap118 = load i64, ptr %caps_is_trap, align 8, !dbg !87, !tbaa !31
  %cond119 = trunc i64 %caps_is_trap118 to i1, !dbg !87
  br i1 %cond119, label %then120, label %else121, !dbg !87

else115:                                          ; preds = %and.merge106
  br label %merge116, !dbg !89

merge116:                                         ; preds = %else115, %merge122
  %ifval151 = phi i64 [ %ifval150, %merge122 ], [ 0, %else115 ], !dbg !89
  %fi152 = load i64, ptr %fi, align 8, !dbg !84, !tbaa !31
  %add153 = add i64 %fi152, 1, !dbg !84
  store i64 %add153, ptr %fi, align 8, !dbg !84, !tbaa !31
  br label %while.cond78, !dbg !84

then120:                                          ; preds = %then114
  %call123 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx86), !dbg !90
  %fret2 = alloca i64, align 8, !dbg !90
  store i64 %call123, ptr %fret2, align 8, !dbg !90
    #dbg_declare(ptr %fret2, !28, !DIExpression(), !91)
  %ret_ok = alloca i64, align 8, !dbg !92
  store i64 0, ptr %ret_ok, align 8, !dbg !92, !tbaa !31
    #dbg_declare(ptr %ret_ok, !29, !DIExpression(), !93)
  %match.res = alloca i64, align 8, !dbg !92
  store i64 0, ptr %match.res, align 8, !dbg !92
  %tag = and i64 %call123, 255, !dbg !92
  %tag.val = call i64 @Option.Some(), !dbg !92
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !92
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !92

else121:                                          ; preds = %then114
  %self144 = load i64, ptr %self, align 8, !dbg !89, !tbaa !31
  %s.ptr145 = inttoptr i64 %self144 to ptr, !dbg !89
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 25, !dbg !89
  %capabilities_foreign_fns147 = load i64, ptr %field146, align 8, !dbg !89
  %caps_encoded148 = load i64, ptr %caps_encoded, align 8, !dbg !89, !tbaa !31
  %call149 = call i64 @Map.set(i64 %capabilities_foreign_fns147, i64 %call117, i64 %caps_encoded148), !dbg !89
  br label %merge122, !dbg !89

merge122:                                         ; preds = %else121, %merge132
  %ifval150 = phi i64 [ %ifval143, %merge132 ], [ %call149, %else121 ], !dbg !89
  br label %merge116, !dbg !89

match.end:                                        ; preds = %match.arm125, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !89
  %ret_ok128 = load i64, ptr %ret_ok, align 8, !dbg !89, !tbaa !31
  %cond129 = trunc i64 %ret_ok128 to i1, !dbg !89
  br i1 %cond129, label %then130, label %else131, !dbg !89

match.arm:                                        ; preds = %then120
  %payload = ashr i64 %call123, 8, !dbg !92
  %call124 = call i64 @type_is_result_with_sandbox_violation(i64 %payload), !dbg !89
  store i64 %call124, ptr %ret_ok, align 8, !dbg !89, !tbaa !31
  store i64 %call124, ptr %match.res, align 8, !dbg !89
  br label %match.end, !dbg !89

match.next:                                       ; preds = %then120
  %tag.val126 = call i64 @Option.None(), !dbg !89
  %match.cmp127 = icmp eq i64 %tag, %tag.val126, !dbg !89
  br i1 %match.cmp127, label %match.arm125, label %match.end, !dbg !89

match.arm125:                                     ; preds = %match.next
  br label %match.end, !dbg !89

then130:                                          ; preds = %match.end
  %self133 = load i64, ptr %self, align 8, !dbg !89, !tbaa !31
  %s.ptr134 = inttoptr i64 %self133 to ptr, !dbg !89
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 25, !dbg !89
  %capabilities_foreign_fns = load i64, ptr %field135, align 8, !dbg !89
  %caps_encoded136 = load i64, ptr %caps_encoded, align 8, !dbg !89, !tbaa !31
  %call137 = call i64 @Map.set(i64 %capabilities_foreign_fns, i64 %call117, i64 %caps_encoded136), !dbg !89
  br label %merge132, !dbg !89

else131:                                          ; preds = %match.end
  %self138 = load i64, ptr %self, align 8, !dbg !89, !tbaa !31
  %call139 = call i64 @ForeignFnDecl.__field_get_pos(i64 %idx86), !dbg !89
  %call140 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call117), !dbg !89
  %call141 = call i64 @__vela_string_concat(i64 %call140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [82 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !89
  %call142 = call i64 @Checker.error(i64 %self138, i64 %call139, i64 %call141), !dbg !89
  br label %merge132, !dbg !89

merge132:                                         ; preds = %else131, %then130
  %ifval143 = phi i64 [ %call137, %then130 ], [ %call142, %else131 ], !dbg !89
  br label %merge122, !dbg !89
}

declare i64 @ForeignBlockDecl.__field_get_pos(i64)

declare i64 @ForeignBlockDecl.__field_get_abi(i64)

declare i64 @ForeignBlockDecl.__field_get_link_lib(i64)

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @str_eq(i64, i64)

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

define i64 @Checker.register_foreign_fn(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !94 {
entry:
  %self = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %self, align 8, !dbg !84
  %module = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %module, align 8, !dbg !84
  %cc = alloca i64, align 8, !dbg !84
  store i64 %2, ptr %cc, align 8, !dbg !84
  %fn_decl = alloca i64, align 8, !dbg !84
  store i64 %3, ptr %fn_decl, align 8, !dbg !84
  %fn_decl1 = load i64, ptr %fn_decl, align 8, !dbg !114, !tbaa !31
  %call = call i64 @ForeignFnDecl.__field_get_name(i64 %fn_decl1), !dbg !114
  %fname = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %fname, align 8, !dbg !114
    #dbg_declare(ptr %fname, !96, !DIExpression(), !115)
  %fn_decl2 = load i64, ptr %fn_decl, align 8, !dbg !116, !tbaa !31
  %call3 = call i64 @ForeignFnDecl.__field_get_pos(i64 %fn_decl2), !dbg !116
  %fpos = alloca i64, align 8, !dbg !116
  store i64 %call3, ptr %fpos, align 8, !dbg !116
    #dbg_declare(ptr %fpos, !97, !DIExpression(), !117)
  %fn_decl4 = load i64, ptr %fn_decl, align 8, !dbg !118, !tbaa !31
  %call5 = call i64 @ForeignFnDecl.__field_get_params(i64 %fn_decl4), !dbg !118
  %fparams = alloca i64, align 8, !dbg !118
  store i64 %call5, ptr %fparams, align 8, !dbg !118
    #dbg_declare(ptr %fparams, !98, !DIExpression(), !119)
  %fn_decl6 = load i64, ptr %fn_decl, align 8, !dbg !120, !tbaa !31
  %call7 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %fn_decl6), !dbg !120
  %fret = alloca i64, align 8, !dbg !120
  store i64 %call7, ptr %fret, align 8, !dbg !120
    #dbg_declare(ptr %fret, !99, !DIExpression(), !121)
  %self8 = load i64, ptr %self, align 8, !dbg !122, !tbaa !31
  %s.ptr = inttoptr i64 %self8 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !122
  %foreign_fns = load i64, ptr %field, align 8, !dbg !122
  %call9 = call i64 @Map.get(i64 %foreign_fns, i64 %call), !dbg !122
  %dup_foreign = alloca i64, align 8, !dbg !122
  store i64 %call9, ptr %dup_foreign, align 8, !dbg !122
    #dbg_declare(ptr %dup_foreign, !100, !DIExpression(), !123)
  %match.res = alloca i64, align 8, !dbg !122
  store i64 0, ptr %match.res, align 8, !dbg !122
  %tag = and i64 %call9, 255, !dbg !122
  %tag.val = call i64 @Option.Some(), !dbg !122
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !122
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !122

match.end:                                        ; preds = %match.arm14, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !124
  %self17 = load i64, ptr %self, align 8, !dbg !125, !tbaa !31
  %s.ptr18 = inttoptr i64 %self17 to ptr, !dbg !125
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !125
  %funcs = load i64, ptr %field19, align 8, !dbg !125
  %call20 = call i64 @Map.get(i64 %funcs, i64 %call), !dbg !125
  %dup_fn = alloca i64, align 8, !dbg !125
  store i64 %call20, ptr %dup_fn, align 8, !dbg !125
    #dbg_declare(ptr %dup_fn, !101, !DIExpression(), !126)
  %match.res21 = alloca i64, align 8, !dbg !125
  store i64 0, ptr %match.res21, align 8, !dbg !125
  %tag22 = and i64 %call20, 255, !dbg !125
  %tag.val25 = call i64 @Option.Some(), !dbg !125
  %match.cmp26 = icmp eq i64 %tag22, %tag.val25, !dbg !125
  br i1 %match.cmp26, label %match.arm24, label %match.next27, !dbg !125

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call9, 8, !dbg !122
  %self10 = load i64, ptr %self, align 8, !dbg !122, !tbaa !31
  %call11 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %call), !dbg !122
  %call12 = call i64 @__vela_string_concat(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !122
  %call13 = call i64 @Checker.error(i64 %self10, i64 %call3, i64 %call12), !dbg !122
  ret i64 0, !dbg !124

match.next:                                       ; preds = %entry
  %tag.val15 = call i64 @Option.None(), !dbg !124
  %match.cmp16 = icmp eq i64 %tag, %tag.val15, !dbg !124
  br i1 %match.cmp16, label %match.arm14, label %match.end, !dbg !124

match.arm14:                                      ; preds = %match.next
  br label %match.end, !dbg !124

match.end23:                                      ; preds = %match.arm33, %match.next27
  %match.val36 = load i64, ptr %match.res21, align 8, !dbg !127
  %ffi_fn = alloca i64, align 8, !dbg !128
  %cc37 = load i64, ptr %cc, align 8, !dbg !128, !tbaa !31
  %call38 = call i64 @new_ffi_func(i64 %call, i64 %cc37), !dbg !128
  store i64 %call38, ptr %ffi_fn, align 8, !dbg !128, !tbaa !31
    #dbg_declare(ptr %ffi_fn, !102, !DIExpression(), !129)
  %param_types = alloca i64, align 8, !dbg !130
  %call39 = call i64 @List.new(), !dbg !130
  store i64 %call39, ptr %param_types, align 8, !dbg !130, !tbaa !31
    #dbg_declare(ptr %param_types, !103, !DIExpression(), !131)
  %call40 = call i64 @List.len(i64 %call5), !dbg !132
  %pcount = alloca i64, align 8, !dbg !132
  store i64 %call40, ptr %pcount, align 8, !dbg !132
    #dbg_declare(ptr %pcount, !104, !DIExpression(), !133)
  %pi = alloca i64, align 8, !dbg !134
  store i64 0, ptr %pi, align 8, !dbg !134, !tbaa !31
    #dbg_declare(ptr %pi, !105, !DIExpression(), !135)
  br label %while.cond, !dbg !136

match.arm24:                                      ; preds = %match.end
  %payload28 = ashr i64 %call20, 8, !dbg !125
  %self29 = load i64, ptr %self, align 8, !dbg !125, !tbaa !31
  %call30 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call), !dbg !125
  %call31 = call i64 @__vela_string_concat(i64 %call30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !125
  %call32 = call i64 @Checker.error(i64 %self29, i64 %call3, i64 %call31), !dbg !125
  ret i64 0, !dbg !127

match.next27:                                     ; preds = %match.end
  %tag.val34 = call i64 @Option.None(), !dbg !127
  %match.cmp35 = icmp eq i64 %tag22, %tag.val34, !dbg !127
  br i1 %match.cmp35, label %match.arm33, label %match.end23, !dbg !127

match.arm33:                                      ; preds = %match.next27
  br label %match.end23, !dbg !127

while.cond:                                       ; preds = %while.body, %match.end23
  %pi41 = load i64, ptr %pi, align 8, !dbg !136, !tbaa !31
  %lt = icmp slt i64 %pi41, %call40, !dbg !136
  %lt.i64 = zext i1 %lt to i64, !dbg !136
  %cond = trunc i64 %lt.i64 to i1, !dbg !136
  br i1 %cond, label %while.body, label %while.end, !dbg !136

while.body:                                       ; preds = %while.cond
  %pi42 = load i64, ptr %pi, align 8, !dbg !137, !tbaa !31
  %idx = call i64 @List.__index(i64 %call5, i64 %pi42), !dbg !137
  %p = alloca i64, align 8, !dbg !137
  store i64 %idx, ptr %p, align 8, !dbg !137
    #dbg_declare(ptr %p, !106, !DIExpression(), !138)
  %call43 = call i64 @Param.__field_get_name(i64 %idx), !dbg !139
  %pname = alloca i64, align 8, !dbg !139
  store i64 %call43, ptr %pname, align 8, !dbg !139
    #dbg_declare(ptr %pname, !107, !DIExpression(), !140)
  %call44 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !141
  %pte = alloca i64, align 8, !dbg !141
  store i64 %call44, ptr %pte, align 8, !dbg !141
    #dbg_declare(ptr %pte, !108, !DIExpression(), !142)
  %self45 = load i64, ptr %self, align 8, !dbg !143, !tbaa !31
  %call46 = call i64 @Checker.resolve_type(i64 %self45, i64 %call44), !dbg !143
  %ptype = alloca i64, align 8, !dbg !143
  store i64 %call46, ptr %ptype, align 8, !dbg !143
    #dbg_declare(ptr %ptype, !109, !DIExpression(), !144)
  %self47 = load i64, ptr %self, align 8, !dbg !145, !tbaa !31
  %call48 = call i64 @Checker.raw_ptr_is_const(i64 %self47, i64 %call44), !dbg !145
  %pconst = alloca i64, align 8, !dbg !145
  store i64 %call48, ptr %pconst, align 8, !dbg !145
    #dbg_declare(ptr %pconst, !110, !DIExpression(), !146)
  %ffi_fn49 = load i64, ptr %ffi_fn, align 8, !dbg !145, !tbaa !31
  %ref = load ptr, ptr %ffi_fn, align 8, !dbg !145, !tbaa !60
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !145
  store i64 %call43, ptr %field50, align 8, !dbg !145
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !145
  store i64 %call46, ptr %field51, align 8, !dbg !145
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !145
  store i64 %call48, ptr %field52, align 8, !dbg !145
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !145
  %call53 = call i64 @ffi_func_add_param(ptr %ref, i64 %struct.i64), !dbg !145
  %param_types54 = load i64, ptr %param_types, align 8, !dbg !145, !tbaa !31
  %call55 = call i64 @List.push(i64 %param_types54, i64 %call46), !dbg !145
  %pi56 = load i64, ptr %pi, align 8, !dbg !147, !tbaa !31
  %add = add i64 %pi56, 1, !dbg !147
  store i64 %add, ptr %pi, align 8, !dbg !147, !tbaa !31
  br label %while.cond, !dbg !147

while.end:                                        ; preds = %while.cond
  %ret = alloca i64, align 8, !dbg !148
  %call57 = call i64 @mk_void(), !dbg !148
  store i64 %call57, ptr %ret, align 8, !dbg !148, !tbaa !31
    #dbg_declare(ptr %ret, !111, !DIExpression(), !149)
  %match.res58 = alloca i64, align 8, !dbg !148
  store i64 0, ptr %match.res58, align 8, !dbg !148
  %tag59 = and i64 %call7, 255, !dbg !148
  %tag.val62 = call i64 @Option.Some(), !dbg !148
  %match.cmp63 = icmp eq i64 %tag59, %tag.val62, !dbg !148
  br i1 %match.cmp63, label %match.arm61, label %match.next64, !dbg !148

match.end60:                                      ; preds = %match.arm68, %match.next64, %match.arm61
  %match.val71 = load i64, ptr %match.res58, align 8, !dbg !150
  %ffi_fn2 = alloca i64, align 8, !dbg !151
  %struct72 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !151
  %ffi_fn73 = load i64, ptr %ffi_fn, align 8, !dbg !151, !tbaa !31
  %call74 = call i64 @FfiFuncDecl.__field_get_name(i64 %ffi_fn73), !dbg !151
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 0, !dbg !151
  store i64 %call74, ptr %field75, align 8, !dbg !151
  %ffi_fn76 = load i64, ptr %ffi_fn, align 8, !dbg !151, !tbaa !31
  %call77 = call i64 @FfiFuncDecl.__field_get_link_name(i64 %ffi_fn76), !dbg !151
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 1, !dbg !151
  store i64 %call77, ptr %field78, align 8, !dbg !151
  %ffi_fn79 = load i64, ptr %ffi_fn, align 8, !dbg !151, !tbaa !31
  %call80 = call i64 @FfiFuncDecl.__field_get_params(i64 %ffi_fn79), !dbg !151
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 2, !dbg !151
  store i64 %call80, ptr %field81, align 8, !dbg !151
  %ret82 = load i64, ptr %ret, align 8, !dbg !151, !tbaa !31
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 3, !dbg !151
  store i64 %ret82, ptr %field83, align 8, !dbg !151
  %ffi_fn84 = load i64, ptr %ffi_fn, align 8, !dbg !151, !tbaa !31
  %call85 = call i64 @FfiFuncDecl.__field_get_is_variadic(i64 %ffi_fn84), !dbg !151
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 4, !dbg !151
  store i64 %call85, ptr %field86, align 8, !dbg !151
  %ffi_fn87 = load i64, ptr %ffi_fn, align 8, !dbg !151, !tbaa !31
  %call88 = call i64 @FfiFuncDecl.__field_get_calling_conv(i64 %ffi_fn87), !dbg !151
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 5, !dbg !151
  store i64 %call88, ptr %field89, align 8, !dbg !151
  %struct.i6490 = ptrtoint ptr %struct72 to i64, !dbg !151
  store i64 %struct.i6490, ptr %ffi_fn2, align 8, !dbg !151, !tbaa !31
    #dbg_declare(ptr %ffi_fn2, !112, !DIExpression(), !152)
  %struct91 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 0, !dbg !153
  store i64 %call, ptr %field92, align 8, !dbg !153
  %param_types93 = load i64, ptr %param_types, align 8, !dbg !153, !tbaa !31
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 1, !dbg !153
  store i64 %param_types93, ptr %field94, align 8, !dbg !153
  %ret95 = load i64, ptr %ret, align 8, !dbg !153, !tbaa !31
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 2, !dbg !153
  store i64 %ret95, ptr %field96, align 8, !dbg !153
  %call97 = call i64 @List.new(), !dbg !153
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 3, !dbg !153
  store i64 %call97, ptr %field98, align 8, !dbg !153
  %call99 = call i64 @List.new(), !dbg !153
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 4, !dbg !153
  store i64 %call99, ptr %field100, align 8, !dbg !153
  %struct.i64101 = ptrtoint ptr %struct91 to i64, !dbg !153
  %func_info = alloca i64, align 8, !dbg !153
  store i64 %struct.i64101, ptr %func_info, align 8, !dbg !153
    #dbg_declare(ptr %func_info, !113, !DIExpression(), !154)
  %self102 = load i64, ptr %self, align 8, !dbg !153, !tbaa !31
  %s.ptr103 = inttoptr i64 %self102 to ptr, !dbg !153
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 4, !dbg !153
  %funcs105 = load i64, ptr %field104, align 8, !dbg !153
  %call106 = call i64 @Map.set(i64 %funcs105, i64 %call, i64 %struct.i64101), !dbg !153
  %self107 = load i64, ptr %self, align 8, !dbg !153, !tbaa !31
  %s.ptr108 = inttoptr i64 %self107 to ptr, !dbg !153
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !153
  %scope = load i64, ptr %field109, align 8, !dbg !153
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !153
  store i64 %call, ptr %field111, align 8, !dbg !153
  %shl = shl i64 %struct.i64101, 8, !dbg !153
  %enum = or i64 %shl, 7, !dbg !153
  %field112 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !153
  store i64 %enum, ptr %field112, align 8, !dbg !153
  %field113 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !153
  store i64 0, ptr %field113, align 8, !dbg !153
  %struct.i64114 = ptrtoint ptr %struct110 to i64, !dbg !153
  %call115 = call i64 @Scope.define(i64 %scope, i64 %call, i64 %struct.i64114), !dbg !153
  %self116 = load i64, ptr %self, align 8, !dbg !153, !tbaa !31
  %s.ptr117 = inttoptr i64 %self116 to ptr, !dbg !153
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 23, !dbg !153
  %foreign_fns119 = load i64, ptr %field118, align 8, !dbg !153
  %call120 = call i64 @Map.set(i64 %foreign_fns119, i64 %call, i64 1), !dbg !153
  %self121 = load i64, ptr %self, align 8, !dbg !153, !tbaa !31
  %s.ptr122 = inttoptr i64 %self121 to ptr, !dbg !153
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 16, !dbg !153
  %func_ret_kinds = load i64, ptr %field123, align 8, !dbg !153
  %call124 = call i64 @Map.set(i64 %func_ret_kinds, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !153
  %module125 = load i64, ptr %module, align 8, !dbg !153, !tbaa !31
  %ffi_fn2126 = load i64, ptr %ffi_fn2, align 8, !dbg !153, !tbaa !31
  %call127 = call i64 @foreign_module_add_func(i64 %module125, i64 %ffi_fn2126), !dbg !153
  ret i64 1, !dbg !155

match.arm61:                                      ; preds = %while.end
  %payload65 = ashr i64 %call7, 8, !dbg !148
  %self66 = load i64, ptr %self, align 8, !dbg !150, !tbaa !31
  %call67 = call i64 @Checker.resolve_type(i64 %self66, i64 %payload65), !dbg !150
  store i64 %call67, ptr %ret, align 8, !dbg !150, !tbaa !31
  store i64 %call67, ptr %match.res58, align 8, !dbg !150
  br label %match.end60, !dbg !150

match.next64:                                     ; preds = %while.end
  %tag.val69 = call i64 @Option.None(), !dbg !150
  %match.cmp70 = icmp eq i64 %tag59, %tag.val69, !dbg !150
  br i1 %match.cmp70, label %match.arm68, label %match.end60, !dbg !150

match.arm68:                                      ; preds = %match.next64
  br label %match.end60, !dbg !150
}

declare i64 @ForeignFnDecl.__field_get_name(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @type_is_result_with_sandbox_violation(i64)

declare i64 @Option.None()

declare i64 @ForeignFnDecl.__field_get_pos(i64)

declare i64 @List.push(i64, i64)

declare i64 @ForeignFnDecl.__field_get_params(i64)

declare i64 @Map.get(i64, i64)

declare i64 @new_ffi_func(i64, i64)

declare i64 @List.new()

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

define i64 @Checker.raw_ptr_is_const(i64 %0, i64 %1) !dbg !156 {
entry:
  %self = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %self, align 8, !dbg !155
  %te = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %te, align 8, !dbg !155
  %te1 = load i64, ptr %te, align 8, !dbg !155, !tbaa !31
  %match.res = alloca i64, align 8, !dbg !155
  store i64 0, ptr %match.res, align 8, !dbg !155
  %tag = and i64 %te1, 255, !dbg !155
  %match.cmp = icmp eq i64 %tag, 3, !dbg !155
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !155

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !159
  ret i64 %match.val, !dbg !159

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !155
  %call = call i64 @RawPtrTypeExpr.__field_get_mutable(i64 %payload), !dbg !160
  %is_mut = alloca i64, align 8, !dbg !160
  store i64 %call, ptr %is_mut, align 8, !dbg !160
    #dbg_declare(ptr %is_mut, !158, !DIExpression(), !161)
  %cond = trunc i64 %call to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !162

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !163

else:                                             ; preds = %match.arm
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  ret i64 1, !dbg !162

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !159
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

declare i64 @foreign_module_add_func(i64, i64)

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
!31 = !{!32, !32, i64 0}
!32 = !{!"vela_i64", !33, i64 0}
!33 = !{!"omnipotent_char", !34, i64 0}
!34 = !{!"Vela TBAA"}
!35 = !DILocation(line: 31, scope: !2)
!36 = !DILocation(line: 32, column: 9, scope: !2)
!37 = !DILocation(line: 32, scope: !2)
!38 = !DILocation(line: 33, column: 9, scope: !2)
!39 = !DILocation(line: 33, scope: !2)
!40 = !DILocation(line: 34, column: 9, scope: !2)
!41 = !DILocation(line: 34, scope: !2)
!42 = !DILocation(line: 44, column: 9, scope: !2)
!43 = !DILocation(line: 44, scope: !2)
!44 = !DILocation(line: 45, column: 9, scope: !2)
!45 = !DILocation(line: 45, scope: !2)
!46 = !DILocation(line: 52, column: 9, scope: !2)
!47 = !DILocation(line: 52, scope: !2)
!48 = !DILocation(line: 53, column: 9, scope: !2)
!49 = !DILocation(line: 53, scope: !2)
!50 = !DILocation(line: 54, column: 9, scope: !2)
!51 = !DILocation(line: 54, scope: !2)
!52 = !DILocation(line: 55, column: 9, scope: !2)
!53 = !DILocation(line: 55, scope: !2)
!54 = !DILocation(line: 56, column: 9, scope: !2)
!55 = !DILocation(line: 57, column: 13, scope: !2)
!56 = !DILocation(line: 57, scope: !2)
!57 = !DILocation(line: 67, column: 16, scope: !2)
!58 = !DILocation(line: 65, column: 17, scope: !2)
!59 = !DILocation(line: 60, column: 33, scope: !2)
!60 = !{!61, !61, i64 0}
!61 = !{!"vela_ptr", !33, i64 0}
!62 = !DILocation(line: 76, column: 9, scope: !2)
!63 = !DILocation(line: 76, scope: !2)
!64 = !DILocation(line: 77, column: 9, scope: !2)
!65 = !DILocation(line: 77, scope: !2)
!66 = !DILocation(line: 78, column: 9, scope: !2)
!67 = !DILocation(line: 78, scope: !2)
!68 = !DILocation(line: 79, column: 9, scope: !2)
!69 = !DILocation(line: 80, column: 13, scope: !2)
!70 = !DILocation(line: 80, scope: !2)
!71 = !DILocation(line: 94, column: 9, scope: !2)
!72 = !DILocation(line: 94, scope: !2)
!73 = !DILocation(line: 95, column: 9, scope: !2)
!74 = !DILocation(line: 95, scope: !2)
!75 = !DILocation(line: 96, column: 9, scope: !2)
!76 = !DILocation(line: 89, column: 17, scope: !2)
!77 = !DILocation(line: 91, column: 16, scope: !2)
!78 = !DILocation(line: 83, column: 34, scope: !2)
!79 = !DILocation(line: 84, column: 34, scope: !2)
!80 = !DILocation(line: 97, column: 13, scope: !2)
!81 = !DILocation(line: 97, scope: !2)
!82 = !DILocation(line: 98, column: 13, scope: !2)
!83 = !DILocation(line: 98, scope: !2)
!84 = !DILocation(line: 135, column: 16, scope: !2)
!85 = !DILocation(line: 103, column: 17, scope: !2)
!86 = !DILocation(line: 103, scope: !2)
!87 = !DILocation(line: 108, column: 17, scope: !2)
!88 = !DILocation(line: 108, scope: !2)
!89 = !DILocation(line: 118, column: 36, scope: !2)
!90 = !DILocation(line: 114, column: 21, scope: !2)
!91 = !DILocation(line: 114, scope: !2)
!92 = !DILocation(line: 115, column: 21, scope: !2)
!93 = !DILocation(line: 115, scope: !2)
!94 = distinct !DISubprogram(name: "Checker.register_foreign_fn", linkageName: "Checker.register_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113}
!96 = !DILocalVariable(name: "fname", scope: !94, file: !1, line: 143, type: !7)
!97 = !DILocalVariable(name: "fpos", scope: !94, file: !1, line: 144, type: !7)
!98 = !DILocalVariable(name: "fparams", scope: !94, file: !1, line: 145, type: !7)
!99 = !DILocalVariable(name: "fret", scope: !94, file: !1, line: 146, type: !7)
!100 = !DILocalVariable(name: "dup_foreign", scope: !94, file: !1, line: 149, type: !7)
!101 = !DILocalVariable(name: "dup_fn", scope: !94, file: !1, line: 159, type: !7)
!102 = !DILocalVariable(name: "ffi_fn", scope: !94, file: !1, line: 170, type: !7)
!103 = !DILocalVariable(name: "param_types", scope: !94, file: !1, line: 171, type: !7)
!104 = !DILocalVariable(name: "pcount", scope: !94, file: !1, line: 173, type: !7)
!105 = !DILocalVariable(name: "pi", scope: !94, file: !1, line: 174, type: !7)
!106 = !DILocalVariable(name: "p", scope: !94, file: !1, line: 176, type: !7)
!107 = !DILocalVariable(name: "pname", scope: !94, file: !1, line: 177, type: !7)
!108 = !DILocalVariable(name: "pte", scope: !94, file: !1, line: 178, type: !7)
!109 = !DILocalVariable(name: "ptype", scope: !94, file: !1, line: 179, type: !7)
!110 = !DILocalVariable(name: "pconst", scope: !94, file: !1, line: 180, type: !7)
!111 = !DILocalVariable(name: "ret", scope: !94, file: !1, line: 189, type: !7)
!112 = !DILocalVariable(name: "ffi_fn2", scope: !94, file: !1, line: 200, type: !7)
!113 = !DILocalVariable(name: "func_info", scope: !94, file: !1, line: 210, type: !7)
!114 = !DILocation(line: 143, column: 9, scope: !94)
!115 = !DILocation(line: 143, scope: !94)
!116 = !DILocation(line: 144, column: 9, scope: !94)
!117 = !DILocation(line: 144, scope: !94)
!118 = !DILocation(line: 145, column: 9, scope: !94)
!119 = !DILocation(line: 145, scope: !94)
!120 = !DILocation(line: 146, column: 9, scope: !94)
!121 = !DILocation(line: 146, scope: !94)
!122 = !DILocation(line: 149, column: 9, scope: !94)
!123 = !DILocation(line: 149, scope: !94)
!124 = !DILocation(line: 155, column: 17, scope: !94)
!125 = !DILocation(line: 159, column: 9, scope: !94)
!126 = !DILocation(line: 159, scope: !94)
!127 = !DILocation(line: 165, column: 17, scope: !94)
!128 = !DILocation(line: 170, column: 9, scope: !94)
!129 = !DILocation(line: 170, scope: !94)
!130 = !DILocation(line: 171, column: 9, scope: !94)
!131 = !DILocation(line: 171, scope: !94)
!132 = !DILocation(line: 173, column: 9, scope: !94)
!133 = !DILocation(line: 173, scope: !94)
!134 = !DILocation(line: 174, column: 9, scope: !94)
!135 = !DILocation(line: 174, scope: !94)
!136 = !DILocation(line: 175, column: 9, scope: !94)
!137 = !DILocation(line: 176, column: 13, scope: !94)
!138 = !DILocation(line: 176, scope: !94)
!139 = !DILocation(line: 177, column: 13, scope: !94)
!140 = !DILocation(line: 177, scope: !94)
!141 = !DILocation(line: 178, column: 13, scope: !94)
!142 = !DILocation(line: 178, scope: !94)
!143 = !DILocation(line: 179, column: 13, scope: !94)
!144 = !DILocation(line: 179, scope: !94)
!145 = !DILocation(line: 180, column: 13, scope: !94)
!146 = !DILocation(line: 180, scope: !94)
!147 = !DILocation(line: 185, column: 16, scope: !94)
!148 = !DILocation(line: 189, column: 9, scope: !94)
!149 = !DILocation(line: 189, scope: !94)
!150 = !DILocation(line: 192, column: 21, scope: !94)
!151 = !DILocation(line: 200, column: 9, scope: !94)
!152 = !DILocation(line: 200, scope: !94)
!153 = !DILocation(line: 210, column: 9, scope: !94)
!154 = !DILocation(line: 210, scope: !94)
!155 = !DILocation(line: 225, column: 9, scope: !94)
!156 = distinct !DISubprogram(name: "Checker.raw_ptr_is_const", linkageName: "Checker.raw_ptr_is_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158}
!158 = !DILocalVariable(name: "is_mut", scope: !156, file: !1, line: 233, type: !7)
!159 = !DILocation(line: 237, column: 20, scope: !156)
!160 = !DILocation(line: 233, column: 17, scope: !156)
!161 = !DILocation(line: 233, scope: !156)
!162 = !DILocation(line: 235, column: 17, scope: !156)
!163 = !DILocation(line: 234, column: 29, scope: !156)

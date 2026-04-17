; ModuleID = 'bootstrap/stage2/src/checker/ffi.vl'
source_filename = "bootstrap/stage2/src/checker/ffi.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.1 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"FFI: unsupported abi \22\00" }>
@.vstr.2 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"\22 (only \22C\22 supported)\00" }>
@.vstr.3 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"FFI: duplicate foreign function \22\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.5 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"FFI: duplicate foreign function \22\00" }>
@.vstr.6 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"\22 (conflicts with existing function)\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"other\00" }>

declare ptr @__vela_string_concat(ptr, ptr)

define void @Checker.register_foreign_block(ptr %0, ptr %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %fb = alloca ptr, align 8
  store ptr %1, ptr %fb, align 8
  %fb1 = load i64, ptr %fb, align 8, !dbg !16
  %call = call i64 @ForeignBlockDecl.__field_get_pos(i64 %fb1), !dbg !16
  %pos = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %pos, align 8, !dbg !16
    #dbg_declare(ptr %pos, !6, !DIExpression(), !17)
  %fb2 = load i64, ptr %fb, align 8, !dbg !18
  %call3 = call i64 @ForeignBlockDecl.__field_get_abi(i64 %fb2), !dbg !18
  %abi = alloca i64, align 8, !dbg !18
  store i64 %call3, ptr %abi, align 8, !dbg !18
    #dbg_declare(ptr %abi, !8, !DIExpression(), !19)
  %fb4 = load i64, ptr %fb, align 8, !dbg !20
  %call5 = call i64 @ForeignBlockDecl.__field_get_link_lib(i64 %fb4), !dbg !20
  %link_lib = alloca i64, align 8, !dbg !20
  store i64 %call5, ptr %link_lib, align 8, !dbg !20
    #dbg_declare(ptr %link_lib, !9, !DIExpression(), !21)
  %fb6 = load i64, ptr %fb, align 8, !dbg !22
  %call7 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb6), !dbg !22
  %funcs = alloca i64, align 8, !dbg !22
  store i64 %call7, ptr %funcs, align 8, !dbg !22
    #dbg_declare(ptr %funcs, !10, !DIExpression(), !23)
  %call8 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !22
  %eq = icmp eq i64 %call8, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  %self9 = load i64, ptr %self, align 8, !dbg !22
  %a.ptr = inttoptr i64 %call3 to ptr, !dbg !22
  %call10 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !22
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !22
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !22
  %call12 = call ptr @__vela_string_concat(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !22
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !22
  %call14 = call i64 @Checker.error(i64 %self9, i64 %call, i64 %r.nat13), !dbg !22
  br label %merge, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call14, %then ], [ 0, %else ], !dbg !22
  %module = alloca i64, align 8, !dbg !24
  %call15 = call i64 @new_foreign_module(i64 %call3, i64 %call5), !dbg !24
  store i64 %call15, ptr %module, align 8, !dbg !24
    #dbg_declare(ptr %module, !11, !DIExpression(), !25)
  %call16 = call i64 @calling_conv_from_abi(i64 %call3), !dbg !26
  %cc = alloca i64, align 8, !dbg !26
  store i64 %call16, ptr %cc, align 8, !dbg !26
    #dbg_declare(ptr %cc, !12, !DIExpression(), !27)
  %call17 = call i64 @List.len(i64 %call7), !dbg !28
  %fcount = alloca i64, align 8, !dbg !28
  store i64 %call17, ptr %fcount, align 8, !dbg !28
    #dbg_declare(ptr %fcount, !13, !DIExpression(), !29)
  %fi = alloca i64, align 8, !dbg !30
  store i64 0, ptr %fi, align 8, !dbg !30
    #dbg_declare(ptr %fi, !14, !DIExpression(), !31)
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %while.body, %merge
  %fi18 = load i64, ptr %fi, align 8, !dbg !32
  %lt = icmp slt i64 %fi18, %call17, !dbg !32
  %lt.i64 = zext i1 %lt to i64, !dbg !32
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !32
  br i1 %cond19, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %fi20 = load i64, ptr %fi, align 8, !dbg !33
  %idx = call i64 @List.__index(i64 %call7, i64 %fi20), !dbg !33
  %fn_decl = alloca i64, align 8, !dbg !33
  store i64 %idx, ptr %fn_decl, align 8, !dbg !33
    #dbg_declare(ptr %fn_decl, !15, !DIExpression(), !34)
  %self21 = load i64, ptr %self, align 8, !dbg !33
  %module22 = load i64, ptr %module, align 8, !dbg !33
  %a.ptr23 = inttoptr i64 %self21 to ptr, !dbg !33
  %a.ptr24 = inttoptr i64 %module22 to ptr, !dbg !33
  %a.ptr25 = inttoptr i64 %call16 to ptr, !dbg !33
  %a.ptr26 = inttoptr i64 %idx to ptr, !dbg !33
  call void @Checker.register_foreign_fn(ptr %a.ptr23, ptr %a.ptr24, ptr %a.ptr25, ptr %a.ptr26), !dbg !33
  %fi27 = load i64, ptr %fi, align 8, !dbg !35
  %add = add i64 %fi27, 1, !dbg !35
  store i64 %add, ptr %fi, align 8, !dbg !35
  br label %while.cond, !dbg !35

while.end:                                        ; preds = %while.cond
  %self28 = load i64, ptr %self, align 8, !dbg !35
  %xm.ptr = inttoptr i64 %self28 to ptr, !dbg !35
  %fget = call i64 @Checker.__field_get_foreign_modules(ptr %xm.ptr), !dbg !35
  %module29 = load i64, ptr %module, align 8, !dbg !35
  %call30 = call i64 @List.push(i64 %fget, i64 %module29), !dbg !35
  ret void, !dbg !35
}

declare i64 @ForeignBlockDecl.__field_get_pos(i64)

declare i64 @ForeignBlockDecl.__field_get_abi(i64)

declare i64 @ForeignBlockDecl.__field_get_link_lib(i64)

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @Checker.error(i64, i64, i64)

declare i64 @new_foreign_module(i64, i64)

declare i64 @calling_conv_from_abi(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define void @Checker.register_foreign_fn(ptr %0, ptr %1, i64 %2, ptr %3) !dbg !36 {
entry:
  %self = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %self, align 8, !dbg !35
  %module = alloca ptr, align 8, !dbg !35
  store ptr %1, ptr %module, align 8, !dbg !35
  %cc = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %cc, align 8, !dbg !35
  %fn_decl = alloca ptr, align 8, !dbg !35
  store ptr %3, ptr %fn_decl, align 8, !dbg !35
  %fn_decl1 = load i64, ptr %fn_decl, align 8, !dbg !56
  %call = call i64 @ForeignFnDecl.__field_get_name(i64 %fn_decl1), !dbg !56
  %fname = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %fname, align 8, !dbg !56
    #dbg_declare(ptr %fname, !38, !DIExpression(), !57)
  %fn_decl2 = load i64, ptr %fn_decl, align 8, !dbg !58
  %call3 = call i64 @ForeignFnDecl.__field_get_pos(i64 %fn_decl2), !dbg !58
  %fpos = alloca i64, align 8, !dbg !58
  store i64 %call3, ptr %fpos, align 8, !dbg !58
    #dbg_declare(ptr %fpos, !39, !DIExpression(), !59)
  %fn_decl4 = load i64, ptr %fn_decl, align 8, !dbg !60
  %call5 = call i64 @ForeignFnDecl.__field_get_params(i64 %fn_decl4), !dbg !60
  %fparams = alloca i64, align 8, !dbg !60
  store i64 %call5, ptr %fparams, align 8, !dbg !60
    #dbg_declare(ptr %fparams, !40, !DIExpression(), !61)
  %fn_decl6 = load i64, ptr %fn_decl, align 8, !dbg !62
  %call7 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %fn_decl6), !dbg !62
  %fret = alloca i64, align 8, !dbg !62
  store i64 %call7, ptr %fret, align 8, !dbg !62
    #dbg_declare(ptr %fret, !41, !DIExpression(), !63)
  %self8 = load i64, ptr %self, align 8, !dbg !64
  %xm.ptr = inttoptr i64 %self8 to ptr, !dbg !64
  %fget = call i64 @Checker.__field_get_foreign_fns(ptr %xm.ptr), !dbg !64
  %call9 = call i64 @Map.get(i64 %fget, i64 %call), !dbg !64
  %dup_foreign = alloca i64, align 8, !dbg !64
  store i64 %call9, ptr %dup_foreign, align 8, !dbg !64
    #dbg_declare(ptr %dup_foreign, !42, !DIExpression(), !65)
  %match.res = alloca i64, align 8, !dbg !64
  store i64 0, ptr %match.res, align 8, !dbg !64
  %tag = and i64 %call9, 255, !dbg !64
  %tag.val = call i64 @Option.Some(), !dbg !64
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !64
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !64

match.end:                                        ; preds = %match.arm16, %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !66
  %self19 = load i64, ptr %self, align 8, !dbg !67
  %xm.ptr20 = inttoptr i64 %self19 to ptr, !dbg !67
  %fget21 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr20), !dbg !67
  %call22 = call i64 @Map.get(i64 %fget21, i64 %call), !dbg !67
  %dup_fn = alloca i64, align 8, !dbg !67
  store i64 %call22, ptr %dup_fn, align 8, !dbg !67
    #dbg_declare(ptr %dup_fn, !43, !DIExpression(), !68)
  %match.res23 = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res23, align 8, !dbg !67
  %tag24 = and i64 %call22, 255, !dbg !67
  %tag.val27 = call i64 @Option.Some(), !dbg !67
  %match.cmp28 = icmp eq i64 %tag24, %tag.val27, !dbg !67
  br i1 %match.cmp28, label %match.arm26, label %match.next29, !dbg !67

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call9, 8, !dbg !64
  %self10 = load i64, ptr %self, align 8, !dbg !64
  %a.ptr = inttoptr i64 %call to ptr, !dbg !64
  %call11 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !64
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !64
  %a.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !64
  %call13 = call ptr @__vela_string_concat(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !64
  %call15 = call i64 @Checker.error(i64 %self10, i64 %call3, i64 %r.nat14), !dbg !64
  ret void, !dbg !66

match.next:                                       ; preds = %entry
  %tag.val17 = call i64 @Option.None(), !dbg !66
  %match.cmp18 = icmp eq i64 %tag, %tag.val17, !dbg !66
  br i1 %match.cmp18, label %match.arm16, label %match.end, !dbg !66

match.arm16:                                      ; preds = %match.next
  br label %match.end, !dbg !66

match.end25:                                      ; preds = %match.arm39, %match.next29
  %match.val42 = load i64, ptr %match.res23, align 8, !dbg !69
  %ffi_fn = alloca i64, align 8, !dbg !70
  %cc43 = load i64, ptr %cc, align 8, !dbg !70
  %call44 = call i64 @new_ffi_func(i64 %call, i64 %cc43), !dbg !70
  store i64 %call44, ptr %ffi_fn, align 8, !dbg !70
    #dbg_declare(ptr %ffi_fn, !44, !DIExpression(), !71)
  %param_types = alloca i64, align 8, !dbg !72
  %call45 = call i64 @List.new(), !dbg !72
  store i64 %call45, ptr %param_types, align 8, !dbg !72
    #dbg_declare(ptr %param_types, !45, !DIExpression(), !73)
  %call46 = call i64 @List.len(i64 %call5), !dbg !74
  %pcount = alloca i64, align 8, !dbg !74
  store i64 %call46, ptr %pcount, align 8, !dbg !74
    #dbg_declare(ptr %pcount, !46, !DIExpression(), !75)
  %pi = alloca i64, align 8, !dbg !76
  store i64 0, ptr %pi, align 8, !dbg !76
    #dbg_declare(ptr %pi, !47, !DIExpression(), !77)
  br label %while.cond, !dbg !78

match.arm26:                                      ; preds = %match.end
  %payload30 = ashr i64 %call22, 8, !dbg !67
  %self31 = load i64, ptr %self, align 8, !dbg !67
  %a.ptr32 = inttoptr i64 %call to ptr, !dbg !67
  %call33 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr32), !dbg !67
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !67
  %a.ptr35 = inttoptr i64 %r.nat34 to ptr, !dbg !67
  %call36 = call ptr @__vela_string_concat(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !67
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !67
  %call38 = call i64 @Checker.error(i64 %self31, i64 %call3, i64 %r.nat37), !dbg !67
  ret void, !dbg !69

match.next29:                                     ; preds = %match.end
  %tag.val40 = call i64 @Option.None(), !dbg !69
  %match.cmp41 = icmp eq i64 %tag24, %tag.val40, !dbg !69
  br i1 %match.cmp41, label %match.arm39, label %match.end25, !dbg !69

match.arm39:                                      ; preds = %match.next29
  br label %match.end25, !dbg !69

while.cond:                                       ; preds = %while.body, %match.end25
  %pi47 = load i64, ptr %pi, align 8, !dbg !78
  %lt = icmp slt i64 %pi47, %call46, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %pi48 = load i64, ptr %pi, align 8, !dbg !79
  %idx = call i64 @List.__index(i64 %call5, i64 %pi48), !dbg !79
  %p = alloca i64, align 8, !dbg !79
  store i64 %idx, ptr %p, align 8, !dbg !79
    #dbg_declare(ptr %p, !48, !DIExpression(), !80)
  %call49 = call i64 @Param.__field_get_name(i64 %idx), !dbg !81
  %pname = alloca i64, align 8, !dbg !81
  store i64 %call49, ptr %pname, align 8, !dbg !81
    #dbg_declare(ptr %pname, !49, !DIExpression(), !82)
  %call50 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !83
  %pte = alloca i64, align 8, !dbg !83
  store i64 %call50, ptr %pte, align 8, !dbg !83
    #dbg_declare(ptr %pte, !50, !DIExpression(), !84)
  %self51 = load i64, ptr %self, align 8, !dbg !85
  %call52 = call i64 @Checker.resolve_type(i64 %self51, i64 %call50), !dbg !85
  %ptype = alloca i64, align 8, !dbg !85
  store i64 %call52, ptr %ptype, align 8, !dbg !85
    #dbg_declare(ptr %ptype, !51, !DIExpression(), !86)
  %self53 = load i64, ptr %self, align 8, !dbg !87
  %a.ptr54 = inttoptr i64 %self53 to ptr, !dbg !87
  %a.ptr55 = inttoptr i64 %call50 to ptr, !dbg !87
  %call56 = call i1 @Checker.raw_ptr_is_const(ptr %a.ptr54, ptr %a.ptr55), !dbg !87
  %p.nat = zext i1 %call56 to i64, !dbg !87
  %pconst = alloca i64, align 8, !dbg !87
  store i64 %p.nat, ptr %pconst, align 8, !dbg !87
    #dbg_declare(ptr %pconst, !52, !DIExpression(), !88)
  %ffi_fn57 = load i64, ptr %ffi_fn, align 8, !dbg !87
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !87
  store i64 %call49, ptr %field, align 8, !dbg !87
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !87
  store i64 %call52, ptr %field58, align 8, !dbg !87
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !87
  store i64 %p.nat, ptr %field59, align 8, !dbg !87
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !87
  %call60 = call i64 @ffi_func_add_param(i64 %ffi_fn57, i64 %struct.i64), !dbg !87
  %param_types61 = load i64, ptr %param_types, align 8, !dbg !87
  %call62 = call i64 @List.push(i64 %param_types61, i64 %call52), !dbg !87
  %pi63 = load i64, ptr %pi, align 8, !dbg !89
  %add = add i64 %pi63, 1, !dbg !89
  store i64 %add, ptr %pi, align 8, !dbg !89
  br label %while.cond, !dbg !89

while.end:                                        ; preds = %while.cond
  %ret = alloca i64, align 8, !dbg !90
  %call64 = call i64 @mk_void(), !dbg !90
  store i64 %call64, ptr %ret, align 8, !dbg !90
    #dbg_declare(ptr %ret, !53, !DIExpression(), !91)
  %match.res65 = alloca i64, align 8, !dbg !90
  store i64 0, ptr %match.res65, align 8, !dbg !90
  %tag66 = and i64 %call7, 255, !dbg !90
  %tag.val69 = call i64 @Option.Some(), !dbg !90
  %match.cmp70 = icmp eq i64 %tag66, %tag.val69, !dbg !90
  br i1 %match.cmp70, label %match.arm68, label %match.next71, !dbg !90

match.end67:                                      ; preds = %match.arm75, %match.next71, %match.arm68
  %match.val78 = load i64, ptr %match.res65, align 8, !dbg !92
  %ffi_fn2 = alloca i64, align 8, !dbg !93
  %struct79 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %ffi_fn80 = load i64, ptr %ffi_fn, align 8, !dbg !93
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 0, !dbg !93
  store i64 %ffi_fn80, ptr %field81, align 8, !dbg !93
  %ffi_fn82 = load i64, ptr %ffi_fn, align 8, !dbg !93
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 1, !dbg !93
  store i64 %ffi_fn82, ptr %field83, align 8, !dbg !93
  %ffi_fn84 = load i64, ptr %ffi_fn, align 8, !dbg !93
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 2, !dbg !93
  store i64 %ffi_fn84, ptr %field85, align 8, !dbg !93
  %ret86 = load i64, ptr %ret, align 8, !dbg !93
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 3, !dbg !93
  store i64 %ret86, ptr %field87, align 8, !dbg !93
  %ffi_fn88 = load i64, ptr %ffi_fn, align 8, !dbg !93
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 4, !dbg !93
  store i64 %ffi_fn88, ptr %field89, align 8, !dbg !93
  %ffi_fn90 = load i64, ptr %ffi_fn, align 8, !dbg !93
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 5, !dbg !93
  store i64 %ffi_fn90, ptr %field91, align 8, !dbg !93
  %struct.i6492 = ptrtoint ptr %struct79 to i64, !dbg !93
  store i64 %struct.i6492, ptr %ffi_fn2, align 8, !dbg !93
    #dbg_declare(ptr %ffi_fn2, !54, !DIExpression(), !94)
  %struct93 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct93, i32 0, i32 0, !dbg !95
  store i64 %call, ptr %field94, align 8, !dbg !95
  %param_types95 = load i64, ptr %param_types, align 8, !dbg !95
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct93, i32 0, i32 1, !dbg !95
  store i64 %param_types95, ptr %field96, align 8, !dbg !95
  %ret97 = load i64, ptr %ret, align 8, !dbg !95
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct93, i32 0, i32 2, !dbg !95
  store i64 %ret97, ptr %field98, align 8, !dbg !95
  %call99 = call i64 @List.new(), !dbg !95
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct93, i32 0, i32 3, !dbg !95
  store i64 %call99, ptr %field100, align 8, !dbg !95
  %call101 = call i64 @List.new(), !dbg !95
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct93, i32 0, i32 4, !dbg !95
  store i64 %call101, ptr %field102, align 8, !dbg !95
  %struct.i64103 = ptrtoint ptr %struct93 to i64, !dbg !95
  %func_info = alloca i64, align 8, !dbg !95
  store i64 %struct.i64103, ptr %func_info, align 8, !dbg !95
    #dbg_declare(ptr %func_info, !55, !DIExpression(), !96)
  %self104 = load i64, ptr %self, align 8, !dbg !95
  %xm.ptr105 = inttoptr i64 %self104 to ptr, !dbg !95
  %fget106 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr105), !dbg !95
  %call107 = call i64 @Map.set(i64 %fget106, i64 %call, i64 %struct.i64103), !dbg !95
  %self108 = load i64, ptr %self, align 8, !dbg !95
  %xm.ptr109 = inttoptr i64 %self108 to ptr, !dbg !95
  %fget110 = call i64 @Checker.__field_get_scope(ptr %xm.ptr109), !dbg !95
  %struct111 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %field112 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct111, i32 0, i32 0, !dbg !95
  store i64 %call, ptr %field112, align 8, !dbg !95
  %enum.ptr = call ptr @Type.Func(i64 %struct.i64103), !dbg !95
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !95
  %field113 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct111, i32 0, i32 1, !dbg !95
  store i64 %enum.i64, ptr %field113, align 8, !dbg !95
  %field114 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct111, i32 0, i32 2, !dbg !95
  store i64 0, ptr %field114, align 8, !dbg !95
  %struct.i64115 = ptrtoint ptr %struct111 to i64, !dbg !95
  %call116 = call i64 @Scope.define(i64 %fget110, i64 %call, i64 %struct.i64115), !dbg !95
  %self117 = load i64, ptr %self, align 8, !dbg !95
  %xm.ptr118 = inttoptr i64 %self117 to ptr, !dbg !95
  %fget119 = call i64 @Checker.__field_get_foreign_fns(ptr %xm.ptr118), !dbg !95
  %call120 = call i64 @Map.set(i64 %fget119, i64 %call, i64 1), !dbg !95
  %self121 = load i64, ptr %self, align 8, !dbg !95
  %xm.ptr122 = inttoptr i64 %self121 to ptr, !dbg !95
  %fget123 = call i64 @Checker.__field_get_func_ret_kinds(ptr %xm.ptr122), !dbg !95
  %call124 = call i64 @Map.set(i64 %fget123, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !95
  %module125 = load i64, ptr %module, align 8, !dbg !95
  %ffi_fn2126 = load i64, ptr %ffi_fn2, align 8, !dbg !95
  %call127 = call i64 @foreign_module_add_func(i64 %module125, i64 %ffi_fn2126), !dbg !95
  ret void, !dbg !95

match.arm68:                                      ; preds = %while.end
  %payload72 = ashr i64 %call7, 8, !dbg !90
  %self73 = load i64, ptr %self, align 8, !dbg !92
  %call74 = call i64 @Checker.resolve_type(i64 %self73, i64 %payload72), !dbg !92
  store i64 %call74, ptr %ret, align 8, !dbg !92
  store i64 %call74, ptr %match.res65, align 8, !dbg !92
  br label %match.end67, !dbg !92

match.next71:                                     ; preds = %while.end
  %tag.val76 = call i64 @Option.None(), !dbg !92
  %match.cmp77 = icmp eq i64 %tag66, %tag.val76, !dbg !92
  br i1 %match.cmp77, label %match.arm75, label %match.end67, !dbg !92

match.arm75:                                      ; preds = %match.next71
  br label %match.end67, !dbg !92
}

declare i64 @List.push(i64, i64)

declare i64 @Checker.__field_get_foreign_modules(i64)

declare i64 @ForeignFnDecl.__field_get_name(i64)

declare i64 @ForeignFnDecl.__field_get_pos(i64)

declare i64 @ForeignFnDecl.__field_get_params(i64)

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_foreign_fns(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @Checker.__field_get_funcs(i64)

declare i64 @new_ffi_func(i64, i64)

declare i64 @List.new()

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_type_expr(i64)

declare i64 @Checker.resolve_type(i64, i64)

define i1 @Checker.raw_ptr_is_const(ptr %0, ptr %1) !dbg !97 {
entry:
  %self = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %self, align 8, !dbg !95
  %te = alloca ptr, align 8, !dbg !95
  store ptr %1, ptr %te, align 8, !dbg !95
  %te1 = load ptr, ptr %te, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !95
  %match.res = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res, align 8, !dbg !95
  %is.null = icmp eq i64 %v.i64, 0, !dbg !95
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !95

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !95
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !95
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !95
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !95
  br label %tag.done, !dbg !95

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !95
  br label %tag.done, !dbg !95

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !95
  %ctor.ptr = call ptr @TypeExpr.RawPtr(), !dbg !95
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !95
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !95
  %ctag = zext i8 %ctag.i8 to i64, !dbg !95
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !95
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !95

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !100
  %r.i1 = trunc i64 %match.val to i1, !dbg !100
  ret i1 %r.i1, !dbg !100

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !95
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !95
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !95
  %call = call i64 @RawPtrTypeExpr.__field_get_mutable(i64 %payload), !dbg !101
  %is_mut = alloca i64, align 8, !dbg !101
  store i64 %call, ptr %is_mut, align 8, !dbg !101
    #dbg_declare(ptr %is_mut, !99, !DIExpression(), !102)
  %cond = trunc i64 %call to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !103

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !104

else:                                             ; preds = %match.arm
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  ret i1 true, !dbg !103

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !100
}

declare i64 @ffi_func_add_param(i64, i64)

declare noalias ptr @malloc(i32)

declare i64 @mk_void()

declare i64 @Map.set(i64, i64, i64)

declare i64 @Scope.define(i64, i64, i64)

declare i64 @Checker.__field_get_scope(i64)

declare i64 @Type.Func(i64)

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
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15}
!6 = !DILocalVariable(name: "pos", scope: !2, file: !1, line: 29, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "abi", scope: !2, file: !1, line: 30, type: !7)
!9 = !DILocalVariable(name: "link_lib", scope: !2, file: !1, line: 31, type: !7)
!10 = !DILocalVariable(name: "funcs", scope: !2, file: !1, line: 32, type: !7)
!11 = !DILocalVariable(name: "module", scope: !2, file: !1, line: 42, type: !7)
!12 = !DILocalVariable(name: "cc", scope: !2, file: !1, line: 43, type: !7)
!13 = !DILocalVariable(name: "fcount", scope: !2, file: !1, line: 45, type: !7)
!14 = !DILocalVariable(name: "fi", scope: !2, file: !1, line: 46, type: !7)
!15 = !DILocalVariable(name: "fn_decl", scope: !2, file: !1, line: 48, type: !7)
!16 = !DILocation(line: 29, column: 9, scope: !2)
!17 = !DILocation(line: 29, scope: !2)
!18 = !DILocation(line: 30, column: 9, scope: !2)
!19 = !DILocation(line: 30, scope: !2)
!20 = !DILocation(line: 31, column: 9, scope: !2)
!21 = !DILocation(line: 31, scope: !2)
!22 = !DILocation(line: 32, column: 9, scope: !2)
!23 = !DILocation(line: 32, scope: !2)
!24 = !DILocation(line: 42, column: 9, scope: !2)
!25 = !DILocation(line: 42, scope: !2)
!26 = !DILocation(line: 43, column: 9, scope: !2)
!27 = !DILocation(line: 43, scope: !2)
!28 = !DILocation(line: 45, column: 9, scope: !2)
!29 = !DILocation(line: 45, scope: !2)
!30 = !DILocation(line: 46, column: 9, scope: !2)
!31 = !DILocation(line: 46, scope: !2)
!32 = !DILocation(line: 47, column: 9, scope: !2)
!33 = !DILocation(line: 48, column: 13, scope: !2)
!34 = !DILocation(line: 48, scope: !2)
!35 = !DILocation(line: 50, column: 16, scope: !2)
!36 = distinct !DISubprogram(name: "Checker.register_foreign_fn", linkageName: "Checker.register_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55}
!38 = !DILocalVariable(name: "fname", scope: !36, file: !1, line: 58, type: !7)
!39 = !DILocalVariable(name: "fpos", scope: !36, file: !1, line: 59, type: !7)
!40 = !DILocalVariable(name: "fparams", scope: !36, file: !1, line: 60, type: !7)
!41 = !DILocalVariable(name: "fret", scope: !36, file: !1, line: 61, type: !7)
!42 = !DILocalVariable(name: "dup_foreign", scope: !36, file: !1, line: 64, type: !7)
!43 = !DILocalVariable(name: "dup_fn", scope: !36, file: !1, line: 74, type: !7)
!44 = !DILocalVariable(name: "ffi_fn", scope: !36, file: !1, line: 85, type: !7)
!45 = !DILocalVariable(name: "param_types", scope: !36, file: !1, line: 86, type: !7)
!46 = !DILocalVariable(name: "pcount", scope: !36, file: !1, line: 88, type: !7)
!47 = !DILocalVariable(name: "pi", scope: !36, file: !1, line: 89, type: !7)
!48 = !DILocalVariable(name: "p", scope: !36, file: !1, line: 91, type: !7)
!49 = !DILocalVariable(name: "pname", scope: !36, file: !1, line: 92, type: !7)
!50 = !DILocalVariable(name: "pte", scope: !36, file: !1, line: 93, type: !7)
!51 = !DILocalVariable(name: "ptype", scope: !36, file: !1, line: 94, type: !7)
!52 = !DILocalVariable(name: "pconst", scope: !36, file: !1, line: 95, type: !7)
!53 = !DILocalVariable(name: "ret", scope: !36, file: !1, line: 104, type: !7)
!54 = !DILocalVariable(name: "ffi_fn2", scope: !36, file: !1, line: 113, type: !7)
!55 = !DILocalVariable(name: "func_info", scope: !36, file: !1, line: 123, type: !7)
!56 = !DILocation(line: 58, column: 9, scope: !36)
!57 = !DILocation(line: 58, scope: !36)
!58 = !DILocation(line: 59, column: 9, scope: !36)
!59 = !DILocation(line: 59, scope: !36)
!60 = !DILocation(line: 60, column: 9, scope: !36)
!61 = !DILocation(line: 60, scope: !36)
!62 = !DILocation(line: 61, column: 9, scope: !36)
!63 = !DILocation(line: 61, scope: !36)
!64 = !DILocation(line: 64, column: 9, scope: !36)
!65 = !DILocation(line: 64, scope: !36)
!66 = !DILocation(line: 70, column: 17, scope: !36)
!67 = !DILocation(line: 74, column: 9, scope: !36)
!68 = !DILocation(line: 74, scope: !36)
!69 = !DILocation(line: 80, column: 17, scope: !36)
!70 = !DILocation(line: 85, column: 9, scope: !36)
!71 = !DILocation(line: 85, scope: !36)
!72 = !DILocation(line: 86, column: 9, scope: !36)
!73 = !DILocation(line: 86, scope: !36)
!74 = !DILocation(line: 88, column: 9, scope: !36)
!75 = !DILocation(line: 88, scope: !36)
!76 = !DILocation(line: 89, column: 9, scope: !36)
!77 = !DILocation(line: 89, scope: !36)
!78 = !DILocation(line: 90, column: 9, scope: !36)
!79 = !DILocation(line: 91, column: 13, scope: !36)
!80 = !DILocation(line: 91, scope: !36)
!81 = !DILocation(line: 92, column: 13, scope: !36)
!82 = !DILocation(line: 92, scope: !36)
!83 = !DILocation(line: 93, column: 13, scope: !36)
!84 = !DILocation(line: 93, scope: !36)
!85 = !DILocation(line: 94, column: 13, scope: !36)
!86 = !DILocation(line: 94, scope: !36)
!87 = !DILocation(line: 95, column: 13, scope: !36)
!88 = !DILocation(line: 95, scope: !36)
!89 = !DILocation(line: 100, column: 16, scope: !36)
!90 = !DILocation(line: 104, column: 9, scope: !36)
!91 = !DILocation(line: 104, scope: !36)
!92 = !DILocation(line: 107, column: 21, scope: !36)
!93 = !DILocation(line: 113, column: 9, scope: !36)
!94 = !DILocation(line: 113, scope: !36)
!95 = !DILocation(line: 123, column: 9, scope: !36)
!96 = !DILocation(line: 123, scope: !36)
!97 = distinct !DISubprogram(name: "Checker.raw_ptr_is_const", linkageName: "Checker.raw_ptr_is_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "is_mut", scope: !97, file: !1, line: 145, type: !7)
!100 = !DILocation(line: 149, column: 20, scope: !97)
!101 = !DILocation(line: 145, column: 17, scope: !97)
!102 = !DILocation(line: 145, scope: !97)
!103 = !DILocation(line: 147, column: 17, scope: !97)
!104 = !DILocation(line: 146, column: 29, scope: !97)

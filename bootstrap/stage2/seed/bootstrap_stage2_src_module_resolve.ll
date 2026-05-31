; ModuleID = 'bootstrap/stage2/src/module/resolve.vl'
source_filename = "bootstrap/stage2/src/module/resolve.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"c\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"d\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"e\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"g\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"h\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"j\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"k\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"l\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"m\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"n\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"o\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"p\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"q\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"t\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"u\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"v\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"w\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"y\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"z\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"A\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"B\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"D\00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"E\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"F\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"G\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"H\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"I\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"J\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"K\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"L\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"M\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"N\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"O\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"P\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"Q\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"R\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"S\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"U\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"V\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"W\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"X\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"Y\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"Z\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.71 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.72 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"circular dependency: module '\00" }>
@.vstr.73 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"' imports itself (directly or transitively)\00" }>
@.vstr.74 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.75 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c": unresolved import '\00" }>
@.vstr.76 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>

declare i64 @strlen(i64)

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @byte_at(i64, i64)

define i64 @ModuleEntry.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ModuleEntry.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleEntry.__field_get_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @ModuleEntry.__field_set_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleEntry.__field_get_imports(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %imports = load i64, ptr %f.ptr, align 8
  ret i64 %imports
}

define i64 @ModuleEntry.__field_set_imports(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ResolveResult.__field_get_order(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %order = load i64, ptr %f.ptr, align 8
  ret i64 %order
}

define i64 @ResolveResult.__field_set_order(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ResolveResult.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @ResolveResult.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @module_name_from_path(i64 %0, i64 %1) !dbg !2 {
entry:
  %path = alloca i64, align 8
  store i64 %0, ptr %path, align 8
  %source_root = alloca i64, align 8
  store i64 %1, ptr %source_root, align 8
  %path1 = load i64, ptr %path, align 8, !dbg !18, !tbaa !19
  %call = call i64 @strlen(i64 %path1), !dbg !18
  %path_len = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %path_len, align 8, !dbg !18
    #dbg_declare(ptr %path_len, !6, !DIExpression(), !23)
  %source_root2 = load i64, ptr %source_root, align 8, !dbg !24, !tbaa !19
  %call3 = call i64 @strlen(i64 %source_root2), !dbg !24
  %root_len = alloca i64, align 8, !dbg !24
  store i64 %call3, ptr %root_len, align 8, !dbg !24
    #dbg_declare(ptr %root_len, !8, !DIExpression(), !25)
  %start = alloca i64, align 8, !dbg !26
  store i64 0, ptr %start, align 8, !dbg !26, !tbaa !19
    #dbg_declare(ptr %start, !9, !DIExpression(), !27)
  %gt = icmp sgt i64 %call3, 0, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %and.l = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !26

and.rhs:                                          ; preds = %entry
  %gt4 = icmp sgt i64 %call, %call3, !dbg !26
  %gt.i645 = zext i1 %gt4 to i64, !dbg !26
  %and.r = trunc i64 %gt.i645 to i1, !dbg !26
  br label %and.merge, !dbg !26

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %gt.i645, %and.rhs ], !dbg !26
  %cond = trunc i64 %and to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %and.merge
  %path6 = load i64, ptr %path, align 8, !dbg !26, !tbaa !19
  %source_root7 = load i64, ptr %source_root, align 8, !dbg !26, !tbaa !19
  %call8 = call i64 @str_starts_with(i64 %path6, i64 %source_root7), !dbg !26
  %cond9 = trunc i64 %call8 to i1, !dbg !26
  br i1 %cond9, label %then10, label %else11, !dbg !26

else:                                             ; preds = %and.merge
  br label %merge, !dbg !28

merge:                                            ; preds = %else, %merge12
  %ifval13 = phi i64 [ %ifval, %merge12 ], [ 0, %else ], !dbg !28
  %end = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %end, align 8, !dbg !29, !tbaa !19
    #dbg_declare(ptr %end, !10, !DIExpression(), !30)
  %end14 = load i64, ptr %end, align 8, !dbg !29, !tbaa !19
  %ge = icmp sge i64 %end14, 3, !dbg !29
  %ge.i64 = zext i1 %ge to i64, !dbg !29
  %cond15 = trunc i64 %ge.i64 to i1, !dbg !29
  br i1 %cond15, label %then16, label %else17, !dbg !29

then10:                                           ; preds = %then
  store i64 %call3, ptr %start, align 8, !dbg !28, !tbaa !19
  br label %merge12, !dbg !28

else11:                                           ; preds = %then
  br label %merge12, !dbg !28

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call3, %then10 ], [ 0, %else11 ], !dbg !28
  br label %merge, !dbg !28

then16:                                           ; preds = %merge
  %path19 = load i64, ptr %path, align 8, !dbg !31, !tbaa !19
  %end20 = load i64, ptr %end, align 8, !dbg !31, !tbaa !19
  %sub = sub i64 %end20, 3, !dbg !31
  %call21 = call i64 @byte_at(i64 %path19, i64 %sub), !dbg !31
  %e1 = alloca i64, align 8, !dbg !31
  store i64 %call21, ptr %e1, align 8, !dbg !31
    #dbg_declare(ptr %e1, !11, !DIExpression(), !32)
  %path22 = load i64, ptr %path, align 8, !dbg !33, !tbaa !19
  %end23 = load i64, ptr %end, align 8, !dbg !33, !tbaa !19
  %sub24 = sub i64 %end23, 2, !dbg !33
  %call25 = call i64 @byte_at(i64 %path22, i64 %sub24), !dbg !33
  %e2 = alloca i64, align 8, !dbg !33
  store i64 %call25, ptr %e2, align 8, !dbg !33
    #dbg_declare(ptr %e2, !12, !DIExpression(), !34)
  %path26 = load i64, ptr %path, align 8, !dbg !35, !tbaa !19
  %end27 = load i64, ptr %end, align 8, !dbg !35, !tbaa !19
  %sub28 = sub i64 %end27, 1, !dbg !35
  %call29 = call i64 @byte_at(i64 %path26, i64 %sub28), !dbg !35
  %e3 = alloca i64, align 8, !dbg !35
  store i64 %call29, ptr %e3, align 8, !dbg !35
    #dbg_declare(ptr %e3, !13, !DIExpression(), !36)
  %eq = icmp eq i64 %call21, 46, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %and.l30 = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %and.l30, label %and.rhs31, label %and.merge32, !dbg !35

else17:                                           ; preds = %merge
  br label %merge18, !dbg !37

merge18:                                          ; preds = %else17, %merge47
  %ifval51 = phi i64 [ %ifval50, %merge47 ], [ 0, %else17 ], !dbg !37
  %segments = alloca i64, align 8, !dbg !38
  %call52 = call i64 @List.new(), !dbg !38
  store i64 %call52, ptr %segments, align 8, !dbg !38, !tbaa !19
    #dbg_declare(ptr %segments, !14, !DIExpression(), !39)
  %seg_start = alloca i64, align 8, !dbg !40
  %start53 = load i64, ptr %start, align 8, !dbg !40, !tbaa !19
  store i64 %start53, ptr %seg_start, align 8, !dbg !40, !tbaa !19
    #dbg_declare(ptr %seg_start, !15, !DIExpression(), !41)
  %i = alloca i64, align 8, !dbg !42
  %start54 = load i64, ptr %start, align 8, !dbg !42, !tbaa !19
  store i64 %start54, ptr %i, align 8, !dbg !42, !tbaa !19
    #dbg_declare(ptr %i, !16, !DIExpression(), !43)
  br label %while.cond, !dbg !44

and.rhs31:                                        ; preds = %then16
  %eq33 = icmp eq i64 %call25, 118, !dbg !35
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !35
  %and.r35 = trunc i64 %eq.i6434 to i1, !dbg !35
  br label %and.merge32, !dbg !35

and.merge32:                                      ; preds = %and.rhs31, %then16
  %and36 = phi i64 [ 0, %then16 ], [ %eq.i6434, %and.rhs31 ], !dbg !35
  %and.l37 = trunc i64 %and36 to i1, !dbg !35
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !35

and.rhs38:                                        ; preds = %and.merge32
  %eq40 = icmp eq i64 %call29, 108, !dbg !35
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !35
  %and.r42 = trunc i64 %eq.i6441 to i1, !dbg !35
  br label %and.merge39, !dbg !35

and.merge39:                                      ; preds = %and.rhs38, %and.merge32
  %and43 = phi i64 [ 0, %and.merge32 ], [ %eq.i6441, %and.rhs38 ], !dbg !35
  %cond44 = trunc i64 %and43 to i1, !dbg !35
  br i1 %cond44, label %then45, label %else46, !dbg !35

then45:                                           ; preds = %and.merge39
  %end48 = load i64, ptr %end, align 8, !dbg !37, !tbaa !19
  %sub49 = sub i64 %end48, 3, !dbg !37
  store i64 %sub49, ptr %end, align 8, !dbg !37, !tbaa !19
  br label %merge47, !dbg !37

else46:                                           ; preds = %and.merge39
  br label %merge47, !dbg !37

merge47:                                          ; preds = %else46, %then45
  %ifval50 = phi i64 [ %sub49, %then45 ], [ 0, %else46 ], !dbg !37
  br label %merge18, !dbg !37

while.cond:                                       ; preds = %merge66, %merge18
  %i55 = load i64, ptr %i, align 8, !dbg !44, !tbaa !19
  %end56 = load i64, ptr %end, align 8, !dbg !44, !tbaa !19
  %lt = icmp slt i64 %i55, %end56, !dbg !44
  %lt.i64 = zext i1 %lt to i64, !dbg !44
  %cond57 = trunc i64 %lt.i64 to i1, !dbg !44
  br i1 %cond57, label %while.body, label %while.end, !dbg !44

while.body:                                       ; preds = %while.cond
  %path58 = load i64, ptr %path, align 8, !dbg !44, !tbaa !19
  %i59 = load i64, ptr %i, align 8, !dbg !44, !tbaa !19
  %call60 = call i64 @byte_at(i64 %path58, i64 %i59), !dbg !44
  %eq61 = icmp eq i64 %call60, 47, !dbg !44
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !44
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !44
  br i1 %cond63, label %then64, label %else65, !dbg !44

while.end:                                        ; preds = %while.cond
  %seg_start86 = load i64, ptr %seg_start, align 8, !dbg !45, !tbaa !19
  %end87 = load i64, ptr %end, align 8, !dbg !45, !tbaa !19
  %lt88 = icmp slt i64 %seg_start86, %end87, !dbg !45
  %lt.i6489 = zext i1 %lt88 to i64, !dbg !45
  %cond90 = trunc i64 %lt.i6489 to i1, !dbg !45
  br i1 %cond90, label %then91, label %else92, !dbg !45

then64:                                           ; preds = %while.body
  %i67 = load i64, ptr %i, align 8, !dbg !44, !tbaa !19
  %seg_start68 = load i64, ptr %seg_start, align 8, !dbg !44, !tbaa !19
  %gt69 = icmp sgt i64 %i67, %seg_start68, !dbg !44
  %gt.i6470 = zext i1 %gt69 to i64, !dbg !44
  %cond71 = trunc i64 %gt.i6470 to i1, !dbg !44
  br i1 %cond71, label %then72, label %else73, !dbg !44

else65:                                           ; preds = %while.body
  br label %merge66, !dbg !46

merge66:                                          ; preds = %else65, %merge74
  %ifval83 = phi i64 [ %add, %merge74 ], [ 0, %else65 ], !dbg !46
  %i84 = load i64, ptr %i, align 8, !dbg !45, !tbaa !19
  %add85 = add i64 %i84, 1, !dbg !45
  store i64 %add85, ptr %i, align 8, !dbg !45, !tbaa !19
  br label %while.cond, !dbg !45

then72:                                           ; preds = %then64
  %segments75 = load i64, ptr %segments, align 8, !dbg !44, !tbaa !19
  %path76 = load i64, ptr %path, align 8, !dbg !44, !tbaa !19
  %seg_start77 = load i64, ptr %seg_start, align 8, !dbg !44, !tbaa !19
  %i78 = load i64, ptr %i, align 8, !dbg !44, !tbaa !19
  %call79 = call i64 @substr(i64 %path76, i64 %seg_start77, i64 %i78), !dbg !44
  %call80 = call i64 @List.push(i64 %segments75, i64 %call79), !dbg !44
  br label %merge74, !dbg !44

else73:                                           ; preds = %then64
  br label %merge74, !dbg !44

merge74:                                          ; preds = %else73, %then72
  %ifval81 = phi i64 [ %call80, %then72 ], [ 0, %else73 ], !dbg !44
  %i82 = load i64, ptr %i, align 8, !dbg !46, !tbaa !19
  %add = add i64 %i82, 1, !dbg !46
  store i64 %add, ptr %seg_start, align 8, !dbg !46, !tbaa !19
  br label %merge66, !dbg !46

then91:                                           ; preds = %while.end
  %segments94 = load i64, ptr %segments, align 8, !dbg !45, !tbaa !19
  %path95 = load i64, ptr %path, align 8, !dbg !45, !tbaa !19
  %seg_start96 = load i64, ptr %seg_start, align 8, !dbg !45, !tbaa !19
  %end97 = load i64, ptr %end, align 8, !dbg !45, !tbaa !19
  %call98 = call i64 @substr(i64 %path95, i64 %seg_start96, i64 %end97), !dbg !45
  %call99 = call i64 @List.push(i64 %segments94, i64 %call98), !dbg !45
  br label %merge93, !dbg !45

else92:                                           ; preds = %while.end
  br label %merge93, !dbg !45

merge93:                                          ; preds = %else92, %then91
  %ifval100 = phi i64 [ %call99, %then91 ], [ 0, %else92 ], !dbg !45
  %segments101 = load i64, ptr %segments, align 8, !dbg !47, !tbaa !19
  %call102 = call i64 @List.len(i64 %segments101), !dbg !47
  %seg_count = alloca i64, align 8, !dbg !47
  store i64 %call102, ptr %seg_count, align 8, !dbg !47
    #dbg_declare(ptr %seg_count, !17, !DIExpression(), !48)
  %eq103 = icmp eq i64 %call102, 0, !dbg !47
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !47
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !47
  br i1 %cond105, label %then106, label %else107, !dbg !47

then106:                                          ; preds = %merge93
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !49

else107:                                          ; preds = %merge93
  br label %merge108, !dbg !49

merge108:                                         ; preds = %else107
  %segments109 = load i64, ptr %segments, align 8, !dbg !50, !tbaa !19
  %sub110 = sub i64 %call102, 1, !dbg !50
  %idx = call i64 @List.__index(i64 %segments109, i64 %sub110), !dbg !50
  ret i64 %idx, !dbg !50
}

define i64 @str_starts_with(i64 %0, i64 %1) !dbg !51 {
entry:
  %s = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %s, align 8, !dbg !56
  %prefix = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %prefix, align 8, !dbg !56
  %s1 = load i64, ptr %s, align 8, !dbg !62, !tbaa !19
  %call = call i64 @strlen(i64 %s1), !dbg !62
  %s_len = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %s_len, align 8, !dbg !62
    #dbg_declare(ptr %s_len, !53, !DIExpression(), !63)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !64, !tbaa !19
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !64
  %p_len = alloca i64, align 8, !dbg !64
  store i64 %call3, ptr %p_len, align 8, !dbg !64
    #dbg_declare(ptr %p_len, !54, !DIExpression(), !65)
  %gt = icmp sgt i64 %call3, %call, !dbg !64
  %gt.i64 = zext i1 %gt to i64, !dbg !64
  %cond = trunc i64 %gt.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret i64 0, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !67
  store i64 0, ptr %i, align 8, !dbg !67, !tbaa !19
    #dbg_declare(ptr %i, !55, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !69, !tbaa !19
  %lt = icmp slt i64 %i4, %call3, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond5, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !69, !tbaa !19
  %i7 = load i64, ptr %i, align 8, !dbg !69, !tbaa !19
  %call8 = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !69
  %prefix9 = load i64, ptr %prefix, align 8, !dbg !69, !tbaa !19
  %i10 = load i64, ptr %i, align 8, !dbg !69, !tbaa !19
  %call11 = call i64 @byte_at(i64 %prefix9, i64 %i10), !dbg !69
  %ne = icmp ne i64 %call8, %call11, !dbg !69
  %ne.i64 = zext i1 %ne to i64, !dbg !69
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !69
  br i1 %cond12, label %then13, label %else14, !dbg !69

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !70

then13:                                           ; preds = %while.body
  ret i64 0, !dbg !71

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !71

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 8, !dbg !72, !tbaa !19
  %add = add i64 %i16, 1, !dbg !72
  store i64 %add, ptr %i, align 8, !dbg !72, !tbaa !19
  br label %while.cond, !dbg !72
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @substr(i64 %0, i64 %1, i64 %2) !dbg !73 {
entry:
  %s = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %s, align 8, !dbg !80
  %start = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %start, align 8, !dbg !80
  %end = alloca i64, align 8, !dbg !80
  store i64 %2, ptr %end, align 8, !dbg !80
  %s1 = load i64, ptr %s, align 8, !dbg !85, !tbaa !19
  %call = call i64 @strlen(i64 %s1), !dbg !85
  %total = alloca i64, align 8, !dbg !85
  store i64 %call, ptr %total, align 8, !dbg !85
    #dbg_declare(ptr %total, !75, !DIExpression(), !86)
  %start2 = load i64, ptr %start, align 8, !dbg !85, !tbaa !19
  %ge = icmp sge i64 %start2, %call, !dbg !85
  %ge.i64 = zext i1 %ge to i64, !dbg !85
  %or.l = trunc i64 %ge.i64 to i1, !dbg !85
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !85

or.rhs:                                           ; preds = %entry
  %start3 = load i64, ptr %start, align 8, !dbg !85, !tbaa !19
  %end4 = load i64, ptr %end, align 8, !dbg !85, !tbaa !19
  %ge5 = icmp sge i64 %start3, %end4, !dbg !85
  %ge.i646 = zext i1 %ge5 to i64, !dbg !85
  br label %or.merge, !dbg !85

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i646, %or.rhs ], !dbg !85
  %cond = trunc i64 %or to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !87

else:                                             ; preds = %or.merge
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %actual_end = alloca i64, align 8, !dbg !88
  %end7 = load i64, ptr %end, align 8, !dbg !88, !tbaa !19
  store i64 %end7, ptr %actual_end, align 8, !dbg !88, !tbaa !19
    #dbg_declare(ptr %actual_end, !76, !DIExpression(), !89)
  %actual_end8 = load i64, ptr %actual_end, align 8, !dbg !88, !tbaa !19
  %gt = icmp sgt i64 %actual_end8, %call, !dbg !88
  %gt.i64 = zext i1 %gt to i64, !dbg !88
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !88
  br i1 %cond9, label %then10, label %else11, !dbg !88

then10:                                           ; preds = %merge
  store i64 %call, ptr %actual_end, align 8, !dbg !90, !tbaa !19
  br label %merge12, !dbg !90

else11:                                           ; preds = %merge
  br label %merge12, !dbg !90

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call, %then10 ], [ 0, %else11 ], !dbg !90
  %result = alloca i64, align 8, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !91, !tbaa !19
    #dbg_declare(ptr %result, !77, !DIExpression(), !92)
  %i = alloca i64, align 8, !dbg !93
  %start13 = load i64, ptr %start, align 8, !dbg !93, !tbaa !19
  store i64 %start13, ptr %i, align 8, !dbg !93, !tbaa !19
    #dbg_declare(ptr %i, !78, !DIExpression(), !94)
  br label %while.cond, !dbg !95

while.cond:                                       ; preds = %while.body, %merge12
  %i14 = load i64, ptr %i, align 8, !dbg !95, !tbaa !19
  %actual_end15 = load i64, ptr %actual_end, align 8, !dbg !95, !tbaa !19
  %lt = icmp slt i64 %i14, %actual_end15, !dbg !95
  %lt.i64 = zext i1 %lt to i64, !dbg !95
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !95
  br i1 %cond16, label %while.body, label %while.end, !dbg !95

while.body:                                       ; preds = %while.cond
  %s17 = load i64, ptr %s, align 8, !dbg !96, !tbaa !19
  %i18 = load i64, ptr %i, align 8, !dbg !96, !tbaa !19
  %call19 = call i64 @byte_at(i64 %s17, i64 %i18), !dbg !96
  %c = alloca i64, align 8, !dbg !96
  store i64 %call19, ptr %c, align 8, !dbg !96
    #dbg_declare(ptr %c, !79, !DIExpression(), !97)
  %result20 = load i64, ptr %result, align 8, !dbg !98, !tbaa !19
  %call21 = call i64 @char_to_string(i64 %call19), !dbg !98
  %call22 = call i64 @__vela_string_concat(i64 %result20, i64 %call21), !dbg !98
  store i64 %call22, ptr %result, align 8, !dbg !98, !tbaa !19
  %i23 = load i64, ptr %i, align 8, !dbg !99, !tbaa !19
  %add = add i64 %i23, 1, !dbg !99
  store i64 %add, ptr %i, align 8, !dbg !99, !tbaa !19
  br label %while.cond, !dbg !99

while.end:                                        ; preds = %while.cond
  %result24 = load i64, ptr %result, align 8, !dbg !100, !tbaa !19
  ret i64 %result24, !dbg !100
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @join_segments(i64 %0, i64 %1) !dbg !81 {
entry:
  %segments = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %segments, align 8, !dbg !50
  %count = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %count, align 8, !dbg !50
  %count1 = load i64, ptr %count, align 8, !dbg !50, !tbaa !19
  %eq = icmp eq i64 %count1, 0, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !102
  %segments2 = load i64, ptr %segments, align 8, !dbg !102, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %segments2, i64 0), !dbg !102
  store i64 %tget, ptr %result, align 8, !dbg !102, !tbaa !19
    #dbg_declare(ptr %result, !83, !DIExpression(), !103)
  %i = alloca i64, align 8, !dbg !104
  store i64 1, ptr %i, align 8, !dbg !104, !tbaa !19
    #dbg_declare(ptr %i, !84, !DIExpression(), !105)
  br label %while.cond, !dbg !106

while.cond:                                       ; preds = %while.body, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !106, !tbaa !19
  %count4 = load i64, ptr %count, align 8, !dbg !106, !tbaa !19
  %lt = icmp slt i64 %i3, %count4, !dbg !106
  %lt.i64 = zext i1 %lt to i64, !dbg !106
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !106
  br i1 %cond5, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %result6 = load i64, ptr %result, align 8, !dbg !107, !tbaa !19
  %call = call i64 @__vela_string_concat(i64 %result6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !107
  store i64 %call, ptr %result, align 8, !dbg !107, !tbaa !19
  %result7 = load i64, ptr %result, align 8, !dbg !108, !tbaa !19
  %segments8 = load i64, ptr %segments, align 8, !dbg !108, !tbaa !19
  %i9 = load i64, ptr %i, align 8, !dbg !108, !tbaa !19
  %tget10 = call i64 @__typed_list_get_8(i64 %segments8, i64 %i9), !dbg !108
  %call11 = call i64 @__vela_string_concat(i64 %result7, i64 %tget10), !dbg !108
  store i64 %call11, ptr %result, align 8, !dbg !108, !tbaa !19
  %i12 = load i64, ptr %i, align 8, !dbg !109, !tbaa !19
  %add = add i64 %i12, 1, !dbg !109
  store i64 %add, ptr %i, align 8, !dbg !109, !tbaa !19
  br label %while.cond, !dbg !109

while.end:                                        ; preds = %while.cond
  %result13 = load i64, ptr %result, align 8, !dbg !80, !tbaa !19
  ret i64 %result13, !dbg !80
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @char_to_string(i64 %0) !dbg !57 {
entry:
  %c = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %c, align 8, !dbg !100
  %c1 = load i64, ptr %c, align 8, !dbg !100, !tbaa !19
  %eq = icmp eq i64 %c1, 47, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %c2 = load i64, ptr %c, align 8, !dbg !110, !tbaa !19
  %eq3 = icmp eq i64 %c2, 46, !dbg !110
  %eq.i644 = zext i1 %eq3 to i64, !dbg !110
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !110
  br i1 %cond5, label %then6, label %else7, !dbg !110

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !111

else7:                                            ; preds = %merge
  br label %merge8, !dbg !111

merge8:                                           ; preds = %else7
  %c9 = load i64, ptr %c, align 8, !dbg !111, !tbaa !19
  %eq10 = icmp eq i64 %c9, 95, !dbg !111
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !111
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !111
  br i1 %cond12, label %then13, label %else14, !dbg !111

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !112

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !112

merge15:                                          ; preds = %else14
  %c16 = load i64, ptr %c, align 8, !dbg !112, !tbaa !19
  %ge = icmp sge i64 %c16, 97, !dbg !112
  %ge.i64 = zext i1 %ge to i64, !dbg !112
  %and.l = trunc i64 %ge.i64 to i1, !dbg !112
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !112

and.rhs:                                          ; preds = %merge15
  %c17 = load i64, ptr %c, align 8, !dbg !112, !tbaa !19
  %le = icmp sle i64 %c17, 122, !dbg !112
  %le.i64 = zext i1 %le to i64, !dbg !112
  %and.r = trunc i64 %le.i64 to i1, !dbg !112
  br label %and.merge, !dbg !112

and.merge:                                        ; preds = %and.rhs, %merge15
  %and = phi i64 [ 0, %merge15 ], [ %le.i64, %and.rhs ], !dbg !112
  %cond18 = trunc i64 %and to i1, !dbg !112
  br i1 %cond18, label %then19, label %else20, !dbg !112

then19:                                           ; preds = %and.merge
  %c22 = load i64, ptr %c, align 8, !dbg !113, !tbaa !19
  %sub = sub i64 %c22, 97, !dbg !113
  %idx = alloca i64, align 8, !dbg !113
  store i64 %sub, ptr %idx, align 8, !dbg !113
    #dbg_declare(ptr %idx, !59, !DIExpression(), !114)
  %eq23 = icmp eq i64 %sub, 0, !dbg !113
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !113
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !113
  br i1 %cond25, label %then26, label %else27, !dbg !113

else20:                                           ; preds = %and.merge
  br label %merge21, !dbg !115

merge21:                                          ; preds = %else20, %merge178
  %ifval = phi i64 [ 0, %merge178 ], [ 0, %else20 ], !dbg !115
  %c179 = load i64, ptr %c, align 8, !dbg !115, !tbaa !19
  %ge180 = icmp sge i64 %c179, 65, !dbg !115
  %ge.i64181 = zext i1 %ge180 to i64, !dbg !115
  %and.l182 = trunc i64 %ge.i64181 to i1, !dbg !115
  br i1 %and.l182, label %and.rhs183, label %and.merge184, !dbg !115

then26:                                           ; preds = %then19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !116

else27:                                           ; preds = %then19
  br label %merge28, !dbg !116

merge28:                                          ; preds = %else27
  %eq29 = icmp eq i64 %sub, 1, !dbg !116
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !116
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !116
  br i1 %cond31, label %then32, label %else33, !dbg !116

then32:                                           ; preds = %merge28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !117

else33:                                           ; preds = %merge28
  br label %merge34, !dbg !117

merge34:                                          ; preds = %else33
  %eq35 = icmp eq i64 %sub, 2, !dbg !117
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !117
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !117
  br i1 %cond37, label %then38, label %else39, !dbg !117

then38:                                           ; preds = %merge34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !118

else39:                                           ; preds = %merge34
  br label %merge40, !dbg !118

merge40:                                          ; preds = %else39
  %eq41 = icmp eq i64 %sub, 3, !dbg !118
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !118
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !118
  br i1 %cond43, label %then44, label %else45, !dbg !118

then44:                                           ; preds = %merge40
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !119

else45:                                           ; preds = %merge40
  br label %merge46, !dbg !119

merge46:                                          ; preds = %else45
  %eq47 = icmp eq i64 %sub, 4, !dbg !119
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !119
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !119
  br i1 %cond49, label %then50, label %else51, !dbg !119

then50:                                           ; preds = %merge46
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !120

else51:                                           ; preds = %merge46
  br label %merge52, !dbg !120

merge52:                                          ; preds = %else51
  %eq53 = icmp eq i64 %sub, 5, !dbg !120
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !120
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !120
  br i1 %cond55, label %then56, label %else57, !dbg !120

then56:                                           ; preds = %merge52
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !121

else57:                                           ; preds = %merge52
  br label %merge58, !dbg !121

merge58:                                          ; preds = %else57
  %eq59 = icmp eq i64 %sub, 6, !dbg !121
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !121
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !121
  br i1 %cond61, label %then62, label %else63, !dbg !121

then62:                                           ; preds = %merge58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !122

else63:                                           ; preds = %merge58
  br label %merge64, !dbg !122

merge64:                                          ; preds = %else63
  %eq65 = icmp eq i64 %sub, 7, !dbg !122
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !122
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !122
  br i1 %cond67, label %then68, label %else69, !dbg !122

then68:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !123

else69:                                           ; preds = %merge64
  br label %merge70, !dbg !123

merge70:                                          ; preds = %else69
  %eq71 = icmp eq i64 %sub, 8, !dbg !123
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !123
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !123
  br i1 %cond73, label %then74, label %else75, !dbg !123

then74:                                           ; preds = %merge70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !124

else75:                                           ; preds = %merge70
  br label %merge76, !dbg !124

merge76:                                          ; preds = %else75
  %eq77 = icmp eq i64 %sub, 9, !dbg !124
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !124
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !124
  br i1 %cond79, label %then80, label %else81, !dbg !124

then80:                                           ; preds = %merge76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !125

else81:                                           ; preds = %merge76
  br label %merge82, !dbg !125

merge82:                                          ; preds = %else81
  %eq83 = icmp eq i64 %sub, 10, !dbg !125
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !125
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !125
  br i1 %cond85, label %then86, label %else87, !dbg !125

then86:                                           ; preds = %merge82
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !126

else87:                                           ; preds = %merge82
  br label %merge88, !dbg !126

merge88:                                          ; preds = %else87
  %eq89 = icmp eq i64 %sub, 11, !dbg !126
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !126
  %cond91 = trunc i64 %eq.i6490 to i1, !dbg !126
  br i1 %cond91, label %then92, label %else93, !dbg !126

then92:                                           ; preds = %merge88
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !127

else93:                                           ; preds = %merge88
  br label %merge94, !dbg !127

merge94:                                          ; preds = %else93
  %eq95 = icmp eq i64 %sub, 12, !dbg !127
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !127
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !127
  br i1 %cond97, label %then98, label %else99, !dbg !127

then98:                                           ; preds = %merge94
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !128

else99:                                           ; preds = %merge94
  br label %merge100, !dbg !128

merge100:                                         ; preds = %else99
  %eq101 = icmp eq i64 %sub, 13, !dbg !128
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !128
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !128
  br i1 %cond103, label %then104, label %else105, !dbg !128

then104:                                          ; preds = %merge100
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !129

else105:                                          ; preds = %merge100
  br label %merge106, !dbg !129

merge106:                                         ; preds = %else105
  %eq107 = icmp eq i64 %sub, 14, !dbg !129
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !129
  %cond109 = trunc i64 %eq.i64108 to i1, !dbg !129
  br i1 %cond109, label %then110, label %else111, !dbg !129

then110:                                          ; preds = %merge106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !130

else111:                                          ; preds = %merge106
  br label %merge112, !dbg !130

merge112:                                         ; preds = %else111
  %eq113 = icmp eq i64 %sub, 15, !dbg !130
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !130
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !130
  br i1 %cond115, label %then116, label %else117, !dbg !130

then116:                                          ; preds = %merge112
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !131

else117:                                          ; preds = %merge112
  br label %merge118, !dbg !131

merge118:                                         ; preds = %else117
  %eq119 = icmp eq i64 %sub, 16, !dbg !131
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !131
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !131
  br i1 %cond121, label %then122, label %else123, !dbg !131

then122:                                          ; preds = %merge118
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !132

else123:                                          ; preds = %merge118
  br label %merge124, !dbg !132

merge124:                                         ; preds = %else123
  %eq125 = icmp eq i64 %sub, 17, !dbg !132
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !132
  %cond127 = trunc i64 %eq.i64126 to i1, !dbg !132
  br i1 %cond127, label %then128, label %else129, !dbg !132

then128:                                          ; preds = %merge124
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !133

else129:                                          ; preds = %merge124
  br label %merge130, !dbg !133

merge130:                                         ; preds = %else129
  %eq131 = icmp eq i64 %sub, 18, !dbg !133
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !133
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !133
  br i1 %cond133, label %then134, label %else135, !dbg !133

then134:                                          ; preds = %merge130
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !134

else135:                                          ; preds = %merge130
  br label %merge136, !dbg !134

merge136:                                         ; preds = %else135
  %eq137 = icmp eq i64 %sub, 19, !dbg !134
  %eq.i64138 = zext i1 %eq137 to i64, !dbg !134
  %cond139 = trunc i64 %eq.i64138 to i1, !dbg !134
  br i1 %cond139, label %then140, label %else141, !dbg !134

then140:                                          ; preds = %merge136
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !135

else141:                                          ; preds = %merge136
  br label %merge142, !dbg !135

merge142:                                         ; preds = %else141
  %eq143 = icmp eq i64 %sub, 20, !dbg !135
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !135
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !135
  br i1 %cond145, label %then146, label %else147, !dbg !135

then146:                                          ; preds = %merge142
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !136

else147:                                          ; preds = %merge142
  br label %merge148, !dbg !136

merge148:                                         ; preds = %else147
  %eq149 = icmp eq i64 %sub, 21, !dbg !136
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !136
  %cond151 = trunc i64 %eq.i64150 to i1, !dbg !136
  br i1 %cond151, label %then152, label %else153, !dbg !136

then152:                                          ; preds = %merge148
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !137

else153:                                          ; preds = %merge148
  br label %merge154, !dbg !137

merge154:                                         ; preds = %else153
  %eq155 = icmp eq i64 %sub, 22, !dbg !137
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !137
  %cond157 = trunc i64 %eq.i64156 to i1, !dbg !137
  br i1 %cond157, label %then158, label %else159, !dbg !137

then158:                                          ; preds = %merge154
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !138

else159:                                          ; preds = %merge154
  br label %merge160, !dbg !138

merge160:                                         ; preds = %else159
  %eq161 = icmp eq i64 %sub, 23, !dbg !138
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !138
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !138
  br i1 %cond163, label %then164, label %else165, !dbg !138

then164:                                          ; preds = %merge160
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !139

else165:                                          ; preds = %merge160
  br label %merge166, !dbg !139

merge166:                                         ; preds = %else165
  %eq167 = icmp eq i64 %sub, 24, !dbg !139
  %eq.i64168 = zext i1 %eq167 to i64, !dbg !139
  %cond169 = trunc i64 %eq.i64168 to i1, !dbg !139
  br i1 %cond169, label %then170, label %else171, !dbg !139

then170:                                          ; preds = %merge166
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !140

else171:                                          ; preds = %merge166
  br label %merge172, !dbg !140

merge172:                                         ; preds = %else171
  %eq173 = icmp eq i64 %sub, 25, !dbg !140
  %eq.i64174 = zext i1 %eq173 to i64, !dbg !140
  %cond175 = trunc i64 %eq.i64174 to i1, !dbg !140
  br i1 %cond175, label %then176, label %else177, !dbg !140

then176:                                          ; preds = %merge172
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !115

else177:                                          ; preds = %merge172
  br label %merge178, !dbg !115

merge178:                                         ; preds = %else177
  br label %merge21, !dbg !115

and.rhs183:                                       ; preds = %merge21
  %c185 = load i64, ptr %c, align 8, !dbg !115, !tbaa !19
  %le186 = icmp sle i64 %c185, 90, !dbg !115
  %le.i64187 = zext i1 %le186 to i64, !dbg !115
  %and.r188 = trunc i64 %le.i64187 to i1, !dbg !115
  br label %and.merge184, !dbg !115

and.merge184:                                     ; preds = %and.rhs183, %merge21
  %and189 = phi i64 [ 0, %merge21 ], [ %le.i64187, %and.rhs183 ], !dbg !115
  %cond190 = trunc i64 %and189 to i1, !dbg !115
  br i1 %cond190, label %then191, label %else192, !dbg !115

then191:                                          ; preds = %and.merge184
  %c194 = load i64, ptr %c, align 8, !dbg !141, !tbaa !19
  %sub195 = sub i64 %c194, 65, !dbg !141
  %idx196 = alloca i64, align 8, !dbg !141
  store i64 %sub195, ptr %idx196, align 8, !dbg !141
    #dbg_declare(ptr %idx196, !60, !DIExpression(), !142)
  %eq197 = icmp eq i64 %sub195, 0, !dbg !141
  %eq.i64198 = zext i1 %eq197 to i64, !dbg !141
  %cond199 = trunc i64 %eq.i64198 to i1, !dbg !141
  br i1 %cond199, label %then200, label %else201, !dbg !141

else192:                                          ; preds = %and.merge184
  br label %merge193, !dbg !143

merge193:                                         ; preds = %else192, %merge352
  %ifval353 = phi i64 [ 0, %merge352 ], [ 0, %else192 ], !dbg !143
  %c354 = load i64, ptr %c, align 8, !dbg !143, !tbaa !19
  %ge355 = icmp sge i64 %c354, 48, !dbg !143
  %ge.i64356 = zext i1 %ge355 to i64, !dbg !143
  %and.l357 = trunc i64 %ge.i64356 to i1, !dbg !143
  br i1 %and.l357, label %and.rhs358, label %and.merge359, !dbg !143

then200:                                          ; preds = %then191
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !144

else201:                                          ; preds = %then191
  br label %merge202, !dbg !144

merge202:                                         ; preds = %else201
  %eq203 = icmp eq i64 %sub195, 1, !dbg !144
  %eq.i64204 = zext i1 %eq203 to i64, !dbg !144
  %cond205 = trunc i64 %eq.i64204 to i1, !dbg !144
  br i1 %cond205, label %then206, label %else207, !dbg !144

then206:                                          ; preds = %merge202
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !145

else207:                                          ; preds = %merge202
  br label %merge208, !dbg !145

merge208:                                         ; preds = %else207
  %eq209 = icmp eq i64 %sub195, 2, !dbg !145
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !145
  %cond211 = trunc i64 %eq.i64210 to i1, !dbg !145
  br i1 %cond211, label %then212, label %else213, !dbg !145

then212:                                          ; preds = %merge208
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !146

else213:                                          ; preds = %merge208
  br label %merge214, !dbg !146

merge214:                                         ; preds = %else213
  %eq215 = icmp eq i64 %sub195, 3, !dbg !146
  %eq.i64216 = zext i1 %eq215 to i64, !dbg !146
  %cond217 = trunc i64 %eq.i64216 to i1, !dbg !146
  br i1 %cond217, label %then218, label %else219, !dbg !146

then218:                                          ; preds = %merge214
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !147

else219:                                          ; preds = %merge214
  br label %merge220, !dbg !147

merge220:                                         ; preds = %else219
  %eq221 = icmp eq i64 %sub195, 4, !dbg !147
  %eq.i64222 = zext i1 %eq221 to i64, !dbg !147
  %cond223 = trunc i64 %eq.i64222 to i1, !dbg !147
  br i1 %cond223, label %then224, label %else225, !dbg !147

then224:                                          ; preds = %merge220
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !148

else225:                                          ; preds = %merge220
  br label %merge226, !dbg !148

merge226:                                         ; preds = %else225
  %eq227 = icmp eq i64 %sub195, 5, !dbg !148
  %eq.i64228 = zext i1 %eq227 to i64, !dbg !148
  %cond229 = trunc i64 %eq.i64228 to i1, !dbg !148
  br i1 %cond229, label %then230, label %else231, !dbg !148

then230:                                          ; preds = %merge226
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !149

else231:                                          ; preds = %merge226
  br label %merge232, !dbg !149

merge232:                                         ; preds = %else231
  %eq233 = icmp eq i64 %sub195, 6, !dbg !149
  %eq.i64234 = zext i1 %eq233 to i64, !dbg !149
  %cond235 = trunc i64 %eq.i64234 to i1, !dbg !149
  br i1 %cond235, label %then236, label %else237, !dbg !149

then236:                                          ; preds = %merge232
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !150

else237:                                          ; preds = %merge232
  br label %merge238, !dbg !150

merge238:                                         ; preds = %else237
  %eq239 = icmp eq i64 %sub195, 7, !dbg !150
  %eq.i64240 = zext i1 %eq239 to i64, !dbg !150
  %cond241 = trunc i64 %eq.i64240 to i1, !dbg !150
  br i1 %cond241, label %then242, label %else243, !dbg !150

then242:                                          ; preds = %merge238
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !151

else243:                                          ; preds = %merge238
  br label %merge244, !dbg !151

merge244:                                         ; preds = %else243
  %eq245 = icmp eq i64 %sub195, 8, !dbg !151
  %eq.i64246 = zext i1 %eq245 to i64, !dbg !151
  %cond247 = trunc i64 %eq.i64246 to i1, !dbg !151
  br i1 %cond247, label %then248, label %else249, !dbg !151

then248:                                          ; preds = %merge244
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !152

else249:                                          ; preds = %merge244
  br label %merge250, !dbg !152

merge250:                                         ; preds = %else249
  %eq251 = icmp eq i64 %sub195, 9, !dbg !152
  %eq.i64252 = zext i1 %eq251 to i64, !dbg !152
  %cond253 = trunc i64 %eq.i64252 to i1, !dbg !152
  br i1 %cond253, label %then254, label %else255, !dbg !152

then254:                                          ; preds = %merge250
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !153

else255:                                          ; preds = %merge250
  br label %merge256, !dbg !153

merge256:                                         ; preds = %else255
  %eq257 = icmp eq i64 %sub195, 10, !dbg !153
  %eq.i64258 = zext i1 %eq257 to i64, !dbg !153
  %cond259 = trunc i64 %eq.i64258 to i1, !dbg !153
  br i1 %cond259, label %then260, label %else261, !dbg !153

then260:                                          ; preds = %merge256
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !154

else261:                                          ; preds = %merge256
  br label %merge262, !dbg !154

merge262:                                         ; preds = %else261
  %eq263 = icmp eq i64 %sub195, 11, !dbg !154
  %eq.i64264 = zext i1 %eq263 to i64, !dbg !154
  %cond265 = trunc i64 %eq.i64264 to i1, !dbg !154
  br i1 %cond265, label %then266, label %else267, !dbg !154

then266:                                          ; preds = %merge262
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !155

else267:                                          ; preds = %merge262
  br label %merge268, !dbg !155

merge268:                                         ; preds = %else267
  %eq269 = icmp eq i64 %sub195, 12, !dbg !155
  %eq.i64270 = zext i1 %eq269 to i64, !dbg !155
  %cond271 = trunc i64 %eq.i64270 to i1, !dbg !155
  br i1 %cond271, label %then272, label %else273, !dbg !155

then272:                                          ; preds = %merge268
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !156

else273:                                          ; preds = %merge268
  br label %merge274, !dbg !156

merge274:                                         ; preds = %else273
  %eq275 = icmp eq i64 %sub195, 13, !dbg !156
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !156
  %cond277 = trunc i64 %eq.i64276 to i1, !dbg !156
  br i1 %cond277, label %then278, label %else279, !dbg !156

then278:                                          ; preds = %merge274
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !157

else279:                                          ; preds = %merge274
  br label %merge280, !dbg !157

merge280:                                         ; preds = %else279
  %eq281 = icmp eq i64 %sub195, 14, !dbg !157
  %eq.i64282 = zext i1 %eq281 to i64, !dbg !157
  %cond283 = trunc i64 %eq.i64282 to i1, !dbg !157
  br i1 %cond283, label %then284, label %else285, !dbg !157

then284:                                          ; preds = %merge280
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !158

else285:                                          ; preds = %merge280
  br label %merge286, !dbg !158

merge286:                                         ; preds = %else285
  %eq287 = icmp eq i64 %sub195, 15, !dbg !158
  %eq.i64288 = zext i1 %eq287 to i64, !dbg !158
  %cond289 = trunc i64 %eq.i64288 to i1, !dbg !158
  br i1 %cond289, label %then290, label %else291, !dbg !158

then290:                                          ; preds = %merge286
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !159

else291:                                          ; preds = %merge286
  br label %merge292, !dbg !159

merge292:                                         ; preds = %else291
  %eq293 = icmp eq i64 %sub195, 16, !dbg !159
  %eq.i64294 = zext i1 %eq293 to i64, !dbg !159
  %cond295 = trunc i64 %eq.i64294 to i1, !dbg !159
  br i1 %cond295, label %then296, label %else297, !dbg !159

then296:                                          ; preds = %merge292
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !160

else297:                                          ; preds = %merge292
  br label %merge298, !dbg !160

merge298:                                         ; preds = %else297
  %eq299 = icmp eq i64 %sub195, 17, !dbg !160
  %eq.i64300 = zext i1 %eq299 to i64, !dbg !160
  %cond301 = trunc i64 %eq.i64300 to i1, !dbg !160
  br i1 %cond301, label %then302, label %else303, !dbg !160

then302:                                          ; preds = %merge298
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !161

else303:                                          ; preds = %merge298
  br label %merge304, !dbg !161

merge304:                                         ; preds = %else303
  %eq305 = icmp eq i64 %sub195, 18, !dbg !161
  %eq.i64306 = zext i1 %eq305 to i64, !dbg !161
  %cond307 = trunc i64 %eq.i64306 to i1, !dbg !161
  br i1 %cond307, label %then308, label %else309, !dbg !161

then308:                                          ; preds = %merge304
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !162

else309:                                          ; preds = %merge304
  br label %merge310, !dbg !162

merge310:                                         ; preds = %else309
  %eq311 = icmp eq i64 %sub195, 19, !dbg !162
  %eq.i64312 = zext i1 %eq311 to i64, !dbg !162
  %cond313 = trunc i64 %eq.i64312 to i1, !dbg !162
  br i1 %cond313, label %then314, label %else315, !dbg !162

then314:                                          ; preds = %merge310
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !163

else315:                                          ; preds = %merge310
  br label %merge316, !dbg !163

merge316:                                         ; preds = %else315
  %eq317 = icmp eq i64 %sub195, 20, !dbg !163
  %eq.i64318 = zext i1 %eq317 to i64, !dbg !163
  %cond319 = trunc i64 %eq.i64318 to i1, !dbg !163
  br i1 %cond319, label %then320, label %else321, !dbg !163

then320:                                          ; preds = %merge316
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !164

else321:                                          ; preds = %merge316
  br label %merge322, !dbg !164

merge322:                                         ; preds = %else321
  %eq323 = icmp eq i64 %sub195, 21, !dbg !164
  %eq.i64324 = zext i1 %eq323 to i64, !dbg !164
  %cond325 = trunc i64 %eq.i64324 to i1, !dbg !164
  br i1 %cond325, label %then326, label %else327, !dbg !164

then326:                                          ; preds = %merge322
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !165

else327:                                          ; preds = %merge322
  br label %merge328, !dbg !165

merge328:                                         ; preds = %else327
  %eq329 = icmp eq i64 %sub195, 22, !dbg !165
  %eq.i64330 = zext i1 %eq329 to i64, !dbg !165
  %cond331 = trunc i64 %eq.i64330 to i1, !dbg !165
  br i1 %cond331, label %then332, label %else333, !dbg !165

then332:                                          ; preds = %merge328
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !166

else333:                                          ; preds = %merge328
  br label %merge334, !dbg !166

merge334:                                         ; preds = %else333
  %eq335 = icmp eq i64 %sub195, 23, !dbg !166
  %eq.i64336 = zext i1 %eq335 to i64, !dbg !166
  %cond337 = trunc i64 %eq.i64336 to i1, !dbg !166
  br i1 %cond337, label %then338, label %else339, !dbg !166

then338:                                          ; preds = %merge334
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !167

else339:                                          ; preds = %merge334
  br label %merge340, !dbg !167

merge340:                                         ; preds = %else339
  %eq341 = icmp eq i64 %sub195, 24, !dbg !167
  %eq.i64342 = zext i1 %eq341 to i64, !dbg !167
  %cond343 = trunc i64 %eq.i64342 to i1, !dbg !167
  br i1 %cond343, label %then344, label %else345, !dbg !167

then344:                                          ; preds = %merge340
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !168

else345:                                          ; preds = %merge340
  br label %merge346, !dbg !168

merge346:                                         ; preds = %else345
  %eq347 = icmp eq i64 %sub195, 25, !dbg !168
  %eq.i64348 = zext i1 %eq347 to i64, !dbg !168
  %cond349 = trunc i64 %eq.i64348 to i1, !dbg !168
  br i1 %cond349, label %then350, label %else351, !dbg !168

then350:                                          ; preds = %merge346
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), !dbg !143

else351:                                          ; preds = %merge346
  br label %merge352, !dbg !143

merge352:                                         ; preds = %else351
  br label %merge193, !dbg !143

and.rhs358:                                       ; preds = %merge193
  %c360 = load i64, ptr %c, align 8, !dbg !143, !tbaa !19
  %le361 = icmp sle i64 %c360, 57, !dbg !143
  %le.i64362 = zext i1 %le361 to i64, !dbg !143
  %and.r363 = trunc i64 %le.i64362 to i1, !dbg !143
  br label %and.merge359, !dbg !143

and.merge359:                                     ; preds = %and.rhs358, %merge193
  %and364 = phi i64 [ 0, %merge193 ], [ %le.i64362, %and.rhs358 ], !dbg !143
  %cond365 = trunc i64 %and364 to i1, !dbg !143
  br i1 %cond365, label %then366, label %else367, !dbg !143

then366:                                          ; preds = %and.merge359
  %c369 = load i64, ptr %c, align 8, !dbg !169, !tbaa !19
  %sub370 = sub i64 %c369, 48, !dbg !169
  %idx371 = alloca i64, align 8, !dbg !169
  store i64 %sub370, ptr %idx371, align 8, !dbg !169
    #dbg_declare(ptr %idx371, !61, !DIExpression(), !170)
  %eq372 = icmp eq i64 %sub370, 0, !dbg !169
  %eq.i64373 = zext i1 %eq372 to i64, !dbg !169
  %cond374 = trunc i64 %eq.i64373 to i1, !dbg !169
  br i1 %cond374, label %then375, label %else376, !dbg !169

else367:                                          ; preds = %and.merge359
  br label %merge368, !dbg !171

merge368:                                         ; preds = %else367, %merge431
  %ifval432 = phi i64 [ 0, %merge431 ], [ 0, %else367 ], !dbg !171
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), !dbg !56

then375:                                          ; preds = %then366
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !172

else376:                                          ; preds = %then366
  br label %merge377, !dbg !172

merge377:                                         ; preds = %else376
  %eq378 = icmp eq i64 %sub370, 1, !dbg !172
  %eq.i64379 = zext i1 %eq378 to i64, !dbg !172
  %cond380 = trunc i64 %eq.i64379 to i1, !dbg !172
  br i1 %cond380, label %then381, label %else382, !dbg !172

then381:                                          ; preds = %merge377
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !173

else382:                                          ; preds = %merge377
  br label %merge383, !dbg !173

merge383:                                         ; preds = %else382
  %eq384 = icmp eq i64 %sub370, 2, !dbg !173
  %eq.i64385 = zext i1 %eq384 to i64, !dbg !173
  %cond386 = trunc i64 %eq.i64385 to i1, !dbg !173
  br i1 %cond386, label %then387, label %else388, !dbg !173

then387:                                          ; preds = %merge383
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !174

else388:                                          ; preds = %merge383
  br label %merge389, !dbg !174

merge389:                                         ; preds = %else388
  %eq390 = icmp eq i64 %sub370, 3, !dbg !174
  %eq.i64391 = zext i1 %eq390 to i64, !dbg !174
  %cond392 = trunc i64 %eq.i64391 to i1, !dbg !174
  br i1 %cond392, label %then393, label %else394, !dbg !174

then393:                                          ; preds = %merge389
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), !dbg !175

else394:                                          ; preds = %merge389
  br label %merge395, !dbg !175

merge395:                                         ; preds = %else394
  %eq396 = icmp eq i64 %sub370, 4, !dbg !175
  %eq.i64397 = zext i1 %eq396 to i64, !dbg !175
  %cond398 = trunc i64 %eq.i64397 to i1, !dbg !175
  br i1 %cond398, label %then399, label %else400, !dbg !175

then399:                                          ; preds = %merge395
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !176

else400:                                          ; preds = %merge395
  br label %merge401, !dbg !176

merge401:                                         ; preds = %else400
  %eq402 = icmp eq i64 %sub370, 5, !dbg !176
  %eq.i64403 = zext i1 %eq402 to i64, !dbg !176
  %cond404 = trunc i64 %eq.i64403 to i1, !dbg !176
  br i1 %cond404, label %then405, label %else406, !dbg !176

then405:                                          ; preds = %merge401
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !177

else406:                                          ; preds = %merge401
  br label %merge407, !dbg !177

merge407:                                         ; preds = %else406
  %eq408 = icmp eq i64 %sub370, 6, !dbg !177
  %eq.i64409 = zext i1 %eq408 to i64, !dbg !177
  %cond410 = trunc i64 %eq.i64409 to i1, !dbg !177
  br i1 %cond410, label %then411, label %else412, !dbg !177

then411:                                          ; preds = %merge407
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !178

else412:                                          ; preds = %merge407
  br label %merge413, !dbg !178

merge413:                                         ; preds = %else412
  %eq414 = icmp eq i64 %sub370, 7, !dbg !178
  %eq.i64415 = zext i1 %eq414 to i64, !dbg !178
  %cond416 = trunc i64 %eq.i64415 to i1, !dbg !178
  br i1 %cond416, label %then417, label %else418, !dbg !178

then417:                                          ; preds = %merge413
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !179

else418:                                          ; preds = %merge413
  br label %merge419, !dbg !179

merge419:                                         ; preds = %else418
  %eq420 = icmp eq i64 %sub370, 8, !dbg !179
  %eq.i64421 = zext i1 %eq420 to i64, !dbg !179
  %cond422 = trunc i64 %eq.i64421 to i1, !dbg !179
  br i1 %cond422, label %then423, label %else424, !dbg !179

then423:                                          ; preds = %merge419
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !180

else424:                                          ; preds = %merge419
  br label %merge425, !dbg !180

merge425:                                         ; preds = %else424
  %eq426 = icmp eq i64 %sub370, 9, !dbg !180
  %eq.i64427 = zext i1 %eq426 to i64, !dbg !180
  %cond428 = trunc i64 %eq.i64427 to i1, !dbg !180
  br i1 %cond428, label %then429, label %else430, !dbg !180

then429:                                          ; preds = %merge425
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !171

else430:                                          ; preds = %merge425
  br label %merge431, !dbg !171

merge431:                                         ; preds = %else430
  br label %merge368, !dbg !171
}

define i64 @str_ends_with(i64 %0, i64 %1) !dbg !181 {
entry:
  %s = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %s, align 8, !dbg !70
  %suffix = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %suffix, align 8, !dbg !70
  %s1 = load i64, ptr %s, align 8, !dbg !187, !tbaa !19
  %call = call i64 @strlen(i64 %s1), !dbg !187
  %s_len = alloca i64, align 8, !dbg !187
  store i64 %call, ptr %s_len, align 8, !dbg !187
    #dbg_declare(ptr %s_len, !183, !DIExpression(), !188)
  %suffix2 = load i64, ptr %suffix, align 8, !dbg !189, !tbaa !19
  %call3 = call i64 @strlen(i64 %suffix2), !dbg !189
  %sf_len = alloca i64, align 8, !dbg !189
  store i64 %call3, ptr %sf_len, align 8, !dbg !189
    #dbg_declare(ptr %sf_len, !184, !DIExpression(), !190)
  %gt = icmp sgt i64 %call3, %call, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  ret i64 0, !dbg !191

else:                                             ; preds = %entry
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  %offset = alloca i64, align 8, !dbg !192
  %sub = sub i64 %call, %call3, !dbg !192
  store i64 %sub, ptr %offset, align 8, !dbg !192, !tbaa !19
    #dbg_declare(ptr %offset, !185, !DIExpression(), !193)
  %i = alloca i64, align 8, !dbg !194
  store i64 0, ptr %i, align 8, !dbg !194, !tbaa !19
    #dbg_declare(ptr %i, !186, !DIExpression(), !195)
  br label %while.cond, !dbg !196

while.cond:                                       ; preds = %merge16, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !196, !tbaa !19
  %lt = icmp slt i64 %i4, %call3, !dbg !196
  %lt.i64 = zext i1 %lt to i64, !dbg !196
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !196
  br i1 %cond5, label %while.body, label %while.end, !dbg !196

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !196, !tbaa !19
  %offset7 = load i64, ptr %offset, align 8, !dbg !196, !tbaa !19
  %i8 = load i64, ptr %i, align 8, !dbg !196, !tbaa !19
  %add = add i64 %offset7, %i8, !dbg !196
  %call9 = call i64 @byte_at(i64 %s6, i64 %add), !dbg !196
  %suffix10 = load i64, ptr %suffix, align 8, !dbg !196, !tbaa !19
  %i11 = load i64, ptr %i, align 8, !dbg !196, !tbaa !19
  %call12 = call i64 @byte_at(i64 %suffix10, i64 %i11), !dbg !196
  %ne = icmp ne i64 %call9, %call12, !dbg !196
  %ne.i64 = zext i1 %ne to i64, !dbg !196
  %cond13 = trunc i64 %ne.i64 to i1, !dbg !196
  br i1 %cond13, label %then14, label %else15, !dbg !196

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !197

then14:                                           ; preds = %while.body
  ret i64 0, !dbg !198

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !198

merge16:                                          ; preds = %else15
  %i17 = load i64, ptr %i, align 8, !dbg !199, !tbaa !19
  %add18 = add i64 %i17, 1, !dbg !199
  store i64 %add18, ptr %i, align 8, !dbg !199, !tbaa !19
  br label %while.cond, !dbg !199
}

define i64 @make_module_entry(i64 %0, i64 %1, i64 %2) !dbg !200 {
entry:
  %path = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %path, align 8, !dbg !197
  %imports = alloca i64, align 8, !dbg !197
  store i64 %1, ptr %imports, align 8, !dbg !197
  %source_root = alloca i64, align 8, !dbg !197
  store i64 %2, ptr %source_root, align 8, !dbg !197
  %path1 = load i64, ptr %path, align 8, !dbg !203, !tbaa !19
  %source_root2 = load i64, ptr %source_root, align 8, !dbg !203, !tbaa !19
  %call = call i64 @module_name_from_path(i64 %path1, i64 %source_root2), !dbg !203
  %name = alloca i64, align 8, !dbg !203
  store i64 %call, ptr %name, align 8, !dbg !203
    #dbg_declare(ptr %name, !202, !DIExpression(), !204)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !205
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !205
  store i64 %call, ptr %field, align 8, !dbg !205
  %path3 = load i64, ptr %path, align 8, !dbg !205, !tbaa !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !205
  store i64 %path3, ptr %field4, align 8, !dbg !205
  %imports5 = load i64, ptr %imports, align 8, !dbg !205, !tbaa !19
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !205
  store i64 %imports5, ptr %field6, align 8, !dbg !205
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !205
  ret i64 %struct.i64, !dbg !205
}

declare noalias ptr @malloc(i32)

define i64 @find_module_path(i64 %0, i64 %1) !dbg !206 {
entry:
  %entries = alloca i64, align 8, !dbg !205
  store i64 %0, ptr %entries, align 8, !dbg !205
  %name = alloca i64, align 8, !dbg !205
  store i64 %1, ptr %name, align 8, !dbg !205
  %entries1 = load i64, ptr %entries, align 8, !dbg !210, !tbaa !19
  %tlen = call i64 @__typed_list_len(i64 %entries1), !dbg !210
  %count = alloca i64, align 8, !dbg !210
  store i64 %tlen, ptr %count, align 8, !dbg !210
    #dbg_declare(ptr %count, !208, !DIExpression(), !211)
  %i = alloca i64, align 8, !dbg !212
  store i64 0, ptr %i, align 8, !dbg !212, !tbaa !19
    #dbg_declare(ptr %i, !209, !DIExpression(), !213)
  br label %while.cond, !dbg !214

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !214, !tbaa !19
  %lt = icmp slt i64 %i2, %tlen, !dbg !214
  %lt.i64 = zext i1 %lt to i64, !dbg !214
  %cond = trunc i64 %lt.i64 to i1, !dbg !214
  br i1 %cond, label %while.body, label %while.end, !dbg !214

while.body:                                       ; preds = %while.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !214, !tbaa !19
  %i4 = load i64, ptr %i, align 8, !dbg !214, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %entries3, i64 %i4), !dbg !214
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !214
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !214
  %name5 = load i64, ptr %field, align 8, !dbg !214
  %name6 = load i64, ptr %name, align 8, !dbg !214, !tbaa !19
  %call = call i64 @str_eq(i64 %name5, i64 %name6), !dbg !214
  %cond7 = trunc i64 %call to i1, !dbg !214
  br i1 %cond7, label %then, label %else, !dbg !214

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !215

then:                                             ; preds = %while.body
  %entries8 = load i64, ptr %entries, align 8, !dbg !216, !tbaa !19
  %i9 = load i64, ptr %i, align 8, !dbg !216, !tbaa !19
  %tget10 = call i64 @__typed_list_get_8(i64 %entries8, i64 %i9), !dbg !216
  %s.ptr11 = inttoptr i64 %tget10 to ptr, !dbg !216
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !216
  %path = load i64, ptr %field12, align 8, !dbg !216
  ret i64 %path, !dbg !216

else:                                             ; preds = %while.body
  br label %merge, !dbg !216

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !217, !tbaa !19
  %add = add i64 %i13, 1, !dbg !217
  store i64 %add, ptr %i, align 8, !dbg !217, !tbaa !19
  br label %while.cond, !dbg !217
}

declare i64 @__typed_list_len(i64)

declare i64 @str_eq(i64, i64)

define i64 @topo_sort(i64 %0) !dbg !218 {
entry:
  %entries = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %entries, align 8, !dbg !215
  %entries1 = load i64, ptr %entries, align 8, !dbg !225, !tbaa !19
  %tlen = call i64 @__typed_list_len(i64 %entries1), !dbg !225
  %count = alloca i64, align 8, !dbg !225
  store i64 %tlen, ptr %count, align 8, !dbg !225
    #dbg_declare(ptr %count, !220, !DIExpression(), !226)
  %order = alloca i64, align 8, !dbg !227
  %call = call i64 @List.new(), !dbg !227
  store i64 %call, ptr %order, align 8, !dbg !227, !tbaa !19
    #dbg_declare(ptr %order, !221, !DIExpression(), !228)
  %errors = alloca i64, align 8, !dbg !229
  %call2 = call i64 @List.new(), !dbg !229
  store i64 %call2, ptr %errors, align 8, !dbg !229, !tbaa !19
    #dbg_declare(ptr %errors, !222, !DIExpression(), !230)
  %visited = alloca i64, align 8, !dbg !231
  %call3 = call i64 @List.new(), !dbg !231
  store i64 %call3, ptr %visited, align 8, !dbg !231, !tbaa !19
    #dbg_declare(ptr %visited, !223, !DIExpression(), !232)
  %i = alloca i64, align 8, !dbg !233
  store i64 0, ptr %i, align 8, !dbg !233, !tbaa !19
    #dbg_declare(ptr %i, !224, !DIExpression(), !234)
  br label %while.cond, !dbg !235

while.cond:                                       ; preds = %while.body, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !235, !tbaa !19
  %lt = icmp slt i64 %i4, %tlen, !dbg !235
  %lt.i64 = zext i1 %lt to i64, !dbg !235
  %cond = trunc i64 %lt.i64 to i1, !dbg !235
  br i1 %cond, label %while.body, label %while.end, !dbg !235

while.body:                                       ; preds = %while.cond
  %visited5 = load i64, ptr %visited, align 8, !dbg !235, !tbaa !19
  %call6 = call i64 @List.push(i64 %visited5, i64 0), !dbg !235
  %i7 = load i64, ptr %i, align 8, !dbg !236, !tbaa !19
  %add = add i64 %i7, 1, !dbg !236
  store i64 %add, ptr %i, align 8, !dbg !236, !tbaa !19
  br label %while.cond, !dbg !236

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !237, !tbaa !19
  br label %while.cond8, !dbg !238

while.cond8:                                      ; preds = %merge, %while.end
  %i11 = load i64, ptr %i, align 8, !dbg !238, !tbaa !19
  %lt12 = icmp slt i64 %i11, %tlen, !dbg !238
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !238
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !238
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !238

while.body9:                                      ; preds = %while.cond8
  %visited15 = load i64, ptr %visited, align 8, !dbg !238, !tbaa !19
  %i16 = load i64, ptr %i, align 8, !dbg !238, !tbaa !19
  %idx = call i64 @List.__index(i64 %visited15, i64 %i16), !dbg !238
  %eq = icmp eq i64 %idx, 0, !dbg !238
  %eq.i64 = zext i1 %eq to i64, !dbg !238
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !238
  br i1 %cond17, label %then, label %else, !dbg !238

while.end10:                                      ; preds = %while.cond8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !239
  %order28 = load i64, ptr %order, align 8, !dbg !239, !tbaa !19
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !239
  store i64 %order28, ptr %field, align 8, !dbg !239
  %errors29 = load i64, ptr %errors, align 8, !dbg !239, !tbaa !19
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !239
  store i64 %errors29, ptr %field30, align 8, !dbg !239
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !239
  ret i64 %struct.i64, !dbg !239

then:                                             ; preds = %while.body9
  %entries18 = load i64, ptr %entries, align 8, !dbg !238, !tbaa !19
  %i19 = load i64, ptr %i, align 8, !dbg !238, !tbaa !19
  %visited20 = load i64, ptr %visited, align 8, !dbg !238, !tbaa !19
  %ref = load ptr, ptr %visited, align 8, !dbg !238, !tbaa !240
  %order21 = load i64, ptr %order, align 8, !dbg !238, !tbaa !19
  %ref22 = load ptr, ptr %order, align 8, !dbg !238, !tbaa !240
  %errors23 = load i64, ptr %errors, align 8, !dbg !238, !tbaa !19
  %ref24 = load ptr, ptr %errors, align 8, !dbg !238, !tbaa !240
  %call25 = call i64 @topo_visit(i64 %entries18, i64 %i19, ptr %ref, ptr %ref22, ptr %ref24), !dbg !238
  br label %merge, !dbg !238

else:                                             ; preds = %while.body9
  br label %merge, !dbg !238

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call25, %then ], [ 0, %else ], !dbg !238
  %i26 = load i64, ptr %i, align 8, !dbg !242, !tbaa !19
  %add27 = add i64 %i26, 1, !dbg !242
  store i64 %add27, ptr %i, align 8, !dbg !242, !tbaa !19
  br label %while.cond8, !dbg !242
}

define internal i64 @topo_visit(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !243 {
entry:
  %entries = alloca i64, align 8, !dbg !239
  store i64 %0, ptr %entries, align 8, !dbg !239
  %idx = alloca i64, align 8, !dbg !239
  store i64 %1, ptr %idx, align 8, !dbg !239
  %visited = alloca i64, align 8, !dbg !239
  store i64 %2, ptr %visited, align 8, !dbg !239
  %order = alloca i64, align 8, !dbg !239
  store i64 %3, ptr %order, align 8, !dbg !239
  %errors = alloca i64, align 8, !dbg !239
  store i64 %4, ptr %errors, align 8, !dbg !239
  %visited1 = load i64, ptr %visited, align 8, !dbg !239, !tbaa !19
  %idx2 = load i64, ptr %idx, align 8, !dbg !239, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %visited1, i64 %idx2), !dbg !239
  %eq = icmp eq i64 %tget, 2, !dbg !239
  %eq.i64 = zext i1 %eq to i64, !dbg !239
  %cond = trunc i64 %eq.i64 to i1, !dbg !239
  br i1 %cond, label %then, label %else, !dbg !239

then:                                             ; preds = %entry
  ret i64 0, !dbg !251

else:                                             ; preds = %entry
  br label %merge, !dbg !251

merge:                                            ; preds = %else
  %visited3 = load i64, ptr %visited, align 8, !dbg !251, !tbaa !19
  %idx4 = load i64, ptr %idx, align 8, !dbg !251, !tbaa !19
  %tget5 = call i64 @__typed_list_get_8(i64 %visited3, i64 %idx4), !dbg !251
  %eq6 = icmp eq i64 %tget5, 1, !dbg !251
  %eq.i647 = zext i1 %eq6 to i64, !dbg !251
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !251
  br i1 %cond8, label %then9, label %else10, !dbg !251

then9:                                            ; preds = %merge
  %msg = alloca i64, align 8, !dbg !252
  %entries12 = load i64, ptr %entries, align 8, !dbg !252, !tbaa !19
  %idx13 = load i64, ptr %idx, align 8, !dbg !252, !tbaa !19
  %tget14 = call i64 @__typed_list_get_8(i64 %entries12, i64 %idx13), !dbg !252
  %s.ptr = inttoptr i64 %tget14 to ptr, !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !252
  %name = load i64, ptr %field, align 8, !dbg !252
  %call = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 %name), !dbg !252
  store i64 %call, ptr %msg, align 8, !dbg !252, !tbaa !19
    #dbg_declare(ptr %msg, !245, !DIExpression(), !253)
  %msg15 = load i64, ptr %msg, align 8, !dbg !254, !tbaa !19
  %call16 = call i64 @__vela_string_concat(i64 %msg15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !254
  store i64 %call16, ptr %msg, align 8, !dbg !254, !tbaa !19
  %errors17 = load i64, ptr %errors, align 8, !dbg !254, !tbaa !19
  %msg18 = load i64, ptr %msg, align 8, !dbg !254, !tbaa !19
  %5 = call i64 @__typed_list_push_8(i64 %errors17, i64 %msg18), !dbg !254
  ret i64 0, !dbg !255

else10:                                           ; preds = %merge
  br label %merge11, !dbg !255

merge11:                                          ; preds = %else10
  %visited19 = load i64, ptr %visited, align 8, !dbg !256, !tbaa !19
  %idx20 = load i64, ptr %idx, align 8, !dbg !256, !tbaa !19
  %tget21 = call i64 @__typed_list_get_8(i64 %visited19, i64 %idx20), !dbg !256
  %entries22 = load i64, ptr %entries, align 8, !dbg !257, !tbaa !19
  %idx23 = load i64, ptr %idx, align 8, !dbg !257, !tbaa !19
  %tget24 = call i64 @__typed_list_get_8(i64 %entries22, i64 %idx23), !dbg !257
  %s.ptr25 = inttoptr i64 %tget24 to ptr, !dbg !257
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !257
  %imports = load i64, ptr %field26, align 8, !dbg !257
  %imports27 = alloca i64, align 8, !dbg !257
  store i64 %imports, ptr %imports27, align 8, !dbg !257
    #dbg_declare(ptr %imports27, !246, !DIExpression(), !258)
  %call28 = call i64 @List.len(i64 %imports), !dbg !259
  %imp_count = alloca i64, align 8, !dbg !259
  store i64 %call28, ptr %imp_count, align 8, !dbg !259
    #dbg_declare(ptr %imp_count, !247, !DIExpression(), !260)
  %i = alloca i64, align 8, !dbg !261
  store i64 0, ptr %i, align 8, !dbg !261, !tbaa !19
    #dbg_declare(ptr %i, !248, !DIExpression(), !262)
  br label %while.cond, !dbg !263

while.cond:                                       ; preds = %merge41, %merge11
  %i29 = load i64, ptr %i, align 8, !dbg !263, !tbaa !19
  %lt = icmp slt i64 %i29, %call28, !dbg !263
  %lt.i64 = zext i1 %lt to i64, !dbg !263
  %cond30 = trunc i64 %lt.i64 to i1, !dbg !263
  br i1 %cond30, label %while.body, label %while.end, !dbg !263

while.body:                                       ; preds = %while.cond
  %i31 = load i64, ptr %i, align 8, !dbg !264, !tbaa !19
  %idx32 = call i64 @List.__index(i64 %imports, i64 %i31), !dbg !264
  %dep_name = alloca i64, align 8, !dbg !264
  store i64 %idx32, ptr %dep_name, align 8, !dbg !264
    #dbg_declare(ptr %dep_name, !249, !DIExpression(), !265)
  %entries33 = load i64, ptr %entries, align 8, !dbg !266, !tbaa !19
  %call34 = call i64 @find_module_index(i64 %entries33, i64 %idx32), !dbg !266
  %dep_idx = alloca i64, align 8, !dbg !266
  store i64 %call34, ptr %dep_idx, align 8, !dbg !266
    #dbg_declare(ptr %dep_idx, !250, !DIExpression(), !267)
  %entries35 = load i64, ptr %entries, align 8, !dbg !266, !tbaa !19
  %tlen = call i64 @__typed_list_len(i64 %entries35), !dbg !266
  %lt36 = icmp slt i64 %call34, %tlen, !dbg !266
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !266
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !266
  br i1 %cond38, label %then39, label %else40, !dbg !266

while.end:                                        ; preds = %while.cond
  %visited48 = load i64, ptr %visited, align 8, !dbg !268, !tbaa !19
  %idx49 = load i64, ptr %idx, align 8, !dbg !268, !tbaa !19
  %tget50 = call i64 @__typed_list_get_8(i64 %visited48, i64 %idx49), !dbg !268
  %order51 = load i64, ptr %order, align 8, !dbg !268, !tbaa !19
  %entries52 = load i64, ptr %entries, align 8, !dbg !268, !tbaa !19
  %idx53 = load i64, ptr %idx, align 8, !dbg !268, !tbaa !19
  %tget54 = call i64 @__typed_list_get_8(i64 %entries52, i64 %idx53), !dbg !268
  %s.ptr55 = inttoptr i64 %tget54 to ptr, !dbg !268
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 1, !dbg !268
  %path = load i64, ptr %field56, align 8, !dbg !268
  %6 = call i64 @__typed_list_push_8(i64 %order51, i64 %path), !dbg !268
  ret i64 %6, !dbg !268

then39:                                           ; preds = %while.body
  %entries42 = load i64, ptr %entries, align 8, !dbg !266, !tbaa !19
  %visited43 = load i64, ptr %visited, align 8, !dbg !266, !tbaa !19
  %order44 = load i64, ptr %order, align 8, !dbg !266, !tbaa !19
  %errors45 = load i64, ptr %errors, align 8, !dbg !266, !tbaa !19
  %call46 = call i64 @topo_visit(i64 %entries42, i64 %call34, i64 %visited43, i64 %order44, i64 %errors45), !dbg !266
  br label %merge41, !dbg !266

else40:                                           ; preds = %while.body
  br label %merge41, !dbg !266

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ %call46, %then39 ], [ 0, %else40 ], !dbg !266
  %i47 = load i64, ptr %i, align 8, !dbg !269, !tbaa !19
  %add = add i64 %i47, 1, !dbg !269
  store i64 %add, ptr %i, align 8, !dbg !269, !tbaa !19
  br label %while.cond, !dbg !269
}

declare i64 @__typed_list_push_8(i64, i64)

define internal i64 @find_module_index(i64 %0, i64 %1) !dbg !270 {
entry:
  %entries = alloca i64, align 8, !dbg !268
  store i64 %0, ptr %entries, align 8, !dbg !268
  %name = alloca i64, align 8, !dbg !268
  store i64 %1, ptr %name, align 8, !dbg !268
  %entries1 = load i64, ptr %entries, align 8, !dbg !274, !tbaa !19
  %tlen = call i64 @__typed_list_len(i64 %entries1), !dbg !274
  %count = alloca i64, align 8, !dbg !274
  store i64 %tlen, ptr %count, align 8, !dbg !274
    #dbg_declare(ptr %count, !272, !DIExpression(), !275)
  %i = alloca i64, align 8, !dbg !276
  store i64 0, ptr %i, align 8, !dbg !276, !tbaa !19
    #dbg_declare(ptr %i, !273, !DIExpression(), !277)
  br label %while.cond, !dbg !278

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !278, !tbaa !19
  %lt = icmp slt i64 %i2, %tlen, !dbg !278
  %lt.i64 = zext i1 %lt to i64, !dbg !278
  %cond = trunc i64 %lt.i64 to i1, !dbg !278
  br i1 %cond, label %while.body, label %while.end, !dbg !278

while.body:                                       ; preds = %while.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !278, !tbaa !19
  %i4 = load i64, ptr %i, align 8, !dbg !278, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %entries3, i64 %i4), !dbg !278
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !278
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !278
  %name5 = load i64, ptr %field, align 8, !dbg !278
  %name6 = load i64, ptr %name, align 8, !dbg !278, !tbaa !19
  %call = call i64 @str_eq(i64 %name5, i64 %name6), !dbg !278
  %cond7 = trunc i64 %call to i1, !dbg !278
  br i1 %cond7, label %then, label %else, !dbg !278

while.end:                                        ; preds = %while.cond
  ret i64 %tlen, !dbg !279

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !280, !tbaa !19
  ret i64 %i8, !dbg !280

else:                                             ; preds = %while.body
  br label %merge, !dbg !280

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !281, !tbaa !19
  %add = add i64 %i9, 1, !dbg !281
  store i64 %add, ptr %i, align 8, !dbg !281, !tbaa !19
  br label %while.cond, !dbg !281
}

define internal i64 @list_contains(i64 %0, i64 %1) !dbg !282 {
entry:
  %list = alloca i64, align 8, !dbg !279
  store i64 %0, ptr %list, align 8, !dbg !279
  %val = alloca i64, align 8, !dbg !279
  store i64 %1, ptr %val, align 8, !dbg !279
  %list1 = load i64, ptr %list, align 8, !dbg !286, !tbaa !19
  %tlen = call i64 @__typed_list_len(i64 %list1), !dbg !286
  %count = alloca i64, align 8, !dbg !286
  store i64 %tlen, ptr %count, align 8, !dbg !286
    #dbg_declare(ptr %count, !284, !DIExpression(), !287)
  %i = alloca i64, align 8, !dbg !288
  store i64 0, ptr %i, align 8, !dbg !288, !tbaa !19
    #dbg_declare(ptr %i, !285, !DIExpression(), !289)
  br label %while.cond, !dbg !290

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !290, !tbaa !19
  %lt = icmp slt i64 %i2, %tlen, !dbg !290
  %lt.i64 = zext i1 %lt to i64, !dbg !290
  %cond = trunc i64 %lt.i64 to i1, !dbg !290
  br i1 %cond, label %while.body, label %while.end, !dbg !290

while.body:                                       ; preds = %while.cond
  %list3 = load i64, ptr %list, align 8, !dbg !290, !tbaa !19
  %i4 = load i64, ptr %i, align 8, !dbg !290, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %list3, i64 %i4), !dbg !290
  %val5 = load i64, ptr %val, align 8, !dbg !290, !tbaa !19
  %call = call i64 @str_eq(i64 %tget, i64 %val5), !dbg !290
  %cond6 = trunc i64 %call to i1, !dbg !290
  br i1 %cond6, label %then, label %else, !dbg !290

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !291

then:                                             ; preds = %while.body
  ret i64 1, !dbg !292

else:                                             ; preds = %while.body
  br label %merge, !dbg !292

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !293, !tbaa !19
  %add = add i64 %i7, 1, !dbg !293
  store i64 %add, ptr %i, align 8, !dbg !293, !tbaa !19
  br label %while.cond, !dbg !293
}

define i64 @check_unresolved(i64 %0) !dbg !294 {
entry:
  %entries = alloca i64, align 8, !dbg !291
  store i64 %0, ptr %entries, align 8, !dbg !291
  %unresolved = alloca i64, align 8, !dbg !305
  %call = call i64 @List.new(), !dbg !305
  store i64 %call, ptr %unresolved, align 8, !dbg !305, !tbaa !19
    #dbg_declare(ptr %unresolved, !296, !DIExpression(), !306)
  %entries1 = load i64, ptr %entries, align 8, !dbg !307, !tbaa !19
  %tlen = call i64 @__typed_list_len(i64 %entries1), !dbg !307
  %count = alloca i64, align 8, !dbg !307
  store i64 %tlen, ptr %count, align 8, !dbg !307
    #dbg_declare(ptr %count, !297, !DIExpression(), !308)
  %i = alloca i64, align 8, !dbg !309
  store i64 0, ptr %i, align 8, !dbg !309, !tbaa !19
    #dbg_declare(ptr %i, !298, !DIExpression(), !310)
  br label %while.cond, !dbg !311

while.cond:                                       ; preds = %while.end9, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !311, !tbaa !19
  %lt = icmp slt i64 %i2, %tlen, !dbg !311
  %lt.i64 = zext i1 %lt to i64, !dbg !311
  %cond = trunc i64 %lt.i64 to i1, !dbg !311
  br i1 %cond, label %while.body, label %while.end, !dbg !311

while.body:                                       ; preds = %while.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !312, !tbaa !19
  %i4 = load i64, ptr %i, align 8, !dbg !312, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %entries3, i64 %i4), !dbg !312
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !312
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !312
  %imports = load i64, ptr %field, align 8, !dbg !312
  %imports5 = alloca i64, align 8, !dbg !312
  store i64 %imports, ptr %imports5, align 8, !dbg !312
    #dbg_declare(ptr %imports5, !299, !DIExpression(), !313)
  %call6 = call i64 @List.len(i64 %imports), !dbg !314
  %imp_count = alloca i64, align 8, !dbg !314
  store i64 %call6, ptr %imp_count, align 8, !dbg !314
    #dbg_declare(ptr %imp_count, !300, !DIExpression(), !315)
  %j = alloca i64, align 8, !dbg !316
  store i64 0, ptr %j, align 8, !dbg !316, !tbaa !19
    #dbg_declare(ptr %j, !301, !DIExpression(), !317)
  br label %while.cond7, !dbg !318

while.end:                                        ; preds = %while.cond
  %unresolved35 = load i64, ptr %unresolved, align 8, !dbg !319, !tbaa !19
  ret i64 %unresolved35, !dbg !319

while.cond7:                                      ; preds = %merge, %while.body
  %j10 = load i64, ptr %j, align 8, !dbg !318, !tbaa !19
  %lt11 = icmp slt i64 %j10, %call6, !dbg !318
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !318
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !318
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !318

while.body8:                                      ; preds = %while.cond7
  %j14 = load i64, ptr %j, align 8, !dbg !320, !tbaa !19
  %idx = call i64 @List.__index(i64 %imports, i64 %j14), !dbg !320
  %dep_name = alloca i64, align 8, !dbg !320
  store i64 %idx, ptr %dep_name, align 8, !dbg !320
    #dbg_declare(ptr %dep_name, !302, !DIExpression(), !321)
  %entries15 = load i64, ptr %entries, align 8, !dbg !322, !tbaa !19
  %call16 = call i64 @find_module_path(i64 %entries15, i64 %idx), !dbg !322
  %dep_path = alloca i64, align 8, !dbg !322
  store i64 %call16, ptr %dep_path, align 8, !dbg !322
    #dbg_declare(ptr %dep_path, !303, !DIExpression(), !323)
  %call17 = call i64 @str_eq(i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !322
  %cond18 = trunc i64 %call17 to i1, !dbg !322
  br i1 %cond18, label %then, label %else, !dbg !322

while.end9:                                       ; preds = %while.cond7
  %i33 = load i64, ptr %i, align 8, !dbg !324, !tbaa !19
  %add34 = add i64 %i33, 1, !dbg !324
  store i64 %add34, ptr %i, align 8, !dbg !324, !tbaa !19
  br label %while.cond, !dbg !324

then:                                             ; preds = %while.body8
  %msg = alloca i64, align 8, !dbg !325
  %entries19 = load i64, ptr %entries, align 8, !dbg !325, !tbaa !19
  %i20 = load i64, ptr %i, align 8, !dbg !325, !tbaa !19
  %tget21 = call i64 @__typed_list_get_8(i64 %entries19, i64 %i20), !dbg !325
  %s.ptr22 = inttoptr i64 %tget21 to ptr, !dbg !325
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !325
  %path = load i64, ptr %field23, align 8, !dbg !325
  %call24 = call i64 @__vela_string_concat(i64 %path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !325
  store i64 %call24, ptr %msg, align 8, !dbg !325, !tbaa !19
    #dbg_declare(ptr %msg, !304, !DIExpression(), !326)
  %msg25 = load i64, ptr %msg, align 8, !dbg !327, !tbaa !19
  %call26 = call i64 @__vela_string_concat(i64 %msg25, i64 %idx), !dbg !327
  store i64 %call26, ptr %msg, align 8, !dbg !327, !tbaa !19
  %msg27 = load i64, ptr %msg, align 8, !dbg !328, !tbaa !19
  %call28 = call i64 @__vela_string_concat(i64 %msg27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !328
  store i64 %call28, ptr %msg, align 8, !dbg !328, !tbaa !19
  %unresolved29 = load i64, ptr %unresolved, align 8, !dbg !328, !tbaa !19
  %msg30 = load i64, ptr %msg, align 8, !dbg !328, !tbaa !19
  %call31 = call i64 @List.push(i64 %unresolved29, i64 %msg30), !dbg !328
  br label %merge, !dbg !328

else:                                             ; preds = %while.body8
  br label %merge, !dbg !328

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call31, %then ], [ 0, %else ], !dbg !328
  %j32 = load i64, ptr %j, align 8, !dbg !329, !tbaa !19
  %add = add i64 %j32, 1, !dbg !329
  store i64 %add, ptr %j, align 8, !dbg !329, !tbaa !19
  br label %while.cond7, !dbg !329
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/module/resolve.vl", directory: ".")
!2 = distinct !DISubprogram(name: "module_name_from_path", linkageName: "module_name_from_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17}
!6 = !DILocalVariable(name: "path_len", scope: !2, file: !1, line: 49, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "root_len", scope: !2, file: !1, line: 50, type: !7)
!9 = !DILocalVariable(name: "start", scope: !2, file: !1, line: 53, type: !7)
!10 = !DILocalVariable(name: "end", scope: !2, file: !1, line: 61, type: !7)
!11 = !DILocalVariable(name: "e1", scope: !2, file: !1, line: 63, type: !7)
!12 = !DILocalVariable(name: "e2", scope: !2, file: !1, line: 64, type: !7)
!13 = !DILocalVariable(name: "e3", scope: !2, file: !1, line: 65, type: !7)
!14 = !DILocalVariable(name: "segments", scope: !2, file: !1, line: 73, type: !7)
!15 = !DILocalVariable(name: "seg_start", scope: !2, file: !1, line: 74, type: !7)
!16 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 75, type: !7)
!17 = !DILocalVariable(name: "seg_count", scope: !2, file: !1, line: 90, type: !7)
!18 = !DILocation(line: 49, column: 5, scope: !2)
!19 = !{!20, !20, i64 0}
!20 = !{!"vela_i64", !21, i64 0}
!21 = !{!"omnipotent_char", !22, i64 0}
!22 = !{!"Vela TBAA"}
!23 = !DILocation(line: 49, scope: !2)
!24 = !DILocation(line: 50, column: 5, scope: !2)
!25 = !DILocation(line: 50, scope: !2)
!26 = !DILocation(line: 53, column: 5, scope: !2)
!27 = !DILocation(line: 53, scope: !2)
!28 = !DILocation(line: 56, column: 19, scope: !2)
!29 = !DILocation(line: 61, column: 5, scope: !2)
!30 = !DILocation(line: 61, scope: !2)
!31 = !DILocation(line: 63, column: 9, scope: !2)
!32 = !DILocation(line: 63, scope: !2)
!33 = !DILocation(line: 64, column: 9, scope: !2)
!34 = !DILocation(line: 64, scope: !2)
!35 = !DILocation(line: 65, column: 9, scope: !2)
!36 = !DILocation(line: 65, scope: !2)
!37 = !DILocation(line: 68, column: 17, scope: !2)
!38 = !DILocation(line: 73, column: 5, scope: !2)
!39 = !DILocation(line: 73, scope: !2)
!40 = !DILocation(line: 74, column: 5, scope: !2)
!41 = !DILocation(line: 74, scope: !2)
!42 = !DILocation(line: 75, column: 5, scope: !2)
!43 = !DILocation(line: 75, scope: !2)
!44 = !DILocation(line: 76, column: 5, scope: !2)
!45 = !DILocation(line: 84, column: 11, scope: !2)
!46 = !DILocation(line: 82, column: 23, scope: !2)
!47 = !DILocation(line: 90, column: 5, scope: !2)
!48 = !DILocation(line: 90, scope: !2)
!49 = !DILocation(line: 92, column: 9, scope: !2)
!50 = !DILocation(line: 98, column: 5, scope: !2)
!51 = distinct !DISubprogram(name: "str_starts_with", linkageName: "str_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55}
!53 = !DILocalVariable(name: "s_len", scope: !51, file: !1, line: 217, type: !7)
!54 = !DILocalVariable(name: "p_len", scope: !51, file: !1, line: 218, type: !7)
!55 = !DILocalVariable(name: "i", scope: !51, file: !1, line: 220, type: !7)
!56 = !DILocation(line: 212, column: 5, scope: !57)
!57 = distinct !DISubprogram(name: "char_to_string", linkageName: "char_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59, !60, !61}
!59 = !DILocalVariable(name: "idx", scope: !57, file: !1, line: 140, type: !7)
!60 = !DILocalVariable(name: "idx", scope: !57, file: !1, line: 170, type: !7)
!61 = !DILocalVariable(name: "idx", scope: !57, file: !1, line: 200, type: !7)
!62 = !DILocation(line: 217, column: 5, scope: !51)
!63 = !DILocation(line: 217, scope: !51)
!64 = !DILocation(line: 218, column: 5, scope: !51)
!65 = !DILocation(line: 218, scope: !51)
!66 = !DILocation(line: 219, column: 24, scope: !51)
!67 = !DILocation(line: 220, column: 5, scope: !51)
!68 = !DILocation(line: 220, scope: !51)
!69 = !DILocation(line: 221, column: 5, scope: !51)
!70 = !DILocation(line: 225, column: 5, scope: !51)
!71 = !DILocation(line: 222, column: 50, scope: !51)
!72 = !DILocation(line: 223, column: 11, scope: !51)
!73 = distinct !DISubprogram(name: "substr", linkageName: "substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76, !77, !78, !79}
!75 = !DILocalVariable(name: "total", scope: !73, file: !1, line: 116, type: !7)
!76 = !DILocalVariable(name: "actual_end", scope: !73, file: !1, line: 118, type: !7)
!77 = !DILocalVariable(name: "result", scope: !73, file: !1, line: 122, type: !7)
!78 = !DILocalVariable(name: "i", scope: !73, file: !1, line: 123, type: !7)
!79 = !DILocalVariable(name: "c", scope: !73, file: !1, line: 125, type: !7)
!80 = !DILocation(line: 111, column: 5, scope: !81)
!81 = distinct !DISubprogram(name: "join_segments", linkageName: "join_segments", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84}
!83 = !DILocalVariable(name: "result", scope: !81, file: !1, line: 104, type: !7)
!84 = !DILocalVariable(name: "i", scope: !81, file: !1, line: 105, type: !7)
!85 = !DILocation(line: 116, column: 5, scope: !73)
!86 = !DILocation(line: 116, scope: !73)
!87 = !DILocation(line: 117, column: 41, scope: !73)
!88 = !DILocation(line: 118, column: 5, scope: !73)
!89 = !DILocation(line: 118, scope: !73)
!90 = !DILocation(line: 119, column: 40, scope: !73)
!91 = !DILocation(line: 122, column: 5, scope: !73)
!92 = !DILocation(line: 122, scope: !73)
!93 = !DILocation(line: 123, column: 5, scope: !73)
!94 = !DILocation(line: 123, scope: !73)
!95 = !DILocation(line: 124, column: 5, scope: !73)
!96 = !DILocation(line: 125, column: 9, scope: !73)
!97 = !DILocation(line: 125, scope: !73)
!98 = !DILocation(line: 126, column: 16, scope: !73)
!99 = !DILocation(line: 127, column: 11, scope: !73)
!100 = !DILocation(line: 129, column: 5, scope: !73)
!101 = !DILocation(line: 103, column: 21, scope: !81)
!102 = !DILocation(line: 104, column: 5, scope: !81)
!103 = !DILocation(line: 104, scope: !81)
!104 = !DILocation(line: 105, column: 5, scope: !81)
!105 = !DILocation(line: 105, scope: !81)
!106 = !DILocation(line: 106, column: 5, scope: !81)
!107 = !DILocation(line: 107, column: 16, scope: !81)
!108 = !DILocation(line: 108, column: 16, scope: !81)
!109 = !DILocation(line: 109, column: 11, scope: !81)
!110 = !DILocation(line: 135, column: 18, scope: !57)
!111 = !DILocation(line: 136, column: 18, scope: !57)
!112 = !DILocation(line: 137, column: 18, scope: !57)
!113 = !DILocation(line: 140, column: 9, scope: !57)
!114 = !DILocation(line: 140, scope: !57)
!115 = !DILocation(line: 166, column: 24, scope: !57)
!116 = !DILocation(line: 141, column: 23, scope: !57)
!117 = !DILocation(line: 142, column: 23, scope: !57)
!118 = !DILocation(line: 143, column: 23, scope: !57)
!119 = !DILocation(line: 144, column: 23, scope: !57)
!120 = !DILocation(line: 145, column: 23, scope: !57)
!121 = !DILocation(line: 146, column: 23, scope: !57)
!122 = !DILocation(line: 147, column: 23, scope: !57)
!123 = !DILocation(line: 148, column: 23, scope: !57)
!124 = !DILocation(line: 149, column: 23, scope: !57)
!125 = !DILocation(line: 150, column: 23, scope: !57)
!126 = !DILocation(line: 151, column: 24, scope: !57)
!127 = !DILocation(line: 152, column: 24, scope: !57)
!128 = !DILocation(line: 153, column: 24, scope: !57)
!129 = !DILocation(line: 154, column: 24, scope: !57)
!130 = !DILocation(line: 155, column: 24, scope: !57)
!131 = !DILocation(line: 156, column: 24, scope: !57)
!132 = !DILocation(line: 157, column: 24, scope: !57)
!133 = !DILocation(line: 158, column: 24, scope: !57)
!134 = !DILocation(line: 159, column: 24, scope: !57)
!135 = !DILocation(line: 160, column: 24, scope: !57)
!136 = !DILocation(line: 161, column: 24, scope: !57)
!137 = !DILocation(line: 162, column: 24, scope: !57)
!138 = !DILocation(line: 163, column: 24, scope: !57)
!139 = !DILocation(line: 164, column: 24, scope: !57)
!140 = !DILocation(line: 165, column: 24, scope: !57)
!141 = !DILocation(line: 170, column: 9, scope: !57)
!142 = !DILocation(line: 170, scope: !57)
!143 = !DILocation(line: 196, column: 24, scope: !57)
!144 = !DILocation(line: 171, column: 23, scope: !57)
!145 = !DILocation(line: 172, column: 23, scope: !57)
!146 = !DILocation(line: 173, column: 23, scope: !57)
!147 = !DILocation(line: 174, column: 23, scope: !57)
!148 = !DILocation(line: 175, column: 23, scope: !57)
!149 = !DILocation(line: 176, column: 23, scope: !57)
!150 = !DILocation(line: 177, column: 23, scope: !57)
!151 = !DILocation(line: 178, column: 23, scope: !57)
!152 = !DILocation(line: 179, column: 23, scope: !57)
!153 = !DILocation(line: 180, column: 23, scope: !57)
!154 = !DILocation(line: 181, column: 24, scope: !57)
!155 = !DILocation(line: 182, column: 24, scope: !57)
!156 = !DILocation(line: 183, column: 24, scope: !57)
!157 = !DILocation(line: 184, column: 24, scope: !57)
!158 = !DILocation(line: 185, column: 24, scope: !57)
!159 = !DILocation(line: 186, column: 24, scope: !57)
!160 = !DILocation(line: 187, column: 24, scope: !57)
!161 = !DILocation(line: 188, column: 24, scope: !57)
!162 = !DILocation(line: 189, column: 24, scope: !57)
!163 = !DILocation(line: 190, column: 24, scope: !57)
!164 = !DILocation(line: 191, column: 24, scope: !57)
!165 = !DILocation(line: 192, column: 24, scope: !57)
!166 = !DILocation(line: 193, column: 24, scope: !57)
!167 = !DILocation(line: 194, column: 24, scope: !57)
!168 = !DILocation(line: 195, column: 24, scope: !57)
!169 = !DILocation(line: 200, column: 9, scope: !57)
!170 = !DILocation(line: 200, scope: !57)
!171 = !DILocation(line: 210, column: 23, scope: !57)
!172 = !DILocation(line: 201, column: 23, scope: !57)
!173 = !DILocation(line: 202, column: 23, scope: !57)
!174 = !DILocation(line: 203, column: 23, scope: !57)
!175 = !DILocation(line: 204, column: 23, scope: !57)
!176 = !DILocation(line: 205, column: 23, scope: !57)
!177 = !DILocation(line: 206, column: 23, scope: !57)
!178 = !DILocation(line: 207, column: 23, scope: !57)
!179 = !DILocation(line: 208, column: 23, scope: !57)
!180 = !DILocation(line: 209, column: 23, scope: !57)
!181 = distinct !DISubprogram(name: "str_ends_with", linkageName: "str_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184, !185, !186}
!183 = !DILocalVariable(name: "s_len", scope: !181, file: !1, line: 230, type: !7)
!184 = !DILocalVariable(name: "sf_len", scope: !181, file: !1, line: 231, type: !7)
!185 = !DILocalVariable(name: "offset", scope: !181, file: !1, line: 233, type: !7)
!186 = !DILocalVariable(name: "i", scope: !181, file: !1, line: 234, type: !7)
!187 = !DILocation(line: 230, column: 5, scope: !181)
!188 = !DILocation(line: 230, scope: !181)
!189 = !DILocation(line: 231, column: 5, scope: !181)
!190 = !DILocation(line: 231, scope: !181)
!191 = !DILocation(line: 232, column: 25, scope: !181)
!192 = !DILocation(line: 233, column: 5, scope: !181)
!193 = !DILocation(line: 233, scope: !181)
!194 = !DILocation(line: 234, column: 5, scope: !181)
!195 = !DILocation(line: 234, scope: !181)
!196 = !DILocation(line: 235, column: 5, scope: !181)
!197 = !DILocation(line: 239, column: 5, scope: !181)
!198 = !DILocation(line: 236, column: 59, scope: !181)
!199 = !DILocation(line: 237, column: 11, scope: !181)
!200 = distinct !DISubprogram(name: "make_module_entry", linkageName: "make_module_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202}
!202 = !DILocalVariable(name: "name", scope: !200, file: !1, line: 245, type: !7)
!203 = !DILocation(line: 245, column: 5, scope: !200)
!204 = !DILocation(line: 245, scope: !200)
!205 = !DILocation(line: 246, column: 5, scope: !200)
!206 = distinct !DISubprogram(name: "find_module_path", linkageName: "find_module_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209}
!208 = !DILocalVariable(name: "count", scope: !206, file: !1, line: 256, type: !7)
!209 = !DILocalVariable(name: "i", scope: !206, file: !1, line: 257, type: !7)
!210 = !DILocation(line: 256, column: 5, scope: !206)
!211 = !DILocation(line: 256, scope: !206)
!212 = !DILocation(line: 257, column: 5, scope: !206)
!213 = !DILocation(line: 257, scope: !206)
!214 = !DILocation(line: 258, column: 5, scope: !206)
!215 = !DILocation(line: 264, column: 5, scope: !206)
!216 = !DILocation(line: 260, column: 13, scope: !206)
!217 = !DILocation(line: 262, column: 11, scope: !206)
!218 = distinct !DISubprogram(name: "topo_sort", linkageName: "topo_sort", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223, !224}
!220 = !DILocalVariable(name: "count", scope: !218, file: !1, line: 271, type: !7)
!221 = !DILocalVariable(name: "order", scope: !218, file: !1, line: 272, type: !7)
!222 = !DILocalVariable(name: "errors", scope: !218, file: !1, line: 273, type: !7)
!223 = !DILocalVariable(name: "visited", scope: !218, file: !1, line: 276, type: !7)
!224 = !DILocalVariable(name: "i", scope: !218, file: !1, line: 277, type: !7)
!225 = !DILocation(line: 271, column: 5, scope: !218)
!226 = !DILocation(line: 271, scope: !218)
!227 = !DILocation(line: 272, column: 5, scope: !218)
!228 = !DILocation(line: 272, scope: !218)
!229 = !DILocation(line: 273, column: 5, scope: !218)
!230 = !DILocation(line: 273, scope: !218)
!231 = !DILocation(line: 276, column: 5, scope: !218)
!232 = !DILocation(line: 276, scope: !218)
!233 = !DILocation(line: 277, column: 5, scope: !218)
!234 = !DILocation(line: 277, scope: !218)
!235 = !DILocation(line: 278, column: 5, scope: !218)
!236 = !DILocation(line: 280, column: 11, scope: !218)
!237 = !DILocation(line: 284, column: 7, scope: !218)
!238 = !DILocation(line: 285, column: 5, scope: !218)
!239 = !DILocation(line: 292, column: 5, scope: !218)
!240 = !{!241, !241, i64 0}
!241 = !{!"vela_ptr", !21, i64 0}
!242 = !DILocation(line: 289, column: 11, scope: !218)
!243 = distinct !DISubprogram(name: "topo_visit", linkageName: "topo_visit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !244)
!244 = !{!245, !246, !247, !248, !249, !250}
!245 = !DILocalVariable(name: "msg", scope: !243, file: !1, line: 300, type: !7)
!246 = !DILocalVariable(name: "imports", scope: !243, file: !1, line: 309, type: !7)
!247 = !DILocalVariable(name: "imp_count", scope: !243, file: !1, line: 310, type: !7)
!248 = !DILocalVariable(name: "i", scope: !243, file: !1, line: 311, type: !7)
!249 = !DILocalVariable(name: "dep_name", scope: !243, file: !1, line: 313, type: !7)
!250 = !DILocalVariable(name: "dep_idx", scope: !243, file: !1, line: 314, type: !7)
!251 = !DILocation(line: 297, column: 28, scope: !243)
!252 = !DILocation(line: 300, column: 9, scope: !243)
!253 = !DILocation(line: 300, scope: !243)
!254 = !DILocation(line: 301, column: 13, scope: !243)
!255 = !DILocation(line: 303, column: 9, scope: !243)
!256 = !DILocation(line: 306, column: 18, scope: !243)
!257 = !DILocation(line: 309, column: 5, scope: !243)
!258 = !DILocation(line: 309, scope: !243)
!259 = !DILocation(line: 310, column: 5, scope: !243)
!260 = !DILocation(line: 310, scope: !243)
!261 = !DILocation(line: 311, column: 5, scope: !243)
!262 = !DILocation(line: 311, scope: !243)
!263 = !DILocation(line: 312, column: 5, scope: !243)
!264 = !DILocation(line: 313, column: 9, scope: !243)
!265 = !DILocation(line: 313, scope: !243)
!266 = !DILocation(line: 314, column: 9, scope: !243)
!267 = !DILocation(line: 314, scope: !243)
!268 = !DILocation(line: 324, column: 18, scope: !243)
!269 = !DILocation(line: 321, column: 11, scope: !243)
!270 = distinct !DISubprogram(name: "find_module_index", linkageName: "find_module_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !271)
!271 = !{!272, !273}
!272 = !DILocalVariable(name: "count", scope: !270, file: !1, line: 330, type: !7)
!273 = !DILocalVariable(name: "i", scope: !270, file: !1, line: 331, type: !7)
!274 = !DILocation(line: 330, column: 5, scope: !270)
!275 = !DILocation(line: 330, scope: !270)
!276 = !DILocation(line: 331, column: 5, scope: !270)
!277 = !DILocation(line: 331, scope: !270)
!278 = !DILocation(line: 332, column: 5, scope: !270)
!279 = !DILocation(line: 338, column: 5, scope: !270)
!280 = !DILocation(line: 334, column: 13, scope: !270)
!281 = !DILocation(line: 336, column: 11, scope: !270)
!282 = distinct !DISubprogram(name: "list_contains", linkageName: "list_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !283)
!283 = !{!284, !285}
!284 = !DILocalVariable(name: "count", scope: !282, file: !1, line: 343, type: !7)
!285 = !DILocalVariable(name: "i", scope: !282, file: !1, line: 344, type: !7)
!286 = !DILocation(line: 343, column: 5, scope: !282)
!287 = !DILocation(line: 343, scope: !282)
!288 = !DILocation(line: 344, column: 5, scope: !282)
!289 = !DILocation(line: 344, scope: !282)
!290 = !DILocation(line: 345, column: 5, scope: !282)
!291 = !DILocation(line: 349, column: 5, scope: !282)
!292 = !DILocation(line: 346, column: 35, scope: !282)
!293 = !DILocation(line: 347, column: 11, scope: !282)
!294 = distinct !DISubprogram(name: "check_unresolved", linkageName: "check_unresolved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !295)
!295 = !{!296, !297, !298, !299, !300, !301, !302, !303, !304}
!296 = !DILocalVariable(name: "unresolved", scope: !294, file: !1, line: 357, type: !7)
!297 = !DILocalVariable(name: "count", scope: !294, file: !1, line: 358, type: !7)
!298 = !DILocalVariable(name: "i", scope: !294, file: !1, line: 359, type: !7)
!299 = !DILocalVariable(name: "imports", scope: !294, file: !1, line: 361, type: !7)
!300 = !DILocalVariable(name: "imp_count", scope: !294, file: !1, line: 362, type: !7)
!301 = !DILocalVariable(name: "j", scope: !294, file: !1, line: 363, type: !7)
!302 = !DILocalVariable(name: "dep_name", scope: !294, file: !1, line: 365, type: !7)
!303 = !DILocalVariable(name: "dep_path", scope: !294, file: !1, line: 366, type: !7)
!304 = !DILocalVariable(name: "msg", scope: !294, file: !1, line: 368, type: !7)
!305 = !DILocation(line: 357, column: 5, scope: !294)
!306 = !DILocation(line: 357, scope: !294)
!307 = !DILocation(line: 358, column: 5, scope: !294)
!308 = !DILocation(line: 358, scope: !294)
!309 = !DILocation(line: 359, column: 5, scope: !294)
!310 = !DILocation(line: 359, scope: !294)
!311 = !DILocation(line: 360, column: 5, scope: !294)
!312 = !DILocation(line: 361, column: 9, scope: !294)
!313 = !DILocation(line: 361, scope: !294)
!314 = !DILocation(line: 362, column: 9, scope: !294)
!315 = !DILocation(line: 362, scope: !294)
!316 = !DILocation(line: 363, column: 9, scope: !294)
!317 = !DILocation(line: 363, scope: !294)
!318 = !DILocation(line: 364, column: 9, scope: !294)
!319 = !DILocation(line: 377, column: 5, scope: !294)
!320 = !DILocation(line: 365, column: 13, scope: !294)
!321 = !DILocation(line: 365, scope: !294)
!322 = !DILocation(line: 366, column: 13, scope: !294)
!323 = !DILocation(line: 366, scope: !294)
!324 = !DILocation(line: 375, column: 11, scope: !294)
!325 = !DILocation(line: 368, column: 17, scope: !294)
!326 = !DILocation(line: 368, scope: !294)
!327 = !DILocation(line: 369, column: 21, scope: !294)
!328 = !DILocation(line: 370, column: 21, scope: !294)
!329 = !DILocation(line: 373, column: 15, scope: !294)

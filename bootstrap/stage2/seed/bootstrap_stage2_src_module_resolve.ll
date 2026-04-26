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

declare i64 @strlen(ptr)

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @byte_at(ptr, i64)

define i64 @ModuleEntry.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ModuleEntry.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleEntry.__field_get_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @ModuleEntry.__field_set_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleEntry.__field_get_imports(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %imports = load i64, ptr %f.ptr, align 8
  ret i64 %imports
}

define i64 @ModuleEntry.__field_set_imports(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ResolveResult.__field_get_order(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %order = load i64, ptr %f.ptr, align 8
  ret i64 %order
}

define i64 @ResolveResult.__field_set_order(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ResolveResult.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @ResolveResult.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @module_name_from_path(ptr %0, ptr %1) !dbg !2 {
entry:
  %path = alloca ptr, align 8
  store ptr %0, ptr %path, align 8
  %source_root = alloca ptr, align 8
  store ptr %1, ptr %source_root, align 8
  %path1 = load ptr, ptr %path, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !18
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !18
  %call = call i64 @strlen(ptr %a.ptr), !dbg !18
  %path_len = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %path_len, align 8, !dbg !18
    #dbg_declare(ptr %path_len, !6, !DIExpression(), !19)
  %source_root2 = load ptr, ptr %source_root, align 8, !dbg !20
  %v.i643 = ptrtoint ptr %source_root2 to i64, !dbg !20
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !20
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !20
  %root_len = alloca i64, align 8, !dbg !20
  store i64 %call5, ptr %root_len, align 8, !dbg !20
    #dbg_declare(ptr %root_len, !8, !DIExpression(), !21)
  %start = alloca i64, align 8, !dbg !22
  store i64 0, ptr %start, align 8, !dbg !22
    #dbg_declare(ptr %start, !9, !DIExpression(), !23)
  %gt = icmp sgt i64 %call5, 0, !dbg !22
  %gt.i64 = zext i1 %gt to i64, !dbg !22
  %and.l = trunc i64 %gt.i64 to i1, !dbg !22
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !22

and.rhs:                                          ; preds = %entry
  %gt6 = icmp sgt i64 %call, %call5, !dbg !22
  %gt.i647 = zext i1 %gt6 to i64, !dbg !22
  %and.r = trunc i64 %gt.i647 to i1, !dbg !22
  br label %and.merge, !dbg !22

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %gt.i647, %and.rhs ], !dbg !22
  %cond = trunc i64 %and to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %and.merge
  %path8 = load ptr, ptr %path, align 8, !dbg !22
  %v.i649 = ptrtoint ptr %path8 to i64, !dbg !22
  %source_root10 = load ptr, ptr %source_root, align 8, !dbg !22
  %v.i6411 = ptrtoint ptr %source_root10 to i64, !dbg !22
  %a.ptr12 = inttoptr i64 %v.i649 to ptr, !dbg !22
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !22
  %call14 = call i1 @str_starts_with(ptr %a.ptr12, ptr %a.ptr13), !dbg !22
  %p.nat = zext i1 %call14 to i64, !dbg !22
  %cond15 = trunc i64 %p.nat to i1, !dbg !22
  br i1 %cond15, label %then16, label %else17, !dbg !22

else:                                             ; preds = %and.merge
  br label %merge, !dbg !24

merge:                                            ; preds = %else, %merge18
  %ifval19 = phi i64 [ %ifval, %merge18 ], [ 0, %else ], !dbg !24
  %end = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %end, align 8, !dbg !25
    #dbg_declare(ptr %end, !10, !DIExpression(), !26)
  %end20 = load i64, ptr %end, align 8, !dbg !25
  %ge = icmp sge i64 %end20, 3, !dbg !25
  %ge.i64 = zext i1 %ge to i64, !dbg !25
  %cond21 = trunc i64 %ge.i64 to i1, !dbg !25
  br i1 %cond21, label %then22, label %else23, !dbg !25

then16:                                           ; preds = %then
  store i64 %call5, ptr %start, align 8, !dbg !24
  br label %merge18, !dbg !24

else17:                                           ; preds = %then
  br label %merge18, !dbg !24

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %call5, %then16 ], [ 0, %else17 ], !dbg !24
  br label %merge, !dbg !24

then22:                                           ; preds = %merge
  %path25 = load ptr, ptr %path, align 8, !dbg !27
  %v.i6426 = ptrtoint ptr %path25 to i64, !dbg !27
  %end27 = load i64, ptr %end, align 8, !dbg !27
  %sub = sub i64 %end27, 3, !dbg !27
  %a.ptr28 = inttoptr i64 %v.i6426 to ptr, !dbg !27
  %call29 = call i64 @byte_at(ptr %a.ptr28, i64 %sub), !dbg !27
  %e1 = alloca i64, align 8, !dbg !27
  store i64 %call29, ptr %e1, align 8, !dbg !27
    #dbg_declare(ptr %e1, !11, !DIExpression(), !28)
  %path30 = load ptr, ptr %path, align 8, !dbg !29
  %v.i6431 = ptrtoint ptr %path30 to i64, !dbg !29
  %end32 = load i64, ptr %end, align 8, !dbg !29
  %sub33 = sub i64 %end32, 2, !dbg !29
  %a.ptr34 = inttoptr i64 %v.i6431 to ptr, !dbg !29
  %call35 = call i64 @byte_at(ptr %a.ptr34, i64 %sub33), !dbg !29
  %e2 = alloca i64, align 8, !dbg !29
  store i64 %call35, ptr %e2, align 8, !dbg !29
    #dbg_declare(ptr %e2, !12, !DIExpression(), !30)
  %path36 = load ptr, ptr %path, align 8, !dbg !31
  %v.i6437 = ptrtoint ptr %path36 to i64, !dbg !31
  %end38 = load i64, ptr %end, align 8, !dbg !31
  %sub39 = sub i64 %end38, 1, !dbg !31
  %a.ptr40 = inttoptr i64 %v.i6437 to ptr, !dbg !31
  %call41 = call i64 @byte_at(ptr %a.ptr40, i64 %sub39), !dbg !31
  %e3 = alloca i64, align 8, !dbg !31
  store i64 %call41, ptr %e3, align 8, !dbg !31
    #dbg_declare(ptr %e3, !13, !DIExpression(), !32)
  %eq = icmp eq i64 %call29, 46, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %and.l42 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %and.l42, label %and.rhs43, label %and.merge44, !dbg !31

else23:                                           ; preds = %merge
  br label %merge24, !dbg !33

merge24:                                          ; preds = %else23, %merge59
  %ifval63 = phi i64 [ %ifval62, %merge59 ], [ 0, %else23 ], !dbg !33
  %segments = alloca i64, align 8, !dbg !34
  %call64 = call i64 @List.new(), !dbg !34
  store i64 %call64, ptr %segments, align 8, !dbg !34
    #dbg_declare(ptr %segments, !14, !DIExpression(), !35)
  %seg_start = alloca i64, align 8, !dbg !36
  %start65 = load i64, ptr %start, align 8, !dbg !36
  store i64 %start65, ptr %seg_start, align 8, !dbg !36
    #dbg_declare(ptr %seg_start, !15, !DIExpression(), !37)
  %i = alloca i64, align 8, !dbg !38
  %start66 = load i64, ptr %start, align 8, !dbg !38
  store i64 %start66, ptr %i, align 8, !dbg !38
    #dbg_declare(ptr %i, !16, !DIExpression(), !39)
  br label %while.cond, !dbg !40

and.rhs43:                                        ; preds = %then22
  %eq45 = icmp eq i64 %call35, 118, !dbg !31
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !31
  %and.r47 = trunc i64 %eq.i6446 to i1, !dbg !31
  br label %and.merge44, !dbg !31

and.merge44:                                      ; preds = %and.rhs43, %then22
  %and48 = phi i64 [ 0, %then22 ], [ %eq.i6446, %and.rhs43 ], !dbg !31
  %and.l49 = trunc i64 %and48 to i1, !dbg !31
  br i1 %and.l49, label %and.rhs50, label %and.merge51, !dbg !31

and.rhs50:                                        ; preds = %and.merge44
  %eq52 = icmp eq i64 %call41, 108, !dbg !31
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !31
  %and.r54 = trunc i64 %eq.i6453 to i1, !dbg !31
  br label %and.merge51, !dbg !31

and.merge51:                                      ; preds = %and.rhs50, %and.merge44
  %and55 = phi i64 [ 0, %and.merge44 ], [ %eq.i6453, %and.rhs50 ], !dbg !31
  %cond56 = trunc i64 %and55 to i1, !dbg !31
  br i1 %cond56, label %then57, label %else58, !dbg !31

then57:                                           ; preds = %and.merge51
  %end60 = load i64, ptr %end, align 8, !dbg !33
  %sub61 = sub i64 %end60, 3, !dbg !33
  store i64 %sub61, ptr %end, align 8, !dbg !33
  br label %merge59, !dbg !33

else58:                                           ; preds = %and.merge51
  br label %merge59, !dbg !33

merge59:                                          ; preds = %else58, %then57
  %ifval62 = phi i64 [ %sub61, %then57 ], [ 0, %else58 ], !dbg !33
  br label %merge24, !dbg !33

while.cond:                                       ; preds = %merge80, %merge24
  %i67 = load i64, ptr %i, align 8, !dbg !40
  %end68 = load i64, ptr %end, align 8, !dbg !40
  %lt = icmp slt i64 %i67, %end68, !dbg !40
  %lt.i64 = zext i1 %lt to i64, !dbg !40
  %cond69 = trunc i64 %lt.i64 to i1, !dbg !40
  br i1 %cond69, label %while.body, label %while.end, !dbg !40

while.body:                                       ; preds = %while.cond
  %path70 = load ptr, ptr %path, align 8, !dbg !40
  %v.i6471 = ptrtoint ptr %path70 to i64, !dbg !40
  %i72 = load i64, ptr %i, align 8, !dbg !40
  %a.ptr73 = inttoptr i64 %v.i6471 to ptr, !dbg !40
  %call74 = call i64 @byte_at(ptr %a.ptr73, i64 %i72), !dbg !40
  %eq75 = icmp eq i64 %call74, 47, !dbg !40
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !40
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !40
  br i1 %cond77, label %then78, label %else79, !dbg !40

while.end:                                        ; preds = %while.cond
  %seg_start102 = load i64, ptr %seg_start, align 8, !dbg !41
  %end103 = load i64, ptr %end, align 8, !dbg !41
  %lt104 = icmp slt i64 %seg_start102, %end103, !dbg !41
  %lt.i64105 = zext i1 %lt104 to i64, !dbg !41
  %cond106 = trunc i64 %lt.i64105 to i1, !dbg !41
  br i1 %cond106, label %then107, label %else108, !dbg !41

then78:                                           ; preds = %while.body
  %i81 = load i64, ptr %i, align 8, !dbg !40
  %seg_start82 = load i64, ptr %seg_start, align 8, !dbg !40
  %gt83 = icmp sgt i64 %i81, %seg_start82, !dbg !40
  %gt.i6484 = zext i1 %gt83 to i64, !dbg !40
  %cond85 = trunc i64 %gt.i6484 to i1, !dbg !40
  br i1 %cond85, label %then86, label %else87, !dbg !40

else79:                                           ; preds = %while.body
  br label %merge80, !dbg !42

merge80:                                          ; preds = %else79, %merge88
  %ifval99 = phi i64 [ %add, %merge88 ], [ 0, %else79 ], !dbg !42
  %i100 = load i64, ptr %i, align 8, !dbg !41
  %add101 = add i64 %i100, 1, !dbg !41
  store i64 %add101, ptr %i, align 8, !dbg !41
  br label %while.cond, !dbg !41

then86:                                           ; preds = %then78
  %segments89 = load i64, ptr %segments, align 8, !dbg !40
  %path90 = load ptr, ptr %path, align 8, !dbg !40
  %v.i6491 = ptrtoint ptr %path90 to i64, !dbg !40
  %seg_start92 = load i64, ptr %seg_start, align 8, !dbg !40
  %i93 = load i64, ptr %i, align 8, !dbg !40
  %a.ptr94 = inttoptr i64 %v.i6491 to ptr, !dbg !40
  %call95 = call ptr @substr(ptr %a.ptr94, i64 %seg_start92, i64 %i93), !dbg !40
  %r.nat = ptrtoint ptr %call95 to i64, !dbg !40
  %call96 = call i64 @List.push(i64 %segments89, i64 %r.nat), !dbg !40
  br label %merge88, !dbg !40

else87:                                           ; preds = %then78
  br label %merge88, !dbg !40

merge88:                                          ; preds = %else87, %then86
  %ifval97 = phi i64 [ %call96, %then86 ], [ 0, %else87 ], !dbg !40
  %i98 = load i64, ptr %i, align 8, !dbg !42
  %add = add i64 %i98, 1, !dbg !42
  store i64 %add, ptr %seg_start, align 8, !dbg !42
  br label %merge80, !dbg !42

then107:                                          ; preds = %while.end
  %segments110 = load i64, ptr %segments, align 8, !dbg !41
  %path111 = load ptr, ptr %path, align 8, !dbg !41
  %v.i64112 = ptrtoint ptr %path111 to i64, !dbg !41
  %seg_start113 = load i64, ptr %seg_start, align 8, !dbg !41
  %end114 = load i64, ptr %end, align 8, !dbg !41
  %a.ptr115 = inttoptr i64 %v.i64112 to ptr, !dbg !41
  %call116 = call ptr @substr(ptr %a.ptr115, i64 %seg_start113, i64 %end114), !dbg !41
  %r.nat117 = ptrtoint ptr %call116 to i64, !dbg !41
  %call118 = call i64 @List.push(i64 %segments110, i64 %r.nat117), !dbg !41
  br label %merge109, !dbg !41

else108:                                          ; preds = %while.end
  br label %merge109, !dbg !41

merge109:                                         ; preds = %else108, %then107
  %ifval119 = phi i64 [ %call118, %then107 ], [ 0, %else108 ], !dbg !41
  %segments120 = load i64, ptr %segments, align 8, !dbg !43
  %call121 = call i64 @List.len(i64 %segments120), !dbg !43
  %seg_count = alloca i64, align 8, !dbg !43
  store i64 %call121, ptr %seg_count, align 8, !dbg !43
    #dbg_declare(ptr %seg_count, !17, !DIExpression(), !44)
  %eq122 = icmp eq i64 %call121, 0, !dbg !43
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !43
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !43
  br i1 %cond124, label %then125, label %else126, !dbg !43

then125:                                          ; preds = %merge109
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !45

else126:                                          ; preds = %merge109
  br label %merge127, !dbg !45

merge127:                                         ; preds = %else126
  %segments128 = load i64, ptr %segments, align 8, !dbg !46
  %sub129 = sub i64 %call121, 1, !dbg !46
  %idx = call i64 @List.__index(i64 %segments128, i64 %sub129), !dbg !46
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46
}

define i1 @str_starts_with(ptr %0, ptr %1) !dbg !47 {
entry:
  %s = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %s, align 8, !dbg !52
  %prefix = alloca ptr, align 8, !dbg !52
  store ptr %1, ptr %prefix, align 8, !dbg !52
  %s1 = load ptr, ptr %s, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !58
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !58
  %call = call i64 @strlen(ptr %a.ptr), !dbg !58
  %s_len = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %s_len, align 8, !dbg !58
    #dbg_declare(ptr %s_len, !49, !DIExpression(), !59)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !60
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !60
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !60
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !60
  %p_len = alloca i64, align 8, !dbg !60
  store i64 %call5, ptr %p_len, align 8, !dbg !60
    #dbg_declare(ptr %p_len, !50, !DIExpression(), !61)
  %gt = icmp sgt i64 %call5, %call, !dbg !60
  %gt.i64 = zext i1 %gt to i64, !dbg !60
  %cond = trunc i64 %gt.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret i1 false, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !63
  store i64 0, ptr %i, align 8, !dbg !63
    #dbg_declare(ptr %i, !51, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %merge21, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !65
  %lt = icmp slt i64 %i6, %call5, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond7, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %s8 = load ptr, ptr %s, align 8, !dbg !65
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !65
  %i10 = load i64, ptr %i, align 8, !dbg !65
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !65
  %call12 = call i64 @byte_at(ptr %a.ptr11, i64 %i10), !dbg !65
  %prefix13 = load ptr, ptr %prefix, align 8, !dbg !65
  %v.i6414 = ptrtoint ptr %prefix13 to i64, !dbg !65
  %i15 = load i64, ptr %i, align 8, !dbg !65
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !65
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %i15), !dbg !65
  %ne = icmp ne i64 %call12, %call17, !dbg !65
  %ne.i64 = zext i1 %ne to i64, !dbg !65
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !65
  br i1 %cond18, label %then19, label %else20, !dbg !65

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !66

then19:                                           ; preds = %while.body
  ret i1 false, !dbg !67

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !67

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !68
  %add = add i64 %i22, 1, !dbg !68
  store i64 %add, ptr %i, align 8, !dbg !68
  br label %while.cond, !dbg !68
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define ptr @substr(ptr %0, i64 %1, i64 %2) !dbg !69 {
entry:
  %s = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %s, align 8, !dbg !76
  %start = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %start, align 8, !dbg !76
  %end = alloca i64, align 8, !dbg !76
  store i64 %2, ptr %end, align 8, !dbg !76
  %s1 = load ptr, ptr %s, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %call = call i64 @strlen(ptr %a.ptr), !dbg !81
  %total = alloca i64, align 8, !dbg !81
  store i64 %call, ptr %total, align 8, !dbg !81
    #dbg_declare(ptr %total, !71, !DIExpression(), !82)
  %start2 = load i64, ptr %start, align 8, !dbg !81
  %ge = icmp sge i64 %start2, %call, !dbg !81
  %ge.i64 = zext i1 %ge to i64, !dbg !81
  %or.l = trunc i64 %ge.i64 to i1, !dbg !81
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !81

or.rhs:                                           ; preds = %entry
  %start3 = load i64, ptr %start, align 8, !dbg !81
  %end4 = load i64, ptr %end, align 8, !dbg !81
  %ge5 = icmp sge i64 %start3, %end4, !dbg !81
  %ge.i646 = zext i1 %ge5 to i64, !dbg !81
  br label %or.merge, !dbg !81

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i646, %or.rhs ], !dbg !81
  %cond = trunc i64 %or to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %or.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !83

else:                                             ; preds = %or.merge
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %actual_end = alloca i64, align 8, !dbg !84
  %end7 = load i64, ptr %end, align 8, !dbg !84
  store i64 %end7, ptr %actual_end, align 8, !dbg !84
    #dbg_declare(ptr %actual_end, !72, !DIExpression(), !85)
  %actual_end8 = load i64, ptr %actual_end, align 8, !dbg !84
  %gt = icmp sgt i64 %actual_end8, %call, !dbg !84
  %gt.i64 = zext i1 %gt to i64, !dbg !84
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !84
  br i1 %cond9, label %then10, label %else11, !dbg !84

then10:                                           ; preds = %merge
  store i64 %call, ptr %actual_end, align 8, !dbg !86
  br label %merge12, !dbg !86

else11:                                           ; preds = %merge
  br label %merge12, !dbg !86

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call, %then10 ], [ 0, %else11 ], !dbg !86
  %result = alloca ptr, align 8, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !87
    #dbg_declare(ptr %result, !73, !DIExpression(), !88)
  %i = alloca i64, align 8, !dbg !89
  %start13 = load i64, ptr %start, align 8, !dbg !89
  store i64 %start13, ptr %i, align 8, !dbg !89
    #dbg_declare(ptr %i, !74, !DIExpression(), !90)
  br label %while.cond, !dbg !91

while.cond:                                       ; preds = %while.body, %merge12
  %i14 = load i64, ptr %i, align 8, !dbg !91
  %actual_end15 = load i64, ptr %actual_end, align 8, !dbg !91
  %lt = icmp slt i64 %i14, %actual_end15, !dbg !91
  %lt.i64 = zext i1 %lt to i64, !dbg !91
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !91
  br i1 %cond16, label %while.body, label %while.end, !dbg !91

while.body:                                       ; preds = %while.cond
  %s17 = load ptr, ptr %s, align 8, !dbg !92
  %v.i6418 = ptrtoint ptr %s17 to i64, !dbg !92
  %i19 = load i64, ptr %i, align 8, !dbg !92
  %a.ptr20 = inttoptr i64 %v.i6418 to ptr, !dbg !92
  %call21 = call i64 @byte_at(ptr %a.ptr20, i64 %i19), !dbg !92
  %c = alloca i64, align 8, !dbg !92
  store i64 %call21, ptr %c, align 8, !dbg !92
    #dbg_declare(ptr %c, !75, !DIExpression(), !93)
  %result22 = load ptr, ptr %result, align 8, !dbg !94
  %v.i6423 = ptrtoint ptr %result22 to i64, !dbg !94
  %call24 = call ptr @char_to_string(i64 %call21), !dbg !94
  %r.nat = ptrtoint ptr %call24 to i64, !dbg !94
  %a.ptr25 = inttoptr i64 %v.i6423 to ptr, !dbg !94
  %a.ptr26 = inttoptr i64 %r.nat to ptr, !dbg !94
  %call27 = call ptr @__vela_string_concat(ptr %a.ptr25, ptr %a.ptr26), !dbg !94
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !94
  store i64 %r.nat28, ptr %result, align 8, !dbg !94
  %i29 = load i64, ptr %i, align 8, !dbg !95
  %add = add i64 %i29, 1, !dbg !95
  store i64 %add, ptr %i, align 8, !dbg !95
  br label %while.cond, !dbg !95

while.end:                                        ; preds = %while.cond
  %result30 = load ptr, ptr %result, align 8, !dbg !96
  %v.i6431 = ptrtoint ptr %result30 to i64, !dbg !96
  %ret.ptr = inttoptr i64 %v.i6431 to ptr, !dbg !96
  ret ptr %ret.ptr, !dbg !96
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal ptr @join_segments(ptr %0, i64 %1) !dbg !77 {
entry:
  %segments = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %segments, align 8, !dbg !46
  %count = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %count, align 8, !dbg !46
  %count1 = load i64, ptr %count, align 8, !dbg !46
  %eq = icmp eq i64 %count1, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !98
  %segments2 = load i64, ptr %segments, align 8, !dbg !98
  %idx = call i64 @List.__index(i64 %segments2, i64 0), !dbg !98
  store i64 %idx, ptr %result, align 8, !dbg !98
    #dbg_declare(ptr %result, !79, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 1, ptr %i, align 8, !dbg !100
    #dbg_declare(ptr %i, !80, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %while.body, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !102
  %count4 = load i64, ptr %count, align 8, !dbg !102
  %lt = icmp slt i64 %i3, %count4, !dbg !102
  %lt.i64 = zext i1 %lt to i64, !dbg !102
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !102
  br i1 %cond5, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %result6 = load ptr, ptr %result, align 8, !dbg !103
  %v.i64 = ptrtoint ptr %result6 to i64, !dbg !103
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !103
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !103
  %r.nat = ptrtoint ptr %call to i64, !dbg !103
  store i64 %r.nat, ptr %result, align 8, !dbg !103
  %result7 = load ptr, ptr %result, align 8, !dbg !104
  %v.i648 = ptrtoint ptr %result7 to i64, !dbg !104
  %segments9 = load i64, ptr %segments, align 8, !dbg !104
  %i10 = load i64, ptr %i, align 8, !dbg !104
  %idx11 = call i64 @List.__index(i64 %segments9, i64 %i10), !dbg !104
  %a.ptr12 = inttoptr i64 %v.i648 to ptr, !dbg !104
  %a.ptr13 = inttoptr i64 %idx11 to ptr, !dbg !104
  %call14 = call ptr @__vela_string_concat(ptr %a.ptr12, ptr %a.ptr13), !dbg !104
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !104
  store i64 %r.nat15, ptr %result, align 8, !dbg !104
  %i16 = load i64, ptr %i, align 8, !dbg !105
  %add = add i64 %i16, 1, !dbg !105
  store i64 %add, ptr %i, align 8, !dbg !105
  br label %while.cond, !dbg !105

while.end:                                        ; preds = %while.cond
  %result17 = load ptr, ptr %result, align 8, !dbg !76
  %v.i6418 = ptrtoint ptr %result17 to i64, !dbg !76
  %ret.ptr = inttoptr i64 %v.i6418 to ptr, !dbg !76
  ret ptr %ret.ptr, !dbg !76
}

define ptr @char_to_string(i64 %0) !dbg !53 {
entry:
  %c = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %c, align 8, !dbg !96
  %c1 = load i64, ptr %c, align 8, !dbg !96
  %eq = icmp eq i64 %c1, 47, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %c2 = load i64, ptr %c, align 8, !dbg !106
  %eq3 = icmp eq i64 %c2, 46, !dbg !106
  %eq.i644 = zext i1 %eq3 to i64, !dbg !106
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !106
  br i1 %cond5, label %then6, label %else7, !dbg !106

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !107

else7:                                            ; preds = %merge
  br label %merge8, !dbg !107

merge8:                                           ; preds = %else7
  %c9 = load i64, ptr %c, align 8, !dbg !107
  %eq10 = icmp eq i64 %c9, 95, !dbg !107
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !107
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !107
  br i1 %cond12, label %then13, label %else14, !dbg !107

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !108

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !108

merge15:                                          ; preds = %else14
  %c16 = load i64, ptr %c, align 8, !dbg !108
  %ge = icmp sge i64 %c16, 97, !dbg !108
  %ge.i64 = zext i1 %ge to i64, !dbg !108
  %and.l = trunc i64 %ge.i64 to i1, !dbg !108
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !108

and.rhs:                                          ; preds = %merge15
  %c17 = load i64, ptr %c, align 8, !dbg !108
  %le = icmp sle i64 %c17, 122, !dbg !108
  %le.i64 = zext i1 %le to i64, !dbg !108
  %and.r = trunc i64 %le.i64 to i1, !dbg !108
  br label %and.merge, !dbg !108

and.merge:                                        ; preds = %and.rhs, %merge15
  %and = phi i64 [ 0, %merge15 ], [ %le.i64, %and.rhs ], !dbg !108
  %cond18 = trunc i64 %and to i1, !dbg !108
  br i1 %cond18, label %then19, label %else20, !dbg !108

then19:                                           ; preds = %and.merge
  %c22 = load i64, ptr %c, align 8, !dbg !109
  %sub = sub i64 %c22, 97, !dbg !109
  %idx = alloca i64, align 8, !dbg !109
  store i64 %sub, ptr %idx, align 8, !dbg !109
    #dbg_declare(ptr %idx, !55, !DIExpression(), !110)
  %eq23 = icmp eq i64 %sub, 0, !dbg !109
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !109
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !109
  br i1 %cond25, label %then26, label %else27, !dbg !109

else20:                                           ; preds = %and.merge
  br label %merge21, !dbg !111

merge21:                                          ; preds = %else20, %merge178
  %ifval = phi i64 [ 0, %merge178 ], [ 0, %else20 ], !dbg !111
  %c179 = load i64, ptr %c, align 8, !dbg !111
  %ge180 = icmp sge i64 %c179, 65, !dbg !111
  %ge.i64181 = zext i1 %ge180 to i64, !dbg !111
  %and.l182 = trunc i64 %ge.i64181 to i1, !dbg !111
  br i1 %and.l182, label %and.rhs183, label %and.merge184, !dbg !111

then26:                                           ; preds = %then19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !112

else27:                                           ; preds = %then19
  br label %merge28, !dbg !112

merge28:                                          ; preds = %else27
  %eq29 = icmp eq i64 %sub, 1, !dbg !112
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !112
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !112
  br i1 %cond31, label %then32, label %else33, !dbg !112

then32:                                           ; preds = %merge28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !113

else33:                                           ; preds = %merge28
  br label %merge34, !dbg !113

merge34:                                          ; preds = %else33
  %eq35 = icmp eq i64 %sub, 2, !dbg !113
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !113
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !113
  br i1 %cond37, label %then38, label %else39, !dbg !113

then38:                                           ; preds = %merge34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !114

else39:                                           ; preds = %merge34
  br label %merge40, !dbg !114

merge40:                                          ; preds = %else39
  %eq41 = icmp eq i64 %sub, 3, !dbg !114
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !114
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !114
  br i1 %cond43, label %then44, label %else45, !dbg !114

then44:                                           ; preds = %merge40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !115

else45:                                           ; preds = %merge40
  br label %merge46, !dbg !115

merge46:                                          ; preds = %else45
  %eq47 = icmp eq i64 %sub, 4, !dbg !115
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !115
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !115
  br i1 %cond49, label %then50, label %else51, !dbg !115

then50:                                           ; preds = %merge46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !116

else51:                                           ; preds = %merge46
  br label %merge52, !dbg !116

merge52:                                          ; preds = %else51
  %eq53 = icmp eq i64 %sub, 5, !dbg !116
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !116
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !116
  br i1 %cond55, label %then56, label %else57, !dbg !116

then56:                                           ; preds = %merge52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !117

else57:                                           ; preds = %merge52
  br label %merge58, !dbg !117

merge58:                                          ; preds = %else57
  %eq59 = icmp eq i64 %sub, 6, !dbg !117
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !117
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !117
  br i1 %cond61, label %then62, label %else63, !dbg !117

then62:                                           ; preds = %merge58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !118

else63:                                           ; preds = %merge58
  br label %merge64, !dbg !118

merge64:                                          ; preds = %else63
  %eq65 = icmp eq i64 %sub, 7, !dbg !118
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !118
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !118
  br i1 %cond67, label %then68, label %else69, !dbg !118

then68:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !119

else69:                                           ; preds = %merge64
  br label %merge70, !dbg !119

merge70:                                          ; preds = %else69
  %eq71 = icmp eq i64 %sub, 8, !dbg !119
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !119
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !119
  br i1 %cond73, label %then74, label %else75, !dbg !119

then74:                                           ; preds = %merge70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !120

else75:                                           ; preds = %merge70
  br label %merge76, !dbg !120

merge76:                                          ; preds = %else75
  %eq77 = icmp eq i64 %sub, 9, !dbg !120
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !120
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !120
  br i1 %cond79, label %then80, label %else81, !dbg !120

then80:                                           ; preds = %merge76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !121

else81:                                           ; preds = %merge76
  br label %merge82, !dbg !121

merge82:                                          ; preds = %else81
  %eq83 = icmp eq i64 %sub, 10, !dbg !121
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !121
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !121
  br i1 %cond85, label %then86, label %else87, !dbg !121

then86:                                           ; preds = %merge82
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !122

else87:                                           ; preds = %merge82
  br label %merge88, !dbg !122

merge88:                                          ; preds = %else87
  %eq89 = icmp eq i64 %sub, 11, !dbg !122
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !122
  %cond91 = trunc i64 %eq.i6490 to i1, !dbg !122
  br i1 %cond91, label %then92, label %else93, !dbg !122

then92:                                           ; preds = %merge88
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !123

else93:                                           ; preds = %merge88
  br label %merge94, !dbg !123

merge94:                                          ; preds = %else93
  %eq95 = icmp eq i64 %sub, 12, !dbg !123
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !123
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !123
  br i1 %cond97, label %then98, label %else99, !dbg !123

then98:                                           ; preds = %merge94
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !124

else99:                                           ; preds = %merge94
  br label %merge100, !dbg !124

merge100:                                         ; preds = %else99
  %eq101 = icmp eq i64 %sub, 13, !dbg !124
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !124
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !124
  br i1 %cond103, label %then104, label %else105, !dbg !124

then104:                                          ; preds = %merge100
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !125

else105:                                          ; preds = %merge100
  br label %merge106, !dbg !125

merge106:                                         ; preds = %else105
  %eq107 = icmp eq i64 %sub, 14, !dbg !125
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !125
  %cond109 = trunc i64 %eq.i64108 to i1, !dbg !125
  br i1 %cond109, label %then110, label %else111, !dbg !125

then110:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !126

else111:                                          ; preds = %merge106
  br label %merge112, !dbg !126

merge112:                                         ; preds = %else111
  %eq113 = icmp eq i64 %sub, 15, !dbg !126
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !126
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !126
  br i1 %cond115, label %then116, label %else117, !dbg !126

then116:                                          ; preds = %merge112
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !127

else117:                                          ; preds = %merge112
  br label %merge118, !dbg !127

merge118:                                         ; preds = %else117
  %eq119 = icmp eq i64 %sub, 16, !dbg !127
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !127
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !127
  br i1 %cond121, label %then122, label %else123, !dbg !127

then122:                                          ; preds = %merge118
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !128

else123:                                          ; preds = %merge118
  br label %merge124, !dbg !128

merge124:                                         ; preds = %else123
  %eq125 = icmp eq i64 %sub, 17, !dbg !128
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !128
  %cond127 = trunc i64 %eq.i64126 to i1, !dbg !128
  br i1 %cond127, label %then128, label %else129, !dbg !128

then128:                                          ; preds = %merge124
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !129

else129:                                          ; preds = %merge124
  br label %merge130, !dbg !129

merge130:                                         ; preds = %else129
  %eq131 = icmp eq i64 %sub, 18, !dbg !129
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !129
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !129
  br i1 %cond133, label %then134, label %else135, !dbg !129

then134:                                          ; preds = %merge130
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !130

else135:                                          ; preds = %merge130
  br label %merge136, !dbg !130

merge136:                                         ; preds = %else135
  %eq137 = icmp eq i64 %sub, 19, !dbg !130
  %eq.i64138 = zext i1 %eq137 to i64, !dbg !130
  %cond139 = trunc i64 %eq.i64138 to i1, !dbg !130
  br i1 %cond139, label %then140, label %else141, !dbg !130

then140:                                          ; preds = %merge136
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !131

else141:                                          ; preds = %merge136
  br label %merge142, !dbg !131

merge142:                                         ; preds = %else141
  %eq143 = icmp eq i64 %sub, 20, !dbg !131
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !131
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !131
  br i1 %cond145, label %then146, label %else147, !dbg !131

then146:                                          ; preds = %merge142
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !132

else147:                                          ; preds = %merge142
  br label %merge148, !dbg !132

merge148:                                         ; preds = %else147
  %eq149 = icmp eq i64 %sub, 21, !dbg !132
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !132
  %cond151 = trunc i64 %eq.i64150 to i1, !dbg !132
  br i1 %cond151, label %then152, label %else153, !dbg !132

then152:                                          ; preds = %merge148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !133

else153:                                          ; preds = %merge148
  br label %merge154, !dbg !133

merge154:                                         ; preds = %else153
  %eq155 = icmp eq i64 %sub, 22, !dbg !133
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !133
  %cond157 = trunc i64 %eq.i64156 to i1, !dbg !133
  br i1 %cond157, label %then158, label %else159, !dbg !133

then158:                                          ; preds = %merge154
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !134

else159:                                          ; preds = %merge154
  br label %merge160, !dbg !134

merge160:                                         ; preds = %else159
  %eq161 = icmp eq i64 %sub, 23, !dbg !134
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !134
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !134
  br i1 %cond163, label %then164, label %else165, !dbg !134

then164:                                          ; preds = %merge160
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !135

else165:                                          ; preds = %merge160
  br label %merge166, !dbg !135

merge166:                                         ; preds = %else165
  %eq167 = icmp eq i64 %sub, 24, !dbg !135
  %eq.i64168 = zext i1 %eq167 to i64, !dbg !135
  %cond169 = trunc i64 %eq.i64168 to i1, !dbg !135
  br i1 %cond169, label %then170, label %else171, !dbg !135

then170:                                          ; preds = %merge166
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !136

else171:                                          ; preds = %merge166
  br label %merge172, !dbg !136

merge172:                                         ; preds = %else171
  %eq173 = icmp eq i64 %sub, 25, !dbg !136
  %eq.i64174 = zext i1 %eq173 to i64, !dbg !136
  %cond175 = trunc i64 %eq.i64174 to i1, !dbg !136
  br i1 %cond175, label %then176, label %else177, !dbg !136

then176:                                          ; preds = %merge172
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !111

else177:                                          ; preds = %merge172
  br label %merge178, !dbg !111

merge178:                                         ; preds = %else177
  br label %merge21, !dbg !111

and.rhs183:                                       ; preds = %merge21
  %c185 = load i64, ptr %c, align 8, !dbg !111
  %le186 = icmp sle i64 %c185, 90, !dbg !111
  %le.i64187 = zext i1 %le186 to i64, !dbg !111
  %and.r188 = trunc i64 %le.i64187 to i1, !dbg !111
  br label %and.merge184, !dbg !111

and.merge184:                                     ; preds = %and.rhs183, %merge21
  %and189 = phi i64 [ 0, %merge21 ], [ %le.i64187, %and.rhs183 ], !dbg !111
  %cond190 = trunc i64 %and189 to i1, !dbg !111
  br i1 %cond190, label %then191, label %else192, !dbg !111

then191:                                          ; preds = %and.merge184
  %c194 = load i64, ptr %c, align 8, !dbg !137
  %sub195 = sub i64 %c194, 65, !dbg !137
  %idx196 = alloca i64, align 8, !dbg !137
  store i64 %sub195, ptr %idx196, align 8, !dbg !137
    #dbg_declare(ptr %idx196, !56, !DIExpression(), !138)
  %eq197 = icmp eq i64 %sub195, 0, !dbg !137
  %eq.i64198 = zext i1 %eq197 to i64, !dbg !137
  %cond199 = trunc i64 %eq.i64198 to i1, !dbg !137
  br i1 %cond199, label %then200, label %else201, !dbg !137

else192:                                          ; preds = %and.merge184
  br label %merge193, !dbg !139

merge193:                                         ; preds = %else192, %merge352
  %ifval353 = phi i64 [ 0, %merge352 ], [ 0, %else192 ], !dbg !139
  %c354 = load i64, ptr %c, align 8, !dbg !139
  %ge355 = icmp sge i64 %c354, 48, !dbg !139
  %ge.i64356 = zext i1 %ge355 to i64, !dbg !139
  %and.l357 = trunc i64 %ge.i64356 to i1, !dbg !139
  br i1 %and.l357, label %and.rhs358, label %and.merge359, !dbg !139

then200:                                          ; preds = %then191
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !140

else201:                                          ; preds = %then191
  br label %merge202, !dbg !140

merge202:                                         ; preds = %else201
  %eq203 = icmp eq i64 %sub195, 1, !dbg !140
  %eq.i64204 = zext i1 %eq203 to i64, !dbg !140
  %cond205 = trunc i64 %eq.i64204 to i1, !dbg !140
  br i1 %cond205, label %then206, label %else207, !dbg !140

then206:                                          ; preds = %merge202
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !141

else207:                                          ; preds = %merge202
  br label %merge208, !dbg !141

merge208:                                         ; preds = %else207
  %eq209 = icmp eq i64 %sub195, 2, !dbg !141
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !141
  %cond211 = trunc i64 %eq.i64210 to i1, !dbg !141
  br i1 %cond211, label %then212, label %else213, !dbg !141

then212:                                          ; preds = %merge208
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !142

else213:                                          ; preds = %merge208
  br label %merge214, !dbg !142

merge214:                                         ; preds = %else213
  %eq215 = icmp eq i64 %sub195, 3, !dbg !142
  %eq.i64216 = zext i1 %eq215 to i64, !dbg !142
  %cond217 = trunc i64 %eq.i64216 to i1, !dbg !142
  br i1 %cond217, label %then218, label %else219, !dbg !142

then218:                                          ; preds = %merge214
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !143

else219:                                          ; preds = %merge214
  br label %merge220, !dbg !143

merge220:                                         ; preds = %else219
  %eq221 = icmp eq i64 %sub195, 4, !dbg !143
  %eq.i64222 = zext i1 %eq221 to i64, !dbg !143
  %cond223 = trunc i64 %eq.i64222 to i1, !dbg !143
  br i1 %cond223, label %then224, label %else225, !dbg !143

then224:                                          ; preds = %merge220
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !144

else225:                                          ; preds = %merge220
  br label %merge226, !dbg !144

merge226:                                         ; preds = %else225
  %eq227 = icmp eq i64 %sub195, 5, !dbg !144
  %eq.i64228 = zext i1 %eq227 to i64, !dbg !144
  %cond229 = trunc i64 %eq.i64228 to i1, !dbg !144
  br i1 %cond229, label %then230, label %else231, !dbg !144

then230:                                          ; preds = %merge226
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !145

else231:                                          ; preds = %merge226
  br label %merge232, !dbg !145

merge232:                                         ; preds = %else231
  %eq233 = icmp eq i64 %sub195, 6, !dbg !145
  %eq.i64234 = zext i1 %eq233 to i64, !dbg !145
  %cond235 = trunc i64 %eq.i64234 to i1, !dbg !145
  br i1 %cond235, label %then236, label %else237, !dbg !145

then236:                                          ; preds = %merge232
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !146

else237:                                          ; preds = %merge232
  br label %merge238, !dbg !146

merge238:                                         ; preds = %else237
  %eq239 = icmp eq i64 %sub195, 7, !dbg !146
  %eq.i64240 = zext i1 %eq239 to i64, !dbg !146
  %cond241 = trunc i64 %eq.i64240 to i1, !dbg !146
  br i1 %cond241, label %then242, label %else243, !dbg !146

then242:                                          ; preds = %merge238
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !147

else243:                                          ; preds = %merge238
  br label %merge244, !dbg !147

merge244:                                         ; preds = %else243
  %eq245 = icmp eq i64 %sub195, 8, !dbg !147
  %eq.i64246 = zext i1 %eq245 to i64, !dbg !147
  %cond247 = trunc i64 %eq.i64246 to i1, !dbg !147
  br i1 %cond247, label %then248, label %else249, !dbg !147

then248:                                          ; preds = %merge244
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !148

else249:                                          ; preds = %merge244
  br label %merge250, !dbg !148

merge250:                                         ; preds = %else249
  %eq251 = icmp eq i64 %sub195, 9, !dbg !148
  %eq.i64252 = zext i1 %eq251 to i64, !dbg !148
  %cond253 = trunc i64 %eq.i64252 to i1, !dbg !148
  br i1 %cond253, label %then254, label %else255, !dbg !148

then254:                                          ; preds = %merge250
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !149

else255:                                          ; preds = %merge250
  br label %merge256, !dbg !149

merge256:                                         ; preds = %else255
  %eq257 = icmp eq i64 %sub195, 10, !dbg !149
  %eq.i64258 = zext i1 %eq257 to i64, !dbg !149
  %cond259 = trunc i64 %eq.i64258 to i1, !dbg !149
  br i1 %cond259, label %then260, label %else261, !dbg !149

then260:                                          ; preds = %merge256
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !150

else261:                                          ; preds = %merge256
  br label %merge262, !dbg !150

merge262:                                         ; preds = %else261
  %eq263 = icmp eq i64 %sub195, 11, !dbg !150
  %eq.i64264 = zext i1 %eq263 to i64, !dbg !150
  %cond265 = trunc i64 %eq.i64264 to i1, !dbg !150
  br i1 %cond265, label %then266, label %else267, !dbg !150

then266:                                          ; preds = %merge262
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !151

else267:                                          ; preds = %merge262
  br label %merge268, !dbg !151

merge268:                                         ; preds = %else267
  %eq269 = icmp eq i64 %sub195, 12, !dbg !151
  %eq.i64270 = zext i1 %eq269 to i64, !dbg !151
  %cond271 = trunc i64 %eq.i64270 to i1, !dbg !151
  br i1 %cond271, label %then272, label %else273, !dbg !151

then272:                                          ; preds = %merge268
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !152

else273:                                          ; preds = %merge268
  br label %merge274, !dbg !152

merge274:                                         ; preds = %else273
  %eq275 = icmp eq i64 %sub195, 13, !dbg !152
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !152
  %cond277 = trunc i64 %eq.i64276 to i1, !dbg !152
  br i1 %cond277, label %then278, label %else279, !dbg !152

then278:                                          ; preds = %merge274
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !153

else279:                                          ; preds = %merge274
  br label %merge280, !dbg !153

merge280:                                         ; preds = %else279
  %eq281 = icmp eq i64 %sub195, 14, !dbg !153
  %eq.i64282 = zext i1 %eq281 to i64, !dbg !153
  %cond283 = trunc i64 %eq.i64282 to i1, !dbg !153
  br i1 %cond283, label %then284, label %else285, !dbg !153

then284:                                          ; preds = %merge280
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !154

else285:                                          ; preds = %merge280
  br label %merge286, !dbg !154

merge286:                                         ; preds = %else285
  %eq287 = icmp eq i64 %sub195, 15, !dbg !154
  %eq.i64288 = zext i1 %eq287 to i64, !dbg !154
  %cond289 = trunc i64 %eq.i64288 to i1, !dbg !154
  br i1 %cond289, label %then290, label %else291, !dbg !154

then290:                                          ; preds = %merge286
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !155

else291:                                          ; preds = %merge286
  br label %merge292, !dbg !155

merge292:                                         ; preds = %else291
  %eq293 = icmp eq i64 %sub195, 16, !dbg !155
  %eq.i64294 = zext i1 %eq293 to i64, !dbg !155
  %cond295 = trunc i64 %eq.i64294 to i1, !dbg !155
  br i1 %cond295, label %then296, label %else297, !dbg !155

then296:                                          ; preds = %merge292
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !156

else297:                                          ; preds = %merge292
  br label %merge298, !dbg !156

merge298:                                         ; preds = %else297
  %eq299 = icmp eq i64 %sub195, 17, !dbg !156
  %eq.i64300 = zext i1 %eq299 to i64, !dbg !156
  %cond301 = trunc i64 %eq.i64300 to i1, !dbg !156
  br i1 %cond301, label %then302, label %else303, !dbg !156

then302:                                          ; preds = %merge298
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !157

else303:                                          ; preds = %merge298
  br label %merge304, !dbg !157

merge304:                                         ; preds = %else303
  %eq305 = icmp eq i64 %sub195, 18, !dbg !157
  %eq.i64306 = zext i1 %eq305 to i64, !dbg !157
  %cond307 = trunc i64 %eq.i64306 to i1, !dbg !157
  br i1 %cond307, label %then308, label %else309, !dbg !157

then308:                                          ; preds = %merge304
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !158

else309:                                          ; preds = %merge304
  br label %merge310, !dbg !158

merge310:                                         ; preds = %else309
  %eq311 = icmp eq i64 %sub195, 19, !dbg !158
  %eq.i64312 = zext i1 %eq311 to i64, !dbg !158
  %cond313 = trunc i64 %eq.i64312 to i1, !dbg !158
  br i1 %cond313, label %then314, label %else315, !dbg !158

then314:                                          ; preds = %merge310
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !159

else315:                                          ; preds = %merge310
  br label %merge316, !dbg !159

merge316:                                         ; preds = %else315
  %eq317 = icmp eq i64 %sub195, 20, !dbg !159
  %eq.i64318 = zext i1 %eq317 to i64, !dbg !159
  %cond319 = trunc i64 %eq.i64318 to i1, !dbg !159
  br i1 %cond319, label %then320, label %else321, !dbg !159

then320:                                          ; preds = %merge316
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !160

else321:                                          ; preds = %merge316
  br label %merge322, !dbg !160

merge322:                                         ; preds = %else321
  %eq323 = icmp eq i64 %sub195, 21, !dbg !160
  %eq.i64324 = zext i1 %eq323 to i64, !dbg !160
  %cond325 = trunc i64 %eq.i64324 to i1, !dbg !160
  br i1 %cond325, label %then326, label %else327, !dbg !160

then326:                                          ; preds = %merge322
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !161

else327:                                          ; preds = %merge322
  br label %merge328, !dbg !161

merge328:                                         ; preds = %else327
  %eq329 = icmp eq i64 %sub195, 22, !dbg !161
  %eq.i64330 = zext i1 %eq329 to i64, !dbg !161
  %cond331 = trunc i64 %eq.i64330 to i1, !dbg !161
  br i1 %cond331, label %then332, label %else333, !dbg !161

then332:                                          ; preds = %merge328
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !162

else333:                                          ; preds = %merge328
  br label %merge334, !dbg !162

merge334:                                         ; preds = %else333
  %eq335 = icmp eq i64 %sub195, 23, !dbg !162
  %eq.i64336 = zext i1 %eq335 to i64, !dbg !162
  %cond337 = trunc i64 %eq.i64336 to i1, !dbg !162
  br i1 %cond337, label %then338, label %else339, !dbg !162

then338:                                          ; preds = %merge334
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !163

else339:                                          ; preds = %merge334
  br label %merge340, !dbg !163

merge340:                                         ; preds = %else339
  %eq341 = icmp eq i64 %sub195, 24, !dbg !163
  %eq.i64342 = zext i1 %eq341 to i64, !dbg !163
  %cond343 = trunc i64 %eq.i64342 to i1, !dbg !163
  br i1 %cond343, label %then344, label %else345, !dbg !163

then344:                                          ; preds = %merge340
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !164

else345:                                          ; preds = %merge340
  br label %merge346, !dbg !164

merge346:                                         ; preds = %else345
  %eq347 = icmp eq i64 %sub195, 25, !dbg !164
  %eq.i64348 = zext i1 %eq347 to i64, !dbg !164
  %cond349 = trunc i64 %eq.i64348 to i1, !dbg !164
  br i1 %cond349, label %then350, label %else351, !dbg !164

then350:                                          ; preds = %merge346
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), !dbg !139

else351:                                          ; preds = %merge346
  br label %merge352, !dbg !139

merge352:                                         ; preds = %else351
  br label %merge193, !dbg !139

and.rhs358:                                       ; preds = %merge193
  %c360 = load i64, ptr %c, align 8, !dbg !139
  %le361 = icmp sle i64 %c360, 57, !dbg !139
  %le.i64362 = zext i1 %le361 to i64, !dbg !139
  %and.r363 = trunc i64 %le.i64362 to i1, !dbg !139
  br label %and.merge359, !dbg !139

and.merge359:                                     ; preds = %and.rhs358, %merge193
  %and364 = phi i64 [ 0, %merge193 ], [ %le.i64362, %and.rhs358 ], !dbg !139
  %cond365 = trunc i64 %and364 to i1, !dbg !139
  br i1 %cond365, label %then366, label %else367, !dbg !139

then366:                                          ; preds = %and.merge359
  %c369 = load i64, ptr %c, align 8, !dbg !165
  %sub370 = sub i64 %c369, 48, !dbg !165
  %idx371 = alloca i64, align 8, !dbg !165
  store i64 %sub370, ptr %idx371, align 8, !dbg !165
    #dbg_declare(ptr %idx371, !57, !DIExpression(), !166)
  %eq372 = icmp eq i64 %sub370, 0, !dbg !165
  %eq.i64373 = zext i1 %eq372 to i64, !dbg !165
  %cond374 = trunc i64 %eq.i64373 to i1, !dbg !165
  br i1 %cond374, label %then375, label %else376, !dbg !165

else367:                                          ; preds = %and.merge359
  br label %merge368, !dbg !167

merge368:                                         ; preds = %else367, %merge431
  %ifval432 = phi i64 [ 0, %merge431 ], [ 0, %else367 ], !dbg !167
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !52

then375:                                          ; preds = %then366
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !168

else376:                                          ; preds = %then366
  br label %merge377, !dbg !168

merge377:                                         ; preds = %else376
  %eq378 = icmp eq i64 %sub370, 1, !dbg !168
  %eq.i64379 = zext i1 %eq378 to i64, !dbg !168
  %cond380 = trunc i64 %eq.i64379 to i1, !dbg !168
  br i1 %cond380, label %then381, label %else382, !dbg !168

then381:                                          ; preds = %merge377
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !169

else382:                                          ; preds = %merge377
  br label %merge383, !dbg !169

merge383:                                         ; preds = %else382
  %eq384 = icmp eq i64 %sub370, 2, !dbg !169
  %eq.i64385 = zext i1 %eq384 to i64, !dbg !169
  %cond386 = trunc i64 %eq.i64385 to i1, !dbg !169
  br i1 %cond386, label %then387, label %else388, !dbg !169

then387:                                          ; preds = %merge383
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !170

else388:                                          ; preds = %merge383
  br label %merge389, !dbg !170

merge389:                                         ; preds = %else388
  %eq390 = icmp eq i64 %sub370, 3, !dbg !170
  %eq.i64391 = zext i1 %eq390 to i64, !dbg !170
  %cond392 = trunc i64 %eq.i64391 to i1, !dbg !170
  br i1 %cond392, label %then393, label %else394, !dbg !170

then393:                                          ; preds = %merge389
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !171

else394:                                          ; preds = %merge389
  br label %merge395, !dbg !171

merge395:                                         ; preds = %else394
  %eq396 = icmp eq i64 %sub370, 4, !dbg !171
  %eq.i64397 = zext i1 %eq396 to i64, !dbg !171
  %cond398 = trunc i64 %eq.i64397 to i1, !dbg !171
  br i1 %cond398, label %then399, label %else400, !dbg !171

then399:                                          ; preds = %merge395
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !172

else400:                                          ; preds = %merge395
  br label %merge401, !dbg !172

merge401:                                         ; preds = %else400
  %eq402 = icmp eq i64 %sub370, 5, !dbg !172
  %eq.i64403 = zext i1 %eq402 to i64, !dbg !172
  %cond404 = trunc i64 %eq.i64403 to i1, !dbg !172
  br i1 %cond404, label %then405, label %else406, !dbg !172

then405:                                          ; preds = %merge401
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), !dbg !173

else406:                                          ; preds = %merge401
  br label %merge407, !dbg !173

merge407:                                         ; preds = %else406
  %eq408 = icmp eq i64 %sub370, 6, !dbg !173
  %eq.i64409 = zext i1 %eq408 to i64, !dbg !173
  %cond410 = trunc i64 %eq.i64409 to i1, !dbg !173
  br i1 %cond410, label %then411, label %else412, !dbg !173

then411:                                          ; preds = %merge407
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !174

else412:                                          ; preds = %merge407
  br label %merge413, !dbg !174

merge413:                                         ; preds = %else412
  %eq414 = icmp eq i64 %sub370, 7, !dbg !174
  %eq.i64415 = zext i1 %eq414 to i64, !dbg !174
  %cond416 = trunc i64 %eq.i64415 to i1, !dbg !174
  br i1 %cond416, label %then417, label %else418, !dbg !174

then417:                                          ; preds = %merge413
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !175

else418:                                          ; preds = %merge413
  br label %merge419, !dbg !175

merge419:                                         ; preds = %else418
  %eq420 = icmp eq i64 %sub370, 8, !dbg !175
  %eq.i64421 = zext i1 %eq420 to i64, !dbg !175
  %cond422 = trunc i64 %eq.i64421 to i1, !dbg !175
  br i1 %cond422, label %then423, label %else424, !dbg !175

then423:                                          ; preds = %merge419
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !176

else424:                                          ; preds = %merge419
  br label %merge425, !dbg !176

merge425:                                         ; preds = %else424
  %eq426 = icmp eq i64 %sub370, 9, !dbg !176
  %eq.i64427 = zext i1 %eq426 to i64, !dbg !176
  %cond428 = trunc i64 %eq.i64427 to i1, !dbg !176
  br i1 %cond428, label %then429, label %else430, !dbg !176

then429:                                          ; preds = %merge425
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !167

else430:                                          ; preds = %merge425
  br label %merge431, !dbg !167

merge431:                                         ; preds = %else430
  br label %merge368, !dbg !167
}

define i1 @str_ends_with(ptr %0, ptr %1) !dbg !177 {
entry:
  %s = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %s, align 8, !dbg !66
  %suffix = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %suffix, align 8, !dbg !66
  %s1 = load ptr, ptr %s, align 8, !dbg !183
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !183
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !183
  %call = call i64 @strlen(ptr %a.ptr), !dbg !183
  %s_len = alloca i64, align 8, !dbg !183
  store i64 %call, ptr %s_len, align 8, !dbg !183
    #dbg_declare(ptr %s_len, !179, !DIExpression(), !184)
  %suffix2 = load ptr, ptr %suffix, align 8, !dbg !185
  %v.i643 = ptrtoint ptr %suffix2 to i64, !dbg !185
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !185
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !185
  %sf_len = alloca i64, align 8, !dbg !185
  store i64 %call5, ptr %sf_len, align 8, !dbg !185
    #dbg_declare(ptr %sf_len, !180, !DIExpression(), !186)
  %gt = icmp sgt i64 %call5, %call, !dbg !185
  %gt.i64 = zext i1 %gt to i64, !dbg !185
  %cond = trunc i64 %gt.i64 to i1, !dbg !185
  br i1 %cond, label %then, label %else, !dbg !185

then:                                             ; preds = %entry
  ret i1 false, !dbg !187

else:                                             ; preds = %entry
  br label %merge, !dbg !187

merge:                                            ; preds = %else
  %offset = alloca i64, align 8, !dbg !188
  %sub = sub i64 %call, %call5, !dbg !188
  store i64 %sub, ptr %offset, align 8, !dbg !188
    #dbg_declare(ptr %offset, !181, !DIExpression(), !189)
  %i = alloca i64, align 8, !dbg !190
  store i64 0, ptr %i, align 8, !dbg !190
    #dbg_declare(ptr %i, !182, !DIExpression(), !191)
  br label %while.cond, !dbg !192

while.cond:                                       ; preds = %merge22, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !192
  %lt = icmp slt i64 %i6, %call5, !dbg !192
  %lt.i64 = zext i1 %lt to i64, !dbg !192
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !192
  br i1 %cond7, label %while.body, label %while.end, !dbg !192

while.body:                                       ; preds = %while.cond
  %s8 = load ptr, ptr %s, align 8, !dbg !192
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !192
  %offset10 = load i64, ptr %offset, align 8, !dbg !192
  %i11 = load i64, ptr %i, align 8, !dbg !192
  %add = add i64 %offset10, %i11, !dbg !192
  %a.ptr12 = inttoptr i64 %v.i649 to ptr, !dbg !192
  %call13 = call i64 @byte_at(ptr %a.ptr12, i64 %add), !dbg !192
  %suffix14 = load ptr, ptr %suffix, align 8, !dbg !192
  %v.i6415 = ptrtoint ptr %suffix14 to i64, !dbg !192
  %i16 = load i64, ptr %i, align 8, !dbg !192
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !192
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %i16), !dbg !192
  %ne = icmp ne i64 %call13, %call18, !dbg !192
  %ne.i64 = zext i1 %ne to i64, !dbg !192
  %cond19 = trunc i64 %ne.i64 to i1, !dbg !192
  br i1 %cond19, label %then20, label %else21, !dbg !192

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !193

then20:                                           ; preds = %while.body
  ret i1 false, !dbg !194

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !194

merge22:                                          ; preds = %else21
  %i23 = load i64, ptr %i, align 8, !dbg !195
  %add24 = add i64 %i23, 1, !dbg !195
  store i64 %add24, ptr %i, align 8, !dbg !195
  br label %while.cond, !dbg !195
}

define ptr @make_module_entry(ptr %0, ptr %1, ptr %2) !dbg !196 {
entry:
  %path = alloca ptr, align 8, !dbg !193
  store ptr %0, ptr %path, align 8, !dbg !193
  %imports = alloca i64, align 8, !dbg !193
  store ptr %1, ptr %imports, align 8, !dbg !193
  %source_root = alloca ptr, align 8, !dbg !193
  store ptr %2, ptr %source_root, align 8, !dbg !193
  %path1 = load ptr, ptr %path, align 8, !dbg !199
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !199
  %source_root2 = load ptr, ptr %source_root, align 8, !dbg !199
  %v.i643 = ptrtoint ptr %source_root2 to i64, !dbg !199
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !199
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !199
  %call = call ptr @module_name_from_path(ptr %a.ptr, ptr %a.ptr4), !dbg !199
  %r.nat = ptrtoint ptr %call to i64, !dbg !199
  %name = alloca i64, align 8, !dbg !199
  store i64 %r.nat, ptr %name, align 8, !dbg !199
    #dbg_declare(ptr %name, !198, !DIExpression(), !200)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !201
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !201
  store i64 %r.nat, ptr %field, align 8, !dbg !201
  %path5 = load ptr, ptr %path, align 8, !dbg !201
  %v.i646 = ptrtoint ptr %path5 to i64, !dbg !201
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !201
  store i64 %v.i646, ptr %field7, align 8, !dbg !201
  %imports8 = load i64, ptr %imports, align 8, !dbg !201
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !201
  store i64 %imports8, ptr %field9, align 8, !dbg !201
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !201
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !201
  ret ptr %ret.ptr, !dbg !201
}

declare noalias ptr @malloc(i32)

define ptr @find_module_path(ptr %0, ptr %1) !dbg !202 {
entry:
  %entries = alloca ptr, align 8, !dbg !201
  store ptr %0, ptr %entries, align 8, !dbg !201
  %name = alloca ptr, align 8, !dbg !201
  store ptr %1, ptr %name, align 8, !dbg !201
  %entries1 = load i64, ptr %entries, align 8, !dbg !206
  %call = call i64 @List.len(i64 %entries1), !dbg !206
  %count = alloca i64, align 8, !dbg !206
  store i64 %call, ptr %count, align 8, !dbg !206
    #dbg_declare(ptr %count, !204, !DIExpression(), !207)
  %i = alloca i64, align 8, !dbg !208
  store i64 0, ptr %i, align 8, !dbg !208
    #dbg_declare(ptr %i, !205, !DIExpression(), !209)
  br label %while.cond, !dbg !210

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !210
  %lt = icmp slt i64 %i2, %call, !dbg !210
  %lt.i64 = zext i1 %lt to i64, !dbg !210
  %cond = trunc i64 %lt.i64 to i1, !dbg !210
  br i1 %cond, label %while.body, label %while.end, !dbg !210

while.body:                                       ; preds = %while.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !210
  %i4 = load i64, ptr %i, align 8, !dbg !210
  %idx = call i64 @List.__index(i64 %entries3, i64 %i4), !dbg !210
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !210
  %name5 = load i64, ptr %field, align 8, !dbg !210
  %name6 = load ptr, ptr %name, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %name6 to i64, !dbg !210
  %call7 = call i64 @str_eq(i64 %name5, i64 %v.i64), !dbg !210
  %cond8 = trunc i64 %call7 to i1, !dbg !210
  br i1 %cond8, label %then, label %else, !dbg !210

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !211

then:                                             ; preds = %while.body
  %entries9 = load i64, ptr %entries, align 8, !dbg !212
  %i10 = load i64, ptr %i, align 8, !dbg !212
  %idx11 = call i64 @List.__index(i64 %entries9, i64 %i10), !dbg !212
  %s.ptr12 = inttoptr i64 %idx11 to ptr, !dbg !212
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !212
  %path = load i64, ptr %field13, align 8, !dbg !212
  %ret.ptr = inttoptr i64 %path to ptr, !dbg !212
  ret ptr %ret.ptr, !dbg !212

else:                                             ; preds = %while.body
  br label %merge, !dbg !212

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !213
  %add = add i64 %i14, 1, !dbg !213
  store i64 %add, ptr %i, align 8, !dbg !213
  br label %while.cond, !dbg !213
}

declare i64 @str_eq(ptr, ptr)

define ptr @topo_sort(ptr %0) !dbg !214 {
entry:
  %entries = alloca ptr, align 8, !dbg !211
  store ptr %0, ptr %entries, align 8, !dbg !211
  %entries1 = load i64, ptr %entries, align 8, !dbg !221
  %call = call i64 @List.len(i64 %entries1), !dbg !221
  %count = alloca i64, align 8, !dbg !221
  store i64 %call, ptr %count, align 8, !dbg !221
    #dbg_declare(ptr %count, !216, !DIExpression(), !222)
  %order = alloca i64, align 8, !dbg !223
  %call2 = call i64 @List.new(), !dbg !223
  store i64 %call2, ptr %order, align 8, !dbg !223
    #dbg_declare(ptr %order, !217, !DIExpression(), !224)
  %errors = alloca i64, align 8, !dbg !225
  %call3 = call i64 @List.new(), !dbg !225
  store i64 %call3, ptr %errors, align 8, !dbg !225
    #dbg_declare(ptr %errors, !218, !DIExpression(), !226)
  %visited = alloca i64, align 8, !dbg !227
  %call4 = call i64 @List.new(), !dbg !227
  store i64 %call4, ptr %visited, align 8, !dbg !227
    #dbg_declare(ptr %visited, !219, !DIExpression(), !228)
  %i = alloca i64, align 8, !dbg !229
  store i64 0, ptr %i, align 8, !dbg !229
    #dbg_declare(ptr %i, !220, !DIExpression(), !230)
  br label %while.cond, !dbg !231

while.cond:                                       ; preds = %while.body, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !231
  %lt = icmp slt i64 %i5, %call, !dbg !231
  %lt.i64 = zext i1 %lt to i64, !dbg !231
  %cond = trunc i64 %lt.i64 to i1, !dbg !231
  br i1 %cond, label %while.body, label %while.end, !dbg !231

while.body:                                       ; preds = %while.cond
  %visited6 = load i64, ptr %visited, align 8, !dbg !231
  %call7 = call i64 @List.push(i64 %visited6, i64 0), !dbg !231
  %i8 = load i64, ptr %i, align 8, !dbg !232
  %add = add i64 %i8, 1, !dbg !232
  store i64 %add, ptr %i, align 8, !dbg !232
  br label %while.cond, !dbg !232

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !233
  br label %while.cond9, !dbg !234

while.cond9:                                      ; preds = %merge, %while.end
  %i12 = load i64, ptr %i, align 8, !dbg !234
  %lt13 = icmp slt i64 %i12, %call, !dbg !234
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !234
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !234
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !234

while.body10:                                     ; preds = %while.cond9
  %visited16 = load i64, ptr %visited, align 8, !dbg !234
  %i17 = load i64, ptr %i, align 8, !dbg !234
  %idx = call i64 @List.__index(i64 %visited16, i64 %i17), !dbg !234
  %eq = icmp eq i64 %idx, 0, !dbg !234
  %eq.i64 = zext i1 %eq to i64, !dbg !234
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !234
  br i1 %cond18, label %then, label %else, !dbg !234

while.end11:                                      ; preds = %while.cond9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !235
  %order29 = load i64, ptr %order, align 8, !dbg !235
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !235
  store i64 %order29, ptr %field, align 8, !dbg !235
  %errors30 = load i64, ptr %errors, align 8, !dbg !235
  %field31 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !235
  store i64 %errors30, ptr %field31, align 8, !dbg !235
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !235
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !235
  ret ptr %ret.ptr, !dbg !235

then:                                             ; preds = %while.body10
  %entries19 = load i64, ptr %entries, align 8, !dbg !234
  %i20 = load i64, ptr %i, align 8, !dbg !234
  %visited21 = load i64, ptr %visited, align 8, !dbg !234
  %order22 = load i64, ptr %order, align 8, !dbg !234
  %errors23 = load i64, ptr %errors, align 8, !dbg !234
  %a.ptr = inttoptr i64 %entries19 to ptr, !dbg !234
  %a.ptr24 = inttoptr i64 %visited21 to ptr, !dbg !234
  %a.ptr25 = inttoptr i64 %order22 to ptr, !dbg !234
  %a.ptr26 = inttoptr i64 %errors23 to ptr, !dbg !234
  call void @topo_visit(ptr %a.ptr, i64 %i20, ptr %a.ptr24, ptr %a.ptr25, ptr %a.ptr26), !dbg !234
  br label %merge, !dbg !234

else:                                             ; preds = %while.body10
  br label %merge, !dbg !234

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !234
  %i27 = load i64, ptr %i, align 8, !dbg !236
  %add28 = add i64 %i27, 1, !dbg !236
  store i64 %add28, ptr %i, align 8, !dbg !236
  br label %while.cond9, !dbg !236
}

define internal void @topo_visit(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !237 {
entry:
  %entries = alloca ptr, align 8, !dbg !235
  store ptr %0, ptr %entries, align 8, !dbg !235
  %idx = alloca i64, align 8, !dbg !235
  store i64 %1, ptr %idx, align 8, !dbg !235
  %visited = alloca ptr, align 8, !dbg !235
  store ptr %2, ptr %visited, align 8, !dbg !235
  %order = alloca ptr, align 8, !dbg !235
  store ptr %3, ptr %order, align 8, !dbg !235
  %errors = alloca ptr, align 8, !dbg !235
  store ptr %4, ptr %errors, align 8, !dbg !235
  %visited1 = load i64, ptr %visited, align 8, !dbg !235
  %idx2 = load i64, ptr %idx, align 8, !dbg !235
  %idx3 = call i64 @List.__index(i64 %visited1, i64 %idx2), !dbg !235
  %eq = icmp eq i64 %idx3, 2, !dbg !235
  %eq.i64 = zext i1 %eq to i64, !dbg !235
  %cond = trunc i64 %eq.i64 to i1, !dbg !235
  br i1 %cond, label %then, label %else, !dbg !235

then:                                             ; preds = %entry
  ret void, !dbg !245

else:                                             ; preds = %entry
  br label %merge, !dbg !245

merge:                                            ; preds = %else
  %visited4 = load i64, ptr %visited, align 8, !dbg !245
  %idx5 = load i64, ptr %idx, align 8, !dbg !245
  %idx6 = call i64 @List.__index(i64 %visited4, i64 %idx5), !dbg !245
  %eq7 = icmp eq i64 %idx6, 1, !dbg !245
  %eq.i648 = zext i1 %eq7 to i64, !dbg !245
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !245
  br i1 %cond9, label %then10, label %else11, !dbg !245

then10:                                           ; preds = %merge
  %msg = alloca ptr, align 8, !dbg !246
  %entries13 = load i64, ptr %entries, align 8, !dbg !246
  %idx14 = load i64, ptr %idx, align 8, !dbg !246
  %idx15 = call i64 @List.__index(i64 %entries13, i64 %idx14), !dbg !246
  %s.ptr = inttoptr i64 %idx15 to ptr, !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !246
  %name = load i64, ptr %field, align 8, !dbg !246
  %a.ptr = inttoptr i64 %name to ptr, !dbg !246
  %call = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !246
  %r.nat = ptrtoint ptr %call to i64, !dbg !246
  store i64 %r.nat, ptr %msg, align 8, !dbg !246
    #dbg_declare(ptr %msg, !239, !DIExpression(), !247)
  %msg16 = load ptr, ptr %msg, align 8, !dbg !248
  %v.i64 = ptrtoint ptr %msg16 to i64, !dbg !248
  %a.ptr17 = inttoptr i64 %v.i64 to ptr, !dbg !248
  %call18 = call ptr @__vela_string_concat(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !248
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !248
  store i64 %r.nat19, ptr %msg, align 8, !dbg !248
  %errors20 = load i64, ptr %errors, align 8, !dbg !248
  %msg21 = load ptr, ptr %msg, align 8, !dbg !248
  %v.i6422 = ptrtoint ptr %msg21 to i64, !dbg !248
  %call23 = call i64 @List.push(i64 %errors20, i64 %v.i6422), !dbg !248
  ret void, !dbg !249

else11:                                           ; preds = %merge
  br label %merge12, !dbg !249

merge12:                                          ; preds = %else11
  %visited24 = load i64, ptr %visited, align 8, !dbg !250
  %idx25 = load i64, ptr %idx, align 8, !dbg !250
  %idx26 = call i64 @List.__index(i64 %visited24, i64 %idx25), !dbg !250
  %entries27 = load i64, ptr %entries, align 8, !dbg !251
  %idx28 = load i64, ptr %idx, align 8, !dbg !251
  %idx29 = call i64 @List.__index(i64 %entries27, i64 %idx28), !dbg !251
  %s.ptr30 = inttoptr i64 %idx29 to ptr, !dbg !251
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !251
  %imports = load i64, ptr %field31, align 8, !dbg !251
  %imports32 = alloca i64, align 8, !dbg !251
  store i64 %imports, ptr %imports32, align 8, !dbg !251
    #dbg_declare(ptr %imports32, !240, !DIExpression(), !252)
  %call33 = call i64 @List.len(i64 %imports), !dbg !253
  %imp_count = alloca i64, align 8, !dbg !253
  store i64 %call33, ptr %imp_count, align 8, !dbg !253
    #dbg_declare(ptr %imp_count, !241, !DIExpression(), !254)
  %i = alloca i64, align 8, !dbg !255
  store i64 0, ptr %i, align 8, !dbg !255
    #dbg_declare(ptr %i, !242, !DIExpression(), !256)
  br label %while.cond, !dbg !257

while.cond:                                       ; preds = %merge49, %merge12
  %i34 = load i64, ptr %i, align 8, !dbg !257
  %lt = icmp slt i64 %i34, %call33, !dbg !257
  %lt.i64 = zext i1 %lt to i64, !dbg !257
  %cond35 = trunc i64 %lt.i64 to i1, !dbg !257
  br i1 %cond35, label %while.body, label %while.end, !dbg !257

while.body:                                       ; preds = %while.cond
  %i36 = load i64, ptr %i, align 8, !dbg !258
  %idx37 = call i64 @List.__index(i64 %imports, i64 %i36), !dbg !258
  %dep_name = alloca i64, align 8, !dbg !258
  store i64 %idx37, ptr %dep_name, align 8, !dbg !258
    #dbg_declare(ptr %dep_name, !243, !DIExpression(), !259)
  %entries38 = load i64, ptr %entries, align 8, !dbg !260
  %a.ptr39 = inttoptr i64 %entries38 to ptr, !dbg !260
  %a.ptr40 = inttoptr i64 %idx37 to ptr, !dbg !260
  %call41 = call i64 @find_module_index(ptr %a.ptr39, ptr %a.ptr40), !dbg !260
  %dep_idx = alloca i64, align 8, !dbg !260
  store i64 %call41, ptr %dep_idx, align 8, !dbg !260
    #dbg_declare(ptr %dep_idx, !244, !DIExpression(), !261)
  %entries42 = load i64, ptr %entries, align 8, !dbg !260
  %call43 = call i64 @List.len(i64 %entries42), !dbg !260
  %lt44 = icmp slt i64 %call41, %call43, !dbg !260
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !260
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !260
  br i1 %cond46, label %then47, label %else48, !dbg !260

while.end:                                        ; preds = %while.cond
  %visited59 = load i64, ptr %visited, align 8, !dbg !262
  %idx60 = load i64, ptr %idx, align 8, !dbg !262
  %idx61 = call i64 @List.__index(i64 %visited59, i64 %idx60), !dbg !262
  %order62 = load i64, ptr %order, align 8, !dbg !262
  %entries63 = load i64, ptr %entries, align 8, !dbg !262
  %idx64 = load i64, ptr %idx, align 8, !dbg !262
  %idx65 = call i64 @List.__index(i64 %entries63, i64 %idx64), !dbg !262
  %s.ptr66 = inttoptr i64 %idx65 to ptr, !dbg !262
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !262
  %path = load i64, ptr %field67, align 8, !dbg !262
  %call68 = call i64 @List.push(i64 %order62, i64 %path), !dbg !262
  ret void, !dbg !262

then47:                                           ; preds = %while.body
  %entries50 = load i64, ptr %entries, align 8, !dbg !260
  %visited51 = load i64, ptr %visited, align 8, !dbg !260
  %order52 = load i64, ptr %order, align 8, !dbg !260
  %errors53 = load i64, ptr %errors, align 8, !dbg !260
  %a.ptr54 = inttoptr i64 %entries50 to ptr, !dbg !260
  %a.ptr55 = inttoptr i64 %visited51 to ptr, !dbg !260
  %a.ptr56 = inttoptr i64 %order52 to ptr, !dbg !260
  %a.ptr57 = inttoptr i64 %errors53 to ptr, !dbg !260
  call void @topo_visit(ptr %a.ptr54, i64 %call41, ptr %a.ptr55, ptr %a.ptr56, ptr %a.ptr57), !dbg !260
  br label %merge49, !dbg !260

else48:                                           ; preds = %while.body
  br label %merge49, !dbg !260

merge49:                                          ; preds = %else48, %then47
  %ifval = phi i64 [ 0, %then47 ], [ 0, %else48 ], !dbg !260
  %i58 = load i64, ptr %i, align 8, !dbg !263
  %add = add i64 %i58, 1, !dbg !263
  store i64 %add, ptr %i, align 8, !dbg !263
  br label %while.cond, !dbg !263
}

define internal i64 @find_module_index(ptr %0, ptr %1) !dbg !264 {
entry:
  %entries = alloca ptr, align 8, !dbg !262
  store ptr %0, ptr %entries, align 8, !dbg !262
  %name = alloca ptr, align 8, !dbg !262
  store ptr %1, ptr %name, align 8, !dbg !262
  %entries1 = load i64, ptr %entries, align 8, !dbg !268
  %call = call i64 @List.len(i64 %entries1), !dbg !268
  %count = alloca i64, align 8, !dbg !268
  store i64 %call, ptr %count, align 8, !dbg !268
    #dbg_declare(ptr %count, !266, !DIExpression(), !269)
  %i = alloca i64, align 8, !dbg !270
  store i64 0, ptr %i, align 8, !dbg !270
    #dbg_declare(ptr %i, !267, !DIExpression(), !271)
  br label %while.cond, !dbg !272

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !272
  %lt = icmp slt i64 %i2, %call, !dbg !272
  %lt.i64 = zext i1 %lt to i64, !dbg !272
  %cond = trunc i64 %lt.i64 to i1, !dbg !272
  br i1 %cond, label %while.body, label %while.end, !dbg !272

while.body:                                       ; preds = %while.cond
  %entries3 = load i64, ptr %entries, align 8, !dbg !272
  %i4 = load i64, ptr %i, align 8, !dbg !272
  %idx = call i64 @List.__index(i64 %entries3, i64 %i4), !dbg !272
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !272
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !272
  %name5 = load i64, ptr %field, align 8, !dbg !272
  %name6 = load ptr, ptr %name, align 8, !dbg !272
  %v.i64 = ptrtoint ptr %name6 to i64, !dbg !272
  %call7 = call i64 @str_eq(i64 %name5, i64 %v.i64), !dbg !272
  %cond8 = trunc i64 %call7 to i1, !dbg !272
  br i1 %cond8, label %then, label %else, !dbg !272

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !273

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !274
  ret i64 %i9, !dbg !274

else:                                             ; preds = %while.body
  br label %merge, !dbg !274

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !275
  %add = add i64 %i10, 1, !dbg !275
  store i64 %add, ptr %i, align 8, !dbg !275
  br label %while.cond, !dbg !275
}

define internal i1 @list_contains(ptr %0, ptr %1) !dbg !276 {
entry:
  %list = alloca ptr, align 8, !dbg !273
  store ptr %0, ptr %list, align 8, !dbg !273
  %val = alloca ptr, align 8, !dbg !273
  store ptr %1, ptr %val, align 8, !dbg !273
  %list1 = load i64, ptr %list, align 8, !dbg !280
  %call = call i64 @List.len(i64 %list1), !dbg !280
  %count = alloca i64, align 8, !dbg !280
  store i64 %call, ptr %count, align 8, !dbg !280
    #dbg_declare(ptr %count, !278, !DIExpression(), !281)
  %i = alloca i64, align 8, !dbg !282
  store i64 0, ptr %i, align 8, !dbg !282
    #dbg_declare(ptr %i, !279, !DIExpression(), !283)
  br label %while.cond, !dbg !284

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !284
  %lt = icmp slt i64 %i2, %call, !dbg !284
  %lt.i64 = zext i1 %lt to i64, !dbg !284
  %cond = trunc i64 %lt.i64 to i1, !dbg !284
  br i1 %cond, label %while.body, label %while.end, !dbg !284

while.body:                                       ; preds = %while.cond
  %list3 = load i64, ptr %list, align 8, !dbg !284
  %i4 = load i64, ptr %i, align 8, !dbg !284
  %idx = call i64 @List.__index(i64 %list3, i64 %i4), !dbg !284
  %val5 = load ptr, ptr %val, align 8, !dbg !284
  %v.i64 = ptrtoint ptr %val5 to i64, !dbg !284
  %call6 = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !284
  %cond7 = trunc i64 %call6 to i1, !dbg !284
  br i1 %cond7, label %then, label %else, !dbg !284

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !285

then:                                             ; preds = %while.body
  ret i1 true, !dbg !286

else:                                             ; preds = %while.body
  br label %merge, !dbg !286

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !287
  %add = add i64 %i8, 1, !dbg !287
  store i64 %add, ptr %i, align 8, !dbg !287
  br label %while.cond, !dbg !287
}

define ptr @check_unresolved(ptr %0) !dbg !288 {
entry:
  %entries = alloca ptr, align 8, !dbg !285
  store ptr %0, ptr %entries, align 8, !dbg !285
  %unresolved = alloca i64, align 8, !dbg !299
  %call = call i64 @List.new(), !dbg !299
  store i64 %call, ptr %unresolved, align 8, !dbg !299
    #dbg_declare(ptr %unresolved, !290, !DIExpression(), !300)
  %entries1 = load i64, ptr %entries, align 8, !dbg !301
  %call2 = call i64 @List.len(i64 %entries1), !dbg !301
  %count = alloca i64, align 8, !dbg !301
  store i64 %call2, ptr %count, align 8, !dbg !301
    #dbg_declare(ptr %count, !291, !DIExpression(), !302)
  %i = alloca i64, align 8, !dbg !303
  store i64 0, ptr %i, align 8, !dbg !303
    #dbg_declare(ptr %i, !292, !DIExpression(), !304)
  br label %while.cond, !dbg !305

while.cond:                                       ; preds = %while.end10, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !305
  %lt = icmp slt i64 %i3, %call2, !dbg !305
  %lt.i64 = zext i1 %lt to i64, !dbg !305
  %cond = trunc i64 %lt.i64 to i1, !dbg !305
  br i1 %cond, label %while.body, label %while.end, !dbg !305

while.body:                                       ; preds = %while.cond
  %entries4 = load i64, ptr %entries, align 8, !dbg !306
  %i5 = load i64, ptr %i, align 8, !dbg !306
  %idx = call i64 @List.__index(i64 %entries4, i64 %i5), !dbg !306
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !306
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !306
  %imports = load i64, ptr %field, align 8, !dbg !306
  %imports6 = alloca i64, align 8, !dbg !306
  store i64 %imports, ptr %imports6, align 8, !dbg !306
    #dbg_declare(ptr %imports6, !293, !DIExpression(), !307)
  %call7 = call i64 @List.len(i64 %imports), !dbg !308
  %imp_count = alloca i64, align 8, !dbg !308
  store i64 %call7, ptr %imp_count, align 8, !dbg !308
    #dbg_declare(ptr %imp_count, !294, !DIExpression(), !309)
  %j = alloca i64, align 8, !dbg !310
  store i64 0, ptr %j, align 8, !dbg !310
    #dbg_declare(ptr %j, !295, !DIExpression(), !311)
  br label %while.cond8, !dbg !312

while.end:                                        ; preds = %while.cond
  %unresolved47 = load i64, ptr %unresolved, align 8, !dbg !313
  %ret.ptr = inttoptr i64 %unresolved47 to ptr, !dbg !313
  ret ptr %ret.ptr, !dbg !313

while.cond8:                                      ; preds = %merge, %while.body
  %j11 = load i64, ptr %j, align 8, !dbg !312
  %lt12 = icmp slt i64 %j11, %call7, !dbg !312
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !312
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !312
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !312

while.body9:                                      ; preds = %while.cond8
  %j15 = load i64, ptr %j, align 8, !dbg !314
  %idx16 = call i64 @List.__index(i64 %imports, i64 %j15), !dbg !314
  %dep_name = alloca i64, align 8, !dbg !314
  store i64 %idx16, ptr %dep_name, align 8, !dbg !314
    #dbg_declare(ptr %dep_name, !296, !DIExpression(), !315)
  %entries17 = load i64, ptr %entries, align 8, !dbg !316
  %a.ptr = inttoptr i64 %entries17 to ptr, !dbg !316
  %a.ptr18 = inttoptr i64 %idx16 to ptr, !dbg !316
  %call19 = call ptr @find_module_path(ptr %a.ptr, ptr %a.ptr18), !dbg !316
  %r.nat = ptrtoint ptr %call19 to i64, !dbg !316
  %dep_path = alloca i64, align 8, !dbg !316
  store i64 %r.nat, ptr %dep_path, align 8, !dbg !316
    #dbg_declare(ptr %dep_path, !297, !DIExpression(), !317)
  %call20 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !316
  %cond21 = trunc i64 %call20 to i1, !dbg !316
  br i1 %cond21, label %then, label %else, !dbg !316

while.end10:                                      ; preds = %while.cond8
  %i45 = load i64, ptr %i, align 8, !dbg !318
  %add46 = add i64 %i45, 1, !dbg !318
  store i64 %add46, ptr %i, align 8, !dbg !318
  br label %while.cond, !dbg !318

then:                                             ; preds = %while.body9
  %msg = alloca ptr, align 8, !dbg !319
  %entries22 = load i64, ptr %entries, align 8, !dbg !319
  %i23 = load i64, ptr %i, align 8, !dbg !319
  %idx24 = call i64 @List.__index(i64 %entries22, i64 %i23), !dbg !319
  %s.ptr25 = inttoptr i64 %idx24 to ptr, !dbg !319
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !319
  %path = load i64, ptr %field26, align 8, !dbg !319
  %a.ptr27 = inttoptr i64 %path to ptr, !dbg !319
  %call28 = call ptr @__vela_string_concat(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !319
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !319
  store i64 %r.nat29, ptr %msg, align 8, !dbg !319
    #dbg_declare(ptr %msg, !298, !DIExpression(), !320)
  %msg30 = load ptr, ptr %msg, align 8, !dbg !321
  %v.i64 = ptrtoint ptr %msg30 to i64, !dbg !321
  %a.ptr31 = inttoptr i64 %v.i64 to ptr, !dbg !321
  %a.ptr32 = inttoptr i64 %idx16 to ptr, !dbg !321
  %call33 = call ptr @__vela_string_concat(ptr %a.ptr31, ptr %a.ptr32), !dbg !321
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !321
  store i64 %r.nat34, ptr %msg, align 8, !dbg !321
  %msg35 = load ptr, ptr %msg, align 8, !dbg !322
  %v.i6436 = ptrtoint ptr %msg35 to i64, !dbg !322
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !322
  %call38 = call ptr @__vela_string_concat(ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !322
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !322
  store i64 %r.nat39, ptr %msg, align 8, !dbg !322
  %unresolved40 = load i64, ptr %unresolved, align 8, !dbg !322
  %msg41 = load ptr, ptr %msg, align 8, !dbg !322
  %v.i6442 = ptrtoint ptr %msg41 to i64, !dbg !322
  %call43 = call i64 @List.push(i64 %unresolved40, i64 %v.i6442), !dbg !322
  br label %merge, !dbg !322

else:                                             ; preds = %while.body9
  br label %merge, !dbg !322

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call43, %then ], [ 0, %else ], !dbg !322
  %j44 = load i64, ptr %j, align 8, !dbg !323
  %add = add i64 %j44, 1, !dbg !323
  store i64 %add, ptr %j, align 8, !dbg !323
  br label %while.cond8, !dbg !323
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
!19 = !DILocation(line: 49, scope: !2)
!20 = !DILocation(line: 50, column: 5, scope: !2)
!21 = !DILocation(line: 50, scope: !2)
!22 = !DILocation(line: 53, column: 5, scope: !2)
!23 = !DILocation(line: 53, scope: !2)
!24 = !DILocation(line: 56, column: 19, scope: !2)
!25 = !DILocation(line: 61, column: 5, scope: !2)
!26 = !DILocation(line: 61, scope: !2)
!27 = !DILocation(line: 63, column: 9, scope: !2)
!28 = !DILocation(line: 63, scope: !2)
!29 = !DILocation(line: 64, column: 9, scope: !2)
!30 = !DILocation(line: 64, scope: !2)
!31 = !DILocation(line: 65, column: 9, scope: !2)
!32 = !DILocation(line: 65, scope: !2)
!33 = !DILocation(line: 68, column: 17, scope: !2)
!34 = !DILocation(line: 73, column: 5, scope: !2)
!35 = !DILocation(line: 73, scope: !2)
!36 = !DILocation(line: 74, column: 5, scope: !2)
!37 = !DILocation(line: 74, scope: !2)
!38 = !DILocation(line: 75, column: 5, scope: !2)
!39 = !DILocation(line: 75, scope: !2)
!40 = !DILocation(line: 76, column: 5, scope: !2)
!41 = !DILocation(line: 84, column: 11, scope: !2)
!42 = !DILocation(line: 82, column: 23, scope: !2)
!43 = !DILocation(line: 90, column: 5, scope: !2)
!44 = !DILocation(line: 90, scope: !2)
!45 = !DILocation(line: 92, column: 9, scope: !2)
!46 = !DILocation(line: 98, column: 5, scope: !2)
!47 = distinct !DISubprogram(name: "str_starts_with", linkageName: "str_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51}
!49 = !DILocalVariable(name: "s_len", scope: !47, file: !1, line: 217, type: !7)
!50 = !DILocalVariable(name: "p_len", scope: !47, file: !1, line: 218, type: !7)
!51 = !DILocalVariable(name: "i", scope: !47, file: !1, line: 220, type: !7)
!52 = !DILocation(line: 212, column: 5, scope: !53)
!53 = distinct !DISubprogram(name: "char_to_string", linkageName: "char_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57}
!55 = !DILocalVariable(name: "idx", scope: !53, file: !1, line: 140, type: !7)
!56 = !DILocalVariable(name: "idx", scope: !53, file: !1, line: 170, type: !7)
!57 = !DILocalVariable(name: "idx", scope: !53, file: !1, line: 200, type: !7)
!58 = !DILocation(line: 217, column: 5, scope: !47)
!59 = !DILocation(line: 217, scope: !47)
!60 = !DILocation(line: 218, column: 5, scope: !47)
!61 = !DILocation(line: 218, scope: !47)
!62 = !DILocation(line: 219, column: 24, scope: !47)
!63 = !DILocation(line: 220, column: 5, scope: !47)
!64 = !DILocation(line: 220, scope: !47)
!65 = !DILocation(line: 221, column: 5, scope: !47)
!66 = !DILocation(line: 225, column: 5, scope: !47)
!67 = !DILocation(line: 222, column: 50, scope: !47)
!68 = !DILocation(line: 223, column: 11, scope: !47)
!69 = distinct !DISubprogram(name: "substr", linkageName: "substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74, !75}
!71 = !DILocalVariable(name: "total", scope: !69, file: !1, line: 116, type: !7)
!72 = !DILocalVariable(name: "actual_end", scope: !69, file: !1, line: 118, type: !7)
!73 = !DILocalVariable(name: "result", scope: !69, file: !1, line: 122, type: !7)
!74 = !DILocalVariable(name: "i", scope: !69, file: !1, line: 123, type: !7)
!75 = !DILocalVariable(name: "c", scope: !69, file: !1, line: 125, type: !7)
!76 = !DILocation(line: 111, column: 5, scope: !77)
!77 = distinct !DISubprogram(name: "join_segments", linkageName: "join_segments", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80}
!79 = !DILocalVariable(name: "result", scope: !77, file: !1, line: 104, type: !7)
!80 = !DILocalVariable(name: "i", scope: !77, file: !1, line: 105, type: !7)
!81 = !DILocation(line: 116, column: 5, scope: !69)
!82 = !DILocation(line: 116, scope: !69)
!83 = !DILocation(line: 117, column: 41, scope: !69)
!84 = !DILocation(line: 118, column: 5, scope: !69)
!85 = !DILocation(line: 118, scope: !69)
!86 = !DILocation(line: 119, column: 40, scope: !69)
!87 = !DILocation(line: 122, column: 5, scope: !69)
!88 = !DILocation(line: 122, scope: !69)
!89 = !DILocation(line: 123, column: 5, scope: !69)
!90 = !DILocation(line: 123, scope: !69)
!91 = !DILocation(line: 124, column: 5, scope: !69)
!92 = !DILocation(line: 125, column: 9, scope: !69)
!93 = !DILocation(line: 125, scope: !69)
!94 = !DILocation(line: 126, column: 16, scope: !69)
!95 = !DILocation(line: 127, column: 11, scope: !69)
!96 = !DILocation(line: 129, column: 5, scope: !69)
!97 = !DILocation(line: 103, column: 21, scope: !77)
!98 = !DILocation(line: 104, column: 5, scope: !77)
!99 = !DILocation(line: 104, scope: !77)
!100 = !DILocation(line: 105, column: 5, scope: !77)
!101 = !DILocation(line: 105, scope: !77)
!102 = !DILocation(line: 106, column: 5, scope: !77)
!103 = !DILocation(line: 107, column: 16, scope: !77)
!104 = !DILocation(line: 108, column: 16, scope: !77)
!105 = !DILocation(line: 109, column: 11, scope: !77)
!106 = !DILocation(line: 135, column: 18, scope: !53)
!107 = !DILocation(line: 136, column: 18, scope: !53)
!108 = !DILocation(line: 137, column: 18, scope: !53)
!109 = !DILocation(line: 140, column: 9, scope: !53)
!110 = !DILocation(line: 140, scope: !53)
!111 = !DILocation(line: 166, column: 24, scope: !53)
!112 = !DILocation(line: 141, column: 23, scope: !53)
!113 = !DILocation(line: 142, column: 23, scope: !53)
!114 = !DILocation(line: 143, column: 23, scope: !53)
!115 = !DILocation(line: 144, column: 23, scope: !53)
!116 = !DILocation(line: 145, column: 23, scope: !53)
!117 = !DILocation(line: 146, column: 23, scope: !53)
!118 = !DILocation(line: 147, column: 23, scope: !53)
!119 = !DILocation(line: 148, column: 23, scope: !53)
!120 = !DILocation(line: 149, column: 23, scope: !53)
!121 = !DILocation(line: 150, column: 23, scope: !53)
!122 = !DILocation(line: 151, column: 24, scope: !53)
!123 = !DILocation(line: 152, column: 24, scope: !53)
!124 = !DILocation(line: 153, column: 24, scope: !53)
!125 = !DILocation(line: 154, column: 24, scope: !53)
!126 = !DILocation(line: 155, column: 24, scope: !53)
!127 = !DILocation(line: 156, column: 24, scope: !53)
!128 = !DILocation(line: 157, column: 24, scope: !53)
!129 = !DILocation(line: 158, column: 24, scope: !53)
!130 = !DILocation(line: 159, column: 24, scope: !53)
!131 = !DILocation(line: 160, column: 24, scope: !53)
!132 = !DILocation(line: 161, column: 24, scope: !53)
!133 = !DILocation(line: 162, column: 24, scope: !53)
!134 = !DILocation(line: 163, column: 24, scope: !53)
!135 = !DILocation(line: 164, column: 24, scope: !53)
!136 = !DILocation(line: 165, column: 24, scope: !53)
!137 = !DILocation(line: 170, column: 9, scope: !53)
!138 = !DILocation(line: 170, scope: !53)
!139 = !DILocation(line: 196, column: 24, scope: !53)
!140 = !DILocation(line: 171, column: 23, scope: !53)
!141 = !DILocation(line: 172, column: 23, scope: !53)
!142 = !DILocation(line: 173, column: 23, scope: !53)
!143 = !DILocation(line: 174, column: 23, scope: !53)
!144 = !DILocation(line: 175, column: 23, scope: !53)
!145 = !DILocation(line: 176, column: 23, scope: !53)
!146 = !DILocation(line: 177, column: 23, scope: !53)
!147 = !DILocation(line: 178, column: 23, scope: !53)
!148 = !DILocation(line: 179, column: 23, scope: !53)
!149 = !DILocation(line: 180, column: 23, scope: !53)
!150 = !DILocation(line: 181, column: 24, scope: !53)
!151 = !DILocation(line: 182, column: 24, scope: !53)
!152 = !DILocation(line: 183, column: 24, scope: !53)
!153 = !DILocation(line: 184, column: 24, scope: !53)
!154 = !DILocation(line: 185, column: 24, scope: !53)
!155 = !DILocation(line: 186, column: 24, scope: !53)
!156 = !DILocation(line: 187, column: 24, scope: !53)
!157 = !DILocation(line: 188, column: 24, scope: !53)
!158 = !DILocation(line: 189, column: 24, scope: !53)
!159 = !DILocation(line: 190, column: 24, scope: !53)
!160 = !DILocation(line: 191, column: 24, scope: !53)
!161 = !DILocation(line: 192, column: 24, scope: !53)
!162 = !DILocation(line: 193, column: 24, scope: !53)
!163 = !DILocation(line: 194, column: 24, scope: !53)
!164 = !DILocation(line: 195, column: 24, scope: !53)
!165 = !DILocation(line: 200, column: 9, scope: !53)
!166 = !DILocation(line: 200, scope: !53)
!167 = !DILocation(line: 210, column: 23, scope: !53)
!168 = !DILocation(line: 201, column: 23, scope: !53)
!169 = !DILocation(line: 202, column: 23, scope: !53)
!170 = !DILocation(line: 203, column: 23, scope: !53)
!171 = !DILocation(line: 204, column: 23, scope: !53)
!172 = !DILocation(line: 205, column: 23, scope: !53)
!173 = !DILocation(line: 206, column: 23, scope: !53)
!174 = !DILocation(line: 207, column: 23, scope: !53)
!175 = !DILocation(line: 208, column: 23, scope: !53)
!176 = !DILocation(line: 209, column: 23, scope: !53)
!177 = distinct !DISubprogram(name: "str_ends_with", linkageName: "str_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179, !180, !181, !182}
!179 = !DILocalVariable(name: "s_len", scope: !177, file: !1, line: 230, type: !7)
!180 = !DILocalVariable(name: "sf_len", scope: !177, file: !1, line: 231, type: !7)
!181 = !DILocalVariable(name: "offset", scope: !177, file: !1, line: 233, type: !7)
!182 = !DILocalVariable(name: "i", scope: !177, file: !1, line: 234, type: !7)
!183 = !DILocation(line: 230, column: 5, scope: !177)
!184 = !DILocation(line: 230, scope: !177)
!185 = !DILocation(line: 231, column: 5, scope: !177)
!186 = !DILocation(line: 231, scope: !177)
!187 = !DILocation(line: 232, column: 25, scope: !177)
!188 = !DILocation(line: 233, column: 5, scope: !177)
!189 = !DILocation(line: 233, scope: !177)
!190 = !DILocation(line: 234, column: 5, scope: !177)
!191 = !DILocation(line: 234, scope: !177)
!192 = !DILocation(line: 235, column: 5, scope: !177)
!193 = !DILocation(line: 239, column: 5, scope: !177)
!194 = !DILocation(line: 236, column: 59, scope: !177)
!195 = !DILocation(line: 237, column: 11, scope: !177)
!196 = distinct !DISubprogram(name: "make_module_entry", linkageName: "make_module_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198}
!198 = !DILocalVariable(name: "name", scope: !196, file: !1, line: 245, type: !7)
!199 = !DILocation(line: 245, column: 5, scope: !196)
!200 = !DILocation(line: 245, scope: !196)
!201 = !DILocation(line: 246, column: 5, scope: !196)
!202 = distinct !DISubprogram(name: "find_module_path", linkageName: "find_module_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205}
!204 = !DILocalVariable(name: "count", scope: !202, file: !1, line: 256, type: !7)
!205 = !DILocalVariable(name: "i", scope: !202, file: !1, line: 257, type: !7)
!206 = !DILocation(line: 256, column: 5, scope: !202)
!207 = !DILocation(line: 256, scope: !202)
!208 = !DILocation(line: 257, column: 5, scope: !202)
!209 = !DILocation(line: 257, scope: !202)
!210 = !DILocation(line: 258, column: 5, scope: !202)
!211 = !DILocation(line: 264, column: 5, scope: !202)
!212 = !DILocation(line: 260, column: 13, scope: !202)
!213 = !DILocation(line: 262, column: 11, scope: !202)
!214 = distinct !DISubprogram(name: "topo_sort", linkageName: "topo_sort", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !215)
!215 = !{!216, !217, !218, !219, !220}
!216 = !DILocalVariable(name: "count", scope: !214, file: !1, line: 271, type: !7)
!217 = !DILocalVariable(name: "order", scope: !214, file: !1, line: 272, type: !7)
!218 = !DILocalVariable(name: "errors", scope: !214, file: !1, line: 273, type: !7)
!219 = !DILocalVariable(name: "visited", scope: !214, file: !1, line: 276, type: !7)
!220 = !DILocalVariable(name: "i", scope: !214, file: !1, line: 277, type: !7)
!221 = !DILocation(line: 271, column: 5, scope: !214)
!222 = !DILocation(line: 271, scope: !214)
!223 = !DILocation(line: 272, column: 5, scope: !214)
!224 = !DILocation(line: 272, scope: !214)
!225 = !DILocation(line: 273, column: 5, scope: !214)
!226 = !DILocation(line: 273, scope: !214)
!227 = !DILocation(line: 276, column: 5, scope: !214)
!228 = !DILocation(line: 276, scope: !214)
!229 = !DILocation(line: 277, column: 5, scope: !214)
!230 = !DILocation(line: 277, scope: !214)
!231 = !DILocation(line: 278, column: 5, scope: !214)
!232 = !DILocation(line: 280, column: 11, scope: !214)
!233 = !DILocation(line: 284, column: 7, scope: !214)
!234 = !DILocation(line: 285, column: 5, scope: !214)
!235 = !DILocation(line: 292, column: 5, scope: !214)
!236 = !DILocation(line: 289, column: 11, scope: !214)
!237 = distinct !DISubprogram(name: "topo_visit", linkageName: "topo_visit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239, !240, !241, !242, !243, !244}
!239 = !DILocalVariable(name: "msg", scope: !237, file: !1, line: 300, type: !7)
!240 = !DILocalVariable(name: "imports", scope: !237, file: !1, line: 309, type: !7)
!241 = !DILocalVariable(name: "imp_count", scope: !237, file: !1, line: 310, type: !7)
!242 = !DILocalVariable(name: "i", scope: !237, file: !1, line: 311, type: !7)
!243 = !DILocalVariable(name: "dep_name", scope: !237, file: !1, line: 313, type: !7)
!244 = !DILocalVariable(name: "dep_idx", scope: !237, file: !1, line: 314, type: !7)
!245 = !DILocation(line: 297, column: 28, scope: !237)
!246 = !DILocation(line: 300, column: 9, scope: !237)
!247 = !DILocation(line: 300, scope: !237)
!248 = !DILocation(line: 301, column: 13, scope: !237)
!249 = !DILocation(line: 303, column: 9, scope: !237)
!250 = !DILocation(line: 306, column: 18, scope: !237)
!251 = !DILocation(line: 309, column: 5, scope: !237)
!252 = !DILocation(line: 309, scope: !237)
!253 = !DILocation(line: 310, column: 5, scope: !237)
!254 = !DILocation(line: 310, scope: !237)
!255 = !DILocation(line: 311, column: 5, scope: !237)
!256 = !DILocation(line: 311, scope: !237)
!257 = !DILocation(line: 312, column: 5, scope: !237)
!258 = !DILocation(line: 313, column: 9, scope: !237)
!259 = !DILocation(line: 313, scope: !237)
!260 = !DILocation(line: 314, column: 9, scope: !237)
!261 = !DILocation(line: 314, scope: !237)
!262 = !DILocation(line: 324, column: 18, scope: !237)
!263 = !DILocation(line: 321, column: 11, scope: !237)
!264 = distinct !DISubprogram(name: "find_module_index", linkageName: "find_module_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !265)
!265 = !{!266, !267}
!266 = !DILocalVariable(name: "count", scope: !264, file: !1, line: 330, type: !7)
!267 = !DILocalVariable(name: "i", scope: !264, file: !1, line: 331, type: !7)
!268 = !DILocation(line: 330, column: 5, scope: !264)
!269 = !DILocation(line: 330, scope: !264)
!270 = !DILocation(line: 331, column: 5, scope: !264)
!271 = !DILocation(line: 331, scope: !264)
!272 = !DILocation(line: 332, column: 5, scope: !264)
!273 = !DILocation(line: 338, column: 5, scope: !264)
!274 = !DILocation(line: 334, column: 13, scope: !264)
!275 = !DILocation(line: 336, column: 11, scope: !264)
!276 = distinct !DISubprogram(name: "list_contains", linkageName: "list_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278, !279}
!278 = !DILocalVariable(name: "count", scope: !276, file: !1, line: 343, type: !7)
!279 = !DILocalVariable(name: "i", scope: !276, file: !1, line: 344, type: !7)
!280 = !DILocation(line: 343, column: 5, scope: !276)
!281 = !DILocation(line: 343, scope: !276)
!282 = !DILocation(line: 344, column: 5, scope: !276)
!283 = !DILocation(line: 344, scope: !276)
!284 = !DILocation(line: 345, column: 5, scope: !276)
!285 = !DILocation(line: 349, column: 5, scope: !276)
!286 = !DILocation(line: 346, column: 35, scope: !276)
!287 = !DILocation(line: 347, column: 11, scope: !276)
!288 = distinct !DISubprogram(name: "check_unresolved", linkageName: "check_unresolved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !289)
!289 = !{!290, !291, !292, !293, !294, !295, !296, !297, !298}
!290 = !DILocalVariable(name: "unresolved", scope: !288, file: !1, line: 357, type: !7)
!291 = !DILocalVariable(name: "count", scope: !288, file: !1, line: 358, type: !7)
!292 = !DILocalVariable(name: "i", scope: !288, file: !1, line: 359, type: !7)
!293 = !DILocalVariable(name: "imports", scope: !288, file: !1, line: 361, type: !7)
!294 = !DILocalVariable(name: "imp_count", scope: !288, file: !1, line: 362, type: !7)
!295 = !DILocalVariable(name: "j", scope: !288, file: !1, line: 363, type: !7)
!296 = !DILocalVariable(name: "dep_name", scope: !288, file: !1, line: 365, type: !7)
!297 = !DILocalVariable(name: "dep_path", scope: !288, file: !1, line: 366, type: !7)
!298 = !DILocalVariable(name: "msg", scope: !288, file: !1, line: 368, type: !7)
!299 = !DILocation(line: 357, column: 5, scope: !288)
!300 = !DILocation(line: 357, scope: !288)
!301 = !DILocation(line: 358, column: 5, scope: !288)
!302 = !DILocation(line: 358, scope: !288)
!303 = !DILocation(line: 359, column: 5, scope: !288)
!304 = !DILocation(line: 359, scope: !288)
!305 = !DILocation(line: 360, column: 5, scope: !288)
!306 = !DILocation(line: 361, column: 9, scope: !288)
!307 = !DILocation(line: 361, scope: !288)
!308 = !DILocation(line: 362, column: 9, scope: !288)
!309 = !DILocation(line: 362, scope: !288)
!310 = !DILocation(line: 363, column: 9, scope: !288)
!311 = !DILocation(line: 363, scope: !288)
!312 = !DILocation(line: 364, column: 9, scope: !288)
!313 = !DILocation(line: 377, column: 5, scope: !288)
!314 = !DILocation(line: 365, column: 13, scope: !288)
!315 = !DILocation(line: 365, scope: !288)
!316 = !DILocation(line: 366, column: 13, scope: !288)
!317 = !DILocation(line: 366, scope: !288)
!318 = !DILocation(line: 375, column: 11, scope: !288)
!319 = !DILocation(line: 368, column: 17, scope: !288)
!320 = !DILocation(line: 368, scope: !288)
!321 = !DILocation(line: 369, column: 21, scope: !288)
!322 = !DILocation(line: 370, column: 21, scope: !288)
!323 = !DILocation(line: 373, column: 15, scope: !288)

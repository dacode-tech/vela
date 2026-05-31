; ModuleID = 'bootstrap/stage2/src/lsp/resolve.vl'
source_filename = "bootstrap/stage2/src/lsp/resolve.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"/src/\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"/tests/\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"/src/\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"/bridge/\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"/src/\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"types/\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"checker/\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"codegen/\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"parser/\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"ast/\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"hir/\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mir/\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"lsp/\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"lexer/\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"token/\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.40 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"diagnostic/\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"ffi/\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.44 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"optimize/\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"runtime/\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.48 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stdlib/\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"debug/\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"tools/\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"uri\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.58 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.60 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.68 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"start\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"end\00" }>
@.vstr.71 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.73 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.74 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"range\00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.76 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.77 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.78 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.79 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.80 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"file://\00" }>
@.vstr.81 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.82 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.83 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.84 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.85 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.86 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.87 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.88 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.89 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.90 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.91 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"file://\00" }>

declare i64 @__libc_open(i64, i64, i64)

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_lseek(i64, i64, i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__vela_raw_cstr(i64)

declare i64 @str_eq(i64, i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

declare i64 @json_cat(i64, i64)

declare i64 @json_format_string(i64)

declare i64 @json_format_kv(i64, i64)

declare i64 @json_format_number(i64)

declare i64 @scan_and_find(i64, i64, i64)

declare i64 @fmt_newline_str()

define i64 @lsp_read_file(i64 %0) !dbg !2 {
entry:
  %path = alloca i64, align 8
  store i64 %0, ptr %path, align 8
  %path1 = load i64, ptr %path, align 8, !dbg !12, !tbaa !13
  %call = call i64 @__vela_raw_cstr(i64 %path1), !dbg !12
  %cstr = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %cstr, align 8, !dbg !12
    #dbg_declare(ptr %cstr, !6, !DIExpression(), !17)
  %call2 = call i64 @__libc_open(i64 %call, i64 0, i64 0), !dbg !18
  %fd = alloca i64, align 8, !dbg !18
  store i64 %call2, ptr %fd, align 8, !dbg !18
    #dbg_declare(ptr %fd, !8, !DIExpression(), !19)
  %lt = icmp slt i64 %call2, 0, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %call3 = call i64 @__libc_lseek(i64 %call2, i64 0, i64 2), !dbg !21
  %size = alloca i64, align 8, !dbg !21
  store i64 %call3, ptr %size, align 8, !dbg !21
    #dbg_declare(ptr %size, !9, !DIExpression(), !22)
  %call4 = call i64 @__libc_lseek(i64 %call2, i64 0, i64 0), !dbg !21
  %le = icmp sle i64 %call3, 0, !dbg !21
  %le.i64 = zext i1 %le to i64, !dbg !21
  %cond5 = trunc i64 %le.i64 to i1, !dbg !21
  br i1 %cond5, label %then6, label %else7, !dbg !21

then6:                                            ; preds = %merge
  %call9 = call i64 @__libc_close(i64 %call2), !dbg !21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !23

else7:                                            ; preds = %merge
  br label %merge8, !dbg !23

merge8:                                           ; preds = %else7
  %add = add i64 %call3, 1, !dbg !24
  %call10 = call i64 @__vela_page_alloc(i64 %add), !dbg !24
  %buf = alloca i64, align 8, !dbg !24
  store i64 %call10, ptr %buf, align 8, !dbg !24
    #dbg_declare(ptr %buf, !10, !DIExpression(), !25)
  %eq = icmp eq i64 %call10, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond11, label %then12, label %else13, !dbg !24

then12:                                           ; preds = %merge8
  %call15 = call i64 @__libc_close(i64 %call2), !dbg !24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !26

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !26

merge14:                                          ; preds = %else13
  %call16 = call i64 @__libc_read(i64 %call2, i64 %call10, i64 %call3), !dbg !27
  %bytes_read = alloca i64, align 8, !dbg !27
  store i64 %call16, ptr %bytes_read, align 8, !dbg !27
    #dbg_declare(ptr %bytes_read, !11, !DIExpression(), !28)
  %call17 = call i64 @__libc_close(i64 %call2), !dbg !27
  %le18 = icmp sle i64 %call16, 0, !dbg !29
  %le.i6419 = zext i1 %le18 to i64, !dbg !29
  %cond20 = trunc i64 %le.i6419 to i1, !dbg !29
  br i1 %cond20, label %then21, label %else22, !dbg !29

then21:                                           ; preds = %merge14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !30

else22:                                           ; preds = %merge14
  br label %merge23, !dbg !30

merge23:                                          ; preds = %else22
  %add24 = add i64 %call10, %call16, !dbg !30
  %mul = mul i64 0, %add24, !dbg !30
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call10, i64 %call16), !dbg !31
  ret i64 %strlit, !dbg !31
}

declare i64 @__vela_string_from_ptr_len(i64, i64)

define i64 @lsp_file_exists(i64 %0) !dbg !32 {
entry:
  %path = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %path, align 8, !dbg !31
  %path1 = load i64, ptr %path, align 8, !dbg !36, !tbaa !13
  %call = call i64 @__vela_raw_cstr(i64 %path1), !dbg !36
  %cstr = alloca i64, align 8, !dbg !36
  store i64 %call, ptr %cstr, align 8, !dbg !36
    #dbg_declare(ptr %cstr, !34, !DIExpression(), !37)
  %call2 = call i64 @__libc_open(i64 %call, i64 0, i64 0), !dbg !38
  %fd = alloca i64, align 8, !dbg !38
  store i64 %call2, ptr %fd, align 8, !dbg !38
    #dbg_declare(ptr %fd, !35, !DIExpression(), !39)
  %lt = icmp slt i64 %call2, 0, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 0, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %call3 = call i64 @__libc_close(i64 %call2), !dbg !40
  ret i64 1, !dbg !41
}

define internal i64 @find_last(i64 %0, i64 %1) !dbg !42 {
entry:
  %text = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %text, align 8, !dbg !41
  %marker = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %marker, align 8, !dbg !41
  %text1 = load i64, ptr %text, align 8, !dbg !49, !tbaa !13
  %call = call i64 @len(i64 %text1), !dbg !49
  %text_len = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %text_len, align 8, !dbg !49
    #dbg_declare(ptr %text_len, !44, !DIExpression(), !50)
  %marker2 = load i64, ptr %marker, align 8, !dbg !51, !tbaa !13
  %call3 = call i64 @len(i64 %marker2), !dbg !51
  %mark_len = alloca i64, align 8, !dbg !51
  store i64 %call3, ptr %mark_len, align 8, !dbg !51
    #dbg_declare(ptr %mark_len, !45, !DIExpression(), !52)
  %lt = icmp slt i64 %call, %call3, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i64 -1, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !54
  %sub = sub i64 %call, %call3, !dbg !54
  store i64 %sub, ptr %i, align 8, !dbg !54, !tbaa !13
    #dbg_declare(ptr %i, !46, !DIExpression(), !55)
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %merge30, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !56, !tbaa !13
  %ge = icmp sge i64 %i4, 0, !dbg !56
  %ge.i64 = zext i1 %ge to i64, !dbg !56
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !56
  br i1 %cond5, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !57
  store i64 0, ptr %j, align 8, !dbg !57, !tbaa !13
    #dbg_declare(ptr %j, !47, !DIExpression(), !58)
  %ok = alloca i64, align 8, !dbg !59
  store i64 1, ptr %ok, align 8, !dbg !59, !tbaa !13
    #dbg_declare(ptr %ok, !48, !DIExpression(), !60)
  br label %while.cond6, !dbg !61

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !62

while.cond6:                                      ; preds = %merge23, %while.body
  %j9 = load i64, ptr %j, align 8, !dbg !61, !tbaa !13
  %lt10 = icmp slt i64 %j9, %call3, !dbg !61
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !61
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !61
  br i1 %cond12, label %while.body7, label %while.end8, !dbg !61

while.body7:                                      ; preds = %while.cond6
  %text13 = load i64, ptr %text, align 8, !dbg !61, !tbaa !13
  %i14 = load i64, ptr %i, align 8, !dbg !61, !tbaa !13
  %j15 = load i64, ptr %j, align 8, !dbg !61, !tbaa !13
  %add = add i64 %i14, %j15, !dbg !61
  %call16 = call i64 @byte_at(i64 %text13, i64 %add), !dbg !61
  %marker17 = load i64, ptr %marker, align 8, !dbg !61, !tbaa !13
  %j18 = load i64, ptr %j, align 8, !dbg !61, !tbaa !13
  %call19 = call i64 @byte_at(i64 %marker17, i64 %j18), !dbg !61
  %ne = icmp ne i64 %call16, %call19, !dbg !61
  %ne.i64 = zext i1 %ne to i64, !dbg !61
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !61
  br i1 %cond20, label %then21, label %else22, !dbg !61

while.end8:                                       ; preds = %while.cond6
  %ok26 = load i64, ptr %ok, align 8, !dbg !63, !tbaa !13
  %eq = icmp eq i64 %ok26, 1, !dbg !63
  %eq.i64 = zext i1 %eq to i64, !dbg !63
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !63
  br i1 %cond27, label %then28, label %else29, !dbg !63

then21:                                           ; preds = %while.body7
  store i64 0, ptr %ok, align 8, !dbg !64, !tbaa !13
  store i64 %call3, ptr %j, align 8, !dbg !65, !tbaa !13
  br label %merge23, !dbg !65

else22:                                           ; preds = %while.body7
  %j24 = load i64, ptr %j, align 8, !dbg !63, !tbaa !13
  %add25 = add i64 %j24, 1, !dbg !63
  store i64 %add25, ptr %j, align 8, !dbg !63, !tbaa !13
  br label %merge23, !dbg !63

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %call3, %then21 ], [ %add25, %else22 ], !dbg !63
  br label %while.cond6, !dbg !63

then28:                                           ; preds = %while.end8
  %i31 = load i64, ptr %i, align 8, !dbg !66, !tbaa !13
  ret i64 %i31, !dbg !66

else29:                                           ; preds = %while.end8
  br label %merge30, !dbg !66

merge30:                                          ; preds = %else29
  %i32 = load i64, ptr %i, align 8, !dbg !67, !tbaa !13
  %sub33 = sub i64 %i32, 1, !dbg !67
  store i64 %sub33, ptr %i, align 8, !dbg !67, !tbaa !13
  br label %while.cond, !dbg !67
}

declare i64 @len(i64)

define i64 @extract_src_root(i64 %0) !dbg !68 {
entry:
  %uri = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %uri, align 8, !dbg !62
  %uri1 = load i64, ptr %uri, align 8, !dbg !78, !tbaa !13
  %call = call i64 @len(i64 %uri1), !dbg !78
  %uri_len = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %uri_len, align 8, !dbg !78
    #dbg_declare(ptr %uri_len, !70, !DIExpression(), !79)
  %lt = icmp slt i64 %call, 12, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %uri2 = load i64, ptr %uri, align 8, !dbg !81, !tbaa !13
  %call3 = call i64 @slice(i64 %uri2, i64 7, i64 %call), !dbg !81
  %path = alloca i64, align 8, !dbg !81
  store i64 %call3, ptr %path, align 8, !dbg !81
    #dbg_declare(ptr %path, !71, !DIExpression(), !82)
  %call4 = call i64 @len(i64 %call3), !dbg !83
  %path_len = alloca i64, align 8, !dbg !83
  store i64 %call4, ptr %path_len, align 8, !dbg !83
    #dbg_declare(ptr %path_len, !72, !DIExpression(), !84)
  %lt5 = icmp slt i64 %call4, 5, !dbg !83
  %lt.i646 = zext i1 %lt5 to i64, !dbg !83
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !83
  br i1 %cond7, label %then8, label %else9, !dbg !83

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !85

else9:                                            ; preds = %merge
  br label %merge10, !dbg !85

merge10:                                          ; preds = %else9
  %call11 = call i64 @find_last(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !86
  %src_pos = alloca i64, align 8, !dbg !86
  store i64 %call11, ptr %src_pos, align 8, !dbg !86
    #dbg_declare(ptr %src_pos, !73, !DIExpression(), !87)
  %ge = icmp sge i64 %call11, 0, !dbg !86
  %ge.i64 = zext i1 %ge to i64, !dbg !86
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !86
  br i1 %cond12, label %then13, label %else14, !dbg !86

then13:                                           ; preds = %merge10
  %add = add i64 %call11, 5, !dbg !88
  %call16 = call i64 @slice(i64 %call3, i64 0, i64 %add), !dbg !88
  ret i64 %call16, !dbg !88

else14:                                           ; preds = %merge10
  br label %merge15, !dbg !88

merge15:                                          ; preds = %else14
  %call17 = call i64 @find_last(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !89
  %tests_pos = alloca i64, align 8, !dbg !89
  store i64 %call17, ptr %tests_pos, align 8, !dbg !89
    #dbg_declare(ptr %tests_pos, !74, !DIExpression(), !90)
  %ge18 = icmp sge i64 %call17, 0, !dbg !89
  %ge.i6419 = zext i1 %ge18 to i64, !dbg !89
  %cond20 = trunc i64 %ge.i6419 to i1, !dbg !89
  br i1 %cond20, label %then21, label %else22, !dbg !89

then21:                                           ; preds = %merge15
  %call24 = call i64 @slice(i64 %call3, i64 0, i64 %call17), !dbg !91
  %prefix = alloca i64, align 8, !dbg !91
  store i64 %call24, ptr %prefix, align 8, !dbg !91
    #dbg_declare(ptr %prefix, !75, !DIExpression(), !92)
  %concat = call i64 @__vela_string_concat(i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !93
  ret i64 %concat, !dbg !93

else22:                                           ; preds = %merge15
  br label %merge23, !dbg !93

merge23:                                          ; preds = %else22
  %call25 = call i64 @find_last(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !94
  %bridge_pos = alloca i64, align 8, !dbg !94
  store i64 %call25, ptr %bridge_pos, align 8, !dbg !94
    #dbg_declare(ptr %bridge_pos, !76, !DIExpression(), !95)
  %ge26 = icmp sge i64 %call25, 0, !dbg !94
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !94
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !94
  br i1 %cond28, label %then29, label %else30, !dbg !94

then29:                                           ; preds = %merge23
  %call32 = call i64 @slice(i64 %call3, i64 0, i64 %call25), !dbg !96
  %prefix33 = alloca i64, align 8, !dbg !96
  store i64 %call32, ptr %prefix33, align 8, !dbg !96
    #dbg_declare(ptr %prefix33, !77, !DIExpression(), !97)
  %concat34 = call i64 @__vela_string_concat(i64 %call32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !98
  ret i64 %concat34, !dbg !98

else30:                                           ; preds = %merge23
  br label %merge31, !dbg !98

merge31:                                          ; preds = %else30
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !99
}

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @skip_to_use(i64 %0) !dbg !100 {
entry:
  %line = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %line, align 8, !dbg !99
  %line1 = load i64, ptr %line, align 8, !dbg !104, !tbaa !13
  %call = call i64 @len(i64 %line1), !dbg !104
  %len = alloca i64, align 8, !dbg !104
  store i64 %call, ptr %len, align 8, !dbg !104
    #dbg_declare(ptr %len, !102, !DIExpression(), !105)
  %i = alloca i64, align 8, !dbg !106
  store i64 0, ptr %i, align 8, !dbg !106, !tbaa !13
    #dbg_declare(ptr %i, !103, !DIExpression(), !107)
  br label %while.cond, !dbg !108

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !108, !tbaa !13
  %lt = icmp slt i64 %i2, %call, !dbg !108
  %lt.i64 = zext i1 %lt to i64, !dbg !108
  %cond = trunc i64 %lt.i64 to i1, !dbg !108
  br i1 %cond, label %while.body, label %while.end, !dbg !108

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !108, !tbaa !13
  %i4 = load i64, ptr %i, align 8, !dbg !108, !tbaa !13
  %call5 = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !108
  %ne = icmp ne i64 %call5, 32, !dbg !108
  %ne.i64 = zext i1 %ne to i64, !dbg !108
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !108
  br i1 %cond6, label %then, label %else, !dbg !108

while.end:                                        ; preds = %then, %while.cond
  %i8 = load i64, ptr %i, align 8, !dbg !109, !tbaa !13
  %add9 = add i64 %i8, 4, !dbg !109
  %gt = icmp sgt i64 %add9, %call, !dbg !109
  %gt.i64 = zext i1 %gt to i64, !dbg !109
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !109
  br i1 %cond10, label %then11, label %else12, !dbg !109

then:                                             ; preds = %while.body
  br label %while.end, !dbg !110

else:                                             ; preds = %while.body
  br label %merge, !dbg !110

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !110
  %i7 = load i64, ptr %i, align 8, !dbg !109, !tbaa !13
  %add = add i64 %i7, 1, !dbg !109
  store i64 %add, ptr %i, align 8, !dbg !109, !tbaa !13
  br label %while.cond, !dbg !109

post.break:                                       ; No predecessors!
  br label %merge, !dbg !110

then11:                                           ; preds = %while.end
  ret i64 -1, !dbg !111

else12:                                           ; preds = %while.end
  br label %merge13, !dbg !111

merge13:                                          ; preds = %else12
  %line14 = load i64, ptr %line, align 8, !dbg !111, !tbaa !13
  %i15 = load i64, ptr %i, align 8, !dbg !111, !tbaa !13
  %call16 = call i64 @byte_at(i64 %line14, i64 %i15), !dbg !111
  %ne17 = icmp ne i64 %call16, 117, !dbg !111
  %ne.i6418 = zext i1 %ne17 to i64, !dbg !111
  %cond19 = trunc i64 %ne.i6418 to i1, !dbg !111
  br i1 %cond19, label %then20, label %else21, !dbg !111

then20:                                           ; preds = %merge13
  ret i64 -1, !dbg !112

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !112

merge22:                                          ; preds = %else21
  %line23 = load i64, ptr %line, align 8, !dbg !112, !tbaa !13
  %i24 = load i64, ptr %i, align 8, !dbg !112, !tbaa !13
  %add25 = add i64 %i24, 1, !dbg !112
  %call26 = call i64 @byte_at(i64 %line23, i64 %add25), !dbg !112
  %ne27 = icmp ne i64 %call26, 115, !dbg !112
  %ne.i6428 = zext i1 %ne27 to i64, !dbg !112
  %cond29 = trunc i64 %ne.i6428 to i1, !dbg !112
  br i1 %cond29, label %then30, label %else31, !dbg !112

then30:                                           ; preds = %merge22
  ret i64 -1, !dbg !113

else31:                                           ; preds = %merge22
  br label %merge32, !dbg !113

merge32:                                          ; preds = %else31
  %line33 = load i64, ptr %line, align 8, !dbg !113, !tbaa !13
  %i34 = load i64, ptr %i, align 8, !dbg !113, !tbaa !13
  %add35 = add i64 %i34, 2, !dbg !113
  %call36 = call i64 @byte_at(i64 %line33, i64 %add35), !dbg !113
  %ne37 = icmp ne i64 %call36, 101, !dbg !113
  %ne.i6438 = zext i1 %ne37 to i64, !dbg !113
  %cond39 = trunc i64 %ne.i6438 to i1, !dbg !113
  br i1 %cond39, label %then40, label %else41, !dbg !113

then40:                                           ; preds = %merge32
  ret i64 -1, !dbg !114

else41:                                           ; preds = %merge32
  br label %merge42, !dbg !114

merge42:                                          ; preds = %else41
  %line43 = load i64, ptr %line, align 8, !dbg !114, !tbaa !13
  %i44 = load i64, ptr %i, align 8, !dbg !114, !tbaa !13
  %add45 = add i64 %i44, 3, !dbg !114
  %call46 = call i64 @byte_at(i64 %line43, i64 %add45), !dbg !114
  %ne47 = icmp ne i64 %call46, 32, !dbg !114
  %ne.i6448 = zext i1 %ne47 to i64, !dbg !114
  %cond49 = trunc i64 %ne.i6448 to i1, !dbg !114
  br i1 %cond49, label %then50, label %else51, !dbg !114

then50:                                           ; preds = %merge42
  ret i64 -1, !dbg !115

else51:                                           ; preds = %merge42
  br label %merge52, !dbg !115

merge52:                                          ; preds = %else51
  %i53 = load i64, ptr %i, align 8, !dbg !116, !tbaa !13
  %add54 = add i64 %i53, 4, !dbg !116
  ret i64 %add54, !dbg !116
}

define i64 @is_use_line(i64 %0) !dbg !117 {
entry:
  %line = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %line, align 8, !dbg !116
  %line1 = load i64, ptr %line, align 8, !dbg !116, !tbaa !13
  %call = call i64 @skip_to_use(i64 %line1), !dbg !116
  %ge = icmp sge i64 %call, 0, !dbg !116
  %ge.i64 = zext i1 %ge to i64, !dbg !116
  %cond = trunc i64 %ge.i64 to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %entry
  ret i64 1, !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !118

merge:                                            ; preds = %else
  ret i64 0, !dbg !119
}

define i64 @extract_use_module(i64 %0) !dbg !120 {
entry:
  %line = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %line, align 8, !dbg !119
  %line1 = load i64, ptr %line, align 8, !dbg !127, !tbaa !13
  %call = call i64 @skip_to_use(i64 %line1), !dbg !127
  %after_use = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %after_use, align 8, !dbg !127
    #dbg_declare(ptr %after_use, !122, !DIExpression(), !128)
  %lt = icmp slt i64 %call, 0, !dbg !127
  %lt.i64 = zext i1 %lt to i64, !dbg !127
  %cond = trunc i64 %lt.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !130, !tbaa !13
  %call3 = call i64 @len(i64 %line2), !dbg !130
  %len = alloca i64, align 8, !dbg !130
  store i64 %call3, ptr %len, align 8, !dbg !130
    #dbg_declare(ptr %len, !123, !DIExpression(), !131)
  %i = alloca i64, align 8, !dbg !132
  store i64 %call, ptr %i, align 8, !dbg !132, !tbaa !13
    #dbg_declare(ptr %i, !124, !DIExpression(), !133)
  %i4 = load i64, ptr %i, align 8, !dbg !134, !tbaa !13
  %start = alloca i64, align 8, !dbg !134
  store i64 %i4, ptr %start, align 8, !dbg !134
    #dbg_declare(ptr %start, !125, !DIExpression(), !135)
  br label %while.cond, !dbg !136

while.cond:                                       ; preds = %merge21, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !136, !tbaa !13
  %lt6 = icmp slt i64 %i5, %call3, !dbg !136
  %lt.i647 = zext i1 %lt6 to i64, !dbg !136
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !136
  br i1 %cond8, label %while.body, label %while.end, !dbg !136

while.body:                                       ; preds = %while.cond
  %line9 = load i64, ptr %line, align 8, !dbg !137, !tbaa !13
  %i10 = load i64, ptr %i, align 8, !dbg !137, !tbaa !13
  %call11 = call i64 @byte_at(i64 %line9, i64 %i10), !dbg !137
  %c = alloca i64, align 8, !dbg !137
  store i64 %call11, ptr %c, align 8, !dbg !137
    #dbg_declare(ptr %c, !126, !DIExpression(), !138)
  %eq = icmp eq i64 %call11, 32, !dbg !137
  %eq.i64 = zext i1 %eq to i64, !dbg !137
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !137
  br i1 %cond12, label %then13, label %else14, !dbg !137

while.end:                                        ; preds = %then19, %then13, %while.cond
  %i25 = load i64, ptr %i, align 8, !dbg !139, !tbaa !13
  %eq26 = icmp eq i64 %i25, %i4, !dbg !139
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !139
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !139
  br i1 %cond28, label %then29, label %else30, !dbg !139

then13:                                           ; preds = %while.body
  br label %while.end, !dbg !140

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !140

merge15:                                          ; preds = %else14, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else14 ], !dbg !140
  %eq16 = icmp eq i64 %call11, 123, !dbg !140
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !140
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !140
  br i1 %cond18, label %then19, label %else20, !dbg !140

post.break:                                       ; No predecessors!
  br label %merge15, !dbg !140

then19:                                           ; preds = %merge15
  br label %while.end, !dbg !141

else20:                                           ; preds = %merge15
  br label %merge21, !dbg !141

merge21:                                          ; preds = %else20, %post.break22
  %ifval23 = phi i64 [ 0, %post.break22 ], [ 0, %else20 ], !dbg !141
  %i24 = load i64, ptr %i, align 8, !dbg !139, !tbaa !13
  %add = add i64 %i24, 1, !dbg !139
  store i64 %add, ptr %i, align 8, !dbg !139, !tbaa !13
  br label %while.cond, !dbg !139

post.break22:                                     ; No predecessors!
  br label %merge21, !dbg !141

then29:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !142

else30:                                           ; preds = %while.end
  br label %merge31, !dbg !142

merge31:                                          ; preds = %else30
  %line32 = load i64, ptr %line, align 8, !dbg !143, !tbaa !13
  %i33 = load i64, ptr %i, align 8, !dbg !143, !tbaa !13
  %call34 = call i64 @slice(i64 %line32, i64 %i4, i64 %i33), !dbg !143
  ret i64 %call34, !dbg !143
}

define i64 @use_has_symbol(i64 %0, i64 %1) !dbg !144 {
entry:
  %line = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %line, align 8, !dbg !143
  %symbol = alloca i64, align 8, !dbg !143
  store i64 %1, ptr %symbol, align 8, !dbg !143
  %line1 = load i64, ptr %line, align 8, !dbg !152, !tbaa !13
  %call = call i64 @len(i64 %line1), !dbg !152
  %len = alloca i64, align 8, !dbg !152
  store i64 %call, ptr %len, align 8, !dbg !152
    #dbg_declare(ptr %len, !146, !DIExpression(), !153)
  %i = alloca i64, align 8, !dbg !154
  store i64 0, ptr %i, align 8, !dbg !154, !tbaa !13
    #dbg_declare(ptr %i, !147, !DIExpression(), !155)
  br label %while.cond, !dbg !156

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !156, !tbaa !13
  %lt = icmp slt i64 %i2, %call, !dbg !156
  %lt.i64 = zext i1 %lt to i64, !dbg !156
  %cond = trunc i64 %lt.i64 to i1, !dbg !156
  br i1 %cond, label %while.body, label %while.end, !dbg !156

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !156, !tbaa !13
  %i4 = load i64, ptr %i, align 8, !dbg !156, !tbaa !13
  %call5 = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !156
  %eq = icmp eq i64 %call5, 123, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond6, label %then, label %else, !dbg !156

while.end:                                        ; preds = %then, %while.cond
  %i8 = load i64, ptr %i, align 8, !dbg !157, !tbaa !13
  %ge = icmp sge i64 %i8, %call, !dbg !157
  %ge.i64 = zext i1 %ge to i64, !dbg !157
  %cond9 = trunc i64 %ge.i64 to i1, !dbg !157
  br i1 %cond9, label %then10, label %else11, !dbg !157

then:                                             ; preds = %while.body
  br label %while.end, !dbg !158

else:                                             ; preds = %while.body
  br label %merge, !dbg !158

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !158
  %i7 = load i64, ptr %i, align 8, !dbg !157, !tbaa !13
  %add = add i64 %i7, 1, !dbg !157
  store i64 %add, ptr %i, align 8, !dbg !157, !tbaa !13
  br label %while.cond, !dbg !157

post.break:                                       ; No predecessors!
  br label %merge, !dbg !158

then10:                                           ; preds = %while.end
  ret i64 0, !dbg !159

else11:                                           ; preds = %while.end
  br label %merge12, !dbg !159

merge12:                                          ; preds = %else11
  %i13 = load i64, ptr %i, align 8, !dbg !160, !tbaa !13
  %add14 = add i64 %i13, 1, !dbg !160
  store i64 %add14, ptr %i, align 8, !dbg !160, !tbaa !13
  br label %while.cond15, !dbg !161

while.cond15:                                     ; preds = %merge115, %then53, %then43, %then34, %merge12
  %i18 = load i64, ptr %i, align 8, !dbg !161, !tbaa !13
  %lt19 = icmp slt i64 %i18, %call, !dbg !161
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !161
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !161
  br i1 %cond21, label %while.body16, label %while.end17, !dbg !161

while.body16:                                     ; preds = %while.cond15
  %line22 = load i64, ptr %line, align 8, !dbg !162, !tbaa !13
  %i23 = load i64, ptr %i, align 8, !dbg !162, !tbaa !13
  %call24 = call i64 @byte_at(i64 %line22, i64 %i23), !dbg !162
  %c = alloca i64, align 8, !dbg !162
  store i64 %call24, ptr %c, align 8, !dbg !162
    #dbg_declare(ptr %c, !148, !DIExpression(), !163)
  %eq25 = icmp eq i64 %call24, 125, !dbg !162
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !162
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !162
  br i1 %cond27, label %then28, label %else29, !dbg !162

while.end17:                                      ; preds = %while.cond15
  ret i64 0, !dbg !164

then28:                                           ; preds = %while.body16
  ret i64 0, !dbg !165

else29:                                           ; preds = %while.body16
  br label %merge30, !dbg !165

merge30:                                          ; preds = %else29
  %eq31 = icmp eq i64 %call24, 32, !dbg !165
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !165
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !165
  br i1 %cond33, label %then34, label %else35, !dbg !165

then34:                                           ; preds = %merge30
  %i37 = load i64, ptr %i, align 8, !dbg !166, !tbaa !13
  %add38 = add i64 %i37, 1, !dbg !166
  store i64 %add38, ptr %i, align 8, !dbg !166, !tbaa !13
  br label %while.cond15, !dbg !167

else35:                                           ; preds = %merge30
  br label %merge36, !dbg !167

merge36:                                          ; preds = %else35, %post.cont
  %ifval39 = phi i64 [ 0, %post.cont ], [ 0, %else35 ], !dbg !167
  %eq40 = icmp eq i64 %call24, 44, !dbg !167
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !167
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !167
  br i1 %cond42, label %then43, label %else44, !dbg !167

post.cont:                                        ; No predecessors!
  br label %merge36, !dbg !167

then43:                                           ; preds = %merge36
  %i46 = load i64, ptr %i, align 8, !dbg !168, !tbaa !13
  %add47 = add i64 %i46, 1, !dbg !168
  store i64 %add47, ptr %i, align 8, !dbg !168, !tbaa !13
  br label %while.cond15, !dbg !169

else44:                                           ; preds = %merge36
  br label %merge45, !dbg !169

merge45:                                          ; preds = %else44, %post.cont48
  %ifval49 = phi i64 [ 0, %post.cont48 ], [ 0, %else44 ], !dbg !169
  %eq50 = icmp eq i64 %call24, 10, !dbg !169
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !169
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !169
  br i1 %cond52, label %then53, label %else54, !dbg !169

post.cont48:                                      ; No predecessors!
  br label %merge45, !dbg !169

then53:                                           ; preds = %merge45
  %i56 = load i64, ptr %i, align 8, !dbg !170, !tbaa !13
  %add57 = add i64 %i56, 1, !dbg !170
  store i64 %add57, ptr %i, align 8, !dbg !170, !tbaa !13
  br label %while.cond15, !dbg !171

else54:                                           ; preds = %merge45
  br label %merge55, !dbg !171

merge55:                                          ; preds = %else54, %post.cont58
  %ifval59 = phi i64 [ 0, %post.cont58 ], [ 0, %else54 ], !dbg !171
  %i60 = load i64, ptr %i, align 8, !dbg !172, !tbaa !13
  %id_start = alloca i64, align 8, !dbg !172
  store i64 %i60, ptr %id_start, align 8, !dbg !172
    #dbg_declare(ptr %id_start, !149, !DIExpression(), !173)
  br label %while.cond61, !dbg !174

post.cont58:                                      ; No predecessors!
  br label %merge55, !dbg !171

while.cond61:                                     ; preds = %merge100, %merge55
  %i64 = load i64, ptr %i, align 8, !dbg !174, !tbaa !13
  %lt65 = icmp slt i64 %i64, %call, !dbg !174
  %lt.i6466 = zext i1 %lt65 to i64, !dbg !174
  %cond67 = trunc i64 %lt.i6466 to i1, !dbg !174
  br i1 %cond67, label %while.body62, label %while.end63, !dbg !174

while.body62:                                     ; preds = %while.cond61
  %line68 = load i64, ptr %line, align 8, !dbg !175, !tbaa !13
  %i69 = load i64, ptr %i, align 8, !dbg !175, !tbaa !13
  %call70 = call i64 @byte_at(i64 %line68, i64 %i69), !dbg !175
  %ic = alloca i64, align 8, !dbg !175
  store i64 %call70, ptr %ic, align 8, !dbg !175
    #dbg_declare(ptr %ic, !150, !DIExpression(), !176)
  %eq71 = icmp eq i64 %call70, 32, !dbg !175
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !175
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !175
  br i1 %cond73, label %then74, label %else75, !dbg !175

while.end63:                                      ; preds = %then98, %then90, %then82, %then74, %while.cond61
  %line105 = load i64, ptr %line, align 8, !dbg !177, !tbaa !13
  %i106 = load i64, ptr %i, align 8, !dbg !177, !tbaa !13
  %call107 = call i64 @slice(i64 %line105, i64 %i60, i64 %i106), !dbg !177
  %id = alloca i64, align 8, !dbg !177
  store i64 %call107, ptr %id, align 8, !dbg !177
    #dbg_declare(ptr %id, !151, !DIExpression(), !178)
  %symbol108 = load i64, ptr %symbol, align 8, !dbg !177, !tbaa !13
  %call109 = call i64 @str_eq(i64 %call107, i64 %symbol108), !dbg !177
  %eq110 = icmp eq i64 %call109, 1, !dbg !177
  %eq.i64111 = zext i1 %eq110 to i64, !dbg !177
  %cond112 = trunc i64 %eq.i64111 to i1, !dbg !177
  br i1 %cond112, label %then113, label %else114, !dbg !177

then74:                                           ; preds = %while.body62
  br label %while.end63, !dbg !179

else75:                                           ; preds = %while.body62
  br label %merge76, !dbg !179

merge76:                                          ; preds = %else75, %post.break77
  %ifval78 = phi i64 [ 0, %post.break77 ], [ 0, %else75 ], !dbg !179
  %eq79 = icmp eq i64 %call70, 44, !dbg !179
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !179
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !179
  br i1 %cond81, label %then82, label %else83, !dbg !179

post.break77:                                     ; No predecessors!
  br label %merge76, !dbg !179

then82:                                           ; preds = %merge76
  br label %while.end63, !dbg !180

else83:                                           ; preds = %merge76
  br label %merge84, !dbg !180

merge84:                                          ; preds = %else83, %post.break85
  %ifval86 = phi i64 [ 0, %post.break85 ], [ 0, %else83 ], !dbg !180
  %eq87 = icmp eq i64 %call70, 125, !dbg !180
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !180
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !180
  br i1 %cond89, label %then90, label %else91, !dbg !180

post.break85:                                     ; No predecessors!
  br label %merge84, !dbg !180

then90:                                           ; preds = %merge84
  br label %while.end63, !dbg !181

else91:                                           ; preds = %merge84
  br label %merge92, !dbg !181

merge92:                                          ; preds = %else91, %post.break93
  %ifval94 = phi i64 [ 0, %post.break93 ], [ 0, %else91 ], !dbg !181
  %eq95 = icmp eq i64 %call70, 10, !dbg !181
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !181
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !181
  br i1 %cond97, label %then98, label %else99, !dbg !181

post.break93:                                     ; No predecessors!
  br label %merge92, !dbg !181

then98:                                           ; preds = %merge92
  br label %while.end63, !dbg !182

else99:                                           ; preds = %merge92
  br label %merge100, !dbg !182

merge100:                                         ; preds = %else99, %post.break101
  %ifval102 = phi i64 [ 0, %post.break101 ], [ 0, %else99 ], !dbg !182
  %i103 = load i64, ptr %i, align 8, !dbg !183, !tbaa !13
  %add104 = add i64 %i103, 1, !dbg !183
  store i64 %add104, ptr %i, align 8, !dbg !183, !tbaa !13
  br label %while.cond61, !dbg !183

post.break101:                                    ; No predecessors!
  br label %merge100, !dbg !182

then113:                                          ; preds = %while.end63
  ret i64 1, !dbg !184

else114:                                          ; preds = %while.end63
  br label %merge115, !dbg !184

merge115:                                         ; preds = %else114
  br label %while.cond15, !dbg !184
}

define internal i64 @has_close_brace(i64 %0) !dbg !185 {
entry:
  %s = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %s, align 8, !dbg !164
  %s1 = load i64, ptr %s, align 8, !dbg !189, !tbaa !13
  %call = call i64 @len(i64 %s1), !dbg !189
  %slen = alloca i64, align 8, !dbg !189
  store i64 %call, ptr %slen, align 8, !dbg !189
    #dbg_declare(ptr %slen, !187, !DIExpression(), !190)
  %i = alloca i64, align 8, !dbg !191
  store i64 0, ptr %i, align 8, !dbg !191, !tbaa !13
    #dbg_declare(ptr %i, !188, !DIExpression(), !192)
  br label %while.cond, !dbg !193

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !193, !tbaa !13
  %lt = icmp slt i64 %i2, %call, !dbg !193
  %lt.i64 = zext i1 %lt to i64, !dbg !193
  %cond = trunc i64 %lt.i64 to i1, !dbg !193
  br i1 %cond, label %while.body, label %while.end, !dbg !193

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !193, !tbaa !13
  %i4 = load i64, ptr %i, align 8, !dbg !193, !tbaa !13
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !193
  %eq = icmp eq i64 %call5, 125, !dbg !193
  %eq.i64 = zext i1 %eq to i64, !dbg !193
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !193
  br i1 %cond6, label %then, label %else, !dbg !193

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !194

then:                                             ; preds = %while.body
  ret i64 1, !dbg !195

else:                                             ; preds = %while.body
  br label %merge, !dbg !195

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !196, !tbaa !13
  %add = add i64 %i7, 1, !dbg !196
  store i64 %add, ptr %i, align 8, !dbg !196, !tbaa !13
  br label %while.cond, !dbg !196
}

define internal i64 @find_close_brace(i64 %0, i64 %1, i64 %2) !dbg !197 {
entry:
  %content = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %content, align 8, !dbg !194
  %from = alloca i64, align 8, !dbg !194
  store i64 %1, ptr %from, align 8, !dbg !194
  %total = alloca i64, align 8, !dbg !194
  store i64 %2, ptr %total, align 8, !dbg !194
  %i = alloca i64, align 8, !dbg !200
  %from1 = load i64, ptr %from, align 8, !dbg !200, !tbaa !13
  store i64 %from1, ptr %i, align 8, !dbg !200, !tbaa !13
    #dbg_declare(ptr %i, !199, !DIExpression(), !201)
  br label %while.cond, !dbg !202

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !202, !tbaa !13
  %total3 = load i64, ptr %total, align 8, !dbg !202, !tbaa !13
  %lt = icmp slt i64 %i2, %total3, !dbg !202
  %lt.i64 = zext i1 %lt to i64, !dbg !202
  %cond = trunc i64 %lt.i64 to i1, !dbg !202
  br i1 %cond, label %while.body, label %while.end, !dbg !202

while.body:                                       ; preds = %while.cond
  %content4 = load i64, ptr %content, align 8, !dbg !202, !tbaa !13
  %i5 = load i64, ptr %i, align 8, !dbg !202, !tbaa !13
  %call = call i64 @byte_at(i64 %content4, i64 %i5), !dbg !202
  %eq = icmp eq i64 %call, 125, !dbg !202
  %eq.i64 = zext i1 %eq to i64, !dbg !202
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !202
  br i1 %cond6, label %then, label %else, !dbg !202

while.end:                                        ; preds = %while.cond
  %total9 = load i64, ptr %total, align 8, !dbg !203, !tbaa !13
  ret i64 %total9, !dbg !203

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !204, !tbaa !13
  ret i64 %i7, !dbg !204

else:                                             ; preds = %while.body
  br label %merge, !dbg !204

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !205, !tbaa !13
  %add = add i64 %i8, 1, !dbg !205
  store i64 %add, ptr %i, align 8, !dbg !205, !tbaa !13
  br label %while.cond, !dbg !205
}

define internal i64 @collect_use_block(i64 %0, i64 %1, i64 %2) !dbg !206 {
entry:
  %content = alloca i64, align 8, !dbg !203
  store i64 %0, ptr %content, align 8, !dbg !203
  %start = alloca i64, align 8, !dbg !203
  store i64 %1, ptr %start, align 8, !dbg !203
  %total = alloca i64, align 8, !dbg !203
  store i64 %2, ptr %total, align 8, !dbg !203
  %content1 = load i64, ptr %content, align 8, !dbg !209, !tbaa !13
  %start2 = load i64, ptr %start, align 8, !dbg !209, !tbaa !13
  %total3 = load i64, ptr %total, align 8, !dbg !209, !tbaa !13
  %call = call i64 @find_close_brace(i64 %content1, i64 %start2, i64 %total3), !dbg !209
  %end = alloca i64, align 8, !dbg !209
  store i64 %call, ptr %end, align 8, !dbg !209
    #dbg_declare(ptr %end, !208, !DIExpression(), !210)
  %total4 = load i64, ptr %total, align 8, !dbg !209, !tbaa !13
  %ge = icmp sge i64 %call, %total4, !dbg !209
  %ge.i64 = zext i1 %ge to i64, !dbg !209
  %cond = trunc i64 %ge.i64 to i1, !dbg !209
  br i1 %cond, label %then, label %else, !dbg !209

then:                                             ; preds = %entry
  %content5 = load i64, ptr %content, align 8, !dbg !211, !tbaa !13
  %start6 = load i64, ptr %start, align 8, !dbg !211, !tbaa !13
  %total7 = load i64, ptr %total, align 8, !dbg !211, !tbaa !13
  %call8 = call i64 @slice(i64 %content5, i64 %start6, i64 %total7), !dbg !211
  ret i64 %call8, !dbg !211

else:                                             ; preds = %entry
  br label %merge, !dbg !211

merge:                                            ; preds = %else
  %content9 = load i64, ptr %content, align 8, !dbg !212, !tbaa !13
  %start10 = load i64, ptr %start, align 8, !dbg !212, !tbaa !13
  %add = add i64 %call, 1, !dbg !212
  %call11 = call i64 @slice(i64 %content9, i64 %start10, i64 %add), !dbg !212
  ret i64 %call11, !dbg !212
}

define i64 @find_import_module(i64 %0, i64 %1) !dbg !213 {
entry:
  %content = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %content, align 8, !dbg !212
  %symbol = alloca i64, align 8, !dbg !212
  store i64 %1, ptr %symbol, align 8, !dbg !212
  %content1 = load i64, ptr %content, align 8, !dbg !223, !tbaa !13
  %call = call i64 @len(i64 %content1), !dbg !223
  %total = alloca i64, align 8, !dbg !223
  store i64 %call, ptr %total, align 8, !dbg !223
    #dbg_declare(ptr %total, !215, !DIExpression(), !224)
  %pos = alloca i64, align 8, !dbg !225
  store i64 0, ptr %pos, align 8, !dbg !225, !tbaa !13
    #dbg_declare(ptr %pos, !216, !DIExpression(), !226)
  %line_start = alloca i64, align 8, !dbg !227
  store i64 0, ptr %line_start, align 8, !dbg !227, !tbaa !13
    #dbg_declare(ptr %line_start, !217, !DIExpression(), !228)
  br label %while.cond, !dbg !229

while.cond:                                       ; preds = %merge38, %then27, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !229, !tbaa !13
  %le = icmp sle i64 %pos2, %call, !dbg !229
  %le.i64 = zext i1 %le to i64, !dbg !229
  %cond = trunc i64 %le.i64 to i1, !dbg !229
  br i1 %cond, label %while.body, label %while.end, !dbg !229

while.body:                                       ; preds = %while.cond
  %pos3 = load i64, ptr %pos, align 8, !dbg !230, !tbaa !13
  %eq = icmp eq i64 %pos3, %call, !dbg !230
  %eq.i64 = zext i1 %eq to i64, !dbg !230
  %at_end = alloca i64, align 8, !dbg !230
  store i64 %eq.i64, ptr %at_end, align 8, !dbg !230
    #dbg_declare(ptr %at_end, !218, !DIExpression(), !231)
  %is_newline = alloca i64, align 8, !dbg !232
  store i64 0, ptr %is_newline, align 8, !dbg !232, !tbaa !13
    #dbg_declare(ptr %is_newline, !219, !DIExpression(), !233)
  %eq4 = icmp eq i64 %eq.i64, 0, !dbg !232
  %eq.i645 = zext i1 %eq4 to i64, !dbg !232
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !232
  br i1 %cond6, label %then, label %else, !dbg !232

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !234

then:                                             ; preds = %while.body
  %content7 = load i64, ptr %content, align 8, !dbg !232, !tbaa !13
  %pos8 = load i64, ptr %pos, align 8, !dbg !232, !tbaa !13
  %call9 = call i64 @byte_at(i64 %content7, i64 %pos8), !dbg !232
  %eq10 = icmp eq i64 %call9, 10, !dbg !232
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !232
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !232
  br i1 %cond12, label %then13, label %else14, !dbg !232

else:                                             ; preds = %while.body
  br label %merge, !dbg !235

merge:                                            ; preds = %else, %merge15
  %ifval16 = phi i64 [ %ifval, %merge15 ], [ 0, %else ], !dbg !235
  %eq17 = icmp eq i64 %eq.i64, 0, !dbg !235
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !235
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !235
  br i1 %cond19, label %then20, label %else21, !dbg !235

then13:                                           ; preds = %then
  store i64 1, ptr %is_newline, align 8, !dbg !235, !tbaa !13
  br label %merge15, !dbg !235

else14:                                           ; preds = %then
  br label %merge15, !dbg !235

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ 1, %then13 ], [ 0, %else14 ], !dbg !235
  br label %merge, !dbg !235

then20:                                           ; preds = %merge
  %is_newline23 = load i64, ptr %is_newline, align 8, !dbg !235, !tbaa !13
  %eq24 = icmp eq i64 %is_newline23, 0, !dbg !235
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !235
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !235
  br i1 %cond26, label %then27, label %else28, !dbg !235

else21:                                           ; preds = %merge
  br label %merge22, !dbg !236

merge22:                                          ; preds = %else21, %merge29
  %ifval32 = phi i64 [ %ifval31, %merge29 ], [ 0, %else21 ], !dbg !236
  %pos33 = load i64, ptr %pos, align 8, !dbg !236, !tbaa !13
  %line_start34 = load i64, ptr %line_start, align 8, !dbg !236, !tbaa !13
  %gt = icmp sgt i64 %pos33, %line_start34, !dbg !236
  %gt.i64 = zext i1 %gt to i64, !dbg !236
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !236
  br i1 %cond35, label %then36, label %else37, !dbg !236

then27:                                           ; preds = %then20
  %pos30 = load i64, ptr %pos, align 8, !dbg !237, !tbaa !13
  %add = add i64 %pos30, 1, !dbg !237
  store i64 %add, ptr %pos, align 8, !dbg !237, !tbaa !13
  br label %while.cond, !dbg !236

else28:                                           ; preds = %then20
  br label %merge29, !dbg !236

merge29:                                          ; preds = %else28, %post.cont
  %ifval31 = phi i64 [ 0, %post.cont ], [ 0, %else28 ], !dbg !236
  br label %merge22, !dbg !236

post.cont:                                        ; No predecessors!
  br label %merge29, !dbg !236

then36:                                           ; preds = %merge22
  %content39 = load i64, ptr %content, align 8, !dbg !238, !tbaa !13
  %line_start40 = load i64, ptr %line_start, align 8, !dbg !238, !tbaa !13
  %pos41 = load i64, ptr %pos, align 8, !dbg !238, !tbaa !13
  %call42 = call i64 @slice(i64 %content39, i64 %line_start40, i64 %pos41), !dbg !238
  %line = alloca i64, align 8, !dbg !238
  store i64 %call42, ptr %line, align 8, !dbg !238
    #dbg_declare(ptr %line, !220, !DIExpression(), !239)
  %call43 = call i64 @is_use_line(i64 %call42), !dbg !238
  %eq44 = icmp eq i64 %call43, 1, !dbg !238
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !238
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !238
  br i1 %cond46, label %then47, label %else48, !dbg !238

else37:                                           ; preds = %merge22
  br label %merge38, !dbg !240

merge38:                                          ; preds = %else37, %merge49
  %ifval92 = phi i64 [ %ifval91, %merge49 ], [ 0, %else37 ], !dbg !240
  %pos93 = load i64, ptr %pos, align 8, !dbg !241, !tbaa !13
  %add94 = add i64 %pos93, 1, !dbg !241
  store i64 %add94, ptr %pos, align 8, !dbg !241, !tbaa !13
  %pos95 = load i64, ptr %pos, align 8, !dbg !242, !tbaa !13
  store i64 %pos95, ptr %line_start, align 8, !dbg !242, !tbaa !13
  br label %while.cond, !dbg !242

then47:                                           ; preds = %then36
  %call50 = call i64 @has_close_brace(i64 %call42), !dbg !238
  %eq51 = icmp eq i64 %call50, 1, !dbg !238
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !238
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !238
  br i1 %cond53, label %then54, label %else55, !dbg !238

else48:                                           ; preds = %then36
  br label %merge49, !dbg !240

merge49:                                          ; preds = %else48, %merge56
  %ifval91 = phi i64 [ %ifval90, %merge56 ], [ 0, %else48 ], !dbg !240
  br label %merge38, !dbg !240

then54:                                           ; preds = %then47
  %symbol57 = load i64, ptr %symbol, align 8, !dbg !238, !tbaa !13
  %call58 = call i64 @use_has_symbol(i64 %call42, i64 %symbol57), !dbg !238
  %eq59 = icmp eq i64 %call58, 1, !dbg !238
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !238
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !238
  br i1 %cond61, label %then62, label %else63, !dbg !238

else55:                                           ; preds = %then47
  %content66 = load i64, ptr %content, align 8, !dbg !243, !tbaa !13
  %line_start67 = load i64, ptr %line_start, align 8, !dbg !243, !tbaa !13
  %call68 = call i64 @collect_use_block(i64 %content66, i64 %line_start67, i64 %call), !dbg !243
  %block = alloca i64, align 8, !dbg !243
  store i64 %call68, ptr %block, align 8, !dbg !243
    #dbg_declare(ptr %block, !221, !DIExpression(), !244)
  %symbol69 = load i64, ptr %symbol, align 8, !dbg !243, !tbaa !13
  %call70 = call i64 @use_has_symbol(i64 %call68, i64 %symbol69), !dbg !243
  %eq71 = icmp eq i64 %call70, 1, !dbg !243
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !243
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !243
  br i1 %cond73, label %then74, label %else75, !dbg !243

merge56:                                          ; preds = %merge87, %merge64
  %ifval90 = phi i64 [ 0, %merge64 ], [ %ifval89, %merge87 ], !dbg !240
  br label %merge49, !dbg !240

then62:                                           ; preds = %then54
  %call65 = call i64 @extract_use_module(i64 %call42), !dbg !245
  ret i64 %call65, !dbg !245

else63:                                           ; preds = %then54
  br label %merge64, !dbg !245

merge64:                                          ; preds = %else63
  br label %merge56, !dbg !245

then74:                                           ; preds = %else55
  %call77 = call i64 @extract_use_module(i64 %call42), !dbg !246
  ret i64 %call77, !dbg !246

else75:                                           ; preds = %else55
  br label %merge76, !dbg !246

merge76:                                          ; preds = %else75
  %content78 = load i64, ptr %content, align 8, !dbg !247, !tbaa !13
  %line_start79 = load i64, ptr %line_start, align 8, !dbg !247, !tbaa !13
  %call80 = call i64 @find_close_brace(i64 %content78, i64 %line_start79, i64 %call), !dbg !247
  %close_pos = alloca i64, align 8, !dbg !247
  store i64 %call80, ptr %close_pos, align 8, !dbg !247
    #dbg_declare(ptr %close_pos, !222, !DIExpression(), !248)
  %pos81 = load i64, ptr %pos, align 8, !dbg !247, !tbaa !13
  %gt82 = icmp sgt i64 %call80, %pos81, !dbg !247
  %gt.i6483 = zext i1 %gt82 to i64, !dbg !247
  %cond84 = trunc i64 %gt.i6483 to i1, !dbg !247
  br i1 %cond84, label %then85, label %else86, !dbg !247

then85:                                           ; preds = %merge76
  store i64 %call80, ptr %pos, align 8, !dbg !249, !tbaa !13
  %add88 = add i64 %call80, 1, !dbg !240
  store i64 %add88, ptr %line_start, align 8, !dbg !240, !tbaa !13
  br label %merge87, !dbg !240

else86:                                           ; preds = %merge76
  br label %merge87, !dbg !240

merge87:                                          ; preds = %else86, %then85
  %ifval89 = phi i64 [ %add88, %then85 ], [ 0, %else86 ], !dbg !240
  br label %merge56, !dbg !240
}

define i64 @resolve_module_path(i64 %0, i64 %1) !dbg !250 {
entry:
  %src_root = alloca i64, align 8, !dbg !234
  store i64 %0, ptr %src_root, align 8, !dbg !234
  %module_path = alloca i64, align 8, !dbg !234
  store i64 %1, ptr %module_path, align 8, !dbg !234
  %module_path1 = load i64, ptr %module_path, align 8, !dbg !257, !tbaa !13
  %call = call i64 @len(i64 %module_path1), !dbg !257
  %mlen = alloca i64, align 8, !dbg !257
  store i64 %call, ptr %mlen, align 8, !dbg !257
    #dbg_declare(ptr %mlen, !252, !DIExpression(), !258)
  %eq = icmp eq i64 %call, 0, !dbg !257
  %eq.i64 = zext i1 %eq to i64, !dbg !257
  %cond = trunc i64 %eq.i64 to i1, !dbg !257
  br i1 %cond, label %then, label %else, !dbg !257

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !259

else:                                             ; preds = %entry
  br label %merge, !dbg !259

merge:                                            ; preds = %else
  %dot_pos = alloca i64, align 8, !dbg !260
  store i64 -1, ptr %dot_pos, align 8, !dbg !260, !tbaa !13
    #dbg_declare(ptr %dot_pos, !253, !DIExpression(), !261)
  %i = alloca i64, align 8, !dbg !262
  store i64 0, ptr %i, align 8, !dbg !262, !tbaa !13
    #dbg_declare(ptr %i, !254, !DIExpression(), !263)
  br label %while.cond, !dbg !264

while.cond:                                       ; preds = %merge12, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !264, !tbaa !13
  %lt = icmp slt i64 %i2, %call, !dbg !264
  %lt.i64 = zext i1 %lt to i64, !dbg !264
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !264
  br i1 %cond3, label %while.body, label %while.end, !dbg !264

while.body:                                       ; preds = %while.cond
  %module_path4 = load i64, ptr %module_path, align 8, !dbg !264, !tbaa !13
  %i5 = load i64, ptr %i, align 8, !dbg !264, !tbaa !13
  %call6 = call i64 @byte_at(i64 %module_path4, i64 %i5), !dbg !264
  %eq7 = icmp eq i64 %call6, 46, !dbg !264
  %eq.i648 = zext i1 %eq7 to i64, !dbg !264
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !264
  br i1 %cond9, label %then10, label %else11, !dbg !264

while.end:                                        ; preds = %then10, %while.cond
  %dot_pos15 = load i64, ptr %dot_pos, align 8, !dbg !265, !tbaa !13
  %lt16 = icmp slt i64 %dot_pos15, 0, !dbg !265
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !265
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !265
  br i1 %cond18, label %then19, label %else20, !dbg !265

then10:                                           ; preds = %while.body
  %i13 = load i64, ptr %i, align 8, !dbg !266, !tbaa !13
  store i64 %i13, ptr %dot_pos, align 8, !dbg !266, !tbaa !13
  br label %while.end, !dbg !267

else11:                                           ; preds = %while.body
  br label %merge12, !dbg !267

merge12:                                          ; preds = %else11, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else11 ], !dbg !267
  %i14 = load i64, ptr %i, align 8, !dbg !265, !tbaa !13
  %add = add i64 %i14, 1, !dbg !265
  store i64 %add, ptr %i, align 8, !dbg !265, !tbaa !13
  br label %while.cond, !dbg !265

post.break:                                       ; No predecessors!
  br label %merge12, !dbg !267

then19:                                           ; preds = %while.end
  %src_root22 = load i64, ptr %src_root, align 8, !dbg !268, !tbaa !13
  %module_path23 = load i64, ptr %module_path, align 8, !dbg !268, !tbaa !13
  %concat = call i64 @__vela_string_concat(i64 %src_root22, i64 %module_path23), !dbg !268
  %concat24 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !268
  %module_path25 = load i64, ptr %module_path, align 8, !dbg !268, !tbaa !13
  %concat26 = call i64 @__vela_string_concat(i64 %concat24, i64 %module_path25), !dbg !268
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !268
  ret i64 %concat27, !dbg !268

else20:                                           ; preds = %while.end
  br label %merge21, !dbg !268

merge21:                                          ; preds = %else20
  %module_path28 = load i64, ptr %module_path, align 8, !dbg !269, !tbaa !13
  %dot_pos29 = load i64, ptr %dot_pos, align 8, !dbg !269, !tbaa !13
  %call30 = call i64 @slice(i64 %module_path28, i64 0, i64 %dot_pos29), !dbg !269
  %dir = alloca i64, align 8, !dbg !269
  store i64 %call30, ptr %dir, align 8, !dbg !269
    #dbg_declare(ptr %dir, !255, !DIExpression(), !270)
  %module_path31 = load i64, ptr %module_path, align 8, !dbg !271, !tbaa !13
  %dot_pos32 = load i64, ptr %dot_pos, align 8, !dbg !271, !tbaa !13
  %add33 = add i64 %dot_pos32, 1, !dbg !271
  %call34 = call i64 @slice(i64 %module_path31, i64 %add33, i64 %call), !dbg !271
  %file = alloca i64, align 8, !dbg !271
  store i64 %call34, ptr %file, align 8, !dbg !271
    #dbg_declare(ptr %file, !256, !DIExpression(), !272)
  %src_root35 = load i64, ptr %src_root, align 8, !dbg !273, !tbaa !13
  %concat36 = call i64 @__vela_string_concat(i64 %src_root35, i64 %call30), !dbg !273
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !273
  %concat38 = call i64 @__vela_string_concat(i64 %concat37, i64 %call34), !dbg !273
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !273
  ret i64 %concat39, !dbg !273
}

define internal i64 @try_find_in_dirs(i64 %0, i64 %1) !dbg !274 {
entry:
  %src_root = alloca i64, align 8, !dbg !273
  store i64 %0, ptr %src_root, align 8, !dbg !273
  %name = alloca i64, align 8, !dbg !273
  store i64 %1, ptr %name, align 8, !dbg !273
  %path = alloca i64, align 8, !dbg !277
  %src_root1 = load i64, ptr %src_root, align 8, !dbg !277, !tbaa !13
  %concat = call i64 @__vela_string_concat(i64 %src_root1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !277
  %name2 = load i64, ptr %name, align 8, !dbg !277, !tbaa !13
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %name2), !dbg !277
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !277
  store i64 %concat4, ptr %path, align 8, !dbg !277, !tbaa !13
    #dbg_declare(ptr %path, !276, !DIExpression(), !278)
  %path5 = load i64, ptr %path, align 8, !dbg !277, !tbaa !13
  %call = call i64 @lsp_file_exists(i64 %path5), !dbg !277
  %eq = icmp eq i64 %call, 1, !dbg !277
  %eq.i64 = zext i1 %eq to i64, !dbg !277
  %cond = trunc i64 %eq.i64 to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  %path6 = load i64, ptr %path, align 8, !dbg !279, !tbaa !13
  ret i64 %path6, !dbg !279

else:                                             ; preds = %entry
  br label %merge, !dbg !279

merge:                                            ; preds = %else
  %src_root7 = load i64, ptr %src_root, align 8, !dbg !280, !tbaa !13
  %concat8 = call i64 @__vela_string_concat(i64 %src_root7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !280
  %name9 = load i64, ptr %name, align 8, !dbg !280, !tbaa !13
  %concat10 = call i64 @__vela_string_concat(i64 %concat8, i64 %name9), !dbg !280
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !280
  store i64 %concat11, ptr %path, align 8, !dbg !280, !tbaa !13
  %path12 = load i64, ptr %path, align 8, !dbg !280, !tbaa !13
  %call13 = call i64 @lsp_file_exists(i64 %path12), !dbg !280
  %eq14 = icmp eq i64 %call13, 1, !dbg !280
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !280
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !280
  br i1 %cond16, label %then17, label %else18, !dbg !280

then17:                                           ; preds = %merge
  %path20 = load i64, ptr %path, align 8, !dbg !281, !tbaa !13
  ret i64 %path20, !dbg !281

else18:                                           ; preds = %merge
  br label %merge19, !dbg !281

merge19:                                          ; preds = %else18
  %src_root21 = load i64, ptr %src_root, align 8, !dbg !282, !tbaa !13
  %concat22 = call i64 @__vela_string_concat(i64 %src_root21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !282
  %name23 = load i64, ptr %name, align 8, !dbg !282, !tbaa !13
  %concat24 = call i64 @__vela_string_concat(i64 %concat22, i64 %name23), !dbg !282
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !282
  store i64 %concat25, ptr %path, align 8, !dbg !282, !tbaa !13
  %path26 = load i64, ptr %path, align 8, !dbg !282, !tbaa !13
  %call27 = call i64 @lsp_file_exists(i64 %path26), !dbg !282
  %eq28 = icmp eq i64 %call27, 1, !dbg !282
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !282
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !282
  br i1 %cond30, label %then31, label %else32, !dbg !282

then31:                                           ; preds = %merge19
  %path34 = load i64, ptr %path, align 8, !dbg !283, !tbaa !13
  ret i64 %path34, !dbg !283

else32:                                           ; preds = %merge19
  br label %merge33, !dbg !283

merge33:                                          ; preds = %else32
  %src_root35 = load i64, ptr %src_root, align 8, !dbg !284, !tbaa !13
  %concat36 = call i64 @__vela_string_concat(i64 %src_root35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !284
  %name37 = load i64, ptr %name, align 8, !dbg !284, !tbaa !13
  %concat38 = call i64 @__vela_string_concat(i64 %concat36, i64 %name37), !dbg !284
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !284
  store i64 %concat39, ptr %path, align 8, !dbg !284, !tbaa !13
  %path40 = load i64, ptr %path, align 8, !dbg !284, !tbaa !13
  %call41 = call i64 @lsp_file_exists(i64 %path40), !dbg !284
  %eq42 = icmp eq i64 %call41, 1, !dbg !284
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !284
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !284
  br i1 %cond44, label %then45, label %else46, !dbg !284

then45:                                           ; preds = %merge33
  %path48 = load i64, ptr %path, align 8, !dbg !285, !tbaa !13
  ret i64 %path48, !dbg !285

else46:                                           ; preds = %merge33
  br label %merge47, !dbg !285

merge47:                                          ; preds = %else46
  %src_root49 = load i64, ptr %src_root, align 8, !dbg !286, !tbaa !13
  %concat50 = call i64 @__vela_string_concat(i64 %src_root49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !286
  %name51 = load i64, ptr %name, align 8, !dbg !286, !tbaa !13
  %concat52 = call i64 @__vela_string_concat(i64 %concat50, i64 %name51), !dbg !286
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !286
  store i64 %concat53, ptr %path, align 8, !dbg !286, !tbaa !13
  %path54 = load i64, ptr %path, align 8, !dbg !286, !tbaa !13
  %call55 = call i64 @lsp_file_exists(i64 %path54), !dbg !286
  %eq56 = icmp eq i64 %call55, 1, !dbg !286
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !286
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !286
  br i1 %cond58, label %then59, label %else60, !dbg !286

then59:                                           ; preds = %merge47
  %path62 = load i64, ptr %path, align 8, !dbg !287, !tbaa !13
  ret i64 %path62, !dbg !287

else60:                                           ; preds = %merge47
  br label %merge61, !dbg !287

merge61:                                          ; preds = %else60
  %src_root63 = load i64, ptr %src_root, align 8, !dbg !288, !tbaa !13
  %concat64 = call i64 @__vela_string_concat(i64 %src_root63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !288
  %name65 = load i64, ptr %name, align 8, !dbg !288, !tbaa !13
  %concat66 = call i64 @__vela_string_concat(i64 %concat64, i64 %name65), !dbg !288
  %concat67 = call i64 @__vela_string_concat(i64 %concat66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !288
  store i64 %concat67, ptr %path, align 8, !dbg !288, !tbaa !13
  %path68 = load i64, ptr %path, align 8, !dbg !288, !tbaa !13
  %call69 = call i64 @lsp_file_exists(i64 %path68), !dbg !288
  %eq70 = icmp eq i64 %call69, 1, !dbg !288
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !288
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !288
  br i1 %cond72, label %then73, label %else74, !dbg !288

then73:                                           ; preds = %merge61
  %path76 = load i64, ptr %path, align 8, !dbg !289, !tbaa !13
  ret i64 %path76, !dbg !289

else74:                                           ; preds = %merge61
  br label %merge75, !dbg !289

merge75:                                          ; preds = %else74
  %src_root77 = load i64, ptr %src_root, align 8, !dbg !290, !tbaa !13
  %concat78 = call i64 @__vela_string_concat(i64 %src_root77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !290
  %name79 = load i64, ptr %name, align 8, !dbg !290, !tbaa !13
  %concat80 = call i64 @__vela_string_concat(i64 %concat78, i64 %name79), !dbg !290
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !290
  store i64 %concat81, ptr %path, align 8, !dbg !290, !tbaa !13
  %path82 = load i64, ptr %path, align 8, !dbg !290, !tbaa !13
  %call83 = call i64 @lsp_file_exists(i64 %path82), !dbg !290
  %eq84 = icmp eq i64 %call83, 1, !dbg !290
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !290
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !290
  br i1 %cond86, label %then87, label %else88, !dbg !290

then87:                                           ; preds = %merge75
  %path90 = load i64, ptr %path, align 8, !dbg !291, !tbaa !13
  ret i64 %path90, !dbg !291

else88:                                           ; preds = %merge75
  br label %merge89, !dbg !291

merge89:                                          ; preds = %else88
  %src_root91 = load i64, ptr %src_root, align 8, !dbg !292, !tbaa !13
  %concat92 = call i64 @__vela_string_concat(i64 %src_root91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !292
  %name93 = load i64, ptr %name, align 8, !dbg !292, !tbaa !13
  %concat94 = call i64 @__vela_string_concat(i64 %concat92, i64 %name93), !dbg !292
  %concat95 = call i64 @__vela_string_concat(i64 %concat94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !292
  store i64 %concat95, ptr %path, align 8, !dbg !292, !tbaa !13
  %path96 = load i64, ptr %path, align 8, !dbg !292, !tbaa !13
  %call97 = call i64 @lsp_file_exists(i64 %path96), !dbg !292
  %eq98 = icmp eq i64 %call97, 1, !dbg !292
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !292
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !292
  br i1 %cond100, label %then101, label %else102, !dbg !292

then101:                                          ; preds = %merge89
  %path104 = load i64, ptr %path, align 8, !dbg !293, !tbaa !13
  ret i64 %path104, !dbg !293

else102:                                          ; preds = %merge89
  br label %merge103, !dbg !293

merge103:                                         ; preds = %else102
  %src_root105 = load i64, ptr %src_root, align 8, !dbg !294, !tbaa !13
  %concat106 = call i64 @__vela_string_concat(i64 %src_root105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !294
  %name107 = load i64, ptr %name, align 8, !dbg !294, !tbaa !13
  %concat108 = call i64 @__vela_string_concat(i64 %concat106, i64 %name107), !dbg !294
  %concat109 = call i64 @__vela_string_concat(i64 %concat108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !294
  store i64 %concat109, ptr %path, align 8, !dbg !294, !tbaa !13
  %path110 = load i64, ptr %path, align 8, !dbg !294, !tbaa !13
  %call111 = call i64 @lsp_file_exists(i64 %path110), !dbg !294
  %eq112 = icmp eq i64 %call111, 1, !dbg !294
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !294
  %cond114 = trunc i64 %eq.i64113 to i1, !dbg !294
  br i1 %cond114, label %then115, label %else116, !dbg !294

then115:                                          ; preds = %merge103
  %path118 = load i64, ptr %path, align 8, !dbg !295, !tbaa !13
  ret i64 %path118, !dbg !295

else116:                                          ; preds = %merge103
  br label %merge117, !dbg !295

merge117:                                         ; preds = %else116
  %src_root119 = load i64, ptr %src_root, align 8, !dbg !296, !tbaa !13
  %concat120 = call i64 @__vela_string_concat(i64 %src_root119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !296
  %name121 = load i64, ptr %name, align 8, !dbg !296, !tbaa !13
  %concat122 = call i64 @__vela_string_concat(i64 %concat120, i64 %name121), !dbg !296
  %concat123 = call i64 @__vela_string_concat(i64 %concat122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !296
  store i64 %concat123, ptr %path, align 8, !dbg !296, !tbaa !13
  %path124 = load i64, ptr %path, align 8, !dbg !296, !tbaa !13
  %call125 = call i64 @lsp_file_exists(i64 %path124), !dbg !296
  %eq126 = icmp eq i64 %call125, 1, !dbg !296
  %eq.i64127 = zext i1 %eq126 to i64, !dbg !296
  %cond128 = trunc i64 %eq.i64127 to i1, !dbg !296
  br i1 %cond128, label %then129, label %else130, !dbg !296

then129:                                          ; preds = %merge117
  %path132 = load i64, ptr %path, align 8, !dbg !297, !tbaa !13
  ret i64 %path132, !dbg !297

else130:                                          ; preds = %merge117
  br label %merge131, !dbg !297

merge131:                                         ; preds = %else130
  %src_root133 = load i64, ptr %src_root, align 8, !dbg !298, !tbaa !13
  %concat134 = call i64 @__vela_string_concat(i64 %src_root133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !298
  %name135 = load i64, ptr %name, align 8, !dbg !298, !tbaa !13
  %concat136 = call i64 @__vela_string_concat(i64 %concat134, i64 %name135), !dbg !298
  %concat137 = call i64 @__vela_string_concat(i64 %concat136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !298
  store i64 %concat137, ptr %path, align 8, !dbg !298, !tbaa !13
  %path138 = load i64, ptr %path, align 8, !dbg !298, !tbaa !13
  %call139 = call i64 @lsp_file_exists(i64 %path138), !dbg !298
  %eq140 = icmp eq i64 %call139, 1, !dbg !298
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !298
  %cond142 = trunc i64 %eq.i64141 to i1, !dbg !298
  br i1 %cond142, label %then143, label %else144, !dbg !298

then143:                                          ; preds = %merge131
  %path146 = load i64, ptr %path, align 8, !dbg !299, !tbaa !13
  ret i64 %path146, !dbg !299

else144:                                          ; preds = %merge131
  br label %merge145, !dbg !299

merge145:                                         ; preds = %else144
  %src_root147 = load i64, ptr %src_root, align 8, !dbg !300, !tbaa !13
  %concat148 = call i64 @__vela_string_concat(i64 %src_root147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !300
  %name149 = load i64, ptr %name, align 8, !dbg !300, !tbaa !13
  %concat150 = call i64 @__vela_string_concat(i64 %concat148, i64 %name149), !dbg !300
  %concat151 = call i64 @__vela_string_concat(i64 %concat150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !300
  store i64 %concat151, ptr %path, align 8, !dbg !300, !tbaa !13
  %path152 = load i64, ptr %path, align 8, !dbg !300, !tbaa !13
  %call153 = call i64 @lsp_file_exists(i64 %path152), !dbg !300
  %eq154 = icmp eq i64 %call153, 1, !dbg !300
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !300
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !300
  br i1 %cond156, label %then157, label %else158, !dbg !300

then157:                                          ; preds = %merge145
  %path160 = load i64, ptr %path, align 8, !dbg !301, !tbaa !13
  ret i64 %path160, !dbg !301

else158:                                          ; preds = %merge145
  br label %merge159, !dbg !301

merge159:                                         ; preds = %else158
  %src_root161 = load i64, ptr %src_root, align 8, !dbg !302, !tbaa !13
  %concat162 = call i64 @__vela_string_concat(i64 %src_root161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !302
  %name163 = load i64, ptr %name, align 8, !dbg !302, !tbaa !13
  %concat164 = call i64 @__vela_string_concat(i64 %concat162, i64 %name163), !dbg !302
  %concat165 = call i64 @__vela_string_concat(i64 %concat164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !302
  store i64 %concat165, ptr %path, align 8, !dbg !302, !tbaa !13
  %path166 = load i64, ptr %path, align 8, !dbg !302, !tbaa !13
  %call167 = call i64 @lsp_file_exists(i64 %path166), !dbg !302
  %eq168 = icmp eq i64 %call167, 1, !dbg !302
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !302
  %cond170 = trunc i64 %eq.i64169 to i1, !dbg !302
  br i1 %cond170, label %then171, label %else172, !dbg !302

then171:                                          ; preds = %merge159
  %path174 = load i64, ptr %path, align 8, !dbg !303, !tbaa !13
  ret i64 %path174, !dbg !303

else172:                                          ; preds = %merge159
  br label %merge173, !dbg !303

merge173:                                         ; preds = %else172
  %src_root175 = load i64, ptr %src_root, align 8, !dbg !304, !tbaa !13
  %concat176 = call i64 @__vela_string_concat(i64 %src_root175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !304
  %name177 = load i64, ptr %name, align 8, !dbg !304, !tbaa !13
  %concat178 = call i64 @__vela_string_concat(i64 %concat176, i64 %name177), !dbg !304
  %concat179 = call i64 @__vela_string_concat(i64 %concat178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !304
  store i64 %concat179, ptr %path, align 8, !dbg !304, !tbaa !13
  %path180 = load i64, ptr %path, align 8, !dbg !304, !tbaa !13
  %call181 = call i64 @lsp_file_exists(i64 %path180), !dbg !304
  %eq182 = icmp eq i64 %call181, 1, !dbg !304
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !304
  %cond184 = trunc i64 %eq.i64183 to i1, !dbg !304
  br i1 %cond184, label %then185, label %else186, !dbg !304

then185:                                          ; preds = %merge173
  %path188 = load i64, ptr %path, align 8, !dbg !305, !tbaa !13
  ret i64 %path188, !dbg !305

else186:                                          ; preds = %merge173
  br label %merge187, !dbg !305

merge187:                                         ; preds = %else186
  %src_root189 = load i64, ptr %src_root, align 8, !dbg !306, !tbaa !13
  %concat190 = call i64 @__vela_string_concat(i64 %src_root189, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !306
  %name191 = load i64, ptr %name, align 8, !dbg !306, !tbaa !13
  %concat192 = call i64 @__vela_string_concat(i64 %concat190, i64 %name191), !dbg !306
  %concat193 = call i64 @__vela_string_concat(i64 %concat192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !306
  store i64 %concat193, ptr %path, align 8, !dbg !306, !tbaa !13
  %path194 = load i64, ptr %path, align 8, !dbg !306, !tbaa !13
  %call195 = call i64 @lsp_file_exists(i64 %path194), !dbg !306
  %eq196 = icmp eq i64 %call195, 1, !dbg !306
  %eq.i64197 = zext i1 %eq196 to i64, !dbg !306
  %cond198 = trunc i64 %eq.i64197 to i1, !dbg !306
  br i1 %cond198, label %then199, label %else200, !dbg !306

then199:                                          ; preds = %merge187
  %path202 = load i64, ptr %path, align 8, !dbg !307, !tbaa !13
  ret i64 %path202, !dbg !307

else200:                                          ; preds = %merge187
  br label %merge201, !dbg !307

merge201:                                         ; preds = %else200
  %src_root203 = load i64, ptr %src_root, align 8, !dbg !308, !tbaa !13
  %concat204 = call i64 @__vela_string_concat(i64 %src_root203, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !308
  %name205 = load i64, ptr %name, align 8, !dbg !308, !tbaa !13
  %concat206 = call i64 @__vela_string_concat(i64 %concat204, i64 %name205), !dbg !308
  %concat207 = call i64 @__vela_string_concat(i64 %concat206, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !308
  store i64 %concat207, ptr %path, align 8, !dbg !308, !tbaa !13
  %path208 = load i64, ptr %path, align 8, !dbg !308, !tbaa !13
  %call209 = call i64 @lsp_file_exists(i64 %path208), !dbg !308
  %eq210 = icmp eq i64 %call209, 1, !dbg !308
  %eq.i64211 = zext i1 %eq210 to i64, !dbg !308
  %cond212 = trunc i64 %eq.i64211 to i1, !dbg !308
  br i1 %cond212, label %then213, label %else214, !dbg !308

then213:                                          ; preds = %merge201
  %path216 = load i64, ptr %path, align 8, !dbg !309, !tbaa !13
  ret i64 %path216, !dbg !309

else214:                                          ; preds = %merge201
  br label %merge215, !dbg !309

merge215:                                         ; preds = %else214
  %src_root217 = load i64, ptr %src_root, align 8, !dbg !310, !tbaa !13
  %concat218 = call i64 @__vela_string_concat(i64 %src_root217, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !310
  %name219 = load i64, ptr %name, align 8, !dbg !310, !tbaa !13
  %concat220 = call i64 @__vela_string_concat(i64 %concat218, i64 %name219), !dbg !310
  %concat221 = call i64 @__vela_string_concat(i64 %concat220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !310
  store i64 %concat221, ptr %path, align 8, !dbg !310, !tbaa !13
  %path222 = load i64, ptr %path, align 8, !dbg !310, !tbaa !13
  %call223 = call i64 @lsp_file_exists(i64 %path222), !dbg !310
  %eq224 = icmp eq i64 %call223, 1, !dbg !310
  %eq.i64225 = zext i1 %eq224 to i64, !dbg !310
  %cond226 = trunc i64 %eq.i64225 to i1, !dbg !310
  br i1 %cond226, label %then227, label %else228, !dbg !310

then227:                                          ; preds = %merge215
  %path230 = load i64, ptr %path, align 8, !dbg !311, !tbaa !13
  ret i64 %path230, !dbg !311

else228:                                          ; preds = %merge215
  br label %merge229, !dbg !311

merge229:                                         ; preds = %else228
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !312
}

define internal i64 @is_single_segment(i64 %0) !dbg !313 {
entry:
  %module_path = alloca i64, align 8, !dbg !312
  store i64 %0, ptr %module_path, align 8, !dbg !312
  %module_path1 = load i64, ptr %module_path, align 8, !dbg !317, !tbaa !13
  %call = call i64 @len(i64 %module_path1), !dbg !317
  %mlen = alloca i64, align 8, !dbg !317
  store i64 %call, ptr %mlen, align 8, !dbg !317
    #dbg_declare(ptr %mlen, !315, !DIExpression(), !318)
  %i = alloca i64, align 8, !dbg !319
  store i64 0, ptr %i, align 8, !dbg !319, !tbaa !13
    #dbg_declare(ptr %i, !316, !DIExpression(), !320)
  br label %while.cond, !dbg !321

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !321, !tbaa !13
  %lt = icmp slt i64 %i2, %call, !dbg !321
  %lt.i64 = zext i1 %lt to i64, !dbg !321
  %cond = trunc i64 %lt.i64 to i1, !dbg !321
  br i1 %cond, label %while.body, label %while.end, !dbg !321

while.body:                                       ; preds = %while.cond
  %module_path3 = load i64, ptr %module_path, align 8, !dbg !321, !tbaa !13
  %i4 = load i64, ptr %i, align 8, !dbg !321, !tbaa !13
  %call5 = call i64 @byte_at(i64 %module_path3, i64 %i4), !dbg !321
  %eq = icmp eq i64 %call5, 46, !dbg !321
  %eq.i64 = zext i1 %eq to i64, !dbg !321
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !321
  br i1 %cond6, label %then, label %else, !dbg !321

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !322

then:                                             ; preds = %while.body
  ret i64 0, !dbg !323

else:                                             ; preds = %while.body
  br label %merge, !dbg !323

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !324, !tbaa !13
  %add = add i64 %i7, 1, !dbg !324
  store i64 %add, ptr %i, align 8, !dbg !324, !tbaa !13
  br label %while.cond, !dbg !324
}

define internal i64 @resolve_and_check(i64 %0, i64 %1) !dbg !325 {
entry:
  %src_root = alloca i64, align 8, !dbg !322
  store i64 %0, ptr %src_root, align 8, !dbg !322
  %module_path = alloca i64, align 8, !dbg !322
  store i64 %1, ptr %module_path, align 8, !dbg !322
  %file_path = alloca i64, align 8, !dbg !329
  %src_root1 = load i64, ptr %src_root, align 8, !dbg !329, !tbaa !13
  %module_path2 = load i64, ptr %module_path, align 8, !dbg !329, !tbaa !13
  %call = call i64 @resolve_module_path(i64 %src_root1, i64 %module_path2), !dbg !329
  store i64 %call, ptr %file_path, align 8, !dbg !329, !tbaa !13
    #dbg_declare(ptr %file_path, !327, !DIExpression(), !330)
  %file_path3 = load i64, ptr %file_path, align 8, !dbg !329, !tbaa !13
  %call4 = call i64 @lsp_file_exists(i64 %file_path3), !dbg !329
  %eq = icmp eq i64 %call4, 1, !dbg !329
  %eq.i64 = zext i1 %eq to i64, !dbg !329
  %cond = trunc i64 %eq.i64 to i1, !dbg !329
  br i1 %cond, label %then, label %else, !dbg !329

then:                                             ; preds = %entry
  %file_path5 = load i64, ptr %file_path, align 8, !dbg !331, !tbaa !13
  ret i64 %file_path5, !dbg !331

else:                                             ; preds = %entry
  br label %merge, !dbg !331

merge:                                            ; preds = %else
  %module_path6 = load i64, ptr %module_path, align 8, !dbg !331, !tbaa !13
  %call7 = call i64 @is_single_segment(i64 %module_path6), !dbg !331
  %eq8 = icmp eq i64 %call7, 1, !dbg !331
  %eq.i649 = zext i1 %eq8 to i64, !dbg !331
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !331
  br i1 %cond10, label %then11, label %else12, !dbg !331

then11:                                           ; preds = %merge
  %src_root14 = load i64, ptr %src_root, align 8, !dbg !332, !tbaa !13
  %module_path15 = load i64, ptr %module_path, align 8, !dbg !332, !tbaa !13
  %call16 = call i64 @try_find_in_dirs(i64 %src_root14, i64 %module_path15), !dbg !332
  %found = alloca i64, align 8, !dbg !332
  store i64 %call16, ptr %found, align 8, !dbg !332
    #dbg_declare(ptr %found, !328, !DIExpression(), !333)
  %call17 = call i64 @len(i64 %call16), !dbg !332
  %gt = icmp sgt i64 %call17, 0, !dbg !332
  %gt.i64 = zext i1 %gt to i64, !dbg !332
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !332
  br i1 %cond18, label %then19, label %else20, !dbg !332

else12:                                           ; preds = %merge
  br label %merge13, !dbg !334

merge13:                                          ; preds = %else12, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else12 ], !dbg !334
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !335

then19:                                           ; preds = %then11
  ret i64 %call16, !dbg !334

else20:                                           ; preds = %then11
  br label %merge21, !dbg !334

merge21:                                          ; preds = %else20
  br label %merge13, !dbg !334
}

define internal i64 @format_loc(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !336 {
entry:
  %uri = alloca i64, align 8, !dbg !335
  store i64 %0, ptr %uri, align 8, !dbg !335
  %line = alloca i64, align 8, !dbg !335
  store i64 %1, ptr %line, align 8, !dbg !335
  %col = alloca i64, align 8, !dbg !335
  store i64 %2, ptr %col, align 8, !dbg !335
  %end_col = alloca i64, align 8, !dbg !335
  store i64 %3, ptr %end_col, align 8, !dbg !335
  %uri1 = load i64, ptr %uri, align 8, !dbg !346, !tbaa !13
  %call = call i64 @json_format_string(i64 %uri1), !dbg !346
  %call2 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 %call), !dbg !346
  %u = alloca i64, align 8, !dbg !346
  store i64 %call2, ptr %u, align 8, !dbg !346
    #dbg_declare(ptr %u, !338, !DIExpression(), !347)
  %line3 = load i64, ptr %line, align 8, !dbg !348, !tbaa !13
  %call4 = call i64 @json_format_number(i64 %line3), !dbg !348
  %call5 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %call4), !dbg !348
  %sl = alloca i64, align 8, !dbg !348
  store i64 %call5, ptr %sl, align 8, !dbg !348
    #dbg_declare(ptr %sl, !339, !DIExpression(), !349)
  %col6 = load i64, ptr %col, align 8, !dbg !350, !tbaa !13
  %call7 = call i64 @json_format_number(i64 %col6), !dbg !350
  %call8 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %call7), !dbg !350
  %sc = alloca i64, align 8, !dbg !350
  store i64 %call8, ptr %sc, align 8, !dbg !350
    #dbg_declare(ptr %sc, !340, !DIExpression(), !351)
  %line9 = load i64, ptr %line, align 8, !dbg !352, !tbaa !13
  %call10 = call i64 @json_format_number(i64 %line9), !dbg !352
  %call11 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %call10), !dbg !352
  %el = alloca i64, align 8, !dbg !352
  store i64 %call11, ptr %el, align 8, !dbg !352
    #dbg_declare(ptr %el, !341, !DIExpression(), !353)
  %end_col12 = load i64, ptr %end_col, align 8, !dbg !354, !tbaa !13
  %call13 = call i64 @json_format_number(i64 %end_col12), !dbg !354
  %call14 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %call13), !dbg !354
  %ec = alloca i64, align 8, !dbg !354
  store i64 %call14, ptr %ec, align 8, !dbg !354
    #dbg_declare(ptr %ec, !342, !DIExpression(), !355)
  %call15 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 %call8), !dbg !356
  %call16 = call i64 @json_cat(i64 %call5, i64 %call15), !dbg !356
  %call17 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %call16), !dbg !356
  %call18 = call i64 @json_cat(i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !356
  %s_obj = alloca i64, align 8, !dbg !356
  store i64 %call18, ptr %s_obj, align 8, !dbg !356
    #dbg_declare(ptr %s_obj, !343, !DIExpression(), !357)
  %call19 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 %call14), !dbg !358
  %call20 = call i64 @json_cat(i64 %call11, i64 %call19), !dbg !358
  %call21 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 %call20), !dbg !358
  %call22 = call i64 @json_cat(i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !358
  %e_obj = alloca i64, align 8, !dbg !358
  store i64 %call22, ptr %e_obj, align 8, !dbg !358
    #dbg_declare(ptr %e_obj, !344, !DIExpression(), !359)
  %call23 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 %call18), !dbg !360
  %call24 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), i64 %call22), !dbg !360
  %call25 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 %call24), !dbg !360
  %call26 = call i64 @json_cat(i64 %call23, i64 %call25), !dbg !360
  %call27 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 %call26), !dbg !360
  %call28 = call i64 @json_cat(i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !360
  %rng = alloca i64, align 8, !dbg !360
  store i64 %call28, ptr %rng, align 8, !dbg !360
    #dbg_declare(ptr %rng, !345, !DIExpression(), !361)
  %call29 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 %call28), !dbg !362
  %call30 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 %call29), !dbg !362
  %call31 = call i64 @json_cat(i64 %call2, i64 %call30), !dbg !362
  %call32 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 %call31), !dbg !362
  %call33 = call i64 @json_cat(i64 %call32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !362
  ret i64 %call33, !dbg !362
}

define i64 @cross_file_definition(i64 %0, i64 %1, i64 %2) !dbg !363 {
entry:
  %content = alloca i64, align 8, !dbg !362
  store i64 %0, ptr %content, align 8, !dbg !362
  %uri = alloca i64, align 8, !dbg !362
  store i64 %1, ptr %uri, align 8, !dbg !362
  %word = alloca i64, align 8, !dbg !362
  store i64 %2, ptr %word, align 8, !dbg !362
  %uri1 = load i64, ptr %uri, align 8, !dbg !370, !tbaa !13
  %call = call i64 @extract_src_root(i64 %uri1), !dbg !370
  %src_root = alloca i64, align 8, !dbg !370
  store i64 %call, ptr %src_root, align 8, !dbg !370
    #dbg_declare(ptr %src_root, !365, !DIExpression(), !371)
  %call2 = call i64 @len(i64 %call), !dbg !370
  %eq = icmp eq i64 %call2, 0, !dbg !370
  %eq.i64 = zext i1 %eq to i64, !dbg !370
  %cond = trunc i64 %eq.i64 to i1, !dbg !370
  br i1 %cond, label %then, label %else, !dbg !370

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !372

else:                                             ; preds = %entry
  br label %merge, !dbg !372

merge:                                            ; preds = %else
  %content3 = load i64, ptr %content, align 8, !dbg !373, !tbaa !13
  %word4 = load i64, ptr %word, align 8, !dbg !373, !tbaa !13
  %call5 = call i64 @find_import_module(i64 %content3, i64 %word4), !dbg !373
  %module_path = alloca i64, align 8, !dbg !373
  store i64 %call5, ptr %module_path, align 8, !dbg !373
    #dbg_declare(ptr %module_path, !366, !DIExpression(), !374)
  %call6 = call i64 @len(i64 %call5), !dbg !373
  %eq7 = icmp eq i64 %call6, 0, !dbg !373
  %eq.i648 = zext i1 %eq7 to i64, !dbg !373
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !373
  br i1 %cond9, label %then10, label %else11, !dbg !373

then10:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !375

else11:                                           ; preds = %merge
  br label %merge12, !dbg !375

merge12:                                          ; preds = %else11
  %call13 = call i64 @resolve_and_check(i64 %call, i64 %call5), !dbg !376
  %file_path = alloca i64, align 8, !dbg !376
  store i64 %call13, ptr %file_path, align 8, !dbg !376
    #dbg_declare(ptr %file_path, !367, !DIExpression(), !377)
  %call14 = call i64 @len(i64 %call13), !dbg !376
  %eq15 = icmp eq i64 %call14, 0, !dbg !376
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !376
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !376
  br i1 %cond17, label %then18, label %else19, !dbg !376

then18:                                           ; preds = %merge12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !378

else19:                                           ; preds = %merge12
  br label %merge20, !dbg !378

merge20:                                          ; preds = %else19
  %call21 = call i64 @lsp_read_file(i64 %call13), !dbg !379
  %file_content = alloca i64, align 8, !dbg !379
  store i64 %call21, ptr %file_content, align 8, !dbg !379
    #dbg_declare(ptr %file_content, !368, !DIExpression(), !380)
  %call22 = call i64 @len(i64 %call21), !dbg !379
  %eq23 = icmp eq i64 %call22, 0, !dbg !379
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !379
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !379
  br i1 %cond25, label %then26, label %else27, !dbg !379

then26:                                           ; preds = %merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !381

else27:                                           ; preds = %merge20
  br label %merge28, !dbg !381

merge28:                                          ; preds = %else27
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 %call13), !dbg !382
  %file_uri = alloca i64, align 8, !dbg !382
  store i64 %concat, ptr %file_uri, align 8, !dbg !382
    #dbg_declare(ptr %file_uri, !369, !DIExpression(), !383)
  %word29 = load i64, ptr %word, align 8, !dbg !384, !tbaa !13
  %call30 = call i64 @scan_and_find(i64 %call21, i64 %concat, i64 %word29), !dbg !384
  ret i64 %call30, !dbg !384
}

define internal i64 @find_enclosing_use(i64 %0, i64 %1) !dbg !385 {
entry:
  %content = alloca i64, align 8, !dbg !384
  store i64 %0, ptr %content, align 8, !dbg !384
  %pos = alloca i64, align 8, !dbg !384
  store i64 %1, ptr %pos, align 8, !dbg !384
  %i = alloca i64, align 8, !dbg !392
  %pos1 = load i64, ptr %pos, align 8, !dbg !392, !tbaa !13
  %sub = sub i64 %pos1, 1, !dbg !392
  store i64 %sub, ptr %i, align 8, !dbg !392, !tbaa !13
    #dbg_declare(ptr %i, !387, !DIExpression(), !393)
  br label %while.cond, !dbg !394

while.cond:                                       ; preds = %merge30, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !394, !tbaa !13
  %ge = icmp sge i64 %i2, 0, !dbg !394
  %ge.i64 = zext i1 %ge to i64, !dbg !394
  %cond = trunc i64 %ge.i64 to i1, !dbg !394
  br i1 %cond, label %while.body, label %while.end, !dbg !394

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !394, !tbaa !13
  %eq = icmp eq i64 %i3, 0, !dbg !394
  %eq.i64 = zext i1 %eq to i64, !dbg !394
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !394
  br i1 %cond4, label %then, label %else, !dbg !394

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !395

then:                                             ; preds = %while.body
  %content5 = load i64, ptr %content, align 8, !dbg !396, !tbaa !13
  %pos6 = load i64, ptr %pos, align 8, !dbg !396, !tbaa !13
  %call = call i64 @slice(i64 %content5, i64 0, i64 %pos6), !dbg !396
  %line_text = alloca i64, align 8, !dbg !396
  store i64 %call, ptr %line_text, align 8, !dbg !396
    #dbg_declare(ptr %line_text, !388, !DIExpression(), !397)
  %call7 = call i64 @is_use_line(i64 %call), !dbg !396
  %eq8 = icmp eq i64 %call7, 1, !dbg !396
  %eq.i649 = zext i1 %eq8 to i64, !dbg !396
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !396
  br i1 %cond10, label %then11, label %else12, !dbg !396

else:                                             ; preds = %while.body
  br label %merge, !dbg !398

merge:                                            ; preds = %else
  %content22 = load i64, ptr %content, align 8, !dbg !398, !tbaa !13
  %i23 = load i64, ptr %i, align 8, !dbg !398, !tbaa !13
  %call24 = call i64 @byte_at(i64 %content22, i64 %i23), !dbg !398
  %eq25 = icmp eq i64 %call24, 10, !dbg !398
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !398
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !398
  br i1 %cond27, label %then28, label %else29, !dbg !398

then11:                                           ; preds = %then
  %call14 = call i64 @has_close_brace(i64 %call), !dbg !396
  %eq15 = icmp eq i64 %call14, 0, !dbg !396
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !396
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !396
  br i1 %cond17, label %then18, label %else19, !dbg !396

else12:                                           ; preds = %then
  br label %merge13, !dbg !399

merge13:                                          ; preds = %else12, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !399
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !398

then18:                                           ; preds = %then11
  %call21 = call i64 @extract_use_module(i64 %call), !dbg !399
  ret i64 %call21, !dbg !399

else19:                                           ; preds = %then11
  br label %merge20, !dbg !399

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !399

then28:                                           ; preds = %merge
  %i31 = load i64, ptr %i, align 8, !dbg !400, !tbaa !13
  %add = add i64 %i31, 1, !dbg !400
  %prev_start = alloca i64, align 8, !dbg !400
  store i64 %add, ptr %prev_start, align 8, !dbg !400
    #dbg_declare(ptr %prev_start, !389, !DIExpression(), !401)
  %content32 = load i64, ptr %content, align 8, !dbg !402, !tbaa !13
  %pos33 = load i64, ptr %pos, align 8, !dbg !402, !tbaa !13
  %call34 = call i64 @slice(i64 %content32, i64 %add, i64 %pos33), !dbg !402
  %prev_line = alloca i64, align 8, !dbg !402
  store i64 %call34, ptr %prev_line, align 8, !dbg !402
    #dbg_declare(ptr %prev_line, !390, !DIExpression(), !403)
  %call35 = call i64 @is_use_line(i64 %call34), !dbg !402
  %eq36 = icmp eq i64 %call35, 1, !dbg !402
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !402
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !402
  br i1 %cond38, label %then39, label %else40, !dbg !402

else29:                                           ; preds = %merge
  br label %merge30, !dbg !404

merge30:                                          ; preds = %else29, %while.end52
  %ifval67 = phi i64 [ 0, %while.end52 ], [ 0, %else29 ], !dbg !404
  %i68 = load i64, ptr %i, align 8, !dbg !405, !tbaa !13
  %sub69 = sub i64 %i68, 1, !dbg !405
  store i64 %sub69, ptr %i, align 8, !dbg !405, !tbaa !13
  br label %while.cond, !dbg !405

then39:                                           ; preds = %then28
  %call42 = call i64 @has_close_brace(i64 %call34), !dbg !402
  %eq43 = icmp eq i64 %call42, 0, !dbg !402
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !402
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !402
  br i1 %cond45, label %then46, label %else47, !dbg !402

else40:                                           ; preds = %then28
  br label %merge41, !dbg !406

merge41:                                          ; preds = %else40
  %j = alloca i64, align 8, !dbg !407
  store i64 %add, ptr %j, align 8, !dbg !407, !tbaa !13
    #dbg_declare(ptr %j, !391, !DIExpression(), !408)
  br label %while.cond50, !dbg !409

then46:                                           ; preds = %then39
  %call49 = call i64 @extract_use_module(i64 %call34), !dbg !410
  ret i64 %call49, !dbg !410

else47:                                           ; preds = %then39
  br label %merge48, !dbg !410

merge48:                                          ; preds = %else47
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !406

while.cond50:                                     ; preds = %merge64, %merge41
  %j53 = load i64, ptr %j, align 8, !dbg !409, !tbaa !13
  %pos54 = load i64, ptr %pos, align 8, !dbg !409, !tbaa !13
  %lt = icmp slt i64 %j53, %pos54, !dbg !409
  %lt.i64 = zext i1 %lt to i64, !dbg !409
  %cond55 = trunc i64 %lt.i64 to i1, !dbg !409
  br i1 %cond55, label %while.body51, label %while.end52, !dbg !409

while.body51:                                     ; preds = %while.cond50
  %content56 = load i64, ptr %content, align 8, !dbg !409, !tbaa !13
  %j57 = load i64, ptr %j, align 8, !dbg !409, !tbaa !13
  %call58 = call i64 @byte_at(i64 %content56, i64 %j57), !dbg !409
  %eq59 = icmp eq i64 %call58, 125, !dbg !409
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !409
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !409
  br i1 %cond61, label %then62, label %else63, !dbg !409

while.end52:                                      ; preds = %while.cond50
  br label %merge30, !dbg !404

then62:                                           ; preds = %while.body51
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !411

else63:                                           ; preds = %while.body51
  br label %merge64, !dbg !411

merge64:                                          ; preds = %else63
  %j65 = load i64, ptr %j, align 8, !dbg !404, !tbaa !13
  %add66 = add i64 %j65, 1, !dbg !404
  store i64 %add66, ptr %j, align 8, !dbg !404, !tbaa !13
  br label %while.cond50, !dbg !404
}

define internal i64 @find_use_start(i64 %0, i64 %1) !dbg !412 {
entry:
  %content = alloca i64, align 8, !dbg !395
  store i64 %0, ptr %content, align 8, !dbg !395
  %pos = alloca i64, align 8, !dbg !395
  store i64 %1, ptr %pos, align 8, !dbg !395
  %i = alloca i64, align 8, !dbg !416
  %pos1 = load i64, ptr %pos, align 8, !dbg !416, !tbaa !13
  %sub = sub i64 %pos1, 1, !dbg !416
  store i64 %sub, ptr %i, align 8, !dbg !416, !tbaa !13
    #dbg_declare(ptr %i, !414, !DIExpression(), !417)
  br label %while.cond, !dbg !418

while.cond:                                       ; preds = %merge22, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !418, !tbaa !13
  %ge = icmp sge i64 %i2, 0, !dbg !418
  %ge.i64 = zext i1 %ge to i64, !dbg !418
  %cond = trunc i64 %ge.i64 to i1, !dbg !418
  br i1 %cond, label %while.body, label %while.end, !dbg !418

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !418, !tbaa !13
  %eq = icmp eq i64 %i3, 0, !dbg !418
  %eq.i64 = zext i1 %eq to i64, !dbg !418
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !418
  br i1 %cond4, label %then, label %else, !dbg !418

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !419

then:                                             ; preds = %while.body
  %content5 = load i64, ptr %content, align 8, !dbg !418, !tbaa !13
  %pos6 = load i64, ptr %pos, align 8, !dbg !418, !tbaa !13
  %call = call i64 @slice(i64 %content5, i64 0, i64 %pos6), !dbg !418
  %call7 = call i64 @is_use_line(i64 %call), !dbg !418
  %eq8 = icmp eq i64 %call7, 1, !dbg !418
  %eq.i649 = zext i1 %eq8 to i64, !dbg !418
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !418
  br i1 %cond10, label %then11, label %else12, !dbg !418

else:                                             ; preds = %while.body
  br label %merge, !dbg !420

merge:                                            ; preds = %else
  %content14 = load i64, ptr %content, align 8, !dbg !420, !tbaa !13
  %i15 = load i64, ptr %i, align 8, !dbg !420, !tbaa !13
  %call16 = call i64 @byte_at(i64 %content14, i64 %i15), !dbg !420
  %eq17 = icmp eq i64 %call16, 10, !dbg !420
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !420
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !420
  br i1 %cond19, label %then20, label %else21, !dbg !420

then11:                                           ; preds = %then
  ret i64 0, !dbg !421

else12:                                           ; preds = %then
  br label %merge13, !dbg !421

merge13:                                          ; preds = %else12
  ret i64 -1, !dbg !420

then20:                                           ; preds = %merge
  %content23 = load i64, ptr %content, align 8, !dbg !422, !tbaa !13
  %i24 = load i64, ptr %i, align 8, !dbg !422, !tbaa !13
  %add = add i64 %i24, 1, !dbg !422
  %pos25 = load i64, ptr %pos, align 8, !dbg !422, !tbaa !13
  %call26 = call i64 @slice(i64 %content23, i64 %add, i64 %pos25), !dbg !422
  %line = alloca i64, align 8, !dbg !422
  store i64 %call26, ptr %line, align 8, !dbg !422
    #dbg_declare(ptr %line, !415, !DIExpression(), !423)
  %call27 = call i64 @is_use_line(i64 %call26), !dbg !422
  %eq28 = icmp eq i64 %call27, 1, !dbg !422
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !422
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !422
  br i1 %cond30, label %then31, label %else32, !dbg !422

else21:                                           ; preds = %merge
  br label %merge22, !dbg !424

merge22:                                          ; preds = %else21, %merge33
  %ifval = phi i64 [ 0, %merge33 ], [ 0, %else21 ], !dbg !424
  %i36 = load i64, ptr %i, align 8, !dbg !425, !tbaa !13
  %sub37 = sub i64 %i36, 1, !dbg !425
  store i64 %sub37, ptr %i, align 8, !dbg !425, !tbaa !13
  br label %while.cond, !dbg !425

then31:                                           ; preds = %then20
  %i34 = load i64, ptr %i, align 8, !dbg !424, !tbaa !13
  %add35 = add i64 %i34, 1, !dbg !424
  ret i64 %add35, !dbg !424

else32:                                           ; preds = %then20
  br label %merge33, !dbg !424

merge33:                                          ; preds = %else32
  br label %merge22, !dbg !424
}

define i64 @use_line_goto(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !426 {
entry:
  %content = alloca i64, align 8, !dbg !419
  store i64 %0, ptr %content, align 8, !dbg !419
  %uri = alloca i64, align 8, !dbg !419
  store i64 %1, ptr %uri, align 8, !dbg !419
  %line = alloca i64, align 8, !dbg !419
  store i64 %2, ptr %line, align 8, !dbg !419
  %word = alloca i64, align 8, !dbg !419
  store i64 %3, ptr %word, align 8, !dbg !419
  %uri1 = load i64, ptr %uri, align 8, !dbg !443, !tbaa !13
  %call = call i64 @extract_src_root(i64 %uri1), !dbg !443
  %src_root = alloca i64, align 8, !dbg !443
  store i64 %call, ptr %src_root, align 8, !dbg !443
    #dbg_declare(ptr %src_root, !428, !DIExpression(), !444)
  %call2 = call i64 @len(i64 %call), !dbg !443
  %eq = icmp eq i64 %call2, 0, !dbg !443
  %eq.i64 = zext i1 %eq to i64, !dbg !443
  %cond = trunc i64 %eq.i64 to i1, !dbg !443
  br i1 %cond, label %then, label %else, !dbg !443

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !445

else:                                             ; preds = %entry
  br label %merge, !dbg !445

merge:                                            ; preds = %else
  %content3 = load i64, ptr %content, align 8, !dbg !446, !tbaa !13
  %call4 = call i64 @len(i64 %content3), !dbg !446
  %total = alloca i64, align 8, !dbg !446
  store i64 %call4, ptr %total, align 8, !dbg !446
    #dbg_declare(ptr %total, !429, !DIExpression(), !447)
  %pos = alloca i64, align 8, !dbg !448
  store i64 0, ptr %pos, align 8, !dbg !448, !tbaa !13
    #dbg_declare(ptr %pos, !430, !DIExpression(), !449)
  %cur_line = alloca i64, align 8, !dbg !450
  store i64 0, ptr %cur_line, align 8, !dbg !450, !tbaa !13
    #dbg_declare(ptr %cur_line, !431, !DIExpression(), !451)
  %line_start = alloca i64, align 8, !dbg !452
  store i64 0, ptr %line_start, align 8, !dbg !452, !tbaa !13
    #dbg_declare(ptr %line_start, !432, !DIExpression(), !453)
  br label %while.cond, !dbg !454

while.cond:                                       ; preds = %merge23, %merge
  %pos5 = load i64, ptr %pos, align 8, !dbg !454, !tbaa !13
  %lt = icmp slt i64 %pos5, %call4, !dbg !454
  %lt.i64 = zext i1 %lt to i64, !dbg !454
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !454
  br i1 %cond6, label %while.body, label %while.end, !dbg !454

while.body:                                       ; preds = %while.cond
  %cur_line7 = load i64, ptr %cur_line, align 8, !dbg !454, !tbaa !13
  %line8 = load i64, ptr %line, align 8, !dbg !454, !tbaa !13
  %eq9 = icmp eq i64 %cur_line7, %line8, !dbg !454
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !454
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !454
  br i1 %cond11, label %then12, label %else13, !dbg !454

while.end:                                        ; preds = %then12, %while.cond
  %cur_line30 = load i64, ptr %cur_line, align 8, !dbg !455, !tbaa !13
  %line31 = load i64, ptr %line, align 8, !dbg !455, !tbaa !13
  %ne = icmp ne i64 %cur_line30, %line31, !dbg !455
  %ne.i64 = zext i1 %ne to i64, !dbg !455
  %cond32 = trunc i64 %ne.i64 to i1, !dbg !455
  br i1 %cond32, label %then33, label %else34, !dbg !455

then12:                                           ; preds = %while.body
  br label %while.end, !dbg !456

else13:                                           ; preds = %while.body
  br label %merge14, !dbg !456

merge14:                                          ; preds = %else13, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else13 ], !dbg !456
  %content15 = load i64, ptr %content, align 8, !dbg !456, !tbaa !13
  %pos16 = load i64, ptr %pos, align 8, !dbg !456, !tbaa !13
  %call17 = call i64 @byte_at(i64 %content15, i64 %pos16), !dbg !456
  %eq18 = icmp eq i64 %call17, 10, !dbg !456
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !456
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !456
  br i1 %cond20, label %then21, label %else22, !dbg !456

post.break:                                       ; No predecessors!
  br label %merge14, !dbg !456

then21:                                           ; preds = %merge14
  %cur_line24 = load i64, ptr %cur_line, align 8, !dbg !457, !tbaa !13
  %add = add i64 %cur_line24, 1, !dbg !457
  store i64 %add, ptr %cur_line, align 8, !dbg !457, !tbaa !13
  %pos25 = load i64, ptr %pos, align 8, !dbg !458, !tbaa !13
  %add26 = add i64 %pos25, 1, !dbg !458
  store i64 %add26, ptr %line_start, align 8, !dbg !458, !tbaa !13
  br label %merge23, !dbg !458

else22:                                           ; preds = %merge14
  br label %merge23, !dbg !458

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %add26, %then21 ], [ 0, %else22 ], !dbg !458
  %pos28 = load i64, ptr %pos, align 8, !dbg !455, !tbaa !13
  %add29 = add i64 %pos28, 1, !dbg !455
  store i64 %add29, ptr %pos, align 8, !dbg !455, !tbaa !13
  br label %while.cond, !dbg !455

then33:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !459

else34:                                           ; preds = %while.end
  br label %merge35, !dbg !459

merge35:                                          ; preds = %else34
  %line_end = alloca i64, align 8, !dbg !460
  %line_start36 = load i64, ptr %line_start, align 8, !dbg !460, !tbaa !13
  store i64 %line_start36, ptr %line_end, align 8, !dbg !460, !tbaa !13
    #dbg_declare(ptr %line_end, !433, !DIExpression(), !461)
  br label %while.cond37, !dbg !462

while.cond37:                                     ; preds = %merge52, %merge35
  %line_end40 = load i64, ptr %line_end, align 8, !dbg !462, !tbaa !13
  %lt41 = icmp slt i64 %line_end40, %call4, !dbg !462
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !462
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !462
  br i1 %cond43, label %while.body38, label %while.end39, !dbg !462

while.body38:                                     ; preds = %while.cond37
  %content44 = load i64, ptr %content, align 8, !dbg !462, !tbaa !13
  %line_end45 = load i64, ptr %line_end, align 8, !dbg !462, !tbaa !13
  %call46 = call i64 @byte_at(i64 %content44, i64 %line_end45), !dbg !462
  %eq47 = icmp eq i64 %call46, 10, !dbg !462
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !462
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !462
  br i1 %cond49, label %then50, label %else51, !dbg !462

while.end39:                                      ; preds = %then50, %while.cond37
  %content57 = load i64, ptr %content, align 8, !dbg !463, !tbaa !13
  %line_start58 = load i64, ptr %line_start, align 8, !dbg !463, !tbaa !13
  %line_end59 = load i64, ptr %line_end, align 8, !dbg !463, !tbaa !13
  %call60 = call i64 @slice(i64 %content57, i64 %line_start58, i64 %line_end59), !dbg !463
  %cur_text = alloca i64, align 8, !dbg !463
  store i64 %call60, ptr %cur_text, align 8, !dbg !463
    #dbg_declare(ptr %cur_text, !434, !DIExpression(), !464)
  %module_path = alloca i64, align 8, !dbg !465
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), ptr %module_path, align 8, !dbg !465, !tbaa !13
    #dbg_declare(ptr %module_path, !435, !DIExpression(), !466)
  %use_block = alloca i64, align 8, !dbg !467
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), ptr %use_block, align 8, !dbg !467, !tbaa !13
    #dbg_declare(ptr %use_block, !436, !DIExpression(), !468)
  %call61 = call i64 @is_use_line(i64 %call60), !dbg !467
  %eq62 = icmp eq i64 %call61, 1, !dbg !467
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !467
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !467
  br i1 %cond64, label %then65, label %else66, !dbg !467

then50:                                           ; preds = %while.body38
  br label %while.end39, !dbg !469

else51:                                           ; preds = %while.body38
  br label %merge52, !dbg !469

merge52:                                          ; preds = %else51, %post.break53
  %ifval54 = phi i64 [ 0, %post.break53 ], [ 0, %else51 ], !dbg !469
  %line_end55 = load i64, ptr %line_end, align 8, !dbg !470, !tbaa !13
  %add56 = add i64 %line_end55, 1, !dbg !470
  store i64 %add56, ptr %line_end, align 8, !dbg !470, !tbaa !13
  br label %while.cond37, !dbg !470

post.break53:                                     ; No predecessors!
  br label %merge52, !dbg !469

then65:                                           ; preds = %while.end39
  %call68 = call i64 @extract_use_module(i64 %call60), !dbg !471
  store i64 %call68, ptr %module_path, align 8, !dbg !471, !tbaa !13
  %call69 = call i64 @has_close_brace(i64 %call60), !dbg !471
  %eq70 = icmp eq i64 %call69, 1, !dbg !471
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !471
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !471
  br i1 %cond72, label %then73, label %else74, !dbg !471

else66:                                           ; preds = %while.end39
  %content80 = load i64, ptr %content, align 8, !dbg !472, !tbaa !13
  %line_start81 = load i64, ptr %line_start, align 8, !dbg !472, !tbaa !13
  %call82 = call i64 @find_enclosing_use(i64 %content80, i64 %line_start81), !dbg !472
  %result = alloca i64, align 8, !dbg !472
  store i64 %call82, ptr %result, align 8, !dbg !472
    #dbg_declare(ptr %result, !437, !DIExpression(), !473)
  store i64 %call82, ptr %module_path, align 8, !dbg !474, !tbaa !13
  %module_path83 = load i64, ptr %module_path, align 8, !dbg !474, !tbaa !13
  %call84 = call i64 @len(i64 %module_path83), !dbg !474
  %gt = icmp sgt i64 %call84, 0, !dbg !474
  %gt.i64 = zext i1 %gt to i64, !dbg !474
  %cond85 = trunc i64 %gt.i64 to i1, !dbg !474
  br i1 %cond85, label %then86, label %else87, !dbg !474

merge67:                                          ; preds = %merge88, %merge75
  %ifval100 = phi i64 [ %ifval79, %merge75 ], [ %ifval99, %merge88 ], !dbg !475
  %module_path101 = load i64, ptr %module_path, align 8, !dbg !475, !tbaa !13
  %call102 = call i64 @len(i64 %module_path101), !dbg !475
  %eq103 = icmp eq i64 %call102, 0, !dbg !475
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !475
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !475
  br i1 %cond105, label %then106, label %else107, !dbg !475

then73:                                           ; preds = %then65
  store i64 %call60, ptr %use_block, align 8, !dbg !476, !tbaa !13
  br label %merge75, !dbg !476

else74:                                           ; preds = %then65
  %content76 = load i64, ptr %content, align 8, !dbg !477, !tbaa !13
  %line_start77 = load i64, ptr %line_start, align 8, !dbg !477, !tbaa !13
  %call78 = call i64 @collect_use_block(i64 %content76, i64 %line_start77, i64 %call4), !dbg !477
  store i64 %call78, ptr %use_block, align 8, !dbg !477, !tbaa !13
  br label %merge75, !dbg !477

merge75:                                          ; preds = %else74, %then73
  %ifval79 = phi i64 [ %call60, %then73 ], [ %call78, %else74 ], !dbg !477
  br label %merge67, !dbg !477

then86:                                           ; preds = %else66
  %content89 = load i64, ptr %content, align 8, !dbg !478, !tbaa !13
  %line_start90 = load i64, ptr %line_start, align 8, !dbg !478, !tbaa !13
  %call91 = call i64 @find_use_start(i64 %content89, i64 %line_start90), !dbg !478
  %use_start = alloca i64, align 8, !dbg !478
  store i64 %call91, ptr %use_start, align 8, !dbg !478
    #dbg_declare(ptr %use_start, !438, !DIExpression(), !479)
  %ge = icmp sge i64 %call91, 0, !dbg !478
  %ge.i64 = zext i1 %ge to i64, !dbg !478
  %cond92 = trunc i64 %ge.i64 to i1, !dbg !478
  br i1 %cond92, label %then93, label %else94, !dbg !478

else87:                                           ; preds = %else66
  br label %merge88, !dbg !475

merge88:                                          ; preds = %else87, %merge95
  %ifval99 = phi i64 [ %ifval98, %merge95 ], [ 0, %else87 ], !dbg !475
  br label %merge67, !dbg !475

then93:                                           ; preds = %then86
  %content96 = load i64, ptr %content, align 8, !dbg !475, !tbaa !13
  %call97 = call i64 @collect_use_block(i64 %content96, i64 %call91, i64 %call4), !dbg !475
  store i64 %call97, ptr %use_block, align 8, !dbg !475, !tbaa !13
  br label %merge95, !dbg !475

else94:                                           ; preds = %then86
  br label %merge95, !dbg !475

merge95:                                          ; preds = %else94, %then93
  %ifval98 = phi i64 [ %call97, %then93 ], [ 0, %else94 ], !dbg !475
  br label %merge88, !dbg !475

then106:                                          ; preds = %merge67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !480

else107:                                          ; preds = %merge67
  br label %merge108, !dbg !480

merge108:                                         ; preds = %else107
  %module_path109 = load i64, ptr %module_path, align 8, !dbg !481, !tbaa !13
  %call110 = call i64 @resolve_and_check(i64 %call, i64 %module_path109), !dbg !481
  %file_path = alloca i64, align 8, !dbg !481
  store i64 %call110, ptr %file_path, align 8, !dbg !481
    #dbg_declare(ptr %file_path, !439, !DIExpression(), !482)
  %call111 = call i64 @len(i64 %call110), !dbg !481
  %eq112 = icmp eq i64 %call111, 0, !dbg !481
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !481
  %cond114 = trunc i64 %eq.i64113 to i1, !dbg !481
  br i1 %cond114, label %then115, label %else116, !dbg !481

then115:                                          ; preds = %merge108
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !483

else116:                                          ; preds = %merge108
  br label %merge117, !dbg !483

merge117:                                         ; preds = %else116
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), i64 %call110), !dbg !484
  %file_uri = alloca i64, align 8, !dbg !484
  store i64 %concat, ptr %file_uri, align 8, !dbg !484
    #dbg_declare(ptr %file_uri, !440, !DIExpression(), !485)
  %use_block118 = load i64, ptr %use_block, align 8, !dbg !484, !tbaa !13
  %call119 = call i64 @len(i64 %use_block118), !dbg !484
  %gt120 = icmp sgt i64 %call119, 0, !dbg !484
  %gt.i64121 = zext i1 %gt120 to i64, !dbg !484
  %cond122 = trunc i64 %gt.i64121 to i1, !dbg !484
  br i1 %cond122, label %then123, label %else124, !dbg !484

then123:                                          ; preds = %merge117
  %use_block126 = load i64, ptr %use_block, align 8, !dbg !484, !tbaa !13
  %word127 = load i64, ptr %word, align 8, !dbg !484, !tbaa !13
  %call128 = call i64 @use_has_symbol(i64 %use_block126, i64 %word127), !dbg !484
  %eq129 = icmp eq i64 %call128, 1, !dbg !484
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !484
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !484
  br i1 %cond131, label %then132, label %else133, !dbg !484

else124:                                          ; preds = %merge117
  br label %merge125, !dbg !486

merge125:                                         ; preds = %else124, %merge134
  %ifval155 = phi i64 [ %ifval154, %merge134 ], [ 0, %else124 ], !dbg !486
  %call156 = call i64 @format_loc(i64 %concat, i64 0, i64 0, i64 0), !dbg !487
  ret i64 %call156, !dbg !487

then132:                                          ; preds = %then123
  %call135 = call i64 @lsp_read_file(i64 %call110), !dbg !488
  %file_content = alloca i64, align 8, !dbg !488
  store i64 %call135, ptr %file_content, align 8, !dbg !488
    #dbg_declare(ptr %file_content, !441, !DIExpression(), !489)
  %call136 = call i64 @len(i64 %call135), !dbg !488
  %gt137 = icmp sgt i64 %call136, 0, !dbg !488
  %gt.i64138 = zext i1 %gt137 to i64, !dbg !488
  %cond139 = trunc i64 %gt.i64138 to i1, !dbg !488
  br i1 %cond139, label %then140, label %else141, !dbg !488

else133:                                          ; preds = %then123
  br label %merge134, !dbg !486

merge134:                                         ; preds = %else133, %merge142
  %ifval154 = phi i64 [ %ifval153, %merge142 ], [ 0, %else133 ], !dbg !486
  br label %merge125, !dbg !486

then140:                                          ; preds = %then132
  %word143 = load i64, ptr %word, align 8, !dbg !490, !tbaa !13
  %call144 = call i64 @scan_and_find(i64 %call135, i64 %concat, i64 %word143), !dbg !490
  %result145 = alloca i64, align 8, !dbg !490
  store i64 %call144, ptr %result145, align 8, !dbg !490
    #dbg_declare(ptr %result145, !442, !DIExpression(), !491)
  %call146 = call i64 @len(i64 %call144), !dbg !490
  %gt147 = icmp sgt i64 %call146, 0, !dbg !490
  %gt.i64148 = zext i1 %gt147 to i64, !dbg !490
  %cond149 = trunc i64 %gt.i64148 to i1, !dbg !490
  br i1 %cond149, label %then150, label %else151, !dbg !490

else141:                                          ; preds = %then132
  br label %merge142, !dbg !486

merge142:                                         ; preds = %else141, %merge152
  %ifval153 = phi i64 [ 0, %merge152 ], [ 0, %else141 ], !dbg !486
  br label %merge134, !dbg !486

then150:                                          ; preds = %then140
  ret i64 %call144, !dbg !486

else151:                                          ; preds = %then140
  br label %merge152, !dbg !486

merge152:                                         ; preds = %else151
  br label %merge142, !dbg !486
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/lsp/resolve.vl", directory: ".")
!2 = distinct !DISubprogram(name: "lsp_read_file", linkageName: "lsp_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11}
!6 = !DILocalVariable(name: "cstr", scope: !2, file: !1, line: 34, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fd", scope: !2, file: !1, line: 35, type: !7)
!9 = !DILocalVariable(name: "size", scope: !2, file: !1, line: 37, type: !7)
!10 = !DILocalVariable(name: "buf", scope: !2, file: !1, line: 43, type: !7)
!11 = !DILocalVariable(name: "bytes_read", scope: !2, file: !1, line: 48, type: !7)
!12 = !DILocation(line: 34, column: 5, scope: !2)
!13 = !{!14, !14, i64 0}
!14 = !{!"vela_i64", !15, i64 0}
!15 = !{!"omnipotent_char", !16, i64 0}
!16 = !{!"Vela TBAA"}
!17 = !DILocation(line: 34, scope: !2)
!18 = !DILocation(line: 35, column: 5, scope: !2)
!19 = !DILocation(line: 35, scope: !2)
!20 = !DILocation(line: 36, column: 17, scope: !2)
!21 = !DILocation(line: 37, column: 5, scope: !2)
!22 = !DILocation(line: 37, scope: !2)
!23 = !DILocation(line: 41, column: 9, scope: !2)
!24 = !DILocation(line: 43, column: 5, scope: !2)
!25 = !DILocation(line: 43, scope: !2)
!26 = !DILocation(line: 46, column: 9, scope: !2)
!27 = !DILocation(line: 48, column: 5, scope: !2)
!28 = !DILocation(line: 48, scope: !2)
!29 = !DILocation(line: 51, column: 25, scope: !2)
!30 = !DILocation(line: 50, column: 26, scope: !2)
!31 = !DILocation(line: 52, column: 5, scope: !2)
!32 = distinct !DISubprogram(name: "lsp_file_exists", linkageName: "lsp_file_exists", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35}
!34 = !DILocalVariable(name: "cstr", scope: !32, file: !1, line: 57, type: !7)
!35 = !DILocalVariable(name: "fd", scope: !32, file: !1, line: 58, type: !7)
!36 = !DILocation(line: 57, column: 5, scope: !32)
!37 = !DILocation(line: 57, scope: !32)
!38 = !DILocation(line: 58, column: 5, scope: !32)
!39 = !DILocation(line: 58, scope: !32)
!40 = !DILocation(line: 59, column: 17, scope: !32)
!41 = !DILocation(line: 61, column: 5, scope: !32)
!42 = distinct !DISubprogram(name: "find_last", linkageName: "find_last", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48}
!44 = !DILocalVariable(name: "text_len", scope: !42, file: !1, line: 70, type: !7)
!45 = !DILocalVariable(name: "mark_len", scope: !42, file: !1, line: 71, type: !7)
!46 = !DILocalVariable(name: "i", scope: !42, file: !1, line: 73, type: !7)
!47 = !DILocalVariable(name: "j", scope: !42, file: !1, line: 75, type: !7)
!48 = !DILocalVariable(name: "ok", scope: !42, file: !1, line: 76, type: !7)
!49 = !DILocation(line: 70, column: 5, scope: !42)
!50 = !DILocation(line: 70, scope: !42)
!51 = !DILocation(line: 71, column: 5, scope: !42)
!52 = !DILocation(line: 71, scope: !42)
!53 = !DILocation(line: 72, column: 30, scope: !42)
!54 = !DILocation(line: 73, column: 5, scope: !42)
!55 = !DILocation(line: 73, scope: !42)
!56 = !DILocation(line: 74, column: 5, scope: !42)
!57 = !DILocation(line: 75, column: 9, scope: !42)
!58 = !DILocation(line: 75, scope: !42)
!59 = !DILocation(line: 76, column: 9, scope: !42)
!60 = !DILocation(line: 76, scope: !42)
!61 = !DILocation(line: 77, column: 9, scope: !42)
!62 = !DILocation(line: 88, column: 5, scope: !42)
!63 = !DILocation(line: 82, column: 19, scope: !42)
!64 = !DILocation(line: 79, column: 20, scope: !42)
!65 = !DILocation(line: 80, column: 19, scope: !42)
!66 = !DILocation(line: 85, column: 22, scope: !42)
!67 = !DILocation(line: 86, column: 11, scope: !42)
!68 = distinct !DISubprogram(name: "extract_src_root", linkageName: "extract_src_root", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71, !72, !73, !74, !75, !76, !77}
!70 = !DILocalVariable(name: "uri_len", scope: !68, file: !1, line: 96, type: !7)
!71 = !DILocalVariable(name: "path", scope: !68, file: !1, line: 99, type: !7)
!72 = !DILocalVariable(name: "path_len", scope: !68, file: !1, line: 100, type: !7)
!73 = !DILocalVariable(name: "src_pos", scope: !68, file: !1, line: 103, type: !7)
!74 = !DILocalVariable(name: "tests_pos", scope: !68, file: !1, line: 108, type: !7)
!75 = !DILocalVariable(name: "prefix", scope: !68, file: !1, line: 110, type: !7)
!76 = !DILocalVariable(name: "bridge_pos", scope: !68, file: !1, line: 114, type: !7)
!77 = !DILocalVariable(name: "prefix", scope: !68, file: !1, line: 116, type: !7)
!78 = !DILocation(line: 96, column: 5, scope: !68)
!79 = !DILocation(line: 96, scope: !68)
!80 = !DILocation(line: 97, column: 23, scope: !68)
!81 = !DILocation(line: 99, column: 5, scope: !68)
!82 = !DILocation(line: 99, scope: !68)
!83 = !DILocation(line: 100, column: 5, scope: !68)
!84 = !DILocation(line: 100, scope: !68)
!85 = !DILocation(line: 101, column: 23, scope: !68)
!86 = !DILocation(line: 103, column: 5, scope: !68)
!87 = !DILocation(line: 103, scope: !68)
!88 = !DILocation(line: 105, column: 9, scope: !68)
!89 = !DILocation(line: 108, column: 5, scope: !68)
!90 = !DILocation(line: 108, scope: !68)
!91 = !DILocation(line: 110, column: 9, scope: !68)
!92 = !DILocation(line: 110, scope: !68)
!93 = !DILocation(line: 111, column: 9, scope: !68)
!94 = !DILocation(line: 114, column: 5, scope: !68)
!95 = !DILocation(line: 114, scope: !68)
!96 = !DILocation(line: 116, column: 9, scope: !68)
!97 = !DILocation(line: 116, scope: !68)
!98 = !DILocation(line: 117, column: 9, scope: !68)
!99 = !DILocation(line: 119, column: 5, scope: !68)
!100 = distinct !DISubprogram(name: "skip_to_use", linkageName: "skip_to_use", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103}
!102 = !DILocalVariable(name: "len", scope: !100, file: !1, line: 129, type: !7)
!103 = !DILocalVariable(name: "i", scope: !100, file: !1, line: 130, type: !7)
!104 = !DILocation(line: 129, column: 5, scope: !100)
!105 = !DILocation(line: 129, scope: !100)
!106 = !DILocation(line: 130, column: 5, scope: !100)
!107 = !DILocation(line: 130, scope: !100)
!108 = !DILocation(line: 131, column: 5, scope: !100)
!109 = !DILocation(line: 133, column: 11, scope: !100)
!110 = !DILocation(line: 132, column: 37, scope: !100)
!111 = !DILocation(line: 135, column: 22, scope: !100)
!112 = !DILocation(line: 137, column: 34, scope: !100)
!113 = !DILocation(line: 138, column: 38, scope: !100)
!114 = !DILocation(line: 139, column: 38, scope: !100)
!115 = !DILocation(line: 140, column: 37, scope: !100)
!116 = !DILocation(line: 141, column: 5, scope: !100)
!117 = distinct !DISubprogram(name: "is_use_line", linkageName: "is_use_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 146, column: 33, scope: !117)
!119 = !DILocation(line: 147, column: 5, scope: !117)
!120 = distinct !DISubprogram(name: "extract_use_module", linkageName: "extract_use_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125, !126}
!122 = !DILocalVariable(name: "after_use", scope: !120, file: !1, line: 153, type: !7)
!123 = !DILocalVariable(name: "len", scope: !120, file: !1, line: 155, type: !7)
!124 = !DILocalVariable(name: "i", scope: !120, file: !1, line: 156, type: !7)
!125 = !DILocalVariable(name: "start", scope: !120, file: !1, line: 158, type: !7)
!126 = !DILocalVariable(name: "c", scope: !120, file: !1, line: 160, type: !7)
!127 = !DILocation(line: 153, column: 5, scope: !120)
!128 = !DILocation(line: 153, scope: !120)
!129 = !DILocation(line: 154, column: 24, scope: !120)
!130 = !DILocation(line: 155, column: 5, scope: !120)
!131 = !DILocation(line: 155, scope: !120)
!132 = !DILocation(line: 156, column: 5, scope: !120)
!133 = !DILocation(line: 156, scope: !120)
!134 = !DILocation(line: 158, column: 5, scope: !120)
!135 = !DILocation(line: 158, scope: !120)
!136 = !DILocation(line: 159, column: 5, scope: !120)
!137 = !DILocation(line: 160, column: 9, scope: !120)
!138 = !DILocation(line: 160, scope: !120)
!139 = !DILocation(line: 163, column: 11, scope: !120)
!140 = !DILocation(line: 161, column: 22, scope: !120)
!141 = !DILocation(line: 162, column: 23, scope: !120)
!142 = !DILocation(line: 165, column: 21, scope: !120)
!143 = !DILocation(line: 166, column: 5, scope: !120)
!144 = distinct !DISubprogram(name: "use_has_symbol", linkageName: "use_has_symbol", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !145)
!145 = !{!146, !147, !148, !149, !150, !151}
!146 = !DILocalVariable(name: "len", scope: !144, file: !1, line: 172, type: !7)
!147 = !DILocalVariable(name: "i", scope: !144, file: !1, line: 174, type: !7)
!148 = !DILocalVariable(name: "c", scope: !144, file: !1, line: 184, type: !7)
!149 = !DILocalVariable(name: "id_start", scope: !144, file: !1, line: 200, type: !7)
!150 = !DILocalVariable(name: "ic", scope: !144, file: !1, line: 202, type: !7)
!151 = !DILocalVariable(name: "id", scope: !144, file: !1, line: 209, type: !7)
!152 = !DILocation(line: 172, column: 5, scope: !144)
!153 = !DILocation(line: 172, scope: !144)
!154 = !DILocation(line: 174, column: 5, scope: !144)
!155 = !DILocation(line: 174, scope: !144)
!156 = !DILocation(line: 175, column: 5, scope: !144)
!157 = !DILocation(line: 177, column: 11, scope: !144)
!158 = !DILocation(line: 176, column: 38, scope: !144)
!159 = !DILocation(line: 179, column: 19, scope: !144)
!160 = !DILocation(line: 180, column: 7, scope: !144)
!161 = !DILocation(line: 183, column: 5, scope: !144)
!162 = !DILocation(line: 184, column: 9, scope: !144)
!163 = !DILocation(line: 184, scope: !144)
!164 = !DILocation(line: 212, column: 5, scope: !144)
!165 = !DILocation(line: 185, column: 23, scope: !144)
!166 = !DILocation(line: 188, column: 15, scope: !144)
!167 = !DILocation(line: 189, column: 13, scope: !144)
!168 = !DILocation(line: 192, column: 15, scope: !144)
!169 = !DILocation(line: 193, column: 13, scope: !144)
!170 = !DILocation(line: 196, column: 15, scope: !144)
!171 = !DILocation(line: 197, column: 13, scope: !144)
!172 = !DILocation(line: 200, column: 9, scope: !144)
!173 = !DILocation(line: 200, scope: !144)
!174 = !DILocation(line: 201, column: 9, scope: !144)
!175 = !DILocation(line: 202, column: 13, scope: !144)
!176 = !DILocation(line: 202, scope: !144)
!177 = !DILocation(line: 209, column: 9, scope: !144)
!178 = !DILocation(line: 209, scope: !144)
!179 = !DILocation(line: 203, column: 27, scope: !144)
!180 = !DILocation(line: 204, column: 27, scope: !144)
!181 = !DILocation(line: 205, column: 28, scope: !144)
!182 = !DILocation(line: 206, column: 27, scope: !144)
!183 = !DILocation(line: 207, column: 15, scope: !144)
!184 = !DILocation(line: 210, column: 38, scope: !144)
!185 = distinct !DISubprogram(name: "has_close_brace", linkageName: "has_close_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187, !188}
!187 = !DILocalVariable(name: "slen", scope: !185, file: !1, line: 217, type: !7)
!188 = !DILocalVariable(name: "i", scope: !185, file: !1, line: 218, type: !7)
!189 = !DILocation(line: 217, column: 5, scope: !185)
!190 = !DILocation(line: 217, scope: !185)
!191 = !DILocation(line: 218, column: 5, scope: !185)
!192 = !DILocation(line: 218, scope: !185)
!193 = !DILocation(line: 219, column: 5, scope: !185)
!194 = !DILocation(line: 223, column: 5, scope: !185)
!195 = !DILocation(line: 220, column: 35, scope: !185)
!196 = !DILocation(line: 221, column: 11, scope: !185)
!197 = distinct !DISubprogram(name: "find_close_brace", linkageName: "find_close_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !198)
!198 = !{!199}
!199 = !DILocalVariable(name: "i", scope: !197, file: !1, line: 228, type: !7)
!200 = !DILocation(line: 228, column: 5, scope: !197)
!201 = !DILocation(line: 228, scope: !197)
!202 = !DILocation(line: 229, column: 5, scope: !197)
!203 = !DILocation(line: 233, column: 5, scope: !197)
!204 = !DILocation(line: 230, column: 41, scope: !197)
!205 = !DILocation(line: 231, column: 11, scope: !197)
!206 = distinct !DISubprogram(name: "collect_use_block", linkageName: "collect_use_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208}
!208 = !DILocalVariable(name: "end", scope: !206, file: !1, line: 239, type: !7)
!209 = !DILocation(line: 239, column: 5, scope: !206)
!210 = !DILocation(line: 239, scope: !206)
!211 = !DILocation(line: 240, column: 23, scope: !206)
!212 = !DILocation(line: 241, column: 5, scope: !206)
!213 = distinct !DISubprogram(name: "find_import_module", linkageName: "find_import_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217, !218, !219, !220, !221, !222}
!215 = !DILocalVariable(name: "total", scope: !213, file: !1, line: 251, type: !7)
!216 = !DILocalVariable(name: "pos", scope: !213, file: !1, line: 252, type: !7)
!217 = !DILocalVariable(name: "line_start", scope: !213, file: !1, line: 253, type: !7)
!218 = !DILocalVariable(name: "at_end", scope: !213, file: !1, line: 256, type: !7)
!219 = !DILocalVariable(name: "is_newline", scope: !213, file: !1, line: 257, type: !7)
!220 = !DILocalVariable(name: "line", scope: !213, file: !1, line: 270, type: !7)
!221 = !DILocalVariable(name: "block", scope: !213, file: !1, line: 279, type: !7)
!222 = !DILocalVariable(name: "close_pos", scope: !213, file: !1, line: 284, type: !7)
!223 = !DILocation(line: 251, column: 5, scope: !213)
!224 = !DILocation(line: 251, scope: !213)
!225 = !DILocation(line: 252, column: 5, scope: !213)
!226 = !DILocation(line: 252, scope: !213)
!227 = !DILocation(line: 253, column: 5, scope: !213)
!228 = !DILocation(line: 253, scope: !213)
!229 = !DILocation(line: 255, column: 5, scope: !213)
!230 = !DILocation(line: 256, column: 9, scope: !213)
!231 = !DILocation(line: 256, scope: !213)
!232 = !DILocation(line: 257, column: 9, scope: !213)
!233 = !DILocation(line: 257, scope: !213)
!234 = !DILocation(line: 296, column: 5, scope: !213)
!235 = !DILocation(line: 259, column: 57, scope: !213)
!236 = !DILocation(line: 264, column: 17, scope: !213)
!237 = !DILocation(line: 263, column: 21, scope: !213)
!238 = !DILocation(line: 270, column: 13, scope: !213)
!239 = !DILocation(line: 270, scope: !213)
!240 = !DILocation(line: 287, column: 36, scope: !213)
!241 = !DILocation(line: 293, column: 13, scope: !213)
!242 = !DILocation(line: 294, column: 20, scope: !213)
!243 = !DILocation(line: 279, column: 21, scope: !213)
!244 = !DILocation(line: 279, scope: !213)
!245 = !DILocation(line: 275, column: 25, scope: !213)
!246 = !DILocation(line: 281, column: 25, scope: !213)
!247 = !DILocation(line: 284, column: 21, scope: !213)
!248 = !DILocation(line: 284, scope: !213)
!249 = !DILocation(line: 286, column: 29, scope: !213)
!250 = distinct !DISubprogram(name: "resolve_module_path", linkageName: "resolve_module_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255, !256}
!252 = !DILocalVariable(name: "mlen", scope: !250, file: !1, line: 307, type: !7)
!253 = !DILocalVariable(name: "dot_pos", scope: !250, file: !1, line: 311, type: !7)
!254 = !DILocalVariable(name: "i", scope: !250, file: !1, line: 312, type: !7)
!255 = !DILocalVariable(name: "dir", scope: !250, file: !1, line: 327, type: !7)
!256 = !DILocalVariable(name: "file", scope: !250, file: !1, line: 328, type: !7)
!257 = !DILocation(line: 307, column: 5, scope: !250)
!258 = !DILocation(line: 307, scope: !250)
!259 = !DILocation(line: 308, column: 20, scope: !250)
!260 = !DILocation(line: 311, column: 5, scope: !250)
!261 = !DILocation(line: 311, scope: !250)
!262 = !DILocation(line: 312, column: 5, scope: !250)
!263 = !DILocation(line: 312, scope: !250)
!264 = !DILocation(line: 313, column: 5, scope: !250)
!265 = !DILocation(line: 318, column: 11, scope: !250)
!266 = !DILocation(line: 315, column: 21, scope: !250)
!267 = !DILocation(line: 316, column: 13, scope: !250)
!268 = !DILocation(line: 323, column: 9, scope: !250)
!269 = !DILocation(line: 327, column: 5, scope: !250)
!270 = !DILocation(line: 327, scope: !250)
!271 = !DILocation(line: 328, column: 5, scope: !250)
!272 = !DILocation(line: 328, scope: !250)
!273 = !DILocation(line: 329, column: 5, scope: !250)
!274 = distinct !DISubprogram(name: "try_find_in_dirs", linkageName: "try_find_in_dirs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !275)
!275 = !{!276}
!276 = !DILocalVariable(name: "path", scope: !274, file: !1, line: 335, type: !7)
!277 = !DILocation(line: 335, column: 5, scope: !274)
!278 = !DILocation(line: 335, scope: !274)
!279 = !DILocation(line: 336, column: 37, scope: !274)
!280 = !DILocation(line: 337, column: 10, scope: !274)
!281 = !DILocation(line: 338, column: 37, scope: !274)
!282 = !DILocation(line: 339, column: 10, scope: !274)
!283 = !DILocation(line: 340, column: 37, scope: !274)
!284 = !DILocation(line: 341, column: 10, scope: !274)
!285 = !DILocation(line: 342, column: 37, scope: !274)
!286 = !DILocation(line: 343, column: 10, scope: !274)
!287 = !DILocation(line: 344, column: 37, scope: !274)
!288 = !DILocation(line: 345, column: 10, scope: !274)
!289 = !DILocation(line: 346, column: 37, scope: !274)
!290 = !DILocation(line: 347, column: 10, scope: !274)
!291 = !DILocation(line: 348, column: 37, scope: !274)
!292 = !DILocation(line: 349, column: 10, scope: !274)
!293 = !DILocation(line: 350, column: 37, scope: !274)
!294 = !DILocation(line: 351, column: 10, scope: !274)
!295 = !DILocation(line: 352, column: 37, scope: !274)
!296 = !DILocation(line: 353, column: 10, scope: !274)
!297 = !DILocation(line: 354, column: 37, scope: !274)
!298 = !DILocation(line: 355, column: 10, scope: !274)
!299 = !DILocation(line: 356, column: 37, scope: !274)
!300 = !DILocation(line: 357, column: 10, scope: !274)
!301 = !DILocation(line: 358, column: 37, scope: !274)
!302 = !DILocation(line: 359, column: 10, scope: !274)
!303 = !DILocation(line: 360, column: 37, scope: !274)
!304 = !DILocation(line: 361, column: 10, scope: !274)
!305 = !DILocation(line: 362, column: 37, scope: !274)
!306 = !DILocation(line: 363, column: 10, scope: !274)
!307 = !DILocation(line: 364, column: 37, scope: !274)
!308 = !DILocation(line: 365, column: 10, scope: !274)
!309 = !DILocation(line: 366, column: 37, scope: !274)
!310 = !DILocation(line: 367, column: 10, scope: !274)
!311 = !DILocation(line: 368, column: 37, scope: !274)
!312 = !DILocation(line: 369, column: 5, scope: !274)
!313 = distinct !DISubprogram(name: "is_single_segment", linkageName: "is_single_segment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !314)
!314 = !{!315, !316}
!315 = !DILocalVariable(name: "mlen", scope: !313, file: !1, line: 374, type: !7)
!316 = !DILocalVariable(name: "i", scope: !313, file: !1, line: 375, type: !7)
!317 = !DILocation(line: 374, column: 5, scope: !313)
!318 = !DILocation(line: 374, scope: !313)
!319 = !DILocation(line: 375, column: 5, scope: !313)
!320 = !DILocation(line: 375, scope: !313)
!321 = !DILocation(line: 376, column: 5, scope: !313)
!322 = !DILocation(line: 380, column: 5, scope: !313)
!323 = !DILocation(line: 377, column: 44, scope: !313)
!324 = !DILocation(line: 378, column: 11, scope: !313)
!325 = distinct !DISubprogram(name: "resolve_and_check", linkageName: "resolve_and_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327, !328}
!327 = !DILocalVariable(name: "file_path", scope: !325, file: !1, line: 385, type: !7)
!328 = !DILocalVariable(name: "found", scope: !325, file: !1, line: 389, type: !7)
!329 = !DILocation(line: 385, column: 5, scope: !325)
!330 = !DILocation(line: 385, scope: !325)
!331 = !DILocation(line: 386, column: 42, scope: !325)
!332 = !DILocation(line: 389, column: 9, scope: !325)
!333 = !DILocation(line: 389, scope: !325)
!334 = !DILocation(line: 390, column: 30, scope: !325)
!335 = !DILocation(line: 392, column: 5, scope: !325)
!336 = distinct !DISubprogram(name: "format_loc", linkageName: "format_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !337)
!337 = !{!338, !339, !340, !341, !342, !343, !344, !345}
!338 = !DILocalVariable(name: "u", scope: !336, file: !1, line: 401, type: !7)
!339 = !DILocalVariable(name: "sl", scope: !336, file: !1, line: 402, type: !7)
!340 = !DILocalVariable(name: "sc", scope: !336, file: !1, line: 403, type: !7)
!341 = !DILocalVariable(name: "el", scope: !336, file: !1, line: 404, type: !7)
!342 = !DILocalVariable(name: "ec", scope: !336, file: !1, line: 405, type: !7)
!343 = !DILocalVariable(name: "s_obj", scope: !336, file: !1, line: 406, type: !7)
!344 = !DILocalVariable(name: "e_obj", scope: !336, file: !1, line: 407, type: !7)
!345 = !DILocalVariable(name: "rng", scope: !336, file: !1, line: 408, type: !7)
!346 = !DILocation(line: 401, column: 5, scope: !336)
!347 = !DILocation(line: 401, scope: !336)
!348 = !DILocation(line: 402, column: 5, scope: !336)
!349 = !DILocation(line: 402, scope: !336)
!350 = !DILocation(line: 403, column: 5, scope: !336)
!351 = !DILocation(line: 403, scope: !336)
!352 = !DILocation(line: 404, column: 5, scope: !336)
!353 = !DILocation(line: 404, scope: !336)
!354 = !DILocation(line: 405, column: 5, scope: !336)
!355 = !DILocation(line: 405, scope: !336)
!356 = !DILocation(line: 406, column: 5, scope: !336)
!357 = !DILocation(line: 406, scope: !336)
!358 = !DILocation(line: 407, column: 5, scope: !336)
!359 = !DILocation(line: 407, scope: !336)
!360 = !DILocation(line: 408, column: 5, scope: !336)
!361 = !DILocation(line: 408, scope: !336)
!362 = !DILocation(line: 409, column: 5, scope: !336)
!363 = distinct !DISubprogram(name: "cross_file_definition", linkageName: "cross_file_definition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !364)
!364 = !{!365, !366, !367, !368, !369}
!365 = !DILocalVariable(name: "src_root", scope: !363, file: !1, line: 418, type: !7)
!366 = !DILocalVariable(name: "module_path", scope: !363, file: !1, line: 421, type: !7)
!367 = !DILocalVariable(name: "file_path", scope: !363, file: !1, line: 424, type: !7)
!368 = !DILocalVariable(name: "file_content", scope: !363, file: !1, line: 427, type: !7)
!369 = !DILocalVariable(name: "file_uri", scope: !363, file: !1, line: 430, type: !7)
!370 = !DILocation(line: 418, column: 5, scope: !363)
!371 = !DILocation(line: 418, scope: !363)
!372 = !DILocation(line: 419, column: 30, scope: !363)
!373 = !DILocation(line: 421, column: 5, scope: !363)
!374 = !DILocation(line: 421, scope: !363)
!375 = !DILocation(line: 422, column: 33, scope: !363)
!376 = !DILocation(line: 424, column: 5, scope: !363)
!377 = !DILocation(line: 424, scope: !363)
!378 = !DILocation(line: 425, column: 31, scope: !363)
!379 = !DILocation(line: 427, column: 5, scope: !363)
!380 = !DILocation(line: 427, scope: !363)
!381 = !DILocation(line: 428, column: 34, scope: !363)
!382 = !DILocation(line: 430, column: 5, scope: !363)
!383 = !DILocation(line: 430, scope: !363)
!384 = !DILocation(line: 431, column: 5, scope: !363)
!385 = distinct !DISubprogram(name: "find_enclosing_use", linkageName: "find_enclosing_use", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !386)
!386 = !{!387, !388, !389, !390, !391}
!387 = !DILocalVariable(name: "i", scope: !385, file: !1, line: 438, type: !7)
!388 = !DILocalVariable(name: "line_text", scope: !385, file: !1, line: 443, type: !7)
!389 = !DILocalVariable(name: "prev_start", scope: !385, file: !1, line: 452, type: !7)
!390 = !DILocalVariable(name: "prev_line", scope: !385, file: !1, line: 453, type: !7)
!391 = !DILocalVariable(name: "j", scope: !385, file: !1, line: 461, type: !7)
!392 = !DILocation(line: 438, column: 5, scope: !385)
!393 = !DILocation(line: 438, scope: !385)
!394 = !DILocation(line: 439, column: 5, scope: !385)
!395 = !DILocation(line: 469, column: 5, scope: !385)
!396 = !DILocation(line: 443, column: 13, scope: !385)
!397 = !DILocation(line: 443, scope: !385)
!398 = !DILocation(line: 449, column: 13, scope: !385)
!399 = !DILocation(line: 446, column: 21, scope: !385)
!400 = !DILocation(line: 452, column: 13, scope: !385)
!401 = !DILocation(line: 452, scope: !385)
!402 = !DILocation(line: 453, column: 13, scope: !385)
!403 = !DILocation(line: 453, scope: !385)
!404 = !DILocation(line: 464, column: 19, scope: !385)
!405 = !DILocation(line: 467, column: 11, scope: !385)
!406 = !DILocation(line: 458, column: 17, scope: !385)
!407 = !DILocation(line: 461, column: 13, scope: !385)
!408 = !DILocation(line: 461, scope: !385)
!409 = !DILocation(line: 462, column: 13, scope: !385)
!410 = !DILocation(line: 456, column: 21, scope: !385)
!411 = !DILocation(line: 463, column: 49, scope: !385)
!412 = distinct !DISubprogram(name: "find_use_start", linkageName: "find_use_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !413)
!413 = !{!414, !415}
!414 = !DILocalVariable(name: "i", scope: !412, file: !1, line: 475, type: !7)
!415 = !DILocalVariable(name: "line", scope: !412, file: !1, line: 482, type: !7)
!416 = !DILocation(line: 475, column: 5, scope: !412)
!417 = !DILocation(line: 475, scope: !412)
!418 = !DILocation(line: 476, column: 5, scope: !412)
!419 = !DILocation(line: 487, column: 5, scope: !412)
!420 = !DILocation(line: 479, column: 13, scope: !412)
!421 = !DILocation(line: 478, column: 59, scope: !412)
!422 = !DILocation(line: 482, column: 13, scope: !412)
!423 = !DILocation(line: 482, scope: !412)
!424 = !DILocation(line: 483, column: 41, scope: !412)
!425 = !DILocation(line: 485, column: 11, scope: !412)
!426 = distinct !DISubprogram(name: "use_line_goto", linkageName: "use_line_goto", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !427)
!427 = !{!428, !429, !430, !431, !432, !433, !434, !435, !436, !437, !438, !439, !440, !441, !442}
!428 = !DILocalVariable(name: "src_root", scope: !426, file: !1, line: 495, type: !7)
!429 = !DILocalVariable(name: "total", scope: !426, file: !1, line: 499, type: !7)
!430 = !DILocalVariable(name: "pos", scope: !426, file: !1, line: 500, type: !7)
!431 = !DILocalVariable(name: "cur_line", scope: !426, file: !1, line: 501, type: !7)
!432 = !DILocalVariable(name: "line_start", scope: !426, file: !1, line: 502, type: !7)
!433 = !DILocalVariable(name: "line_end", scope: !426, file: !1, line: 512, type: !7)
!434 = !DILocalVariable(name: "cur_text", scope: !426, file: !1, line: 517, type: !7)
!435 = !DILocalVariable(name: "module_path", scope: !426, file: !1, line: 520, type: !7)
!436 = !DILocalVariable(name: "use_block", scope: !426, file: !1, line: 521, type: !7)
!437 = !DILocalVariable(name: "result", scope: !426, file: !1, line: 532, type: !7)
!438 = !DILocalVariable(name: "use_start", scope: !426, file: !1, line: 536, type: !7)
!439 = !DILocalVariable(name: "file_path", scope: !426, file: !1, line: 545, type: !7)
!440 = !DILocalVariable(name: "file_uri", scope: !426, file: !1, line: 548, type: !7)
!441 = !DILocalVariable(name: "file_content", scope: !426, file: !1, line: 553, type: !7)
!442 = !DILocalVariable(name: "result", scope: !426, file: !1, line: 555, type: !7)
!443 = !DILocation(line: 495, column: 5, scope: !426)
!444 = !DILocation(line: 495, scope: !426)
!445 = !DILocation(line: 496, column: 30, scope: !426)
!446 = !DILocation(line: 499, column: 5, scope: !426)
!447 = !DILocation(line: 499, scope: !426)
!448 = !DILocation(line: 500, column: 5, scope: !426)
!449 = !DILocation(line: 500, scope: !426)
!450 = !DILocation(line: 501, column: 5, scope: !426)
!451 = !DILocation(line: 501, scope: !426)
!452 = !DILocation(line: 502, column: 5, scope: !426)
!453 = !DILocation(line: 502, scope: !426)
!454 = !DILocation(line: 503, column: 5, scope: !426)
!455 = !DILocation(line: 509, column: 13, scope: !426)
!456 = !DILocation(line: 504, column: 31, scope: !426)
!457 = !DILocation(line: 506, column: 22, scope: !426)
!458 = !DILocation(line: 507, column: 24, scope: !426)
!459 = !DILocation(line: 511, column: 27, scope: !426)
!460 = !DILocation(line: 512, column: 5, scope: !426)
!461 = !DILocation(line: 512, scope: !426)
!462 = !DILocation(line: 513, column: 5, scope: !426)
!463 = !DILocation(line: 517, column: 5, scope: !426)
!464 = !DILocation(line: 517, scope: !426)
!465 = !DILocation(line: 520, column: 5, scope: !426)
!466 = !DILocation(line: 520, scope: !426)
!467 = !DILocation(line: 521, column: 5, scope: !426)
!468 = !DILocation(line: 521, scope: !426)
!469 = !DILocation(line: 514, column: 47, scope: !426)
!470 = !DILocation(line: 515, column: 18, scope: !426)
!471 = !DILocation(line: 523, column: 21, scope: !426)
!472 = !DILocation(line: 532, column: 9, scope: !426)
!473 = !DILocation(line: 532, scope: !426)
!474 = !DILocation(line: 533, column: 21, scope: !426)
!475 = !DILocation(line: 538, column: 27, scope: !426)
!476 = !DILocation(line: 525, column: 23, scope: !426)
!477 = !DILocation(line: 527, column: 23, scope: !426)
!478 = !DILocation(line: 536, column: 13, scope: !426)
!479 = !DILocation(line: 536, scope: !426)
!480 = !DILocation(line: 543, column: 33, scope: !426)
!481 = !DILocation(line: 545, column: 5, scope: !426)
!482 = !DILocation(line: 545, scope: !426)
!483 = !DILocation(line: 546, column: 31, scope: !426)
!484 = !DILocation(line: 548, column: 5, scope: !426)
!485 = !DILocation(line: 548, scope: !426)
!486 = !DILocation(line: 556, column: 39, scope: !426)
!487 = !DILocation(line: 562, column: 5, scope: !426)
!488 = !DILocation(line: 553, column: 13, scope: !426)
!489 = !DILocation(line: 553, scope: !426)
!490 = !DILocation(line: 555, column: 17, scope: !426)
!491 = !DILocation(line: 555, scope: !426)

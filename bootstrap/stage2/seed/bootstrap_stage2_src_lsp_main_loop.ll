; ModuleID = 'bootstrap/stage2/src/lsp/main_loop.vl'
source_filename = "bootstrap/stage2/src/lsp/main_loop.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"Content-Length: \00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"id\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"textDocument\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"uri\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"position\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.14 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"position\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"textDocument\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"text\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"textDocument\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"version\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"initialize\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"shutdown\00" }>
@.vstr.27 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"textDocument/hover\00" }>
@.vstr.28 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"params\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.31 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"textDocument/definition\00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"params\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.35 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"textDocument/didOpen\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"params\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"textDocument/didChange\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"params\00" }>
@.vstr.40 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"contentChanges\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"text\00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"textDocument/didClose\00" }>
@.vstr.44 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"params\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"initialized\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"exit\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"code\00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.52 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.53 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"Method not found\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.55 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"data\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.57 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"jsonrpc\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"2.0\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"id\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"method\00" }>
@.vstr.65 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.66 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"exit\00" }>

declare ptr @__vela_page_alloc(i64)

declare ptr @__vela_raw_cstr(ptr)

declare i64 @__libc_strlen(ptr)

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @io_read_exact(i32, ptr, i64)

declare i64 @io_write_all(i32, ptr, i64)

declare ptr @io_read_stdin_line()

declare i64 @io_write_stdout(ptr)

declare i64 @io_write_stderr(ptr)

declare ptr @fmt_crlf2_str()

declare ptr @json_object_get(ptr, ptr)

declare ptr @json_array_get(ptr, i64)

declare ptr @json_parse_string(ptr)

declare i64 @json_parse_number(ptr)

declare ptr @json_format_number(i64)

declare ptr @json_cat(ptr, ptr)

declare i64 @str_eq(ptr, ptr)

declare i64 @create_lsp_state()

declare ptr @handle_initialize(ptr)

declare ptr @handle_shutdown(ptr)

declare void @handle_did_open(ptr, ptr, ptr, i64)

declare void @handle_did_change(ptr, ptr, ptr, i64)

declare void @handle_did_close(ptr, ptr)

declare ptr @handle_hover(ptr, ptr, i64, i64)

declare ptr @handle_goto_definition(ptr, ptr, i64, i64)

declare ptr @format_json_response(i64, ptr)

define i64 @lsp_read_header() !dbg !2 {
entry:
  %content_length = alloca i64, align 8, !dbg !14
  store i64 -1, ptr %content_length, align 8, !dbg !14
    #dbg_declare(ptr %content_length, !6, !DIExpression(), !15)
  %done = alloca i64, align 8, !dbg !16
  store i64 0, ptr %done, align 8, !dbg !16
    #dbg_declare(ptr %done, !8, !DIExpression(), !17)
  br label %while.cond, !dbg !18

while.cond:                                       ; preds = %merge10, %entry
  %done1 = load i64, ptr %done, align 8, !dbg !18
  %eq = icmp eq i64 %done1, 0, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond, label %while.body, label %while.end, !dbg !18

while.body:                                       ; preds = %while.cond
  %call = call ptr @io_read_stdin_line(), !dbg !19
  %r.i64 = ptrtoint ptr %call to i64, !dbg !19
  %line = alloca i64, align 8, !dbg !19
  store i64 %r.i64, ptr %line, align 8, !dbg !19
    #dbg_declare(ptr %line, !9, !DIExpression(), !20)
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !19
  %call2 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !19
  %eq3 = icmp eq i64 %call2, 1, !dbg !19
  %eq.i644 = zext i1 %eq3 to i64, !dbg !19
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !19
  br i1 %cond5, label %then, label %else, !dbg !19

while.end:                                        ; preds = %while.cond
  %content_length69 = load i64, ptr %content_length, align 8, !dbg !21
  ret i64 %content_length69, !dbg !21

then:                                             ; preds = %while.body
  ret i64 -1, !dbg !22

else:                                             ; preds = %while.body
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %call6 = call i64 @len(i64 %r.i64), !dbg !23
  %len = alloca i64, align 8, !dbg !23
  store i64 %call6, ptr %len, align 8, !dbg !23
    #dbg_declare(ptr %len, !10, !DIExpression(), !24)
  %le = icmp sle i64 %call6, 1, !dbg !23
  %le.i64 = zext i1 %le to i64, !dbg !23
  %cond7 = trunc i64 %le.i64 to i1, !dbg !23
  br i1 %cond7, label %then8, label %else9, !dbg !23

then8:                                            ; preds = %merge
  store i64 1, ptr %done, align 8, !dbg !25
  br label %merge10, !dbg !25

else9:                                            ; preds = %merge
  %ge = icmp sge i64 %call6, 16, !dbg !25
  %ge.i64 = zext i1 %ge to i64, !dbg !25
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !25
  br i1 %cond11, label %then12, label %else13, !dbg !25

merge10:                                          ; preds = %merge14, %then8
  %ifval68 = phi i64 [ 1, %then8 ], [ %ifval67, %merge14 ], !dbg !26
  br label %while.cond, !dbg !26

then12:                                           ; preds = %else9
  %chr = call i64 @byte_at(i64 %r.i64, i64 0), !dbg !25
  %eq15 = icmp eq i64 %chr, 67, !dbg !25
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !25
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !25
  br i1 %cond17, label %then18, label %else19, !dbg !25

else13:                                           ; preds = %else9
  br label %merge14, !dbg !26

merge14:                                          ; preds = %else13, %merge20
  %ifval67 = phi i64 [ %ifval66, %merge20 ], [ 0, %else13 ], !dbg !26
  br label %merge10, !dbg !26

then18:                                           ; preds = %then12
  %chr21 = call i64 @byte_at(i64 %r.i64, i64 8), !dbg !25
  %eq22 = icmp eq i64 %chr21, 76, !dbg !25
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !25
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !25
  br i1 %cond24, label %then25, label %else26, !dbg !25

else19:                                           ; preds = %then12
  br label %merge20, !dbg !26

merge20:                                          ; preds = %else19, %merge27
  %ifval66 = phi i64 [ %ifval65, %merge27 ], [ 0, %else19 ], !dbg !26
  br label %merge14, !dbg !26

then25:                                           ; preds = %then18
  %chr28 = call i64 @byte_at(i64 %r.i64, i64 14), !dbg !25
  %eq29 = icmp eq i64 %chr28, 58, !dbg !25
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !25
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !25
  br i1 %cond31, label %then32, label %else33, !dbg !25

else26:                                           ; preds = %then18
  br label %merge27, !dbg !26

merge27:                                          ; preds = %else26, %merge34
  %ifval65 = phi i64 [ %ifval64, %merge34 ], [ 0, %else26 ], !dbg !26
  br label %merge20, !dbg !26

then32:                                           ; preds = %then25
  %i = alloca i64, align 8, !dbg !27
  store i64 16, ptr %i, align 8, !dbg !27
    #dbg_declare(ptr %i, !11, !DIExpression(), !28)
  %num = alloca i64, align 8, !dbg !29
  store i64 0, ptr %num, align 8, !dbg !29
    #dbg_declare(ptr %num, !12, !DIExpression(), !30)
  br label %while.cond35, !dbg !31

else33:                                           ; preds = %then25
  br label %merge34, !dbg !26

merge34:                                          ; preds = %else33, %merge62
  %ifval64 = phi i64 [ %num63, %merge62 ], [ 0, %else33 ], !dbg !26
  br label %merge27, !dbg !26

while.cond35:                                     ; preds = %merge47, %then32
  %i38 = load i64, ptr %i, align 8, !dbg !31
  %lt = icmp slt i64 %i38, %call6, !dbg !31
  %lt.i64 = zext i1 %lt to i64, !dbg !31
  %cond39 = trunc i64 %lt.i64 to i1, !dbg !31
  br i1 %cond39, label %while.body36, label %while.end37, !dbg !31

while.body36:                                     ; preds = %while.cond35
  %i40 = load i64, ptr %i, align 8, !dbg !32
  %chr41 = call i64 @byte_at(i64 %r.i64, i64 %i40), !dbg !32
  %ch = alloca i64, align 8, !dbg !32
  store i64 %chr41, ptr %ch, align 8, !dbg !32
    #dbg_declare(ptr %ch, !13, !DIExpression(), !33)
  %ge42 = icmp sge i64 %chr41, 48, !dbg !32
  %ge.i6443 = zext i1 %ge42 to i64, !dbg !32
  %cond44 = trunc i64 %ge.i6443 to i1, !dbg !32
  br i1 %cond44, label %then45, label %else46, !dbg !32

while.end37:                                      ; preds = %while.cond35
  %num58 = load i64, ptr %num, align 8, !dbg !34
  %gt = icmp sgt i64 %num58, 16777216, !dbg !34
  %gt.i64 = zext i1 %gt to i64, !dbg !34
  %cond59 = trunc i64 %gt.i64 to i1, !dbg !34
  br i1 %cond59, label %then60, label %else61, !dbg !34

then45:                                           ; preds = %while.body36
  %le48 = icmp sle i64 %chr41, 57, !dbg !32
  %le.i6449 = zext i1 %le48 to i64, !dbg !32
  %cond50 = trunc i64 %le.i6449 to i1, !dbg !32
  br i1 %cond50, label %then51, label %else52, !dbg !32

else46:                                           ; preds = %while.body36
  br label %merge47, !dbg !35

merge47:                                          ; preds = %else46, %merge53
  %ifval55 = phi i64 [ %ifval, %merge53 ], [ 0, %else46 ], !dbg !35
  %i56 = load i64, ptr %i, align 8, !dbg !34
  %add57 = add i64 %i56, 1, !dbg !34
  store i64 %add57, ptr %i, align 8, !dbg !34
  br label %while.cond35, !dbg !34

then51:                                           ; preds = %then45
  %num54 = load i64, ptr %num, align 8, !dbg !35
  %mul = mul i64 %num54, 10, !dbg !35
  %sub = sub i64 %chr41, 48, !dbg !35
  %add = add i64 %mul, %sub, !dbg !35
  store i64 %add, ptr %num, align 8, !dbg !35
  br label %merge53, !dbg !35

else52:                                           ; preds = %then45
  br label %merge53, !dbg !35

merge53:                                          ; preds = %else52, %then51
  %ifval = phi i64 [ %add, %then51 ], [ 0, %else52 ], !dbg !35
  br label %merge47, !dbg !35

then60:                                           ; preds = %while.end37
  ret i64 -1, !dbg !36

else61:                                           ; preds = %while.end37
  br label %merge62, !dbg !36

merge62:                                          ; preds = %else61
  %num63 = load i64, ptr %num, align 8, !dbg !26
  store i64 %num63, ptr %content_length, align 8, !dbg !26
  br label %merge34, !dbg !26
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define ptr @lsp_read_body(i64 %0) !dbg !37 {
entry:
  %length = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %length, align 8, !dbg !21
  %length1 = load i64, ptr %length, align 8, !dbg !21
  %le = icmp sle i64 %length1, 0, !dbg !21
  %le.i64 = zext i1 %le to i64, !dbg !21
  %cond = trunc i64 %le.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %length2 = load i64, ptr %length, align 8, !dbg !42
  %add = add i64 %length2, 1, !dbg !42
  %call = call ptr @__vela_page_alloc(i64 %add), !dbg !42
  %r.i64 = ptrtoint ptr %call to i64, !dbg !42
  %buf = alloca i64, align 8, !dbg !42
  store i64 %r.i64, ptr %buf, align 8, !dbg !42
    #dbg_declare(ptr %buf, !39, !DIExpression(), !43)
  %eq = icmp eq i64 %r.i64, 0, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond3, label %then4, label %else5, !dbg !42

then4:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !44

else5:                                            ; preds = %merge
  br label %merge6, !dbg !44

merge6:                                           ; preds = %else5
  %length7 = load i64, ptr %length, align 8, !dbg !45
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !45
  %call8 = call i64 @io_read_exact(i32 0, ptr %a.ptr, i64 %length7), !dbg !45
  %n = alloca i64, align 8, !dbg !45
  store i64 %call8, ptr %n, align 8, !dbg !45
    #dbg_declare(ptr %n, !40, !DIExpression(), !46)
  %length9 = load i64, ptr %length, align 8, !dbg !47
  %lt = icmp slt i64 %call8, %length9, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond10, label %then11, label %else12, !dbg !47

then11:                                           ; preds = %merge6
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !48

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !48

merge13:                                          ; preds = %else12
  %length14 = load i64, ptr %length, align 8, !dbg !48
  %add15 = add i64 %r.i64, %length14, !dbg !48
  %mul = mul i64 0, %add15, !dbg !48
  %a.ptr16 = inttoptr i64 %r.i64 to ptr, !dbg !49
  %call17 = call ptr @__vela_raw_cstr(ptr %a.ptr16), !dbg !49
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !49
  %ret.ptr = inttoptr i64 %r.i6418 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49
}

define void @lsp_write_response(ptr %0) !dbg !50 {
entry:
  %response = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %response, align 8, !dbg !49
  %call = call ptr @fmt_crlf2_str(), !dbg !56
  %r.i64 = ptrtoint ptr %call to i64, !dbg !56
  %crlf2 = alloca i64, align 8, !dbg !56
  store i64 %r.i64, ptr %crlf2, align 8, !dbg !56
    #dbg_declare(ptr %crlf2, !52, !DIExpression(), !57)
  %response1 = load ptr, ptr %response, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %response1 to i64, !dbg !58
  %call2 = call i64 @len(i64 %v.i64), !dbg !58
  %call3 = call ptr @json_format_number(i64 %call2), !dbg !58
  %r.i644 = ptrtoint ptr %call3 to i64, !dbg !58
  %len_str = alloca i64, align 8, !dbg !58
  store i64 %r.i644, ptr %len_str, align 8, !dbg !58
    #dbg_declare(ptr %len_str, !53, !DIExpression(), !59)
  %a.ptr = inttoptr i64 %r.i644 to ptr, !dbg !60
  %call5 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !60
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !60
  %a.ptr7 = inttoptr i64 %r.i646 to ptr, !dbg !60
  %a.ptr8 = inttoptr i64 %r.i64 to ptr, !dbg !60
  %call9 = call ptr @json_cat(ptr %a.ptr7, ptr %a.ptr8), !dbg !60
  %r.i6410 = ptrtoint ptr %call9 to i64, !dbg !60
  %header = alloca i64, align 8, !dbg !60
  store i64 %r.i6410, ptr %header, align 8, !dbg !60
    #dbg_declare(ptr %header, !54, !DIExpression(), !61)
  %response11 = load ptr, ptr %response, align 8, !dbg !62
  %v.i6412 = ptrtoint ptr %response11 to i64, !dbg !62
  %a.ptr13 = inttoptr i64 %r.i6410 to ptr, !dbg !62
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !62
  %call15 = call ptr @json_cat(ptr %a.ptr13, ptr %a.ptr14), !dbg !62
  %r.i6416 = ptrtoint ptr %call15 to i64, !dbg !62
  %full = alloca i64, align 8, !dbg !62
  store i64 %r.i6416, ptr %full, align 8, !dbg !62
    #dbg_declare(ptr %full, !55, !DIExpression(), !63)
  %a.ptr17 = inttoptr i64 %r.i6416 to ptr, !dbg !62
  %call18 = call i64 @io_write_stdout(ptr %a.ptr17), !dbg !62
  ret void, !dbg !62
}

define i64 @lsp_extract_id(ptr %0) !dbg !64 {
entry:
  %body = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %body, align 8, !dbg !62
  %body1 = load ptr, ptr %body, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %body1 to i64, !dbg !67
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %call = call ptr @json_object_get(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !67
  %r.i64 = ptrtoint ptr %call to i64, !dbg !67
  %id_raw = alloca i64, align 8, !dbg !67
  store i64 %r.i64, ptr %id_raw, align 8, !dbg !67
    #dbg_declare(ptr %id_raw, !66, !DIExpression(), !68)
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !67
  %call3 = call i64 @str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !67
  %eq = icmp eq i64 %call3, 1, !dbg !67
  %eq.i64 = zext i1 %eq to i64, !dbg !67
  %cond = trunc i64 %eq.i64 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret i64 -1, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !70
  %call5 = call i64 @json_parse_number(ptr %a.ptr4), !dbg !70
  ret i64 %call5, !dbg !70
}

define ptr @lsp_extract_uri(ptr %0) !dbg !71 {
entry:
  %params = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %params, align 8, !dbg !70
  %params1 = load ptr, ptr %params, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %params1 to i64, !dbg !75
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %call = call ptr @json_object_get(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !75
  %r.i64 = ptrtoint ptr %call to i64, !dbg !75
  %td = alloca i64, align 8, !dbg !75
  store i64 %r.i64, ptr %td, align 8, !dbg !75
    #dbg_declare(ptr %td, !73, !DIExpression(), !76)
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !75
  %call3 = call i64 @str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !75
  %eq = icmp eq i64 %call3, 1, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !78
  %call5 = call ptr @json_object_get(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !78
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !78
  %uri_raw = alloca i64, align 8, !dbg !78
  store i64 %r.i646, ptr %uri_raw, align 8, !dbg !78
    #dbg_declare(ptr %uri_raw, !74, !DIExpression(), !79)
  %a.ptr7 = inttoptr i64 %r.i646 to ptr, !dbg !80
  %call8 = call ptr @json_parse_string(ptr %a.ptr7), !dbg !80
  %r.i649 = ptrtoint ptr %call8 to i64, !dbg !80
  %ret.ptr = inttoptr i64 %r.i649 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80
}

define i64 @lsp_extract_position(ptr %0) !dbg !81 {
entry:
  %params = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %params, align 8, !dbg !80
  %params1 = load ptr, ptr %params, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %params1 to i64, !dbg !85
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %call = call ptr @json_object_get(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !85
  %r.i64 = ptrtoint ptr %call to i64, !dbg !85
  %pos = alloca i64, align 8, !dbg !85
  store i64 %r.i64, ptr %pos, align 8, !dbg !85
    #dbg_declare(ptr %pos, !83, !DIExpression(), !86)
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !85
  %call3 = call i64 @str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !85
  %eq = icmp eq i64 %call3, 1, !dbg !85
  %eq.i64 = zext i1 %eq to i64, !dbg !85
  %cond = trunc i64 %eq.i64 to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %entry
  ret i64 0, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !88
  %call5 = call ptr @json_object_get(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !88
  %line_raw = alloca i64, align 8, !dbg !88
  store i64 %r.i646, ptr %line_raw, align 8, !dbg !88
    #dbg_declare(ptr %line_raw, !84, !DIExpression(), !89)
  %a.ptr7 = inttoptr i64 %r.i646 to ptr, !dbg !90
  %call8 = call i64 @json_parse_number(ptr %a.ptr7), !dbg !90
  ret i64 %call8, !dbg !90
}

define internal i64 @lsp_extract_character(ptr %0) !dbg !91 {
entry:
  %params = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %params, align 8, !dbg !90
  %params1 = load ptr, ptr %params, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %params1 to i64, !dbg !95
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !95
  %call = call ptr @json_object_get(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %r.i64 = ptrtoint ptr %call to i64, !dbg !95
  %pos = alloca i64, align 8, !dbg !95
  store i64 %r.i64, ptr %pos, align 8, !dbg !95
    #dbg_declare(ptr %pos, !93, !DIExpression(), !96)
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !95
  %call3 = call i64 @str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %eq = icmp eq i64 %call3, 1, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret i64 0, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !98
  %call5 = call ptr @json_object_get(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !98
  %ch_raw = alloca i64, align 8, !dbg !98
  store i64 %r.i646, ptr %ch_raw, align 8, !dbg !98
    #dbg_declare(ptr %ch_raw, !94, !DIExpression(), !99)
  %a.ptr7 = inttoptr i64 %r.i646 to ptr, !dbg !100
  %call8 = call i64 @json_parse_number(ptr %a.ptr7), !dbg !100
  ret i64 %call8, !dbg !100
}

define internal ptr @lsp_extract_text(ptr %0) !dbg !101 {
entry:
  %params = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %params, align 8, !dbg !100
  %params1 = load ptr, ptr %params, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %params1 to i64, !dbg !105
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %call = call ptr @json_object_get(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !105
  %r.i64 = ptrtoint ptr %call to i64, !dbg !105
  %td = alloca i64, align 8, !dbg !105
  store i64 %r.i64, ptr %td, align 8, !dbg !105
    #dbg_declare(ptr %td, !103, !DIExpression(), !106)
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !105
  %call3 = call i64 @str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !105
  %eq = icmp eq i64 %call3, 1, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !108
  %call5 = call ptr @json_object_get(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !108
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !108
  %text_raw = alloca i64, align 8, !dbg !108
  store i64 %r.i646, ptr %text_raw, align 8, !dbg !108
    #dbg_declare(ptr %text_raw, !104, !DIExpression(), !109)
  %a.ptr7 = inttoptr i64 %r.i646 to ptr, !dbg !110
  %call8 = call ptr @json_parse_string(ptr %a.ptr7), !dbg !110
  %r.i649 = ptrtoint ptr %call8 to i64, !dbg !110
  %ret.ptr = inttoptr i64 %r.i649 to ptr, !dbg !110
  ret ptr %ret.ptr, !dbg !110
}

define internal i64 @lsp_extract_version(ptr %0) !dbg !111 {
entry:
  %params = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %params, align 8, !dbg !110
  %params1 = load ptr, ptr %params, align 8, !dbg !115
  %v.i64 = ptrtoint ptr %params1 to i64, !dbg !115
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !115
  %call = call ptr @json_object_get(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !115
  %r.i64 = ptrtoint ptr %call to i64, !dbg !115
  %td = alloca i64, align 8, !dbg !115
  store i64 %r.i64, ptr %td, align 8, !dbg !115
    #dbg_declare(ptr %td, !113, !DIExpression(), !116)
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !115
  %call3 = call i64 @str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !115
  %eq = icmp eq i64 %call3, 1, !dbg !115
  %eq.i64 = zext i1 %eq to i64, !dbg !115
  %cond = trunc i64 %eq.i64 to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %entry
  ret i64 0, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.i64 to ptr, !dbg !118
  %call5 = call ptr @json_object_get(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !118
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !118
  %ver_raw = alloca i64, align 8, !dbg !118
  store i64 %r.i646, ptr %ver_raw, align 8, !dbg !118
    #dbg_declare(ptr %ver_raw, !114, !DIExpression(), !119)
  %a.ptr7 = inttoptr i64 %r.i646 to ptr, !dbg !118
  %call8 = call i64 @str_eq(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !118
  %eq9 = icmp eq i64 %call8, 1, !dbg !118
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !118
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !118
  br i1 %cond11, label %then12, label %else13, !dbg !118

then12:                                           ; preds = %merge
  ret i64 0, !dbg !120

else13:                                           ; preds = %merge
  br label %merge14, !dbg !120

merge14:                                          ; preds = %else13
  %a.ptr15 = inttoptr i64 %r.i646 to ptr, !dbg !121
  %call16 = call i64 @json_parse_number(ptr %a.ptr15), !dbg !121
  ret i64 %call16, !dbg !121
}

define ptr @lsp_dispatch(ptr %0, ptr %1, i64 %2, ptr %3) !dbg !122 {
entry:
  %state = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %state, align 8, !dbg !121
  %method = alloca ptr, align 8, !dbg !121
  store ptr %1, ptr %method, align 8, !dbg !121
  %id = alloca i64, align 8, !dbg !121
  store i64 %2, ptr %id, align 8, !dbg !121
  %body = alloca ptr, align 8, !dbg !121
  store ptr %3, ptr %body, align 8, !dbg !121
  %method1 = load ptr, ptr %method, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %method1 to i64, !dbg !121
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !121
  %call = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !121
  %eq = icmp eq i64 %call, 1, !dbg !121
  %eq.i64 = zext i1 %eq to i64, !dbg !121
  %cond = trunc i64 %eq.i64 to i1, !dbg !121
  br i1 %cond, label %then, label %else, !dbg !121

then:                                             ; preds = %entry
  %state2 = load i64, ptr %state, align 8, !dbg !155
  %a.ptr3 = inttoptr i64 %state2 to ptr, !dbg !155
  %call4 = call ptr @handle_initialize(ptr %a.ptr3), !dbg !155
  %r.i64 = ptrtoint ptr %call4 to i64, !dbg !155
  %result = alloca i64, align 8, !dbg !155
  store i64 %r.i64, ptr %result, align 8, !dbg !155
    #dbg_declare(ptr %result, !124, !DIExpression(), !156)
  %id5 = load i64, ptr %id, align 8, !dbg !157
  %a.ptr6 = inttoptr i64 %r.i64 to ptr, !dbg !157
  %call7 = call ptr @format_json_response(i64 %id5, ptr %a.ptr6), !dbg !157
  %r.i648 = ptrtoint ptr %call7 to i64, !dbg !157
  %ret.ptr = inttoptr i64 %r.i648 to ptr, !dbg !157
  ret ptr %ret.ptr, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %method9 = load ptr, ptr %method, align 8, !dbg !157
  %v.i6410 = ptrtoint ptr %method9 to i64, !dbg !157
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !157
  %call12 = call i64 @str_eq(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !157
  %eq13 = icmp eq i64 %call12, 1, !dbg !157
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !157
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !157
  br i1 %cond15, label %then16, label %else17, !dbg !157

then16:                                           ; preds = %merge
  %state19 = load i64, ptr %state, align 8, !dbg !158
  %a.ptr20 = inttoptr i64 %state19 to ptr, !dbg !158
  %call21 = call ptr @handle_shutdown(ptr %a.ptr20), !dbg !158
  %r.i6422 = ptrtoint ptr %call21 to i64, !dbg !158
  %result23 = alloca i64, align 8, !dbg !158
  store i64 %r.i6422, ptr %result23, align 8, !dbg !158
    #dbg_declare(ptr %result23, !125, !DIExpression(), !159)
  %id24 = load i64, ptr %id, align 8, !dbg !160
  %a.ptr25 = inttoptr i64 %r.i6422 to ptr, !dbg !160
  %call26 = call ptr @format_json_response(i64 %id24, ptr %a.ptr25), !dbg !160
  %r.i6427 = ptrtoint ptr %call26 to i64, !dbg !160
  %ret.ptr28 = inttoptr i64 %r.i6427 to ptr, !dbg !160
  ret ptr %ret.ptr28, !dbg !160

else17:                                           ; preds = %merge
  br label %merge18, !dbg !160

merge18:                                          ; preds = %else17
  %method29 = load ptr, ptr %method, align 8, !dbg !160
  %v.i6430 = ptrtoint ptr %method29 to i64, !dbg !160
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !160
  %call32 = call i64 @str_eq(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !160
  %eq33 = icmp eq i64 %call32, 1, !dbg !160
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !160
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !160
  br i1 %cond35, label %then36, label %else37, !dbg !160

then36:                                           ; preds = %merge18
  %body39 = load ptr, ptr %body, align 8, !dbg !161
  %v.i6440 = ptrtoint ptr %body39 to i64, !dbg !161
  %a.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !161
  %call42 = call ptr @json_object_get(ptr %a.ptr41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !161
  %r.i6443 = ptrtoint ptr %call42 to i64, !dbg !161
  %params = alloca i64, align 8, !dbg !161
  store i64 %r.i6443, ptr %params, align 8, !dbg !161
    #dbg_declare(ptr %params, !126, !DIExpression(), !162)
  %a.ptr44 = inttoptr i64 %r.i6443 to ptr, !dbg !163
  %call45 = call ptr @lsp_extract_uri(ptr %a.ptr44), !dbg !163
  %r.i6446 = ptrtoint ptr %call45 to i64, !dbg !163
  %uri = alloca i64, align 8, !dbg !163
  store i64 %r.i6446, ptr %uri, align 8, !dbg !163
    #dbg_declare(ptr %uri, !127, !DIExpression(), !164)
  %a.ptr47 = inttoptr i64 %r.i6443 to ptr, !dbg !165
  %call48 = call i64 @lsp_extract_position(ptr %a.ptr47), !dbg !165
  %line = alloca i64, align 8, !dbg !165
  store i64 %call48, ptr %line, align 8, !dbg !165
    #dbg_declare(ptr %line, !128, !DIExpression(), !166)
  %a.ptr49 = inttoptr i64 %r.i6443 to ptr, !dbg !167
  %call50 = call i64 @lsp_extract_character(ptr %a.ptr49), !dbg !167
  %col = alloca i64, align 8, !dbg !167
  store i64 %call50, ptr %col, align 8, !dbg !167
    #dbg_declare(ptr %col, !129, !DIExpression(), !168)
  %state51 = load i64, ptr %state, align 8, !dbg !169
  %a.ptr52 = inttoptr i64 %state51 to ptr, !dbg !169
  %a.ptr53 = inttoptr i64 %r.i6446 to ptr, !dbg !169
  %call54 = call ptr @handle_hover(ptr %a.ptr52, ptr %a.ptr53, i64 %call48, i64 %call50), !dbg !169
  %r.i6455 = ptrtoint ptr %call54 to i64, !dbg !169
  %result56 = alloca i64, align 8, !dbg !169
  store i64 %r.i6455, ptr %result56, align 8, !dbg !169
    #dbg_declare(ptr %result56, !130, !DIExpression(), !170)
  %a.ptr57 = inttoptr i64 %r.i6455 to ptr, !dbg !169
  %call58 = call i64 @str_eq(ptr %a.ptr57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !169
  %eq59 = icmp eq i64 %call58, 1, !dbg !169
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !169
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !169
  br i1 %cond61, label %then62, label %else63, !dbg !169

else37:                                           ; preds = %merge18
  br label %merge38, !dbg !171

merge38:                                          ; preds = %else37
  %method74 = load ptr, ptr %method, align 8, !dbg !171
  %v.i6475 = ptrtoint ptr %method74 to i64, !dbg !171
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !171
  %call77 = call i64 @str_eq(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !171
  %eq78 = icmp eq i64 %call77, 1, !dbg !171
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !171
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !171
  br i1 %cond80, label %then81, label %else82, !dbg !171

then62:                                           ; preds = %then36
  %id65 = load i64, ptr %id, align 8, !dbg !172
  %call66 = call ptr @format_json_response(i64 %id65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !172
  %r.i6467 = ptrtoint ptr %call66 to i64, !dbg !172
  %ret.ptr68 = inttoptr i64 %r.i6467 to ptr, !dbg !172
  ret ptr %ret.ptr68, !dbg !172

else63:                                           ; preds = %then36
  br label %merge64, !dbg !172

merge64:                                          ; preds = %else63
  %id69 = load i64, ptr %id, align 8, !dbg !171
  %a.ptr70 = inttoptr i64 %r.i6455 to ptr, !dbg !171
  %call71 = call ptr @format_json_response(i64 %id69, ptr %a.ptr70), !dbg !171
  %r.i6472 = ptrtoint ptr %call71 to i64, !dbg !171
  %ret.ptr73 = inttoptr i64 %r.i6472 to ptr, !dbg !171
  ret ptr %ret.ptr73, !dbg !171

then81:                                           ; preds = %merge38
  %body84 = load ptr, ptr %body, align 8, !dbg !173
  %v.i6485 = ptrtoint ptr %body84 to i64, !dbg !173
  %a.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !173
  %call87 = call ptr @json_object_get(ptr %a.ptr86, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %r.i6488 = ptrtoint ptr %call87 to i64, !dbg !173
  %params89 = alloca i64, align 8, !dbg !173
  store i64 %r.i6488, ptr %params89, align 8, !dbg !173
    #dbg_declare(ptr %params89, !131, !DIExpression(), !174)
  %a.ptr90 = inttoptr i64 %r.i6488 to ptr, !dbg !175
  %call91 = call ptr @lsp_extract_uri(ptr %a.ptr90), !dbg !175
  %r.i6492 = ptrtoint ptr %call91 to i64, !dbg !175
  %uri93 = alloca i64, align 8, !dbg !175
  store i64 %r.i6492, ptr %uri93, align 8, !dbg !175
    #dbg_declare(ptr %uri93, !132, !DIExpression(), !176)
  %a.ptr94 = inttoptr i64 %r.i6488 to ptr, !dbg !177
  %call95 = call i64 @lsp_extract_position(ptr %a.ptr94), !dbg !177
  %line96 = alloca i64, align 8, !dbg !177
  store i64 %call95, ptr %line96, align 8, !dbg !177
    #dbg_declare(ptr %line96, !133, !DIExpression(), !178)
  %a.ptr97 = inttoptr i64 %r.i6488 to ptr, !dbg !179
  %call98 = call i64 @lsp_extract_character(ptr %a.ptr97), !dbg !179
  %col99 = alloca i64, align 8, !dbg !179
  store i64 %call98, ptr %col99, align 8, !dbg !179
    #dbg_declare(ptr %col99, !134, !DIExpression(), !180)
  %state100 = load i64, ptr %state, align 8, !dbg !181
  %a.ptr101 = inttoptr i64 %state100 to ptr, !dbg !181
  %a.ptr102 = inttoptr i64 %r.i6492 to ptr, !dbg !181
  %call103 = call ptr @handle_goto_definition(ptr %a.ptr101, ptr %a.ptr102, i64 %call95, i64 %call98), !dbg !181
  %r.i64104 = ptrtoint ptr %call103 to i64, !dbg !181
  %result105 = alloca i64, align 8, !dbg !181
  store i64 %r.i64104, ptr %result105, align 8, !dbg !181
    #dbg_declare(ptr %result105, !135, !DIExpression(), !182)
  %a.ptr106 = inttoptr i64 %r.i64104 to ptr, !dbg !181
  %call107 = call i64 @str_eq(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !181
  %eq108 = icmp eq i64 %call107, 1, !dbg !181
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !181
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !181
  br i1 %cond110, label %then111, label %else112, !dbg !181

else82:                                           ; preds = %merge38
  br label %merge83, !dbg !183

merge83:                                          ; preds = %else82
  %method123 = load ptr, ptr %method, align 8, !dbg !183
  %v.i64124 = ptrtoint ptr %method123 to i64, !dbg !183
  %a.ptr125 = inttoptr i64 %v.i64124 to ptr, !dbg !183
  %call126 = call i64 @str_eq(ptr %a.ptr125, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !183
  %eq127 = icmp eq i64 %call126, 1, !dbg !183
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !183
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !183
  br i1 %cond129, label %then130, label %else131, !dbg !183

then111:                                          ; preds = %then81
  %id114 = load i64, ptr %id, align 8, !dbg !184
  %call115 = call ptr @format_json_response(i64 %id114, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !184
  %r.i64116 = ptrtoint ptr %call115 to i64, !dbg !184
  %ret.ptr117 = inttoptr i64 %r.i64116 to ptr, !dbg !184
  ret ptr %ret.ptr117, !dbg !184

else112:                                          ; preds = %then81
  br label %merge113, !dbg !184

merge113:                                         ; preds = %else112
  %id118 = load i64, ptr %id, align 8, !dbg !183
  %a.ptr119 = inttoptr i64 %r.i64104 to ptr, !dbg !183
  %call120 = call ptr @format_json_response(i64 %id118, ptr %a.ptr119), !dbg !183
  %r.i64121 = ptrtoint ptr %call120 to i64, !dbg !183
  %ret.ptr122 = inttoptr i64 %r.i64121 to ptr, !dbg !183
  ret ptr %ret.ptr122, !dbg !183

then130:                                          ; preds = %merge83
  %body133 = load ptr, ptr %body, align 8, !dbg !185
  %v.i64134 = ptrtoint ptr %body133 to i64, !dbg !185
  %a.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !185
  %call136 = call ptr @json_object_get(ptr %a.ptr135, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !185
  %r.i64137 = ptrtoint ptr %call136 to i64, !dbg !185
  %params138 = alloca i64, align 8, !dbg !185
  store i64 %r.i64137, ptr %params138, align 8, !dbg !185
    #dbg_declare(ptr %params138, !136, !DIExpression(), !186)
  %a.ptr139 = inttoptr i64 %r.i64137 to ptr, !dbg !187
  %call140 = call ptr @lsp_extract_uri(ptr %a.ptr139), !dbg !187
  %r.i64141 = ptrtoint ptr %call140 to i64, !dbg !187
  %uri142 = alloca i64, align 8, !dbg !187
  store i64 %r.i64141, ptr %uri142, align 8, !dbg !187
    #dbg_declare(ptr %uri142, !137, !DIExpression(), !188)
  %a.ptr143 = inttoptr i64 %r.i64137 to ptr, !dbg !189
  %call144 = call ptr @lsp_extract_text(ptr %a.ptr143), !dbg !189
  %r.i64145 = ptrtoint ptr %call144 to i64, !dbg !189
  %text = alloca i64, align 8, !dbg !189
  store i64 %r.i64145, ptr %text, align 8, !dbg !189
    #dbg_declare(ptr %text, !138, !DIExpression(), !190)
  %a.ptr146 = inttoptr i64 %r.i64137 to ptr, !dbg !191
  %call147 = call i64 @lsp_extract_version(ptr %a.ptr146), !dbg !191
  %ver = alloca i64, align 8, !dbg !191
  store i64 %call147, ptr %ver, align 8, !dbg !191
    #dbg_declare(ptr %ver, !139, !DIExpression(), !192)
  %state148 = load i64, ptr %state, align 8, !dbg !191
  %a.ptr149 = inttoptr i64 %state148 to ptr, !dbg !191
  %a.ptr150 = inttoptr i64 %r.i64141 to ptr, !dbg !191
  %a.ptr151 = inttoptr i64 %r.i64145 to ptr, !dbg !191
  call void @handle_did_open(ptr %a.ptr149, ptr %a.ptr150, ptr %a.ptr151, i64 %call147), !dbg !191
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !193

else131:                                          ; preds = %merge83
  br label %merge132, !dbg !193

merge132:                                         ; preds = %else131
  %method152 = load ptr, ptr %method, align 8, !dbg !193
  %v.i64153 = ptrtoint ptr %method152 to i64, !dbg !193
  %a.ptr154 = inttoptr i64 %v.i64153 to ptr, !dbg !193
  %call155 = call i64 @str_eq(ptr %a.ptr154, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %eq156 = icmp eq i64 %call155, 1, !dbg !193
  %eq.i64157 = zext i1 %eq156 to i64, !dbg !193
  %cond158 = trunc i64 %eq.i64157 to i1, !dbg !193
  br i1 %cond158, label %then159, label %else160, !dbg !193

then159:                                          ; preds = %merge132
  %body162 = load ptr, ptr %body, align 8, !dbg !194
  %v.i64163 = ptrtoint ptr %body162 to i64, !dbg !194
  %a.ptr164 = inttoptr i64 %v.i64163 to ptr, !dbg !194
  %call165 = call ptr @json_object_get(ptr %a.ptr164, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !194
  %r.i64166 = ptrtoint ptr %call165 to i64, !dbg !194
  %params167 = alloca i64, align 8, !dbg !194
  store i64 %r.i64166, ptr %params167, align 8, !dbg !194
    #dbg_declare(ptr %params167, !140, !DIExpression(), !195)
  %a.ptr168 = inttoptr i64 %r.i64166 to ptr, !dbg !196
  %call169 = call ptr @lsp_extract_uri(ptr %a.ptr168), !dbg !196
  %r.i64170 = ptrtoint ptr %call169 to i64, !dbg !196
  %uri171 = alloca i64, align 8, !dbg !196
  store i64 %r.i64170, ptr %uri171, align 8, !dbg !196
    #dbg_declare(ptr %uri171, !141, !DIExpression(), !197)
  %a.ptr172 = inttoptr i64 %r.i64166 to ptr, !dbg !198
  %call173 = call i64 @lsp_extract_version(ptr %a.ptr172), !dbg !198
  %ver174 = alloca i64, align 8, !dbg !198
  store i64 %call173, ptr %ver174, align 8, !dbg !198
    #dbg_declare(ptr %ver174, !142, !DIExpression(), !199)
  %a.ptr175 = inttoptr i64 %r.i64166 to ptr, !dbg !200
  %call176 = call ptr @json_object_get(ptr %a.ptr175, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !200
  %r.i64177 = ptrtoint ptr %call176 to i64, !dbg !200
  %changes = alloca i64, align 8, !dbg !200
  store i64 %r.i64177, ptr %changes, align 8, !dbg !200
    #dbg_declare(ptr %changes, !143, !DIExpression(), !201)
  %a.ptr178 = inttoptr i64 %r.i64177 to ptr, !dbg !202
  %call179 = call ptr @json_array_get(ptr %a.ptr178, i64 0), !dbg !202
  %r.i64180 = ptrtoint ptr %call179 to i64, !dbg !202
  %first_change = alloca i64, align 8, !dbg !202
  store i64 %r.i64180, ptr %first_change, align 8, !dbg !202
    #dbg_declare(ptr %first_change, !144, !DIExpression(), !203)
  %a.ptr181 = inttoptr i64 %r.i64180 to ptr, !dbg !204
  %call182 = call ptr @json_object_get(ptr %a.ptr181, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !204
  %r.i64183 = ptrtoint ptr %call182 to i64, !dbg !204
  %text_raw = alloca i64, align 8, !dbg !204
  store i64 %r.i64183, ptr %text_raw, align 8, !dbg !204
    #dbg_declare(ptr %text_raw, !145, !DIExpression(), !205)
  %a.ptr184 = inttoptr i64 %r.i64183 to ptr, !dbg !206
  %call185 = call ptr @json_parse_string(ptr %a.ptr184), !dbg !206
  %r.i64186 = ptrtoint ptr %call185 to i64, !dbg !206
  %text187 = alloca i64, align 8, !dbg !206
  store i64 %r.i64186, ptr %text187, align 8, !dbg !206
    #dbg_declare(ptr %text187, !146, !DIExpression(), !207)
  %state188 = load i64, ptr %state, align 8, !dbg !206
  %a.ptr189 = inttoptr i64 %state188 to ptr, !dbg !206
  %a.ptr190 = inttoptr i64 %r.i64170 to ptr, !dbg !206
  %a.ptr191 = inttoptr i64 %r.i64186 to ptr, !dbg !206
  call void @handle_did_change(ptr %a.ptr189, ptr %a.ptr190, ptr %a.ptr191, i64 %call173), !dbg !206
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !208

else160:                                          ; preds = %merge132
  br label %merge161, !dbg !208

merge161:                                         ; preds = %else160
  %method192 = load ptr, ptr %method, align 8, !dbg !208
  %v.i64193 = ptrtoint ptr %method192 to i64, !dbg !208
  %a.ptr194 = inttoptr i64 %v.i64193 to ptr, !dbg !208
  %call195 = call i64 @str_eq(ptr %a.ptr194, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !208
  %eq196 = icmp eq i64 %call195, 1, !dbg !208
  %eq.i64197 = zext i1 %eq196 to i64, !dbg !208
  %cond198 = trunc i64 %eq.i64197 to i1, !dbg !208
  br i1 %cond198, label %then199, label %else200, !dbg !208

then199:                                          ; preds = %merge161
  %body202 = load ptr, ptr %body, align 8, !dbg !209
  %v.i64203 = ptrtoint ptr %body202 to i64, !dbg !209
  %a.ptr204 = inttoptr i64 %v.i64203 to ptr, !dbg !209
  %call205 = call ptr @json_object_get(ptr %a.ptr204, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !209
  %r.i64206 = ptrtoint ptr %call205 to i64, !dbg !209
  %params207 = alloca i64, align 8, !dbg !209
  store i64 %r.i64206, ptr %params207, align 8, !dbg !209
    #dbg_declare(ptr %params207, !147, !DIExpression(), !210)
  %a.ptr208 = inttoptr i64 %r.i64206 to ptr, !dbg !211
  %call209 = call ptr @lsp_extract_uri(ptr %a.ptr208), !dbg !211
  %r.i64210 = ptrtoint ptr %call209 to i64, !dbg !211
  %uri211 = alloca i64, align 8, !dbg !211
  store i64 %r.i64210, ptr %uri211, align 8, !dbg !211
    #dbg_declare(ptr %uri211, !148, !DIExpression(), !212)
  %state212 = load i64, ptr %state, align 8, !dbg !211
  %a.ptr213 = inttoptr i64 %state212 to ptr, !dbg !211
  %a.ptr214 = inttoptr i64 %r.i64210 to ptr, !dbg !211
  call void @handle_did_close(ptr %a.ptr213, ptr %a.ptr214), !dbg !211
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !213

else200:                                          ; preds = %merge161
  br label %merge201, !dbg !213

merge201:                                         ; preds = %else200
  %method215 = load ptr, ptr %method, align 8, !dbg !213
  %v.i64216 = ptrtoint ptr %method215 to i64, !dbg !213
  %a.ptr217 = inttoptr i64 %v.i64216 to ptr, !dbg !213
  %call218 = call i64 @str_eq(ptr %a.ptr217, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !213
  %eq219 = icmp eq i64 %call218, 1, !dbg !213
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !213
  %cond221 = trunc i64 %eq.i64220 to i1, !dbg !213
  br i1 %cond221, label %then222, label %else223, !dbg !213

then222:                                          ; preds = %merge201
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !214

else223:                                          ; preds = %merge201
  br label %merge224, !dbg !214

merge224:                                         ; preds = %else223
  %method225 = load ptr, ptr %method, align 8, !dbg !214
  %v.i64226 = ptrtoint ptr %method225 to i64, !dbg !214
  %a.ptr227 = inttoptr i64 %v.i64226 to ptr, !dbg !214
  %call228 = call i64 @str_eq(ptr %a.ptr227, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !214
  %eq229 = icmp eq i64 %call228, 1, !dbg !214
  %eq.i64230 = zext i1 %eq229 to i64, !dbg !214
  %cond231 = trunc i64 %eq.i64230 to i1, !dbg !214
  br i1 %cond231, label %then232, label %else233, !dbg !214

then232:                                          ; preds = %merge224
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !215

else233:                                          ; preds = %merge224
  br label %merge234, !dbg !215

merge234:                                         ; preds = %else233
  %id235 = load i64, ptr %id, align 8, !dbg !215
  %ge = icmp sge i64 %id235, 0, !dbg !215
  %ge.i64 = zext i1 %ge to i64, !dbg !215
  %cond236 = trunc i64 %ge.i64 to i1, !dbg !215
  br i1 %cond236, label %then237, label %else238, !dbg !215

then237:                                          ; preds = %merge234
  %call240 = call ptr @json_format_number(i64 -32601), !dbg !216
  %r.i64241 = ptrtoint ptr %call240 to i64, !dbg !216
  %call242 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %r.i64241), !dbg !216
  %a.ptr243 = inttoptr i64 %call242 to ptr, !dbg !216
  %call244 = call ptr @json_cat(ptr %a.ptr243, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !216
  %r.i64245 = ptrtoint ptr %call244 to i64, !dbg !216
  %call246 = call i64 @json_format_string(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !216
  %call247 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %call246), !dbg !216
  %a.ptr248 = inttoptr i64 %r.i64245 to ptr, !dbg !216
  %a.ptr249 = inttoptr i64 %call247 to ptr, !dbg !216
  %call250 = call ptr @json_cat(ptr %a.ptr248, ptr %a.ptr249), !dbg !216
  %r.i64251 = ptrtoint ptr %call250 to i64, !dbg !216
  %a.ptr252 = inttoptr i64 %r.i64251 to ptr, !dbg !216
  %call253 = call ptr @json_cat(ptr %a.ptr252, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !216
  %r.i64254 = ptrtoint ptr %call253 to i64, !dbg !216
  %method255 = load ptr, ptr %method, align 8, !dbg !216
  %v.i64256 = ptrtoint ptr %method255 to i64, !dbg !216
  %call257 = call i64 @json_format_string(i64 %v.i64256), !dbg !216
  %call258 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %call257), !dbg !216
  %a.ptr259 = inttoptr i64 %r.i64254 to ptr, !dbg !216
  %a.ptr260 = inttoptr i64 %call258 to ptr, !dbg !216
  %call261 = call ptr @json_cat(ptr %a.ptr259, ptr %a.ptr260), !dbg !216
  %r.i64262 = ptrtoint ptr %call261 to i64, !dbg !216
  %err_obj = alloca i64, align 8, !dbg !216
  store i64 %r.i64262, ptr %err_obj, align 8, !dbg !216
    #dbg_declare(ptr %err_obj, !149, !DIExpression(), !217)
  %call263 = call i64 @json_format_object(i64 %r.i64262), !dbg !218
  %err_body = alloca i64, align 8, !dbg !218
  store i64 %call263, ptr %err_body, align 8, !dbg !218
    #dbg_declare(ptr %err_body, !150, !DIExpression(), !219)
  %call264 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 %call263), !dbg !220
  %err_kv = alloca i64, align 8, !dbg !220
  store i64 %call264, ptr %err_kv, align 8, !dbg !220
    #dbg_declare(ptr %err_kv, !151, !DIExpression(), !221)
  %call265 = call i64 @json_format_string(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !222
  %call266 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %call265), !dbg !222
  %rpc_kv = alloca i64, align 8, !dbg !222
  store i64 %call266, ptr %rpc_kv, align 8, !dbg !222
    #dbg_declare(ptr %rpc_kv, !152, !DIExpression(), !223)
  %id267 = load i64, ptr %id, align 8, !dbg !224
  %call268 = call ptr @json_format_number(i64 %id267), !dbg !224
  %r.i64269 = ptrtoint ptr %call268 to i64, !dbg !224
  %call270 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %r.i64269), !dbg !224
  %id_kv = alloca i64, align 8, !dbg !224
  store i64 %call270, ptr %id_kv, align 8, !dbg !224
    #dbg_declare(ptr %id_kv, !153, !DIExpression(), !225)
  %a.ptr271 = inttoptr i64 %call266 to ptr, !dbg !226
  %call272 = call ptr @json_cat(ptr %a.ptr271, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !226
  %r.i64273 = ptrtoint ptr %call272 to i64, !dbg !226
  %a.ptr274 = inttoptr i64 %r.i64273 to ptr, !dbg !226
  %a.ptr275 = inttoptr i64 %call270 to ptr, !dbg !226
  %call276 = call ptr @json_cat(ptr %a.ptr274, ptr %a.ptr275), !dbg !226
  %r.i64277 = ptrtoint ptr %call276 to i64, !dbg !226
  %a.ptr278 = inttoptr i64 %r.i64277 to ptr, !dbg !226
  %call279 = call ptr @json_cat(ptr %a.ptr278, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !226
  %r.i64280 = ptrtoint ptr %call279 to i64, !dbg !226
  %a.ptr281 = inttoptr i64 %r.i64280 to ptr, !dbg !226
  %a.ptr282 = inttoptr i64 %call264 to ptr, !dbg !226
  %call283 = call ptr @json_cat(ptr %a.ptr281, ptr %a.ptr282), !dbg !226
  %r.i64284 = ptrtoint ptr %call283 to i64, !dbg !226
  %pairs = alloca i64, align 8, !dbg !226
  store i64 %r.i64284, ptr %pairs, align 8, !dbg !226
    #dbg_declare(ptr %pairs, !154, !DIExpression(), !227)
  %call285 = call i64 @json_format_object(i64 %r.i64284), !dbg !228
  %ret.ptr286 = inttoptr i64 %call285 to ptr, !dbg !228
  ret ptr %ret.ptr286, !dbg !228

else238:                                          ; preds = %merge234
  br label %merge239, !dbg !228

merge239:                                         ; preds = %else238
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !229
}

declare i64 @json_format_kv(i64, i64)

declare i64 @json_format_string(i64)

declare i64 @json_format_object(i64)

define void @run_lsp() !dbg !230 {
entry:
  %state = alloca i64, align 8, !dbg !239
  %call = call i64 @create_lsp_state(), !dbg !239
  store i64 %call, ptr %state, align 8, !dbg !239
    #dbg_declare(ptr %state, !232, !DIExpression(), !240)
  br label %while.cond, !dbg !241

while.cond:                                       ; preds = %merge43, %entry
  br i1 true, label %while.body, label %while.end, !dbg !241

while.body:                                       ; preds = %while.cond
  %call1 = call i64 @lsp_read_header(), !dbg !242
  %length = alloca i64, align 8, !dbg !242
  store i64 %call1, ptr %length, align 8, !dbg !242
    #dbg_declare(ptr %length, !233, !DIExpression(), !243)
  %lt = icmp slt i64 %call1, 0, !dbg !242
  %lt.i64 = zext i1 %lt to i64, !dbg !242
  %cond = trunc i64 %lt.i64 to i1, !dbg !242
  br i1 %cond, label %then, label %else, !dbg !242

while.end:                                        ; preds = %while.cond
  ret void, !dbg !244

then:                                             ; preds = %while.body
  ret void, !dbg !245

else:                                             ; preds = %while.body
  br label %merge, !dbg !245

merge:                                            ; preds = %else
  %call2 = call ptr @lsp_read_body(i64 %call1), !dbg !246
  %r.i64 = ptrtoint ptr %call2 to i64, !dbg !246
  %body = alloca i64, align 8, !dbg !246
  store i64 %r.i64, ptr %body, align 8, !dbg !246
    #dbg_declare(ptr %body, !234, !DIExpression(), !247)
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !246
  %call3 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %eq = icmp eq i64 %call3, 1, !dbg !246
  %eq.i64 = zext i1 %eq to i64, !dbg !246
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !246
  br i1 %cond4, label %then5, label %else6, !dbg !246

then5:                                            ; preds = %merge
  ret void, !dbg !248

else6:                                            ; preds = %merge
  br label %merge7, !dbg !248

merge7:                                           ; preds = %else6
  %a.ptr8 = inttoptr i64 %r.i64 to ptr, !dbg !249
  %call9 = call ptr @json_object_get(ptr %a.ptr8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !249
  %r.i6410 = ptrtoint ptr %call9 to i64, !dbg !249
  %method_raw = alloca i64, align 8, !dbg !249
  store i64 %r.i6410, ptr %method_raw, align 8, !dbg !249
    #dbg_declare(ptr %method_raw, !235, !DIExpression(), !250)
  %a.ptr11 = inttoptr i64 %r.i6410 to ptr, !dbg !251
  %call12 = call ptr @json_parse_string(ptr %a.ptr11), !dbg !251
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !251
  %method_str = alloca i64, align 8, !dbg !251
  store i64 %r.i6413, ptr %method_str, align 8, !dbg !251
    #dbg_declare(ptr %method_str, !236, !DIExpression(), !252)
  %a.ptr14 = inttoptr i64 %r.i64 to ptr, !dbg !253
  %call15 = call i64 @lsp_extract_id(ptr %a.ptr14), !dbg !253
  %id = alloca i64, align 8, !dbg !253
  store i64 %call15, ptr %id, align 8, !dbg !253
    #dbg_declare(ptr %id, !237, !DIExpression(), !254)
  %state16 = load i64, ptr %state, align 8, !dbg !255
  %a.ptr17 = inttoptr i64 %state16 to ptr, !dbg !255
  %a.ptr18 = inttoptr i64 %r.i6413 to ptr, !dbg !255
  %a.ptr19 = inttoptr i64 %r.i64 to ptr, !dbg !255
  %call20 = call ptr @lsp_dispatch(ptr %a.ptr17, ptr %a.ptr18, i64 %call15, ptr %a.ptr19), !dbg !255
  %r.i6421 = ptrtoint ptr %call20 to i64, !dbg !255
  %response = alloca i64, align 8, !dbg !255
  store i64 %r.i6421, ptr %response, align 8, !dbg !255
    #dbg_declare(ptr %response, !238, !DIExpression(), !256)
  %ge = icmp sge i64 %call15, 0, !dbg !255
  %ge.i64 = zext i1 %ge to i64, !dbg !255
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !255
  br i1 %cond22, label %then23, label %else24, !dbg !255

then23:                                           ; preds = %merge7
  %a.ptr26 = inttoptr i64 %r.i6421 to ptr, !dbg !255
  %call27 = call i64 @str_eq(ptr %a.ptr26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !255
  %eq28 = icmp eq i64 %call27, 0, !dbg !255
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !255
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !255
  br i1 %cond30, label %then31, label %else32, !dbg !255

else24:                                           ; preds = %merge7
  br label %merge25, !dbg !255

merge25:                                          ; preds = %else24, %merge33
  %ifval35 = phi i64 [ %ifval, %merge33 ], [ 0, %else24 ], !dbg !255
  %a.ptr36 = inttoptr i64 %r.i6413 to ptr, !dbg !255
  %call37 = call i64 @str_eq(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !255
  %eq38 = icmp eq i64 %call37, 1, !dbg !255
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !255
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !255
  br i1 %cond40, label %then41, label %else42, !dbg !255

then31:                                           ; preds = %then23
  %a.ptr34 = inttoptr i64 %r.i6421 to ptr, !dbg !255
  call void @lsp_write_response(ptr %a.ptr34), !dbg !255
  br label %merge33, !dbg !255

else32:                                           ; preds = %then23
  br label %merge33, !dbg !255

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !255
  br label %merge25, !dbg !255

then41:                                           ; preds = %merge25
  ret void, !dbg !244

else42:                                           ; preds = %merge25
  br label %merge43, !dbg !244

merge43:                                          ; preds = %else42
  br label %while.cond, !dbg !244
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/lsp/main_loop.vl", directory: ".")
!2 = distinct !DISubprogram(name: "lsp_read_header", linkageName: "lsp_read_header", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13}
!6 = !DILocalVariable(name: "content_length", scope: !2, file: !1, line: 54, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "done", scope: !2, file: !1, line: 55, type: !7)
!9 = !DILocalVariable(name: "line", scope: !2, file: !1, line: 57, type: !7)
!10 = !DILocalVariable(name: "len", scope: !2, file: !1, line: 61, type: !7)
!11 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 70, type: !7)
!12 = !DILocalVariable(name: "num", scope: !2, file: !1, line: 71, type: !7)
!13 = !DILocalVariable(name: "ch", scope: !2, file: !1, line: 73, type: !7)
!14 = !DILocation(line: 54, column: 5, scope: !2)
!15 = !DILocation(line: 54, scope: !2)
!16 = !DILocation(line: 55, column: 5, scope: !2)
!17 = !DILocation(line: 55, scope: !2)
!18 = !DILocation(line: 56, column: 5, scope: !2)
!19 = !DILocation(line: 57, column: 9, scope: !2)
!20 = !DILocation(line: 57, scope: !2)
!21 = !DILocation(line: 92, column: 5, scope: !2)
!22 = !DILocation(line: 59, column: 13, scope: !2)
!23 = !DILocation(line: 61, column: 9, scope: !2)
!24 = !DILocation(line: 61, scope: !2)
!25 = !DILocation(line: 63, column: 18, scope: !2)
!26 = !DILocation(line: 85, column: 44, scope: !2)
!27 = !DILocation(line: 70, column: 29, scope: !2)
!28 = !DILocation(line: 70, scope: !2)
!29 = !DILocation(line: 71, column: 29, scope: !2)
!30 = !DILocation(line: 71, scope: !2)
!31 = !DILocation(line: 72, column: 29, scope: !2)
!32 = !DILocation(line: 73, column: 33, scope: !2)
!33 = !DILocation(line: 73, scope: !2)
!34 = !DILocation(line: 79, column: 35, scope: !2)
!35 = !DILocation(line: 76, column: 45, scope: !2)
!36 = !DILocation(line: 83, column: 33, scope: !2)
!37 = distinct !DISubprogram(name: "lsp_read_body", linkageName: "lsp_read_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40}
!39 = !DILocalVariable(name: "buf", scope: !37, file: !1, line: 104, type: !7)
!40 = !DILocalVariable(name: "n", scope: !37, file: !1, line: 108, type: !7)
!41 = !DILocation(line: 102, column: 9, scope: !37)
!42 = !DILocation(line: 104, column: 5, scope: !37)
!43 = !DILocation(line: 104, scope: !37)
!44 = !DILocation(line: 106, column: 9, scope: !37)
!45 = !DILocation(line: 108, column: 5, scope: !37)
!46 = !DILocation(line: 108, scope: !37)
!47 = !DILocation(line: 112, column: 21, scope: !37)
!48 = !DILocation(line: 110, column: 9, scope: !37)
!49 = !DILocation(line: 113, column: 5, scope: !37)
!50 = distinct !DISubprogram(name: "lsp_write_response", linkageName: "lsp_write_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55}
!52 = !DILocalVariable(name: "crlf2", scope: !50, file: !1, line: 123, type: !7)
!53 = !DILocalVariable(name: "len_str", scope: !50, file: !1, line: 124, type: !7)
!54 = !DILocalVariable(name: "header", scope: !50, file: !1, line: 125, type: !7)
!55 = !DILocalVariable(name: "full", scope: !50, file: !1, line: 126, type: !7)
!56 = !DILocation(line: 123, column: 5, scope: !50)
!57 = !DILocation(line: 123, scope: !50)
!58 = !DILocation(line: 124, column: 5, scope: !50)
!59 = !DILocation(line: 124, scope: !50)
!60 = !DILocation(line: 125, column: 5, scope: !50)
!61 = !DILocation(line: 125, scope: !50)
!62 = !DILocation(line: 126, column: 5, scope: !50)
!63 = !DILocation(line: 126, scope: !50)
!64 = distinct !DISubprogram(name: "lsp_extract_id", linkageName: "lsp_extract_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66}
!66 = !DILocalVariable(name: "id_raw", scope: !64, file: !1, line: 137, type: !7)
!67 = !DILocation(line: 137, column: 5, scope: !64)
!68 = !DILocation(line: 137, scope: !64)
!69 = !DILocation(line: 139, column: 9, scope: !64)
!70 = !DILocation(line: 141, column: 5, scope: !64)
!71 = distinct !DISubprogram(name: "lsp_extract_uri", linkageName: "lsp_extract_uri", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74}
!73 = !DILocalVariable(name: "td", scope: !71, file: !1, line: 146, type: !7)
!74 = !DILocalVariable(name: "uri_raw", scope: !71, file: !1, line: 150, type: !7)
!75 = !DILocation(line: 146, column: 5, scope: !71)
!76 = !DILocation(line: 146, scope: !71)
!77 = !DILocation(line: 148, column: 9, scope: !71)
!78 = !DILocation(line: 150, column: 5, scope: !71)
!79 = !DILocation(line: 150, scope: !71)
!80 = !DILocation(line: 151, column: 5, scope: !71)
!81 = distinct !DISubprogram(name: "lsp_extract_position", linkageName: "lsp_extract_position", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84}
!83 = !DILocalVariable(name: "pos", scope: !81, file: !1, line: 156, type: !7)
!84 = !DILocalVariable(name: "line_raw", scope: !81, file: !1, line: 160, type: !7)
!85 = !DILocation(line: 156, column: 5, scope: !81)
!86 = !DILocation(line: 156, scope: !81)
!87 = !DILocation(line: 158, column: 9, scope: !81)
!88 = !DILocation(line: 160, column: 5, scope: !81)
!89 = !DILocation(line: 160, scope: !81)
!90 = !DILocation(line: 161, column: 5, scope: !81)
!91 = distinct !DISubprogram(name: "lsp_extract_character", linkageName: "lsp_extract_character", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "pos", scope: !91, file: !1, line: 167, type: !7)
!94 = !DILocalVariable(name: "ch_raw", scope: !91, file: !1, line: 171, type: !7)
!95 = !DILocation(line: 167, column: 5, scope: !91)
!96 = !DILocation(line: 167, scope: !91)
!97 = !DILocation(line: 169, column: 9, scope: !91)
!98 = !DILocation(line: 171, column: 5, scope: !91)
!99 = !DILocation(line: 171, scope: !91)
!100 = !DILocation(line: 172, column: 5, scope: !91)
!101 = distinct !DISubprogram(name: "lsp_extract_text", linkageName: "lsp_extract_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104}
!103 = !DILocalVariable(name: "td", scope: !101, file: !1, line: 176, type: !7)
!104 = !DILocalVariable(name: "text_raw", scope: !101, file: !1, line: 180, type: !7)
!105 = !DILocation(line: 176, column: 5, scope: !101)
!106 = !DILocation(line: 176, scope: !101)
!107 = !DILocation(line: 178, column: 9, scope: !101)
!108 = !DILocation(line: 180, column: 5, scope: !101)
!109 = !DILocation(line: 180, scope: !101)
!110 = !DILocation(line: 181, column: 5, scope: !101)
!111 = distinct !DISubprogram(name: "lsp_extract_version", linkageName: "lsp_extract_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114}
!113 = !DILocalVariable(name: "td", scope: !111, file: !1, line: 185, type: !7)
!114 = !DILocalVariable(name: "ver_raw", scope: !111, file: !1, line: 189, type: !7)
!115 = !DILocation(line: 185, column: 5, scope: !111)
!116 = !DILocation(line: 185, scope: !111)
!117 = !DILocation(line: 187, column: 9, scope: !111)
!118 = !DILocation(line: 189, column: 5, scope: !111)
!119 = !DILocation(line: 189, scope: !111)
!120 = !DILocation(line: 191, column: 9, scope: !111)
!121 = !DILocation(line: 193, column: 5, scope: !111)
!122 = distinct !DISubprogram(name: "lsp_dispatch", linkageName: "lsp_dispatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154}
!124 = !DILocalVariable(name: "result", scope: !122, file: !1, line: 206, type: !7)
!125 = !DILocalVariable(name: "result", scope: !122, file: !1, line: 210, type: !7)
!126 = !DILocalVariable(name: "params", scope: !122, file: !1, line: 214, type: !7)
!127 = !DILocalVariable(name: "uri", scope: !122, file: !1, line: 215, type: !7)
!128 = !DILocalVariable(name: "line", scope: !122, file: !1, line: 216, type: !7)
!129 = !DILocalVariable(name: "col", scope: !122, file: !1, line: 217, type: !7)
!130 = !DILocalVariable(name: "result", scope: !122, file: !1, line: 218, type: !7)
!131 = !DILocalVariable(name: "params", scope: !122, file: !1, line: 225, type: !7)
!132 = !DILocalVariable(name: "uri", scope: !122, file: !1, line: 226, type: !7)
!133 = !DILocalVariable(name: "line", scope: !122, file: !1, line: 227, type: !7)
!134 = !DILocalVariable(name: "col", scope: !122, file: !1, line: 228, type: !7)
!135 = !DILocalVariable(name: "result", scope: !122, file: !1, line: 229, type: !7)
!136 = !DILocalVariable(name: "params", scope: !122, file: !1, line: 238, type: !7)
!137 = !DILocalVariable(name: "uri", scope: !122, file: !1, line: 239, type: !7)
!138 = !DILocalVariable(name: "text", scope: !122, file: !1, line: 240, type: !7)
!139 = !DILocalVariable(name: "ver", scope: !122, file: !1, line: 241, type: !7)
!140 = !DILocalVariable(name: "params", scope: !122, file: !1, line: 246, type: !7)
!141 = !DILocalVariable(name: "uri", scope: !122, file: !1, line: 247, type: !7)
!142 = !DILocalVariable(name: "ver", scope: !122, file: !1, line: 248, type: !7)
!143 = !DILocalVariable(name: "changes", scope: !122, file: !1, line: 250, type: !7)
!144 = !DILocalVariable(name: "first_change", scope: !122, file: !1, line: 251, type: !7)
!145 = !DILocalVariable(name: "text_raw", scope: !122, file: !1, line: 252, type: !7)
!146 = !DILocalVariable(name: "text", scope: !122, file: !1, line: 253, type: !7)
!147 = !DILocalVariable(name: "params", scope: !122, file: !1, line: 258, type: !7)
!148 = !DILocalVariable(name: "uri", scope: !122, file: !1, line: 259, type: !7)
!149 = !DILocalVariable(name: "err_obj", scope: !122, file: !1, line: 273, type: !7)
!150 = !DILocalVariable(name: "err_body", scope: !122, file: !1, line: 277, type: !7)
!151 = !DILocalVariable(name: "err_kv", scope: !122, file: !1, line: 278, type: !7)
!152 = !DILocalVariable(name: "rpc_kv", scope: !122, file: !1, line: 279, type: !7)
!153 = !DILocalVariable(name: "id_kv", scope: !122, file: !1, line: 280, type: !7)
!154 = !DILocalVariable(name: "pairs", scope: !122, file: !1, line: 281, type: !7)
!155 = !DILocation(line: 206, column: 9, scope: !122)
!156 = !DILocation(line: 206, scope: !122)
!157 = !DILocation(line: 207, column: 9, scope: !122)
!158 = !DILocation(line: 210, column: 9, scope: !122)
!159 = !DILocation(line: 210, scope: !122)
!160 = !DILocation(line: 211, column: 9, scope: !122)
!161 = !DILocation(line: 214, column: 9, scope: !122)
!162 = !DILocation(line: 214, scope: !122)
!163 = !DILocation(line: 215, column: 9, scope: !122)
!164 = !DILocation(line: 215, scope: !122)
!165 = !DILocation(line: 216, column: 9, scope: !122)
!166 = !DILocation(line: 216, scope: !122)
!167 = !DILocation(line: 217, column: 9, scope: !122)
!168 = !DILocation(line: 217, scope: !122)
!169 = !DILocation(line: 218, column: 9, scope: !122)
!170 = !DILocation(line: 218, scope: !122)
!171 = !DILocation(line: 222, column: 9, scope: !122)
!172 = !DILocation(line: 220, column: 13, scope: !122)
!173 = !DILocation(line: 225, column: 9, scope: !122)
!174 = !DILocation(line: 225, scope: !122)
!175 = !DILocation(line: 226, column: 9, scope: !122)
!176 = !DILocation(line: 226, scope: !122)
!177 = !DILocation(line: 227, column: 9, scope: !122)
!178 = !DILocation(line: 227, scope: !122)
!179 = !DILocation(line: 228, column: 9, scope: !122)
!180 = !DILocation(line: 228, scope: !122)
!181 = !DILocation(line: 229, column: 9, scope: !122)
!182 = !DILocation(line: 229, scope: !122)
!183 = !DILocation(line: 233, column: 9, scope: !122)
!184 = !DILocation(line: 231, column: 13, scope: !122)
!185 = !DILocation(line: 238, column: 9, scope: !122)
!186 = !DILocation(line: 238, scope: !122)
!187 = !DILocation(line: 239, column: 9, scope: !122)
!188 = !DILocation(line: 239, scope: !122)
!189 = !DILocation(line: 240, column: 9, scope: !122)
!190 = !DILocation(line: 240, scope: !122)
!191 = !DILocation(line: 241, column: 9, scope: !122)
!192 = !DILocation(line: 241, scope: !122)
!193 = !DILocation(line: 243, column: 9, scope: !122)
!194 = !DILocation(line: 246, column: 9, scope: !122)
!195 = !DILocation(line: 246, scope: !122)
!196 = !DILocation(line: 247, column: 9, scope: !122)
!197 = !DILocation(line: 247, scope: !122)
!198 = !DILocation(line: 248, column: 9, scope: !122)
!199 = !DILocation(line: 248, scope: !122)
!200 = !DILocation(line: 250, column: 9, scope: !122)
!201 = !DILocation(line: 250, scope: !122)
!202 = !DILocation(line: 251, column: 9, scope: !122)
!203 = !DILocation(line: 251, scope: !122)
!204 = !DILocation(line: 252, column: 9, scope: !122)
!205 = !DILocation(line: 252, scope: !122)
!206 = !DILocation(line: 253, column: 9, scope: !122)
!207 = !DILocation(line: 253, scope: !122)
!208 = !DILocation(line: 255, column: 9, scope: !122)
!209 = !DILocation(line: 258, column: 9, scope: !122)
!210 = !DILocation(line: 258, scope: !122)
!211 = !DILocation(line: 259, column: 9, scope: !122)
!212 = !DILocation(line: 259, scope: !122)
!213 = !DILocation(line: 261, column: 9, scope: !122)
!214 = !DILocation(line: 264, column: 9, scope: !122)
!215 = !DILocation(line: 267, column: 9, scope: !122)
!216 = !DILocation(line: 273, column: 9, scope: !122)
!217 = !DILocation(line: 273, scope: !122)
!218 = !DILocation(line: 277, column: 9, scope: !122)
!219 = !DILocation(line: 277, scope: !122)
!220 = !DILocation(line: 278, column: 9, scope: !122)
!221 = !DILocation(line: 278, scope: !122)
!222 = !DILocation(line: 279, column: 9, scope: !122)
!223 = !DILocation(line: 279, scope: !122)
!224 = !DILocation(line: 280, column: 9, scope: !122)
!225 = !DILocation(line: 280, scope: !122)
!226 = !DILocation(line: 281, column: 9, scope: !122)
!227 = !DILocation(line: 281, scope: !122)
!228 = !DILocation(line: 282, column: 9, scope: !122)
!229 = !DILocation(line: 284, column: 5, scope: !122)
!230 = distinct !DISubprogram(name: "run_lsp", linkageName: "run_lsp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232, !233, !234, !235, !236, !237, !238}
!232 = !DILocalVariable(name: "state", scope: !230, file: !1, line: 295, type: !7)
!233 = !DILocalVariable(name: "length", scope: !230, file: !1, line: 297, type: !7)
!234 = !DILocalVariable(name: "body", scope: !230, file: !1, line: 301, type: !7)
!235 = !DILocalVariable(name: "method_raw", scope: !230, file: !1, line: 306, type: !7)
!236 = !DILocalVariable(name: "method_str", scope: !230, file: !1, line: 307, type: !7)
!237 = !DILocalVariable(name: "id", scope: !230, file: !1, line: 308, type: !7)
!238 = !DILocalVariable(name: "response", scope: !230, file: !1, line: 310, type: !7)
!239 = !DILocation(line: 295, column: 5, scope: !230)
!240 = !DILocation(line: 295, scope: !230)
!241 = !DILocation(line: 296, column: 5, scope: !230)
!242 = !DILocation(line: 297, column: 9, scope: !230)
!243 = !DILocation(line: 297, scope: !230)
!244 = !DILocation(line: 321, column: 13, scope: !230)
!245 = !DILocation(line: 299, column: 13, scope: !230)
!246 = !DILocation(line: 301, column: 9, scope: !230)
!247 = !DILocation(line: 301, scope: !230)
!248 = !DILocation(line: 303, column: 13, scope: !230)
!249 = !DILocation(line: 306, column: 9, scope: !230)
!250 = !DILocation(line: 306, scope: !230)
!251 = !DILocation(line: 307, column: 9, scope: !230)
!252 = !DILocation(line: 307, scope: !230)
!253 = !DILocation(line: 308, column: 9, scope: !230)
!254 = !DILocation(line: 308, scope: !230)
!255 = !DILocation(line: 310, column: 9, scope: !230)
!256 = !DILocation(line: 310, scope: !230)

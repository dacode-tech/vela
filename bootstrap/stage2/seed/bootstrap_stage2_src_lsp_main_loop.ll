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

declare i64 @__vela_page_alloc(i64)

declare i64 @__vela_raw_cstr(i64)

declare i64 @__libc_strlen(i64)

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @io_read_exact(i64, i64, i64)

declare i64 @io_write_all(i64, i64, i64)

declare i64 @io_read_stdin_line()

declare i64 @io_write_stdout(i64)

declare i64 @io_write_stderr(i64)

declare i64 @fmt_crlf2_str()

declare i64 @json_object_get(i64, i64)

declare i64 @json_array_get(i64, i64)

declare i64 @json_parse_string(i64)

declare i64 @json_parse_number(i64)

declare i64 @json_format_number(i64)

declare i64 @json_cat(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @create_lsp_state()

declare i64 @handle_initialize(i64)

declare i64 @handle_shutdown(i64)

declare i64 @handle_did_open(i64, i64, i64, i64)

declare i64 @handle_did_change(i64, i64, i64, i64)

declare i64 @handle_did_close(i64, i64)

declare i64 @handle_hover(i64, i64, i64, i64)

declare i64 @handle_goto_definition(i64, i64, i64, i64)

declare i64 @format_json_response(i64, i64)

define i64 @lsp_read_header() !dbg !2 {
entry:
  %content_length = alloca i64, align 8, !dbg !14
  store i64 -1, ptr %content_length, align 8, !dbg !14, !tbaa !15
    #dbg_declare(ptr %content_length, !6, !DIExpression(), !19)
  %done = alloca i64, align 8, !dbg !20
  store i64 0, ptr %done, align 8, !dbg !20, !tbaa !15
    #dbg_declare(ptr %done, !8, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %merge10, %entry
  %done1 = load i64, ptr %done, align 8, !dbg !22, !tbaa !15
  %eq = icmp eq i64 %done1, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %call = call i64 @io_read_stdin_line(), !dbg !23
  %line = alloca i64, align 8, !dbg !23
  store i64 %call, ptr %line, align 8, !dbg !23
    #dbg_declare(ptr %line, !9, !DIExpression(), !24)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !23
  %eq3 = icmp eq i64 %call2, 1, !dbg !23
  %eq.i644 = zext i1 %eq3 to i64, !dbg !23
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !23
  br i1 %cond5, label %then, label %else, !dbg !23

while.end:                                        ; preds = %while.cond
  %content_length69 = load i64, ptr %content_length, align 8, !dbg !25, !tbaa !15
  ret i64 %content_length69, !dbg !25

then:                                             ; preds = %while.body
  ret i64 -1, !dbg !26

else:                                             ; preds = %while.body
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %call6 = call i64 @len(i64 %call), !dbg !27
  %len = alloca i64, align 8, !dbg !27
  store i64 %call6, ptr %len, align 8, !dbg !27
    #dbg_declare(ptr %len, !10, !DIExpression(), !28)
  %le = icmp sle i64 %call6, 1, !dbg !27
  %le.i64 = zext i1 %le to i64, !dbg !27
  %cond7 = trunc i64 %le.i64 to i1, !dbg !27
  br i1 %cond7, label %then8, label %else9, !dbg !27

then8:                                            ; preds = %merge
  store i64 1, ptr %done, align 8, !dbg !29, !tbaa !15
  br label %merge10, !dbg !29

else9:                                            ; preds = %merge
  %ge = icmp sge i64 %call6, 16, !dbg !29
  %ge.i64 = zext i1 %ge to i64, !dbg !29
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !29
  br i1 %cond11, label %then12, label %else13, !dbg !29

merge10:                                          ; preds = %merge14, %then8
  %ifval68 = phi i64 [ 1, %then8 ], [ %ifval67, %merge14 ], !dbg !30
  br label %while.cond, !dbg !30

then12:                                           ; preds = %else9
  %chr = call i64 @byte_at(i64 %call, i64 0), !dbg !29
  %eq15 = icmp eq i64 %chr, 67, !dbg !29
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !29
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !29
  br i1 %cond17, label %then18, label %else19, !dbg !29

else13:                                           ; preds = %else9
  br label %merge14, !dbg !30

merge14:                                          ; preds = %else13, %merge20
  %ifval67 = phi i64 [ %ifval66, %merge20 ], [ 0, %else13 ], !dbg !30
  br label %merge10, !dbg !30

then18:                                           ; preds = %then12
  %chr21 = call i64 @byte_at(i64 %call, i64 8), !dbg !29
  %eq22 = icmp eq i64 %chr21, 76, !dbg !29
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !29
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !29
  br i1 %cond24, label %then25, label %else26, !dbg !29

else19:                                           ; preds = %then12
  br label %merge20, !dbg !30

merge20:                                          ; preds = %else19, %merge27
  %ifval66 = phi i64 [ %ifval65, %merge27 ], [ 0, %else19 ], !dbg !30
  br label %merge14, !dbg !30

then25:                                           ; preds = %then18
  %chr28 = call i64 @byte_at(i64 %call, i64 14), !dbg !29
  %eq29 = icmp eq i64 %chr28, 58, !dbg !29
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !29
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !29
  br i1 %cond31, label %then32, label %else33, !dbg !29

else26:                                           ; preds = %then18
  br label %merge27, !dbg !30

merge27:                                          ; preds = %else26, %merge34
  %ifval65 = phi i64 [ %ifval64, %merge34 ], [ 0, %else26 ], !dbg !30
  br label %merge20, !dbg !30

then32:                                           ; preds = %then25
  %i = alloca i64, align 8, !dbg !31
  store i64 16, ptr %i, align 8, !dbg !31, !tbaa !15
    #dbg_declare(ptr %i, !11, !DIExpression(), !32)
  %num = alloca i64, align 8, !dbg !33
  store i64 0, ptr %num, align 8, !dbg !33, !tbaa !15
    #dbg_declare(ptr %num, !12, !DIExpression(), !34)
  br label %while.cond35, !dbg !35

else33:                                           ; preds = %then25
  br label %merge34, !dbg !30

merge34:                                          ; preds = %else33, %merge62
  %ifval64 = phi i64 [ %num63, %merge62 ], [ 0, %else33 ], !dbg !30
  br label %merge27, !dbg !30

while.cond35:                                     ; preds = %merge47, %then32
  %i38 = load i64, ptr %i, align 8, !dbg !35, !tbaa !15
  %lt = icmp slt i64 %i38, %call6, !dbg !35
  %lt.i64 = zext i1 %lt to i64, !dbg !35
  %cond39 = trunc i64 %lt.i64 to i1, !dbg !35
  br i1 %cond39, label %while.body36, label %while.end37, !dbg !35

while.body36:                                     ; preds = %while.cond35
  %i40 = load i64, ptr %i, align 8, !dbg !36, !tbaa !15
  %chr41 = call i64 @byte_at(i64 %call, i64 %i40), !dbg !36
  %ch = alloca i64, align 8, !dbg !36
  store i64 %chr41, ptr %ch, align 8, !dbg !36
    #dbg_declare(ptr %ch, !13, !DIExpression(), !37)
  %ge42 = icmp sge i64 %chr41, 48, !dbg !36
  %ge.i6443 = zext i1 %ge42 to i64, !dbg !36
  %cond44 = trunc i64 %ge.i6443 to i1, !dbg !36
  br i1 %cond44, label %then45, label %else46, !dbg !36

while.end37:                                      ; preds = %while.cond35
  %num58 = load i64, ptr %num, align 8, !dbg !38, !tbaa !15
  %gt = icmp sgt i64 %num58, 16777216, !dbg !38
  %gt.i64 = zext i1 %gt to i64, !dbg !38
  %cond59 = trunc i64 %gt.i64 to i1, !dbg !38
  br i1 %cond59, label %then60, label %else61, !dbg !38

then45:                                           ; preds = %while.body36
  %le48 = icmp sle i64 %chr41, 57, !dbg !36
  %le.i6449 = zext i1 %le48 to i64, !dbg !36
  %cond50 = trunc i64 %le.i6449 to i1, !dbg !36
  br i1 %cond50, label %then51, label %else52, !dbg !36

else46:                                           ; preds = %while.body36
  br label %merge47, !dbg !39

merge47:                                          ; preds = %else46, %merge53
  %ifval55 = phi i64 [ %ifval, %merge53 ], [ 0, %else46 ], !dbg !39
  %i56 = load i64, ptr %i, align 8, !dbg !38, !tbaa !15
  %add57 = add i64 %i56, 1, !dbg !38
  store i64 %add57, ptr %i, align 8, !dbg !38, !tbaa !15
  br label %while.cond35, !dbg !38

then51:                                           ; preds = %then45
  %num54 = load i64, ptr %num, align 8, !dbg !39, !tbaa !15
  %mul = mul i64 %num54, 10, !dbg !39
  %sub = sub i64 %chr41, 48, !dbg !39
  %add = add i64 %mul, %sub, !dbg !39
  store i64 %add, ptr %num, align 8, !dbg !39, !tbaa !15
  br label %merge53, !dbg !39

else52:                                           ; preds = %then45
  br label %merge53, !dbg !39

merge53:                                          ; preds = %else52, %then51
  %ifval = phi i64 [ %add, %then51 ], [ 0, %else52 ], !dbg !39
  br label %merge47, !dbg !39

then60:                                           ; preds = %while.end37
  ret i64 -1, !dbg !40

else61:                                           ; preds = %while.end37
  br label %merge62, !dbg !40

merge62:                                          ; preds = %else61
  %num63 = load i64, ptr %num, align 8, !dbg !30, !tbaa !15
  store i64 %num63, ptr %content_length, align 8, !dbg !30, !tbaa !15
  br label %merge34, !dbg !30
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @lsp_read_body(i64 %0) !dbg !41 {
entry:
  %length = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %length, align 8, !dbg !25
  %length1 = load i64, ptr %length, align 8, !dbg !25, !tbaa !15
  %le = icmp sle i64 %length1, 0, !dbg !25
  %le.i64 = zext i1 %le to i64, !dbg !25
  %cond = trunc i64 %le.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %length2 = load i64, ptr %length, align 8, !dbg !46, !tbaa !15
  %add = add i64 %length2, 1, !dbg !46
  %call = call i64 @__vela_page_alloc(i64 %add), !dbg !46
  %buf = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %buf, align 8, !dbg !46
    #dbg_declare(ptr %buf, !43, !DIExpression(), !47)
  %eq = icmp eq i64 %call, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond3, label %then4, label %else5, !dbg !46

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !48

else5:                                            ; preds = %merge
  br label %merge6, !dbg !48

merge6:                                           ; preds = %else5
  %length7 = load i64, ptr %length, align 8, !dbg !49, !tbaa !15
  %call8 = call i64 @io_read_exact(i64 0, i64 %call, i64 %length7), !dbg !49
  %n = alloca i64, align 8, !dbg !49
  store i64 %call8, ptr %n, align 8, !dbg !49
    #dbg_declare(ptr %n, !44, !DIExpression(), !50)
  %length9 = load i64, ptr %length, align 8, !dbg !51, !tbaa !15
  %lt = icmp slt i64 %call8, %length9, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond10, label %then11, label %else12, !dbg !51

then11:                                           ; preds = %merge6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !52

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !52

merge13:                                          ; preds = %else12
  %length14 = load i64, ptr %length, align 8, !dbg !52, !tbaa !15
  %add15 = add i64 %call, %length14, !dbg !52
  %mul = mul i64 0, %add15, !dbg !52
  %call16 = call i64 @__vela_raw_cstr(i64 %call), !dbg !53
  ret i64 %call16, !dbg !53
}

define i64 @lsp_write_response(i64 %0) !dbg !54 {
entry:
  %response = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %response, align 8, !dbg !53
  %call = call i64 @fmt_crlf2_str(), !dbg !60
  %crlf2 = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %crlf2, align 8, !dbg !60
    #dbg_declare(ptr %crlf2, !56, !DIExpression(), !61)
  %response1 = load i64, ptr %response, align 8, !dbg !62, !tbaa !15
  %call2 = call i64 @len(i64 %response1), !dbg !62
  %call3 = call i64 @json_format_number(i64 %call2), !dbg !62
  %len_str = alloca i64, align 8, !dbg !62
  store i64 %call3, ptr %len_str, align 8, !dbg !62
    #dbg_declare(ptr %len_str, !57, !DIExpression(), !63)
  %call4 = call i64 @json_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call3), !dbg !64
  %call5 = call i64 @json_cat(i64 %call4, i64 %call), !dbg !64
  %header = alloca i64, align 8, !dbg !64
  store i64 %call5, ptr %header, align 8, !dbg !64
    #dbg_declare(ptr %header, !58, !DIExpression(), !65)
  %response6 = load i64, ptr %response, align 8, !dbg !66, !tbaa !15
  %call7 = call i64 @json_cat(i64 %call5, i64 %response6), !dbg !66
  %full = alloca i64, align 8, !dbg !66
  store i64 %call7, ptr %full, align 8, !dbg !66
    #dbg_declare(ptr %full, !59, !DIExpression(), !67)
  %call8 = call i64 @io_write_stdout(i64 %call7), !dbg !66
  ret i64 %call8, !dbg !66
}

define i64 @lsp_extract_id(i64 %0) !dbg !68 {
entry:
  %body = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %body, align 8, !dbg !66
  %body1 = load i64, ptr %body, align 8, !dbg !71, !tbaa !15
  %call = call i64 @json_object_get(i64 %body1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !71
  %id_raw = alloca i64, align 8, !dbg !71
  store i64 %call, ptr %id_raw, align 8, !dbg !71
    #dbg_declare(ptr %id_raw, !70, !DIExpression(), !72)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !71
  %eq = icmp eq i64 %call2, 1, !dbg !71
  %eq.i64 = zext i1 %eq to i64, !dbg !71
  %cond = trunc i64 %eq.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  ret i64 -1, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %call3 = call i64 @json_parse_number(i64 %call), !dbg !74
  ret i64 %call3, !dbg !74
}

define i64 @lsp_extract_uri(i64 %0) !dbg !75 {
entry:
  %params = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %params, align 8, !dbg !74
  %params1 = load i64, ptr %params, align 8, !dbg !79, !tbaa !15
  %call = call i64 @json_object_get(i64 %params1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !79
  %td = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %td, align 8, !dbg !79
    #dbg_declare(ptr %td, !77, !DIExpression(), !80)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !79
  %eq = icmp eq i64 %call2, 1, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %call3 = call i64 @json_object_get(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !82
  %uri_raw = alloca i64, align 8, !dbg !82
  store i64 %call3, ptr %uri_raw, align 8, !dbg !82
    #dbg_declare(ptr %uri_raw, !78, !DIExpression(), !83)
  %call4 = call i64 @json_parse_string(i64 %call3), !dbg !84
  ret i64 %call4, !dbg !84
}

define i64 @lsp_extract_position(i64 %0) !dbg !85 {
entry:
  %params = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %params, align 8, !dbg !84
  %params1 = load i64, ptr %params, align 8, !dbg !89, !tbaa !15
  %call = call i64 @json_object_get(i64 %params1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !89
  %pos = alloca i64, align 8, !dbg !89
  store i64 %call, ptr %pos, align 8, !dbg !89
    #dbg_declare(ptr %pos, !87, !DIExpression(), !90)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !89
  %eq = icmp eq i64 %call2, 1, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i64 0, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %call3 = call i64 @json_object_get(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !92
  %line_raw = alloca i64, align 8, !dbg !92
  store i64 %call3, ptr %line_raw, align 8, !dbg !92
    #dbg_declare(ptr %line_raw, !88, !DIExpression(), !93)
  %call4 = call i64 @json_parse_number(i64 %call3), !dbg !94
  ret i64 %call4, !dbg !94
}

define internal i64 @lsp_extract_character(i64 %0) !dbg !95 {
entry:
  %params = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %params, align 8, !dbg !94
  %params1 = load i64, ptr %params, align 8, !dbg !99, !tbaa !15
  %call = call i64 @json_object_get(i64 %params1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !99
  %pos = alloca i64, align 8, !dbg !99
  store i64 %call, ptr %pos, align 8, !dbg !99
    #dbg_declare(ptr %pos, !97, !DIExpression(), !100)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !99
  %eq = icmp eq i64 %call2, 1, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  ret i64 0, !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %call3 = call i64 @json_object_get(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !102
  %ch_raw = alloca i64, align 8, !dbg !102
  store i64 %call3, ptr %ch_raw, align 8, !dbg !102
    #dbg_declare(ptr %ch_raw, !98, !DIExpression(), !103)
  %call4 = call i64 @json_parse_number(i64 %call3), !dbg !104
  ret i64 %call4, !dbg !104
}

define internal i64 @lsp_extract_text(i64 %0) !dbg !105 {
entry:
  %params = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %params, align 8, !dbg !104
  %params1 = load i64, ptr %params, align 8, !dbg !109, !tbaa !15
  %call = call i64 @json_object_get(i64 %params1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !109
  %td = alloca i64, align 8, !dbg !109
  store i64 %call, ptr %td, align 8, !dbg !109
    #dbg_declare(ptr %td, !107, !DIExpression(), !110)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !109
  %eq = icmp eq i64 %call2, 1, !dbg !109
  %eq.i64 = zext i1 %eq to i64, !dbg !109
  %cond = trunc i64 %eq.i64 to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %call3 = call i64 @json_object_get(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !112
  %text_raw = alloca i64, align 8, !dbg !112
  store i64 %call3, ptr %text_raw, align 8, !dbg !112
    #dbg_declare(ptr %text_raw, !108, !DIExpression(), !113)
  %call4 = call i64 @json_parse_string(i64 %call3), !dbg !114
  ret i64 %call4, !dbg !114
}

define internal i64 @lsp_extract_version(i64 %0) !dbg !115 {
entry:
  %params = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %params, align 8, !dbg !114
  %params1 = load i64, ptr %params, align 8, !dbg !119, !tbaa !15
  %call = call i64 @json_object_get(i64 %params1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !119
  %td = alloca i64, align 8, !dbg !119
  store i64 %call, ptr %td, align 8, !dbg !119
    #dbg_declare(ptr %td, !117, !DIExpression(), !120)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !119
  %eq = icmp eq i64 %call2, 1, !dbg !119
  %eq.i64 = zext i1 %eq to i64, !dbg !119
  %cond = trunc i64 %eq.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  ret i64 0, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  %call3 = call i64 @json_object_get(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !122
  %ver_raw = alloca i64, align 8, !dbg !122
  store i64 %call3, ptr %ver_raw, align 8, !dbg !122
    #dbg_declare(ptr %ver_raw, !118, !DIExpression(), !123)
  %call4 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !122
  %eq5 = icmp eq i64 %call4, 1, !dbg !122
  %eq.i646 = zext i1 %eq5 to i64, !dbg !122
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !122
  br i1 %cond7, label %then8, label %else9, !dbg !122

then8:                                            ; preds = %merge
  ret i64 0, !dbg !124

else9:                                            ; preds = %merge
  br label %merge10, !dbg !124

merge10:                                          ; preds = %else9
  %call11 = call i64 @json_parse_number(i64 %call3), !dbg !125
  ret i64 %call11, !dbg !125
}

define i64 @lsp_dispatch(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !126 {
entry:
  %state = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %state, align 8, !dbg !125
  %method = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %method, align 8, !dbg !125
  %id = alloca i64, align 8, !dbg !125
  store i64 %2, ptr %id, align 8, !dbg !125
  %body = alloca i64, align 8, !dbg !125
  store i64 %3, ptr %body, align 8, !dbg !125
  %method1 = load i64, ptr %method, align 8, !dbg !125, !tbaa !15
  %call = call i64 @str_eq(i64 %method1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !125
  %eq = icmp eq i64 %call, 1, !dbg !125
  %eq.i64 = zext i1 %eq to i64, !dbg !125
  %cond = trunc i64 %eq.i64 to i1, !dbg !125
  br i1 %cond, label %then, label %else, !dbg !125

then:                                             ; preds = %entry
  %state2 = load i64, ptr %state, align 8, !dbg !159, !tbaa !15
  %call3 = call i64 @handle_initialize(i64 %state2), !dbg !159
  %result = alloca i64, align 8, !dbg !159
  store i64 %call3, ptr %result, align 8, !dbg !159
    #dbg_declare(ptr %result, !128, !DIExpression(), !160)
  %id4 = load i64, ptr %id, align 8, !dbg !161, !tbaa !15
  %call5 = call i64 @format_json_response(i64 %id4, i64 %call3), !dbg !161
  ret i64 %call5, !dbg !161

else:                                             ; preds = %entry
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %method6 = load i64, ptr %method, align 8, !dbg !161, !tbaa !15
  %call7 = call i64 @str_eq(i64 %method6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !161
  %eq8 = icmp eq i64 %call7, 1, !dbg !161
  %eq.i649 = zext i1 %eq8 to i64, !dbg !161
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !161
  br i1 %cond10, label %then11, label %else12, !dbg !161

then11:                                           ; preds = %merge
  %state14 = load i64, ptr %state, align 8, !dbg !162, !tbaa !15
  %call15 = call i64 @handle_shutdown(i64 %state14), !dbg !162
  %result16 = alloca i64, align 8, !dbg !162
  store i64 %call15, ptr %result16, align 8, !dbg !162
    #dbg_declare(ptr %result16, !129, !DIExpression(), !163)
  %id17 = load i64, ptr %id, align 8, !dbg !164, !tbaa !15
  %call18 = call i64 @format_json_response(i64 %id17, i64 %call15), !dbg !164
  ret i64 %call18, !dbg !164

else12:                                           ; preds = %merge
  br label %merge13, !dbg !164

merge13:                                          ; preds = %else12
  %method19 = load i64, ptr %method, align 8, !dbg !164, !tbaa !15
  %call20 = call i64 @str_eq(i64 %method19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !164
  %eq21 = icmp eq i64 %call20, 1, !dbg !164
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !164
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !164
  br i1 %cond23, label %then24, label %else25, !dbg !164

then24:                                           ; preds = %merge13
  %body27 = load i64, ptr %body, align 8, !dbg !165, !tbaa !15
  %call28 = call i64 @json_object_get(i64 %body27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !165
  %params = alloca i64, align 8, !dbg !165
  store i64 %call28, ptr %params, align 8, !dbg !165
    #dbg_declare(ptr %params, !130, !DIExpression(), !166)
  %call29 = call i64 @lsp_extract_uri(i64 %call28), !dbg !167
  %uri = alloca i64, align 8, !dbg !167
  store i64 %call29, ptr %uri, align 8, !dbg !167
    #dbg_declare(ptr %uri, !131, !DIExpression(), !168)
  %call30 = call i64 @lsp_extract_position(i64 %call28), !dbg !169
  %line = alloca i64, align 8, !dbg !169
  store i64 %call30, ptr %line, align 8, !dbg !169
    #dbg_declare(ptr %line, !132, !DIExpression(), !170)
  %call31 = call i64 @lsp_extract_character(i64 %call28), !dbg !171
  %col = alloca i64, align 8, !dbg !171
  store i64 %call31, ptr %col, align 8, !dbg !171
    #dbg_declare(ptr %col, !133, !DIExpression(), !172)
  %state32 = load i64, ptr %state, align 8, !dbg !173, !tbaa !15
  %call33 = call i64 @handle_hover(i64 %state32, i64 %call29, i64 %call30, i64 %call31), !dbg !173
  %result34 = alloca i64, align 8, !dbg !173
  store i64 %call33, ptr %result34, align 8, !dbg !173
    #dbg_declare(ptr %result34, !134, !DIExpression(), !174)
  %call35 = call i64 @str_eq(i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !173
  %eq36 = icmp eq i64 %call35, 1, !dbg !173
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !173
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !173
  br i1 %cond38, label %then39, label %else40, !dbg !173

else25:                                           ; preds = %merge13
  br label %merge26, !dbg !175

merge26:                                          ; preds = %else25
  %method46 = load i64, ptr %method, align 8, !dbg !175, !tbaa !15
  %call47 = call i64 @str_eq(i64 %method46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !175
  %eq48 = icmp eq i64 %call47, 1, !dbg !175
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !175
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !175
  br i1 %cond50, label %then51, label %else52, !dbg !175

then39:                                           ; preds = %then24
  %id42 = load i64, ptr %id, align 8, !dbg !176, !tbaa !15
  %call43 = call i64 @format_json_response(i64 %id42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !176
  ret i64 %call43, !dbg !176

else40:                                           ; preds = %then24
  br label %merge41, !dbg !176

merge41:                                          ; preds = %else40
  %id44 = load i64, ptr %id, align 8, !dbg !175, !tbaa !15
  %call45 = call i64 @format_json_response(i64 %id44, i64 %call33), !dbg !175
  ret i64 %call45, !dbg !175

then51:                                           ; preds = %merge26
  %body54 = load i64, ptr %body, align 8, !dbg !177, !tbaa !15
  %call55 = call i64 @json_object_get(i64 %body54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !177
  %params56 = alloca i64, align 8, !dbg !177
  store i64 %call55, ptr %params56, align 8, !dbg !177
    #dbg_declare(ptr %params56, !135, !DIExpression(), !178)
  %call57 = call i64 @lsp_extract_uri(i64 %call55), !dbg !179
  %uri58 = alloca i64, align 8, !dbg !179
  store i64 %call57, ptr %uri58, align 8, !dbg !179
    #dbg_declare(ptr %uri58, !136, !DIExpression(), !180)
  %call59 = call i64 @lsp_extract_position(i64 %call55), !dbg !181
  %line60 = alloca i64, align 8, !dbg !181
  store i64 %call59, ptr %line60, align 8, !dbg !181
    #dbg_declare(ptr %line60, !137, !DIExpression(), !182)
  %call61 = call i64 @lsp_extract_character(i64 %call55), !dbg !183
  %col62 = alloca i64, align 8, !dbg !183
  store i64 %call61, ptr %col62, align 8, !dbg !183
    #dbg_declare(ptr %col62, !138, !DIExpression(), !184)
  %state63 = load i64, ptr %state, align 8, !dbg !185, !tbaa !15
  %call64 = call i64 @handle_goto_definition(i64 %state63, i64 %call57, i64 %call59, i64 %call61), !dbg !185
  %result65 = alloca i64, align 8, !dbg !185
  store i64 %call64, ptr %result65, align 8, !dbg !185
    #dbg_declare(ptr %result65, !139, !DIExpression(), !186)
  %call66 = call i64 @str_eq(i64 %call64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !185
  %eq67 = icmp eq i64 %call66, 1, !dbg !185
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !185
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !185
  br i1 %cond69, label %then70, label %else71, !dbg !185

else52:                                           ; preds = %merge26
  br label %merge53, !dbg !187

merge53:                                          ; preds = %else52
  %method77 = load i64, ptr %method, align 8, !dbg !187, !tbaa !15
  %call78 = call i64 @str_eq(i64 %method77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !187
  %eq79 = icmp eq i64 %call78, 1, !dbg !187
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !187
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !187
  br i1 %cond81, label %then82, label %else83, !dbg !187

then70:                                           ; preds = %then51
  %id73 = load i64, ptr %id, align 8, !dbg !188, !tbaa !15
  %call74 = call i64 @format_json_response(i64 %id73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !188
  ret i64 %call74, !dbg !188

else71:                                           ; preds = %then51
  br label %merge72, !dbg !188

merge72:                                          ; preds = %else71
  %id75 = load i64, ptr %id, align 8, !dbg !187, !tbaa !15
  %call76 = call i64 @format_json_response(i64 %id75, i64 %call64), !dbg !187
  ret i64 %call76, !dbg !187

then82:                                           ; preds = %merge53
  %body85 = load i64, ptr %body, align 8, !dbg !189, !tbaa !15
  %call86 = call i64 @json_object_get(i64 %body85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !189
  %params87 = alloca i64, align 8, !dbg !189
  store i64 %call86, ptr %params87, align 8, !dbg !189
    #dbg_declare(ptr %params87, !140, !DIExpression(), !190)
  %call88 = call i64 @lsp_extract_uri(i64 %call86), !dbg !191
  %uri89 = alloca i64, align 8, !dbg !191
  store i64 %call88, ptr %uri89, align 8, !dbg !191
    #dbg_declare(ptr %uri89, !141, !DIExpression(), !192)
  %call90 = call i64 @lsp_extract_text(i64 %call86), !dbg !193
  %text = alloca i64, align 8, !dbg !193
  store i64 %call90, ptr %text, align 8, !dbg !193
    #dbg_declare(ptr %text, !142, !DIExpression(), !194)
  %call91 = call i64 @lsp_extract_version(i64 %call86), !dbg !195
  %ver = alloca i64, align 8, !dbg !195
  store i64 %call91, ptr %ver, align 8, !dbg !195
    #dbg_declare(ptr %ver, !143, !DIExpression(), !196)
  %state92 = load i64, ptr %state, align 8, !dbg !195, !tbaa !15
  %call93 = call i64 @handle_did_open(i64 %state92, i64 %call88, i64 %call90, i64 %call91), !dbg !195
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !197

else83:                                           ; preds = %merge53
  br label %merge84, !dbg !197

merge84:                                          ; preds = %else83
  %method94 = load i64, ptr %method, align 8, !dbg !197, !tbaa !15
  %call95 = call i64 @str_eq(i64 %method94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !197
  %eq96 = icmp eq i64 %call95, 1, !dbg !197
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !197
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !197
  br i1 %cond98, label %then99, label %else100, !dbg !197

then99:                                           ; preds = %merge84
  %body102 = load i64, ptr %body, align 8, !dbg !198, !tbaa !15
  %call103 = call i64 @json_object_get(i64 %body102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !198
  %params104 = alloca i64, align 8, !dbg !198
  store i64 %call103, ptr %params104, align 8, !dbg !198
    #dbg_declare(ptr %params104, !144, !DIExpression(), !199)
  %call105 = call i64 @lsp_extract_uri(i64 %call103), !dbg !200
  %uri106 = alloca i64, align 8, !dbg !200
  store i64 %call105, ptr %uri106, align 8, !dbg !200
    #dbg_declare(ptr %uri106, !145, !DIExpression(), !201)
  %call107 = call i64 @lsp_extract_version(i64 %call103), !dbg !202
  %ver108 = alloca i64, align 8, !dbg !202
  store i64 %call107, ptr %ver108, align 8, !dbg !202
    #dbg_declare(ptr %ver108, !146, !DIExpression(), !203)
  %call109 = call i64 @json_object_get(i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !204
  %changes = alloca i64, align 8, !dbg !204
  store i64 %call109, ptr %changes, align 8, !dbg !204
    #dbg_declare(ptr %changes, !147, !DIExpression(), !205)
  %call110 = call i64 @json_array_get(i64 %call109, i64 0), !dbg !206
  %first_change = alloca i64, align 8, !dbg !206
  store i64 %call110, ptr %first_change, align 8, !dbg !206
    #dbg_declare(ptr %first_change, !148, !DIExpression(), !207)
  %call111 = call i64 @json_object_get(i64 %call110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !208
  %text_raw = alloca i64, align 8, !dbg !208
  store i64 %call111, ptr %text_raw, align 8, !dbg !208
    #dbg_declare(ptr %text_raw, !149, !DIExpression(), !209)
  %call112 = call i64 @json_parse_string(i64 %call111), !dbg !210
  %text113 = alloca i64, align 8, !dbg !210
  store i64 %call112, ptr %text113, align 8, !dbg !210
    #dbg_declare(ptr %text113, !150, !DIExpression(), !211)
  %state114 = load i64, ptr %state, align 8, !dbg !210, !tbaa !15
  %call115 = call i64 @handle_did_change(i64 %state114, i64 %call105, i64 %call112, i64 %call107), !dbg !210
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !212

else100:                                          ; preds = %merge84
  br label %merge101, !dbg !212

merge101:                                         ; preds = %else100
  %method116 = load i64, ptr %method, align 8, !dbg !212, !tbaa !15
  %call117 = call i64 @str_eq(i64 %method116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !212
  %eq118 = icmp eq i64 %call117, 1, !dbg !212
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !212
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !212
  br i1 %cond120, label %then121, label %else122, !dbg !212

then121:                                          ; preds = %merge101
  %body124 = load i64, ptr %body, align 8, !dbg !213, !tbaa !15
  %call125 = call i64 @json_object_get(i64 %body124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !213
  %params126 = alloca i64, align 8, !dbg !213
  store i64 %call125, ptr %params126, align 8, !dbg !213
    #dbg_declare(ptr %params126, !151, !DIExpression(), !214)
  %call127 = call i64 @lsp_extract_uri(i64 %call125), !dbg !215
  %uri128 = alloca i64, align 8, !dbg !215
  store i64 %call127, ptr %uri128, align 8, !dbg !215
    #dbg_declare(ptr %uri128, !152, !DIExpression(), !216)
  %state129 = load i64, ptr %state, align 8, !dbg !215, !tbaa !15
  %call130 = call i64 @handle_did_close(i64 %state129, i64 %call127), !dbg !215
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !217

else122:                                          ; preds = %merge101
  br label %merge123, !dbg !217

merge123:                                         ; preds = %else122
  %method131 = load i64, ptr %method, align 8, !dbg !217, !tbaa !15
  %call132 = call i64 @str_eq(i64 %method131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !217
  %eq133 = icmp eq i64 %call132, 1, !dbg !217
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !217
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !217
  br i1 %cond135, label %then136, label %else137, !dbg !217

then136:                                          ; preds = %merge123
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !218

else137:                                          ; preds = %merge123
  br label %merge138, !dbg !218

merge138:                                         ; preds = %else137
  %method139 = load i64, ptr %method, align 8, !dbg !218, !tbaa !15
  %call140 = call i64 @str_eq(i64 %method139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !218
  %eq141 = icmp eq i64 %call140, 1, !dbg !218
  %eq.i64142 = zext i1 %eq141 to i64, !dbg !218
  %cond143 = trunc i64 %eq.i64142 to i1, !dbg !218
  br i1 %cond143, label %then144, label %else145, !dbg !218

then144:                                          ; preds = %merge138
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !219

else145:                                          ; preds = %merge138
  br label %merge146, !dbg !219

merge146:                                         ; preds = %else145
  %id147 = load i64, ptr %id, align 8, !dbg !219, !tbaa !15
  %ge = icmp sge i64 %id147, 0, !dbg !219
  %ge.i64 = zext i1 %ge to i64, !dbg !219
  %cond148 = trunc i64 %ge.i64 to i1, !dbg !219
  br i1 %cond148, label %then149, label %else150, !dbg !219

then149:                                          ; preds = %merge146
  %call152 = call i64 @json_format_number(i64 -32601), !dbg !220
  %call153 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %call152), !dbg !220
  %call154 = call i64 @json_cat(i64 %call153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !220
  %call155 = call i64 @json_format_string(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !220
  %call156 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %call155), !dbg !220
  %call157 = call i64 @json_cat(i64 %call154, i64 %call156), !dbg !220
  %call158 = call i64 @json_cat(i64 %call157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !220
  %method159 = load i64, ptr %method, align 8, !dbg !220, !tbaa !15
  %call160 = call i64 @json_format_string(i64 %method159), !dbg !220
  %call161 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %call160), !dbg !220
  %call162 = call i64 @json_cat(i64 %call158, i64 %call161), !dbg !220
  %err_obj = alloca i64, align 8, !dbg !220
  store i64 %call162, ptr %err_obj, align 8, !dbg !220
    #dbg_declare(ptr %err_obj, !153, !DIExpression(), !221)
  %call163 = call i64 @json_format_object(i64 %call162), !dbg !222
  %err_body = alloca i64, align 8, !dbg !222
  store i64 %call163, ptr %err_body, align 8, !dbg !222
    #dbg_declare(ptr %err_body, !154, !DIExpression(), !223)
  %call164 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 %call163), !dbg !224
  %err_kv = alloca i64, align 8, !dbg !224
  store i64 %call164, ptr %err_kv, align 8, !dbg !224
    #dbg_declare(ptr %err_kv, !155, !DIExpression(), !225)
  %call165 = call i64 @json_format_string(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !226
  %call166 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %call165), !dbg !226
  %rpc_kv = alloca i64, align 8, !dbg !226
  store i64 %call166, ptr %rpc_kv, align 8, !dbg !226
    #dbg_declare(ptr %rpc_kv, !156, !DIExpression(), !227)
  %id167 = load i64, ptr %id, align 8, !dbg !228, !tbaa !15
  %call168 = call i64 @json_format_number(i64 %id167), !dbg !228
  %call169 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %call168), !dbg !228
  %id_kv = alloca i64, align 8, !dbg !228
  store i64 %call169, ptr %id_kv, align 8, !dbg !228
    #dbg_declare(ptr %id_kv, !157, !DIExpression(), !229)
  %call170 = call i64 @json_cat(i64 %call166, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !230
  %call171 = call i64 @json_cat(i64 %call170, i64 %call169), !dbg !230
  %call172 = call i64 @json_cat(i64 %call171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !230
  %call173 = call i64 @json_cat(i64 %call172, i64 %call164), !dbg !230
  %pairs = alloca i64, align 8, !dbg !230
  store i64 %call173, ptr %pairs, align 8, !dbg !230
    #dbg_declare(ptr %pairs, !158, !DIExpression(), !231)
  %call174 = call i64 @json_format_object(i64 %call173), !dbg !232
  ret i64 %call174, !dbg !232

else150:                                          ; preds = %merge146
  br label %merge151, !dbg !232

merge151:                                         ; preds = %else150
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !233
}

declare i64 @json_format_kv(i64, i64)

declare i64 @json_format_string(i64)

declare i64 @json_format_object(i64)

define i64 @run_lsp() !dbg !234 {
entry:
  %state = alloca i64, align 8, !dbg !243
  %call = call i64 @create_lsp_state(), !dbg !243
  store i64 %call, ptr %state, align 8, !dbg !243, !tbaa !15
    #dbg_declare(ptr %state, !236, !DIExpression(), !244)
  br label %while.cond, !dbg !245

while.cond:                                       ; preds = %merge32, %entry
  br i1 true, label %while.body, label %while.end, !dbg !245

while.body:                                       ; preds = %while.cond
  %call1 = call i64 @lsp_read_header(), !dbg !246
  %length = alloca i64, align 8, !dbg !246
  store i64 %call1, ptr %length, align 8, !dbg !246
    #dbg_declare(ptr %length, !237, !DIExpression(), !247)
  %lt = icmp slt i64 %call1, 0, !dbg !246
  %lt.i64 = zext i1 %lt to i64, !dbg !246
  %cond = trunc i64 %lt.i64 to i1, !dbg !246
  br i1 %cond, label %then, label %else, !dbg !246

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !248

then:                                             ; preds = %while.body
  ret i64 0, !dbg !249

else:                                             ; preds = %while.body
  br label %merge, !dbg !249

merge:                                            ; preds = %else
  %call2 = call i64 @lsp_read_body(i64 %call1), !dbg !250
  %body = alloca i64, align 8, !dbg !250
  store i64 %call2, ptr %body, align 8, !dbg !250
    #dbg_declare(ptr %body, !238, !DIExpression(), !251)
  %call3 = call i64 @str_eq(i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !250
  %eq = icmp eq i64 %call3, 1, !dbg !250
  %eq.i64 = zext i1 %eq to i64, !dbg !250
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !250
  br i1 %cond4, label %then5, label %else6, !dbg !250

then5:                                            ; preds = %merge
  ret i64 0, !dbg !252

else6:                                            ; preds = %merge
  br label %merge7, !dbg !252

merge7:                                           ; preds = %else6
  %call8 = call i64 @json_object_get(i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !253
  %method_raw = alloca i64, align 8, !dbg !253
  store i64 %call8, ptr %method_raw, align 8, !dbg !253
    #dbg_declare(ptr %method_raw, !239, !DIExpression(), !254)
  %call9 = call i64 @json_parse_string(i64 %call8), !dbg !255
  %method_str = alloca i64, align 8, !dbg !255
  store i64 %call9, ptr %method_str, align 8, !dbg !255
    #dbg_declare(ptr %method_str, !240, !DIExpression(), !256)
  %call10 = call i64 @lsp_extract_id(i64 %call2), !dbg !257
  %id = alloca i64, align 8, !dbg !257
  store i64 %call10, ptr %id, align 8, !dbg !257
    #dbg_declare(ptr %id, !241, !DIExpression(), !258)
  %state11 = load i64, ptr %state, align 8, !dbg !259, !tbaa !15
  %ref = load ptr, ptr %state, align 8, !dbg !259, !tbaa !260
  %call12 = call i64 @lsp_dispatch(ptr %ref, i64 %call9, i64 %call10, i64 %call2), !dbg !259
  %response = alloca i64, align 8, !dbg !259
  store i64 %call12, ptr %response, align 8, !dbg !259
    #dbg_declare(ptr %response, !242, !DIExpression(), !262)
  %ge = icmp sge i64 %call10, 0, !dbg !259
  %ge.i64 = zext i1 %ge to i64, !dbg !259
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !259
  br i1 %cond13, label %then14, label %else15, !dbg !259

then14:                                           ; preds = %merge7
  %call17 = call i64 @str_eq(i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !259
  %eq18 = icmp eq i64 %call17, 0, !dbg !259
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !259
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !259
  br i1 %cond20, label %then21, label %else22, !dbg !259

else15:                                           ; preds = %merge7
  br label %merge16, !dbg !259

merge16:                                          ; preds = %else15, %merge23
  %ifval25 = phi i64 [ %ifval, %merge23 ], [ 0, %else15 ], !dbg !259
  %call26 = call i64 @str_eq(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !259
  %eq27 = icmp eq i64 %call26, 1, !dbg !259
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !259
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !259
  br i1 %cond29, label %then30, label %else31, !dbg !259

then21:                                           ; preds = %then14
  %call24 = call i64 @lsp_write_response(i64 %call12), !dbg !259
  br label %merge23, !dbg !259

else22:                                           ; preds = %then14
  br label %merge23, !dbg !259

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %call24, %then21 ], [ 0, %else22 ], !dbg !259
  br label %merge16, !dbg !259

then30:                                           ; preds = %merge16
  ret i64 0, !dbg !248

else31:                                           ; preds = %merge16
  br label %merge32, !dbg !248

merge32:                                          ; preds = %else31
  br label %while.cond, !dbg !248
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
!15 = !{!16, !16, i64 0}
!16 = !{!"vela_i64", !17, i64 0}
!17 = !{!"omnipotent_char", !18, i64 0}
!18 = !{!"Vela TBAA"}
!19 = !DILocation(line: 54, scope: !2)
!20 = !DILocation(line: 55, column: 5, scope: !2)
!21 = !DILocation(line: 55, scope: !2)
!22 = !DILocation(line: 56, column: 5, scope: !2)
!23 = !DILocation(line: 57, column: 9, scope: !2)
!24 = !DILocation(line: 57, scope: !2)
!25 = !DILocation(line: 92, column: 5, scope: !2)
!26 = !DILocation(line: 59, column: 13, scope: !2)
!27 = !DILocation(line: 61, column: 9, scope: !2)
!28 = !DILocation(line: 61, scope: !2)
!29 = !DILocation(line: 63, column: 18, scope: !2)
!30 = !DILocation(line: 85, column: 44, scope: !2)
!31 = !DILocation(line: 70, column: 29, scope: !2)
!32 = !DILocation(line: 70, scope: !2)
!33 = !DILocation(line: 71, column: 29, scope: !2)
!34 = !DILocation(line: 71, scope: !2)
!35 = !DILocation(line: 72, column: 29, scope: !2)
!36 = !DILocation(line: 73, column: 33, scope: !2)
!37 = !DILocation(line: 73, scope: !2)
!38 = !DILocation(line: 79, column: 35, scope: !2)
!39 = !DILocation(line: 76, column: 45, scope: !2)
!40 = !DILocation(line: 83, column: 33, scope: !2)
!41 = distinct !DISubprogram(name: "lsp_read_body", linkageName: "lsp_read_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43, !44}
!43 = !DILocalVariable(name: "buf", scope: !41, file: !1, line: 104, type: !7)
!44 = !DILocalVariable(name: "n", scope: !41, file: !1, line: 108, type: !7)
!45 = !DILocation(line: 102, column: 9, scope: !41)
!46 = !DILocation(line: 104, column: 5, scope: !41)
!47 = !DILocation(line: 104, scope: !41)
!48 = !DILocation(line: 106, column: 9, scope: !41)
!49 = !DILocation(line: 108, column: 5, scope: !41)
!50 = !DILocation(line: 108, scope: !41)
!51 = !DILocation(line: 112, column: 21, scope: !41)
!52 = !DILocation(line: 110, column: 9, scope: !41)
!53 = !DILocation(line: 113, column: 5, scope: !41)
!54 = distinct !DISubprogram(name: "lsp_write_response", linkageName: "lsp_write_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57, !58, !59}
!56 = !DILocalVariable(name: "crlf2", scope: !54, file: !1, line: 123, type: !7)
!57 = !DILocalVariable(name: "len_str", scope: !54, file: !1, line: 124, type: !7)
!58 = !DILocalVariable(name: "header", scope: !54, file: !1, line: 125, type: !7)
!59 = !DILocalVariable(name: "full", scope: !54, file: !1, line: 126, type: !7)
!60 = !DILocation(line: 123, column: 5, scope: !54)
!61 = !DILocation(line: 123, scope: !54)
!62 = !DILocation(line: 124, column: 5, scope: !54)
!63 = !DILocation(line: 124, scope: !54)
!64 = !DILocation(line: 125, column: 5, scope: !54)
!65 = !DILocation(line: 125, scope: !54)
!66 = !DILocation(line: 126, column: 5, scope: !54)
!67 = !DILocation(line: 126, scope: !54)
!68 = distinct !DISubprogram(name: "lsp_extract_id", linkageName: "lsp_extract_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70}
!70 = !DILocalVariable(name: "id_raw", scope: !68, file: !1, line: 137, type: !7)
!71 = !DILocation(line: 137, column: 5, scope: !68)
!72 = !DILocation(line: 137, scope: !68)
!73 = !DILocation(line: 139, column: 9, scope: !68)
!74 = !DILocation(line: 141, column: 5, scope: !68)
!75 = distinct !DISubprogram(name: "lsp_extract_uri", linkageName: "lsp_extract_uri", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "td", scope: !75, file: !1, line: 146, type: !7)
!78 = !DILocalVariable(name: "uri_raw", scope: !75, file: !1, line: 150, type: !7)
!79 = !DILocation(line: 146, column: 5, scope: !75)
!80 = !DILocation(line: 146, scope: !75)
!81 = !DILocation(line: 148, column: 9, scope: !75)
!82 = !DILocation(line: 150, column: 5, scope: !75)
!83 = !DILocation(line: 150, scope: !75)
!84 = !DILocation(line: 151, column: 5, scope: !75)
!85 = distinct !DISubprogram(name: "lsp_extract_position", linkageName: "lsp_extract_position", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88}
!87 = !DILocalVariable(name: "pos", scope: !85, file: !1, line: 156, type: !7)
!88 = !DILocalVariable(name: "line_raw", scope: !85, file: !1, line: 160, type: !7)
!89 = !DILocation(line: 156, column: 5, scope: !85)
!90 = !DILocation(line: 156, scope: !85)
!91 = !DILocation(line: 158, column: 9, scope: !85)
!92 = !DILocation(line: 160, column: 5, scope: !85)
!93 = !DILocation(line: 160, scope: !85)
!94 = !DILocation(line: 161, column: 5, scope: !85)
!95 = distinct !DISubprogram(name: "lsp_extract_character", linkageName: "lsp_extract_character", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98}
!97 = !DILocalVariable(name: "pos", scope: !95, file: !1, line: 167, type: !7)
!98 = !DILocalVariable(name: "ch_raw", scope: !95, file: !1, line: 171, type: !7)
!99 = !DILocation(line: 167, column: 5, scope: !95)
!100 = !DILocation(line: 167, scope: !95)
!101 = !DILocation(line: 169, column: 9, scope: !95)
!102 = !DILocation(line: 171, column: 5, scope: !95)
!103 = !DILocation(line: 171, scope: !95)
!104 = !DILocation(line: 172, column: 5, scope: !95)
!105 = distinct !DISubprogram(name: "lsp_extract_text", linkageName: "lsp_extract_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108}
!107 = !DILocalVariable(name: "td", scope: !105, file: !1, line: 176, type: !7)
!108 = !DILocalVariable(name: "text_raw", scope: !105, file: !1, line: 180, type: !7)
!109 = !DILocation(line: 176, column: 5, scope: !105)
!110 = !DILocation(line: 176, scope: !105)
!111 = !DILocation(line: 178, column: 9, scope: !105)
!112 = !DILocation(line: 180, column: 5, scope: !105)
!113 = !DILocation(line: 180, scope: !105)
!114 = !DILocation(line: 181, column: 5, scope: !105)
!115 = distinct !DISubprogram(name: "lsp_extract_version", linkageName: "lsp_extract_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118}
!117 = !DILocalVariable(name: "td", scope: !115, file: !1, line: 185, type: !7)
!118 = !DILocalVariable(name: "ver_raw", scope: !115, file: !1, line: 189, type: !7)
!119 = !DILocation(line: 185, column: 5, scope: !115)
!120 = !DILocation(line: 185, scope: !115)
!121 = !DILocation(line: 187, column: 9, scope: !115)
!122 = !DILocation(line: 189, column: 5, scope: !115)
!123 = !DILocation(line: 189, scope: !115)
!124 = !DILocation(line: 191, column: 9, scope: !115)
!125 = !DILocation(line: 193, column: 5, scope: !115)
!126 = distinct !DISubprogram(name: "lsp_dispatch", linkageName: "lsp_dispatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158}
!128 = !DILocalVariable(name: "result", scope: !126, file: !1, line: 206, type: !7)
!129 = !DILocalVariable(name: "result", scope: !126, file: !1, line: 210, type: !7)
!130 = !DILocalVariable(name: "params", scope: !126, file: !1, line: 214, type: !7)
!131 = !DILocalVariable(name: "uri", scope: !126, file: !1, line: 215, type: !7)
!132 = !DILocalVariable(name: "line", scope: !126, file: !1, line: 216, type: !7)
!133 = !DILocalVariable(name: "col", scope: !126, file: !1, line: 217, type: !7)
!134 = !DILocalVariable(name: "result", scope: !126, file: !1, line: 218, type: !7)
!135 = !DILocalVariable(name: "params", scope: !126, file: !1, line: 225, type: !7)
!136 = !DILocalVariable(name: "uri", scope: !126, file: !1, line: 226, type: !7)
!137 = !DILocalVariable(name: "line", scope: !126, file: !1, line: 227, type: !7)
!138 = !DILocalVariable(name: "col", scope: !126, file: !1, line: 228, type: !7)
!139 = !DILocalVariable(name: "result", scope: !126, file: !1, line: 229, type: !7)
!140 = !DILocalVariable(name: "params", scope: !126, file: !1, line: 238, type: !7)
!141 = !DILocalVariable(name: "uri", scope: !126, file: !1, line: 239, type: !7)
!142 = !DILocalVariable(name: "text", scope: !126, file: !1, line: 240, type: !7)
!143 = !DILocalVariable(name: "ver", scope: !126, file: !1, line: 241, type: !7)
!144 = !DILocalVariable(name: "params", scope: !126, file: !1, line: 246, type: !7)
!145 = !DILocalVariable(name: "uri", scope: !126, file: !1, line: 247, type: !7)
!146 = !DILocalVariable(name: "ver", scope: !126, file: !1, line: 248, type: !7)
!147 = !DILocalVariable(name: "changes", scope: !126, file: !1, line: 250, type: !7)
!148 = !DILocalVariable(name: "first_change", scope: !126, file: !1, line: 251, type: !7)
!149 = !DILocalVariable(name: "text_raw", scope: !126, file: !1, line: 252, type: !7)
!150 = !DILocalVariable(name: "text", scope: !126, file: !1, line: 253, type: !7)
!151 = !DILocalVariable(name: "params", scope: !126, file: !1, line: 258, type: !7)
!152 = !DILocalVariable(name: "uri", scope: !126, file: !1, line: 259, type: !7)
!153 = !DILocalVariable(name: "err_obj", scope: !126, file: !1, line: 273, type: !7)
!154 = !DILocalVariable(name: "err_body", scope: !126, file: !1, line: 277, type: !7)
!155 = !DILocalVariable(name: "err_kv", scope: !126, file: !1, line: 278, type: !7)
!156 = !DILocalVariable(name: "rpc_kv", scope: !126, file: !1, line: 279, type: !7)
!157 = !DILocalVariable(name: "id_kv", scope: !126, file: !1, line: 280, type: !7)
!158 = !DILocalVariable(name: "pairs", scope: !126, file: !1, line: 281, type: !7)
!159 = !DILocation(line: 206, column: 9, scope: !126)
!160 = !DILocation(line: 206, scope: !126)
!161 = !DILocation(line: 207, column: 9, scope: !126)
!162 = !DILocation(line: 210, column: 9, scope: !126)
!163 = !DILocation(line: 210, scope: !126)
!164 = !DILocation(line: 211, column: 9, scope: !126)
!165 = !DILocation(line: 214, column: 9, scope: !126)
!166 = !DILocation(line: 214, scope: !126)
!167 = !DILocation(line: 215, column: 9, scope: !126)
!168 = !DILocation(line: 215, scope: !126)
!169 = !DILocation(line: 216, column: 9, scope: !126)
!170 = !DILocation(line: 216, scope: !126)
!171 = !DILocation(line: 217, column: 9, scope: !126)
!172 = !DILocation(line: 217, scope: !126)
!173 = !DILocation(line: 218, column: 9, scope: !126)
!174 = !DILocation(line: 218, scope: !126)
!175 = !DILocation(line: 222, column: 9, scope: !126)
!176 = !DILocation(line: 220, column: 13, scope: !126)
!177 = !DILocation(line: 225, column: 9, scope: !126)
!178 = !DILocation(line: 225, scope: !126)
!179 = !DILocation(line: 226, column: 9, scope: !126)
!180 = !DILocation(line: 226, scope: !126)
!181 = !DILocation(line: 227, column: 9, scope: !126)
!182 = !DILocation(line: 227, scope: !126)
!183 = !DILocation(line: 228, column: 9, scope: !126)
!184 = !DILocation(line: 228, scope: !126)
!185 = !DILocation(line: 229, column: 9, scope: !126)
!186 = !DILocation(line: 229, scope: !126)
!187 = !DILocation(line: 233, column: 9, scope: !126)
!188 = !DILocation(line: 231, column: 13, scope: !126)
!189 = !DILocation(line: 238, column: 9, scope: !126)
!190 = !DILocation(line: 238, scope: !126)
!191 = !DILocation(line: 239, column: 9, scope: !126)
!192 = !DILocation(line: 239, scope: !126)
!193 = !DILocation(line: 240, column: 9, scope: !126)
!194 = !DILocation(line: 240, scope: !126)
!195 = !DILocation(line: 241, column: 9, scope: !126)
!196 = !DILocation(line: 241, scope: !126)
!197 = !DILocation(line: 243, column: 9, scope: !126)
!198 = !DILocation(line: 246, column: 9, scope: !126)
!199 = !DILocation(line: 246, scope: !126)
!200 = !DILocation(line: 247, column: 9, scope: !126)
!201 = !DILocation(line: 247, scope: !126)
!202 = !DILocation(line: 248, column: 9, scope: !126)
!203 = !DILocation(line: 248, scope: !126)
!204 = !DILocation(line: 250, column: 9, scope: !126)
!205 = !DILocation(line: 250, scope: !126)
!206 = !DILocation(line: 251, column: 9, scope: !126)
!207 = !DILocation(line: 251, scope: !126)
!208 = !DILocation(line: 252, column: 9, scope: !126)
!209 = !DILocation(line: 252, scope: !126)
!210 = !DILocation(line: 253, column: 9, scope: !126)
!211 = !DILocation(line: 253, scope: !126)
!212 = !DILocation(line: 255, column: 9, scope: !126)
!213 = !DILocation(line: 258, column: 9, scope: !126)
!214 = !DILocation(line: 258, scope: !126)
!215 = !DILocation(line: 259, column: 9, scope: !126)
!216 = !DILocation(line: 259, scope: !126)
!217 = !DILocation(line: 261, column: 9, scope: !126)
!218 = !DILocation(line: 264, column: 9, scope: !126)
!219 = !DILocation(line: 267, column: 9, scope: !126)
!220 = !DILocation(line: 273, column: 9, scope: !126)
!221 = !DILocation(line: 273, scope: !126)
!222 = !DILocation(line: 277, column: 9, scope: !126)
!223 = !DILocation(line: 277, scope: !126)
!224 = !DILocation(line: 278, column: 9, scope: !126)
!225 = !DILocation(line: 278, scope: !126)
!226 = !DILocation(line: 279, column: 9, scope: !126)
!227 = !DILocation(line: 279, scope: !126)
!228 = !DILocation(line: 280, column: 9, scope: !126)
!229 = !DILocation(line: 280, scope: !126)
!230 = !DILocation(line: 281, column: 9, scope: !126)
!231 = !DILocation(line: 281, scope: !126)
!232 = !DILocation(line: 282, column: 9, scope: !126)
!233 = !DILocation(line: 284, column: 5, scope: !126)
!234 = distinct !DISubprogram(name: "run_lsp", linkageName: "run_lsp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !235)
!235 = !{!236, !237, !238, !239, !240, !241, !242}
!236 = !DILocalVariable(name: "state", scope: !234, file: !1, line: 295, type: !7)
!237 = !DILocalVariable(name: "length", scope: !234, file: !1, line: 297, type: !7)
!238 = !DILocalVariable(name: "body", scope: !234, file: !1, line: 301, type: !7)
!239 = !DILocalVariable(name: "method_raw", scope: !234, file: !1, line: 306, type: !7)
!240 = !DILocalVariable(name: "method_str", scope: !234, file: !1, line: 307, type: !7)
!241 = !DILocalVariable(name: "id", scope: !234, file: !1, line: 308, type: !7)
!242 = !DILocalVariable(name: "response", scope: !234, file: !1, line: 310, type: !7)
!243 = !DILocation(line: 295, column: 5, scope: !234)
!244 = !DILocation(line: 295, scope: !234)
!245 = !DILocation(line: 296, column: 5, scope: !234)
!246 = !DILocation(line: 297, column: 9, scope: !234)
!247 = !DILocation(line: 297, scope: !234)
!248 = !DILocation(line: 321, column: 13, scope: !234)
!249 = !DILocation(line: 299, column: 13, scope: !234)
!250 = !DILocation(line: 301, column: 9, scope: !234)
!251 = !DILocation(line: 301, scope: !234)
!252 = !DILocation(line: 303, column: 13, scope: !234)
!253 = !DILocation(line: 306, column: 9, scope: !234)
!254 = !DILocation(line: 306, scope: !234)
!255 = !DILocation(line: 307, column: 9, scope: !234)
!256 = !DILocation(line: 307, scope: !234)
!257 = !DILocation(line: 308, column: 9, scope: !234)
!258 = !DILocation(line: 308, scope: !234)
!259 = !DILocation(line: 310, column: 9, scope: !234)
!260 = !{!261, !261, i64 0}
!261 = !{!"vela_ptr", !17, i64 0}
!262 = !DILocation(line: 310, scope: !234)

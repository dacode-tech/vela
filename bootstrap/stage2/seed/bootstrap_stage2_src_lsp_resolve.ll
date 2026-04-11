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
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.64 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"start\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"end\00" }>
@.vstr.71 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.72 = internal constant <{ i64, [1 x i8] }> zeroinitializer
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

declare i32 @__libc_open(ptr, i32, i32)

declare i64 @__libc_read(i32, ptr, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_lseek(i32, i64, i32)

declare ptr @__vela_page_alloc(i64)

declare ptr @__vela_raw_cstr(ptr)

declare i64 @str_eq(ptr, ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @slice(ptr, i64, i64)

declare ptr @json_cat(ptr, ptr)

declare ptr @json_format_string(ptr)

declare ptr @json_format_kv(ptr, ptr)

declare ptr @json_format_number(i64)

declare ptr @scan_and_find(ptr, ptr, ptr)

declare ptr @fmt_newline_str()

define ptr @lsp_read_file(ptr %0) !dbg !2 {
entry:
  %path = alloca ptr, align 8
  store ptr %0, ptr %path, align 8
  %path1 = load ptr, ptr %path, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !12
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !12
  %call = call ptr @__vela_raw_cstr(ptr %a.ptr), !dbg !12
  %r.i64 = ptrtoint ptr %call to i64, !dbg !12
  %cstr = alloca i64, align 8, !dbg !12
  store i64 %r.i64, ptr %cstr, align 8, !dbg !12
    #dbg_declare(ptr %cstr, !6, !DIExpression(), !13)
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !14
  %call3 = call i32 @__libc_open(ptr %a.ptr2, i32 0, i32 0), !dbg !14
  %p.i64 = sext i32 %call3 to i64, !dbg !14
  %fd = alloca i64, align 8, !dbg !14
  store i64 %p.i64, ptr %fd, align 8, !dbg !14
    #dbg_declare(ptr %fd, !8, !DIExpression(), !15)
  %lt = icmp slt i64 %p.i64, 0, !dbg !14
  %lt.i64 = zext i1 %lt to i64, !dbg !14
  %cond = trunc i64 %lt.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.i64 to i32, !dbg !17
  %call4 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !17
  %size = alloca i64, align 8, !dbg !17
  store i64 %call4, ptr %size, align 8, !dbg !17
    #dbg_declare(ptr %size, !9, !DIExpression(), !18)
  %a.i325 = trunc i64 %p.i64 to i32, !dbg !17
  %call6 = call i64 @__libc_lseek(i32 %a.i325, i64 0, i32 0), !dbg !17
  %le = icmp sle i64 %call4, 0, !dbg !17
  %le.i64 = zext i1 %le to i64, !dbg !17
  %cond7 = trunc i64 %le.i64 to i1, !dbg !17
  br i1 %cond7, label %then8, label %else9, !dbg !17

then8:                                            ; preds = %merge
  %a.i3211 = trunc i64 %p.i64 to i32, !dbg !17
  %call12 = call i32 @__libc_close(i32 %a.i3211), !dbg !17
  %p.i6413 = sext i32 %call12 to i64, !dbg !17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !19

else9:                                            ; preds = %merge
  br label %merge10, !dbg !19

merge10:                                          ; preds = %else9
  %add = add i64 %call4, 1, !dbg !20
  %call14 = call ptr @__vela_page_alloc(i64 %add), !dbg !20
  %r.i6415 = ptrtoint ptr %call14 to i64, !dbg !20
  %buf = alloca i64, align 8, !dbg !20
  store i64 %r.i6415, ptr %buf, align 8, !dbg !20
    #dbg_declare(ptr %buf, !10, !DIExpression(), !21)
  %eq = icmp eq i64 %r.i6415, 0, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond16, label %then17, label %else18, !dbg !20

then17:                                           ; preds = %merge10
  %a.i3220 = trunc i64 %p.i64 to i32, !dbg !20
  %call21 = call i32 @__libc_close(i32 %a.i3220), !dbg !20
  %p.i6422 = sext i32 %call21 to i64, !dbg !20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !22

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !22

merge19:                                          ; preds = %else18
  %a.i3223 = trunc i64 %p.i64 to i32, !dbg !23
  %a.ptr24 = inttoptr i64 %r.i6415 to ptr, !dbg !23
  %call25 = call i64 @__libc_read(i32 %a.i3223, ptr %a.ptr24, i64 %call4), !dbg !23
  %bytes_read = alloca i64, align 8, !dbg !23
  store i64 %call25, ptr %bytes_read, align 8, !dbg !23
    #dbg_declare(ptr %bytes_read, !11, !DIExpression(), !24)
  %a.i3226 = trunc i64 %p.i64 to i32, !dbg !23
  %call27 = call i32 @__libc_close(i32 %a.i3226), !dbg !23
  %p.i6428 = sext i32 %call27 to i64, !dbg !23
  %le29 = icmp sle i64 %call25, 0, !dbg !25
  %le.i6430 = zext i1 %le29 to i64, !dbg !25
  %cond31 = trunc i64 %le.i6430 to i1, !dbg !25
  br i1 %cond31, label %then32, label %else33, !dbg !25

then32:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !26

else33:                                           ; preds = %merge19
  br label %merge34, !dbg !26

merge34:                                          ; preds = %else33
  %add35 = add i64 %r.i6415, %call25, !dbg !26
  %mul = mul i64 0, %add35, !dbg !26
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %r.i6415, i64 %call25), !dbg !27
  %ret.ptr = inttoptr i64 %strlit to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27
}

declare ptr @__vela_string_from_ptr_len(ptr, i64)

define i64 @lsp_file_exists(ptr %0) !dbg !28 {
entry:
  %path = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %path, align 8, !dbg !27
  %path1 = load ptr, ptr %path, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !32
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  %call = call ptr @__vela_raw_cstr(ptr %a.ptr), !dbg !32
  %r.i64 = ptrtoint ptr %call to i64, !dbg !32
  %cstr = alloca i64, align 8, !dbg !32
  store i64 %r.i64, ptr %cstr, align 8, !dbg !32
    #dbg_declare(ptr %cstr, !30, !DIExpression(), !33)
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !34
  %call3 = call i32 @__libc_open(ptr %a.ptr2, i32 0, i32 0), !dbg !34
  %p.i64 = sext i32 %call3 to i64, !dbg !34
  %fd = alloca i64, align 8, !dbg !34
  store i64 %p.i64, ptr %fd, align 8, !dbg !34
    #dbg_declare(ptr %fd, !31, !DIExpression(), !35)
  %lt = icmp slt i64 %p.i64, 0, !dbg !34
  %lt.i64 = zext i1 %lt to i64, !dbg !34
  %cond = trunc i64 %lt.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i64 0, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.i64 to i32, !dbg !36
  %call4 = call i32 @__libc_close(i32 %a.i32), !dbg !36
  %p.i645 = sext i32 %call4 to i64, !dbg !36
  ret i64 1, !dbg !37
}

define internal i64 @find_last(ptr %0, ptr %1) !dbg !38 {
entry:
  %text = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %text, align 8, !dbg !37
  %marker = alloca ptr, align 8, !dbg !37
  store ptr %1, ptr %marker, align 8, !dbg !37
  %text1 = load ptr, ptr %text, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %text1 to i64, !dbg !45
  %call = call i64 @len(i64 %v.i64), !dbg !45
  %text_len = alloca i64, align 8, !dbg !45
  store i64 %call, ptr %text_len, align 8, !dbg !45
    #dbg_declare(ptr %text_len, !40, !DIExpression(), !46)
  %marker2 = load ptr, ptr %marker, align 8, !dbg !47
  %v.i643 = ptrtoint ptr %marker2 to i64, !dbg !47
  %call4 = call i64 @len(i64 %v.i643), !dbg !47
  %mark_len = alloca i64, align 8, !dbg !47
  store i64 %call4, ptr %mark_len, align 8, !dbg !47
    #dbg_declare(ptr %mark_len, !41, !DIExpression(), !48)
  %lt = icmp slt i64 %call, %call4, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  ret i64 -1, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !50
  %sub = sub i64 %call, %call4, !dbg !50
  store i64 %sub, ptr %i, align 8, !dbg !50
    #dbg_declare(ptr %i, !42, !DIExpression(), !51)
  br label %while.cond, !dbg !52

while.cond:                                       ; preds = %merge34, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !52
  %ge = icmp sge i64 %i5, 0, !dbg !52
  %ge.i64 = zext i1 %ge to i64, !dbg !52
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !52
  br i1 %cond6, label %while.body, label %while.end, !dbg !52

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !53
  store i64 0, ptr %j, align 8, !dbg !53
    #dbg_declare(ptr %j, !43, !DIExpression(), !54)
  %ok = alloca i64, align 8, !dbg !55
  store i64 1, ptr %ok, align 8, !dbg !55
    #dbg_declare(ptr %ok, !44, !DIExpression(), !56)
  br label %while.cond7, !dbg !57

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !58

while.cond7:                                      ; preds = %merge27, %while.body
  %j10 = load i64, ptr %j, align 8, !dbg !57
  %lt11 = icmp slt i64 %j10, %call4, !dbg !57
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !57
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !57
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !57

while.body8:                                      ; preds = %while.cond7
  %text14 = load ptr, ptr %text, align 8, !dbg !57
  %v.i6415 = ptrtoint ptr %text14 to i64, !dbg !57
  %i16 = load i64, ptr %i, align 8, !dbg !57
  %j17 = load i64, ptr %j, align 8, !dbg !57
  %add = add i64 %i16, %j17, !dbg !57
  %a.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !57
  %call18 = call i64 @byte_at(ptr %a.ptr, i64 %add), !dbg !57
  %marker19 = load ptr, ptr %marker, align 8, !dbg !57
  %v.i6420 = ptrtoint ptr %marker19 to i64, !dbg !57
  %j21 = load i64, ptr %j, align 8, !dbg !57
  %a.ptr22 = inttoptr i64 %v.i6420 to ptr, !dbg !57
  %call23 = call i64 @byte_at(ptr %a.ptr22, i64 %j21), !dbg !57
  %ne = icmp ne i64 %call18, %call23, !dbg !57
  %ne.i64 = zext i1 %ne to i64, !dbg !57
  %cond24 = trunc i64 %ne.i64 to i1, !dbg !57
  br i1 %cond24, label %then25, label %else26, !dbg !57

while.end9:                                       ; preds = %while.cond7
  %ok30 = load i64, ptr %ok, align 8, !dbg !59
  %eq = icmp eq i64 %ok30, 1, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond31 = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond31, label %then32, label %else33, !dbg !59

then25:                                           ; preds = %while.body8
  store i64 0, ptr %ok, align 8, !dbg !60
  store i64 %call4, ptr %j, align 8, !dbg !61
  br label %merge27, !dbg !61

else26:                                           ; preds = %while.body8
  %j28 = load i64, ptr %j, align 8, !dbg !59
  %add29 = add i64 %j28, 1, !dbg !59
  store i64 %add29, ptr %j, align 8, !dbg !59
  br label %merge27, !dbg !59

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %call4, %then25 ], [ %add29, %else26 ], !dbg !59
  br label %while.cond7, !dbg !59

then32:                                           ; preds = %while.end9
  %i35 = load i64, ptr %i, align 8, !dbg !62
  ret i64 %i35, !dbg !62

else33:                                           ; preds = %while.end9
  br label %merge34, !dbg !62

merge34:                                          ; preds = %else33
  %i36 = load i64, ptr %i, align 8, !dbg !63
  %sub37 = sub i64 %i36, 1, !dbg !63
  store i64 %sub37, ptr %i, align 8, !dbg !63
  br label %while.cond, !dbg !63
}

declare i64 @len(ptr)

define ptr @extract_src_root(ptr %0) !dbg !64 {
entry:
  %uri = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %uri, align 8, !dbg !58
  %uri1 = load ptr, ptr %uri, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %uri1 to i64, !dbg !74
  %call = call i64 @len(i64 %v.i64), !dbg !74
  %uri_len = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %uri_len, align 8, !dbg !74
    #dbg_declare(ptr %uri_len, !66, !DIExpression(), !75)
  %lt = icmp slt i64 %call, 12, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %cond = trunc i64 %lt.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %uri2 = load ptr, ptr %uri, align 8, !dbg !77
  %v.i643 = ptrtoint ptr %uri2 to i64, !dbg !77
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !77
  %call4 = call ptr @slice(ptr %a.ptr, i64 7, i64 %call), !dbg !77
  %r.i64 = ptrtoint ptr %call4 to i64, !dbg !77
  %path = alloca i64, align 8, !dbg !77
  store i64 %r.i64, ptr %path, align 8, !dbg !77
    #dbg_declare(ptr %path, !67, !DIExpression(), !78)
  %call5 = call i64 @len(i64 %r.i64), !dbg !79
  %path_len = alloca i64, align 8, !dbg !79
  store i64 %call5, ptr %path_len, align 8, !dbg !79
    #dbg_declare(ptr %path_len, !68, !DIExpression(), !80)
  %lt6 = icmp slt i64 %call5, 5, !dbg !79
  %lt.i647 = zext i1 %lt6 to i64, !dbg !79
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !79
  br i1 %cond8, label %then9, label %else10, !dbg !79

then9:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !81

else10:                                           ; preds = %merge
  br label %merge11, !dbg !81

merge11:                                          ; preds = %else10
  %a.ptr12 = inttoptr i64 %r.i64 to ptr, !dbg !82
  %call13 = call i64 @find_last(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !82
  %src_pos = alloca i64, align 8, !dbg !82
  store i64 %call13, ptr %src_pos, align 8, !dbg !82
    #dbg_declare(ptr %src_pos, !69, !DIExpression(), !83)
  %ge = icmp sge i64 %call13, 0, !dbg !82
  %ge.i64 = zext i1 %ge to i64, !dbg !82
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !82
  br i1 %cond14, label %then15, label %else16, !dbg !82

then15:                                           ; preds = %merge11
  %add = add i64 %call13, 5, !dbg !84
  %a.ptr18 = inttoptr i64 %r.i64 to ptr, !dbg !84
  %call19 = call ptr @slice(ptr %a.ptr18, i64 0, i64 %add), !dbg !84
  %r.i6420 = ptrtoint ptr %call19 to i64, !dbg !84
  %ret.ptr = inttoptr i64 %r.i6420 to ptr, !dbg !84
  ret ptr %ret.ptr, !dbg !84

else16:                                           ; preds = %merge11
  br label %merge17, !dbg !84

merge17:                                          ; preds = %else16
  %a.ptr21 = inttoptr i64 %r.i64 to ptr, !dbg !85
  %call22 = call i64 @find_last(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !85
  %tests_pos = alloca i64, align 8, !dbg !85
  store i64 %call22, ptr %tests_pos, align 8, !dbg !85
    #dbg_declare(ptr %tests_pos, !70, !DIExpression(), !86)
  %ge23 = icmp sge i64 %call22, 0, !dbg !85
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !85
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !85
  br i1 %cond25, label %then26, label %else27, !dbg !85

then26:                                           ; preds = %merge17
  %a.ptr29 = inttoptr i64 %r.i64 to ptr, !dbg !87
  %call30 = call ptr @slice(ptr %a.ptr29, i64 0, i64 %call22), !dbg !87
  %r.i6431 = ptrtoint ptr %call30 to i64, !dbg !87
  %prefix = alloca i64, align 8, !dbg !87
  store i64 %r.i6431, ptr %prefix, align 8, !dbg !87
    #dbg_declare(ptr %prefix, !71, !DIExpression(), !88)
  %concat = call ptr @__vela_string_concat(i64 %r.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !89
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !89
  %ret.ptr32 = inttoptr i64 %concat.i64 to ptr, !dbg !89
  ret ptr %ret.ptr32, !dbg !89

else27:                                           ; preds = %merge17
  br label %merge28, !dbg !89

merge28:                                          ; preds = %else27
  %a.ptr33 = inttoptr i64 %r.i64 to ptr, !dbg !90
  %call34 = call i64 @find_last(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %bridge_pos = alloca i64, align 8, !dbg !90
  store i64 %call34, ptr %bridge_pos, align 8, !dbg !90
    #dbg_declare(ptr %bridge_pos, !72, !DIExpression(), !91)
  %ge35 = icmp sge i64 %call34, 0, !dbg !90
  %ge.i6436 = zext i1 %ge35 to i64, !dbg !90
  %cond37 = trunc i64 %ge.i6436 to i1, !dbg !90
  br i1 %cond37, label %then38, label %else39, !dbg !90

then38:                                           ; preds = %merge28
  %a.ptr41 = inttoptr i64 %r.i64 to ptr, !dbg !92
  %call42 = call ptr @slice(ptr %a.ptr41, i64 0, i64 %call34), !dbg !92
  %r.i6443 = ptrtoint ptr %call42 to i64, !dbg !92
  %prefix44 = alloca i64, align 8, !dbg !92
  store i64 %r.i6443, ptr %prefix44, align 8, !dbg !92
    #dbg_declare(ptr %prefix44, !73, !DIExpression(), !93)
  %concat45 = call ptr @__vela_string_concat(i64 %r.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !94
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !94
  %ret.ptr47 = inttoptr i64 %concat.i6446 to ptr, !dbg !94
  ret ptr %ret.ptr47, !dbg !94

else39:                                           ; preds = %merge28
  br label %merge40, !dbg !94

merge40:                                          ; preds = %else39
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !95
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal i64 @skip_to_use(ptr %0) !dbg !96 {
entry:
  %line = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %line, align 8, !dbg !95
  %line1 = load ptr, ptr %line, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !100
  %call = call i64 @len(i64 %v.i64), !dbg !100
  %len = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %len, align 8, !dbg !100
    #dbg_declare(ptr %len, !98, !DIExpression(), !101)
  %i = alloca i64, align 8, !dbg !102
  store i64 0, ptr %i, align 8, !dbg !102
    #dbg_declare(ptr %i, !99, !DIExpression(), !103)
  br label %while.cond, !dbg !104

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !104
  %lt = icmp slt i64 %i2, %call, !dbg !104
  %lt.i64 = zext i1 %lt to i64, !dbg !104
  %cond = trunc i64 %lt.i64 to i1, !dbg !104
  br i1 %cond, label %while.body, label %while.end, !dbg !104

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !104
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !104
  %i5 = load i64, ptr %i, align 8, !dbg !104
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !104
  %call6 = call i64 @byte_at(ptr %a.ptr, i64 %i5), !dbg !104
  %ne = icmp ne i64 %call6, 32, !dbg !104
  %ne.i64 = zext i1 %ne to i64, !dbg !104
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !104
  br i1 %cond7, label %then, label %else, !dbg !104

while.end:                                        ; preds = %then, %while.cond
  %i9 = load i64, ptr %i, align 8, !dbg !105
  %add10 = add i64 %i9, 4, !dbg !105
  %gt = icmp sgt i64 %add10, %call, !dbg !105
  %gt.i64 = zext i1 %gt to i64, !dbg !105
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !105
  br i1 %cond11, label %then12, label %else13, !dbg !105

then:                                             ; preds = %while.body
  br label %while.end, !dbg !106

else:                                             ; preds = %while.body
  br label %merge, !dbg !106

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !106
  %i8 = load i64, ptr %i, align 8, !dbg !105
  %add = add i64 %i8, 1, !dbg !105
  store i64 %add, ptr %i, align 8, !dbg !105
  br label %while.cond, !dbg !105

post.break:                                       ; No predecessors!
  br label %merge, !dbg !106

then12:                                           ; preds = %while.end
  ret i64 -1, !dbg !107

else13:                                           ; preds = %while.end
  br label %merge14, !dbg !107

merge14:                                          ; preds = %else13
  %line15 = load ptr, ptr %line, align 8, !dbg !107
  %v.i6416 = ptrtoint ptr %line15 to i64, !dbg !107
  %i17 = load i64, ptr %i, align 8, !dbg !107
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !107
  %call19 = call i64 @byte_at(ptr %a.ptr18, i64 %i17), !dbg !107
  %ne20 = icmp ne i64 %call19, 117, !dbg !107
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !107
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !107
  br i1 %cond22, label %then23, label %else24, !dbg !107

then23:                                           ; preds = %merge14
  ret i64 -1, !dbg !108

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !108

merge25:                                          ; preds = %else24
  %line26 = load ptr, ptr %line, align 8, !dbg !108
  %v.i6427 = ptrtoint ptr %line26 to i64, !dbg !108
  %i28 = load i64, ptr %i, align 8, !dbg !108
  %add29 = add i64 %i28, 1, !dbg !108
  %a.ptr30 = inttoptr i64 %v.i6427 to ptr, !dbg !108
  %call31 = call i64 @byte_at(ptr %a.ptr30, i64 %add29), !dbg !108
  %ne32 = icmp ne i64 %call31, 115, !dbg !108
  %ne.i6433 = zext i1 %ne32 to i64, !dbg !108
  %cond34 = trunc i64 %ne.i6433 to i1, !dbg !108
  br i1 %cond34, label %then35, label %else36, !dbg !108

then35:                                           ; preds = %merge25
  ret i64 -1, !dbg !109

else36:                                           ; preds = %merge25
  br label %merge37, !dbg !109

merge37:                                          ; preds = %else36
  %line38 = load ptr, ptr %line, align 8, !dbg !109
  %v.i6439 = ptrtoint ptr %line38 to i64, !dbg !109
  %i40 = load i64, ptr %i, align 8, !dbg !109
  %add41 = add i64 %i40, 2, !dbg !109
  %a.ptr42 = inttoptr i64 %v.i6439 to ptr, !dbg !109
  %call43 = call i64 @byte_at(ptr %a.ptr42, i64 %add41), !dbg !109
  %ne44 = icmp ne i64 %call43, 101, !dbg !109
  %ne.i6445 = zext i1 %ne44 to i64, !dbg !109
  %cond46 = trunc i64 %ne.i6445 to i1, !dbg !109
  br i1 %cond46, label %then47, label %else48, !dbg !109

then47:                                           ; preds = %merge37
  ret i64 -1, !dbg !110

else48:                                           ; preds = %merge37
  br label %merge49, !dbg !110

merge49:                                          ; preds = %else48
  %line50 = load ptr, ptr %line, align 8, !dbg !110
  %v.i6451 = ptrtoint ptr %line50 to i64, !dbg !110
  %i52 = load i64, ptr %i, align 8, !dbg !110
  %add53 = add i64 %i52, 3, !dbg !110
  %a.ptr54 = inttoptr i64 %v.i6451 to ptr, !dbg !110
  %call55 = call i64 @byte_at(ptr %a.ptr54, i64 %add53), !dbg !110
  %ne56 = icmp ne i64 %call55, 32, !dbg !110
  %ne.i6457 = zext i1 %ne56 to i64, !dbg !110
  %cond58 = trunc i64 %ne.i6457 to i1, !dbg !110
  br i1 %cond58, label %then59, label %else60, !dbg !110

then59:                                           ; preds = %merge49
  ret i64 -1, !dbg !111

else60:                                           ; preds = %merge49
  br label %merge61, !dbg !111

merge61:                                          ; preds = %else60
  %i62 = load i64, ptr %i, align 8, !dbg !112
  %add63 = add i64 %i62, 4, !dbg !112
  ret i64 %add63, !dbg !112
}

define i64 @is_use_line(ptr %0) !dbg !113 {
entry:
  %line = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %line, align 8, !dbg !112
  %line1 = load ptr, ptr %line, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !112
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !112
  %call = call i64 @skip_to_use(ptr %a.ptr), !dbg !112
  %ge = icmp sge i64 %call, 0, !dbg !112
  %ge.i64 = zext i1 %ge to i64, !dbg !112
  %cond = trunc i64 %ge.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  ret i64 1, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  ret i64 0, !dbg !115
}

define ptr @extract_use_module(ptr %0) !dbg !116 {
entry:
  %line = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %line, align 8, !dbg !115
  %line1 = load ptr, ptr %line, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !123
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %call = call i64 @skip_to_use(ptr %a.ptr), !dbg !123
  %after_use = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %after_use, align 8, !dbg !123
    #dbg_declare(ptr %after_use, !118, !DIExpression(), !124)
  %lt = icmp slt i64 %call, 0, !dbg !123
  %lt.i64 = zext i1 %lt to i64, !dbg !123
  %cond = trunc i64 %lt.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !126
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !126
  %call4 = call i64 @len(i64 %v.i643), !dbg !126
  %len = alloca i64, align 8, !dbg !126
  store i64 %call4, ptr %len, align 8, !dbg !126
    #dbg_declare(ptr %len, !119, !DIExpression(), !127)
  %i = alloca i64, align 8, !dbg !128
  store i64 %call, ptr %i, align 8, !dbg !128
    #dbg_declare(ptr %i, !120, !DIExpression(), !129)
  %i5 = load i64, ptr %i, align 8, !dbg !130
  %start = alloca i64, align 8, !dbg !130
  store i64 %i5, ptr %start, align 8, !dbg !130
    #dbg_declare(ptr %start, !121, !DIExpression(), !131)
  br label %while.cond, !dbg !132

while.cond:                                       ; preds = %merge24, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !132
  %lt7 = icmp slt i64 %i6, %call4, !dbg !132
  %lt.i648 = zext i1 %lt7 to i64, !dbg !132
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !132
  br i1 %cond9, label %while.body, label %while.end, !dbg !132

while.body:                                       ; preds = %while.cond
  %line10 = load ptr, ptr %line, align 8, !dbg !133
  %v.i6411 = ptrtoint ptr %line10 to i64, !dbg !133
  %i12 = load i64, ptr %i, align 8, !dbg !133
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !133
  %call14 = call i64 @byte_at(ptr %a.ptr13, i64 %i12), !dbg !133
  %c = alloca i64, align 8, !dbg !133
  store i64 %call14, ptr %c, align 8, !dbg !133
    #dbg_declare(ptr %c, !122, !DIExpression(), !134)
  %eq = icmp eq i64 %call14, 32, !dbg !133
  %eq.i64 = zext i1 %eq to i64, !dbg !133
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !133
  br i1 %cond15, label %then16, label %else17, !dbg !133

while.end:                                        ; preds = %then22, %then16, %while.cond
  %i28 = load i64, ptr %i, align 8, !dbg !135
  %eq29 = icmp eq i64 %i28, %i5, !dbg !135
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !135
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !135
  br i1 %cond31, label %then32, label %else33, !dbg !135

then16:                                           ; preds = %while.body
  br label %while.end, !dbg !136

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !136

merge18:                                          ; preds = %else17, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else17 ], !dbg !136
  %eq19 = icmp eq i64 %call14, 123, !dbg !136
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !136
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !136
  br i1 %cond21, label %then22, label %else23, !dbg !136

post.break:                                       ; No predecessors!
  br label %merge18, !dbg !136

then22:                                           ; preds = %merge18
  br label %while.end, !dbg !137

else23:                                           ; preds = %merge18
  br label %merge24, !dbg !137

merge24:                                          ; preds = %else23, %post.break25
  %ifval26 = phi i64 [ 0, %post.break25 ], [ 0, %else23 ], !dbg !137
  %i27 = load i64, ptr %i, align 8, !dbg !135
  %add = add i64 %i27, 1, !dbg !135
  store i64 %add, ptr %i, align 8, !dbg !135
  br label %while.cond, !dbg !135

post.break25:                                     ; No predecessors!
  br label %merge24, !dbg !137

then32:                                           ; preds = %while.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !138

else33:                                           ; preds = %while.end
  br label %merge34, !dbg !138

merge34:                                          ; preds = %else33
  %line35 = load ptr, ptr %line, align 8, !dbg !139
  %v.i6436 = ptrtoint ptr %line35 to i64, !dbg !139
  %i37 = load i64, ptr %i, align 8, !dbg !139
  %a.ptr38 = inttoptr i64 %v.i6436 to ptr, !dbg !139
  %call39 = call ptr @slice(ptr %a.ptr38, i64 %i5, i64 %i37), !dbg !139
  %r.i64 = ptrtoint ptr %call39 to i64, !dbg !139
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !139
  ret ptr %ret.ptr, !dbg !139
}

define i64 @use_has_symbol(ptr %0, ptr %1) !dbg !140 {
entry:
  %line = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %line, align 8, !dbg !139
  %symbol = alloca ptr, align 8, !dbg !139
  store ptr %1, ptr %symbol, align 8, !dbg !139
  %line1 = load ptr, ptr %line, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !148
  %call = call i64 @len(i64 %v.i64), !dbg !148
  %len = alloca i64, align 8, !dbg !148
  store i64 %call, ptr %len, align 8, !dbg !148
    #dbg_declare(ptr %len, !142, !DIExpression(), !149)
  %i = alloca i64, align 8, !dbg !150
  store i64 0, ptr %i, align 8, !dbg !150
    #dbg_declare(ptr %i, !143, !DIExpression(), !151)
  br label %while.cond, !dbg !152

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !152
  %lt = icmp slt i64 %i2, %call, !dbg !152
  %lt.i64 = zext i1 %lt to i64, !dbg !152
  %cond = trunc i64 %lt.i64 to i1, !dbg !152
  br i1 %cond, label %while.body, label %while.end, !dbg !152

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !152
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !152
  %i5 = load i64, ptr %i, align 8, !dbg !152
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !152
  %call6 = call i64 @byte_at(ptr %a.ptr, i64 %i5), !dbg !152
  %eq = icmp eq i64 %call6, 123, !dbg !152
  %eq.i64 = zext i1 %eq to i64, !dbg !152
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !152
  br i1 %cond7, label %then, label %else, !dbg !152

while.end:                                        ; preds = %then, %while.cond
  %i9 = load i64, ptr %i, align 8, !dbg !153
  %ge = icmp sge i64 %i9, %call, !dbg !153
  %ge.i64 = zext i1 %ge to i64, !dbg !153
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !153
  br i1 %cond10, label %then11, label %else12, !dbg !153

then:                                             ; preds = %while.body
  br label %while.end, !dbg !154

else:                                             ; preds = %while.body
  br label %merge, !dbg !154

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !154
  %i8 = load i64, ptr %i, align 8, !dbg !153
  %add = add i64 %i8, 1, !dbg !153
  store i64 %add, ptr %i, align 8, !dbg !153
  br label %while.cond, !dbg !153

post.break:                                       ; No predecessors!
  br label %merge, !dbg !154

then11:                                           ; preds = %while.end
  ret i64 0, !dbg !155

else12:                                           ; preds = %while.end
  br label %merge13, !dbg !155

merge13:                                          ; preds = %else12
  %i14 = load i64, ptr %i, align 8, !dbg !156
  %add15 = add i64 %i14, 1, !dbg !156
  store i64 %add15, ptr %i, align 8, !dbg !156
  br label %while.cond16, !dbg !157

while.cond16:                                     ; preds = %merge125, %then56, %then46, %then37, %merge13
  %i19 = load i64, ptr %i, align 8, !dbg !157
  %lt20 = icmp slt i64 %i19, %call, !dbg !157
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !157
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !157
  br i1 %cond22, label %while.body17, label %while.end18, !dbg !157

while.body17:                                     ; preds = %while.cond16
  %line23 = load ptr, ptr %line, align 8, !dbg !158
  %v.i6424 = ptrtoint ptr %line23 to i64, !dbg !158
  %i25 = load i64, ptr %i, align 8, !dbg !158
  %a.ptr26 = inttoptr i64 %v.i6424 to ptr, !dbg !158
  %call27 = call i64 @byte_at(ptr %a.ptr26, i64 %i25), !dbg !158
  %c = alloca i64, align 8, !dbg !158
  store i64 %call27, ptr %c, align 8, !dbg !158
    #dbg_declare(ptr %c, !144, !DIExpression(), !159)
  %eq28 = icmp eq i64 %call27, 125, !dbg !158
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !158
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !158
  br i1 %cond30, label %then31, label %else32, !dbg !158

while.end18:                                      ; preds = %while.cond16
  ret i64 0, !dbg !160

then31:                                           ; preds = %while.body17
  ret i64 0, !dbg !161

else32:                                           ; preds = %while.body17
  br label %merge33, !dbg !161

merge33:                                          ; preds = %else32
  %eq34 = icmp eq i64 %call27, 32, !dbg !161
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !161
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !161
  br i1 %cond36, label %then37, label %else38, !dbg !161

then37:                                           ; preds = %merge33
  %i40 = load i64, ptr %i, align 8, !dbg !162
  %add41 = add i64 %i40, 1, !dbg !162
  store i64 %add41, ptr %i, align 8, !dbg !162
  br label %while.cond16, !dbg !163

else38:                                           ; preds = %merge33
  br label %merge39, !dbg !163

merge39:                                          ; preds = %else38, %post.cont
  %ifval42 = phi i64 [ 0, %post.cont ], [ 0, %else38 ], !dbg !163
  %eq43 = icmp eq i64 %call27, 44, !dbg !163
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !163
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !163
  br i1 %cond45, label %then46, label %else47, !dbg !163

post.cont:                                        ; No predecessors!
  br label %merge39, !dbg !163

then46:                                           ; preds = %merge39
  %i49 = load i64, ptr %i, align 8, !dbg !164
  %add50 = add i64 %i49, 1, !dbg !164
  store i64 %add50, ptr %i, align 8, !dbg !164
  br label %while.cond16, !dbg !165

else47:                                           ; preds = %merge39
  br label %merge48, !dbg !165

merge48:                                          ; preds = %else47, %post.cont51
  %ifval52 = phi i64 [ 0, %post.cont51 ], [ 0, %else47 ], !dbg !165
  %eq53 = icmp eq i64 %call27, 10, !dbg !165
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !165
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !165
  br i1 %cond55, label %then56, label %else57, !dbg !165

post.cont51:                                      ; No predecessors!
  br label %merge48, !dbg !165

then56:                                           ; preds = %merge48
  %i59 = load i64, ptr %i, align 8, !dbg !166
  %add60 = add i64 %i59, 1, !dbg !166
  store i64 %add60, ptr %i, align 8, !dbg !166
  br label %while.cond16, !dbg !167

else57:                                           ; preds = %merge48
  br label %merge58, !dbg !167

merge58:                                          ; preds = %else57, %post.cont61
  %ifval62 = phi i64 [ 0, %post.cont61 ], [ 0, %else57 ], !dbg !167
  %i63 = load i64, ptr %i, align 8, !dbg !168
  %id_start = alloca i64, align 8, !dbg !168
  store i64 %i63, ptr %id_start, align 8, !dbg !168
    #dbg_declare(ptr %id_start, !145, !DIExpression(), !169)
  br label %while.cond64, !dbg !170

post.cont61:                                      ; No predecessors!
  br label %merge58, !dbg !167

while.cond64:                                     ; preds = %merge105, %merge58
  %i67 = load i64, ptr %i, align 8, !dbg !170
  %lt68 = icmp slt i64 %i67, %call, !dbg !170
  %lt.i6469 = zext i1 %lt68 to i64, !dbg !170
  %cond70 = trunc i64 %lt.i6469 to i1, !dbg !170
  br i1 %cond70, label %while.body65, label %while.end66, !dbg !170

while.body65:                                     ; preds = %while.cond64
  %line71 = load ptr, ptr %line, align 8, !dbg !171
  %v.i6472 = ptrtoint ptr %line71 to i64, !dbg !171
  %i73 = load i64, ptr %i, align 8, !dbg !171
  %a.ptr74 = inttoptr i64 %v.i6472 to ptr, !dbg !171
  %call75 = call i64 @byte_at(ptr %a.ptr74, i64 %i73), !dbg !171
  %ic = alloca i64, align 8, !dbg !171
  store i64 %call75, ptr %ic, align 8, !dbg !171
    #dbg_declare(ptr %ic, !146, !DIExpression(), !172)
  %eq76 = icmp eq i64 %call75, 32, !dbg !171
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !171
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !171
  br i1 %cond78, label %then79, label %else80, !dbg !171

while.end66:                                      ; preds = %then103, %then95, %then87, %then79, %while.cond64
  %line110 = load ptr, ptr %line, align 8, !dbg !173
  %v.i64111 = ptrtoint ptr %line110 to i64, !dbg !173
  %i112 = load i64, ptr %i, align 8, !dbg !173
  %a.ptr113 = inttoptr i64 %v.i64111 to ptr, !dbg !173
  %call114 = call ptr @slice(ptr %a.ptr113, i64 %i63, i64 %i112), !dbg !173
  %r.i64 = ptrtoint ptr %call114 to i64, !dbg !173
  %id = alloca i64, align 8, !dbg !173
  store i64 %r.i64, ptr %id, align 8, !dbg !173
    #dbg_declare(ptr %id, !147, !DIExpression(), !174)
  %symbol115 = load ptr, ptr %symbol, align 8, !dbg !173
  %v.i64116 = ptrtoint ptr %symbol115 to i64, !dbg !173
  %a.ptr117 = inttoptr i64 %r.i64 to ptr, !dbg !173
  %a.ptr118 = inttoptr i64 %v.i64116 to ptr, !dbg !173
  %call119 = call i64 @str_eq(ptr %a.ptr117, ptr %a.ptr118), !dbg !173
  %eq120 = icmp eq i64 %call119, 1, !dbg !173
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !173
  %cond122 = trunc i64 %eq.i64121 to i1, !dbg !173
  br i1 %cond122, label %then123, label %else124, !dbg !173

then79:                                           ; preds = %while.body65
  br label %while.end66, !dbg !175

else80:                                           ; preds = %while.body65
  br label %merge81, !dbg !175

merge81:                                          ; preds = %else80, %post.break82
  %ifval83 = phi i64 [ 0, %post.break82 ], [ 0, %else80 ], !dbg !175
  %eq84 = icmp eq i64 %call75, 44, !dbg !175
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !175
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !175
  br i1 %cond86, label %then87, label %else88, !dbg !175

post.break82:                                     ; No predecessors!
  br label %merge81, !dbg !175

then87:                                           ; preds = %merge81
  br label %while.end66, !dbg !176

else88:                                           ; preds = %merge81
  br label %merge89, !dbg !176

merge89:                                          ; preds = %else88, %post.break90
  %ifval91 = phi i64 [ 0, %post.break90 ], [ 0, %else88 ], !dbg !176
  %eq92 = icmp eq i64 %call75, 125, !dbg !176
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !176
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !176
  br i1 %cond94, label %then95, label %else96, !dbg !176

post.break90:                                     ; No predecessors!
  br label %merge89, !dbg !176

then95:                                           ; preds = %merge89
  br label %while.end66, !dbg !177

else96:                                           ; preds = %merge89
  br label %merge97, !dbg !177

merge97:                                          ; preds = %else96, %post.break98
  %ifval99 = phi i64 [ 0, %post.break98 ], [ 0, %else96 ], !dbg !177
  %eq100 = icmp eq i64 %call75, 10, !dbg !177
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !177
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !177
  br i1 %cond102, label %then103, label %else104, !dbg !177

post.break98:                                     ; No predecessors!
  br label %merge97, !dbg !177

then103:                                          ; preds = %merge97
  br label %while.end66, !dbg !178

else104:                                          ; preds = %merge97
  br label %merge105, !dbg !178

merge105:                                         ; preds = %else104, %post.break106
  %ifval107 = phi i64 [ 0, %post.break106 ], [ 0, %else104 ], !dbg !178
  %i108 = load i64, ptr %i, align 8, !dbg !179
  %add109 = add i64 %i108, 1, !dbg !179
  store i64 %add109, ptr %i, align 8, !dbg !179
  br label %while.cond64, !dbg !179

post.break106:                                    ; No predecessors!
  br label %merge105, !dbg !178

then123:                                          ; preds = %while.end66
  ret i64 1, !dbg !180

else124:                                          ; preds = %while.end66
  br label %merge125, !dbg !180

merge125:                                         ; preds = %else124
  br label %while.cond16, !dbg !180
}

define internal i64 @has_close_brace(ptr %0) !dbg !181 {
entry:
  %s = alloca ptr, align 8, !dbg !160
  store ptr %0, ptr %s, align 8, !dbg !160
  %s1 = load ptr, ptr %s, align 8, !dbg !185
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !185
  %call = call i64 @len(i64 %v.i64), !dbg !185
  %slen = alloca i64, align 8, !dbg !185
  store i64 %call, ptr %slen, align 8, !dbg !185
    #dbg_declare(ptr %slen, !183, !DIExpression(), !186)
  %i = alloca i64, align 8, !dbg !187
  store i64 0, ptr %i, align 8, !dbg !187
    #dbg_declare(ptr %i, !184, !DIExpression(), !188)
  br label %while.cond, !dbg !189

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !189
  %lt = icmp slt i64 %i2, %call, !dbg !189
  %lt.i64 = zext i1 %lt to i64, !dbg !189
  %cond = trunc i64 %lt.i64 to i1, !dbg !189
  br i1 %cond, label %while.body, label %while.end, !dbg !189

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !189
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !189
  %i5 = load i64, ptr %i, align 8, !dbg !189
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !189
  %call6 = call i64 @byte_at(ptr %a.ptr, i64 %i5), !dbg !189
  %eq = icmp eq i64 %call6, 125, !dbg !189
  %eq.i64 = zext i1 %eq to i64, !dbg !189
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !189
  br i1 %cond7, label %then, label %else, !dbg !189

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !190

then:                                             ; preds = %while.body
  ret i64 1, !dbg !191

else:                                             ; preds = %while.body
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !192
  %add = add i64 %i8, 1, !dbg !192
  store i64 %add, ptr %i, align 8, !dbg !192
  br label %while.cond, !dbg !192
}

define internal i64 @find_close_brace(ptr %0, i64 %1, i64 %2) !dbg !193 {
entry:
  %content = alloca ptr, align 8, !dbg !190
  store ptr %0, ptr %content, align 8, !dbg !190
  %from = alloca i64, align 8, !dbg !190
  store i64 %1, ptr %from, align 8, !dbg !190
  %total = alloca i64, align 8, !dbg !190
  store i64 %2, ptr %total, align 8, !dbg !190
  %i = alloca i64, align 8, !dbg !196
  %from1 = load i64, ptr %from, align 8, !dbg !196
  store i64 %from1, ptr %i, align 8, !dbg !196
    #dbg_declare(ptr %i, !195, !DIExpression(), !197)
  br label %while.cond, !dbg !198

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !198
  %total3 = load i64, ptr %total, align 8, !dbg !198
  %lt = icmp slt i64 %i2, %total3, !dbg !198
  %lt.i64 = zext i1 %lt to i64, !dbg !198
  %cond = trunc i64 %lt.i64 to i1, !dbg !198
  br i1 %cond, label %while.body, label %while.end, !dbg !198

while.body:                                       ; preds = %while.cond
  %content4 = load ptr, ptr %content, align 8, !dbg !198
  %v.i64 = ptrtoint ptr %content4 to i64, !dbg !198
  %i5 = load i64, ptr %i, align 8, !dbg !198
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !198
  %call = call i64 @byte_at(ptr %a.ptr, i64 %i5), !dbg !198
  %eq = icmp eq i64 %call, 125, !dbg !198
  %eq.i64 = zext i1 %eq to i64, !dbg !198
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !198
  br i1 %cond6, label %then, label %else, !dbg !198

while.end:                                        ; preds = %while.cond
  %total9 = load i64, ptr %total, align 8, !dbg !199
  ret i64 %total9, !dbg !199

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !200
  ret i64 %i7, !dbg !200

else:                                             ; preds = %while.body
  br label %merge, !dbg !200

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !201
  %add = add i64 %i8, 1, !dbg !201
  store i64 %add, ptr %i, align 8, !dbg !201
  br label %while.cond, !dbg !201
}

define internal ptr @collect_use_block(ptr %0, i64 %1, i64 %2) !dbg !202 {
entry:
  %content = alloca ptr, align 8, !dbg !199
  store ptr %0, ptr %content, align 8, !dbg !199
  %start = alloca i64, align 8, !dbg !199
  store i64 %1, ptr %start, align 8, !dbg !199
  %total = alloca i64, align 8, !dbg !199
  store i64 %2, ptr %total, align 8, !dbg !199
  %content1 = load ptr, ptr %content, align 8, !dbg !205
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !205
  %start2 = load i64, ptr %start, align 8, !dbg !205
  %total3 = load i64, ptr %total, align 8, !dbg !205
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !205
  %call = call i64 @find_close_brace(ptr %a.ptr, i64 %start2, i64 %total3), !dbg !205
  %end = alloca i64, align 8, !dbg !205
  store i64 %call, ptr %end, align 8, !dbg !205
    #dbg_declare(ptr %end, !204, !DIExpression(), !206)
  %total4 = load i64, ptr %total, align 8, !dbg !205
  %ge = icmp sge i64 %call, %total4, !dbg !205
  %ge.i64 = zext i1 %ge to i64, !dbg !205
  %cond = trunc i64 %ge.i64 to i1, !dbg !205
  br i1 %cond, label %then, label %else, !dbg !205

then:                                             ; preds = %entry
  %content5 = load ptr, ptr %content, align 8, !dbg !207
  %v.i646 = ptrtoint ptr %content5 to i64, !dbg !207
  %start7 = load i64, ptr %start, align 8, !dbg !207
  %total8 = load i64, ptr %total, align 8, !dbg !207
  %a.ptr9 = inttoptr i64 %v.i646 to ptr, !dbg !207
  %call10 = call ptr @slice(ptr %a.ptr9, i64 %start7, i64 %total8), !dbg !207
  %r.i64 = ptrtoint ptr %call10 to i64, !dbg !207
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !207
  ret ptr %ret.ptr, !dbg !207

else:                                             ; preds = %entry
  br label %merge, !dbg !207

merge:                                            ; preds = %else
  %content11 = load ptr, ptr %content, align 8, !dbg !208
  %v.i6412 = ptrtoint ptr %content11 to i64, !dbg !208
  %start13 = load i64, ptr %start, align 8, !dbg !208
  %add = add i64 %call, 1, !dbg !208
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !208
  %call15 = call ptr @slice(ptr %a.ptr14, i64 %start13, i64 %add), !dbg !208
  %r.i6416 = ptrtoint ptr %call15 to i64, !dbg !208
  %ret.ptr17 = inttoptr i64 %r.i6416 to ptr, !dbg !208
  ret ptr %ret.ptr17, !dbg !208
}

define ptr @find_import_module(ptr %0, ptr %1) !dbg !209 {
entry:
  %content = alloca ptr, align 8, !dbg !208
  store ptr %0, ptr %content, align 8, !dbg !208
  %symbol = alloca ptr, align 8, !dbg !208
  store ptr %1, ptr %symbol, align 8, !dbg !208
  %content1 = load ptr, ptr %content, align 8, !dbg !219
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !219
  %call = call i64 @len(i64 %v.i64), !dbg !219
  %total = alloca i64, align 8, !dbg !219
  store i64 %call, ptr %total, align 8, !dbg !219
    #dbg_declare(ptr %total, !211, !DIExpression(), !220)
  %pos = alloca i64, align 8, !dbg !221
  store i64 0, ptr %pos, align 8, !dbg !221
    #dbg_declare(ptr %pos, !212, !DIExpression(), !222)
  %line_start = alloca i64, align 8, !dbg !223
  store i64 0, ptr %line_start, align 8, !dbg !223
    #dbg_declare(ptr %line_start, !213, !DIExpression(), !224)
  br label %while.cond, !dbg !225

while.cond:                                       ; preds = %merge39, %then28, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !225
  %le = icmp sle i64 %pos2, %call, !dbg !225
  %le.i64 = zext i1 %le to i64, !dbg !225
  %cond = trunc i64 %le.i64 to i1, !dbg !225
  br i1 %cond, label %while.body, label %while.end, !dbg !225

while.body:                                       ; preds = %while.cond
  %pos3 = load i64, ptr %pos, align 8, !dbg !226
  %eq = icmp eq i64 %pos3, %call, !dbg !226
  %eq.i64 = zext i1 %eq to i64, !dbg !226
  %at_end = alloca i64, align 8, !dbg !226
  store i64 %eq.i64, ptr %at_end, align 8, !dbg !226
    #dbg_declare(ptr %at_end, !214, !DIExpression(), !227)
  %is_newline = alloca i64, align 8, !dbg !228
  store i64 0, ptr %is_newline, align 8, !dbg !228
    #dbg_declare(ptr %is_newline, !215, !DIExpression(), !229)
  %eq4 = icmp eq i64 %eq.i64, 0, !dbg !228
  %eq.i645 = zext i1 %eq4 to i64, !dbg !228
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !228
  br i1 %cond6, label %then, label %else, !dbg !228

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !230

then:                                             ; preds = %while.body
  %content7 = load ptr, ptr %content, align 8, !dbg !228
  %v.i648 = ptrtoint ptr %content7 to i64, !dbg !228
  %pos9 = load i64, ptr %pos, align 8, !dbg !228
  %a.ptr = inttoptr i64 %v.i648 to ptr, !dbg !228
  %call10 = call i64 @byte_at(ptr %a.ptr, i64 %pos9), !dbg !228
  %eq11 = icmp eq i64 %call10, 10, !dbg !228
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !228
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !228
  br i1 %cond13, label %then14, label %else15, !dbg !228

else:                                             ; preds = %while.body
  br label %merge, !dbg !231

merge:                                            ; preds = %else, %merge16
  %ifval17 = phi i64 [ %ifval, %merge16 ], [ 0, %else ], !dbg !231
  %eq18 = icmp eq i64 %eq.i64, 0, !dbg !231
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !231
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !231
  br i1 %cond20, label %then21, label %else22, !dbg !231

then14:                                           ; preds = %then
  store i64 1, ptr %is_newline, align 8, !dbg !231
  br label %merge16, !dbg !231

else15:                                           ; preds = %then
  br label %merge16, !dbg !231

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ 1, %then14 ], [ 0, %else15 ], !dbg !231
  br label %merge, !dbg !231

then21:                                           ; preds = %merge
  %is_newline24 = load i64, ptr %is_newline, align 8, !dbg !231
  %eq25 = icmp eq i64 %is_newline24, 0, !dbg !231
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !231
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !231
  br i1 %cond27, label %then28, label %else29, !dbg !231

else22:                                           ; preds = %merge
  br label %merge23, !dbg !232

merge23:                                          ; preds = %else22, %merge30
  %ifval33 = phi i64 [ %ifval32, %merge30 ], [ 0, %else22 ], !dbg !232
  %pos34 = load i64, ptr %pos, align 8, !dbg !232
  %line_start35 = load i64, ptr %line_start, align 8, !dbg !232
  %gt = icmp sgt i64 %pos34, %line_start35, !dbg !232
  %gt.i64 = zext i1 %gt to i64, !dbg !232
  %cond36 = trunc i64 %gt.i64 to i1, !dbg !232
  br i1 %cond36, label %then37, label %else38, !dbg !232

then28:                                           ; preds = %then21
  %pos31 = load i64, ptr %pos, align 8, !dbg !233
  %add = add i64 %pos31, 1, !dbg !233
  store i64 %add, ptr %pos, align 8, !dbg !233
  br label %while.cond, !dbg !232

else29:                                           ; preds = %then21
  br label %merge30, !dbg !232

merge30:                                          ; preds = %else29, %post.cont
  %ifval32 = phi i64 [ 0, %post.cont ], [ 0, %else29 ], !dbg !232
  br label %merge23, !dbg !232

post.cont:                                        ; No predecessors!
  br label %merge30, !dbg !232

then37:                                           ; preds = %merge23
  %content40 = load ptr, ptr %content, align 8, !dbg !234
  %v.i6441 = ptrtoint ptr %content40 to i64, !dbg !234
  %line_start42 = load i64, ptr %line_start, align 8, !dbg !234
  %pos43 = load i64, ptr %pos, align 8, !dbg !234
  %a.ptr44 = inttoptr i64 %v.i6441 to ptr, !dbg !234
  %call45 = call ptr @slice(ptr %a.ptr44, i64 %line_start42, i64 %pos43), !dbg !234
  %r.i64 = ptrtoint ptr %call45 to i64, !dbg !234
  %line = alloca i64, align 8, !dbg !234
  store i64 %r.i64, ptr %line, align 8, !dbg !234
    #dbg_declare(ptr %line, !216, !DIExpression(), !235)
  %a.ptr46 = inttoptr i64 %r.i64 to ptr, !dbg !234
  %call47 = call i64 @is_use_line(ptr %a.ptr46), !dbg !234
  %eq48 = icmp eq i64 %call47, 1, !dbg !234
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !234
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !234
  br i1 %cond50, label %then51, label %else52, !dbg !234

else38:                                           ; preds = %merge23
  br label %merge39, !dbg !236

merge39:                                          ; preds = %else38, %merge53
  %ifval113 = phi i64 [ %ifval112, %merge53 ], [ 0, %else38 ], !dbg !236
  %pos114 = load i64, ptr %pos, align 8, !dbg !237
  %add115 = add i64 %pos114, 1, !dbg !237
  store i64 %add115, ptr %pos, align 8, !dbg !237
  %pos116 = load i64, ptr %pos, align 8, !dbg !238
  store i64 %pos116, ptr %line_start, align 8, !dbg !238
  br label %while.cond, !dbg !238

then51:                                           ; preds = %then37
  %a.ptr54 = inttoptr i64 %r.i64 to ptr, !dbg !234
  %call55 = call i64 @has_close_brace(ptr %a.ptr54), !dbg !234
  %eq56 = icmp eq i64 %call55, 1, !dbg !234
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !234
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !234
  br i1 %cond58, label %then59, label %else60, !dbg !234

else52:                                           ; preds = %then37
  br label %merge53, !dbg !236

merge53:                                          ; preds = %else52, %merge61
  %ifval112 = phi i64 [ %ifval111, %merge61 ], [ 0, %else52 ], !dbg !236
  br label %merge39, !dbg !236

then59:                                           ; preds = %then51
  %symbol62 = load ptr, ptr %symbol, align 8, !dbg !234
  %v.i6463 = ptrtoint ptr %symbol62 to i64, !dbg !234
  %a.ptr64 = inttoptr i64 %r.i64 to ptr, !dbg !234
  %a.ptr65 = inttoptr i64 %v.i6463 to ptr, !dbg !234
  %call66 = call i64 @use_has_symbol(ptr %a.ptr64, ptr %a.ptr65), !dbg !234
  %eq67 = icmp eq i64 %call66, 1, !dbg !234
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !234
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !234
  br i1 %cond69, label %then70, label %else71, !dbg !234

else60:                                           ; preds = %then51
  %content76 = load ptr, ptr %content, align 8, !dbg !239
  %v.i6477 = ptrtoint ptr %content76 to i64, !dbg !239
  %line_start78 = load i64, ptr %line_start, align 8, !dbg !239
  %a.ptr79 = inttoptr i64 %v.i6477 to ptr, !dbg !239
  %call80 = call ptr @collect_use_block(ptr %a.ptr79, i64 %line_start78, i64 %call), !dbg !239
  %r.i6481 = ptrtoint ptr %call80 to i64, !dbg !239
  %block = alloca i64, align 8, !dbg !239
  store i64 %r.i6481, ptr %block, align 8, !dbg !239
    #dbg_declare(ptr %block, !217, !DIExpression(), !240)
  %symbol82 = load ptr, ptr %symbol, align 8, !dbg !239
  %v.i6483 = ptrtoint ptr %symbol82 to i64, !dbg !239
  %a.ptr84 = inttoptr i64 %r.i6481 to ptr, !dbg !239
  %a.ptr85 = inttoptr i64 %v.i6483 to ptr, !dbg !239
  %call86 = call i64 @use_has_symbol(ptr %a.ptr84, ptr %a.ptr85), !dbg !239
  %eq87 = icmp eq i64 %call86, 1, !dbg !239
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !239
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !239
  br i1 %cond89, label %then90, label %else91, !dbg !239

merge61:                                          ; preds = %merge108, %merge72
  %ifval111 = phi i64 [ 0, %merge72 ], [ %ifval110, %merge108 ], !dbg !236
  br label %merge53, !dbg !236

then70:                                           ; preds = %then59
  %a.ptr73 = inttoptr i64 %r.i64 to ptr, !dbg !241
  %call74 = call ptr @extract_use_module(ptr %a.ptr73), !dbg !241
  %r.i6475 = ptrtoint ptr %call74 to i64, !dbg !241
  %ret.ptr = inttoptr i64 %r.i6475 to ptr, !dbg !241
  ret ptr %ret.ptr, !dbg !241

else71:                                           ; preds = %then59
  br label %merge72, !dbg !241

merge72:                                          ; preds = %else71
  br label %merge61, !dbg !241

then90:                                           ; preds = %else60
  %a.ptr93 = inttoptr i64 %r.i64 to ptr, !dbg !242
  %call94 = call ptr @extract_use_module(ptr %a.ptr93), !dbg !242
  %r.i6495 = ptrtoint ptr %call94 to i64, !dbg !242
  %ret.ptr96 = inttoptr i64 %r.i6495 to ptr, !dbg !242
  ret ptr %ret.ptr96, !dbg !242

else91:                                           ; preds = %else60
  br label %merge92, !dbg !242

merge92:                                          ; preds = %else91
  %content97 = load ptr, ptr %content, align 8, !dbg !243
  %v.i6498 = ptrtoint ptr %content97 to i64, !dbg !243
  %line_start99 = load i64, ptr %line_start, align 8, !dbg !243
  %a.ptr100 = inttoptr i64 %v.i6498 to ptr, !dbg !243
  %call101 = call i64 @find_close_brace(ptr %a.ptr100, i64 %line_start99, i64 %call), !dbg !243
  %close_pos = alloca i64, align 8, !dbg !243
  store i64 %call101, ptr %close_pos, align 8, !dbg !243
    #dbg_declare(ptr %close_pos, !218, !DIExpression(), !244)
  %pos102 = load i64, ptr %pos, align 8, !dbg !243
  %gt103 = icmp sgt i64 %call101, %pos102, !dbg !243
  %gt.i64104 = zext i1 %gt103 to i64, !dbg !243
  %cond105 = trunc i64 %gt.i64104 to i1, !dbg !243
  br i1 %cond105, label %then106, label %else107, !dbg !243

then106:                                          ; preds = %merge92
  store i64 %call101, ptr %pos, align 8, !dbg !245
  %add109 = add i64 %call101, 1, !dbg !236
  store i64 %add109, ptr %line_start, align 8, !dbg !236
  br label %merge108, !dbg !236

else107:                                          ; preds = %merge92
  br label %merge108, !dbg !236

merge108:                                         ; preds = %else107, %then106
  %ifval110 = phi i64 [ %add109, %then106 ], [ 0, %else107 ], !dbg !236
  br label %merge61, !dbg !236
}

define ptr @resolve_module_path(ptr %0, ptr %1) !dbg !246 {
entry:
  %src_root = alloca ptr, align 8, !dbg !230
  store ptr %0, ptr %src_root, align 8, !dbg !230
  %module_path = alloca ptr, align 8, !dbg !230
  store ptr %1, ptr %module_path, align 8, !dbg !230
  %module_path1 = load ptr, ptr %module_path, align 8, !dbg !253
  %v.i64 = ptrtoint ptr %module_path1 to i64, !dbg !253
  %call = call i64 @len(i64 %v.i64), !dbg !253
  %mlen = alloca i64, align 8, !dbg !253
  store i64 %call, ptr %mlen, align 8, !dbg !253
    #dbg_declare(ptr %mlen, !248, !DIExpression(), !254)
  %eq = icmp eq i64 %call, 0, !dbg !253
  %eq.i64 = zext i1 %eq to i64, !dbg !253
  %cond = trunc i64 %eq.i64 to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !255

else:                                             ; preds = %entry
  br label %merge, !dbg !255

merge:                                            ; preds = %else
  %dot_pos = alloca i64, align 8, !dbg !256
  store i64 -1, ptr %dot_pos, align 8, !dbg !256
    #dbg_declare(ptr %dot_pos, !249, !DIExpression(), !257)
  %i = alloca i64, align 8, !dbg !258
  store i64 0, ptr %i, align 8, !dbg !258
    #dbg_declare(ptr %i, !250, !DIExpression(), !259)
  br label %while.cond, !dbg !260

while.cond:                                       ; preds = %merge13, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !260
  %lt = icmp slt i64 %i2, %call, !dbg !260
  %lt.i64 = zext i1 %lt to i64, !dbg !260
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !260
  br i1 %cond3, label %while.body, label %while.end, !dbg !260

while.body:                                       ; preds = %while.cond
  %module_path4 = load ptr, ptr %module_path, align 8, !dbg !260
  %v.i645 = ptrtoint ptr %module_path4 to i64, !dbg !260
  %i6 = load i64, ptr %i, align 8, !dbg !260
  %a.ptr = inttoptr i64 %v.i645 to ptr, !dbg !260
  %call7 = call i64 @byte_at(ptr %a.ptr, i64 %i6), !dbg !260
  %eq8 = icmp eq i64 %call7, 46, !dbg !260
  %eq.i649 = zext i1 %eq8 to i64, !dbg !260
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !260
  br i1 %cond10, label %then11, label %else12, !dbg !260

while.end:                                        ; preds = %then11, %while.cond
  %dot_pos16 = load i64, ptr %dot_pos, align 8, !dbg !261
  %lt17 = icmp slt i64 %dot_pos16, 0, !dbg !261
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !261
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !261
  br i1 %cond19, label %then20, label %else21, !dbg !261

then11:                                           ; preds = %while.body
  %i14 = load i64, ptr %i, align 8, !dbg !262
  store i64 %i14, ptr %dot_pos, align 8, !dbg !262
  br label %while.end, !dbg !263

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !263

merge13:                                          ; preds = %else12, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else12 ], !dbg !263
  %i15 = load i64, ptr %i, align 8, !dbg !261
  %add = add i64 %i15, 1, !dbg !261
  store i64 %add, ptr %i, align 8, !dbg !261
  br label %while.cond, !dbg !261

post.break:                                       ; No predecessors!
  br label %merge13, !dbg !263

then20:                                           ; preds = %while.end
  %src_root23 = load ptr, ptr %src_root, align 8, !dbg !264
  %module_path24 = load ptr, ptr %module_path, align 8, !dbg !264
  %concat = call ptr @__vela_string_concat(ptr %src_root23, ptr %module_path24), !dbg !264
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !264
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !264
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !264
  %module_path27 = load ptr, ptr %module_path, align 8, !dbg !264
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6426, ptr %module_path27), !dbg !264
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !264
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !264
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !264
  %ret.ptr = inttoptr i64 %concat.i6431 to ptr, !dbg !264
  ret ptr %ret.ptr, !dbg !264

else21:                                           ; preds = %while.end
  br label %merge22, !dbg !264

merge22:                                          ; preds = %else21
  %module_path32 = load ptr, ptr %module_path, align 8, !dbg !265
  %v.i6433 = ptrtoint ptr %module_path32 to i64, !dbg !265
  %dot_pos34 = load i64, ptr %dot_pos, align 8, !dbg !265
  %a.ptr35 = inttoptr i64 %v.i6433 to ptr, !dbg !265
  %call36 = call ptr @slice(ptr %a.ptr35, i64 0, i64 %dot_pos34), !dbg !265
  %r.i64 = ptrtoint ptr %call36 to i64, !dbg !265
  %dir = alloca i64, align 8, !dbg !265
  store i64 %r.i64, ptr %dir, align 8, !dbg !265
    #dbg_declare(ptr %dir, !251, !DIExpression(), !266)
  %module_path37 = load ptr, ptr %module_path, align 8, !dbg !267
  %v.i6438 = ptrtoint ptr %module_path37 to i64, !dbg !267
  %dot_pos39 = load i64, ptr %dot_pos, align 8, !dbg !267
  %add40 = add i64 %dot_pos39, 1, !dbg !267
  %a.ptr41 = inttoptr i64 %v.i6438 to ptr, !dbg !267
  %call42 = call ptr @slice(ptr %a.ptr41, i64 %add40, i64 %call), !dbg !267
  %r.i6443 = ptrtoint ptr %call42 to i64, !dbg !267
  %file = alloca i64, align 8, !dbg !267
  store i64 %r.i6443, ptr %file, align 8, !dbg !267
    #dbg_declare(ptr %file, !252, !DIExpression(), !268)
  %src_root44 = load ptr, ptr %src_root, align 8, !dbg !269
  %concat45 = call ptr @__vela_string_concat(ptr %src_root44, i64 %r.i64), !dbg !269
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !269
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !269
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !269
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 %r.i6443), !dbg !269
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !269
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !269
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !269
  %ret.ptr53 = inttoptr i64 %concat.i6452 to ptr, !dbg !269
  ret ptr %ret.ptr53, !dbg !269
}

define internal ptr @try_find_in_dirs(ptr %0, ptr %1) !dbg !270 {
entry:
  %src_root = alloca ptr, align 8, !dbg !269
  store ptr %0, ptr %src_root, align 8, !dbg !269
  %name = alloca ptr, align 8, !dbg !269
  store ptr %1, ptr %name, align 8, !dbg !269
  %path = alloca ptr, align 8, !dbg !273
  %src_root1 = load ptr, ptr %src_root, align 8, !dbg !273
  %concat = call ptr @__vela_string_concat(ptr %src_root1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !273
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !273
  %name2 = load ptr, ptr %name, align 8, !dbg !273
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %name2), !dbg !273
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !273
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !273
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !273
  store i64 %concat.i646, ptr %path, align 8, !dbg !273
    #dbg_declare(ptr %path, !272, !DIExpression(), !274)
  %path7 = load ptr, ptr %path, align 8, !dbg !273
  %v.i64 = ptrtoint ptr %path7 to i64, !dbg !273
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !273
  %call = call i64 @lsp_file_exists(ptr %a.ptr), !dbg !273
  %eq = icmp eq i64 %call, 1, !dbg !273
  %eq.i64 = zext i1 %eq to i64, !dbg !273
  %cond = trunc i64 %eq.i64 to i1, !dbg !273
  br i1 %cond, label %then, label %else, !dbg !273

then:                                             ; preds = %entry
  %path8 = load ptr, ptr %path, align 8, !dbg !275
  %v.i649 = ptrtoint ptr %path8 to i64, !dbg !275
  %ret.ptr = inttoptr i64 %v.i649 to ptr, !dbg !275
  ret ptr %ret.ptr, !dbg !275

else:                                             ; preds = %entry
  br label %merge, !dbg !275

merge:                                            ; preds = %else
  %src_root10 = load ptr, ptr %src_root, align 8, !dbg !276
  %concat11 = call ptr @__vela_string_concat(ptr %src_root10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !276
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !276
  %name13 = load ptr, ptr %name, align 8, !dbg !276
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6412, ptr %name13), !dbg !276
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !276
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !276
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !276
  store i64 %concat.i6417, ptr %path, align 8, !dbg !276
  %path18 = load ptr, ptr %path, align 8, !dbg !276
  %v.i6419 = ptrtoint ptr %path18 to i64, !dbg !276
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !276
  %call21 = call i64 @lsp_file_exists(ptr %a.ptr20), !dbg !276
  %eq22 = icmp eq i64 %call21, 1, !dbg !276
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !276
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !276
  br i1 %cond24, label %then25, label %else26, !dbg !276

then25:                                           ; preds = %merge
  %path28 = load ptr, ptr %path, align 8, !dbg !277
  %v.i6429 = ptrtoint ptr %path28 to i64, !dbg !277
  %ret.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !277
  ret ptr %ret.ptr30, !dbg !277

else26:                                           ; preds = %merge
  br label %merge27, !dbg !277

merge27:                                          ; preds = %else26
  %src_root31 = load ptr, ptr %src_root, align 8, !dbg !278
  %concat32 = call ptr @__vela_string_concat(ptr %src_root31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !278
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !278
  %name34 = load ptr, ptr %name, align 8, !dbg !278
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6433, ptr %name34), !dbg !278
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !278
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !278
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !278
  store i64 %concat.i6438, ptr %path, align 8, !dbg !278
  %path39 = load ptr, ptr %path, align 8, !dbg !278
  %v.i6440 = ptrtoint ptr %path39 to i64, !dbg !278
  %a.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !278
  %call42 = call i64 @lsp_file_exists(ptr %a.ptr41), !dbg !278
  %eq43 = icmp eq i64 %call42, 1, !dbg !278
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !278
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !278
  br i1 %cond45, label %then46, label %else47, !dbg !278

then46:                                           ; preds = %merge27
  %path49 = load ptr, ptr %path, align 8, !dbg !279
  %v.i6450 = ptrtoint ptr %path49 to i64, !dbg !279
  %ret.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !279
  ret ptr %ret.ptr51, !dbg !279

else47:                                           ; preds = %merge27
  br label %merge48, !dbg !279

merge48:                                          ; preds = %else47
  %src_root52 = load ptr, ptr %src_root, align 8, !dbg !280
  %concat53 = call ptr @__vela_string_concat(ptr %src_root52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !280
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !280
  %name55 = load ptr, ptr %name, align 8, !dbg !280
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6454, ptr %name55), !dbg !280
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !280
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !280
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !280
  store i64 %concat.i6459, ptr %path, align 8, !dbg !280
  %path60 = load ptr, ptr %path, align 8, !dbg !280
  %v.i6461 = ptrtoint ptr %path60 to i64, !dbg !280
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !280
  %call63 = call i64 @lsp_file_exists(ptr %a.ptr62), !dbg !280
  %eq64 = icmp eq i64 %call63, 1, !dbg !280
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !280
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !280
  br i1 %cond66, label %then67, label %else68, !dbg !280

then67:                                           ; preds = %merge48
  %path70 = load ptr, ptr %path, align 8, !dbg !281
  %v.i6471 = ptrtoint ptr %path70 to i64, !dbg !281
  %ret.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !281
  ret ptr %ret.ptr72, !dbg !281

else68:                                           ; preds = %merge48
  br label %merge69, !dbg !281

merge69:                                          ; preds = %else68
  %src_root73 = load ptr, ptr %src_root, align 8, !dbg !282
  %concat74 = call ptr @__vela_string_concat(ptr %src_root73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !282
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !282
  %name76 = load ptr, ptr %name, align 8, !dbg !282
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6475, ptr %name76), !dbg !282
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !282
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i6478, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !282
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !282
  store i64 %concat.i6480, ptr %path, align 8, !dbg !282
  %path81 = load ptr, ptr %path, align 8, !dbg !282
  %v.i6482 = ptrtoint ptr %path81 to i64, !dbg !282
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !282
  %call84 = call i64 @lsp_file_exists(ptr %a.ptr83), !dbg !282
  %eq85 = icmp eq i64 %call84, 1, !dbg !282
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !282
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !282
  br i1 %cond87, label %then88, label %else89, !dbg !282

then88:                                           ; preds = %merge69
  %path91 = load ptr, ptr %path, align 8, !dbg !283
  %v.i6492 = ptrtoint ptr %path91 to i64, !dbg !283
  %ret.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !283
  ret ptr %ret.ptr93, !dbg !283

else89:                                           ; preds = %merge69
  br label %merge90, !dbg !283

merge90:                                          ; preds = %else89
  %src_root94 = load ptr, ptr %src_root, align 8, !dbg !284
  %concat95 = call ptr @__vela_string_concat(ptr %src_root94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !284
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !284
  %name97 = load ptr, ptr %name, align 8, !dbg !284
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6496, ptr %name97), !dbg !284
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !284
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !284
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !284
  store i64 %concat.i64101, ptr %path, align 8, !dbg !284
  %path102 = load ptr, ptr %path, align 8, !dbg !284
  %v.i64103 = ptrtoint ptr %path102 to i64, !dbg !284
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !284
  %call105 = call i64 @lsp_file_exists(ptr %a.ptr104), !dbg !284
  %eq106 = icmp eq i64 %call105, 1, !dbg !284
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !284
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !284
  br i1 %cond108, label %then109, label %else110, !dbg !284

then109:                                          ; preds = %merge90
  %path112 = load ptr, ptr %path, align 8, !dbg !285
  %v.i64113 = ptrtoint ptr %path112 to i64, !dbg !285
  %ret.ptr114 = inttoptr i64 %v.i64113 to ptr, !dbg !285
  ret ptr %ret.ptr114, !dbg !285

else110:                                          ; preds = %merge90
  br label %merge111, !dbg !285

merge111:                                         ; preds = %else110
  %src_root115 = load ptr, ptr %src_root, align 8, !dbg !286
  %concat116 = call ptr @__vela_string_concat(ptr %src_root115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !286
  %concat.i64117 = ptrtoint ptr %concat116 to i64, !dbg !286
  %name118 = load ptr, ptr %name, align 8, !dbg !286
  %concat119 = call ptr @__vela_string_concat(i64 %concat.i64117, ptr %name118), !dbg !286
  %concat.i64120 = ptrtoint ptr %concat119 to i64, !dbg !286
  %concat121 = call ptr @__vela_string_concat(i64 %concat.i64120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !286
  %concat.i64122 = ptrtoint ptr %concat121 to i64, !dbg !286
  store i64 %concat.i64122, ptr %path, align 8, !dbg !286
  %path123 = load ptr, ptr %path, align 8, !dbg !286
  %v.i64124 = ptrtoint ptr %path123 to i64, !dbg !286
  %a.ptr125 = inttoptr i64 %v.i64124 to ptr, !dbg !286
  %call126 = call i64 @lsp_file_exists(ptr %a.ptr125), !dbg !286
  %eq127 = icmp eq i64 %call126, 1, !dbg !286
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !286
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !286
  br i1 %cond129, label %then130, label %else131, !dbg !286

then130:                                          ; preds = %merge111
  %path133 = load ptr, ptr %path, align 8, !dbg !287
  %v.i64134 = ptrtoint ptr %path133 to i64, !dbg !287
  %ret.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !287
  ret ptr %ret.ptr135, !dbg !287

else131:                                          ; preds = %merge111
  br label %merge132, !dbg !287

merge132:                                         ; preds = %else131
  %src_root136 = load ptr, ptr %src_root, align 8, !dbg !288
  %concat137 = call ptr @__vela_string_concat(ptr %src_root136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !288
  %concat.i64138 = ptrtoint ptr %concat137 to i64, !dbg !288
  %name139 = load ptr, ptr %name, align 8, !dbg !288
  %concat140 = call ptr @__vela_string_concat(i64 %concat.i64138, ptr %name139), !dbg !288
  %concat.i64141 = ptrtoint ptr %concat140 to i64, !dbg !288
  %concat142 = call ptr @__vela_string_concat(i64 %concat.i64141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !288
  %concat.i64143 = ptrtoint ptr %concat142 to i64, !dbg !288
  store i64 %concat.i64143, ptr %path, align 8, !dbg !288
  %path144 = load ptr, ptr %path, align 8, !dbg !288
  %v.i64145 = ptrtoint ptr %path144 to i64, !dbg !288
  %a.ptr146 = inttoptr i64 %v.i64145 to ptr, !dbg !288
  %call147 = call i64 @lsp_file_exists(ptr %a.ptr146), !dbg !288
  %eq148 = icmp eq i64 %call147, 1, !dbg !288
  %eq.i64149 = zext i1 %eq148 to i64, !dbg !288
  %cond150 = trunc i64 %eq.i64149 to i1, !dbg !288
  br i1 %cond150, label %then151, label %else152, !dbg !288

then151:                                          ; preds = %merge132
  %path154 = load ptr, ptr %path, align 8, !dbg !289
  %v.i64155 = ptrtoint ptr %path154 to i64, !dbg !289
  %ret.ptr156 = inttoptr i64 %v.i64155 to ptr, !dbg !289
  ret ptr %ret.ptr156, !dbg !289

else152:                                          ; preds = %merge132
  br label %merge153, !dbg !289

merge153:                                         ; preds = %else152
  %src_root157 = load ptr, ptr %src_root, align 8, !dbg !290
  %concat158 = call ptr @__vela_string_concat(ptr %src_root157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !290
  %concat.i64159 = ptrtoint ptr %concat158 to i64, !dbg !290
  %name160 = load ptr, ptr %name, align 8, !dbg !290
  %concat161 = call ptr @__vela_string_concat(i64 %concat.i64159, ptr %name160), !dbg !290
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !290
  %concat163 = call ptr @__vela_string_concat(i64 %concat.i64162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !290
  %concat.i64164 = ptrtoint ptr %concat163 to i64, !dbg !290
  store i64 %concat.i64164, ptr %path, align 8, !dbg !290
  %path165 = load ptr, ptr %path, align 8, !dbg !290
  %v.i64166 = ptrtoint ptr %path165 to i64, !dbg !290
  %a.ptr167 = inttoptr i64 %v.i64166 to ptr, !dbg !290
  %call168 = call i64 @lsp_file_exists(ptr %a.ptr167), !dbg !290
  %eq169 = icmp eq i64 %call168, 1, !dbg !290
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !290
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !290
  br i1 %cond171, label %then172, label %else173, !dbg !290

then172:                                          ; preds = %merge153
  %path175 = load ptr, ptr %path, align 8, !dbg !291
  %v.i64176 = ptrtoint ptr %path175 to i64, !dbg !291
  %ret.ptr177 = inttoptr i64 %v.i64176 to ptr, !dbg !291
  ret ptr %ret.ptr177, !dbg !291

else173:                                          ; preds = %merge153
  br label %merge174, !dbg !291

merge174:                                         ; preds = %else173
  %src_root178 = load ptr, ptr %src_root, align 8, !dbg !292
  %concat179 = call ptr @__vela_string_concat(ptr %src_root178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !292
  %concat.i64180 = ptrtoint ptr %concat179 to i64, !dbg !292
  %name181 = load ptr, ptr %name, align 8, !dbg !292
  %concat182 = call ptr @__vela_string_concat(i64 %concat.i64180, ptr %name181), !dbg !292
  %concat.i64183 = ptrtoint ptr %concat182 to i64, !dbg !292
  %concat184 = call ptr @__vela_string_concat(i64 %concat.i64183, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !292
  %concat.i64185 = ptrtoint ptr %concat184 to i64, !dbg !292
  store i64 %concat.i64185, ptr %path, align 8, !dbg !292
  %path186 = load ptr, ptr %path, align 8, !dbg !292
  %v.i64187 = ptrtoint ptr %path186 to i64, !dbg !292
  %a.ptr188 = inttoptr i64 %v.i64187 to ptr, !dbg !292
  %call189 = call i64 @lsp_file_exists(ptr %a.ptr188), !dbg !292
  %eq190 = icmp eq i64 %call189, 1, !dbg !292
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !292
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !292
  br i1 %cond192, label %then193, label %else194, !dbg !292

then193:                                          ; preds = %merge174
  %path196 = load ptr, ptr %path, align 8, !dbg !293
  %v.i64197 = ptrtoint ptr %path196 to i64, !dbg !293
  %ret.ptr198 = inttoptr i64 %v.i64197 to ptr, !dbg !293
  ret ptr %ret.ptr198, !dbg !293

else194:                                          ; preds = %merge174
  br label %merge195, !dbg !293

merge195:                                         ; preds = %else194
  %src_root199 = load ptr, ptr %src_root, align 8, !dbg !294
  %concat200 = call ptr @__vela_string_concat(ptr %src_root199, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !294
  %concat.i64201 = ptrtoint ptr %concat200 to i64, !dbg !294
  %name202 = load ptr, ptr %name, align 8, !dbg !294
  %concat203 = call ptr @__vela_string_concat(i64 %concat.i64201, ptr %name202), !dbg !294
  %concat.i64204 = ptrtoint ptr %concat203 to i64, !dbg !294
  %concat205 = call ptr @__vela_string_concat(i64 %concat.i64204, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !294
  %concat.i64206 = ptrtoint ptr %concat205 to i64, !dbg !294
  store i64 %concat.i64206, ptr %path, align 8, !dbg !294
  %path207 = load ptr, ptr %path, align 8, !dbg !294
  %v.i64208 = ptrtoint ptr %path207 to i64, !dbg !294
  %a.ptr209 = inttoptr i64 %v.i64208 to ptr, !dbg !294
  %call210 = call i64 @lsp_file_exists(ptr %a.ptr209), !dbg !294
  %eq211 = icmp eq i64 %call210, 1, !dbg !294
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !294
  %cond213 = trunc i64 %eq.i64212 to i1, !dbg !294
  br i1 %cond213, label %then214, label %else215, !dbg !294

then214:                                          ; preds = %merge195
  %path217 = load ptr, ptr %path, align 8, !dbg !295
  %v.i64218 = ptrtoint ptr %path217 to i64, !dbg !295
  %ret.ptr219 = inttoptr i64 %v.i64218 to ptr, !dbg !295
  ret ptr %ret.ptr219, !dbg !295

else215:                                          ; preds = %merge195
  br label %merge216, !dbg !295

merge216:                                         ; preds = %else215
  %src_root220 = load ptr, ptr %src_root, align 8, !dbg !296
  %concat221 = call ptr @__vela_string_concat(ptr %src_root220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !296
  %concat.i64222 = ptrtoint ptr %concat221 to i64, !dbg !296
  %name223 = load ptr, ptr %name, align 8, !dbg !296
  %concat224 = call ptr @__vela_string_concat(i64 %concat.i64222, ptr %name223), !dbg !296
  %concat.i64225 = ptrtoint ptr %concat224 to i64, !dbg !296
  %concat226 = call ptr @__vela_string_concat(i64 %concat.i64225, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !296
  %concat.i64227 = ptrtoint ptr %concat226 to i64, !dbg !296
  store i64 %concat.i64227, ptr %path, align 8, !dbg !296
  %path228 = load ptr, ptr %path, align 8, !dbg !296
  %v.i64229 = ptrtoint ptr %path228 to i64, !dbg !296
  %a.ptr230 = inttoptr i64 %v.i64229 to ptr, !dbg !296
  %call231 = call i64 @lsp_file_exists(ptr %a.ptr230), !dbg !296
  %eq232 = icmp eq i64 %call231, 1, !dbg !296
  %eq.i64233 = zext i1 %eq232 to i64, !dbg !296
  %cond234 = trunc i64 %eq.i64233 to i1, !dbg !296
  br i1 %cond234, label %then235, label %else236, !dbg !296

then235:                                          ; preds = %merge216
  %path238 = load ptr, ptr %path, align 8, !dbg !297
  %v.i64239 = ptrtoint ptr %path238 to i64, !dbg !297
  %ret.ptr240 = inttoptr i64 %v.i64239 to ptr, !dbg !297
  ret ptr %ret.ptr240, !dbg !297

else236:                                          ; preds = %merge216
  br label %merge237, !dbg !297

merge237:                                         ; preds = %else236
  %src_root241 = load ptr, ptr %src_root, align 8, !dbg !298
  %concat242 = call ptr @__vela_string_concat(ptr %src_root241, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !298
  %concat.i64243 = ptrtoint ptr %concat242 to i64, !dbg !298
  %name244 = load ptr, ptr %name, align 8, !dbg !298
  %concat245 = call ptr @__vela_string_concat(i64 %concat.i64243, ptr %name244), !dbg !298
  %concat.i64246 = ptrtoint ptr %concat245 to i64, !dbg !298
  %concat247 = call ptr @__vela_string_concat(i64 %concat.i64246, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !298
  %concat.i64248 = ptrtoint ptr %concat247 to i64, !dbg !298
  store i64 %concat.i64248, ptr %path, align 8, !dbg !298
  %path249 = load ptr, ptr %path, align 8, !dbg !298
  %v.i64250 = ptrtoint ptr %path249 to i64, !dbg !298
  %a.ptr251 = inttoptr i64 %v.i64250 to ptr, !dbg !298
  %call252 = call i64 @lsp_file_exists(ptr %a.ptr251), !dbg !298
  %eq253 = icmp eq i64 %call252, 1, !dbg !298
  %eq.i64254 = zext i1 %eq253 to i64, !dbg !298
  %cond255 = trunc i64 %eq.i64254 to i1, !dbg !298
  br i1 %cond255, label %then256, label %else257, !dbg !298

then256:                                          ; preds = %merge237
  %path259 = load ptr, ptr %path, align 8, !dbg !299
  %v.i64260 = ptrtoint ptr %path259 to i64, !dbg !299
  %ret.ptr261 = inttoptr i64 %v.i64260 to ptr, !dbg !299
  ret ptr %ret.ptr261, !dbg !299

else257:                                          ; preds = %merge237
  br label %merge258, !dbg !299

merge258:                                         ; preds = %else257
  %src_root262 = load ptr, ptr %src_root, align 8, !dbg !300
  %concat263 = call ptr @__vela_string_concat(ptr %src_root262, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !300
  %concat.i64264 = ptrtoint ptr %concat263 to i64, !dbg !300
  %name265 = load ptr, ptr %name, align 8, !dbg !300
  %concat266 = call ptr @__vela_string_concat(i64 %concat.i64264, ptr %name265), !dbg !300
  %concat.i64267 = ptrtoint ptr %concat266 to i64, !dbg !300
  %concat268 = call ptr @__vela_string_concat(i64 %concat.i64267, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !300
  %concat.i64269 = ptrtoint ptr %concat268 to i64, !dbg !300
  store i64 %concat.i64269, ptr %path, align 8, !dbg !300
  %path270 = load ptr, ptr %path, align 8, !dbg !300
  %v.i64271 = ptrtoint ptr %path270 to i64, !dbg !300
  %a.ptr272 = inttoptr i64 %v.i64271 to ptr, !dbg !300
  %call273 = call i64 @lsp_file_exists(ptr %a.ptr272), !dbg !300
  %eq274 = icmp eq i64 %call273, 1, !dbg !300
  %eq.i64275 = zext i1 %eq274 to i64, !dbg !300
  %cond276 = trunc i64 %eq.i64275 to i1, !dbg !300
  br i1 %cond276, label %then277, label %else278, !dbg !300

then277:                                          ; preds = %merge258
  %path280 = load ptr, ptr %path, align 8, !dbg !301
  %v.i64281 = ptrtoint ptr %path280 to i64, !dbg !301
  %ret.ptr282 = inttoptr i64 %v.i64281 to ptr, !dbg !301
  ret ptr %ret.ptr282, !dbg !301

else278:                                          ; preds = %merge258
  br label %merge279, !dbg !301

merge279:                                         ; preds = %else278
  %src_root283 = load ptr, ptr %src_root, align 8, !dbg !302
  %concat284 = call ptr @__vela_string_concat(ptr %src_root283, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !302
  %concat.i64285 = ptrtoint ptr %concat284 to i64, !dbg !302
  %name286 = load ptr, ptr %name, align 8, !dbg !302
  %concat287 = call ptr @__vela_string_concat(i64 %concat.i64285, ptr %name286), !dbg !302
  %concat.i64288 = ptrtoint ptr %concat287 to i64, !dbg !302
  %concat289 = call ptr @__vela_string_concat(i64 %concat.i64288, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !302
  %concat.i64290 = ptrtoint ptr %concat289 to i64, !dbg !302
  store i64 %concat.i64290, ptr %path, align 8, !dbg !302
  %path291 = load ptr, ptr %path, align 8, !dbg !302
  %v.i64292 = ptrtoint ptr %path291 to i64, !dbg !302
  %a.ptr293 = inttoptr i64 %v.i64292 to ptr, !dbg !302
  %call294 = call i64 @lsp_file_exists(ptr %a.ptr293), !dbg !302
  %eq295 = icmp eq i64 %call294, 1, !dbg !302
  %eq.i64296 = zext i1 %eq295 to i64, !dbg !302
  %cond297 = trunc i64 %eq.i64296 to i1, !dbg !302
  br i1 %cond297, label %then298, label %else299, !dbg !302

then298:                                          ; preds = %merge279
  %path301 = load ptr, ptr %path, align 8, !dbg !303
  %v.i64302 = ptrtoint ptr %path301 to i64, !dbg !303
  %ret.ptr303 = inttoptr i64 %v.i64302 to ptr, !dbg !303
  ret ptr %ret.ptr303, !dbg !303

else299:                                          ; preds = %merge279
  br label %merge300, !dbg !303

merge300:                                         ; preds = %else299
  %src_root304 = load ptr, ptr %src_root, align 8, !dbg !304
  %concat305 = call ptr @__vela_string_concat(ptr %src_root304, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !304
  %concat.i64306 = ptrtoint ptr %concat305 to i64, !dbg !304
  %name307 = load ptr, ptr %name, align 8, !dbg !304
  %concat308 = call ptr @__vela_string_concat(i64 %concat.i64306, ptr %name307), !dbg !304
  %concat.i64309 = ptrtoint ptr %concat308 to i64, !dbg !304
  %concat310 = call ptr @__vela_string_concat(i64 %concat.i64309, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !304
  %concat.i64311 = ptrtoint ptr %concat310 to i64, !dbg !304
  store i64 %concat.i64311, ptr %path, align 8, !dbg !304
  %path312 = load ptr, ptr %path, align 8, !dbg !304
  %v.i64313 = ptrtoint ptr %path312 to i64, !dbg !304
  %a.ptr314 = inttoptr i64 %v.i64313 to ptr, !dbg !304
  %call315 = call i64 @lsp_file_exists(ptr %a.ptr314), !dbg !304
  %eq316 = icmp eq i64 %call315, 1, !dbg !304
  %eq.i64317 = zext i1 %eq316 to i64, !dbg !304
  %cond318 = trunc i64 %eq.i64317 to i1, !dbg !304
  br i1 %cond318, label %then319, label %else320, !dbg !304

then319:                                          ; preds = %merge300
  %path322 = load ptr, ptr %path, align 8, !dbg !305
  %v.i64323 = ptrtoint ptr %path322 to i64, !dbg !305
  %ret.ptr324 = inttoptr i64 %v.i64323 to ptr, !dbg !305
  ret ptr %ret.ptr324, !dbg !305

else320:                                          ; preds = %merge300
  br label %merge321, !dbg !305

merge321:                                         ; preds = %else320
  %src_root325 = load ptr, ptr %src_root, align 8, !dbg !306
  %concat326 = call ptr @__vela_string_concat(ptr %src_root325, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !306
  %concat.i64327 = ptrtoint ptr %concat326 to i64, !dbg !306
  %name328 = load ptr, ptr %name, align 8, !dbg !306
  %concat329 = call ptr @__vela_string_concat(i64 %concat.i64327, ptr %name328), !dbg !306
  %concat.i64330 = ptrtoint ptr %concat329 to i64, !dbg !306
  %concat331 = call ptr @__vela_string_concat(i64 %concat.i64330, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !306
  %concat.i64332 = ptrtoint ptr %concat331 to i64, !dbg !306
  store i64 %concat.i64332, ptr %path, align 8, !dbg !306
  %path333 = load ptr, ptr %path, align 8, !dbg !306
  %v.i64334 = ptrtoint ptr %path333 to i64, !dbg !306
  %a.ptr335 = inttoptr i64 %v.i64334 to ptr, !dbg !306
  %call336 = call i64 @lsp_file_exists(ptr %a.ptr335), !dbg !306
  %eq337 = icmp eq i64 %call336, 1, !dbg !306
  %eq.i64338 = zext i1 %eq337 to i64, !dbg !306
  %cond339 = trunc i64 %eq.i64338 to i1, !dbg !306
  br i1 %cond339, label %then340, label %else341, !dbg !306

then340:                                          ; preds = %merge321
  %path343 = load ptr, ptr %path, align 8, !dbg !307
  %v.i64344 = ptrtoint ptr %path343 to i64, !dbg !307
  %ret.ptr345 = inttoptr i64 %v.i64344 to ptr, !dbg !307
  ret ptr %ret.ptr345, !dbg !307

else341:                                          ; preds = %merge321
  br label %merge342, !dbg !307

merge342:                                         ; preds = %else341
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !308
}

define internal i64 @is_single_segment(ptr %0) !dbg !309 {
entry:
  %module_path = alloca ptr, align 8, !dbg !308
  store ptr %0, ptr %module_path, align 8, !dbg !308
  %module_path1 = load ptr, ptr %module_path, align 8, !dbg !313
  %v.i64 = ptrtoint ptr %module_path1 to i64, !dbg !313
  %call = call i64 @len(i64 %v.i64), !dbg !313
  %mlen = alloca i64, align 8, !dbg !313
  store i64 %call, ptr %mlen, align 8, !dbg !313
    #dbg_declare(ptr %mlen, !311, !DIExpression(), !314)
  %i = alloca i64, align 8, !dbg !315
  store i64 0, ptr %i, align 8, !dbg !315
    #dbg_declare(ptr %i, !312, !DIExpression(), !316)
  br label %while.cond, !dbg !317

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !317
  %lt = icmp slt i64 %i2, %call, !dbg !317
  %lt.i64 = zext i1 %lt to i64, !dbg !317
  %cond = trunc i64 %lt.i64 to i1, !dbg !317
  br i1 %cond, label %while.body, label %while.end, !dbg !317

while.body:                                       ; preds = %while.cond
  %module_path3 = load ptr, ptr %module_path, align 8, !dbg !317
  %v.i644 = ptrtoint ptr %module_path3 to i64, !dbg !317
  %i5 = load i64, ptr %i, align 8, !dbg !317
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !317
  %call6 = call i64 @byte_at(ptr %a.ptr, i64 %i5), !dbg !317
  %eq = icmp eq i64 %call6, 46, !dbg !317
  %eq.i64 = zext i1 %eq to i64, !dbg !317
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !317
  br i1 %cond7, label %then, label %else, !dbg !317

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !318

then:                                             ; preds = %while.body
  ret i64 0, !dbg !319

else:                                             ; preds = %while.body
  br label %merge, !dbg !319

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !320
  %add = add i64 %i8, 1, !dbg !320
  store i64 %add, ptr %i, align 8, !dbg !320
  br label %while.cond, !dbg !320
}

define internal ptr @resolve_and_check(ptr %0, ptr %1) !dbg !321 {
entry:
  %src_root = alloca ptr, align 8, !dbg !318
  store ptr %0, ptr %src_root, align 8, !dbg !318
  %module_path = alloca ptr, align 8, !dbg !318
  store ptr %1, ptr %module_path, align 8, !dbg !318
  %file_path = alloca ptr, align 8, !dbg !325
  %src_root1 = load ptr, ptr %src_root, align 8, !dbg !325
  %v.i64 = ptrtoint ptr %src_root1 to i64, !dbg !325
  %module_path2 = load ptr, ptr %module_path, align 8, !dbg !325
  %v.i643 = ptrtoint ptr %module_path2 to i64, !dbg !325
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !325
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !325
  %call = call ptr @resolve_module_path(ptr %a.ptr, ptr %a.ptr4), !dbg !325
  %r.i64 = ptrtoint ptr %call to i64, !dbg !325
  store i64 %r.i64, ptr %file_path, align 8, !dbg !325
    #dbg_declare(ptr %file_path, !323, !DIExpression(), !326)
  %file_path5 = load ptr, ptr %file_path, align 8, !dbg !325
  %v.i646 = ptrtoint ptr %file_path5 to i64, !dbg !325
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !325
  %call8 = call i64 @lsp_file_exists(ptr %a.ptr7), !dbg !325
  %eq = icmp eq i64 %call8, 1, !dbg !325
  %eq.i64 = zext i1 %eq to i64, !dbg !325
  %cond = trunc i64 %eq.i64 to i1, !dbg !325
  br i1 %cond, label %then, label %else, !dbg !325

then:                                             ; preds = %entry
  %file_path9 = load ptr, ptr %file_path, align 8, !dbg !327
  %v.i6410 = ptrtoint ptr %file_path9 to i64, !dbg !327
  %ret.ptr = inttoptr i64 %v.i6410 to ptr, !dbg !327
  ret ptr %ret.ptr, !dbg !327

else:                                             ; preds = %entry
  br label %merge, !dbg !327

merge:                                            ; preds = %else
  %module_path11 = load ptr, ptr %module_path, align 8, !dbg !327
  %v.i6412 = ptrtoint ptr %module_path11 to i64, !dbg !327
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !327
  %call14 = call i64 @is_single_segment(ptr %a.ptr13), !dbg !327
  %eq15 = icmp eq i64 %call14, 1, !dbg !327
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !327
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !327
  br i1 %cond17, label %then18, label %else19, !dbg !327

then18:                                           ; preds = %merge
  %src_root21 = load ptr, ptr %src_root, align 8, !dbg !328
  %v.i6422 = ptrtoint ptr %src_root21 to i64, !dbg !328
  %module_path23 = load ptr, ptr %module_path, align 8, !dbg !328
  %v.i6424 = ptrtoint ptr %module_path23 to i64, !dbg !328
  %a.ptr25 = inttoptr i64 %v.i6422 to ptr, !dbg !328
  %a.ptr26 = inttoptr i64 %v.i6424 to ptr, !dbg !328
  %call27 = call ptr @try_find_in_dirs(ptr %a.ptr25, ptr %a.ptr26), !dbg !328
  %r.i6428 = ptrtoint ptr %call27 to i64, !dbg !328
  %found = alloca i64, align 8, !dbg !328
  store i64 %r.i6428, ptr %found, align 8, !dbg !328
    #dbg_declare(ptr %found, !324, !DIExpression(), !329)
  %call29 = call i64 @len(i64 %r.i6428), !dbg !328
  %gt = icmp sgt i64 %call29, 0, !dbg !328
  %gt.i64 = zext i1 %gt to i64, !dbg !328
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !328
  br i1 %cond30, label %then31, label %else32, !dbg !328

else19:                                           ; preds = %merge
  br label %merge20, !dbg !330

merge20:                                          ; preds = %else19, %merge33
  %ifval = phi i64 [ 0, %merge33 ], [ 0, %else19 ], !dbg !330
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !331

then31:                                           ; preds = %then18
  %ret.ptr34 = inttoptr i64 %r.i6428 to ptr, !dbg !330
  ret ptr %ret.ptr34, !dbg !330

else32:                                           ; preds = %then18
  br label %merge33, !dbg !330

merge33:                                          ; preds = %else32
  br label %merge20, !dbg !330
}

define internal ptr @format_loc(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !332 {
entry:
  %uri = alloca ptr, align 8, !dbg !331
  store ptr %0, ptr %uri, align 8, !dbg !331
  %line = alloca i64, align 8, !dbg !331
  store i64 %1, ptr %line, align 8, !dbg !331
  %col = alloca i64, align 8, !dbg !331
  store i64 %2, ptr %col, align 8, !dbg !331
  %end_col = alloca i64, align 8, !dbg !331
  store i64 %3, ptr %end_col, align 8, !dbg !331
  %uri1 = load ptr, ptr %uri, align 8, !dbg !342
  %v.i64 = ptrtoint ptr %uri1 to i64, !dbg !342
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !342
  %call = call ptr @json_format_string(ptr %a.ptr), !dbg !342
  %r.i64 = ptrtoint ptr %call to i64, !dbg !342
  %a.ptr2 = inttoptr i64 %r.i64 to ptr, !dbg !342
  %call3 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), ptr %a.ptr2), !dbg !342
  %r.i644 = ptrtoint ptr %call3 to i64, !dbg !342
  %u = alloca i64, align 8, !dbg !342
  store i64 %r.i644, ptr %u, align 8, !dbg !342
    #dbg_declare(ptr %u, !334, !DIExpression(), !343)
  %line5 = load i64, ptr %line, align 8, !dbg !344
  %call6 = call ptr @json_format_number(i64 %line5), !dbg !344
  %r.i647 = ptrtoint ptr %call6 to i64, !dbg !344
  %a.ptr8 = inttoptr i64 %r.i647 to ptr, !dbg !344
  %call9 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), ptr %a.ptr8), !dbg !344
  %r.i6410 = ptrtoint ptr %call9 to i64, !dbg !344
  %sl = alloca i64, align 8, !dbg !344
  store i64 %r.i6410, ptr %sl, align 8, !dbg !344
    #dbg_declare(ptr %sl, !335, !DIExpression(), !345)
  %col11 = load i64, ptr %col, align 8, !dbg !346
  %call12 = call ptr @json_format_number(i64 %col11), !dbg !346
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !346
  %a.ptr14 = inttoptr i64 %r.i6413 to ptr, !dbg !346
  %call15 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), ptr %a.ptr14), !dbg !346
  %r.i6416 = ptrtoint ptr %call15 to i64, !dbg !346
  %sc = alloca i64, align 8, !dbg !346
  store i64 %r.i6416, ptr %sc, align 8, !dbg !346
    #dbg_declare(ptr %sc, !336, !DIExpression(), !347)
  %line17 = load i64, ptr %line, align 8, !dbg !348
  %call18 = call ptr @json_format_number(i64 %line17), !dbg !348
  %r.i6419 = ptrtoint ptr %call18 to i64, !dbg !348
  %a.ptr20 = inttoptr i64 %r.i6419 to ptr, !dbg !348
  %call21 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), ptr %a.ptr20), !dbg !348
  %r.i6422 = ptrtoint ptr %call21 to i64, !dbg !348
  %el = alloca i64, align 8, !dbg !348
  store i64 %r.i6422, ptr %el, align 8, !dbg !348
    #dbg_declare(ptr %el, !337, !DIExpression(), !349)
  %end_col23 = load i64, ptr %end_col, align 8, !dbg !350
  %call24 = call ptr @json_format_number(i64 %end_col23), !dbg !350
  %r.i6425 = ptrtoint ptr %call24 to i64, !dbg !350
  %a.ptr26 = inttoptr i64 %r.i6425 to ptr, !dbg !350
  %call27 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), ptr %a.ptr26), !dbg !350
  %r.i6428 = ptrtoint ptr %call27 to i64, !dbg !350
  %ec = alloca i64, align 8, !dbg !350
  store i64 %r.i6428, ptr %ec, align 8, !dbg !350
    #dbg_declare(ptr %ec, !338, !DIExpression(), !351)
  %a.ptr29 = inttoptr i64 %r.i6416 to ptr, !dbg !352
  %call30 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), ptr %a.ptr29), !dbg !352
  %r.i6431 = ptrtoint ptr %call30 to i64, !dbg !352
  %a.ptr32 = inttoptr i64 %r.i6410 to ptr, !dbg !352
  %a.ptr33 = inttoptr i64 %r.i6431 to ptr, !dbg !352
  %call34 = call ptr @json_cat(ptr %a.ptr32, ptr %a.ptr33), !dbg !352
  %r.i6435 = ptrtoint ptr %call34 to i64, !dbg !352
  %a.ptr36 = inttoptr i64 %r.i6435 to ptr, !dbg !352
  %call37 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), ptr %a.ptr36), !dbg !352
  %r.i6438 = ptrtoint ptr %call37 to i64, !dbg !352
  %a.ptr39 = inttoptr i64 %r.i6438 to ptr, !dbg !352
  %call40 = call ptr @json_cat(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !352
  %r.i6441 = ptrtoint ptr %call40 to i64, !dbg !352
  %s_obj = alloca i64, align 8, !dbg !352
  store i64 %r.i6441, ptr %s_obj, align 8, !dbg !352
    #dbg_declare(ptr %s_obj, !339, !DIExpression(), !353)
  %a.ptr42 = inttoptr i64 %r.i6428 to ptr, !dbg !354
  %call43 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), ptr %a.ptr42), !dbg !354
  %r.i6444 = ptrtoint ptr %call43 to i64, !dbg !354
  %a.ptr45 = inttoptr i64 %r.i6422 to ptr, !dbg !354
  %a.ptr46 = inttoptr i64 %r.i6444 to ptr, !dbg !354
  %call47 = call ptr @json_cat(ptr %a.ptr45, ptr %a.ptr46), !dbg !354
  %r.i6448 = ptrtoint ptr %call47 to i64, !dbg !354
  %a.ptr49 = inttoptr i64 %r.i6448 to ptr, !dbg !354
  %call50 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), ptr %a.ptr49), !dbg !354
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !354
  %a.ptr52 = inttoptr i64 %r.i6451 to ptr, !dbg !354
  %call53 = call ptr @json_cat(ptr %a.ptr52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !354
  %r.i6454 = ptrtoint ptr %call53 to i64, !dbg !354
  %e_obj = alloca i64, align 8, !dbg !354
  store i64 %r.i6454, ptr %e_obj, align 8, !dbg !354
    #dbg_declare(ptr %e_obj, !340, !DIExpression(), !355)
  %a.ptr55 = inttoptr i64 %r.i6441 to ptr, !dbg !356
  %call56 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), ptr %a.ptr55), !dbg !356
  %r.i6457 = ptrtoint ptr %call56 to i64, !dbg !356
  %a.ptr58 = inttoptr i64 %r.i6454 to ptr, !dbg !356
  %call59 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), ptr %a.ptr58), !dbg !356
  %r.i6460 = ptrtoint ptr %call59 to i64, !dbg !356
  %a.ptr61 = inttoptr i64 %r.i6460 to ptr, !dbg !356
  %call62 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), ptr %a.ptr61), !dbg !356
  %r.i6463 = ptrtoint ptr %call62 to i64, !dbg !356
  %a.ptr64 = inttoptr i64 %r.i6457 to ptr, !dbg !356
  %a.ptr65 = inttoptr i64 %r.i6463 to ptr, !dbg !356
  %call66 = call ptr @json_cat(ptr %a.ptr64, ptr %a.ptr65), !dbg !356
  %r.i6467 = ptrtoint ptr %call66 to i64, !dbg !356
  %a.ptr68 = inttoptr i64 %r.i6467 to ptr, !dbg !356
  %call69 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), ptr %a.ptr68), !dbg !356
  %r.i6470 = ptrtoint ptr %call69 to i64, !dbg !356
  %a.ptr71 = inttoptr i64 %r.i6470 to ptr, !dbg !356
  %call72 = call ptr @json_cat(ptr %a.ptr71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !356
  %r.i6473 = ptrtoint ptr %call72 to i64, !dbg !356
  %rng = alloca i64, align 8, !dbg !356
  store i64 %r.i6473, ptr %rng, align 8, !dbg !356
    #dbg_declare(ptr %rng, !341, !DIExpression(), !357)
  %a.ptr74 = inttoptr i64 %r.i6473 to ptr, !dbg !358
  %call75 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), ptr %a.ptr74), !dbg !358
  %r.i6476 = ptrtoint ptr %call75 to i64, !dbg !358
  %a.ptr77 = inttoptr i64 %r.i6476 to ptr, !dbg !358
  %call78 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), ptr %a.ptr77), !dbg !358
  %r.i6479 = ptrtoint ptr %call78 to i64, !dbg !358
  %a.ptr80 = inttoptr i64 %r.i644 to ptr, !dbg !358
  %a.ptr81 = inttoptr i64 %r.i6479 to ptr, !dbg !358
  %call82 = call ptr @json_cat(ptr %a.ptr80, ptr %a.ptr81), !dbg !358
  %r.i6483 = ptrtoint ptr %call82 to i64, !dbg !358
  %a.ptr84 = inttoptr i64 %r.i6483 to ptr, !dbg !358
  %call85 = call ptr @json_cat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), ptr %a.ptr84), !dbg !358
  %r.i6486 = ptrtoint ptr %call85 to i64, !dbg !358
  %a.ptr87 = inttoptr i64 %r.i6486 to ptr, !dbg !358
  %call88 = call ptr @json_cat(ptr %a.ptr87, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !358
  %r.i6489 = ptrtoint ptr %call88 to i64, !dbg !358
  %ret.ptr = inttoptr i64 %r.i6489 to ptr, !dbg !358
  ret ptr %ret.ptr, !dbg !358
}

define ptr @cross_file_definition(ptr %0, ptr %1, ptr %2) !dbg !359 {
entry:
  %content = alloca ptr, align 8, !dbg !358
  store ptr %0, ptr %content, align 8, !dbg !358
  %uri = alloca ptr, align 8, !dbg !358
  store ptr %1, ptr %uri, align 8, !dbg !358
  %word = alloca ptr, align 8, !dbg !358
  store ptr %2, ptr %word, align 8, !dbg !358
  %uri1 = load ptr, ptr %uri, align 8, !dbg !366
  %v.i64 = ptrtoint ptr %uri1 to i64, !dbg !366
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !366
  %call = call ptr @extract_src_root(ptr %a.ptr), !dbg !366
  %r.i64 = ptrtoint ptr %call to i64, !dbg !366
  %src_root = alloca i64, align 8, !dbg !366
  store i64 %r.i64, ptr %src_root, align 8, !dbg !366
    #dbg_declare(ptr %src_root, !361, !DIExpression(), !367)
  %call2 = call i64 @len(i64 %r.i64), !dbg !366
  %eq = icmp eq i64 %call2, 0, !dbg !366
  %eq.i64 = zext i1 %eq to i64, !dbg !366
  %cond = trunc i64 %eq.i64 to i1, !dbg !366
  br i1 %cond, label %then, label %else, !dbg !366

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), !dbg !368

else:                                             ; preds = %entry
  br label %merge, !dbg !368

merge:                                            ; preds = %else
  %content3 = load ptr, ptr %content, align 8, !dbg !369
  %v.i644 = ptrtoint ptr %content3 to i64, !dbg !369
  %word5 = load ptr, ptr %word, align 8, !dbg !369
  %v.i646 = ptrtoint ptr %word5 to i64, !dbg !369
  %a.ptr7 = inttoptr i64 %v.i644 to ptr, !dbg !369
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !369
  %call9 = call ptr @find_import_module(ptr %a.ptr7, ptr %a.ptr8), !dbg !369
  %r.i6410 = ptrtoint ptr %call9 to i64, !dbg !369
  %module_path = alloca i64, align 8, !dbg !369
  store i64 %r.i6410, ptr %module_path, align 8, !dbg !369
    #dbg_declare(ptr %module_path, !362, !DIExpression(), !370)
  %call11 = call i64 @len(i64 %r.i6410), !dbg !369
  %eq12 = icmp eq i64 %call11, 0, !dbg !369
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !369
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !369
  br i1 %cond14, label %then15, label %else16, !dbg !369

then15:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), !dbg !371

else16:                                           ; preds = %merge
  br label %merge17, !dbg !371

merge17:                                          ; preds = %else16
  %a.ptr18 = inttoptr i64 %r.i64 to ptr, !dbg !372
  %a.ptr19 = inttoptr i64 %r.i6410 to ptr, !dbg !372
  %call20 = call ptr @resolve_and_check(ptr %a.ptr18, ptr %a.ptr19), !dbg !372
  %r.i6421 = ptrtoint ptr %call20 to i64, !dbg !372
  %file_path = alloca i64, align 8, !dbg !372
  store i64 %r.i6421, ptr %file_path, align 8, !dbg !372
    #dbg_declare(ptr %file_path, !363, !DIExpression(), !373)
  %call22 = call i64 @len(i64 %r.i6421), !dbg !372
  %eq23 = icmp eq i64 %call22, 0, !dbg !372
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !372
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !372
  br i1 %cond25, label %then26, label %else27, !dbg !372

then26:                                           ; preds = %merge17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), !dbg !374

else27:                                           ; preds = %merge17
  br label %merge28, !dbg !374

merge28:                                          ; preds = %else27
  %a.ptr29 = inttoptr i64 %r.i6421 to ptr, !dbg !375
  %call30 = call ptr @lsp_read_file(ptr %a.ptr29), !dbg !375
  %r.i6431 = ptrtoint ptr %call30 to i64, !dbg !375
  %file_content = alloca i64, align 8, !dbg !375
  store i64 %r.i6431, ptr %file_content, align 8, !dbg !375
    #dbg_declare(ptr %file_content, !364, !DIExpression(), !376)
  %call32 = call i64 @len(i64 %r.i6431), !dbg !375
  %eq33 = icmp eq i64 %call32, 0, !dbg !375
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !375
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !375
  br i1 %cond35, label %then36, label %else37, !dbg !375

then36:                                           ; preds = %merge28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !377

else37:                                           ; preds = %merge28
  br label %merge38, !dbg !377

merge38:                                          ; preds = %else37
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 %r.i6421), !dbg !378
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !378
  %file_uri = alloca i64, align 8, !dbg !378
  store i64 %concat.i64, ptr %file_uri, align 8, !dbg !378
    #dbg_declare(ptr %file_uri, !365, !DIExpression(), !379)
  %word39 = load ptr, ptr %word, align 8, !dbg !380
  %v.i6440 = ptrtoint ptr %word39 to i64, !dbg !380
  %a.ptr41 = inttoptr i64 %r.i6431 to ptr, !dbg !380
  %a.ptr42 = inttoptr i64 %concat.i64 to ptr, !dbg !380
  %a.ptr43 = inttoptr i64 %v.i6440 to ptr, !dbg !380
  %call44 = call ptr @scan_and_find(ptr %a.ptr41, ptr %a.ptr42, ptr %a.ptr43), !dbg !380
  %r.i6445 = ptrtoint ptr %call44 to i64, !dbg !380
  %ret.ptr = inttoptr i64 %r.i6445 to ptr, !dbg !380
  ret ptr %ret.ptr, !dbg !380
}

define internal ptr @find_enclosing_use(ptr %0, i64 %1) !dbg !381 {
entry:
  %content = alloca ptr, align 8, !dbg !380
  store ptr %0, ptr %content, align 8, !dbg !380
  %pos = alloca i64, align 8, !dbg !380
  store i64 %1, ptr %pos, align 8, !dbg !380
  %i = alloca i64, align 8, !dbg !388
  %pos1 = load i64, ptr %pos, align 8, !dbg !388
  %sub = sub i64 %pos1, 1, !dbg !388
  store i64 %sub, ptr %i, align 8, !dbg !388
    #dbg_declare(ptr %i, !383, !DIExpression(), !389)
  br label %while.cond, !dbg !390

while.cond:                                       ; preds = %merge36, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !390
  %ge = icmp sge i64 %i2, 0, !dbg !390
  %ge.i64 = zext i1 %ge to i64, !dbg !390
  %cond = trunc i64 %ge.i64 to i1, !dbg !390
  br i1 %cond, label %while.body, label %while.end, !dbg !390

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !390
  %eq = icmp eq i64 %i3, 0, !dbg !390
  %eq.i64 = zext i1 %eq to i64, !dbg !390
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !390
  br i1 %cond4, label %then, label %else, !dbg !390

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !391

then:                                             ; preds = %while.body
  %content5 = load ptr, ptr %content, align 8, !dbg !392
  %v.i64 = ptrtoint ptr %content5 to i64, !dbg !392
  %pos6 = load i64, ptr %pos, align 8, !dbg !392
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !392
  %call = call ptr @slice(ptr %a.ptr, i64 0, i64 %pos6), !dbg !392
  %r.i64 = ptrtoint ptr %call to i64, !dbg !392
  %line_text = alloca i64, align 8, !dbg !392
  store i64 %r.i64, ptr %line_text, align 8, !dbg !392
    #dbg_declare(ptr %line_text, !384, !DIExpression(), !393)
  %a.ptr7 = inttoptr i64 %r.i64 to ptr, !dbg !392
  %call8 = call i64 @is_use_line(ptr %a.ptr7), !dbg !392
  %eq9 = icmp eq i64 %call8, 1, !dbg !392
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !392
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !392
  br i1 %cond11, label %then12, label %else13, !dbg !392

else:                                             ; preds = %while.body
  br label %merge, !dbg !394

merge:                                            ; preds = %else
  %content26 = load ptr, ptr %content, align 8, !dbg !394
  %v.i6427 = ptrtoint ptr %content26 to i64, !dbg !394
  %i28 = load i64, ptr %i, align 8, !dbg !394
  %a.ptr29 = inttoptr i64 %v.i6427 to ptr, !dbg !394
  %call30 = call i64 @byte_at(ptr %a.ptr29, i64 %i28), !dbg !394
  %eq31 = icmp eq i64 %call30, 10, !dbg !394
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !394
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !394
  br i1 %cond33, label %then34, label %else35, !dbg !394

then12:                                           ; preds = %then
  %a.ptr15 = inttoptr i64 %r.i64 to ptr, !dbg !392
  %call16 = call i64 @has_close_brace(ptr %a.ptr15), !dbg !392
  %eq17 = icmp eq i64 %call16, 0, !dbg !392
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !392
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !392
  br i1 %cond19, label %then20, label %else21, !dbg !392

else13:                                           ; preds = %then
  br label %merge14, !dbg !395

merge14:                                          ; preds = %else13, %merge22
  %ifval = phi i64 [ 0, %merge22 ], [ 0, %else13 ], !dbg !395
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !394

then20:                                           ; preds = %then12
  %a.ptr23 = inttoptr i64 %r.i64 to ptr, !dbg !395
  %call24 = call ptr @extract_use_module(ptr %a.ptr23), !dbg !395
  %r.i6425 = ptrtoint ptr %call24 to i64, !dbg !395
  %ret.ptr = inttoptr i64 %r.i6425 to ptr, !dbg !395
  ret ptr %ret.ptr, !dbg !395

else21:                                           ; preds = %then12
  br label %merge22, !dbg !395

merge22:                                          ; preds = %else21
  br label %merge14, !dbg !395

then34:                                           ; preds = %merge
  %i37 = load i64, ptr %i, align 8, !dbg !396
  %add = add i64 %i37, 1, !dbg !396
  %prev_start = alloca i64, align 8, !dbg !396
  store i64 %add, ptr %prev_start, align 8, !dbg !396
    #dbg_declare(ptr %prev_start, !385, !DIExpression(), !397)
  %content38 = load ptr, ptr %content, align 8, !dbg !398
  %v.i6439 = ptrtoint ptr %content38 to i64, !dbg !398
  %pos40 = load i64, ptr %pos, align 8, !dbg !398
  %a.ptr41 = inttoptr i64 %v.i6439 to ptr, !dbg !398
  %call42 = call ptr @slice(ptr %a.ptr41, i64 %add, i64 %pos40), !dbg !398
  %r.i6443 = ptrtoint ptr %call42 to i64, !dbg !398
  %prev_line = alloca i64, align 8, !dbg !398
  store i64 %r.i6443, ptr %prev_line, align 8, !dbg !398
    #dbg_declare(ptr %prev_line, !386, !DIExpression(), !399)
  %a.ptr44 = inttoptr i64 %r.i6443 to ptr, !dbg !398
  %call45 = call i64 @is_use_line(ptr %a.ptr44), !dbg !398
  %eq46 = icmp eq i64 %call45, 1, !dbg !398
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !398
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !398
  br i1 %cond48, label %then49, label %else50, !dbg !398

else35:                                           ; preds = %merge
  br label %merge36, !dbg !400

merge36:                                          ; preds = %else35, %while.end66
  %ifval83 = phi i64 [ 0, %while.end66 ], [ 0, %else35 ], !dbg !400
  %i84 = load i64, ptr %i, align 8, !dbg !401
  %sub85 = sub i64 %i84, 1, !dbg !401
  store i64 %sub85, ptr %i, align 8, !dbg !401
  br label %while.cond, !dbg !401

then49:                                           ; preds = %then34
  %a.ptr52 = inttoptr i64 %r.i6443 to ptr, !dbg !398
  %call53 = call i64 @has_close_brace(ptr %a.ptr52), !dbg !398
  %eq54 = icmp eq i64 %call53, 0, !dbg !398
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !398
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !398
  br i1 %cond56, label %then57, label %else58, !dbg !398

else50:                                           ; preds = %then34
  br label %merge51, !dbg !402

merge51:                                          ; preds = %else50
  %j = alloca i64, align 8, !dbg !403
  store i64 %add, ptr %j, align 8, !dbg !403
    #dbg_declare(ptr %j, !387, !DIExpression(), !404)
  br label %while.cond64, !dbg !405

then57:                                           ; preds = %then49
  %a.ptr60 = inttoptr i64 %r.i6443 to ptr, !dbg !406
  %call61 = call ptr @extract_use_module(ptr %a.ptr60), !dbg !406
  %r.i6462 = ptrtoint ptr %call61 to i64, !dbg !406
  %ret.ptr63 = inttoptr i64 %r.i6462 to ptr, !dbg !406
  ret ptr %ret.ptr63, !dbg !406

else58:                                           ; preds = %then49
  br label %merge59, !dbg !406

merge59:                                          ; preds = %else58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !402

while.cond64:                                     ; preds = %merge80, %merge51
  %j67 = load i64, ptr %j, align 8, !dbg !405
  %pos68 = load i64, ptr %pos, align 8, !dbg !405
  %lt = icmp slt i64 %j67, %pos68, !dbg !405
  %lt.i64 = zext i1 %lt to i64, !dbg !405
  %cond69 = trunc i64 %lt.i64 to i1, !dbg !405
  br i1 %cond69, label %while.body65, label %while.end66, !dbg !405

while.body65:                                     ; preds = %while.cond64
  %content70 = load ptr, ptr %content, align 8, !dbg !405
  %v.i6471 = ptrtoint ptr %content70 to i64, !dbg !405
  %j72 = load i64, ptr %j, align 8, !dbg !405
  %a.ptr73 = inttoptr i64 %v.i6471 to ptr, !dbg !405
  %call74 = call i64 @byte_at(ptr %a.ptr73, i64 %j72), !dbg !405
  %eq75 = icmp eq i64 %call74, 125, !dbg !405
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !405
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !405
  br i1 %cond77, label %then78, label %else79, !dbg !405

while.end66:                                      ; preds = %while.cond64
  br label %merge36, !dbg !400

then78:                                           ; preds = %while.body65
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !407

else79:                                           ; preds = %while.body65
  br label %merge80, !dbg !407

merge80:                                          ; preds = %else79
  %j81 = load i64, ptr %j, align 8, !dbg !400
  %add82 = add i64 %j81, 1, !dbg !400
  store i64 %add82, ptr %j, align 8, !dbg !400
  br label %while.cond64, !dbg !400
}

define internal i64 @find_use_start(ptr %0, i64 %1) !dbg !408 {
entry:
  %content = alloca ptr, align 8, !dbg !391
  store ptr %0, ptr %content, align 8, !dbg !391
  %pos = alloca i64, align 8, !dbg !391
  store i64 %1, ptr %pos, align 8, !dbg !391
  %i = alloca i64, align 8, !dbg !412
  %pos1 = load i64, ptr %pos, align 8, !dbg !412
  %sub = sub i64 %pos1, 1, !dbg !412
  store i64 %sub, ptr %i, align 8, !dbg !412
    #dbg_declare(ptr %i, !410, !DIExpression(), !413)
  br label %while.cond, !dbg !414

while.cond:                                       ; preds = %merge25, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !414
  %ge = icmp sge i64 %i2, 0, !dbg !414
  %ge.i64 = zext i1 %ge to i64, !dbg !414
  %cond = trunc i64 %ge.i64 to i1, !dbg !414
  br i1 %cond, label %while.body, label %while.end, !dbg !414

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !414
  %eq = icmp eq i64 %i3, 0, !dbg !414
  %eq.i64 = zext i1 %eq to i64, !dbg !414
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !414
  br i1 %cond4, label %then, label %else, !dbg !414

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !415

then:                                             ; preds = %while.body
  %content5 = load ptr, ptr %content, align 8, !dbg !414
  %v.i64 = ptrtoint ptr %content5 to i64, !dbg !414
  %pos6 = load i64, ptr %pos, align 8, !dbg !414
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !414
  %call = call ptr @slice(ptr %a.ptr, i64 0, i64 %pos6), !dbg !414
  %r.i64 = ptrtoint ptr %call to i64, !dbg !414
  %a.ptr7 = inttoptr i64 %r.i64 to ptr, !dbg !414
  %call8 = call i64 @is_use_line(ptr %a.ptr7), !dbg !414
  %eq9 = icmp eq i64 %call8, 1, !dbg !414
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !414
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !414
  br i1 %cond11, label %then12, label %else13, !dbg !414

else:                                             ; preds = %while.body
  br label %merge, !dbg !416

merge:                                            ; preds = %else
  %content15 = load ptr, ptr %content, align 8, !dbg !416
  %v.i6416 = ptrtoint ptr %content15 to i64, !dbg !416
  %i17 = load i64, ptr %i, align 8, !dbg !416
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !416
  %call19 = call i64 @byte_at(ptr %a.ptr18, i64 %i17), !dbg !416
  %eq20 = icmp eq i64 %call19, 10, !dbg !416
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !416
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !416
  br i1 %cond22, label %then23, label %else24, !dbg !416

then12:                                           ; preds = %then
  ret i64 0, !dbg !417

else13:                                           ; preds = %then
  br label %merge14, !dbg !417

merge14:                                          ; preds = %else13
  ret i64 -1, !dbg !416

then23:                                           ; preds = %merge
  %content26 = load ptr, ptr %content, align 8, !dbg !418
  %v.i6427 = ptrtoint ptr %content26 to i64, !dbg !418
  %i28 = load i64, ptr %i, align 8, !dbg !418
  %add = add i64 %i28, 1, !dbg !418
  %pos29 = load i64, ptr %pos, align 8, !dbg !418
  %a.ptr30 = inttoptr i64 %v.i6427 to ptr, !dbg !418
  %call31 = call ptr @slice(ptr %a.ptr30, i64 %add, i64 %pos29), !dbg !418
  %r.i6432 = ptrtoint ptr %call31 to i64, !dbg !418
  %line = alloca i64, align 8, !dbg !418
  store i64 %r.i6432, ptr %line, align 8, !dbg !418
    #dbg_declare(ptr %line, !411, !DIExpression(), !419)
  %a.ptr33 = inttoptr i64 %r.i6432 to ptr, !dbg !418
  %call34 = call i64 @is_use_line(ptr %a.ptr33), !dbg !418
  %eq35 = icmp eq i64 %call34, 1, !dbg !418
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !418
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !418
  br i1 %cond37, label %then38, label %else39, !dbg !418

else24:                                           ; preds = %merge
  br label %merge25, !dbg !420

merge25:                                          ; preds = %else24, %merge40
  %ifval = phi i64 [ 0, %merge40 ], [ 0, %else24 ], !dbg !420
  %i43 = load i64, ptr %i, align 8, !dbg !421
  %sub44 = sub i64 %i43, 1, !dbg !421
  store i64 %sub44, ptr %i, align 8, !dbg !421
  br label %while.cond, !dbg !421

then38:                                           ; preds = %then23
  %i41 = load i64, ptr %i, align 8, !dbg !420
  %add42 = add i64 %i41, 1, !dbg !420
  ret i64 %add42, !dbg !420

else39:                                           ; preds = %then23
  br label %merge40, !dbg !420

merge40:                                          ; preds = %else39
  br label %merge25, !dbg !420
}

define ptr @use_line_goto(ptr %0, ptr %1, i64 %2, ptr %3) !dbg !422 {
entry:
  %content = alloca ptr, align 8, !dbg !415
  store ptr %0, ptr %content, align 8, !dbg !415
  %uri = alloca ptr, align 8, !dbg !415
  store ptr %1, ptr %uri, align 8, !dbg !415
  %line = alloca i64, align 8, !dbg !415
  store i64 %2, ptr %line, align 8, !dbg !415
  %word = alloca ptr, align 8, !dbg !415
  store ptr %3, ptr %word, align 8, !dbg !415
  %uri1 = load ptr, ptr %uri, align 8, !dbg !439
  %v.i64 = ptrtoint ptr %uri1 to i64, !dbg !439
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !439
  %call = call ptr @extract_src_root(ptr %a.ptr), !dbg !439
  %r.i64 = ptrtoint ptr %call to i64, !dbg !439
  %src_root = alloca i64, align 8, !dbg !439
  store i64 %r.i64, ptr %src_root, align 8, !dbg !439
    #dbg_declare(ptr %src_root, !424, !DIExpression(), !440)
  %call2 = call i64 @len(i64 %r.i64), !dbg !439
  %eq = icmp eq i64 %call2, 0, !dbg !439
  %eq.i64 = zext i1 %eq to i64, !dbg !439
  %cond = trunc i64 %eq.i64 to i1, !dbg !439
  br i1 %cond, label %then, label %else, !dbg !439

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !441

else:                                             ; preds = %entry
  br label %merge, !dbg !441

merge:                                            ; preds = %else
  %content3 = load ptr, ptr %content, align 8, !dbg !442
  %v.i644 = ptrtoint ptr %content3 to i64, !dbg !442
  %call5 = call i64 @len(i64 %v.i644), !dbg !442
  %total = alloca i64, align 8, !dbg !442
  store i64 %call5, ptr %total, align 8, !dbg !442
    #dbg_declare(ptr %total, !425, !DIExpression(), !443)
  %pos = alloca i64, align 8, !dbg !444
  store i64 0, ptr %pos, align 8, !dbg !444
    #dbg_declare(ptr %pos, !426, !DIExpression(), !445)
  %cur_line = alloca i64, align 8, !dbg !446
  store i64 0, ptr %cur_line, align 8, !dbg !446
    #dbg_declare(ptr %cur_line, !427, !DIExpression(), !447)
  %line_start = alloca i64, align 8, !dbg !448
  store i64 0, ptr %line_start, align 8, !dbg !448
    #dbg_declare(ptr %line_start, !428, !DIExpression(), !449)
  br label %while.cond, !dbg !450

while.cond:                                       ; preds = %merge26, %merge
  %pos6 = load i64, ptr %pos, align 8, !dbg !450
  %lt = icmp slt i64 %pos6, %call5, !dbg !450
  %lt.i64 = zext i1 %lt to i64, !dbg !450
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !450
  br i1 %cond7, label %while.body, label %while.end, !dbg !450

while.body:                                       ; preds = %while.cond
  %cur_line8 = load i64, ptr %cur_line, align 8, !dbg !450
  %line9 = load i64, ptr %line, align 8, !dbg !450
  %eq10 = icmp eq i64 %cur_line8, %line9, !dbg !450
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !450
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !450
  br i1 %cond12, label %then13, label %else14, !dbg !450

while.end:                                        ; preds = %then13, %while.cond
  %cur_line33 = load i64, ptr %cur_line, align 8, !dbg !451
  %line34 = load i64, ptr %line, align 8, !dbg !451
  %ne = icmp ne i64 %cur_line33, %line34, !dbg !451
  %ne.i64 = zext i1 %ne to i64, !dbg !451
  %cond35 = trunc i64 %ne.i64 to i1, !dbg !451
  br i1 %cond35, label %then36, label %else37, !dbg !451

then13:                                           ; preds = %while.body
  br label %while.end, !dbg !452

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !452

merge15:                                          ; preds = %else14, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else14 ], !dbg !452
  %content16 = load ptr, ptr %content, align 8, !dbg !452
  %v.i6417 = ptrtoint ptr %content16 to i64, !dbg !452
  %pos18 = load i64, ptr %pos, align 8, !dbg !452
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !452
  %call20 = call i64 @byte_at(ptr %a.ptr19, i64 %pos18), !dbg !452
  %eq21 = icmp eq i64 %call20, 10, !dbg !452
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !452
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !452
  br i1 %cond23, label %then24, label %else25, !dbg !452

post.break:                                       ; No predecessors!
  br label %merge15, !dbg !452

then24:                                           ; preds = %merge15
  %cur_line27 = load i64, ptr %cur_line, align 8, !dbg !453
  %add = add i64 %cur_line27, 1, !dbg !453
  store i64 %add, ptr %cur_line, align 8, !dbg !453
  %pos28 = load i64, ptr %pos, align 8, !dbg !454
  %add29 = add i64 %pos28, 1, !dbg !454
  store i64 %add29, ptr %line_start, align 8, !dbg !454
  br label %merge26, !dbg !454

else25:                                           ; preds = %merge15
  br label %merge26, !dbg !454

merge26:                                          ; preds = %else25, %then24
  %ifval30 = phi i64 [ %add29, %then24 ], [ 0, %else25 ], !dbg !454
  %pos31 = load i64, ptr %pos, align 8, !dbg !451
  %add32 = add i64 %pos31, 1, !dbg !451
  store i64 %add32, ptr %pos, align 8, !dbg !451
  br label %while.cond, !dbg !451

then36:                                           ; preds = %while.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !455

else37:                                           ; preds = %while.end
  br label %merge38, !dbg !455

merge38:                                          ; preds = %else37
  %line_end = alloca i64, align 8, !dbg !456
  %line_start39 = load i64, ptr %line_start, align 8, !dbg !456
  store i64 %line_start39, ptr %line_end, align 8, !dbg !456
    #dbg_declare(ptr %line_end, !429, !DIExpression(), !457)
  br label %while.cond40, !dbg !458

while.cond40:                                     ; preds = %merge57, %merge38
  %line_end43 = load i64, ptr %line_end, align 8, !dbg !458
  %lt44 = icmp slt i64 %line_end43, %call5, !dbg !458
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !458
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !458
  br i1 %cond46, label %while.body41, label %while.end42, !dbg !458

while.body41:                                     ; preds = %while.cond40
  %content47 = load ptr, ptr %content, align 8, !dbg !458
  %v.i6448 = ptrtoint ptr %content47 to i64, !dbg !458
  %line_end49 = load i64, ptr %line_end, align 8, !dbg !458
  %a.ptr50 = inttoptr i64 %v.i6448 to ptr, !dbg !458
  %call51 = call i64 @byte_at(ptr %a.ptr50, i64 %line_end49), !dbg !458
  %eq52 = icmp eq i64 %call51, 10, !dbg !458
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !458
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !458
  br i1 %cond54, label %then55, label %else56, !dbg !458

while.end42:                                      ; preds = %then55, %while.cond40
  %content62 = load ptr, ptr %content, align 8, !dbg !459
  %v.i6463 = ptrtoint ptr %content62 to i64, !dbg !459
  %line_start64 = load i64, ptr %line_start, align 8, !dbg !459
  %line_end65 = load i64, ptr %line_end, align 8, !dbg !459
  %a.ptr66 = inttoptr i64 %v.i6463 to ptr, !dbg !459
  %call67 = call ptr @slice(ptr %a.ptr66, i64 %line_start64, i64 %line_end65), !dbg !459
  %r.i6468 = ptrtoint ptr %call67 to i64, !dbg !459
  %cur_text = alloca i64, align 8, !dbg !459
  store i64 %r.i6468, ptr %cur_text, align 8, !dbg !459
    #dbg_declare(ptr %cur_text, !430, !DIExpression(), !460)
  %module_path = alloca ptr, align 8, !dbg !461
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), ptr %module_path, align 8, !dbg !461
    #dbg_declare(ptr %module_path, !431, !DIExpression(), !462)
  %use_block = alloca ptr, align 8, !dbg !463
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), ptr %use_block, align 8, !dbg !463
    #dbg_declare(ptr %use_block, !432, !DIExpression(), !464)
  %a.ptr69 = inttoptr i64 %r.i6468 to ptr, !dbg !463
  %call70 = call i64 @is_use_line(ptr %a.ptr69), !dbg !463
  %eq71 = icmp eq i64 %call70, 1, !dbg !463
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !463
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !463
  br i1 %cond73, label %then74, label %else75, !dbg !463

then55:                                           ; preds = %while.body41
  br label %while.end42, !dbg !465

else56:                                           ; preds = %while.body41
  br label %merge57, !dbg !465

merge57:                                          ; preds = %else56, %post.break58
  %ifval59 = phi i64 [ 0, %post.break58 ], [ 0, %else56 ], !dbg !465
  %line_end60 = load i64, ptr %line_end, align 8, !dbg !466
  %add61 = add i64 %line_end60, 1, !dbg !466
  store i64 %add61, ptr %line_end, align 8, !dbg !466
  br label %while.cond40, !dbg !466

post.break58:                                     ; No predecessors!
  br label %merge57, !dbg !465

then74:                                           ; preds = %while.end42
  %a.ptr77 = inttoptr i64 %r.i6468 to ptr, !dbg !467
  %call78 = call ptr @extract_use_module(ptr %a.ptr77), !dbg !467
  %r.i6479 = ptrtoint ptr %call78 to i64, !dbg !467
  store i64 %r.i6479, ptr %module_path, align 8, !dbg !467
  %a.ptr80 = inttoptr i64 %r.i6468 to ptr, !dbg !467
  %call81 = call i64 @has_close_brace(ptr %a.ptr80), !dbg !467
  %eq82 = icmp eq i64 %call81, 1, !dbg !467
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !467
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !467
  br i1 %cond84, label %then85, label %else86, !dbg !467

else75:                                           ; preds = %while.end42
  %content95 = load ptr, ptr %content, align 8, !dbg !468
  %v.i6496 = ptrtoint ptr %content95 to i64, !dbg !468
  %line_start97 = load i64, ptr %line_start, align 8, !dbg !468
  %a.ptr98 = inttoptr i64 %v.i6496 to ptr, !dbg !468
  %call99 = call ptr @find_enclosing_use(ptr %a.ptr98, i64 %line_start97), !dbg !468
  %r.i64100 = ptrtoint ptr %call99 to i64, !dbg !468
  %result = alloca i64, align 8, !dbg !468
  store i64 %r.i64100, ptr %result, align 8, !dbg !468
    #dbg_declare(ptr %result, !433, !DIExpression(), !469)
  store i64 %r.i64100, ptr %module_path, align 8, !dbg !470
  %module_path101 = load ptr, ptr %module_path, align 8, !dbg !470
  %v.i64102 = ptrtoint ptr %module_path101 to i64, !dbg !470
  %call103 = call i64 @len(i64 %v.i64102), !dbg !470
  %gt = icmp sgt i64 %call103, 0, !dbg !470
  %gt.i64 = zext i1 %gt to i64, !dbg !470
  %cond104 = trunc i64 %gt.i64 to i1, !dbg !470
  br i1 %cond104, label %then105, label %else106, !dbg !470

merge76:                                          ; preds = %merge107, %merge87
  %ifval124 = phi i64 [ %ifval94, %merge87 ], [ %ifval123, %merge107 ], !dbg !471
  %module_path125 = load ptr, ptr %module_path, align 8, !dbg !471
  %v.i64126 = ptrtoint ptr %module_path125 to i64, !dbg !471
  %call127 = call i64 @len(i64 %v.i64126), !dbg !471
  %eq128 = icmp eq i64 %call127, 0, !dbg !471
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !471
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !471
  br i1 %cond130, label %then131, label %else132, !dbg !471

then85:                                           ; preds = %then74
  store i64 %r.i6468, ptr %use_block, align 8, !dbg !472
  br label %merge87, !dbg !472

else86:                                           ; preds = %then74
  %content88 = load ptr, ptr %content, align 8, !dbg !473
  %v.i6489 = ptrtoint ptr %content88 to i64, !dbg !473
  %line_start90 = load i64, ptr %line_start, align 8, !dbg !473
  %a.ptr91 = inttoptr i64 %v.i6489 to ptr, !dbg !473
  %call92 = call ptr @collect_use_block(ptr %a.ptr91, i64 %line_start90, i64 %call5), !dbg !473
  %r.i6493 = ptrtoint ptr %call92 to i64, !dbg !473
  store i64 %r.i6493, ptr %use_block, align 8, !dbg !473
  br label %merge87, !dbg !473

merge87:                                          ; preds = %else86, %then85
  %ifval94 = phi i64 [ %r.i6468, %then85 ], [ %r.i6493, %else86 ], !dbg !473
  br label %merge76, !dbg !473

then105:                                          ; preds = %else75
  %content108 = load ptr, ptr %content, align 8, !dbg !474
  %v.i64109 = ptrtoint ptr %content108 to i64, !dbg !474
  %line_start110 = load i64, ptr %line_start, align 8, !dbg !474
  %a.ptr111 = inttoptr i64 %v.i64109 to ptr, !dbg !474
  %call112 = call i64 @find_use_start(ptr %a.ptr111, i64 %line_start110), !dbg !474
  %use_start = alloca i64, align 8, !dbg !474
  store i64 %call112, ptr %use_start, align 8, !dbg !474
    #dbg_declare(ptr %use_start, !434, !DIExpression(), !475)
  %ge = icmp sge i64 %call112, 0, !dbg !474
  %ge.i64 = zext i1 %ge to i64, !dbg !474
  %cond113 = trunc i64 %ge.i64 to i1, !dbg !474
  br i1 %cond113, label %then114, label %else115, !dbg !474

else106:                                          ; preds = %else75
  br label %merge107, !dbg !471

merge107:                                         ; preds = %else106, %merge116
  %ifval123 = phi i64 [ %ifval122, %merge116 ], [ 0, %else106 ], !dbg !471
  br label %merge76, !dbg !471

then114:                                          ; preds = %then105
  %content117 = load ptr, ptr %content, align 8, !dbg !471
  %v.i64118 = ptrtoint ptr %content117 to i64, !dbg !471
  %a.ptr119 = inttoptr i64 %v.i64118 to ptr, !dbg !471
  %call120 = call ptr @collect_use_block(ptr %a.ptr119, i64 %call112, i64 %call5), !dbg !471
  %r.i64121 = ptrtoint ptr %call120 to i64, !dbg !471
  store i64 %r.i64121, ptr %use_block, align 8, !dbg !471
  br label %merge116, !dbg !471

else115:                                          ; preds = %then105
  br label %merge116, !dbg !471

merge116:                                         ; preds = %else115, %then114
  %ifval122 = phi i64 [ %r.i64121, %then114 ], [ 0, %else115 ], !dbg !471
  br label %merge107, !dbg !471

then131:                                          ; preds = %merge76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !476

else132:                                          ; preds = %merge76
  br label %merge133, !dbg !476

merge133:                                         ; preds = %else132
  %module_path134 = load ptr, ptr %module_path, align 8, !dbg !477
  %v.i64135 = ptrtoint ptr %module_path134 to i64, !dbg !477
  %a.ptr136 = inttoptr i64 %r.i64 to ptr, !dbg !477
  %a.ptr137 = inttoptr i64 %v.i64135 to ptr, !dbg !477
  %call138 = call ptr @resolve_and_check(ptr %a.ptr136, ptr %a.ptr137), !dbg !477
  %r.i64139 = ptrtoint ptr %call138 to i64, !dbg !477
  %file_path = alloca i64, align 8, !dbg !477
  store i64 %r.i64139, ptr %file_path, align 8, !dbg !477
    #dbg_declare(ptr %file_path, !435, !DIExpression(), !478)
  %call140 = call i64 @len(i64 %r.i64139), !dbg !477
  %eq141 = icmp eq i64 %call140, 0, !dbg !477
  %eq.i64142 = zext i1 %eq141 to i64, !dbg !477
  %cond143 = trunc i64 %eq.i64142 to i1, !dbg !477
  br i1 %cond143, label %then144, label %else145, !dbg !477

then144:                                          ; preds = %merge133
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !479

else145:                                          ; preds = %merge133
  br label %merge146, !dbg !479

merge146:                                         ; preds = %else145
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), i64 %r.i64139), !dbg !480
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !480
  %file_uri = alloca i64, align 8, !dbg !480
  store i64 %concat.i64, ptr %file_uri, align 8, !dbg !480
    #dbg_declare(ptr %file_uri, !436, !DIExpression(), !481)
  %use_block147 = load ptr, ptr %use_block, align 8, !dbg !480
  %v.i64148 = ptrtoint ptr %use_block147 to i64, !dbg !480
  %call149 = call i64 @len(i64 %v.i64148), !dbg !480
  %gt150 = icmp sgt i64 %call149, 0, !dbg !480
  %gt.i64151 = zext i1 %gt150 to i64, !dbg !480
  %cond152 = trunc i64 %gt.i64151 to i1, !dbg !480
  br i1 %cond152, label %then153, label %else154, !dbg !480

then153:                                          ; preds = %merge146
  %use_block156 = load ptr, ptr %use_block, align 8, !dbg !480
  %v.i64157 = ptrtoint ptr %use_block156 to i64, !dbg !480
  %word158 = load ptr, ptr %word, align 8, !dbg !480
  %v.i64159 = ptrtoint ptr %word158 to i64, !dbg !480
  %a.ptr160 = inttoptr i64 %v.i64157 to ptr, !dbg !480
  %a.ptr161 = inttoptr i64 %v.i64159 to ptr, !dbg !480
  %call162 = call i64 @use_has_symbol(ptr %a.ptr160, ptr %a.ptr161), !dbg !480
  %eq163 = icmp eq i64 %call162, 1, !dbg !480
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !480
  %cond165 = trunc i64 %eq.i64164 to i1, !dbg !480
  br i1 %cond165, label %then166, label %else167, !dbg !480

else154:                                          ; preds = %merge146
  br label %merge155, !dbg !482

merge155:                                         ; preds = %else154, %merge168
  %ifval196 = phi i64 [ %ifval195, %merge168 ], [ 0, %else154 ], !dbg !482
  %a.ptr197 = inttoptr i64 %concat.i64 to ptr, !dbg !483
  %call198 = call ptr @format_loc(ptr %a.ptr197, i64 0, i64 0, i64 0), !dbg !483
  %r.i64199 = ptrtoint ptr %call198 to i64, !dbg !483
  %ret.ptr200 = inttoptr i64 %r.i64199 to ptr, !dbg !483
  ret ptr %ret.ptr200, !dbg !483

then166:                                          ; preds = %then153
  %a.ptr169 = inttoptr i64 %r.i64139 to ptr, !dbg !484
  %call170 = call ptr @lsp_read_file(ptr %a.ptr169), !dbg !484
  %r.i64171 = ptrtoint ptr %call170 to i64, !dbg !484
  %file_content = alloca i64, align 8, !dbg !484
  store i64 %r.i64171, ptr %file_content, align 8, !dbg !484
    #dbg_declare(ptr %file_content, !437, !DIExpression(), !485)
  %call172 = call i64 @len(i64 %r.i64171), !dbg !484
  %gt173 = icmp sgt i64 %call172, 0, !dbg !484
  %gt.i64174 = zext i1 %gt173 to i64, !dbg !484
  %cond175 = trunc i64 %gt.i64174 to i1, !dbg !484
  br i1 %cond175, label %then176, label %else177, !dbg !484

else167:                                          ; preds = %then153
  br label %merge168, !dbg !482

merge168:                                         ; preds = %else167, %merge178
  %ifval195 = phi i64 [ %ifval194, %merge178 ], [ 0, %else167 ], !dbg !482
  br label %merge155, !dbg !482

then176:                                          ; preds = %then166
  %word179 = load ptr, ptr %word, align 8, !dbg !486
  %v.i64180 = ptrtoint ptr %word179 to i64, !dbg !486
  %a.ptr181 = inttoptr i64 %r.i64171 to ptr, !dbg !486
  %a.ptr182 = inttoptr i64 %concat.i64 to ptr, !dbg !486
  %a.ptr183 = inttoptr i64 %v.i64180 to ptr, !dbg !486
  %call184 = call ptr @scan_and_find(ptr %a.ptr181, ptr %a.ptr182, ptr %a.ptr183), !dbg !486
  %r.i64185 = ptrtoint ptr %call184 to i64, !dbg !486
  %result186 = alloca i64, align 8, !dbg !486
  store i64 %r.i64185, ptr %result186, align 8, !dbg !486
    #dbg_declare(ptr %result186, !438, !DIExpression(), !487)
  %call187 = call i64 @len(i64 %r.i64185), !dbg !486
  %gt188 = icmp sgt i64 %call187, 0, !dbg !486
  %gt.i64189 = zext i1 %gt188 to i64, !dbg !486
  %cond190 = trunc i64 %gt.i64189 to i1, !dbg !486
  br i1 %cond190, label %then191, label %else192, !dbg !486

else177:                                          ; preds = %then166
  br label %merge178, !dbg !482

merge178:                                         ; preds = %else177, %merge193
  %ifval194 = phi i64 [ 0, %merge193 ], [ 0, %else177 ], !dbg !482
  br label %merge168, !dbg !482

then191:                                          ; preds = %then176
  %ret.ptr = inttoptr i64 %r.i64185 to ptr, !dbg !482
  ret ptr %ret.ptr, !dbg !482

else192:                                          ; preds = %then176
  br label %merge193, !dbg !482

merge193:                                         ; preds = %else192
  br label %merge178, !dbg !482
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
!13 = !DILocation(line: 34, scope: !2)
!14 = !DILocation(line: 35, column: 5, scope: !2)
!15 = !DILocation(line: 35, scope: !2)
!16 = !DILocation(line: 36, column: 17, scope: !2)
!17 = !DILocation(line: 37, column: 5, scope: !2)
!18 = !DILocation(line: 37, scope: !2)
!19 = !DILocation(line: 41, column: 9, scope: !2)
!20 = !DILocation(line: 43, column: 5, scope: !2)
!21 = !DILocation(line: 43, scope: !2)
!22 = !DILocation(line: 46, column: 9, scope: !2)
!23 = !DILocation(line: 48, column: 5, scope: !2)
!24 = !DILocation(line: 48, scope: !2)
!25 = !DILocation(line: 51, column: 25, scope: !2)
!26 = !DILocation(line: 50, column: 26, scope: !2)
!27 = !DILocation(line: 52, column: 5, scope: !2)
!28 = distinct !DISubprogram(name: "lsp_file_exists", linkageName: "lsp_file_exists", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31}
!30 = !DILocalVariable(name: "cstr", scope: !28, file: !1, line: 57, type: !7)
!31 = !DILocalVariable(name: "fd", scope: !28, file: !1, line: 58, type: !7)
!32 = !DILocation(line: 57, column: 5, scope: !28)
!33 = !DILocation(line: 57, scope: !28)
!34 = !DILocation(line: 58, column: 5, scope: !28)
!35 = !DILocation(line: 58, scope: !28)
!36 = !DILocation(line: 59, column: 17, scope: !28)
!37 = !DILocation(line: 61, column: 5, scope: !28)
!38 = distinct !DISubprogram(name: "find_last", linkageName: "find_last", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41, !42, !43, !44}
!40 = !DILocalVariable(name: "text_len", scope: !38, file: !1, line: 70, type: !7)
!41 = !DILocalVariable(name: "mark_len", scope: !38, file: !1, line: 71, type: !7)
!42 = !DILocalVariable(name: "i", scope: !38, file: !1, line: 73, type: !7)
!43 = !DILocalVariable(name: "j", scope: !38, file: !1, line: 75, type: !7)
!44 = !DILocalVariable(name: "ok", scope: !38, file: !1, line: 76, type: !7)
!45 = !DILocation(line: 70, column: 5, scope: !38)
!46 = !DILocation(line: 70, scope: !38)
!47 = !DILocation(line: 71, column: 5, scope: !38)
!48 = !DILocation(line: 71, scope: !38)
!49 = !DILocation(line: 72, column: 30, scope: !38)
!50 = !DILocation(line: 73, column: 5, scope: !38)
!51 = !DILocation(line: 73, scope: !38)
!52 = !DILocation(line: 74, column: 5, scope: !38)
!53 = !DILocation(line: 75, column: 9, scope: !38)
!54 = !DILocation(line: 75, scope: !38)
!55 = !DILocation(line: 76, column: 9, scope: !38)
!56 = !DILocation(line: 76, scope: !38)
!57 = !DILocation(line: 77, column: 9, scope: !38)
!58 = !DILocation(line: 88, column: 5, scope: !38)
!59 = !DILocation(line: 82, column: 19, scope: !38)
!60 = !DILocation(line: 79, column: 20, scope: !38)
!61 = !DILocation(line: 80, column: 19, scope: !38)
!62 = !DILocation(line: 85, column: 22, scope: !38)
!63 = !DILocation(line: 86, column: 11, scope: !38)
!64 = distinct !DISubprogram(name: "extract_src_root", linkageName: "extract_src_root", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70, !71, !72, !73}
!66 = !DILocalVariable(name: "uri_len", scope: !64, file: !1, line: 96, type: !7)
!67 = !DILocalVariable(name: "path", scope: !64, file: !1, line: 99, type: !7)
!68 = !DILocalVariable(name: "path_len", scope: !64, file: !1, line: 100, type: !7)
!69 = !DILocalVariable(name: "src_pos", scope: !64, file: !1, line: 103, type: !7)
!70 = !DILocalVariable(name: "tests_pos", scope: !64, file: !1, line: 108, type: !7)
!71 = !DILocalVariable(name: "prefix", scope: !64, file: !1, line: 110, type: !7)
!72 = !DILocalVariable(name: "bridge_pos", scope: !64, file: !1, line: 114, type: !7)
!73 = !DILocalVariable(name: "prefix", scope: !64, file: !1, line: 116, type: !7)
!74 = !DILocation(line: 96, column: 5, scope: !64)
!75 = !DILocation(line: 96, scope: !64)
!76 = !DILocation(line: 97, column: 23, scope: !64)
!77 = !DILocation(line: 99, column: 5, scope: !64)
!78 = !DILocation(line: 99, scope: !64)
!79 = !DILocation(line: 100, column: 5, scope: !64)
!80 = !DILocation(line: 100, scope: !64)
!81 = !DILocation(line: 101, column: 23, scope: !64)
!82 = !DILocation(line: 103, column: 5, scope: !64)
!83 = !DILocation(line: 103, scope: !64)
!84 = !DILocation(line: 105, column: 9, scope: !64)
!85 = !DILocation(line: 108, column: 5, scope: !64)
!86 = !DILocation(line: 108, scope: !64)
!87 = !DILocation(line: 110, column: 9, scope: !64)
!88 = !DILocation(line: 110, scope: !64)
!89 = !DILocation(line: 111, column: 9, scope: !64)
!90 = !DILocation(line: 114, column: 5, scope: !64)
!91 = !DILocation(line: 114, scope: !64)
!92 = !DILocation(line: 116, column: 9, scope: !64)
!93 = !DILocation(line: 116, scope: !64)
!94 = !DILocation(line: 117, column: 9, scope: !64)
!95 = !DILocation(line: 119, column: 5, scope: !64)
!96 = distinct !DISubprogram(name: "skip_to_use", linkageName: "skip_to_use", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99}
!98 = !DILocalVariable(name: "len", scope: !96, file: !1, line: 129, type: !7)
!99 = !DILocalVariable(name: "i", scope: !96, file: !1, line: 130, type: !7)
!100 = !DILocation(line: 129, column: 5, scope: !96)
!101 = !DILocation(line: 129, scope: !96)
!102 = !DILocation(line: 130, column: 5, scope: !96)
!103 = !DILocation(line: 130, scope: !96)
!104 = !DILocation(line: 131, column: 5, scope: !96)
!105 = !DILocation(line: 133, column: 11, scope: !96)
!106 = !DILocation(line: 132, column: 37, scope: !96)
!107 = !DILocation(line: 135, column: 22, scope: !96)
!108 = !DILocation(line: 137, column: 34, scope: !96)
!109 = !DILocation(line: 138, column: 38, scope: !96)
!110 = !DILocation(line: 139, column: 38, scope: !96)
!111 = !DILocation(line: 140, column: 37, scope: !96)
!112 = !DILocation(line: 141, column: 5, scope: !96)
!113 = distinct !DISubprogram(name: "is_use_line", linkageName: "is_use_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 146, column: 33, scope: !113)
!115 = !DILocation(line: 147, column: 5, scope: !113)
!116 = distinct !DISubprogram(name: "extract_use_module", linkageName: "extract_use_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119, !120, !121, !122}
!118 = !DILocalVariable(name: "after_use", scope: !116, file: !1, line: 153, type: !7)
!119 = !DILocalVariable(name: "len", scope: !116, file: !1, line: 155, type: !7)
!120 = !DILocalVariable(name: "i", scope: !116, file: !1, line: 156, type: !7)
!121 = !DILocalVariable(name: "start", scope: !116, file: !1, line: 158, type: !7)
!122 = !DILocalVariable(name: "c", scope: !116, file: !1, line: 160, type: !7)
!123 = !DILocation(line: 153, column: 5, scope: !116)
!124 = !DILocation(line: 153, scope: !116)
!125 = !DILocation(line: 154, column: 24, scope: !116)
!126 = !DILocation(line: 155, column: 5, scope: !116)
!127 = !DILocation(line: 155, scope: !116)
!128 = !DILocation(line: 156, column: 5, scope: !116)
!129 = !DILocation(line: 156, scope: !116)
!130 = !DILocation(line: 158, column: 5, scope: !116)
!131 = !DILocation(line: 158, scope: !116)
!132 = !DILocation(line: 159, column: 5, scope: !116)
!133 = !DILocation(line: 160, column: 9, scope: !116)
!134 = !DILocation(line: 160, scope: !116)
!135 = !DILocation(line: 163, column: 11, scope: !116)
!136 = !DILocation(line: 161, column: 22, scope: !116)
!137 = !DILocation(line: 162, column: 23, scope: !116)
!138 = !DILocation(line: 165, column: 21, scope: !116)
!139 = !DILocation(line: 166, column: 5, scope: !116)
!140 = distinct !DISubprogram(name: "use_has_symbol", linkageName: "use_has_symbol", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146, !147}
!142 = !DILocalVariable(name: "len", scope: !140, file: !1, line: 172, type: !7)
!143 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 174, type: !7)
!144 = !DILocalVariable(name: "c", scope: !140, file: !1, line: 184, type: !7)
!145 = !DILocalVariable(name: "id_start", scope: !140, file: !1, line: 200, type: !7)
!146 = !DILocalVariable(name: "ic", scope: !140, file: !1, line: 202, type: !7)
!147 = !DILocalVariable(name: "id", scope: !140, file: !1, line: 209, type: !7)
!148 = !DILocation(line: 172, column: 5, scope: !140)
!149 = !DILocation(line: 172, scope: !140)
!150 = !DILocation(line: 174, column: 5, scope: !140)
!151 = !DILocation(line: 174, scope: !140)
!152 = !DILocation(line: 175, column: 5, scope: !140)
!153 = !DILocation(line: 177, column: 11, scope: !140)
!154 = !DILocation(line: 176, column: 38, scope: !140)
!155 = !DILocation(line: 179, column: 19, scope: !140)
!156 = !DILocation(line: 180, column: 7, scope: !140)
!157 = !DILocation(line: 183, column: 5, scope: !140)
!158 = !DILocation(line: 184, column: 9, scope: !140)
!159 = !DILocation(line: 184, scope: !140)
!160 = !DILocation(line: 212, column: 5, scope: !140)
!161 = !DILocation(line: 185, column: 23, scope: !140)
!162 = !DILocation(line: 188, column: 15, scope: !140)
!163 = !DILocation(line: 189, column: 13, scope: !140)
!164 = !DILocation(line: 192, column: 15, scope: !140)
!165 = !DILocation(line: 193, column: 13, scope: !140)
!166 = !DILocation(line: 196, column: 15, scope: !140)
!167 = !DILocation(line: 197, column: 13, scope: !140)
!168 = !DILocation(line: 200, column: 9, scope: !140)
!169 = !DILocation(line: 200, scope: !140)
!170 = !DILocation(line: 201, column: 9, scope: !140)
!171 = !DILocation(line: 202, column: 13, scope: !140)
!172 = !DILocation(line: 202, scope: !140)
!173 = !DILocation(line: 209, column: 9, scope: !140)
!174 = !DILocation(line: 209, scope: !140)
!175 = !DILocation(line: 203, column: 27, scope: !140)
!176 = !DILocation(line: 204, column: 27, scope: !140)
!177 = !DILocation(line: 205, column: 28, scope: !140)
!178 = !DILocation(line: 206, column: 27, scope: !140)
!179 = !DILocation(line: 207, column: 15, scope: !140)
!180 = !DILocation(line: 210, column: 38, scope: !140)
!181 = distinct !DISubprogram(name: "has_close_brace", linkageName: "has_close_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184}
!183 = !DILocalVariable(name: "slen", scope: !181, file: !1, line: 217, type: !7)
!184 = !DILocalVariable(name: "i", scope: !181, file: !1, line: 218, type: !7)
!185 = !DILocation(line: 217, column: 5, scope: !181)
!186 = !DILocation(line: 217, scope: !181)
!187 = !DILocation(line: 218, column: 5, scope: !181)
!188 = !DILocation(line: 218, scope: !181)
!189 = !DILocation(line: 219, column: 5, scope: !181)
!190 = !DILocation(line: 223, column: 5, scope: !181)
!191 = !DILocation(line: 220, column: 35, scope: !181)
!192 = !DILocation(line: 221, column: 11, scope: !181)
!193 = distinct !DISubprogram(name: "find_close_brace", linkageName: "find_close_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195}
!195 = !DILocalVariable(name: "i", scope: !193, file: !1, line: 228, type: !7)
!196 = !DILocation(line: 228, column: 5, scope: !193)
!197 = !DILocation(line: 228, scope: !193)
!198 = !DILocation(line: 229, column: 5, scope: !193)
!199 = !DILocation(line: 233, column: 5, scope: !193)
!200 = !DILocation(line: 230, column: 41, scope: !193)
!201 = !DILocation(line: 231, column: 11, scope: !193)
!202 = distinct !DISubprogram(name: "collect_use_block", linkageName: "collect_use_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204}
!204 = !DILocalVariable(name: "end", scope: !202, file: !1, line: 239, type: !7)
!205 = !DILocation(line: 239, column: 5, scope: !202)
!206 = !DILocation(line: 239, scope: !202)
!207 = !DILocation(line: 240, column: 23, scope: !202)
!208 = !DILocation(line: 241, column: 5, scope: !202)
!209 = distinct !DISubprogram(name: "find_import_module", linkageName: "find_import_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211, !212, !213, !214, !215, !216, !217, !218}
!211 = !DILocalVariable(name: "total", scope: !209, file: !1, line: 251, type: !7)
!212 = !DILocalVariable(name: "pos", scope: !209, file: !1, line: 252, type: !7)
!213 = !DILocalVariable(name: "line_start", scope: !209, file: !1, line: 253, type: !7)
!214 = !DILocalVariable(name: "at_end", scope: !209, file: !1, line: 256, type: !7)
!215 = !DILocalVariable(name: "is_newline", scope: !209, file: !1, line: 257, type: !7)
!216 = !DILocalVariable(name: "line", scope: !209, file: !1, line: 270, type: !7)
!217 = !DILocalVariable(name: "block", scope: !209, file: !1, line: 279, type: !7)
!218 = !DILocalVariable(name: "close_pos", scope: !209, file: !1, line: 284, type: !7)
!219 = !DILocation(line: 251, column: 5, scope: !209)
!220 = !DILocation(line: 251, scope: !209)
!221 = !DILocation(line: 252, column: 5, scope: !209)
!222 = !DILocation(line: 252, scope: !209)
!223 = !DILocation(line: 253, column: 5, scope: !209)
!224 = !DILocation(line: 253, scope: !209)
!225 = !DILocation(line: 255, column: 5, scope: !209)
!226 = !DILocation(line: 256, column: 9, scope: !209)
!227 = !DILocation(line: 256, scope: !209)
!228 = !DILocation(line: 257, column: 9, scope: !209)
!229 = !DILocation(line: 257, scope: !209)
!230 = !DILocation(line: 296, column: 5, scope: !209)
!231 = !DILocation(line: 259, column: 57, scope: !209)
!232 = !DILocation(line: 264, column: 17, scope: !209)
!233 = !DILocation(line: 263, column: 21, scope: !209)
!234 = !DILocation(line: 270, column: 13, scope: !209)
!235 = !DILocation(line: 270, scope: !209)
!236 = !DILocation(line: 287, column: 36, scope: !209)
!237 = !DILocation(line: 293, column: 13, scope: !209)
!238 = !DILocation(line: 294, column: 20, scope: !209)
!239 = !DILocation(line: 279, column: 21, scope: !209)
!240 = !DILocation(line: 279, scope: !209)
!241 = !DILocation(line: 275, column: 25, scope: !209)
!242 = !DILocation(line: 281, column: 25, scope: !209)
!243 = !DILocation(line: 284, column: 21, scope: !209)
!244 = !DILocation(line: 284, scope: !209)
!245 = !DILocation(line: 286, column: 29, scope: !209)
!246 = distinct !DISubprogram(name: "resolve_module_path", linkageName: "resolve_module_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248, !249, !250, !251, !252}
!248 = !DILocalVariable(name: "mlen", scope: !246, file: !1, line: 307, type: !7)
!249 = !DILocalVariable(name: "dot_pos", scope: !246, file: !1, line: 311, type: !7)
!250 = !DILocalVariable(name: "i", scope: !246, file: !1, line: 312, type: !7)
!251 = !DILocalVariable(name: "dir", scope: !246, file: !1, line: 327, type: !7)
!252 = !DILocalVariable(name: "file", scope: !246, file: !1, line: 328, type: !7)
!253 = !DILocation(line: 307, column: 5, scope: !246)
!254 = !DILocation(line: 307, scope: !246)
!255 = !DILocation(line: 308, column: 20, scope: !246)
!256 = !DILocation(line: 311, column: 5, scope: !246)
!257 = !DILocation(line: 311, scope: !246)
!258 = !DILocation(line: 312, column: 5, scope: !246)
!259 = !DILocation(line: 312, scope: !246)
!260 = !DILocation(line: 313, column: 5, scope: !246)
!261 = !DILocation(line: 318, column: 11, scope: !246)
!262 = !DILocation(line: 315, column: 21, scope: !246)
!263 = !DILocation(line: 316, column: 13, scope: !246)
!264 = !DILocation(line: 323, column: 9, scope: !246)
!265 = !DILocation(line: 327, column: 5, scope: !246)
!266 = !DILocation(line: 327, scope: !246)
!267 = !DILocation(line: 328, column: 5, scope: !246)
!268 = !DILocation(line: 328, scope: !246)
!269 = !DILocation(line: 329, column: 5, scope: !246)
!270 = distinct !DISubprogram(name: "try_find_in_dirs", linkageName: "try_find_in_dirs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !271)
!271 = !{!272}
!272 = !DILocalVariable(name: "path", scope: !270, file: !1, line: 335, type: !7)
!273 = !DILocation(line: 335, column: 5, scope: !270)
!274 = !DILocation(line: 335, scope: !270)
!275 = !DILocation(line: 336, column: 37, scope: !270)
!276 = !DILocation(line: 337, column: 10, scope: !270)
!277 = !DILocation(line: 338, column: 37, scope: !270)
!278 = !DILocation(line: 339, column: 10, scope: !270)
!279 = !DILocation(line: 340, column: 37, scope: !270)
!280 = !DILocation(line: 341, column: 10, scope: !270)
!281 = !DILocation(line: 342, column: 37, scope: !270)
!282 = !DILocation(line: 343, column: 10, scope: !270)
!283 = !DILocation(line: 344, column: 37, scope: !270)
!284 = !DILocation(line: 345, column: 10, scope: !270)
!285 = !DILocation(line: 346, column: 37, scope: !270)
!286 = !DILocation(line: 347, column: 10, scope: !270)
!287 = !DILocation(line: 348, column: 37, scope: !270)
!288 = !DILocation(line: 349, column: 10, scope: !270)
!289 = !DILocation(line: 350, column: 37, scope: !270)
!290 = !DILocation(line: 351, column: 10, scope: !270)
!291 = !DILocation(line: 352, column: 37, scope: !270)
!292 = !DILocation(line: 353, column: 10, scope: !270)
!293 = !DILocation(line: 354, column: 37, scope: !270)
!294 = !DILocation(line: 355, column: 10, scope: !270)
!295 = !DILocation(line: 356, column: 37, scope: !270)
!296 = !DILocation(line: 357, column: 10, scope: !270)
!297 = !DILocation(line: 358, column: 37, scope: !270)
!298 = !DILocation(line: 359, column: 10, scope: !270)
!299 = !DILocation(line: 360, column: 37, scope: !270)
!300 = !DILocation(line: 361, column: 10, scope: !270)
!301 = !DILocation(line: 362, column: 37, scope: !270)
!302 = !DILocation(line: 363, column: 10, scope: !270)
!303 = !DILocation(line: 364, column: 37, scope: !270)
!304 = !DILocation(line: 365, column: 10, scope: !270)
!305 = !DILocation(line: 366, column: 37, scope: !270)
!306 = !DILocation(line: 367, column: 10, scope: !270)
!307 = !DILocation(line: 368, column: 37, scope: !270)
!308 = !DILocation(line: 369, column: 5, scope: !270)
!309 = distinct !DISubprogram(name: "is_single_segment", linkageName: "is_single_segment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !310)
!310 = !{!311, !312}
!311 = !DILocalVariable(name: "mlen", scope: !309, file: !1, line: 374, type: !7)
!312 = !DILocalVariable(name: "i", scope: !309, file: !1, line: 375, type: !7)
!313 = !DILocation(line: 374, column: 5, scope: !309)
!314 = !DILocation(line: 374, scope: !309)
!315 = !DILocation(line: 375, column: 5, scope: !309)
!316 = !DILocation(line: 375, scope: !309)
!317 = !DILocation(line: 376, column: 5, scope: !309)
!318 = !DILocation(line: 380, column: 5, scope: !309)
!319 = !DILocation(line: 377, column: 44, scope: !309)
!320 = !DILocation(line: 378, column: 11, scope: !309)
!321 = distinct !DISubprogram(name: "resolve_and_check", linkageName: "resolve_and_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !322)
!322 = !{!323, !324}
!323 = !DILocalVariable(name: "file_path", scope: !321, file: !1, line: 385, type: !7)
!324 = !DILocalVariable(name: "found", scope: !321, file: !1, line: 389, type: !7)
!325 = !DILocation(line: 385, column: 5, scope: !321)
!326 = !DILocation(line: 385, scope: !321)
!327 = !DILocation(line: 386, column: 42, scope: !321)
!328 = !DILocation(line: 389, column: 9, scope: !321)
!329 = !DILocation(line: 389, scope: !321)
!330 = !DILocation(line: 390, column: 30, scope: !321)
!331 = !DILocation(line: 392, column: 5, scope: !321)
!332 = distinct !DISubprogram(name: "format_loc", linkageName: "format_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !333)
!333 = !{!334, !335, !336, !337, !338, !339, !340, !341}
!334 = !DILocalVariable(name: "u", scope: !332, file: !1, line: 401, type: !7)
!335 = !DILocalVariable(name: "sl", scope: !332, file: !1, line: 402, type: !7)
!336 = !DILocalVariable(name: "sc", scope: !332, file: !1, line: 403, type: !7)
!337 = !DILocalVariable(name: "el", scope: !332, file: !1, line: 404, type: !7)
!338 = !DILocalVariable(name: "ec", scope: !332, file: !1, line: 405, type: !7)
!339 = !DILocalVariable(name: "s_obj", scope: !332, file: !1, line: 406, type: !7)
!340 = !DILocalVariable(name: "e_obj", scope: !332, file: !1, line: 407, type: !7)
!341 = !DILocalVariable(name: "rng", scope: !332, file: !1, line: 408, type: !7)
!342 = !DILocation(line: 401, column: 5, scope: !332)
!343 = !DILocation(line: 401, scope: !332)
!344 = !DILocation(line: 402, column: 5, scope: !332)
!345 = !DILocation(line: 402, scope: !332)
!346 = !DILocation(line: 403, column: 5, scope: !332)
!347 = !DILocation(line: 403, scope: !332)
!348 = !DILocation(line: 404, column: 5, scope: !332)
!349 = !DILocation(line: 404, scope: !332)
!350 = !DILocation(line: 405, column: 5, scope: !332)
!351 = !DILocation(line: 405, scope: !332)
!352 = !DILocation(line: 406, column: 5, scope: !332)
!353 = !DILocation(line: 406, scope: !332)
!354 = !DILocation(line: 407, column: 5, scope: !332)
!355 = !DILocation(line: 407, scope: !332)
!356 = !DILocation(line: 408, column: 5, scope: !332)
!357 = !DILocation(line: 408, scope: !332)
!358 = !DILocation(line: 409, column: 5, scope: !332)
!359 = distinct !DISubprogram(name: "cross_file_definition", linkageName: "cross_file_definition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !360)
!360 = !{!361, !362, !363, !364, !365}
!361 = !DILocalVariable(name: "src_root", scope: !359, file: !1, line: 418, type: !7)
!362 = !DILocalVariable(name: "module_path", scope: !359, file: !1, line: 421, type: !7)
!363 = !DILocalVariable(name: "file_path", scope: !359, file: !1, line: 424, type: !7)
!364 = !DILocalVariable(name: "file_content", scope: !359, file: !1, line: 427, type: !7)
!365 = !DILocalVariable(name: "file_uri", scope: !359, file: !1, line: 430, type: !7)
!366 = !DILocation(line: 418, column: 5, scope: !359)
!367 = !DILocation(line: 418, scope: !359)
!368 = !DILocation(line: 419, column: 30, scope: !359)
!369 = !DILocation(line: 421, column: 5, scope: !359)
!370 = !DILocation(line: 421, scope: !359)
!371 = !DILocation(line: 422, column: 33, scope: !359)
!372 = !DILocation(line: 424, column: 5, scope: !359)
!373 = !DILocation(line: 424, scope: !359)
!374 = !DILocation(line: 425, column: 31, scope: !359)
!375 = !DILocation(line: 427, column: 5, scope: !359)
!376 = !DILocation(line: 427, scope: !359)
!377 = !DILocation(line: 428, column: 34, scope: !359)
!378 = !DILocation(line: 430, column: 5, scope: !359)
!379 = !DILocation(line: 430, scope: !359)
!380 = !DILocation(line: 431, column: 5, scope: !359)
!381 = distinct !DISubprogram(name: "find_enclosing_use", linkageName: "find_enclosing_use", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !382)
!382 = !{!383, !384, !385, !386, !387}
!383 = !DILocalVariable(name: "i", scope: !381, file: !1, line: 438, type: !7)
!384 = !DILocalVariable(name: "line_text", scope: !381, file: !1, line: 443, type: !7)
!385 = !DILocalVariable(name: "prev_start", scope: !381, file: !1, line: 452, type: !7)
!386 = !DILocalVariable(name: "prev_line", scope: !381, file: !1, line: 453, type: !7)
!387 = !DILocalVariable(name: "j", scope: !381, file: !1, line: 461, type: !7)
!388 = !DILocation(line: 438, column: 5, scope: !381)
!389 = !DILocation(line: 438, scope: !381)
!390 = !DILocation(line: 439, column: 5, scope: !381)
!391 = !DILocation(line: 469, column: 5, scope: !381)
!392 = !DILocation(line: 443, column: 13, scope: !381)
!393 = !DILocation(line: 443, scope: !381)
!394 = !DILocation(line: 449, column: 13, scope: !381)
!395 = !DILocation(line: 446, column: 21, scope: !381)
!396 = !DILocation(line: 452, column: 13, scope: !381)
!397 = !DILocation(line: 452, scope: !381)
!398 = !DILocation(line: 453, column: 13, scope: !381)
!399 = !DILocation(line: 453, scope: !381)
!400 = !DILocation(line: 464, column: 19, scope: !381)
!401 = !DILocation(line: 467, column: 11, scope: !381)
!402 = !DILocation(line: 458, column: 17, scope: !381)
!403 = !DILocation(line: 461, column: 13, scope: !381)
!404 = !DILocation(line: 461, scope: !381)
!405 = !DILocation(line: 462, column: 13, scope: !381)
!406 = !DILocation(line: 456, column: 21, scope: !381)
!407 = !DILocation(line: 463, column: 49, scope: !381)
!408 = distinct !DISubprogram(name: "find_use_start", linkageName: "find_use_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !409)
!409 = !{!410, !411}
!410 = !DILocalVariable(name: "i", scope: !408, file: !1, line: 475, type: !7)
!411 = !DILocalVariable(name: "line", scope: !408, file: !1, line: 482, type: !7)
!412 = !DILocation(line: 475, column: 5, scope: !408)
!413 = !DILocation(line: 475, scope: !408)
!414 = !DILocation(line: 476, column: 5, scope: !408)
!415 = !DILocation(line: 487, column: 5, scope: !408)
!416 = !DILocation(line: 479, column: 13, scope: !408)
!417 = !DILocation(line: 478, column: 59, scope: !408)
!418 = !DILocation(line: 482, column: 13, scope: !408)
!419 = !DILocation(line: 482, scope: !408)
!420 = !DILocation(line: 483, column: 41, scope: !408)
!421 = !DILocation(line: 485, column: 11, scope: !408)
!422 = distinct !DISubprogram(name: "use_line_goto", linkageName: "use_line_goto", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !423)
!423 = !{!424, !425, !426, !427, !428, !429, !430, !431, !432, !433, !434, !435, !436, !437, !438}
!424 = !DILocalVariable(name: "src_root", scope: !422, file: !1, line: 495, type: !7)
!425 = !DILocalVariable(name: "total", scope: !422, file: !1, line: 499, type: !7)
!426 = !DILocalVariable(name: "pos", scope: !422, file: !1, line: 500, type: !7)
!427 = !DILocalVariable(name: "cur_line", scope: !422, file: !1, line: 501, type: !7)
!428 = !DILocalVariable(name: "line_start", scope: !422, file: !1, line: 502, type: !7)
!429 = !DILocalVariable(name: "line_end", scope: !422, file: !1, line: 512, type: !7)
!430 = !DILocalVariable(name: "cur_text", scope: !422, file: !1, line: 517, type: !7)
!431 = !DILocalVariable(name: "module_path", scope: !422, file: !1, line: 520, type: !7)
!432 = !DILocalVariable(name: "use_block", scope: !422, file: !1, line: 521, type: !7)
!433 = !DILocalVariable(name: "result", scope: !422, file: !1, line: 532, type: !7)
!434 = !DILocalVariable(name: "use_start", scope: !422, file: !1, line: 536, type: !7)
!435 = !DILocalVariable(name: "file_path", scope: !422, file: !1, line: 545, type: !7)
!436 = !DILocalVariable(name: "file_uri", scope: !422, file: !1, line: 548, type: !7)
!437 = !DILocalVariable(name: "file_content", scope: !422, file: !1, line: 553, type: !7)
!438 = !DILocalVariable(name: "result", scope: !422, file: !1, line: 555, type: !7)
!439 = !DILocation(line: 495, column: 5, scope: !422)
!440 = !DILocation(line: 495, scope: !422)
!441 = !DILocation(line: 496, column: 30, scope: !422)
!442 = !DILocation(line: 499, column: 5, scope: !422)
!443 = !DILocation(line: 499, scope: !422)
!444 = !DILocation(line: 500, column: 5, scope: !422)
!445 = !DILocation(line: 500, scope: !422)
!446 = !DILocation(line: 501, column: 5, scope: !422)
!447 = !DILocation(line: 501, scope: !422)
!448 = !DILocation(line: 502, column: 5, scope: !422)
!449 = !DILocation(line: 502, scope: !422)
!450 = !DILocation(line: 503, column: 5, scope: !422)
!451 = !DILocation(line: 509, column: 13, scope: !422)
!452 = !DILocation(line: 504, column: 31, scope: !422)
!453 = !DILocation(line: 506, column: 22, scope: !422)
!454 = !DILocation(line: 507, column: 24, scope: !422)
!455 = !DILocation(line: 511, column: 27, scope: !422)
!456 = !DILocation(line: 512, column: 5, scope: !422)
!457 = !DILocation(line: 512, scope: !422)
!458 = !DILocation(line: 513, column: 5, scope: !422)
!459 = !DILocation(line: 517, column: 5, scope: !422)
!460 = !DILocation(line: 517, scope: !422)
!461 = !DILocation(line: 520, column: 5, scope: !422)
!462 = !DILocation(line: 520, scope: !422)
!463 = !DILocation(line: 521, column: 5, scope: !422)
!464 = !DILocation(line: 521, scope: !422)
!465 = !DILocation(line: 514, column: 47, scope: !422)
!466 = !DILocation(line: 515, column: 18, scope: !422)
!467 = !DILocation(line: 523, column: 21, scope: !422)
!468 = !DILocation(line: 532, column: 9, scope: !422)
!469 = !DILocation(line: 532, scope: !422)
!470 = !DILocation(line: 533, column: 21, scope: !422)
!471 = !DILocation(line: 538, column: 27, scope: !422)
!472 = !DILocation(line: 525, column: 23, scope: !422)
!473 = !DILocation(line: 527, column: 23, scope: !422)
!474 = !DILocation(line: 536, column: 13, scope: !422)
!475 = !DILocation(line: 536, scope: !422)
!476 = !DILocation(line: 543, column: 33, scope: !422)
!477 = !DILocation(line: 545, column: 5, scope: !422)
!478 = !DILocation(line: 545, scope: !422)
!479 = !DILocation(line: 546, column: 31, scope: !422)
!480 = !DILocation(line: 548, column: 5, scope: !422)
!481 = !DILocation(line: 548, scope: !422)
!482 = !DILocation(line: 556, column: 39, scope: !422)
!483 = !DILocation(line: 562, column: 5, scope: !422)
!484 = !DILocation(line: 553, column: 13, scope: !422)
!485 = !DILocation(line: 553, scope: !422)
!486 = !DILocation(line: 555, column: 17, scope: !422)
!487 = !DILocation(line: 555, scope: !422)

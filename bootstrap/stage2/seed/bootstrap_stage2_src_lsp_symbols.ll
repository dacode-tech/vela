; ModuleID = 'bootstrap/stage2/src/lsp/symbols.vl'
source_filename = "bootstrap/stage2/src/lsp/symbols.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"start\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"end\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"uri\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"range\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.16 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"pub struct \00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"pub enum \00" }>
@.vstr.18 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub trait \00" }>
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub const \00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pub var \00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fn \00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum \00" }>
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait \00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"const \00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"var \00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.33 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"pub struct \00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"pub enum \00" }>
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub trait \00" }>
@.vstr.36 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub const \00" }>
@.vstr.37 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pub var \00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fn \00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum \00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait \00" }>
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"const \00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"var \00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @byte_at(ptr, i64)

declare i64 @str_eq(ptr, ptr)

declare void @println(ptr)

declare void @eprintln(ptr)

declare ptr @fmt_newline_str()

declare ptr @json_format_kv(ptr, ptr)

declare ptr @json_format_object(ptr)

declare ptr @json_format_number(i64)

declare ptr @json_format_string(ptr)

declare ptr @json_cat(ptr, ptr)

define internal i64 @is_alpha(i64 %0) !dbg !2 {
entry:
  %ch = alloca i64, align 8
  store i64 %0, ptr %ch, align 8
  %ch1 = load i64, ptr %ch, align 8
  %ge = icmp sge i64 %ch1, 65
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8
  %le = icmp sle i64 %ch2, 90
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !5
  %ch7 = load i64, ptr %ch, align 8, !dbg !5
  %ge8 = icmp sge i64 %ch7, 97, !dbg !5
  %ge.i649 = zext i1 %ge8 to i64, !dbg !5
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !5
  br i1 %cond10, label %then11, label %else12, !dbg !5

then4:                                            ; preds = %then
  ret i64 1, !dbg !5

else5:                                            ; preds = %then
  br label %merge6, !dbg !5

merge6:                                           ; preds = %else5
  br label %merge, !dbg !5

then11:                                           ; preds = %merge
  %ch14 = load i64, ptr %ch, align 8, !dbg !5
  %le15 = icmp sle i64 %ch14, 122, !dbg !5
  %le.i6416 = zext i1 %le15 to i64, !dbg !5
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !5
  br i1 %cond17, label %then18, label %else19, !dbg !5

else12:                                           ; preds = %merge
  br label %merge13, !dbg !6

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !6
  %ch22 = load i64, ptr %ch, align 8, !dbg !6
  %eq = icmp eq i64 %ch22, 95, !dbg !6
  %eq.i64 = zext i1 %eq to i64, !dbg !6
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !6
  br i1 %cond23, label %then24, label %else25, !dbg !6

then18:                                           ; preds = %then11
  ret i64 1, !dbg !6

else19:                                           ; preds = %then11
  br label %merge20, !dbg !6

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !6

then24:                                           ; preds = %merge13
  ret i64 1, !dbg !7

else25:                                           ; preds = %merge13
  br label %merge26, !dbg !7

merge26:                                          ; preds = %else25
  ret i64 0, !dbg !8
}

define internal i64 @is_alnum(i64 %0) !dbg !9 {
entry:
  %ch = alloca i64, align 8, !dbg !8
  store i64 %0, ptr %ch, align 8, !dbg !8
  %ch1 = load i64, ptr %ch, align 8, !dbg !8
  %call = call i64 @is_alpha(i64 %ch1), !dbg !8
  %eq = icmp eq i64 %call, 1, !dbg !8
  %eq.i64 = zext i1 %eq to i64, !dbg !8
  %cond = trunc i64 %eq.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  ret i64 1, !dbg !10

else:                                             ; preds = %entry
  br label %merge, !dbg !10

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !10
  %ge = icmp sge i64 %ch2, 48, !dbg !10
  %ge.i64 = zext i1 %ge to i64, !dbg !10
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !10
  br i1 %cond3, label %then4, label %else5, !dbg !10

then4:                                            ; preds = %merge
  %ch7 = load i64, ptr %ch, align 8, !dbg !10
  %le = icmp sle i64 %ch7, 57, !dbg !10
  %le.i64 = zext i1 %le to i64, !dbg !10
  %cond8 = trunc i64 %le.i64 to i1, !dbg !10
  br i1 %cond8, label %then9, label %else10, !dbg !10

else5:                                            ; preds = %merge
  br label %merge6, !dbg !11

merge6:                                           ; preds = %else5, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else5 ], !dbg !11
  ret i64 0, !dbg !12

then9:                                            ; preds = %then4
  ret i64 1, !dbg !11

else10:                                           ; preds = %then4
  br label %merge11, !dbg !11

merge11:                                          ; preds = %else10
  br label %merge6, !dbg !11
}

define internal i64 @match_keyword_at(ptr %0, i64 %1, ptr %2) !dbg !13 {
entry:
  %content = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %content, align 8, !dbg !12
  %pos = alloca i64, align 8, !dbg !12
  store i64 %1, ptr %pos, align 8, !dbg !12
  %kw = alloca ptr, align 8, !dbg !12
  store ptr %2, ptr %kw, align 8, !dbg !12
  %kw1 = load ptr, ptr %kw, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %kw1 to i64, !dbg !18
  %call = call i64 @len(i64 %v.i64), !dbg !18
  %kw_len = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %kw_len, align 8, !dbg !18
    #dbg_declare(ptr %kw_len, !15, !DIExpression(), !19)
  %pos2 = load i64, ptr %pos, align 8, !dbg !18
  %add = add i64 %pos2, %call, !dbg !18
  %content3 = load ptr, ptr %content, align 8, !dbg !18
  %v.i644 = ptrtoint ptr %content3 to i64, !dbg !18
  %call5 = call i64 @len(i64 %v.i644), !dbg !18
  %gt = icmp sgt i64 %add, %call5, !dbg !18
  %gt.i64 = zext i1 %gt to i64, !dbg !18
  %cond = trunc i64 %gt.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 0, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21
    #dbg_declare(ptr %i, !17, !DIExpression(), !22)
  br label %while.cond, !dbg !23

while.cond:                                       ; preds = %merge22, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !23
  %lt = icmp slt i64 %i6, %call, !dbg !23
  %lt.i64 = zext i1 %lt to i64, !dbg !23
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !23
  br i1 %cond7, label %while.body, label %while.end, !dbg !23

while.body:                                       ; preds = %while.cond
  %content8 = load ptr, ptr %content, align 8, !dbg !23
  %v.i649 = ptrtoint ptr %content8 to i64, !dbg !23
  %pos10 = load i64, ptr %pos, align 8, !dbg !23
  %i11 = load i64, ptr %i, align 8, !dbg !23
  %add12 = add i64 %pos10, %i11, !dbg !23
  %a.ptr = inttoptr i64 %v.i649 to ptr, !dbg !23
  %call13 = call i64 @byte_at(ptr %a.ptr, i64 %add12), !dbg !23
  %kw14 = load ptr, ptr %kw, align 8, !dbg !23
  %v.i6415 = ptrtoint ptr %kw14 to i64, !dbg !23
  %i16 = load i64, ptr %i, align 8, !dbg !23
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !23
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %i16), !dbg !23
  %eq = icmp eq i64 %call13, %call18, !dbg !23
  %eq.i64 = zext i1 %eq to i64, !dbg !23
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !23
  br i1 %cond19, label %then20, label %else21, !dbg !23

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !24

then20:                                           ; preds = %while.body
  %i23 = load i64, ptr %i, align 8, !dbg !25
  %add24 = add i64 %i23, 1, !dbg !25
  store i64 %add24, ptr %i, align 8, !dbg !25
  br label %merge22, !dbg !25

else21:                                           ; preds = %while.body
  ret i64 0, !dbg !26

merge22:                                          ; preds = %then20
  br label %while.cond, !dbg !26
}

declare i64 @len(ptr)

define internal ptr @extract_ident(ptr %0, i64 %1) !dbg !27 {
entry:
  %content = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %content, align 8, !dbg !24
  %pos = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %pos, align 8, !dbg !24
  %content1 = load ptr, ptr %content, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !31
  %call = call i64 @len(i64 %v.i64), !dbg !31
  %total = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %total, align 8, !dbg !31
    #dbg_declare(ptr %total, !29, !DIExpression(), !32)
  %pos2 = load i64, ptr %pos, align 8, !dbg !31
  %ge = icmp sge i64 %pos2, %call, !dbg !31
  %ge.i64 = zext i1 %ge to i64, !dbg !31
  %cond = trunc i64 %ge.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %content3 = load ptr, ptr %content, align 8, !dbg !33
  %v.i644 = ptrtoint ptr %content3 to i64, !dbg !33
  %pos5 = load i64, ptr %pos, align 8, !dbg !33
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !33
  %call6 = call i64 @byte_at(ptr %a.ptr, i64 %pos5), !dbg !33
  %call7 = call i64 @is_alpha(i64 %call6), !dbg !33
  %eq = icmp eq i64 %call7, 0, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !33
  br i1 %cond8, label %then9, label %else10, !dbg !33

then9:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !34

else10:                                           ; preds = %merge
  br label %merge11, !dbg !34

merge11:                                          ; preds = %else10
  %end_pos = alloca i64, align 8, !dbg !35
  %pos12 = load i64, ptr %pos, align 8, !dbg !35
  %add = add i64 %pos12, 1, !dbg !35
  store i64 %add, ptr %end_pos, align 8, !dbg !35
    #dbg_declare(ptr %end_pos, !30, !DIExpression(), !36)
  br label %while.cond, !dbg !37

while.cond:                                       ; preds = %merge26, %merge11
  %end_pos13 = load i64, ptr %end_pos, align 8, !dbg !37
  %lt = icmp slt i64 %end_pos13, %call, !dbg !37
  %lt.i64 = zext i1 %lt to i64, !dbg !37
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !37
  br i1 %cond14, label %while.body, label %while.end, !dbg !37

while.body:                                       ; preds = %while.cond
  %content15 = load ptr, ptr %content, align 8, !dbg !37
  %v.i6416 = ptrtoint ptr %content15 to i64, !dbg !37
  %end_pos17 = load i64, ptr %end_pos, align 8, !dbg !37
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !37
  %call19 = call i64 @byte_at(ptr %a.ptr18, i64 %end_pos17), !dbg !37
  %call20 = call i64 @is_alnum(i64 %call19), !dbg !37
  %eq21 = icmp eq i64 %call20, 1, !dbg !37
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !37
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !37
  br i1 %cond23, label %then24, label %else25, !dbg !37

while.end:                                        ; preds = %while.cond
  %content34 = load ptr, ptr %content, align 8, !dbg !38
  %v.i6435 = ptrtoint ptr %content34 to i64, !dbg !38
  %pos36 = load i64, ptr %pos, align 8, !dbg !38
  %end_pos37 = load i64, ptr %end_pos, align 8, !dbg !38
  %call38 = call ptr @slice(i64 %v.i6435, i64 %pos36, i64 %end_pos37), !dbg !38
  %r.i6439 = ptrtoint ptr %call38 to i64, !dbg !38
  %ret.ptr40 = inttoptr i64 %r.i6439 to ptr, !dbg !38
  ret ptr %ret.ptr40, !dbg !38

then24:                                           ; preds = %while.body
  %end_pos27 = load i64, ptr %end_pos, align 8, !dbg !39
  %add28 = add i64 %end_pos27, 1, !dbg !39
  store i64 %add28, ptr %end_pos, align 8, !dbg !39
  br label %merge26, !dbg !39

else25:                                           ; preds = %while.body
  %content29 = load ptr, ptr %content, align 8, !dbg !40
  %v.i6430 = ptrtoint ptr %content29 to i64, !dbg !40
  %pos31 = load i64, ptr %pos, align 8, !dbg !40
  %end_pos32 = load i64, ptr %end_pos, align 8, !dbg !40
  %call33 = call ptr @slice(i64 %v.i6430, i64 %pos31, i64 %end_pos32), !dbg !40
  %r.i64 = ptrtoint ptr %call33 to i64, !dbg !40
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !40
  ret ptr %ret.ptr, !dbg !40

merge26:                                          ; preds = %then24
  br label %while.cond, !dbg !40
}

declare ptr @slice(ptr, i64, i64)

define internal i64 @skip_whitespace(ptr %0, i64 %1) !dbg !41 {
entry:
  %content = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %content, align 8, !dbg !38
  %pos = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %pos, align 8, !dbg !38
  %p = alloca i64, align 8, !dbg !46
  %pos1 = load i64, ptr %pos, align 8, !dbg !46
  store i64 %pos1, ptr %p, align 8, !dbg !46
    #dbg_declare(ptr %p, !43, !DIExpression(), !47)
  %content2 = load ptr, ptr %content, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %content2 to i64, !dbg !48
  %call = call i64 @len(i64 %v.i64), !dbg !48
  %total = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %total, align 8, !dbg !48
    #dbg_declare(ptr %total, !44, !DIExpression(), !49)
  br label %while.cond, !dbg !50

while.cond:                                       ; preds = %merge, %entry
  %p3 = load i64, ptr %p, align 8, !dbg !50
  %lt = icmp slt i64 %p3, %call, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond, label %while.body, label %while.end, !dbg !50

while.body:                                       ; preds = %while.cond
  %content4 = load ptr, ptr %content, align 8, !dbg !51
  %v.i645 = ptrtoint ptr %content4 to i64, !dbg !51
  %p6 = load i64, ptr %p, align 8, !dbg !51
  %a.ptr = inttoptr i64 %v.i645 to ptr, !dbg !51
  %call7 = call i64 @byte_at(ptr %a.ptr, i64 %p6), !dbg !51
  %ch = alloca i64, align 8, !dbg !51
  store i64 %call7, ptr %ch, align 8, !dbg !51
    #dbg_declare(ptr %ch, !45, !DIExpression(), !52)
  %eq = icmp eq i64 %call7, 32, !dbg !51
  %eq.i64 = zext i1 %eq to i64, !dbg !51
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !51
  br i1 %cond8, label %then, label %else, !dbg !51

while.end:                                        ; preds = %while.cond
  %p19 = load i64, ptr %p, align 8, !dbg !53
  ret i64 %p19, !dbg !53

then:                                             ; preds = %while.body
  %p9 = load i64, ptr %p, align 8, !dbg !54
  %add = add i64 %p9, 1, !dbg !54
  store i64 %add, ptr %p, align 8, !dbg !54
  br label %merge, !dbg !54

else:                                             ; preds = %while.body
  %eq10 = icmp eq i64 %call7, 9, !dbg !54
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !54
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !54
  br i1 %cond12, label %then13, label %else14, !dbg !54

merge:                                            ; preds = %merge15, %then
  %ifval = phi i64 [ %add, %then ], [ %add17, %merge15 ], !dbg !55
  br label %while.cond, !dbg !55

then13:                                           ; preds = %else
  %p16 = load i64, ptr %p, align 8, !dbg !56
  %add17 = add i64 %p16, 1, !dbg !56
  store i64 %add17, ptr %p, align 8, !dbg !56
  br label %merge15, !dbg !56

else14:                                           ; preds = %else
  %p18 = load i64, ptr %p, align 8, !dbg !55
  ret i64 %p18, !dbg !55

merge15:                                          ; preds = %then13
  br label %merge, !dbg !55
}

define internal i64 @find_word_start_pos(ptr %0, i64 %1, i64 %2) !dbg !57 {
entry:
  %content = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %content, align 8, !dbg !53
  %pos = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %pos, align 8, !dbg !53
  %line_start = alloca i64, align 8, !dbg !53
  store i64 %2, ptr %line_start, align 8, !dbg !53
  %p = alloca i64, align 8, !dbg !60
  %pos1 = load i64, ptr %pos, align 8, !dbg !60
  store i64 %pos1, ptr %p, align 8, !dbg !60
    #dbg_declare(ptr %p, !59, !DIExpression(), !61)
  br label %while.cond, !dbg !62

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !62
  %line_start3 = load i64, ptr %line_start, align 8, !dbg !62
  %gt = icmp sgt i64 %p2, %line_start3, !dbg !62
  %gt.i64 = zext i1 %gt to i64, !dbg !62
  %cond = trunc i64 %gt.i64 to i1, !dbg !62
  br i1 %cond, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  %content4 = load ptr, ptr %content, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %content4 to i64, !dbg !62
  %p5 = load i64, ptr %p, align 8, !dbg !62
  %sub = sub i64 %p5, 1, !dbg !62
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %call = call i64 @byte_at(ptr %a.ptr, i64 %sub), !dbg !62
  %call6 = call i64 @is_alnum(i64 %call), !dbg !62
  %eq = icmp eq i64 %call6, 1, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond7, label %then, label %else, !dbg !62

while.end:                                        ; preds = %while.cond
  %p11 = load i64, ptr %p, align 8, !dbg !63
  ret i64 %p11, !dbg !63

then:                                             ; preds = %while.body
  %p8 = load i64, ptr %p, align 8, !dbg !64
  %sub9 = sub i64 %p8, 1, !dbg !64
  store i64 %sub9, ptr %p, align 8, !dbg !64
  br label %merge, !dbg !64

else:                                             ; preds = %while.body
  %p10 = load i64, ptr %p, align 8, !dbg !65
  ret i64 %p10, !dbg !65

merge:                                            ; preds = %then
  br label %while.cond, !dbg !65
}

define internal i64 @find_word_end_pos(ptr %0, i64 %1) !dbg !66 {
entry:
  %content = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %content, align 8, !dbg !63
  %pos = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %pos, align 8, !dbg !63
  %p = alloca i64, align 8, !dbg !70
  %pos1 = load i64, ptr %pos, align 8, !dbg !70
  store i64 %pos1, ptr %p, align 8, !dbg !70
    #dbg_declare(ptr %p, !68, !DIExpression(), !71)
  %content2 = load ptr, ptr %content, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %content2 to i64, !dbg !72
  %call = call i64 @len(i64 %v.i64), !dbg !72
  %total = alloca i64, align 8, !dbg !72
  store i64 %call, ptr %total, align 8, !dbg !72
    #dbg_declare(ptr %total, !69, !DIExpression(), !73)
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %merge, %entry
  %p3 = load i64, ptr %p, align 8, !dbg !74
  %lt = icmp slt i64 %p3, %call, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %cond = trunc i64 %lt.i64 to i1, !dbg !74
  br i1 %cond, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %content4 = load ptr, ptr %content, align 8, !dbg !74
  %v.i645 = ptrtoint ptr %content4 to i64, !dbg !74
  %p6 = load i64, ptr %p, align 8, !dbg !74
  %a.ptr = inttoptr i64 %v.i645 to ptr, !dbg !74
  %call7 = call i64 @byte_at(ptr %a.ptr, i64 %p6), !dbg !74
  %call8 = call i64 @is_alnum(i64 %call7), !dbg !74
  %eq = icmp eq i64 %call8, 1, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %cond9, label %then, label %else, !dbg !74

while.end:                                        ; preds = %while.cond
  %p12 = load i64, ptr %p, align 8, !dbg !75
  ret i64 %p12, !dbg !75

then:                                             ; preds = %while.body
  %p10 = load i64, ptr %p, align 8, !dbg !76
  %add = add i64 %p10, 1, !dbg !76
  store i64 %add, ptr %p, align 8, !dbg !76
  br label %merge, !dbg !76

else:                                             ; preds = %while.body
  %p11 = load i64, ptr %p, align 8, !dbg !77
  ret i64 %p11, !dbg !77

merge:                                            ; preds = %then
  br label %while.cond, !dbg !77
}

define internal ptr @format_location(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !78 {
entry:
  %uri = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %uri, align 8, !dbg !75
  %line_num = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %line_num, align 8, !dbg !75
  %col = alloca i64, align 8, !dbg !75
  store i64 %2, ptr %col, align 8, !dbg !75
  %name_len = alloca i64, align 8, !dbg !75
  store i64 %3, ptr %name_len, align 8, !dbg !75
  %col1 = load i64, ptr %col, align 8, !dbg !92
  %name_len2 = load i64, ptr %name_len, align 8, !dbg !92
  %add = add i64 %col1, %name_len2, !dbg !92
  %end_col = alloca i64, align 8, !dbg !92
  store i64 %add, ptr %end_col, align 8, !dbg !92
    #dbg_declare(ptr %end_col, !80, !DIExpression(), !93)
  %line_num3 = load i64, ptr %line_num, align 8, !dbg !94
  %call = call ptr @json_format_number(i64 %line_num3), !dbg !94
  %r.i64 = ptrtoint ptr %call to i64, !dbg !94
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !94
  %call4 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !94
  %r.i645 = ptrtoint ptr %call4 to i64, !dbg !94
  %sl_kv = alloca i64, align 8, !dbg !94
  store i64 %r.i645, ptr %sl_kv, align 8, !dbg !94
    #dbg_declare(ptr %sl_kv, !81, !DIExpression(), !95)
  %col6 = load i64, ptr %col, align 8, !dbg !96
  %call7 = call ptr @json_format_number(i64 %col6), !dbg !96
  %r.i648 = ptrtoint ptr %call7 to i64, !dbg !96
  %a.ptr9 = inttoptr i64 %r.i648 to ptr, !dbg !96
  %call10 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr9), !dbg !96
  %r.i6411 = ptrtoint ptr %call10 to i64, !dbg !96
  %sc_kv = alloca i64, align 8, !dbg !96
  store i64 %r.i6411, ptr %sc_kv, align 8, !dbg !96
    #dbg_declare(ptr %sc_kv, !82, !DIExpression(), !97)
  %a.ptr12 = inttoptr i64 %r.i645 to ptr, !dbg !98
  %call13 = call ptr @json_cat(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %r.i6414 = ptrtoint ptr %call13 to i64, !dbg !98
  %a.ptr15 = inttoptr i64 %r.i6414 to ptr, !dbg !98
  %a.ptr16 = inttoptr i64 %r.i6411 to ptr, !dbg !98
  %call17 = call ptr @json_cat(ptr %a.ptr15, ptr %a.ptr16), !dbg !98
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !98
  %a.ptr19 = inttoptr i64 %r.i6418 to ptr, !dbg !98
  %call20 = call ptr @json_format_object(ptr %a.ptr19), !dbg !98
  %r.i6421 = ptrtoint ptr %call20 to i64, !dbg !98
  %start_obj = alloca i64, align 8, !dbg !98
  store i64 %r.i6421, ptr %start_obj, align 8, !dbg !98
    #dbg_declare(ptr %start_obj, !83, !DIExpression(), !99)
  %line_num22 = load i64, ptr %line_num, align 8, !dbg !100
  %call23 = call ptr @json_format_number(i64 %line_num22), !dbg !100
  %r.i6424 = ptrtoint ptr %call23 to i64, !dbg !100
  %a.ptr25 = inttoptr i64 %r.i6424 to ptr, !dbg !100
  %call26 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr25), !dbg !100
  %r.i6427 = ptrtoint ptr %call26 to i64, !dbg !100
  %el_kv = alloca i64, align 8, !dbg !100
  store i64 %r.i6427, ptr %el_kv, align 8, !dbg !100
    #dbg_declare(ptr %el_kv, !84, !DIExpression(), !101)
  %call28 = call ptr @json_format_number(i64 %add), !dbg !102
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !102
  %a.ptr30 = inttoptr i64 %r.i6429 to ptr, !dbg !102
  %call31 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), ptr %a.ptr30), !dbg !102
  %r.i6432 = ptrtoint ptr %call31 to i64, !dbg !102
  %ec_kv = alloca i64, align 8, !dbg !102
  store i64 %r.i6432, ptr %ec_kv, align 8, !dbg !102
    #dbg_declare(ptr %ec_kv, !85, !DIExpression(), !103)
  %a.ptr33 = inttoptr i64 %r.i6427 to ptr, !dbg !104
  %call34 = call ptr @json_cat(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !104
  %r.i6435 = ptrtoint ptr %call34 to i64, !dbg !104
  %a.ptr36 = inttoptr i64 %r.i6435 to ptr, !dbg !104
  %a.ptr37 = inttoptr i64 %r.i6432 to ptr, !dbg !104
  %call38 = call ptr @json_cat(ptr %a.ptr36, ptr %a.ptr37), !dbg !104
  %r.i6439 = ptrtoint ptr %call38 to i64, !dbg !104
  %a.ptr40 = inttoptr i64 %r.i6439 to ptr, !dbg !104
  %call41 = call ptr @json_format_object(ptr %a.ptr40), !dbg !104
  %r.i6442 = ptrtoint ptr %call41 to i64, !dbg !104
  %end_obj = alloca i64, align 8, !dbg !104
  store i64 %r.i6442, ptr %end_obj, align 8, !dbg !104
    #dbg_declare(ptr %end_obj, !86, !DIExpression(), !105)
  %a.ptr43 = inttoptr i64 %r.i6421 to ptr, !dbg !106
  %call44 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), ptr %a.ptr43), !dbg !106
  %r.i6445 = ptrtoint ptr %call44 to i64, !dbg !106
  %rs_kv = alloca i64, align 8, !dbg !106
  store i64 %r.i6445, ptr %rs_kv, align 8, !dbg !106
    #dbg_declare(ptr %rs_kv, !87, !DIExpression(), !107)
  %a.ptr46 = inttoptr i64 %r.i6442 to ptr, !dbg !108
  %call47 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), ptr %a.ptr46), !dbg !108
  %r.i6448 = ptrtoint ptr %call47 to i64, !dbg !108
  %re_kv = alloca i64, align 8, !dbg !108
  store i64 %r.i6448, ptr %re_kv, align 8, !dbg !108
    #dbg_declare(ptr %re_kv, !88, !DIExpression(), !109)
  %a.ptr49 = inttoptr i64 %r.i6445 to ptr, !dbg !110
  %call50 = call ptr @json_cat(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !110
  %r.i6451 = ptrtoint ptr %call50 to i64, !dbg !110
  %a.ptr52 = inttoptr i64 %r.i6451 to ptr, !dbg !110
  %a.ptr53 = inttoptr i64 %r.i6448 to ptr, !dbg !110
  %call54 = call ptr @json_cat(ptr %a.ptr52, ptr %a.ptr53), !dbg !110
  %r.i6455 = ptrtoint ptr %call54 to i64, !dbg !110
  %a.ptr56 = inttoptr i64 %r.i6455 to ptr, !dbg !110
  %call57 = call ptr @json_format_object(ptr %a.ptr56), !dbg !110
  %r.i6458 = ptrtoint ptr %call57 to i64, !dbg !110
  %range_obj = alloca i64, align 8, !dbg !110
  store i64 %r.i6458, ptr %range_obj, align 8, !dbg !110
    #dbg_declare(ptr %range_obj, !89, !DIExpression(), !111)
  %uri59 = load ptr, ptr %uri, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %uri59 to i64, !dbg !112
  %a.ptr60 = inttoptr i64 %v.i64 to ptr, !dbg !112
  %call61 = call ptr @json_format_string(ptr %a.ptr60), !dbg !112
  %r.i6462 = ptrtoint ptr %call61 to i64, !dbg !112
  %a.ptr63 = inttoptr i64 %r.i6462 to ptr, !dbg !112
  %call64 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), ptr %a.ptr63), !dbg !112
  %r.i6465 = ptrtoint ptr %call64 to i64, !dbg !112
  %uri_kv = alloca i64, align 8, !dbg !112
  store i64 %r.i6465, ptr %uri_kv, align 8, !dbg !112
    #dbg_declare(ptr %uri_kv, !90, !DIExpression(), !113)
  %a.ptr66 = inttoptr i64 %r.i6458 to ptr, !dbg !114
  %call67 = call ptr @json_format_kv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), ptr %a.ptr66), !dbg !114
  %r.i6468 = ptrtoint ptr %call67 to i64, !dbg !114
  %range_kv = alloca i64, align 8, !dbg !114
  store i64 %r.i6468, ptr %range_kv, align 8, !dbg !114
    #dbg_declare(ptr %range_kv, !91, !DIExpression(), !115)
  %a.ptr69 = inttoptr i64 %r.i6465 to ptr, !dbg !116
  %call70 = call ptr @json_cat(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %r.i6471 = ptrtoint ptr %call70 to i64, !dbg !116
  %a.ptr72 = inttoptr i64 %r.i6471 to ptr, !dbg !116
  %a.ptr73 = inttoptr i64 %r.i6468 to ptr, !dbg !116
  %call74 = call ptr @json_cat(ptr %a.ptr72, ptr %a.ptr73), !dbg !116
  %r.i6475 = ptrtoint ptr %call74 to i64, !dbg !116
  %a.ptr76 = inttoptr i64 %r.i6475 to ptr, !dbg !116
  %call77 = call ptr @json_format_object(ptr %a.ptr76), !dbg !116
  %r.i6478 = ptrtoint ptr %call77 to i64, !dbg !116
  %ret.ptr = inttoptr i64 %r.i6478 to ptr, !dbg !116
  ret ptr %ret.ptr, !dbg !116
}

define internal ptr @try_line_match(ptr %0, i64 %1, i64 %2, ptr %3, ptr %4) !dbg !117 {
entry:
  %content = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %content, align 8, !dbg !116
  %line_start = alloca i64, align 8, !dbg !116
  store i64 %1, ptr %line_start, align 8, !dbg !116
  %line_num = alloca i64, align 8, !dbg !116
  store i64 %2, ptr %line_num, align 8, !dbg !116
  %uri = alloca ptr, align 8, !dbg !116
  store ptr %3, ptr %uri, align 8, !dbg !116
  %target = alloca ptr, align 8, !dbg !116
  store ptr %4, ptr %target, align 8, !dbg !116
  %content1 = load ptr, ptr %content, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !123
  %line_start2 = load i64, ptr %line_start, align 8, !dbg !123
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %call = call i64 @skip_whitespace(ptr %a.ptr, i64 %line_start2), !dbg !123
  %ws = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %ws, align 8, !dbg !123
    #dbg_declare(ptr %ws, !119, !DIExpression(), !124)
  %content3 = load ptr, ptr %content, align 8, !dbg !123
  %v.i644 = ptrtoint ptr %content3 to i64, !dbg !123
  %call5 = call i64 @len(i64 %v.i644), !dbg !123
  %ge = icmp sge i64 %call, %call5, !dbg !123
  %ge.i64 = zext i1 %ge to i64, !dbg !123
  %cond = trunc i64 %ge.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %name_pos = alloca i64, align 8, !dbg !126
  store i64 0, ptr %name_pos, align 8, !dbg !126
    #dbg_declare(ptr %name_pos, !120, !DIExpression(), !127)
  %content6 = load ptr, ptr %content, align 8, !dbg !126
  %v.i647 = ptrtoint ptr %content6 to i64, !dbg !126
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !126
  %call9 = call i64 @match_keyword_at(ptr %a.ptr8, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %eq = icmp eq i64 %call9, 1, !dbg !126
  %eq.i64 = zext i1 %eq to i64, !dbg !126
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !126
  br i1 %cond10, label %then11, label %else12, !dbg !126

then11:                                           ; preds = %merge
  %add = add i64 %call, 7, !dbg !128
  store i64 %add, ptr %name_pos, align 8, !dbg !128
  br label %merge13, !dbg !128

else12:                                           ; preds = %merge
  %content14 = load ptr, ptr %content, align 8, !dbg !128
  %v.i6415 = ptrtoint ptr %content14 to i64, !dbg !128
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !128
  %call17 = call i64 @match_keyword_at(ptr %a.ptr16, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !128
  %eq18 = icmp eq i64 %call17, 1, !dbg !128
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !128
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !128
  br i1 %cond20, label %then21, label %else22, !dbg !128

merge13:                                          ; preds = %merge23, %then11
  %ifval144 = phi i64 [ %add, %then11 ], [ %ifval143, %merge23 ], !dbg !129
  %content145 = load ptr, ptr %content, align 8, !dbg !130
  %v.i64146 = ptrtoint ptr %content145 to i64, !dbg !130
  %name_pos147 = load i64, ptr %name_pos, align 8, !dbg !130
  %a.ptr148 = inttoptr i64 %v.i64146 to ptr, !dbg !130
  %call149 = call ptr @extract_ident(ptr %a.ptr148, i64 %name_pos147), !dbg !130
  %r.i64 = ptrtoint ptr %call149 to i64, !dbg !130
  %nm = alloca i64, align 8, !dbg !130
  store i64 %r.i64, ptr %nm, align 8, !dbg !130
    #dbg_declare(ptr %nm, !121, !DIExpression(), !131)
  %call150 = call i64 @len(i64 %r.i64), !dbg !130
  %eq151 = icmp eq i64 %call150, 0, !dbg !130
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !130
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !130
  br i1 %cond153, label %then154, label %else155, !dbg !130

then21:                                           ; preds = %else12
  %add24 = add i64 %call, 11, !dbg !132
  store i64 %add24, ptr %name_pos, align 8, !dbg !132
  br label %merge23, !dbg !132

else22:                                           ; preds = %else12
  %content25 = load ptr, ptr %content, align 8, !dbg !132
  %v.i6426 = ptrtoint ptr %content25 to i64, !dbg !132
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !132
  %call28 = call i64 @match_keyword_at(ptr %a.ptr27, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !132
  %eq29 = icmp eq i64 %call28, 1, !dbg !132
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !132
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !132
  br i1 %cond31, label %then32, label %else33, !dbg !132

merge23:                                          ; preds = %merge34, %then21
  %ifval143 = phi i64 [ %add24, %then21 ], [ %ifval142, %merge34 ], !dbg !129
  br label %merge13, !dbg !129

then32:                                           ; preds = %else22
  %add35 = add i64 %call, 9, !dbg !133
  store i64 %add35, ptr %name_pos, align 8, !dbg !133
  br label %merge34, !dbg !133

else33:                                           ; preds = %else22
  %content36 = load ptr, ptr %content, align 8, !dbg !133
  %v.i6437 = ptrtoint ptr %content36 to i64, !dbg !133
  %a.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !133
  %call39 = call i64 @match_keyword_at(ptr %a.ptr38, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !133
  %eq40 = icmp eq i64 %call39, 1, !dbg !133
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !133
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !133
  br i1 %cond42, label %then43, label %else44, !dbg !133

merge34:                                          ; preds = %merge45, %then32
  %ifval142 = phi i64 [ %add35, %then32 ], [ %ifval141, %merge45 ], !dbg !129
  br label %merge23, !dbg !129

then43:                                           ; preds = %else33
  %add46 = add i64 %call, 10, !dbg !134
  store i64 %add46, ptr %name_pos, align 8, !dbg !134
  br label %merge45, !dbg !134

else44:                                           ; preds = %else33
  %content47 = load ptr, ptr %content, align 8, !dbg !134
  %v.i6448 = ptrtoint ptr %content47 to i64, !dbg !134
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !134
  %call50 = call i64 @match_keyword_at(ptr %a.ptr49, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !134
  %eq51 = icmp eq i64 %call50, 1, !dbg !134
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !134
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !134
  br i1 %cond53, label %then54, label %else55, !dbg !134

merge45:                                          ; preds = %merge56, %then43
  %ifval141 = phi i64 [ %add46, %then43 ], [ %ifval140, %merge56 ], !dbg !129
  br label %merge34, !dbg !129

then54:                                           ; preds = %else44
  %add57 = add i64 %call, 10, !dbg !135
  store i64 %add57, ptr %name_pos, align 8, !dbg !135
  br label %merge56, !dbg !135

else55:                                           ; preds = %else44
  %content58 = load ptr, ptr %content, align 8, !dbg !135
  %v.i6459 = ptrtoint ptr %content58 to i64, !dbg !135
  %a.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !135
  %call61 = call i64 @match_keyword_at(ptr %a.ptr60, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !135
  %eq62 = icmp eq i64 %call61, 1, !dbg !135
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !135
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !135
  br i1 %cond64, label %then65, label %else66, !dbg !135

merge56:                                          ; preds = %merge67, %then54
  %ifval140 = phi i64 [ %add57, %then54 ], [ %ifval139, %merge67 ], !dbg !129
  br label %merge45, !dbg !129

then65:                                           ; preds = %else55
  %add68 = add i64 %call, 8, !dbg !136
  store i64 %add68, ptr %name_pos, align 8, !dbg !136
  br label %merge67, !dbg !136

else66:                                           ; preds = %else55
  %content69 = load ptr, ptr %content, align 8, !dbg !136
  %v.i6470 = ptrtoint ptr %content69 to i64, !dbg !136
  %a.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !136
  %call72 = call i64 @match_keyword_at(ptr %a.ptr71, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !136
  %eq73 = icmp eq i64 %call72, 1, !dbg !136
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !136
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !136
  br i1 %cond75, label %then76, label %else77, !dbg !136

merge67:                                          ; preds = %merge78, %then65
  %ifval139 = phi i64 [ %add68, %then65 ], [ %ifval138, %merge78 ], !dbg !129
  br label %merge56, !dbg !129

then76:                                           ; preds = %else66
  %add79 = add i64 %call, 3, !dbg !137
  store i64 %add79, ptr %name_pos, align 8, !dbg !137
  br label %merge78, !dbg !137

else77:                                           ; preds = %else66
  %content80 = load ptr, ptr %content, align 8, !dbg !137
  %v.i6481 = ptrtoint ptr %content80 to i64, !dbg !137
  %a.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !137
  %call83 = call i64 @match_keyword_at(ptr %a.ptr82, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !137
  %eq84 = icmp eq i64 %call83, 1, !dbg !137
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !137
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !137
  br i1 %cond86, label %then87, label %else88, !dbg !137

merge78:                                          ; preds = %merge89, %then76
  %ifval138 = phi i64 [ %add79, %then76 ], [ %ifval137, %merge89 ], !dbg !129
  br label %merge67, !dbg !129

then87:                                           ; preds = %else77
  %add90 = add i64 %call, 7, !dbg !138
  store i64 %add90, ptr %name_pos, align 8, !dbg !138
  br label %merge89, !dbg !138

else88:                                           ; preds = %else77
  %content91 = load ptr, ptr %content, align 8, !dbg !138
  %v.i6492 = ptrtoint ptr %content91 to i64, !dbg !138
  %a.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !138
  %call94 = call i64 @match_keyword_at(ptr %a.ptr93, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !138
  %eq95 = icmp eq i64 %call94, 1, !dbg !138
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !138
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !138
  br i1 %cond97, label %then98, label %else99, !dbg !138

merge89:                                          ; preds = %merge100, %then87
  %ifval137 = phi i64 [ %add90, %then87 ], [ %ifval136, %merge100 ], !dbg !129
  br label %merge78, !dbg !129

then98:                                           ; preds = %else88
  %add101 = add i64 %call, 5, !dbg !139
  store i64 %add101, ptr %name_pos, align 8, !dbg !139
  br label %merge100, !dbg !139

else99:                                           ; preds = %else88
  %content102 = load ptr, ptr %content, align 8, !dbg !139
  %v.i64103 = ptrtoint ptr %content102 to i64, !dbg !139
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !139
  %call105 = call i64 @match_keyword_at(ptr %a.ptr104, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !139
  %eq106 = icmp eq i64 %call105, 1, !dbg !139
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !139
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !139
  br i1 %cond108, label %then109, label %else110, !dbg !139

merge100:                                         ; preds = %merge111, %then98
  %ifval136 = phi i64 [ %add101, %then98 ], [ %ifval135, %merge111 ], !dbg !129
  br label %merge89, !dbg !129

then109:                                          ; preds = %else99
  %add112 = add i64 %call, 6, !dbg !140
  store i64 %add112, ptr %name_pos, align 8, !dbg !140
  br label %merge111, !dbg !140

else110:                                          ; preds = %else99
  %content113 = load ptr, ptr %content, align 8, !dbg !140
  %v.i64114 = ptrtoint ptr %content113 to i64, !dbg !140
  %a.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !140
  %call116 = call i64 @match_keyword_at(ptr %a.ptr115, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !140
  %eq117 = icmp eq i64 %call116, 1, !dbg !140
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !140
  %cond119 = trunc i64 %eq.i64118 to i1, !dbg !140
  br i1 %cond119, label %then120, label %else121, !dbg !140

merge111:                                         ; preds = %merge122, %then109
  %ifval135 = phi i64 [ %add112, %then109 ], [ %ifval, %merge122 ], !dbg !129
  br label %merge100, !dbg !129

then120:                                          ; preds = %else110
  %add123 = add i64 %call, 6, !dbg !141
  store i64 %add123, ptr %name_pos, align 8, !dbg !141
  br label %merge122, !dbg !141

else121:                                          ; preds = %else110
  %content124 = load ptr, ptr %content, align 8, !dbg !141
  %v.i64125 = ptrtoint ptr %content124 to i64, !dbg !141
  %a.ptr126 = inttoptr i64 %v.i64125 to ptr, !dbg !141
  %call127 = call i64 @match_keyword_at(ptr %a.ptr126, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !141
  %eq128 = icmp eq i64 %call127, 1, !dbg !141
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !141
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !141
  br i1 %cond130, label %then131, label %else132, !dbg !141

merge122:                                         ; preds = %merge133, %then120
  %ifval = phi i64 [ %add123, %then120 ], [ %add134, %merge133 ], !dbg !129
  br label %merge111, !dbg !129

then131:                                          ; preds = %else121
  %add134 = add i64 %call, 4, !dbg !142
  store i64 %add134, ptr %name_pos, align 8, !dbg !142
  br label %merge133, !dbg !142

else132:                                          ; preds = %else121
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !129

merge133:                                         ; preds = %then131
  br label %merge122, !dbg !129

then154:                                          ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !143

else155:                                          ; preds = %merge13
  br label %merge156, !dbg !143

merge156:                                         ; preds = %else155
  %target157 = load ptr, ptr %target, align 8, !dbg !143
  %v.i64158 = ptrtoint ptr %target157 to i64, !dbg !143
  %a.ptr159 = inttoptr i64 %r.i64 to ptr, !dbg !143
  %a.ptr160 = inttoptr i64 %v.i64158 to ptr, !dbg !143
  %call161 = call i64 @str_eq(ptr %a.ptr159, ptr %a.ptr160), !dbg !143
  %eq162 = icmp eq i64 %call161, 1, !dbg !143
  %eq.i64163 = zext i1 %eq162 to i64, !dbg !143
  %cond164 = trunc i64 %eq.i64163 to i1, !dbg !143
  br i1 %cond164, label %then165, label %else166, !dbg !143

then165:                                          ; preds = %merge156
  %name_pos168 = load i64, ptr %name_pos, align 8, !dbg !144
  %line_start169 = load i64, ptr %line_start, align 8, !dbg !144
  %sub = sub i64 %name_pos168, %line_start169, !dbg !144
  %col = alloca i64, align 8, !dbg !144
  store i64 %sub, ptr %col, align 8, !dbg !144
    #dbg_declare(ptr %col, !122, !DIExpression(), !145)
  %uri170 = load ptr, ptr %uri, align 8, !dbg !146
  %v.i64171 = ptrtoint ptr %uri170 to i64, !dbg !146
  %line_num172 = load i64, ptr %line_num, align 8, !dbg !146
  %call173 = call i64 @len(i64 %r.i64), !dbg !146
  %a.ptr174 = inttoptr i64 %v.i64171 to ptr, !dbg !146
  %call175 = call ptr @format_location(ptr %a.ptr174, i64 %line_num172, i64 %sub, i64 %call173), !dbg !146
  %r.i64176 = ptrtoint ptr %call175 to i64, !dbg !146
  %ret.ptr = inttoptr i64 %r.i64176 to ptr, !dbg !146
  ret ptr %ret.ptr, !dbg !146

else166:                                          ; preds = %merge156
  br label %merge167, !dbg !146

merge167:                                         ; preds = %else166
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !147
}

define ptr @scan_and_find(ptr %0, ptr %1, ptr %2) !dbg !148 {
entry:
  %content = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %content, align 8, !dbg !147
  %uri = alloca ptr, align 8, !dbg !147
  store ptr %1, ptr %uri, align 8, !dbg !147
  %target = alloca ptr, align 8, !dbg !147
  store ptr %2, ptr %target, align 8, !dbg !147
  %content1 = load ptr, ptr %content, align 8, !dbg !156
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !156
  %call = call i64 @len(i64 %v.i64), !dbg !156
  %total = alloca i64, align 8, !dbg !156
  store i64 %call, ptr %total, align 8, !dbg !156
    #dbg_declare(ptr %total, !150, !DIExpression(), !157)
  %eq = icmp eq i64 %call, 0, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond, label %then, label %else, !dbg !156

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !158

else:                                             ; preds = %entry
  br label %merge, !dbg !158

merge:                                            ; preds = %else
  %content2 = load ptr, ptr %content, align 8, !dbg !159
  %v.i643 = ptrtoint ptr %content2 to i64, !dbg !159
  %uri4 = load ptr, ptr %uri, align 8, !dbg !159
  %v.i645 = ptrtoint ptr %uri4 to i64, !dbg !159
  %target6 = load ptr, ptr %target, align 8, !dbg !159
  %v.i647 = ptrtoint ptr %target6 to i64, !dbg !159
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !159
  %a.ptr8 = inttoptr i64 %v.i645 to ptr, !dbg !159
  %a.ptr9 = inttoptr i64 %v.i647 to ptr, !dbg !159
  %call10 = call ptr @try_line_match(ptr %a.ptr, i64 0, i64 0, ptr %a.ptr8, ptr %a.ptr9), !dbg !159
  %r.i64 = ptrtoint ptr %call10 to i64, !dbg !159
  %r0 = alloca i64, align 8, !dbg !159
  store i64 %r.i64, ptr %r0, align 8, !dbg !159
    #dbg_declare(ptr %r0, !151, !DIExpression(), !160)
  %call11 = call i64 @len(i64 %r.i64), !dbg !159
  %gt = icmp sgt i64 %call11, 0, !dbg !159
  %gt.i64 = zext i1 %gt to i64, !dbg !159
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !159
  br i1 %cond12, label %then13, label %else14, !dbg !159

then13:                                           ; preds = %merge
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !161
  ret ptr %ret.ptr, !dbg !161

else14:                                           ; preds = %merge
  br label %merge15, !dbg !161

merge15:                                          ; preds = %else14
  %pos = alloca i64, align 8, !dbg !162
  store i64 0, ptr %pos, align 8, !dbg !162
    #dbg_declare(ptr %pos, !152, !DIExpression(), !163)
  %line_num = alloca i64, align 8, !dbg !164
  store i64 0, ptr %line_num, align 8, !dbg !164
    #dbg_declare(ptr %line_num, !153, !DIExpression(), !165)
  br label %while.cond, !dbg !166

while.cond:                                       ; preds = %merge28, %merge15
  %pos16 = load i64, ptr %pos, align 8, !dbg !166
  %lt = icmp slt i64 %pos16, %call, !dbg !166
  %lt.i64 = zext i1 %lt to i64, !dbg !166
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !166
  br i1 %cond17, label %while.body, label %while.end, !dbg !166

while.body:                                       ; preds = %while.cond
  %content18 = load ptr, ptr %content, align 8, !dbg !166
  %v.i6419 = ptrtoint ptr %content18 to i64, !dbg !166
  %pos20 = load i64, ptr %pos, align 8, !dbg !166
  %a.ptr21 = inttoptr i64 %v.i6419 to ptr, !dbg !166
  %call22 = call i64 @byte_at(ptr %a.ptr21, i64 %pos20), !dbg !166
  %eq23 = icmp eq i64 %call22, 10, !dbg !166
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !166
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !166
  br i1 %cond25, label %then26, label %else27, !dbg !166

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !167

then26:                                           ; preds = %while.body
  %line_num29 = load i64, ptr %line_num, align 8, !dbg !168
  %add = add i64 %line_num29, 1, !dbg !168
  store i64 %add, ptr %line_num, align 8, !dbg !168
  %pos30 = load i64, ptr %pos, align 8, !dbg !169
  %add31 = add i64 %pos30, 1, !dbg !169
  %next = alloca i64, align 8, !dbg !169
  store i64 %add31, ptr %next, align 8, !dbg !169
    #dbg_declare(ptr %next, !154, !DIExpression(), !170)
  %lt32 = icmp slt i64 %add31, %call, !dbg !169
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !169
  %cond34 = trunc i64 %lt.i6433 to i1, !dbg !169
  br i1 %cond34, label %then35, label %else36, !dbg !169

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !171

merge28:                                          ; preds = %else27, %merge37
  %ifval58 = phi i64 [ %ifval, %merge37 ], [ 0, %else27 ], !dbg !171
  %pos59 = load i64, ptr %pos, align 8, !dbg !172
  %add60 = add i64 %pos59, 1, !dbg !172
  store i64 %add60, ptr %pos, align 8, !dbg !172
  br label %while.cond, !dbg !172

then35:                                           ; preds = %then26
  %content38 = load ptr, ptr %content, align 8, !dbg !173
  %v.i6439 = ptrtoint ptr %content38 to i64, !dbg !173
  %line_num40 = load i64, ptr %line_num, align 8, !dbg !173
  %uri41 = load ptr, ptr %uri, align 8, !dbg !173
  %v.i6442 = ptrtoint ptr %uri41 to i64, !dbg !173
  %target43 = load ptr, ptr %target, align 8, !dbg !173
  %v.i6444 = ptrtoint ptr %target43 to i64, !dbg !173
  %a.ptr45 = inttoptr i64 %v.i6439 to ptr, !dbg !173
  %a.ptr46 = inttoptr i64 %v.i6442 to ptr, !dbg !173
  %a.ptr47 = inttoptr i64 %v.i6444 to ptr, !dbg !173
  %call48 = call ptr @try_line_match(ptr %a.ptr45, i64 %add31, i64 %line_num40, ptr %a.ptr46, ptr %a.ptr47), !dbg !173
  %r.i6449 = ptrtoint ptr %call48 to i64, !dbg !173
  %r = alloca i64, align 8, !dbg !173
  store i64 %r.i6449, ptr %r, align 8, !dbg !173
    #dbg_declare(ptr %r, !155, !DIExpression(), !174)
  %call50 = call i64 @len(i64 %r.i6449), !dbg !173
  %gt51 = icmp sgt i64 %call50, 0, !dbg !173
  %gt.i6452 = zext i1 %gt51 to i64, !dbg !173
  %cond53 = trunc i64 %gt.i6452 to i1, !dbg !173
  br i1 %cond53, label %then54, label %else55, !dbg !173

else36:                                           ; preds = %then26
  br label %merge37, !dbg !171

merge37:                                          ; preds = %else36, %merge56
  %ifval = phi i64 [ 0, %merge56 ], [ 0, %else36 ], !dbg !171
  br label %merge28, !dbg !171

then54:                                           ; preds = %then35
  %ret.ptr57 = inttoptr i64 %r.i6449 to ptr, !dbg !171
  ret ptr %ret.ptr57, !dbg !171

else55:                                           ; preds = %then35
  br label %merge56, !dbg !171

merge56:                                          ; preds = %else55
  br label %merge37, !dbg !171
}

define internal i64 @is_def_line(ptr %0, i64 %1) !dbg !175 {
entry:
  %content = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %content, align 8, !dbg !167
  %line_start = alloca i64, align 8, !dbg !167
  store i64 %1, ptr %line_start, align 8, !dbg !167
  %content1 = load ptr, ptr %content, align 8, !dbg !178
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !178
  %line_start2 = load i64, ptr %line_start, align 8, !dbg !178
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !178
  %call = call i64 @skip_whitespace(ptr %a.ptr, i64 %line_start2), !dbg !178
  %ws = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %ws, align 8, !dbg !178
    #dbg_declare(ptr %ws, !177, !DIExpression(), !179)
  %content3 = load ptr, ptr %content, align 8, !dbg !178
  %v.i644 = ptrtoint ptr %content3 to i64, !dbg !178
  %call5 = call i64 @len(i64 %v.i644), !dbg !178
  %ge = icmp sge i64 %call, %call5, !dbg !178
  %ge.i64 = zext i1 %ge to i64, !dbg !178
  %cond = trunc i64 %ge.i64 to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

then:                                             ; preds = %entry
  ret i64 0, !dbg !180

else:                                             ; preds = %entry
  br label %merge, !dbg !180

merge:                                            ; preds = %else
  %content6 = load ptr, ptr %content, align 8, !dbg !180
  %v.i647 = ptrtoint ptr %content6 to i64, !dbg !180
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !180
  %call9 = call i64 @match_keyword_at(ptr %a.ptr8, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !180
  %eq = icmp eq i64 %call9, 1, !dbg !180
  %eq.i64 = zext i1 %eq to i64, !dbg !180
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !180
  br i1 %cond10, label %then11, label %else12, !dbg !180

then11:                                           ; preds = %merge
  ret i64 1, !dbg !181

else12:                                           ; preds = %merge
  br label %merge13, !dbg !181

merge13:                                          ; preds = %else12
  %content14 = load ptr, ptr %content, align 8, !dbg !181
  %v.i6415 = ptrtoint ptr %content14 to i64, !dbg !181
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !181
  %call17 = call i64 @match_keyword_at(ptr %a.ptr16, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !181
  %eq18 = icmp eq i64 %call17, 1, !dbg !181
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !181
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !181
  br i1 %cond20, label %then21, label %else22, !dbg !181

then21:                                           ; preds = %merge13
  ret i64 1, !dbg !182

else22:                                           ; preds = %merge13
  br label %merge23, !dbg !182

merge23:                                          ; preds = %else22
  %content24 = load ptr, ptr %content, align 8, !dbg !182
  %v.i6425 = ptrtoint ptr %content24 to i64, !dbg !182
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !182
  %call27 = call i64 @match_keyword_at(ptr %a.ptr26, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !182
  %eq28 = icmp eq i64 %call27, 1, !dbg !182
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !182
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !182
  br i1 %cond30, label %then31, label %else32, !dbg !182

then31:                                           ; preds = %merge23
  ret i64 1, !dbg !183

else32:                                           ; preds = %merge23
  br label %merge33, !dbg !183

merge33:                                          ; preds = %else32
  %content34 = load ptr, ptr %content, align 8, !dbg !183
  %v.i6435 = ptrtoint ptr %content34 to i64, !dbg !183
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !183
  %call37 = call i64 @match_keyword_at(ptr %a.ptr36, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !183
  %eq38 = icmp eq i64 %call37, 1, !dbg !183
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !183
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !183
  br i1 %cond40, label %then41, label %else42, !dbg !183

then41:                                           ; preds = %merge33
  ret i64 1, !dbg !184

else42:                                           ; preds = %merge33
  br label %merge43, !dbg !184

merge43:                                          ; preds = %else42
  %content44 = load ptr, ptr %content, align 8, !dbg !184
  %v.i6445 = ptrtoint ptr %content44 to i64, !dbg !184
  %a.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !184
  %call47 = call i64 @match_keyword_at(ptr %a.ptr46, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !184
  %eq48 = icmp eq i64 %call47, 1, !dbg !184
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !184
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !184
  br i1 %cond50, label %then51, label %else52, !dbg !184

then51:                                           ; preds = %merge43
  ret i64 1, !dbg !185

else52:                                           ; preds = %merge43
  br label %merge53, !dbg !185

merge53:                                          ; preds = %else52
  %content54 = load ptr, ptr %content, align 8, !dbg !185
  %v.i6455 = ptrtoint ptr %content54 to i64, !dbg !185
  %a.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !185
  %call57 = call i64 @match_keyword_at(ptr %a.ptr56, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !185
  %eq58 = icmp eq i64 %call57, 1, !dbg !185
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !185
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !185
  br i1 %cond60, label %then61, label %else62, !dbg !185

then61:                                           ; preds = %merge53
  ret i64 1, !dbg !186

else62:                                           ; preds = %merge53
  br label %merge63, !dbg !186

merge63:                                          ; preds = %else62
  %content64 = load ptr, ptr %content, align 8, !dbg !186
  %v.i6465 = ptrtoint ptr %content64 to i64, !dbg !186
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !186
  %call67 = call i64 @match_keyword_at(ptr %a.ptr66, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !186
  %eq68 = icmp eq i64 %call67, 1, !dbg !186
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !186
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !186
  br i1 %cond70, label %then71, label %else72, !dbg !186

then71:                                           ; preds = %merge63
  ret i64 1, !dbg !187

else72:                                           ; preds = %merge63
  br label %merge73, !dbg !187

merge73:                                          ; preds = %else72
  %content74 = load ptr, ptr %content, align 8, !dbg !187
  %v.i6475 = ptrtoint ptr %content74 to i64, !dbg !187
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !187
  %call77 = call i64 @match_keyword_at(ptr %a.ptr76, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !187
  %eq78 = icmp eq i64 %call77, 1, !dbg !187
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !187
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !187
  br i1 %cond80, label %then81, label %else82, !dbg !187

then81:                                           ; preds = %merge73
  ret i64 1, !dbg !188

else82:                                           ; preds = %merge73
  br label %merge83, !dbg !188

merge83:                                          ; preds = %else82
  %content84 = load ptr, ptr %content, align 8, !dbg !188
  %v.i6485 = ptrtoint ptr %content84 to i64, !dbg !188
  %a.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !188
  %call87 = call i64 @match_keyword_at(ptr %a.ptr86, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !188
  %eq88 = icmp eq i64 %call87, 1, !dbg !188
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !188
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !188
  br i1 %cond90, label %then91, label %else92, !dbg !188

then91:                                           ; preds = %merge83
  ret i64 1, !dbg !189

else92:                                           ; preds = %merge83
  br label %merge93, !dbg !189

merge93:                                          ; preds = %else92
  %content94 = load ptr, ptr %content, align 8, !dbg !189
  %v.i6495 = ptrtoint ptr %content94 to i64, !dbg !189
  %a.ptr96 = inttoptr i64 %v.i6495 to ptr, !dbg !189
  %call97 = call i64 @match_keyword_at(ptr %a.ptr96, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !189
  %eq98 = icmp eq i64 %call97, 1, !dbg !189
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !189
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !189
  br i1 %cond100, label %then101, label %else102, !dbg !189

then101:                                          ; preds = %merge93
  ret i64 1, !dbg !190

else102:                                          ; preds = %merge93
  br label %merge103, !dbg !190

merge103:                                         ; preds = %else102
  %content104 = load ptr, ptr %content, align 8, !dbg !190
  %v.i64105 = ptrtoint ptr %content104 to i64, !dbg !190
  %a.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !190
  %call107 = call i64 @match_keyword_at(ptr %a.ptr106, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !190
  %eq108 = icmp eq i64 %call107, 1, !dbg !190
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !190
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !190
  br i1 %cond110, label %then111, label %else112, !dbg !190

then111:                                          ; preds = %merge103
  ret i64 1, !dbg !191

else112:                                          ; preds = %merge103
  br label %merge113, !dbg !191

merge113:                                         ; preds = %else112
  %content114 = load ptr, ptr %content, align 8, !dbg !191
  %v.i64115 = ptrtoint ptr %content114 to i64, !dbg !191
  %a.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !191
  %call117 = call i64 @match_keyword_at(ptr %a.ptr116, i64 %call, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !191
  %eq118 = icmp eq i64 %call117, 1, !dbg !191
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !191
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !191
  br i1 %cond120, label %then121, label %else122, !dbg !191

then121:                                          ; preds = %merge113
  ret i64 1, !dbg !192

else122:                                          ; preds = %merge113
  br label %merge123, !dbg !192

merge123:                                         ; preds = %else122
  ret i64 0, !dbg !193
}

define i64 @scan_count(ptr %0) !dbg !194 {
entry:
  %content = alloca ptr, align 8, !dbg !193
  store ptr %0, ptr %content, align 8, !dbg !193
  %content1 = load ptr, ptr %content, align 8, !dbg !200
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !200
  %call = call i64 @len(i64 %v.i64), !dbg !200
  %total = alloca i64, align 8, !dbg !200
  store i64 %call, ptr %total, align 8, !dbg !200
    #dbg_declare(ptr %total, !196, !DIExpression(), !201)
  %eq = icmp eq i64 %call, 0, !dbg !200
  %eq.i64 = zext i1 %eq to i64, !dbg !200
  %cond = trunc i64 %eq.i64 to i1, !dbg !200
  br i1 %cond, label %then, label %else, !dbg !200

then:                                             ; preds = %entry
  ret i64 0, !dbg !202

else:                                             ; preds = %entry
  br label %merge, !dbg !202

merge:                                            ; preds = %else
  %count = alloca i64, align 8, !dbg !203
  store i64 0, ptr %count, align 8, !dbg !203
    #dbg_declare(ptr %count, !197, !DIExpression(), !204)
  %pos = alloca i64, align 8, !dbg !205
  store i64 0, ptr %pos, align 8, !dbg !205
    #dbg_declare(ptr %pos, !198, !DIExpression(), !206)
  %content2 = load ptr, ptr %content, align 8, !dbg !205
  %v.i643 = ptrtoint ptr %content2 to i64, !dbg !205
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !205
  %call4 = call i64 @is_def_line(ptr %a.ptr, i64 0), !dbg !205
  %eq5 = icmp eq i64 %call4, 1, !dbg !205
  %eq.i646 = zext i1 %eq5 to i64, !dbg !205
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !205
  br i1 %cond7, label %then8, label %else9, !dbg !205

then8:                                            ; preds = %merge
  %count11 = load i64, ptr %count, align 8, !dbg !207
  %add = add i64 %count11, 1, !dbg !207
  store i64 %add, ptr %count, align 8, !dbg !207
  br label %merge10, !dbg !207

else9:                                            ; preds = %merge
  br label %merge10, !dbg !207

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %add, %then8 ], [ 0, %else9 ], !dbg !207
  br label %while.cond, !dbg !208

while.cond:                                       ; preds = %merge24, %merge10
  %pos12 = load i64, ptr %pos, align 8, !dbg !208
  %lt = icmp slt i64 %pos12, %call, !dbg !208
  %lt.i64 = zext i1 %lt to i64, !dbg !208
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !208
  br i1 %cond13, label %while.body, label %while.end, !dbg !208

while.body:                                       ; preds = %while.cond
  %content14 = load ptr, ptr %content, align 8, !dbg !208
  %v.i6415 = ptrtoint ptr %content14 to i64, !dbg !208
  %pos16 = load i64, ptr %pos, align 8, !dbg !208
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !208
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %pos16), !dbg !208
  %eq19 = icmp eq i64 %call18, 10, !dbg !208
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !208
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !208
  br i1 %cond21, label %then22, label %else23, !dbg !208

while.end:                                        ; preds = %while.cond
  %count50 = load i64, ptr %count, align 8, !dbg !209
  ret i64 %count50, !dbg !209

then22:                                           ; preds = %while.body
  %pos25 = load i64, ptr %pos, align 8, !dbg !210
  %add26 = add i64 %pos25, 1, !dbg !210
  %next = alloca i64, align 8, !dbg !210
  store i64 %add26, ptr %next, align 8, !dbg !210
    #dbg_declare(ptr %next, !199, !DIExpression(), !211)
  %lt27 = icmp slt i64 %add26, %call, !dbg !210
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !210
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !210
  br i1 %cond29, label %then30, label %else31, !dbg !210

else23:                                           ; preds = %while.body
  br label %merge24, !dbg !212

merge24:                                          ; preds = %else23, %merge32
  %ifval47 = phi i64 [ %ifval46, %merge32 ], [ 0, %else23 ], !dbg !212
  %pos48 = load i64, ptr %pos, align 8, !dbg !213
  %add49 = add i64 %pos48, 1, !dbg !213
  store i64 %add49, ptr %pos, align 8, !dbg !213
  br label %while.cond, !dbg !213

then30:                                           ; preds = %then22
  %content33 = load ptr, ptr %content, align 8, !dbg !210
  %v.i6434 = ptrtoint ptr %content33 to i64, !dbg !210
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !210
  %call36 = call i64 @is_def_line(ptr %a.ptr35, i64 %add26), !dbg !210
  %eq37 = icmp eq i64 %call36, 1, !dbg !210
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !210
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !210
  br i1 %cond39, label %then40, label %else41, !dbg !210

else31:                                           ; preds = %then22
  br label %merge32, !dbg !212

merge32:                                          ; preds = %else31, %merge42
  %ifval46 = phi i64 [ %ifval45, %merge42 ], [ 0, %else31 ], !dbg !212
  br label %merge24, !dbg !212

then40:                                           ; preds = %then30
  %count43 = load i64, ptr %count, align 8, !dbg !212
  %add44 = add i64 %count43, 1, !dbg !212
  store i64 %add44, ptr %count, align 8, !dbg !212
  br label %merge42, !dbg !212

else41:                                           ; preds = %then30
  br label %merge42, !dbg !212

merge42:                                          ; preds = %else41, %then40
  %ifval45 = phi i64 [ %add44, %then40 ], [ 0, %else41 ], !dbg !212
  br label %merge32, !dbg !212
}

define ptr @find_word_at(ptr %0, i64 %1, i64 %2) !dbg !214 {
entry:
  %content = alloca ptr, align 8, !dbg !209
  store ptr %0, ptr %content, align 8, !dbg !209
  %line = alloca i64, align 8, !dbg !209
  store i64 %1, ptr %line, align 8, !dbg !209
  %col = alloca i64, align 8, !dbg !209
  store i64 %2, ptr %col, align 8, !dbg !209
  %content1 = load ptr, ptr %content, align 8, !dbg !223
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !223
  %call = call i64 @len(i64 %v.i64), !dbg !223
  %total = alloca i64, align 8, !dbg !223
  store i64 %call, ptr %total, align 8, !dbg !223
    #dbg_declare(ptr %total, !216, !DIExpression(), !224)
  %pos = alloca i64, align 8, !dbg !225
  store i64 0, ptr %pos, align 8, !dbg !225
    #dbg_declare(ptr %pos, !217, !DIExpression(), !226)
  %cur_line = alloca i64, align 8, !dbg !227
  store i64 0, ptr %cur_line, align 8, !dbg !227
    #dbg_declare(ptr %cur_line, !218, !DIExpression(), !228)
  br label %while.cond, !dbg !229

while.cond:                                       ; preds = %merge13, %entry
  %cur_line2 = load i64, ptr %cur_line, align 8, !dbg !229
  %line3 = load i64, ptr %line, align 8, !dbg !229
  %lt = icmp slt i64 %cur_line2, %line3, !dbg !229
  %lt.i64 = zext i1 %lt to i64, !dbg !229
  %cond = trunc i64 %lt.i64 to i1, !dbg !229
  br i1 %cond, label %while.body, label %while.end, !dbg !229

while.body:                                       ; preds = %while.cond
  %pos4 = load i64, ptr %pos, align 8, !dbg !229
  %ge = icmp sge i64 %pos4, %call, !dbg !229
  %ge.i64 = zext i1 %ge to i64, !dbg !229
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !229
  br i1 %cond5, label %then, label %else, !dbg !229

while.end:                                        ; preds = %while.cond
  %pos17 = load i64, ptr %pos, align 8, !dbg !230
  %line_start = alloca i64, align 8, !dbg !230
  store i64 %pos17, ptr %line_start, align 8, !dbg !230
    #dbg_declare(ptr %line_start, !219, !DIExpression(), !231)
  %col18 = load i64, ptr %col, align 8, !dbg !232
  %add19 = add i64 %pos17, %col18, !dbg !232
  %target_pos = alloca i64, align 8, !dbg !232
  store i64 %add19, ptr %target_pos, align 8, !dbg !232
    #dbg_declare(ptr %target_pos, !220, !DIExpression(), !233)
  %ge20 = icmp sge i64 %add19, %call, !dbg !232
  %ge.i6421 = zext i1 %ge20 to i64, !dbg !232
  %cond22 = trunc i64 %ge.i6421 to i1, !dbg !232
  br i1 %cond22, label %then23, label %else24, !dbg !232

then:                                             ; preds = %while.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !234

else:                                             ; preds = %while.body
  br label %merge, !dbg !234

merge:                                            ; preds = %else
  %content6 = load ptr, ptr %content, align 8, !dbg !234
  %v.i647 = ptrtoint ptr %content6 to i64, !dbg !234
  %pos8 = load i64, ptr %pos, align 8, !dbg !234
  %a.ptr = inttoptr i64 %v.i647 to ptr, !dbg !234
  %call9 = call i64 @byte_at(ptr %a.ptr, i64 %pos8), !dbg !234
  %eq = icmp eq i64 %call9, 10, !dbg !234
  %eq.i64 = zext i1 %eq to i64, !dbg !234
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !234
  br i1 %cond10, label %then11, label %else12, !dbg !234

then11:                                           ; preds = %merge
  %cur_line14 = load i64, ptr %cur_line, align 8, !dbg !235
  %add = add i64 %cur_line14, 1, !dbg !235
  store i64 %add, ptr %cur_line, align 8, !dbg !235
  br label %merge13, !dbg !235

else12:                                           ; preds = %merge
  br label %merge13, !dbg !235

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %add, %then11 ], [ 0, %else12 ], !dbg !235
  %pos15 = load i64, ptr %pos, align 8, !dbg !236
  %add16 = add i64 %pos15, 1, !dbg !236
  store i64 %add16, ptr %pos, align 8, !dbg !236
  br label %while.cond, !dbg !236

then23:                                           ; preds = %while.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !237

else24:                                           ; preds = %while.end
  br label %merge25, !dbg !237

merge25:                                          ; preds = %else24
  %content26 = load ptr, ptr %content, align 8, !dbg !237
  %v.i6427 = ptrtoint ptr %content26 to i64, !dbg !237
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !237
  %call29 = call i64 @byte_at(ptr %a.ptr28, i64 %add19), !dbg !237
  %call30 = call i64 @is_alnum(i64 %call29), !dbg !237
  %eq31 = icmp eq i64 %call30, 0, !dbg !237
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !237
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !237
  br i1 %cond33, label %then34, label %else35, !dbg !237

then34:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !238

else35:                                           ; preds = %merge25
  br label %merge36, !dbg !238

merge36:                                          ; preds = %else35
  %content37 = load ptr, ptr %content, align 8, !dbg !239
  %v.i6438 = ptrtoint ptr %content37 to i64, !dbg !239
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !239
  %call40 = call i64 @find_word_start_pos(ptr %a.ptr39, i64 %add19, i64 %pos17), !dbg !239
  %ws = alloca i64, align 8, !dbg !239
  store i64 %call40, ptr %ws, align 8, !dbg !239
    #dbg_declare(ptr %ws, !221, !DIExpression(), !240)
  %content41 = load ptr, ptr %content, align 8, !dbg !241
  %v.i6442 = ptrtoint ptr %content41 to i64, !dbg !241
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !241
  %call44 = call i64 @find_word_end_pos(ptr %a.ptr43, i64 %add19), !dbg !241
  %we = alloca i64, align 8, !dbg !241
  store i64 %call44, ptr %we, align 8, !dbg !241
    #dbg_declare(ptr %we, !222, !DIExpression(), !242)
  %content45 = load ptr, ptr %content, align 8, !dbg !241
  %v.i6446 = ptrtoint ptr %content45 to i64, !dbg !241
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !241
  %call48 = call i64 @byte_at(ptr %a.ptr47, i64 %call40), !dbg !241
  %call49 = call i64 @is_alpha(i64 %call48), !dbg !241
  %eq50 = icmp eq i64 %call49, 0, !dbg !241
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !241
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !241
  br i1 %cond52, label %then53, label %else54, !dbg !241

then53:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !243

else54:                                           ; preds = %merge36
  br label %merge55, !dbg !243

merge55:                                          ; preds = %else54
  %content56 = load ptr, ptr %content, align 8, !dbg !244
  %v.i6457 = ptrtoint ptr %content56 to i64, !dbg !244
  %call58 = call ptr @slice(i64 %v.i6457, i64 %call40, i64 %call44), !dbg !244
  %r.i64 = ptrtoint ptr %call58 to i64, !dbg !244
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !244
  ret ptr %ret.ptr, !dbg !244
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/lsp/symbols.vl", directory: ".")
!2 = distinct !DISubprogram(name: "is_alpha", linkageName: "is_alpha", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 26, column: 33, scope: !2)
!6 = !DILocation(line: 27, column: 34, scope: !2)
!7 = !DILocation(line: 28, column: 19, scope: !2)
!8 = !DILocation(line: 29, column: 5, scope: !2)
!9 = distinct !DISubprogram(name: "is_alnum", linkageName: "is_alnum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = !DILocation(line: 33, column: 28, scope: !9)
!11 = !DILocation(line: 34, column: 33, scope: !9)
!12 = !DILocation(line: 35, column: 5, scope: !9)
!13 = distinct !DISubprogram(name: "match_keyword_at", linkageName: "match_keyword_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!14 = !{!15, !17}
!15 = !DILocalVariable(name: "kw_len", scope: !13, file: !1, line: 39, type: !16)
!16 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!17 = !DILocalVariable(name: "i", scope: !13, file: !1, line: 41, type: !16)
!18 = !DILocation(line: 39, column: 5, scope: !13)
!19 = !DILocation(line: 39, scope: !13)
!20 = !DILocation(line: 40, column: 39, scope: !13)
!21 = !DILocation(line: 41, column: 5, scope: !13)
!22 = !DILocation(line: 41, scope: !13)
!23 = !DILocation(line: 42, column: 5, scope: !13)
!24 = !DILocation(line: 49, column: 5, scope: !13)
!25 = !DILocation(line: 44, column: 15, scope: !13)
!26 = !DILocation(line: 46, column: 13, scope: !13)
!27 = distinct !DISubprogram(name: "extract_ident", linkageName: "extract_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30}
!29 = !DILocalVariable(name: "total", scope: !27, file: !1, line: 53, type: !16)
!30 = !DILocalVariable(name: "end_pos", scope: !27, file: !1, line: 56, type: !16)
!31 = !DILocation(line: 53, column: 5, scope: !27)
!32 = !DILocation(line: 53, scope: !27)
!33 = !DILocation(line: 54, column: 23, scope: !27)
!34 = !DILocation(line: 55, column: 47, scope: !27)
!35 = !DILocation(line: 56, column: 5, scope: !27)
!36 = !DILocation(line: 56, scope: !27)
!37 = !DILocation(line: 57, column: 5, scope: !27)
!38 = !DILocation(line: 64, column: 5, scope: !27)
!39 = !DILocation(line: 59, column: 21, scope: !27)
!40 = !DILocation(line: 61, column: 13, scope: !27)
!41 = distinct !DISubprogram(name: "skip_whitespace", linkageName: "skip_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43, !44, !45}
!43 = !DILocalVariable(name: "p", scope: !41, file: !1, line: 68, type: !16)
!44 = !DILocalVariable(name: "total", scope: !41, file: !1, line: 69, type: !16)
!45 = !DILocalVariable(name: "ch", scope: !41, file: !1, line: 71, type: !16)
!46 = !DILocation(line: 68, column: 5, scope: !41)
!47 = !DILocation(line: 68, scope: !41)
!48 = !DILocation(line: 69, column: 5, scope: !41)
!49 = !DILocation(line: 69, scope: !41)
!50 = !DILocation(line: 70, column: 5, scope: !41)
!51 = !DILocation(line: 71, column: 9, scope: !41)
!52 = !DILocation(line: 71, scope: !41)
!53 = !DILocation(line: 82, column: 5, scope: !41)
!54 = !DILocation(line: 73, column: 15, scope: !41)
!55 = !DILocation(line: 78, column: 17, scope: !41)
!56 = !DILocation(line: 76, column: 19, scope: !41)
!57 = distinct !DISubprogram(name: "find_word_start_pos", linkageName: "find_word_start_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "p", scope: !57, file: !1, line: 86, type: !16)
!60 = !DILocation(line: 86, column: 5, scope: !57)
!61 = !DILocation(line: 86, scope: !57)
!62 = !DILocation(line: 87, column: 5, scope: !57)
!63 = !DILocation(line: 94, column: 5, scope: !57)
!64 = !DILocation(line: 89, column: 15, scope: !57)
!65 = !DILocation(line: 91, column: 13, scope: !57)
!66 = distinct !DISubprogram(name: "find_word_end_pos", linkageName: "find_word_end_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69}
!68 = !DILocalVariable(name: "p", scope: !66, file: !1, line: 98, type: !16)
!69 = !DILocalVariable(name: "total", scope: !66, file: !1, line: 99, type: !16)
!70 = !DILocation(line: 98, column: 5, scope: !66)
!71 = !DILocation(line: 98, scope: !66)
!72 = !DILocation(line: 99, column: 5, scope: !66)
!73 = !DILocation(line: 99, scope: !66)
!74 = !DILocation(line: 100, column: 5, scope: !66)
!75 = !DILocation(line: 107, column: 5, scope: !66)
!76 = !DILocation(line: 102, column: 15, scope: !66)
!77 = !DILocation(line: 104, column: 13, scope: !66)
!78 = distinct !DISubprogram(name: "format_location", linkageName: "format_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91}
!80 = !DILocalVariable(name: "end_col", scope: !78, file: !1, line: 115, type: !16)
!81 = !DILocalVariable(name: "sl_kv", scope: !78, file: !1, line: 116, type: !16)
!82 = !DILocalVariable(name: "sc_kv", scope: !78, file: !1, line: 117, type: !16)
!83 = !DILocalVariable(name: "start_obj", scope: !78, file: !1, line: 118, type: !16)
!84 = !DILocalVariable(name: "el_kv", scope: !78, file: !1, line: 119, type: !16)
!85 = !DILocalVariable(name: "ec_kv", scope: !78, file: !1, line: 120, type: !16)
!86 = !DILocalVariable(name: "end_obj", scope: !78, file: !1, line: 121, type: !16)
!87 = !DILocalVariable(name: "rs_kv", scope: !78, file: !1, line: 122, type: !16)
!88 = !DILocalVariable(name: "re_kv", scope: !78, file: !1, line: 123, type: !16)
!89 = !DILocalVariable(name: "range_obj", scope: !78, file: !1, line: 124, type: !16)
!90 = !DILocalVariable(name: "uri_kv", scope: !78, file: !1, line: 125, type: !16)
!91 = !DILocalVariable(name: "range_kv", scope: !78, file: !1, line: 126, type: !16)
!92 = !DILocation(line: 115, column: 5, scope: !78)
!93 = !DILocation(line: 115, scope: !78)
!94 = !DILocation(line: 116, column: 5, scope: !78)
!95 = !DILocation(line: 116, scope: !78)
!96 = !DILocation(line: 117, column: 5, scope: !78)
!97 = !DILocation(line: 117, scope: !78)
!98 = !DILocation(line: 118, column: 5, scope: !78)
!99 = !DILocation(line: 118, scope: !78)
!100 = !DILocation(line: 119, column: 5, scope: !78)
!101 = !DILocation(line: 119, scope: !78)
!102 = !DILocation(line: 120, column: 5, scope: !78)
!103 = !DILocation(line: 120, scope: !78)
!104 = !DILocation(line: 121, column: 5, scope: !78)
!105 = !DILocation(line: 121, scope: !78)
!106 = !DILocation(line: 122, column: 5, scope: !78)
!107 = !DILocation(line: 122, scope: !78)
!108 = !DILocation(line: 123, column: 5, scope: !78)
!109 = !DILocation(line: 123, scope: !78)
!110 = !DILocation(line: 124, column: 5, scope: !78)
!111 = !DILocation(line: 124, scope: !78)
!112 = !DILocation(line: 125, column: 5, scope: !78)
!113 = !DILocation(line: 125, scope: !78)
!114 = !DILocation(line: 126, column: 5, scope: !78)
!115 = !DILocation(line: 126, scope: !78)
!116 = !DILocation(line: 127, column: 5, scope: !78)
!117 = distinct !DISubprogram(name: "try_line_match", linkageName: "try_line_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120, !121, !122}
!119 = !DILocalVariable(name: "ws", scope: !117, file: !1, line: 136, type: !16)
!120 = !DILocalVariable(name: "name_pos", scope: !117, file: !1, line: 139, type: !16)
!121 = !DILocalVariable(name: "nm", scope: !117, file: !1, line: 191, type: !16)
!122 = !DILocalVariable(name: "col", scope: !117, file: !1, line: 194, type: !16)
!123 = !DILocation(line: 136, column: 5, scope: !117)
!124 = !DILocation(line: 136, scope: !117)
!125 = !DILocation(line: 137, column: 30, scope: !117)
!126 = !DILocation(line: 139, column: 5, scope: !117)
!127 = !DILocation(line: 139, scope: !117)
!128 = !DILocation(line: 142, column: 18, scope: !117)
!129 = !DILocation(line: 177, column: 53, scope: !117)
!130 = !DILocation(line: 191, column: 5, scope: !117)
!131 = !DILocation(line: 191, scope: !117)
!132 = !DILocation(line: 145, column: 22, scope: !117)
!133 = !DILocation(line: 148, column: 26, scope: !117)
!134 = !DILocation(line: 151, column: 30, scope: !117)
!135 = !DILocation(line: 154, column: 34, scope: !117)
!136 = !DILocation(line: 157, column: 38, scope: !117)
!137 = !DILocation(line: 160, column: 42, scope: !117)
!138 = !DILocation(line: 163, column: 46, scope: !117)
!139 = !DILocation(line: 166, column: 50, scope: !117)
!140 = !DILocation(line: 169, column: 54, scope: !117)
!141 = !DILocation(line: 172, column: 58, scope: !117)
!142 = !DILocation(line: 175, column: 62, scope: !117)
!143 = !DILocation(line: 192, column: 24, scope: !117)
!144 = !DILocation(line: 194, column: 9, scope: !117)
!145 = !DILocation(line: 194, scope: !117)
!146 = !DILocation(line: 195, column: 9, scope: !117)
!147 = !DILocation(line: 197, column: 5, scope: !117)
!148 = distinct !DISubprogram(name: "scan_and_find", linkageName: "scan_and_find", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150, !151, !152, !153, !154, !155}
!150 = !DILocalVariable(name: "total", scope: !148, file: !1, line: 208, type: !16)
!151 = !DILocalVariable(name: "r0", scope: !148, file: !1, line: 212, type: !16)
!152 = !DILocalVariable(name: "pos", scope: !148, file: !1, line: 216, type: !16)
!153 = !DILocalVariable(name: "line_num", scope: !148, file: !1, line: 217, type: !16)
!154 = !DILocalVariable(name: "next", scope: !148, file: !1, line: 221, type: !16)
!155 = !DILocalVariable(name: "r", scope: !148, file: !1, line: 223, type: !16)
!156 = !DILocation(line: 208, column: 5, scope: !148)
!157 = !DILocation(line: 208, scope: !148)
!158 = !DILocation(line: 209, column: 21, scope: !148)
!159 = !DILocation(line: 212, column: 5, scope: !148)
!160 = !DILocation(line: 212, scope: !148)
!161 = !DILocation(line: 213, column: 23, scope: !148)
!162 = !DILocation(line: 216, column: 5, scope: !148)
!163 = !DILocation(line: 216, scope: !148)
!164 = !DILocation(line: 217, column: 5, scope: !148)
!165 = !DILocation(line: 217, scope: !148)
!166 = !DILocation(line: 218, column: 5, scope: !148)
!167 = !DILocation(line: 229, column: 5, scope: !148)
!168 = !DILocation(line: 220, column: 22, scope: !148)
!169 = !DILocation(line: 221, column: 13, scope: !148)
!170 = !DILocation(line: 221, scope: !148)
!171 = !DILocation(line: 224, column: 34, scope: !148)
!172 = !DILocation(line: 227, column: 13, scope: !148)
!173 = !DILocation(line: 223, column: 17, scope: !148)
!174 = !DILocation(line: 223, scope: !148)
!175 = distinct !DISubprogram(name: "is_def_line", linkageName: "is_def_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177}
!177 = !DILocalVariable(name: "ws", scope: !175, file: !1, line: 233, type: !16)
!178 = !DILocation(line: 233, column: 5, scope: !175)
!179 = !DILocation(line: 233, scope: !175)
!180 = !DILocation(line: 234, column: 30, scope: !175)
!181 = !DILocation(line: 235, column: 56, scope: !175)
!182 = !DILocation(line: 236, column: 60, scope: !175)
!183 = !DILocation(line: 237, column: 58, scope: !175)
!184 = !DILocation(line: 238, column: 59, scope: !175)
!185 = !DILocation(line: 239, column: 59, scope: !175)
!186 = !DILocation(line: 240, column: 57, scope: !175)
!187 = !DILocation(line: 241, column: 52, scope: !175)
!188 = !DILocation(line: 242, column: 56, scope: !175)
!189 = !DILocation(line: 243, column: 54, scope: !175)
!190 = !DILocation(line: 244, column: 55, scope: !175)
!191 = !DILocation(line: 245, column: 55, scope: !175)
!192 = !DILocation(line: 246, column: 53, scope: !175)
!193 = !DILocation(line: 247, column: 5, scope: !175)
!194 = distinct !DISubprogram(name: "scan_count", linkageName: "scan_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !195)
!195 = !{!196, !197, !198, !199}
!196 = !DILocalVariable(name: "total", scope: !194, file: !1, line: 252, type: !16)
!197 = !DILocalVariable(name: "count", scope: !194, file: !1, line: 254, type: !16)
!198 = !DILocalVariable(name: "pos", scope: !194, file: !1, line: 255, type: !16)
!199 = !DILocalVariable(name: "next", scope: !194, file: !1, line: 262, type: !16)
!200 = !DILocation(line: 252, column: 5, scope: !194)
!201 = !DILocation(line: 252, scope: !194)
!202 = !DILocation(line: 253, column: 21, scope: !194)
!203 = !DILocation(line: 254, column: 5, scope: !194)
!204 = !DILocation(line: 254, scope: !194)
!205 = !DILocation(line: 255, column: 5, scope: !194)
!206 = !DILocation(line: 255, scope: !194)
!207 = !DILocation(line: 258, column: 45, scope: !194)
!208 = !DILocation(line: 260, column: 5, scope: !194)
!209 = !DILocation(line: 269, column: 5, scope: !194)
!210 = !DILocation(line: 262, column: 13, scope: !194)
!211 = !DILocation(line: 262, scope: !194)
!212 = !DILocation(line: 264, column: 60, scope: !194)
!213 = !DILocation(line: 267, column: 13, scope: !194)
!214 = distinct !DISubprogram(name: "find_word_at", linkageName: "find_word_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !215)
!215 = !{!216, !217, !218, !219, !220, !221, !222}
!216 = !DILocalVariable(name: "total", scope: !214, file: !1, line: 275, type: !16)
!217 = !DILocalVariable(name: "pos", scope: !214, file: !1, line: 276, type: !16)
!218 = !DILocalVariable(name: "cur_line", scope: !214, file: !1, line: 277, type: !16)
!219 = !DILocalVariable(name: "line_start", scope: !214, file: !1, line: 288, type: !16)
!220 = !DILocalVariable(name: "target_pos", scope: !214, file: !1, line: 289, type: !16)
!221 = !DILocalVariable(name: "ws", scope: !214, file: !1, line: 293, type: !16)
!222 = !DILocalVariable(name: "we", scope: !214, file: !1, line: 294, type: !16)
!223 = !DILocation(line: 275, column: 5, scope: !214)
!224 = !DILocation(line: 275, scope: !214)
!225 = !DILocation(line: 276, column: 5, scope: !214)
!226 = !DILocation(line: 276, scope: !214)
!227 = !DILocation(line: 277, column: 5, scope: !214)
!228 = !DILocation(line: 277, scope: !214)
!229 = !DILocation(line: 280, column: 5, scope: !214)
!230 = !DILocation(line: 288, column: 5, scope: !214)
!231 = !DILocation(line: 288, scope: !214)
!232 = !DILocation(line: 289, column: 5, scope: !214)
!233 = !DILocation(line: 289, scope: !214)
!234 = !DILocation(line: 281, column: 27, scope: !214)
!235 = !DILocation(line: 283, column: 22, scope: !214)
!236 = !DILocation(line: 285, column: 13, scope: !214)
!237 = !DILocation(line: 290, column: 30, scope: !214)
!238 = !DILocation(line: 291, column: 54, scope: !214)
!239 = !DILocation(line: 293, column: 5, scope: !214)
!240 = !DILocation(line: 293, scope: !214)
!241 = !DILocation(line: 294, column: 5, scope: !214)
!242 = !DILocation(line: 294, scope: !214)
!243 = !DILocation(line: 295, column: 46, scope: !214)
!244 = !DILocation(line: 296, column: 5, scope: !214)

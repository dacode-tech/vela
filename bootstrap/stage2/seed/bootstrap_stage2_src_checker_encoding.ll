; ModuleID = 'bootstrap/stage2/src/checker/encoding.vl'
source_filename = "bootstrap/stage2/src/checker/encoding.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64
@TYPE_U8 = external global i64
@TYPE_U64 = external global i64
@PROFILE_UNICODE = constant i64 0
@PROFILE_UNICODE_BASIC = constant i64 1
@PROFILE_ASCII = constant i64 2
@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unicode\00" }>
@.vstr.2 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unicode-basic\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ascii\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unicode\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unicode-basic\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ascii\00" }>
@.vstr.8 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"nfc_normalize\00" }>
@.vstr.9 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"nfd_normalize\00" }>
@.vstr.10 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"nfkc_normalize\00" }>
@.vstr.11 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"nfkd_normalize\00" }>
@.vstr.12 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"grapheme_count\00" }>
@.vstr.13 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"grapheme_at\00" }>
@.vstr.14 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"grapheme_iter\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"char_count\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"char_at\00" }>
@.vstr.17 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"is_valid_utf8\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"byte_len\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"is_ascii\00" }>
@.vstr.21 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Utf8Error\00" }>
@.vstr.22 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Utf8Error\00" }>
@.vstr.23 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"AsciiError\00" }>
@.vstr.24 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"AsciiError\00" }>
@.vstr.25 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"CStrError\00" }>
@.vstr.26 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"CStrError\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Utf8Error\00" }>
@.vstr.28 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"AsciiError\00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"CStrError\00" }>
@.vstr.30 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"from_utf8\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"from_utf8\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Arena\00" }>
@.vstr.33 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"from_utf8_lossy\00" }>
@.vstr.34 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"from_utf8_lossy\00" }>
@.vstr.35 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"from_utf8_unchecked\00" }>
@.vstr.36 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"from_utf8_unchecked\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"from_ascii\00" }>
@.vstr.38 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"from_ascii\00" }>
@.vstr.39 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"from_cstr\00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"from_cstr\00" }>
@.vstr.41 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"from_cstr_len\00" }>
@.vstr.42 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"from_cstr_len\00" }>
@.vstr.43 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"function '\00" }>
@.vstr.44 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"' requires string_encoding = '\00" }>
@.vstr.45 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"', current profile: \00" }>
@.vstr.46 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c". Enable the '\00" }>
@.vstr.47 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"' profile in your build configuration to use this function\00" }>
@.vstr.48 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"from_utf8\00" }>
@.vstr.49 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"from_utf8_lossy\00" }>
@.vstr.50 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"from_utf8_unchecked\00" }>
@.vstr.51 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"from_ascii\00" }>
@.vstr.52 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"from_cstr\00" }>
@.vstr.53 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"from_cstr_len\00" }>
@.vstr.54 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"from_utf8\00" }>
@.vstr.55 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"from_utf8_lossy\00" }>
@.vstr.56 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"from_utf8_unchecked\00" }>
@.vstr.57 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"from_ascii\00" }>
@.vstr.58 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"from_cstr\00" }>
@.vstr.59 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"from_cstr_len\00" }>
@.vstr.60 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"from_utf8() requires exactly 1 argument (&[u8]), got \00" }>
@.vstr.61 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Utf8Error\00" }>
@.vstr.62 = internal constant <{ i64, [69 x i8] }> <{ i64 68, [69 x i8] c"from_utf8_lossy() requires exactly 2 arguments (&Arena, &[u8]), got \00" }>
@.vstr.63 = internal constant <{ i64, [79 x i8] }> <{ i64 78, [79 x i8] c". The first argument must be an arena for allocation of the replacement string\00" }>
@.vstr.64 = internal constant <{ i64, [64 x i8] }> <{ i64 63, [64 x i8] c"from_utf8_unchecked() requires exactly 1 argument (&[u8]), got \00" }>
@.vstr.65 = internal constant <{ i64, [150 x i8] }> <{ i64 149, [150 x i8] c"from_utf8_unchecked() skips UTF-8 validation and requires @trust annotation on the enclosing function. Consider using from_utf8() for safe conversion\00" }>
@.vstr.66 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"from_ascii() requires exactly 1 argument (&[u8]), got \00" }>
@.vstr.67 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"AsciiError\00" }>
@.vstr.68 = internal constant <{ i64, [58 x i8] }> <{ i64 57, [58 x i8] c"from_cstr() requires exactly 1 argument (*const u8), got \00" }>
@.vstr.69 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"CStrError\00" }>
@.vstr.70 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"from_cstr_len() requires exactly 2 arguments (*const u8, u64), got \00" }>
@.vstr.71 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Utf8Error\00" }>
@.vstr.72 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.73 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>

define internal i64 @make_result_type(i64 %0, i64 %1) !dbg !2 {
entry:
  %ok_type = alloca i64, align 8
  store i64 %0, ptr %ok_type, align 8
  %err_type = alloca i64, align 8
  store i64 %1, ptr %err_type, align 8
  %args = alloca i64, align 8, !dbg !8
  %call = call i64 @List.new(), !dbg !8
  store i64 %call, ptr %args, align 8, !dbg !8, !tbaa !9
    #dbg_declare(ptr %args, !6, !DIExpression(), !13)
  %args1 = load i64, ptr %args, align 8, !dbg !8, !tbaa !9
  %ok_type2 = load i64, ptr %ok_type, align 8, !dbg !8, !tbaa !9
  %call3 = call i64 @List.push(i64 %args1, i64 %ok_type2), !dbg !8
  %args4 = load i64, ptr %args, align 8, !dbg !8, !tbaa !9
  %err_type5 = load i64, ptr %err_type, align 8, !dbg !8, !tbaa !9
  %call6 = call i64 @List.push(i64 %args4, i64 %err_type5), !dbg !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !14
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !14
  %args7 = load i64, ptr %args, align 8, !dbg !14, !tbaa !9
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !14
  store i64 %args7, ptr %field8, align 8, !dbg !14
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !14
  %shl = shl i64 %struct.i64, 8, !dbg !14
  %enum = or i64 %shl, 8, !dbg !14
  ret i64 %enum, !dbg !14
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare noalias ptr @malloc(i32)

define internal i64 @make_error_struct(i64 %0) !dbg !15 {
entry:
  %name = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %name, align 8, !dbg !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %name1 = load i64, ptr %name, align 8, !dbg !16, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 %name1, ptr %field, align 8, !dbg !16
  %call = call i64 @List.new(), !dbg !16
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %call, ptr %field2, align 8, !dbg !16
  %call3 = call i64 @List.new(), !dbg !16
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 %call3, ptr %field4, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %shl = shl i64 %struct.i64, 8, !dbg !16
  %enum = or i64 %shl, 5, !dbg !16
  ret i64 %enum, !dbg !16
}

define internal i64 @make_byte_slice() !dbg !17 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !18
  store i64 0, ptr %field, align 8, !dbg !18
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !18
  %TYPE_U8 = load i64, ptr @TYPE_U8, align 8, !dbg !18, !tbaa !9
  %field2 = getelementptr inbounds nuw { i64 }, ptr %struct1, i32 0, i32 0, !dbg !18
  store i64 %TYPE_U8, ptr %field2, align 8, !dbg !18
  %struct.i64 = ptrtoint ptr %struct1 to i64, !dbg !18
  %shl = shl i64 %struct.i64, 8, !dbg !18
  %enum = or i64 %shl, 3, !dbg !18
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !18
  store i64 %enum, ptr %field3, align 8, !dbg !18
  %struct.i644 = ptrtoint ptr %struct to i64, !dbg !18
  %shl5 = shl i64 %struct.i644, 8, !dbg !18
  %enum6 = or i64 %shl5, 2, !dbg !18
  ret i64 %enum6, !dbg !18
}

define internal i64 @make_raw_ptr() !dbg !19 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 0, ptr %field, align 8, !dbg !20
  %TYPE_U8 = load i64, ptr @TYPE_U8, align 8, !dbg !20, !tbaa !9
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 %TYPE_U8, ptr %field1, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  %shl = shl i64 %struct.i64, 8, !dbg !20
  %enum = or i64 %shl, 2, !dbg !20
  ret i64 %enum, !dbg !20
}

define i64 @profile_name(i64 %0) !dbg !21 {
entry:
  %profile = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %profile, align 8, !dbg !20
  %profile1 = load i64, ptr %profile, align 8, !dbg !20, !tbaa !9
  %eq = icmp eq i64 %profile1, 0, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %profile2 = load i64, ptr %profile, align 8, !dbg !22, !tbaa !9
  %eq3 = icmp eq i64 %profile2, 1, !dbg !22
  %eq.i644 = zext i1 %eq3 to i64, !dbg !22
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !22
  br i1 %cond5, label %then6, label %else7, !dbg !22

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !23

else7:                                            ; preds = %merge
  br label %merge8, !dbg !23

merge8:                                           ; preds = %else7
  %profile9 = load i64, ptr %profile, align 8, !dbg !23, !tbaa !9
  %eq10 = icmp eq i64 %profile9, 2, !dbg !23
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !23
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !23
  br i1 %cond12, label %then13, label %else14, !dbg !23

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !24

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !24

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !25
}

define i64 @profile_from_name(i64 %0) !dbg !26 {
entry:
  %name = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %name, align 8, !dbg !25
  %name1 = load i64, ptr %name, align 8, !dbg !25, !tbaa !9
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !25
  %cond = trunc i64 %streq to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 0, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !27, !tbaa !9
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !27
  %cond4 = trunc i64 %streq3 to i1, !dbg !27
  br i1 %cond4, label %then5, label %else6, !dbg !27

then5:                                            ; preds = %merge
  ret i64 1, !dbg !28

else6:                                            ; preds = %merge
  br label %merge7, !dbg !28

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !28, !tbaa !9
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !28
  %cond10 = trunc i64 %streq9 to i1, !dbg !28
  br i1 %cond10, label %then11, label %else12, !dbg !28

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !29

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !29

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !30
}

declare i64 @str_eq(i64, i64)

define internal i64 @gated_function_names() !dbg !31 {
entry:
  %names = alloca i64, align 8, !dbg !34
  %call = call i64 @List.new(), !dbg !34
  store i64 %call, ptr %names, align 8, !dbg !34, !tbaa !9
    #dbg_declare(ptr %names, !33, !DIExpression(), !35)
  %names1 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call2 = call i64 @List.push(i64 %names1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !34
  %names3 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call4 = call i64 @List.push(i64 %names3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !34
  %names5 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call6 = call i64 @List.push(i64 %names5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !34
  %names7 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call8 = call i64 @List.push(i64 %names7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !34
  %names9 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call10 = call i64 @List.push(i64 %names9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !34
  %names11 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call12 = call i64 @List.push(i64 %names11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !34
  %names13 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call14 = call i64 @List.push(i64 %names13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !34
  %names15 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call16 = call i64 @List.push(i64 %names15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !34
  %names17 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call18 = call i64 @List.push(i64 %names17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !34
  %names19 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call20 = call i64 @List.push(i64 %names19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !34
  %names21 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call22 = call i64 @List.push(i64 %names21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !34
  %names23 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call24 = call i64 @List.push(i64 %names23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !34
  %names25 = load i64, ptr %names, align 8, !dbg !34, !tbaa !9
  %call26 = call i64 @List.push(i64 %names25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !34
  %names27 = load i64, ptr %names, align 8, !dbg !36, !tbaa !9
  ret i64 %names27, !dbg !36
}

define internal i64 @gated_min_profiles() !dbg !37 {
entry:
  %profiles = alloca i64, align 8, !dbg !40
  %call = call i64 @List.new(), !dbg !40
  store i64 %call, ptr %profiles, align 8, !dbg !40, !tbaa !9
    #dbg_declare(ptr %profiles, !39, !DIExpression(), !41)
  %profiles1 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call2 = call i64 @List.push(i64 %profiles1, i64 0), !dbg !40
  %profiles3 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call4 = call i64 @List.push(i64 %profiles3, i64 0), !dbg !40
  %profiles5 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call6 = call i64 @List.push(i64 %profiles5, i64 0), !dbg !40
  %profiles7 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call8 = call i64 @List.push(i64 %profiles7, i64 0), !dbg !40
  %profiles9 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call10 = call i64 @List.push(i64 %profiles9, i64 0), !dbg !40
  %profiles11 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call12 = call i64 @List.push(i64 %profiles11, i64 0), !dbg !40
  %profiles13 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call14 = call i64 @List.push(i64 %profiles13, i64 0), !dbg !40
  %profiles15 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call16 = call i64 @List.push(i64 %profiles15, i64 1), !dbg !40
  %profiles17 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call18 = call i64 @List.push(i64 %profiles17, i64 1), !dbg !40
  %profiles19 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call20 = call i64 @List.push(i64 %profiles19, i64 1), !dbg !40
  %profiles21 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call22 = call i64 @List.push(i64 %profiles21, i64 2), !dbg !40
  %profiles23 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call24 = call i64 @List.push(i64 %profiles23, i64 2), !dbg !40
  %profiles25 = load i64, ptr %profiles, align 8, !dbg !40, !tbaa !9
  %call26 = call i64 @List.push(i64 %profiles25, i64 2), !dbg !40
  %profiles27 = load i64, ptr %profiles, align 8, !dbg !42, !tbaa !9
  ret i64 %profiles27, !dbg !42
}

define internal i64 @find_gated_index(i64 %0) !dbg !43 {
entry:
  %func_name = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %func_name, align 8, !dbg !42
  %call = call i64 @gated_function_names(), !dbg !48
  %names = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %names, align 8, !dbg !48
    #dbg_declare(ptr %names, !45, !DIExpression(), !49)
  %i = alloca i64, align 8, !dbg !50
  store i64 0, ptr %i, align 8, !dbg !50, !tbaa !9
    #dbg_declare(ptr %i, !46, !DIExpression(), !51)
  %call1 = call i64 @List.len(i64 %call), !dbg !52
  %len = alloca i64, align 8, !dbg !52
  store i64 %call1, ptr %len, align 8, !dbg !52
    #dbg_declare(ptr %len, !47, !DIExpression(), !53)
  %i2 = load i64, ptr %i, align 8, !dbg !52, !tbaa !9
  %lt = icmp slt i64 %i2, %call1, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %cond = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !52, !tbaa !9
  %idx = call i64 @List.__index(i64 %call, i64 %i3), !dbg !52
  %func_name4 = load i64, ptr %func_name, align 8, !dbg !52, !tbaa !9
  %streq = call i64 @str_eq(i64 %idx, i64 %func_name4), !dbg !52
  %cond5 = trunc i64 %streq to i1, !dbg !52
  br i1 %cond5, label %then6, label %else7, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else, %merge8
  %ifval = phi i64 [ %add, %merge8 ], [ 0, %else ], !dbg !54
  %i11 = load i64, ptr %i, align 8, !dbg !54, !tbaa !9
  %lt12 = icmp slt i64 %i11, %call1, !dbg !54
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !54
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !54
  br i1 %cond14, label %then15, label %else16, !dbg !54

then6:                                            ; preds = %then
  %i9 = load i64, ptr %i, align 8, !dbg !55, !tbaa !9
  ret i64 %i9, !dbg !55

else7:                                            ; preds = %then
  br label %merge8, !dbg !55

merge8:                                           ; preds = %else7
  %i10 = load i64, ptr %i, align 8, !dbg !54, !tbaa !9
  %add = add i64 %i10, 1, !dbg !54
  store i64 %add, ptr %i, align 8, !dbg !54, !tbaa !9
  br label %merge, !dbg !54

then15:                                           ; preds = %merge
  %i18 = load i64, ptr %i, align 8, !dbg !54, !tbaa !9
  %idx19 = call i64 @List.__index(i64 %call, i64 %i18), !dbg !54
  %func_name20 = load i64, ptr %func_name, align 8, !dbg !54, !tbaa !9
  %streq21 = call i64 @str_eq(i64 %idx19, i64 %func_name20), !dbg !54
  %cond22 = trunc i64 %streq21 to i1, !dbg !54
  br i1 %cond22, label %then23, label %else24, !dbg !54

else16:                                           ; preds = %merge
  br label %merge17, !dbg !56

merge17:                                          ; preds = %else16, %merge25
  %ifval29 = phi i64 [ %add28, %merge25 ], [ 0, %else16 ], !dbg !56
  %i30 = load i64, ptr %i, align 8, !dbg !56, !tbaa !9
  %lt31 = icmp slt i64 %i30, %call1, !dbg !56
  %lt.i6432 = zext i1 %lt31 to i64, !dbg !56
  %cond33 = trunc i64 %lt.i6432 to i1, !dbg !56
  br i1 %cond33, label %then34, label %else35, !dbg !56

then23:                                           ; preds = %then15
  %i26 = load i64, ptr %i, align 8, !dbg !57, !tbaa !9
  ret i64 %i26, !dbg !57

else24:                                           ; preds = %then15
  br label %merge25, !dbg !57

merge25:                                          ; preds = %else24
  %i27 = load i64, ptr %i, align 8, !dbg !56, !tbaa !9
  %add28 = add i64 %i27, 1, !dbg !56
  store i64 %add28, ptr %i, align 8, !dbg !56, !tbaa !9
  br label %merge17, !dbg !56

then34:                                           ; preds = %merge17
  %i37 = load i64, ptr %i, align 8, !dbg !56, !tbaa !9
  %idx38 = call i64 @List.__index(i64 %call, i64 %i37), !dbg !56
  %func_name39 = load i64, ptr %func_name, align 8, !dbg !56, !tbaa !9
  %streq40 = call i64 @str_eq(i64 %idx38, i64 %func_name39), !dbg !56
  %cond41 = trunc i64 %streq40 to i1, !dbg !56
  br i1 %cond41, label %then42, label %else43, !dbg !56

else35:                                           ; preds = %merge17
  br label %merge36, !dbg !58

merge36:                                          ; preds = %else35, %merge44
  %ifval48 = phi i64 [ %add47, %merge44 ], [ 0, %else35 ], !dbg !58
  %i49 = load i64, ptr %i, align 8, !dbg !58, !tbaa !9
  %lt50 = icmp slt i64 %i49, %call1, !dbg !58
  %lt.i6451 = zext i1 %lt50 to i64, !dbg !58
  %cond52 = trunc i64 %lt.i6451 to i1, !dbg !58
  br i1 %cond52, label %then53, label %else54, !dbg !58

then42:                                           ; preds = %then34
  %i45 = load i64, ptr %i, align 8, !dbg !59, !tbaa !9
  ret i64 %i45, !dbg !59

else43:                                           ; preds = %then34
  br label %merge44, !dbg !59

merge44:                                          ; preds = %else43
  %i46 = load i64, ptr %i, align 8, !dbg !58, !tbaa !9
  %add47 = add i64 %i46, 1, !dbg !58
  store i64 %add47, ptr %i, align 8, !dbg !58, !tbaa !9
  br label %merge36, !dbg !58

then53:                                           ; preds = %merge36
  %i56 = load i64, ptr %i, align 8, !dbg !58, !tbaa !9
  %idx57 = call i64 @List.__index(i64 %call, i64 %i56), !dbg !58
  %func_name58 = load i64, ptr %func_name, align 8, !dbg !58, !tbaa !9
  %streq59 = call i64 @str_eq(i64 %idx57, i64 %func_name58), !dbg !58
  %cond60 = trunc i64 %streq59 to i1, !dbg !58
  br i1 %cond60, label %then61, label %else62, !dbg !58

else54:                                           ; preds = %merge36
  br label %merge55, !dbg !60

merge55:                                          ; preds = %else54, %merge63
  %ifval67 = phi i64 [ %add66, %merge63 ], [ 0, %else54 ], !dbg !60
  %i68 = load i64, ptr %i, align 8, !dbg !60, !tbaa !9
  %lt69 = icmp slt i64 %i68, %call1, !dbg !60
  %lt.i6470 = zext i1 %lt69 to i64, !dbg !60
  %cond71 = trunc i64 %lt.i6470 to i1, !dbg !60
  br i1 %cond71, label %then72, label %else73, !dbg !60

then61:                                           ; preds = %then53
  %i64 = load i64, ptr %i, align 8, !dbg !61, !tbaa !9
  ret i64 %i64, !dbg !61

else62:                                           ; preds = %then53
  br label %merge63, !dbg !61

merge63:                                          ; preds = %else62
  %i65 = load i64, ptr %i, align 8, !dbg !60, !tbaa !9
  %add66 = add i64 %i65, 1, !dbg !60
  store i64 %add66, ptr %i, align 8, !dbg !60, !tbaa !9
  br label %merge55, !dbg !60

then72:                                           ; preds = %merge55
  %i75 = load i64, ptr %i, align 8, !dbg !60, !tbaa !9
  %idx76 = call i64 @List.__index(i64 %call, i64 %i75), !dbg !60
  %func_name77 = load i64, ptr %func_name, align 8, !dbg !60, !tbaa !9
  %streq78 = call i64 @str_eq(i64 %idx76, i64 %func_name77), !dbg !60
  %cond79 = trunc i64 %streq78 to i1, !dbg !60
  br i1 %cond79, label %then80, label %else81, !dbg !60

else73:                                           ; preds = %merge55
  br label %merge74, !dbg !62

merge74:                                          ; preds = %else73, %merge82
  %ifval86 = phi i64 [ %add85, %merge82 ], [ 0, %else73 ], !dbg !62
  %i87 = load i64, ptr %i, align 8, !dbg !62, !tbaa !9
  %lt88 = icmp slt i64 %i87, %call1, !dbg !62
  %lt.i6489 = zext i1 %lt88 to i64, !dbg !62
  %cond90 = trunc i64 %lt.i6489 to i1, !dbg !62
  br i1 %cond90, label %then91, label %else92, !dbg !62

then80:                                           ; preds = %then72
  %i83 = load i64, ptr %i, align 8, !dbg !63, !tbaa !9
  ret i64 %i83, !dbg !63

else81:                                           ; preds = %then72
  br label %merge82, !dbg !63

merge82:                                          ; preds = %else81
  %i84 = load i64, ptr %i, align 8, !dbg !62, !tbaa !9
  %add85 = add i64 %i84, 1, !dbg !62
  store i64 %add85, ptr %i, align 8, !dbg !62, !tbaa !9
  br label %merge74, !dbg !62

then91:                                           ; preds = %merge74
  %i94 = load i64, ptr %i, align 8, !dbg !62, !tbaa !9
  %idx95 = call i64 @List.__index(i64 %call, i64 %i94), !dbg !62
  %func_name96 = load i64, ptr %func_name, align 8, !dbg !62, !tbaa !9
  %streq97 = call i64 @str_eq(i64 %idx95, i64 %func_name96), !dbg !62
  %cond98 = trunc i64 %streq97 to i1, !dbg !62
  br i1 %cond98, label %then99, label %else100, !dbg !62

else92:                                           ; preds = %merge74
  br label %merge93, !dbg !64

merge93:                                          ; preds = %else92, %merge101
  %ifval105 = phi i64 [ %add104, %merge101 ], [ 0, %else92 ], !dbg !64
  %i106 = load i64, ptr %i, align 8, !dbg !64, !tbaa !9
  %lt107 = icmp slt i64 %i106, %call1, !dbg !64
  %lt.i64108 = zext i1 %lt107 to i64, !dbg !64
  %cond109 = trunc i64 %lt.i64108 to i1, !dbg !64
  br i1 %cond109, label %then110, label %else111, !dbg !64

then99:                                           ; preds = %then91
  %i102 = load i64, ptr %i, align 8, !dbg !65, !tbaa !9
  ret i64 %i102, !dbg !65

else100:                                          ; preds = %then91
  br label %merge101, !dbg !65

merge101:                                         ; preds = %else100
  %i103 = load i64, ptr %i, align 8, !dbg !64, !tbaa !9
  %add104 = add i64 %i103, 1, !dbg !64
  store i64 %add104, ptr %i, align 8, !dbg !64, !tbaa !9
  br label %merge93, !dbg !64

then110:                                          ; preds = %merge93
  %i113 = load i64, ptr %i, align 8, !dbg !64, !tbaa !9
  %idx114 = call i64 @List.__index(i64 %call, i64 %i113), !dbg !64
  %func_name115 = load i64, ptr %func_name, align 8, !dbg !64, !tbaa !9
  %streq116 = call i64 @str_eq(i64 %idx114, i64 %func_name115), !dbg !64
  %cond117 = trunc i64 %streq116 to i1, !dbg !64
  br i1 %cond117, label %then118, label %else119, !dbg !64

else111:                                          ; preds = %merge93
  br label %merge112, !dbg !66

merge112:                                         ; preds = %else111, %merge120
  %ifval124 = phi i64 [ %add123, %merge120 ], [ 0, %else111 ], !dbg !66
  %i125 = load i64, ptr %i, align 8, !dbg !66, !tbaa !9
  %lt126 = icmp slt i64 %i125, %call1, !dbg !66
  %lt.i64127 = zext i1 %lt126 to i64, !dbg !66
  %cond128 = trunc i64 %lt.i64127 to i1, !dbg !66
  br i1 %cond128, label %then129, label %else130, !dbg !66

then118:                                          ; preds = %then110
  %i121 = load i64, ptr %i, align 8, !dbg !67, !tbaa !9
  ret i64 %i121, !dbg !67

else119:                                          ; preds = %then110
  br label %merge120, !dbg !67

merge120:                                         ; preds = %else119
  %i122 = load i64, ptr %i, align 8, !dbg !66, !tbaa !9
  %add123 = add i64 %i122, 1, !dbg !66
  store i64 %add123, ptr %i, align 8, !dbg !66, !tbaa !9
  br label %merge112, !dbg !66

then129:                                          ; preds = %merge112
  %i132 = load i64, ptr %i, align 8, !dbg !66, !tbaa !9
  %idx133 = call i64 @List.__index(i64 %call, i64 %i132), !dbg !66
  %func_name134 = load i64, ptr %func_name, align 8, !dbg !66, !tbaa !9
  %streq135 = call i64 @str_eq(i64 %idx133, i64 %func_name134), !dbg !66
  %cond136 = trunc i64 %streq135 to i1, !dbg !66
  br i1 %cond136, label %then137, label %else138, !dbg !66

else130:                                          ; preds = %merge112
  br label %merge131, !dbg !68

merge131:                                         ; preds = %else130, %merge139
  %ifval143 = phi i64 [ %add142, %merge139 ], [ 0, %else130 ], !dbg !68
  %i144 = load i64, ptr %i, align 8, !dbg !68, !tbaa !9
  %lt145 = icmp slt i64 %i144, %call1, !dbg !68
  %lt.i64146 = zext i1 %lt145 to i64, !dbg !68
  %cond147 = trunc i64 %lt.i64146 to i1, !dbg !68
  br i1 %cond147, label %then148, label %else149, !dbg !68

then137:                                          ; preds = %then129
  %i140 = load i64, ptr %i, align 8, !dbg !69, !tbaa !9
  ret i64 %i140, !dbg !69

else138:                                          ; preds = %then129
  br label %merge139, !dbg !69

merge139:                                         ; preds = %else138
  %i141 = load i64, ptr %i, align 8, !dbg !68, !tbaa !9
  %add142 = add i64 %i141, 1, !dbg !68
  store i64 %add142, ptr %i, align 8, !dbg !68, !tbaa !9
  br label %merge131, !dbg !68

then148:                                          ; preds = %merge131
  %i151 = load i64, ptr %i, align 8, !dbg !68, !tbaa !9
  %idx152 = call i64 @List.__index(i64 %call, i64 %i151), !dbg !68
  %func_name153 = load i64, ptr %func_name, align 8, !dbg !68, !tbaa !9
  %streq154 = call i64 @str_eq(i64 %idx152, i64 %func_name153), !dbg !68
  %cond155 = trunc i64 %streq154 to i1, !dbg !68
  br i1 %cond155, label %then156, label %else157, !dbg !68

else149:                                          ; preds = %merge131
  br label %merge150, !dbg !70

merge150:                                         ; preds = %else149, %merge158
  %ifval162 = phi i64 [ %add161, %merge158 ], [ 0, %else149 ], !dbg !70
  %i163 = load i64, ptr %i, align 8, !dbg !70, !tbaa !9
  %lt164 = icmp slt i64 %i163, %call1, !dbg !70
  %lt.i64165 = zext i1 %lt164 to i64, !dbg !70
  %cond166 = trunc i64 %lt.i64165 to i1, !dbg !70
  br i1 %cond166, label %then167, label %else168, !dbg !70

then156:                                          ; preds = %then148
  %i159 = load i64, ptr %i, align 8, !dbg !71, !tbaa !9
  ret i64 %i159, !dbg !71

else157:                                          ; preds = %then148
  br label %merge158, !dbg !71

merge158:                                         ; preds = %else157
  %i160 = load i64, ptr %i, align 8, !dbg !70, !tbaa !9
  %add161 = add i64 %i160, 1, !dbg !70
  store i64 %add161, ptr %i, align 8, !dbg !70, !tbaa !9
  br label %merge150, !dbg !70

then167:                                          ; preds = %merge150
  %i170 = load i64, ptr %i, align 8, !dbg !70, !tbaa !9
  %idx171 = call i64 @List.__index(i64 %call, i64 %i170), !dbg !70
  %func_name172 = load i64, ptr %func_name, align 8, !dbg !70, !tbaa !9
  %streq173 = call i64 @str_eq(i64 %idx171, i64 %func_name172), !dbg !70
  %cond174 = trunc i64 %streq173 to i1, !dbg !70
  br i1 %cond174, label %then175, label %else176, !dbg !70

else168:                                          ; preds = %merge150
  br label %merge169, !dbg !72

merge169:                                         ; preds = %else168, %merge177
  %ifval181 = phi i64 [ %add180, %merge177 ], [ 0, %else168 ], !dbg !72
  %i182 = load i64, ptr %i, align 8, !dbg !72, !tbaa !9
  %lt183 = icmp slt i64 %i182, %call1, !dbg !72
  %lt.i64184 = zext i1 %lt183 to i64, !dbg !72
  %cond185 = trunc i64 %lt.i64184 to i1, !dbg !72
  br i1 %cond185, label %then186, label %else187, !dbg !72

then175:                                          ; preds = %then167
  %i178 = load i64, ptr %i, align 8, !dbg !73, !tbaa !9
  ret i64 %i178, !dbg !73

else176:                                          ; preds = %then167
  br label %merge177, !dbg !73

merge177:                                         ; preds = %else176
  %i179 = load i64, ptr %i, align 8, !dbg !72, !tbaa !9
  %add180 = add i64 %i179, 1, !dbg !72
  store i64 %add180, ptr %i, align 8, !dbg !72, !tbaa !9
  br label %merge169, !dbg !72

then186:                                          ; preds = %merge169
  %i189 = load i64, ptr %i, align 8, !dbg !72, !tbaa !9
  %idx190 = call i64 @List.__index(i64 %call, i64 %i189), !dbg !72
  %func_name191 = load i64, ptr %func_name, align 8, !dbg !72, !tbaa !9
  %streq192 = call i64 @str_eq(i64 %idx190, i64 %func_name191), !dbg !72
  %cond193 = trunc i64 %streq192 to i1, !dbg !72
  br i1 %cond193, label %then194, label %else195, !dbg !72

else187:                                          ; preds = %merge169
  br label %merge188, !dbg !74

merge188:                                         ; preds = %else187, %merge196
  %ifval200 = phi i64 [ %add199, %merge196 ], [ 0, %else187 ], !dbg !74
  %i201 = load i64, ptr %i, align 8, !dbg !74, !tbaa !9
  %lt202 = icmp slt i64 %i201, %call1, !dbg !74
  %lt.i64203 = zext i1 %lt202 to i64, !dbg !74
  %cond204 = trunc i64 %lt.i64203 to i1, !dbg !74
  br i1 %cond204, label %then205, label %else206, !dbg !74

then194:                                          ; preds = %then186
  %i197 = load i64, ptr %i, align 8, !dbg !75, !tbaa !9
  ret i64 %i197, !dbg !75

else195:                                          ; preds = %then186
  br label %merge196, !dbg !75

merge196:                                         ; preds = %else195
  %i198 = load i64, ptr %i, align 8, !dbg !74, !tbaa !9
  %add199 = add i64 %i198, 1, !dbg !74
  store i64 %add199, ptr %i, align 8, !dbg !74, !tbaa !9
  br label %merge188, !dbg !74

then205:                                          ; preds = %merge188
  %i208 = load i64, ptr %i, align 8, !dbg !74, !tbaa !9
  %idx209 = call i64 @List.__index(i64 %call, i64 %i208), !dbg !74
  %func_name210 = load i64, ptr %func_name, align 8, !dbg !74, !tbaa !9
  %streq211 = call i64 @str_eq(i64 %idx209, i64 %func_name210), !dbg !74
  %cond212 = trunc i64 %streq211 to i1, !dbg !74
  br i1 %cond212, label %then213, label %else214, !dbg !74

else206:                                          ; preds = %merge188
  br label %merge207, !dbg !76

merge207:                                         ; preds = %else206, %merge215
  %ifval219 = phi i64 [ %add218, %merge215 ], [ 0, %else206 ], !dbg !76
  %i220 = load i64, ptr %i, align 8, !dbg !76, !tbaa !9
  %lt221 = icmp slt i64 %i220, %call1, !dbg !76
  %lt.i64222 = zext i1 %lt221 to i64, !dbg !76
  %cond223 = trunc i64 %lt.i64222 to i1, !dbg !76
  br i1 %cond223, label %then224, label %else225, !dbg !76

then213:                                          ; preds = %then205
  %i216 = load i64, ptr %i, align 8, !dbg !77, !tbaa !9
  ret i64 %i216, !dbg !77

else214:                                          ; preds = %then205
  br label %merge215, !dbg !77

merge215:                                         ; preds = %else214
  %i217 = load i64, ptr %i, align 8, !dbg !76, !tbaa !9
  %add218 = add i64 %i217, 1, !dbg !76
  store i64 %add218, ptr %i, align 8, !dbg !76, !tbaa !9
  br label %merge207, !dbg !76

then224:                                          ; preds = %merge207
  %i227 = load i64, ptr %i, align 8, !dbg !76, !tbaa !9
  %idx228 = call i64 @List.__index(i64 %call, i64 %i227), !dbg !76
  %func_name229 = load i64, ptr %func_name, align 8, !dbg !76, !tbaa !9
  %streq230 = call i64 @str_eq(i64 %idx228, i64 %func_name229), !dbg !76
  %cond231 = trunc i64 %streq230 to i1, !dbg !76
  br i1 %cond231, label %then232, label %else233, !dbg !76

else225:                                          ; preds = %merge207
  br label %merge226, !dbg !78

merge226:                                         ; preds = %else225, %merge234
  %ifval238 = phi i64 [ %add237, %merge234 ], [ 0, %else225 ], !dbg !78
  ret i64 -1, !dbg !79

then232:                                          ; preds = %then224
  %i235 = load i64, ptr %i, align 8, !dbg !80, !tbaa !9
  ret i64 %i235, !dbg !80

else233:                                          ; preds = %then224
  br label %merge234, !dbg !80

merge234:                                         ; preds = %else233
  %i236 = load i64, ptr %i, align 8, !dbg !78, !tbaa !9
  %add237 = add i64 %i236, 1, !dbg !78
  store i64 %add237, ptr %i, align 8, !dbg !78, !tbaa !9
  br label %merge226, !dbg !78
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @Checker.register_encoding_types(i64 %0) !dbg !81 {
entry:
  %self = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %self, align 8, !dbg !79
  %self1 = load i64, ptr %self, align 8, !dbg !79, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %types = load i64, ptr %field, align 8, !dbg !79
  %call = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !79
  %call2 = call i64 @Map.set(i64 %types, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call), !dbg !79
  %self3 = load i64, ptr %self, align 8, !dbg !79, !tbaa !9
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !79
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !79
  %types6 = load i64, ptr %field5, align 8, !dbg !79
  %call7 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !79
  %call8 = call i64 @Map.set(i64 %types6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %call7), !dbg !79
  %self9 = load i64, ptr %self, align 8, !dbg !79, !tbaa !9
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !79
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !79
  %types12 = load i64, ptr %field11, align 8, !dbg !79
  %call13 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !79
  %call14 = call i64 @Map.set(i64 %types12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call13), !dbg !79
  %call15 = call i64 @make_byte_slice(), !dbg !95
  %byte_slice = alloca i64, align 8, !dbg !95
  store i64 %call15, ptr %byte_slice, align 8, !dbg !95
    #dbg_declare(ptr %byte_slice, !83, !DIExpression(), !96)
  %call16 = call i64 @make_raw_ptr(), !dbg !97
  %raw_ptr = alloca i64, align 8, !dbg !97
  store i64 %call16, ptr %raw_ptr, align 8, !dbg !97
    #dbg_declare(ptr %raw_ptr, !84, !DIExpression(), !98)
  %call17 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !99
  %utf8_err = alloca i64, align 8, !dbg !99
  store i64 %call17, ptr %utf8_err, align 8, !dbg !99
    #dbg_declare(ptr %utf8_err, !85, !DIExpression(), !100)
  %call18 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !101
  %ascii_err = alloca i64, align 8, !dbg !101
  store i64 %call18, ptr %ascii_err, align 8, !dbg !101
    #dbg_declare(ptr %ascii_err, !86, !DIExpression(), !102)
  %call19 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !103
  %cstr_err = alloca i64, align 8, !dbg !103
  store i64 %call19, ptr %cstr_err, align 8, !dbg !103
    #dbg_declare(ptr %cstr_err, !87, !DIExpression(), !104)
  %from_utf8_params = alloca i64, align 8, !dbg !105
  %call20 = call i64 @List.new(), !dbg !105
  store i64 %call20, ptr %from_utf8_params, align 8, !dbg !105, !tbaa !9
    #dbg_declare(ptr %from_utf8_params, !88, !DIExpression(), !106)
  %from_utf8_params21 = load i64, ptr %from_utf8_params, align 8, !dbg !105, !tbaa !9
  %call22 = call i64 @List.push(i64 %from_utf8_params21, i64 %call15), !dbg !105
  %self23 = load i64, ptr %self, align 8, !dbg !105, !tbaa !9
  %s.ptr24 = inttoptr i64 %self23 to ptr, !dbg !105
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !105
  %funcs = load i64, ptr %field25, align 8, !dbg !105
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !105
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field26, align 8, !dbg !105
  %from_utf8_params27 = load i64, ptr %from_utf8_params, align 8, !dbg !105, !tbaa !9
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !105
  store i64 %from_utf8_params27, ptr %field28, align 8, !dbg !105
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !105, !tbaa !9
  %call29 = call i64 @make_result_type(i64 %TYPE_STRING, i64 %call17), !dbg !105
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !105
  store i64 %call29, ptr %field30, align 8, !dbg !105
  %call31 = call i64 @List.new(), !dbg !105
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !105
  store i64 %call31, ptr %field32, align 8, !dbg !105
  %call33 = call i64 @List.new(), !dbg !105
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !105
  store i64 %call33, ptr %field34, align 8, !dbg !105
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !105
  %call35 = call i64 @Map.set(i64 %funcs, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %struct.i64), !dbg !105
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %field37 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !107
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !107
  %call38 = call i64 @List.new(), !dbg !107
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !107
  store i64 %call38, ptr %field39, align 8, !dbg !107
  %call40 = call i64 @List.new(), !dbg !107
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !107
  store i64 %call40, ptr %field41, align 8, !dbg !107
  %struct.i6442 = ptrtoint ptr %struct36 to i64, !dbg !107
  %shl = shl i64 %struct.i6442, 8, !dbg !107
  %enum = or i64 %shl, 5, !dbg !107
  %arena_type = alloca i64, align 8, !dbg !107
  store i64 %enum, ptr %arena_type, align 8, !dbg !107
    #dbg_declare(ptr %arena_type, !89, !DIExpression(), !108)
  %lossy_params = alloca i64, align 8, !dbg !109
  %call43 = call i64 @List.new(), !dbg !109
  store i64 %call43, ptr %lossy_params, align 8, !dbg !109, !tbaa !9
    #dbg_declare(ptr %lossy_params, !90, !DIExpression(), !110)
  %lossy_params44 = load i64, ptr %lossy_params, align 8, !dbg !109, !tbaa !9
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %field46 = getelementptr inbounds nuw { i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !109
  store i64 0, ptr %field46, align 8, !dbg !109
  %field47 = getelementptr inbounds nuw { i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !109
  store i64 %enum, ptr %field47, align 8, !dbg !109
  %struct.i6448 = ptrtoint ptr %struct45 to i64, !dbg !109
  %shl49 = shl i64 %struct.i6448, 8, !dbg !109
  %enum50 = or i64 %shl49, 2, !dbg !109
  %call51 = call i64 @List.push(i64 %lossy_params44, i64 %enum50), !dbg !109
  %lossy_params52 = load i64, ptr %lossy_params, align 8, !dbg !109, !tbaa !9
  %call53 = call i64 @List.push(i64 %lossy_params52, i64 %call15), !dbg !109
  %self54 = load i64, ptr %self, align 8, !dbg !109, !tbaa !9
  %s.ptr55 = inttoptr i64 %self54 to ptr, !dbg !109
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 4, !dbg !109
  %funcs57 = load i64, ptr %field56, align 8, !dbg !109
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !109
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field59, align 8, !dbg !109
  %lossy_params60 = load i64, ptr %lossy_params, align 8, !dbg !109, !tbaa !9
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !109
  store i64 %lossy_params60, ptr %field61, align 8, !dbg !109
  %TYPE_STRING62 = load i64, ptr @TYPE_STRING, align 8, !dbg !109, !tbaa !9
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 2, !dbg !109
  store i64 %TYPE_STRING62, ptr %field63, align 8, !dbg !109
  %call64 = call i64 @List.new(), !dbg !109
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 3, !dbg !109
  store i64 %call64, ptr %field65, align 8, !dbg !109
  %call66 = call i64 @List.new(), !dbg !109
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 4, !dbg !109
  store i64 %call66, ptr %field67, align 8, !dbg !109
  %struct.i6468 = ptrtoint ptr %struct58 to i64, !dbg !109
  %call69 = call i64 @Map.set(i64 %funcs57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %struct.i6468), !dbg !109
  %unchecked_params = alloca i64, align 8, !dbg !111
  %call70 = call i64 @List.new(), !dbg !111
  store i64 %call70, ptr %unchecked_params, align 8, !dbg !111, !tbaa !9
    #dbg_declare(ptr %unchecked_params, !91, !DIExpression(), !112)
  %unchecked_params71 = load i64, ptr %unchecked_params, align 8, !dbg !111, !tbaa !9
  %call72 = call i64 @List.push(i64 %unchecked_params71, i64 %call15), !dbg !111
  %self73 = load i64, ptr %self, align 8, !dbg !111, !tbaa !9
  %s.ptr74 = inttoptr i64 %self73 to ptr, !dbg !111
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 4, !dbg !111
  %funcs76 = load i64, ptr %field75, align 8, !dbg !111
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !111
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %field78, align 8, !dbg !111
  %unchecked_params79 = load i64, ptr %unchecked_params, align 8, !dbg !111, !tbaa !9
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !111
  store i64 %unchecked_params79, ptr %field80, align 8, !dbg !111
  %TYPE_STRING81 = load i64, ptr @TYPE_STRING, align 8, !dbg !111, !tbaa !9
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 2, !dbg !111
  store i64 %TYPE_STRING81, ptr %field82, align 8, !dbg !111
  %call83 = call i64 @List.new(), !dbg !111
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 3, !dbg !111
  store i64 %call83, ptr %field84, align 8, !dbg !111
  %call85 = call i64 @List.new(), !dbg !111
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 4, !dbg !111
  store i64 %call85, ptr %field86, align 8, !dbg !111
  %struct.i6487 = ptrtoint ptr %struct77 to i64, !dbg !111
  %call88 = call i64 @Map.set(i64 %funcs76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %struct.i6487), !dbg !111
  %ascii_params = alloca i64, align 8, !dbg !113
  %call89 = call i64 @List.new(), !dbg !113
  store i64 %call89, ptr %ascii_params, align 8, !dbg !113, !tbaa !9
    #dbg_declare(ptr %ascii_params, !92, !DIExpression(), !114)
  %ascii_params90 = load i64, ptr %ascii_params, align 8, !dbg !113, !tbaa !9
  %call91 = call i64 @List.push(i64 %ascii_params90, i64 %call15), !dbg !113
  %self92 = load i64, ptr %self, align 8, !dbg !113, !tbaa !9
  %s.ptr93 = inttoptr i64 %self92 to ptr, !dbg !113
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 4, !dbg !113
  %funcs95 = load i64, ptr %field94, align 8, !dbg !113
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %field97, align 8, !dbg !113
  %ascii_params98 = load i64, ptr %ascii_params, align 8, !dbg !113, !tbaa !9
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !113
  store i64 %ascii_params98, ptr %field99, align 8, !dbg !113
  %TYPE_STRING100 = load i64, ptr @TYPE_STRING, align 8, !dbg !113, !tbaa !9
  %call101 = call i64 @make_result_type(i64 %TYPE_STRING100, i64 %call18), !dbg !113
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 2, !dbg !113
  store i64 %call101, ptr %field102, align 8, !dbg !113
  %call103 = call i64 @List.new(), !dbg !113
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 3, !dbg !113
  store i64 %call103, ptr %field104, align 8, !dbg !113
  %call105 = call i64 @List.new(), !dbg !113
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 4, !dbg !113
  store i64 %call105, ptr %field106, align 8, !dbg !113
  %struct.i64107 = ptrtoint ptr %struct96 to i64, !dbg !113
  %call108 = call i64 @Map.set(i64 %funcs95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %struct.i64107), !dbg !113
  %cstr_params = alloca i64, align 8, !dbg !115
  %call109 = call i64 @List.new(), !dbg !115
  store i64 %call109, ptr %cstr_params, align 8, !dbg !115, !tbaa !9
    #dbg_declare(ptr %cstr_params, !93, !DIExpression(), !116)
  %cstr_params110 = load i64, ptr %cstr_params, align 8, !dbg !115, !tbaa !9
  %call111 = call i64 @List.push(i64 %cstr_params110, i64 %call16), !dbg !115
  %self112 = load i64, ptr %self, align 8, !dbg !115, !tbaa !9
  %s.ptr113 = inttoptr i64 %self112 to ptr, !dbg !115
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 4, !dbg !115
  %funcs115 = load i64, ptr %field114, align 8, !dbg !115
  %struct116 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 0, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %field117, align 8, !dbg !115
  %cstr_params118 = load i64, ptr %cstr_params, align 8, !dbg !115, !tbaa !9
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 1, !dbg !115
  store i64 %cstr_params118, ptr %field119, align 8, !dbg !115
  %TYPE_STRING120 = load i64, ptr @TYPE_STRING, align 8, !dbg !115, !tbaa !9
  %call121 = call i64 @make_result_type(i64 %TYPE_STRING120, i64 %call19), !dbg !115
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 2, !dbg !115
  store i64 %call121, ptr %field122, align 8, !dbg !115
  %call123 = call i64 @List.new(), !dbg !115
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 3, !dbg !115
  store i64 %call123, ptr %field124, align 8, !dbg !115
  %call125 = call i64 @List.new(), !dbg !115
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 4, !dbg !115
  store i64 %call125, ptr %field126, align 8, !dbg !115
  %struct.i64127 = ptrtoint ptr %struct116 to i64, !dbg !115
  %call128 = call i64 @Map.set(i64 %funcs115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %struct.i64127), !dbg !115
  %cstr_len_params = alloca i64, align 8, !dbg !117
  %call129 = call i64 @List.new(), !dbg !117
  store i64 %call129, ptr %cstr_len_params, align 8, !dbg !117, !tbaa !9
    #dbg_declare(ptr %cstr_len_params, !94, !DIExpression(), !118)
  %cstr_len_params130 = load i64, ptr %cstr_len_params, align 8, !dbg !117, !tbaa !9
  %call131 = call i64 @List.push(i64 %cstr_len_params130, i64 %call16), !dbg !117
  %cstr_len_params132 = load i64, ptr %cstr_len_params, align 8, !dbg !117, !tbaa !9
  %TYPE_U64 = load i64, ptr @TYPE_U64, align 8, !dbg !117, !tbaa !9
  %call133 = call i64 @List.push(i64 %cstr_len_params132, i64 %TYPE_U64), !dbg !117
  %self134 = load i64, ptr %self, align 8, !dbg !117, !tbaa !9
  %s.ptr135 = inttoptr i64 %self134 to ptr, !dbg !117
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 4, !dbg !117
  %funcs137 = load i64, ptr %field136, align 8, !dbg !117
  %struct138 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 0, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %field139, align 8, !dbg !117
  %cstr_len_params140 = load i64, ptr %cstr_len_params, align 8, !dbg !117, !tbaa !9
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 1, !dbg !117
  store i64 %cstr_len_params140, ptr %field141, align 8, !dbg !117
  %TYPE_STRING142 = load i64, ptr @TYPE_STRING, align 8, !dbg !117, !tbaa !9
  %call143 = call i64 @make_result_type(i64 %TYPE_STRING142, i64 %call17), !dbg !117
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 2, !dbg !117
  store i64 %call143, ptr %field144, align 8, !dbg !117
  %call145 = call i64 @List.new(), !dbg !117
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 3, !dbg !117
  store i64 %call145, ptr %field146, align 8, !dbg !117
  %call147 = call i64 @List.new(), !dbg !117
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct138, i32 0, i32 4, !dbg !117
  store i64 %call147, ptr %field148, align 8, !dbg !117
  %struct.i64149 = ptrtoint ptr %struct138 to i64, !dbg !117
  %call150 = call i64 @Map.set(i64 %funcs137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %struct.i64149), !dbg !117
  ret i64 %call150, !dbg !117
}

declare i64 @Map.set(i64, i64, i64)

define i64 @Checker.check_encoding_profile_call(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !119 {
entry:
  %self = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %self, align 8, !dbg !117
  %pos = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %pos, align 8, !dbg !117
  %func_name = alloca i64, align 8, !dbg !117
  store i64 %2, ptr %func_name, align 8, !dbg !117
  %current_profile = alloca i64, align 8, !dbg !117
  store i64 %3, ptr %current_profile, align 8, !dbg !117
  %func_name1 = load i64, ptr %func_name, align 8, !dbg !126, !tbaa !9
  %call = call i64 @find_gated_index(i64 %func_name1), !dbg !126
  %idx = alloca i64, align 8, !dbg !126
  store i64 %call, ptr %idx, align 8, !dbg !126
    #dbg_declare(ptr %idx, !121, !DIExpression(), !127)
  %lt = icmp slt i64 %call, 0, !dbg !126
  %lt.i64 = zext i1 %lt to i64, !dbg !126
  %cond = trunc i64 %lt.i64 to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %entry
  ret i64 1, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %call2 = call i64 @gated_min_profiles(), !dbg !129
  %profiles = alloca i64, align 8, !dbg !129
  store i64 %call2, ptr %profiles, align 8, !dbg !129
    #dbg_declare(ptr %profiles, !122, !DIExpression(), !130)
  %idx3 = call i64 @List.__index(i64 %call2, i64 %call), !dbg !131
  %required = alloca i64, align 8, !dbg !131
  store i64 %idx3, ptr %required, align 8, !dbg !131
    #dbg_declare(ptr %required, !123, !DIExpression(), !132)
  %current_profile4 = load i64, ptr %current_profile, align 8, !dbg !131, !tbaa !9
  %gt = icmp sgt i64 %current_profile4, %idx3, !dbg !131
  %gt.i64 = zext i1 %gt to i64, !dbg !131
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !131
  br i1 %cond5, label %then6, label %else7, !dbg !131

then6:                                            ; preds = %merge
  %call9 = call i64 @profile_name(i64 %idx3), !dbg !133
  %req_name = alloca i64, align 8, !dbg !133
  store i64 %call9, ptr %req_name, align 8, !dbg !133
    #dbg_declare(ptr %req_name, !124, !DIExpression(), !134)
  %current_profile10 = load i64, ptr %current_profile, align 8, !dbg !135, !tbaa !9
  %call11 = call i64 @profile_name(i64 %current_profile10), !dbg !135
  %cur_name = alloca i64, align 8, !dbg !135
  store i64 %call11, ptr %cur_name, align 8, !dbg !135
    #dbg_declare(ptr %cur_name, !125, !DIExpression(), !136)
  %self12 = load i64, ptr %self, align 8, !dbg !135, !tbaa !9
  %pos13 = load i64, ptr %pos, align 8, !dbg !135, !tbaa !9
  %func_name14 = load i64, ptr %func_name, align 8, !dbg !135, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %func_name14), !dbg !135
  %concat15 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !135
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 %call9), !dbg !135
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !135
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 %call11), !dbg !135
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !135
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 %call9), !dbg !135
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !135
  %call22 = call i64 @Checker.error(i64 %self12, i64 %pos13, i64 %concat21), !dbg !135
  ret i64 0, !dbg !137

else7:                                            ; preds = %merge
  br label %merge8, !dbg !137

merge8:                                           ; preds = %else7
  ret i64 1, !dbg !138
}

declare i64 @Checker.error(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @Checker.check_encoding_call(i64 %0, i64 %1, i64 %2) !dbg !139 {
entry:
  %self = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %self, align 8, !dbg !138
  %call = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %call, align 8, !dbg !138
  %func_name = alloca i64, align 8, !dbg !138
  store i64 %2, ptr %func_name, align 8, !dbg !138
  %func_name1 = load i64, ptr %func_name, align 8, !dbg !138, !tbaa !9
  %streq = call i64 @str_eq(i64 %func_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !138
  %cond = trunc i64 %streq to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !140, !tbaa !9
  %call3 = load i64, ptr %call, align 8, !dbg !140, !tbaa !9
  %call4 = call i64 @Checker.check_from_utf8(i64 %self2, i64 %call3), !dbg !140
  ret i64 %call4, !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %func_name5 = load i64, ptr %func_name, align 8, !dbg !140, !tbaa !9
  %streq6 = call i64 @str_eq(i64 %func_name5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !140
  %cond7 = trunc i64 %streq6 to i1, !dbg !140
  br i1 %cond7, label %then8, label %else9, !dbg !140

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !141, !tbaa !9
  %call12 = load i64, ptr %call, align 8, !dbg !141, !tbaa !9
  %call13 = call i64 @Checker.check_from_utf8_lossy(i64 %self11, i64 %call12), !dbg !141
  ret i64 %call13, !dbg !141

else9:                                            ; preds = %merge
  br label %merge10, !dbg !141

merge10:                                          ; preds = %else9
  %func_name14 = load i64, ptr %func_name, align 8, !dbg !141, !tbaa !9
  %streq15 = call i64 @str_eq(i64 %func_name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !141
  %cond16 = trunc i64 %streq15 to i1, !dbg !141
  br i1 %cond16, label %then17, label %else18, !dbg !141

then17:                                           ; preds = %merge10
  %self20 = load i64, ptr %self, align 8, !dbg !142, !tbaa !9
  %call21 = load i64, ptr %call, align 8, !dbg !142, !tbaa !9
  %call22 = call i64 @Checker.check_from_utf8_unchecked(i64 %self20, i64 %call21), !dbg !142
  ret i64 %call22, !dbg !142

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !142

merge19:                                          ; preds = %else18
  %func_name23 = load i64, ptr %func_name, align 8, !dbg !142, !tbaa !9
  %streq24 = call i64 @str_eq(i64 %func_name23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !142
  %cond25 = trunc i64 %streq24 to i1, !dbg !142
  br i1 %cond25, label %then26, label %else27, !dbg !142

then26:                                           ; preds = %merge19
  %self29 = load i64, ptr %self, align 8, !dbg !143, !tbaa !9
  %call30 = load i64, ptr %call, align 8, !dbg !143, !tbaa !9
  %call31 = call i64 @Checker.check_from_ascii(i64 %self29, i64 %call30), !dbg !143
  ret i64 %call31, !dbg !143

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !143

merge28:                                          ; preds = %else27
  %func_name32 = load i64, ptr %func_name, align 8, !dbg !143, !tbaa !9
  %streq33 = call i64 @str_eq(i64 %func_name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !143
  %cond34 = trunc i64 %streq33 to i1, !dbg !143
  br i1 %cond34, label %then35, label %else36, !dbg !143

then35:                                           ; preds = %merge28
  %self38 = load i64, ptr %self, align 8, !dbg !144, !tbaa !9
  %call39 = load i64, ptr %call, align 8, !dbg !144, !tbaa !9
  %call40 = call i64 @Checker.check_from_cstr(i64 %self38, i64 %call39), !dbg !144
  ret i64 %call40, !dbg !144

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !144

merge37:                                          ; preds = %else36
  %func_name41 = load i64, ptr %func_name, align 8, !dbg !144, !tbaa !9
  %streq42 = call i64 @str_eq(i64 %func_name41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !144
  %cond43 = trunc i64 %streq42 to i1, !dbg !144
  br i1 %cond43, label %then44, label %else45, !dbg !144

then44:                                           ; preds = %merge37
  %self47 = load i64, ptr %self, align 8, !dbg !145, !tbaa !9
  %call48 = load i64, ptr %call, align 8, !dbg !145, !tbaa !9
  %call49 = call i64 @Checker.check_from_cstr_len(i64 %self47, i64 %call48), !dbg !145
  ret i64 %call49, !dbg !145

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !145

merge46:                                          ; preds = %else45
  ret i64 11, !dbg !146
}

define i64 @Checker.check_from_utf8(i64 %0, i64 %1) !dbg !147 {
entry:
  %self = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %self, align 8, !dbg !150
  %call = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %call, align 8, !dbg !150
  %call1 = load i64, ptr %call, align 8, !dbg !150, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !150
  %args = load i64, ptr %field, align 8, !dbg !150
  %call2 = call i64 @List.len(i64 %args), !dbg !150
  %ne = icmp ne i64 %call2, 1, !dbg !150
  %ne.i64 = zext i1 %ne to i64, !dbg !150
  %cond = trunc i64 %ne.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !150, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !150, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !150
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !150
  %lp_pos = load i64, ptr %field6, align 8, !dbg !150
  %call7 = load i64, ptr %call, align 8, !dbg !150, !tbaa !9
  %s.ptr8 = inttoptr i64 %call7 to ptr, !dbg !150
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !150
  %args10 = load i64, ptr %field9, align 8, !dbg !150
  %call11 = call i64 @List.len(i64 %args10), !dbg !150
  %istr = call i64 @__vela_i64_to_string(i64 %call11), !dbg !150
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %istr), !dbg !150
  %call12 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 %concat), !dbg !150
  ret i64 11, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !153, !tbaa !9
  %call13 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !153
  %call14 = call i64 @make_result_type(i64 %TYPE_STRING, i64 %call13), !dbg !153
  %ret = alloca i64, align 8, !dbg !153
  store i64 %call14, ptr %ret, align 8, !dbg !153
    #dbg_declare(ptr %ret, !149, !DIExpression(), !154)
  ret i64 %call14, !dbg !155
}

define i64 @Checker.check_from_utf8_lossy(i64 %0, i64 %1) !dbg !156 {
entry:
  %self = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %self, align 8, !dbg !155
  %call = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %call, align 8, !dbg !155
  %call1 = load i64, ptr %call, align 8, !dbg !155, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !155
  %args = load i64, ptr %field, align 8, !dbg !155
  %call2 = call i64 @List.len(i64 %args), !dbg !155
  %ne = icmp ne i64 %call2, 2, !dbg !155
  %ne.i64 = zext i1 %ne to i64, !dbg !155
  %cond = trunc i64 %ne.i64 to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !155, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !155, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !155
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !155
  %lp_pos = load i64, ptr %field6, align 8, !dbg !155
  %call7 = load i64, ptr %call, align 8, !dbg !155, !tbaa !9
  %s.ptr8 = inttoptr i64 %call7 to ptr, !dbg !155
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !155
  %args10 = load i64, ptr %field9, align 8, !dbg !155
  %call11 = call i64 @List.len(i64 %args10), !dbg !155
  %istr = call i64 @__vela_i64_to_string(i64 %call11), !dbg !155
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 %istr), !dbg !155
  %concat12 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [79 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !155
  %call13 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 %concat12), !dbg !155
  ret i64 11, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !158, !tbaa !9
  ret i64 %TYPE_STRING, !dbg !158
}

define i64 @Checker.check_from_utf8_unchecked(i64 %0, i64 %1) !dbg !159 {
entry:
  %self = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %self, align 8, !dbg !158
  %call = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %call, align 8, !dbg !158
  %call1 = load i64, ptr %call, align 8, !dbg !158, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !158
  %args = load i64, ptr %field, align 8, !dbg !158
  %call2 = call i64 @List.len(i64 %args), !dbg !158
  %ne = icmp ne i64 %call2, 1, !dbg !158
  %ne.i64 = zext i1 %ne to i64, !dbg !158
  %cond = trunc i64 %ne.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !158, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !158, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !158
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !158
  %lp_pos = load i64, ptr %field6, align 8, !dbg !158
  %call7 = load i64, ptr %call, align 8, !dbg !158, !tbaa !9
  %s.ptr8 = inttoptr i64 %call7 to ptr, !dbg !158
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !158
  %args10 = load i64, ptr %field9, align 8, !dbg !158
  %call11 = call i64 @List.len(i64 %args10), !dbg !158
  %istr = call i64 @__vela_i64_to_string(i64 %call11), !dbg !158
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 %istr), !dbg !158
  %call12 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 %concat), !dbg !158
  ret i64 11, !dbg !160

else:                                             ; preds = %entry
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %self13 = load i64, ptr %self, align 8, !dbg !160, !tbaa !9
  %call14 = load i64, ptr %call, align 8, !dbg !160, !tbaa !9
  %s.ptr15 = inttoptr i64 %call14 to ptr, !dbg !160
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !160
  %lp_pos17 = load i64, ptr %field16, align 8, !dbg !160
  %call18 = call i64 @Checker.error(i64 %self13, i64 %lp_pos17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [150 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !160
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !161, !tbaa !9
  ret i64 %TYPE_STRING, !dbg !161
}

define i64 @Checker.check_from_ascii(i64 %0, i64 %1) !dbg !162 {
entry:
  %self = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %self, align 8, !dbg !161
  %call = alloca i64, align 8, !dbg !161
  store i64 %1, ptr %call, align 8, !dbg !161
  %call1 = load i64, ptr %call, align 8, !dbg !161, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !161
  %args = load i64, ptr %field, align 8, !dbg !161
  %call2 = call i64 @List.len(i64 %args), !dbg !161
  %ne = icmp ne i64 %call2, 1, !dbg !161
  %ne.i64 = zext i1 %ne to i64, !dbg !161
  %cond = trunc i64 %ne.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !161, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !161, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !161
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !161
  %lp_pos = load i64, ptr %field6, align 8, !dbg !161
  %call7 = load i64, ptr %call, align 8, !dbg !161, !tbaa !9
  %s.ptr8 = inttoptr i64 %call7 to ptr, !dbg !161
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !161
  %args10 = load i64, ptr %field9, align 8, !dbg !161
  %call11 = call i64 @List.len(i64 %args10), !dbg !161
  %istr = call i64 @__vela_i64_to_string(i64 %call11), !dbg !161
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 %istr), !dbg !161
  %call12 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 %concat), !dbg !161
  ret i64 11, !dbg !165

else:                                             ; preds = %entry
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !166, !tbaa !9
  %call13 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !166
  %call14 = call i64 @make_result_type(i64 %TYPE_STRING, i64 %call13), !dbg !166
  %ret = alloca i64, align 8, !dbg !166
  store i64 %call14, ptr %ret, align 8, !dbg !166
    #dbg_declare(ptr %ret, !164, !DIExpression(), !167)
  ret i64 %call14, !dbg !168
}

define i64 @Checker.check_from_cstr(i64 %0, i64 %1) !dbg !169 {
entry:
  %self = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %self, align 8, !dbg !168
  %call = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %call, align 8, !dbg !168
  %call1 = load i64, ptr %call, align 8, !dbg !168, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !168
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !168
  %args = load i64, ptr %field, align 8, !dbg !168
  %call2 = call i64 @List.len(i64 %args), !dbg !168
  %ne = icmp ne i64 %call2, 1, !dbg !168
  %ne.i64 = zext i1 %ne to i64, !dbg !168
  %cond = trunc i64 %ne.i64 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !168, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !168, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !168
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !168
  %lp_pos = load i64, ptr %field6, align 8, !dbg !168
  %call7 = load i64, ptr %call, align 8, !dbg !168, !tbaa !9
  %s.ptr8 = inttoptr i64 %call7 to ptr, !dbg !168
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !168
  %args10 = load i64, ptr %field9, align 8, !dbg !168
  %call11 = call i64 @List.len(i64 %args10), !dbg !168
  %istr = call i64 @__vela_i64_to_string(i64 %call11), !dbg !168
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 %istr), !dbg !168
  %call12 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 %concat), !dbg !168
  ret i64 11, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !173, !tbaa !9
  %call13 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !173
  %call14 = call i64 @make_result_type(i64 %TYPE_STRING, i64 %call13), !dbg !173
  %ret = alloca i64, align 8, !dbg !173
  store i64 %call14, ptr %ret, align 8, !dbg !173
    #dbg_declare(ptr %ret, !171, !DIExpression(), !174)
  ret i64 %call14, !dbg !175
}

define i64 @Checker.check_from_cstr_len(i64 %0, i64 %1) !dbg !176 {
entry:
  %self = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %self, align 8, !dbg !175
  %call = alloca i64, align 8, !dbg !175
  store i64 %1, ptr %call, align 8, !dbg !175
  %call1 = load i64, ptr %call, align 8, !dbg !175, !tbaa !9
  %s.ptr = inttoptr i64 %call1 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !175
  %args = load i64, ptr %field, align 8, !dbg !175
  %call2 = call i64 @List.len(i64 %args), !dbg !175
  %ne = icmp ne i64 %call2, 2, !dbg !175
  %ne.i64 = zext i1 %ne to i64, !dbg !175
  %cond = trunc i64 %ne.i64 to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !175, !tbaa !9
  %call4 = load i64, ptr %call, align 8, !dbg !175, !tbaa !9
  %s.ptr5 = inttoptr i64 %call4 to ptr, !dbg !175
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !175
  %lp_pos = load i64, ptr %field6, align 8, !dbg !175
  %call7 = load i64, ptr %call, align 8, !dbg !175, !tbaa !9
  %s.ptr8 = inttoptr i64 %call7 to ptr, !dbg !175
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !175
  %args10 = load i64, ptr %field9, align 8, !dbg !175
  %call11 = call i64 @List.len(i64 %args10), !dbg !175
  %istr = call i64 @__vela_i64_to_string(i64 %call11), !dbg !175
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), i64 %istr), !dbg !175
  %call12 = call i64 @Checker.error(i64 %self3, i64 %lp_pos, i64 %concat), !dbg !175
  ret i64 11, !dbg !179

else:                                             ; preds = %entry
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !180, !tbaa !9
  %call13 = call i64 @make_error_struct(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !180
  %call14 = call i64 @make_result_type(i64 %TYPE_STRING, i64 %call13), !dbg !180
  %ret = alloca i64, align 8, !dbg !180
  store i64 %call14, ptr %ret, align 8, !dbg !180
    #dbg_declare(ptr %ret, !178, !DIExpression(), !181)
  ret i64 %call14, !dbg !182
}

define i64 @Checker.is_encoding_function(i64 %0, i64 %1) !dbg !151 {
entry:
  %self = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %self, align 8, !dbg !146
  %name = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %name, align 8, !dbg !146
  %name1 = load i64, ptr %name, align 8, !dbg !146, !tbaa !9
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !146
  %cond = trunc i64 %streq to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  ret i64 1, !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !183, !tbaa !9
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !183
  %cond4 = trunc i64 %streq3 to i1, !dbg !183
  br i1 %cond4, label %then5, label %else6, !dbg !183

then5:                                            ; preds = %merge
  ret i64 1, !dbg !184

else6:                                            ; preds = %merge
  br label %merge7, !dbg !184

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !184, !tbaa !9
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !184
  %cond10 = trunc i64 %streq9 to i1, !dbg !184
  br i1 %cond10, label %then11, label %else12, !dbg !184

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !185

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !185

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !185, !tbaa !9
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !185
  %cond16 = trunc i64 %streq15 to i1, !dbg !185
  br i1 %cond16, label %then17, label %else18, !dbg !185

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !186

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !186

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !186, !tbaa !9
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !186
  %cond22 = trunc i64 %streq21 to i1, !dbg !186
  br i1 %cond22, label %then23, label %else24, !dbg !186

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !187

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !187

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !187, !tbaa !9
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !187
  %cond28 = trunc i64 %streq27 to i1, !dbg !187
  br i1 %cond28, label %then29, label %else30, !dbg !187

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !188

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !188

merge31:                                          ; preds = %else30
  ret i64 0, !dbg !150
}

declare i64 @__vela_i64_to_string(i64)

define i64 @Checker.is_result_type(i64 %0, i64 %1) !dbg !189 {
entry:
  %self = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %self, align 8, !dbg !182
  %t = alloca i64, align 8, !dbg !182
  store i64 %1, ptr %t, align 8, !dbg !182
  %t1 = load i64, ptr %t, align 8, !dbg !182, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res, align 8, !dbg !182
  %tag = and i64 %t1, 255, !dbg !182
  %match.cmp = icmp eq i64 %tag, 8, !dbg !182
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !182

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !190
  ret i64 %match.val, !dbg !190

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !182
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !191
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !191
  %name = load i64, ptr %field, align 8, !dbg !191
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !191
  ret i64 %streq, !dbg !191

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !191
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !191

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %t1, 8, !dbg !191
  %self6 = load i64, ptr %self, align 8, !dbg !192, !tbaa !9
  %s.ptr7 = inttoptr i64 %payload5 to ptr, !dbg !192
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !192
  %elem = load i64, ptr %field8, align 8, !dbg !192
  %call = call i64 @Checker.is_result_type(i64 %self6, i64 %elem), !dbg !192
  ret i64 %call, !dbg !192

match.next4:                                      ; preds = %match.next
  br label %match.arm9, !dbg !192

match.arm9:                                       ; preds = %match.next4
  ret i64 0, !dbg !190
}

define i64 @Checker.is_byte_slice(i64 %0, i64 %1) !dbg !193 {
entry:
  %self = alloca i64, align 8, !dbg !190
  store i64 %0, ptr %self, align 8, !dbg !190
  %t = alloca i64, align 8, !dbg !190
  store i64 %1, ptr %t, align 8, !dbg !190
  %t1 = load i64, ptr %t, align 8, !dbg !190, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res, align 8, !dbg !190
  %tag = and i64 %t1, 255, !dbg !190
  %match.cmp = icmp eq i64 %tag, 2, !dbg !190
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !190

match.end:                                        ; preds = %match.end4
  %match.val25 = load i64, ptr %match.res, align 8, !dbg !194
  ret i64 %match.val25, !dbg !194

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !190
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !190
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !190
  %elem = load i64, ptr %field, align 8, !dbg !190
  %match.res2 = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res2, align 8, !dbg !190
  %tag3 = and i64 %elem, 255, !dbg !190
  %match.cmp6 = icmp eq i64 %tag3, 3, !dbg !190
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !190

match.next:                                       ; preds = %entry
  br label %match.arm24, !dbg !195

match.end4:                                       ; preds = %match.end14
  %match.val23 = load i64, ptr %match.res2, align 8, !dbg !195
  store i64 %match.val23, ptr %match.res, align 8, !dbg !195
  br label %match.end, !dbg !195

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %elem, 8, !dbg !190
  %s.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !190
  %field10 = getelementptr inbounds nuw { i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !190
  %elem11 = load i64, ptr %field10, align 8, !dbg !190
  %match.res12 = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res12, align 8, !dbg !190
  %tag13 = and i64 %elem11, 255, !dbg !190
  %match.cmp16 = icmp eq i64 %tag13, 0, !dbg !190
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !190

match.next7:                                      ; preds = %match.arm
  br label %match.arm22, !dbg !196

match.end14:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res12, align 8, !dbg !196
  store i64 %match.val, ptr %match.res2, align 8, !dbg !196
  br label %match.end4, !dbg !196

match.arm15:                                      ; preds = %match.arm5
  %payload18 = ashr i64 %elem11, 8, !dbg !190
  %s.ptr19 = inttoptr i64 %payload18 to ptr, !dbg !197
  %field20 = getelementptr inbounds nuw { i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !197
  %name = load i64, ptr %field20, align 8, !dbg !197
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !197
  ret i64 %streq, !dbg !197

match.next17:                                     ; preds = %match.arm5
  br label %match.arm21, !dbg !197

match.arm21:                                      ; preds = %match.next17
  ret i64 0, !dbg !196

match.arm22:                                      ; preds = %match.next7
  ret i64 0, !dbg !195

match.arm24:                                      ; preds = %match.next
  ret i64 0, !dbg !194
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/encoding.vl", directory: ".")
!2 = distinct !DISubprogram(name: "make_result_type", linkageName: "make_result_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 42, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 42, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 42, scope: !2)
!14 = !DILocation(line: 45, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "make_error_struct", linkageName: "make_error_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 50, column: 5, scope: !15)
!17 = distinct !DISubprogram(name: "make_byte_slice", linkageName: "make_byte_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 59, column: 5, scope: !17)
!19 = distinct !DISubprogram(name: "make_raw_ptr", linkageName: "make_raw_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 68, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "profile_name", linkageName: "profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 78, column: 9, scope: !21)
!23 = !DILocation(line: 81, column: 9, scope: !21)
!24 = !DILocation(line: 84, column: 9, scope: !21)
!25 = !DILocation(line: 86, column: 5, scope: !21)
!26 = distinct !DISubprogram(name: "profile_from_name", linkageName: "profile_from_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 93, column: 9, scope: !26)
!28 = !DILocation(line: 96, column: 9, scope: !26)
!29 = !DILocation(line: 99, column: 9, scope: !26)
!30 = !DILocation(line: 101, column: 5, scope: !26)
!31 = distinct !DISubprogram(name: "gated_function_names", linkageName: "gated_function_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "names", scope: !31, file: !1, line: 113, type: !7)
!34 = !DILocation(line: 113, column: 5, scope: !31)
!35 = !DILocation(line: 113, scope: !31)
!36 = !DILocation(line: 130, column: 5, scope: !31)
!37 = distinct !DISubprogram(name: "gated_min_profiles", linkageName: "gated_min_profiles", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "profiles", scope: !37, file: !1, line: 135, type: !7)
!40 = !DILocation(line: 135, column: 5, scope: !37)
!41 = !DILocation(line: 135, scope: !37)
!42 = !DILocation(line: 152, column: 5, scope: !37)
!43 = distinct !DISubprogram(name: "find_gated_index", linkageName: "find_gated_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47}
!45 = !DILocalVariable(name: "names", scope: !43, file: !1, line: 160, type: !7)
!46 = !DILocalVariable(name: "i", scope: !43, file: !1, line: 161, type: !7)
!47 = !DILocalVariable(name: "len", scope: !43, file: !1, line: 162, type: !7)
!48 = !DILocation(line: 160, column: 5, scope: !43)
!49 = !DILocation(line: 160, scope: !43)
!50 = !DILocation(line: 161, column: 5, scope: !43)
!51 = !DILocation(line: 161, scope: !43)
!52 = !DILocation(line: 162, column: 5, scope: !43)
!53 = !DILocation(line: 162, scope: !43)
!54 = !DILocation(line: 166, column: 11, scope: !43)
!55 = !DILocation(line: 165, column: 36, scope: !43)
!56 = !DILocation(line: 170, column: 11, scope: !43)
!57 = !DILocation(line: 169, column: 36, scope: !43)
!58 = !DILocation(line: 174, column: 11, scope: !43)
!59 = !DILocation(line: 173, column: 36, scope: !43)
!60 = !DILocation(line: 178, column: 11, scope: !43)
!61 = !DILocation(line: 177, column: 36, scope: !43)
!62 = !DILocation(line: 182, column: 11, scope: !43)
!63 = !DILocation(line: 181, column: 36, scope: !43)
!64 = !DILocation(line: 186, column: 11, scope: !43)
!65 = !DILocation(line: 185, column: 36, scope: !43)
!66 = !DILocation(line: 190, column: 11, scope: !43)
!67 = !DILocation(line: 189, column: 36, scope: !43)
!68 = !DILocation(line: 194, column: 11, scope: !43)
!69 = !DILocation(line: 193, column: 36, scope: !43)
!70 = !DILocation(line: 198, column: 11, scope: !43)
!71 = !DILocation(line: 197, column: 36, scope: !43)
!72 = !DILocation(line: 202, column: 11, scope: !43)
!73 = !DILocation(line: 201, column: 36, scope: !43)
!74 = !DILocation(line: 206, column: 11, scope: !43)
!75 = !DILocation(line: 205, column: 36, scope: !43)
!76 = !DILocation(line: 210, column: 11, scope: !43)
!77 = !DILocation(line: 209, column: 36, scope: !43)
!78 = !DILocation(line: 214, column: 11, scope: !43)
!79 = !DILocation(line: 216, column: 5, scope: !43)
!80 = !DILocation(line: 213, column: 36, scope: !43)
!81 = distinct !DISubprogram(name: "Checker.register_encoding_types", linkageName: "Checker.register_encoding_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94}
!83 = !DILocalVariable(name: "byte_slice", scope: !81, file: !1, line: 237, type: !7)
!84 = !DILocalVariable(name: "raw_ptr", scope: !81, file: !1, line: 238, type: !7)
!85 = !DILocalVariable(name: "utf8_err", scope: !81, file: !1, line: 239, type: !7)
!86 = !DILocalVariable(name: "ascii_err", scope: !81, file: !1, line: 240, type: !7)
!87 = !DILocalVariable(name: "cstr_err", scope: !81, file: !1, line: 241, type: !7)
!88 = !DILocalVariable(name: "from_utf8_params", scope: !81, file: !1, line: 244, type: !7)
!89 = !DILocalVariable(name: "arena_type", scope: !81, file: !1, line: 255, type: !7)
!90 = !DILocalVariable(name: "lossy_params", scope: !81, file: !1, line: 260, type: !7)
!91 = !DILocalVariable(name: "unchecked_params", scope: !81, file: !1, line: 273, type: !7)
!92 = !DILocalVariable(name: "ascii_params", scope: !81, file: !1, line: 284, type: !7)
!93 = !DILocalVariable(name: "cstr_params", scope: !81, file: !1, line: 295, type: !7)
!94 = !DILocalVariable(name: "cstr_len_params", scope: !81, file: !1, line: 306, type: !7)
!95 = !DILocation(line: 237, column: 9, scope: !81)
!96 = !DILocation(line: 237, scope: !81)
!97 = !DILocation(line: 238, column: 9, scope: !81)
!98 = !DILocation(line: 238, scope: !81)
!99 = !DILocation(line: 239, column: 9, scope: !81)
!100 = !DILocation(line: 239, scope: !81)
!101 = !DILocation(line: 240, column: 9, scope: !81)
!102 = !DILocation(line: 240, scope: !81)
!103 = !DILocation(line: 241, column: 9, scope: !81)
!104 = !DILocation(line: 241, scope: !81)
!105 = !DILocation(line: 244, column: 9, scope: !81)
!106 = !DILocation(line: 244, scope: !81)
!107 = !DILocation(line: 255, column: 9, scope: !81)
!108 = !DILocation(line: 255, scope: !81)
!109 = !DILocation(line: 260, column: 9, scope: !81)
!110 = !DILocation(line: 260, scope: !81)
!111 = !DILocation(line: 273, column: 9, scope: !81)
!112 = !DILocation(line: 273, scope: !81)
!113 = !DILocation(line: 284, column: 9, scope: !81)
!114 = !DILocation(line: 284, scope: !81)
!115 = !DILocation(line: 295, column: 9, scope: !81)
!116 = !DILocation(line: 295, scope: !81)
!117 = !DILocation(line: 306, column: 9, scope: !81)
!118 = !DILocation(line: 306, scope: !81)
!119 = distinct !DISubprogram(name: "Checker.check_encoding_profile_call", linkageName: "Checker.check_encoding_profile_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !122, !123, !124, !125}
!121 = !DILocalVariable(name: "idx", scope: !119, file: !1, line: 326, type: !7)
!122 = !DILocalVariable(name: "profiles", scope: !119, file: !1, line: 331, type: !7)
!123 = !DILocalVariable(name: "required", scope: !119, file: !1, line: 332, type: !7)
!124 = !DILocalVariable(name: "req_name", scope: !119, file: !1, line: 334, type: !7)
!125 = !DILocalVariable(name: "cur_name", scope: !119, file: !1, line: 335, type: !7)
!126 = !DILocation(line: 326, column: 9, scope: !119)
!127 = !DILocation(line: 326, scope: !119)
!128 = !DILocation(line: 329, column: 13, scope: !119)
!129 = !DILocation(line: 331, column: 9, scope: !119)
!130 = !DILocation(line: 331, scope: !119)
!131 = !DILocation(line: 332, column: 9, scope: !119)
!132 = !DILocation(line: 332, scope: !119)
!133 = !DILocation(line: 334, column: 13, scope: !119)
!134 = !DILocation(line: 334, scope: !119)
!135 = !DILocation(line: 335, column: 13, scope: !119)
!136 = !DILocation(line: 335, scope: !119)
!137 = !DILocation(line: 337, column: 13, scope: !119)
!138 = !DILocation(line: 339, column: 9, scope: !119)
!139 = distinct !DISubprogram(name: "Checker.check_encoding_call", linkageName: "Checker.check_encoding_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = !DILocation(line: 350, column: 13, scope: !139)
!141 = !DILocation(line: 353, column: 13, scope: !139)
!142 = !DILocation(line: 356, column: 13, scope: !139)
!143 = !DILocation(line: 359, column: 13, scope: !139)
!144 = !DILocation(line: 362, column: 13, scope: !139)
!145 = !DILocation(line: 365, column: 13, scope: !139)
!146 = !DILocation(line: 367, column: 9, scope: !139)
!147 = distinct !DISubprogram(name: "Checker.check_from_utf8", linkageName: "Checker.check_from_utf8", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "ret", scope: !147, file: !1, line: 391, type: !7)
!150 = !DILocation(line: 378, column: 9, scope: !151)
!151 = distinct !DISubprogram(name: "Checker.is_encoding_function", linkageName: "Checker.is_encoding_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 389, column: 13, scope: !147)
!153 = !DILocation(line: 391, column: 9, scope: !147)
!154 = !DILocation(line: 391, scope: !147)
!155 = !DILocation(line: 392, column: 9, scope: !147)
!156 = distinct !DISubprogram(name: "Checker.check_from_utf8_lossy", linkageName: "Checker.check_from_utf8_lossy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 399, column: 13, scope: !156)
!158 = !DILocation(line: 401, column: 9, scope: !156)
!159 = distinct !DISubprogram(name: "Checker.check_from_utf8_unchecked", linkageName: "Checker.check_from_utf8_unchecked", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 409, column: 13, scope: !159)
!161 = !DILocation(line: 414, column: 9, scope: !159)
!162 = distinct !DISubprogram(name: "Checker.check_from_ascii", linkageName: "Checker.check_from_ascii", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164}
!164 = !DILocalVariable(name: "ret", scope: !162, file: !1, line: 423, type: !7)
!165 = !DILocation(line: 421, column: 13, scope: !162)
!166 = !DILocation(line: 423, column: 9, scope: !162)
!167 = !DILocation(line: 423, scope: !162)
!168 = !DILocation(line: 424, column: 9, scope: !162)
!169 = distinct !DISubprogram(name: "Checker.check_from_cstr", linkageName: "Checker.check_from_cstr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171}
!171 = !DILocalVariable(name: "ret", scope: !169, file: !1, line: 433, type: !7)
!172 = !DILocation(line: 431, column: 13, scope: !169)
!173 = !DILocation(line: 433, column: 9, scope: !169)
!174 = !DILocation(line: 433, scope: !169)
!175 = !DILocation(line: 434, column: 9, scope: !169)
!176 = distinct !DISubprogram(name: "Checker.check_from_cstr_len", linkageName: "Checker.check_from_cstr_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178}
!178 = !DILocalVariable(name: "ret", scope: !176, file: !1, line: 443, type: !7)
!179 = !DILocation(line: 441, column: 13, scope: !176)
!180 = !DILocation(line: 443, column: 9, scope: !176)
!181 = !DILocation(line: 443, scope: !176)
!182 = !DILocation(line: 444, column: 9, scope: !176)
!183 = !DILocation(line: 372, column: 34, scope: !151)
!184 = !DILocation(line: 373, column: 40, scope: !151)
!185 = !DILocation(line: 374, column: 44, scope: !151)
!186 = !DILocation(line: 375, column: 35, scope: !151)
!187 = !DILocation(line: 376, column: 34, scope: !151)
!188 = !DILocation(line: 377, column: 38, scope: !151)
!189 = distinct !DISubprogram(name: "Checker.is_result_type", linkageName: "Checker.is_result_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!190 = !DILocation(line: 461, column: 17, scope: !189)
!191 = !DILocation(line: 455, column: 17, scope: !189)
!192 = !DILocation(line: 458, column: 17, scope: !189)
!193 = distinct !DISubprogram(name: "Checker.is_byte_slice", linkageName: "Checker.is_byte_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!194 = !DILocation(line: 482, column: 20, scope: !193)
!195 = !DILocation(line: 479, column: 28, scope: !193)
!196 = !DILocation(line: 476, column: 36, scope: !193)
!197 = !DILocation(line: 474, column: 33, scope: !193)

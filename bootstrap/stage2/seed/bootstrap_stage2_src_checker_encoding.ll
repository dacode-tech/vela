; ModuleID = 'bootstrap/stage2/src/checker/encoding.vl'
source_filename = "bootstrap/stage2/src/checker/encoding.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Type = type { i8, i64 }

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
@.vstr.61 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.62 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Utf8Error\00" }>
@.vstr.63 = internal constant <{ i64, [69 x i8] }> <{ i64 68, [69 x i8] c"from_utf8_lossy() requires exactly 2 arguments (&Arena, &[u8]), got \00" }>
@.vstr.64 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.65 = internal constant <{ i64, [79 x i8] }> <{ i64 78, [79 x i8] c". The first argument must be an arena for allocation of the replacement string\00" }>
@.vstr.66 = internal constant <{ i64, [64 x i8] }> <{ i64 63, [64 x i8] c"from_utf8_unchecked() requires exactly 1 argument (&[u8]), got \00" }>
@.vstr.67 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.68 = internal constant <{ i64, [150 x i8] }> <{ i64 149, [150 x i8] c"from_utf8_unchecked() skips UTF-8 validation and requires @trust annotation on the enclosing function. Consider using from_utf8() for safe conversion\00" }>
@.vstr.69 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"from_ascii() requires exactly 1 argument (&[u8]), got \00" }>
@.vstr.70 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.71 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"AsciiError\00" }>
@.vstr.72 = internal constant <{ i64, [58 x i8] }> <{ i64 57, [58 x i8] c"from_cstr() requires exactly 1 argument (*const u8), got \00" }>
@.vstr.73 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.74 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"CStrError\00" }>
@.vstr.75 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"from_cstr_len() requires exactly 2 arguments (*const u8, u64), got \00" }>
@.vstr.76 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"call.args.len()}\00" }>
@.vstr.77 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Utf8Error\00" }>
@.vstr.78 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.79 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>

define internal ptr @make_result_type(ptr %0, ptr %1) !dbg !2 {
entry:
  %ok_type = alloca ptr, align 8
  store ptr %0, ptr %ok_type, align 8
  %err_type = alloca ptr, align 8
  store ptr %1, ptr %err_type, align 8
  %args = alloca i64, align 8, !dbg !8
  %call = call i64 @List.new(), !dbg !8
  store i64 %call, ptr %args, align 8, !dbg !8
    #dbg_declare(ptr %args, !6, !DIExpression(), !9)
  %args1 = load i64, ptr %args, align 8, !dbg !8
  %ok_type2 = load ptr, ptr %ok_type, align 8, !dbg !8
  %v.i64 = ptrtoint ptr %ok_type2 to i64, !dbg !8
  %call3 = call i64 @List.push(i64 %args1, i64 %v.i64), !dbg !8
  %args4 = load i64, ptr %args, align 8, !dbg !8
  %err_type5 = load ptr, ptr %err_type, align 8, !dbg !8
  %v.i646 = ptrtoint ptr %err_type5 to i64, !dbg !8
  %call7 = call i64 @List.push(i64 %args4, i64 %v.i646), !dbg !8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !10
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !10
  %args8 = load i64, ptr %args, align 8, !dbg !10
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !10
  store i64 %args8, ptr %field9, align 8, !dbg !10
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !10
  %enum.ptr = call ptr @Type.GenericInst(i64 %struct.i64), !dbg !10
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !10
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare ptr @Type.GenericInst(i64)

declare noalias ptr @malloc(i32)

define internal ptr @make_error_struct(ptr %0) !dbg !11 {
entry:
  %name = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %name, align 8, !dbg !10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !12
  %name1 = load ptr, ptr %name, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !12
  store i64 %v.i64, ptr %field, align 8, !dbg !12
  %call = call i64 @List.new(), !dbg !12
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !12
  store i64 %call, ptr %field2, align 8, !dbg !12
  %call3 = call i64 @List.new(), !dbg !12
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !12
  store i64 %call3, ptr %field4, align 8, !dbg !12
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !12
  %enum.ptr = call ptr @Type.Struct(i64 %struct.i64), !dbg !12
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !12
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12
}

declare ptr @Type.Struct(i64)

define internal ptr @make_byte_slice() !dbg !13 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !14
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !14
  store i64 0, ptr %field, align 8, !dbg !14
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !14
  %TYPE_U8 = load i64, ptr @TYPE_U8, align 8, !dbg !14
  %field2 = getelementptr inbounds nuw { i64 }, ptr %struct1, i32 0, i32 0, !dbg !14
  store i64 %TYPE_U8, ptr %field2, align 8, !dbg !14
  %struct.i64 = ptrtoint ptr %struct1 to i64, !dbg !14
  %enum.ptr = call ptr @Type.Slice(i64 %struct.i64), !dbg !14
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !14
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !14
  store i64 %enum.i64, ptr %field3, align 8, !dbg !14
  %struct.i644 = ptrtoint ptr %struct to i64, !dbg !14
  %enum.ptr5 = call ptr @Type.Ref(i64 %struct.i644), !dbg !14
  %enum.i646 = ptrtoint ptr %enum.ptr5 to i64, !dbg !14
  %ret.ptr = inttoptr i64 %enum.i646 to ptr, !dbg !14
  ret ptr %ret.ptr, !dbg !14
}

declare ptr @Type.Ref(i64)

declare ptr @Type.Slice(i64)

define internal ptr @make_raw_ptr() !dbg !15 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 0, ptr %field, align 8, !dbg !16
  %TYPE_U8 = load i64, ptr @TYPE_U8, align 8, !dbg !16
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %TYPE_U8, ptr %field1, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %enum.ptr = call ptr @Type.Ref(i64 %struct.i64), !dbg !16
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !16
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16
}

define ptr @profile_name(i64 %0) !dbg !17 {
entry:
  %profile = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %profile, align 8, !dbg !16
  %profile1 = load i64, ptr %profile, align 8, !dbg !16
  %eq = icmp eq i64 %profile1, 0, !dbg !16
  %eq.i64 = zext i1 %eq to i64, !dbg !16
  %cond = trunc i64 %eq.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %profile2 = load i64, ptr %profile, align 8, !dbg !18
  %eq3 = icmp eq i64 %profile2, 1, !dbg !18
  %eq.i644 = zext i1 %eq3 to i64, !dbg !18
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !18
  br i1 %cond5, label %then6, label %else7, !dbg !18

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !19

else7:                                            ; preds = %merge
  br label %merge8, !dbg !19

merge8:                                           ; preds = %else7
  %profile9 = load i64, ptr %profile, align 8, !dbg !19
  %eq10 = icmp eq i64 %profile9, 2, !dbg !19
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !19
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !19
  br i1 %cond12, label %then13, label %else14, !dbg !19

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !20

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !20

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !21
}

define i64 @profile_from_name(ptr %0) !dbg !22 {
entry:
  %name = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %name, align 8, !dbg !21
  %name1 = load ptr, ptr %name, align 8, !dbg !21
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !21
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !21
  %cond = trunc i64 %streq to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 0, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !23
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !23
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !23
  %cond5 = trunc i64 %streq4 to i1, !dbg !23
  br i1 %cond5, label %then6, label %else7, !dbg !23

then6:                                            ; preds = %merge
  ret i64 1, !dbg !24

else7:                                            ; preds = %merge
  br label %merge8, !dbg !24

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !24
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !24
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !24
  %cond12 = trunc i64 %streq11 to i1, !dbg !24
  br i1 %cond12, label %then13, label %else14, !dbg !24

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !25

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !25

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !26
}

declare i64 @str_eq(ptr, ptr)

define internal ptr @gated_function_names() !dbg !27 {
entry:
  %names = alloca i64, align 8, !dbg !30
  %call = call i64 @List.new(), !dbg !30
  store i64 %call, ptr %names, align 8, !dbg !30
    #dbg_declare(ptr %names, !29, !DIExpression(), !31)
  %names1 = load i64, ptr %names, align 8, !dbg !30
  %call2 = call i64 @List.push(i64 %names1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !30
  %names3 = load i64, ptr %names, align 8, !dbg !30
  %call4 = call i64 @List.push(i64 %names3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !30
  %names5 = load i64, ptr %names, align 8, !dbg !30
  %call6 = call i64 @List.push(i64 %names5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !30
  %names7 = load i64, ptr %names, align 8, !dbg !30
  %call8 = call i64 @List.push(i64 %names7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !30
  %names9 = load i64, ptr %names, align 8, !dbg !30
  %call10 = call i64 @List.push(i64 %names9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !30
  %names11 = load i64, ptr %names, align 8, !dbg !30
  %call12 = call i64 @List.push(i64 %names11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !30
  %names13 = load i64, ptr %names, align 8, !dbg !30
  %call14 = call i64 @List.push(i64 %names13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !30
  %names15 = load i64, ptr %names, align 8, !dbg !30
  %call16 = call i64 @List.push(i64 %names15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !30
  %names17 = load i64, ptr %names, align 8, !dbg !30
  %call18 = call i64 @List.push(i64 %names17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !30
  %names19 = load i64, ptr %names, align 8, !dbg !30
  %call20 = call i64 @List.push(i64 %names19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !30
  %names21 = load i64, ptr %names, align 8, !dbg !30
  %call22 = call i64 @List.push(i64 %names21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !30
  %names23 = load i64, ptr %names, align 8, !dbg !30
  %call24 = call i64 @List.push(i64 %names23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !30
  %names25 = load i64, ptr %names, align 8, !dbg !30
  %call26 = call i64 @List.push(i64 %names25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !30
  %names27 = load i64, ptr %names, align 8, !dbg !32
  %ret.ptr = inttoptr i64 %names27 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

define internal ptr @gated_min_profiles() !dbg !33 {
entry:
  %profiles = alloca i64, align 8, !dbg !36
  %call = call i64 @List.new(), !dbg !36
  store i64 %call, ptr %profiles, align 8, !dbg !36
    #dbg_declare(ptr %profiles, !35, !DIExpression(), !37)
  %profiles1 = load i64, ptr %profiles, align 8, !dbg !36
  %call2 = call i64 @List.push(i64 %profiles1, i64 0), !dbg !36
  %profiles3 = load i64, ptr %profiles, align 8, !dbg !36
  %call4 = call i64 @List.push(i64 %profiles3, i64 0), !dbg !36
  %profiles5 = load i64, ptr %profiles, align 8, !dbg !36
  %call6 = call i64 @List.push(i64 %profiles5, i64 0), !dbg !36
  %profiles7 = load i64, ptr %profiles, align 8, !dbg !36
  %call8 = call i64 @List.push(i64 %profiles7, i64 0), !dbg !36
  %profiles9 = load i64, ptr %profiles, align 8, !dbg !36
  %call10 = call i64 @List.push(i64 %profiles9, i64 0), !dbg !36
  %profiles11 = load i64, ptr %profiles, align 8, !dbg !36
  %call12 = call i64 @List.push(i64 %profiles11, i64 0), !dbg !36
  %profiles13 = load i64, ptr %profiles, align 8, !dbg !36
  %call14 = call i64 @List.push(i64 %profiles13, i64 0), !dbg !36
  %profiles15 = load i64, ptr %profiles, align 8, !dbg !36
  %call16 = call i64 @List.push(i64 %profiles15, i64 1), !dbg !36
  %profiles17 = load i64, ptr %profiles, align 8, !dbg !36
  %call18 = call i64 @List.push(i64 %profiles17, i64 1), !dbg !36
  %profiles19 = load i64, ptr %profiles, align 8, !dbg !36
  %call20 = call i64 @List.push(i64 %profiles19, i64 1), !dbg !36
  %profiles21 = load i64, ptr %profiles, align 8, !dbg !36
  %call22 = call i64 @List.push(i64 %profiles21, i64 2), !dbg !36
  %profiles23 = load i64, ptr %profiles, align 8, !dbg !36
  %call24 = call i64 @List.push(i64 %profiles23, i64 2), !dbg !36
  %profiles25 = load i64, ptr %profiles, align 8, !dbg !36
  %call26 = call i64 @List.push(i64 %profiles25, i64 2), !dbg !36
  %profiles27 = load i64, ptr %profiles, align 8, !dbg !38
  %ret.ptr = inttoptr i64 %profiles27 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38
}

define internal i64 @find_gated_index(ptr %0) !dbg !39 {
entry:
  %func_name = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %func_name, align 8, !dbg !38
  %call = call ptr @gated_function_names(), !dbg !44
  %r.nat = ptrtoint ptr %call to i64, !dbg !44
  %names = alloca i64, align 8, !dbg !44
  store i64 %r.nat, ptr %names, align 8, !dbg !44
    #dbg_declare(ptr %names, !41, !DIExpression(), !45)
  %i = alloca i64, align 8, !dbg !46
  store i64 0, ptr %i, align 8, !dbg !46
    #dbg_declare(ptr %i, !42, !DIExpression(), !47)
  %call1 = call i64 @List.len(i64 %r.nat), !dbg !48
  %len = alloca i64, align 8, !dbg !48
  store i64 %call1, ptr %len, align 8, !dbg !48
    #dbg_declare(ptr %len, !43, !DIExpression(), !49)
  %i2 = load i64, ptr %i, align 8, !dbg !48
  %lt = icmp slt i64 %i2, %call1, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !48
  %idx = call i64 @List.__index(i64 %r.nat, i64 %i3), !dbg !48
  %func_name4 = load ptr, ptr %func_name, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %func_name4 to i64, !dbg !48
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i64), !dbg !48
  %cond5 = trunc i64 %streq to i1, !dbg !48
  br i1 %cond5, label %then6, label %else7, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else, %merge8
  %ifval = phi i64 [ %add, %merge8 ], [ 0, %else ], !dbg !50
  %i11 = load i64, ptr %i, align 8, !dbg !50
  %lt12 = icmp slt i64 %i11, %call1, !dbg !50
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !50
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !50
  br i1 %cond14, label %then15, label %else16, !dbg !50

then6:                                            ; preds = %then
  %i9 = load i64, ptr %i, align 8, !dbg !51
  ret i64 %i9, !dbg !51

else7:                                            ; preds = %then
  br label %merge8, !dbg !51

merge8:                                           ; preds = %else7
  %i10 = load i64, ptr %i, align 8, !dbg !50
  %add = add i64 %i10, 1, !dbg !50
  store i64 %add, ptr %i, align 8, !dbg !50
  br label %merge, !dbg !50

then15:                                           ; preds = %merge
  %i18 = load i64, ptr %i, align 8, !dbg !50
  %idx19 = call i64 @List.__index(i64 %r.nat, i64 %i18), !dbg !50
  %func_name20 = load ptr, ptr %func_name, align 8, !dbg !50
  %v.i6421 = ptrtoint ptr %func_name20 to i64, !dbg !50
  %streq22 = call i64 @str_eq(i64 %idx19, i64 %v.i6421), !dbg !50
  %cond23 = trunc i64 %streq22 to i1, !dbg !50
  br i1 %cond23, label %then24, label %else25, !dbg !50

else16:                                           ; preds = %merge
  br label %merge17, !dbg !52

merge17:                                          ; preds = %else16, %merge26
  %ifval30 = phi i64 [ %add29, %merge26 ], [ 0, %else16 ], !dbg !52
  %i31 = load i64, ptr %i, align 8, !dbg !52
  %lt32 = icmp slt i64 %i31, %call1, !dbg !52
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !52
  %cond34 = trunc i64 %lt.i6433 to i1, !dbg !52
  br i1 %cond34, label %then35, label %else36, !dbg !52

then24:                                           ; preds = %then15
  %i27 = load i64, ptr %i, align 8, !dbg !53
  ret i64 %i27, !dbg !53

else25:                                           ; preds = %then15
  br label %merge26, !dbg !53

merge26:                                          ; preds = %else25
  %i28 = load i64, ptr %i, align 8, !dbg !52
  %add29 = add i64 %i28, 1, !dbg !52
  store i64 %add29, ptr %i, align 8, !dbg !52
  br label %merge17, !dbg !52

then35:                                           ; preds = %merge17
  %i38 = load i64, ptr %i, align 8, !dbg !52
  %idx39 = call i64 @List.__index(i64 %r.nat, i64 %i38), !dbg !52
  %func_name40 = load ptr, ptr %func_name, align 8, !dbg !52
  %v.i6441 = ptrtoint ptr %func_name40 to i64, !dbg !52
  %streq42 = call i64 @str_eq(i64 %idx39, i64 %v.i6441), !dbg !52
  %cond43 = trunc i64 %streq42 to i1, !dbg !52
  br i1 %cond43, label %then44, label %else45, !dbg !52

else36:                                           ; preds = %merge17
  br label %merge37, !dbg !54

merge37:                                          ; preds = %else36, %merge46
  %ifval50 = phi i64 [ %add49, %merge46 ], [ 0, %else36 ], !dbg !54
  %i51 = load i64, ptr %i, align 8, !dbg !54
  %lt52 = icmp slt i64 %i51, %call1, !dbg !54
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !54
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !54
  br i1 %cond54, label %then55, label %else56, !dbg !54

then44:                                           ; preds = %then35
  %i47 = load i64, ptr %i, align 8, !dbg !55
  ret i64 %i47, !dbg !55

else45:                                           ; preds = %then35
  br label %merge46, !dbg !55

merge46:                                          ; preds = %else45
  %i48 = load i64, ptr %i, align 8, !dbg !54
  %add49 = add i64 %i48, 1, !dbg !54
  store i64 %add49, ptr %i, align 8, !dbg !54
  br label %merge37, !dbg !54

then55:                                           ; preds = %merge37
  %i58 = load i64, ptr %i, align 8, !dbg !54
  %idx59 = call i64 @List.__index(i64 %r.nat, i64 %i58), !dbg !54
  %func_name60 = load ptr, ptr %func_name, align 8, !dbg !54
  %v.i6461 = ptrtoint ptr %func_name60 to i64, !dbg !54
  %streq62 = call i64 @str_eq(i64 %idx59, i64 %v.i6461), !dbg !54
  %cond63 = trunc i64 %streq62 to i1, !dbg !54
  br i1 %cond63, label %then64, label %else65, !dbg !54

else56:                                           ; preds = %merge37
  br label %merge57, !dbg !56

merge57:                                          ; preds = %else56, %merge66
  %ifval70 = phi i64 [ %add69, %merge66 ], [ 0, %else56 ], !dbg !56
  %i71 = load i64, ptr %i, align 8, !dbg !56
  %lt72 = icmp slt i64 %i71, %call1, !dbg !56
  %lt.i6473 = zext i1 %lt72 to i64, !dbg !56
  %cond74 = trunc i64 %lt.i6473 to i1, !dbg !56
  br i1 %cond74, label %then75, label %else76, !dbg !56

then64:                                           ; preds = %then55
  %i67 = load i64, ptr %i, align 8, !dbg !57
  ret i64 %i67, !dbg !57

else65:                                           ; preds = %then55
  br label %merge66, !dbg !57

merge66:                                          ; preds = %else65
  %i68 = load i64, ptr %i, align 8, !dbg !56
  %add69 = add i64 %i68, 1, !dbg !56
  store i64 %add69, ptr %i, align 8, !dbg !56
  br label %merge57, !dbg !56

then75:                                           ; preds = %merge57
  %i78 = load i64, ptr %i, align 8, !dbg !56
  %idx79 = call i64 @List.__index(i64 %r.nat, i64 %i78), !dbg !56
  %func_name80 = load ptr, ptr %func_name, align 8, !dbg !56
  %v.i6481 = ptrtoint ptr %func_name80 to i64, !dbg !56
  %streq82 = call i64 @str_eq(i64 %idx79, i64 %v.i6481), !dbg !56
  %cond83 = trunc i64 %streq82 to i1, !dbg !56
  br i1 %cond83, label %then84, label %else85, !dbg !56

else76:                                           ; preds = %merge57
  br label %merge77, !dbg !58

merge77:                                          ; preds = %else76, %merge86
  %ifval90 = phi i64 [ %add89, %merge86 ], [ 0, %else76 ], !dbg !58
  %i91 = load i64, ptr %i, align 8, !dbg !58
  %lt92 = icmp slt i64 %i91, %call1, !dbg !58
  %lt.i6493 = zext i1 %lt92 to i64, !dbg !58
  %cond94 = trunc i64 %lt.i6493 to i1, !dbg !58
  br i1 %cond94, label %then95, label %else96, !dbg !58

then84:                                           ; preds = %then75
  %i87 = load i64, ptr %i, align 8, !dbg !59
  ret i64 %i87, !dbg !59

else85:                                           ; preds = %then75
  br label %merge86, !dbg !59

merge86:                                          ; preds = %else85
  %i88 = load i64, ptr %i, align 8, !dbg !58
  %add89 = add i64 %i88, 1, !dbg !58
  store i64 %add89, ptr %i, align 8, !dbg !58
  br label %merge77, !dbg !58

then95:                                           ; preds = %merge77
  %i98 = load i64, ptr %i, align 8, !dbg !58
  %idx99 = call i64 @List.__index(i64 %r.nat, i64 %i98), !dbg !58
  %func_name100 = load ptr, ptr %func_name, align 8, !dbg !58
  %v.i64101 = ptrtoint ptr %func_name100 to i64, !dbg !58
  %streq102 = call i64 @str_eq(i64 %idx99, i64 %v.i64101), !dbg !58
  %cond103 = trunc i64 %streq102 to i1, !dbg !58
  br i1 %cond103, label %then104, label %else105, !dbg !58

else96:                                           ; preds = %merge77
  br label %merge97, !dbg !60

merge97:                                          ; preds = %else96, %merge106
  %ifval110 = phi i64 [ %add109, %merge106 ], [ 0, %else96 ], !dbg !60
  %i111 = load i64, ptr %i, align 8, !dbg !60
  %lt112 = icmp slt i64 %i111, %call1, !dbg !60
  %lt.i64113 = zext i1 %lt112 to i64, !dbg !60
  %cond114 = trunc i64 %lt.i64113 to i1, !dbg !60
  br i1 %cond114, label %then115, label %else116, !dbg !60

then104:                                          ; preds = %then95
  %i107 = load i64, ptr %i, align 8, !dbg !61
  ret i64 %i107, !dbg !61

else105:                                          ; preds = %then95
  br label %merge106, !dbg !61

merge106:                                         ; preds = %else105
  %i108 = load i64, ptr %i, align 8, !dbg !60
  %add109 = add i64 %i108, 1, !dbg !60
  store i64 %add109, ptr %i, align 8, !dbg !60
  br label %merge97, !dbg !60

then115:                                          ; preds = %merge97
  %i118 = load i64, ptr %i, align 8, !dbg !60
  %idx119 = call i64 @List.__index(i64 %r.nat, i64 %i118), !dbg !60
  %func_name120 = load ptr, ptr %func_name, align 8, !dbg !60
  %v.i64121 = ptrtoint ptr %func_name120 to i64, !dbg !60
  %streq122 = call i64 @str_eq(i64 %idx119, i64 %v.i64121), !dbg !60
  %cond123 = trunc i64 %streq122 to i1, !dbg !60
  br i1 %cond123, label %then124, label %else125, !dbg !60

else116:                                          ; preds = %merge97
  br label %merge117, !dbg !62

merge117:                                         ; preds = %else116, %merge126
  %ifval130 = phi i64 [ %add129, %merge126 ], [ 0, %else116 ], !dbg !62
  %i131 = load i64, ptr %i, align 8, !dbg !62
  %lt132 = icmp slt i64 %i131, %call1, !dbg !62
  %lt.i64133 = zext i1 %lt132 to i64, !dbg !62
  %cond134 = trunc i64 %lt.i64133 to i1, !dbg !62
  br i1 %cond134, label %then135, label %else136, !dbg !62

then124:                                          ; preds = %then115
  %i127 = load i64, ptr %i, align 8, !dbg !63
  ret i64 %i127, !dbg !63

else125:                                          ; preds = %then115
  br label %merge126, !dbg !63

merge126:                                         ; preds = %else125
  %i128 = load i64, ptr %i, align 8, !dbg !62
  %add129 = add i64 %i128, 1, !dbg !62
  store i64 %add129, ptr %i, align 8, !dbg !62
  br label %merge117, !dbg !62

then135:                                          ; preds = %merge117
  %i138 = load i64, ptr %i, align 8, !dbg !62
  %idx139 = call i64 @List.__index(i64 %r.nat, i64 %i138), !dbg !62
  %func_name140 = load ptr, ptr %func_name, align 8, !dbg !62
  %v.i64141 = ptrtoint ptr %func_name140 to i64, !dbg !62
  %streq142 = call i64 @str_eq(i64 %idx139, i64 %v.i64141), !dbg !62
  %cond143 = trunc i64 %streq142 to i1, !dbg !62
  br i1 %cond143, label %then144, label %else145, !dbg !62

else136:                                          ; preds = %merge117
  br label %merge137, !dbg !64

merge137:                                         ; preds = %else136, %merge146
  %ifval150 = phi i64 [ %add149, %merge146 ], [ 0, %else136 ], !dbg !64
  %i151 = load i64, ptr %i, align 8, !dbg !64
  %lt152 = icmp slt i64 %i151, %call1, !dbg !64
  %lt.i64153 = zext i1 %lt152 to i64, !dbg !64
  %cond154 = trunc i64 %lt.i64153 to i1, !dbg !64
  br i1 %cond154, label %then155, label %else156, !dbg !64

then144:                                          ; preds = %then135
  %i147 = load i64, ptr %i, align 8, !dbg !65
  ret i64 %i147, !dbg !65

else145:                                          ; preds = %then135
  br label %merge146, !dbg !65

merge146:                                         ; preds = %else145
  %i148 = load i64, ptr %i, align 8, !dbg !64
  %add149 = add i64 %i148, 1, !dbg !64
  store i64 %add149, ptr %i, align 8, !dbg !64
  br label %merge137, !dbg !64

then155:                                          ; preds = %merge137
  %i158 = load i64, ptr %i, align 8, !dbg !64
  %idx159 = call i64 @List.__index(i64 %r.nat, i64 %i158), !dbg !64
  %func_name160 = load ptr, ptr %func_name, align 8, !dbg !64
  %v.i64161 = ptrtoint ptr %func_name160 to i64, !dbg !64
  %streq162 = call i64 @str_eq(i64 %idx159, i64 %v.i64161), !dbg !64
  %cond163 = trunc i64 %streq162 to i1, !dbg !64
  br i1 %cond163, label %then164, label %else165, !dbg !64

else156:                                          ; preds = %merge137
  br label %merge157, !dbg !66

merge157:                                         ; preds = %else156, %merge166
  %ifval170 = phi i64 [ %add169, %merge166 ], [ 0, %else156 ], !dbg !66
  %i171 = load i64, ptr %i, align 8, !dbg !66
  %lt172 = icmp slt i64 %i171, %call1, !dbg !66
  %lt.i64173 = zext i1 %lt172 to i64, !dbg !66
  %cond174 = trunc i64 %lt.i64173 to i1, !dbg !66
  br i1 %cond174, label %then175, label %else176, !dbg !66

then164:                                          ; preds = %then155
  %i167 = load i64, ptr %i, align 8, !dbg !67
  ret i64 %i167, !dbg !67

else165:                                          ; preds = %then155
  br label %merge166, !dbg !67

merge166:                                         ; preds = %else165
  %i168 = load i64, ptr %i, align 8, !dbg !66
  %add169 = add i64 %i168, 1, !dbg !66
  store i64 %add169, ptr %i, align 8, !dbg !66
  br label %merge157, !dbg !66

then175:                                          ; preds = %merge157
  %i178 = load i64, ptr %i, align 8, !dbg !66
  %idx179 = call i64 @List.__index(i64 %r.nat, i64 %i178), !dbg !66
  %func_name180 = load ptr, ptr %func_name, align 8, !dbg !66
  %v.i64181 = ptrtoint ptr %func_name180 to i64, !dbg !66
  %streq182 = call i64 @str_eq(i64 %idx179, i64 %v.i64181), !dbg !66
  %cond183 = trunc i64 %streq182 to i1, !dbg !66
  br i1 %cond183, label %then184, label %else185, !dbg !66

else176:                                          ; preds = %merge157
  br label %merge177, !dbg !68

merge177:                                         ; preds = %else176, %merge186
  %ifval190 = phi i64 [ %add189, %merge186 ], [ 0, %else176 ], !dbg !68
  %i191 = load i64, ptr %i, align 8, !dbg !68
  %lt192 = icmp slt i64 %i191, %call1, !dbg !68
  %lt.i64193 = zext i1 %lt192 to i64, !dbg !68
  %cond194 = trunc i64 %lt.i64193 to i1, !dbg !68
  br i1 %cond194, label %then195, label %else196, !dbg !68

then184:                                          ; preds = %then175
  %i187 = load i64, ptr %i, align 8, !dbg !69
  ret i64 %i187, !dbg !69

else185:                                          ; preds = %then175
  br label %merge186, !dbg !69

merge186:                                         ; preds = %else185
  %i188 = load i64, ptr %i, align 8, !dbg !68
  %add189 = add i64 %i188, 1, !dbg !68
  store i64 %add189, ptr %i, align 8, !dbg !68
  br label %merge177, !dbg !68

then195:                                          ; preds = %merge177
  %i198 = load i64, ptr %i, align 8, !dbg !68
  %idx199 = call i64 @List.__index(i64 %r.nat, i64 %i198), !dbg !68
  %func_name200 = load ptr, ptr %func_name, align 8, !dbg !68
  %v.i64201 = ptrtoint ptr %func_name200 to i64, !dbg !68
  %streq202 = call i64 @str_eq(i64 %idx199, i64 %v.i64201), !dbg !68
  %cond203 = trunc i64 %streq202 to i1, !dbg !68
  br i1 %cond203, label %then204, label %else205, !dbg !68

else196:                                          ; preds = %merge177
  br label %merge197, !dbg !70

merge197:                                         ; preds = %else196, %merge206
  %ifval210 = phi i64 [ %add209, %merge206 ], [ 0, %else196 ], !dbg !70
  %i211 = load i64, ptr %i, align 8, !dbg !70
  %lt212 = icmp slt i64 %i211, %call1, !dbg !70
  %lt.i64213 = zext i1 %lt212 to i64, !dbg !70
  %cond214 = trunc i64 %lt.i64213 to i1, !dbg !70
  br i1 %cond214, label %then215, label %else216, !dbg !70

then204:                                          ; preds = %then195
  %i207 = load i64, ptr %i, align 8, !dbg !71
  ret i64 %i207, !dbg !71

else205:                                          ; preds = %then195
  br label %merge206, !dbg !71

merge206:                                         ; preds = %else205
  %i208 = load i64, ptr %i, align 8, !dbg !70
  %add209 = add i64 %i208, 1, !dbg !70
  store i64 %add209, ptr %i, align 8, !dbg !70
  br label %merge197, !dbg !70

then215:                                          ; preds = %merge197
  %i218 = load i64, ptr %i, align 8, !dbg !70
  %idx219 = call i64 @List.__index(i64 %r.nat, i64 %i218), !dbg !70
  %func_name220 = load ptr, ptr %func_name, align 8, !dbg !70
  %v.i64221 = ptrtoint ptr %func_name220 to i64, !dbg !70
  %streq222 = call i64 @str_eq(i64 %idx219, i64 %v.i64221), !dbg !70
  %cond223 = trunc i64 %streq222 to i1, !dbg !70
  br i1 %cond223, label %then224, label %else225, !dbg !70

else216:                                          ; preds = %merge197
  br label %merge217, !dbg !72

merge217:                                         ; preds = %else216, %merge226
  %ifval230 = phi i64 [ %add229, %merge226 ], [ 0, %else216 ], !dbg !72
  %i231 = load i64, ptr %i, align 8, !dbg !72
  %lt232 = icmp slt i64 %i231, %call1, !dbg !72
  %lt.i64233 = zext i1 %lt232 to i64, !dbg !72
  %cond234 = trunc i64 %lt.i64233 to i1, !dbg !72
  br i1 %cond234, label %then235, label %else236, !dbg !72

then224:                                          ; preds = %then215
  %i227 = load i64, ptr %i, align 8, !dbg !73
  ret i64 %i227, !dbg !73

else225:                                          ; preds = %then215
  br label %merge226, !dbg !73

merge226:                                         ; preds = %else225
  %i228 = load i64, ptr %i, align 8, !dbg !72
  %add229 = add i64 %i228, 1, !dbg !72
  store i64 %add229, ptr %i, align 8, !dbg !72
  br label %merge217, !dbg !72

then235:                                          ; preds = %merge217
  %i238 = load i64, ptr %i, align 8, !dbg !72
  %idx239 = call i64 @List.__index(i64 %r.nat, i64 %i238), !dbg !72
  %func_name240 = load ptr, ptr %func_name, align 8, !dbg !72
  %v.i64241 = ptrtoint ptr %func_name240 to i64, !dbg !72
  %streq242 = call i64 @str_eq(i64 %idx239, i64 %v.i64241), !dbg !72
  %cond243 = trunc i64 %streq242 to i1, !dbg !72
  br i1 %cond243, label %then244, label %else245, !dbg !72

else236:                                          ; preds = %merge217
  br label %merge237, !dbg !74

merge237:                                         ; preds = %else236, %merge246
  %ifval250 = phi i64 [ %add249, %merge246 ], [ 0, %else236 ], !dbg !74
  ret i64 -1, !dbg !75

then244:                                          ; preds = %then235
  %i247 = load i64, ptr %i, align 8, !dbg !76
  ret i64 %i247, !dbg !76

else245:                                          ; preds = %then235
  br label %merge246, !dbg !76

merge246:                                         ; preds = %else245
  %i248 = load i64, ptr %i, align 8, !dbg !74
  %add249 = add i64 %i248, 1, !dbg !74
  store i64 %add249, ptr %i, align 8, !dbg !74
  br label %merge237, !dbg !74
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define void @Checker.register_encoding_types(ptr %0) !dbg !77 {
entry:
  %self = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %self, align 8, !dbg !75
  %self1 = load i64, ptr %self, align 8, !dbg !75
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !75
  %fget = call i64 @Checker.__field_get_types(ptr %xm.ptr), !dbg !75
  %call = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !75
  %r.nat = ptrtoint ptr %call to i64, !dbg !75
  %call2 = call i64 @Map.set(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %r.nat), !dbg !75
  %self3 = load i64, ptr %self, align 8, !dbg !75
  %xm.ptr4 = inttoptr i64 %self3 to ptr, !dbg !75
  %fget5 = call i64 @Checker.__field_get_types(ptr %xm.ptr4), !dbg !75
  %call6 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !75
  %r.nat7 = ptrtoint ptr %call6 to i64, !dbg !75
  %call8 = call i64 @Map.set(i64 %fget5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %r.nat7), !dbg !75
  %self9 = load i64, ptr %self, align 8, !dbg !75
  %xm.ptr10 = inttoptr i64 %self9 to ptr, !dbg !75
  %fget11 = call i64 @Checker.__field_get_types(ptr %xm.ptr10), !dbg !75
  %call12 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !75
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !75
  %call14 = call i64 @Map.set(i64 %fget11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %r.nat13), !dbg !75
  %call15 = call ptr @make_byte_slice(), !dbg !91
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !91
  %byte_slice = alloca i64, align 8, !dbg !91
  store i64 %r.nat16, ptr %byte_slice, align 8, !dbg !91
    #dbg_declare(ptr %byte_slice, !79, !DIExpression(), !92)
  %call17 = call ptr @make_raw_ptr(), !dbg !93
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !93
  %raw_ptr = alloca i64, align 8, !dbg !93
  store i64 %r.nat18, ptr %raw_ptr, align 8, !dbg !93
    #dbg_declare(ptr %raw_ptr, !80, !DIExpression(), !94)
  %call19 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %r.nat20 = ptrtoint ptr %call19 to i64, !dbg !95
  %utf8_err = alloca i64, align 8, !dbg !95
  store i64 %r.nat20, ptr %utf8_err, align 8, !dbg !95
    #dbg_declare(ptr %utf8_err, !81, !DIExpression(), !96)
  %call21 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !97
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !97
  %ascii_err = alloca i64, align 8, !dbg !97
  store i64 %r.nat22, ptr %ascii_err, align 8, !dbg !97
    #dbg_declare(ptr %ascii_err, !82, !DIExpression(), !98)
  %call23 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %r.nat24 = ptrtoint ptr %call23 to i64, !dbg !99
  %cstr_err = alloca i64, align 8, !dbg !99
  store i64 %r.nat24, ptr %cstr_err, align 8, !dbg !99
    #dbg_declare(ptr %cstr_err, !83, !DIExpression(), !100)
  %from_utf8_params = alloca i64, align 8, !dbg !101
  %call25 = call i64 @List.new(), !dbg !101
  store i64 %call25, ptr %from_utf8_params, align 8, !dbg !101
    #dbg_declare(ptr %from_utf8_params, !84, !DIExpression(), !102)
  %from_utf8_params26 = load i64, ptr %from_utf8_params, align 8, !dbg !101
  %call27 = call i64 @List.push(i64 %from_utf8_params26, i64 %r.nat16), !dbg !101
  %self28 = load i64, ptr %self, align 8, !dbg !101
  %xm.ptr29 = inttoptr i64 %self28 to ptr, !dbg !101
  %fget30 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr29), !dbg !101
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !101
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !101
  %from_utf8_params31 = load i64, ptr %from_utf8_params, align 8, !dbg !101
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !101
  store i64 %from_utf8_params31, ptr %field32, align 8, !dbg !101
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !101
  %a.ptr = inttoptr i64 %TYPE_STRING to ptr, !dbg !101
  %a.ptr33 = inttoptr i64 %r.nat20 to ptr, !dbg !101
  %call34 = call ptr @make_result_type(ptr %a.ptr, ptr %a.ptr33), !dbg !101
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !101
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !101
  store i64 %r.nat35, ptr %field36, align 8, !dbg !101
  %call37 = call i64 @List.new(), !dbg !101
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !101
  store i64 %call37, ptr %field38, align 8, !dbg !101
  %call39 = call i64 @List.new(), !dbg !101
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !101
  store i64 %call39, ptr %field40, align 8, !dbg !101
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !101
  %call41 = call i64 @Map.set(i64 %fget30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %struct.i64), !dbg !101
  %struct42 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct42, i32 0, i32 0, !dbg !103
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field43, align 8, !dbg !103
  %call44 = call i64 @List.new(), !dbg !103
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct42, i32 0, i32 1, !dbg !103
  store i64 %call44, ptr %field45, align 8, !dbg !103
  %call46 = call i64 @List.new(), !dbg !103
  %field47 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct42, i32 0, i32 2, !dbg !103
  store i64 %call46, ptr %field47, align 8, !dbg !103
  %struct.i6448 = ptrtoint ptr %struct42 to i64, !dbg !103
  %enum.ptr = call ptr @Type.Struct(i64 %struct.i6448), !dbg !103
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !103
  %arena_type = alloca i64, align 8, !dbg !103
  store i64 %enum.i64, ptr %arena_type, align 8, !dbg !103
    #dbg_declare(ptr %arena_type, !85, !DIExpression(), !104)
  %lossy_params = alloca i64, align 8, !dbg !105
  %call49 = call i64 @List.new(), !dbg !105
  store i64 %call49, ptr %lossy_params, align 8, !dbg !105
    #dbg_declare(ptr %lossy_params, !86, !DIExpression(), !106)
  %lossy_params50 = load i64, ptr %lossy_params, align 8, !dbg !105
  %struct51 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %field52 = getelementptr inbounds nuw { i64, i64 }, ptr %struct51, i32 0, i32 0, !dbg !105
  store i64 0, ptr %field52, align 8, !dbg !105
  %field53 = getelementptr inbounds nuw { i64, i64 }, ptr %struct51, i32 0, i32 1, !dbg !105
  store i64 %enum.i64, ptr %field53, align 8, !dbg !105
  %struct.i6454 = ptrtoint ptr %struct51 to i64, !dbg !105
  %enum.ptr55 = call ptr @Type.Ref(i64 %struct.i6454), !dbg !105
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !105
  %call57 = call i64 @List.push(i64 %lossy_params50, i64 %enum.i6456), !dbg !105
  %lossy_params58 = load i64, ptr %lossy_params, align 8, !dbg !105
  %call59 = call i64 @List.push(i64 %lossy_params58, i64 %r.nat16), !dbg !105
  %self60 = load i64, ptr %self, align 8, !dbg !105
  %xm.ptr61 = inttoptr i64 %self60 to ptr, !dbg !105
  %fget62 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr61), !dbg !105
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !105
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field64, align 8, !dbg !105
  %lossy_params65 = load i64, ptr %lossy_params, align 8, !dbg !105
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !105
  store i64 %lossy_params65, ptr %field66, align 8, !dbg !105
  %TYPE_STRING67 = load i64, ptr @TYPE_STRING, align 8, !dbg !105
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !105
  store i64 %TYPE_STRING67, ptr %field68, align 8, !dbg !105
  %call69 = call i64 @List.new(), !dbg !105
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 3, !dbg !105
  store i64 %call69, ptr %field70, align 8, !dbg !105
  %call71 = call i64 @List.new(), !dbg !105
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 4, !dbg !105
  store i64 %call71, ptr %field72, align 8, !dbg !105
  %struct.i6473 = ptrtoint ptr %struct63 to i64, !dbg !105
  %call74 = call i64 @Map.set(i64 %fget62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %struct.i6473), !dbg !105
  %unchecked_params = alloca i64, align 8, !dbg !107
  %call75 = call i64 @List.new(), !dbg !107
  store i64 %call75, ptr %unchecked_params, align 8, !dbg !107
    #dbg_declare(ptr %unchecked_params, !87, !DIExpression(), !108)
  %unchecked_params76 = load i64, ptr %unchecked_params, align 8, !dbg !107
  %call77 = call i64 @List.push(i64 %unchecked_params76, i64 %r.nat16), !dbg !107
  %self78 = load i64, ptr %self, align 8, !dbg !107
  %xm.ptr79 = inttoptr i64 %self78 to ptr, !dbg !107
  %fget80 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr79), !dbg !107
  %struct81 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 0, !dbg !107
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %field82, align 8, !dbg !107
  %unchecked_params83 = load i64, ptr %unchecked_params, align 8, !dbg !107
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 1, !dbg !107
  store i64 %unchecked_params83, ptr %field84, align 8, !dbg !107
  %TYPE_STRING85 = load i64, ptr @TYPE_STRING, align 8, !dbg !107
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 2, !dbg !107
  store i64 %TYPE_STRING85, ptr %field86, align 8, !dbg !107
  %call87 = call i64 @List.new(), !dbg !107
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 3, !dbg !107
  store i64 %call87, ptr %field88, align 8, !dbg !107
  %call89 = call i64 @List.new(), !dbg !107
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 4, !dbg !107
  store i64 %call89, ptr %field90, align 8, !dbg !107
  %struct.i6491 = ptrtoint ptr %struct81 to i64, !dbg !107
  %call92 = call i64 @Map.set(i64 %fget80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %struct.i6491), !dbg !107
  %ascii_params = alloca i64, align 8, !dbg !109
  %call93 = call i64 @List.new(), !dbg !109
  store i64 %call93, ptr %ascii_params, align 8, !dbg !109
    #dbg_declare(ptr %ascii_params, !88, !DIExpression(), !110)
  %ascii_params94 = load i64, ptr %ascii_params, align 8, !dbg !109
  %call95 = call i64 @List.push(i64 %ascii_params94, i64 %r.nat16), !dbg !109
  %self96 = load i64, ptr %self, align 8, !dbg !109
  %xm.ptr97 = inttoptr i64 %self96 to ptr, !dbg !109
  %fget98 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr97), !dbg !109
  %struct99 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 0, !dbg !109
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %field100, align 8, !dbg !109
  %ascii_params101 = load i64, ptr %ascii_params, align 8, !dbg !109
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 1, !dbg !109
  store i64 %ascii_params101, ptr %field102, align 8, !dbg !109
  %TYPE_STRING103 = load i64, ptr @TYPE_STRING, align 8, !dbg !109
  %a.ptr104 = inttoptr i64 %TYPE_STRING103 to ptr, !dbg !109
  %a.ptr105 = inttoptr i64 %r.nat22 to ptr, !dbg !109
  %call106 = call ptr @make_result_type(ptr %a.ptr104, ptr %a.ptr105), !dbg !109
  %r.nat107 = ptrtoint ptr %call106 to i64, !dbg !109
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 2, !dbg !109
  store i64 %r.nat107, ptr %field108, align 8, !dbg !109
  %call109 = call i64 @List.new(), !dbg !109
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 3, !dbg !109
  store i64 %call109, ptr %field110, align 8, !dbg !109
  %call111 = call i64 @List.new(), !dbg !109
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 4, !dbg !109
  store i64 %call111, ptr %field112, align 8, !dbg !109
  %struct.i64113 = ptrtoint ptr %struct99 to i64, !dbg !109
  %call114 = call i64 @Map.set(i64 %fget98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %struct.i64113), !dbg !109
  %cstr_params = alloca i64, align 8, !dbg !111
  %call115 = call i64 @List.new(), !dbg !111
  store i64 %call115, ptr %cstr_params, align 8, !dbg !111
    #dbg_declare(ptr %cstr_params, !89, !DIExpression(), !112)
  %cstr_params116 = load i64, ptr %cstr_params, align 8, !dbg !111
  %call117 = call i64 @List.push(i64 %cstr_params116, i64 %r.nat18), !dbg !111
  %self118 = load i64, ptr %self, align 8, !dbg !111
  %xm.ptr119 = inttoptr i64 %self118 to ptr, !dbg !111
  %fget120 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr119), !dbg !111
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !111
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %field122, align 8, !dbg !111
  %cstr_params123 = load i64, ptr %cstr_params, align 8, !dbg !111
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !111
  store i64 %cstr_params123, ptr %field124, align 8, !dbg !111
  %TYPE_STRING125 = load i64, ptr @TYPE_STRING, align 8, !dbg !111
  %a.ptr126 = inttoptr i64 %TYPE_STRING125 to ptr, !dbg !111
  %a.ptr127 = inttoptr i64 %r.nat24 to ptr, !dbg !111
  %call128 = call ptr @make_result_type(ptr %a.ptr126, ptr %a.ptr127), !dbg !111
  %r.nat129 = ptrtoint ptr %call128 to i64, !dbg !111
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !111
  store i64 %r.nat129, ptr %field130, align 8, !dbg !111
  %call131 = call i64 @List.new(), !dbg !111
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 3, !dbg !111
  store i64 %call131, ptr %field132, align 8, !dbg !111
  %call133 = call i64 @List.new(), !dbg !111
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 4, !dbg !111
  store i64 %call133, ptr %field134, align 8, !dbg !111
  %struct.i64135 = ptrtoint ptr %struct121 to i64, !dbg !111
  %call136 = call i64 @Map.set(i64 %fget120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %struct.i64135), !dbg !111
  %cstr_len_params = alloca i64, align 8, !dbg !113
  %call137 = call i64 @List.new(), !dbg !113
  store i64 %call137, ptr %cstr_len_params, align 8, !dbg !113
    #dbg_declare(ptr %cstr_len_params, !90, !DIExpression(), !114)
  %cstr_len_params138 = load i64, ptr %cstr_len_params, align 8, !dbg !113
  %call139 = call i64 @List.push(i64 %cstr_len_params138, i64 %r.nat18), !dbg !113
  %cstr_len_params140 = load i64, ptr %cstr_len_params, align 8, !dbg !113
  %TYPE_U64 = load i64, ptr @TYPE_U64, align 8, !dbg !113
  %call141 = call i64 @List.push(i64 %cstr_len_params140, i64 %TYPE_U64), !dbg !113
  %self142 = load i64, ptr %self, align 8, !dbg !113
  %xm.ptr143 = inttoptr i64 %self142 to ptr, !dbg !113
  %fget144 = call i64 @Checker.__field_get_funcs(ptr %xm.ptr143), !dbg !113
  %struct145 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 0, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %field146, align 8, !dbg !113
  %cstr_len_params147 = load i64, ptr %cstr_len_params, align 8, !dbg !113
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 1, !dbg !113
  store i64 %cstr_len_params147, ptr %field148, align 8, !dbg !113
  %TYPE_STRING149 = load i64, ptr @TYPE_STRING, align 8, !dbg !113
  %a.ptr150 = inttoptr i64 %TYPE_STRING149 to ptr, !dbg !113
  %a.ptr151 = inttoptr i64 %r.nat20 to ptr, !dbg !113
  %call152 = call ptr @make_result_type(ptr %a.ptr150, ptr %a.ptr151), !dbg !113
  %r.nat153 = ptrtoint ptr %call152 to i64, !dbg !113
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 2, !dbg !113
  store i64 %r.nat153, ptr %field154, align 8, !dbg !113
  %call155 = call i64 @List.new(), !dbg !113
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 3, !dbg !113
  store i64 %call155, ptr %field156, align 8, !dbg !113
  %call157 = call i64 @List.new(), !dbg !113
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct145, i32 0, i32 4, !dbg !113
  store i64 %call157, ptr %field158, align 8, !dbg !113
  %struct.i64159 = ptrtoint ptr %struct145 to i64, !dbg !113
  %call160 = call i64 @Map.set(i64 %fget144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %struct.i64159), !dbg !113
  ret void, !dbg !113
}

declare i64 @Map.set(i64, i64, i64)

declare i64 @Checker.__field_get_types(i64)

declare i64 @Checker.__field_get_funcs(i64)

define i1 @Checker.check_encoding_profile_call(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !115 {
entry:
  %self = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %self, align 8, !dbg !113
  %pos = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %pos, align 8, !dbg !113
  %func_name = alloca ptr, align 8, !dbg !113
  store ptr %2, ptr %func_name, align 8, !dbg !113
  %current_profile = alloca i64, align 8, !dbg !113
  store i64 %3, ptr %current_profile, align 8, !dbg !113
  %func_name1 = load ptr, ptr %func_name, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %func_name1 to i64, !dbg !122
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !122
  %call = call i64 @find_gated_index(ptr %a.ptr), !dbg !122
  %idx = alloca i64, align 8, !dbg !122
  store i64 %call, ptr %idx, align 8, !dbg !122
    #dbg_declare(ptr %idx, !117, !DIExpression(), !123)
  %lt = icmp slt i64 %call, 0, !dbg !122
  %lt.i64 = zext i1 %lt to i64, !dbg !122
  %cond = trunc i64 %lt.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  ret i1 true, !dbg !124

else:                                             ; preds = %entry
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  %call2 = call ptr @gated_min_profiles(), !dbg !125
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !125
  %profiles = alloca i64, align 8, !dbg !125
  store i64 %r.nat, ptr %profiles, align 8, !dbg !125
    #dbg_declare(ptr %profiles, !118, !DIExpression(), !126)
  %idx3 = call i64 @List.__index(i64 %r.nat, i64 %call), !dbg !127
  %required = alloca i64, align 8, !dbg !127
  store i64 %idx3, ptr %required, align 8, !dbg !127
    #dbg_declare(ptr %required, !119, !DIExpression(), !128)
  %current_profile4 = load i64, ptr %current_profile, align 8, !dbg !127
  %gt = icmp sgt i64 %current_profile4, %idx3, !dbg !127
  %gt.i64 = zext i1 %gt to i64, !dbg !127
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !127
  br i1 %cond5, label %then6, label %else7, !dbg !127

then6:                                            ; preds = %merge
  %call9 = call ptr @profile_name(i64 %idx3), !dbg !129
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !129
  %req_name = alloca i64, align 8, !dbg !129
  store i64 %r.nat10, ptr %req_name, align 8, !dbg !129
    #dbg_declare(ptr %req_name, !120, !DIExpression(), !130)
  %current_profile11 = load i64, ptr %current_profile, align 8, !dbg !131
  %call12 = call ptr @profile_name(i64 %current_profile11), !dbg !131
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !131
  %cur_name = alloca i64, align 8, !dbg !131
  store i64 %r.nat13, ptr %cur_name, align 8, !dbg !131
    #dbg_declare(ptr %cur_name, !121, !DIExpression(), !132)
  %self14 = load i64, ptr %self, align 8, !dbg !131
  %pos15 = load i64, ptr %pos, align 8, !dbg !131
  %func_name16 = load ptr, ptr %func_name, align 8, !dbg !131
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %func_name16), !dbg !131
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !131
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !131
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !131
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 %r.nat10), !dbg !131
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !131
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !131
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !131
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %r.nat13), !dbg !131
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !131
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !131
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !131
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 %r.nat10), !dbg !131
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !131
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !131
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !131
  %call31 = call i64 @Checker.error(i64 %self14, i64 %pos15, i64 %concat.i6430), !dbg !131
  ret i1 false, !dbg !133

else7:                                            ; preds = %merge
  br label %merge8, !dbg !133

merge8:                                           ; preds = %else7
  ret i1 true, !dbg !134
}

declare i64 @Checker.error(i64, i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @Checker.check_encoding_call(ptr %0, ptr %1, ptr %2) !dbg !135 {
entry:
  %self = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %self, align 8, !dbg !134
  %call = alloca ptr, align 8, !dbg !134
  store ptr %1, ptr %call, align 8, !dbg !134
  %func_name = alloca ptr, align 8, !dbg !134
  store ptr %2, ptr %func_name, align 8, !dbg !134
  %func_name1 = load ptr, ptr %func_name, align 8, !dbg !134
  %v.i64 = ptrtoint ptr %func_name1 to i64, !dbg !134
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !134
  %cond = trunc i64 %streq to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !136
  %call3 = load i64, ptr %call, align 8, !dbg !136
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !136
  %a.ptr4 = inttoptr i64 %call3 to ptr, !dbg !136
  %call5 = call i64 @Checker.check_from_utf8(ptr %a.ptr, ptr %a.ptr4), !dbg !136
  %ret.ptr = inttoptr i64 %call5 to ptr, !dbg !136
  ret ptr %ret.ptr, !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  %func_name6 = load ptr, ptr %func_name, align 8, !dbg !136
  %v.i647 = ptrtoint ptr %func_name6 to i64, !dbg !136
  %streq8 = call i64 @str_eq(i64 %v.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !136
  %cond9 = trunc i64 %streq8 to i1, !dbg !136
  br i1 %cond9, label %then10, label %else11, !dbg !136

then10:                                           ; preds = %merge
  %self13 = load i64, ptr %self, align 8, !dbg !137
  %call14 = load i64, ptr %call, align 8, !dbg !137
  %a.ptr15 = inttoptr i64 %self13 to ptr, !dbg !137
  %a.ptr16 = inttoptr i64 %call14 to ptr, !dbg !137
  %call17 = call i64 @Checker.check_from_utf8_lossy(ptr %a.ptr15, ptr %a.ptr16), !dbg !137
  %ret.ptr18 = inttoptr i64 %call17 to ptr, !dbg !137
  ret ptr %ret.ptr18, !dbg !137

else11:                                           ; preds = %merge
  br label %merge12, !dbg !137

merge12:                                          ; preds = %else11
  %func_name19 = load ptr, ptr %func_name, align 8, !dbg !137
  %v.i6420 = ptrtoint ptr %func_name19 to i64, !dbg !137
  %streq21 = call i64 @str_eq(i64 %v.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !137
  %cond22 = trunc i64 %streq21 to i1, !dbg !137
  br i1 %cond22, label %then23, label %else24, !dbg !137

then23:                                           ; preds = %merge12
  %self26 = load i64, ptr %self, align 8, !dbg !138
  %call27 = load i64, ptr %call, align 8, !dbg !138
  %a.ptr28 = inttoptr i64 %self26 to ptr, !dbg !138
  %a.ptr29 = inttoptr i64 %call27 to ptr, !dbg !138
  %call30 = call i64 @Checker.check_from_utf8_unchecked(ptr %a.ptr28, ptr %a.ptr29), !dbg !138
  %ret.ptr31 = inttoptr i64 %call30 to ptr, !dbg !138
  ret ptr %ret.ptr31, !dbg !138

else24:                                           ; preds = %merge12
  br label %merge25, !dbg !138

merge25:                                          ; preds = %else24
  %func_name32 = load ptr, ptr %func_name, align 8, !dbg !138
  %v.i6433 = ptrtoint ptr %func_name32 to i64, !dbg !138
  %streq34 = call i64 @str_eq(i64 %v.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !138
  %cond35 = trunc i64 %streq34 to i1, !dbg !138
  br i1 %cond35, label %then36, label %else37, !dbg !138

then36:                                           ; preds = %merge25
  %self39 = load i64, ptr %self, align 8, !dbg !139
  %call40 = load i64, ptr %call, align 8, !dbg !139
  %a.ptr41 = inttoptr i64 %self39 to ptr, !dbg !139
  %a.ptr42 = inttoptr i64 %call40 to ptr, !dbg !139
  %call43 = call i64 @Checker.check_from_ascii(ptr %a.ptr41, ptr %a.ptr42), !dbg !139
  %ret.ptr44 = inttoptr i64 %call43 to ptr, !dbg !139
  ret ptr %ret.ptr44, !dbg !139

else37:                                           ; preds = %merge25
  br label %merge38, !dbg !139

merge38:                                          ; preds = %else37
  %func_name45 = load ptr, ptr %func_name, align 8, !dbg !139
  %v.i6446 = ptrtoint ptr %func_name45 to i64, !dbg !139
  %streq47 = call i64 @str_eq(i64 %v.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !139
  %cond48 = trunc i64 %streq47 to i1, !dbg !139
  br i1 %cond48, label %then49, label %else50, !dbg !139

then49:                                           ; preds = %merge38
  %self52 = load i64, ptr %self, align 8, !dbg !140
  %call53 = load i64, ptr %call, align 8, !dbg !140
  %a.ptr54 = inttoptr i64 %self52 to ptr, !dbg !140
  %a.ptr55 = inttoptr i64 %call53 to ptr, !dbg !140
  %call56 = call i64 @Checker.check_from_cstr(ptr %a.ptr54, ptr %a.ptr55), !dbg !140
  %ret.ptr57 = inttoptr i64 %call56 to ptr, !dbg !140
  ret ptr %ret.ptr57, !dbg !140

else50:                                           ; preds = %merge38
  br label %merge51, !dbg !140

merge51:                                          ; preds = %else50
  %func_name58 = load ptr, ptr %func_name, align 8, !dbg !140
  %v.i6459 = ptrtoint ptr %func_name58 to i64, !dbg !140
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !140
  %cond61 = trunc i64 %streq60 to i1, !dbg !140
  br i1 %cond61, label %then62, label %else63, !dbg !140

then62:                                           ; preds = %merge51
  %self65 = load i64, ptr %self, align 8, !dbg !141
  %call66 = load i64, ptr %call, align 8, !dbg !141
  %a.ptr67 = inttoptr i64 %self65 to ptr, !dbg !141
  %a.ptr68 = inttoptr i64 %call66 to ptr, !dbg !141
  %call69 = call i64 @Checker.check_from_cstr_len(ptr %a.ptr67, ptr %a.ptr68), !dbg !141
  %ret.ptr70 = inttoptr i64 %call69 to ptr, !dbg !141
  ret ptr %ret.ptr70, !dbg !141

else63:                                           ; preds = %merge51
  br label %merge64, !dbg !141

merge64:                                          ; preds = %else63
  %etag = call ptr @Type.Error(), !dbg !142
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !142
  %ret.ptr71 = inttoptr i64 %enum.i64 to ptr, !dbg !142
  ret ptr %ret.ptr71, !dbg !142
}

define i64 @Checker.check_from_utf8(ptr %0, ptr %1) !dbg !143 {
entry:
  %self = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %self, align 8, !dbg !146
  %call = alloca ptr, align 8, !dbg !146
  store ptr %1, ptr %call, align 8, !dbg !146
  %call1 = load i64, ptr %call, align 8, !dbg !146
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !146
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !146
  %call2 = call i64 @List.len(i64 %fget), !dbg !146
  %ne = icmp ne i64 %call2, 1, !dbg !146
  %ne.i64 = zext i1 %ne to i64, !dbg !146
  %cond = trunc i64 %ne.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !146
  %call4 = load i64, ptr %call, align 8, !dbg !146
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !146
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !146
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !146
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !146
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 %concat.i64), !dbg !146
  %etag = call ptr @Type.Error(), !dbg !148
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !148
  ret i64 %enum.i64, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !149
  %call8 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !149
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !149
  %a.ptr = inttoptr i64 %TYPE_STRING to ptr, !dbg !149
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !149
  %call10 = call ptr @make_result_type(ptr %a.ptr, ptr %a.ptr9), !dbg !149
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !149
  %ret = alloca i64, align 8, !dbg !149
  store i64 %r.nat11, ptr %ret, align 8, !dbg !149
    #dbg_declare(ptr %ret, !145, !DIExpression(), !150)
  ret i64 %r.nat11, !dbg !151
}

define i64 @Checker.check_from_utf8_lossy(ptr %0, ptr %1) !dbg !152 {
entry:
  %self = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %self, align 8, !dbg !151
  %call = alloca ptr, align 8, !dbg !151
  store ptr %1, ptr %call, align 8, !dbg !151
  %call1 = load i64, ptr %call, align 8, !dbg !151
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !151
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !151
  %call2 = call i64 @List.len(i64 %fget), !dbg !151
  %ne = icmp ne i64 %call2, 2, !dbg !151
  %ne.i64 = zext i1 %ne to i64, !dbg !151
  %cond = trunc i64 %ne.i64 to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !151
  %call4 = load i64, ptr %call, align 8, !dbg !151
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !151
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !151
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !151
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !151
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [79 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !151
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !151
  %call9 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 %concat.i648), !dbg !151
  %etag = call ptr @Type.Error(), !dbg !153
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !153
  ret i64 %enum.i64, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !154
  ret i64 %TYPE_STRING, !dbg !154
}

define i64 @Checker.check_from_utf8_unchecked(ptr %0, ptr %1) !dbg !155 {
entry:
  %self = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %self, align 8, !dbg !154
  %call = alloca ptr, align 8, !dbg !154
  store ptr %1, ptr %call, align 8, !dbg !154
  %call1 = load i64, ptr %call, align 8, !dbg !154
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !154
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !154
  %call2 = call i64 @List.len(i64 %fget), !dbg !154
  %ne = icmp ne i64 %call2, 1, !dbg !154
  %ne.i64 = zext i1 %ne to i64, !dbg !154
  %cond = trunc i64 %ne.i64 to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !154
  %call4 = load i64, ptr %call, align 8, !dbg !154
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !154
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !154
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !154
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !154
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 %concat.i64), !dbg !154
  %etag = call ptr @Type.Error(), !dbg !156
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !156
  ret i64 %enum.i64, !dbg !156

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %self8 = load i64, ptr %self, align 8, !dbg !156
  %call9 = load i64, ptr %call, align 8, !dbg !156
  %xm.ptr10 = inttoptr i64 %call9 to ptr, !dbg !156
  %fget11 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr10), !dbg !156
  %call12 = call i64 @Checker.error(i64 %self8, i64 %fget11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [150 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !156
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !157
  ret i64 %TYPE_STRING, !dbg !157
}

define i64 @Checker.check_from_ascii(ptr %0, ptr %1) !dbg !158 {
entry:
  %self = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %self, align 8, !dbg !157
  %call = alloca ptr, align 8, !dbg !157
  store ptr %1, ptr %call, align 8, !dbg !157
  %call1 = load i64, ptr %call, align 8, !dbg !157
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !157
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !157
  %call2 = call i64 @List.len(i64 %fget), !dbg !157
  %ne = icmp ne i64 %call2, 1, !dbg !157
  %ne.i64 = zext i1 %ne to i64, !dbg !157
  %cond = trunc i64 %ne.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !157
  %call4 = load i64, ptr %call, align 8, !dbg !157
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !157
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !157
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !157
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !157
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 %concat.i64), !dbg !157
  %etag = call ptr @Type.Error(), !dbg !161
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !161
  ret i64 %enum.i64, !dbg !161

else:                                             ; preds = %entry
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !162
  %call8 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !162
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !162
  %a.ptr = inttoptr i64 %TYPE_STRING to ptr, !dbg !162
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !162
  %call10 = call ptr @make_result_type(ptr %a.ptr, ptr %a.ptr9), !dbg !162
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !162
  %ret = alloca i64, align 8, !dbg !162
  store i64 %r.nat11, ptr %ret, align 8, !dbg !162
    #dbg_declare(ptr %ret, !160, !DIExpression(), !163)
  ret i64 %r.nat11, !dbg !164
}

define i64 @Checker.check_from_cstr(ptr %0, ptr %1) !dbg !165 {
entry:
  %self = alloca ptr, align 8, !dbg !164
  store ptr %0, ptr %self, align 8, !dbg !164
  %call = alloca ptr, align 8, !dbg !164
  store ptr %1, ptr %call, align 8, !dbg !164
  %call1 = load i64, ptr %call, align 8, !dbg !164
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !164
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !164
  %call2 = call i64 @List.len(i64 %fget), !dbg !164
  %ne = icmp ne i64 %call2, 1, !dbg !164
  %ne.i64 = zext i1 %ne to i64, !dbg !164
  %cond = trunc i64 %ne.i64 to i1, !dbg !164
  br i1 %cond, label %then, label %else, !dbg !164

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !164
  %call4 = load i64, ptr %call, align 8, !dbg !164
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !164
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !164
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [58 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !164
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !164
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 %concat.i64), !dbg !164
  %etag = call ptr @Type.Error(), !dbg !168
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !168
  ret i64 %enum.i64, !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !169
  %call8 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !169
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !169
  %a.ptr = inttoptr i64 %TYPE_STRING to ptr, !dbg !169
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !169
  %call10 = call ptr @make_result_type(ptr %a.ptr, ptr %a.ptr9), !dbg !169
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !169
  %ret = alloca i64, align 8, !dbg !169
  store i64 %r.nat11, ptr %ret, align 8, !dbg !169
    #dbg_declare(ptr %ret, !167, !DIExpression(), !170)
  ret i64 %r.nat11, !dbg !171
}

define i64 @Checker.check_from_cstr_len(ptr %0, ptr %1) !dbg !172 {
entry:
  %self = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %self, align 8, !dbg !171
  %call = alloca ptr, align 8, !dbg !171
  store ptr %1, ptr %call, align 8, !dbg !171
  %call1 = load i64, ptr %call, align 8, !dbg !171
  %xm.ptr = inttoptr i64 %call1 to ptr, !dbg !171
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !171
  %call2 = call i64 @List.len(i64 %fget), !dbg !171
  %ne = icmp ne i64 %call2, 2, !dbg !171
  %ne.i64 = zext i1 %ne to i64, !dbg !171
  %cond = trunc i64 %ne.i64 to i1, !dbg !171
  br i1 %cond, label %then, label %else, !dbg !171

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !171
  %call4 = load i64, ptr %call, align 8, !dbg !171
  %xm.ptr5 = inttoptr i64 %call4 to ptr, !dbg !171
  %fget6 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr5), !dbg !171
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !171
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !171
  %call7 = call i64 @Checker.error(i64 %self3, i64 %fget6, i64 %concat.i64), !dbg !171
  %etag = call ptr @Type.Error(), !dbg !175
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !175
  ret i64 %enum.i64, !dbg !175

else:                                             ; preds = %entry
  br label %merge, !dbg !175

merge:                                            ; preds = %else
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !176
  %call8 = call ptr @make_error_struct(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !176
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !176
  %a.ptr = inttoptr i64 %TYPE_STRING to ptr, !dbg !176
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !176
  %call10 = call ptr @make_result_type(ptr %a.ptr, ptr %a.ptr9), !dbg !176
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !176
  %ret = alloca i64, align 8, !dbg !176
  store i64 %r.nat11, ptr %ret, align 8, !dbg !176
    #dbg_declare(ptr %ret, !174, !DIExpression(), !177)
  ret i64 %r.nat11, !dbg !178
}

declare ptr @Type.Error()

define i1 @Checker.is_encoding_function(ptr %0, ptr %1) !dbg !147 {
entry:
  %self = alloca ptr, align 8, !dbg !142
  store ptr %0, ptr %self, align 8, !dbg !142
  %name = alloca ptr, align 8, !dbg !142
  store ptr %1, ptr %name, align 8, !dbg !142
  %name1 = load ptr, ptr %name, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !142
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !142
  %cond = trunc i64 %streq to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i1 true, !dbg !179

else:                                             ; preds = %entry
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !179
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !179
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !179
  %cond5 = trunc i64 %streq4 to i1, !dbg !179
  br i1 %cond5, label %then6, label %else7, !dbg !179

then6:                                            ; preds = %merge
  ret i1 true, !dbg !180

else7:                                            ; preds = %merge
  br label %merge8, !dbg !180

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !180
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !180
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !180
  %cond12 = trunc i64 %streq11 to i1, !dbg !180
  br i1 %cond12, label %then13, label %else14, !dbg !180

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !181

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !181

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !181
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !181
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !181
  %cond19 = trunc i64 %streq18 to i1, !dbg !181
  br i1 %cond19, label %then20, label %else21, !dbg !181

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !182

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !182

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !182
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !182
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !182
  %cond26 = trunc i64 %streq25 to i1, !dbg !182
  br i1 %cond26, label %then27, label %else28, !dbg !182

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !183

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !183

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !183
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !183
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !183
  %cond33 = trunc i64 %streq32 to i1, !dbg !183
  br i1 %cond33, label %then34, label %else35, !dbg !183

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !184

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !184

merge36:                                          ; preds = %else35
  ret i1 false, !dbg !146
}

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

define i1 @Checker.is_result_type(ptr %0, ptr %1) !dbg !185 {
entry:
  %self = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %self, align 8, !dbg !178
  %t = alloca ptr, align 8, !dbg !178
  store ptr %1, ptr %t, align 8, !dbg !178
  %t1 = load ptr, ptr %t, align 8, !dbg !178
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !178
  %match.res = alloca i64, align 8, !dbg !178
  store i64 0, ptr %match.res, align 8, !dbg !178
  %is.null = icmp eq i64 %v.i64, 0, !dbg !178
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !178

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !178
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !178
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !178
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !178
  br label %tag.done, !dbg !178

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !178
  br label %tag.done, !dbg !178

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !178
  %ctor.ptr = call ptr @Type.GenericInst(), !dbg !178
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !178
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !178
  %ctag = zext i8 %ctag.i8 to i64, !dbg !178
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !178
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !178

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !186
  %r.i118 = trunc i64 %match.val to i1, !dbg !186
  ret i1 %r.i118, !dbg !186

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !178
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !178
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !178
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !187
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !187
  %name = load i64, ptr %field, align 8, !dbg !187
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !187
  %r.i1 = trunc i64 %streq to i1, !dbg !187
  ret i1 %r.i1, !dbg !187

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Ref(), !dbg !187
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !187
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !187
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !187
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !187
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !187

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !187
  %pay.ptr10 = getelementptr inbounds nuw %Type, ptr %subj.ptr29, i32 0, i32 1, !dbg !187
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !187
  %self12 = load i64, ptr %self, align 8, !dbg !188
  %s.ptr13 = inttoptr i64 %payload11 to ptr, !dbg !188
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !188
  %elem = load i64, ptr %field14, align 8, !dbg !188
  %a.ptr = inttoptr i64 %self12 to ptr, !dbg !188
  %a.ptr15 = inttoptr i64 %elem to ptr, !dbg !188
  %call = call i1 @Checker.is_result_type(ptr %a.ptr, ptr %a.ptr15), !dbg !188
  %p.nat = zext i1 %call to i64, !dbg !188
  %r.i116 = trunc i64 %p.nat to i1, !dbg !188
  ret i1 %r.i116, !dbg !188

match.next8:                                      ; preds = %match.next
  br label %match.arm17, !dbg !188

match.arm17:                                      ; preds = %match.next8
  ret i1 false, !dbg !186
}

define i1 @Checker.is_byte_slice(ptr %0, ptr %1) !dbg !189 {
entry:
  %self = alloca ptr, align 8, !dbg !186
  store ptr %0, ptr %self, align 8, !dbg !186
  %t = alloca ptr, align 8, !dbg !186
  store ptr %1, ptr %t, align 8, !dbg !186
  %t1 = load ptr, ptr %t, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !186
  %match.res = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  %is.null = icmp eq i64 %v.i64, 0, !dbg !186
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !186

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !186
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !186
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !186
  br label %tag.done, !dbg !186

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !186
  br label %tag.done, !dbg !186

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !186
  %ctor.ptr = call ptr @Type.Ref(), !dbg !186
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !186
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !186
  %ctag = zext i8 %ctag.i8 to i64, !dbg !186
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !186
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !186

match.end:                                        ; preds = %match.end13
  %match.val53 = load i64, ptr %match.res, align 8, !dbg !190
  %r.i154 = trunc i64 %match.val53 to i1, !dbg !190
  ret i1 %r.i154, !dbg !190

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !186
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !186
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !186
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !186
  %elem = load i64, ptr %field, align 8, !dbg !186
  %match.res2 = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res2, align 8, !dbg !186
  %is.null3 = icmp eq i64 %elem, 0, !dbg !186
  br i1 %is.null3, label %tag.null5, label %tag.gep4, !dbg !186

match.next:                                       ; preds = %tag.done
  br label %match.arm52, !dbg !191

tag.gep4:                                         ; preds = %match.arm
  %subj.ptr7 = inttoptr i64 %elem to ptr, !dbg !186
  %tag.ptr8 = getelementptr inbounds nuw %Type, ptr %subj.ptr7, i32 0, i32 0, !dbg !186
  %tag.i89 = load i8, ptr %tag.ptr8, align 1, !dbg !186
  %tag.ext10 = zext i8 %tag.i89 to i64, !dbg !186
  br label %tag.done6, !dbg !186

tag.null5:                                        ; preds = %match.arm
  %tag.mask11 = and i64 %elem, 255, !dbg !186
  br label %tag.done6, !dbg !186

tag.done6:                                        ; preds = %tag.null5, %tag.gep4
  %tag12 = phi i64 [ %tag.ext10, %tag.gep4 ], [ %tag.mask11, %tag.null5 ], !dbg !186
  %ctor.ptr15 = call ptr @Type.Slice(), !dbg !186
  %ctag.ptr16 = getelementptr inbounds nuw %Type, ptr %ctor.ptr15, i32 0, i32 0, !dbg !186
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !186
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !186
  %match.cmp19 = icmp eq i64 %tag12, %ctag18, !dbg !186
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !186

match.end13:                                      ; preds = %match.end38
  %match.val51 = load i64, ptr %match.res2, align 8, !dbg !191
  store i64 %match.val51, ptr %match.res, align 8, !dbg !191
  br label %match.end, !dbg !191

match.arm14:                                      ; preds = %tag.done6
  %subj.ptr221 = inttoptr i64 %elem to ptr, !dbg !186
  %pay.ptr22 = getelementptr inbounds nuw %Type, ptr %subj.ptr221, i32 0, i32 1, !dbg !186
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !186
  %s.ptr24 = inttoptr i64 %payload23 to ptr, !dbg !186
  %field25 = getelementptr inbounds nuw { i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !186
  %elem26 = load i64, ptr %field25, align 8, !dbg !186
  %match.res27 = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res27, align 8, !dbg !186
  %is.null28 = icmp eq i64 %elem26, 0, !dbg !186
  br i1 %is.null28, label %tag.null30, label %tag.gep29, !dbg !186

match.next20:                                     ; preds = %tag.done6
  br label %match.arm50, !dbg !192

tag.gep29:                                        ; preds = %match.arm14
  %subj.ptr32 = inttoptr i64 %elem26 to ptr, !dbg !186
  %tag.ptr33 = getelementptr inbounds nuw %Type, ptr %subj.ptr32, i32 0, i32 0, !dbg !186
  %tag.i834 = load i8, ptr %tag.ptr33, align 1, !dbg !186
  %tag.ext35 = zext i8 %tag.i834 to i64, !dbg !186
  br label %tag.done31, !dbg !186

tag.null30:                                       ; preds = %match.arm14
  %tag.mask36 = and i64 %elem26, 255, !dbg !186
  br label %tag.done31, !dbg !186

tag.done31:                                       ; preds = %tag.null30, %tag.gep29
  %tag37 = phi i64 [ %tag.ext35, %tag.gep29 ], [ %tag.mask36, %tag.null30 ], !dbg !186
  %ctor.ptr40 = call ptr @Type.Prim(), !dbg !186
  %ctag.ptr41 = getelementptr inbounds nuw %Type, ptr %ctor.ptr40, i32 0, i32 0, !dbg !186
  %ctag.i842 = load i8, ptr %ctag.ptr41, align 1, !dbg !186
  %ctag43 = zext i8 %ctag.i842 to i64, !dbg !186
  %match.cmp44 = icmp eq i64 %tag37, %ctag43, !dbg !186
  br i1 %match.cmp44, label %match.arm39, label %match.next45, !dbg !186

match.end38:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res27, align 8, !dbg !192
  store i64 %match.val, ptr %match.res2, align 8, !dbg !192
  br label %match.end13, !dbg !192

match.arm39:                                      ; preds = %tag.done31
  %subj.ptr246 = inttoptr i64 %elem26 to ptr, !dbg !186
  %pay.ptr47 = getelementptr inbounds nuw %Type, ptr %subj.ptr246, i32 0, i32 1, !dbg !186
  %payload48 = load i64, ptr %pay.ptr47, align 8, !dbg !186
  %xm.ptr = inttoptr i64 %payload48 to ptr, !dbg !193
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !193
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !193
  %r.i1 = trunc i64 %streq to i1, !dbg !193
  ret i1 %r.i1, !dbg !193

match.next45:                                     ; preds = %tag.done31
  br label %match.arm49, !dbg !193

match.arm49:                                      ; preds = %match.next45
  ret i1 false, !dbg !192

match.arm50:                                      ; preds = %match.next20
  ret i1 false, !dbg !191

match.arm52:                                      ; preds = %match.next
  ret i1 false, !dbg !190
}

declare ptr @Type.Prim(i64)

declare i64 @PrimType.__field_get_name(i64)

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
!9 = !DILocation(line: 42, scope: !2)
!10 = !DILocation(line: 45, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "make_error_struct", linkageName: "make_error_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 50, column: 5, scope: !11)
!13 = distinct !DISubprogram(name: "make_byte_slice", linkageName: "make_byte_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 59, column: 5, scope: !13)
!15 = distinct !DISubprogram(name: "make_raw_ptr", linkageName: "make_raw_ptr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 68, column: 5, scope: !15)
!17 = distinct !DISubprogram(name: "profile_name", linkageName: "profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 78, column: 9, scope: !17)
!19 = !DILocation(line: 81, column: 9, scope: !17)
!20 = !DILocation(line: 84, column: 9, scope: !17)
!21 = !DILocation(line: 86, column: 5, scope: !17)
!22 = distinct !DISubprogram(name: "profile_from_name", linkageName: "profile_from_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 93, column: 9, scope: !22)
!24 = !DILocation(line: 96, column: 9, scope: !22)
!25 = !DILocation(line: 99, column: 9, scope: !22)
!26 = !DILocation(line: 101, column: 5, scope: !22)
!27 = distinct !DISubprogram(name: "gated_function_names", linkageName: "gated_function_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "names", scope: !27, file: !1, line: 113, type: !7)
!30 = !DILocation(line: 113, column: 5, scope: !27)
!31 = !DILocation(line: 113, scope: !27)
!32 = !DILocation(line: 130, column: 5, scope: !27)
!33 = distinct !DISubprogram(name: "gated_min_profiles", linkageName: "gated_min_profiles", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "profiles", scope: !33, file: !1, line: 135, type: !7)
!36 = !DILocation(line: 135, column: 5, scope: !33)
!37 = !DILocation(line: 135, scope: !33)
!38 = !DILocation(line: 152, column: 5, scope: !33)
!39 = distinct !DISubprogram(name: "find_gated_index", linkageName: "find_gated_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42, !43}
!41 = !DILocalVariable(name: "names", scope: !39, file: !1, line: 160, type: !7)
!42 = !DILocalVariable(name: "i", scope: !39, file: !1, line: 161, type: !7)
!43 = !DILocalVariable(name: "len", scope: !39, file: !1, line: 162, type: !7)
!44 = !DILocation(line: 160, column: 5, scope: !39)
!45 = !DILocation(line: 160, scope: !39)
!46 = !DILocation(line: 161, column: 5, scope: !39)
!47 = !DILocation(line: 161, scope: !39)
!48 = !DILocation(line: 162, column: 5, scope: !39)
!49 = !DILocation(line: 162, scope: !39)
!50 = !DILocation(line: 166, column: 11, scope: !39)
!51 = !DILocation(line: 165, column: 36, scope: !39)
!52 = !DILocation(line: 170, column: 11, scope: !39)
!53 = !DILocation(line: 169, column: 36, scope: !39)
!54 = !DILocation(line: 174, column: 11, scope: !39)
!55 = !DILocation(line: 173, column: 36, scope: !39)
!56 = !DILocation(line: 178, column: 11, scope: !39)
!57 = !DILocation(line: 177, column: 36, scope: !39)
!58 = !DILocation(line: 182, column: 11, scope: !39)
!59 = !DILocation(line: 181, column: 36, scope: !39)
!60 = !DILocation(line: 186, column: 11, scope: !39)
!61 = !DILocation(line: 185, column: 36, scope: !39)
!62 = !DILocation(line: 190, column: 11, scope: !39)
!63 = !DILocation(line: 189, column: 36, scope: !39)
!64 = !DILocation(line: 194, column: 11, scope: !39)
!65 = !DILocation(line: 193, column: 36, scope: !39)
!66 = !DILocation(line: 198, column: 11, scope: !39)
!67 = !DILocation(line: 197, column: 36, scope: !39)
!68 = !DILocation(line: 202, column: 11, scope: !39)
!69 = !DILocation(line: 201, column: 36, scope: !39)
!70 = !DILocation(line: 206, column: 11, scope: !39)
!71 = !DILocation(line: 205, column: 36, scope: !39)
!72 = !DILocation(line: 210, column: 11, scope: !39)
!73 = !DILocation(line: 209, column: 36, scope: !39)
!74 = !DILocation(line: 214, column: 11, scope: !39)
!75 = !DILocation(line: 216, column: 5, scope: !39)
!76 = !DILocation(line: 213, column: 36, scope: !39)
!77 = distinct !DISubprogram(name: "Checker.register_encoding_types", linkageName: "Checker.register_encoding_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90}
!79 = !DILocalVariable(name: "byte_slice", scope: !77, file: !1, line: 237, type: !7)
!80 = !DILocalVariable(name: "raw_ptr", scope: !77, file: !1, line: 238, type: !7)
!81 = !DILocalVariable(name: "utf8_err", scope: !77, file: !1, line: 239, type: !7)
!82 = !DILocalVariable(name: "ascii_err", scope: !77, file: !1, line: 240, type: !7)
!83 = !DILocalVariable(name: "cstr_err", scope: !77, file: !1, line: 241, type: !7)
!84 = !DILocalVariable(name: "from_utf8_params", scope: !77, file: !1, line: 244, type: !7)
!85 = !DILocalVariable(name: "arena_type", scope: !77, file: !1, line: 255, type: !7)
!86 = !DILocalVariable(name: "lossy_params", scope: !77, file: !1, line: 260, type: !7)
!87 = !DILocalVariable(name: "unchecked_params", scope: !77, file: !1, line: 273, type: !7)
!88 = !DILocalVariable(name: "ascii_params", scope: !77, file: !1, line: 284, type: !7)
!89 = !DILocalVariable(name: "cstr_params", scope: !77, file: !1, line: 295, type: !7)
!90 = !DILocalVariable(name: "cstr_len_params", scope: !77, file: !1, line: 306, type: !7)
!91 = !DILocation(line: 237, column: 9, scope: !77)
!92 = !DILocation(line: 237, scope: !77)
!93 = !DILocation(line: 238, column: 9, scope: !77)
!94 = !DILocation(line: 238, scope: !77)
!95 = !DILocation(line: 239, column: 9, scope: !77)
!96 = !DILocation(line: 239, scope: !77)
!97 = !DILocation(line: 240, column: 9, scope: !77)
!98 = !DILocation(line: 240, scope: !77)
!99 = !DILocation(line: 241, column: 9, scope: !77)
!100 = !DILocation(line: 241, scope: !77)
!101 = !DILocation(line: 244, column: 9, scope: !77)
!102 = !DILocation(line: 244, scope: !77)
!103 = !DILocation(line: 255, column: 9, scope: !77)
!104 = !DILocation(line: 255, scope: !77)
!105 = !DILocation(line: 260, column: 9, scope: !77)
!106 = !DILocation(line: 260, scope: !77)
!107 = !DILocation(line: 273, column: 9, scope: !77)
!108 = !DILocation(line: 273, scope: !77)
!109 = !DILocation(line: 284, column: 9, scope: !77)
!110 = !DILocation(line: 284, scope: !77)
!111 = !DILocation(line: 295, column: 9, scope: !77)
!112 = !DILocation(line: 295, scope: !77)
!113 = !DILocation(line: 306, column: 9, scope: !77)
!114 = !DILocation(line: 306, scope: !77)
!115 = distinct !DISubprogram(name: "Checker.check_encoding_profile_call", linkageName: "Checker.check_encoding_profile_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119, !120, !121}
!117 = !DILocalVariable(name: "idx", scope: !115, file: !1, line: 326, type: !7)
!118 = !DILocalVariable(name: "profiles", scope: !115, file: !1, line: 331, type: !7)
!119 = !DILocalVariable(name: "required", scope: !115, file: !1, line: 332, type: !7)
!120 = !DILocalVariable(name: "req_name", scope: !115, file: !1, line: 334, type: !7)
!121 = !DILocalVariable(name: "cur_name", scope: !115, file: !1, line: 335, type: !7)
!122 = !DILocation(line: 326, column: 9, scope: !115)
!123 = !DILocation(line: 326, scope: !115)
!124 = !DILocation(line: 329, column: 13, scope: !115)
!125 = !DILocation(line: 331, column: 9, scope: !115)
!126 = !DILocation(line: 331, scope: !115)
!127 = !DILocation(line: 332, column: 9, scope: !115)
!128 = !DILocation(line: 332, scope: !115)
!129 = !DILocation(line: 334, column: 13, scope: !115)
!130 = !DILocation(line: 334, scope: !115)
!131 = !DILocation(line: 335, column: 13, scope: !115)
!132 = !DILocation(line: 335, scope: !115)
!133 = !DILocation(line: 337, column: 13, scope: !115)
!134 = !DILocation(line: 339, column: 9, scope: !115)
!135 = distinct !DISubprogram(name: "Checker.check_encoding_call", linkageName: "Checker.check_encoding_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!136 = !DILocation(line: 350, column: 13, scope: !135)
!137 = !DILocation(line: 353, column: 13, scope: !135)
!138 = !DILocation(line: 356, column: 13, scope: !135)
!139 = !DILocation(line: 359, column: 13, scope: !135)
!140 = !DILocation(line: 362, column: 13, scope: !135)
!141 = !DILocation(line: 365, column: 13, scope: !135)
!142 = !DILocation(line: 367, column: 9, scope: !135)
!143 = distinct !DISubprogram(name: "Checker.check_from_utf8", linkageName: "Checker.check_from_utf8", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "ret", scope: !143, file: !1, line: 391, type: !7)
!146 = !DILocation(line: 378, column: 9, scope: !147)
!147 = distinct !DISubprogram(name: "Checker.is_encoding_function", linkageName: "Checker.is_encoding_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 389, column: 13, scope: !143)
!149 = !DILocation(line: 391, column: 9, scope: !143)
!150 = !DILocation(line: 391, scope: !143)
!151 = !DILocation(line: 392, column: 9, scope: !143)
!152 = distinct !DISubprogram(name: "Checker.check_from_utf8_lossy", linkageName: "Checker.check_from_utf8_lossy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 399, column: 13, scope: !152)
!154 = !DILocation(line: 401, column: 9, scope: !152)
!155 = distinct !DISubprogram(name: "Checker.check_from_utf8_unchecked", linkageName: "Checker.check_from_utf8_unchecked", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 409, column: 13, scope: !155)
!157 = !DILocation(line: 414, column: 9, scope: !155)
!158 = distinct !DISubprogram(name: "Checker.check_from_ascii", linkageName: "Checker.check_from_ascii", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160}
!160 = !DILocalVariable(name: "ret", scope: !158, file: !1, line: 423, type: !7)
!161 = !DILocation(line: 421, column: 13, scope: !158)
!162 = !DILocation(line: 423, column: 9, scope: !158)
!163 = !DILocation(line: 423, scope: !158)
!164 = !DILocation(line: 424, column: 9, scope: !158)
!165 = distinct !DISubprogram(name: "Checker.check_from_cstr", linkageName: "Checker.check_from_cstr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !166)
!166 = !{!167}
!167 = !DILocalVariable(name: "ret", scope: !165, file: !1, line: 433, type: !7)
!168 = !DILocation(line: 431, column: 13, scope: !165)
!169 = !DILocation(line: 433, column: 9, scope: !165)
!170 = !DILocation(line: 433, scope: !165)
!171 = !DILocation(line: 434, column: 9, scope: !165)
!172 = distinct !DISubprogram(name: "Checker.check_from_cstr_len", linkageName: "Checker.check_from_cstr_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174}
!174 = !DILocalVariable(name: "ret", scope: !172, file: !1, line: 443, type: !7)
!175 = !DILocation(line: 441, column: 13, scope: !172)
!176 = !DILocation(line: 443, column: 9, scope: !172)
!177 = !DILocation(line: 443, scope: !172)
!178 = !DILocation(line: 444, column: 9, scope: !172)
!179 = !DILocation(line: 372, column: 34, scope: !147)
!180 = !DILocation(line: 373, column: 40, scope: !147)
!181 = !DILocation(line: 374, column: 44, scope: !147)
!182 = !DILocation(line: 375, column: 35, scope: !147)
!183 = !DILocation(line: 376, column: 34, scope: !147)
!184 = !DILocation(line: 377, column: 38, scope: !147)
!185 = distinct !DISubprogram(name: "Checker.is_result_type", linkageName: "Checker.is_result_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 461, column: 17, scope: !185)
!187 = !DILocation(line: 455, column: 17, scope: !185)
!188 = !DILocation(line: 458, column: 17, scope: !185)
!189 = distinct !DISubprogram(name: "Checker.is_byte_slice", linkageName: "Checker.is_byte_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!190 = !DILocation(line: 482, column: 20, scope: !189)
!191 = !DILocation(line: 479, column: 28, scope: !189)
!192 = !DILocation(line: 476, column: 36, scope: !189)
!193 = !DILocation(line: 474, column: 33, scope: !189)

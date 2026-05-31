; ModuleID = 'bootstrap/stage2/src/tools/svd/svd_parse.vl'
source_filename = "bootstrap/stage2/src/tools/svd/svd_parse.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"device\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"cpu\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"revision\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"endian\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"addressUnitBits\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"width\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.14 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"peripherals\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"peripheral\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.19 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"baseAddress\00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"description\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"peripheral\00" }>
@.vstr.22 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"derivedFrom\00" }>
@.vstr.23 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"registers\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"register\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fields\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"size\00" }>
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fields\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.32 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"addressOffset\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"access\00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"resetValue\00" }>
@.vstr.35 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"modifiedWriteValues\00" }>
@.vstr.36 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"readAction\00" }>
@.vstr.37 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"description\00" }>
@.vstr.38 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"bitOffset\00" }>
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bitWidth\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"lsb\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"msb\00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"enumeratedValues\00" }>
@.vstr.45 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"enumeratedValue\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"access\00" }>
@.vstr.48 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"description\00" }>
@.vstr.49 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"value\00" }>
@.vstr.51 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"description\00" }>
@.vstr.52 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"read-only\00" }>
@.vstr.53 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"write-only\00" }>
@.vstr.54 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"oneToClear\00" }>
@.vstr.55 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"oneToSet\00" }>
@.vstr.56 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"oneToToggle\00" }>
@.vstr.57 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"zeroToClear\00" }>
@.vstr.58 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"clear\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"set\00" }>
@.vstr.60 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"modify\00" }>
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.64 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.65 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

define i64 @svd_parse_device(i64 %0) !dbg !2 {
entry:
  %xml = alloca i64, align 8
  store i64 %0, ptr %xml, align 8
  %device_xml = alloca i64, align 8, !dbg !19
  %xml1 = load i64, ptr %xml, align 8, !dbg !19, !tbaa !20
  %call = call i64 @find_tag_content(i64 %xml1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !19
  store i64 %call, ptr %device_xml, align 8, !dbg !19, !tbaa !20
    #dbg_declare(ptr %device_xml, !6, !DIExpression(), !24)
  %device_xml2 = load i64, ptr %device_xml, align 8, !dbg !19, !tbaa !20
  %streq = call i64 @str_eq(i64 %device_xml2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !19
  %cond = trunc i64 %streq to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  %xml3 = load i64, ptr %xml, align 8, !dbg !25, !tbaa !20
  store i64 %xml3, ptr %device_xml, align 8, !dbg !25, !tbaa !20
  br label %merge, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %xml3, %then ], [ 0, %else ], !dbg !25
  %cpu_xml = alloca i64, align 8, !dbg !26
  %device_xml4 = load i64, ptr %device_xml, align 8, !dbg !26, !tbaa !20
  %call5 = call i64 @find_tag_content(i64 %device_xml4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !26
  store i64 %call5, ptr %cpu_xml, align 8, !dbg !26, !tbaa !20
    #dbg_declare(ptr %cpu_xml, !8, !DIExpression(), !27)
  %cpu_name = alloca i64, align 8, !dbg !28
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %cpu_name, align 8, !dbg !28, !tbaa !20
    #dbg_declare(ptr %cpu_name, !9, !DIExpression(), !29)
  %cpu_revision = alloca i64, align 8, !dbg !30
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %cpu_revision, align 8, !dbg !30, !tbaa !20
    #dbg_declare(ptr %cpu_revision, !10, !DIExpression(), !31)
  %endian = alloca i64, align 8, !dbg !32
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %endian, align 8, !dbg !32, !tbaa !20
    #dbg_declare(ptr %endian, !11, !DIExpression(), !33)
  %cpu_xml6 = load i64, ptr %cpu_xml, align 8, !dbg !32, !tbaa !20
  %streq7 = call i64 @str_eq(i64 %cpu_xml6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !32
  %strne.cmp = icmp eq i64 %streq7, 0, !dbg !32
  %strne = zext i1 %strne.cmp to i64, !dbg !32
  %cond8 = trunc i64 %strne to i1, !dbg !32
  br i1 %cond8, label %then9, label %else10, !dbg !32

then9:                                            ; preds = %merge
  %cpu_xml12 = load i64, ptr %cpu_xml, align 8, !dbg !34, !tbaa !20
  %call13 = call i64 @find_tag_content(i64 %cpu_xml12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !34
  %call14 = call i64 @trim(i64 %call13), !dbg !34
  store i64 %call14, ptr %cpu_name, align 8, !dbg !34, !tbaa !20
  %cpu_xml15 = load i64, ptr %cpu_xml, align 8, !dbg !35, !tbaa !20
  %call16 = call i64 @find_tag_content(i64 %cpu_xml15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !35
  %call17 = call i64 @trim(i64 %call16), !dbg !35
  store i64 %call17, ptr %cpu_revision, align 8, !dbg !35, !tbaa !20
  %cpu_xml18 = load i64, ptr %cpu_xml, align 8, !dbg !36, !tbaa !20
  %call19 = call i64 @find_tag_content(i64 %cpu_xml18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !36
  %call20 = call i64 @trim(i64 %call19), !dbg !36
  %e = alloca i64, align 8, !dbg !36
  store i64 %call20, ptr %e, align 8, !dbg !36
    #dbg_declare(ptr %e, !12, !DIExpression(), !37)
  %streq21 = call i64 @str_eq(i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !36
  %strne.cmp22 = icmp eq i64 %streq21, 0, !dbg !36
  %strne23 = zext i1 %strne.cmp22 to i64, !dbg !36
  %cond24 = trunc i64 %strne23 to i1, !dbg !36
  br i1 %cond24, label %then25, label %else26, !dbg !36

else10:                                           ; preds = %merge
  br label %merge11, !dbg !38

merge11:                                          ; preds = %else10, %merge27
  %ifval29 = phi i64 [ %ifval28, %merge27 ], [ 0, %else10 ], !dbg !38
  %address_unit_bits = alloca i64, align 8, !dbg !39
  %device_xml30 = load i64, ptr %device_xml, align 8, !dbg !39, !tbaa !20
  %call31 = call i64 @find_tag_content(i64 %device_xml30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !39
  %call32 = call i64 @trim(i64 %call31), !dbg !39
  %call33 = call i64 @parse_hex_or_dec(i64 %call32), !dbg !39
  store i64 %call33, ptr %address_unit_bits, align 8, !dbg !39, !tbaa !20
    #dbg_declare(ptr %address_unit_bits, !13, !DIExpression(), !40)
  %address_unit_bits34 = load i64, ptr %address_unit_bits, align 8, !dbg !39, !tbaa !20
  %eq = icmp eq i64 %address_unit_bits34, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond35 = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond35, label %then36, label %else37, !dbg !39

then25:                                           ; preds = %then9
  store i64 %call20, ptr %endian, align 8, !dbg !38, !tbaa !20
  br label %merge27, !dbg !38

else26:                                           ; preds = %then9
  br label %merge27, !dbg !38

merge27:                                          ; preds = %else26, %then25
  %ifval28 = phi i64 [ %call20, %then25 ], [ 0, %else26 ], !dbg !38
  br label %merge11, !dbg !38

then36:                                           ; preds = %merge11
  store i64 8, ptr %address_unit_bits, align 8, !dbg !41, !tbaa !20
  br label %merge38, !dbg !41

else37:                                           ; preds = %merge11
  br label %merge38, !dbg !41

merge38:                                          ; preds = %else37, %then36
  %ifval39 = phi i64 [ 8, %then36 ], [ 0, %else37 ], !dbg !41
  %width = alloca i64, align 8, !dbg !42
  %device_xml40 = load i64, ptr %device_xml, align 8, !dbg !42, !tbaa !20
  %call41 = call i64 @find_tag_content(i64 %device_xml40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !42
  %call42 = call i64 @trim(i64 %call41), !dbg !42
  %call43 = call i64 @parse_hex_or_dec(i64 %call42), !dbg !42
  store i64 %call43, ptr %width, align 8, !dbg !42, !tbaa !20
    #dbg_declare(ptr %width, !14, !DIExpression(), !43)
  %width44 = load i64, ptr %width, align 8, !dbg !42, !tbaa !20
  %eq45 = icmp eq i64 %width44, 0, !dbg !42
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !42
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !42
  br i1 %cond47, label %then48, label %else49, !dbg !42

then48:                                           ; preds = %merge38
  store i64 32, ptr %width, align 8, !dbg !44, !tbaa !20
  br label %merge50, !dbg !44

else49:                                           ; preds = %merge38
  br label %merge50, !dbg !44

merge50:                                          ; preds = %else49, %then48
  %ifval51 = phi i64 [ 32, %then48 ], [ 0, %else49 ], !dbg !44
  %dev = alloca i64, align 8, !dbg !45
  %device_xml52 = load i64, ptr %device_xml, align 8, !dbg !45, !tbaa !20
  %call53 = call i64 @find_tag_content(i64 %device_xml52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !45
  %call54 = call i64 @trim(i64 %call53), !dbg !45
  %cpu_name55 = load i64, ptr %cpu_name, align 8, !dbg !45, !tbaa !20
  %cpu_revision56 = load i64, ptr %cpu_revision, align 8, !dbg !45, !tbaa !20
  %endian57 = load i64, ptr %endian, align 8, !dbg !45, !tbaa !20
  %address_unit_bits58 = load i64, ptr %address_unit_bits, align 8, !dbg !45, !tbaa !20
  %width59 = load i64, ptr %width, align 8, !dbg !45, !tbaa !20
  %call60 = call i64 @svd_device_new(i64 %call54, i64 %cpu_name55, i64 %cpu_revision56, i64 %endian57, i64 %address_unit_bits58, i64 %width59), !dbg !45
  store i64 %call60, ptr %dev, align 8, !dbg !45, !tbaa !20
    #dbg_declare(ptr %dev, !15, !DIExpression(), !46)
  %device_xml61 = load i64, ptr %device_xml, align 8, !dbg !47, !tbaa !20
  %call62 = call i64 @find_tag_content(i64 %device_xml61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !47
  %call63 = call i64 @find_all_tag_blocks(i64 %call62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !47
  %periph_blocks = alloca i64, align 8, !dbg !47
  store i64 %call63, ptr %periph_blocks, align 8, !dbg !47
    #dbg_declare(ptr %periph_blocks, !16, !DIExpression(), !48)
  %i = alloca i64, align 8, !dbg !49
  store i64 0, ptr %i, align 8, !dbg !49, !tbaa !20
    #dbg_declare(ptr %i, !17, !DIExpression(), !50)
  br label %while.cond, !dbg !51

while.cond:                                       ; preds = %while.body, %merge50
  %i64 = load i64, ptr %i, align 8, !dbg !51, !tbaa !20
  %call65 = call i64 @List.len(i64 %call63), !dbg !51
  %lt = icmp slt i64 %i64, %call65, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond66 = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond66, label %while.body, label %while.end, !dbg !51

while.body:                                       ; preds = %while.cond
  %i67 = load i64, ptr %i, align 8, !dbg !52, !tbaa !20
  %idx = call i64 @List.__index(i64 %call63, i64 %i67), !dbg !52
  %call68 = call i64 @parse_peripheral_block(i64 %idx), !dbg !52
  %p = alloca i64, align 8, !dbg !52
  store i64 %call68, ptr %p, align 8, !dbg !52
    #dbg_declare(ptr %p, !18, !DIExpression(), !53)
  %dev69 = load i64, ptr %dev, align 8, !dbg !54, !tbaa !20
  %call70 = call i64 @svd_device_add_peripheral(i64 %dev69, i64 %call68), !dbg !54
  store i64 %call70, ptr %dev, align 8, !dbg !54, !tbaa !20
  %i71 = load i64, ptr %i, align 8, !dbg !55, !tbaa !20
  %add = add i64 %i71, 1, !dbg !55
  store i64 %add, ptr %i, align 8, !dbg !55, !tbaa !20
  br label %while.cond, !dbg !55

while.end:                                        ; preds = %while.cond
  %dev72 = load i64, ptr %dev, align 8, !dbg !56, !tbaa !20
  ret i64 %dev72, !dbg !56
}

define i64 @find_tag_content(i64 %0, i64 %1) !dbg !57 {
entry:
  %xml = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %xml, align 8, !dbg !56
  %tag = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %tag, align 8, !dbg !56
  %xml1 = load i64, ptr %xml, align 8, !dbg !60, !tbaa !20
  %tag2 = load i64, ptr %tag, align 8, !dbg !60, !tbaa !20
  %call = call i64 @find_first_tag_block(i64 %xml1, i64 %tag2), !dbg !60
  %block = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %block, align 8, !dbg !60
    #dbg_declare(ptr %block, !59, !DIExpression(), !61)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !60
  %cond = trunc i64 %streq to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %tag3 = load i64, ptr %tag, align 8, !dbg !63, !tbaa !20
  %call4 = call i64 @strip_outer_tag(i64 %call, i64 %tag3), !dbg !63
  %call5 = call i64 @trim(i64 %call4), !dbg !63
  ret i64 %call5, !dbg !63
}

declare i64 @str_eq(i64, i64)

define internal i64 @trim(i64 %0) !dbg !64 {
entry:
  %s = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %s, align 8, !dbg !68
  %s1 = load i64, ptr %s, align 8, !dbg !68, !tbaa !20
  %call = call i64 @len(i64 %s1), !dbg !68
  %eq = icmp eq i64 %call, 0, !dbg !68
  %eq.i64 = zext i1 %eq to i64, !dbg !68
  %cond = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  %s2 = load i64, ptr %s, align 8, !dbg !75, !tbaa !20
  ret i64 %s2, !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !76
  store i64 0, ptr %start, align 8, !dbg !76, !tbaa !20
    #dbg_declare(ptr %start, !66, !DIExpression(), !77)
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %merge13, %merge
  %start3 = load i64, ptr %start, align 8, !dbg !78, !tbaa !20
  %s4 = load i64, ptr %s, align 8, !dbg !78, !tbaa !20
  %call5 = call i64 @len(i64 %s4), !dbg !78
  %lt = icmp slt i64 %start3, %call5, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond6, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %s7 = load i64, ptr %s, align 8, !dbg !78, !tbaa !20
  %start8 = load i64, ptr %start, align 8, !dbg !78, !tbaa !20
  %chr = call i64 @byte_at(i64 %s7, i64 %start8), !dbg !78
  %call9 = call i64 @is_space(i64 %chr), !dbg !78
  %not.cmp = icmp eq i64 %call9, 0, !dbg !78
  %not = zext i1 %not.cmp to i64, !dbg !78
  %cond10 = trunc i64 %not to i1, !dbg !78
  br i1 %cond10, label %then11, label %else12, !dbg !78

while.end:                                        ; preds = %then11, %while.cond
  %end = alloca i64, align 8, !dbg !79
  %s15 = load i64, ptr %s, align 8, !dbg !79, !tbaa !20
  %call16 = call i64 @len(i64 %s15), !dbg !79
  store i64 %call16, ptr %end, align 8, !dbg !79, !tbaa !20
    #dbg_declare(ptr %end, !67, !DIExpression(), !80)
  br label %while.cond17, !dbg !81

then11:                                           ; preds = %while.body
  br label %while.end, !dbg !82

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !82

merge13:                                          ; preds = %else12, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else12 ], !dbg !82
  %start14 = load i64, ptr %start, align 8, !dbg !83, !tbaa !20
  %add = add i64 %start14, 1, !dbg !83
  store i64 %add, ptr %start, align 8, !dbg !83, !tbaa !20
  br label %while.cond, !dbg !83

post.break:                                       ; No predecessors!
  br label %merge13, !dbg !82

while.cond17:                                     ; preds = %merge32, %while.end
  %end20 = load i64, ptr %end, align 8, !dbg !81, !tbaa !20
  %start21 = load i64, ptr %start, align 8, !dbg !81, !tbaa !20
  %gt = icmp sgt i64 %end20, %start21, !dbg !81
  %gt.i64 = zext i1 %gt to i64, !dbg !81
  %cond22 = trunc i64 %gt.i64 to i1, !dbg !81
  br i1 %cond22, label %while.body18, label %while.end19, !dbg !81

while.body18:                                     ; preds = %while.cond17
  %s23 = load i64, ptr %s, align 8, !dbg !81, !tbaa !20
  %end24 = load i64, ptr %end, align 8, !dbg !81, !tbaa !20
  %sub = sub i64 %end24, 1, !dbg !81
  %chr25 = call i64 @byte_at(i64 %s23, i64 %sub), !dbg !81
  %call26 = call i64 @is_space(i64 %chr25), !dbg !81
  %not.cmp27 = icmp eq i64 %call26, 0, !dbg !81
  %not28 = zext i1 %not.cmp27 to i64, !dbg !81
  %cond29 = trunc i64 %not28 to i1, !dbg !81
  br i1 %cond29, label %then30, label %else31, !dbg !81

while.end19:                                      ; preds = %then30, %while.cond17
  %s37 = load i64, ptr %s, align 8, !dbg !84, !tbaa !20
  %start38 = load i64, ptr %start, align 8, !dbg !84, !tbaa !20
  %end39 = load i64, ptr %end, align 8, !dbg !84, !tbaa !20
  %call40 = call i64 @slice(i64 %s37, i64 %start38, i64 %end39), !dbg !84
  ret i64 %call40, !dbg !84

then30:                                           ; preds = %while.body18
  br label %while.end19, !dbg !85

else31:                                           ; preds = %while.body18
  br label %merge32, !dbg !85

merge32:                                          ; preds = %else31, %post.break33
  %ifval34 = phi i64 [ 0, %post.break33 ], [ 0, %else31 ], !dbg !85
  %end35 = load i64, ptr %end, align 8, !dbg !86, !tbaa !20
  %sub36 = sub i64 %end35, 1, !dbg !86
  store i64 %sub36, ptr %end, align 8, !dbg !86, !tbaa !20
  br label %while.cond17, !dbg !86

post.break33:                                     ; No predecessors!
  br label %merge32, !dbg !85
}

define i64 @parse_hex_or_dec(i64 %0) !dbg !87 {
entry:
  %s = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %s, align 8, !dbg !90
  %s1 = load i64, ptr %s, align 8, !dbg !96, !tbaa !20
  %call = call i64 @trim(i64 %s1), !dbg !96
  %t = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %t, align 8, !dbg !96
    #dbg_declare(ptr %t, !89, !DIExpression(), !97)
  %call2 = call i64 @len(i64 %call), !dbg !96
  %eq = icmp eq i64 %call2, 0, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret i64 0, !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %call3 = call i64 @len(i64 %call), !dbg !98
  %ge = icmp sge i64 %call3, 2, !dbg !98
  %ge.i64 = zext i1 %ge to i64, !dbg !98
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !98
  br i1 %cond4, label %then5, label %else6, !dbg !98

then5:                                            ; preds = %merge
  %chr = call i64 @byte_at(i64 %call, i64 0), !dbg !98
  %eq8 = icmp eq i64 %chr, 48, !dbg !98
  %eq.i649 = zext i1 %eq8 to i64, !dbg !98
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !98
  br i1 %cond10, label %then11, label %else12, !dbg !98

else6:                                            ; preds = %merge
  br label %merge7, !dbg !99

merge7:                                           ; preds = %else6, %merge13
  %ifval34 = phi i64 [ %ifval, %merge13 ], [ 0, %else6 ], !dbg !99
  %call35 = call i64 @parse_base_digits(i64 %call, i64 10), !dbg !100
  ret i64 %call35, !dbg !100

then11:                                           ; preds = %then5
  %chr14 = call i64 @byte_at(i64 %call, i64 1), !dbg !98
  %eq15 = icmp eq i64 %chr14, 120, !dbg !98
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !98
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !98
  br i1 %cond17, label %then18, label %else19, !dbg !98

else12:                                           ; preds = %then5
  br label %merge13, !dbg !99

merge13:                                          ; preds = %else12, %merge30
  %ifval = phi i64 [ 0, %merge30 ], [ 0, %else12 ], !dbg !99
  br label %merge7, !dbg !99

then18:                                           ; preds = %then11
  %call21 = call i64 @len(i64 %call), !dbg !101
  %call22 = call i64 @slice(i64 %call, i64 2, i64 %call21), !dbg !101
  %call23 = call i64 @parse_base_digits(i64 %call22, i64 16), !dbg !101
  ret i64 %call23, !dbg !101

else19:                                           ; preds = %then11
  br label %merge20, !dbg !101

merge20:                                          ; preds = %else19
  %chr24 = call i64 @byte_at(i64 %call, i64 1), !dbg !101
  %eq25 = icmp eq i64 %chr24, 88, !dbg !101
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !101
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !101
  br i1 %cond27, label %then28, label %else29, !dbg !101

then28:                                           ; preds = %merge20
  %call31 = call i64 @len(i64 %call), !dbg !99
  %call32 = call i64 @slice(i64 %call, i64 2, i64 %call31), !dbg !99
  %call33 = call i64 @parse_base_digits(i64 %call32, i64 16), !dbg !99
  ret i64 %call33, !dbg !99

else29:                                           ; preds = %merge20
  br label %merge30, !dbg !99

merge30:                                          ; preds = %else29
  br label %merge13, !dbg !99
}

declare i64 @svd_device_new(i64, i64, i64, i64, i64, i64)

define internal i64 @find_all_tag_blocks(i64 %0, i64 %1) !dbg !102 {
entry:
  %xml = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %xml, align 8, !dbg !110
  %tag = alloca i64, align 8, !dbg !110
  store i64 %1, ptr %tag, align 8, !dbg !110
  %blocks = alloca i64, align 8, !dbg !112
  %call = call i64 @List.new(), !dbg !112
  store i64 %call, ptr %blocks, align 8, !dbg !112, !tbaa !20
    #dbg_declare(ptr %blocks, !104, !DIExpression(), !113)
  %pos = alloca i64, align 8, !dbg !114
  store i64 0, ptr %pos, align 8, !dbg !114, !tbaa !20
    #dbg_declare(ptr %pos, !105, !DIExpression(), !115)
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %merge32, %entry
  br i1 true, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %xml1 = load i64, ptr %xml, align 8, !dbg !117, !tbaa !20
  %tag2 = load i64, ptr %tag, align 8, !dbg !117, !tbaa !20
  %pos3 = load i64, ptr %pos, align 8, !dbg !117, !tbaa !20
  %call4 = call i64 @find_tag_start(i64 %xml1, i64 %tag2, i64 %pos3, i64 0), !dbg !117
  %open = alloca i64, align 8, !dbg !117
  store i64 %call4, ptr %open, align 8, !dbg !117
    #dbg_declare(ptr %open, !106, !DIExpression(), !118)
  %lt = icmp slt i64 %call4, 0, !dbg !117
  %lt.i64 = zext i1 %lt to i64, !dbg !117
  %cond = trunc i64 %lt.i64 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

while.end:                                        ; preds = %while.cond
  %blocks40 = load i64, ptr %blocks, align 8, !dbg !119, !tbaa !20
  ret i64 %blocks40, !dbg !119

then:                                             ; preds = %while.body
  %blocks5 = load i64, ptr %blocks, align 8, !dbg !120, !tbaa !20
  ret i64 %blocks5, !dbg !120

else:                                             ; preds = %while.body
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %xml6 = load i64, ptr %xml, align 8, !dbg !121, !tbaa !20
  %call7 = call i64 @find_tag_end(i64 %xml6, i64 %call4), !dbg !121
  %open_end = alloca i64, align 8, !dbg !121
  store i64 %call7, ptr %open_end, align 8, !dbg !121
    #dbg_declare(ptr %open_end, !107, !DIExpression(), !122)
  %lt8 = icmp slt i64 %call7, 0, !dbg !121
  %lt.i649 = zext i1 %lt8 to i64, !dbg !121
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !121
  br i1 %cond10, label %then11, label %else12, !dbg !121

then11:                                           ; preds = %merge
  %blocks14 = load i64, ptr %blocks, align 8, !dbg !123, !tbaa !20
  ret i64 %blocks14, !dbg !123

else12:                                           ; preds = %merge
  br label %merge13, !dbg !123

merge13:                                          ; preds = %else12
  %xml15 = load i64, ptr %xml, align 8, !dbg !124, !tbaa !20
  %tag16 = load i64, ptr %tag, align 8, !dbg !124, !tbaa !20
  %add = add i64 %call7, 1, !dbg !124
  %call17 = call i64 @find_tag_start(i64 %xml15, i64 %tag16, i64 %add, i64 1), !dbg !124
  %close = alloca i64, align 8, !dbg !124
  store i64 %call17, ptr %close, align 8, !dbg !124
    #dbg_declare(ptr %close, !108, !DIExpression(), !125)
  %lt18 = icmp slt i64 %call17, 0, !dbg !124
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !124
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !124
  br i1 %cond20, label %then21, label %else22, !dbg !124

then21:                                           ; preds = %merge13
  %blocks24 = load i64, ptr %blocks, align 8, !dbg !126, !tbaa !20
  ret i64 %blocks24, !dbg !126

else22:                                           ; preds = %merge13
  br label %merge23, !dbg !126

merge23:                                          ; preds = %else22
  %xml25 = load i64, ptr %xml, align 8, !dbg !127, !tbaa !20
  %call26 = call i64 @find_tag_end(i64 %xml25, i64 %call17), !dbg !127
  %close_end = alloca i64, align 8, !dbg !127
  store i64 %call26, ptr %close_end, align 8, !dbg !127
    #dbg_declare(ptr %close_end, !109, !DIExpression(), !128)
  %lt27 = icmp slt i64 %call26, 0, !dbg !127
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !127
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !127
  br i1 %cond29, label %then30, label %else31, !dbg !127

then30:                                           ; preds = %merge23
  %blocks33 = load i64, ptr %blocks, align 8, !dbg !129, !tbaa !20
  ret i64 %blocks33, !dbg !129

else31:                                           ; preds = %merge23
  br label %merge32, !dbg !129

merge32:                                          ; preds = %else31
  %blocks34 = load i64, ptr %blocks, align 8, !dbg !129, !tbaa !20
  %xml35 = load i64, ptr %xml, align 8, !dbg !129, !tbaa !20
  %add36 = add i64 %call26, 1, !dbg !129
  %call37 = call i64 @slice(i64 %xml35, i64 %call4, i64 %add36), !dbg !129
  %call38 = call i64 @List.push(i64 %blocks34, i64 %call37), !dbg !129
  %add39 = add i64 %call26, 1, !dbg !130
  store i64 %add39, ptr %pos, align 8, !dbg !130, !tbaa !20
  br label %while.cond, !dbg !130
}

declare i64 @List.len(i64)

define internal i64 @parse_peripheral_block(i64 %0) !dbg !131 {
entry:
  %block = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %block, align 8, !dbg !100
  %p = alloca i64, align 8, !dbg !144
  %block1 = load i64, ptr %block, align 8, !dbg !144, !tbaa !20
  %call = call i64 @find_tag_content(i64 %block1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !144
  %call2 = call i64 @trim(i64 %call), !dbg !144
  %block3 = load i64, ptr %block, align 8, !dbg !144, !tbaa !20
  %call4 = call i64 @find_tag_content(i64 %block3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !144
  %call5 = call i64 @trim(i64 %call4), !dbg !144
  %call6 = call i64 @parse_hex_or_dec(i64 %call5), !dbg !144
  %block7 = load i64, ptr %block, align 8, !dbg !144, !tbaa !20
  %call8 = call i64 @find_tag_content(i64 %block7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !144
  %call9 = call i64 @trim(i64 %call8), !dbg !144
  %block10 = load i64, ptr %block, align 8, !dbg !144, !tbaa !20
  %call11 = call i64 @find_attr_value(i64 %block10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !144
  %call12 = call i64 @svd_peripheral_new(i64 %call2, i64 %call6, i64 %call9, i64 %call11), !dbg !144
  store i64 %call12, ptr %p, align 8, !dbg !144, !tbaa !20
    #dbg_declare(ptr %p, !133, !DIExpression(), !145)
  %block13 = load i64, ptr %block, align 8, !dbg !146, !tbaa !20
  %call14 = call i64 @find_tag_content(i64 %block13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !146
  %call15 = call i64 @find_all_tag_blocks(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !146
  %reg_blocks = alloca i64, align 8, !dbg !146
  store i64 %call15, ptr %reg_blocks, align 8, !dbg !146
    #dbg_declare(ptr %reg_blocks, !134, !DIExpression(), !147)
  %i = alloca i64, align 8, !dbg !148
  store i64 0, ptr %i, align 8, !dbg !148, !tbaa !20
    #dbg_declare(ptr %i, !135, !DIExpression(), !149)
  br label %while.cond, !dbg !150

while.cond:                                       ; preds = %while.end30, %entry
  %i16 = load i64, ptr %i, align 8, !dbg !150, !tbaa !20
  %call17 = call i64 @List.len(i64 %call15), !dbg !150
  %lt = icmp slt i64 %i16, %call17, !dbg !150
  %lt.i64 = zext i1 %lt to i64, !dbg !150
  %cond = trunc i64 %lt.i64 to i1, !dbg !150
  br i1 %cond, label %while.body, label %while.end, !dbg !150

while.body:                                       ; preds = %while.cond
  %i18 = load i64, ptr %i, align 8, !dbg !151, !tbaa !20
  %idx = call i64 @List.__index(i64 %call15, i64 %i18), !dbg !151
  %call19 = call i64 @parse_register_block(i64 %idx), !dbg !151
  %reg = alloca i64, align 8, !dbg !151
  store i64 %call19, ptr %reg, align 8, !dbg !151
    #dbg_declare(ptr %reg, !136, !DIExpression(), !152)
  %p20 = load i64, ptr %p, align 8, !dbg !153, !tbaa !20
  %ref = load ptr, ptr %p, align 8, !dbg !153, !tbaa !154
  %call21 = call i64 @svd_peripheral_register_count(ptr %ref), !dbg !153
  %reg_index = alloca i64, align 8, !dbg !153
  store i64 %call21, ptr %reg_index, align 8, !dbg !153
    #dbg_declare(ptr %reg_index, !137, !DIExpression(), !156)
  %p22 = load i64, ptr %p, align 8, !dbg !157, !tbaa !20
  %call23 = call i64 @svd_peripheral_add_register(i64 %p22, i64 %call19), !dbg !157
  store i64 %call23, ptr %p, align 8, !dbg !157, !tbaa !20
  %i24 = load i64, ptr %i, align 8, !dbg !158, !tbaa !20
  %idx25 = call i64 @List.__index(i64 %call15, i64 %i24), !dbg !158
  %call26 = call i64 @find_tag_content(i64 %idx25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !158
  %call27 = call i64 @find_all_tag_blocks(i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !158
  %field_blocks = alloca i64, align 8, !dbg !158
  store i64 %call27, ptr %field_blocks, align 8, !dbg !158
    #dbg_declare(ptr %field_blocks, !138, !DIExpression(), !159)
  %j = alloca i64, align 8, !dbg !160
  store i64 0, ptr %j, align 8, !dbg !160, !tbaa !20
    #dbg_declare(ptr %j, !139, !DIExpression(), !161)
  br label %while.cond28, !dbg !162

while.end:                                        ; preds = %while.cond
  %block44 = load i64, ptr %block, align 8, !dbg !163, !tbaa !20
  %call45 = call i64 @find_all_tag_blocks(i64 %block44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !163
  %irq_blocks = alloca i64, align 8, !dbg !163
  store i64 %call45, ptr %irq_blocks, align 8, !dbg !163
    #dbg_declare(ptr %irq_blocks, !141, !DIExpression(), !164)
  %k = alloca i64, align 8, !dbg !165
  store i64 0, ptr %k, align 8, !dbg !165, !tbaa !20
    #dbg_declare(ptr %k, !142, !DIExpression(), !166)
  br label %while.cond46, !dbg !167

while.cond28:                                     ; preds = %while.body29, %while.body
  %j31 = load i64, ptr %j, align 8, !dbg !162, !tbaa !20
  %call32 = call i64 @List.len(i64 %call27), !dbg !162
  %lt33 = icmp slt i64 %j31, %call32, !dbg !162
  %lt.i6434 = zext i1 %lt33 to i64, !dbg !162
  %cond35 = trunc i64 %lt.i6434 to i1, !dbg !162
  br i1 %cond35, label %while.body29, label %while.end30, !dbg !162

while.body29:                                     ; preds = %while.cond28
  %j36 = load i64, ptr %j, align 8, !dbg !168, !tbaa !20
  %idx37 = call i64 @List.__index(i64 %call27, i64 %j36), !dbg !168
  %call38 = call i64 @parse_field_block(i64 %idx37), !dbg !168
  %field = alloca i64, align 8, !dbg !168
  store i64 %call38, ptr %field, align 8, !dbg !168
    #dbg_declare(ptr %field, !140, !DIExpression(), !169)
  %p39 = load i64, ptr %p, align 8, !dbg !170, !tbaa !20
  %call40 = call i64 @svd_peripheral_add_field(i64 %p39, i64 %call21, i64 %call38), !dbg !170
  store i64 %call40, ptr %p, align 8, !dbg !170, !tbaa !20
  %j41 = load i64, ptr %j, align 8, !dbg !171, !tbaa !20
  %add = add i64 %j41, 1, !dbg !171
  store i64 %add, ptr %j, align 8, !dbg !171, !tbaa !20
  br label %while.cond28, !dbg !171

while.end30:                                      ; preds = %while.cond28
  %i42 = load i64, ptr %i, align 8, !dbg !172, !tbaa !20
  %add43 = add i64 %i42, 1, !dbg !172
  store i64 %add43, ptr %i, align 8, !dbg !172, !tbaa !20
  br label %while.cond, !dbg !172

while.cond46:                                     ; preds = %while.body47, %while.end
  %k49 = load i64, ptr %k, align 8, !dbg !167, !tbaa !20
  %call50 = call i64 @List.len(i64 %call45), !dbg !167
  %lt51 = icmp slt i64 %k49, %call50, !dbg !167
  %lt.i6452 = zext i1 %lt51 to i64, !dbg !167
  %cond53 = trunc i64 %lt.i6452 to i1, !dbg !167
  br i1 %cond53, label %while.body47, label %while.end48, !dbg !167

while.body47:                                     ; preds = %while.cond46
  %k54 = load i64, ptr %k, align 8, !dbg !173, !tbaa !20
  %idx55 = call i64 @List.__index(i64 %call45, i64 %k54), !dbg !173
  %call56 = call i64 @parse_interrupt_block(i64 %idx55), !dbg !173
  %irq = alloca i64, align 8, !dbg !173
  store i64 %call56, ptr %irq, align 8, !dbg !173
    #dbg_declare(ptr %irq, !143, !DIExpression(), !174)
  %p57 = load i64, ptr %p, align 8, !dbg !175, !tbaa !20
  %call58 = call i64 @svd_peripheral_add_interrupt(i64 %p57, i64 %call56), !dbg !175
  store i64 %call58, ptr %p, align 8, !dbg !175, !tbaa !20
  %k59 = load i64, ptr %k, align 8, !dbg !176, !tbaa !20
  %add60 = add i64 %k59, 1, !dbg !176
  store i64 %add60, ptr %k, align 8, !dbg !176, !tbaa !20
  br label %while.cond46, !dbg !176

while.end48:                                      ; preds = %while.cond46
  %p61 = load i64, ptr %p, align 8, !dbg !177, !tbaa !20
  ret i64 %p61, !dbg !177
}

declare i64 @List.__index(i64, i64)

declare i64 @svd_device_add_peripheral(i64, i64)

define internal i64 @find_first_tag_block(i64 %0, i64 %1) !dbg !178 {
entry:
  %xml = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %xml, align 8, !dbg !119
  %tag = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %tag, align 8, !dbg !119
  %xml1 = load i64, ptr %xml, align 8, !dbg !181, !tbaa !20
  %tag2 = load i64, ptr %tag, align 8, !dbg !181, !tbaa !20
  %call = call i64 @find_all_tag_blocks(i64 %xml1, i64 %tag2), !dbg !181
  %blocks = alloca i64, align 8, !dbg !181
  store i64 %call, ptr %blocks, align 8, !dbg !181
    #dbg_declare(ptr %blocks, !180, !DIExpression(), !182)
  %call3 = call i64 @List.len(i64 %call), !dbg !181
  %eq = icmp eq i64 %call3, 0, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call, i64 0), !dbg !184
  ret i64 %idx, !dbg !184
}

define internal i64 @strip_outer_tag(i64 %0, i64 %1) !dbg !185 {
entry:
  %block = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %block, align 8, !dbg !184
  %tag = alloca i64, align 8, !dbg !184
  store i64 %1, ptr %tag, align 8, !dbg !184
  %block1 = load i64, ptr %block, align 8, !dbg !189, !tbaa !20
  %call = call i64 @find_tag_end(i64 %block1, i64 0), !dbg !189
  %open_end = alloca i64, align 8, !dbg !189
  store i64 %call, ptr %open_end, align 8, !dbg !189
    #dbg_declare(ptr %open_end, !187, !DIExpression(), !190)
  %lt = icmp slt i64 %call, 0, !dbg !189
  %lt.i64 = zext i1 %lt to i64, !dbg !189
  %cond = trunc i64 %lt.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !191

else:                                             ; preds = %entry
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  %block2 = load i64, ptr %block, align 8, !dbg !192, !tbaa !20
  %tag3 = load i64, ptr %tag, align 8, !dbg !192, !tbaa !20
  %add = add i64 %call, 1, !dbg !192
  %call4 = call i64 @find_tag_start(i64 %block2, i64 %tag3, i64 %add, i64 1), !dbg !192
  %close = alloca i64, align 8, !dbg !192
  store i64 %call4, ptr %close, align 8, !dbg !192
    #dbg_declare(ptr %close, !188, !DIExpression(), !193)
  %lt5 = icmp slt i64 %call4, 0, !dbg !192
  %lt.i646 = zext i1 %lt5 to i64, !dbg !192
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !192
  br i1 %cond7, label %then8, label %else9, !dbg !192

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), !dbg !194

else9:                                            ; preds = %merge
  br label %merge10, !dbg !194

merge10:                                          ; preds = %else9
  %block11 = load i64, ptr %block, align 8, !dbg !195, !tbaa !20
  %add12 = add i64 %call, 1, !dbg !195
  %call13 = call i64 @slice(i64 %block11, i64 %add12, i64 %call4), !dbg !195
  ret i64 %call13, !dbg !195
}

define i64 @find_all_tags(i64 %0, i64 %1) !dbg !91 {
entry:
  %xml = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %xml, align 8, !dbg !63
  %tag = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %tag, align 8, !dbg !63
  %xml1 = load i64, ptr %xml, align 8, !dbg !196, !tbaa !20
  %tag2 = load i64, ptr %tag, align 8, !dbg !196, !tbaa !20
  %call = call i64 @find_all_tag_blocks(i64 %xml1, i64 %tag2), !dbg !196
  %blocks = alloca i64, align 8, !dbg !196
  store i64 %call, ptr %blocks, align 8, !dbg !196
    #dbg_declare(ptr %blocks, !93, !DIExpression(), !197)
  %out = alloca i64, align 8, !dbg !198
  %call3 = call i64 @List.new(), !dbg !198
  store i64 %call3, ptr %out, align 8, !dbg !198, !tbaa !20
    #dbg_declare(ptr %out, !94, !DIExpression(), !199)
  %i = alloca i64, align 8, !dbg !200
  store i64 0, ptr %i, align 8, !dbg !200, !tbaa !20
    #dbg_declare(ptr %i, !95, !DIExpression(), !201)
  br label %while.cond, !dbg !202

while.cond:                                       ; preds = %while.body, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !202, !tbaa !20
  %call5 = call i64 @List.len(i64 %call), !dbg !202
  %lt = icmp slt i64 %i4, %call5, !dbg !202
  %lt.i64 = zext i1 %lt to i64, !dbg !202
  %cond = trunc i64 %lt.i64 to i1, !dbg !202
  br i1 %cond, label %while.body, label %while.end, !dbg !202

while.body:                                       ; preds = %while.cond
  %out6 = load i64, ptr %out, align 8, !dbg !202, !tbaa !20
  %i7 = load i64, ptr %i, align 8, !dbg !202, !tbaa !20
  %idx = call i64 @List.__index(i64 %call, i64 %i7), !dbg !202
  %tag8 = load i64, ptr %tag, align 8, !dbg !202, !tbaa !20
  %call9 = call i64 @strip_outer_tag(i64 %idx, i64 %tag8), !dbg !202
  %call10 = call i64 @trim(i64 %call9), !dbg !202
  %call11 = call i64 @List.push(i64 %out6, i64 %call10), !dbg !202
  %i12 = load i64, ptr %i, align 8, !dbg !203, !tbaa !20
  %add = add i64 %i12, 1, !dbg !203
  store i64 %add, ptr %i, align 8, !dbg !203, !tbaa !20
  br label %while.cond, !dbg !203

while.end:                                        ; preds = %while.cond
  %out13 = load i64, ptr %out, align 8, !dbg !90, !tbaa !20
  ret i64 %out13, !dbg !90
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @parse_base_digits(i64 %0, i64 %1) !dbg !69 {
entry:
  %s = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %s, align 8, !dbg !204
  %base = alloca i64, align 8, !dbg !204
  store i64 %1, ptr %base, align 8, !dbg !204
  %value = alloca i64, align 8, !dbg !214
  store i64 0, ptr %value, align 8, !dbg !214, !tbaa !20
    #dbg_declare(ptr %value, !71, !DIExpression(), !215)
  %i = alloca i64, align 8, !dbg !216
  store i64 0, ptr %i, align 8, !dbg !216, !tbaa !20
    #dbg_declare(ptr %i, !72, !DIExpression(), !217)
  br label %while.cond, !dbg !218

while.cond:                                       ; preds = %merge20, %then, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !218, !tbaa !20
  %s2 = load i64, ptr %s, align 8, !dbg !218, !tbaa !20
  %call = call i64 @len(i64 %s2), !dbg !218
  %lt = icmp slt i64 %i1, %call, !dbg !218
  %lt.i64 = zext i1 %lt to i64, !dbg !218
  %cond = trunc i64 %lt.i64 to i1, !dbg !218
  br i1 %cond, label %while.body, label %while.end, !dbg !218

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !219, !tbaa !20
  %i4 = load i64, ptr %i, align 8, !dbg !219, !tbaa !20
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !219
  %ch = alloca i64, align 8, !dbg !219
  store i64 %chr, ptr %ch, align 8, !dbg !219
    #dbg_declare(ptr %ch, !73, !DIExpression(), !220)
  %call5 = call i64 @is_space(i64 %chr), !dbg !219
  %cond6 = trunc i64 %call5 to i1, !dbg !219
  br i1 %cond6, label %then, label %else, !dbg !219

while.end:                                        ; preds = %while.cond
  %value27 = load i64, ptr %value, align 8, !dbg !68, !tbaa !20
  ret i64 %value27, !dbg !68

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !221, !tbaa !20
  %add = add i64 %i7, 1, !dbg !221
  store i64 %add, ptr %i, align 8, !dbg !221, !tbaa !20
  br label %while.cond, !dbg !222

else:                                             ; preds = %while.body
  br label %merge, !dbg !222

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !222
  %call8 = call i64 @hex_digit_value(i64 %chr), !dbg !223
  %digit = alloca i64, align 8, !dbg !223
  store i64 %call8, ptr %digit, align 8, !dbg !223
    #dbg_declare(ptr %digit, !74, !DIExpression(), !224)
  %lt9 = icmp slt i64 %call8, 0, !dbg !223
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !223
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !223
  br i1 %cond11, label %then12, label %else13, !dbg !223

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !222

then12:                                           ; preds = %merge
  %value15 = load i64, ptr %value, align 8, !dbg !225, !tbaa !20
  ret i64 %value15, !dbg !225

else13:                                           ; preds = %merge
  br label %merge14, !dbg !225

merge14:                                          ; preds = %else13
  %base16 = load i64, ptr %base, align 8, !dbg !225, !tbaa !20
  %ge = icmp sge i64 %call8, %base16, !dbg !225
  %ge.i64 = zext i1 %ge to i64, !dbg !225
  %cond17 = trunc i64 %ge.i64 to i1, !dbg !225
  br i1 %cond17, label %then18, label %else19, !dbg !225

then18:                                           ; preds = %merge14
  %value21 = load i64, ptr %value, align 8, !dbg !226, !tbaa !20
  ret i64 %value21, !dbg !226

else19:                                           ; preds = %merge14
  br label %merge20, !dbg !226

merge20:                                          ; preds = %else19
  %value22 = load i64, ptr %value, align 8, !dbg !227, !tbaa !20
  %base23 = load i64, ptr %base, align 8, !dbg !227, !tbaa !20
  %mul = mul i64 %value22, %base23, !dbg !227
  %add24 = add i64 %mul, %call8, !dbg !227
  store i64 %add24, ptr %value, align 8, !dbg !227, !tbaa !20
  %i25 = load i64, ptr %i, align 8, !dbg !228, !tbaa !20
  %add26 = add i64 %i25, 1, !dbg !228
  store i64 %add26, ptr %i, align 8, !dbg !228, !tbaa !20
  br label %while.cond, !dbg !228
}

declare i64 @slice(i64, i64, i64)

declare i64 @svd_peripheral_new(i64, i64, i64, i64)

define internal i64 @find_attr_value(i64 %0, i64 %1, i64 %2) !dbg !205 {
entry:
  %block = alloca i64, align 8, !dbg !229
  store i64 %0, ptr %block, align 8, !dbg !229
  %tag = alloca i64, align 8, !dbg !229
  store i64 %1, ptr %tag, align 8, !dbg !229
  %attr = alloca i64, align 8, !dbg !229
  store i64 %2, ptr %attr, align 8, !dbg !229
  %block1 = load i64, ptr %block, align 8, !dbg !233, !tbaa !20
  %tag2 = load i64, ptr %tag, align 8, !dbg !233, !tbaa !20
  %call = call i64 @find_tag_start(i64 %block1, i64 %tag2, i64 0, i64 0), !dbg !233
  %open = alloca i64, align 8, !dbg !233
  store i64 %call, ptr %open, align 8, !dbg !233
    #dbg_declare(ptr %open, !207, !DIExpression(), !234)
  %lt = icmp slt i64 %call, 0, !dbg !233
  %lt.i64 = zext i1 %lt to i64, !dbg !233
  %cond = trunc i64 %lt.i64 to i1, !dbg !233
  br i1 %cond, label %then, label %else, !dbg !233

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !235

else:                                             ; preds = %entry
  br label %merge, !dbg !235

merge:                                            ; preds = %else
  %block3 = load i64, ptr %block, align 8, !dbg !236, !tbaa !20
  %call4 = call i64 @find_tag_end(i64 %block3, i64 %call), !dbg !236
  %end = alloca i64, align 8, !dbg !236
  store i64 %call4, ptr %end, align 8, !dbg !236
    #dbg_declare(ptr %end, !208, !DIExpression(), !237)
  %lt5 = icmp slt i64 %call4, 0, !dbg !236
  %lt.i646 = zext i1 %lt5 to i64, !dbg !236
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !236
  br i1 %cond7, label %then8, label %else9, !dbg !236

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !238

else9:                                            ; preds = %merge
  br label %merge10, !dbg !238

merge10:                                          ; preds = %else9
  %block11 = load i64, ptr %block, align 8, !dbg !239, !tbaa !20
  %add = add i64 %call4, 1, !dbg !239
  %call12 = call i64 @slice(i64 %block11, i64 %call, i64 %add), !dbg !239
  %head = alloca i64, align 8, !dbg !239
  store i64 %call12, ptr %head, align 8, !dbg !239
    #dbg_declare(ptr %head, !209, !DIExpression(), !240)
  %attr13 = load i64, ptr %attr, align 8, !dbg !241, !tbaa !20
  %call14 = call i64 @cat3(i64 %attr13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !241
  %needle = alloca i64, align 8, !dbg !241
  store i64 %call14, ptr %needle, align 8, !dbg !241
    #dbg_declare(ptr %needle, !210, !DIExpression(), !242)
  %call15 = call i64 @index_of(i64 %call12, i64 %call14, i64 0), !dbg !243
  %pos = alloca i64, align 8, !dbg !243
  store i64 %call15, ptr %pos, align 8, !dbg !243
    #dbg_declare(ptr %pos, !211, !DIExpression(), !244)
  %lt16 = icmp slt i64 %call15, 0, !dbg !243
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !243
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !243
  br i1 %cond18, label %then19, label %else20, !dbg !243

then19:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !245

else20:                                           ; preds = %merge10
  br label %merge21, !dbg !245

merge21:                                          ; preds = %else20
  %call22 = call i64 @len(i64 %call14), !dbg !246
  %add23 = add i64 %call15, %call22, !dbg !246
  %value_start = alloca i64, align 8, !dbg !246
  store i64 %add23, ptr %value_start, align 8, !dbg !246
    #dbg_declare(ptr %value_start, !212, !DIExpression(), !247)
  %call24 = call i64 @index_of(i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 %add23), !dbg !248
  %value_end = alloca i64, align 8, !dbg !248
  store i64 %call24, ptr %value_end, align 8, !dbg !248
    #dbg_declare(ptr %value_end, !213, !DIExpression(), !249)
  %lt25 = icmp slt i64 %call24, 0, !dbg !248
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !248
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !248
  br i1 %cond27, label %then28, label %else29, !dbg !248

then28:                                           ; preds = %merge21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), !dbg !250

else29:                                           ; preds = %merge21
  br label %merge30, !dbg !250

merge30:                                          ; preds = %else29
  %call31 = call i64 @slice(i64 %call12, i64 %add23, i64 %call24), !dbg !204
  ret i64 %call31, !dbg !204
}

define internal i64 @parse_register_block(i64 %0) !dbg !251 {
entry:
  %block = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %block, align 8, !dbg !177
  %size = alloca i64, align 8, !dbg !255
  %block1 = load i64, ptr %block, align 8, !dbg !255, !tbaa !20
  %call = call i64 @find_tag_content(i64 %block1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !255
  %call2 = call i64 @trim(i64 %call), !dbg !255
  %call3 = call i64 @parse_hex_or_dec(i64 %call2), !dbg !255
  store i64 %call3, ptr %size, align 8, !dbg !255, !tbaa !20
    #dbg_declare(ptr %size, !253, !DIExpression(), !256)
  %size4 = load i64, ptr %size, align 8, !dbg !255, !tbaa !20
  %eq = icmp eq i64 %size4, 0, !dbg !255
  %eq.i64 = zext i1 %eq to i64, !dbg !255
  %cond = trunc i64 %eq.i64 to i1, !dbg !255
  br i1 %cond, label %then, label %else, !dbg !255

then:                                             ; preds = %entry
  store i64 32, ptr %size, align 8, !dbg !257, !tbaa !20
  br label %merge, !dbg !257

else:                                             ; preds = %entry
  br label %merge, !dbg !257

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 32, %then ], [ 0, %else ], !dbg !257
  %block5 = load i64, ptr %block, align 8, !dbg !258, !tbaa !20
  %call6 = call i64 @find_tag_content(i64 %block5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !258
  %call7 = call i64 @find_all_tag_blocks(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !258
  %call8 = call i64 @List.len(i64 %call7), !dbg !258
  %field_count = alloca i64, align 8, !dbg !258
  store i64 %call8, ptr %field_count, align 8, !dbg !258
    #dbg_declare(ptr %field_count, !254, !DIExpression(), !259)
  %block9 = load i64, ptr %block, align 8, !dbg !260, !tbaa !20
  %call10 = call i64 @find_tag_content(i64 %block9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !260
  %call11 = call i64 @trim(i64 %call10), !dbg !260
  %block12 = load i64, ptr %block, align 8, !dbg !260, !tbaa !20
  %call13 = call i64 @find_tag_content(i64 %block12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !260
  %call14 = call i64 @trim(i64 %call13), !dbg !260
  %call15 = call i64 @parse_hex_or_dec(i64 %call14), !dbg !260
  %size16 = load i64, ptr %size, align 8, !dbg !260, !tbaa !20
  %block17 = load i64, ptr %block, align 8, !dbg !260, !tbaa !20
  %call18 = call i64 @find_tag_content(i64 %block17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !260
  %call19 = call i64 @trim(i64 %call18), !dbg !260
  %call20 = call i64 @parse_access(i64 %call19), !dbg !260
  %block21 = load i64, ptr %block, align 8, !dbg !260, !tbaa !20
  %call22 = call i64 @find_tag_content(i64 %block21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !260
  %call23 = call i64 @trim(i64 %call22), !dbg !260
  %call24 = call i64 @parse_hex_or_dec(i64 %call23), !dbg !260
  %block25 = load i64, ptr %block, align 8, !dbg !260, !tbaa !20
  %call26 = call i64 @find_tag_content(i64 %block25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !260
  %call27 = call i64 @trim(i64 %call26), !dbg !260
  %call28 = call i64 @parse_modified_write(i64 %call27), !dbg !260
  %block29 = load i64, ptr %block, align 8, !dbg !260, !tbaa !20
  %call30 = call i64 @find_tag_content(i64 %block29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !260
  %call31 = call i64 @trim(i64 %call30), !dbg !260
  %call32 = call i64 @parse_read_action(i64 %call31), !dbg !260
  %block33 = load i64, ptr %block, align 8, !dbg !260, !tbaa !20
  %call34 = call i64 @find_tag_content(i64 %block33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !260
  %call35 = call i64 @trim(i64 %call34), !dbg !260
  %call36 = call i64 @svd_register_new(i64 %call11, i64 %call15, i64 %size16, i64 %call20, i64 %call24, i64 %call28, i64 %call32, i64 %call35), !dbg !260
  %call37 = call i64 @svd_register_with_field_count(i64 %call36, i64 %call8), !dbg !260
  ret i64 %call37, !dbg !260
}

declare i64 @svd_peripheral_register_count(i64)

declare i64 @svd_peripheral_add_register(i64, i64)

define internal i64 @parse_field_block(i64 %0) !dbg !261 {
entry:
  %block = alloca i64, align 8, !dbg !260
  store i64 %0, ptr %block, align 8, !dbg !260
  %bit_offset = alloca i64, align 8, !dbg !268
  %block1 = load i64, ptr %block, align 8, !dbg !268, !tbaa !20
  %call = call i64 @find_tag_content(i64 %block1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !268
  %call2 = call i64 @trim(i64 %call), !dbg !268
  %call3 = call i64 @parse_hex_or_dec(i64 %call2), !dbg !268
  store i64 %call3, ptr %bit_offset, align 8, !dbg !268, !tbaa !20
    #dbg_declare(ptr %bit_offset, !263, !DIExpression(), !269)
  %bit_width = alloca i64, align 8, !dbg !270
  %block4 = load i64, ptr %block, align 8, !dbg !270, !tbaa !20
  %call5 = call i64 @find_tag_content(i64 %block4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !270
  %call6 = call i64 @trim(i64 %call5), !dbg !270
  %call7 = call i64 @parse_hex_or_dec(i64 %call6), !dbg !270
  store i64 %call7, ptr %bit_width, align 8, !dbg !270, !tbaa !20
    #dbg_declare(ptr %bit_width, !264, !DIExpression(), !271)
  %bit_width8 = load i64, ptr %bit_width, align 8, !dbg !270, !tbaa !20
  %eq = icmp eq i64 %bit_width8, 0, !dbg !270
  %eq.i64 = zext i1 %eq to i64, !dbg !270
  %cond = trunc i64 %eq.i64 to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

then:                                             ; preds = %entry
  %block9 = load i64, ptr %block, align 8, !dbg !272, !tbaa !20
  %call10 = call i64 @find_tag_content(i64 %block9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !272
  %call11 = call i64 @trim(i64 %call10), !dbg !272
  %lsb_text = alloca i64, align 8, !dbg !272
  store i64 %call11, ptr %lsb_text, align 8, !dbg !272
    #dbg_declare(ptr %lsb_text, !265, !DIExpression(), !273)
  %block12 = load i64, ptr %block, align 8, !dbg !274, !tbaa !20
  %call13 = call i64 @find_tag_content(i64 %block12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !274
  %call14 = call i64 @trim(i64 %call13), !dbg !274
  %msb_text = alloca i64, align 8, !dbg !274
  store i64 %call14, ptr %msb_text, align 8, !dbg !274
    #dbg_declare(ptr %msb_text, !266, !DIExpression(), !275)
  %streq = call i64 @str_eq(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !274
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !274
  %strne = zext i1 %strne.cmp to i64, !dbg !274
  %cond15 = trunc i64 %strne to i1, !dbg !274
  br i1 %cond15, label %then16, label %else17, !dbg !274

else:                                             ; preds = %entry
  br label %merge, !dbg !276

merge:                                            ; preds = %else, %merge18
  %ifval30 = phi i64 [ %ifval29, %merge18 ], [ 0, %else ], !dbg !276
  %bit_width31 = load i64, ptr %bit_width, align 8, !dbg !276, !tbaa !20
  %eq32 = icmp eq i64 %bit_width31, 0, !dbg !276
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !276
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !276
  br i1 %cond34, label %then35, label %else36, !dbg !276

then16:                                           ; preds = %then
  %streq19 = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !274
  %strne.cmp20 = icmp eq i64 %streq19, 0, !dbg !274
  %strne21 = zext i1 %strne.cmp20 to i64, !dbg !274
  %cond22 = trunc i64 %strne21 to i1, !dbg !274
  br i1 %cond22, label %then23, label %else24, !dbg !274

else17:                                           ; preds = %then
  br label %merge18, !dbg !276

merge18:                                          ; preds = %else17, %merge25
  %ifval29 = phi i64 [ %ifval, %merge25 ], [ 0, %else17 ], !dbg !276
  br label %merge, !dbg !276

then23:                                           ; preds = %then16
  %call26 = call i64 @parse_hex_or_dec(i64 %call11), !dbg !277
  store i64 %call26, ptr %bit_offset, align 8, !dbg !277, !tbaa !20
  %call27 = call i64 @parse_hex_or_dec(i64 %call14), !dbg !276
  %bit_offset28 = load i64, ptr %bit_offset, align 8, !dbg !276, !tbaa !20
  %sub = sub i64 %call27, %bit_offset28, !dbg !276
  %add = add i64 %sub, 1, !dbg !276
  store i64 %add, ptr %bit_width, align 8, !dbg !276, !tbaa !20
  br label %merge25, !dbg !276

else24:                                           ; preds = %then16
  br label %merge25, !dbg !276

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %add, %then23 ], [ 0, %else24 ], !dbg !276
  br label %merge18, !dbg !276

then35:                                           ; preds = %merge
  store i64 1, ptr %bit_width, align 8, !dbg !278, !tbaa !20
  br label %merge37, !dbg !278

else36:                                           ; preds = %merge
  br label %merge37, !dbg !278

merge37:                                          ; preds = %else36, %then35
  %ifval38 = phi i64 [ 1, %then35 ], [ 0, %else36 ], !dbg !278
  %block39 = load i64, ptr %block, align 8, !dbg !279, !tbaa !20
  %call40 = call i64 @find_tag_content(i64 %block39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !279
  %call41 = call i64 @find_all_tag_blocks(i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !279
  %call42 = call i64 @List.len(i64 %call41), !dbg !279
  %enum_count = alloca i64, align 8, !dbg !279
  store i64 %call42, ptr %enum_count, align 8, !dbg !279
    #dbg_declare(ptr %enum_count, !267, !DIExpression(), !280)
  %block43 = load i64, ptr %block, align 8, !dbg !281, !tbaa !20
  %call44 = call i64 @find_tag_content(i64 %block43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !281
  %call45 = call i64 @trim(i64 %call44), !dbg !281
  %bit_offset46 = load i64, ptr %bit_offset, align 8, !dbg !281, !tbaa !20
  %bit_width47 = load i64, ptr %bit_width, align 8, !dbg !281, !tbaa !20
  %block48 = load i64, ptr %block, align 8, !dbg !281, !tbaa !20
  %call49 = call i64 @find_tag_content(i64 %block48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !281
  %call50 = call i64 @trim(i64 %call49), !dbg !281
  %call51 = call i64 @parse_access(i64 %call50), !dbg !281
  %block52 = load i64, ptr %block, align 8, !dbg !281, !tbaa !20
  %call53 = call i64 @find_tag_content(i64 %block52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !281
  %call54 = call i64 @trim(i64 %call53), !dbg !281
  %call55 = call i64 @svd_field_new(i64 %call45, i64 %bit_offset46, i64 %bit_width47, i64 %call51, i64 %call54), !dbg !281
  %call56 = call i64 @svd_field_with_enum_count(i64 %call55, i64 %call42), !dbg !281
  ret i64 %call56, !dbg !281
}

declare i64 @svd_peripheral_add_field(i64, i64, i64)

define internal i64 @parse_interrupt_block(i64 %0) !dbg !282 {
entry:
  %block = alloca i64, align 8, !dbg !281
  store i64 %0, ptr %block, align 8, !dbg !281
  %block1 = load i64, ptr %block, align 8, !dbg !283, !tbaa !20
  %call = call i64 @find_tag_content(i64 %block1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !283
  %call2 = call i64 @trim(i64 %call), !dbg !283
  %block3 = load i64, ptr %block, align 8, !dbg !283, !tbaa !20
  %call4 = call i64 @find_tag_content(i64 %block3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !283
  %call5 = call i64 @trim(i64 %call4), !dbg !283
  %call6 = call i64 @parse_hex_or_dec(i64 %call5), !dbg !283
  %block7 = load i64, ptr %block, align 8, !dbg !283, !tbaa !20
  %call8 = call i64 @find_tag_content(i64 %block7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !283
  %call9 = call i64 @trim(i64 %call8), !dbg !283
  %call10 = call i64 @svd_interrupt_new(i64 %call2, i64 %call6, i64 %call9), !dbg !283
  ret i64 %call10, !dbg !283
}

declare i64 @svd_peripheral_add_interrupt(i64, i64)

declare i64 @svd_register_with_field_count(i64, i64)

declare i64 @svd_register_new(i64, i64, i64, i64, i64, i64, i64, i64)

define internal i64 @parse_access(i64 %0) !dbg !284 {
entry:
  %text = alloca i64, align 8, !dbg !283
  store i64 %0, ptr %text, align 8, !dbg !283
  %text1 = load i64, ptr %text, align 8, !dbg !283, !tbaa !20
  %streq = call i64 @str_eq(i64 %text1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !283
  %cond = trunc i64 %streq to i1, !dbg !283
  br i1 %cond, label %then, label %else, !dbg !283

then:                                             ; preds = %entry
  ret i64 0, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %text2 = load i64, ptr %text, align 8, !dbg !285, !tbaa !20
  %streq3 = call i64 @str_eq(i64 %text2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !285
  %cond4 = trunc i64 %streq3 to i1, !dbg !285
  br i1 %cond4, label %then5, label %else6, !dbg !285

then5:                                            ; preds = %merge
  ret i64 1, !dbg !286

else6:                                            ; preds = %merge
  br label %merge7, !dbg !286

merge7:                                           ; preds = %else6
  ret i64 2, !dbg !287
}

define internal i64 @parse_modified_write(i64 %0) !dbg !288 {
entry:
  %text = alloca i64, align 8, !dbg !287
  store i64 %0, ptr %text, align 8, !dbg !287
  %text1 = load i64, ptr %text, align 8, !dbg !287, !tbaa !20
  %streq = call i64 @str_eq(i64 %text1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !287
  %cond = trunc i64 %streq to i1, !dbg !287
  br i1 %cond, label %then, label %else, !dbg !287

then:                                             ; preds = %entry
  ret i64 1, !dbg !289

else:                                             ; preds = %entry
  br label %merge, !dbg !289

merge:                                            ; preds = %else
  %text2 = load i64, ptr %text, align 8, !dbg !289, !tbaa !20
  %streq3 = call i64 @str_eq(i64 %text2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !289
  %cond4 = trunc i64 %streq3 to i1, !dbg !289
  br i1 %cond4, label %then5, label %else6, !dbg !289

then5:                                            ; preds = %merge
  ret i64 2, !dbg !290

else6:                                            ; preds = %merge
  br label %merge7, !dbg !290

merge7:                                           ; preds = %else6
  %text8 = load i64, ptr %text, align 8, !dbg !290, !tbaa !20
  %streq9 = call i64 @str_eq(i64 %text8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !290
  %cond10 = trunc i64 %streq9 to i1, !dbg !290
  br i1 %cond10, label %then11, label %else12, !dbg !290

then11:                                           ; preds = %merge7
  ret i64 3, !dbg !291

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !291

merge13:                                          ; preds = %else12
  %text14 = load i64, ptr %text, align 8, !dbg !291, !tbaa !20
  %streq15 = call i64 @str_eq(i64 %text14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !291
  %cond16 = trunc i64 %streq15 to i1, !dbg !291
  br i1 %cond16, label %then17, label %else18, !dbg !291

then17:                                           ; preds = %merge13
  ret i64 4, !dbg !292

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !292

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !293
}

define internal i64 @parse_read_action(i64 %0) !dbg !111 {
entry:
  %text = alloca i64, align 8, !dbg !293
  store i64 %0, ptr %text, align 8, !dbg !293
  %text1 = load i64, ptr %text, align 8, !dbg !293, !tbaa !20
  %streq = call i64 @str_eq(i64 %text1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !293
  %cond = trunc i64 %streq to i1, !dbg !293
  br i1 %cond, label %then, label %else, !dbg !293

then:                                             ; preds = %entry
  ret i64 1, !dbg !294

else:                                             ; preds = %entry
  br label %merge, !dbg !294

merge:                                            ; preds = %else
  %text2 = load i64, ptr %text, align 8, !dbg !294, !tbaa !20
  %streq3 = call i64 @str_eq(i64 %text2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !294
  %cond4 = trunc i64 %streq3 to i1, !dbg !294
  br i1 %cond4, label %then5, label %else6, !dbg !294

then5:                                            ; preds = %merge
  ret i64 2, !dbg !295

else6:                                            ; preds = %merge
  br label %merge7, !dbg !295

merge7:                                           ; preds = %else6
  %text8 = load i64, ptr %text, align 8, !dbg !295, !tbaa !20
  %streq9 = call i64 @str_eq(i64 %text8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !295
  %cond10 = trunc i64 %streq9 to i1, !dbg !295
  br i1 %cond10, label %then11, label %else12, !dbg !295

then11:                                           ; preds = %merge7
  ret i64 3, !dbg !296

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !296

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !110
}

declare i64 @svd_field_with_enum_count(i64, i64)

declare i64 @svd_field_new(i64, i64, i64, i64, i64)

declare i64 @svd_interrupt_new(i64, i64, i64)

define internal i64 @find_tag_start(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !297 {
entry:
  %xml = alloca i64, align 8, !dbg !195
  store i64 %0, ptr %xml, align 8, !dbg !195
  %tag = alloca i64, align 8, !dbg !195
  store i64 %1, ptr %tag, align 8, !dbg !195
  %from = alloca i64, align 8, !dbg !195
  store i64 %2, ptr %from, align 8, !dbg !195
  %closing = alloca i64, align 8, !dbg !195
  store i64 %3, ptr %closing, align 8, !dbg !195
  %i = alloca i64, align 8, !dbg !303
  %from1 = load i64, ptr %from, align 8, !dbg !303, !tbaa !20
  store i64 %from1, ptr %i, align 8, !dbg !303, !tbaa !20
    #dbg_declare(ptr %i, !299, !DIExpression(), !304)
  %tag2 = load i64, ptr %tag, align 8, !dbg !305, !tbaa !20
  %call = call i64 @len(i64 %tag2), !dbg !305
  %tag_len = alloca i64, align 8, !dbg !305
  store i64 %call, ptr %tag_len, align 8, !dbg !305
    #dbg_declare(ptr %tag_len, !300, !DIExpression(), !306)
  br label %while.cond, !dbg !307

while.cond:                                       ; preds = %merge, %then26, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !307, !tbaa !20
  %xml4 = load i64, ptr %xml, align 8, !dbg !307, !tbaa !20
  %call5 = call i64 @len(i64 %xml4), !dbg !307
  %lt = icmp slt i64 %i3, %call5, !dbg !307
  %lt.i64 = zext i1 %lt to i64, !dbg !307
  %cond = trunc i64 %lt.i64 to i1, !dbg !307
  br i1 %cond, label %while.body, label %while.end, !dbg !307

while.body:                                       ; preds = %while.cond
  %xml6 = load i64, ptr %xml, align 8, !dbg !307, !tbaa !20
  %i7 = load i64, ptr %i, align 8, !dbg !307, !tbaa !20
  %chr = call i64 @byte_at(i64 %xml6, i64 %i7), !dbg !307
  %eq = icmp eq i64 %chr, 60, !dbg !307
  %eq.i64 = zext i1 %eq to i64, !dbg !307
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !307
  br i1 %cond8, label %then, label %else, !dbg !307

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !308

then:                                             ; preds = %while.body
  %start = alloca i64, align 8, !dbg !309
  %i9 = load i64, ptr %i, align 8, !dbg !309, !tbaa !20
  %add = add i64 %i9, 1, !dbg !309
  store i64 %add, ptr %start, align 8, !dbg !309, !tbaa !20
    #dbg_declare(ptr %start, !301, !DIExpression(), !310)
  %closing10 = load i64, ptr %closing, align 8, !dbg !309, !tbaa !20
  %cond11 = trunc i64 %closing10 to i1, !dbg !309
  br i1 %cond11, label %then12, label %else13, !dbg !309

else:                                             ; preds = %while.body
  br label %merge, !dbg !311

merge:                                            ; preds = %else, %merge41
  %ifval52 = phi i64 [ %ifval51, %merge41 ], [ 0, %else ], !dbg !311
  %i53 = load i64, ptr %i, align 8, !dbg !312, !tbaa !20
  %add54 = add i64 %i53, 1, !dbg !312
  store i64 %add54, ptr %i, align 8, !dbg !312, !tbaa !20
  br label %while.cond, !dbg !312

then12:                                           ; preds = %then
  %start15 = load i64, ptr %start, align 8, !dbg !309, !tbaa !20
  %xml16 = load i64, ptr %xml, align 8, !dbg !309, !tbaa !20
  %call17 = call i64 @len(i64 %xml16), !dbg !309
  %ge = icmp sge i64 %start15, %call17, !dbg !309
  %ge.i64 = zext i1 %ge to i64, !dbg !309
  %cond18 = trunc i64 %ge.i64 to i1, !dbg !309
  br i1 %cond18, label %then19, label %else20, !dbg !309

else13:                                           ; preds = %then
  br label %merge14, !dbg !313

merge14:                                          ; preds = %else13, %merge28
  %ifval33 = phi i64 [ %add32, %merge28 ], [ 0, %else13 ], !dbg !313
  %xml34 = load i64, ptr %xml, align 8, !dbg !313, !tbaa !20
  %start35 = load i64, ptr %start, align 8, !dbg !313, !tbaa !20
  %tag36 = load i64, ptr %tag, align 8, !dbg !313, !tbaa !20
  %call37 = call i64 @match_at(i64 %xml34, i64 %start35, i64 %tag36), !dbg !313
  %cond38 = trunc i64 %call37 to i1, !dbg !313
  br i1 %cond38, label %then39, label %else40, !dbg !313

then19:                                           ; preds = %then12
  ret i64 -1, !dbg !314

else20:                                           ; preds = %then12
  br label %merge21, !dbg !314

merge21:                                          ; preds = %else20
  %xml22 = load i64, ptr %xml, align 8, !dbg !314, !tbaa !20
  %start23 = load i64, ptr %start, align 8, !dbg !314, !tbaa !20
  %chr24 = call i64 @byte_at(i64 %xml22, i64 %start23), !dbg !314
  %ne = icmp ne i64 %chr24, 47, !dbg !314
  %ne.i64 = zext i1 %ne to i64, !dbg !314
  %cond25 = trunc i64 %ne.i64 to i1, !dbg !314
  br i1 %cond25, label %then26, label %else27, !dbg !314

then26:                                           ; preds = %merge21
  %i29 = load i64, ptr %i, align 8, !dbg !315, !tbaa !20
  %add30 = add i64 %i29, 1, !dbg !315
  store i64 %add30, ptr %i, align 8, !dbg !315, !tbaa !20
  br label %while.cond, !dbg !316

else27:                                           ; preds = %merge21
  br label %merge28, !dbg !316

merge28:                                          ; preds = %else27, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else27 ], !dbg !316
  %start31 = load i64, ptr %start, align 8, !dbg !313, !tbaa !20
  %add32 = add i64 %start31, 1, !dbg !313
  store i64 %add32, ptr %start, align 8, !dbg !313, !tbaa !20
  br label %merge14, !dbg !313

post.cont:                                        ; No predecessors!
  br label %merge28, !dbg !316

then39:                                           ; preds = %merge14
  %start42 = load i64, ptr %start, align 8, !dbg !317, !tbaa !20
  %add43 = add i64 %start42, %call, !dbg !317
  %boundary = alloca i64, align 8, !dbg !317
  store i64 %add43, ptr %boundary, align 8, !dbg !317
    #dbg_declare(ptr %boundary, !302, !DIExpression(), !318)
  %xml44 = load i64, ptr %xml, align 8, !dbg !317, !tbaa !20
  %call45 = call i64 @is_tag_boundary(i64 %xml44, i64 %add43), !dbg !317
  %cond46 = trunc i64 %call45 to i1, !dbg !317
  br i1 %cond46, label %then47, label %else48, !dbg !317

else40:                                           ; preds = %merge14
  br label %merge41, !dbg !311

merge41:                                          ; preds = %else40, %merge49
  %ifval51 = phi i64 [ 0, %merge49 ], [ 0, %else40 ], !dbg !311
  br label %merge, !dbg !311

then47:                                           ; preds = %then39
  %i50 = load i64, ptr %i, align 8, !dbg !311, !tbaa !20
  ret i64 %i50, !dbg !311

else48:                                           ; preds = %then39
  br label %merge49, !dbg !311

merge49:                                          ; preds = %else48
  br label %merge41, !dbg !311
}

define internal i64 @find_tag_end(i64 %0, i64 %1) !dbg !230 {
entry:
  %xml = alloca i64, align 8, !dbg !308
  store i64 %0, ptr %xml, align 8, !dbg !308
  %from = alloca i64, align 8, !dbg !308
  store i64 %1, ptr %from, align 8, !dbg !308
  %i = alloca i64, align 8, !dbg !319
  %from1 = load i64, ptr %from, align 8, !dbg !319, !tbaa !20
  store i64 %from1, ptr %i, align 8, !dbg !319, !tbaa !20
    #dbg_declare(ptr %i, !232, !DIExpression(), !320)
  br label %while.cond, !dbg !321

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !321, !tbaa !20
  %xml3 = load i64, ptr %xml, align 8, !dbg !321, !tbaa !20
  %call = call i64 @len(i64 %xml3), !dbg !321
  %lt = icmp slt i64 %i2, %call, !dbg !321
  %lt.i64 = zext i1 %lt to i64, !dbg !321
  %cond = trunc i64 %lt.i64 to i1, !dbg !321
  br i1 %cond, label %while.body, label %while.end, !dbg !321

while.body:                                       ; preds = %while.cond
  %xml4 = load i64, ptr %xml, align 8, !dbg !321, !tbaa !20
  %i5 = load i64, ptr %i, align 8, !dbg !321, !tbaa !20
  %chr = call i64 @byte_at(i64 %xml4, i64 %i5), !dbg !321
  %eq = icmp eq i64 %chr, 62, !dbg !321
  %eq.i64 = zext i1 %eq to i64, !dbg !321
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !321
  br i1 %cond6, label %then, label %else, !dbg !321

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !229

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !322, !tbaa !20
  ret i64 %i7, !dbg !322

else:                                             ; preds = %while.body
  br label %merge, !dbg !322

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !323, !tbaa !20
  %add = add i64 %i8, 1, !dbg !323
  store i64 %add, ptr %i, align 8, !dbg !323, !tbaa !20
  br label %while.cond, !dbg !323
}

define internal i64 @match_at(i64 %0, i64 %1, i64 %2) !dbg !324 {
entry:
  %s = alloca i64, align 8, !dbg !327
  store i64 %0, ptr %s, align 8, !dbg !327
  %pos = alloca i64, align 8, !dbg !327
  store i64 %1, ptr %pos, align 8, !dbg !327
  %pat = alloca i64, align 8, !dbg !327
  store i64 %2, ptr %pat, align 8, !dbg !327
  %pos1 = load i64, ptr %pos, align 8, !dbg !327, !tbaa !20
  %pat2 = load i64, ptr %pat, align 8, !dbg !327, !tbaa !20
  %call = call i64 @len(i64 %pat2), !dbg !327
  %add = add i64 %pos1, %call, !dbg !327
  %s3 = load i64, ptr %s, align 8, !dbg !327, !tbaa !20
  %call4 = call i64 @len(i64 %s3), !dbg !327
  %gt = icmp sgt i64 %add, %call4, !dbg !327
  %gt.i64 = zext i1 %gt to i64, !dbg !327
  %cond = trunc i64 %gt.i64 to i1, !dbg !327
  br i1 %cond, label %then, label %else, !dbg !327

then:                                             ; preds = %entry
  ret i64 0, !dbg !332

else:                                             ; preds = %entry
  br label %merge, !dbg !332

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !333
  store i64 0, ptr %i, align 8, !dbg !333, !tbaa !20
    #dbg_declare(ptr %i, !326, !DIExpression(), !334)
  br label %while.cond, !dbg !335

while.cond:                                       ; preds = %merge19, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !335, !tbaa !20
  %pat6 = load i64, ptr %pat, align 8, !dbg !335, !tbaa !20
  %call7 = call i64 @len(i64 %pat6), !dbg !335
  %lt = icmp slt i64 %i5, %call7, !dbg !335
  %lt.i64 = zext i1 %lt to i64, !dbg !335
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !335
  br i1 %cond8, label %while.body, label %while.end, !dbg !335

while.body:                                       ; preds = %while.cond
  %s9 = load i64, ptr %s, align 8, !dbg !335, !tbaa !20
  %pos10 = load i64, ptr %pos, align 8, !dbg !335, !tbaa !20
  %i11 = load i64, ptr %i, align 8, !dbg !335, !tbaa !20
  %add12 = add i64 %pos10, %i11, !dbg !335
  %chr = call i64 @byte_at(i64 %s9, i64 %add12), !dbg !335
  %pat13 = load i64, ptr %pat, align 8, !dbg !335, !tbaa !20
  %i14 = load i64, ptr %i, align 8, !dbg !335, !tbaa !20
  %chr15 = call i64 @byte_at(i64 %pat13, i64 %i14), !dbg !335
  %ne = icmp ne i64 %chr, %chr15, !dbg !335
  %ne.i64 = zext i1 %ne to i64, !dbg !335
  %cond16 = trunc i64 %ne.i64 to i1, !dbg !335
  br i1 %cond16, label %then17, label %else18, !dbg !335

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !336

then17:                                           ; preds = %while.body
  ret i64 0, !dbg !337

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !337

merge19:                                          ; preds = %else18
  %i20 = load i64, ptr %i, align 8, !dbg !338, !tbaa !20
  %add21 = add i64 %i20, 1, !dbg !338
  store i64 %add21, ptr %i, align 8, !dbg !338, !tbaa !20
  br label %while.cond, !dbg !338
}

define internal i64 @is_tag_boundary(i64 %0, i64 %1) !dbg !339 {
entry:
  %s = alloca i64, align 8, !dbg !336
  store i64 %0, ptr %s, align 8, !dbg !336
  %pos = alloca i64, align 8, !dbg !336
  store i64 %1, ptr %pos, align 8, !dbg !336
  %pos1 = load i64, ptr %pos, align 8, !dbg !336, !tbaa !20
  %s2 = load i64, ptr %s, align 8, !dbg !336, !tbaa !20
  %call = call i64 @len(i64 %s2), !dbg !336
  %ge = icmp sge i64 %pos1, %call, !dbg !336
  %ge.i64 = zext i1 %ge to i64, !dbg !336
  %cond = trunc i64 %ge.i64 to i1, !dbg !336
  br i1 %cond, label %then, label %else, !dbg !336

then:                                             ; preds = %entry
  ret i64 0, !dbg !342

else:                                             ; preds = %entry
  br label %merge, !dbg !342

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 8, !dbg !343, !tbaa !20
  %pos4 = load i64, ptr %pos, align 8, !dbg !343, !tbaa !20
  %chr = call i64 @byte_at(i64 %s3, i64 %pos4), !dbg !343
  %ch = alloca i64, align 8, !dbg !343
  store i64 %chr, ptr %ch, align 8, !dbg !343
    #dbg_declare(ptr %ch, !341, !DIExpression(), !344)
  %eq = icmp eq i64 %chr, 62, !dbg !343
  %eq.i64 = zext i1 %eq to i64, !dbg !343
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !343
  br i1 %cond5, label %then6, label %else7, !dbg !343

then6:                                            ; preds = %merge
  ret i64 1, !dbg !345

else7:                                            ; preds = %merge
  br label %merge8, !dbg !345

merge8:                                           ; preds = %else7
  %call9 = call i64 @is_space(i64 %chr), !dbg !345
  %cond10 = trunc i64 %call9 to i1, !dbg !345
  br i1 %cond10, label %then11, label %else12, !dbg !345

then11:                                           ; preds = %merge8
  ret i64 1, !dbg !346

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !346

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %chr, 47, !dbg !346
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !346
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !346
  br i1 %cond16, label %then17, label %else18, !dbg !346

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !347

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !347

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !348
}

define internal i64 @cat3(i64 %0, i64 %1, i64 %2) !dbg !349 {
entry:
  %a = alloca i64, align 8, !dbg !350
  store i64 %0, ptr %a, align 8, !dbg !350
  %b = alloca i64, align 8, !dbg !350
  store i64 %1, ptr %b, align 8, !dbg !350
  %c = alloca i64, align 8, !dbg !350
  store i64 %2, ptr %c, align 8, !dbg !350
  %a1 = load i64, ptr %a, align 8, !dbg !352, !tbaa !20
  %b2 = load i64, ptr %b, align 8, !dbg !352, !tbaa !20
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !352
  %c3 = load i64, ptr %c, align 8, !dbg !352, !tbaa !20
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !352
  ret i64 %call4, !dbg !352
}

define internal i64 @index_of(i64 %0, i64 %1, i64 %2) !dbg !328 {
entry:
  %s = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %s, align 8, !dbg !84
  %needle = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %needle, align 8, !dbg !84
  %from = alloca i64, align 8, !dbg !84
  store i64 %2, ptr %from, align 8, !dbg !84
  %needle1 = load i64, ptr %needle, align 8, !dbg !84, !tbaa !20
  %call = call i64 @len(i64 %needle1), !dbg !84
  %eq = icmp eq i64 %call, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  %from2 = load i64, ptr %from, align 8, !dbg !353, !tbaa !20
  ret i64 %from2, !dbg !353

else:                                             ; preds = %entry
  br label %merge, !dbg !353

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 8, !dbg !353, !tbaa !20
  %call4 = call i64 @len(i64 %s3), !dbg !353
  %needle5 = load i64, ptr %needle, align 8, !dbg !353, !tbaa !20
  %call6 = call i64 @len(i64 %needle5), !dbg !353
  %lt = icmp slt i64 %call4, %call6, !dbg !353
  %lt.i64 = zext i1 %lt to i64, !dbg !353
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !353
  br i1 %cond7, label %then8, label %else9, !dbg !353

then8:                                            ; preds = %merge
  ret i64 -1, !dbg !354

else9:                                            ; preds = %merge
  br label %merge10, !dbg !354

merge10:                                          ; preds = %else9
  %i = alloca i64, align 8, !dbg !355
  %from11 = load i64, ptr %from, align 8, !dbg !355, !tbaa !20
  store i64 %from11, ptr %i, align 8, !dbg !355, !tbaa !20
    #dbg_declare(ptr %i, !330, !DIExpression(), !356)
  %s12 = load i64, ptr %s, align 8, !dbg !357, !tbaa !20
  %call13 = call i64 @len(i64 %s12), !dbg !357
  %needle14 = load i64, ptr %needle, align 8, !dbg !357, !tbaa !20
  %call15 = call i64 @len(i64 %needle14), !dbg !357
  %sub = sub i64 %call13, %call15, !dbg !357
  %add = add i64 %sub, 1, !dbg !357
  %limit = alloca i64, align 8, !dbg !357
  store i64 %add, ptr %limit, align 8, !dbg !357
    #dbg_declare(ptr %limit, !331, !DIExpression(), !358)
  br label %while.cond, !dbg !359

while.cond:                                       ; preds = %merge27, %merge10
  %i16 = load i64, ptr %i, align 8, !dbg !359, !tbaa !20
  %lt17 = icmp slt i64 %i16, %add, !dbg !359
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !359
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !359
  br i1 %cond19, label %while.body, label %while.end, !dbg !359

while.body:                                       ; preds = %while.cond
  %s20 = load i64, ptr %s, align 8, !dbg !359, !tbaa !20
  %i21 = load i64, ptr %i, align 8, !dbg !359, !tbaa !20
  %needle22 = load i64, ptr %needle, align 8, !dbg !359, !tbaa !20
  %call23 = call i64 @match_at(i64 %s20, i64 %i21, i64 %needle22), !dbg !359
  %cond24 = trunc i64 %call23 to i1, !dbg !359
  br i1 %cond24, label %then25, label %else26, !dbg !359

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !327

then25:                                           ; preds = %while.body
  %i28 = load i64, ptr %i, align 8, !dbg !360, !tbaa !20
  ret i64 %i28, !dbg !360

else26:                                           ; preds = %while.body
  br label %merge27, !dbg !360

merge27:                                          ; preds = %else26
  %i29 = load i64, ptr %i, align 8, !dbg !361, !tbaa !20
  %add30 = add i64 %i29, 1, !dbg !361
  store i64 %add30, ptr %i, align 8, !dbg !361, !tbaa !20
  br label %while.cond, !dbg !361
}

define internal i64 @is_space(i64 %0) !dbg !362 {
entry:
  %ch = alloca i64, align 8, !dbg !348
  store i64 %0, ptr %ch, align 8, !dbg !348
  %ch1 = load i64, ptr %ch, align 8, !dbg !348, !tbaa !20
  %eq = icmp eq i64 %ch1, 32, !dbg !348
  %eq.i64 = zext i1 %eq to i64, !dbg !348
  %cond = trunc i64 %eq.i64 to i1, !dbg !348
  br i1 %cond, label %then, label %else, !dbg !348

then:                                             ; preds = %entry
  ret i64 1, !dbg !363

else:                                             ; preds = %entry
  br label %merge, !dbg !363

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !363, !tbaa !20
  %eq3 = icmp eq i64 %ch2, 10, !dbg !363
  %eq.i644 = zext i1 %eq3 to i64, !dbg !363
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !363
  br i1 %cond5, label %then6, label %else7, !dbg !363

then6:                                            ; preds = %merge
  ret i64 1, !dbg !364

else7:                                            ; preds = %merge
  br label %merge8, !dbg !364

merge8:                                           ; preds = %else7
  %ch9 = load i64, ptr %ch, align 8, !dbg !364, !tbaa !20
  %eq10 = icmp eq i64 %ch9, 13, !dbg !364
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !364
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !364
  br i1 %cond12, label %then13, label %else14, !dbg !364

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !365

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !365

merge15:                                          ; preds = %else14
  %ch16 = load i64, ptr %ch, align 8, !dbg !365, !tbaa !20
  %eq17 = icmp eq i64 %ch16, 9, !dbg !365
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !365
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !365
  br i1 %cond19, label %then20, label %else21, !dbg !365

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !366

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !366

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !367
}

define internal i64 @hex_digit_value(i64 %0) !dbg !351 {
entry:
  %ch = alloca i64, align 8, !dbg !367
  store i64 %0, ptr %ch, align 8, !dbg !367
  %ch1 = load i64, ptr %ch, align 8, !dbg !367, !tbaa !20
  %ge = icmp sge i64 %ch1, 48, !dbg !367
  %ge.i64 = zext i1 %ge to i64, !dbg !367
  %cond = trunc i64 %ge.i64 to i1, !dbg !367
  br i1 %cond, label %then, label %else, !dbg !367

then:                                             ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !dbg !367, !tbaa !20
  %le = icmp sle i64 %ch2, 57, !dbg !367
  %le.i64 = zext i1 %le to i64, !dbg !367
  %cond3 = trunc i64 %le.i64 to i1, !dbg !367
  br i1 %cond3, label %then4, label %else5, !dbg !367

else:                                             ; preds = %entry
  br label %merge, !dbg !368

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !368
  %ch8 = load i64, ptr %ch, align 8, !dbg !368, !tbaa !20
  %ge9 = icmp sge i64 %ch8, 65, !dbg !368
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !368
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !368
  br i1 %cond11, label %then12, label %else13, !dbg !368

then4:                                            ; preds = %then
  %ch7 = load i64, ptr %ch, align 8, !dbg !368, !tbaa !20
  %sub = sub i64 %ch7, 48, !dbg !368
  ret i64 %sub, !dbg !368

else5:                                            ; preds = %then
  br label %merge6, !dbg !368

merge6:                                           ; preds = %else5
  br label %merge, !dbg !368

then12:                                           ; preds = %merge
  %ch15 = load i64, ptr %ch, align 8, !dbg !368, !tbaa !20
  %le16 = icmp sle i64 %ch15, 70, !dbg !368
  %le.i6417 = zext i1 %le16 to i64, !dbg !368
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !368
  br i1 %cond18, label %then19, label %else20, !dbg !368

else13:                                           ; preds = %merge
  br label %merge14, !dbg !369

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !369
  %ch25 = load i64, ptr %ch, align 8, !dbg !369, !tbaa !20
  %ge26 = icmp sge i64 %ch25, 97, !dbg !369
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !369
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !369
  br i1 %cond28, label %then29, label %else30, !dbg !369

then19:                                           ; preds = %then12
  %ch22 = load i64, ptr %ch, align 8, !dbg !369, !tbaa !20
  %sub23 = sub i64 %ch22, 55, !dbg !369
  ret i64 %sub23, !dbg !369

else20:                                           ; preds = %then12
  br label %merge21, !dbg !369

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !369

then29:                                           ; preds = %merge14
  %ch32 = load i64, ptr %ch, align 8, !dbg !369, !tbaa !20
  %le33 = icmp sle i64 %ch32, 102, !dbg !369
  %le.i6434 = zext i1 %le33 to i64, !dbg !369
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !369
  br i1 %cond35, label %then36, label %else37, !dbg !369

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !370

merge31:                                          ; preds = %else30, %merge38
  %ifval41 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !370
  ret i64 -1, !dbg !350

then36:                                           ; preds = %then29
  %ch39 = load i64, ptr %ch, align 8, !dbg !370, !tbaa !20
  %sub40 = sub i64 %ch39, 87, !dbg !370
  ret i64 %sub40, !dbg !370

else37:                                           ; preds = %then29
  br label %merge38, !dbg !370

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !370
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/svd/svd_parse.vl", directory: ".")
!2 = distinct !DISubprogram(name: "svd_parse_device", linkageName: "svd_parse_device", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18}
!6 = !DILocalVariable(name: "device_xml", scope: !2, file: !1, line: 8, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "cpu_xml", scope: !2, file: !1, line: 11, type: !7)
!9 = !DILocalVariable(name: "cpu_name", scope: !2, file: !1, line: 12, type: !7)
!10 = !DILocalVariable(name: "cpu_revision", scope: !2, file: !1, line: 13, type: !7)
!11 = !DILocalVariable(name: "endian", scope: !2, file: !1, line: 14, type: !7)
!12 = !DILocalVariable(name: "e", scope: !2, file: !1, line: 18, type: !7)
!13 = !DILocalVariable(name: "address_unit_bits", scope: !2, file: !1, line: 22, type: !7)
!14 = !DILocalVariable(name: "width", scope: !2, file: !1, line: 24, type: !7)
!15 = !DILocalVariable(name: "dev", scope: !2, file: !1, line: 27, type: !7)
!16 = !DILocalVariable(name: "periph_blocks", scope: !2, file: !1, line: 28, type: !7)
!17 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 29, type: !7)
!18 = !DILocalVariable(name: "p", scope: !2, file: !1, line: 31, type: !7)
!19 = !DILocation(line: 8, column: 5, scope: !2)
!20 = !{!21, !21, i64 0}
!21 = !{!"vela_i64", !22, i64 0}
!22 = !{!"omnipotent_char", !23, i64 0}
!23 = !{!"Vela TBAA"}
!24 = !DILocation(line: 8, scope: !2)
!25 = !DILocation(line: 9, column: 38, scope: !2)
!26 = !DILocation(line: 11, column: 5, scope: !2)
!27 = !DILocation(line: 11, scope: !2)
!28 = !DILocation(line: 12, column: 5, scope: !2)
!29 = !DILocation(line: 12, scope: !2)
!30 = !DILocation(line: 13, column: 5, scope: !2)
!31 = !DILocation(line: 13, scope: !2)
!32 = !DILocation(line: 14, column: 5, scope: !2)
!33 = !DILocation(line: 14, scope: !2)
!34 = !DILocation(line: 16, column: 18, scope: !2)
!35 = !DILocation(line: 17, column: 22, scope: !2)
!36 = !DILocation(line: 18, column: 9, scope: !2)
!37 = !DILocation(line: 18, scope: !2)
!38 = !DILocation(line: 19, column: 29, scope: !2)
!39 = !DILocation(line: 22, column: 5, scope: !2)
!40 = !DILocation(line: 22, scope: !2)
!41 = !DILocation(line: 23, column: 51, scope: !2)
!42 = !DILocation(line: 24, column: 5, scope: !2)
!43 = !DILocation(line: 24, scope: !2)
!44 = !DILocation(line: 25, column: 27, scope: !2)
!45 = !DILocation(line: 27, column: 5, scope: !2)
!46 = !DILocation(line: 27, scope: !2)
!47 = !DILocation(line: 28, column: 5, scope: !2)
!48 = !DILocation(line: 28, scope: !2)
!49 = !DILocation(line: 29, column: 5, scope: !2)
!50 = !DILocation(line: 29, scope: !2)
!51 = !DILocation(line: 30, column: 5, scope: !2)
!52 = !DILocation(line: 31, column: 9, scope: !2)
!53 = !DILocation(line: 31, scope: !2)
!54 = !DILocation(line: 32, column: 13, scope: !2)
!55 = !DILocation(line: 33, column: 11, scope: !2)
!56 = !DILocation(line: 35, column: 5, scope: !2)
!57 = distinct !DISubprogram(name: "find_tag_content", linkageName: "find_tag_content", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "block", scope: !57, file: !1, line: 39, type: !7)
!60 = !DILocation(line: 39, column: 5, scope: !57)
!61 = !DILocation(line: 39, scope: !57)
!62 = !DILocation(line: 40, column: 22, scope: !57)
!63 = !DILocation(line: 41, column: 5, scope: !57)
!64 = distinct !DISubprogram(name: "trim", linkageName: "trim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67}
!66 = !DILocalVariable(name: "start", scope: !64, file: !1, line: 247, type: !7)
!67 = !DILocalVariable(name: "end", scope: !64, file: !1, line: 252, type: !7)
!68 = !DILocation(line: 242, column: 5, scope: !69)
!69 = distinct !DISubprogram(name: "parse_base_digits", linkageName: "parse_base_digits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74}
!71 = !DILocalVariable(name: "value", scope: !69, file: !1, line: 228, type: !7)
!72 = !DILocalVariable(name: "i", scope: !69, file: !1, line: 229, type: !7)
!73 = !DILocalVariable(name: "ch", scope: !69, file: !1, line: 231, type: !7)
!74 = !DILocalVariable(name: "digit", scope: !69, file: !1, line: 236, type: !7)
!75 = !DILocation(line: 246, column: 23, scope: !64)
!76 = !DILocation(line: 247, column: 5, scope: !64)
!77 = !DILocation(line: 247, scope: !64)
!78 = !DILocation(line: 248, column: 5, scope: !64)
!79 = !DILocation(line: 252, column: 5, scope: !64)
!80 = !DILocation(line: 252, scope: !64)
!81 = !DILocation(line: 253, column: 5, scope: !64)
!82 = !DILocation(line: 249, column: 37, scope: !64)
!83 = !DILocation(line: 250, column: 15, scope: !64)
!84 = !DILocation(line: 257, column: 5, scope: !64)
!85 = !DILocation(line: 254, column: 39, scope: !64)
!86 = !DILocation(line: 255, column: 13, scope: !64)
!87 = distinct !DISubprogram(name: "parse_hex_or_dec", linkageName: "parse_hex_or_dec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89}
!89 = !DILocalVariable(name: "t", scope: !87, file: !1, line: 56, type: !7)
!90 = !DILocation(line: 52, column: 5, scope: !91)
!91 = distinct !DISubprogram(name: "find_all_tags", linkageName: "find_all_tags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95}
!93 = !DILocalVariable(name: "blocks", scope: !91, file: !1, line: 45, type: !7)
!94 = !DILocalVariable(name: "out", scope: !91, file: !1, line: 46, type: !7)
!95 = !DILocalVariable(name: "i", scope: !91, file: !1, line: 47, type: !7)
!96 = !DILocation(line: 56, column: 5, scope: !87)
!97 = !DILocation(line: 56, scope: !87)
!98 = !DILocation(line: 57, column: 23, scope: !87)
!99 = !DILocation(line: 61, column: 29, scope: !87)
!100 = !DILocation(line: 64, column: 5, scope: !87)
!101 = !DILocation(line: 60, column: 30, scope: !87)
!102 = distinct !DISubprogram(name: "find_all_tag_blocks", linkageName: "find_all_tag_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106, !107, !108, !109}
!104 = !DILocalVariable(name: "blocks", scope: !102, file: !1, line: 148, type: !7)
!105 = !DILocalVariable(name: "pos", scope: !102, file: !1, line: 149, type: !7)
!106 = !DILocalVariable(name: "open", scope: !102, file: !1, line: 151, type: !7)
!107 = !DILocalVariable(name: "open_end", scope: !102, file: !1, line: 153, type: !7)
!108 = !DILocalVariable(name: "close", scope: !102, file: !1, line: 155, type: !7)
!109 = !DILocalVariable(name: "close_end", scope: !102, file: !1, line: 157, type: !7)
!110 = !DILocation(line: 144, column: 5, scope: !111)
!111 = distinct !DISubprogram(name: "parse_read_action", linkageName: "parse_read_action", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = !DILocation(line: 148, column: 5, scope: !102)
!113 = !DILocation(line: 148, scope: !102)
!114 = !DILocation(line: 149, column: 5, scope: !102)
!115 = !DILocation(line: 149, scope: !102)
!116 = !DILocation(line: 150, column: 5, scope: !102)
!117 = !DILocation(line: 151, column: 9, scope: !102)
!118 = !DILocation(line: 151, scope: !102)
!119 = !DILocation(line: 162, column: 5, scope: !102)
!120 = !DILocation(line: 152, column: 23, scope: !102)
!121 = !DILocation(line: 153, column: 9, scope: !102)
!122 = !DILocation(line: 153, scope: !102)
!123 = !DILocation(line: 154, column: 27, scope: !102)
!124 = !DILocation(line: 155, column: 9, scope: !102)
!125 = !DILocation(line: 155, scope: !102)
!126 = !DILocation(line: 156, column: 24, scope: !102)
!127 = !DILocation(line: 157, column: 9, scope: !102)
!128 = !DILocation(line: 157, scope: !102)
!129 = !DILocation(line: 158, column: 28, scope: !102)
!130 = !DILocation(line: 160, column: 13, scope: !102)
!131 = distinct !DISubprogram(name: "parse_peripheral_block", linkageName: "parse_peripheral_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143}
!133 = !DILocalVariable(name: "p", scope: !131, file: !1, line: 68, type: !7)
!134 = !DILocalVariable(name: "reg_blocks", scope: !131, file: !1, line: 69, type: !7)
!135 = !DILocalVariable(name: "i", scope: !131, file: !1, line: 70, type: !7)
!136 = !DILocalVariable(name: "reg", scope: !131, file: !1, line: 72, type: !7)
!137 = !DILocalVariable(name: "reg_index", scope: !131, file: !1, line: 73, type: !7)
!138 = !DILocalVariable(name: "field_blocks", scope: !131, file: !1, line: 76, type: !7)
!139 = !DILocalVariable(name: "j", scope: !131, file: !1, line: 77, type: !7)
!140 = !DILocalVariable(name: "field", scope: !131, file: !1, line: 79, type: !7)
!141 = !DILocalVariable(name: "irq_blocks", scope: !131, file: !1, line: 87, type: !7)
!142 = !DILocalVariable(name: "k", scope: !131, file: !1, line: 88, type: !7)
!143 = !DILocalVariable(name: "irq", scope: !131, file: !1, line: 90, type: !7)
!144 = !DILocation(line: 68, column: 5, scope: !131)
!145 = !DILocation(line: 68, scope: !131)
!146 = !DILocation(line: 69, column: 5, scope: !131)
!147 = !DILocation(line: 69, scope: !131)
!148 = !DILocation(line: 70, column: 5, scope: !131)
!149 = !DILocation(line: 70, scope: !131)
!150 = !DILocation(line: 71, column: 5, scope: !131)
!151 = !DILocation(line: 72, column: 9, scope: !131)
!152 = !DILocation(line: 72, scope: !131)
!153 = !DILocation(line: 73, column: 9, scope: !131)
!154 = !{!155, !155, i64 0}
!155 = !{!"vela_ptr", !22, i64 0}
!156 = !DILocation(line: 73, scope: !131)
!157 = !DILocation(line: 74, column: 11, scope: !131)
!158 = !DILocation(line: 76, column: 9, scope: !131)
!159 = !DILocation(line: 76, scope: !131)
!160 = !DILocation(line: 77, column: 9, scope: !131)
!161 = !DILocation(line: 77, scope: !131)
!162 = !DILocation(line: 78, column: 9, scope: !131)
!163 = !DILocation(line: 87, column: 5, scope: !131)
!164 = !DILocation(line: 87, scope: !131)
!165 = !DILocation(line: 88, column: 5, scope: !131)
!166 = !DILocation(line: 88, scope: !131)
!167 = !DILocation(line: 89, column: 5, scope: !131)
!168 = !DILocation(line: 79, column: 13, scope: !131)
!169 = !DILocation(line: 79, scope: !131)
!170 = !DILocation(line: 80, column: 15, scope: !131)
!171 = !DILocation(line: 81, column: 15, scope: !131)
!172 = !DILocation(line: 83, column: 11, scope: !131)
!173 = !DILocation(line: 90, column: 9, scope: !131)
!174 = !DILocation(line: 90, scope: !131)
!175 = !DILocation(line: 91, column: 11, scope: !131)
!176 = !DILocation(line: 92, column: 11, scope: !131)
!177 = !DILocation(line: 94, column: 5, scope: !131)
!178 = distinct !DISubprogram(name: "find_first_tag_block", linkageName: "find_first_tag_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !179)
!179 = !{!180}
!180 = !DILocalVariable(name: "blocks", scope: !178, file: !1, line: 166, type: !7)
!181 = !DILocation(line: 166, column: 5, scope: !178)
!182 = !DILocation(line: 166, scope: !178)
!183 = !DILocation(line: 167, column: 28, scope: !178)
!184 = !DILocation(line: 168, column: 5, scope: !178)
!185 = distinct !DISubprogram(name: "strip_outer_tag", linkageName: "strip_outer_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187, !188}
!187 = !DILocalVariable(name: "open_end", scope: !185, file: !1, line: 172, type: !7)
!188 = !DILocalVariable(name: "close", scope: !185, file: !1, line: 174, type: !7)
!189 = !DILocation(line: 172, column: 5, scope: !185)
!190 = !DILocation(line: 172, scope: !185)
!191 = !DILocation(line: 173, column: 23, scope: !185)
!192 = !DILocation(line: 174, column: 5, scope: !185)
!193 = !DILocation(line: 174, scope: !185)
!194 = !DILocation(line: 175, column: 20, scope: !185)
!195 = !DILocation(line: 176, column: 5, scope: !185)
!196 = !DILocation(line: 45, column: 5, scope: !91)
!197 = !DILocation(line: 45, scope: !91)
!198 = !DILocation(line: 46, column: 5, scope: !91)
!199 = !DILocation(line: 46, scope: !91)
!200 = !DILocation(line: 47, column: 5, scope: !91)
!201 = !DILocation(line: 47, scope: !91)
!202 = !DILocation(line: 48, column: 5, scope: !91)
!203 = !DILocation(line: 50, column: 11, scope: !91)
!204 = !DILocation(line: 224, column: 5, scope: !205)
!205 = distinct !DISubprogram(name: "find_attr_value", linkageName: "find_attr_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209, !210, !211, !212, !213}
!207 = !DILocalVariable(name: "open", scope: !205, file: !1, line: 213, type: !7)
!208 = !DILocalVariable(name: "end", scope: !205, file: !1, line: 215, type: !7)
!209 = !DILocalVariable(name: "head", scope: !205, file: !1, line: 217, type: !7)
!210 = !DILocalVariable(name: "needle", scope: !205, file: !1, line: 218, type: !7)
!211 = !DILocalVariable(name: "pos", scope: !205, file: !1, line: 219, type: !7)
!212 = !DILocalVariable(name: "value_start", scope: !205, file: !1, line: 221, type: !7)
!213 = !DILocalVariable(name: "value_end", scope: !205, file: !1, line: 222, type: !7)
!214 = !DILocation(line: 228, column: 5, scope: !69)
!215 = !DILocation(line: 228, scope: !69)
!216 = !DILocation(line: 229, column: 5, scope: !69)
!217 = !DILocation(line: 229, scope: !69)
!218 = !DILocation(line: 230, column: 5, scope: !69)
!219 = !DILocation(line: 231, column: 9, scope: !69)
!220 = !DILocation(line: 231, scope: !69)
!221 = !DILocation(line: 233, column: 15, scope: !69)
!222 = !DILocation(line: 234, column: 13, scope: !69)
!223 = !DILocation(line: 236, column: 9, scope: !69)
!224 = !DILocation(line: 236, scope: !69)
!225 = !DILocation(line: 237, column: 24, scope: !69)
!226 = !DILocation(line: 238, column: 28, scope: !69)
!227 = !DILocation(line: 239, column: 15, scope: !69)
!228 = !DILocation(line: 240, column: 11, scope: !69)
!229 = !DILocation(line: 209, column: 5, scope: !230)
!230 = distinct !DISubprogram(name: "find_tag_end", linkageName: "find_tag_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232}
!232 = !DILocalVariable(name: "i", scope: !230, file: !1, line: 204, type: !7)
!233 = !DILocation(line: 213, column: 5, scope: !205)
!234 = !DILocation(line: 213, scope: !205)
!235 = !DILocation(line: 214, column: 19, scope: !205)
!236 = !DILocation(line: 215, column: 5, scope: !205)
!237 = !DILocation(line: 215, scope: !205)
!238 = !DILocation(line: 216, column: 18, scope: !205)
!239 = !DILocation(line: 217, column: 5, scope: !205)
!240 = !DILocation(line: 217, scope: !205)
!241 = !DILocation(line: 218, column: 5, scope: !205)
!242 = !DILocation(line: 218, scope: !205)
!243 = !DILocation(line: 219, column: 5, scope: !205)
!244 = !DILocation(line: 219, scope: !205)
!245 = !DILocation(line: 220, column: 18, scope: !205)
!246 = !DILocation(line: 221, column: 5, scope: !205)
!247 = !DILocation(line: 221, scope: !205)
!248 = !DILocation(line: 222, column: 5, scope: !205)
!249 = !DILocation(line: 222, scope: !205)
!250 = !DILocation(line: 223, column: 24, scope: !205)
!251 = distinct !DISubprogram(name: "parse_register_block", linkageName: "parse_register_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !252)
!252 = !{!253, !254}
!253 = !DILocalVariable(name: "size", scope: !251, file: !1, line: 98, type: !7)
!254 = !DILocalVariable(name: "field_count", scope: !251, file: !1, line: 100, type: !7)
!255 = !DILocation(line: 98, column: 5, scope: !251)
!256 = !DILocation(line: 98, scope: !251)
!257 = !DILocation(line: 99, column: 25, scope: !251)
!258 = !DILocation(line: 100, column: 5, scope: !251)
!259 = !DILocation(line: 100, scope: !251)
!260 = !DILocation(line: 101, column: 5, scope: !251)
!261 = distinct !DISubprogram(name: "parse_field_block", linkageName: "parse_field_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !262)
!262 = !{!263, !264, !265, !266, !267}
!263 = !DILocalVariable(name: "bit_offset", scope: !261, file: !1, line: 105, type: !7)
!264 = !DILocalVariable(name: "bit_width", scope: !261, file: !1, line: 106, type: !7)
!265 = !DILocalVariable(name: "lsb_text", scope: !261, file: !1, line: 108, type: !7)
!266 = !DILocalVariable(name: "msb_text", scope: !261, file: !1, line: 109, type: !7)
!267 = !DILocalVariable(name: "enum_count", scope: !261, file: !1, line: 118, type: !7)
!268 = !DILocation(line: 105, column: 5, scope: !261)
!269 = !DILocation(line: 105, scope: !261)
!270 = !DILocation(line: 106, column: 5, scope: !261)
!271 = !DILocation(line: 106, scope: !261)
!272 = !DILocation(line: 108, column: 9, scope: !261)
!273 = !DILocation(line: 108, scope: !261)
!274 = !DILocation(line: 109, column: 9, scope: !261)
!275 = !DILocation(line: 109, scope: !261)
!276 = !DILocation(line: 113, column: 27, scope: !261)
!277 = !DILocation(line: 112, column: 28, scope: !261)
!278 = !DILocation(line: 117, column: 35, scope: !261)
!279 = !DILocation(line: 118, column: 5, scope: !261)
!280 = !DILocation(line: 118, scope: !261)
!281 = !DILocation(line: 119, column: 5, scope: !261)
!282 = distinct !DISubprogram(name: "parse_interrupt_block", linkageName: "parse_interrupt_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!283 = !DILocation(line: 123, column: 5, scope: !282)
!284 = distinct !DISubprogram(name: "parse_access", linkageName: "parse_access", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!285 = !DILocation(line: 127, column: 30, scope: !284)
!286 = !DILocation(line: 128, column: 31, scope: !284)
!287 = !DILocation(line: 129, column: 5, scope: !284)
!288 = distinct !DISubprogram(name: "parse_modified_write", linkageName: "parse_modified_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!289 = !DILocation(line: 133, column: 31, scope: !288)
!290 = !DILocation(line: 134, column: 29, scope: !288)
!291 = !DILocation(line: 135, column: 32, scope: !288)
!292 = !DILocation(line: 136, column: 32, scope: !288)
!293 = !DILocation(line: 137, column: 5, scope: !288)
!294 = !DILocation(line: 141, column: 26, scope: !111)
!295 = !DILocation(line: 142, column: 24, scope: !111)
!296 = !DILocation(line: 143, column: 27, scope: !111)
!297 = distinct !DISubprogram(name: "find_tag_start", linkageName: "find_tag_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !298)
!298 = !{!299, !300, !301, !302}
!299 = !DILocalVariable(name: "i", scope: !297, file: !1, line: 180, type: !7)
!300 = !DILocalVariable(name: "tag_len", scope: !297, file: !1, line: 181, type: !7)
!301 = !DILocalVariable(name: "start", scope: !297, file: !1, line: 184, type: !7)
!302 = !DILocalVariable(name: "boundary", scope: !297, file: !1, line: 194, type: !7)
!303 = !DILocation(line: 180, column: 5, scope: !297)
!304 = !DILocation(line: 180, scope: !297)
!305 = !DILocation(line: 181, column: 5, scope: !297)
!306 = !DILocation(line: 181, scope: !297)
!307 = !DILocation(line: 182, column: 5, scope: !297)
!308 = !DILocation(line: 200, column: 5, scope: !297)
!309 = !DILocation(line: 184, column: 13, scope: !297)
!310 = !DILocation(line: 184, scope: !297)
!311 = !DILocation(line: 195, column: 53, scope: !297)
!312 = !DILocation(line: 198, column: 11, scope: !297)
!313 = !DILocation(line: 191, column: 23, scope: !297)
!314 = !DILocation(line: 186, column: 41, scope: !297)
!315 = !DILocation(line: 188, column: 23, scope: !297)
!316 = !DILocation(line: 189, column: 21, scope: !297)
!317 = !DILocation(line: 194, column: 17, scope: !297)
!318 = !DILocation(line: 194, scope: !297)
!319 = !DILocation(line: 204, column: 5, scope: !230)
!320 = !DILocation(line: 204, scope: !230)
!321 = !DILocation(line: 205, column: 5, scope: !230)
!322 = !DILocation(line: 206, column: 27, scope: !230)
!323 = !DILocation(line: 207, column: 11, scope: !230)
!324 = distinct !DISubprogram(name: "match_at", linkageName: "match_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !325)
!325 = !{!326}
!326 = !DILocalVariable(name: "i", scope: !324, file: !1, line: 274, type: !7)
!327 = !DILocation(line: 269, column: 5, scope: !328)
!328 = distinct !DISubprogram(name: "index_of", linkageName: "index_of", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !329)
!329 = !{!330, !331}
!330 = !DILocalVariable(name: "i", scope: !328, file: !1, line: 263, type: !7)
!331 = !DILocalVariable(name: "limit", scope: !328, file: !1, line: 264, type: !7)
!332 = !DILocation(line: 273, column: 36, scope: !324)
!333 = !DILocation(line: 274, column: 5, scope: !324)
!334 = !DILocation(line: 274, scope: !324)
!335 = !DILocation(line: 275, column: 5, scope: !324)
!336 = !DILocation(line: 279, column: 5, scope: !324)
!337 = !DILocation(line: 276, column: 35, scope: !324)
!338 = !DILocation(line: 277, column: 11, scope: !324)
!339 = distinct !DISubprogram(name: "is_tag_boundary", linkageName: "is_tag_boundary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !340)
!340 = !{!341}
!341 = !DILocalVariable(name: "ch", scope: !339, file: !1, line: 284, type: !7)
!342 = !DILocation(line: 283, column: 25, scope: !339)
!343 = !DILocation(line: 284, column: 5, scope: !339)
!344 = !DILocation(line: 284, scope: !339)
!345 = !DILocation(line: 285, column: 19, scope: !339)
!346 = !DILocation(line: 286, column: 23, scope: !339)
!347 = !DILocation(line: 287, column: 19, scope: !339)
!348 = !DILocation(line: 288, column: 5, scope: !339)
!349 = distinct !DISubprogram(name: "cat3", linkageName: "cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!350 = !DILocation(line: 309, column: 5, scope: !351)
!351 = distinct !DISubprogram(name: "hex_digit_value", linkageName: "hex_digit_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!352 = !DILocation(line: 313, column: 5, scope: !349)
!353 = !DILocation(line: 261, column: 28, scope: !328)
!354 = !DILocation(line: 262, column: 33, scope: !328)
!355 = !DILocation(line: 263, column: 5, scope: !328)
!356 = !DILocation(line: 263, scope: !328)
!357 = !DILocation(line: 264, column: 5, scope: !328)
!358 = !DILocation(line: 264, scope: !328)
!359 = !DILocation(line: 265, column: 5, scope: !328)
!360 = !DILocation(line: 266, column: 37, scope: !328)
!361 = !DILocation(line: 267, column: 11, scope: !328)
!362 = distinct !DISubprogram(name: "is_space", linkageName: "is_space", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!363 = !DILocation(line: 292, column: 19, scope: !362)
!364 = !DILocation(line: 293, column: 19, scope: !362)
!365 = !DILocation(line: 294, column: 19, scope: !362)
!366 = !DILocation(line: 295, column: 18, scope: !362)
!367 = !DILocation(line: 296, column: 5, scope: !362)
!368 = !DILocation(line: 301, column: 23, scope: !351)
!369 = !DILocation(line: 304, column: 23, scope: !351)
!370 = !DILocation(line: 307, column: 24, scope: !351)

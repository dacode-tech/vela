; ModuleID = 'bootstrap/stage2/src/debug/debug_info.vl'
source_filename = "bootstrap/stage2/src/debug/debug_info.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"!\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"velac 0.1.0\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"DW_ATE_boolean\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"DW_ATE_float\00" }>
@.vstr.8 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"DW_ATE_signed\00" }>
@.vstr.9 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"DW_ATE_unsigned\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"DW_ATE_UTF\00" }>
@.vstr.11 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"DW_ATE_signed\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.16 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"FullDebug\00" }>
@.vstr.17 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"LineTablesOnly\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"NoDebug\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.20 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"!DICompileUnit(language: DW_LANG_C99\00" }>
@.vstr.21 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c", file: !DIFile(filename: \00" }>
@.vstr.22 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", directory: \00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.24 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", producer: \00" }>
@.vstr.25 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"ctx.config.producer}\00" }>
@.vstr.26 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c", isOptimized: \00" }>
@.vstr.27 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c", emissionKind: \00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.30 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"!DISubprogram(name: \00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", scope: \00" }>
@.vstr.32 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"meta_id(scope.parent_id)}\00" }>
@.vstr.33 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c", file: !DIFile(filename: \00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", line: \00" }>
@.vstr.36 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c", isLocal: false, isDefinition: true)\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.38 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"!DIBasicType(name: \00" }>
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", size: \00" }>
@.vstr.40 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", encoding: \00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.42 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"!DICompositeType(tag: DW_TAG_structure_type, name: \00" }>
@.vstr.43 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", size: \00" }>
@.vstr.44 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", align: \00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.46 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"!DICompositeType(tag: DW_TAG_enumeration_type, name: \00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", size: \00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.49 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"!DICompositeType(tag: DW_TAG_array_type, name: \00" }>
@.vstr.50 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", size: \00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.52 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"!DIDerivedType(tag: DW_TAG_pointer_type, name: \00" }>
@.vstr.53 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", size: \00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.55 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"!DISubroutineType(name: \00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.57 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"!DIBasicType(name: \00" }>
@.vstr.58 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", size: \00" }>
@.vstr.59 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c", encoding: DW_ATE_signed)\00" }>
@.vstr.60 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"!DILocation(line: \00" }>
@.vstr.61 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", column: \00" }>
@.vstr.62 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", scope: \00" }>
@.vstr.63 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"meta_id(loc.scope_id)}\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.66 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"emit_subprogram_di(&ctx.scopes[i])}\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.68 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"emit_type_di(&ctx.types[i])}\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.70 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"emit_location_di(&ctx.locations[i])}\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.73 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.74 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.75 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.78 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.79 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.80 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.82 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.85 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.86 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.87 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.89 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.90 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.91 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.92 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.93 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.95 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"error: scope \00" }>
@.vstr.96 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"ctx.scopes[i].id}\00" }>
@.vstr.97 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c" references missing parent \00" }>
@.vstr.98 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"error: variable \00" }>
@.vstr.99 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"ctx.variables[i].name}\00" }>
@.vstr.100 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c" references missing scope \00" }>
@.vstr.101 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"ctx.variables[i].scope_id}\00" }>
@.vstr.102 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"error: location at line \00" }>
@.vstr.103 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"ctx.locations[i].line}\00" }>
@.vstr.104 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c" references missing scope \00" }>
@.vstr.105 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"ctx.locations[i].scope_id}\00" }>
@.vstr.106 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ok\00" }>
@.vstr.107 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Full\00" }>
@.vstr.108 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"LineOnly\00" }>
@.vstr.109 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"None\00" }>
@.vstr.110 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"DWARF5\00" }>
@.vstr.111 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"CodeView\00" }>
@.vstr.112 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"DebugInfo: level=\00" }>
@.vstr.113 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" format=\00" }>
@.vstr.114 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" scopes=\00" }>
@.vstr.115 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"ctx.scopes.len()}\00" }>
@.vstr.116 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" types=\00" }>
@.vstr.117 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"ctx.types.len()}\00" }>
@.vstr.118 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" vars=\00" }>
@.vstr.119 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"ctx.variables.len()}\00" }>
@.vstr.120 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" locs=\00" }>
@.vstr.121 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"ctx.locations.len()}\00" }>
@.vstr.122 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" functions=\00" }>

declare void @println(ptr)

define internal i1 @str_contains(ptr %0, ptr %1) !dbg !2 {
entry:
  %haystack = alloca ptr, align 8
  store ptr %0, ptr %haystack, align 8
  %needle = alloca ptr, align 8
  store ptr %1, ptr %needle, align 8
  %needle1 = load ptr, ptr %needle, align 8
  %v.i64 = ptrtoint ptr %needle1 to i64
  %call = call i64 @len(i64 %v.i64)
  %haystack2 = load ptr, ptr %haystack, align 8
  %v.i643 = ptrtoint ptr %haystack2 to i64
  %call4 = call i64 @len(i64 %v.i643)
  %gt = icmp sgt i64 %call, %call4
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 false, !dbg !8

else:                                             ; preds = %entry
  br label %merge, !dbg !8

merge:                                            ; preds = %else
  %needle5 = load ptr, ptr %needle, align 8, !dbg !8
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !8
  %call7 = call i64 @len(i64 %v.i646), !dbg !8
  %eq = icmp eq i64 %call7, 0, !dbg !8
  %eq.i64 = zext i1 %eq to i64, !dbg !8
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !8
  br i1 %cond8, label %then9, label %else10, !dbg !8

then9:                                            ; preds = %merge
  ret i1 true, !dbg !9

else10:                                           ; preds = %merge
  br label %merge11, !dbg !9

merge11:                                          ; preds = %else10
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !10
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !10
  %call14 = call i64 @len(i64 %v.i6413), !dbg !10
  %needle15 = load ptr, ptr %needle, align 8, !dbg !10
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !10
  %call17 = call i64 @len(i64 %v.i6416), !dbg !10
  %sub = sub i64 %call14, %call17, !dbg !10
  %add = add i64 %sub, 1, !dbg !10
  %end = alloca i64, align 8, !dbg !10
  store i64 %add, ptr %end, align 8, !dbg !10
    #dbg_declare(ptr %end, !6, !DIExpression(), !11)
  %i = alloca i64, align 8, !dbg !12
  store i64 0, ptr %i, align 8, !dbg !12
  br label %for.cond, !dbg !12

for.cond:                                         ; preds = %for.inc, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !12
  %cmp = icmp slt i64 %i18, %add, !dbg !12
  br i1 %cmp, label %for.body, label %for.end, !dbg !12

for.body:                                         ; preds = %for.cond
  %haystack19 = load ptr, ptr %haystack, align 8, !dbg !12
  %v.i6420 = ptrtoint ptr %haystack19 to i64, !dbg !12
  %i21 = load i64, ptr %i, align 8, !dbg !12
  %i22 = load i64, ptr %i, align 8, !dbg !12
  %needle23 = load ptr, ptr %needle, align 8, !dbg !12
  %v.i6424 = ptrtoint ptr %needle23 to i64, !dbg !12
  %call25 = call i64 @len(i64 %v.i6424), !dbg !12
  %add26 = add i64 %i22, %call25, !dbg !12
  %call27 = call ptr @slice(i64 %v.i6420, i64 %i21, i64 %add26), !dbg !12
  %r.nat = ptrtoint ptr %call27 to i64, !dbg !12
  %needle28 = load ptr, ptr %needle, align 8, !dbg !12
  %v.i6429 = ptrtoint ptr %needle28 to i64, !dbg !12
  %streq = call i64 @str_eq(i64 %r.nat, i64 %v.i6429), !dbg !12
  %cond30 = trunc i64 %streq to i1, !dbg !12
  br i1 %cond30, label %then31, label %else32, !dbg !12

for.inc:                                          ; preds = %merge33
  %i.cur = load i64, ptr %i, align 8, !dbg !13
  %i.next = add i64 %i.cur, 1, !dbg !13
  store i64 %i.next, ptr %i, align 8, !dbg !13
  br label %for.cond, !dbg !13

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !14

then31:                                           ; preds = %for.body
  ret i1 true, !dbg !13

else32:                                           ; preds = %for.body
  br label %merge33, !dbg !13

merge33:                                          ; preds = %else32
  br label %for.inc, !dbg !13
}

declare i64 @len(ptr)

declare ptr @slice(ptr, i64, i64)

declare i64 @str_eq(ptr, ptr)

define internal ptr @meta_id(i64 %0) !dbg !15 {
entry:
  %id = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %id, align 8, !dbg !14
  %p = alloca i64, align 8, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %p, align 8, !dbg !18
    #dbg_declare(ptr %p, !17, !DIExpression(), !19)
  %id1 = load i64, ptr %id, align 8, !dbg !20
  %istr = call ptr @__vela_i64_to_string(i64 %id1), !dbg !20
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !20
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !20
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !20
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !20
  ret ptr %ret.ptr, !dbg !20
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @DebugLevel.Full() {
entry:
  ret i64 0, !dbg !20
}

define i64 @DebugLevel.LineOnly() {
entry:
  ret i64 1, !dbg !20
}

define i64 @DebugLevel.None() {
entry:
  ret i64 2, !dbg !20
}

define i64 @DebugFormat.Dwarf5() {
entry:
  ret i64 0, !dbg !20
}

define i64 @DebugFormat.CodeView() {
entry:
  ret i64 1, !dbg !20
}

define i64 @SourceLocation.__field_get_file_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  %file_path = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %file_path, !dbg !20
}

define i64 @SourceLocation.__field_set_file_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @SourceLocation.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  %line = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %line, !dbg !20
}

define i64 @SourceLocation.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @SourceLocation.__field_get_column(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  %column = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %column, !dbg !20
}

define i64 @SourceLocation.__field_set_column(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @SourceLocation.__field_get_scope_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  %scope_id = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %scope_id, !dbg !20
}

define i64 @SourceLocation.__field_set_scope_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugType.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  %name = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %name, !dbg !20
}

define i64 @DebugType.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugType.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  %kind = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %kind, !dbg !20
}

define i64 @DebugType.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugType.__field_get_size_bits(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  %size_bits = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %size_bits, !dbg !20
}

define i64 @DebugType.__field_set_size_bits(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugType.__field_get_align_bits(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  %align_bits = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %align_bits, !dbg !20
}

define i64 @DebugType.__field_set_align_bits(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugType.__field_get_encoding(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !20
  %encoding = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %encoding, !dbg !20
}

define i64 @DebugType.__field_set_encoding(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugVariable.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  %name = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %name, !dbg !20
}

define i64 @DebugVariable.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugVariable.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  %type_name = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %type_name, !dbg !20
}

define i64 @DebugVariable.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugVariable.__field_get_scope_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  %scope_id = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %scope_id, !dbg !20
}

define i64 @DebugVariable.__field_set_scope_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugVariable.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  %line = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %line, !dbg !20
}

define i64 @DebugVariable.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugVariable.__field_get_is_param(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !20
  %is_param = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %is_param, !dbg !20
}

define i64 @DebugVariable.__field_set_is_param(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugVariable.__field_get_is_artificial(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !20
  %is_artificial = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %is_artificial, !dbg !20
}

define i64 @DebugVariable.__field_set_is_artificial(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugScope.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  %id = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %id, !dbg !20
}

define i64 @DebugScope.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugScope.__field_get_parent_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  %parent_id = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %parent_id, !dbg !20
}

define i64 @DebugScope.__field_set_parent_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugScope.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  %kind = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %kind, !dbg !20
}

define i64 @DebugScope.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugScope.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  %name = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %name, !dbg !20
}

define i64 @DebugScope.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugScope.__field_get_file_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !20
  %file_path = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %file_path, !dbg !20
}

define i64 @DebugScope.__field_set_file_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugScope.__field_get_start_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !20
  %start_line = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %start_line, !dbg !20
}

define i64 @DebugScope.__field_set_start_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugScope.__field_get_end_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !20
  %end_line = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %end_line, !dbg !20
}

define i64 @DebugScope.__field_set_end_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugConfig.__field_get_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  %level = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %level, !dbg !20
}

define i64 @DebugConfig.__field_set_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugConfig.__field_get_format(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  %format = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %format, !dbg !20
}

define i64 @DebugConfig.__field_set_format(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugConfig.__field_get_producer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  %producer = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %producer, !dbg !20
}

define i64 @DebugConfig.__field_set_producer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugConfig.__field_get_opt_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  %opt_level = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %opt_level, !dbg !20
}

define i64 @DebugConfig.__field_set_opt_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugContext.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  %config = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %config, !dbg !20
}

define i64 @DebugContext.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugContext.__field_get_scopes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  %scopes = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %scopes, !dbg !20
}

define i64 @DebugContext.__field_set_scopes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugContext.__field_get_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  %types = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %types, !dbg !20
}

define i64 @DebugContext.__field_set_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugContext.__field_get_variables(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  %variables = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %variables, !dbg !20
}

define i64 @DebugContext.__field_set_variables(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugContext.__field_get_locations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !20
  %locations = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %locations, !dbg !20
}

define i64 @DebugContext.__field_set_locations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @DebugContext.__field_get_next_scope_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !20
  %next_scope_id = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %next_scope_id, !dbg !20
}

define i64 @DebugContext.__field_set_next_scope_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i32 @dw_ate_boolean() !dbg !21 {
entry:
  ret i32 2, !dbg !22
}

define i32 @dw_ate_float() !dbg !23 {
entry:
  ret i32 4, !dbg !24
}

define i32 @dw_ate_signed() !dbg !25 {
entry:
  ret i32 5, !dbg !26
}

define i32 @dw_ate_unsigned() !dbg !27 {
entry:
  ret i32 7, !dbg !28
}

define i32 @dw_ate_utf() !dbg !29 {
entry:
  ret i32 16, !dbg !30
}

define ptr @create_debug_config(i64 %0, i64 %1) !dbg !31 {
entry:
  %level = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %level, align 8, !dbg !30
  %format = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %format, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %level1 = load i64, ptr %level, align 8, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %level1, ptr %field, align 8, !dbg !32
  %format2 = load i64, ptr %format, align 8, !dbg !32
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %format2, ptr %field3, align 8, !dbg !32
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 0, ptr %field5, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

declare noalias ptr @malloc(i32)

define ptr @create_debug_context(ptr %0) !dbg !33 {
entry:
  %config = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %config, align 8, !dbg !32
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %config1 = load ptr, ptr %config, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %v.i64, ptr %field, align 8, !dbg !34
  %call = call i64 @List.new(), !dbg !34
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 %call, ptr %field2, align 8, !dbg !34
  %call3 = call i64 @List.new(), !dbg !34
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 %call3, ptr %field4, align 8, !dbg !34
  %call5 = call i64 @List.new(), !dbg !34
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 %call5, ptr %field6, align 8, !dbg !34
  %call7 = call i64 @List.new(), !dbg !34
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !34
  store i64 %call7, ptr %field8, align 8, !dbg !34
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !34
  store i64 0, ptr %field9, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

declare i64 @List.new()

define internal i64 @alloc_scope_id(ptr %0) !dbg !35 {
entry:
  %ctx = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !38
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !38
  %next_scope_id = load i64, ptr %field, align 8, !dbg !38
  %id = alloca i64, align 8, !dbg !38
  store i64 %next_scope_id, ptr %id, align 8, !dbg !38
    #dbg_declare(ptr %id, !37, !DIExpression(), !39)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !40
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !40
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !40
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !40
  %next_scope_id6 = load i64, ptr %field5, align 8, !dbg !40
  %add = add i64 %next_scope_id6, 1, !dbg !40
  %ctx7 = load ptr, ptr %ctx, align 8, !dbg !40
  %v.i648 = ptrtoint ptr %ctx7 to i64, !dbg !40
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !40
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !40
  store i64 %add, ptr %field10, align 8, !dbg !40
  ret i64 %next_scope_id, !dbg !41
}

define i64 @add_compile_unit(ptr %0, ptr %1, ptr %2) !dbg !42 {
entry:
  %ctx = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %ctx, align 8, !dbg !41
  %file = alloca ptr, align 8, !dbg !41
  store ptr %1, ptr %file, align 8, !dbg !41
  %dir = alloca ptr, align 8, !dbg !41
  store ptr %2, ptr %dir, align 8, !dbg !41
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !45
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !45
  %call = call i64 @alloc_scope_id(ptr %a.ptr), !dbg !45
  %id = alloca i64, align 8, !dbg !45
  store i64 %call, ptr %id, align 8, !dbg !45
    #dbg_declare(ptr %id, !44, !DIExpression(), !46)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !45
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !45
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %scopes = load i64, ptr %field, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %call, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 -1, ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 0, ptr %field6, align 8, !dbg !45
  %file7 = load ptr, ptr %file, align 8, !dbg !45
  %v.i648 = ptrtoint ptr %file7 to i64, !dbg !45
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %v.i648, ptr %field9, align 8, !dbg !45
  %dir10 = load ptr, ptr %dir, align 8, !dbg !45
  %v.i6411 = ptrtoint ptr %dir10 to i64, !dbg !45
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 %v.i6411, ptr %field12, align 8, !dbg !45
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 0, ptr %field13, align 8, !dbg !45
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !45
  store i64 0, ptr %field14, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %call15 = call i64 @List.push(i64 %scopes, i64 %struct.i64), !dbg !45
  ret i64 %call, !dbg !47
}

declare i64 @List.push(i64, i64)

define i64 @add_function_scope(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !48 {
entry:
  %ctx = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %ctx, align 8, !dbg !47
  %name = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %name, align 8, !dbg !47
  %file = alloca ptr, align 8, !dbg !47
  store ptr %2, ptr %file, align 8, !dbg !47
  %line = alloca i64, align 8, !dbg !47
  store i64 %3, ptr %line, align 8, !dbg !47
  %parent = alloca i64, align 8, !dbg !47
  store i64 %4, ptr %parent, align 8, !dbg !47
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !51
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %call = call i64 @alloc_scope_id(ptr %a.ptr), !dbg !51
  %id = alloca i64, align 8, !dbg !51
  store i64 %call, ptr %id, align 8, !dbg !51
    #dbg_declare(ptr %id, !50, !DIExpression(), !52)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !51
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !51
  %scopes = load i64, ptr %field, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %call, ptr %field4, align 8, !dbg !51
  %parent5 = load i64, ptr %parent, align 8, !dbg !51
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %parent5, ptr %field6, align 8, !dbg !51
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 1, ptr %field7, align 8, !dbg !51
  %name8 = load ptr, ptr %name, align 8, !dbg !51
  %v.i649 = ptrtoint ptr %name8 to i64, !dbg !51
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 %v.i649, ptr %field10, align 8, !dbg !51
  %file11 = load ptr, ptr %file, align 8, !dbg !51
  %v.i6412 = ptrtoint ptr %file11 to i64, !dbg !51
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 %v.i6412, ptr %field13, align 8, !dbg !51
  %line14 = load i64, ptr %line, align 8, !dbg !51
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 %line14, ptr %field15, align 8, !dbg !51
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !51
  store i64 0, ptr %field16, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %call17 = call i64 @List.push(i64 %scopes, i64 %struct.i64), !dbg !51
  ret i64 %call, !dbg !53
}

define i64 @add_block_scope(ptr %0, i64 %1, i64 %2) !dbg !54 {
entry:
  %ctx = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %ctx, align 8, !dbg !53
  %parent = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %parent, align 8, !dbg !53
  %line = alloca i64, align 8, !dbg !53
  store i64 %2, ptr %line, align 8, !dbg !53
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !57
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %call = call i64 @alloc_scope_id(ptr %a.ptr), !dbg !57
  %id = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %id, align 8, !dbg !57
    #dbg_declare(ptr %id, !56, !DIExpression(), !58)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !57
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !57
  %scopes = load i64, ptr %field, align 8, !dbg !57
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !57
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !57
  store i64 %call, ptr %field4, align 8, !dbg !57
  %parent5 = load i64, ptr %parent, align 8, !dbg !57
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !57
  store i64 %parent5, ptr %field6, align 8, !dbg !57
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !57
  store i64 2, ptr %field7, align 8, !dbg !57
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !57
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !57
  %line10 = load i64, ptr %line, align 8, !dbg !57
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !57
  store i64 %line10, ptr %field11, align 8, !dbg !57
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !57
  store i64 0, ptr %field12, align 8, !dbg !57
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !57
  %call13 = call i64 @List.push(i64 %scopes, i64 %struct.i64), !dbg !57
  ret i64 %call, !dbg !59
}

define i64 @add_lexical_scope(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !60 {
entry:
  %ctx = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %ctx, align 8, !dbg !59
  %parent = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %parent, align 8, !dbg !59
  %start = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %start, align 8, !dbg !59
  %end_line = alloca i64, align 8, !dbg !59
  store i64 %3, ptr %end_line, align 8, !dbg !59
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !63
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %call = call i64 @alloc_scope_id(ptr %a.ptr), !dbg !63
  %id = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %id, align 8, !dbg !63
    #dbg_declare(ptr %id, !62, !DIExpression(), !64)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !63
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !63
  %scopes = load i64, ptr %field, align 8, !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !63
  store i64 %call, ptr %field4, align 8, !dbg !63
  %parent5 = load i64, ptr %parent, align 8, !dbg !63
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !63
  store i64 %parent5, ptr %field6, align 8, !dbg !63
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !63
  store i64 3, ptr %field7, align 8, !dbg !63
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !63
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !63
  %start10 = load i64, ptr %start, align 8, !dbg !63
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !63
  store i64 %start10, ptr %field11, align 8, !dbg !63
  %end_line12 = load i64, ptr %end_line, align 8, !dbg !63
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !63
  store i64 %end_line12, ptr %field13, align 8, !dbg !63
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !63
  %call14 = call i64 @List.push(i64 %scopes, i64 %struct.i64), !dbg !63
  ret i64 %call, !dbg !65
}

define void @register_type(ptr %0, ptr %1) !dbg !66 {
entry:
  %ctx = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %ctx, align 8, !dbg !65
  %dt = alloca ptr, align 8, !dbg !65
  store ptr %1, ptr %dt, align 8, !dbg !65
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !65
  %types = load i64, ptr %field, align 8, !dbg !65
  %dt2 = load ptr, ptr %dt, align 8, !dbg !65
  %v.i643 = ptrtoint ptr %dt2 to i64, !dbg !65
  %call = call i64 @List.push(i64 %types, i64 %v.i643), !dbg !65
  ret void, !dbg !65
}

define void @register_variable(ptr %0, ptr %1) !dbg !67 {
entry:
  %ctx = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %ctx, align 8, !dbg !65
  %dv = alloca ptr, align 8, !dbg !65
  store ptr %1, ptr %dv, align 8, !dbg !65
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !65
  %variables = load i64, ptr %field, align 8, !dbg !65
  %dv2 = load ptr, ptr %dv, align 8, !dbg !65
  %v.i643 = ptrtoint ptr %dv2 to i64, !dbg !65
  %call = call i64 @List.push(i64 %variables, i64 %v.i643), !dbg !65
  ret void, !dbg !65
}

define void @add_location(ptr %0, ptr %1) !dbg !68 {
entry:
  %ctx = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %ctx, align 8, !dbg !65
  %loc = alloca ptr, align 8, !dbg !65
  store ptr %1, ptr %loc, align 8, !dbg !65
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !65
  %locations = load i64, ptr %field, align 8, !dbg !65
  %loc2 = load ptr, ptr %loc, align 8, !dbg !65
  %v.i643 = ptrtoint ptr %loc2 to i64, !dbg !65
  %call = call i64 @List.push(i64 %locations, i64 %v.i643), !dbg !65
  ret void, !dbg !65
}

define internal ptr @dwarf_encoding_name(i32 %0) !dbg !69 {
entry:
  %enc = alloca i64, align 8, !dbg !65
  %p.nat = sext i32 %0 to i64, !dbg !65
  store i64 %p.nat, ptr %enc, align 8, !dbg !65
  %enc1 = load i64, ptr %enc, align 8, !dbg !65
  %eq = icmp eq i64 %enc1, 2, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %enc2 = load i64, ptr %enc, align 8, !dbg !70
  %eq3 = icmp eq i64 %enc2, 4, !dbg !70
  %eq.i644 = zext i1 %eq3 to i64, !dbg !70
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !70
  br i1 %cond5, label %then6, label %else7, !dbg !70

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !71

else7:                                            ; preds = %merge
  br label %merge8, !dbg !71

merge8:                                           ; preds = %else7
  %enc9 = load i64, ptr %enc, align 8, !dbg !71
  %eq10 = icmp eq i64 %enc9, 5, !dbg !71
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !71
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !71
  br i1 %cond12, label %then13, label %else14, !dbg !71

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !72

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !72

merge15:                                          ; preds = %else14
  %enc16 = load i64, ptr %enc, align 8, !dbg !72
  %eq17 = icmp eq i64 %enc16, 7, !dbg !72
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !72
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !72
  br i1 %cond19, label %then20, label %else21, !dbg !72

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !73

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !73

merge22:                                          ; preds = %else21
  %enc23 = load i64, ptr %enc, align 8, !dbg !73
  %eq24 = icmp eq i64 %enc23, 16, !dbg !73
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !73
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !73
  br i1 %cond26, label %then27, label %else28, !dbg !73

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !74

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !74

merge29:                                          ; preds = %else28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !75
}

define ptr @emit_compile_unit_di(ptr %0) !dbg !76 {
entry:
  %ctx = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %ctx, align 8, !dbg !75
  %file_name = alloca ptr, align 8, !dbg !84
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %file_name, align 8, !dbg !84
    #dbg_declare(ptr %file_name, !78, !DIExpression(), !85)
  %dir_path = alloca ptr, align 8, !dbg !86
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %dir_path, align 8, !dbg !86
    #dbg_declare(ptr %dir_path, !79, !DIExpression(), !87)
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !88
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !88
  %scopes = load i64, ptr %field, align 8, !dbg !88
  %call = call i64 @List.len(i64 %scopes), !dbg !88
  %i = alloca i64, align 8, !dbg !88
  store i64 0, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !88
  %cmp = icmp slt i64 %i2, %call, !dbg !88
  br i1 %cmp, label %for.body, label %for.end, !dbg !88

for.body:                                         ; preds = %for.cond
  %ctx3 = load ptr, ptr %ctx, align 8, !dbg !88
  %v.i644 = ptrtoint ptr %ctx3 to i64, !dbg !88
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !88
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !88
  %scopes7 = load i64, ptr %field6, align 8, !dbg !88
  %i8 = load i64, ptr %i, align 8, !dbg !88
  %idx = call i64 @List.__index(i64 %scopes7, i64 %i8), !dbg !88
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !88
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !88
  %kind = load i64, ptr %field10, align 8, !dbg !88
  %eq = icmp eq i64 %kind, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !89
  %i.next = add i64 %i.cur, 1, !dbg !89
  store i64 %i.next, ptr %i, align 8, !dbg !89
  br label %for.cond, !dbg !89

for.end:                                          ; preds = %for.cond
  %opt_str = alloca ptr, align 8, !dbg !90
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %opt_str, align 8, !dbg !90
    #dbg_declare(ptr %opt_str, !80, !DIExpression(), !91)
  %ctx29 = load ptr, ptr %ctx, align 8, !dbg !90
  %v.i6430 = ptrtoint ptr %ctx29 to i64, !dbg !90
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !90
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !90
  %config = load i64, ptr %field32, align 8, !dbg !90
  %s.ptr33 = inttoptr i64 %config to ptr, !dbg !90
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !90
  %opt_level = load i64, ptr %field34, align 8, !dbg !90
  %gt = icmp sgt i64 %opt_level, 0, !dbg !90
  %gt.i64 = zext i1 %gt to i64, !dbg !90
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !90
  br i1 %cond35, label %then36, label %else37, !dbg !90

then:                                             ; preds = %for.body
  %ctx11 = load ptr, ptr %ctx, align 8, !dbg !92
  %v.i6412 = ptrtoint ptr %ctx11 to i64, !dbg !92
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !92
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !92
  %scopes15 = load i64, ptr %field14, align 8, !dbg !92
  %i16 = load i64, ptr %i, align 8, !dbg !92
  %idx17 = call i64 @List.__index(i64 %scopes15, i64 %i16), !dbg !92
  %s.ptr18 = inttoptr i64 %idx17 to ptr, !dbg !92
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !92
  %name = load i64, ptr %field19, align 8, !dbg !92
  store i64 %name, ptr %file_name, align 8, !dbg !92
  %ctx20 = load ptr, ptr %ctx, align 8, !dbg !89
  %v.i6421 = ptrtoint ptr %ctx20 to i64, !dbg !89
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !89
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !89
  %scopes24 = load i64, ptr %field23, align 8, !dbg !89
  %i25 = load i64, ptr %i, align 8, !dbg !89
  %idx26 = call i64 @List.__index(i64 %scopes24, i64 %i25), !dbg !89
  %s.ptr27 = inttoptr i64 %idx26 to ptr, !dbg !89
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !89
  %file_path = load i64, ptr %field28, align 8, !dbg !89
  store i64 %file_path, ptr %dir_path, align 8, !dbg !89
  br label %merge, !dbg !89

else:                                             ; preds = %for.body
  br label %merge, !dbg !89

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %file_path, %then ], [ 0, %else ], !dbg !89
  br label %for.inc, !dbg !89

then36:                                           ; preds = %for.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %opt_str, align 8, !dbg !93
  br label %merge38, !dbg !93

else37:                                           ; preds = %for.end
  br label %merge38, !dbg !93

merge38:                                          ; preds = %else37, %then36
  %ifval39 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), %then36 ], [ 0, %else37 ], !dbg !93
  %emit_kind = alloca ptr, align 8, !dbg !94
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %emit_kind, align 8, !dbg !94
    #dbg_declare(ptr %emit_kind, !81, !DIExpression(), !95)
  %ctx40 = load ptr, ptr %ctx, align 8, !dbg !94
  %v.i6441 = ptrtoint ptr %ctx40 to i64, !dbg !94
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !94
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !94
  %config44 = load i64, ptr %field43, align 8, !dbg !94
  %s.ptr45 = inttoptr i64 %config44 to ptr, !dbg !94
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !94
  %level = load i64, ptr %field46, align 8, !dbg !94
  %match.res = alloca i64, align 8, !dbg !94
  store i64 0, ptr %match.res, align 8, !dbg !94
  %tag = and i64 %level, 255, !dbg !94
  %match.cmp = icmp eq i64 %tag, 1, !dbg !94
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !94

match.end:                                        ; preds = %match.arm50, %match.arm47, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !96
  %q = alloca i64, align 8, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !97
    #dbg_declare(ptr %q, !82, !DIExpression(), !98)
  %r = alloca ptr, align 8, !dbg !99
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %r, align 8, !dbg !99
    #dbg_declare(ptr %r, !83, !DIExpression(), !100)
  %r51 = load ptr, ptr %r, align 8, !dbg !101
  %concat = call ptr @__vela_string_concat(ptr %r51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !101
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !101
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !101
  %file_name54 = load ptr, ptr %file_name, align 8, !dbg !101
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6453, ptr %file_name54), !dbg !101
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !101
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !101
  %concat59 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !101
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6460, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !101
  %dir_path63 = load ptr, ptr %dir_path, align 8, !dbg !101
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6462, ptr %dir_path63), !dbg !101
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !101
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !101
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !101
  store i64 %concat.i6469, ptr %r, align 8, !dbg !101
  %r70 = load ptr, ptr %r, align 8, !dbg !102
  %concat71 = call ptr @__vela_string_concat(ptr %r70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !102
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !102
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !102
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !102
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !102
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !102
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !102
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !102
  store i64 %concat.i6478, ptr %r, align 8, !dbg !102
  %r79 = load ptr, ptr %r, align 8, !dbg !103
  %concat80 = call ptr @__vela_string_concat(ptr %r79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !103
  %opt_str82 = load ptr, ptr %opt_str, align 8, !dbg !103
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6481, ptr %opt_str82), !dbg !103
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !103
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !103
  %emit_kind87 = load ptr, ptr %emit_kind, align 8, !dbg !103
  %concat88 = call ptr @__vela_string_concat(i64 %concat.i6486, ptr %emit_kind87), !dbg !103
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !103
  %concat90 = call ptr @__vela_string_concat(i64 %concat.i6489, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !103
  store i64 %concat.i6491, ptr %r, align 8, !dbg !103
  %r92 = load ptr, ptr %r, align 8, !dbg !104
  %v.i6493 = ptrtoint ptr %r92 to i64, !dbg !104
  %ret.ptr = inttoptr i64 %v.i6493 to ptr, !dbg !104
  ret ptr %ret.ptr, !dbg !104

match.arm:                                        ; preds = %merge38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %emit_kind, align 8, !dbg !105
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !105
  br label %match.end, !dbg !105

match.next:                                       ; preds = %merge38
  %match.cmp48 = icmp eq i64 %tag, 2, !dbg !105
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !105

match.arm47:                                      ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %emit_kind, align 8, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !96
  br label %match.end, !dbg !96

match.next49:                                     ; preds = %match.next
  br label %match.arm50, !dbg !96

match.arm50:                                      ; preds = %match.next49
  br label %match.end, !dbg !96
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define ptr @emit_subprogram_di(ptr %0) !dbg !106 {
entry:
  %scope = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %scope, align 8, !dbg !104
  %q = alloca i64, align 8, !dbg !110
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !110
    #dbg_declare(ptr %q, !108, !DIExpression(), !111)
  %r = alloca ptr, align 8, !dbg !112
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !112
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !112
  %scope1 = load ptr, ptr %scope, align 8, !dbg !112
  %field = call i64 @DebugScope.__field_get_name(ptr %scope1), !dbg !112
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %field), !dbg !112
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !112
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !112
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !112
  store i64 %concat.i645, ptr %r, align 8, !dbg !112
    #dbg_declare(ptr %r, !109, !DIExpression(), !113)
  %r6 = load ptr, ptr %r, align 8, !dbg !114
  %concat7 = call ptr @__vela_string_concat(ptr %r6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !114
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !114
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !114
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !114
  store i64 %concat.i6410, ptr %r, align 8, !dbg !114
  %r11 = load ptr, ptr %r, align 8, !dbg !115
  %concat12 = call ptr @__vela_string_concat(ptr %r11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !115
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !115
  %scope16 = load ptr, ptr %scope, align 8, !dbg !115
  %field17 = call i64 @DebugScope.__field_get_file_path(ptr %scope16), !dbg !115
  %istr = call ptr @__vela_i64_to_string(i64 %field17), !dbg !115
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !115
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 %istr.i64), !dbg !115
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !115
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !115
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !115
  store i64 %concat.i6423, ptr %r, align 8, !dbg !115
  %r24 = load ptr, ptr %r, align 8, !dbg !116
  %concat25 = call ptr @__vela_string_concat(ptr %r24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !116
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !116
  %scope27 = load ptr, ptr %scope, align 8, !dbg !116
  %field28 = call i64 @DebugScope.__field_get_start_line(ptr %scope27), !dbg !116
  %istr29 = call ptr @__vela_i64_to_string(i64 %field28), !dbg !116
  %istr.i6430 = ptrtoint ptr %istr29 to i64, !dbg !116
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 %istr.i6430), !dbg !116
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !116
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !116
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !116
  store i64 %concat.i6434, ptr %r, align 8, !dbg !116
  %r35 = load ptr, ptr %r, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %r35 to i64, !dbg !117
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  ret ptr %ret.ptr, !dbg !117
}

define ptr @emit_type_di(ptr %0) !dbg !118 {
entry:
  %dt = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %dt, align 8, !dbg !117
  %q = alloca i64, align 8, !dbg !122
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !122
    #dbg_declare(ptr %q, !120, !DIExpression(), !123)
  %dt1 = load ptr, ptr %dt, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %dt1 to i64, !dbg !122
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !122
  %kind = load i64, ptr %field, align 8, !dbg !122
  %eq = icmp eq i64 %kind, 0, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  %cond = trunc i64 %eq.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  %dt2 = load ptr, ptr %dt, align 8, !dbg !124
  %v.i643 = ptrtoint ptr %dt2 to i64, !dbg !124
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !124
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !124
  %encoding = load i64, ptr %field5, align 8, !dbg !124
  %a.i32 = trunc i64 %encoding to i32, !dbg !124
  %call = call ptr @dwarf_encoding_name(i32 %a.i32), !dbg !124
  %r.nat = ptrtoint ptr %call to i64, !dbg !124
  %enc = alloca i64, align 8, !dbg !124
  store i64 %r.nat, ptr %enc, align 8, !dbg !124
    #dbg_declare(ptr %enc, !121, !DIExpression(), !125)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !126
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !126
  %dt6 = load ptr, ptr %dt, align 8, !dbg !126
  %field7 = call i64 @DebugType.__field_get_name(ptr %dt6), !dbg !126
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %field7), !dbg !126
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !126
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !126
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !126
  %dt14 = load ptr, ptr %dt, align 8, !dbg !126
  %field15 = call i64 @DebugType.__field_get_size_bits(ptr %dt14), !dbg !126
  %istr = call ptr @__vela_i64_to_string(i64 %field15), !dbg !126
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !126
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %istr.i64), !dbg !126
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !126
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !126
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %r.nat), !dbg !126
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !126
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !126
  %ret.ptr = inttoptr i64 %concat.i6423 to ptr, !dbg !126
  ret ptr %ret.ptr, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %dt24 = load ptr, ptr %dt, align 8, !dbg !126
  %v.i6425 = ptrtoint ptr %dt24 to i64, !dbg !126
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !126
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !126
  %kind28 = load i64, ptr %field27, align 8, !dbg !126
  %eq29 = icmp eq i64 %kind28, 1, !dbg !126
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !126
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !126
  br i1 %cond31, label %then32, label %else33, !dbg !126

then32:                                           ; preds = %merge
  %concat35 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !127
  %dt37 = load ptr, ptr %dt, align 8, !dbg !127
  %field38 = call i64 @DebugType.__field_get_name(ptr %dt37), !dbg !127
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 %field38), !dbg !127
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !127
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !127
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !127
  %dt45 = load ptr, ptr %dt, align 8, !dbg !127
  %field46 = call i64 @DebugType.__field_get_size_bits(ptr %dt45), !dbg !127
  %istr47 = call ptr @__vela_i64_to_string(i64 %field46), !dbg !127
  %istr.i6448 = ptrtoint ptr %istr47 to i64, !dbg !127
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 %istr.i6448), !dbg !127
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !127
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !127
  %dt53 = load ptr, ptr %dt, align 8, !dbg !127
  %field54 = call i64 @DebugType.__field_get_align_bits(ptr %dt53), !dbg !127
  %istr55 = call ptr @__vela_i64_to_string(i64 %field54), !dbg !127
  %istr.i6456 = ptrtoint ptr %istr55 to i64, !dbg !127
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 %istr.i6456), !dbg !127
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !127
  %concat59 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !127
  %ret.ptr61 = inttoptr i64 %concat.i6460 to ptr, !dbg !127
  ret ptr %ret.ptr61, !dbg !127

else33:                                           ; preds = %merge
  br label %merge34, !dbg !127

merge34:                                          ; preds = %else33
  %dt62 = load ptr, ptr %dt, align 8, !dbg !127
  %v.i6463 = ptrtoint ptr %dt62 to i64, !dbg !127
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !127
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !127
  %kind66 = load i64, ptr %field65, align 8, !dbg !127
  %eq67 = icmp eq i64 %kind66, 2, !dbg !127
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !127
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !127
  br i1 %cond69, label %then70, label %else71, !dbg !127

then70:                                           ; preds = %merge34
  %concat73 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !128
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !128
  %dt75 = load ptr, ptr %dt, align 8, !dbg !128
  %field76 = call i64 @DebugType.__field_get_name(ptr %dt75), !dbg !128
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 %field76), !dbg !128
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !128
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i6478, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !128
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !128
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !128
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !128
  %dt83 = load ptr, ptr %dt, align 8, !dbg !128
  %field84 = call i64 @DebugType.__field_get_size_bits(ptr %dt83), !dbg !128
  %istr85 = call ptr @__vela_i64_to_string(i64 %field84), !dbg !128
  %istr.i6486 = ptrtoint ptr %istr85 to i64, !dbg !128
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 %istr.i6486), !dbg !128
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !128
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !128
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !128
  %ret.ptr91 = inttoptr i64 %concat.i6490 to ptr, !dbg !128
  ret ptr %ret.ptr91, !dbg !128

else71:                                           ; preds = %merge34
  br label %merge72, !dbg !128

merge72:                                          ; preds = %else71
  %dt92 = load ptr, ptr %dt, align 8, !dbg !128
  %v.i6493 = ptrtoint ptr %dt92 to i64, !dbg !128
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !128
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 1, !dbg !128
  %kind96 = load i64, ptr %field95, align 8, !dbg !128
  %eq97 = icmp eq i64 %kind96, 3, !dbg !128
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !128
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !128
  br i1 %cond99, label %then100, label %else101, !dbg !128

then100:                                          ; preds = %merge72
  %concat103 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !129
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !129
  %dt105 = load ptr, ptr %dt, align 8, !dbg !129
  %field106 = call i64 @DebugType.__field_get_name(ptr %dt105), !dbg !129
  %concat107 = call ptr @__vela_string_concat(i64 %concat.i64104, i64 %field106), !dbg !129
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !129
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !129
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !129
  %concat111 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !129
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !129
  %dt113 = load ptr, ptr %dt, align 8, !dbg !129
  %field114 = call i64 @DebugType.__field_get_size_bits(ptr %dt113), !dbg !129
  %istr115 = call ptr @__vela_i64_to_string(i64 %field114), !dbg !129
  %istr.i64116 = ptrtoint ptr %istr115 to i64, !dbg !129
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64112, i64 %istr.i64116), !dbg !129
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !129
  %concat119 = call ptr @__vela_string_concat(i64 %concat.i64118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !129
  %concat.i64120 = ptrtoint ptr %concat119 to i64, !dbg !129
  %ret.ptr121 = inttoptr i64 %concat.i64120 to ptr, !dbg !129
  ret ptr %ret.ptr121, !dbg !129

else101:                                          ; preds = %merge72
  br label %merge102, !dbg !129

merge102:                                         ; preds = %else101
  %dt122 = load ptr, ptr %dt, align 8, !dbg !129
  %v.i64123 = ptrtoint ptr %dt122 to i64, !dbg !129
  %s.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !129
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 1, !dbg !129
  %kind126 = load i64, ptr %field125, align 8, !dbg !129
  %eq127 = icmp eq i64 %kind126, 4, !dbg !129
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !129
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !129
  br i1 %cond129, label %then130, label %else131, !dbg !129

then130:                                          ; preds = %merge102
  %concat133 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !130
  %concat.i64134 = ptrtoint ptr %concat133 to i64, !dbg !130
  %dt135 = load ptr, ptr %dt, align 8, !dbg !130
  %field136 = call i64 @DebugType.__field_get_name(ptr %dt135), !dbg !130
  %concat137 = call ptr @__vela_string_concat(i64 %concat.i64134, i64 %field136), !dbg !130
  %concat.i64138 = ptrtoint ptr %concat137 to i64, !dbg !130
  %concat139 = call ptr @__vela_string_concat(i64 %concat.i64138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !130
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !130
  %concat141 = call ptr @__vela_string_concat(i64 %concat.i64140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !130
  %concat.i64142 = ptrtoint ptr %concat141 to i64, !dbg !130
  %dt143 = load ptr, ptr %dt, align 8, !dbg !130
  %field144 = call i64 @DebugType.__field_get_size_bits(ptr %dt143), !dbg !130
  %istr145 = call ptr @__vela_i64_to_string(i64 %field144), !dbg !130
  %istr.i64146 = ptrtoint ptr %istr145 to i64, !dbg !130
  %concat147 = call ptr @__vela_string_concat(i64 %concat.i64142, i64 %istr.i64146), !dbg !130
  %concat.i64148 = ptrtoint ptr %concat147 to i64, !dbg !130
  %concat149 = call ptr @__vela_string_concat(i64 %concat.i64148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !130
  %concat.i64150 = ptrtoint ptr %concat149 to i64, !dbg !130
  %ret.ptr151 = inttoptr i64 %concat.i64150 to ptr, !dbg !130
  ret ptr %ret.ptr151, !dbg !130

else131:                                          ; preds = %merge102
  br label %merge132, !dbg !130

merge132:                                         ; preds = %else131
  %dt152 = load ptr, ptr %dt, align 8, !dbg !130
  %v.i64153 = ptrtoint ptr %dt152 to i64, !dbg !130
  %s.ptr154 = inttoptr i64 %v.i64153 to ptr, !dbg !130
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 1, !dbg !130
  %kind156 = load i64, ptr %field155, align 8, !dbg !130
  %eq157 = icmp eq i64 %kind156, 5, !dbg !130
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !130
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !130
  br i1 %cond159, label %then160, label %else161, !dbg !130

then160:                                          ; preds = %merge132
  %concat163 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !131
  %concat.i64164 = ptrtoint ptr %concat163 to i64, !dbg !131
  %dt165 = load ptr, ptr %dt, align 8, !dbg !131
  %field166 = call i64 @DebugType.__field_get_name(ptr %dt165), !dbg !131
  %concat167 = call ptr @__vela_string_concat(i64 %concat.i64164, i64 %field166), !dbg !131
  %concat.i64168 = ptrtoint ptr %concat167 to i64, !dbg !131
  %concat169 = call ptr @__vela_string_concat(i64 %concat.i64168, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !131
  %concat.i64170 = ptrtoint ptr %concat169 to i64, !dbg !131
  %concat171 = call ptr @__vela_string_concat(i64 %concat.i64170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !131
  %concat.i64172 = ptrtoint ptr %concat171 to i64, !dbg !131
  %ret.ptr173 = inttoptr i64 %concat.i64172 to ptr, !dbg !131
  ret ptr %ret.ptr173, !dbg !131

else161:                                          ; preds = %merge132
  br label %merge162, !dbg !131

merge162:                                         ; preds = %else161
  %concat174 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64175 = ptrtoint ptr %concat174 to i64, !dbg !132
  %dt176 = load ptr, ptr %dt, align 8, !dbg !132
  %field177 = call i64 @DebugType.__field_get_name(ptr %dt176), !dbg !132
  %concat178 = call ptr @__vela_string_concat(i64 %concat.i64175, i64 %field177), !dbg !132
  %concat.i64179 = ptrtoint ptr %concat178 to i64, !dbg !132
  %concat180 = call ptr @__vela_string_concat(i64 %concat.i64179, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64181 = ptrtoint ptr %concat180 to i64, !dbg !132
  %concat182 = call ptr @__vela_string_concat(i64 %concat.i64181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64183 = ptrtoint ptr %concat182 to i64, !dbg !132
  %dt184 = load ptr, ptr %dt, align 8, !dbg !132
  %field185 = call i64 @DebugType.__field_get_size_bits(ptr %dt184), !dbg !132
  %istr186 = call ptr @__vela_i64_to_string(i64 %field185), !dbg !132
  %istr.i64187 = ptrtoint ptr %istr186 to i64, !dbg !132
  %concat188 = call ptr @__vela_string_concat(i64 %concat.i64183, i64 %istr.i64187), !dbg !132
  %concat.i64189 = ptrtoint ptr %concat188 to i64, !dbg !132
  %concat190 = call ptr @__vela_string_concat(i64 %concat.i64189, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64191 = ptrtoint ptr %concat190 to i64, !dbg !132
  %ret.ptr192 = inttoptr i64 %concat.i64191 to ptr, !dbg !132
  ret ptr %ret.ptr192, !dbg !132
}

define ptr @emit_location_di(ptr %0) !dbg !133 {
entry:
  %loc = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %loc, align 8, !dbg !132
  %loc1 = load ptr, ptr %loc, align 8, !dbg !134
  %field = call i64 @SourceLocation.__field_get_line(ptr %loc1), !dbg !134
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !134
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !134
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !134
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !134
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !134
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !134
  %loc4 = load ptr, ptr %loc, align 8, !dbg !134
  %field5 = call i64 @SourceLocation.__field_get_column(ptr %loc4), !dbg !134
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !134
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !134
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !134
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !134
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !134
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !134
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !134
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !134
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !134
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !134
  %ret.ptr = inttoptr i64 %concat.i6415 to ptr, !dbg !134
  ret ptr %ret.ptr, !dbg !134
}

define ptr @emit_dwarf_metadata(ptr %0) !dbg !135 {
entry:
  %ctx = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %ctx, align 8, !dbg !134
  %result = alloca ptr, align 8, !dbg !139
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !139
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %call = call ptr @emit_compile_unit_di(ptr %a.ptr), !dbg !139
  %r.nat = ptrtoint ptr %call to i64, !dbg !139
  store i64 %r.nat, ptr %result, align 8, !dbg !139
    #dbg_declare(ptr %result, !137, !DIExpression(), !140)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !141
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !141
  %scopes = load i64, ptr %field, align 8, !dbg !141
  %call4 = call i64 @List.len(i64 %scopes), !dbg !141
  %i = alloca i64, align 8, !dbg !141
  store i64 0, ptr %i, align 8, !dbg !141
  br label %for.cond, !dbg !141

for.cond:                                         ; preds = %for.inc, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !141
  %cmp = icmp slt i64 %i5, %call4, !dbg !141
  br i1 %cmp, label %for.body, label %for.end, !dbg !141

for.body:                                         ; preds = %for.cond
  %ctx6 = load ptr, ptr %ctx, align 8, !dbg !141
  %v.i647 = ptrtoint ptr %ctx6 to i64, !dbg !141
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !141
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !141
  %scopes10 = load i64, ptr %field9, align 8, !dbg !141
  %i11 = load i64, ptr %i, align 8, !dbg !141
  %idx = call i64 @List.__index(i64 %scopes10, i64 %i11), !dbg !141
  %s.ptr12 = inttoptr i64 %idx to ptr, !dbg !141
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !141
  %kind = load i64, ptr %field13, align 8, !dbg !141
  %eq = icmp eq i64 %kind, 1, !dbg !141
  %eq.i64 = zext i1 %eq to i64, !dbg !141
  %cond = trunc i64 %eq.i64 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !142
  %i.next = add i64 %i.cur, 1, !dbg !142
  store i64 %i.next, ptr %i, align 8, !dbg !142
  br label %for.cond, !dbg !142

for.end:                                          ; preds = %for.cond
  %include_types = alloca i64, align 8, !dbg !143
  store i64 1, ptr %include_types, align 8, !dbg !143
    #dbg_declare(ptr %include_types, !138, !DIExpression(), !144)
  %ctx17 = load ptr, ptr %ctx, align 8, !dbg !143
  %v.i6418 = ptrtoint ptr %ctx17 to i64, !dbg !143
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !143
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !143
  %config = load i64, ptr %field20, align 8, !dbg !143
  %s.ptr21 = inttoptr i64 %config to ptr, !dbg !143
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !143
  %level = load i64, ptr %field22, align 8, !dbg !143
  %match.res = alloca i64, align 8, !dbg !143
  store i64 0, ptr %match.res, align 8, !dbg !143
  %tag = and i64 %level, 255, !dbg !143
  %match.cmp = icmp eq i64 %tag, 1, !dbg !143
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !143

then:                                             ; preds = %for.body
  %result14 = load ptr, ptr %result, align 8, !dbg !142
  %concat = call ptr @__vela_string_concat(ptr %result14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !142
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !142
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !142
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !142
  store i64 %concat.i6416, ptr %result, align 8, !dbg !142
  br label %merge, !dbg !142

else:                                             ; preds = %for.body
  br label %merge, !dbg !142

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6416, %then ], [ 0, %else ], !dbg !142
  br label %for.inc, !dbg !142

match.end:                                        ; preds = %match.arm26, %match.arm23, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !145
  %include_types27 = load i64, ptr %include_types, align 8, !dbg !145
  %cond28 = trunc i64 %include_types27 to i1, !dbg !145
  br i1 %cond28, label %then29, label %else30, !dbg !145

match.arm:                                        ; preds = %for.end
  store i64 0, ptr %include_types, align 8, !dbg !146
  store i64 0, ptr %match.res, align 8, !dbg !146
  br label %match.end, !dbg !146

match.next:                                       ; preds = %for.end
  %match.cmp24 = icmp eq i64 %tag, 2, !dbg !146
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !146

match.arm23:                                      ; preds = %match.next
  store i64 0, ptr %include_types, align 8, !dbg !145
  store i64 0, ptr %match.res, align 8, !dbg !145
  br label %match.end, !dbg !145

match.next25:                                     ; preds = %match.next
  br label %match.arm26, !dbg !145

match.arm26:                                      ; preds = %match.next25
  br label %match.end, !dbg !145

then29:                                           ; preds = %match.end
  %ctx32 = load ptr, ptr %ctx, align 8, !dbg !147
  %v.i6433 = ptrtoint ptr %ctx32 to i64, !dbg !147
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !147
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !147
  %types = load i64, ptr %field35, align 8, !dbg !147
  %call36 = call i64 @List.len(i64 %types), !dbg !147
  %i37 = alloca i64, align 8, !dbg !147
  store i64 0, ptr %i37, align 8, !dbg !147
  br label %for.cond38, !dbg !147

else30:                                           ; preds = %match.end
  br label %merge31, !dbg !148

merge31:                                          ; preds = %else30, %for.end41
  %ifval51 = phi i64 [ 0, %for.end41 ], [ 0, %else30 ], !dbg !148
  %ctx52 = load ptr, ptr %ctx, align 8, !dbg !149
  %v.i6453 = ptrtoint ptr %ctx52 to i64, !dbg !149
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !149
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 4, !dbg !149
  %locations = load i64, ptr %field55, align 8, !dbg !149
  %call56 = call i64 @List.len(i64 %locations), !dbg !149
  %i57 = alloca i64, align 8, !dbg !149
  store i64 0, ptr %i57, align 8, !dbg !149
  br label %for.cond58, !dbg !149

for.cond38:                                       ; preds = %for.inc40, %then29
  %i42 = load i64, ptr %i37, align 8, !dbg !147
  %cmp43 = icmp slt i64 %i42, %call36, !dbg !147
  br i1 %cmp43, label %for.body39, label %for.end41, !dbg !147

for.body39:                                       ; preds = %for.cond38
  %result44 = load ptr, ptr %result, align 8, !dbg !148
  %concat45 = call ptr @__vela_string_concat(ptr %result44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !148
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !148
  store i64 %concat.i6448, ptr %result, align 8, !dbg !148
  br label %for.inc40, !dbg !148

for.inc40:                                        ; preds = %for.body39
  %i.cur49 = load i64, ptr %i37, align 8, !dbg !148
  %i.next50 = add i64 %i.cur49, 1, !dbg !148
  store i64 %i.next50, ptr %i37, align 8, !dbg !148
  br label %for.cond38, !dbg !148

for.end41:                                        ; preds = %for.cond38
  br label %merge31, !dbg !148

for.cond58:                                       ; preds = %for.inc60, %merge31
  %i62 = load i64, ptr %i57, align 8, !dbg !149
  %cmp63 = icmp slt i64 %i62, %call56, !dbg !149
  br i1 %cmp63, label %for.body59, label %for.end61, !dbg !149

for.body59:                                       ; preds = %for.cond58
  %result64 = load ptr, ptr %result, align 8, !dbg !150
  %concat65 = call ptr @__vela_string_concat(ptr %result64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !150
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !150
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !150
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !150
  store i64 %concat.i6468, ptr %result, align 8, !dbg !150
  br label %for.inc60, !dbg !150

for.inc60:                                        ; preds = %for.body59
  %i.cur69 = load i64, ptr %i57, align 8, !dbg !150
  %i.next70 = add i64 %i.cur69, 1, !dbg !150
  store i64 %i.next70, ptr %i57, align 8, !dbg !150
  br label %for.cond58, !dbg !150

for.end61:                                        ; preds = %for.cond58
  %result71 = load ptr, ptr %result, align 8, !dbg !151
  %v.i6472 = ptrtoint ptr %result71 to i64, !dbg !151
  %ret.ptr = inttoptr i64 %v.i6472 to ptr, !dbg !151
  ret ptr %ret.ptr, !dbg !151
}

define i32 @dwarf_encoding(ptr %0) !dbg !152 {
entry:
  %type_name = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %type_name, align 8, !dbg !151
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !151
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !151
  %cond = trunc i64 %streq to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  ret i32 2, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !153
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !153
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !153
  %cond5 = trunc i64 %streq4 to i1, !dbg !153
  br i1 %cond5, label %then6, label %else7, !dbg !153

then6:                                            ; preds = %merge
  ret i32 5, !dbg !154

else7:                                            ; preds = %merge
  br label %merge8, !dbg !154

merge8:                                           ; preds = %else7
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !154
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !154
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !154
  %cond12 = trunc i64 %streq11 to i1, !dbg !154
  br i1 %cond12, label %then13, label %else14, !dbg !154

then13:                                           ; preds = %merge8
  ret i32 5, !dbg !155

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !155

merge15:                                          ; preds = %else14
  %type_name16 = load ptr, ptr %type_name, align 8, !dbg !155
  %v.i6417 = ptrtoint ptr %type_name16 to i64, !dbg !155
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !155
  %cond19 = trunc i64 %streq18 to i1, !dbg !155
  br i1 %cond19, label %then20, label %else21, !dbg !155

then20:                                           ; preds = %merge15
  ret i32 5, !dbg !156

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !156

merge22:                                          ; preds = %else21
  %type_name23 = load ptr, ptr %type_name, align 8, !dbg !156
  %v.i6424 = ptrtoint ptr %type_name23 to i64, !dbg !156
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !156
  %cond26 = trunc i64 %streq25 to i1, !dbg !156
  br i1 %cond26, label %then27, label %else28, !dbg !156

then27:                                           ; preds = %merge22
  ret i32 5, !dbg !157

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !157

merge29:                                          ; preds = %else28
  %type_name30 = load ptr, ptr %type_name, align 8, !dbg !157
  %v.i6431 = ptrtoint ptr %type_name30 to i64, !dbg !157
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !157
  %cond33 = trunc i64 %streq32 to i1, !dbg !157
  br i1 %cond33, label %then34, label %else35, !dbg !157

then34:                                           ; preds = %merge29
  ret i32 7, !dbg !158

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !158

merge36:                                          ; preds = %else35
  %type_name37 = load ptr, ptr %type_name, align 8, !dbg !158
  %v.i6438 = ptrtoint ptr %type_name37 to i64, !dbg !158
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !158
  %cond40 = trunc i64 %streq39 to i1, !dbg !158
  br i1 %cond40, label %then41, label %else42, !dbg !158

then41:                                           ; preds = %merge36
  ret i32 7, !dbg !159

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !159

merge43:                                          ; preds = %else42
  %type_name44 = load ptr, ptr %type_name, align 8, !dbg !159
  %v.i6445 = ptrtoint ptr %type_name44 to i64, !dbg !159
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !159
  %cond47 = trunc i64 %streq46 to i1, !dbg !159
  br i1 %cond47, label %then48, label %else49, !dbg !159

then48:                                           ; preds = %merge43
  ret i32 7, !dbg !160

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !160

merge50:                                          ; preds = %else49
  %type_name51 = load ptr, ptr %type_name, align 8, !dbg !160
  %v.i6452 = ptrtoint ptr %type_name51 to i64, !dbg !160
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !160
  %cond54 = trunc i64 %streq53 to i1, !dbg !160
  br i1 %cond54, label %then55, label %else56, !dbg !160

then55:                                           ; preds = %merge50
  ret i32 7, !dbg !161

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !161

merge57:                                          ; preds = %else56
  %type_name58 = load ptr, ptr %type_name, align 8, !dbg !161
  %v.i6459 = ptrtoint ptr %type_name58 to i64, !dbg !161
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !161
  %cond61 = trunc i64 %streq60 to i1, !dbg !161
  br i1 %cond61, label %then62, label %else63, !dbg !161

then62:                                           ; preds = %merge57
  ret i32 4, !dbg !162

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !162

merge64:                                          ; preds = %else63
  %type_name65 = load ptr, ptr %type_name, align 8, !dbg !162
  %v.i6466 = ptrtoint ptr %type_name65 to i64, !dbg !162
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !162
  %cond68 = trunc i64 %streq67 to i1, !dbg !162
  br i1 %cond68, label %then69, label %else70, !dbg !162

then69:                                           ; preds = %merge64
  ret i32 4, !dbg !163

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !163

merge71:                                          ; preds = %else70
  %type_name72 = load ptr, ptr %type_name, align 8, !dbg !163
  %v.i6473 = ptrtoint ptr %type_name72 to i64, !dbg !163
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !163
  %cond75 = trunc i64 %streq74 to i1, !dbg !163
  br i1 %cond75, label %then76, label %else77, !dbg !163

then76:                                           ; preds = %merge71
  ret i32 16, !dbg !164

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !164

merge78:                                          ; preds = %else77
  ret i32 5, !dbg !165
}

define i64 @type_size_bits(ptr %0) !dbg !166 {
entry:
  %type_name = alloca ptr, align 8, !dbg !165
  store ptr %0, ptr %type_name, align 8, !dbg !165
  %type_name1 = load ptr, ptr %type_name, align 8, !dbg !165
  %v.i64 = ptrtoint ptr %type_name1 to i64, !dbg !165
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !165
  %cond = trunc i64 %streq to i1, !dbg !165
  br i1 %cond, label %then, label %else, !dbg !165

then:                                             ; preds = %entry
  ret i64 8, !dbg !167

else:                                             ; preds = %entry
  br label %merge, !dbg !167

merge:                                            ; preds = %else
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !167
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !167
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !167
  %cond5 = trunc i64 %streq4 to i1, !dbg !167
  br i1 %cond5, label %then6, label %else7, !dbg !167

then6:                                            ; preds = %merge
  ret i64 8, !dbg !168

else7:                                            ; preds = %merge
  br label %merge8, !dbg !168

merge8:                                           ; preds = %else7
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !168
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !168
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !168
  %cond12 = trunc i64 %streq11 to i1, !dbg !168
  br i1 %cond12, label %then13, label %else14, !dbg !168

then13:                                           ; preds = %merge8
  ret i64 8, !dbg !169

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !169

merge15:                                          ; preds = %else14
  %type_name16 = load ptr, ptr %type_name, align 8, !dbg !169
  %v.i6417 = ptrtoint ptr %type_name16 to i64, !dbg !169
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !169
  %cond19 = trunc i64 %streq18 to i1, !dbg !169
  br i1 %cond19, label %then20, label %else21, !dbg !169

then20:                                           ; preds = %merge15
  ret i64 16, !dbg !170

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !170

merge22:                                          ; preds = %else21
  %type_name23 = load ptr, ptr %type_name, align 8, !dbg !170
  %v.i6424 = ptrtoint ptr %type_name23 to i64, !dbg !170
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !170
  %cond26 = trunc i64 %streq25 to i1, !dbg !170
  br i1 %cond26, label %then27, label %else28, !dbg !170

then27:                                           ; preds = %merge22
  ret i64 16, !dbg !171

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !171

merge29:                                          ; preds = %else28
  %type_name30 = load ptr, ptr %type_name, align 8, !dbg !171
  %v.i6431 = ptrtoint ptr %type_name30 to i64, !dbg !171
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !171
  %cond33 = trunc i64 %streq32 to i1, !dbg !171
  br i1 %cond33, label %then34, label %else35, !dbg !171

then34:                                           ; preds = %merge29
  ret i64 32, !dbg !172

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !172

merge36:                                          ; preds = %else35
  %type_name37 = load ptr, ptr %type_name, align 8, !dbg !172
  %v.i6438 = ptrtoint ptr %type_name37 to i64, !dbg !172
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !172
  %cond40 = trunc i64 %streq39 to i1, !dbg !172
  br i1 %cond40, label %then41, label %else42, !dbg !172

then41:                                           ; preds = %merge36
  ret i64 32, !dbg !173

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !173

merge43:                                          ; preds = %else42
  %type_name44 = load ptr, ptr %type_name, align 8, !dbg !173
  %v.i6445 = ptrtoint ptr %type_name44 to i64, !dbg !173
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !173
  %cond47 = trunc i64 %streq46 to i1, !dbg !173
  br i1 %cond47, label %then48, label %else49, !dbg !173

then48:                                           ; preds = %merge43
  ret i64 64, !dbg !174

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !174

merge50:                                          ; preds = %else49
  %type_name51 = load ptr, ptr %type_name, align 8, !dbg !174
  %v.i6452 = ptrtoint ptr %type_name51 to i64, !dbg !174
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !174
  %cond54 = trunc i64 %streq53 to i1, !dbg !174
  br i1 %cond54, label %then55, label %else56, !dbg !174

then55:                                           ; preds = %merge50
  ret i64 64, !dbg !175

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !175

merge57:                                          ; preds = %else56
  %type_name58 = load ptr, ptr %type_name, align 8, !dbg !175
  %v.i6459 = ptrtoint ptr %type_name58 to i64, !dbg !175
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !175
  %cond61 = trunc i64 %streq60 to i1, !dbg !175
  br i1 %cond61, label %then62, label %else63, !dbg !175

then62:                                           ; preds = %merge57
  ret i64 32, !dbg !176

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !176

merge64:                                          ; preds = %else63
  %type_name65 = load ptr, ptr %type_name, align 8, !dbg !176
  %v.i6466 = ptrtoint ptr %type_name65 to i64, !dbg !176
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !176
  %cond68 = trunc i64 %streq67 to i1, !dbg !176
  br i1 %cond68, label %then69, label %else70, !dbg !176

then69:                                           ; preds = %merge64
  ret i64 64, !dbg !177

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !177

merge71:                                          ; preds = %else70
  %type_name72 = load ptr, ptr %type_name, align 8, !dbg !177
  %v.i6473 = ptrtoint ptr %type_name72 to i64, !dbg !177
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !177
  %cond75 = trunc i64 %streq74 to i1, !dbg !177
  br i1 %cond75, label %then76, label %else77, !dbg !177

then76:                                           ; preds = %merge71
  ret i64 64, !dbg !178

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !178

merge78:                                          ; preds = %else77
  ret i64 0, !dbg !179
}

define internal i1 @scope_exists(ptr %0, i64 %1) !dbg !180 {
entry:
  %ctx = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %ctx, align 8, !dbg !179
  %target_id = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %target_id, align 8, !dbg !179
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !181
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !181
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !181
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !181
  %scopes = load i64, ptr %field, align 8, !dbg !181
  %call = call i64 @List.len(i64 %scopes), !dbg !181
  %j = alloca i64, align 8, !dbg !181
  store i64 0, ptr %j, align 8, !dbg !181
  br label %for.cond, !dbg !181

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %j, align 8, !dbg !181
  %cmp = icmp slt i64 %i, %call, !dbg !181
  br i1 %cmp, label %for.body, label %for.end, !dbg !181

for.body:                                         ; preds = %for.cond
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !181
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !181
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !181
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !181
  %scopes6 = load i64, ptr %field5, align 8, !dbg !181
  %j7 = load i64, ptr %j, align 8, !dbg !181
  %idx = call i64 @List.__index(i64 %scopes6, i64 %j7), !dbg !181
  %s.ptr8 = inttoptr i64 %idx to ptr, !dbg !181
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !181
  %id = load i64, ptr %field9, align 8, !dbg !181
  %target_id10 = load i64, ptr %target_id, align 8, !dbg !181
  %eq = icmp eq i64 %id, %target_id10, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !182
  %i.next = add i64 %i.cur, 1, !dbg !182
  store i64 %i.next, ptr %j, align 8, !dbg !182
  br label %for.cond, !dbg !182

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !183

then:                                             ; preds = %for.body
  ret i1 true, !dbg !182

else:                                             ; preds = %for.body
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  br label %for.inc, !dbg !182
}

define ptr @validate_debug_context(ptr %0) !dbg !184 {
entry:
  %ctx = alloca ptr, align 8, !dbg !183
  store ptr %0, ptr %ctx, align 8, !dbg !183
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !187
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !187
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !187
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !187
  %scopes = load i64, ptr %field, align 8, !dbg !187
  %call = call i64 @List.len(i64 %scopes), !dbg !187
  %i = alloca i64, align 8, !dbg !187
  store i64 0, ptr %i, align 8, !dbg !187
  br label %for.cond, !dbg !187

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !187
  %cmp = icmp slt i64 %i2, %call, !dbg !187
  br i1 %cmp, label %for.body, label %for.end, !dbg !187

for.body:                                         ; preds = %for.cond
  %ctx3 = load ptr, ptr %ctx, align 8, !dbg !188
  %v.i644 = ptrtoint ptr %ctx3 to i64, !dbg !188
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !188
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !188
  %scopes7 = load i64, ptr %field6, align 8, !dbg !188
  %i8 = load i64, ptr %i, align 8, !dbg !188
  %idx = call i64 @List.__index(i64 %scopes7, i64 %i8), !dbg !188
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !188
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !188
  %parent_id = load i64, ptr %field10, align 8, !dbg !188
  %pid = alloca i64, align 8, !dbg !188
  store i64 %parent_id, ptr %pid, align 8, !dbg !188
    #dbg_declare(ptr %pid, !186, !DIExpression(), !189)
  %ge = icmp sge i64 %parent_id, 0, !dbg !188
  %ge.i64 = zext i1 %ge to i64, !dbg !188
  %cond = trunc i64 %ge.i64 to i1, !dbg !188
  br i1 %cond, label %then, label %else, !dbg !188

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !190
  %i.next = add i64 %i.cur, 1, !dbg !190
  store i64 %i.next, ptr %i, align 8, !dbg !190
  br label %for.cond, !dbg !190

for.end:                                          ; preds = %for.cond
  %ctx22 = load ptr, ptr %ctx, align 8, !dbg !191
  %v.i6423 = ptrtoint ptr %ctx22 to i64, !dbg !191
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !191
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !191
  %variables = load i64, ptr %field25, align 8, !dbg !191
  %call26 = call i64 @List.len(i64 %variables), !dbg !191
  %i27 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %i27, align 8, !dbg !191
  br label %for.cond28, !dbg !191

then:                                             ; preds = %for.body
  %ctx11 = load ptr, ptr %ctx, align 8, !dbg !188
  %v.i6412 = ptrtoint ptr %ctx11 to i64, !dbg !188
  %a.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !188
  %call13 = call i1 @scope_exists(ptr %a.ptr, i64 %parent_id), !dbg !188
  %p.nat = zext i1 %call13 to i64, !dbg !188
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !188
  %not = zext i1 %not.cmp to i64, !dbg !188
  %cond14 = trunc i64 %not to i1, !dbg !188
  br i1 %cond14, label %then15, label %else16, !dbg !188

else:                                             ; preds = %for.body
  br label %merge, !dbg !190

merge:                                            ; preds = %else, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 0, %else ], !dbg !190
  br label %for.inc, !dbg !190

then15:                                           ; preds = %then
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !190
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !190
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !190
  %istr = call ptr @__vela_i64_to_string(i64 %parent_id), !dbg !190
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !190
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i64), !dbg !190
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !190
  %ret.ptr = inttoptr i64 %concat.i6421 to ptr, !dbg !190
  ret ptr %ret.ptr, !dbg !190

else16:                                           ; preds = %then
  br label %merge17, !dbg !190

merge17:                                          ; preds = %else16
  br label %merge, !dbg !190

for.cond28:                                       ; preds = %for.inc30, %for.end
  %i32 = load i64, ptr %i27, align 8, !dbg !191
  %cmp33 = icmp slt i64 %i32, %call26, !dbg !191
  br i1 %cmp33, label %for.body29, label %for.end31, !dbg !191

for.body29:                                       ; preds = %for.cond28
  %ctx34 = load ptr, ptr %ctx, align 8, !dbg !191
  %v.i6435 = ptrtoint ptr %ctx34 to i64, !dbg !191
  %ctx36 = load ptr, ptr %ctx, align 8, !dbg !191
  %v.i6437 = ptrtoint ptr %ctx36 to i64, !dbg !191
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !191
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !191
  %variables40 = load i64, ptr %field39, align 8, !dbg !191
  %i41 = load i64, ptr %i27, align 8, !dbg !191
  %idx42 = call i64 @List.__index(i64 %variables40, i64 %i41), !dbg !191
  %s.ptr43 = inttoptr i64 %idx42 to ptr, !dbg !191
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !191
  %scope_id = load i64, ptr %field44, align 8, !dbg !191
  %a.ptr45 = inttoptr i64 %v.i6435 to ptr, !dbg !191
  %call46 = call i1 @scope_exists(ptr %a.ptr45, i64 %scope_id), !dbg !191
  %p.nat47 = zext i1 %call46 to i64, !dbg !191
  %not.cmp48 = icmp eq i64 %p.nat47, 0, !dbg !191
  %not49 = zext i1 %not.cmp48 to i64, !dbg !191
  %cond50 = trunc i64 %not49 to i1, !dbg !191
  br i1 %cond50, label %then51, label %else52, !dbg !191

for.inc30:                                        ; preds = %merge53
  %i.cur61 = load i64, ptr %i27, align 8, !dbg !192
  %i.next62 = add i64 %i.cur61, 1, !dbg !192
  store i64 %i.next62, ptr %i27, align 8, !dbg !192
  br label %for.cond28, !dbg !192

for.end31:                                        ; preds = %for.cond28
  %ctx63 = load ptr, ptr %ctx, align 8, !dbg !193
  %v.i6464 = ptrtoint ptr %ctx63 to i64, !dbg !193
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !193
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 4, !dbg !193
  %locations = load i64, ptr %field66, align 8, !dbg !193
  %call67 = call i64 @List.len(i64 %locations), !dbg !193
  %i68 = alloca i64, align 8, !dbg !193
  store i64 0, ptr %i68, align 8, !dbg !193
  br label %for.cond69, !dbg !193

then51:                                           ; preds = %for.body29
  %concat54 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !192
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !192
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !192
  %ret.ptr60 = inttoptr i64 %concat.i6459 to ptr, !dbg !192
  ret ptr %ret.ptr60, !dbg !192

else52:                                           ; preds = %for.body29
  br label %merge53, !dbg !192

merge53:                                          ; preds = %else52
  br label %for.inc30, !dbg !192

for.cond69:                                       ; preds = %for.inc71, %for.end31
  %i73 = load i64, ptr %i68, align 8, !dbg !193
  %cmp74 = icmp slt i64 %i73, %call67, !dbg !193
  br i1 %cmp74, label %for.body70, label %for.end72, !dbg !193

for.body70:                                       ; preds = %for.cond69
  %ctx75 = load ptr, ptr %ctx, align 8, !dbg !193
  %v.i6476 = ptrtoint ptr %ctx75 to i64, !dbg !193
  %ctx77 = load ptr, ptr %ctx, align 8, !dbg !193
  %v.i6478 = ptrtoint ptr %ctx77 to i64, !dbg !193
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !193
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 4, !dbg !193
  %locations81 = load i64, ptr %field80, align 8, !dbg !193
  %i82 = load i64, ptr %i68, align 8, !dbg !193
  %idx83 = call i64 @List.__index(i64 %locations81, i64 %i82), !dbg !193
  %s.ptr84 = inttoptr i64 %idx83 to ptr, !dbg !193
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 3, !dbg !193
  %scope_id86 = load i64, ptr %field85, align 8, !dbg !193
  %a.ptr87 = inttoptr i64 %v.i6476 to ptr, !dbg !193
  %call88 = call i1 @scope_exists(ptr %a.ptr87, i64 %scope_id86), !dbg !193
  %p.nat89 = zext i1 %call88 to i64, !dbg !193
  %not.cmp90 = icmp eq i64 %p.nat89, 0, !dbg !193
  %not91 = zext i1 %not.cmp90 to i64, !dbg !193
  %cond92 = trunc i64 %not91 to i1, !dbg !193
  br i1 %cond92, label %then93, label %else94, !dbg !193

for.inc71:                                        ; preds = %merge95
  %i.cur103 = load i64, ptr %i68, align 8, !dbg !194
  %i.next104 = add i64 %i.cur103, 1, !dbg !194
  store i64 %i.next104, ptr %i68, align 8, !dbg !194
  br label %for.cond69, !dbg !194

for.end72:                                        ; preds = %for.cond69
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr), !dbg !195

then93:                                           ; preds = %for.body70
  %concat96 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !194
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !194
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !194
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !194
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !194
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !194
  %ret.ptr102 = inttoptr i64 %concat.i64101 to ptr, !dbg !194
  ret ptr %ret.ptr102, !dbg !194

else94:                                           ; preds = %for.body70
  br label %merge95, !dbg !194

merge95:                                          ; preds = %else94
  br label %for.inc71, !dbg !194
}

define ptr @format_debug_summary(ptr %0) !dbg !196 {
entry:
  %ctx = alloca ptr, align 8, !dbg !195
  store ptr %0, ptr %ctx, align 8, !dbg !195
  %level_str = alloca ptr, align 8, !dbg !202
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !202
    #dbg_declare(ptr %level_str, !198, !DIExpression(), !203)
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !202
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !202
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !202
  %config = load i64, ptr %field, align 8, !dbg !202
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !202
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !202
  %level = load i64, ptr %field3, align 8, !dbg !202
  %match.res = alloca i64, align 8, !dbg !202
  store i64 0, ptr %match.res, align 8, !dbg !202
  %tag = and i64 %level, 255, !dbg !202
  %match.cmp = icmp eq i64 %tag, 1, !dbg !202
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !202

match.end:                                        ; preds = %match.arm7, %match.arm4, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !204
  %fmt_str = alloca ptr, align 8, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), ptr %fmt_str, align 8, !dbg !205
    #dbg_declare(ptr %fmt_str, !199, !DIExpression(), !206)
  %ctx8 = load ptr, ptr %ctx, align 8, !dbg !205
  %v.i649 = ptrtoint ptr %ctx8 to i64, !dbg !205
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !205
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !205
  %config12 = load i64, ptr %field11, align 8, !dbg !205
  %s.ptr13 = inttoptr i64 %config12 to ptr, !dbg !205
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !205
  %format = load i64, ptr %field14, align 8, !dbg !205
  %match.res15 = alloca i64, align 8, !dbg !205
  store i64 0, ptr %match.res15, align 8, !dbg !205
  %tag16 = and i64 %format, 255, !dbg !205
  %match.cmp19 = icmp eq i64 %tag16, 1, !dbg !205
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !205

match.arm:                                        ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !207
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !207
  br label %match.end, !dbg !207

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 2, !dbg !207
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !207

match.arm4:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), ptr %level_str, align 8, !dbg !204
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !204
  br label %match.end, !dbg !204

match.next6:                                      ; preds = %match.next
  br label %match.arm7, !dbg !204

match.arm7:                                       ; preds = %match.next6
  br label %match.end, !dbg !204

match.end17:                                      ; preds = %match.arm21, %match.arm18
  %match.val22 = load i64, ptr %match.res15, align 8, !dbg !208
  %fn_count = alloca i64, align 8, !dbg !209
  store i64 0, ptr %fn_count, align 8, !dbg !209
    #dbg_declare(ptr %fn_count, !200, !DIExpression(), !210)
  %ctx23 = load ptr, ptr %ctx, align 8, !dbg !211
  %v.i6424 = ptrtoint ptr %ctx23 to i64, !dbg !211
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !211
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !211
  %scopes = load i64, ptr %field26, align 8, !dbg !211
  %call = call i64 @List.len(i64 %scopes), !dbg !211
  %i = alloca i64, align 8, !dbg !211
  store i64 0, ptr %i, align 8, !dbg !211
  br label %for.cond, !dbg !211

match.arm18:                                      ; preds = %match.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), ptr %fmt_str, align 8, !dbg !208
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), ptr %match.res15, align 8, !dbg !208
  br label %match.end17, !dbg !208

match.next20:                                     ; preds = %match.end
  br label %match.arm21, !dbg !208

match.arm21:                                      ; preds = %match.next20
  br label %match.end17, !dbg !208

for.cond:                                         ; preds = %for.inc, %match.end17
  %i27 = load i64, ptr %i, align 8, !dbg !211
  %cmp = icmp slt i64 %i27, %call, !dbg !211
  br i1 %cmp, label %for.body, label %for.end, !dbg !211

for.body:                                         ; preds = %for.cond
  %ctx28 = load ptr, ptr %ctx, align 8, !dbg !211
  %v.i6429 = ptrtoint ptr %ctx28 to i64, !dbg !211
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !211
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !211
  %scopes32 = load i64, ptr %field31, align 8, !dbg !211
  %i33 = load i64, ptr %i, align 8, !dbg !211
  %idx = call i64 @List.__index(i64 %scopes32, i64 %i33), !dbg !211
  %s.ptr34 = inttoptr i64 %idx to ptr, !dbg !211
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !211
  %kind = load i64, ptr %field35, align 8, !dbg !211
  %eq = icmp eq i64 %kind, 1, !dbg !211
  %eq.i64 = zext i1 %eq to i64, !dbg !211
  %cond = trunc i64 %eq.i64 to i1, !dbg !211
  br i1 %cond, label %then, label %else, !dbg !211

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !212
  %i.next = add i64 %i.cur, 1, !dbg !212
  store i64 %i.next, ptr %i, align 8, !dbg !212
  br label %for.cond, !dbg !212

for.end:                                          ; preds = %for.cond
  %r = alloca ptr, align 8, !dbg !213
  %level_str37 = load ptr, ptr %level_str, align 8, !dbg !213
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), ptr %level_str37), !dbg !213
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !213
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !213
  %fmt_str40 = load ptr, ptr %fmt_str, align 8, !dbg !213
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6439, ptr %fmt_str40), !dbg !213
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !213
  store i64 %concat.i6442, ptr %r, align 8, !dbg !213
    #dbg_declare(ptr %r, !201, !DIExpression(), !214)
  %r43 = load ptr, ptr %r, align 8, !dbg !215
  %concat44 = call ptr @__vela_string_concat(ptr %r43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !215
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !215
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !215
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !215
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !215
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !215
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !215
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !215
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !215
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !215
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !215
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !215
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !215
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !215
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !215
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !215
  store i64 %concat.i6459, ptr %r, align 8, !dbg !215
  %r60 = load ptr, ptr %r, align 8, !dbg !216
  %concat61 = call ptr @__vela_string_concat(ptr %r60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !216
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !216
  %fn_count63 = load i64, ptr %fn_count, align 8, !dbg !216
  %istr = call ptr @__vela_i64_to_string(i64 %fn_count63), !dbg !216
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !216
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 %istr.i64), !dbg !216
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !216
  store i64 %concat.i6465, ptr %r, align 8, !dbg !216
  %r66 = load ptr, ptr %r, align 8, !dbg !217
  %v.i6467 = ptrtoint ptr %r66 to i64, !dbg !217
  %ret.ptr = inttoptr i64 %v.i6467 to ptr, !dbg !217
  ret ptr %ret.ptr, !dbg !217

then:                                             ; preds = %for.body
  %fn_count36 = load i64, ptr %fn_count, align 8, !dbg !212
  %add = add i64 %fn_count36, 1, !dbg !212
  store i64 %add, ptr %fn_count, align 8, !dbg !212
  br label %merge, !dbg !212

else:                                             ; preds = %for.body
  br label %merge, !dbg !212

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !212
  br label %for.inc, !dbg !212
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/debug/debug_info.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_contains", linkageName: "str_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "end", scope: !2, file: !1, line: 13, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 8, column: 9, scope: !2)
!9 = !DILocation(line: 11, column: 9, scope: !2)
!10 = !DILocation(line: 13, column: 5, scope: !2)
!11 = !DILocation(line: 13, scope: !2)
!12 = !DILocation(line: 14, column: 5, scope: !2)
!13 = !DILocation(line: 16, column: 13, scope: !2)
!14 = !DILocation(line: 19, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "meta_id", linkageName: "meta_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 23, type: !7)
!18 = !DILocation(line: 23, column: 5, scope: !15)
!19 = !DILocation(line: 23, scope: !15)
!20 = !DILocation(line: 24, column: 5, scope: !15)
!21 = distinct !DISubprogram(name: "dw_ate_boolean", linkageName: "dw_ate_boolean", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 83, column: 31, scope: !21)
!23 = distinct !DISubprogram(name: "dw_ate_float", linkageName: "dw_ate_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 84, column: 29, scope: !23)
!25 = distinct !DISubprogram(name: "dw_ate_signed", linkageName: "dw_ate_signed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 85, column: 30, scope: !25)
!27 = distinct !DISubprogram(name: "dw_ate_unsigned", linkageName: "dw_ate_unsigned", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 86, column: 32, scope: !27)
!29 = distinct !DISubprogram(name: "dw_ate_utf", linkageName: "dw_ate_utf", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 87, column: 27, scope: !29)
!31 = distinct !DISubprogram(name: "create_debug_config", linkageName: "create_debug_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 90, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "create_debug_context", linkageName: "create_debug_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 96, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "alloc_scope_id", linkageName: "alloc_scope_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37}
!37 = !DILocalVariable(name: "id", scope: !35, file: !1, line: 106, type: !7)
!38 = !DILocation(line: 106, column: 5, scope: !35)
!39 = !DILocation(line: 106, scope: !35)
!40 = !DILocation(line: 107, column: 23, scope: !35)
!41 = !DILocation(line: 108, column: 5, scope: !35)
!42 = distinct !DISubprogram(name: "add_compile_unit", linkageName: "add_compile_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "id", scope: !42, file: !1, line: 111, type: !7)
!45 = !DILocation(line: 111, column: 5, scope: !42)
!46 = !DILocation(line: 111, scope: !42)
!47 = !DILocation(line: 117, column: 5, scope: !42)
!48 = distinct !DISubprogram(name: "add_function_scope", linkageName: "add_function_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50}
!50 = !DILocalVariable(name: "id", scope: !48, file: !1, line: 120, type: !7)
!51 = !DILocation(line: 120, column: 5, scope: !48)
!52 = !DILocation(line: 120, scope: !48)
!53 = !DILocation(line: 126, column: 5, scope: !48)
!54 = distinct !DISubprogram(name: "add_block_scope", linkageName: "add_block_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "id", scope: !54, file: !1, line: 129, type: !7)
!57 = !DILocation(line: 129, column: 5, scope: !54)
!58 = !DILocation(line: 129, scope: !54)
!59 = !DILocation(line: 135, column: 5, scope: !54)
!60 = distinct !DISubprogram(name: "add_lexical_scope", linkageName: "add_lexical_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62}
!62 = !DILocalVariable(name: "id", scope: !60, file: !1, line: 138, type: !7)
!63 = !DILocation(line: 138, column: 5, scope: !60)
!64 = !DILocation(line: 138, scope: !60)
!65 = !DILocation(line: 144, column: 5, scope: !60)
!66 = distinct !DISubprogram(name: "register_type", linkageName: "register_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = distinct !DISubprogram(name: "register_variable", linkageName: "register_variable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = distinct !DISubprogram(name: "add_location", linkageName: "add_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = distinct !DISubprogram(name: "dwarf_encoding_name", linkageName: "dwarf_encoding_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 157, column: 19, scope: !69)
!71 = !DILocation(line: 158, column: 19, scope: !69)
!72 = !DILocation(line: 159, column: 19, scope: !69)
!73 = !DILocation(line: 160, column: 19, scope: !69)
!74 = !DILocation(line: 161, column: 20, scope: !69)
!75 = !DILocation(line: 162, column: 5, scope: !69)
!76 = distinct !DISubprogram(name: "emit_compile_unit_di", linkageName: "emit_compile_unit_di", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79, !80, !81, !82, !83}
!78 = !DILocalVariable(name: "file_name", scope: !76, file: !1, line: 165, type: !7)
!79 = !DILocalVariable(name: "dir_path", scope: !76, file: !1, line: 166, type: !7)
!80 = !DILocalVariable(name: "opt_str", scope: !76, file: !1, line: 173, type: !7)
!81 = !DILocalVariable(name: "emit_kind", scope: !76, file: !1, line: 177, type: !7)
!82 = !DILocalVariable(name: "q", scope: !76, file: !1, line: 183, type: !7)
!83 = !DILocalVariable(name: "r", scope: !76, file: !1, line: 186, type: !7)
!84 = !DILocation(line: 165, column: 5, scope: !76)
!85 = !DILocation(line: 165, scope: !76)
!86 = !DILocation(line: 166, column: 5, scope: !76)
!87 = !DILocation(line: 166, scope: !76)
!88 = !DILocation(line: 167, column: 5, scope: !76)
!89 = !DILocation(line: 170, column: 22, scope: !76)
!90 = !DILocation(line: 173, column: 5, scope: !76)
!91 = !DILocation(line: 173, scope: !76)
!92 = !DILocation(line: 169, column: 23, scope: !76)
!93 = !DILocation(line: 175, column: 17, scope: !76)
!94 = !DILocation(line: 177, column: 5, scope: !76)
!95 = !DILocation(line: 177, scope: !76)
!96 = !DILocation(line: 180, column: 40, scope: !76)
!97 = !DILocation(line: 183, column: 5, scope: !76)
!98 = !DILocation(line: 183, scope: !76)
!99 = !DILocation(line: 186, column: 5, scope: !76)
!100 = !DILocation(line: 186, scope: !76)
!101 = !DILocation(line: 187, column: 7, scope: !76)
!102 = !DILocation(line: 188, column: 7, scope: !76)
!103 = !DILocation(line: 189, column: 7, scope: !76)
!104 = !DILocation(line: 190, column: 5, scope: !76)
!105 = !DILocation(line: 179, column: 44, scope: !76)
!106 = distinct !DISubprogram(name: "emit_subprogram_di", linkageName: "emit_subprogram_di", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109}
!108 = !DILocalVariable(name: "q", scope: !106, file: !1, line: 193, type: !7)
!109 = !DILocalVariable(name: "r", scope: !106, file: !1, line: 196, type: !7)
!110 = !DILocation(line: 193, column: 5, scope: !106)
!111 = !DILocation(line: 193, scope: !106)
!112 = !DILocation(line: 196, column: 5, scope: !106)
!113 = !DILocation(line: 196, scope: !106)
!114 = !DILocation(line: 197, column: 7, scope: !106)
!115 = !DILocation(line: 198, column: 7, scope: !106)
!116 = !DILocation(line: 199, column: 7, scope: !106)
!117 = !DILocation(line: 200, column: 5, scope: !106)
!118 = distinct !DISubprogram(name: "emit_type_di", linkageName: "emit_type_di", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121}
!120 = !DILocalVariable(name: "q", scope: !118, file: !1, line: 203, type: !7)
!121 = !DILocalVariable(name: "enc", scope: !118, file: !1, line: 207, type: !7)
!122 = !DILocation(line: 203, column: 5, scope: !118)
!123 = !DILocation(line: 203, scope: !118)
!124 = !DILocation(line: 207, column: 9, scope: !118)
!125 = !DILocation(line: 207, scope: !118)
!126 = !DILocation(line: 208, column: 9, scope: !118)
!127 = !DILocation(line: 211, column: 9, scope: !118)
!128 = !DILocation(line: 214, column: 9, scope: !118)
!129 = !DILocation(line: 217, column: 9, scope: !118)
!130 = !DILocation(line: 220, column: 9, scope: !118)
!131 = !DILocation(line: 223, column: 9, scope: !118)
!132 = !DILocation(line: 225, column: 5, scope: !118)
!133 = distinct !DISubprogram(name: "emit_location_di", linkageName: "emit_location_di", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 228, column: 5, scope: !133)
!135 = distinct !DISubprogram(name: "emit_dwarf_metadata", linkageName: "emit_dwarf_metadata", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138}
!137 = !DILocalVariable(name: "result", scope: !135, file: !1, line: 231, type: !7)
!138 = !DILocalVariable(name: "include_types", scope: !135, file: !1, line: 237, type: !7)
!139 = !DILocation(line: 231, column: 5, scope: !135)
!140 = !DILocation(line: 231, scope: !135)
!141 = !DILocation(line: 232, column: 5, scope: !135)
!142 = !DILocation(line: 234, column: 20, scope: !135)
!143 = !DILocation(line: 237, column: 5, scope: !135)
!144 = !DILocation(line: 237, scope: !135)
!145 = !DILocation(line: 240, column: 44, scope: !135)
!146 = !DILocation(line: 239, column: 48, scope: !135)
!147 = !DILocation(line: 244, column: 9, scope: !135)
!148 = !DILocation(line: 245, column: 20, scope: !135)
!149 = !DILocation(line: 248, column: 5, scope: !135)
!150 = !DILocation(line: 249, column: 16, scope: !135)
!151 = !DILocation(line: 251, column: 5, scope: !135)
!152 = distinct !DISubprogram(name: "dwarf_encoding", linkageName: "dwarf_encoding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 254, column: 30, scope: !152)
!154 = !DILocation(line: 255, column: 28, scope: !152)
!155 = !DILocation(line: 256, column: 29, scope: !152)
!156 = !DILocation(line: 257, column: 29, scope: !152)
!157 = !DILocation(line: 258, column: 29, scope: !152)
!158 = !DILocation(line: 259, column: 28, scope: !152)
!159 = !DILocation(line: 260, column: 29, scope: !152)
!160 = !DILocation(line: 261, column: 29, scope: !152)
!161 = !DILocation(line: 262, column: 29, scope: !152)
!162 = !DILocation(line: 263, column: 29, scope: !152)
!163 = !DILocation(line: 264, column: 29, scope: !152)
!164 = !DILocation(line: 265, column: 32, scope: !152)
!165 = !DILocation(line: 266, column: 5, scope: !152)
!166 = distinct !DISubprogram(name: "type_size_bits", linkageName: "type_size_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!167 = !DILocation(line: 269, column: 30, scope: !166)
!168 = !DILocation(line: 270, column: 28, scope: !166)
!169 = !DILocation(line: 271, column: 28, scope: !166)
!170 = !DILocation(line: 272, column: 29, scope: !166)
!171 = !DILocation(line: 273, column: 29, scope: !166)
!172 = !DILocation(line: 274, column: 29, scope: !166)
!173 = !DILocation(line: 275, column: 29, scope: !166)
!174 = !DILocation(line: 276, column: 29, scope: !166)
!175 = !DILocation(line: 277, column: 29, scope: !166)
!176 = !DILocation(line: 278, column: 29, scope: !166)
!177 = !DILocation(line: 279, column: 29, scope: !166)
!178 = !DILocation(line: 280, column: 32, scope: !166)
!179 = !DILocation(line: 281, column: 5, scope: !166)
!180 = distinct !DISubprogram(name: "scope_exists", linkageName: "scope_exists", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!181 = !DILocation(line: 284, column: 5, scope: !180)
!182 = !DILocation(line: 286, column: 13, scope: !180)
!183 = !DILocation(line: 289, column: 5, scope: !180)
!184 = distinct !DISubprogram(name: "validate_debug_context", linkageName: "validate_debug_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186}
!186 = !DILocalVariable(name: "pid", scope: !184, file: !1, line: 293, type: !7)
!187 = !DILocation(line: 292, column: 5, scope: !184)
!188 = !DILocation(line: 293, column: 9, scope: !184)
!189 = !DILocation(line: 293, scope: !184)
!190 = !DILocation(line: 296, column: 17, scope: !184)
!191 = !DILocation(line: 300, column: 5, scope: !184)
!192 = !DILocation(line: 302, column: 13, scope: !184)
!193 = !DILocation(line: 305, column: 5, scope: !184)
!194 = !DILocation(line: 307, column: 13, scope: !184)
!195 = !DILocation(line: 310, column: 5, scope: !184)
!196 = distinct !DISubprogram(name: "format_debug_summary", linkageName: "format_debug_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198, !199, !200, !201}
!198 = !DILocalVariable(name: "level_str", scope: !196, file: !1, line: 313, type: !7)
!199 = !DILocalVariable(name: "fmt_str", scope: !196, file: !1, line: 319, type: !7)
!200 = !DILocalVariable(name: "fn_count", scope: !196, file: !1, line: 324, type: !7)
!201 = !DILocalVariable(name: "r", scope: !196, file: !1, line: 330, type: !7)
!202 = !DILocation(line: 313, column: 5, scope: !196)
!203 = !DILocation(line: 313, scope: !196)
!204 = !DILocation(line: 316, column: 40, scope: !196)
!205 = !DILocation(line: 319, column: 5, scope: !196)
!206 = !DILocation(line: 319, scope: !196)
!207 = !DILocation(line: 315, column: 44, scope: !196)
!208 = !DILocation(line: 321, column: 43, scope: !196)
!209 = !DILocation(line: 324, column: 5, scope: !196)
!210 = !DILocation(line: 324, scope: !196)
!211 = !DILocation(line: 325, column: 5, scope: !196)
!212 = !DILocation(line: 327, column: 22, scope: !196)
!213 = !DILocation(line: 330, column: 5, scope: !196)
!214 = !DILocation(line: 330, scope: !196)
!215 = !DILocation(line: 331, column: 7, scope: !196)
!216 = !DILocation(line: 332, column: 7, scope: !196)
!217 = !DILocation(line: 333, column: 5, scope: !196)

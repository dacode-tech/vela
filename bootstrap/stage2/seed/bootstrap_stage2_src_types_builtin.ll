; ModuleID = 'bootstrap/stage2/src/types/builtin.vl'
source_filename = "bootstrap/stage2/src/types/builtin.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@TYPE_I8 = constant i64 0
@TYPE_I16 = constant i64 0
@TYPE_I32 = constant i64 0
@TYPE_I64 = constant i64 0
@TYPE_U8 = constant i64 0
@TYPE_U16 = constant i64 0
@TYPE_U32 = constant i64 0
@TYPE_U64 = constant i64 0
@TYPE_F32 = constant i64 0
@TYPE_F64 = constant i64 0
@TYPE_BOOL = constant i64 0
@TYPE_STRING = constant i64 0
@TYPE_BYTE = constant i64 0
@TYPE_USIZE = constant i64 0
@TYPE_ISIZE = constant i64 0
@TYPE_VOID = constant i64 0

define i64 @types_equal(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %a1, 255
  %match.cmp = icmp eq i64 %tag, 11
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.arm2
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  %b3 = load i64, ptr %b, align 8, !dbg !9, !tbaa !5
  %match.res4 = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res4, align 8, !dbg !9
  %tag5 = and i64 %b3, 255, !dbg !9
  %match.cmp8 = icmp eq i64 %tag5, 11, !dbg !9
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !9

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !9

match.arm2:                                       ; preds = %match.next
  br label %match.end, !dbg !9

match.end6:                                       ; preds = %match.arm10
  %match.val11 = load i64, ptr %match.res4, align 8, !dbg !10
  %a12 = load i64, ptr %a, align 8, !dbg !10, !tbaa !5
  %match.res13 = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res13, align 8, !dbg !10
  %tag14 = and i64 %a12, 255, !dbg !10
  %match.cmp17 = icmp eq i64 %tag14, 0, !dbg !10
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !10

match.arm7:                                       ; preds = %match.end
  ret i64 1, !dbg !10

match.next9:                                      ; preds = %match.end
  br label %match.arm10, !dbg !10

match.arm10:                                      ; preds = %match.next9
  br label %match.end6, !dbg !10

match.end15:                                      ; preds = %match.end301, %match.end268, %match.end235, %match.end170, %match.end149, %match.end128, %match.end96, %match.end75, %match.end51, %match.end38, %match.end22
  %match.val316 = load i64, ptr %match.res13, align 8, !dbg !11
  ret i64 %match.val316, !dbg !11

match.arm16:                                      ; preds = %match.end6
  %payload = ashr i64 %a12, 8, !dbg !10
  %b19 = load i64, ptr %b, align 8, !dbg !10, !tbaa !5
  %match.res20 = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res20, align 8, !dbg !10
  %tag21 = and i64 %b19, 255, !dbg !10
  %match.cmp24 = icmp eq i64 %tag21, 0, !dbg !10
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !10

match.next18:                                     ; preds = %match.end6
  %match.cmp33 = icmp eq i64 %tag14, 1, !dbg !12
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !12

match.end22:                                      ; No predecessors!
  %match.val31 = load i64, ptr %match.res20, align 8, !dbg !12
  store i64 %match.val31, ptr %match.res13, align 8, !dbg !12
  br label %match.end15, !dbg !12

match.arm23:                                      ; preds = %match.arm16
  %payload26 = ashr i64 %b19, 8, !dbg !10
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %name = load i64, ptr %field, align 8, !dbg !13
  %s.ptr27 = inttoptr i64 %payload26 to ptr, !dbg !13
  %field28 = getelementptr inbounds nuw { i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !13
  %name29 = load i64, ptr %field28, align 8, !dbg !13
  %streq = call i64 @str_eq(i64 %name, i64 %name29), !dbg !13
  ret i64 %streq, !dbg !13

match.next25:                                     ; preds = %match.arm16
  br label %match.arm30, !dbg !13

match.arm30:                                      ; preds = %match.next25
  ret i64 0, !dbg !12

match.arm32:                                      ; preds = %match.next18
  %b35 = load i64, ptr %b, align 8, !dbg !12, !tbaa !5
  %match.res36 = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res36, align 8, !dbg !12
  %tag37 = and i64 %b35, 255, !dbg !12
  %match.cmp40 = icmp eq i64 %tag37, 1, !dbg !12
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !12

match.next34:                                     ; preds = %match.next18
  %match.cmp45 = icmp eq i64 %tag14, 2, !dbg !14
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !14

match.end38:                                      ; No predecessors!
  %match.val43 = load i64, ptr %match.res36, align 8, !dbg !14
  store i64 %match.val43, ptr %match.res13, align 8, !dbg !14
  br label %match.end15, !dbg !14

match.arm39:                                      ; preds = %match.arm32
  ret i64 1, !dbg !15

match.next41:                                     ; preds = %match.arm32
  br label %match.arm42, !dbg !15

match.arm42:                                      ; preds = %match.next41
  ret i64 0, !dbg !14

match.arm44:                                      ; preds = %match.next34
  %payload47 = ashr i64 %a12, 8, !dbg !14
  %b48 = load i64, ptr %b, align 8, !dbg !14, !tbaa !5
  %match.res49 = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res49, align 8, !dbg !14
  %tag50 = and i64 %b48, 255, !dbg !14
  %match.cmp53 = icmp eq i64 %tag50, 2, !dbg !14
  br i1 %match.cmp53, label %match.arm52, label %match.next54, !dbg !14

match.next46:                                     ; preds = %match.next34
  %match.cmp69 = icmp eq i64 %tag14, 3, !dbg !16
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !16

match.end51:                                      ; No predecessors!
  %match.val67 = load i64, ptr %match.res49, align 8, !dbg !16
  store i64 %match.val67, ptr %match.res13, align 8, !dbg !16
  br label %match.end15, !dbg !16

match.arm52:                                      ; preds = %match.arm44
  %payload55 = ashr i64 %b48, 8, !dbg !14
  %s.ptr56 = inttoptr i64 %payload47 to ptr, !dbg !14
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !14
  %mutable = load i64, ptr %field57, align 8, !dbg !14
  %s.ptr58 = inttoptr i64 %payload55 to ptr, !dbg !14
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr58, i32 0, i32 0, !dbg !14
  %mutable60 = load i64, ptr %field59, align 8, !dbg !14
  %ne = icmp ne i64 %mutable, %mutable60, !dbg !14
  %ne.i64 = zext i1 %ne to i64, !dbg !14
  %cond = trunc i64 %ne.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

match.next54:                                     ; preds = %match.arm44
  br label %match.arm66, !dbg !17

then:                                             ; preds = %match.arm52
  ret i64 0, !dbg !18

else:                                             ; preds = %match.arm52
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %s.ptr61 = inttoptr i64 %payload47 to ptr, !dbg !17
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr61, i32 0, i32 1, !dbg !17
  %elem = load i64, ptr %field62, align 8, !dbg !17
  %s.ptr63 = inttoptr i64 %payload55 to ptr, !dbg !17
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !17
  %elem65 = load i64, ptr %field64, align 8, !dbg !17
  %call = call i64 @types_equal(i64 %elem, i64 %elem65), !dbg !17
  ret i64 %call, !dbg !17

match.arm66:                                      ; preds = %match.next54
  ret i64 0, !dbg !16

match.arm68:                                      ; preds = %match.next46
  %payload71 = ashr i64 %a12, 8, !dbg !16
  %b72 = load i64, ptr %b, align 8, !dbg !16, !tbaa !5
  %match.res73 = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res73, align 8, !dbg !16
  %tag74 = and i64 %b72, 255, !dbg !16
  %match.cmp77 = icmp eq i64 %tag74, 3, !dbg !16
  br i1 %match.cmp77, label %match.arm76, label %match.next78, !dbg !16

match.next70:                                     ; preds = %match.next46
  %match.cmp90 = icmp eq i64 %tag14, 4, !dbg !19
  br i1 %match.cmp90, label %match.arm89, label %match.next91, !dbg !19

match.end75:                                      ; No predecessors!
  %match.val88 = load i64, ptr %match.res73, align 8, !dbg !19
  store i64 %match.val88, ptr %match.res13, align 8, !dbg !19
  br label %match.end15, !dbg !19

match.arm76:                                      ; preds = %match.arm68
  %payload79 = ashr i64 %b72, 8, !dbg !16
  %s.ptr80 = inttoptr i64 %payload71 to ptr, !dbg !20
  %field81 = getelementptr inbounds nuw { i64 }, ptr %s.ptr80, i32 0, i32 0, !dbg !20
  %elem82 = load i64, ptr %field81, align 8, !dbg !20
  %s.ptr83 = inttoptr i64 %payload79 to ptr, !dbg !20
  %field84 = getelementptr inbounds nuw { i64 }, ptr %s.ptr83, i32 0, i32 0, !dbg !20
  %elem85 = load i64, ptr %field84, align 8, !dbg !20
  %call86 = call i64 @types_equal(i64 %elem82, i64 %elem85), !dbg !20
  ret i64 %call86, !dbg !20

match.next78:                                     ; preds = %match.arm68
  br label %match.arm87, !dbg !20

match.arm87:                                      ; preds = %match.next78
  ret i64 0, !dbg !19

match.arm89:                                      ; preds = %match.next70
  %payload92 = ashr i64 %a12, 8, !dbg !19
  %b93 = load i64, ptr %b, align 8, !dbg !19, !tbaa !5
  %match.res94 = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res94, align 8, !dbg !19
  %tag95 = and i64 %b93, 255, !dbg !19
  %match.cmp98 = icmp eq i64 %tag95, 4, !dbg !19
  br i1 %match.cmp98, label %match.arm97, label %match.next99, !dbg !19

match.next91:                                     ; preds = %match.next70
  %match.cmp122 = icmp eq i64 %tag14, 5, !dbg !21
  br i1 %match.cmp122, label %match.arm121, label %match.next123, !dbg !21

match.end96:                                      ; No predecessors!
  %match.val120 = load i64, ptr %match.res94, align 8, !dbg !21
  store i64 %match.val120, ptr %match.res13, align 8, !dbg !21
  br label %match.end15, !dbg !21

match.arm97:                                      ; preds = %match.arm89
  %payload100 = ashr i64 %b93, 8, !dbg !19
  %s.ptr101 = inttoptr i64 %payload92 to ptr, !dbg !19
  %field102 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr101, i32 0, i32 0, !dbg !19
  %size = load i64, ptr %field102, align 8, !dbg !19
  %s.ptr103 = inttoptr i64 %payload100 to ptr, !dbg !19
  %field104 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr103, i32 0, i32 0, !dbg !19
  %size105 = load i64, ptr %field104, align 8, !dbg !19
  %ne106 = icmp ne i64 %size, %size105, !dbg !19
  %ne.i64107 = zext i1 %ne106 to i64, !dbg !19
  %cond108 = trunc i64 %ne.i64107 to i1, !dbg !19
  br i1 %cond108, label %then109, label %else110, !dbg !19

match.next99:                                     ; preds = %match.arm89
  br label %match.arm119, !dbg !22

then109:                                          ; preds = %match.arm97
  ret i64 0, !dbg !23

else110:                                          ; preds = %match.arm97
  br label %merge111, !dbg !23

merge111:                                         ; preds = %else110
  %s.ptr112 = inttoptr i64 %payload92 to ptr, !dbg !22
  %field113 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr112, i32 0, i32 1, !dbg !22
  %elem114 = load i64, ptr %field113, align 8, !dbg !22
  %s.ptr115 = inttoptr i64 %payload100 to ptr, !dbg !22
  %field116 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr115, i32 0, i32 1, !dbg !22
  %elem117 = load i64, ptr %field116, align 8, !dbg !22
  %call118 = call i64 @types_equal(i64 %elem114, i64 %elem117), !dbg !22
  ret i64 %call118, !dbg !22

match.arm119:                                     ; preds = %match.next99
  ret i64 0, !dbg !21

match.arm121:                                     ; preds = %match.next91
  %payload124 = ashr i64 %a12, 8, !dbg !21
  %b125 = load i64, ptr %b, align 8, !dbg !21, !tbaa !5
  %match.res126 = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res126, align 8, !dbg !21
  %tag127 = and i64 %b125, 255, !dbg !21
  %match.cmp130 = icmp eq i64 %tag127, 5, !dbg !21
  br i1 %match.cmp130, label %match.arm129, label %match.next131, !dbg !21

match.next123:                                    ; preds = %match.next91
  %match.cmp143 = icmp eq i64 %tag14, 6, !dbg !24
  br i1 %match.cmp143, label %match.arm142, label %match.next144, !dbg !24

match.end128:                                     ; No predecessors!
  %match.val141 = load i64, ptr %match.res126, align 8, !dbg !24
  store i64 %match.val141, ptr %match.res13, align 8, !dbg !24
  br label %match.end15, !dbg !24

match.arm129:                                     ; preds = %match.arm121
  %payload132 = ashr i64 %b125, 8, !dbg !21
  %s.ptr133 = inttoptr i64 %payload124 to ptr, !dbg !25
  %field134 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 0, !dbg !25
  %name135 = load i64, ptr %field134, align 8, !dbg !25
  %s.ptr136 = inttoptr i64 %payload132 to ptr, !dbg !25
  %field137 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 0, !dbg !25
  %name138 = load i64, ptr %field137, align 8, !dbg !25
  %streq139 = call i64 @str_eq(i64 %name135, i64 %name138), !dbg !25
  ret i64 %streq139, !dbg !25

match.next131:                                    ; preds = %match.arm121
  br label %match.arm140, !dbg !25

match.arm140:                                     ; preds = %match.next131
  ret i64 0, !dbg !24

match.arm142:                                     ; preds = %match.next123
  %payload145 = ashr i64 %a12, 8, !dbg !24
  %b146 = load i64, ptr %b, align 8, !dbg !24, !tbaa !5
  %match.res147 = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res147, align 8, !dbg !24
  %tag148 = and i64 %b146, 255, !dbg !24
  %match.cmp151 = icmp eq i64 %tag148, 6, !dbg !24
  br i1 %match.cmp151, label %match.arm150, label %match.next152, !dbg !24

match.next144:                                    ; preds = %match.next123
  %match.cmp164 = icmp eq i64 %tag14, 7, !dbg !26
  br i1 %match.cmp164, label %match.arm163, label %match.next165, !dbg !26

match.end149:                                     ; No predecessors!
  %match.val162 = load i64, ptr %match.res147, align 8, !dbg !26
  store i64 %match.val162, ptr %match.res13, align 8, !dbg !26
  br label %match.end15, !dbg !26

match.arm150:                                     ; preds = %match.arm142
  %payload153 = ashr i64 %b146, 8, !dbg !24
  %s.ptr154 = inttoptr i64 %payload145 to ptr, !dbg !27
  %field155 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 0, !dbg !27
  %name156 = load i64, ptr %field155, align 8, !dbg !27
  %s.ptr157 = inttoptr i64 %payload153 to ptr, !dbg !27
  %field158 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 0, !dbg !27
  %name159 = load i64, ptr %field158, align 8, !dbg !27
  %streq160 = call i64 @str_eq(i64 %name156, i64 %name159), !dbg !27
  ret i64 %streq160, !dbg !27

match.next152:                                    ; preds = %match.arm142
  br label %match.arm161, !dbg !27

match.arm161:                                     ; preds = %match.next152
  ret i64 0, !dbg !26

match.arm163:                                     ; preds = %match.next144
  %payload166 = ashr i64 %a12, 8, !dbg !26
  %b167 = load i64, ptr %b, align 8, !dbg !26, !tbaa !5
  %match.res168 = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res168, align 8, !dbg !26
  %tag169 = and i64 %b167, 255, !dbg !26
  %match.cmp172 = icmp eq i64 %tag169, 7, !dbg !26
  br i1 %match.cmp172, label %match.arm171, label %match.next173, !dbg !26

match.next165:                                    ; preds = %match.next144
  %match.cmp229 = icmp eq i64 %tag14, 8, !dbg !28
  br i1 %match.cmp229, label %match.arm228, label %match.next230, !dbg !28

match.end170:                                     ; No predecessors!
  %match.val227 = load i64, ptr %match.res168, align 8, !dbg !28
  store i64 %match.val227, ptr %match.res13, align 8, !dbg !28
  br label %match.end15, !dbg !28

match.arm171:                                     ; preds = %match.arm163
  %payload174 = ashr i64 %b167, 8, !dbg !26
  %s.ptr175 = inttoptr i64 %payload166 to ptr, !dbg !26
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 0, !dbg !26
  %name177 = load i64, ptr %field176, align 8, !dbg !26
  %s.ptr178 = inttoptr i64 %payload174 to ptr, !dbg !26
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 0, !dbg !26
  %name180 = load i64, ptr %field179, align 8, !dbg !26
  %streq181 = call i64 @str_eq(i64 %name177, i64 %name180), !dbg !26
  %strne.cmp = icmp eq i64 %streq181, 0, !dbg !26
  %strne = zext i1 %strne.cmp to i64, !dbg !26
  %cond182 = trunc i64 %strne to i1, !dbg !26
  br i1 %cond182, label %then183, label %else184, !dbg !26

match.next173:                                    ; preds = %match.arm163
  br label %match.arm226, !dbg !29

then183:                                          ; preds = %match.arm171
  ret i64 0, !dbg !30

else184:                                          ; preds = %match.arm171
  br label %merge185, !dbg !30

merge185:                                         ; preds = %else184
  %s.ptr186 = inttoptr i64 %payload166 to ptr, !dbg !30
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 1, !dbg !30
  %params = load i64, ptr %field187, align 8, !dbg !30
  %s.ptr188 = inttoptr i64 %payload174 to ptr, !dbg !30
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 1, !dbg !30
  %params190 = load i64, ptr %field189, align 8, !dbg !30
  %call191 = call i64 @type_list_equal(i64 %params, i64 %params190), !dbg !30
  %not.cmp = icmp eq i64 %call191, 0, !dbg !30
  %not = zext i1 %not.cmp to i64, !dbg !30
  %cond192 = trunc i64 %not to i1, !dbg !30
  br i1 %cond192, label %then193, label %else194, !dbg !30

then193:                                          ; preds = %merge185
  ret i64 0, !dbg !31

else194:                                          ; preds = %merge185
  br label %merge195, !dbg !31

merge195:                                         ; preds = %else194
  %s.ptr196 = inttoptr i64 %payload166 to ptr, !dbg !31
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 2, !dbg !31
  %ret = load i64, ptr %field197, align 8, !dbg !31
  %s.ptr198 = inttoptr i64 %payload174 to ptr, !dbg !31
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 2, !dbg !31
  %ret200 = load i64, ptr %field199, align 8, !dbg !31
  %call201 = call i64 @types_equal(i64 %ret, i64 %ret200), !dbg !31
  %not.cmp202 = icmp eq i64 %call201, 0, !dbg !31
  %not203 = zext i1 %not.cmp202 to i64, !dbg !31
  %cond204 = trunc i64 %not203 to i1, !dbg !31
  br i1 %cond204, label %then205, label %else206, !dbg !31

then205:                                          ; preds = %merge195
  ret i64 0, !dbg !32

else206:                                          ; preds = %merge195
  br label %merge207, !dbg !32

merge207:                                         ; preds = %else206
  %s.ptr208 = inttoptr i64 %payload166 to ptr, !dbg !32
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 3, !dbg !32
  %type_params = load i64, ptr %field209, align 8, !dbg !32
  %s.ptr210 = inttoptr i64 %payload174 to ptr, !dbg !32
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 3, !dbg !32
  %type_params212 = load i64, ptr %field211, align 8, !dbg !32
  %call213 = call i64 @string_list_equal(i64 %type_params, i64 %type_params212), !dbg !32
  %not.cmp214 = icmp eq i64 %call213, 0, !dbg !32
  %not215 = zext i1 %not.cmp214 to i64, !dbg !32
  %cond216 = trunc i64 %not215 to i1, !dbg !32
  br i1 %cond216, label %then217, label %else218, !dbg !32

then217:                                          ; preds = %merge207
  ret i64 0, !dbg !33

else218:                                          ; preds = %merge207
  br label %merge219, !dbg !33

merge219:                                         ; preds = %else218
  %s.ptr220 = inttoptr i64 %payload166 to ptr, !dbg !29
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr220, i32 0, i32 4, !dbg !29
  %effects = load i64, ptr %field221, align 8, !dbg !29
  %s.ptr222 = inttoptr i64 %payload174 to ptr, !dbg !29
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr222, i32 0, i32 4, !dbg !29
  %effects224 = load i64, ptr %field223, align 8, !dbg !29
  %call225 = call i64 @string_list_equal(i64 %effects, i64 %effects224), !dbg !29
  ret i64 %call225, !dbg !29

match.arm226:                                     ; preds = %match.next173
  ret i64 0, !dbg !28

match.arm228:                                     ; preds = %match.next165
  %payload231 = ashr i64 %a12, 8, !dbg !28
  %b232 = load i64, ptr %b, align 8, !dbg !28, !tbaa !5
  %match.res233 = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res233, align 8, !dbg !28
  %tag234 = and i64 %b232, 255, !dbg !28
  %match.cmp237 = icmp eq i64 %tag234, 8, !dbg !28
  br i1 %match.cmp237, label %match.arm236, label %match.next238, !dbg !28

match.next230:                                    ; preds = %match.next165
  %match.cmp262 = icmp eq i64 %tag14, 9, !dbg !34
  br i1 %match.cmp262, label %match.arm261, label %match.next263, !dbg !34

match.end235:                                     ; No predecessors!
  %match.val260 = load i64, ptr %match.res233, align 8, !dbg !34
  store i64 %match.val260, ptr %match.res13, align 8, !dbg !34
  br label %match.end15, !dbg !34

match.arm236:                                     ; preds = %match.arm228
  %payload239 = ashr i64 %b232, 8, !dbg !28
  %s.ptr240 = inttoptr i64 %payload231 to ptr, !dbg !28
  %field241 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr240, i32 0, i32 0, !dbg !28
  %name242 = load i64, ptr %field241, align 8, !dbg !28
  %s.ptr243 = inttoptr i64 %payload239 to ptr, !dbg !28
  %field244 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr243, i32 0, i32 0, !dbg !28
  %name245 = load i64, ptr %field244, align 8, !dbg !28
  %streq246 = call i64 @str_eq(i64 %name242, i64 %name245), !dbg !28
  %strne.cmp247 = icmp eq i64 %streq246, 0, !dbg !28
  %strne248 = zext i1 %strne.cmp247 to i64, !dbg !28
  %cond249 = trunc i64 %strne248 to i1, !dbg !28
  br i1 %cond249, label %then250, label %else251, !dbg !28

match.next238:                                    ; preds = %match.arm228
  br label %match.arm259, !dbg !35

then250:                                          ; preds = %match.arm236
  ret i64 0, !dbg !36

else251:                                          ; preds = %match.arm236
  br label %merge252, !dbg !36

merge252:                                         ; preds = %else251
  %s.ptr253 = inttoptr i64 %payload231 to ptr, !dbg !35
  %field254 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr253, i32 0, i32 1, !dbg !35
  %args = load i64, ptr %field254, align 8, !dbg !35
  %s.ptr255 = inttoptr i64 %payload239 to ptr, !dbg !35
  %field256 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr255, i32 0, i32 1, !dbg !35
  %args257 = load i64, ptr %field256, align 8, !dbg !35
  %call258 = call i64 @type_list_equal(i64 %args, i64 %args257), !dbg !35
  ret i64 %call258, !dbg !35

match.arm259:                                     ; preds = %match.next238
  ret i64 0, !dbg !34

match.arm261:                                     ; preds = %match.next230
  %payload264 = ashr i64 %a12, 8, !dbg !34
  %b265 = load i64, ptr %b, align 8, !dbg !34, !tbaa !5
  %match.res266 = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res266, align 8, !dbg !34
  %tag267 = and i64 %b265, 255, !dbg !34
  %match.cmp270 = icmp eq i64 %tag267, 9, !dbg !34
  br i1 %match.cmp270, label %match.arm269, label %match.next271, !dbg !34

match.next263:                                    ; preds = %match.next230
  %match.cmp295 = icmp eq i64 %tag14, 10, !dbg !37
  br i1 %match.cmp295, label %match.arm294, label %match.next296, !dbg !37

match.end268:                                     ; No predecessors!
  %match.val293 = load i64, ptr %match.res266, align 8, !dbg !37
  store i64 %match.val293, ptr %match.res13, align 8, !dbg !37
  br label %match.end15, !dbg !37

match.arm269:                                     ; preds = %match.arm261
  %payload272 = ashr i64 %b265, 8, !dbg !34
  %s.ptr273 = inttoptr i64 %payload264 to ptr, !dbg !34
  %field274 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr273, i32 0, i32 0, !dbg !34
  %name275 = load i64, ptr %field274, align 8, !dbg !34
  %s.ptr276 = inttoptr i64 %payload272 to ptr, !dbg !34
  %field277 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr276, i32 0, i32 0, !dbg !34
  %name278 = load i64, ptr %field277, align 8, !dbg !34
  %streq279 = call i64 @str_eq(i64 %name275, i64 %name278), !dbg !34
  %strne.cmp280 = icmp eq i64 %streq279, 0, !dbg !34
  %strne281 = zext i1 %strne.cmp280 to i64, !dbg !34
  %cond282 = trunc i64 %strne281 to i1, !dbg !34
  br i1 %cond282, label %then283, label %else284, !dbg !34

match.next271:                                    ; preds = %match.arm261
  br label %match.arm292, !dbg !38

then283:                                          ; preds = %match.arm269
  ret i64 0, !dbg !39

else284:                                          ; preds = %match.arm269
  br label %merge285, !dbg !39

merge285:                                         ; preds = %else284
  %s.ptr286 = inttoptr i64 %payload264 to ptr, !dbg !38
  %field287 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr286, i32 0, i32 1, !dbg !38
  %bounds = load i64, ptr %field287, align 8, !dbg !38
  %s.ptr288 = inttoptr i64 %payload272 to ptr, !dbg !38
  %field289 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr288, i32 0, i32 1, !dbg !38
  %bounds290 = load i64, ptr %field289, align 8, !dbg !38
  %call291 = call i64 @type_list_equal(i64 %bounds, i64 %bounds290), !dbg !38
  ret i64 %call291, !dbg !38

match.arm292:                                     ; preds = %match.next271
  ret i64 0, !dbg !37

match.arm294:                                     ; preds = %match.next263
  %payload297 = ashr i64 %a12, 8, !dbg !37
  %b298 = load i64, ptr %b, align 8, !dbg !37, !tbaa !5
  %match.res299 = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res299, align 8, !dbg !37
  %tag300 = and i64 %b298, 255, !dbg !37
  %match.cmp303 = icmp eq i64 %tag300, 10, !dbg !37
  br i1 %match.cmp303, label %match.arm302, label %match.next304, !dbg !37

match.next296:                                    ; preds = %match.next263
  br label %match.arm315, !dbg !40

match.end301:                                     ; No predecessors!
  %match.val314 = load i64, ptr %match.res299, align 8, !dbg !40
  store i64 %match.val314, ptr %match.res13, align 8, !dbg !40
  br label %match.end15, !dbg !40

match.arm302:                                     ; preds = %match.arm294
  %payload305 = ashr i64 %b298, 8, !dbg !37
  %s.ptr306 = inttoptr i64 %payload297 to ptr, !dbg !41
  %field307 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr306, i32 0, i32 0, !dbg !41
  %name308 = load i64, ptr %field307, align 8, !dbg !41
  %s.ptr309 = inttoptr i64 %payload305 to ptr, !dbg !41
  %field310 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr309, i32 0, i32 0, !dbg !41
  %name311 = load i64, ptr %field310, align 8, !dbg !41
  %streq312 = call i64 @str_eq(i64 %name308, i64 %name311), !dbg !41
  ret i64 %streq312, !dbg !41

match.next304:                                    ; preds = %match.arm294
  br label %match.arm313, !dbg !41

match.arm313:                                     ; preds = %match.next304
  ret i64 0, !dbg !40

match.arm315:                                     ; preds = %match.next296
  ret i64 0, !dbg !11
}

declare i64 @str_eq(i64, i64)

define internal i64 @type_list_equal(i64 %0, i64 %1) !dbg !42 {
entry:
  %a = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %a, align 8, !dbg !43
  %b = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %b, align 8, !dbg !43
  %a1 = load i64, ptr %a, align 8, !dbg !43, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %a1), !dbg !43
  %b2 = load i64, ptr %b, align 8, !dbg !43, !tbaa !5
  %tlen3 = call i64 @__typed_list_len(i64 %b2), !dbg !43
  %ne = icmp ne i64 %tlen, %tlen3, !dbg !43
  %ne.i64 = zext i1 %ne to i64, !dbg !43
  %cond = trunc i64 %ne.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret i64 0, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !46, !tbaa !5
  %tlen5 = call i64 @__typed_list_len(i64 %a4), !dbg !46
  %i = alloca i64, align 8, !dbg !46
  store i64 0, ptr %i, align 8, !dbg !46
  br label %for.cond, !dbg !46

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !46
  %cmp = icmp slt i64 %i6, %tlen5, !dbg !46
  br i1 %cmp, label %for.body, label %for.end, !dbg !46

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !46, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !46, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %a7, i64 %i8), !dbg !46
  %b9 = load i64, ptr %b, align 8, !dbg !46, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !46, !tbaa !5
  %tget11 = call i64 @__typed_list_get_8(i64 %b9, i64 %i10), !dbg !46
  %call = call i64 @types_equal(i64 %tget, i64 %tget11), !dbg !46
  %not.cmp = icmp eq i64 %call, 0, !dbg !46
  %not = zext i1 %not.cmp to i64, !dbg !46
  %cond12 = trunc i64 %not to i1, !dbg !46
  br i1 %cond12, label %then13, label %else14, !dbg !46

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %i, align 8, !dbg !47
  %i.next = add i64 %i.cur, 1, !dbg !47
  store i64 %i.next, ptr %i, align 8, !dbg !47
  br label %for.cond, !dbg !47

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !48

then13:                                           ; preds = %for.body
  ret i64 0, !dbg !47

else14:                                           ; preds = %for.body
  br label %merge15, !dbg !47

merge15:                                          ; preds = %else14
  br label %for.inc, !dbg !47
}

define internal i64 @string_list_equal(i64 %0, i64 %1) !dbg !44 {
entry:
  %a = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %a, align 8, !dbg !49
  %b = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %b, align 8, !dbg !49
  %a1 = load i64, ptr %a, align 8, !dbg !49, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %a1), !dbg !49
  %b2 = load i64, ptr %b, align 8, !dbg !49, !tbaa !5
  %tlen3 = call i64 @__typed_list_len(i64 %b2), !dbg !49
  %ne = icmp ne i64 %tlen, %tlen3, !dbg !49
  %ne.i64 = zext i1 %ne to i64, !dbg !49
  %cond = trunc i64 %ne.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret i64 0, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !52, !tbaa !5
  %tlen5 = call i64 @__typed_list_len(i64 %a4), !dbg !52
  %i = alloca i64, align 8, !dbg !52
  store i64 0, ptr %i, align 8, !dbg !52
  br label %for.cond, !dbg !52

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !52
  %cmp = icmp slt i64 %i6, %tlen5, !dbg !52
  br i1 %cmp, label %for.body, label %for.end, !dbg !52

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !52, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !52, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %a7, i64 %i8), !dbg !52
  %b9 = load i64, ptr %b, align 8, !dbg !52, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !52, !tbaa !5
  %tget11 = call i64 @__typed_list_get_8(i64 %b9, i64 %i10), !dbg !52
  %ne12 = icmp ne i64 %tget, %tget11, !dbg !52
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !52
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !52
  br i1 %cond14, label %then15, label %else16, !dbg !52

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !53
  %i.next = add i64 %i.cur, 1, !dbg !53
  store i64 %i.next, ptr %i, align 8, !dbg !53
  br label %for.cond, !dbg !53

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !43

then15:                                           ; preds = %for.body
  ret i64 0, !dbg !53

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !53

merge17:                                          ; preds = %else16
  br label %for.inc, !dbg !53
}

define i64 @compatible(i64 %0, i64 %1) !dbg !54 {
entry:
  %a = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %a, align 8, !dbg !11
  %b = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %b, align 8, !dbg !11
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %a1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.arm5
  %match.val = load i64, ptr %match.res, align 8, !dbg !55
  %b6 = load i64, ptr %b, align 8, !dbg !55, !tbaa !5
  %match.res7 = alloca i64, align 8, !dbg !55
  store i64 0, ptr %match.res7, align 8, !dbg !55
  %tag8 = and i64 %b6, 255, !dbg !55
  %match.cmp11 = icmp eq i64 %tag8, 1, !dbg !55
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !55

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !56

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 11, !dbg !56
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !56

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !55

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !55

match.arm5:                                       ; preds = %match.next4
  br label %match.end, !dbg !55

match.end9:                                       ; preds = %match.arm16
  %match.val17 = load i64, ptr %match.res7, align 8, !dbg !57
  %a18 = load i64, ptr %a, align 8, !dbg !58, !tbaa !5
  %b19 = load i64, ptr %b, align 8, !dbg !58, !tbaa !5
  %call = call i64 @types_equal(i64 %a18, i64 %b19), !dbg !58
  ret i64 %call, !dbg !58

match.arm10:                                      ; preds = %match.end
  ret i64 1, !dbg !59

match.next12:                                     ; preds = %match.end
  %match.cmp14 = icmp eq i64 %tag8, 11, !dbg !59
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !59

match.arm13:                                      ; preds = %match.next12
  ret i64 1, !dbg !57

match.next15:                                     ; preds = %match.next12
  br label %match.arm16, !dbg !57

match.arm16:                                      ; preds = %match.next15
  br label %match.end9, !dbg !57
}

define i64 @is_numeric(i64 %0) !dbg !60 {
entry:
  %t = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %t, align 8, !dbg !58
  %t1 = load i64, ptr %t, align 8, !dbg !58, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !58
  store i64 0, ptr %match.res, align 8, !dbg !58
  %tag = and i64 %t1, 255, !dbg !58
  %match.cmp = icmp eq i64 %tag, 0, !dbg !58
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !58

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !61
  ret i64 %match.val, !dbg !61

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !58
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %name = load i64, ptr %field, align 8, !dbg !58
  %call = call i64 @is_integer_name(i64 %name), !dbg !58
  %cond = trunc i64 %call to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !62

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !63

else:                                             ; preds = %match.arm
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !62
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !62
  %name4 = load i64, ptr %field3, align 8, !dbg !62
  %call5 = call i64 @is_float_name(i64 %name4), !dbg !62
  ret i64 %call5, !dbg !62

match.arm6:                                       ; preds = %match.next
  ret i64 0, !dbg !61
}

define internal i64 @is_integer_name(i64 %0) !dbg !64 {
entry:
  %name = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %name, align 8, !dbg !65
  %name1 = load i64, ptr %name, align 8, !dbg !65, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !65
  %cond = trunc i64 %streq to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret i64 1, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !71, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !71
  %cond4 = trunc i64 %streq3 to i1, !dbg !71
  br i1 %cond4, label %then5, label %else6, !dbg !71

then5:                                            ; preds = %merge
  ret i64 1, !dbg !72

else6:                                            ; preds = %merge
  br label %merge7, !dbg !72

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !72, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !72
  %cond10 = trunc i64 %streq9 to i1, !dbg !72
  br i1 %cond10, label %then11, label %else12, !dbg !72

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !73

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !73

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !73, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !73
  %cond16 = trunc i64 %streq15 to i1, !dbg !73
  br i1 %cond16, label %then17, label %else18, !dbg !73

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !74

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !74

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !74, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !74
  %cond22 = trunc i64 %streq21 to i1, !dbg !74
  br i1 %cond22, label %then23, label %else24, !dbg !74

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !75

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !75

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !75, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !75
  %cond28 = trunc i64 %streq27 to i1, !dbg !75
  br i1 %cond28, label %then29, label %else30, !dbg !75

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !76

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !76

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !76, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !76
  %cond34 = trunc i64 %streq33 to i1, !dbg !76
  br i1 %cond34, label %then35, label %else36, !dbg !76

then35:                                           ; preds = %merge31
  ret i64 1, !dbg !77

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !77

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !77, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !77
  %cond40 = trunc i64 %streq39 to i1, !dbg !77
  br i1 %cond40, label %then41, label %else42, !dbg !77

then41:                                           ; preds = %merge37
  ret i64 1, !dbg !78

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !78

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !78, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !78
  %cond46 = trunc i64 %streq45 to i1, !dbg !78
  br i1 %cond46, label %then47, label %else48, !dbg !78

then47:                                           ; preds = %merge43
  ret i64 1, !dbg !79

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !79

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !79, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !79
  %cond52 = trunc i64 %streq51 to i1, !dbg !79
  br i1 %cond52, label %then53, label %else54, !dbg !79

then53:                                           ; preds = %merge49
  ret i64 1, !dbg !80

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !80

merge55:                                          ; preds = %else54
  ret i64 0, !dbg !81
}

define internal i64 @is_float_name(i64 %0) !dbg !82 {
entry:
  %name = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %name, align 8, !dbg !81
  %name1 = load i64, ptr %name, align 8, !dbg !81, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !81
  %cond = trunc i64 %streq to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i64 1, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !83, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !83
  %cond4 = trunc i64 %streq3 to i1, !dbg !83
  br i1 %cond4, label %then5, label %else6, !dbg !83

then5:                                            ; preds = %merge
  ret i64 1, !dbg !84

else6:                                            ; preds = %merge
  br label %merge7, !dbg !84

merge7:                                           ; preds = %else6
  ret i64 0, !dbg !85
}

define i64 @is_integer(i64 %0) !dbg !86 {
entry:
  %t = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %t, align 8, !dbg !61
  %t1 = load i64, ptr %t, align 8, !dbg !61, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !61
  store i64 0, ptr %match.res, align 8, !dbg !61
  %tag = and i64 %t1, 255, !dbg !61
  %match.cmp = icmp eq i64 %tag, 0, !dbg !61
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !61

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !87
  ret i64 %match.val, !dbg !87

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !61
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !88
  %name = load i64, ptr %field, align 8, !dbg !88
  %call = call i64 @is_integer_name(i64 %name), !dbg !88
  ret i64 %call, !dbg !88

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !88

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !87
}

define i64 @is_float(i64 %0) !dbg !89 {
entry:
  %t = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %t, align 8, !dbg !87
  %t1 = load i64, ptr %t, align 8, !dbg !87, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !87
  store i64 0, ptr %match.res, align 8, !dbg !87
  %tag = and i64 %t1, 255, !dbg !87
  %match.cmp = icmp eq i64 %tag, 0, !dbg !87
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !87

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !90
  ret i64 %match.val, !dbg !90

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !87
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %name = load i64, ptr %field, align 8, !dbg !91
  %call = call i64 @is_float_name(i64 %name), !dbg !91
  ret i64 %call, !dbg !91

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !91

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !90
}

define i64 @is_signed(i64 %0) !dbg !50 {
entry:
  %t = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %t, align 8, !dbg !90
  %t1 = load i64, ptr %t, align 8, !dbg !90, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !90
  store i64 0, ptr %match.res, align 8, !dbg !90
  %tag = and i64 %t1, 255, !dbg !90
  %match.cmp = icmp eq i64 %tag, 0, !dbg !90
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !90

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !49
  ret i64 %match.val, !dbg !49

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !90
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !90
  %name = load i64, ptr %field, align 8, !dbg !90
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !90
  %cond = trunc i64 %streq to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

match.next:                                       ; preds = %entry
  br label %match.arm50, !dbg !92

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !93

else:                                             ; preds = %match.arm
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !93
  %field3 = getelementptr inbounds nuw { i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !93
  %name4 = load i64, ptr %field3, align 8, !dbg !93
  %streq5 = call i64 @str_eq(i64 %name4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !93
  %cond6 = trunc i64 %streq5 to i1, !dbg !93
  br i1 %cond6, label %then7, label %else8, !dbg !93

then7:                                            ; preds = %merge
  ret i64 1, !dbg !94

else8:                                            ; preds = %merge
  br label %merge9, !dbg !94

merge9:                                           ; preds = %else8
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !94
  %field11 = getelementptr inbounds nuw { i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !94
  %name12 = load i64, ptr %field11, align 8, !dbg !94
  %streq13 = call i64 @str_eq(i64 %name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !94
  %cond14 = trunc i64 %streq13 to i1, !dbg !94
  br i1 %cond14, label %then15, label %else16, !dbg !94

then15:                                           ; preds = %merge9
  ret i64 1, !dbg !95

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !95

merge17:                                          ; preds = %else16
  %s.ptr18 = inttoptr i64 %payload to ptr, !dbg !95
  %field19 = getelementptr inbounds nuw { i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !95
  %name20 = load i64, ptr %field19, align 8, !dbg !95
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !95
  %cond22 = trunc i64 %streq21 to i1, !dbg !95
  br i1 %cond22, label %then23, label %else24, !dbg !95

then23:                                           ; preds = %merge17
  ret i64 1, !dbg !96

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !96

merge25:                                          ; preds = %else24
  %s.ptr26 = inttoptr i64 %payload to ptr, !dbg !96
  %field27 = getelementptr inbounds nuw { i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !96
  %name28 = load i64, ptr %field27, align 8, !dbg !96
  %streq29 = call i64 @str_eq(i64 %name28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !96
  %cond30 = trunc i64 %streq29 to i1, !dbg !96
  br i1 %cond30, label %then31, label %else32, !dbg !96

then31:                                           ; preds = %merge25
  ret i64 1, !dbg !97

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !97

merge33:                                          ; preds = %else32
  %s.ptr34 = inttoptr i64 %payload to ptr, !dbg !97
  %field35 = getelementptr inbounds nuw { i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !97
  %name36 = load i64, ptr %field35, align 8, !dbg !97
  %streq37 = call i64 @str_eq(i64 %name36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !97
  %cond38 = trunc i64 %streq37 to i1, !dbg !97
  br i1 %cond38, label %then39, label %else40, !dbg !97

then39:                                           ; preds = %merge33
  ret i64 1, !dbg !98

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !98

merge41:                                          ; preds = %else40
  %s.ptr42 = inttoptr i64 %payload to ptr, !dbg !98
  %field43 = getelementptr inbounds nuw { i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !98
  %name44 = load i64, ptr %field43, align 8, !dbg !98
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !98
  %cond46 = trunc i64 %streq45 to i1, !dbg !98
  br i1 %cond46, label %then47, label %else48, !dbg !98

then47:                                           ; preds = %merge41
  ret i64 1, !dbg !99

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !99

merge49:                                          ; preds = %else48
  ret i64 0, !dbg !92

match.arm50:                                      ; preds = %match.next
  ret i64 0, !dbg !49
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @field_list_equal(i64 %0, i64 %1) !dbg !100 {
entry:
  %a = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %a, align 8, !dbg !48
  %b = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %b, align 8, !dbg !48
  %a1 = load i64, ptr %a, align 8, !dbg !48, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %a1), !dbg !48
  %b2 = load i64, ptr %b, align 8, !dbg !48, !tbaa !5
  %tlen3 = call i64 @__typed_list_len(i64 %b2), !dbg !48
  %ne = icmp ne i64 %tlen, %tlen3, !dbg !48
  %ne.i64 = zext i1 %ne to i64, !dbg !48
  %cond = trunc i64 %ne.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret i64 0, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !107, !tbaa !5
  %tlen5 = call i64 @__typed_list_len(i64 %a4), !dbg !107
  %i = alloca i64, align 8, !dbg !107
  store i64 0, ptr %i, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !107
  %cmp = icmp slt i64 %i6, %tlen5, !dbg !107
  br i1 %cmp, label %for.body, label %for.end, !dbg !107

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !108, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !108, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %a7, i64 %i8), !dbg !108
  %fa = alloca i64, align 8, !dbg !108
  store i64 %tget, ptr %fa, align 8, !dbg !108
    #dbg_declare(ptr %fa, !102, !DIExpression(), !109)
  %b9 = load i64, ptr %b, align 8, !dbg !110, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !110, !tbaa !5
  %tget11 = call i64 @__typed_list_get_8(i64 %b9, i64 %i10), !dbg !110
  %fb = alloca i64, align 8, !dbg !110
  store i64 %tget11, ptr %fb, align 8, !dbg !110
    #dbg_declare(ptr %fb, !103, !DIExpression(), !111)
  %call = call i64 @FieldInfo.__field_get_name(i64 %tget), !dbg !110
  %call12 = call i64 @FieldInfo.__field_get_name(i64 %tget11), !dbg !110
  %ne13 = icmp ne i64 %call, %call12, !dbg !110
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !110
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !110
  br i1 %cond15, label %then16, label %else17, !dbg !110

for.inc:                                          ; preds = %merge33
  %i.cur = load i64, ptr %i, align 8, !dbg !112
  %i.next = add i64 %i.cur, 1, !dbg !112
  store i64 %i.next, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !113

then16:                                           ; preds = %for.body
  ret i64 0, !dbg !114

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !114

merge18:                                          ; preds = %else17
  %call19 = call i64 @FieldInfo.__field_get_has_default(i64 %tget), !dbg !114
  %call20 = call i64 @FieldInfo.__field_get_has_default(i64 %tget11), !dbg !114
  %ne21 = icmp ne i64 %call19, %call20, !dbg !114
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !114
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !114
  br i1 %cond23, label %then24, label %else25, !dbg !114

then24:                                           ; preds = %merge18
  ret i64 0, !dbg !115

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !115

merge26:                                          ; preds = %else25
  %call27 = call i64 @FieldInfo.__field_get_typ(i64 %tget), !dbg !116
  %fa_typ = alloca i64, align 8, !dbg !116
  store i64 %call27, ptr %fa_typ, align 8, !dbg !116
    #dbg_declare(ptr %fa_typ, !104, !DIExpression(), !117)
  %call28 = call i64 @FieldInfo.__field_get_typ(i64 %tget11), !dbg !118
  %fb_typ = alloca i64, align 8, !dbg !118
  store i64 %call28, ptr %fb_typ, align 8, !dbg !118
    #dbg_declare(ptr %fb_typ, !105, !DIExpression(), !119)
  %call29 = call i64 @types_equal(i64 %call27, i64 %call28), !dbg !118
  %not.cmp = icmp eq i64 %call29, 0, !dbg !118
  %not = zext i1 %not.cmp to i64, !dbg !118
  %cond30 = trunc i64 %not to i1, !dbg !118
  br i1 %cond30, label %then31, label %else32, !dbg !118

then31:                                           ; preds = %merge26
  ret i64 0, !dbg !112

else32:                                           ; preds = %merge26
  br label %merge33, !dbg !112

merge33:                                          ; preds = %else32
  br label %for.inc, !dbg !112
}

declare i64 @FieldInfo.__field_get_name(i64)

declare i64 @FieldInfo.__field_get_has_default(i64)

declare i64 @FieldInfo.__field_get_typ(i64)

define internal i64 @variant_list_equal(i64 %0, i64 %1) !dbg !120 {
entry:
  %a = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %a, align 8, !dbg !113
  %b = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %b, align 8, !dbg !113
  %a1 = load i64, ptr %a, align 8, !dbg !113, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %a1), !dbg !113
  %b2 = load i64, ptr %b, align 8, !dbg !113, !tbaa !5
  %tlen3 = call i64 @__typed_list_len(i64 %b2), !dbg !113
  %ne = icmp ne i64 %tlen, %tlen3, !dbg !113
  %ne.i64 = zext i1 %ne to i64, !dbg !113
  %cond = trunc i64 %ne.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  ret i64 0, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !127, !tbaa !5
  %tlen5 = call i64 @__typed_list_len(i64 %a4), !dbg !127
  %i = alloca i64, align 8, !dbg !127
  store i64 0, ptr %i, align 8, !dbg !127
  br label %for.cond, !dbg !127

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !127
  %cmp = icmp slt i64 %i6, %tlen5, !dbg !127
  br i1 %cmp, label %for.body, label %for.end, !dbg !127

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !128, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !128, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %a7, i64 %i8), !dbg !128
  %va = alloca i64, align 8, !dbg !128
  store i64 %tget, ptr %va, align 8, !dbg !128
    #dbg_declare(ptr %va, !122, !DIExpression(), !129)
  %b9 = load i64, ptr %b, align 8, !dbg !130, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !130, !tbaa !5
  %tget11 = call i64 @__typed_list_get_8(i64 %b9, i64 %i10), !dbg !130
  %vb = alloca i64, align 8, !dbg !130
  store i64 %tget11, ptr %vb, align 8, !dbg !130
    #dbg_declare(ptr %vb, !123, !DIExpression(), !131)
  %call = call i64 @VariantInfo.__field_get_name(i64 %tget), !dbg !130
  %call12 = call i64 @VariantInfo.__field_get_name(i64 %tget11), !dbg !130
  %ne13 = icmp ne i64 %call, %call12, !dbg !130
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !130
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !130
  br i1 %cond15, label %then16, label %else17, !dbg !130

for.inc:                                          ; preds = %merge25
  %i.cur = load i64, ptr %i, align 8, !dbg !132
  %i.next = add i64 %i.cur, 1, !dbg !132
  store i64 %i.next, ptr %i, align 8, !dbg !132
  br label %for.cond, !dbg !132

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !133

then16:                                           ; preds = %for.body
  ret i64 0, !dbg !134

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !134

merge18:                                          ; preds = %else17
  %call19 = call i64 @VariantInfo.__field_get_types(i64 %tget), !dbg !135
  %va_types = alloca i64, align 8, !dbg !135
  store i64 %call19, ptr %va_types, align 8, !dbg !135
    #dbg_declare(ptr %va_types, !124, !DIExpression(), !136)
  %call20 = call i64 @VariantInfo.__field_get_types(i64 %tget11), !dbg !137
  %vb_types = alloca i64, align 8, !dbg !137
  store i64 %call20, ptr %vb_types, align 8, !dbg !137
    #dbg_declare(ptr %vb_types, !125, !DIExpression(), !138)
  %call21 = call i64 @type_list_equal(i64 %call19, i64 %call20), !dbg !137
  %not.cmp = icmp eq i64 %call21, 0, !dbg !137
  %not = zext i1 %not.cmp to i64, !dbg !137
  %cond22 = trunc i64 %not to i1, !dbg !137
  br i1 %cond22, label %then23, label %else24, !dbg !137

then23:                                           ; preds = %merge18
  ret i64 0, !dbg !132

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !132

merge25:                                          ; preds = %else24
  br label %for.inc, !dbg !132
}

declare i64 @VariantInfo.__field_get_name(i64)

declare i64 @VariantInfo.__field_get_types(i64)

define internal i64 @func_type_list_equal(i64 %0, i64 %1) !dbg !66 {
entry:
  %a = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %a, align 8, !dbg !133
  %b = alloca i64, align 8, !dbg !133
  store i64 %1, ptr %b, align 8, !dbg !133
  %a1 = load i64, ptr %a, align 8, !dbg !133, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %a1), !dbg !133
  %b2 = load i64, ptr %b, align 8, !dbg !133, !tbaa !5
  %tlen3 = call i64 @__typed_list_len(i64 %b2), !dbg !133
  %ne = icmp ne i64 %tlen, %tlen3, !dbg !133
  %ne.i64 = zext i1 %ne to i64, !dbg !133
  %cond = trunc i64 %ne.i64 to i1, !dbg !133
  br i1 %cond, label %then, label %else, !dbg !133

then:                                             ; preds = %entry
  ret i64 0, !dbg !139

else:                                             ; preds = %entry
  br label %merge, !dbg !139

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !140, !tbaa !5
  %tlen5 = call i64 @__typed_list_len(i64 %a4), !dbg !140
  %i = alloca i64, align 8, !dbg !140
  store i64 0, ptr %i, align 8, !dbg !140
  br label %for.cond, !dbg !140

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !140
  %cmp = icmp slt i64 %i6, %tlen5, !dbg !140
  br i1 %cmp, label %for.body, label %for.end, !dbg !140

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !141, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !141, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %a7, i64 %i8), !dbg !141
  %shl = shl i64 %tget, 8, !dbg !141
  %enum = or i64 %shl, 7, !dbg !141
  %fa = alloca i64, align 8, !dbg !141
  store i64 %enum, ptr %fa, align 8, !dbg !141
    #dbg_declare(ptr %fa, !68, !DIExpression(), !142)
  %b9 = load i64, ptr %b, align 8, !dbg !143, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !143, !tbaa !5
  %tget11 = call i64 @__typed_list_get_8(i64 %b9, i64 %i10), !dbg !143
  %shl12 = shl i64 %tget11, 8, !dbg !143
  %enum13 = or i64 %shl12, 7, !dbg !143
  %fb = alloca i64, align 8, !dbg !143
  store i64 %enum13, ptr %fb, align 8, !dbg !143
    #dbg_declare(ptr %fb, !70, !DIExpression(), !144)
  %call = call i64 @types_equal(i64 %enum, i64 %enum13), !dbg !143
  %not.cmp = icmp eq i64 %call, 0, !dbg !143
  %not = zext i1 %not.cmp to i64, !dbg !143
  %cond14 = trunc i64 %not to i1, !dbg !143
  br i1 %cond14, label %then15, label %else16, !dbg !143

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !145
  %i.next = add i64 %i.cur, 1, !dbg !145
  store i64 %i.next, ptr %i, align 8, !dbg !145
  br label %for.cond, !dbg !145

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !65

then15:                                           ; preds = %for.body
  ret i64 0, !dbg !145

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !145

merge17:                                          ; preds = %else16
  br label %for.inc, !dbg !145
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/builtin.vl", directory: ".")
!2 = distinct !DISubprogram(name: "types_equal", linkageName: "types_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 10, column: 13, scope: !2)
!10 = !DILocation(line: 16, column: 13, scope: !2)
!11 = !DILocation(line: 163, column: 13, scope: !2)
!12 = !DILocation(line: 28, column: 21, scope: !2)
!13 = !DILocation(line: 25, column: 21, scope: !2)
!14 = !DILocation(line: 38, column: 21, scope: !2)
!15 = !DILocation(line: 35, column: 21, scope: !2)
!16 = !DILocation(line: 51, column: 21, scope: !2)
!17 = !DILocation(line: 48, column: 21, scope: !2)
!18 = !DILocation(line: 46, column: 25, scope: !2)
!19 = !DILocation(line: 61, column: 21, scope: !2)
!20 = !DILocation(line: 58, column: 21, scope: !2)
!21 = !DILocation(line: 74, column: 21, scope: !2)
!22 = !DILocation(line: 71, column: 21, scope: !2)
!23 = !DILocation(line: 69, column: 25, scope: !2)
!24 = !DILocation(line: 88, column: 21, scope: !2)
!25 = !DILocation(line: 85, column: 21, scope: !2)
!26 = !DILocation(line: 99, column: 21, scope: !2)
!27 = !DILocation(line: 96, column: 21, scope: !2)
!28 = !DILocation(line: 121, column: 21, scope: !2)
!29 = !DILocation(line: 118, column: 21, scope: !2)
!30 = !DILocation(line: 107, column: 25, scope: !2)
!31 = !DILocation(line: 110, column: 25, scope: !2)
!32 = !DILocation(line: 113, column: 25, scope: !2)
!33 = !DILocation(line: 116, column: 25, scope: !2)
!34 = !DILocation(line: 134, column: 21, scope: !2)
!35 = !DILocation(line: 131, column: 21, scope: !2)
!36 = !DILocation(line: 129, column: 25, scope: !2)
!37 = !DILocation(line: 147, column: 21, scope: !2)
!38 = !DILocation(line: 144, column: 21, scope: !2)
!39 = !DILocation(line: 142, column: 25, scope: !2)
!40 = !DILocation(line: 158, column: 21, scope: !2)
!41 = !DILocation(line: 155, column: 21, scope: !2)
!42 = distinct !DISubprogram(name: "type_list_equal", linkageName: "type_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 253, column: 5, scope: !44)
!44 = distinct !DISubprogram(name: "string_list_equal", linkageName: "string_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 258, column: 9, scope: !42)
!46 = !DILocation(line: 260, column: 5, scope: !42)
!47 = !DILocation(line: 262, column: 13, scope: !42)
!48 = !DILocation(line: 265, column: 5, scope: !42)
!49 = !DILocation(line: 239, column: 13, scope: !50)
!50 = distinct !DISubprogram(name: "is_signed", linkageName: "is_signed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 246, column: 9, scope: !44)
!52 = !DILocation(line: 248, column: 5, scope: !44)
!53 = !DILocation(line: 250, column: 13, scope: !44)
!54 = distinct !DISubprogram(name: "compatible", linkageName: "compatible", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 174, column: 13, scope: !54)
!56 = !DILocation(line: 171, column: 13, scope: !54)
!57 = !DILocation(line: 183, column: 13, scope: !54)
!58 = !DILocation(line: 187, column: 5, scope: !54)
!59 = !DILocation(line: 180, column: 13, scope: !54)
!60 = distinct !DISubprogram(name: "is_numeric", linkageName: "is_numeric", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 199, column: 13, scope: !60)
!62 = !DILocation(line: 196, column: 13, scope: !60)
!63 = !DILocation(line: 194, column: 17, scope: !60)
!64 = distinct !DISubprogram(name: "is_integer_name", linkageName: "is_integer_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 321, column: 5, scope: !66)
!66 = distinct !DISubprogram(name: "func_type_list_equal", linkageName: "func_type_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !70}
!68 = !DILocalVariable(name: "fa", scope: !66, file: !1, line: 315, type: !69)
!69 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!70 = !DILocalVariable(name: "fb", scope: !66, file: !1, line: 316, type: !69)
!71 = !DILocation(line: 325, column: 23, scope: !64)
!72 = !DILocation(line: 326, column: 24, scope: !64)
!73 = !DILocation(line: 327, column: 24, scope: !64)
!74 = !DILocation(line: 328, column: 24, scope: !64)
!75 = !DILocation(line: 329, column: 23, scope: !64)
!76 = !DILocation(line: 330, column: 24, scope: !64)
!77 = !DILocation(line: 331, column: 24, scope: !64)
!78 = !DILocation(line: 332, column: 24, scope: !64)
!79 = !DILocation(line: 333, column: 26, scope: !64)
!80 = !DILocation(line: 334, column: 26, scope: !64)
!81 = !DILocation(line: 335, column: 5, scope: !64)
!82 = distinct !DISubprogram(name: "is_float_name", linkageName: "is_float_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 339, column: 24, scope: !82)
!84 = !DILocation(line: 340, column: 24, scope: !82)
!85 = !DILocation(line: 341, column: 5, scope: !82)
!86 = distinct !DISubprogram(name: "is_integer", linkageName: "is_integer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 210, column: 13, scope: !86)
!88 = !DILocation(line: 207, column: 13, scope: !86)
!89 = distinct !DISubprogram(name: "is_float", linkageName: "is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 221, column: 13, scope: !89)
!91 = !DILocation(line: 218, column: 13, scope: !89)
!92 = !DILocation(line: 236, column: 13, scope: !50)
!93 = !DILocation(line: 229, column: 33, scope: !50)
!94 = !DILocation(line: 230, column: 34, scope: !50)
!95 = !DILocation(line: 231, column: 34, scope: !50)
!96 = !DILocation(line: 232, column: 34, scope: !50)
!97 = !DILocation(line: 233, column: 36, scope: !50)
!98 = !DILocation(line: 234, column: 34, scope: !50)
!99 = !DILocation(line: 235, column: 34, scope: !50)
!100 = distinct !DISubprogram(name: "field_list_equal", linkageName: "field_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103, !104, !105}
!102 = !DILocalVariable(name: "fa", scope: !100, file: !1, line: 273, type: !69)
!103 = !DILocalVariable(name: "fb", scope: !100, file: !1, line: 274, type: !69)
!104 = !DILocalVariable(name: "fa_typ", scope: !100, file: !1, line: 282, type: !69)
!105 = !DILocalVariable(name: "fb_typ", scope: !100, file: !1, line: 283, type: !69)
!106 = !DILocation(line: 270, column: 9, scope: !100)
!107 = !DILocation(line: 272, column: 5, scope: !100)
!108 = !DILocation(line: 273, column: 9, scope: !100)
!109 = !DILocation(line: 273, scope: !100)
!110 = !DILocation(line: 274, column: 9, scope: !100)
!111 = !DILocation(line: 274, scope: !100)
!112 = !DILocation(line: 285, column: 13, scope: !100)
!113 = !DILocation(line: 288, column: 5, scope: !100)
!114 = !DILocation(line: 277, column: 13, scope: !100)
!115 = !DILocation(line: 280, column: 13, scope: !100)
!116 = !DILocation(line: 282, column: 9, scope: !100)
!117 = !DILocation(line: 282, scope: !100)
!118 = !DILocation(line: 283, column: 9, scope: !100)
!119 = !DILocation(line: 283, scope: !100)
!120 = distinct !DISubprogram(name: "variant_list_equal", linkageName: "variant_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125}
!122 = !DILocalVariable(name: "va", scope: !120, file: !1, line: 296, type: !69)
!123 = !DILocalVariable(name: "vb", scope: !120, file: !1, line: 297, type: !69)
!124 = !DILocalVariable(name: "va_types", scope: !120, file: !1, line: 301, type: !69)
!125 = !DILocalVariable(name: "vb_types", scope: !120, file: !1, line: 302, type: !69)
!126 = !DILocation(line: 293, column: 9, scope: !120)
!127 = !DILocation(line: 295, column: 5, scope: !120)
!128 = !DILocation(line: 296, column: 9, scope: !120)
!129 = !DILocation(line: 296, scope: !120)
!130 = !DILocation(line: 297, column: 9, scope: !120)
!131 = !DILocation(line: 297, scope: !120)
!132 = !DILocation(line: 304, column: 13, scope: !120)
!133 = !DILocation(line: 307, column: 5, scope: !120)
!134 = !DILocation(line: 299, column: 13, scope: !120)
!135 = !DILocation(line: 301, column: 9, scope: !120)
!136 = !DILocation(line: 301, scope: !120)
!137 = !DILocation(line: 302, column: 9, scope: !120)
!138 = !DILocation(line: 302, scope: !120)
!139 = !DILocation(line: 312, column: 9, scope: !66)
!140 = !DILocation(line: 314, column: 5, scope: !66)
!141 = !DILocation(line: 315, column: 9, scope: !66)
!142 = !DILocation(line: 315, scope: !66)
!143 = !DILocation(line: 316, column: 9, scope: !66)
!144 = !DILocation(line: 316, scope: !66)
!145 = !DILocation(line: 318, column: 13, scope: !66)

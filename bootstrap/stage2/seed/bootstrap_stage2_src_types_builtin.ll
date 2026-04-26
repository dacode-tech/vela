; ModuleID = 'bootstrap/stage2/src/types/builtin.vl'
source_filename = "bootstrap/stage2/src/types/builtin.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Type = type { i8, i64 }

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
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
@TYPE_VOID = constant i64 0

define i1 @types_equal(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8
  %v.i64 = ptrtoint ptr %a1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @Type.Error()
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.arm2
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %b3 = load ptr, ptr %b, align 8, !dbg !5
  %v.i644 = ptrtoint ptr %b3 to i64, !dbg !5
  %match.res5 = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res5, align 8, !dbg !5
  %is.null6 = icmp eq i64 %v.i644, 0, !dbg !5
  br i1 %is.null6, label %tag.null8, label %tag.gep7, !dbg !5

match.arm:                                        ; preds = %tag.done
  ret i1 true, !dbg !5

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !5

match.arm2:                                       ; preds = %match.next
  br label %match.end, !dbg !5

tag.gep7:                                         ; preds = %match.end
  %subj.ptr10 = inttoptr i64 %v.i644 to ptr, !dbg !5
  %tag.ptr11 = getelementptr inbounds nuw %Type, ptr %subj.ptr10, i32 0, i32 0, !dbg !5
  %tag.i812 = load i8, ptr %tag.ptr11, align 1, !dbg !5
  %tag.ext13 = zext i8 %tag.i812 to i64, !dbg !5
  br label %tag.done9, !dbg !5

tag.null8:                                        ; preds = %match.end
  %tag.mask14 = and i64 %v.i644, 255, !dbg !5
  br label %tag.done9, !dbg !5

tag.done9:                                        ; preds = %tag.null8, %tag.gep7
  %tag15 = phi i64 [ %tag.ext13, %tag.gep7 ], [ %tag.mask14, %tag.null8 ], !dbg !5
  %ctor.ptr18 = call ptr @Type.Error(), !dbg !5
  %ctag.ptr19 = getelementptr inbounds nuw %Type, ptr %ctor.ptr18, i32 0, i32 0, !dbg !5
  %ctag.i820 = load i8, ptr %ctag.ptr19, align 1, !dbg !5
  %ctag21 = zext i8 %ctag.i820 to i64, !dbg !5
  %match.cmp22 = icmp eq i64 %tag15, %ctag21, !dbg !5
  br i1 %match.cmp22, label %match.arm17, label %match.next23, !dbg !5

match.end16:                                      ; preds = %match.arm24
  %match.val25 = load i64, ptr %match.res5, align 8, !dbg !6
  %a26 = load ptr, ptr %a, align 8, !dbg !6
  %v.i6427 = ptrtoint ptr %a26 to i64, !dbg !6
  %match.res28 = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res28, align 8, !dbg !6
  %is.null29 = icmp eq i64 %v.i6427, 0, !dbg !6
  br i1 %is.null29, label %tag.null31, label %tag.gep30, !dbg !6

match.arm17:                                      ; preds = %tag.done9
  ret i1 true, !dbg !6

match.next23:                                     ; preds = %tag.done9
  br label %match.arm24, !dbg !6

match.arm24:                                      ; preds = %match.next23
  br label %match.end16, !dbg !6

tag.gep30:                                        ; preds = %match.end16
  %subj.ptr33 = inttoptr i64 %v.i6427 to ptr, !dbg !6
  %tag.ptr34 = getelementptr inbounds nuw %Type, ptr %subj.ptr33, i32 0, i32 0, !dbg !6
  %tag.i835 = load i8, ptr %tag.ptr34, align 1, !dbg !6
  %tag.ext36 = zext i8 %tag.i835 to i64, !dbg !6
  br label %tag.done32, !dbg !6

tag.null31:                                       ; preds = %match.end16
  %tag.mask37 = and i64 %v.i6427, 255, !dbg !6
  br label %tag.done32, !dbg !6

tag.done32:                                       ; preds = %tag.null31, %tag.gep30
  %tag38 = phi i64 [ %tag.ext36, %tag.gep30 ], [ %tag.mask37, %tag.null31 ], !dbg !6
  %ctor.ptr41 = call ptr @Type.Prim(), !dbg !6
  %ctag.ptr42 = getelementptr inbounds nuw %Type, ptr %ctor.ptr41, i32 0, i32 0, !dbg !6
  %ctag.i843 = load i8, ptr %ctag.ptr42, align 1, !dbg !6
  %ctag44 = zext i8 %ctag.i843 to i64, !dbg !6
  %match.cmp45 = icmp eq i64 %tag38, %ctag44, !dbg !6
  br i1 %match.cmp45, label %match.arm40, label %match.next46, !dbg !6

match.end39:                                      ; preds = %match.end565, %match.end509, %match.end453, %match.end359, %match.end317, %match.end275, %match.end219, %match.end174, %match.end128, %match.end95, %match.end60
  %match.val585 = load i64, ptr %match.res28, align 8, !dbg !7
  %r.i1586 = trunc i64 %match.val585 to i1, !dbg !7
  ret i1 %r.i1586, !dbg !7

match.arm40:                                      ; preds = %tag.done32
  %subj.ptr2 = inttoptr i64 %v.i6427 to ptr, !dbg !6
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !6
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !6
  %b47 = load ptr, ptr %b, align 8, !dbg !6
  %v.i6448 = ptrtoint ptr %b47 to i64, !dbg !6
  %match.res49 = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res49, align 8, !dbg !6
  %is.null50 = icmp eq i64 %v.i6448, 0, !dbg !6
  br i1 %is.null50, label %tag.null52, label %tag.gep51, !dbg !6

match.next46:                                     ; preds = %tag.done32
  %ctor.ptr76 = call ptr @Type.Void(), !dbg !8
  %ctag.ptr77 = getelementptr inbounds nuw %Type, ptr %ctor.ptr76, i32 0, i32 0, !dbg !8
  %ctag.i878 = load i8, ptr %ctag.ptr77, align 1, !dbg !8
  %ctag79 = zext i8 %ctag.i878 to i64, !dbg !8
  %match.cmp80 = icmp eq i64 %tag38, %ctag79, !dbg !8
  br i1 %match.cmp80, label %match.arm75, label %match.next81, !dbg !8

tag.gep51:                                        ; preds = %match.arm40
  %subj.ptr54 = inttoptr i64 %v.i6448 to ptr, !dbg !6
  %tag.ptr55 = getelementptr inbounds nuw %Type, ptr %subj.ptr54, i32 0, i32 0, !dbg !6
  %tag.i856 = load i8, ptr %tag.ptr55, align 1, !dbg !6
  %tag.ext57 = zext i8 %tag.i856 to i64, !dbg !6
  br label %tag.done53, !dbg !6

tag.null52:                                       ; preds = %match.arm40
  %tag.mask58 = and i64 %v.i6448, 255, !dbg !6
  br label %tag.done53, !dbg !6

tag.done53:                                       ; preds = %tag.null52, %tag.gep51
  %tag59 = phi i64 [ %tag.ext57, %tag.gep51 ], [ %tag.mask58, %tag.null52 ], !dbg !6
  %ctor.ptr62 = call ptr @Type.Prim(), !dbg !6
  %ctag.ptr63 = getelementptr inbounds nuw %Type, ptr %ctor.ptr62, i32 0, i32 0, !dbg !6
  %ctag.i864 = load i8, ptr %ctag.ptr63, align 1, !dbg !6
  %ctag65 = zext i8 %ctag.i864 to i64, !dbg !6
  %match.cmp66 = icmp eq i64 %tag59, %ctag65, !dbg !6
  br i1 %match.cmp66, label %match.arm61, label %match.next67, !dbg !6

match.end60:                                      ; No predecessors!
  %match.val74 = load i64, ptr %match.res49, align 8, !dbg !8
  store i64 %match.val74, ptr %match.res28, align 8, !dbg !8
  br label %match.end39, !dbg !8

match.arm61:                                      ; preds = %tag.done53
  %subj.ptr268 = inttoptr i64 %v.i6448 to ptr, !dbg !6
  %pay.ptr69 = getelementptr inbounds nuw %Type, ptr %subj.ptr268, i32 0, i32 1, !dbg !6
  %payload70 = load i64, ptr %pay.ptr69, align 8, !dbg !6
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !9
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !9
  %xm.ptr71 = inttoptr i64 %payload70 to ptr, !dbg !9
  %fget72 = call i64 @PrimType.__field_get_name(ptr %xm.ptr71), !dbg !9
  %streq = call i64 @str_eq(i64 %fget, i64 %fget72), !dbg !9
  %r.i1 = trunc i64 %streq to i1, !dbg !9
  ret i1 %r.i1, !dbg !9

match.next67:                                     ; preds = %tag.done53
  br label %match.arm73, !dbg !9

match.arm73:                                      ; preds = %match.next67
  ret i1 false, !dbg !8

match.arm75:                                      ; preds = %match.next46
  %b82 = load ptr, ptr %b, align 8, !dbg !8
  %v.i6483 = ptrtoint ptr %b82 to i64, !dbg !8
  %match.res84 = alloca i64, align 8, !dbg !8
  store i64 0, ptr %match.res84, align 8, !dbg !8
  %is.null85 = icmp eq i64 %v.i6483, 0, !dbg !8
  br i1 %is.null85, label %tag.null87, label %tag.gep86, !dbg !8

match.next81:                                     ; preds = %match.next46
  %ctor.ptr106 = call ptr @Type.Ref(), !dbg !10
  %ctag.ptr107 = getelementptr inbounds nuw %Type, ptr %ctor.ptr106, i32 0, i32 0, !dbg !10
  %ctag.i8108 = load i8, ptr %ctag.ptr107, align 1, !dbg !10
  %ctag109 = zext i8 %ctag.i8108 to i64, !dbg !10
  %match.cmp110 = icmp eq i64 %tag38, %ctag109, !dbg !10
  br i1 %match.cmp110, label %match.arm105, label %match.next111, !dbg !10

tag.gep86:                                        ; preds = %match.arm75
  %subj.ptr89 = inttoptr i64 %v.i6483 to ptr, !dbg !8
  %tag.ptr90 = getelementptr inbounds nuw %Type, ptr %subj.ptr89, i32 0, i32 0, !dbg !8
  %tag.i891 = load i8, ptr %tag.ptr90, align 1, !dbg !8
  %tag.ext92 = zext i8 %tag.i891 to i64, !dbg !8
  br label %tag.done88, !dbg !8

tag.null87:                                       ; preds = %match.arm75
  %tag.mask93 = and i64 %v.i6483, 255, !dbg !8
  br label %tag.done88, !dbg !8

tag.done88:                                       ; preds = %tag.null87, %tag.gep86
  %tag94 = phi i64 [ %tag.ext92, %tag.gep86 ], [ %tag.mask93, %tag.null87 ], !dbg !8
  %ctor.ptr97 = call ptr @Type.Void(), !dbg !8
  %ctag.ptr98 = getelementptr inbounds nuw %Type, ptr %ctor.ptr97, i32 0, i32 0, !dbg !8
  %ctag.i899 = load i8, ptr %ctag.ptr98, align 1, !dbg !8
  %ctag100 = zext i8 %ctag.i899 to i64, !dbg !8
  %match.cmp101 = icmp eq i64 %tag94, %ctag100, !dbg !8
  br i1 %match.cmp101, label %match.arm96, label %match.next102, !dbg !8

match.end95:                                      ; No predecessors!
  %match.val104 = load i64, ptr %match.res84, align 8, !dbg !10
  store i64 %match.val104, ptr %match.res28, align 8, !dbg !10
  br label %match.end39, !dbg !10

match.arm96:                                      ; preds = %tag.done88
  ret i1 true, !dbg !11

match.next102:                                    ; preds = %tag.done88
  br label %match.arm103, !dbg !11

match.arm103:                                     ; preds = %match.next102
  ret i1 false, !dbg !10

match.arm105:                                     ; preds = %match.next81
  %subj.ptr2112 = inttoptr i64 %v.i6427 to ptr, !dbg !10
  %pay.ptr113 = getelementptr inbounds nuw %Type, ptr %subj.ptr2112, i32 0, i32 1, !dbg !10
  %payload114 = load i64, ptr %pay.ptr113, align 8, !dbg !10
  %b115 = load ptr, ptr %b, align 8, !dbg !10
  %v.i64116 = ptrtoint ptr %b115 to i64, !dbg !10
  %match.res117 = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res117, align 8, !dbg !10
  %is.null118 = icmp eq i64 %v.i64116, 0, !dbg !10
  br i1 %is.null118, label %tag.null120, label %tag.gep119, !dbg !10

match.next111:                                    ; preds = %match.next81
  %ctor.ptr152 = call ptr @Type.Slice(), !dbg !12
  %ctag.ptr153 = getelementptr inbounds nuw %Type, ptr %ctor.ptr152, i32 0, i32 0, !dbg !12
  %ctag.i8154 = load i8, ptr %ctag.ptr153, align 1, !dbg !12
  %ctag155 = zext i8 %ctag.i8154 to i64, !dbg !12
  %match.cmp156 = icmp eq i64 %tag38, %ctag155, !dbg !12
  br i1 %match.cmp156, label %match.arm151, label %match.next157, !dbg !12

tag.gep119:                                       ; preds = %match.arm105
  %subj.ptr122 = inttoptr i64 %v.i64116 to ptr, !dbg !10
  %tag.ptr123 = getelementptr inbounds nuw %Type, ptr %subj.ptr122, i32 0, i32 0, !dbg !10
  %tag.i8124 = load i8, ptr %tag.ptr123, align 1, !dbg !10
  %tag.ext125 = zext i8 %tag.i8124 to i64, !dbg !10
  br label %tag.done121, !dbg !10

tag.null120:                                      ; preds = %match.arm105
  %tag.mask126 = and i64 %v.i64116, 255, !dbg !10
  br label %tag.done121, !dbg !10

tag.done121:                                      ; preds = %tag.null120, %tag.gep119
  %tag127 = phi i64 [ %tag.ext125, %tag.gep119 ], [ %tag.mask126, %tag.null120 ], !dbg !10
  %ctor.ptr130 = call ptr @Type.Ref(), !dbg !10
  %ctag.ptr131 = getelementptr inbounds nuw %Type, ptr %ctor.ptr130, i32 0, i32 0, !dbg !10
  %ctag.i8132 = load i8, ptr %ctag.ptr131, align 1, !dbg !10
  %ctag133 = zext i8 %ctag.i8132 to i64, !dbg !10
  %match.cmp134 = icmp eq i64 %tag127, %ctag133, !dbg !10
  br i1 %match.cmp134, label %match.arm129, label %match.next135, !dbg !10

match.end128:                                     ; No predecessors!
  %match.val150 = load i64, ptr %match.res117, align 8, !dbg !12
  store i64 %match.val150, ptr %match.res28, align 8, !dbg !12
  br label %match.end39, !dbg !12

match.arm129:                                     ; preds = %tag.done121
  %subj.ptr2136 = inttoptr i64 %v.i64116 to ptr, !dbg !10
  %pay.ptr137 = getelementptr inbounds nuw %Type, ptr %subj.ptr2136, i32 0, i32 1, !dbg !10
  %payload138 = load i64, ptr %pay.ptr137, align 8, !dbg !10
  %xm.ptr139 = inttoptr i64 %payload114 to ptr, !dbg !10
  %fget140 = call i64 @RefTypeInfo.__field_get_mutable(ptr %xm.ptr139), !dbg !10
  %xm.ptr141 = inttoptr i64 %payload138 to ptr, !dbg !10
  %fget142 = call i64 @RefTypeInfo.__field_get_mutable(ptr %xm.ptr141), !dbg !10
  %ne = icmp ne i64 %fget140, %fget142, !dbg !10
  %ne.i64 = zext i1 %ne to i64, !dbg !10
  %cond = trunc i64 %ne.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

match.next135:                                    ; preds = %tag.done121
  br label %match.arm149, !dbg !13

then:                                             ; preds = %match.arm129
  ret i1 false, !dbg !14

else:                                             ; preds = %match.arm129
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %xm.ptr143 = inttoptr i64 %payload114 to ptr, !dbg !13
  %fget144 = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr143), !dbg !13
  %xm.ptr145 = inttoptr i64 %payload138 to ptr, !dbg !13
  %fget146 = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr145), !dbg !13
  %a.ptr = inttoptr i64 %fget144 to ptr, !dbg !13
  %a.ptr147 = inttoptr i64 %fget146 to ptr, !dbg !13
  %call = call i1 @types_equal(ptr %a.ptr, ptr %a.ptr147), !dbg !13
  %p.nat = zext i1 %call to i64, !dbg !13
  %r.i1148 = trunc i64 %p.nat to i1, !dbg !13
  ret i1 %r.i1148, !dbg !13

match.arm149:                                     ; preds = %match.next135
  ret i1 false, !dbg !12

match.arm151:                                     ; preds = %match.next111
  %subj.ptr2158 = inttoptr i64 %v.i6427 to ptr, !dbg !12
  %pay.ptr159 = getelementptr inbounds nuw %Type, ptr %subj.ptr2158, i32 0, i32 1, !dbg !12
  %payload160 = load i64, ptr %pay.ptr159, align 8, !dbg !12
  %b161 = load ptr, ptr %b, align 8, !dbg !12
  %v.i64162 = ptrtoint ptr %b161 to i64, !dbg !12
  %match.res163 = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res163, align 8, !dbg !12
  %is.null164 = icmp eq i64 %v.i64162, 0, !dbg !12
  br i1 %is.null164, label %tag.null166, label %tag.gep165, !dbg !12

match.next157:                                    ; preds = %match.next111
  %ctor.ptr197 = call ptr @Type.Array(), !dbg !15
  %ctag.ptr198 = getelementptr inbounds nuw %Type, ptr %ctor.ptr197, i32 0, i32 0, !dbg !15
  %ctag.i8199 = load i8, ptr %ctag.ptr198, align 1, !dbg !15
  %ctag200 = zext i8 %ctag.i8199 to i64, !dbg !15
  %match.cmp201 = icmp eq i64 %tag38, %ctag200, !dbg !15
  br i1 %match.cmp201, label %match.arm196, label %match.next202, !dbg !15

tag.gep165:                                       ; preds = %match.arm151
  %subj.ptr168 = inttoptr i64 %v.i64162 to ptr, !dbg !12
  %tag.ptr169 = getelementptr inbounds nuw %Type, ptr %subj.ptr168, i32 0, i32 0, !dbg !12
  %tag.i8170 = load i8, ptr %tag.ptr169, align 1, !dbg !12
  %tag.ext171 = zext i8 %tag.i8170 to i64, !dbg !12
  br label %tag.done167, !dbg !12

tag.null166:                                      ; preds = %match.arm151
  %tag.mask172 = and i64 %v.i64162, 255, !dbg !12
  br label %tag.done167, !dbg !12

tag.done167:                                      ; preds = %tag.null166, %tag.gep165
  %tag173 = phi i64 [ %tag.ext171, %tag.gep165 ], [ %tag.mask172, %tag.null166 ], !dbg !12
  %ctor.ptr176 = call ptr @Type.Slice(), !dbg !12
  %ctag.ptr177 = getelementptr inbounds nuw %Type, ptr %ctor.ptr176, i32 0, i32 0, !dbg !12
  %ctag.i8178 = load i8, ptr %ctag.ptr177, align 1, !dbg !12
  %ctag179 = zext i8 %ctag.i8178 to i64, !dbg !12
  %match.cmp180 = icmp eq i64 %tag173, %ctag179, !dbg !12
  br i1 %match.cmp180, label %match.arm175, label %match.next181, !dbg !12

match.end174:                                     ; No predecessors!
  %match.val195 = load i64, ptr %match.res163, align 8, !dbg !15
  store i64 %match.val195, ptr %match.res28, align 8, !dbg !15
  br label %match.end39, !dbg !15

match.arm175:                                     ; preds = %tag.done167
  %subj.ptr2182 = inttoptr i64 %v.i64162 to ptr, !dbg !12
  %pay.ptr183 = getelementptr inbounds nuw %Type, ptr %subj.ptr2182, i32 0, i32 1, !dbg !12
  %payload184 = load i64, ptr %pay.ptr183, align 8, !dbg !12
  %xm.ptr185 = inttoptr i64 %payload160 to ptr, !dbg !16
  %fget186 = call i64 @SliceTypeInfo.__field_get_elem(ptr %xm.ptr185), !dbg !16
  %xm.ptr187 = inttoptr i64 %payload184 to ptr, !dbg !16
  %fget188 = call i64 @SliceTypeInfo.__field_get_elem(ptr %xm.ptr187), !dbg !16
  %a.ptr189 = inttoptr i64 %fget186 to ptr, !dbg !16
  %a.ptr190 = inttoptr i64 %fget188 to ptr, !dbg !16
  %call191 = call i1 @types_equal(ptr %a.ptr189, ptr %a.ptr190), !dbg !16
  %p.nat192 = zext i1 %call191 to i64, !dbg !16
  %r.i1193 = trunc i64 %p.nat192 to i1, !dbg !16
  ret i1 %r.i1193, !dbg !16

match.next181:                                    ; preds = %tag.done167
  br label %match.arm194, !dbg !16

match.arm194:                                     ; preds = %match.next181
  ret i1 false, !dbg !15

match.arm196:                                     ; preds = %match.next157
  %subj.ptr2203 = inttoptr i64 %v.i6427 to ptr, !dbg !15
  %pay.ptr204 = getelementptr inbounds nuw %Type, ptr %subj.ptr2203, i32 0, i32 1, !dbg !15
  %payload205 = load i64, ptr %pay.ptr204, align 8, !dbg !15
  %b206 = load ptr, ptr %b, align 8, !dbg !15
  %v.i64207 = ptrtoint ptr %b206 to i64, !dbg !15
  %match.res208 = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res208, align 8, !dbg !15
  %is.null209 = icmp eq i64 %v.i64207, 0, !dbg !15
  br i1 %is.null209, label %tag.null211, label %tag.gep210, !dbg !15

match.next202:                                    ; preds = %match.next157
  %ctor.ptr252 = call ptr @Type.Struct(), !dbg !17
  %ctag.ptr253 = getelementptr inbounds nuw %Type, ptr %ctor.ptr252, i32 0, i32 0, !dbg !17
  %ctag.i8254 = load i8, ptr %ctag.ptr253, align 1, !dbg !17
  %ctag255 = zext i8 %ctag.i8254 to i64, !dbg !17
  %match.cmp256 = icmp eq i64 %tag38, %ctag255, !dbg !17
  br i1 %match.cmp256, label %match.arm251, label %match.next257, !dbg !17

tag.gep210:                                       ; preds = %match.arm196
  %subj.ptr213 = inttoptr i64 %v.i64207 to ptr, !dbg !15
  %tag.ptr214 = getelementptr inbounds nuw %Type, ptr %subj.ptr213, i32 0, i32 0, !dbg !15
  %tag.i8215 = load i8, ptr %tag.ptr214, align 1, !dbg !15
  %tag.ext216 = zext i8 %tag.i8215 to i64, !dbg !15
  br label %tag.done212, !dbg !15

tag.null211:                                      ; preds = %match.arm196
  %tag.mask217 = and i64 %v.i64207, 255, !dbg !15
  br label %tag.done212, !dbg !15

tag.done212:                                      ; preds = %tag.null211, %tag.gep210
  %tag218 = phi i64 [ %tag.ext216, %tag.gep210 ], [ %tag.mask217, %tag.null211 ], !dbg !15
  %ctor.ptr221 = call ptr @Type.Array(), !dbg !15
  %ctag.ptr222 = getelementptr inbounds nuw %Type, ptr %ctor.ptr221, i32 0, i32 0, !dbg !15
  %ctag.i8223 = load i8, ptr %ctag.ptr222, align 1, !dbg !15
  %ctag224 = zext i8 %ctag.i8223 to i64, !dbg !15
  %match.cmp225 = icmp eq i64 %tag218, %ctag224, !dbg !15
  br i1 %match.cmp225, label %match.arm220, label %match.next226, !dbg !15

match.end219:                                     ; No predecessors!
  %match.val250 = load i64, ptr %match.res208, align 8, !dbg !17
  store i64 %match.val250, ptr %match.res28, align 8, !dbg !17
  br label %match.end39, !dbg !17

match.arm220:                                     ; preds = %tag.done212
  %subj.ptr2227 = inttoptr i64 %v.i64207 to ptr, !dbg !15
  %pay.ptr228 = getelementptr inbounds nuw %Type, ptr %subj.ptr2227, i32 0, i32 1, !dbg !15
  %payload229 = load i64, ptr %pay.ptr228, align 8, !dbg !15
  %xm.ptr230 = inttoptr i64 %payload205 to ptr, !dbg !15
  %fget231 = call i64 @ArrayTypeInfo.__field_get_size(ptr %xm.ptr230), !dbg !15
  %xm.ptr232 = inttoptr i64 %payload229 to ptr, !dbg !15
  %fget233 = call i64 @ArrayTypeInfo.__field_get_size(ptr %xm.ptr232), !dbg !15
  %ne234 = icmp ne i64 %fget231, %fget233, !dbg !15
  %ne.i64235 = zext i1 %ne234 to i64, !dbg !15
  %cond236 = trunc i64 %ne.i64235 to i1, !dbg !15
  br i1 %cond236, label %then237, label %else238, !dbg !15

match.next226:                                    ; preds = %tag.done212
  br label %match.arm249, !dbg !18

then237:                                          ; preds = %match.arm220
  ret i1 false, !dbg !19

else238:                                          ; preds = %match.arm220
  br label %merge239, !dbg !19

merge239:                                         ; preds = %else238
  %xm.ptr240 = inttoptr i64 %payload205 to ptr, !dbg !18
  %fget241 = call i64 @ArrayTypeInfo.__field_get_elem(ptr %xm.ptr240), !dbg !18
  %xm.ptr242 = inttoptr i64 %payload229 to ptr, !dbg !18
  %fget243 = call i64 @ArrayTypeInfo.__field_get_elem(ptr %xm.ptr242), !dbg !18
  %a.ptr244 = inttoptr i64 %fget241 to ptr, !dbg !18
  %a.ptr245 = inttoptr i64 %fget243 to ptr, !dbg !18
  %call246 = call i1 @types_equal(ptr %a.ptr244, ptr %a.ptr245), !dbg !18
  %p.nat247 = zext i1 %call246 to i64, !dbg !18
  %r.i1248 = trunc i64 %p.nat247 to i1, !dbg !18
  ret i1 %r.i1248, !dbg !18

match.arm249:                                     ; preds = %match.next226
  ret i1 false, !dbg !17

match.arm251:                                     ; preds = %match.next202
  %subj.ptr2258 = inttoptr i64 %v.i6427 to ptr, !dbg !17
  %pay.ptr259 = getelementptr inbounds nuw %Type, ptr %subj.ptr2258, i32 0, i32 1, !dbg !17
  %payload260 = load i64, ptr %pay.ptr259, align 8, !dbg !17
  %b261 = load ptr, ptr %b, align 8, !dbg !17
  %v.i64262 = ptrtoint ptr %b261 to i64, !dbg !17
  %match.res263 = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res263, align 8, !dbg !17
  %is.null264 = icmp eq i64 %v.i64262, 0, !dbg !17
  br i1 %is.null264, label %tag.null266, label %tag.gep265, !dbg !17

match.next257:                                    ; preds = %match.next202
  %ctor.ptr295 = call ptr @Type.Enum(), !dbg !20
  %ctag.ptr296 = getelementptr inbounds nuw %Type, ptr %ctor.ptr295, i32 0, i32 0, !dbg !20
  %ctag.i8297 = load i8, ptr %ctag.ptr296, align 1, !dbg !20
  %ctag298 = zext i8 %ctag.i8297 to i64, !dbg !20
  %match.cmp299 = icmp eq i64 %tag38, %ctag298, !dbg !20
  br i1 %match.cmp299, label %match.arm294, label %match.next300, !dbg !20

tag.gep265:                                       ; preds = %match.arm251
  %subj.ptr269 = inttoptr i64 %v.i64262 to ptr, !dbg !17
  %tag.ptr270 = getelementptr inbounds nuw %Type, ptr %subj.ptr269, i32 0, i32 0, !dbg !17
  %tag.i8271 = load i8, ptr %tag.ptr270, align 1, !dbg !17
  %tag.ext272 = zext i8 %tag.i8271 to i64, !dbg !17
  br label %tag.done267, !dbg !17

tag.null266:                                      ; preds = %match.arm251
  %tag.mask273 = and i64 %v.i64262, 255, !dbg !17
  br label %tag.done267, !dbg !17

tag.done267:                                      ; preds = %tag.null266, %tag.gep265
  %tag274 = phi i64 [ %tag.ext272, %tag.gep265 ], [ %tag.mask273, %tag.null266 ], !dbg !17
  %ctor.ptr277 = call ptr @Type.Struct(), !dbg !17
  %ctag.ptr278 = getelementptr inbounds nuw %Type, ptr %ctor.ptr277, i32 0, i32 0, !dbg !17
  %ctag.i8279 = load i8, ptr %ctag.ptr278, align 1, !dbg !17
  %ctag280 = zext i8 %ctag.i8279 to i64, !dbg !17
  %match.cmp281 = icmp eq i64 %tag274, %ctag280, !dbg !17
  br i1 %match.cmp281, label %match.arm276, label %match.next282, !dbg !17

match.end275:                                     ; No predecessors!
  %match.val293 = load i64, ptr %match.res263, align 8, !dbg !20
  store i64 %match.val293, ptr %match.res28, align 8, !dbg !20
  br label %match.end39, !dbg !20

match.arm276:                                     ; preds = %tag.done267
  %subj.ptr2283 = inttoptr i64 %v.i64262 to ptr, !dbg !17
  %pay.ptr284 = getelementptr inbounds nuw %Type, ptr %subj.ptr2283, i32 0, i32 1, !dbg !17
  %payload285 = load i64, ptr %pay.ptr284, align 8, !dbg !17
  %xm.ptr286 = inttoptr i64 %payload260 to ptr, !dbg !21
  %fget287 = call i64 @StructTypeInfo.__field_get_name(ptr %xm.ptr286), !dbg !21
  %xm.ptr288 = inttoptr i64 %payload285 to ptr, !dbg !21
  %fget289 = call i64 @StructTypeInfo.__field_get_name(ptr %xm.ptr288), !dbg !21
  %streq290 = call i64 @str_eq(i64 %fget287, i64 %fget289), !dbg !21
  %r.i1291 = trunc i64 %streq290 to i1, !dbg !21
  ret i1 %r.i1291, !dbg !21

match.next282:                                    ; preds = %tag.done267
  br label %match.arm292, !dbg !21

match.arm292:                                     ; preds = %match.next282
  ret i1 false, !dbg !20

match.arm294:                                     ; preds = %match.next257
  %subj.ptr2301 = inttoptr i64 %v.i6427 to ptr, !dbg !20
  %pay.ptr302 = getelementptr inbounds nuw %Type, ptr %subj.ptr2301, i32 0, i32 1, !dbg !20
  %payload303 = load i64, ptr %pay.ptr302, align 8, !dbg !20
  %b304 = load ptr, ptr %b, align 8, !dbg !20
  %v.i64305 = ptrtoint ptr %b304 to i64, !dbg !20
  %match.res306 = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res306, align 8, !dbg !20
  %is.null307 = icmp eq i64 %v.i64305, 0, !dbg !20
  br i1 %is.null307, label %tag.null309, label %tag.gep308, !dbg !20

match.next300:                                    ; preds = %match.next257
  %ctor.ptr337 = call ptr @Type.Func(), !dbg !22
  %ctag.ptr338 = getelementptr inbounds nuw %Type, ptr %ctor.ptr337, i32 0, i32 0, !dbg !22
  %ctag.i8339 = load i8, ptr %ctag.ptr338, align 1, !dbg !22
  %ctag340 = zext i8 %ctag.i8339 to i64, !dbg !22
  %match.cmp341 = icmp eq i64 %tag38, %ctag340, !dbg !22
  br i1 %match.cmp341, label %match.arm336, label %match.next342, !dbg !22

tag.gep308:                                       ; preds = %match.arm294
  %subj.ptr311 = inttoptr i64 %v.i64305 to ptr, !dbg !20
  %tag.ptr312 = getelementptr inbounds nuw %Type, ptr %subj.ptr311, i32 0, i32 0, !dbg !20
  %tag.i8313 = load i8, ptr %tag.ptr312, align 1, !dbg !20
  %tag.ext314 = zext i8 %tag.i8313 to i64, !dbg !20
  br label %tag.done310, !dbg !20

tag.null309:                                      ; preds = %match.arm294
  %tag.mask315 = and i64 %v.i64305, 255, !dbg !20
  br label %tag.done310, !dbg !20

tag.done310:                                      ; preds = %tag.null309, %tag.gep308
  %tag316 = phi i64 [ %tag.ext314, %tag.gep308 ], [ %tag.mask315, %tag.null309 ], !dbg !20
  %ctor.ptr319 = call ptr @Type.Enum(), !dbg !20
  %ctag.ptr320 = getelementptr inbounds nuw %Type, ptr %ctor.ptr319, i32 0, i32 0, !dbg !20
  %ctag.i8321 = load i8, ptr %ctag.ptr320, align 1, !dbg !20
  %ctag322 = zext i8 %ctag.i8321 to i64, !dbg !20
  %match.cmp323 = icmp eq i64 %tag316, %ctag322, !dbg !20
  br i1 %match.cmp323, label %match.arm318, label %match.next324, !dbg !20

match.end317:                                     ; No predecessors!
  %match.val335 = load i64, ptr %match.res306, align 8, !dbg !22
  store i64 %match.val335, ptr %match.res28, align 8, !dbg !22
  br label %match.end39, !dbg !22

match.arm318:                                     ; preds = %tag.done310
  %subj.ptr2325 = inttoptr i64 %v.i64305 to ptr, !dbg !20
  %pay.ptr326 = getelementptr inbounds nuw %Type, ptr %subj.ptr2325, i32 0, i32 1, !dbg !20
  %payload327 = load i64, ptr %pay.ptr326, align 8, !dbg !20
  %xm.ptr328 = inttoptr i64 %payload303 to ptr, !dbg !23
  %fget329 = call i64 @EnumTypeInfo.__field_get_name(ptr %xm.ptr328), !dbg !23
  %xm.ptr330 = inttoptr i64 %payload327 to ptr, !dbg !23
  %fget331 = call i64 @EnumTypeInfo.__field_get_name(ptr %xm.ptr330), !dbg !23
  %streq332 = call i64 @str_eq(i64 %fget329, i64 %fget331), !dbg !23
  %r.i1333 = trunc i64 %streq332 to i1, !dbg !23
  ret i1 %r.i1333, !dbg !23

match.next324:                                    ; preds = %tag.done310
  br label %match.arm334, !dbg !23

match.arm334:                                     ; preds = %match.next324
  ret i1 false, !dbg !22

match.arm336:                                     ; preds = %match.next300
  %subj.ptr2343 = inttoptr i64 %v.i6427 to ptr, !dbg !22
  %pay.ptr344 = getelementptr inbounds nuw %Type, ptr %subj.ptr2343, i32 0, i32 1, !dbg !22
  %payload345 = load i64, ptr %pay.ptr344, align 8, !dbg !22
  %b346 = load ptr, ptr %b, align 8, !dbg !22
  %v.i64347 = ptrtoint ptr %b346 to i64, !dbg !22
  %match.res348 = alloca i64, align 8, !dbg !22
  store i64 0, ptr %match.res348, align 8, !dbg !22
  %is.null349 = icmp eq i64 %v.i64347, 0, !dbg !22
  br i1 %is.null349, label %tag.null351, label %tag.gep350, !dbg !22

match.next342:                                    ; preds = %match.next300
  %ctor.ptr431 = call ptr @Type.GenericInst(), !dbg !24
  %ctag.ptr432 = getelementptr inbounds nuw %Type, ptr %ctor.ptr431, i32 0, i32 0, !dbg !24
  %ctag.i8433 = load i8, ptr %ctag.ptr432, align 1, !dbg !24
  %ctag434 = zext i8 %ctag.i8433 to i64, !dbg !24
  %match.cmp435 = icmp eq i64 %tag38, %ctag434, !dbg !24
  br i1 %match.cmp435, label %match.arm430, label %match.next436, !dbg !24

tag.gep350:                                       ; preds = %match.arm336
  %subj.ptr353 = inttoptr i64 %v.i64347 to ptr, !dbg !22
  %tag.ptr354 = getelementptr inbounds nuw %Type, ptr %subj.ptr353, i32 0, i32 0, !dbg !22
  %tag.i8355 = load i8, ptr %tag.ptr354, align 1, !dbg !22
  %tag.ext356 = zext i8 %tag.i8355 to i64, !dbg !22
  br label %tag.done352, !dbg !22

tag.null351:                                      ; preds = %match.arm336
  %tag.mask357 = and i64 %v.i64347, 255, !dbg !22
  br label %tag.done352, !dbg !22

tag.done352:                                      ; preds = %tag.null351, %tag.gep350
  %tag358 = phi i64 [ %tag.ext356, %tag.gep350 ], [ %tag.mask357, %tag.null351 ], !dbg !22
  %ctor.ptr361 = call ptr @Type.Func(), !dbg !22
  %ctag.ptr362 = getelementptr inbounds nuw %Type, ptr %ctor.ptr361, i32 0, i32 0, !dbg !22
  %ctag.i8363 = load i8, ptr %ctag.ptr362, align 1, !dbg !22
  %ctag364 = zext i8 %ctag.i8363 to i64, !dbg !22
  %match.cmp365 = icmp eq i64 %tag358, %ctag364, !dbg !22
  br i1 %match.cmp365, label %match.arm360, label %match.next366, !dbg !22

match.end359:                                     ; No predecessors!
  %match.val429 = load i64, ptr %match.res348, align 8, !dbg !24
  store i64 %match.val429, ptr %match.res28, align 8, !dbg !24
  br label %match.end39, !dbg !24

match.arm360:                                     ; preds = %tag.done352
  %subj.ptr2367 = inttoptr i64 %v.i64347 to ptr, !dbg !22
  %pay.ptr368 = getelementptr inbounds nuw %Type, ptr %subj.ptr2367, i32 0, i32 1, !dbg !22
  %payload369 = load i64, ptr %pay.ptr368, align 8, !dbg !22
  %xm.ptr370 = inttoptr i64 %payload345 to ptr, !dbg !22
  %fget371 = call i64 @FuncTypeInfo.__field_get_name(ptr %xm.ptr370), !dbg !22
  %xm.ptr372 = inttoptr i64 %payload369 to ptr, !dbg !22
  %fget373 = call i64 @FuncTypeInfo.__field_get_name(ptr %xm.ptr372), !dbg !22
  %streq374 = call i64 @str_eq(i64 %fget371, i64 %fget373), !dbg !22
  %strne.cmp = icmp eq i64 %streq374, 0, !dbg !22
  %strne = zext i1 %strne.cmp to i64, !dbg !22
  %cond375 = trunc i64 %strne to i1, !dbg !22
  br i1 %cond375, label %then376, label %else377, !dbg !22

match.next366:                                    ; preds = %tag.done352
  br label %match.arm428, !dbg !25

then376:                                          ; preds = %match.arm360
  ret i1 false, !dbg !26

else377:                                          ; preds = %match.arm360
  br label %merge378, !dbg !26

merge378:                                         ; preds = %else377
  %xm.ptr379 = inttoptr i64 %payload345 to ptr, !dbg !26
  %fget380 = call i64 @FuncTypeInfo.__field_get_params(ptr %xm.ptr379), !dbg !26
  %xm.ptr381 = inttoptr i64 %payload369 to ptr, !dbg !26
  %fget382 = call i64 @FuncTypeInfo.__field_get_params(ptr %xm.ptr381), !dbg !26
  %a.ptr383 = inttoptr i64 %fget380 to ptr, !dbg !26
  %a.ptr384 = inttoptr i64 %fget382 to ptr, !dbg !26
  %call385 = call i1 @type_list_equal(ptr %a.ptr383, ptr %a.ptr384), !dbg !26
  %p.nat386 = zext i1 %call385 to i64, !dbg !26
  %not.cmp = icmp eq i64 %p.nat386, 0, !dbg !26
  %not = zext i1 %not.cmp to i64, !dbg !26
  %cond387 = trunc i64 %not to i1, !dbg !26
  br i1 %cond387, label %then388, label %else389, !dbg !26

then388:                                          ; preds = %merge378
  ret i1 false, !dbg !27

else389:                                          ; preds = %merge378
  br label %merge390, !dbg !27

merge390:                                         ; preds = %else389
  %xm.ptr391 = inttoptr i64 %payload345 to ptr, !dbg !27
  %fget392 = call i64 @FuncTypeInfo.__field_get_ret(ptr %xm.ptr391), !dbg !27
  %xm.ptr393 = inttoptr i64 %payload369 to ptr, !dbg !27
  %fget394 = call i64 @FuncTypeInfo.__field_get_ret(ptr %xm.ptr393), !dbg !27
  %a.ptr395 = inttoptr i64 %fget392 to ptr, !dbg !27
  %a.ptr396 = inttoptr i64 %fget394 to ptr, !dbg !27
  %call397 = call i1 @types_equal(ptr %a.ptr395, ptr %a.ptr396), !dbg !27
  %p.nat398 = zext i1 %call397 to i64, !dbg !27
  %not.cmp399 = icmp eq i64 %p.nat398, 0, !dbg !27
  %not400 = zext i1 %not.cmp399 to i64, !dbg !27
  %cond401 = trunc i64 %not400 to i1, !dbg !27
  br i1 %cond401, label %then402, label %else403, !dbg !27

then402:                                          ; preds = %merge390
  ret i1 false, !dbg !28

else403:                                          ; preds = %merge390
  br label %merge404, !dbg !28

merge404:                                         ; preds = %else403
  %xm.ptr405 = inttoptr i64 %payload345 to ptr, !dbg !28
  %fget406 = call i64 @FuncTypeInfo.__field_get_type_params(ptr %xm.ptr405), !dbg !28
  %xm.ptr407 = inttoptr i64 %payload369 to ptr, !dbg !28
  %fget408 = call i64 @FuncTypeInfo.__field_get_type_params(ptr %xm.ptr407), !dbg !28
  %a.ptr409 = inttoptr i64 %fget406 to ptr, !dbg !28
  %a.ptr410 = inttoptr i64 %fget408 to ptr, !dbg !28
  %call411 = call i1 @string_list_equal(ptr %a.ptr409, ptr %a.ptr410), !dbg !28
  %p.nat412 = zext i1 %call411 to i64, !dbg !28
  %not.cmp413 = icmp eq i64 %p.nat412, 0, !dbg !28
  %not414 = zext i1 %not.cmp413 to i64, !dbg !28
  %cond415 = trunc i64 %not414 to i1, !dbg !28
  br i1 %cond415, label %then416, label %else417, !dbg !28

then416:                                          ; preds = %merge404
  ret i1 false, !dbg !29

else417:                                          ; preds = %merge404
  br label %merge418, !dbg !29

merge418:                                         ; preds = %else417
  %xm.ptr419 = inttoptr i64 %payload345 to ptr, !dbg !25
  %fget420 = call i64 @FuncTypeInfo.__field_get_effects(ptr %xm.ptr419), !dbg !25
  %xm.ptr421 = inttoptr i64 %payload369 to ptr, !dbg !25
  %fget422 = call i64 @FuncTypeInfo.__field_get_effects(ptr %xm.ptr421), !dbg !25
  %a.ptr423 = inttoptr i64 %fget420 to ptr, !dbg !25
  %a.ptr424 = inttoptr i64 %fget422 to ptr, !dbg !25
  %call425 = call i1 @string_list_equal(ptr %a.ptr423, ptr %a.ptr424), !dbg !25
  %p.nat426 = zext i1 %call425 to i64, !dbg !25
  %r.i1427 = trunc i64 %p.nat426 to i1, !dbg !25
  ret i1 %r.i1427, !dbg !25

match.arm428:                                     ; preds = %match.next366
  ret i1 false, !dbg !24

match.arm430:                                     ; preds = %match.next342
  %subj.ptr2437 = inttoptr i64 %v.i6427 to ptr, !dbg !24
  %pay.ptr438 = getelementptr inbounds nuw %Type, ptr %subj.ptr2437, i32 0, i32 1, !dbg !24
  %payload439 = load i64, ptr %pay.ptr438, align 8, !dbg !24
  %b440 = load ptr, ptr %b, align 8, !dbg !24
  %v.i64441 = ptrtoint ptr %b440 to i64, !dbg !24
  %match.res442 = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res442, align 8, !dbg !24
  %is.null443 = icmp eq i64 %v.i64441, 0, !dbg !24
  br i1 %is.null443, label %tag.null445, label %tag.gep444, !dbg !24

match.next436:                                    ; preds = %match.next342
  %ctor.ptr487 = call ptr @Type.TypeParam(), !dbg !30
  %ctag.ptr488 = getelementptr inbounds nuw %Type, ptr %ctor.ptr487, i32 0, i32 0, !dbg !30
  %ctag.i8489 = load i8, ptr %ctag.ptr488, align 1, !dbg !30
  %ctag490 = zext i8 %ctag.i8489 to i64, !dbg !30
  %match.cmp491 = icmp eq i64 %tag38, %ctag490, !dbg !30
  br i1 %match.cmp491, label %match.arm486, label %match.next492, !dbg !30

tag.gep444:                                       ; preds = %match.arm430
  %subj.ptr447 = inttoptr i64 %v.i64441 to ptr, !dbg !24
  %tag.ptr448 = getelementptr inbounds nuw %Type, ptr %subj.ptr447, i32 0, i32 0, !dbg !24
  %tag.i8449 = load i8, ptr %tag.ptr448, align 1, !dbg !24
  %tag.ext450 = zext i8 %tag.i8449 to i64, !dbg !24
  br label %tag.done446, !dbg !24

tag.null445:                                      ; preds = %match.arm430
  %tag.mask451 = and i64 %v.i64441, 255, !dbg !24
  br label %tag.done446, !dbg !24

tag.done446:                                      ; preds = %tag.null445, %tag.gep444
  %tag452 = phi i64 [ %tag.ext450, %tag.gep444 ], [ %tag.mask451, %tag.null445 ], !dbg !24
  %ctor.ptr455 = call ptr @Type.GenericInst(), !dbg !24
  %ctag.ptr456 = getelementptr inbounds nuw %Type, ptr %ctor.ptr455, i32 0, i32 0, !dbg !24
  %ctag.i8457 = load i8, ptr %ctag.ptr456, align 1, !dbg !24
  %ctag458 = zext i8 %ctag.i8457 to i64, !dbg !24
  %match.cmp459 = icmp eq i64 %tag452, %ctag458, !dbg !24
  br i1 %match.cmp459, label %match.arm454, label %match.next460, !dbg !24

match.end453:                                     ; No predecessors!
  %match.val485 = load i64, ptr %match.res442, align 8, !dbg !30
  store i64 %match.val485, ptr %match.res28, align 8, !dbg !30
  br label %match.end39, !dbg !30

match.arm454:                                     ; preds = %tag.done446
  %subj.ptr2461 = inttoptr i64 %v.i64441 to ptr, !dbg !24
  %pay.ptr462 = getelementptr inbounds nuw %Type, ptr %subj.ptr2461, i32 0, i32 1, !dbg !24
  %payload463 = load i64, ptr %pay.ptr462, align 8, !dbg !24
  %xm.ptr464 = inttoptr i64 %payload439 to ptr, !dbg !24
  %fget465 = call i64 @GenericInstInfo.__field_get_name(ptr %xm.ptr464), !dbg !24
  %xm.ptr466 = inttoptr i64 %payload463 to ptr, !dbg !24
  %fget467 = call i64 @GenericInstInfo.__field_get_name(ptr %xm.ptr466), !dbg !24
  %streq468 = call i64 @str_eq(i64 %fget465, i64 %fget467), !dbg !24
  %strne.cmp469 = icmp eq i64 %streq468, 0, !dbg !24
  %strne470 = zext i1 %strne.cmp469 to i64, !dbg !24
  %cond471 = trunc i64 %strne470 to i1, !dbg !24
  br i1 %cond471, label %then472, label %else473, !dbg !24

match.next460:                                    ; preds = %tag.done446
  br label %match.arm484, !dbg !31

then472:                                          ; preds = %match.arm454
  ret i1 false, !dbg !32

else473:                                          ; preds = %match.arm454
  br label %merge474, !dbg !32

merge474:                                         ; preds = %else473
  %xm.ptr475 = inttoptr i64 %payload439 to ptr, !dbg !31
  %fget476 = call i64 @GenericInstInfo.__field_get_args(ptr %xm.ptr475), !dbg !31
  %xm.ptr477 = inttoptr i64 %payload463 to ptr, !dbg !31
  %fget478 = call i64 @GenericInstInfo.__field_get_args(ptr %xm.ptr477), !dbg !31
  %a.ptr479 = inttoptr i64 %fget476 to ptr, !dbg !31
  %a.ptr480 = inttoptr i64 %fget478 to ptr, !dbg !31
  %call481 = call i1 @type_list_equal(ptr %a.ptr479, ptr %a.ptr480), !dbg !31
  %p.nat482 = zext i1 %call481 to i64, !dbg !31
  %r.i1483 = trunc i64 %p.nat482 to i1, !dbg !31
  ret i1 %r.i1483, !dbg !31

match.arm484:                                     ; preds = %match.next460
  ret i1 false, !dbg !30

match.arm486:                                     ; preds = %match.next436
  %subj.ptr2493 = inttoptr i64 %v.i6427 to ptr, !dbg !30
  %pay.ptr494 = getelementptr inbounds nuw %Type, ptr %subj.ptr2493, i32 0, i32 1, !dbg !30
  %payload495 = load i64, ptr %pay.ptr494, align 8, !dbg !30
  %b496 = load ptr, ptr %b, align 8, !dbg !30
  %v.i64497 = ptrtoint ptr %b496 to i64, !dbg !30
  %match.res498 = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res498, align 8, !dbg !30
  %is.null499 = icmp eq i64 %v.i64497, 0, !dbg !30
  br i1 %is.null499, label %tag.null501, label %tag.gep500, !dbg !30

match.next492:                                    ; preds = %match.next436
  %ctor.ptr543 = call ptr @Type.Trait(), !dbg !33
  %ctag.ptr544 = getelementptr inbounds nuw %Type, ptr %ctor.ptr543, i32 0, i32 0, !dbg !33
  %ctag.i8545 = load i8, ptr %ctag.ptr544, align 1, !dbg !33
  %ctag546 = zext i8 %ctag.i8545 to i64, !dbg !33
  %match.cmp547 = icmp eq i64 %tag38, %ctag546, !dbg !33
  br i1 %match.cmp547, label %match.arm542, label %match.next548, !dbg !33

tag.gep500:                                       ; preds = %match.arm486
  %subj.ptr503 = inttoptr i64 %v.i64497 to ptr, !dbg !30
  %tag.ptr504 = getelementptr inbounds nuw %Type, ptr %subj.ptr503, i32 0, i32 0, !dbg !30
  %tag.i8505 = load i8, ptr %tag.ptr504, align 1, !dbg !30
  %tag.ext506 = zext i8 %tag.i8505 to i64, !dbg !30
  br label %tag.done502, !dbg !30

tag.null501:                                      ; preds = %match.arm486
  %tag.mask507 = and i64 %v.i64497, 255, !dbg !30
  br label %tag.done502, !dbg !30

tag.done502:                                      ; preds = %tag.null501, %tag.gep500
  %tag508 = phi i64 [ %tag.ext506, %tag.gep500 ], [ %tag.mask507, %tag.null501 ], !dbg !30
  %ctor.ptr511 = call ptr @Type.TypeParam(), !dbg !30
  %ctag.ptr512 = getelementptr inbounds nuw %Type, ptr %ctor.ptr511, i32 0, i32 0, !dbg !30
  %ctag.i8513 = load i8, ptr %ctag.ptr512, align 1, !dbg !30
  %ctag514 = zext i8 %ctag.i8513 to i64, !dbg !30
  %match.cmp515 = icmp eq i64 %tag508, %ctag514, !dbg !30
  br i1 %match.cmp515, label %match.arm510, label %match.next516, !dbg !30

match.end509:                                     ; No predecessors!
  %match.val541 = load i64, ptr %match.res498, align 8, !dbg !33
  store i64 %match.val541, ptr %match.res28, align 8, !dbg !33
  br label %match.end39, !dbg !33

match.arm510:                                     ; preds = %tag.done502
  %subj.ptr2517 = inttoptr i64 %v.i64497 to ptr, !dbg !30
  %pay.ptr518 = getelementptr inbounds nuw %Type, ptr %subj.ptr2517, i32 0, i32 1, !dbg !30
  %payload519 = load i64, ptr %pay.ptr518, align 8, !dbg !30
  %xm.ptr520 = inttoptr i64 %payload495 to ptr, !dbg !30
  %fget521 = call i64 @TypeParamInfo.__field_get_name(ptr %xm.ptr520), !dbg !30
  %xm.ptr522 = inttoptr i64 %payload519 to ptr, !dbg !30
  %fget523 = call i64 @TypeParamInfo.__field_get_name(ptr %xm.ptr522), !dbg !30
  %streq524 = call i64 @str_eq(i64 %fget521, i64 %fget523), !dbg !30
  %strne.cmp525 = icmp eq i64 %streq524, 0, !dbg !30
  %strne526 = zext i1 %strne.cmp525 to i64, !dbg !30
  %cond527 = trunc i64 %strne526 to i1, !dbg !30
  br i1 %cond527, label %then528, label %else529, !dbg !30

match.next516:                                    ; preds = %tag.done502
  br label %match.arm540, !dbg !34

then528:                                          ; preds = %match.arm510
  ret i1 false, !dbg !35

else529:                                          ; preds = %match.arm510
  br label %merge530, !dbg !35

merge530:                                         ; preds = %else529
  %xm.ptr531 = inttoptr i64 %payload495 to ptr, !dbg !34
  %fget532 = call i64 @TypeParamInfo.__field_get_bounds(ptr %xm.ptr531), !dbg !34
  %xm.ptr533 = inttoptr i64 %payload519 to ptr, !dbg !34
  %fget534 = call i64 @TypeParamInfo.__field_get_bounds(ptr %xm.ptr533), !dbg !34
  %a.ptr535 = inttoptr i64 %fget532 to ptr, !dbg !34
  %a.ptr536 = inttoptr i64 %fget534 to ptr, !dbg !34
  %call537 = call i1 @type_list_equal(ptr %a.ptr535, ptr %a.ptr536), !dbg !34
  %p.nat538 = zext i1 %call537 to i64, !dbg !34
  %r.i1539 = trunc i64 %p.nat538 to i1, !dbg !34
  ret i1 %r.i1539, !dbg !34

match.arm540:                                     ; preds = %match.next516
  ret i1 false, !dbg !33

match.arm542:                                     ; preds = %match.next492
  %subj.ptr2549 = inttoptr i64 %v.i6427 to ptr, !dbg !33
  %pay.ptr550 = getelementptr inbounds nuw %Type, ptr %subj.ptr2549, i32 0, i32 1, !dbg !33
  %payload551 = load i64, ptr %pay.ptr550, align 8, !dbg !33
  %b552 = load ptr, ptr %b, align 8, !dbg !33
  %v.i64553 = ptrtoint ptr %b552 to i64, !dbg !33
  %match.res554 = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res554, align 8, !dbg !33
  %is.null555 = icmp eq i64 %v.i64553, 0, !dbg !33
  br i1 %is.null555, label %tag.null557, label %tag.gep556, !dbg !33

match.next548:                                    ; preds = %match.next492
  br label %match.arm584, !dbg !36

tag.gep556:                                       ; preds = %match.arm542
  %subj.ptr559 = inttoptr i64 %v.i64553 to ptr, !dbg !33
  %tag.ptr560 = getelementptr inbounds nuw %Type, ptr %subj.ptr559, i32 0, i32 0, !dbg !33
  %tag.i8561 = load i8, ptr %tag.ptr560, align 1, !dbg !33
  %tag.ext562 = zext i8 %tag.i8561 to i64, !dbg !33
  br label %tag.done558, !dbg !33

tag.null557:                                      ; preds = %match.arm542
  %tag.mask563 = and i64 %v.i64553, 255, !dbg !33
  br label %tag.done558, !dbg !33

tag.done558:                                      ; preds = %tag.null557, %tag.gep556
  %tag564 = phi i64 [ %tag.ext562, %tag.gep556 ], [ %tag.mask563, %tag.null557 ], !dbg !33
  %ctor.ptr567 = call ptr @Type.Trait(), !dbg !33
  %ctag.ptr568 = getelementptr inbounds nuw %Type, ptr %ctor.ptr567, i32 0, i32 0, !dbg !33
  %ctag.i8569 = load i8, ptr %ctag.ptr568, align 1, !dbg !33
  %ctag570 = zext i8 %ctag.i8569 to i64, !dbg !33
  %match.cmp571 = icmp eq i64 %tag564, %ctag570, !dbg !33
  br i1 %match.cmp571, label %match.arm566, label %match.next572, !dbg !33

match.end565:                                     ; No predecessors!
  %match.val583 = load i64, ptr %match.res554, align 8, !dbg !36
  store i64 %match.val583, ptr %match.res28, align 8, !dbg !36
  br label %match.end39, !dbg !36

match.arm566:                                     ; preds = %tag.done558
  %subj.ptr2573 = inttoptr i64 %v.i64553 to ptr, !dbg !33
  %pay.ptr574 = getelementptr inbounds nuw %Type, ptr %subj.ptr2573, i32 0, i32 1, !dbg !33
  %payload575 = load i64, ptr %pay.ptr574, align 8, !dbg !33
  %xm.ptr576 = inttoptr i64 %payload551 to ptr, !dbg !37
  %fget577 = call i64 @TraitTypeInfo.__field_get_name(ptr %xm.ptr576), !dbg !37
  %xm.ptr578 = inttoptr i64 %payload575 to ptr, !dbg !37
  %fget579 = call i64 @TraitTypeInfo.__field_get_name(ptr %xm.ptr578), !dbg !37
  %streq580 = call i64 @str_eq(i64 %fget577, i64 %fget579), !dbg !37
  %r.i1581 = trunc i64 %streq580 to i1, !dbg !37
  ret i1 %r.i1581, !dbg !37

match.next572:                                    ; preds = %tag.done558
  br label %match.arm582, !dbg !37

match.arm582:                                     ; preds = %match.next572
  ret i1 false, !dbg !36

match.arm584:                                     ; preds = %match.next548
  ret i1 false, !dbg !7
}

declare i64 @Type.Error()

declare ptr @Type.Prim(i64)

declare i64 @PrimType.__field_get_name(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @Type.Void()

declare ptr @Type.Ref(i64)

declare i64 @RefTypeInfo.__field_get_mutable(i64)

declare i64 @RefTypeInfo.__field_get_elem(i64)

declare ptr @Type.Slice(i64)

declare i64 @SliceTypeInfo.__field_get_elem(i64)

declare ptr @Type.Array(i64)

declare i64 @ArrayTypeInfo.__field_get_size(i64)

declare i64 @ArrayTypeInfo.__field_get_elem(i64)

declare ptr @Type.Struct(i64)

declare i64 @StructTypeInfo.__field_get_name(i64)

declare ptr @Type.Enum(i64)

declare i64 @EnumTypeInfo.__field_get_name(i64)

declare ptr @Type.Func(i64)

declare i64 @FuncTypeInfo.__field_get_name(i64)

define internal i1 @type_list_equal(ptr %0, ptr %1) !dbg !38 {
entry:
  %a = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %a, align 8, !dbg !39
  %b = alloca ptr, align 8, !dbg !39
  store ptr %1, ptr %b, align 8, !dbg !39
  %a1 = load i64, ptr %a, align 8, !dbg !39
  %call = call i64 @List.len(i64 %a1), !dbg !39
  %b2 = load i64, ptr %b, align 8, !dbg !39
  %call3 = call i64 @List.len(i64 %b2), !dbg !39
  %ne = icmp ne i64 %call, %call3, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  %cond = trunc i64 %ne.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i1 false, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !42
  %call5 = call i64 @List.len(i64 %a4), !dbg !42
  %i = alloca i64, align 8, !dbg !42
  store i64 0, ptr %i, align 8, !dbg !42
  br label %for.cond, !dbg !42

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !42
  %cmp = icmp slt i64 %i6, %call5, !dbg !42
  br i1 %cmp, label %for.body, label %for.end, !dbg !42

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !42
  %i8 = load i64, ptr %i, align 8, !dbg !42
  %idx = call i64 @List.__index(i64 %a7, i64 %i8), !dbg !42
  %b9 = load i64, ptr %b, align 8, !dbg !42
  %i10 = load i64, ptr %i, align 8, !dbg !42
  %idx11 = call i64 @List.__index(i64 %b9, i64 %i10), !dbg !42
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !42
  %a.ptr12 = inttoptr i64 %idx11 to ptr, !dbg !42
  %call13 = call i1 @types_equal(ptr %a.ptr, ptr %a.ptr12), !dbg !42
  %p.nat = zext i1 %call13 to i64, !dbg !42
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !42
  %not = zext i1 %not.cmp to i64, !dbg !42
  %cond14 = trunc i64 %not to i1, !dbg !42
  br i1 %cond14, label %then15, label %else16, !dbg !42

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !43
  %i.next = add i64 %i.cur, 1, !dbg !43
  store i64 %i.next, ptr %i, align 8, !dbg !43
  br label %for.cond, !dbg !43

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !44

then15:                                           ; preds = %for.body
  ret i1 false, !dbg !43

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !43

merge17:                                          ; preds = %else16
  br label %for.inc, !dbg !43
}

declare i64 @FuncTypeInfo.__field_get_params(i64)

declare i64 @FuncTypeInfo.__field_get_ret(i64)

define internal i1 @string_list_equal(ptr %0, ptr %1) !dbg !40 {
entry:
  %a = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %a, align 8, !dbg !45
  %b = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %b, align 8, !dbg !45
  %a1 = load i64, ptr %a, align 8, !dbg !45
  %call = call i64 @List.len(i64 %a1), !dbg !45
  %b2 = load i64, ptr %b, align 8, !dbg !45
  %call3 = call i64 @List.len(i64 %b2), !dbg !45
  %ne = icmp ne i64 %call, %call3, !dbg !45
  %ne.i64 = zext i1 %ne to i64, !dbg !45
  %cond = trunc i64 %ne.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i1 false, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !48
  %call5 = call i64 @List.len(i64 %a4), !dbg !48
  %i = alloca i64, align 8, !dbg !48
  store i64 0, ptr %i, align 8, !dbg !48
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !48
  %cmp = icmp slt i64 %i6, %call5, !dbg !48
  br i1 %cmp, label %for.body, label %for.end, !dbg !48

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !48
  %i8 = load i64, ptr %i, align 8, !dbg !48
  %idx = call i64 @List.__index(i64 %a7, i64 %i8), !dbg !48
  %b9 = load i64, ptr %b, align 8, !dbg !48
  %i10 = load i64, ptr %i, align 8, !dbg !48
  %idx11 = call i64 @List.__index(i64 %b9, i64 %i10), !dbg !48
  %ne12 = icmp ne i64 %idx, %idx11, !dbg !48
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !48
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !48
  br i1 %cond14, label %then15, label %else16, !dbg !48

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !49
  %i.next = add i64 %i.cur, 1, !dbg !49
  store i64 %i.next, ptr %i, align 8, !dbg !49
  br label %for.cond, !dbg !49

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !39

then15:                                           ; preds = %for.body
  ret i1 false, !dbg !49

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !49

merge17:                                          ; preds = %else16
  br label %for.inc, !dbg !49
}

declare i64 @FuncTypeInfo.__field_get_type_params(i64)

declare i64 @FuncTypeInfo.__field_get_effects(i64)

declare ptr @Type.GenericInst(i64)

declare i64 @GenericInstInfo.__field_get_name(i64)

declare i64 @GenericInstInfo.__field_get_args(i64)

declare ptr @Type.TypeParam(i64)

declare i64 @TypeParamInfo.__field_get_name(i64)

declare i64 @TypeParamInfo.__field_get_bounds(i64)

declare ptr @Type.Trait(i64)

declare i64 @TraitTypeInfo.__field_get_name(i64)

define i1 @compatible(ptr %0, ptr %1) !dbg !50 {
entry:
  %a = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %a, align 8, !dbg !7
  %b = alloca ptr, align 8, !dbg !7
  store ptr %1, ptr %b, align 8, !dbg !7
  %a1 = load ptr, ptr %a, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !7
  %match.res = alloca i64, align 8, !dbg !7
  store i64 0, ptr %match.res, align 8, !dbg !7
  %is.null = icmp eq i64 %v.i64, 0, !dbg !7
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !7

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !7
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !7
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !7
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !7
  br label %tag.done, !dbg !7

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !7
  br label %tag.done, !dbg !7

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !7
  %ctor.ptr = call ptr @Type.Void(), !dbg !7
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !7
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !7
  %ctag = zext i8 %ctag.i8 to i64, !dbg !7
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !7
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !7

match.end:                                        ; preds = %match.arm9
  %match.val = load i64, ptr %match.res, align 8, !dbg !51
  %b10 = load ptr, ptr %b, align 8, !dbg !51
  %v.i6411 = ptrtoint ptr %b10 to i64, !dbg !51
  %match.res12 = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res12, align 8, !dbg !51
  %is.null13 = icmp eq i64 %v.i6411, 0, !dbg !51
  br i1 %is.null13, label %tag.null15, label %tag.gep14, !dbg !51

match.arm:                                        ; preds = %tag.done
  ret i1 true, !dbg !52

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Type.Error(), !dbg !52
  %ctag.ptr4 = getelementptr inbounds nuw %Type, ptr %ctor.ptr3, i32 0, i32 0, !dbg !52
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !52
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !52
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !52
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !52

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !51

match.next8:                                      ; preds = %match.next
  br label %match.arm9, !dbg !51

match.arm9:                                       ; preds = %match.next8
  br label %match.end, !dbg !51

tag.gep14:                                        ; preds = %match.end
  %subj.ptr17 = inttoptr i64 %v.i6411 to ptr, !dbg !51
  %tag.ptr18 = getelementptr inbounds nuw %Type, ptr %subj.ptr17, i32 0, i32 0, !dbg !51
  %tag.i819 = load i8, ptr %tag.ptr18, align 1, !dbg !51
  %tag.ext20 = zext i8 %tag.i819 to i64, !dbg !51
  br label %tag.done16, !dbg !51

tag.null15:                                       ; preds = %match.end
  %tag.mask21 = and i64 %v.i6411, 255, !dbg !51
  br label %tag.done16, !dbg !51

tag.done16:                                       ; preds = %tag.null15, %tag.gep14
  %tag22 = phi i64 [ %tag.ext20, %tag.gep14 ], [ %tag.mask21, %tag.null15 ], !dbg !51
  %ctor.ptr25 = call ptr @Type.Void(), !dbg !51
  %ctag.ptr26 = getelementptr inbounds nuw %Type, ptr %ctor.ptr25, i32 0, i32 0, !dbg !51
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !51
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !51
  %match.cmp29 = icmp eq i64 %tag22, %ctag28, !dbg !51
  br i1 %match.cmp29, label %match.arm24, label %match.next30, !dbg !51

match.end23:                                      ; preds = %match.arm38
  %match.val39 = load i64, ptr %match.res12, align 8, !dbg !53
  %a40 = load ptr, ptr %a, align 8, !dbg !54
  %v.i6441 = ptrtoint ptr %a40 to i64, !dbg !54
  %b42 = load ptr, ptr %b, align 8, !dbg !54
  %v.i6443 = ptrtoint ptr %b42 to i64, !dbg !54
  %a.ptr = inttoptr i64 %v.i6441 to ptr, !dbg !54
  %a.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !54
  %call = call i1 @types_equal(ptr %a.ptr, ptr %a.ptr44), !dbg !54
  %p.nat = zext i1 %call to i64, !dbg !54
  %r.i1 = trunc i64 %p.nat to i1, !dbg !54
  ret i1 %r.i1, !dbg !54

match.arm24:                                      ; preds = %tag.done16
  ret i1 true, !dbg !55

match.next30:                                     ; preds = %tag.done16
  %ctor.ptr32 = call ptr @Type.Error(), !dbg !55
  %ctag.ptr33 = getelementptr inbounds nuw %Type, ptr %ctor.ptr32, i32 0, i32 0, !dbg !55
  %ctag.i834 = load i8, ptr %ctag.ptr33, align 1, !dbg !55
  %ctag35 = zext i8 %ctag.i834 to i64, !dbg !55
  %match.cmp36 = icmp eq i64 %tag22, %ctag35, !dbg !55
  br i1 %match.cmp36, label %match.arm31, label %match.next37, !dbg !55

match.arm31:                                      ; preds = %match.next30
  ret i1 true, !dbg !53

match.next37:                                     ; preds = %match.next30
  br label %match.arm38, !dbg !53

match.arm38:                                      ; preds = %match.next37
  br label %match.end23, !dbg !53
}

define i1 @is_numeric(ptr %0) !dbg !56 {
entry:
  %t = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %t, align 8, !dbg !54
  %t1 = load ptr, ptr %t, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !54
  %match.res = alloca i64, align 8, !dbg !54
  store i64 0, ptr %match.res, align 8, !dbg !54
  %is.null = icmp eq i64 %v.i64, 0, !dbg !54
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !54

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !54
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !54
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !54
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !54
  br label %tag.done, !dbg !54

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !54
  br label %tag.done, !dbg !54

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !54
  %ctor.ptr = call ptr @Type.Prim(), !dbg !54
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !54
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !54
  %ctag = zext i8 %ctag.i8 to i64, !dbg !54
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !54
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !54

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !57
  %r.i18 = trunc i64 %match.val to i1, !dbg !57
  ret i1 %r.i18, !dbg !57

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !54
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !54
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !54
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !54
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !54
  %call = call i1 @is_integer_name(ptr %a.ptr), !dbg !54
  %p.nat = zext i1 %call to i64, !dbg !54
  %cond = trunc i64 %p.nat to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

match.next:                                       ; preds = %tag.done
  br label %match.arm7, !dbg !58

then:                                             ; preds = %match.arm
  ret i1 true, !dbg !59

else:                                             ; preds = %match.arm
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !58
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !58
  %a.ptr4 = inttoptr i64 %fget3 to ptr, !dbg !58
  %call5 = call i1 @is_float_name(ptr %a.ptr4), !dbg !58
  %p.nat6 = zext i1 %call5 to i64, !dbg !58
  %r.i1 = trunc i64 %p.nat6 to i1, !dbg !58
  ret i1 %r.i1, !dbg !58

match.arm7:                                       ; preds = %match.next
  ret i1 false, !dbg !57
}

define internal i1 @is_integer_name(ptr %0) !dbg !60 {
entry:
  %name = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %name, align 8, !dbg !61
  %name1 = load ptr, ptr %name, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !61
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !61
  %cond = trunc i64 %streq to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i1 true, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !67
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !67
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !67
  %cond5 = trunc i64 %streq4 to i1, !dbg !67
  br i1 %cond5, label %then6, label %else7, !dbg !67

then6:                                            ; preds = %merge
  ret i1 true, !dbg !68

else7:                                            ; preds = %merge
  br label %merge8, !dbg !68

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !68
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !68
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !68
  %cond12 = trunc i64 %streq11 to i1, !dbg !68
  br i1 %cond12, label %then13, label %else14, !dbg !68

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !69

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !69

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !69
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !69
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !69
  %cond19 = trunc i64 %streq18 to i1, !dbg !69
  br i1 %cond19, label %then20, label %else21, !dbg !69

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !70

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !70

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !70
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !70
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !70
  %cond26 = trunc i64 %streq25 to i1, !dbg !70
  br i1 %cond26, label %then27, label %else28, !dbg !70

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !71

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !71

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !71
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !71
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !71
  %cond33 = trunc i64 %streq32 to i1, !dbg !71
  br i1 %cond33, label %then34, label %else35, !dbg !71

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !72

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !72

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !72
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !72
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !72
  %cond40 = trunc i64 %streq39 to i1, !dbg !72
  br i1 %cond40, label %then41, label %else42, !dbg !72

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !73

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !73

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !73
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !73
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !73
  %cond47 = trunc i64 %streq46 to i1, !dbg !73
  br i1 %cond47, label %then48, label %else49, !dbg !73

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !74

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !74

merge50:                                          ; preds = %else49
  ret i1 false, !dbg !75
}

define internal i1 @is_float_name(ptr %0) !dbg !76 {
entry:
  %name = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %name, align 8, !dbg !75
  %name1 = load ptr, ptr %name, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !75
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !75
  %cond = trunc i64 %streq to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret i1 true, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !77
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !77
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !77
  %cond5 = trunc i64 %streq4 to i1, !dbg !77
  br i1 %cond5, label %then6, label %else7, !dbg !77

then6:                                            ; preds = %merge
  ret i1 true, !dbg !78

else7:                                            ; preds = %merge
  br label %merge8, !dbg !78

merge8:                                           ; preds = %else7
  ret i1 false, !dbg !79
}

define i1 @is_integer(ptr %0) !dbg !80 {
entry:
  %t = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %t, align 8, !dbg !57
  %t1 = load ptr, ptr %t, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !57
  %match.res = alloca i64, align 8, !dbg !57
  store i64 0, ptr %match.res, align 8, !dbg !57
  %is.null = icmp eq i64 %v.i64, 0, !dbg !57
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !57

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !57
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !57
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !57
  br label %tag.done, !dbg !57

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !57
  br label %tag.done, !dbg !57

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !57
  %ctor.ptr = call ptr @Type.Prim(), !dbg !57
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !57
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !57
  %ctag = zext i8 %ctag.i8 to i64, !dbg !57
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !57
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !57

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !81
  %r.i13 = trunc i64 %match.val to i1, !dbg !81
  ret i1 %r.i13, !dbg !81

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !57
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !57
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !57
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !82
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !82
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !82
  %call = call i1 @is_integer_name(ptr %a.ptr), !dbg !82
  %p.nat = zext i1 %call to i64, !dbg !82
  %r.i1 = trunc i64 %p.nat to i1, !dbg !82
  ret i1 %r.i1, !dbg !82

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !82

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !81
}

define i1 @is_float(ptr %0) !dbg !83 {
entry:
  %t = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %t, align 8, !dbg !81
  %t1 = load ptr, ptr %t, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !81
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %is.null = icmp eq i64 %v.i64, 0, !dbg !81
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !81

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !81
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !81
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !81
  br label %tag.done, !dbg !81

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !81
  br label %tag.done, !dbg !81

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !81
  %ctor.ptr = call ptr @Type.Prim(), !dbg !81
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !81
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !81
  %ctag = zext i8 %ctag.i8 to i64, !dbg !81
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  %r.i13 = trunc i64 %match.val to i1, !dbg !84
  ret i1 %r.i13, !dbg !84

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !81
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !81
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !81
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !85
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !85
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !85
  %call = call i1 @is_float_name(ptr %a.ptr), !dbg !85
  %p.nat = zext i1 %call to i64, !dbg !85
  %r.i1 = trunc i64 %p.nat to i1, !dbg !85
  ret i1 %r.i1, !dbg !85

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !85

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !84
}

define i1 @is_signed(ptr %0) !dbg !46 {
entry:
  %t = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %t, align 8, !dbg !84
  %t1 = load ptr, ptr %t, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !84
  %match.res = alloca i64, align 8, !dbg !84
  store i64 0, ptr %match.res, align 8, !dbg !84
  %is.null = icmp eq i64 %v.i64, 0, !dbg !84
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !84

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !84
  %tag.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr, i32 0, i32 0, !dbg !84
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !84
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !84
  br label %tag.done, !dbg !84

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !84
  br label %tag.done, !dbg !84

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !84
  %ctor.ptr = call ptr @Type.Prim(), !dbg !84
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !84
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !84
  %ctag = zext i8 %ctag.i8 to i64, !dbg !84
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !84
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !84

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  %r.i1 = trunc i64 %match.val to i1, !dbg !45
  ret i1 %r.i1, !dbg !45

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !84
  %pay.ptr = getelementptr inbounds nuw %Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !84
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !84
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !84
  %fget = call i64 @PrimType.__field_get_name(ptr %xm.ptr), !dbg !84
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !84
  %cond = trunc i64 %streq to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

match.next:                                       ; preds = %tag.done
  br label %match.arm37, !dbg !86

then:                                             ; preds = %match.arm
  ret i1 true, !dbg !87

else:                                             ; preds = %match.arm
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !87
  %fget3 = call i64 @PrimType.__field_get_name(ptr %xm.ptr2), !dbg !87
  %streq4 = call i64 @str_eq(i64 %fget3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !87
  %cond5 = trunc i64 %streq4 to i1, !dbg !87
  br i1 %cond5, label %then6, label %else7, !dbg !87

then6:                                            ; preds = %merge
  ret i1 true, !dbg !88

else7:                                            ; preds = %merge
  br label %merge8, !dbg !88

merge8:                                           ; preds = %else7
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !88
  %fget10 = call i64 @PrimType.__field_get_name(ptr %xm.ptr9), !dbg !88
  %streq11 = call i64 @str_eq(i64 %fget10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !88
  %cond12 = trunc i64 %streq11 to i1, !dbg !88
  br i1 %cond12, label %then13, label %else14, !dbg !88

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !89

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !89

merge15:                                          ; preds = %else14
  %xm.ptr16 = inttoptr i64 %payload to ptr, !dbg !89
  %fget17 = call i64 @PrimType.__field_get_name(ptr %xm.ptr16), !dbg !89
  %streq18 = call i64 @str_eq(i64 %fget17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !89
  %cond19 = trunc i64 %streq18 to i1, !dbg !89
  br i1 %cond19, label %then20, label %else21, !dbg !89

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !90

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !90

merge22:                                          ; preds = %else21
  %xm.ptr23 = inttoptr i64 %payload to ptr, !dbg !90
  %fget24 = call i64 @PrimType.__field_get_name(ptr %xm.ptr23), !dbg !90
  %streq25 = call i64 @str_eq(i64 %fget24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !90
  %cond26 = trunc i64 %streq25 to i1, !dbg !90
  br i1 %cond26, label %then27, label %else28, !dbg !90

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !91

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !91

merge29:                                          ; preds = %else28
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !91
  %fget31 = call i64 @PrimType.__field_get_name(ptr %xm.ptr30), !dbg !91
  %streq32 = call i64 @str_eq(i64 %fget31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !91
  %cond33 = trunc i64 %streq32 to i1, !dbg !91
  br i1 %cond33, label %then34, label %else35, !dbg !91

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !92

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !92

merge36:                                          ; preds = %else35
  ret i1 false, !dbg !86

match.arm37:                                      ; preds = %match.next
  ret i1 false, !dbg !45
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i1 @field_list_equal(ptr %0, ptr %1) !dbg !93 {
entry:
  %a = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %a, align 8, !dbg !44
  %b = alloca ptr, align 8, !dbg !44
  store ptr %1, ptr %b, align 8, !dbg !44
  %a1 = load i64, ptr %a, align 8, !dbg !44
  %call = call i64 @List.len(i64 %a1), !dbg !44
  %b2 = load i64, ptr %b, align 8, !dbg !44
  %call3 = call i64 @List.len(i64 %b2), !dbg !44
  %ne = icmp ne i64 %call, %call3, !dbg !44
  %ne.i64 = zext i1 %ne to i64, !dbg !44
  %cond = trunc i64 %ne.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret i1 false, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !100
  %call5 = call i64 @List.len(i64 %a4), !dbg !100
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100
  br label %for.cond, !dbg !100

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !100
  %cmp = icmp slt i64 %i6, %call5, !dbg !100
  br i1 %cmp, label %for.body, label %for.end, !dbg !100

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !101
  %i8 = load i64, ptr %i, align 8, !dbg !101
  %idx = call i64 @List.__index(i64 %a7, i64 %i8), !dbg !101
  %fa = alloca i64, align 8, !dbg !101
  store i64 %idx, ptr %fa, align 8, !dbg !101
    #dbg_declare(ptr %fa, !95, !DIExpression(), !102)
  %b9 = load i64, ptr %b, align 8, !dbg !103
  %i10 = load i64, ptr %i, align 8, !dbg !103
  %idx11 = call i64 @List.__index(i64 %b9, i64 %i10), !dbg !103
  %fb = alloca i64, align 8, !dbg !103
  store i64 %idx11, ptr %fb, align 8, !dbg !103
    #dbg_declare(ptr %fb, !96, !DIExpression(), !104)
  %call12 = call i64 @FieldInfo.__field_get_name(i64 %idx), !dbg !103
  %call13 = call i64 @FieldInfo.__field_get_name(i64 %idx11), !dbg !103
  %ne14 = icmp ne i64 %call12, %call13, !dbg !103
  %ne.i6415 = zext i1 %ne14 to i64, !dbg !103
  %cond16 = trunc i64 %ne.i6415 to i1, !dbg !103
  br i1 %cond16, label %then17, label %else18, !dbg !103

for.inc:                                          ; preds = %merge35
  %i.cur = load i64, ptr %i, align 8, !dbg !105
  %i.next = add i64 %i.cur, 1, !dbg !105
  store i64 %i.next, ptr %i, align 8, !dbg !105
  br label %for.cond, !dbg !105

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !106

then17:                                           ; preds = %for.body
  ret i1 false, !dbg !107

else18:                                           ; preds = %for.body
  br label %merge19, !dbg !107

merge19:                                          ; preds = %else18
  %call20 = call i64 @FieldInfo.__field_get_has_default(i64 %idx), !dbg !107
  %call21 = call i64 @FieldInfo.__field_get_has_default(i64 %idx11), !dbg !107
  %ne22 = icmp ne i64 %call20, %call21, !dbg !107
  %ne.i6423 = zext i1 %ne22 to i64, !dbg !107
  %cond24 = trunc i64 %ne.i6423 to i1, !dbg !107
  br i1 %cond24, label %then25, label %else26, !dbg !107

then25:                                           ; preds = %merge19
  ret i1 false, !dbg !108

else26:                                           ; preds = %merge19
  br label %merge27, !dbg !108

merge27:                                          ; preds = %else26
  %call28 = call i64 @FieldInfo.__field_get_typ(i64 %idx), !dbg !109
  %fa_typ = alloca i64, align 8, !dbg !109
  store i64 %call28, ptr %fa_typ, align 8, !dbg !109
    #dbg_declare(ptr %fa_typ, !97, !DIExpression(), !110)
  %call29 = call i64 @FieldInfo.__field_get_typ(i64 %idx11), !dbg !111
  %fb_typ = alloca i64, align 8, !dbg !111
  store i64 %call29, ptr %fb_typ, align 8, !dbg !111
    #dbg_declare(ptr %fb_typ, !98, !DIExpression(), !112)
  %a.ptr = inttoptr i64 %call28 to ptr, !dbg !111
  %a.ptr30 = inttoptr i64 %call29 to ptr, !dbg !111
  %call31 = call i1 @types_equal(ptr %a.ptr, ptr %a.ptr30), !dbg !111
  %p.nat = zext i1 %call31 to i64, !dbg !111
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !111
  %not = zext i1 %not.cmp to i64, !dbg !111
  %cond32 = trunc i64 %not to i1, !dbg !111
  br i1 %cond32, label %then33, label %else34, !dbg !111

then33:                                           ; preds = %merge27
  ret i1 false, !dbg !105

else34:                                           ; preds = %merge27
  br label %merge35, !dbg !105

merge35:                                          ; preds = %else34
  br label %for.inc, !dbg !105
}

declare i64 @FieldInfo.__field_get_name(i64)

declare i64 @FieldInfo.__field_get_has_default(i64)

declare i64 @FieldInfo.__field_get_typ(i64)

define internal i1 @variant_list_equal(ptr %0, ptr %1) !dbg !113 {
entry:
  %a = alloca ptr, align 8, !dbg !106
  store ptr %0, ptr %a, align 8, !dbg !106
  %b = alloca ptr, align 8, !dbg !106
  store ptr %1, ptr %b, align 8, !dbg !106
  %a1 = load i64, ptr %a, align 8, !dbg !106
  %call = call i64 @List.len(i64 %a1), !dbg !106
  %b2 = load i64, ptr %b, align 8, !dbg !106
  %call3 = call i64 @List.len(i64 %b2), !dbg !106
  %ne = icmp ne i64 %call, %call3, !dbg !106
  %ne.i64 = zext i1 %ne to i64, !dbg !106
  %cond = trunc i64 %ne.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  ret i1 false, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !120
  %call5 = call i64 @List.len(i64 %a4), !dbg !120
  %i = alloca i64, align 8, !dbg !120
  store i64 0, ptr %i, align 8, !dbg !120
  br label %for.cond, !dbg !120

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !120
  %cmp = icmp slt i64 %i6, %call5, !dbg !120
  br i1 %cmp, label %for.body, label %for.end, !dbg !120

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !121
  %i8 = load i64, ptr %i, align 8, !dbg !121
  %idx = call i64 @List.__index(i64 %a7, i64 %i8), !dbg !121
  %va = alloca i64, align 8, !dbg !121
  store i64 %idx, ptr %va, align 8, !dbg !121
    #dbg_declare(ptr %va, !115, !DIExpression(), !122)
  %b9 = load i64, ptr %b, align 8, !dbg !123
  %i10 = load i64, ptr %i, align 8, !dbg !123
  %idx11 = call i64 @List.__index(i64 %b9, i64 %i10), !dbg !123
  %vb = alloca i64, align 8, !dbg !123
  store i64 %idx11, ptr %vb, align 8, !dbg !123
    #dbg_declare(ptr %vb, !116, !DIExpression(), !124)
  %call12 = call i64 @VariantInfo.__field_get_name(i64 %idx), !dbg !123
  %call13 = call i64 @VariantInfo.__field_get_name(i64 %idx11), !dbg !123
  %ne14 = icmp ne i64 %call12, %call13, !dbg !123
  %ne.i6415 = zext i1 %ne14 to i64, !dbg !123
  %cond16 = trunc i64 %ne.i6415 to i1, !dbg !123
  br i1 %cond16, label %then17, label %else18, !dbg !123

for.inc:                                          ; preds = %merge27
  %i.cur = load i64, ptr %i, align 8, !dbg !125
  %i.next = add i64 %i.cur, 1, !dbg !125
  store i64 %i.next, ptr %i, align 8, !dbg !125
  br label %for.cond, !dbg !125

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !126

then17:                                           ; preds = %for.body
  ret i1 false, !dbg !127

else18:                                           ; preds = %for.body
  br label %merge19, !dbg !127

merge19:                                          ; preds = %else18
  %call20 = call i64 @VariantInfo.__field_get_types(i64 %idx), !dbg !128
  %va_types = alloca i64, align 8, !dbg !128
  store i64 %call20, ptr %va_types, align 8, !dbg !128
    #dbg_declare(ptr %va_types, !117, !DIExpression(), !129)
  %call21 = call i64 @VariantInfo.__field_get_types(i64 %idx11), !dbg !130
  %vb_types = alloca i64, align 8, !dbg !130
  store i64 %call21, ptr %vb_types, align 8, !dbg !130
    #dbg_declare(ptr %vb_types, !118, !DIExpression(), !131)
  %a.ptr = inttoptr i64 %call20 to ptr, !dbg !130
  %a.ptr22 = inttoptr i64 %call21 to ptr, !dbg !130
  %call23 = call i1 @type_list_equal(ptr %a.ptr, ptr %a.ptr22), !dbg !130
  %p.nat = zext i1 %call23 to i64, !dbg !130
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !130
  %not = zext i1 %not.cmp to i64, !dbg !130
  %cond24 = trunc i64 %not to i1, !dbg !130
  br i1 %cond24, label %then25, label %else26, !dbg !130

then25:                                           ; preds = %merge19
  ret i1 false, !dbg !125

else26:                                           ; preds = %merge19
  br label %merge27, !dbg !125

merge27:                                          ; preds = %else26
  br label %for.inc, !dbg !125
}

declare i64 @VariantInfo.__field_get_name(i64)

declare i64 @VariantInfo.__field_get_types(i64)

define internal i1 @func_type_list_equal(ptr %0, ptr %1) !dbg !62 {
entry:
  %a = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %a, align 8, !dbg !126
  %b = alloca ptr, align 8, !dbg !126
  store ptr %1, ptr %b, align 8, !dbg !126
  %a1 = load i64, ptr %a, align 8, !dbg !126
  %call = call i64 @List.len(i64 %a1), !dbg !126
  %b2 = load i64, ptr %b, align 8, !dbg !126
  %call3 = call i64 @List.len(i64 %b2), !dbg !126
  %ne = icmp ne i64 %call, %call3, !dbg !126
  %ne.i64 = zext i1 %ne to i64, !dbg !126
  %cond = trunc i64 %ne.i64 to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %entry
  ret i1 false, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !133
  %call5 = call i64 @List.len(i64 %a4), !dbg !133
  %i = alloca i64, align 8, !dbg !133
  store i64 0, ptr %i, align 8, !dbg !133
  br label %for.cond, !dbg !133

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !133
  %cmp = icmp slt i64 %i6, %call5, !dbg !133
  br i1 %cmp, label %for.body, label %for.end, !dbg !133

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !134
  %i8 = load i64, ptr %i, align 8, !dbg !134
  %idx = call i64 @List.__index(i64 %a7, i64 %i8), !dbg !134
  %enum.ptr = call ptr @Type.Func(i64 %idx), !dbg !134
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !134
  %fa = alloca i64, align 8, !dbg !134
  store i64 %enum.i64, ptr %fa, align 8, !dbg !134
    #dbg_declare(ptr %fa, !64, !DIExpression(), !135)
  %b9 = load i64, ptr %b, align 8, !dbg !136
  %i10 = load i64, ptr %i, align 8, !dbg !136
  %idx11 = call i64 @List.__index(i64 %b9, i64 %i10), !dbg !136
  %enum.ptr12 = call ptr @Type.Func(i64 %idx11), !dbg !136
  %enum.i6413 = ptrtoint ptr %enum.ptr12 to i64, !dbg !136
  %fb = alloca i64, align 8, !dbg !136
  store i64 %enum.i6413, ptr %fb, align 8, !dbg !136
    #dbg_declare(ptr %fb, !66, !DIExpression(), !137)
  %a.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !136
  %a.ptr14 = inttoptr i64 %enum.i6413 to ptr, !dbg !136
  %call15 = call i1 @types_equal(ptr %a.ptr, ptr %a.ptr14), !dbg !136
  %p.nat = zext i1 %call15 to i64, !dbg !136
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !136
  %not = zext i1 %not.cmp to i64, !dbg !136
  %cond16 = trunc i64 %not to i1, !dbg !136
  br i1 %cond16, label %then17, label %else18, !dbg !136

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %i, align 8, !dbg !138
  %i.next = add i64 %i.cur, 1, !dbg !138
  store i64 %i.next, ptr %i, align 8, !dbg !138
  br label %for.cond, !dbg !138

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !61

then17:                                           ; preds = %for.body
  ret i1 false, !dbg !138

else18:                                           ; preds = %for.body
  br label %merge19, !dbg !138

merge19:                                          ; preds = %else18
  br label %for.inc, !dbg !138
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/builtin.vl", directory: ".")
!2 = distinct !DISubprogram(name: "types_equal", linkageName: "types_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 10, column: 13, scope: !2)
!6 = !DILocation(line: 16, column: 13, scope: !2)
!7 = !DILocation(line: 163, column: 13, scope: !2)
!8 = !DILocation(line: 28, column: 21, scope: !2)
!9 = !DILocation(line: 25, column: 21, scope: !2)
!10 = !DILocation(line: 38, column: 21, scope: !2)
!11 = !DILocation(line: 35, column: 21, scope: !2)
!12 = !DILocation(line: 51, column: 21, scope: !2)
!13 = !DILocation(line: 48, column: 21, scope: !2)
!14 = !DILocation(line: 46, column: 25, scope: !2)
!15 = !DILocation(line: 61, column: 21, scope: !2)
!16 = !DILocation(line: 58, column: 21, scope: !2)
!17 = !DILocation(line: 74, column: 21, scope: !2)
!18 = !DILocation(line: 71, column: 21, scope: !2)
!19 = !DILocation(line: 69, column: 25, scope: !2)
!20 = !DILocation(line: 88, column: 21, scope: !2)
!21 = !DILocation(line: 85, column: 21, scope: !2)
!22 = !DILocation(line: 99, column: 21, scope: !2)
!23 = !DILocation(line: 96, column: 21, scope: !2)
!24 = !DILocation(line: 121, column: 21, scope: !2)
!25 = !DILocation(line: 118, column: 21, scope: !2)
!26 = !DILocation(line: 107, column: 25, scope: !2)
!27 = !DILocation(line: 110, column: 25, scope: !2)
!28 = !DILocation(line: 113, column: 25, scope: !2)
!29 = !DILocation(line: 116, column: 25, scope: !2)
!30 = !DILocation(line: 134, column: 21, scope: !2)
!31 = !DILocation(line: 131, column: 21, scope: !2)
!32 = !DILocation(line: 129, column: 25, scope: !2)
!33 = !DILocation(line: 147, column: 21, scope: !2)
!34 = !DILocation(line: 144, column: 21, scope: !2)
!35 = !DILocation(line: 142, column: 25, scope: !2)
!36 = !DILocation(line: 158, column: 21, scope: !2)
!37 = !DILocation(line: 155, column: 21, scope: !2)
!38 = distinct !DISubprogram(name: "type_list_equal", linkageName: "type_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 252, column: 5, scope: !40)
!40 = distinct !DISubprogram(name: "string_list_equal", linkageName: "string_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 257, column: 9, scope: !38)
!42 = !DILocation(line: 259, column: 5, scope: !38)
!43 = !DILocation(line: 261, column: 13, scope: !38)
!44 = !DILocation(line: 264, column: 5, scope: !38)
!45 = !DILocation(line: 238, column: 13, scope: !46)
!46 = distinct !DISubprogram(name: "is_signed", linkageName: "is_signed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 245, column: 9, scope: !40)
!48 = !DILocation(line: 247, column: 5, scope: !40)
!49 = !DILocation(line: 249, column: 13, scope: !40)
!50 = distinct !DISubprogram(name: "compatible", linkageName: "compatible", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 174, column: 13, scope: !50)
!52 = !DILocation(line: 171, column: 13, scope: !50)
!53 = !DILocation(line: 183, column: 13, scope: !50)
!54 = !DILocation(line: 187, column: 5, scope: !50)
!55 = !DILocation(line: 180, column: 13, scope: !50)
!56 = distinct !DISubprogram(name: "is_numeric", linkageName: "is_numeric", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 199, column: 13, scope: !56)
!58 = !DILocation(line: 196, column: 13, scope: !56)
!59 = !DILocation(line: 194, column: 17, scope: !56)
!60 = distinct !DISubprogram(name: "is_integer_name", linkageName: "is_integer_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 320, column: 5, scope: !62)
!62 = distinct !DISubprogram(name: "func_type_list_equal", linkageName: "func_type_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !66}
!64 = !DILocalVariable(name: "fa", scope: !62, file: !1, line: 314, type: !65)
!65 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!66 = !DILocalVariable(name: "fb", scope: !62, file: !1, line: 315, type: !65)
!67 = !DILocation(line: 324, column: 23, scope: !60)
!68 = !DILocation(line: 325, column: 24, scope: !60)
!69 = !DILocation(line: 326, column: 24, scope: !60)
!70 = !DILocation(line: 327, column: 24, scope: !60)
!71 = !DILocation(line: 328, column: 23, scope: !60)
!72 = !DILocation(line: 329, column: 24, scope: !60)
!73 = !DILocation(line: 330, column: 24, scope: !60)
!74 = !DILocation(line: 331, column: 24, scope: !60)
!75 = !DILocation(line: 332, column: 5, scope: !60)
!76 = distinct !DISubprogram(name: "is_float_name", linkageName: "is_float_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 336, column: 24, scope: !76)
!78 = !DILocation(line: 337, column: 24, scope: !76)
!79 = !DILocation(line: 338, column: 5, scope: !76)
!80 = distinct !DISubprogram(name: "is_integer", linkageName: "is_integer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 210, column: 13, scope: !80)
!82 = !DILocation(line: 207, column: 13, scope: !80)
!83 = distinct !DISubprogram(name: "is_float", linkageName: "is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 221, column: 13, scope: !83)
!85 = !DILocation(line: 218, column: 13, scope: !83)
!86 = !DILocation(line: 235, column: 13, scope: !46)
!87 = !DILocation(line: 229, column: 33, scope: !46)
!88 = !DILocation(line: 230, column: 34, scope: !46)
!89 = !DILocation(line: 231, column: 34, scope: !46)
!90 = !DILocation(line: 232, column: 34, scope: !46)
!91 = !DILocation(line: 233, column: 34, scope: !46)
!92 = !DILocation(line: 234, column: 34, scope: !46)
!93 = distinct !DISubprogram(name: "field_list_equal", linkageName: "field_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97, !98}
!95 = !DILocalVariable(name: "fa", scope: !93, file: !1, line: 272, type: !65)
!96 = !DILocalVariable(name: "fb", scope: !93, file: !1, line: 273, type: !65)
!97 = !DILocalVariable(name: "fa_typ", scope: !93, file: !1, line: 281, type: !65)
!98 = !DILocalVariable(name: "fb_typ", scope: !93, file: !1, line: 282, type: !65)
!99 = !DILocation(line: 269, column: 9, scope: !93)
!100 = !DILocation(line: 271, column: 5, scope: !93)
!101 = !DILocation(line: 272, column: 9, scope: !93)
!102 = !DILocation(line: 272, scope: !93)
!103 = !DILocation(line: 273, column: 9, scope: !93)
!104 = !DILocation(line: 273, scope: !93)
!105 = !DILocation(line: 284, column: 13, scope: !93)
!106 = !DILocation(line: 287, column: 5, scope: !93)
!107 = !DILocation(line: 276, column: 13, scope: !93)
!108 = !DILocation(line: 279, column: 13, scope: !93)
!109 = !DILocation(line: 281, column: 9, scope: !93)
!110 = !DILocation(line: 281, scope: !93)
!111 = !DILocation(line: 282, column: 9, scope: !93)
!112 = !DILocation(line: 282, scope: !93)
!113 = distinct !DISubprogram(name: "variant_list_equal", linkageName: "variant_list_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116, !117, !118}
!115 = !DILocalVariable(name: "va", scope: !113, file: !1, line: 295, type: !65)
!116 = !DILocalVariable(name: "vb", scope: !113, file: !1, line: 296, type: !65)
!117 = !DILocalVariable(name: "va_types", scope: !113, file: !1, line: 300, type: !65)
!118 = !DILocalVariable(name: "vb_types", scope: !113, file: !1, line: 301, type: !65)
!119 = !DILocation(line: 292, column: 9, scope: !113)
!120 = !DILocation(line: 294, column: 5, scope: !113)
!121 = !DILocation(line: 295, column: 9, scope: !113)
!122 = !DILocation(line: 295, scope: !113)
!123 = !DILocation(line: 296, column: 9, scope: !113)
!124 = !DILocation(line: 296, scope: !113)
!125 = !DILocation(line: 303, column: 13, scope: !113)
!126 = !DILocation(line: 306, column: 5, scope: !113)
!127 = !DILocation(line: 298, column: 13, scope: !113)
!128 = !DILocation(line: 300, column: 9, scope: !113)
!129 = !DILocation(line: 300, scope: !113)
!130 = !DILocation(line: 301, column: 9, scope: !113)
!131 = !DILocation(line: 301, scope: !113)
!132 = !DILocation(line: 311, column: 9, scope: !62)
!133 = !DILocation(line: 313, column: 5, scope: !62)
!134 = !DILocation(line: 314, column: 9, scope: !62)
!135 = !DILocation(line: 314, scope: !62)
!136 = !DILocation(line: 315, column: 9, scope: !62)
!137 = !DILocation(line: 315, scope: !62)
!138 = !DILocation(line: 317, column: 13, scope: !62)

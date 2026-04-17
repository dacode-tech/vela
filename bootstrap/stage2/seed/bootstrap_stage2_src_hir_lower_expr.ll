; ModuleID = 'bootstrap/stage2/src/hir/lower_expr.vl'
source_filename = "bootstrap/stage2/src/hir/lower_expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@TYPE_I64 = external global i64
@TYPE_F64 = external global i64
@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"slice expressions not yet lowered\00" }>
@.vstr.1 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"spread expressions not supported in HIR\00" }>
@.vstr.2 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"spread in struct literals not yet supported in HIR\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"_ok_val\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Ok\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"_ok_val\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"_err_val\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Err\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"_err_val\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Err\00" }>
@.vstr.12 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"_some_val\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Some\00" }>
@.vstr.15 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"_some_val\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"None\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"_ok_val\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Ok\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"_ok_val\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Err\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.28 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

define ptr @Lowerer.lower_expr(ptr %0, ptr %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %e = alloca ptr, align 8
  store ptr %1, ptr %e, align 8
  %e1 = load ptr, ptr %e, align 8
  %v.i64 = ptrtoint ptr %e1 to i64
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %v.i64, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @Expr.Ident()
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next294
  %match.val = load i64, ptr %match.res, align 8, !dbg !8
  %ret.ptr341 = inttoptr i64 %match.val to ptr, !dbg !8
  ret ptr %ret.ptr341, !dbg !8

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %self2 = load i64, ptr %self, align 8, !dbg !9
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !9
  %a.ptr3 = inttoptr i64 %payload to ptr, !dbg !9
  %call = call i64 @Lowerer.lower_ident(ptr %a.ptr, ptr %a.ptr3), !dbg !9
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.IntLit(), !dbg !9
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !9
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !9
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !9
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !9
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !9

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !9
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !9
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !9
  %self14 = load i64, ptr %self, align 8, !dbg !10
  %a.ptr15 = inttoptr i64 %self14 to ptr, !dbg !10
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !10
  %call17 = call i64 @Lowerer.lower_int_lit(ptr %a.ptr15, ptr %a.ptr16), !dbg !10
  %ret.ptr18 = inttoptr i64 %call17 to ptr, !dbg !10
  ret ptr %ret.ptr18, !dbg !10

match.next10:                                     ; preds = %match.next
  %ctor.ptr20 = call ptr @Expr.FloatLit(), !dbg !10
  %ctag.ptr21 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr20, i32 0, i32 0, !dbg !10
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !10
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !10
  %match.cmp24 = icmp eq i64 %tag, %ctag23, !dbg !10
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !10

match.arm19:                                      ; preds = %match.next10
  %subj.ptr226 = inttoptr i64 %v.i64 to ptr, !dbg !10
  %pay.ptr27 = getelementptr inbounds nuw %Expr, ptr %subj.ptr226, i32 0, i32 1, !dbg !10
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !10
  %self29 = load i64, ptr %self, align 8, !dbg !11
  %a.ptr30 = inttoptr i64 %self29 to ptr, !dbg !11
  %a.ptr31 = inttoptr i64 %payload28 to ptr, !dbg !11
  %call32 = call i64 @Lowerer.lower_float_lit(ptr %a.ptr30, ptr %a.ptr31), !dbg !11
  %ret.ptr33 = inttoptr i64 %call32 to ptr, !dbg !11
  ret ptr %ret.ptr33, !dbg !11

match.next25:                                     ; preds = %match.next10
  %ctor.ptr35 = call ptr @Expr.StringLit(), !dbg !11
  %ctag.ptr36 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr35, i32 0, i32 0, !dbg !11
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !11
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !11
  %match.cmp39 = icmp eq i64 %tag, %ctag38, !dbg !11
  br i1 %match.cmp39, label %match.arm34, label %match.next40, !dbg !11

match.arm34:                                      ; preds = %match.next25
  %subj.ptr241 = inttoptr i64 %v.i64 to ptr, !dbg !11
  %pay.ptr42 = getelementptr inbounds nuw %Expr, ptr %subj.ptr241, i32 0, i32 1, !dbg !11
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !11
  %self44 = load i64, ptr %self, align 8, !dbg !12
  %a.ptr45 = inttoptr i64 %self44 to ptr, !dbg !12
  %a.ptr46 = inttoptr i64 %payload43 to ptr, !dbg !12
  %call47 = call i64 @Lowerer.lower_string_lit(ptr %a.ptr45, ptr %a.ptr46), !dbg !12
  %ret.ptr48 = inttoptr i64 %call47 to ptr, !dbg !12
  ret ptr %ret.ptr48, !dbg !12

match.next40:                                     ; preds = %match.next25
  %ctor.ptr50 = call ptr @Expr.BoolLit(), !dbg !12
  %ctag.ptr51 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr50, i32 0, i32 0, !dbg !12
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !12
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !12
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !12
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !12

match.arm49:                                      ; preds = %match.next40
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !12
  %pay.ptr57 = getelementptr inbounds nuw %Expr, ptr %subj.ptr256, i32 0, i32 1, !dbg !12
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !12
  %self59 = load i64, ptr %self, align 8, !dbg !13
  %a.ptr60 = inttoptr i64 %self59 to ptr, !dbg !13
  %a.ptr61 = inttoptr i64 %payload58 to ptr, !dbg !13
  %call62 = call i64 @Lowerer.lower_bool_lit(ptr %a.ptr60, ptr %a.ptr61), !dbg !13
  %ret.ptr63 = inttoptr i64 %call62 to ptr, !dbg !13
  ret ptr %ret.ptr63, !dbg !13

match.next55:                                     ; preds = %match.next40
  %ctor.ptr65 = call ptr @Expr.Binary(), !dbg !13
  %ctag.ptr66 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr65, i32 0, i32 0, !dbg !13
  %ctag.i867 = load i8, ptr %ctag.ptr66, align 1, !dbg !13
  %ctag68 = zext i8 %ctag.i867 to i64, !dbg !13
  %match.cmp69 = icmp eq i64 %tag, %ctag68, !dbg !13
  br i1 %match.cmp69, label %match.arm64, label %match.next70, !dbg !13

match.arm64:                                      ; preds = %match.next55
  %subj.ptr271 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr72 = getelementptr inbounds nuw %Expr, ptr %subj.ptr271, i32 0, i32 1, !dbg !13
  %payload73 = load i64, ptr %pay.ptr72, align 8, !dbg !13
  %self74 = load i64, ptr %self, align 8, !dbg !14
  %a.ptr75 = inttoptr i64 %self74 to ptr, !dbg !14
  %a.ptr76 = inttoptr i64 %payload73 to ptr, !dbg !14
  %call77 = call i64 @Lowerer.lower_binary(ptr %a.ptr75, ptr %a.ptr76), !dbg !14
  %ret.ptr78 = inttoptr i64 %call77 to ptr, !dbg !14
  ret ptr %ret.ptr78, !dbg !14

match.next70:                                     ; preds = %match.next55
  %ctor.ptr80 = call ptr @Expr.Unary(), !dbg !14
  %ctag.ptr81 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr80, i32 0, i32 0, !dbg !14
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !14
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !14
  %match.cmp84 = icmp eq i64 %tag, %ctag83, !dbg !14
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !14

match.arm79:                                      ; preds = %match.next70
  %subj.ptr286 = inttoptr i64 %v.i64 to ptr, !dbg !14
  %pay.ptr87 = getelementptr inbounds nuw %Expr, ptr %subj.ptr286, i32 0, i32 1, !dbg !14
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !14
  %self89 = load i64, ptr %self, align 8, !dbg !15
  %a.ptr90 = inttoptr i64 %self89 to ptr, !dbg !15
  %a.ptr91 = inttoptr i64 %payload88 to ptr, !dbg !15
  %call92 = call i64 @Lowerer.lower_unary(ptr %a.ptr90, ptr %a.ptr91), !dbg !15
  %ret.ptr93 = inttoptr i64 %call92 to ptr, !dbg !15
  ret ptr %ret.ptr93, !dbg !15

match.next85:                                     ; preds = %match.next70
  %ctor.ptr95 = call ptr @Expr.Call(), !dbg !15
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !15
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !15
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !15
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !15
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !15

match.arm94:                                      ; preds = %match.next85
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !15
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !15
  %self104 = load i64, ptr %self, align 8, !dbg !16
  %a.ptr105 = inttoptr i64 %self104 to ptr, !dbg !16
  %a.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !16
  %call107 = call i64 @Lowerer.lower_call(ptr %a.ptr105, ptr %a.ptr106), !dbg !16
  %ret.ptr108 = inttoptr i64 %call107 to ptr, !dbg !16
  ret ptr %ret.ptr108, !dbg !16

match.next100:                                    ; preds = %match.next85
  %ctor.ptr110 = call ptr @Expr.Field(), !dbg !16
  %ctag.ptr111 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr110, i32 0, i32 0, !dbg !16
  %ctag.i8112 = load i8, ptr %ctag.ptr111, align 1, !dbg !16
  %ctag113 = zext i8 %ctag.i8112 to i64, !dbg !16
  %match.cmp114 = icmp eq i64 %tag, %ctag113, !dbg !16
  br i1 %match.cmp114, label %match.arm109, label %match.next115, !dbg !16

match.arm109:                                     ; preds = %match.next100
  %subj.ptr2116 = inttoptr i64 %v.i64 to ptr, !dbg !16
  %pay.ptr117 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2116, i32 0, i32 1, !dbg !16
  %payload118 = load i64, ptr %pay.ptr117, align 8, !dbg !16
  %self119 = load i64, ptr %self, align 8, !dbg !17
  %a.ptr120 = inttoptr i64 %self119 to ptr, !dbg !17
  %a.ptr121 = inttoptr i64 %payload118 to ptr, !dbg !17
  %call122 = call i64 @Lowerer.lower_field(ptr %a.ptr120, ptr %a.ptr121), !dbg !17
  %ret.ptr123 = inttoptr i64 %call122 to ptr, !dbg !17
  ret ptr %ret.ptr123, !dbg !17

match.next115:                                    ; preds = %match.next100
  %ctor.ptr125 = call ptr @Expr.Index(), !dbg !17
  %ctag.ptr126 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr125, i32 0, i32 0, !dbg !17
  %ctag.i8127 = load i8, ptr %ctag.ptr126, align 1, !dbg !17
  %ctag128 = zext i8 %ctag.i8127 to i64, !dbg !17
  %match.cmp129 = icmp eq i64 %tag, %ctag128, !dbg !17
  br i1 %match.cmp129, label %match.arm124, label %match.next130, !dbg !17

match.arm124:                                     ; preds = %match.next115
  %subj.ptr2131 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr132 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2131, i32 0, i32 1, !dbg !17
  %payload133 = load i64, ptr %pay.ptr132, align 8, !dbg !17
  %self134 = load i64, ptr %self, align 8, !dbg !18
  %a.ptr135 = inttoptr i64 %self134 to ptr, !dbg !18
  %a.ptr136 = inttoptr i64 %payload133 to ptr, !dbg !18
  %call137 = call i64 @Lowerer.lower_index(ptr %a.ptr135, ptr %a.ptr136), !dbg !18
  %ret.ptr138 = inttoptr i64 %call137 to ptr, !dbg !18
  ret ptr %ret.ptr138, !dbg !18

match.next130:                                    ; preds = %match.next115
  %ctor.ptr140 = call ptr @Expr.Propagate(), !dbg !18
  %ctag.ptr141 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr140, i32 0, i32 0, !dbg !18
  %ctag.i8142 = load i8, ptr %ctag.ptr141, align 1, !dbg !18
  %ctag143 = zext i8 %ctag.i8142 to i64, !dbg !18
  %match.cmp144 = icmp eq i64 %tag, %ctag143, !dbg !18
  br i1 %match.cmp144, label %match.arm139, label %match.next145, !dbg !18

match.arm139:                                     ; preds = %match.next130
  %subj.ptr2146 = inttoptr i64 %v.i64 to ptr, !dbg !18
  %pay.ptr147 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2146, i32 0, i32 1, !dbg !18
  %payload148 = load i64, ptr %pay.ptr147, align 8, !dbg !18
  %self149 = load i64, ptr %self, align 8, !dbg !19
  %a.ptr150 = inttoptr i64 %self149 to ptr, !dbg !19
  %a.ptr151 = inttoptr i64 %payload148 to ptr, !dbg !19
  %call152 = call i64 @Lowerer.lower_propagate(ptr %a.ptr150, ptr %a.ptr151), !dbg !19
  %ret.ptr153 = inttoptr i64 %call152 to ptr, !dbg !19
  ret ptr %ret.ptr153, !dbg !19

match.next145:                                    ; preds = %match.next130
  %ctor.ptr155 = call ptr @Expr.Fallback(), !dbg !19
  %ctag.ptr156 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr155, i32 0, i32 0, !dbg !19
  %ctag.i8157 = load i8, ptr %ctag.ptr156, align 1, !dbg !19
  %ctag158 = zext i8 %ctag.i8157 to i64, !dbg !19
  %match.cmp159 = icmp eq i64 %tag, %ctag158, !dbg !19
  br i1 %match.cmp159, label %match.arm154, label %match.next160, !dbg !19

match.arm154:                                     ; preds = %match.next145
  %subj.ptr2161 = inttoptr i64 %v.i64 to ptr, !dbg !19
  %pay.ptr162 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2161, i32 0, i32 1, !dbg !19
  %payload163 = load i64, ptr %pay.ptr162, align 8, !dbg !19
  %self164 = load i64, ptr %self, align 8, !dbg !20
  %a.ptr165 = inttoptr i64 %self164 to ptr, !dbg !20
  %a.ptr166 = inttoptr i64 %payload163 to ptr, !dbg !20
  %call167 = call i64 @Lowerer.lower_fallback(ptr %a.ptr165, ptr %a.ptr166), !dbg !20
  %ret.ptr168 = inttoptr i64 %call167 to ptr, !dbg !20
  ret ptr %ret.ptr168, !dbg !20

match.next160:                                    ; preds = %match.next145
  %ctor.ptr170 = call ptr @Expr.StructLiteral(), !dbg !20
  %ctag.ptr171 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr170, i32 0, i32 0, !dbg !20
  %ctag.i8172 = load i8, ptr %ctag.ptr171, align 1, !dbg !20
  %ctag173 = zext i8 %ctag.i8172 to i64, !dbg !20
  %match.cmp174 = icmp eq i64 %tag, %ctag173, !dbg !20
  br i1 %match.cmp174, label %match.arm169, label %match.next175, !dbg !20

match.arm169:                                     ; preds = %match.next160
  %subj.ptr2176 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr177 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2176, i32 0, i32 1, !dbg !20
  %payload178 = load i64, ptr %pay.ptr177, align 8, !dbg !20
  %self179 = load i64, ptr %self, align 8, !dbg !21
  %a.ptr180 = inttoptr i64 %self179 to ptr, !dbg !21
  %a.ptr181 = inttoptr i64 %payload178 to ptr, !dbg !21
  %call182 = call i64 @Lowerer.lower_struct_lit(ptr %a.ptr180, ptr %a.ptr181), !dbg !21
  %ret.ptr183 = inttoptr i64 %call182 to ptr, !dbg !21
  ret ptr %ret.ptr183, !dbg !21

match.next175:                                    ; preds = %match.next160
  %ctor.ptr185 = call ptr @Expr.ArrayLiteral(), !dbg !21
  %ctag.ptr186 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr185, i32 0, i32 0, !dbg !21
  %ctag.i8187 = load i8, ptr %ctag.ptr186, align 1, !dbg !21
  %ctag188 = zext i8 %ctag.i8187 to i64, !dbg !21
  %match.cmp189 = icmp eq i64 %tag, %ctag188, !dbg !21
  br i1 %match.cmp189, label %match.arm184, label %match.next190, !dbg !21

match.arm184:                                     ; preds = %match.next175
  %subj.ptr2191 = inttoptr i64 %v.i64 to ptr, !dbg !21
  %pay.ptr192 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2191, i32 0, i32 1, !dbg !21
  %payload193 = load i64, ptr %pay.ptr192, align 8, !dbg !21
  %self194 = load i64, ptr %self, align 8, !dbg !22
  %a.ptr195 = inttoptr i64 %self194 to ptr, !dbg !22
  %a.ptr196 = inttoptr i64 %payload193 to ptr, !dbg !22
  %call197 = call i64 @Lowerer.lower_array_lit(ptr %a.ptr195, ptr %a.ptr196), !dbg !22
  %ret.ptr198 = inttoptr i64 %call197 to ptr, !dbg !22
  ret ptr %ret.ptr198, !dbg !22

match.next190:                                    ; preds = %match.next175
  %ctor.ptr200 = call ptr @Expr.If(), !dbg !22
  %ctag.ptr201 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr200, i32 0, i32 0, !dbg !22
  %ctag.i8202 = load i8, ptr %ctag.ptr201, align 1, !dbg !22
  %ctag203 = zext i8 %ctag.i8202 to i64, !dbg !22
  %match.cmp204 = icmp eq i64 %tag, %ctag203, !dbg !22
  br i1 %match.cmp204, label %match.arm199, label %match.next205, !dbg !22

match.arm199:                                     ; preds = %match.next190
  %subj.ptr2206 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %pay.ptr207 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2206, i32 0, i32 1, !dbg !22
  %payload208 = load i64, ptr %pay.ptr207, align 8, !dbg !22
  %self209 = load i64, ptr %self, align 8, !dbg !23
  %a.ptr210 = inttoptr i64 %self209 to ptr, !dbg !23
  %a.ptr211 = inttoptr i64 %payload208 to ptr, !dbg !23
  %call212 = call i64 @Lowerer.lower_if(ptr %a.ptr210, ptr %a.ptr211), !dbg !23
  %ret.ptr213 = inttoptr i64 %call212 to ptr, !dbg !23
  ret ptr %ret.ptr213, !dbg !23

match.next205:                                    ; preds = %match.next190
  %ctor.ptr215 = call ptr @Expr.Match(), !dbg !23
  %ctag.ptr216 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr215, i32 0, i32 0, !dbg !23
  %ctag.i8217 = load i8, ptr %ctag.ptr216, align 1, !dbg !23
  %ctag218 = zext i8 %ctag.i8217 to i64, !dbg !23
  %match.cmp219 = icmp eq i64 %tag, %ctag218, !dbg !23
  br i1 %match.cmp219, label %match.arm214, label %match.next220, !dbg !23

match.arm214:                                     ; preds = %match.next205
  %subj.ptr2221 = inttoptr i64 %v.i64 to ptr, !dbg !23
  %pay.ptr222 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2221, i32 0, i32 1, !dbg !23
  %payload223 = load i64, ptr %pay.ptr222, align 8, !dbg !23
  %self224 = load i64, ptr %self, align 8, !dbg !24
  %a.ptr225 = inttoptr i64 %self224 to ptr, !dbg !24
  %a.ptr226 = inttoptr i64 %payload223 to ptr, !dbg !24
  %call227 = call i64 @Lowerer.lower_match(ptr %a.ptr225, ptr %a.ptr226), !dbg !24
  %ret.ptr228 = inttoptr i64 %call227 to ptr, !dbg !24
  ret ptr %ret.ptr228, !dbg !24

match.next220:                                    ; preds = %match.next205
  %ctor.ptr230 = call ptr @Expr.Block(), !dbg !24
  %ctag.ptr231 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr230, i32 0, i32 0, !dbg !24
  %ctag.i8232 = load i8, ptr %ctag.ptr231, align 1, !dbg !24
  %ctag233 = zext i8 %ctag.i8232 to i64, !dbg !24
  %match.cmp234 = icmp eq i64 %tag, %ctag233, !dbg !24
  br i1 %match.cmp234, label %match.arm229, label %match.next235, !dbg !24

match.arm229:                                     ; preds = %match.next220
  %subj.ptr2236 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %pay.ptr237 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2236, i32 0, i32 1, !dbg !24
  %payload238 = load i64, ptr %pay.ptr237, align 8, !dbg !24
  %self239 = load i64, ptr %self, align 8, !dbg !25
  %call240 = call i64 @Lowerer.lower_block(i64 %self239, i64 %payload238), !dbg !25
  %blk = alloca i64, align 8, !dbg !25
  store i64 %call240, ptr %blk, align 8, !dbg !25
    #dbg_declare(ptr %blk, !6, !DIExpression(), !26)
  %enum.ptr = call ptr @HirExpr.Block(i64 %call240), !dbg !27
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !27
  %ret.ptr241 = inttoptr i64 %enum.i64 to ptr, !dbg !27
  ret ptr %ret.ptr241, !dbg !27

match.next235:                                    ; preds = %match.next220
  %ctor.ptr243 = call ptr @Expr.Range(), !dbg !27
  %ctag.ptr244 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr243, i32 0, i32 0, !dbg !27
  %ctag.i8245 = load i8, ptr %ctag.ptr244, align 1, !dbg !27
  %ctag246 = zext i8 %ctag.i8245 to i64, !dbg !27
  %match.cmp247 = icmp eq i64 %tag, %ctag246, !dbg !27
  br i1 %match.cmp247, label %match.arm242, label %match.next248, !dbg !27

match.arm242:                                     ; preds = %match.next235
  %subj.ptr2249 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr250 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2249, i32 0, i32 1, !dbg !27
  %payload251 = load i64, ptr %pay.ptr250, align 8, !dbg !27
  %self252 = load i64, ptr %self, align 8, !dbg !28
  %a.ptr253 = inttoptr i64 %self252 to ptr, !dbg !28
  %a.ptr254 = inttoptr i64 %payload251 to ptr, !dbg !28
  %call255 = call i64 @Lowerer.lower_range(ptr %a.ptr253, ptr %a.ptr254), !dbg !28
  %ret.ptr256 = inttoptr i64 %call255 to ptr, !dbg !28
  ret ptr %ret.ptr256, !dbg !28

match.next248:                                    ; preds = %match.next235
  %ctor.ptr258 = call ptr @Expr.Closure(), !dbg !28
  %ctag.ptr259 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr258, i32 0, i32 0, !dbg !28
  %ctag.i8260 = load i8, ptr %ctag.ptr259, align 1, !dbg !28
  %ctag261 = zext i8 %ctag.i8260 to i64, !dbg !28
  %match.cmp262 = icmp eq i64 %tag, %ctag261, !dbg !28
  br i1 %match.cmp262, label %match.arm257, label %match.next263, !dbg !28

match.arm257:                                     ; preds = %match.next248
  %subj.ptr2264 = inttoptr i64 %v.i64 to ptr, !dbg !28
  %pay.ptr265 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2264, i32 0, i32 1, !dbg !28
  %payload266 = load i64, ptr %pay.ptr265, align 8, !dbg !28
  %self267 = load i64, ptr %self, align 8, !dbg !29
  %a.ptr268 = inttoptr i64 %self267 to ptr, !dbg !29
  %a.ptr269 = inttoptr i64 %payload266 to ptr, !dbg !29
  %call270 = call i64 @Lowerer.lower_closure(ptr %a.ptr268, ptr %a.ptr269), !dbg !29
  %ret.ptr271 = inttoptr i64 %call270 to ptr, !dbg !29
  ret ptr %ret.ptr271, !dbg !29

match.next263:                                    ; preds = %match.next248
  %ctor.ptr273 = call ptr @Expr.Slice(), !dbg !29
  %ctag.ptr274 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr273, i32 0, i32 0, !dbg !29
  %ctag.i8275 = load i8, ptr %ctag.ptr274, align 1, !dbg !29
  %ctag276 = zext i8 %ctag.i8275 to i64, !dbg !29
  %match.cmp277 = icmp eq i64 %tag, %ctag276, !dbg !29
  br i1 %match.cmp277, label %match.arm272, label %match.next278, !dbg !29

match.arm272:                                     ; preds = %match.next263
  %subj.ptr2279 = inttoptr i64 %v.i64 to ptr, !dbg !29
  %pay.ptr280 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2279, i32 0, i32 1, !dbg !29
  %payload281 = load i64, ptr %pay.ptr280, align 8, !dbg !29
  %self282 = load i64, ptr %self, align 8, !dbg !29
  %xm.ptr = inttoptr i64 %payload281 to ptr, !dbg !29
  %fget = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr), !dbg !29
  %call283 = call i64 @Lowerer.error(i64 %self282, i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !29
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !30
  %xm.ptr284 = inttoptr i64 %payload281 to ptr, !dbg !30
  %fget285 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr284), !dbg !30
  %call286 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64, i64 %fget285), !dbg !30
  %ret.ptr287 = inttoptr i64 %call286 to ptr, !dbg !30
  ret ptr %ret.ptr287, !dbg !30

match.next278:                                    ; preds = %match.next263
  %ctor.ptr289 = call ptr @Expr.Spread(), !dbg !30
  %ctag.ptr290 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr289, i32 0, i32 0, !dbg !30
  %ctag.i8291 = load i8, ptr %ctag.ptr290, align 1, !dbg !30
  %ctag292 = zext i8 %ctag.i8291 to i64, !dbg !30
  %match.cmp293 = icmp eq i64 %tag, %ctag292, !dbg !30
  br i1 %match.cmp293, label %match.arm288, label %match.next294, !dbg !30

match.arm288:                                     ; preds = %match.next278
  %subj.ptr2295 = inttoptr i64 %v.i64 to ptr, !dbg !30
  %pay.ptr296 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2295, i32 0, i32 1, !dbg !30
  %payload297 = load i64, ptr %pay.ptr296, align 8, !dbg !30
  %self298 = load i64, ptr %self, align 8, !dbg !30
  %xm.ptr299 = inttoptr i64 %payload297 to ptr, !dbg !30
  %fget300 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr299), !dbg !30
  %call301 = call i64 @Lowerer.error(i64 %self298, i64 %fget300, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !30
  %TYPE_I64302 = load i64, ptr @TYPE_I64, align 8, !dbg !31
  %xm.ptr303 = inttoptr i64 %payload297 to ptr, !dbg !31
  %fget304 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr303), !dbg !31
  %call305 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64302, i64 %fget304), !dbg !31
  %ret.ptr306 = inttoptr i64 %call305 to ptr, !dbg !31
  ret ptr %ret.ptr306, !dbg !31

match.next294:                                    ; preds = %match.next278
  %ctor.ptr308 = call ptr @Expr.BitSlice(), !dbg !31
  %ctag.ptr309 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr308, i32 0, i32 0, !dbg !31
  %ctag.i8310 = load i8, ptr %ctag.ptr309, align 1, !dbg !31
  %ctag311 = zext i8 %ctag.i8310 to i64, !dbg !31
  %match.cmp312 = icmp eq i64 %tag, %ctag311, !dbg !31
  br i1 %match.cmp312, label %match.arm307, label %match.end, !dbg !31

match.arm307:                                     ; preds = %match.next294
  %subj.ptr2313 = inttoptr i64 %v.i64 to ptr, !dbg !31
  %pay.ptr314 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2313, i32 0, i32 1, !dbg !31
  %payload315 = load i64, ptr %pay.ptr314, align 8, !dbg !31
  %self316 = load i64, ptr %self, align 8, !dbg !31
  %xm.ptr317 = inttoptr i64 %payload315 to ptr, !dbg !31
  %fget318 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr317), !dbg !31
  %a.ptr319 = inttoptr i64 %self316 to ptr, !dbg !31
  %a.ptr320 = inttoptr i64 %fget318 to ptr, !dbg !31
  %call321 = call ptr @Lowerer.lower_expr(ptr %a.ptr319, ptr %a.ptr320), !dbg !31
  %r.nat = ptrtoint ptr %call321 to i64, !dbg !31
  %self322 = load i64, ptr %self, align 8, !dbg !31
  %xm.ptr323 = inttoptr i64 %payload315 to ptr, !dbg !31
  %fget324 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr323), !dbg !31
  %a.ptr325 = inttoptr i64 %self322 to ptr, !dbg !31
  %a.ptr326 = inttoptr i64 %fget324 to ptr, !dbg !31
  %call327 = call ptr @Lowerer.lower_expr(ptr %a.ptr325, ptr %a.ptr326), !dbg !31
  %r.nat328 = ptrtoint ptr %call327 to i64, !dbg !31
  %self329 = load i64, ptr %self, align 8, !dbg !31
  %xm.ptr330 = inttoptr i64 %payload315 to ptr, !dbg !31
  %fget331 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr330), !dbg !31
  %a.ptr332 = inttoptr i64 %self329 to ptr, !dbg !31
  %a.ptr333 = inttoptr i64 %fget331 to ptr, !dbg !31
  %call334 = call ptr @Lowerer.lower_expr(ptr %a.ptr332, ptr %a.ptr333), !dbg !31
  %r.nat335 = ptrtoint ptr %call334 to i64, !dbg !31
  %TYPE_I64336 = load i64, ptr @TYPE_I64, align 8, !dbg !8
  %xm.ptr337 = inttoptr i64 %payload315 to ptr, !dbg !8
  %fget338 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr337), !dbg !8
  %call339 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64336, i64 %fget338), !dbg !8
  %ret.ptr340 = inttoptr i64 %call339 to ptr, !dbg !8
  ret ptr %ret.ptr340, !dbg !8
}

declare i64 @Expr.Ident()

define i64 @Lowerer.lower_ident(ptr %0, ptr %1) !dbg !32 {
entry:
  %self = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %self, align 8, !dbg !8
  %e = alloca ptr, align 8, !dbg !8
  store ptr %1, ptr %e, align 8, !dbg !8
  %id = alloca i64, align 8, !dbg !35
  %self1 = load i64, ptr %self, align 8, !dbg !35
  %e2 = load i64, ptr %e, align 8, !dbg !35
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !35
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !35
  %call = call i64 @Lowerer.resolve_name(i64 %self1, i64 %fget), !dbg !35
  store i64 %call, ptr %id, align 8, !dbg !35
    #dbg_declare(ptr %id, !34, !DIExpression(), !36)
  %id3 = load i64, ptr %id, align 8, !dbg !35
  %eq = icmp eq i64 %id3, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !37
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !37
  store i64 %call5, ptr %id, align 8, !dbg !37
  br label %merge, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !37
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %e6 = load i64, ptr %e, align 8, !dbg !38
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !38
  %fget8 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr7), !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 %fget8, ptr %field, align 8, !dbg !38
  %id9 = load i64, ptr %id, align 8, !dbg !38
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 %id9, ptr %field10, align 8, !dbg !38
  %e11 = load i64, ptr %e, align 8, !dbg !38
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !38
  %fget13 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr12), !dbg !38
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !38
  store i64 %fget13, ptr %field14, align 8, !dbg !38
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !38
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !38
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  %enum.ptr = call ptr @HirExpr.Ident(i64 %struct.i64), !dbg !38
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !38
  ret i64 %enum.i64, !dbg !38
}

declare i64 @Expr.IntLit()

define i64 @Lowerer.lower_int_lit(ptr %0, ptr %1) !dbg !39 {
entry:
  %self = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %self, align 8, !dbg !38
  %e = alloca ptr, align 8, !dbg !38
  store ptr %1, ptr %e, align 8, !dbg !38
  %e1 = load i64, ptr %e, align 8, !dbg !42
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !42
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !42
  %call = call i64 @parse_int_literal(i64 %fget), !dbg !42
  %val = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %val, align 8, !dbg !42
    #dbg_declare(ptr %val, !41, !DIExpression(), !43)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !44
  %e2 = load i64, ptr %e, align 8, !dbg !44
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !44
  %fget4 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !44
  %call5 = call i64 @hir_int_lit(i64 %call, i64 %TYPE_I64, i64 %fget4), !dbg !44
  ret i64 %call5, !dbg !44
}

declare i64 @Expr.FloatLit()

define i64 @Lowerer.lower_float_lit(ptr %0, ptr %1) !dbg !45 {
entry:
  %self = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %self, align 8, !dbg !44
  %e = alloca ptr, align 8, !dbg !44
  store ptr %1, ptr %e, align 8, !dbg !44
  %e1 = load i64, ptr %e, align 8, !dbg !48
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !48
  %fget = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr), !dbg !48
  %call = call i64 @parse_float_literal(i64 %fget), !dbg !48
  %val = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %val, align 8, !dbg !48
    #dbg_declare(ptr %val, !47, !DIExpression(), !49)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !50
  %e2 = load i64, ptr %e, align 8, !dbg !50
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !50
  %fget4 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !50
  %call5 = call i64 @hir_float_lit(i64 %call, i64 %TYPE_F64, i64 %fget4), !dbg !50
  ret i64 %call5, !dbg !50
}

declare i64 @Expr.StringLit()

define i64 @Lowerer.lower_string_lit(ptr %0, ptr %1) !dbg !51 {
entry:
  %self = alloca ptr, align 8, !dbg !50
  store ptr %0, ptr %self, align 8, !dbg !50
  %e = alloca ptr, align 8, !dbg !50
  store ptr %1, ptr %e, align 8, !dbg !50
  %e1 = load i64, ptr %e, align 8, !dbg !52
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !52
  %fget = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr), !dbg !52
  %e2 = load i64, ptr %e, align 8, !dbg !52
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !52
  %fget4 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !52
  %call = call i64 @hir_string_lit(i64 %fget, i64 %fget4), !dbg !52
  ret i64 %call, !dbg !52
}

declare i64 @Expr.BoolLit()

define i64 @Lowerer.lower_bool_lit(ptr %0, ptr %1) !dbg !53 {
entry:
  %self = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %self, align 8, !dbg !52
  %e = alloca ptr, align 8, !dbg !52
  store ptr %1, ptr %e, align 8, !dbg !52
  %e1 = load i64, ptr %e, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !54
  %fget = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr), !dbg !54
  %e2 = load i64, ptr %e, align 8, !dbg !54
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !54
  %fget4 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !54
  %call = call i64 @hir_bool_lit(i64 %fget, i64 %fget4), !dbg !54
  ret i64 %call, !dbg !54
}

declare i64 @Expr.Binary()

define i64 @Lowerer.lower_binary(ptr %0, ptr %1) !dbg !55 {
entry:
  %self = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %self, align 8, !dbg !54
  %e = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %e, align 8, !dbg !54
  %self1 = load i64, ptr %self, align 8, !dbg !60
  %e2 = load i64, ptr %e, align 8, !dbg !60
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !60
  %fget = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr), !dbg !60
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !60
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !60
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !60
  %r.nat = ptrtoint ptr %call to i64, !dbg !60
  %left = alloca i64, align 8, !dbg !60
  store i64 %r.nat, ptr %left, align 8, !dbg !60
    #dbg_declare(ptr %left, !57, !DIExpression(), !61)
  %self4 = load i64, ptr %self, align 8, !dbg !62
  %e5 = load i64, ptr %e, align 8, !dbg !62
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !62
  %fget7 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr6), !dbg !62
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !62
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !62
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !62
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !62
  %right = alloca i64, align 8, !dbg !62
  store i64 %r.nat11, ptr %right, align 8, !dbg !62
    #dbg_declare(ptr %right, !58, !DIExpression(), !63)
  %call12 = call i64 @hir_expr_type(i64 %r.nat), !dbg !64
  %typ = alloca i64, align 8, !dbg !64
  store i64 %call12, ptr %typ, align 8, !dbg !64
    #dbg_declare(ptr %typ, !59, !DIExpression(), !65)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %r.nat, ptr %field, align 8, !dbg !66
  %e13 = load i64, ptr %e, align 8, !dbg !66
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !66
  %fget15 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr14), !dbg !66
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 %fget15, ptr %field16, align 8, !dbg !66
  %e17 = load i64, ptr %e, align 8, !dbg !66
  %xm.ptr18 = inttoptr i64 %e17 to ptr, !dbg !66
  %fget19 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr18), !dbg !66
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 %fget19, ptr %field20, align 8, !dbg !66
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !66
  store i64 %r.nat11, ptr %field21, align 8, !dbg !66
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !66
  store i64 %call12, ptr %field22, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !66
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !66
  ret i64 %enum.i64, !dbg !66
}

declare i64 @Expr.Unary()

define i64 @Lowerer.lower_unary(ptr %0, ptr %1) !dbg !67 {
entry:
  %self = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %self, align 8, !dbg !66
  %e = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %e, align 8, !dbg !66
  %self1 = load i64, ptr %self, align 8, !dbg !71
  %e2 = load i64, ptr %e, align 8, !dbg !71
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !71
  %fget = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr), !dbg !71
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !71
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !71
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !71
  %r.nat = ptrtoint ptr %call to i64, !dbg !71
  %operand = alloca i64, align 8, !dbg !71
  store i64 %r.nat, ptr %operand, align 8, !dbg !71
    #dbg_declare(ptr %operand, !69, !DIExpression(), !72)
  %call4 = call i64 @hir_expr_type(i64 %r.nat), !dbg !73
  %typ = alloca i64, align 8, !dbg !73
  store i64 %call4, ptr %typ, align 8, !dbg !73
    #dbg_declare(ptr %typ, !70, !DIExpression(), !74)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %e5 = load i64, ptr %e, align 8, !dbg !75
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !75
  %fget7 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr6), !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 %fget7, ptr %field, align 8, !dbg !75
  %e8 = load i64, ptr %e, align 8, !dbg !75
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !75
  %fget10 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr9), !dbg !75
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 %fget10, ptr %field11, align 8, !dbg !75
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !75
  store i64 %r.nat, ptr %field12, align 8, !dbg !75
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !75
  store i64 %call4, ptr %field13, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  %enum.ptr = call ptr @HirExpr.Unary(i64 %struct.i64), !dbg !75
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !75
  ret i64 %enum.i64, !dbg !75
}

declare i64 @Expr.Call()

define i64 @Lowerer.lower_call(ptr %0, ptr %1) !dbg !76 {
entry:
  %self = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %self, align 8, !dbg !75
  %e = alloca ptr, align 8, !dbg !75
  store ptr %1, ptr %e, align 8, !dbg !75
  %self1 = load i64, ptr %self, align 8, !dbg !80
  %e2 = load i64, ptr %e, align 8, !dbg !80
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !80
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !80
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !80
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !80
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !80
  %r.nat = ptrtoint ptr %call to i64, !dbg !80
  %func = alloca i64, align 8, !dbg !80
  store i64 %r.nat, ptr %func, align 8, !dbg !80
    #dbg_declare(ptr %func, !78, !DIExpression(), !81)
  %args = alloca i64, align 8, !dbg !82
  %call4 = call i64 @List.new(), !dbg !82
  store i64 %call4, ptr %args, align 8, !dbg !82
    #dbg_declare(ptr %args, !79, !DIExpression(), !83)
  %e5 = load i64, ptr %e, align 8, !dbg !84
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !84
  %fget7 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr6), !dbg !84
  %len = call i64 @List.len(i64 %fget7), !dbg !84
  %__iter_i = alloca i64, align 8, !dbg !84
  %a = alloca i64, align 8, !dbg !84
  store i64 0, ptr %__iter_i, align 8, !dbg !84
  br label %iter.cond, !dbg !84

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !84
  %cmp = icmp slt i64 %i, %len, !dbg !84
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !84

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !84
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !84
  store i64 %elem, ptr %a, align 8, !dbg !84
  %args8 = load i64, ptr %args, align 8, !dbg !84
  %self9 = load i64, ptr %self, align 8, !dbg !84
  %a10 = load i64, ptr %a, align 8, !dbg !84
  %a.ptr11 = inttoptr i64 %self9 to ptr, !dbg !84
  %a.ptr12 = inttoptr i64 %a10 to ptr, !dbg !84
  %call13 = call ptr @Lowerer.lower_expr(ptr %a.ptr11, ptr %a.ptr12), !dbg !84
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !84
  %call15 = call i64 @List.push(i64 %args8, i64 %r.nat14), !dbg !84
  br label %iter.inc, !dbg !84

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !84
  %i.next = add i64 %i.inc, 1, !dbg !84
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !84
  br label %iter.cond, !dbg !84

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %r.nat, ptr %field, align 8, !dbg !85
  %e16 = load i64, ptr %e, align 8, !dbg !85
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !85
  %fget18 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr17), !dbg !85
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 %fget18, ptr %field19, align 8, !dbg !85
  %args20 = load i64, ptr %args, align 8, !dbg !85
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 %args20, ptr %field21, align 8, !dbg !85
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !85
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !85
  store i64 %TYPE_VOID, ptr %field22, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  %enum.ptr = call ptr @HirExpr.Call(i64 %struct.i64), !dbg !85
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !85
  ret i64 %enum.i64, !dbg !85
}

declare i64 @Expr.Field()

define i64 @Lowerer.lower_field(ptr %0, ptr %1) !dbg !86 {
entry:
  %self = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %self, align 8, !dbg !85
  %e = alloca ptr, align 8, !dbg !85
  store ptr %1, ptr %e, align 8, !dbg !85
  %self1 = load i64, ptr %self, align 8, !dbg !89
  %e2 = load i64, ptr %e, align 8, !dbg !89
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !89
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !89
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !89
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !89
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !89
  %r.nat = ptrtoint ptr %call to i64, !dbg !89
  %obj = alloca i64, align 8, !dbg !89
  store i64 %r.nat, ptr %obj, align 8, !dbg !89
    #dbg_declare(ptr %obj, !88, !DIExpression(), !90)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !91
  store i64 %r.nat, ptr %field, align 8, !dbg !91
  %e4 = load i64, ptr %e, align 8, !dbg !91
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !91
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !91
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !91
  store i64 %fget6, ptr %field7, align 8, !dbg !91
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !91
  store i64 0, ptr %field8, align 8, !dbg !91
  %e9 = load i64, ptr %e, align 8, !dbg !91
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !91
  %fget11 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr10), !dbg !91
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !91
  store i64 %fget11, ptr %field12, align 8, !dbg !91
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !91
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !91
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !91
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !91
  %enum.ptr = call ptr @HirExpr.FieldAccess(i64 %struct.i64), !dbg !91
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !91
  ret i64 %enum.i64, !dbg !91
}

declare i64 @Expr.Index()

define i64 @Lowerer.lower_index(ptr %0, ptr %1) !dbg !92 {
entry:
  %self = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %self, align 8, !dbg !91
  %e = alloca ptr, align 8, !dbg !91
  store ptr %1, ptr %e, align 8, !dbg !91
  %self1 = load i64, ptr %self, align 8, !dbg !96
  %e2 = load i64, ptr %e, align 8, !dbg !96
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !96
  %fget = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr), !dbg !96
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !96
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !96
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !96
  %r.nat = ptrtoint ptr %call to i64, !dbg !96
  %obj = alloca i64, align 8, !dbg !96
  store i64 %r.nat, ptr %obj, align 8, !dbg !96
    #dbg_declare(ptr %obj, !94, !DIExpression(), !97)
  %self4 = load i64, ptr %self, align 8, !dbg !98
  %e5 = load i64, ptr %e, align 8, !dbg !98
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !98
  %fget7 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr6), !dbg !98
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !98
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !98
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !98
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !98
  %idx = alloca i64, align 8, !dbg !98
  store i64 %r.nat11, ptr %idx, align 8, !dbg !98
    #dbg_declare(ptr %idx, !95, !DIExpression(), !99)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !100
  store i64 %r.nat, ptr %field, align 8, !dbg !100
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !100
  store i64 %r.nat11, ptr %field12, align 8, !dbg !100
  %e13 = load i64, ptr %e, align 8, !dbg !100
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !100
  %fget15 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr14), !dbg !100
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !100
  store i64 %fget15, ptr %field16, align 8, !dbg !100
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !100
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !100
  store i64 %TYPE_VOID, ptr %field17, align 8, !dbg !100
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !100
  %enum.ptr = call ptr @HirExpr.Index(i64 %struct.i64), !dbg !100
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !100
  ret i64 %enum.i64, !dbg !100
}

declare i64 @Expr.Propagate()

define i64 @Lowerer.lower_propagate(ptr %0, ptr %1) !dbg !101 {
entry:
  %self = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %self, align 8, !dbg !117
  %e = alloca ptr, align 8, !dbg !117
  store ptr %1, ptr %e, align 8, !dbg !117
  %self1 = load i64, ptr %self, align 8, !dbg !126
  %e2 = load i64, ptr %e, align 8, !dbg !126
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !126
  %fget = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr), !dbg !126
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !126
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !126
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !126
  %r.nat = ptrtoint ptr %call to i64, !dbg !126
  %inner = alloca i64, align 8, !dbg !126
  store i64 %r.nat, ptr %inner, align 8, !dbg !126
    #dbg_declare(ptr %inner, !103, !DIExpression(), !127)
  %self4 = load i64, ptr %self, align 8, !dbg !128
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !128
  %ok_id = alloca i64, align 8, !dbg !128
  store i64 %call5, ptr %ok_id, align 8, !dbg !128
    #dbg_declare(ptr %ok_id, !104, !DIExpression(), !129)
  %self6 = load i64, ptr %self, align 8, !dbg !130
  %call7 = call i64 @Lowerer.next_binding_id(i64 %self6), !dbg !130
  %err_id = alloca i64, align 8, !dbg !130
  store i64 %call7, ptr %err_id, align 8, !dbg !130
    #dbg_declare(ptr %err_id, !105, !DIExpression(), !131)
  %ok_inner = alloca i64, align 8, !dbg !132
  %call8 = call i64 @List.new(), !dbg !132
  store i64 %call8, ptr %ok_inner, align 8, !dbg !132
    #dbg_declare(ptr %ok_inner, !106, !DIExpression(), !133)
  %ok_inner9 = load i64, ptr %ok_inner, align 8, !dbg !132
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !132
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !132
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !132
  store i64 %call5, ptr %field10, align 8, !dbg !132
  %e11 = load i64, ptr %e, align 8, !dbg !132
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !132
  %fget13 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr12), !dbg !132
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !132
  store i64 %fget13, ptr %field14, align 8, !dbg !132
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !132
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !132
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !132
  %call15 = call i64 @List.push(i64 %ok_inner9, i64 %enum.i64), !dbg !132
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !134
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !134
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !134
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !134
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !134
  %e19 = load i64, ptr %e, align 8, !dbg !134
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !134
  %fget21 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr20), !dbg !134
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !134
  store i64 %fget21, ptr %field22, align 8, !dbg !134
  %ok_inner23 = load i64, ptr %ok_inner, align 8, !dbg !134
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !134
  store i64 %ok_inner23, ptr %field24, align 8, !dbg !134
  %struct.i6425 = ptrtoint ptr %struct16 to i64, !dbg !134
  %enum.ptr26 = call ptr @HirPattern.Variant(i64 %struct.i6425), !dbg !134
  %enum.i6427 = ptrtoint ptr %enum.ptr26 to i64, !dbg !134
  %ok_pat = alloca i64, align 8, !dbg !134
  store i64 %enum.i6427, ptr %ok_pat, align 8, !dbg !134
    #dbg_declare(ptr %ok_pat, !107, !DIExpression(), !135)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !136
  %e28 = load i64, ptr %e, align 8, !dbg !136
  %xm.ptr29 = inttoptr i64 %e28 to ptr, !dbg !136
  %fget30 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr29), !dbg !136
  %call31 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_VOID, i64 %fget30), !dbg !136
  %ok_body = alloca i64, align 8, !dbg !136
  store i64 %call31, ptr %ok_body, align 8, !dbg !136
    #dbg_declare(ptr %ok_body, !108, !DIExpression(), !137)
  %err_inner = alloca i64, align 8, !dbg !138
  %call32 = call i64 @List.new(), !dbg !138
  store i64 %call32, ptr %err_inner, align 8, !dbg !138
    #dbg_declare(ptr %err_inner, !109, !DIExpression(), !139)
  %err_inner33 = load i64, ptr %err_inner, align 8, !dbg !138
  %struct34 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !138
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 0, !dbg !138
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field35, align 8, !dbg !138
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 1, !dbg !138
  store i64 %call7, ptr %field36, align 8, !dbg !138
  %e37 = load i64, ptr %e, align 8, !dbg !138
  %xm.ptr38 = inttoptr i64 %e37 to ptr, !dbg !138
  %fget39 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr38), !dbg !138
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 2, !dbg !138
  store i64 %fget39, ptr %field40, align 8, !dbg !138
  %struct.i6441 = ptrtoint ptr %struct34 to i64, !dbg !138
  %enum.ptr42 = call ptr @HirPattern.Ident(i64 %struct.i6441), !dbg !138
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !138
  %call44 = call i64 @List.push(i64 %err_inner33, i64 %enum.i6443), !dbg !138
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !140
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !140
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field46, align 8, !dbg !140
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !140
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field47, align 8, !dbg !140
  %e48 = load i64, ptr %e, align 8, !dbg !140
  %xm.ptr49 = inttoptr i64 %e48 to ptr, !dbg !140
  %fget50 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr49), !dbg !140
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !140
  store i64 %fget50, ptr %field51, align 8, !dbg !140
  %err_inner52 = load i64, ptr %err_inner, align 8, !dbg !140
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 3, !dbg !140
  store i64 %err_inner52, ptr %field53, align 8, !dbg !140
  %struct.i6454 = ptrtoint ptr %struct45 to i64, !dbg !140
  %enum.ptr55 = call ptr @HirPattern.Variant(i64 %struct.i6454), !dbg !140
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !140
  %err_pat = alloca i64, align 8, !dbg !140
  store i64 %enum.i6456, ptr %err_pat, align 8, !dbg !140
    #dbg_declare(ptr %err_pat, !110, !DIExpression(), !141)
  %TYPE_VOID57 = load i64, ptr @TYPE_VOID, align 8, !dbg !142
  %e58 = load i64, ptr %e, align 8, !dbg !142
  %xm.ptr59 = inttoptr i64 %e58 to ptr, !dbg !142
  %fget60 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr59), !dbg !142
  %call61 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call7, i64 %TYPE_VOID57, i64 %fget60), !dbg !142
  %err_ref = alloca i64, align 8, !dbg !142
  store i64 %call61, ptr %err_ref, align 8, !dbg !142
    #dbg_declare(ptr %err_ref, !111, !DIExpression(), !143)
  %err_args = alloca i64, align 8, !dbg !144
  %call62 = call i64 @List.new(), !dbg !144
  store i64 %call62, ptr %err_args, align 8, !dbg !144
    #dbg_declare(ptr %err_args, !112, !DIExpression(), !145)
  %err_args63 = load i64, ptr %err_args, align 8, !dbg !144
  %call64 = call i64 @List.push(i64 %err_args63, i64 %call61), !dbg !144
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %TYPE_VOID66 = load i64, ptr @TYPE_VOID, align 8, !dbg !146
  %e67 = load i64, ptr %e, align 8, !dbg !146
  %xm.ptr68 = inttoptr i64 %e67 to ptr, !dbg !146
  %fget69 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr68), !dbg !146
  %call70 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 0, i64 %TYPE_VOID66, i64 %fget69), !dbg !146
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !146
  store i64 %call70, ptr %field71, align 8, !dbg !146
  %e72 = load i64, ptr %e, align 8, !dbg !146
  %xm.ptr73 = inttoptr i64 %e72 to ptr, !dbg !146
  %fget74 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr73), !dbg !146
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !146
  store i64 %fget74, ptr %field75, align 8, !dbg !146
  %err_args76 = load i64, ptr %err_args, align 8, !dbg !146
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !146
  store i64 %err_args76, ptr %field77, align 8, !dbg !146
  %TYPE_VOID78 = load i64, ptr @TYPE_VOID, align 8, !dbg !146
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !146
  store i64 %TYPE_VOID78, ptr %field79, align 8, !dbg !146
  %struct.i6480 = ptrtoint ptr %struct65 to i64, !dbg !146
  %enum.ptr81 = call ptr @HirExpr.Call(i64 %struct.i6480), !dbg !146
  %enum.i6482 = ptrtoint ptr %enum.ptr81 to i64, !dbg !146
  %err_wrap = alloca i64, align 8, !dbg !146
  store i64 %enum.i6482, ptr %err_wrap, align 8, !dbg !146
    #dbg_declare(ptr %err_wrap, !113, !DIExpression(), !147)
  %err_stmts = alloca i64, align 8, !dbg !148
  %call83 = call i64 @List.new(), !dbg !148
  store i64 %call83, ptr %err_stmts, align 8, !dbg !148
    #dbg_declare(ptr %err_stmts, !114, !DIExpression(), !149)
  %err_stmts84 = load i64, ptr %err_stmts, align 8, !dbg !148
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !148
  %e86 = load i64, ptr %e, align 8, !dbg !148
  %xm.ptr87 = inttoptr i64 %e86 to ptr, !dbg !148
  %fget88 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr87), !dbg !148
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !148
  store i64 %fget88, ptr %field89, align 8, !dbg !148
  %tag = call i64 @Option.Some(), !dbg !148
  %shl = shl i64 %enum.i6482, 8, !dbg !148
  %enum = or i64 %shl, %tag, !dbg !148
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !148
  store i64 %enum, ptr %field90, align 8, !dbg !148
  %struct.i6491 = ptrtoint ptr %struct85 to i64, !dbg !148
  %enum.ptr92 = call ptr @HirStmt.Return(i64 %struct.i6491), !dbg !148
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !148
  %call94 = call i64 @List.push(i64 %err_stmts84, i64 %enum.i6493), !dbg !148
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !150
  %e96 = load i64, ptr %e, align 8, !dbg !150
  %xm.ptr97 = inttoptr i64 %e96 to ptr, !dbg !150
  %fget98 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr97), !dbg !150
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !150
  store i64 %fget98, ptr %field99, align 8, !dbg !150
  %err_stmts100 = load i64, ptr %err_stmts, align 8, !dbg !150
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !150
  store i64 %err_stmts100, ptr %field101, align 8, !dbg !150
  %etag = call i64 @Option.None(), !dbg !150
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !150
  store i64 %etag, ptr %field102, align 8, !dbg !150
  %TYPE_VOID103 = load i64, ptr @TYPE_VOID, align 8, !dbg !150
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 3, !dbg !150
  store i64 %TYPE_VOID103, ptr %field104, align 8, !dbg !150
  %struct.i64105 = ptrtoint ptr %struct95 to i64, !dbg !150
  %enum.ptr106 = call ptr @HirExpr.Block(i64 %struct.i64105), !dbg !150
  %enum.i64107 = ptrtoint ptr %enum.ptr106 to i64, !dbg !150
  %err_body = alloca i64, align 8, !dbg !150
  store i64 %enum.i64107, ptr %err_body, align 8, !dbg !150
    #dbg_declare(ptr %err_body, !115, !DIExpression(), !151)
  %arms = alloca i64, align 8, !dbg !152
  %call108 = call i64 @List.new(), !dbg !152
  store i64 %call108, ptr %arms, align 8, !dbg !152
    #dbg_declare(ptr %arms, !116, !DIExpression(), !153)
  %arms109 = load i64, ptr %arms, align 8, !dbg !152
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !152
  store i64 %enum.i6427, ptr %field111, align 8, !dbg !152
  %e112 = load i64, ptr %e, align 8, !dbg !152
  %xm.ptr113 = inttoptr i64 %e112 to ptr, !dbg !152
  %fget114 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr113), !dbg !152
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !152
  store i64 %fget114, ptr %field115, align 8, !dbg !152
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !152
  store i64 %call31, ptr %field116, align 8, !dbg !152
  %struct.i64117 = ptrtoint ptr %struct110 to i64, !dbg !152
  %call118 = call i64 @List.push(i64 %arms109, i64 %struct.i64117), !dbg !152
  %arms119 = load i64, ptr %arms, align 8, !dbg !152
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !152
  store i64 %enum.i6456, ptr %field121, align 8, !dbg !152
  %e122 = load i64, ptr %e, align 8, !dbg !152
  %xm.ptr123 = inttoptr i64 %e122 to ptr, !dbg !152
  %fget124 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr123), !dbg !152
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !152
  store i64 %fget124, ptr %field125, align 8, !dbg !152
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !152
  store i64 %enum.i64107, ptr %field126, align 8, !dbg !152
  %struct.i64127 = ptrtoint ptr %struct120 to i64, !dbg !152
  %call128 = call i64 @List.push(i64 %arms119, i64 %struct.i64127), !dbg !152
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %e130 = load i64, ptr %e, align 8, !dbg !154
  %xm.ptr131 = inttoptr i64 %e130 to ptr, !dbg !154
  %fget132 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr131), !dbg !154
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !154
  store i64 %fget132, ptr %field133, align 8, !dbg !154
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !154
  store i64 %r.nat, ptr %field134, align 8, !dbg !154
  %arms135 = load i64, ptr %arms, align 8, !dbg !154
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 2, !dbg !154
  store i64 %arms135, ptr %field136, align 8, !dbg !154
  %TYPE_VOID137 = load i64, ptr @TYPE_VOID, align 8, !dbg !154
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 3, !dbg !154
  store i64 %TYPE_VOID137, ptr %field138, align 8, !dbg !154
  %struct.i64139 = ptrtoint ptr %struct129 to i64, !dbg !154
  %enum.ptr140 = call ptr @HirExpr.Match(i64 %struct.i64139), !dbg !154
  %enum.i64141 = ptrtoint ptr %enum.ptr140 to i64, !dbg !154
  ret i64 %enum.i64141, !dbg !154
}

declare i64 @Expr.Fallback()

define i64 @Lowerer.lower_fallback(ptr %0, ptr %1) !dbg !155 {
entry:
  %self = alloca ptr, align 8, !dbg !154
  store ptr %0, ptr %self, align 8, !dbg !154
  %e = alloca ptr, align 8, !dbg !154
  store ptr %1, ptr %e, align 8, !dbg !154
  %self1 = load i64, ptr %self, align 8, !dbg !159
  %e2 = load i64, ptr %e, align 8, !dbg !159
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !159
  %fget = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr), !dbg !159
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !159
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !159
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !159
  %r.nat = ptrtoint ptr %call to i64, !dbg !159
  %inner = alloca i64, align 8, !dbg !159
  store i64 %r.nat, ptr %inner, align 8, !dbg !159
    #dbg_declare(ptr %inner, !157, !DIExpression(), !160)
  %self4 = load i64, ptr %self, align 8, !dbg !161
  %e5 = load i64, ptr %e, align 8, !dbg !161
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !161
  %fget7 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr6), !dbg !161
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !161
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !161
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !161
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !161
  %default_expr = alloca i64, align 8, !dbg !161
  store i64 %r.nat11, ptr %default_expr, align 8, !dbg !161
    #dbg_declare(ptr %default_expr, !158, !DIExpression(), !162)
  %e12 = load i64, ptr %e, align 8, !dbg !161
  %xm.ptr13 = inttoptr i64 %e12 to ptr, !dbg !161
  %fget14 = call i64 @FallbackExpr.__field_get_is_or(ptr %xm.ptr13), !dbg !161
  %cond = trunc i64 %fget14 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !163
  %e16 = load i64, ptr %e, align 8, !dbg !163
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !163
  %fget18 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr17), !dbg !163
  %a.ptr19 = inttoptr i64 %self15 to ptr, !dbg !163
  %a.ptr20 = inttoptr i64 %r.nat to ptr, !dbg !163
  %a.ptr21 = inttoptr i64 %r.nat11 to ptr, !dbg !163
  %a.ptr22 = inttoptr i64 %fget18 to ptr, !dbg !163
  %call23 = call i64 @Lowerer.build_option_match(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !163
  ret i64 %call23, !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  %self24 = load i64, ptr %self, align 8, !dbg !164
  %e25 = load i64, ptr %e, align 8, !dbg !164
  %xm.ptr26 = inttoptr i64 %e25 to ptr, !dbg !164
  %fget27 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr26), !dbg !164
  %a.ptr28 = inttoptr i64 %self24 to ptr, !dbg !164
  %a.ptr29 = inttoptr i64 %r.nat to ptr, !dbg !164
  %a.ptr30 = inttoptr i64 %r.nat11 to ptr, !dbg !164
  %a.ptr31 = inttoptr i64 %fget27 to ptr, !dbg !164
  %call32 = call i64 @Lowerer.build_result_fallback_match(ptr %a.ptr28, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !164
  ret i64 %call32, !dbg !164
}

declare i64 @Expr.StructLiteral()

define i64 @Lowerer.lower_struct_lit(ptr %0, ptr %1) !dbg !165 {
entry:
  %self = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %self, align 8, !dbg !100
  %e = alloca ptr, align 8, !dbg !100
  store ptr %1, ptr %e, align 8, !dbg !100
  %fields = alloca i64, align 8, !dbg !172
  %call = call i64 @List.new(), !dbg !172
  store i64 %call, ptr %fields, align 8, !dbg !172
    #dbg_declare(ptr %fields, !167, !DIExpression(), !173)
  %e1 = load i64, ptr %e, align 8, !dbg !174
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !174
  %fget = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr), !dbg !174
  %len = call i64 @List.len(i64 %fget), !dbg !174
  %__iter_i = alloca i64, align 8, !dbg !174
  %fi = alloca i64, align 8, !dbg !174
  store i64 0, ptr %__iter_i, align 8, !dbg !174
  br label %iter.cond, !dbg !174

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !174
  %cmp = icmp slt i64 %i, %len, !dbg !174
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !174

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !174
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !174
  store i64 %elem, ptr %fi, align 8, !dbg !174
  %fi2 = load i64, ptr %fi, align 8, !dbg !175
  %call3 = call i64 @FieldInit.__field_get_value(i64 %fi2), !dbg !175
  %fi_val = alloca i64, align 8, !dbg !175
  store i64 %call3, ptr %fi_val, align 8, !dbg !175
    #dbg_declare(ptr %fi_val, !168, !DIExpression(), !176)
  %self4 = load i64, ptr %self, align 8, !dbg !177
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !177
  %a.ptr5 = inttoptr i64 %call3 to ptr, !dbg !177
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !177
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !177
  %val = alloca i64, align 8, !dbg !177
  store i64 %r.nat, ptr %val, align 8, !dbg !177
    #dbg_declare(ptr %val, !169, !DIExpression(), !178)
  %fi7 = load i64, ptr %fi, align 8, !dbg !179
  %call8 = call i64 @FieldInit.__field_get_name(i64 %fi7), !dbg !179
  %fi_name = alloca i64, align 8, !dbg !179
  store i64 %call8, ptr %fi_name, align 8, !dbg !179
    #dbg_declare(ptr %fi_name, !170, !DIExpression(), !180)
  %fi9 = load i64, ptr %fi, align 8, !dbg !181
  %call10 = call i64 @FieldInit.__field_get_pos(i64 %fi9), !dbg !181
  %fi_pos = alloca i64, align 8, !dbg !181
  store i64 %call10, ptr %fi_pos, align 8, !dbg !181
    #dbg_declare(ptr %fi_pos, !171, !DIExpression(), !182)
  %fields11 = load i64, ptr %fields, align 8, !dbg !181
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !181
  store i64 %call8, ptr %field, align 8, !dbg !181
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !181
  store i64 %call10, ptr %field12, align 8, !dbg !181
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !181
  store i64 %r.nat, ptr %field13, align 8, !dbg !181
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !181
  %call14 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !181
  br label %iter.inc, !dbg !181

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !181
  %i.next = add i64 %i.inc, 1, !dbg !181
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !181
  br label %iter.cond, !dbg !181

iter.end:                                         ; preds = %iter.cond
  %e15 = load i64, ptr %e, align 8, !dbg !181
  %xm.ptr16 = inttoptr i64 %e15 to ptr, !dbg !181
  %fget17 = call i64 @StructLitExpr.__field_get_spread(ptr %xm.ptr16), !dbg !181
  %match.res = alloca i64, align 8, !dbg !181
  store i64 0, ptr %match.res, align 8, !dbg !181
  %tag = and i64 %fget17, 255, !dbg !181
  %tag.val = call i64 @Option.Some(), !dbg !181
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !181
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !181

match.end:                                        ; preds = %match.arm23, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !181
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %e27 = load i64, ptr %e, align 8, !dbg !183
  %xm.ptr28 = inttoptr i64 %e27 to ptr, !dbg !183
  %fget29 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr28), !dbg !183
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !183
  store i64 %fget29, ptr %field30, align 8, !dbg !183
  %e31 = load i64, ptr %e, align 8, !dbg !183
  %xm.ptr32 = inttoptr i64 %e31 to ptr, !dbg !183
  %fget33 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr32), !dbg !183
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !183
  store i64 %fget33, ptr %field34, align 8, !dbg !183
  %fields35 = load i64, ptr %fields, align 8, !dbg !183
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !183
  store i64 %fields35, ptr %field36, align 8, !dbg !183
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !183
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !183
  store i64 %TYPE_VOID, ptr %field37, align 8, !dbg !183
  %struct.i6438 = ptrtoint ptr %struct26 to i64, !dbg !183
  %enum.ptr = call ptr @HirExpr.StructLit(i64 %struct.i6438), !dbg !183
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !183
  ret i64 %enum.i64, !dbg !183

match.arm:                                        ; preds = %iter.end
  %payload = ashr i64 %fget17, 8, !dbg !181
  %self18 = load i64, ptr %self, align 8, !dbg !181
  %e19 = load i64, ptr %e, align 8, !dbg !181
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !181
  %fget21 = call i64 @StructLitExpr.__field_get_lb_pos(ptr %xm.ptr20), !dbg !181
  %call22 = call i64 @Lowerer.error(i64 %self18, i64 %fget21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !181
  store i64 %call22, ptr %match.res, align 8, !dbg !181
  br label %match.end, !dbg !181

match.next:                                       ; preds = %iter.end
  %tag.val24 = call i64 @Option.None(), !dbg !181
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !181
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !181

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !181
}

declare i64 @Expr.ArrayLiteral()

define i64 @Lowerer.lower_array_lit(ptr %0, ptr %1) !dbg !184 {
entry:
  %self = alloca ptr, align 8, !dbg !183
  store ptr %0, ptr %self, align 8, !dbg !183
  %e = alloca ptr, align 8, !dbg !183
  store ptr %1, ptr %e, align 8, !dbg !183
  %elems = alloca i64, align 8, !dbg !187
  %call = call i64 @List.new(), !dbg !187
  store i64 %call, ptr %elems, align 8, !dbg !187
    #dbg_declare(ptr %elems, !186, !DIExpression(), !188)
  %e1 = load i64, ptr %e, align 8, !dbg !189
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !189
  %fget = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr), !dbg !189
  %len = call i64 @List.len(i64 %fget), !dbg !189
  %__iter_i = alloca i64, align 8, !dbg !189
  %el = alloca i64, align 8, !dbg !189
  store i64 0, ptr %__iter_i, align 8, !dbg !189
  br label %iter.cond, !dbg !189

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !189
  %cmp = icmp slt i64 %i, %len, !dbg !189
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !189

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !189
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !189
  store i64 %elem, ptr %el, align 8, !dbg !189
  %elems2 = load i64, ptr %elems, align 8, !dbg !189
  %self3 = load i64, ptr %self, align 8, !dbg !189
  %el4 = load i64, ptr %el, align 8, !dbg !189
  %a.ptr = inttoptr i64 %self3 to ptr, !dbg !189
  %a.ptr5 = inttoptr i64 %el4 to ptr, !dbg !189
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !189
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !189
  %call7 = call i64 @List.push(i64 %elems2, i64 %r.nat), !dbg !189
  br label %iter.inc, !dbg !189

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !189
  %i.next = add i64 %i.inc, 1, !dbg !189
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !189
  br label %iter.cond, !dbg !189

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !190
  %e8 = load i64, ptr %e, align 8, !dbg !190
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !190
  %fget10 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr9), !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !190
  store i64 %fget10, ptr %field, align 8, !dbg !190
  %elems11 = load i64, ptr %elems, align 8, !dbg !190
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !190
  store i64 %elems11, ptr %field12, align 8, !dbg !190
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !190
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !190
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !190
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !190
  %enum.ptr = call ptr @HirExpr.ArrayLit(i64 %struct.i64), !dbg !190
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !190
  ret i64 %enum.i64, !dbg !190
}

declare i64 @Expr.If()

define i64 @Lowerer.lower_if(ptr %0, ptr %1) !dbg !191 {
entry:
  %self = alloca ptr, align 8, !dbg !190
  store ptr %0, ptr %self, align 8, !dbg !190
  %e = alloca ptr, align 8, !dbg !190
  store ptr %1, ptr %e, align 8, !dbg !190
  %self1 = load i64, ptr %self, align 8, !dbg !197
  %e2 = load i64, ptr %e, align 8, !dbg !197
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !197
  %fget = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr), !dbg !197
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !197
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !197
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !197
  %r.nat = ptrtoint ptr %call to i64, !dbg !197
  %cond = alloca i64, align 8, !dbg !197
  store i64 %r.nat, ptr %cond, align 8, !dbg !197
    #dbg_declare(ptr %cond, !193, !DIExpression(), !198)
  %self4 = load i64, ptr %self, align 8, !dbg !199
  %e5 = load i64, ptr %e, align 8, !dbg !199
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !199
  %fget7 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr6), !dbg !199
  %call8 = call i64 @Lowerer.lower_block(i64 %self4, i64 %fget7), !dbg !199
  %then_blk = alloca i64, align 8, !dbg !199
  store i64 %call8, ptr %then_blk, align 8, !dbg !199
    #dbg_declare(ptr %then_blk, !194, !DIExpression(), !200)
  %else_br = alloca i64, align 8, !dbg !201
  %etag = call i64 @Option.None(), !dbg !201
  store i64 %etag, ptr %else_br, align 8, !dbg !201
    #dbg_declare(ptr %else_br, !195, !DIExpression(), !202)
  %e9 = load i64, ptr %e, align 8, !dbg !201
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !201
  %fget11 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr10), !dbg !201
  %match.res = alloca i64, align 8, !dbg !201
  store i64 0, ptr %match.res, align 8, !dbg !201
  %tag = and i64 %fget11, 255, !dbg !201
  %tag.val = call i64 @Option.Some(), !dbg !201
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !201
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !201

match.end:                                        ; preds = %match.arm18, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !204
  %e21 = load i64, ptr %e, align 8, !dbg !204
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !204
  %fget23 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr22), !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !204
  store i64 %fget23, ptr %field, align 8, !dbg !204
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !204
  store i64 %r.nat, ptr %field24, align 8, !dbg !204
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !204
  store i64 %call8, ptr %field25, align 8, !dbg !204
  %else_br26 = load i64, ptr %else_br, align 8, !dbg !204
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !204
  store i64 %else_br26, ptr %field27, align 8, !dbg !204
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !204
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !204
  store i64 %TYPE_VOID, ptr %field28, align 8, !dbg !204
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !204
  %enum.ptr = call ptr @HirExpr.If(i64 %struct.i64), !dbg !204
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !204
  ret i64 %enum.i64, !dbg !204

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget11, 8, !dbg !201
  %self12 = load i64, ptr %self, align 8, !dbg !205
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !205
  %a.ptr14 = inttoptr i64 %payload to ptr, !dbg !205
  %call15 = call ptr @Lowerer.lower_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !205
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !205
  %lowered = alloca i64, align 8, !dbg !205
  store i64 %r.nat16, ptr %lowered, align 8, !dbg !205
    #dbg_declare(ptr %lowered, !196, !DIExpression(), !206)
  %tag17 = call i64 @Option.Some(), !dbg !203
  %shl = shl i64 %r.nat16, 8, !dbg !203
  %enum = or i64 %shl, %tag17, !dbg !203
  store i64 %enum, ptr %else_br, align 8, !dbg !203
  store i64 %enum, ptr %match.res, align 8, !dbg !203
  br label %match.end, !dbg !203

match.next:                                       ; preds = %entry
  %tag.val19 = call i64 @Option.None(), !dbg !203
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !203
  br i1 %match.cmp20, label %match.arm18, label %match.end, !dbg !203

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !203
}

declare i64 @Expr.Match()

define i64 @Lowerer.lower_match(ptr %0, ptr %1) !dbg !207 {
entry:
  %self = alloca ptr, align 8, !dbg !204
  store ptr %0, ptr %self, align 8, !dbg !204
  %e = alloca ptr, align 8, !dbg !204
  store ptr %1, ptr %e, align 8, !dbg !204
  %self1 = load i64, ptr %self, align 8, !dbg !217
  %e2 = load i64, ptr %e, align 8, !dbg !217
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !217
  %fget = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr), !dbg !217
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !217
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !217
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !217
  %r.nat = ptrtoint ptr %call to i64, !dbg !217
  %subject = alloca i64, align 8, !dbg !217
  store i64 %r.nat, ptr %subject, align 8, !dbg !217
    #dbg_declare(ptr %subject, !209, !DIExpression(), !218)
  %arms = alloca i64, align 8, !dbg !219
  %call4 = call i64 @List.new(), !dbg !219
  store i64 %call4, ptr %arms, align 8, !dbg !219
    #dbg_declare(ptr %arms, !210, !DIExpression(), !220)
  %e5 = load i64, ptr %e, align 8, !dbg !221
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !221
  %fget7 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr6), !dbg !221
  %len = call i64 @List.len(i64 %fget7), !dbg !221
  %__iter_i = alloca i64, align 8, !dbg !221
  %arm = alloca i64, align 8, !dbg !221
  store i64 0, ptr %__iter_i, align 8, !dbg !221
  br label %iter.cond, !dbg !221

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !221
  %cmp = icmp slt i64 %i, %len, !dbg !221
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !221

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !221
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !221
  store i64 %elem, ptr %arm, align 8, !dbg !221
  %self8 = load i64, ptr %self, align 8, !dbg !222
  %call9 = call i64 @Lowerer.save_scope(i64 %self8), !dbg !222
  %arm_depth = alloca i64, align 8, !dbg !222
  store i64 %call9, ptr %arm_depth, align 8, !dbg !222
    #dbg_declare(ptr %arm_depth, !211, !DIExpression(), !223)
  %arm10 = load i64, ptr %arm, align 8, !dbg !224
  %call11 = call i64 @MatchArm.__field_get_pattern(i64 %arm10), !dbg !224
  %arm_pat = alloca i64, align 8, !dbg !224
  store i64 %call11, ptr %arm_pat, align 8, !dbg !224
    #dbg_declare(ptr %arm_pat, !212, !DIExpression(), !225)
  %self12 = load i64, ptr %self, align 8, !dbg !226
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !226
  %a.ptr14 = inttoptr i64 %call11 to ptr, !dbg !226
  %call15 = call i64 @Lowerer.lower_pattern(ptr %a.ptr13, ptr %a.ptr14), !dbg !226
  %pat = alloca i64, align 8, !dbg !226
  store i64 %call15, ptr %pat, align 8, !dbg !226
    #dbg_declare(ptr %pat, !213, !DIExpression(), !227)
  %arm16 = load i64, ptr %arm, align 8, !dbg !228
  %call17 = call i64 @MatchArm.__field_get_body(i64 %arm16), !dbg !228
  %arm_body = alloca i64, align 8, !dbg !228
  store i64 %call17, ptr %arm_body, align 8, !dbg !228
    #dbg_declare(ptr %arm_body, !214, !DIExpression(), !229)
  %self18 = load i64, ptr %self, align 8, !dbg !230
  %a.ptr19 = inttoptr i64 %self18 to ptr, !dbg !230
  %a.ptr20 = inttoptr i64 %call17 to ptr, !dbg !230
  %call21 = call ptr @Lowerer.lower_expr(ptr %a.ptr19, ptr %a.ptr20), !dbg !230
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !230
  %body = alloca i64, align 8, !dbg !230
  store i64 %r.nat22, ptr %body, align 8, !dbg !230
    #dbg_declare(ptr %body, !215, !DIExpression(), !231)
  %arm23 = load i64, ptr %arm, align 8, !dbg !232
  %call24 = call i64 @MatchArm.__field_get_arrow_pos(i64 %arm23), !dbg !232
  %arm_pos = alloca i64, align 8, !dbg !232
  store i64 %call24, ptr %arm_pos, align 8, !dbg !232
    #dbg_declare(ptr %arm_pos, !216, !DIExpression(), !233)
  %arms25 = load i64, ptr %arms, align 8, !dbg !232
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !232
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !232
  store i64 %call15, ptr %field, align 8, !dbg !232
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !232
  store i64 %call24, ptr %field26, align 8, !dbg !232
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !232
  store i64 %r.nat22, ptr %field27, align 8, !dbg !232
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !232
  %call28 = call i64 @List.push(i64 %arms25, i64 %struct.i64), !dbg !232
  %self29 = load i64, ptr %self, align 8, !dbg !232
  %call30 = call i64 @Lowerer.restore_scope(i64 %self29, i64 %call9), !dbg !232
  br label %iter.inc, !dbg !232

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !232
  %i.next = add i64 %i.inc, 1, !dbg !232
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !232
  br label %iter.cond, !dbg !232

iter.end:                                         ; preds = %iter.cond
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !234
  %e32 = load i64, ptr %e, align 8, !dbg !234
  %xm.ptr33 = inttoptr i64 %e32 to ptr, !dbg !234
  %fget34 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr33), !dbg !234
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !234
  store i64 %fget34, ptr %field35, align 8, !dbg !234
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !234
  store i64 %r.nat, ptr %field36, align 8, !dbg !234
  %arms37 = load i64, ptr %arms, align 8, !dbg !234
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !234
  store i64 %arms37, ptr %field38, align 8, !dbg !234
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !234
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !234
  store i64 %TYPE_VOID, ptr %field39, align 8, !dbg !234
  %struct.i6440 = ptrtoint ptr %struct31 to i64, !dbg !234
  %enum.ptr = call ptr @HirExpr.Match(i64 %struct.i6440), !dbg !234
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !234
  ret i64 %enum.i64, !dbg !234
}

declare i64 @Expr.Block()

declare i64 @Lowerer.lower_block(i64, i64)

declare i64 @HirExpr.Block(i64)

declare i64 @Expr.Range()

define i64 @Lowerer.lower_range(ptr %0, ptr %1) !dbg !235 {
entry:
  %self = alloca ptr, align 8, !dbg !239
  store ptr %0, ptr %self, align 8, !dbg !239
  %e = alloca ptr, align 8, !dbg !239
  store ptr %1, ptr %e, align 8, !dbg !239
  %self1 = load i64, ptr %self, align 8, !dbg !248
  %e2 = load i64, ptr %e, align 8, !dbg !248
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !248
  %fget = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr), !dbg !248
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !248
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !248
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !248
  %r.nat = ptrtoint ptr %call to i64, !dbg !248
  %start = alloca i64, align 8, !dbg !248
  store i64 %r.nat, ptr %start, align 8, !dbg !248
    #dbg_declare(ptr %start, !237, !DIExpression(), !249)
  %self4 = load i64, ptr %self, align 8, !dbg !250
  %e5 = load i64, ptr %e, align 8, !dbg !250
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !250
  %fget7 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr6), !dbg !250
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !250
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !250
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !250
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !250
  %end = alloca i64, align 8, !dbg !250
  store i64 %r.nat11, ptr %end, align 8, !dbg !250
    #dbg_declare(ptr %end, !238, !DIExpression(), !251)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !252
  store i64 %r.nat, ptr %field, align 8, !dbg !252
  %etag = call i64 @TokenKind.DotDot(), !dbg !252
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !252
  store i64 %etag, ptr %field12, align 8, !dbg !252
  %e13 = load i64, ptr %e, align 8, !dbg !252
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !252
  %fget15 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr14), !dbg !252
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !252
  store i64 %fget15, ptr %field16, align 8, !dbg !252
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !252
  store i64 %r.nat11, ptr %field17, align 8, !dbg !252
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !252
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !252
  store i64 %TYPE_VOID, ptr %field18, align 8, !dbg !252
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !252
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !252
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !252
  ret i64 %enum.i64, !dbg !252
}

declare i64 @Expr.Closure()

define i64 @Lowerer.lower_closure(ptr %0, ptr %1) !dbg !118 {
entry:
  %self = alloca ptr, align 8, !dbg !234
  store ptr %0, ptr %self, align 8, !dbg !234
  %e = alloca ptr, align 8, !dbg !234
  store ptr %1, ptr %e, align 8, !dbg !234
  %self1 = load i64, ptr %self, align 8, !dbg !253
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !253
  %scope_depth = alloca i64, align 8, !dbg !253
  store i64 %call, ptr %scope_depth, align 8, !dbg !253
    #dbg_declare(ptr %scope_depth, !120, !DIExpression(), !254)
  %params = alloca i64, align 8, !dbg !255
  %call2 = call i64 @List.new(), !dbg !255
  store i64 %call2, ptr %params, align 8, !dbg !255
    #dbg_declare(ptr %params, !121, !DIExpression(), !256)
  %e3 = load i64, ptr %e, align 8, !dbg !257
  %xm.ptr = inttoptr i64 %e3 to ptr, !dbg !257
  %fget = call i64 @ClosureExpr.__field_get_params(ptr %xm.ptr), !dbg !257
  %len = call i64 @List.len(i64 %fget), !dbg !257
  %__iter_i = alloca i64, align 8, !dbg !257
  %p = alloca i64, align 8, !dbg !257
  store i64 0, ptr %__iter_i, align 8, !dbg !257
  br label %iter.cond, !dbg !257

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !257
  %cmp = icmp slt i64 %i, %len, !dbg !257
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !257

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !257
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !257
  store i64 %elem, ptr %p, align 8, !dbg !257
  %self4 = load i64, ptr %self, align 8, !dbg !258
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !258
  %pid = alloca i64, align 8, !dbg !258
  store i64 %call5, ptr %pid, align 8, !dbg !258
    #dbg_declare(ptr %pid, !122, !DIExpression(), !259)
  %p6 = load i64, ptr %p, align 8, !dbg !260
  %call7 = call i64 @ClosureParam.__field_get_name(i64 %p6), !dbg !260
  %pname = alloca i64, align 8, !dbg !260
  store i64 %call7, ptr %pname, align 8, !dbg !260
    #dbg_declare(ptr %pname, !123, !DIExpression(), !261)
  %p8 = load i64, ptr %p, align 8, !dbg !262
  %call9 = call i64 @ClosureParam.__field_get_pos(i64 %p8), !dbg !262
  %ppos = alloca i64, align 8, !dbg !262
  store i64 %call9, ptr %ppos, align 8, !dbg !262
    #dbg_declare(ptr %ppos, !124, !DIExpression(), !263)
  %self10 = load i64, ptr %self, align 8, !dbg !262
  %call11 = call i64 @Lowerer.register_binding(i64 %self10, i64 %call7, i64 %call5), !dbg !262
  %params12 = load i64, ptr %params, align 8, !dbg !262
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !262
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !262
  store i64 %call7, ptr %field, align 8, !dbg !262
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !262
  store i64 %call5, ptr %field13, align 8, !dbg !262
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !262
  store i64 %call9, ptr %field14, align 8, !dbg !262
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !262
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !262
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !262
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !262
  %call16 = call i64 @List.push(i64 %params12, i64 %struct.i64), !dbg !262
  br label %iter.inc, !dbg !262

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !262
  %i.next = add i64 %i.inc, 1, !dbg !262
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !262
  br label %iter.cond, !dbg !262

iter.end:                                         ; preds = %iter.cond
  %self17 = load i64, ptr %self, align 8, !dbg !264
  %e18 = load i64, ptr %e, align 8, !dbg !264
  %xm.ptr19 = inttoptr i64 %e18 to ptr, !dbg !264
  %fget20 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr19), !dbg !264
  %a.ptr = inttoptr i64 %self17 to ptr, !dbg !264
  %a.ptr21 = inttoptr i64 %fget20 to ptr, !dbg !264
  %call22 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr21), !dbg !264
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !264
  %body = alloca i64, align 8, !dbg !264
  store i64 %r.nat, ptr %body, align 8, !dbg !264
    #dbg_declare(ptr %body, !125, !DIExpression(), !265)
  %self23 = load i64, ptr %self, align 8, !dbg !264
  %call24 = call i64 @Lowerer.restore_scope(i64 %self23, i64 %call), !dbg !264
  %struct25 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %e26 = load i64, ptr %e, align 8, !dbg !117
  %xm.ptr27 = inttoptr i64 %e26 to ptr, !dbg !117
  %fget28 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr27), !dbg !117
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 0, !dbg !117
  store i64 %fget28, ptr %field29, align 8, !dbg !117
  %params30 = load i64, ptr %params, align 8, !dbg !117
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 1, !dbg !117
  store i64 %params30, ptr %field31, align 8, !dbg !117
  %TYPE_VOID32 = load i64, ptr @TYPE_VOID, align 8, !dbg !117
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 2, !dbg !117
  store i64 %TYPE_VOID32, ptr %field33, align 8, !dbg !117
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 3, !dbg !117
  store i64 %r.nat, ptr %field34, align 8, !dbg !117
  %call35 = call i64 @List.new(), !dbg !117
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 4, !dbg !117
  store i64 %call35, ptr %field36, align 8, !dbg !117
  %TYPE_VOID37 = load i64, ptr @TYPE_VOID, align 8, !dbg !117
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 5, !dbg !117
  store i64 %TYPE_VOID37, ptr %field38, align 8, !dbg !117
  %struct.i6439 = ptrtoint ptr %struct25 to i64, !dbg !117
  %enum.ptr = call ptr @HirExpr.Closure(i64 %struct.i6439), !dbg !117
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !117
  ret i64 %enum.i64, !dbg !117
}

declare i64 @Expr.Slice()

declare i64 @Lowerer.error(i64, i64, i64)

declare i64 @SliceExpr.__field_get_lb_pos(i64)

declare i64 @hir_int_lit(i64, i64, i64)

declare i64 @Expr.Spread()

declare i64 @SpreadExpr.__field_get_pos(i64)

declare i64 @Expr.BitSlice()

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare i64 @BitSliceExpr.__field_get_dot_pos(i64)

declare i64 @Lowerer.resolve_name(i64, i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @Lowerer.next_binding_id(i64)

declare i64 @HirExpr.Ident(i64)

declare noalias ptr @malloc(i32)

declare i64 @IdentExpr.__field_get_pos(i64)

declare i64 @parse_int_literal(i64)

declare i64 @IntLitExpr.__field_get_value(i64)

declare i64 @IntLitExpr.__field_get_pos(i64)

declare i64 @parse_float_literal(i64)

declare i64 @FloatLitExpr.__field_get_value(i64)

declare i64 @hir_float_lit(i64, i64, i64)

declare i64 @FloatLitExpr.__field_get_pos(i64)

declare i64 @hir_string_lit(i64, i64)

declare i64 @StringLitExpr.__field_get_value(i64)

declare i64 @StringLitExpr.__field_get_pos(i64)

declare i64 @hir_bool_lit(i64, i64)

declare i64 @BoolLitExpr.__field_get_value(i64)

declare i64 @BoolLitExpr.__field_get_pos(i64)

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @hir_expr_type(i64)

declare i64 @HirExpr.Binary(i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @BinaryExpr.__field_get_op_pos(i64)

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @HirExpr.Unary(i64)

declare i64 @UnaryExpr.__field_get_op(i64)

declare i64 @UnaryExpr.__field_get_op_pos(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @List.new()

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @HirExpr.Call(i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @HirExpr.FieldAccess(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_dot_pos(i64)

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare i64 @HirExpr.Index(i64)

declare i64 @IndexExpr.__field_get_lb_pos(i64)

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @FieldInit.__field_get_name(i64)

declare i64 @FieldInit.__field_get_pos(i64)

declare i64 @StructLitExpr.__field_get_spread(i64)

declare i64 @Option.Some()

declare i64 @StructLitExpr.__field_get_lb_pos(i64)

declare i64 @Option.None()

declare i64 @HirExpr.StructLit(i64)

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare i64 @StructLitExpr.__field_get_type_pos(i64)

declare i64 @ArrayLitExpr.__field_get_elems(i64)

declare i64 @HirExpr.ArrayLit(i64)

declare i64 @ArrayLitExpr.__field_get_lb_pos(i64)

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare i64 @HirExpr.If(i64)

declare i64 @IfExpr.__field_get_pos(i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @Lowerer.save_scope(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

define i64 @Lowerer.lower_pattern(ptr %0, ptr %1) !dbg !266 {
entry:
  %self = alloca ptr, align 8, !dbg !252
  store ptr %0, ptr %self, align 8, !dbg !252
  %e = alloca ptr, align 8, !dbg !252
  store ptr %1, ptr %e, align 8, !dbg !252
  %e1 = load ptr, ptr %e, align 8, !dbg !252
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !252
  %match.res = alloca i64, align 8, !dbg !252
  store i64 0, ptr %match.res, align 8, !dbg !252
  %is.null = icmp eq i64 %v.i64, 0, !dbg !252
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !252

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !252
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !252
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !252
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !252
  br label %tag.done, !dbg !252

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !252
  br label %tag.done, !dbg !252

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !252
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !252
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !252
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !252
  %ctag = zext i8 %ctag.i8 to i64, !dbg !252
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !252
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !252

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !280
  ret i64 %match.val, !dbg !280

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !252
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !252
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !252
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !252
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !252
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !252
  %cond = trunc i64 %streq to i1, !dbg !252
  br i1 %cond, label %then, label %else, !dbg !252

match.next:                                       ; preds = %tag.done
  %ctor.ptr21 = call ptr @Expr.IntLit(), !dbg !281
  %ctag.ptr22 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !281
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !281
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !281
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !281
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !281

then:                                             ; preds = %match.arm
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !282
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !282
  %fget3 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr2), !dbg !282
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !282
  store i64 %fget3, ptr %field, align 8, !dbg !282
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !282
  %enum.ptr = call ptr @HirPattern.Wildcard(i64 %struct.i64), !dbg !282
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !282
  ret i64 %enum.i64, !dbg !282

else:                                             ; preds = %match.arm
  br label %merge, !dbg !282

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !283
  %call = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !283
  %id = alloca i64, align 8, !dbg !283
  store i64 %call, ptr %id, align 8, !dbg !283
    #dbg_declare(ptr %id, !268, !DIExpression(), !284)
  %self5 = load i64, ptr %self, align 8, !dbg !283
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !283
  %fget7 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr6), !dbg !283
  %call8 = call i64 @Lowerer.register_binding(i64 %self5, i64 %fget7, i64 %call), !dbg !283
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !281
  %xm.ptr10 = inttoptr i64 %payload to ptr, !dbg !281
  %fget11 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr10), !dbg !281
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !281
  store i64 %fget11, ptr %field12, align 8, !dbg !281
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !281
  store i64 %call, ptr %field13, align 8, !dbg !281
  %xm.ptr14 = inttoptr i64 %payload to ptr, !dbg !281
  %fget15 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr14), !dbg !281
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 2, !dbg !281
  store i64 %fget15, ptr %field16, align 8, !dbg !281
  %struct.i6417 = ptrtoint ptr %struct9 to i64, !dbg !281
  %enum.ptr18 = call ptr @HirPattern.Ident(i64 %struct.i6417), !dbg !281
  %enum.i6419 = ptrtoint ptr %enum.ptr18 to i64, !dbg !281
  ret i64 %enum.i6419, !dbg !281

match.arm20:                                      ; preds = %match.next
  %subj.ptr227 = inttoptr i64 %v.i64 to ptr, !dbg !281
  %pay.ptr28 = getelementptr inbounds nuw %Expr, ptr %subj.ptr227, i32 0, i32 1, !dbg !281
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !281
  %xm.ptr30 = inttoptr i64 %payload29 to ptr, !dbg !285
  %fget31 = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr30), !dbg !285
  %call32 = call i64 @parse_int_literal(i64 %fget31), !dbg !285
  %val = alloca i64, align 8, !dbg !285
  store i64 %call32, ptr %val, align 8, !dbg !285
    #dbg_declare(ptr %val, !269, !DIExpression(), !286)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !287
  %xm.ptr33 = inttoptr i64 %payload29 to ptr, !dbg !287
  %fget34 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr33), !dbg !287
  %call35 = call i64 @hir_int_lit(i64 %call32, i64 %TYPE_I64, i64 %fget34), !dbg !287
  %lit = alloca i64, align 8, !dbg !287
  store i64 %call35, ptr %lit, align 8, !dbg !287
    #dbg_declare(ptr %lit, !270, !DIExpression(), !288)
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !289
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !289
  store i64 %call35, ptr %field37, align 8, !dbg !289
  %xm.ptr38 = inttoptr i64 %payload29 to ptr, !dbg !289
  %fget39 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr38), !dbg !289
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !289
  store i64 %fget39, ptr %field40, align 8, !dbg !289
  %struct.i6441 = ptrtoint ptr %struct36 to i64, !dbg !289
  %enum.ptr42 = call ptr @HirPattern.Literal(i64 %struct.i6441), !dbg !289
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !289
  ret i64 %enum.i6443, !dbg !289

match.next26:                                     ; preds = %match.next
  %ctor.ptr45 = call ptr @Expr.FloatLit(), !dbg !289
  %ctag.ptr46 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr45, i32 0, i32 0, !dbg !289
  %ctag.i847 = load i8, ptr %ctag.ptr46, align 1, !dbg !289
  %ctag48 = zext i8 %ctag.i847 to i64, !dbg !289
  %match.cmp49 = icmp eq i64 %tag, %ctag48, !dbg !289
  br i1 %match.cmp49, label %match.arm44, label %match.next50, !dbg !289

match.arm44:                                      ; preds = %match.next26
  %subj.ptr251 = inttoptr i64 %v.i64 to ptr, !dbg !289
  %pay.ptr52 = getelementptr inbounds nuw %Expr, ptr %subj.ptr251, i32 0, i32 1, !dbg !289
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !289
  %xm.ptr54 = inttoptr i64 %payload53 to ptr, !dbg !290
  %fget55 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr54), !dbg !290
  %call56 = call i64 @parse_float_literal(i64 %fget55), !dbg !290
  %val57 = alloca i64, align 8, !dbg !290
  store i64 %call56, ptr %val57, align 8, !dbg !290
    #dbg_declare(ptr %val57, !271, !DIExpression(), !291)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !292
  %xm.ptr58 = inttoptr i64 %payload53 to ptr, !dbg !292
  %fget59 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr58), !dbg !292
  %call60 = call i64 @hir_float_lit(i64 %call56, i64 %TYPE_F64, i64 %fget59), !dbg !292
  %lit61 = alloca i64, align 8, !dbg !292
  store i64 %call60, ptr %lit61, align 8, !dbg !292
    #dbg_declare(ptr %lit61, !272, !DIExpression(), !293)
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !294
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !294
  store i64 %call60, ptr %field63, align 8, !dbg !294
  %xm.ptr64 = inttoptr i64 %payload53 to ptr, !dbg !294
  %fget65 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr64), !dbg !294
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !294
  store i64 %fget65, ptr %field66, align 8, !dbg !294
  %struct.i6467 = ptrtoint ptr %struct62 to i64, !dbg !294
  %enum.ptr68 = call ptr @HirPattern.Literal(i64 %struct.i6467), !dbg !294
  %enum.i6469 = ptrtoint ptr %enum.ptr68 to i64, !dbg !294
  ret i64 %enum.i6469, !dbg !294

match.next50:                                     ; preds = %match.next26
  %ctor.ptr71 = call ptr @Expr.StringLit(), !dbg !294
  %ctag.ptr72 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !294
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !294
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !294
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !294
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !294

match.arm70:                                      ; preds = %match.next50
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !294
  %pay.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr277, i32 0, i32 1, !dbg !294
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !294
  %xm.ptr80 = inttoptr i64 %payload79 to ptr, !dbg !295
  %fget81 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr80), !dbg !295
  %xm.ptr82 = inttoptr i64 %payload79 to ptr, !dbg !295
  %fget83 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr82), !dbg !295
  %call84 = call i64 @hir_string_lit(i64 %fget81, i64 %fget83), !dbg !295
  %lit85 = alloca i64, align 8, !dbg !295
  store i64 %call84, ptr %lit85, align 8, !dbg !295
    #dbg_declare(ptr %lit85, !273, !DIExpression(), !296)
  %struct86 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !297
  %field87 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 0, !dbg !297
  store i64 %call84, ptr %field87, align 8, !dbg !297
  %xm.ptr88 = inttoptr i64 %payload79 to ptr, !dbg !297
  %fget89 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr88), !dbg !297
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 1, !dbg !297
  store i64 %fget89, ptr %field90, align 8, !dbg !297
  %struct.i6491 = ptrtoint ptr %struct86 to i64, !dbg !297
  %enum.ptr92 = call ptr @HirPattern.Literal(i64 %struct.i6491), !dbg !297
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !297
  ret i64 %enum.i6493, !dbg !297

match.next76:                                     ; preds = %match.next50
  %ctor.ptr95 = call ptr @Expr.BoolLit(), !dbg !297
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !297
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !297
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !297
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !297
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !297

match.arm94:                                      ; preds = %match.next76
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !297
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !297
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !297
  %xm.ptr104 = inttoptr i64 %payload103 to ptr, !dbg !298
  %fget105 = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr104), !dbg !298
  %xm.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !298
  %fget107 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr106), !dbg !298
  %call108 = call i64 @hir_bool_lit(i64 %fget105, i64 %fget107), !dbg !298
  %lit109 = alloca i64, align 8, !dbg !298
  store i64 %call108, ptr %lit109, align 8, !dbg !298
    #dbg_declare(ptr %lit109, !274, !DIExpression(), !299)
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !300
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !300
  store i64 %call108, ptr %field111, align 8, !dbg !300
  %xm.ptr112 = inttoptr i64 %payload103 to ptr, !dbg !300
  %fget113 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr112), !dbg !300
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !300
  store i64 %fget113, ptr %field114, align 8, !dbg !300
  %struct.i64115 = ptrtoint ptr %struct110 to i64, !dbg !300
  %enum.ptr116 = call ptr @HirPattern.Literal(i64 %struct.i64115), !dbg !300
  %enum.i64117 = ptrtoint ptr %enum.ptr116 to i64, !dbg !300
  ret i64 %enum.i64117, !dbg !300

match.next100:                                    ; preds = %match.next76
  %ctor.ptr119 = call ptr @Expr.Call(), !dbg !300
  %ctag.ptr120 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr119, i32 0, i32 0, !dbg !300
  %ctag.i8121 = load i8, ptr %ctag.ptr120, align 1, !dbg !300
  %ctag122 = zext i8 %ctag.i8121 to i64, !dbg !300
  %match.cmp123 = icmp eq i64 %tag, %ctag122, !dbg !300
  br i1 %match.cmp123, label %match.arm118, label %match.next124, !dbg !300

match.arm118:                                     ; preds = %match.next100
  %subj.ptr2125 = inttoptr i64 %v.i64 to ptr, !dbg !300
  %pay.ptr126 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2125, i32 0, i32 1, !dbg !300
  %payload127 = load i64, ptr %pay.ptr126, align 8, !dbg !300
  %self128 = load i64, ptr %self, align 8, !dbg !301
  %a.ptr = inttoptr i64 %self128 to ptr, !dbg !301
  %a.ptr129 = inttoptr i64 %payload127 to ptr, !dbg !301
  %call130 = call i64 @Lowerer.lower_variant_pattern(ptr %a.ptr, ptr %a.ptr129), !dbg !301
  ret i64 %call130, !dbg !301

match.next124:                                    ; preds = %match.next100
  %ctor.ptr132 = call ptr @Expr.Field(), !dbg !301
  %ctag.ptr133 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr132, i32 0, i32 0, !dbg !301
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !301
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !301
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !301
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !301

match.arm131:                                     ; preds = %match.next124
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !301
  %pay.ptr139 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2138, i32 0, i32 1, !dbg !301
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !301
  %self141 = load i64, ptr %self, align 8, !dbg !302
  %a.ptr142 = inttoptr i64 %self141 to ptr, !dbg !302
  %a.ptr143 = inttoptr i64 %payload140 to ptr, !dbg !302
  %call144 = call i64 @Lowerer.lower_field_pattern(ptr %a.ptr142, ptr %a.ptr143), !dbg !302
  ret i64 %call144, !dbg !302

match.next137:                                    ; preds = %match.next124
  %ctor.ptr146 = call ptr @Expr.Range(), !dbg !302
  %ctag.ptr147 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr146, i32 0, i32 0, !dbg !302
  %ctag.i8148 = load i8, ptr %ctag.ptr147, align 1, !dbg !302
  %ctag149 = zext i8 %ctag.i8148 to i64, !dbg !302
  %match.cmp150 = icmp eq i64 %tag, %ctag149, !dbg !302
  br i1 %match.cmp150, label %match.arm145, label %match.next151, !dbg !302

match.arm145:                                     ; preds = %match.next137
  %subj.ptr2152 = inttoptr i64 %v.i64 to ptr, !dbg !302
  %pay.ptr153 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2152, i32 0, i32 1, !dbg !302
  %payload154 = load i64, ptr %pay.ptr153, align 8, !dbg !302
  %self155 = load i64, ptr %self, align 8, !dbg !303
  %xm.ptr156 = inttoptr i64 %payload154 to ptr, !dbg !303
  %fget157 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr156), !dbg !303
  %a.ptr158 = inttoptr i64 %self155 to ptr, !dbg !303
  %a.ptr159 = inttoptr i64 %fget157 to ptr, !dbg !303
  %call160 = call ptr @Lowerer.lower_expr(ptr %a.ptr158, ptr %a.ptr159), !dbg !303
  %r.nat = ptrtoint ptr %call160 to i64, !dbg !303
  %start = alloca i64, align 8, !dbg !303
  store i64 %r.nat, ptr %start, align 8, !dbg !303
    #dbg_declare(ptr %start, !275, !DIExpression(), !304)
  %self161 = load i64, ptr %self, align 8, !dbg !305
  %xm.ptr162 = inttoptr i64 %payload154 to ptr, !dbg !305
  %fget163 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr162), !dbg !305
  %a.ptr164 = inttoptr i64 %self161 to ptr, !dbg !305
  %a.ptr165 = inttoptr i64 %fget163 to ptr, !dbg !305
  %call166 = call ptr @Lowerer.lower_expr(ptr %a.ptr164, ptr %a.ptr165), !dbg !305
  %r.nat167 = ptrtoint ptr %call166 to i64, !dbg !305
  %end = alloca i64, align 8, !dbg !305
  store i64 %r.nat167, ptr %end, align 8, !dbg !305
    #dbg_declare(ptr %end, !276, !DIExpression(), !306)
  %struct168 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !307
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 0, !dbg !307
  store i64 %r.nat, ptr %field169, align 8, !dbg !307
  %etag = call i64 @TokenKind.DotDot(), !dbg !307
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 1, !dbg !307
  store i64 %etag, ptr %field170, align 8, !dbg !307
  %xm.ptr171 = inttoptr i64 %payload154 to ptr, !dbg !307
  %fget172 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr171), !dbg !307
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 2, !dbg !307
  store i64 %fget172, ptr %field173, align 8, !dbg !307
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 3, !dbg !307
  store i64 %r.nat167, ptr %field174, align 8, !dbg !307
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !307
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 4, !dbg !307
  store i64 %TYPE_VOID, ptr %field175, align 8, !dbg !307
  %struct.i64176 = ptrtoint ptr %struct168 to i64, !dbg !307
  %enum.ptr177 = call ptr @HirExpr.Binary(i64 %struct.i64176), !dbg !307
  %enum.i64178 = ptrtoint ptr %enum.ptr177 to i64, !dbg !307
  %range_expr = alloca i64, align 8, !dbg !307
  store i64 %enum.i64178, ptr %range_expr, align 8, !dbg !307
    #dbg_declare(ptr %range_expr, !277, !DIExpression(), !308)
  %struct179 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !309
  %field180 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 0, !dbg !309
  store i64 %enum.i64178, ptr %field180, align 8, !dbg !309
  %xm.ptr181 = inttoptr i64 %payload154 to ptr, !dbg !309
  %fget182 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr181), !dbg !309
  %field183 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 1, !dbg !309
  store i64 %fget182, ptr %field183, align 8, !dbg !309
  %struct.i64184 = ptrtoint ptr %struct179 to i64, !dbg !309
  %enum.ptr185 = call ptr @HirPattern.Literal(i64 %struct.i64184), !dbg !309
  %enum.i64186 = ptrtoint ptr %enum.ptr185 to i64, !dbg !309
  ret i64 %enum.i64186, !dbg !309

match.next151:                                    ; preds = %match.next137
  br label %match.arm187, !dbg !309

match.arm187:                                     ; preds = %match.next151
  %self188 = load i64, ptr %self, align 8, !dbg !310
  %e189 = load ptr, ptr %e, align 8, !dbg !310
  %v.i64190 = ptrtoint ptr %e189 to i64, !dbg !310
  %a.ptr191 = inttoptr i64 %self188 to ptr, !dbg !310
  %a.ptr192 = inttoptr i64 %v.i64190 to ptr, !dbg !310
  %call193 = call ptr @Lowerer.lower_expr(ptr %a.ptr191, ptr %a.ptr192), !dbg !310
  %r.nat194 = ptrtoint ptr %call193 to i64, !dbg !310
  %expr = alloca i64, align 8, !dbg !310
  store i64 %r.nat194, ptr %expr, align 8, !dbg !310
    #dbg_declare(ptr %expr, !278, !DIExpression(), !311)
  %e195 = load ptr, ptr %e, align 8, !dbg !312
  %v.i64196 = ptrtoint ptr %e195 to i64, !dbg !312
  %a.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !312
  %call198 = call i64 @pattern_pos(ptr %a.ptr197), !dbg !312
  %pos = alloca i64, align 8, !dbg !312
  store i64 %call198, ptr %pos, align 8, !dbg !312
    #dbg_declare(ptr %pos, !279, !DIExpression(), !313)
  %struct199 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !280
  %field200 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 0, !dbg !280
  store i64 %r.nat194, ptr %field200, align 8, !dbg !280
  %field201 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 1, !dbg !280
  store i64 %call198, ptr %field201, align 8, !dbg !280
  %struct.i64202 = ptrtoint ptr %struct199 to i64, !dbg !280
  %enum.ptr203 = call ptr @HirPattern.Literal(i64 %struct.i64202), !dbg !280
  %enum.i64204 = ptrtoint ptr %enum.ptr203 to i64, !dbg !280
  ret i64 %enum.i64204, !dbg !280
}

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @MatchArm.__field_get_arrow_pos(i64)

declare i64 @Lowerer.restore_scope(i64, i64)

declare i64 @HirExpr.Match(i64)

declare i64 @MatchExpr.__field_get_pos(i64)

declare i64 @ClosureExpr.__field_get_params(i64)

declare i64 @ClosureParam.__field_get_name(i64)

declare i64 @ClosureParam.__field_get_pos(i64)

declare i64 @Lowerer.register_binding(i64, i64, i64)

declare i64 @ClosureExpr.__field_get_body(i64)

declare i64 @HirExpr.Closure(i64)

declare i64 @ClosureExpr.__field_get_pos(i64)

declare i64 @PropagateExpr.__field_get_x(i64)

declare i64 @HirPattern.Ident(i64)

declare i64 @PropagateExpr.__field_get_pos(i64)

declare i64 @HirPattern.Variant(i64)

declare i64 @hir_ident(i64, i64, i64, i64)

declare i64 @HirStmt.Return(i64)

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare i64 @FallbackExpr.__field_get_is_or(i64)

define i64 @Lowerer.build_option_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !314 {
entry:
  %self = alloca ptr, align 8, !dbg !164
  store ptr %0, ptr %self, align 8, !dbg !164
  %inner = alloca ptr, align 8, !dbg !164
  store i64 %1, ptr %inner, align 8, !dbg !164
  %default_expr = alloca ptr, align 8, !dbg !164
  store i64 %2, ptr %default_expr, align 8, !dbg !164
  %pos = alloca i64, align 8, !dbg !164
  store i64 %3, ptr %pos, align 8, !dbg !164
  %self1 = load i64, ptr %self, align 8, !dbg !322
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !322
  %val_id = alloca i64, align 8, !dbg !322
  store i64 %call, ptr %val_id, align 8, !dbg !322
    #dbg_declare(ptr %val_id, !316, !DIExpression(), !323)
  %some_inner = alloca i64, align 8, !dbg !324
  %call2 = call i64 @List.new(), !dbg !324
  store i64 %call2, ptr %some_inner, align 8, !dbg !324
    #dbg_declare(ptr %some_inner, !317, !DIExpression(), !325)
  %some_inner3 = load i64, ptr %some_inner, align 8, !dbg !324
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !324
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !324
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !324
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !324
  store i64 %call, ptr %field4, align 8, !dbg !324
  %pos5 = load i64, ptr %pos, align 8, !dbg !324
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !324
  store i64 %pos5, ptr %field6, align 8, !dbg !324
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !324
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !324
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !324
  %call7 = call i64 @List.push(i64 %some_inner3, i64 %enum.i64), !dbg !324
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !326
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !326
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !326
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !326
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !326
  %pos11 = load i64, ptr %pos, align 8, !dbg !326
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !326
  store i64 %pos11, ptr %field12, align 8, !dbg !326
  %some_inner13 = load i64, ptr %some_inner, align 8, !dbg !326
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !326
  store i64 %some_inner13, ptr %field14, align 8, !dbg !326
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !326
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !326
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !326
  %some_pat = alloca i64, align 8, !dbg !326
  store i64 %enum.i6417, ptr %some_pat, align 8, !dbg !326
    #dbg_declare(ptr %some_pat, !318, !DIExpression(), !327)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !328
  %pos18 = load i64, ptr %pos, align 8, !dbg !328
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !328
  %some_body = alloca i64, align 8, !dbg !328
  store i64 %call19, ptr %some_body, align 8, !dbg !328
    #dbg_declare(ptr %some_body, !319, !DIExpression(), !329)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !330
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !330
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !330
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !330
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !330
  %pos23 = load i64, ptr %pos, align 8, !dbg !330
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !330
  store i64 %pos23, ptr %field24, align 8, !dbg !330
  %call25 = call i64 @List.new(), !dbg !330
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !330
  store i64 %call25, ptr %field26, align 8, !dbg !330
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !330
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !330
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !330
  %none_pat = alloca i64, align 8, !dbg !330
  store i64 %enum.i6429, ptr %none_pat, align 8, !dbg !330
    #dbg_declare(ptr %none_pat, !320, !DIExpression(), !331)
  %arms = alloca i64, align 8, !dbg !332
  %call30 = call i64 @List.new(), !dbg !332
  store i64 %call30, ptr %arms, align 8, !dbg !332
    #dbg_declare(ptr %arms, !321, !DIExpression(), !333)
  %arms31 = load i64, ptr %arms, align 8, !dbg !332
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !332
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !332
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !332
  %pos34 = load i64, ptr %pos, align 8, !dbg !332
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !332
  store i64 %pos34, ptr %field35, align 8, !dbg !332
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !332
  store i64 %call19, ptr %field36, align 8, !dbg !332
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !332
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !332
  %arms39 = load i64, ptr %arms, align 8, !dbg !332
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !332
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !332
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !332
  %pos42 = load i64, ptr %pos, align 8, !dbg !332
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !332
  store i64 %pos42, ptr %field43, align 8, !dbg !332
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !332
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !332
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !332
  store i64 %v.i64, ptr %field45, align 8, !dbg !332
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !332
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !332
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !334
  %pos49 = load i64, ptr %pos, align 8, !dbg !334
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !334
  store i64 %pos49, ptr %field50, align 8, !dbg !334
  %inner51 = load ptr, ptr %inner, align 8, !dbg !334
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !334
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !334
  store i64 %v.i6452, ptr %field53, align 8, !dbg !334
  %arms54 = load i64, ptr %arms, align 8, !dbg !334
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !334
  store i64 %arms54, ptr %field55, align 8, !dbg !334
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !334
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !334
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !334
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !334
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !334
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !334
  ret i64 %enum.i6460, !dbg !334
}

declare i64 @FallbackExpr.__field_get_op_pos(i64)

define i64 @Lowerer.build_result_fallback_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !240 {
entry:
  %self = alloca ptr, align 8, !dbg !334
  store ptr %0, ptr %self, align 8, !dbg !334
  %inner = alloca ptr, align 8, !dbg !334
  store i64 %1, ptr %inner, align 8, !dbg !334
  %default_expr = alloca ptr, align 8, !dbg !334
  store i64 %2, ptr %default_expr, align 8, !dbg !334
  %pos = alloca i64, align 8, !dbg !334
  store i64 %3, ptr %pos, align 8, !dbg !334
  %self1 = load i64, ptr %self, align 8, !dbg !335
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !335
  %ok_id = alloca i64, align 8, !dbg !335
  store i64 %call, ptr %ok_id, align 8, !dbg !335
    #dbg_declare(ptr %ok_id, !242, !DIExpression(), !336)
  %ok_inner = alloca i64, align 8, !dbg !337
  %call2 = call i64 @List.new(), !dbg !337
  store i64 %call2, ptr %ok_inner, align 8, !dbg !337
    #dbg_declare(ptr %ok_inner, !243, !DIExpression(), !338)
  %ok_inner3 = load i64, ptr %ok_inner, align 8, !dbg !337
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !337
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !337
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !337
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !337
  store i64 %call, ptr %field4, align 8, !dbg !337
  %pos5 = load i64, ptr %pos, align 8, !dbg !337
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !337
  store i64 %pos5, ptr %field6, align 8, !dbg !337
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !337
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !337
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !337
  %call7 = call i64 @List.push(i64 %ok_inner3, i64 %enum.i64), !dbg !337
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !339
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !339
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !339
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !339
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !339
  %pos11 = load i64, ptr %pos, align 8, !dbg !339
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !339
  store i64 %pos11, ptr %field12, align 8, !dbg !339
  %ok_inner13 = load i64, ptr %ok_inner, align 8, !dbg !339
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !339
  store i64 %ok_inner13, ptr %field14, align 8, !dbg !339
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !339
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !339
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !339
  %ok_pat = alloca i64, align 8, !dbg !339
  store i64 %enum.i6417, ptr %ok_pat, align 8, !dbg !339
    #dbg_declare(ptr %ok_pat, !244, !DIExpression(), !340)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !341
  %pos18 = load i64, ptr %pos, align 8, !dbg !341
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !341
  %ok_body = alloca i64, align 8, !dbg !341
  store i64 %call19, ptr %ok_body, align 8, !dbg !341
    #dbg_declare(ptr %ok_body, !245, !DIExpression(), !342)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !343
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !343
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !343
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !343
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !343
  %pos23 = load i64, ptr %pos, align 8, !dbg !343
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !343
  store i64 %pos23, ptr %field24, align 8, !dbg !343
  %call25 = call i64 @List.new(), !dbg !343
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !343
  store i64 %call25, ptr %field26, align 8, !dbg !343
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !343
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !343
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !343
  %err_pat = alloca i64, align 8, !dbg !343
  store i64 %enum.i6429, ptr %err_pat, align 8, !dbg !343
    #dbg_declare(ptr %err_pat, !246, !DIExpression(), !344)
  %arms = alloca i64, align 8, !dbg !345
  %call30 = call i64 @List.new(), !dbg !345
  store i64 %call30, ptr %arms, align 8, !dbg !345
    #dbg_declare(ptr %arms, !247, !DIExpression(), !346)
  %arms31 = load i64, ptr %arms, align 8, !dbg !345
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !345
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !345
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !345
  %pos34 = load i64, ptr %pos, align 8, !dbg !345
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !345
  store i64 %pos34, ptr %field35, align 8, !dbg !345
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !345
  store i64 %call19, ptr %field36, align 8, !dbg !345
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !345
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !345
  %arms39 = load i64, ptr %arms, align 8, !dbg !345
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !345
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !345
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !345
  %pos42 = load i64, ptr %pos, align 8, !dbg !345
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !345
  store i64 %pos42, ptr %field43, align 8, !dbg !345
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !345
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !345
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !345
  store i64 %v.i64, ptr %field45, align 8, !dbg !345
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !345
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !345
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !239
  %pos49 = load i64, ptr %pos, align 8, !dbg !239
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !239
  store i64 %pos49, ptr %field50, align 8, !dbg !239
  %inner51 = load ptr, ptr %inner, align 8, !dbg !239
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !239
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !239
  store i64 %v.i6452, ptr %field53, align 8, !dbg !239
  %arms54 = load i64, ptr %arms, align 8, !dbg !239
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !239
  store i64 %arms54, ptr %field55, align 8, !dbg !239
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !239
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !239
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !239
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !239
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !239
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !239
  ret i64 %enum.i6460, !dbg !239
}

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @TokenKind.DotDot()

declare i64 @RangeExpr.__field_get_pos(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @HirPattern.Wildcard(i64)

declare i64 @HirPattern.Literal(i64)

define i64 @Lowerer.lower_variant_pattern(ptr %0, ptr %1) !dbg !347 {
entry:
  %self = alloca ptr, align 8, !dbg !280
  store ptr %0, ptr %self, align 8, !dbg !280
  %c = alloca ptr, align 8, !dbg !280
  store ptr %1, ptr %c, align 8, !dbg !280
  %enum_name = alloca ptr, align 8, !dbg !353
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !353
    #dbg_declare(ptr %enum_name, !349, !DIExpression(), !354)
  %variant_name = alloca ptr, align 8, !dbg !355
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !355
    #dbg_declare(ptr %variant_name, !350, !DIExpression(), !356)
  %pos = alloca i64, align 8, !dbg !357
  %c1 = load i64, ptr %c, align 8, !dbg !357
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !357
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !357
  store i64 %fget, ptr %pos, align 8, !dbg !357
    #dbg_declare(ptr %pos, !351, !DIExpression(), !358)
  %c2 = load i64, ptr %c, align 8, !dbg !357
  %xm.ptr3 = inttoptr i64 %c2 to ptr, !dbg !357
  %fget4 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr3), !dbg !357
  %match.res = alloca i64, align 8, !dbg !357
  store i64 0, ptr %match.res, align 8, !dbg !357
  %is.null = icmp eq i64 %fget4, 0, !dbg !357
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !357

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget4 to ptr, !dbg !357
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !357
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !357
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !357
  br label %tag.done, !dbg !357

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget4, 255, !dbg !357
  br label %tag.done, !dbg !357

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !357
  %ctor.ptr = call ptr @Expr.Field(), !dbg !357
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !357
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !357
  %ctag = zext i8 %ctag.i8 to i64, !dbg !357
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !357
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !357

match.end:                                        ; preds = %match.arm50, %match.arm36, %match.end22
  %match.val51 = load i64, ptr %match.res, align 8, !dbg !359
  %inner = alloca i64, align 8, !dbg !360
  %call = call i64 @List.new(), !dbg !360
  store i64 %call, ptr %inner, align 8, !dbg !360
    #dbg_declare(ptr %inner, !352, !DIExpression(), !361)
  %c52 = load i64, ptr %c, align 8, !dbg !362
  %xm.ptr53 = inttoptr i64 %c52 to ptr, !dbg !362
  %fget54 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr53), !dbg !362
  %len = call i64 @List.len(i64 %fget54), !dbg !362
  %__iter_i = alloca i64, align 8, !dbg !362
  %arg = alloca i64, align 8, !dbg !362
  store i64 0, ptr %__iter_i, align 8, !dbg !362
  br label %iter.cond, !dbg !362

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget4 to ptr, !dbg !357
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !357
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !357
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !363
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !363
  store i64 %fget6, ptr %variant_name, align 8, !dbg !363
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !364
  %fget8 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr7), !dbg !364
  store i64 %fget8, ptr %pos, align 8, !dbg !364
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !364
  %fget10 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr9), !dbg !364
  %match.res11 = alloca i64, align 8, !dbg !364
  store i64 0, ptr %match.res11, align 8, !dbg !364
  %is.null12 = icmp eq i64 %fget10, 0, !dbg !364
  br i1 %is.null12, label %tag.null14, label %tag.gep13, !dbg !364

match.next:                                       ; preds = %tag.done
  %ctor.ptr37 = call ptr @Expr.Ident(), !dbg !365
  %ctag.ptr38 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr37, i32 0, i32 0, !dbg !365
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !365
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !365
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !365
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !365

tag.gep13:                                        ; preds = %match.arm
  %subj.ptr16 = inttoptr i64 %fget10 to ptr, !dbg !364
  %tag.ptr17 = getelementptr inbounds nuw %Expr, ptr %subj.ptr16, i32 0, i32 0, !dbg !364
  %tag.i818 = load i8, ptr %tag.ptr17, align 1, !dbg !364
  %tag.ext19 = zext i8 %tag.i818 to i64, !dbg !364
  br label %tag.done15, !dbg !364

tag.null14:                                       ; preds = %match.arm
  %tag.mask20 = and i64 %fget10, 255, !dbg !364
  br label %tag.done15, !dbg !364

tag.done15:                                       ; preds = %tag.null14, %tag.gep13
  %tag21 = phi i64 [ %tag.ext19, %tag.gep13 ], [ %tag.mask20, %tag.null14 ], !dbg !364
  %ctor.ptr24 = call ptr @Expr.Ident(), !dbg !364
  %ctag.ptr25 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr24, i32 0, i32 0, !dbg !364
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !364
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !364
  %match.cmp28 = icmp eq i64 %tag21, %ctag27, !dbg !364
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !364

match.end22:                                      ; preds = %match.arm35, %match.arm23
  %match.val = load i64, ptr %match.res11, align 8, !dbg !365
  store i64 %match.val, ptr %match.res, align 8, !dbg !365
  br label %match.end, !dbg !365

match.arm23:                                      ; preds = %tag.done15
  %subj.ptr230 = inttoptr i64 %fget10 to ptr, !dbg !364
  %pay.ptr31 = getelementptr inbounds nuw %Expr, ptr %subj.ptr230, i32 0, i32 1, !dbg !364
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !364
  %xm.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !366
  %fget34 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr33), !dbg !366
  store i64 %fget34, ptr %enum_name, align 8, !dbg !366
  store i64 %fget34, ptr %match.res11, align 8, !dbg !366
  br label %match.end22, !dbg !366

match.next29:                                     ; preds = %tag.done15
  br label %match.arm35, !dbg !366

match.arm35:                                      ; preds = %match.next29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !365
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %match.res11, align 8, !dbg !365
  br label %match.end22, !dbg !365

match.arm36:                                      ; preds = %match.next
  %subj.ptr243 = inttoptr i64 %fget4 to ptr, !dbg !365
  %pay.ptr44 = getelementptr inbounds nuw %Expr, ptr %subj.ptr243, i32 0, i32 1, !dbg !365
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !365
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !367
  %fget47 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr46), !dbg !367
  store i64 %fget47, ptr %variant_name, align 8, !dbg !367
  %xm.ptr48 = inttoptr i64 %payload45 to ptr, !dbg !368
  %fget49 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr48), !dbg !368
  store i64 %fget49, ptr %pos, align 8, !dbg !368
  store i64 %fget49, ptr %match.res, align 8, !dbg !368
  br label %match.end, !dbg !368

match.next42:                                     ; preds = %match.next
  br label %match.arm50, !dbg !368

match.arm50:                                      ; preds = %match.next42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !369
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !359
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !359
  br label %match.end, !dbg !359

iter.cond:                                        ; preds = %iter.inc, %match.end
  %i = load i64, ptr %__iter_i, align 8, !dbg !362
  %cmp = icmp slt i64 %i, %len, !dbg !362
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !362

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !362
  %elem = call i64 @List.__index(i64 %fget54, i64 %i.cur), !dbg !362
  store i64 %elem, ptr %arg, align 8, !dbg !362
  %inner55 = load i64, ptr %inner, align 8, !dbg !362
  %self56 = load i64, ptr %self, align 8, !dbg !362
  %arg57 = load i64, ptr %arg, align 8, !dbg !362
  %a.ptr = inttoptr i64 %self56 to ptr, !dbg !362
  %a.ptr58 = inttoptr i64 %arg57 to ptr, !dbg !362
  %call59 = call ptr @Lowerer.lower_pattern(ptr %a.ptr, ptr %a.ptr58), !dbg !362
  %r.nat = ptrtoint ptr %call59 to i64, !dbg !362
  %call60 = call i64 @List.push(i64 %inner55, i64 %r.nat), !dbg !362
  br label %iter.inc, !dbg !362

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !362
  %i.next = add i64 %i.inc, 1, !dbg !362
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !362
  br label %iter.cond, !dbg !362

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !370
  %enum_name61 = load ptr, ptr %enum_name, align 8, !dbg !370
  %v.i64 = ptrtoint ptr %enum_name61 to i64, !dbg !370
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !370
  store i64 %v.i64, ptr %field, align 8, !dbg !370
  %variant_name62 = load ptr, ptr %variant_name, align 8, !dbg !370
  %v.i6463 = ptrtoint ptr %variant_name62 to i64, !dbg !370
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !370
  store i64 %v.i6463, ptr %field64, align 8, !dbg !370
  %pos65 = load i64, ptr %pos, align 8, !dbg !370
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !370
  store i64 %pos65, ptr %field66, align 8, !dbg !370
  %inner67 = load i64, ptr %inner, align 8, !dbg !370
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !370
  store i64 %inner67, ptr %field68, align 8, !dbg !370
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !370
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !370
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !370
  ret i64 %enum.i64, !dbg !370
}

define i64 @Lowerer.lower_field_pattern(ptr %0, ptr %1) !dbg !371 {
entry:
  %self = alloca ptr, align 8, !dbg !370
  store ptr %0, ptr %self, align 8, !dbg !370
  %f = alloca ptr, align 8, !dbg !370
  store ptr %1, ptr %f, align 8, !dbg !370
  %enum_name = alloca ptr, align 8, !dbg !374
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !374
    #dbg_declare(ptr %enum_name, !373, !DIExpression(), !375)
  %f1 = load i64, ptr %f, align 8, !dbg !374
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !374
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !374
  %match.res = alloca i64, align 8, !dbg !374
  store i64 0, ptr %match.res, align 8, !dbg !374
  %is.null = icmp eq i64 %fget, 0, !dbg !374
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !374

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !374
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !374
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !374
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !374
  br label %tag.done, !dbg !374

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !374
  br label %tag.done, !dbg !374

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !374
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !374
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !374
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !374
  %ctag = zext i8 %ctag.i8 to i64, !dbg !374
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !374
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !374

match.end:                                        ; preds = %match.arm4, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !376
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !377
  %enum_name5 = load ptr, ptr %enum_name, align 8, !dbg !377
  %v.i64 = ptrtoint ptr %enum_name5 to i64, !dbg !377
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !377
  store i64 %v.i64, ptr %field, align 8, !dbg !377
  %f6 = load i64, ptr %f, align 8, !dbg !377
  %xm.ptr7 = inttoptr i64 %f6 to ptr, !dbg !377
  %fget8 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr7), !dbg !377
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !377
  store i64 %fget8, ptr %field9, align 8, !dbg !377
  %f10 = load i64, ptr %f, align 8, !dbg !377
  %xm.ptr11 = inttoptr i64 %f10 to ptr, !dbg !377
  %fget12 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr11), !dbg !377
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !377
  store i64 %fget12, ptr %field13, align 8, !dbg !377
  %call = call i64 @List.new(), !dbg !377
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !377
  store i64 %call, ptr %field14, align 8, !dbg !377
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !377
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !377
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !377
  ret i64 %enum.i64, !dbg !377

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !374
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !374
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !374
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !378
  %fget3 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr2), !dbg !378
  store i64 %fget3, ptr %enum_name, align 8, !dbg !378
  store i64 %fget3, ptr %match.res, align 8, !dbg !378
  br label %match.end, !dbg !378

match.next:                                       ; preds = %tag.done
  br label %match.arm4, !dbg !378

match.arm4:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !376
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !376
  br label %match.end, !dbg !376
}

define internal i64 @pattern_pos(ptr %0) !dbg !379 {
entry:
  %e = alloca ptr, align 8, !dbg !377
  store ptr %0, ptr %e, align 8, !dbg !377
  %e1 = load ptr, ptr %e, align 8, !dbg !377
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !377
  %match.res = alloca i64, align 8, !dbg !377
  store i64 0, ptr %match.res, align 8, !dbg !377
  %is.null = icmp eq i64 %v.i64, 0, !dbg !377
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !377

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !377
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !377
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !377
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !377
  br label %tag.done, !dbg !377

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !377
  br label %tag.done, !dbg !377

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !377
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !377
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !377
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !377
  %ctag = zext i8 %ctag.i8 to i64, !dbg !377
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !377
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !377

match.end:                                        ; preds = %match.next234
  %match.val = load i64, ptr %match.res, align 8, !dbg !380
  ret i64 %match.val, !dbg !380

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !377
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !377
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !377
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !381
  %fget = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr), !dbg !381
  ret i64 %fget, !dbg !381

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.IntLit(), !dbg !381
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !381
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !381
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !381
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !381
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !381

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !381
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !381
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !381
  %xm.ptr12 = inttoptr i64 %payload11 to ptr, !dbg !382
  %fget13 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr12), !dbg !382
  ret i64 %fget13, !dbg !382

match.next8:                                      ; preds = %match.next
  %ctor.ptr15 = call ptr @Expr.FloatLit(), !dbg !382
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !382
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !382
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !382
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !382
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !382

match.arm14:                                      ; preds = %match.next8
  %subj.ptr221 = inttoptr i64 %v.i64 to ptr, !dbg !382
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !382
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !382
  %xm.ptr24 = inttoptr i64 %payload23 to ptr, !dbg !383
  %fget25 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr24), !dbg !383
  ret i64 %fget25, !dbg !383

match.next20:                                     ; preds = %match.next8
  %ctor.ptr27 = call ptr @Expr.StringLit(), !dbg !383
  %ctag.ptr28 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr27, i32 0, i32 0, !dbg !383
  %ctag.i829 = load i8, ptr %ctag.ptr28, align 1, !dbg !383
  %ctag30 = zext i8 %ctag.i829 to i64, !dbg !383
  %match.cmp31 = icmp eq i64 %tag, %ctag30, !dbg !383
  br i1 %match.cmp31, label %match.arm26, label %match.next32, !dbg !383

match.arm26:                                      ; preds = %match.next20
  %subj.ptr233 = inttoptr i64 %v.i64 to ptr, !dbg !383
  %pay.ptr34 = getelementptr inbounds nuw %Expr, ptr %subj.ptr233, i32 0, i32 1, !dbg !383
  %payload35 = load i64, ptr %pay.ptr34, align 8, !dbg !383
  %xm.ptr36 = inttoptr i64 %payload35 to ptr, !dbg !384
  %fget37 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr36), !dbg !384
  ret i64 %fget37, !dbg !384

match.next32:                                     ; preds = %match.next20
  %ctor.ptr39 = call ptr @Expr.BoolLit(), !dbg !384
  %ctag.ptr40 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr39, i32 0, i32 0, !dbg !384
  %ctag.i841 = load i8, ptr %ctag.ptr40, align 1, !dbg !384
  %ctag42 = zext i8 %ctag.i841 to i64, !dbg !384
  %match.cmp43 = icmp eq i64 %tag, %ctag42, !dbg !384
  br i1 %match.cmp43, label %match.arm38, label %match.next44, !dbg !384

match.arm38:                                      ; preds = %match.next32
  %subj.ptr245 = inttoptr i64 %v.i64 to ptr, !dbg !384
  %pay.ptr46 = getelementptr inbounds nuw %Expr, ptr %subj.ptr245, i32 0, i32 1, !dbg !384
  %payload47 = load i64, ptr %pay.ptr46, align 8, !dbg !384
  %xm.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !385
  %fget49 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr48), !dbg !385
  ret i64 %fget49, !dbg !385

match.next44:                                     ; preds = %match.next32
  %ctor.ptr51 = call ptr @Expr.Binary(), !dbg !385
  %ctag.ptr52 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr51, i32 0, i32 0, !dbg !385
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !385
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !385
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !385
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !385

match.arm50:                                      ; preds = %match.next44
  %subj.ptr257 = inttoptr i64 %v.i64 to ptr, !dbg !385
  %pay.ptr58 = getelementptr inbounds nuw %Expr, ptr %subj.ptr257, i32 0, i32 1, !dbg !385
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !385
  %xm.ptr60 = inttoptr i64 %payload59 to ptr, !dbg !386
  %fget61 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr60), !dbg !386
  ret i64 %fget61, !dbg !386

match.next56:                                     ; preds = %match.next44
  %ctor.ptr63 = call ptr @Expr.Unary(), !dbg !386
  %ctag.ptr64 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !386
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !386
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !386
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !386
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !386

match.arm62:                                      ; preds = %match.next56
  %subj.ptr269 = inttoptr i64 %v.i64 to ptr, !dbg !386
  %pay.ptr70 = getelementptr inbounds nuw %Expr, ptr %subj.ptr269, i32 0, i32 1, !dbg !386
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !386
  %xm.ptr72 = inttoptr i64 %payload71 to ptr, !dbg !387
  %fget73 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr72), !dbg !387
  ret i64 %fget73, !dbg !387

match.next68:                                     ; preds = %match.next56
  %ctor.ptr75 = call ptr @Expr.Call(), !dbg !387
  %ctag.ptr76 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr75, i32 0, i32 0, !dbg !387
  %ctag.i877 = load i8, ptr %ctag.ptr76, align 1, !dbg !387
  %ctag78 = zext i8 %ctag.i877 to i64, !dbg !387
  %match.cmp79 = icmp eq i64 %tag, %ctag78, !dbg !387
  br i1 %match.cmp79, label %match.arm74, label %match.next80, !dbg !387

match.arm74:                                      ; preds = %match.next68
  %subj.ptr281 = inttoptr i64 %v.i64 to ptr, !dbg !387
  %pay.ptr82 = getelementptr inbounds nuw %Expr, ptr %subj.ptr281, i32 0, i32 1, !dbg !387
  %payload83 = load i64, ptr %pay.ptr82, align 8, !dbg !387
  %xm.ptr84 = inttoptr i64 %payload83 to ptr, !dbg !388
  %fget85 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr84), !dbg !388
  ret i64 %fget85, !dbg !388

match.next80:                                     ; preds = %match.next68
  %ctor.ptr87 = call ptr @Expr.Field(), !dbg !388
  %ctag.ptr88 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !388
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !388
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !388
  %match.cmp91 = icmp eq i64 %tag, %ctag90, !dbg !388
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !388

match.arm86:                                      ; preds = %match.next80
  %subj.ptr293 = inttoptr i64 %v.i64 to ptr, !dbg !388
  %pay.ptr94 = getelementptr inbounds nuw %Expr, ptr %subj.ptr293, i32 0, i32 1, !dbg !388
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !388
  %xm.ptr96 = inttoptr i64 %payload95 to ptr, !dbg !389
  %fget97 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr96), !dbg !389
  ret i64 %fget97, !dbg !389

match.next92:                                     ; preds = %match.next80
  %ctor.ptr99 = call ptr @Expr.Index(), !dbg !389
  %ctag.ptr100 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr99, i32 0, i32 0, !dbg !389
  %ctag.i8101 = load i8, ptr %ctag.ptr100, align 1, !dbg !389
  %ctag102 = zext i8 %ctag.i8101 to i64, !dbg !389
  %match.cmp103 = icmp eq i64 %tag, %ctag102, !dbg !389
  br i1 %match.cmp103, label %match.arm98, label %match.next104, !dbg !389

match.arm98:                                      ; preds = %match.next92
  %subj.ptr2105 = inttoptr i64 %v.i64 to ptr, !dbg !389
  %pay.ptr106 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2105, i32 0, i32 1, !dbg !389
  %payload107 = load i64, ptr %pay.ptr106, align 8, !dbg !389
  %xm.ptr108 = inttoptr i64 %payload107 to ptr, !dbg !390
  %fget109 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr108), !dbg !390
  ret i64 %fget109, !dbg !390

match.next104:                                    ; preds = %match.next92
  %ctor.ptr111 = call ptr @Expr.Propagate(), !dbg !390
  %ctag.ptr112 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr111, i32 0, i32 0, !dbg !390
  %ctag.i8113 = load i8, ptr %ctag.ptr112, align 1, !dbg !390
  %ctag114 = zext i8 %ctag.i8113 to i64, !dbg !390
  %match.cmp115 = icmp eq i64 %tag, %ctag114, !dbg !390
  br i1 %match.cmp115, label %match.arm110, label %match.next116, !dbg !390

match.arm110:                                     ; preds = %match.next104
  %subj.ptr2117 = inttoptr i64 %v.i64 to ptr, !dbg !390
  %pay.ptr118 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2117, i32 0, i32 1, !dbg !390
  %payload119 = load i64, ptr %pay.ptr118, align 8, !dbg !390
  %xm.ptr120 = inttoptr i64 %payload119 to ptr, !dbg !391
  %fget121 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr120), !dbg !391
  ret i64 %fget121, !dbg !391

match.next116:                                    ; preds = %match.next104
  %ctor.ptr123 = call ptr @Expr.Fallback(), !dbg !391
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !391
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !391
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !391
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !391
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !391

match.arm122:                                     ; preds = %match.next116
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !391
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !391
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !391
  %xm.ptr132 = inttoptr i64 %payload131 to ptr, !dbg !392
  %fget133 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr132), !dbg !392
  ret i64 %fget133, !dbg !392

match.next128:                                    ; preds = %match.next116
  %ctor.ptr135 = call ptr @Expr.StructLiteral(), !dbg !392
  %ctag.ptr136 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr135, i32 0, i32 0, !dbg !392
  %ctag.i8137 = load i8, ptr %ctag.ptr136, align 1, !dbg !392
  %ctag138 = zext i8 %ctag.i8137 to i64, !dbg !392
  %match.cmp139 = icmp eq i64 %tag, %ctag138, !dbg !392
  br i1 %match.cmp139, label %match.arm134, label %match.next140, !dbg !392

match.arm134:                                     ; preds = %match.next128
  %subj.ptr2141 = inttoptr i64 %v.i64 to ptr, !dbg !392
  %pay.ptr142 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2141, i32 0, i32 1, !dbg !392
  %payload143 = load i64, ptr %pay.ptr142, align 8, !dbg !392
  %xm.ptr144 = inttoptr i64 %payload143 to ptr, !dbg !393
  %fget145 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr144), !dbg !393
  ret i64 %fget145, !dbg !393

match.next140:                                    ; preds = %match.next128
  %ctor.ptr147 = call ptr @Expr.ArrayLiteral(), !dbg !393
  %ctag.ptr148 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr147, i32 0, i32 0, !dbg !393
  %ctag.i8149 = load i8, ptr %ctag.ptr148, align 1, !dbg !393
  %ctag150 = zext i8 %ctag.i8149 to i64, !dbg !393
  %match.cmp151 = icmp eq i64 %tag, %ctag150, !dbg !393
  br i1 %match.cmp151, label %match.arm146, label %match.next152, !dbg !393

match.arm146:                                     ; preds = %match.next140
  %subj.ptr2153 = inttoptr i64 %v.i64 to ptr, !dbg !393
  %pay.ptr154 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2153, i32 0, i32 1, !dbg !393
  %payload155 = load i64, ptr %pay.ptr154, align 8, !dbg !393
  %xm.ptr156 = inttoptr i64 %payload155 to ptr, !dbg !394
  %fget157 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr156), !dbg !394
  ret i64 %fget157, !dbg !394

match.next152:                                    ; preds = %match.next140
  %ctor.ptr159 = call ptr @Expr.If(), !dbg !394
  %ctag.ptr160 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr159, i32 0, i32 0, !dbg !394
  %ctag.i8161 = load i8, ptr %ctag.ptr160, align 1, !dbg !394
  %ctag162 = zext i8 %ctag.i8161 to i64, !dbg !394
  %match.cmp163 = icmp eq i64 %tag, %ctag162, !dbg !394
  br i1 %match.cmp163, label %match.arm158, label %match.next164, !dbg !394

match.arm158:                                     ; preds = %match.next152
  %subj.ptr2165 = inttoptr i64 %v.i64 to ptr, !dbg !394
  %pay.ptr166 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2165, i32 0, i32 1, !dbg !394
  %payload167 = load i64, ptr %pay.ptr166, align 8, !dbg !394
  %xm.ptr168 = inttoptr i64 %payload167 to ptr, !dbg !395
  %fget169 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr168), !dbg !395
  ret i64 %fget169, !dbg !395

match.next164:                                    ; preds = %match.next152
  %ctor.ptr171 = call ptr @Expr.Match(), !dbg !395
  %ctag.ptr172 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr171, i32 0, i32 0, !dbg !395
  %ctag.i8173 = load i8, ptr %ctag.ptr172, align 1, !dbg !395
  %ctag174 = zext i8 %ctag.i8173 to i64, !dbg !395
  %match.cmp175 = icmp eq i64 %tag, %ctag174, !dbg !395
  br i1 %match.cmp175, label %match.arm170, label %match.next176, !dbg !395

match.arm170:                                     ; preds = %match.next164
  %subj.ptr2177 = inttoptr i64 %v.i64 to ptr, !dbg !395
  %pay.ptr178 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2177, i32 0, i32 1, !dbg !395
  %payload179 = load i64, ptr %pay.ptr178, align 8, !dbg !395
  %xm.ptr180 = inttoptr i64 %payload179 to ptr, !dbg !396
  %fget181 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr180), !dbg !396
  ret i64 %fget181, !dbg !396

match.next176:                                    ; preds = %match.next164
  %ctor.ptr183 = call ptr @Expr.Block(), !dbg !396
  %ctag.ptr184 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr183, i32 0, i32 0, !dbg !396
  %ctag.i8185 = load i8, ptr %ctag.ptr184, align 1, !dbg !396
  %ctag186 = zext i8 %ctag.i8185 to i64, !dbg !396
  %match.cmp187 = icmp eq i64 %tag, %ctag186, !dbg !396
  br i1 %match.cmp187, label %match.arm182, label %match.next188, !dbg !396

match.arm182:                                     ; preds = %match.next176
  %subj.ptr2189 = inttoptr i64 %v.i64 to ptr, !dbg !396
  %pay.ptr190 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2189, i32 0, i32 1, !dbg !396
  %payload191 = load i64, ptr %pay.ptr190, align 8, !dbg !396
  %a.ptr = inttoptr i64 %payload191 to ptr, !dbg !397
  %call = call i64 @block_lb_pos(ptr %a.ptr), !dbg !397
  ret i64 %call, !dbg !397

match.next188:                                    ; preds = %match.next176
  %ctor.ptr193 = call ptr @Expr.Range(), !dbg !397
  %ctag.ptr194 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr193, i32 0, i32 0, !dbg !397
  %ctag.i8195 = load i8, ptr %ctag.ptr194, align 1, !dbg !397
  %ctag196 = zext i8 %ctag.i8195 to i64, !dbg !397
  %match.cmp197 = icmp eq i64 %tag, %ctag196, !dbg !397
  br i1 %match.cmp197, label %match.arm192, label %match.next198, !dbg !397

match.arm192:                                     ; preds = %match.next188
  %subj.ptr2199 = inttoptr i64 %v.i64 to ptr, !dbg !397
  %pay.ptr200 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2199, i32 0, i32 1, !dbg !397
  %payload201 = load i64, ptr %pay.ptr200, align 8, !dbg !397
  %xm.ptr202 = inttoptr i64 %payload201 to ptr, !dbg !398
  %fget203 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr202), !dbg !398
  ret i64 %fget203, !dbg !398

match.next198:                                    ; preds = %match.next188
  %ctor.ptr205 = call ptr @Expr.Closure(), !dbg !398
  %ctag.ptr206 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr205, i32 0, i32 0, !dbg !398
  %ctag.i8207 = load i8, ptr %ctag.ptr206, align 1, !dbg !398
  %ctag208 = zext i8 %ctag.i8207 to i64, !dbg !398
  %match.cmp209 = icmp eq i64 %tag, %ctag208, !dbg !398
  br i1 %match.cmp209, label %match.arm204, label %match.next210, !dbg !398

match.arm204:                                     ; preds = %match.next198
  %subj.ptr2211 = inttoptr i64 %v.i64 to ptr, !dbg !398
  %pay.ptr212 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2211, i32 0, i32 1, !dbg !398
  %payload213 = load i64, ptr %pay.ptr212, align 8, !dbg !398
  %xm.ptr214 = inttoptr i64 %payload213 to ptr, !dbg !399
  %fget215 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr214), !dbg !399
  ret i64 %fget215, !dbg !399

match.next210:                                    ; preds = %match.next198
  %ctor.ptr217 = call ptr @Expr.Slice(), !dbg !399
  %ctag.ptr218 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr217, i32 0, i32 0, !dbg !399
  %ctag.i8219 = load i8, ptr %ctag.ptr218, align 1, !dbg !399
  %ctag220 = zext i8 %ctag.i8219 to i64, !dbg !399
  %match.cmp221 = icmp eq i64 %tag, %ctag220, !dbg !399
  br i1 %match.cmp221, label %match.arm216, label %match.next222, !dbg !399

match.arm216:                                     ; preds = %match.next210
  %subj.ptr2223 = inttoptr i64 %v.i64 to ptr, !dbg !399
  %pay.ptr224 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2223, i32 0, i32 1, !dbg !399
  %payload225 = load i64, ptr %pay.ptr224, align 8, !dbg !399
  %xm.ptr226 = inttoptr i64 %payload225 to ptr, !dbg !400
  %fget227 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr226), !dbg !400
  ret i64 %fget227, !dbg !400

match.next222:                                    ; preds = %match.next210
  %ctor.ptr229 = call ptr @Expr.BitSlice(), !dbg !400
  %ctag.ptr230 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr229, i32 0, i32 0, !dbg !400
  %ctag.i8231 = load i8, ptr %ctag.ptr230, align 1, !dbg !400
  %ctag232 = zext i8 %ctag.i8231 to i64, !dbg !400
  %match.cmp233 = icmp eq i64 %tag, %ctag232, !dbg !400
  br i1 %match.cmp233, label %match.arm228, label %match.next234, !dbg !400

match.arm228:                                     ; preds = %match.next222
  %subj.ptr2235 = inttoptr i64 %v.i64 to ptr, !dbg !400
  %pay.ptr236 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2235, i32 0, i32 1, !dbg !400
  %payload237 = load i64, ptr %pay.ptr236, align 8, !dbg !400
  %xm.ptr238 = inttoptr i64 %payload237 to ptr, !dbg !401
  %fget239 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr238), !dbg !401
  ret i64 %fget239, !dbg !401

match.next234:                                    ; preds = %match.next222
  %ctor.ptr241 = call ptr @Expr.Spread(), !dbg !401
  %ctag.ptr242 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr241, i32 0, i32 0, !dbg !401
  %ctag.i8243 = load i8, ptr %ctag.ptr242, align 1, !dbg !401
  %ctag244 = zext i8 %ctag.i8243 to i64, !dbg !401
  %match.cmp245 = icmp eq i64 %tag, %ctag244, !dbg !401
  br i1 %match.cmp245, label %match.arm240, label %match.end, !dbg !401

match.arm240:                                     ; preds = %match.next234
  %subj.ptr2246 = inttoptr i64 %v.i64 to ptr, !dbg !401
  %pay.ptr247 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2246, i32 0, i32 1, !dbg !401
  %payload248 = load i64, ptr %pay.ptr247, align 8, !dbg !401
  %xm.ptr249 = inttoptr i64 %payload248 to ptr, !dbg !380
  %fget250 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr249), !dbg !380
  ret i64 %fget250, !dbg !380
}

define internal i64 @block_lb_pos(ptr %0) !dbg !402 {
entry:
  %b = alloca ptr, align 8, !dbg !380
  store ptr %0, ptr %b, align 8, !dbg !380
  %b1 = load i64, ptr %b, align 8, !dbg !403
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !403
  %fget = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr), !dbg !403
  ret i64 %fget, !dbg !403
}

declare i64 @Block.__field_get_lb_pos(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower_expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lowerer.lower_expr", linkageName: "Lowerer.lower_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 51, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 70, column: 17, scope: !2)
!9 = !DILocation(line: 34, column: 32, scope: !2)
!10 = !DILocation(line: 35, column: 33, scope: !2)
!11 = !DILocation(line: 36, column: 35, scope: !2)
!12 = !DILocation(line: 37, column: 36, scope: !2)
!13 = !DILocation(line: 38, column: 34, scope: !2)
!14 = !DILocation(line: 39, column: 33, scope: !2)
!15 = !DILocation(line: 40, column: 32, scope: !2)
!16 = !DILocation(line: 41, column: 31, scope: !2)
!17 = !DILocation(line: 42, column: 32, scope: !2)
!18 = !DILocation(line: 43, column: 32, scope: !2)
!19 = !DILocation(line: 44, column: 36, scope: !2)
!20 = !DILocation(line: 45, column: 35, scope: !2)
!21 = !DILocation(line: 46, column: 40, scope: !2)
!22 = !DILocation(line: 47, column: 39, scope: !2)
!23 = !DILocation(line: 48, column: 29, scope: !2)
!24 = !DILocation(line: 49, column: 32, scope: !2)
!25 = !DILocation(line: 51, column: 17, scope: !2)
!26 = !DILocation(line: 51, scope: !2)
!27 = !DILocation(line: 52, column: 17, scope: !2)
!28 = !DILocation(line: 54, column: 32, scope: !2)
!29 = !DILocation(line: 55, column: 34, scope: !2)
!30 = !DILocation(line: 59, column: 17, scope: !2)
!31 = !DILocation(line: 63, column: 17, scope: !2)
!32 = distinct !DISubprogram(name: "Lowerer.lower_ident", linkageName: "Lowerer.lower_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34}
!34 = !DILocalVariable(name: "id", scope: !32, file: !1, line: 78, type: !7)
!35 = !DILocation(line: 78, column: 9, scope: !32)
!36 = !DILocation(line: 78, scope: !32)
!37 = !DILocation(line: 80, column: 16, scope: !32)
!38 = !DILocation(line: 82, column: 9, scope: !32)
!39 = distinct !DISubprogram(name: "Lowerer.lower_int_lit", linkageName: "Lowerer.lower_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "val", scope: !39, file: !1, line: 88, type: !7)
!42 = !DILocation(line: 88, column: 9, scope: !39)
!43 = !DILocation(line: 88, scope: !39)
!44 = !DILocation(line: 89, column: 9, scope: !39)
!45 = distinct !DISubprogram(name: "Lowerer.lower_float_lit", linkageName: "Lowerer.lower_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47}
!47 = !DILocalVariable(name: "val", scope: !45, file: !1, line: 93, type: !7)
!48 = !DILocation(line: 93, column: 9, scope: !45)
!49 = !DILocation(line: 93, scope: !45)
!50 = !DILocation(line: 94, column: 9, scope: !45)
!51 = distinct !DISubprogram(name: "Lowerer.lower_string_lit", linkageName: "Lowerer.lower_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 98, column: 9, scope: !51)
!53 = distinct !DISubprogram(name: "Lowerer.lower_bool_lit", linkageName: "Lowerer.lower_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 102, column: 9, scope: !53)
!55 = distinct !DISubprogram(name: "Lowerer.lower_binary", linkageName: "Lowerer.lower_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59}
!57 = !DILocalVariable(name: "left", scope: !55, file: !1, line: 106, type: !7)
!58 = !DILocalVariable(name: "right", scope: !55, file: !1, line: 107, type: !7)
!59 = !DILocalVariable(name: "typ", scope: !55, file: !1, line: 109, type: !7)
!60 = !DILocation(line: 106, column: 9, scope: !55)
!61 = !DILocation(line: 106, scope: !55)
!62 = !DILocation(line: 107, column: 9, scope: !55)
!63 = !DILocation(line: 107, scope: !55)
!64 = !DILocation(line: 109, column: 9, scope: !55)
!65 = !DILocation(line: 109, scope: !55)
!66 = !DILocation(line: 110, column: 9, scope: !55)
!67 = distinct !DISubprogram(name: "Lowerer.lower_unary", linkageName: "Lowerer.lower_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70}
!69 = !DILocalVariable(name: "operand", scope: !67, file: !1, line: 116, type: !7)
!70 = !DILocalVariable(name: "typ", scope: !67, file: !1, line: 117, type: !7)
!71 = !DILocation(line: 116, column: 9, scope: !67)
!72 = !DILocation(line: 116, scope: !67)
!73 = !DILocation(line: 117, column: 9, scope: !67)
!74 = !DILocation(line: 117, scope: !67)
!75 = !DILocation(line: 118, column: 9, scope: !67)
!76 = distinct !DISubprogram(name: "Lowerer.lower_call", linkageName: "Lowerer.lower_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79}
!78 = !DILocalVariable(name: "func", scope: !76, file: !1, line: 124, type: !7)
!79 = !DILocalVariable(name: "args", scope: !76, file: !1, line: 125, type: !7)
!80 = !DILocation(line: 124, column: 9, scope: !76)
!81 = !DILocation(line: 124, scope: !76)
!82 = !DILocation(line: 125, column: 9, scope: !76)
!83 = !DILocation(line: 125, scope: !76)
!84 = !DILocation(line: 126, column: 9, scope: !76)
!85 = !DILocation(line: 129, column: 9, scope: !76)
!86 = distinct !DISubprogram(name: "Lowerer.lower_field", linkageName: "Lowerer.lower_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88}
!88 = !DILocalVariable(name: "obj", scope: !86, file: !1, line: 135, type: !7)
!89 = !DILocation(line: 135, column: 9, scope: !86)
!90 = !DILocation(line: 135, scope: !86)
!91 = !DILocation(line: 137, column: 9, scope: !86)
!92 = distinct !DISubprogram(name: "Lowerer.lower_index", linkageName: "Lowerer.lower_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95}
!94 = !DILocalVariable(name: "obj", scope: !92, file: !1, line: 144, type: !7)
!95 = !DILocalVariable(name: "idx", scope: !92, file: !1, line: 145, type: !7)
!96 = !DILocation(line: 144, column: 9, scope: !92)
!97 = !DILocation(line: 144, scope: !92)
!98 = !DILocation(line: 145, column: 9, scope: !92)
!99 = !DILocation(line: 145, scope: !92)
!100 = !DILocation(line: 146, column: 9, scope: !92)
!101 = distinct !DISubprogram(name: "Lowerer.lower_propagate", linkageName: "Lowerer.lower_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116}
!103 = !DILocalVariable(name: "inner", scope: !101, file: !1, line: 242, type: !7)
!104 = !DILocalVariable(name: "ok_id", scope: !101, file: !1, line: 243, type: !7)
!105 = !DILocalVariable(name: "err_id", scope: !101, file: !1, line: 244, type: !7)
!106 = !DILocalVariable(name: "ok_inner", scope: !101, file: !1, line: 247, type: !7)
!107 = !DILocalVariable(name: "ok_pat", scope: !101, file: !1, line: 249, type: !7)
!108 = !DILocalVariable(name: "ok_body", scope: !101, file: !1, line: 252, type: !7)
!109 = !DILocalVariable(name: "err_inner", scope: !101, file: !1, line: 255, type: !7)
!110 = !DILocalVariable(name: "err_pat", scope: !101, file: !1, line: 257, type: !7)
!111 = !DILocalVariable(name: "err_ref", scope: !101, file: !1, line: 261, type: !7)
!112 = !DILocalVariable(name: "err_args", scope: !101, file: !1, line: 262, type: !7)
!113 = !DILocalVariable(name: "err_wrap", scope: !101, file: !1, line: 264, type: !7)
!114 = !DILocalVariable(name: "err_stmts", scope: !101, file: !1, line: 268, type: !7)
!115 = !DILocalVariable(name: "err_body", scope: !101, file: !1, line: 272, type: !7)
!116 = !DILocalVariable(name: "arms", scope: !101, file: !1, line: 277, type: !7)
!117 = !DILocation(line: 230, column: 9, scope: !118)
!118 = distinct !DISubprogram(name: "Lowerer.lower_closure", linkageName: "Lowerer.lower_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121, !122, !123, !124, !125}
!120 = !DILocalVariable(name: "scope_depth", scope: !118, file: !1, line: 218, type: !7)
!121 = !DILocalVariable(name: "params", scope: !118, file: !1, line: 219, type: !7)
!122 = !DILocalVariable(name: "pid", scope: !118, file: !1, line: 221, type: !7)
!123 = !DILocalVariable(name: "pname", scope: !118, file: !1, line: 222, type: !7)
!124 = !DILocalVariable(name: "ppos", scope: !118, file: !1, line: 223, type: !7)
!125 = !DILocalVariable(name: "body", scope: !118, file: !1, line: 227, type: !7)
!126 = !DILocation(line: 242, column: 9, scope: !101)
!127 = !DILocation(line: 242, scope: !101)
!128 = !DILocation(line: 243, column: 9, scope: !101)
!129 = !DILocation(line: 243, scope: !101)
!130 = !DILocation(line: 244, column: 9, scope: !101)
!131 = !DILocation(line: 244, scope: !101)
!132 = !DILocation(line: 247, column: 9, scope: !101)
!133 = !DILocation(line: 247, scope: !101)
!134 = !DILocation(line: 249, column: 9, scope: !101)
!135 = !DILocation(line: 249, scope: !101)
!136 = !DILocation(line: 252, column: 9, scope: !101)
!137 = !DILocation(line: 252, scope: !101)
!138 = !DILocation(line: 255, column: 9, scope: !101)
!139 = !DILocation(line: 255, scope: !101)
!140 = !DILocation(line: 257, column: 9, scope: !101)
!141 = !DILocation(line: 257, scope: !101)
!142 = !DILocation(line: 261, column: 9, scope: !101)
!143 = !DILocation(line: 261, scope: !101)
!144 = !DILocation(line: 262, column: 9, scope: !101)
!145 = !DILocation(line: 262, scope: !101)
!146 = !DILocation(line: 264, column: 9, scope: !101)
!147 = !DILocation(line: 264, scope: !101)
!148 = !DILocation(line: 268, column: 9, scope: !101)
!149 = !DILocation(line: 268, scope: !101)
!150 = !DILocation(line: 272, column: 9, scope: !101)
!151 = !DILocation(line: 272, scope: !101)
!152 = !DILocation(line: 277, column: 9, scope: !101)
!153 = !DILocation(line: 277, scope: !101)
!154 = !DILocation(line: 281, column: 9, scope: !101)
!155 = distinct !DISubprogram(name: "Lowerer.lower_fallback", linkageName: "Lowerer.lower_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158}
!157 = !DILocalVariable(name: "inner", scope: !155, file: !1, line: 287, type: !7)
!158 = !DILocalVariable(name: "default_expr", scope: !155, file: !1, line: 288, type: !7)
!159 = !DILocation(line: 287, column: 9, scope: !155)
!160 = !DILocation(line: 287, scope: !155)
!161 = !DILocation(line: 288, column: 9, scope: !155)
!162 = !DILocation(line: 288, scope: !155)
!163 = !DILocation(line: 292, column: 13, scope: !155)
!164 = !DILocation(line: 295, column: 9, scope: !155)
!165 = distinct !DISubprogram(name: "Lowerer.lower_struct_lit", linkageName: "Lowerer.lower_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !166)
!166 = !{!167, !168, !169, !170, !171}
!167 = !DILocalVariable(name: "fields", scope: !165, file: !1, line: 152, type: !7)
!168 = !DILocalVariable(name: "fi_val", scope: !165, file: !1, line: 154, type: !7)
!169 = !DILocalVariable(name: "val", scope: !165, file: !1, line: 155, type: !7)
!170 = !DILocalVariable(name: "fi_name", scope: !165, file: !1, line: 156, type: !7)
!171 = !DILocalVariable(name: "fi_pos", scope: !165, file: !1, line: 157, type: !7)
!172 = !DILocation(line: 152, column: 9, scope: !165)
!173 = !DILocation(line: 152, scope: !165)
!174 = !DILocation(line: 153, column: 9, scope: !165)
!175 = !DILocation(line: 154, column: 13, scope: !165)
!176 = !DILocation(line: 154, scope: !165)
!177 = !DILocation(line: 155, column: 13, scope: !165)
!178 = !DILocation(line: 155, scope: !165)
!179 = !DILocation(line: 156, column: 13, scope: !165)
!180 = !DILocation(line: 156, scope: !165)
!181 = !DILocation(line: 157, column: 13, scope: !165)
!182 = !DILocation(line: 157, scope: !165)
!183 = !DILocation(line: 167, column: 9, scope: !165)
!184 = distinct !DISubprogram(name: "Lowerer.lower_array_lit", linkageName: "Lowerer.lower_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186}
!186 = !DILocalVariable(name: "elems", scope: !184, file: !1, line: 173, type: !7)
!187 = !DILocation(line: 173, column: 9, scope: !184)
!188 = !DILocation(line: 173, scope: !184)
!189 = !DILocation(line: 174, column: 9, scope: !184)
!190 = !DILocation(line: 177, column: 9, scope: !184)
!191 = distinct !DISubprogram(name: "Lowerer.lower_if", linkageName: "Lowerer.lower_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !192)
!192 = !{!193, !194, !195, !196}
!193 = !DILocalVariable(name: "cond", scope: !191, file: !1, line: 183, type: !7)
!194 = !DILocalVariable(name: "then_blk", scope: !191, file: !1, line: 184, type: !7)
!195 = !DILocalVariable(name: "else_br", scope: !191, file: !1, line: 185, type: !7)
!196 = !DILocalVariable(name: "lowered", scope: !191, file: !1, line: 188, type: !7)
!197 = !DILocation(line: 183, column: 9, scope: !191)
!198 = !DILocation(line: 183, scope: !191)
!199 = !DILocation(line: 184, column: 9, scope: !191)
!200 = !DILocation(line: 184, scope: !191)
!201 = !DILocation(line: 185, column: 9, scope: !191)
!202 = !DILocation(line: 185, scope: !191)
!203 = !DILocation(line: 189, column: 25, scope: !191)
!204 = !DILocation(line: 193, column: 9, scope: !191)
!205 = !DILocation(line: 188, column: 17, scope: !191)
!206 = !DILocation(line: 188, scope: !191)
!207 = distinct !DISubprogram(name: "Lowerer.lower_match", linkageName: "Lowerer.lower_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !208)
!208 = !{!209, !210, !211, !212, !213, !214, !215, !216}
!209 = !DILocalVariable(name: "subject", scope: !207, file: !1, line: 200, type: !7)
!210 = !DILocalVariable(name: "arms", scope: !207, file: !1, line: 201, type: !7)
!211 = !DILocalVariable(name: "arm_depth", scope: !207, file: !1, line: 203, type: !7)
!212 = !DILocalVariable(name: "arm_pat", scope: !207, file: !1, line: 204, type: !7)
!213 = !DILocalVariable(name: "pat", scope: !207, file: !1, line: 205, type: !7)
!214 = !DILocalVariable(name: "arm_body", scope: !207, file: !1, line: 206, type: !7)
!215 = !DILocalVariable(name: "body", scope: !207, file: !1, line: 207, type: !7)
!216 = !DILocalVariable(name: "arm_pos", scope: !207, file: !1, line: 208, type: !7)
!217 = !DILocation(line: 200, column: 9, scope: !207)
!218 = !DILocation(line: 200, scope: !207)
!219 = !DILocation(line: 201, column: 9, scope: !207)
!220 = !DILocation(line: 201, scope: !207)
!221 = !DILocation(line: 202, column: 9, scope: !207)
!222 = !DILocation(line: 203, column: 13, scope: !207)
!223 = !DILocation(line: 203, scope: !207)
!224 = !DILocation(line: 204, column: 13, scope: !207)
!225 = !DILocation(line: 204, scope: !207)
!226 = !DILocation(line: 205, column: 13, scope: !207)
!227 = !DILocation(line: 205, scope: !207)
!228 = !DILocation(line: 206, column: 13, scope: !207)
!229 = !DILocation(line: 206, scope: !207)
!230 = !DILocation(line: 207, column: 13, scope: !207)
!231 = !DILocation(line: 207, scope: !207)
!232 = !DILocation(line: 208, column: 13, scope: !207)
!233 = !DILocation(line: 208, scope: !207)
!234 = !DILocation(line: 212, column: 9, scope: !207)
!235 = distinct !DISubprogram(name: "Lowerer.lower_range", linkageName: "Lowerer.lower_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237, !238}
!237 = !DILocalVariable(name: "start", scope: !235, file: !1, line: 355, type: !7)
!238 = !DILocalVariable(name: "end", scope: !235, file: !1, line: 356, type: !7)
!239 = !DILocation(line: 343, column: 9, scope: !240)
!240 = distinct !DISubprogram(name: "Lowerer.build_result_fallback_match", linkageName: "Lowerer.build_result_fallback_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !241)
!241 = !{!242, !243, !244, !245, !246, !247}
!242 = !DILocalVariable(name: "ok_id", scope: !240, file: !1, line: 324, type: !7)
!243 = !DILocalVariable(name: "ok_inner", scope: !240, file: !1, line: 327, type: !7)
!244 = !DILocalVariable(name: "ok_pat", scope: !240, file: !1, line: 329, type: !7)
!245 = !DILocalVariable(name: "ok_body", scope: !240, file: !1, line: 332, type: !7)
!246 = !DILocalVariable(name: "err_pat", scope: !240, file: !1, line: 335, type: !7)
!247 = !DILocalVariable(name: "arms", scope: !240, file: !1, line: 339, type: !7)
!248 = !DILocation(line: 355, column: 9, scope: !235)
!249 = !DILocation(line: 355, scope: !235)
!250 = !DILocation(line: 356, column: 9, scope: !235)
!251 = !DILocation(line: 356, scope: !235)
!252 = !DILocation(line: 357, column: 9, scope: !235)
!253 = !DILocation(line: 218, column: 9, scope: !118)
!254 = !DILocation(line: 218, scope: !118)
!255 = !DILocation(line: 219, column: 9, scope: !118)
!256 = !DILocation(line: 219, scope: !118)
!257 = !DILocation(line: 220, column: 9, scope: !118)
!258 = !DILocation(line: 221, column: 13, scope: !118)
!259 = !DILocation(line: 221, scope: !118)
!260 = !DILocation(line: 222, column: 13, scope: !118)
!261 = !DILocation(line: 222, scope: !118)
!262 = !DILocation(line: 223, column: 13, scope: !118)
!263 = !DILocation(line: 223, scope: !118)
!264 = !DILocation(line: 227, column: 9, scope: !118)
!265 = !DILocation(line: 227, scope: !118)
!266 = distinct !DISubprogram(name: "Lowerer.lower_pattern", linkageName: "Lowerer.lower_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !267)
!267 = !{!268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279}
!268 = !DILocalVariable(name: "id", scope: !266, file: !1, line: 374, type: !7)
!269 = !DILocalVariable(name: "val", scope: !266, file: !1, line: 379, type: !7)
!270 = !DILocalVariable(name: "lit", scope: !266, file: !1, line: 380, type: !7)
!271 = !DILocalVariable(name: "val", scope: !266, file: !1, line: 384, type: !7)
!272 = !DILocalVariable(name: "lit", scope: !266, file: !1, line: 385, type: !7)
!273 = !DILocalVariable(name: "lit", scope: !266, file: !1, line: 389, type: !7)
!274 = !DILocalVariable(name: "lit", scope: !266, file: !1, line: 393, type: !7)
!275 = !DILocalVariable(name: "start", scope: !266, file: !1, line: 407, type: !7)
!276 = !DILocalVariable(name: "end", scope: !266, file: !1, line: 408, type: !7)
!277 = !DILocalVariable(name: "range_expr", scope: !266, file: !1, line: 410, type: !7)
!278 = !DILocalVariable(name: "expr", scope: !266, file: !1, line: 417, type: !7)
!279 = !DILocalVariable(name: "pos", scope: !266, file: !1, line: 418, type: !7)
!280 = !DILocation(line: 419, column: 17, scope: !266)
!281 = !DILocation(line: 376, column: 17, scope: !266)
!282 = !DILocation(line: 371, column: 21, scope: !266)
!283 = !DILocation(line: 374, column: 17, scope: !266)
!284 = !DILocation(line: 374, scope: !266)
!285 = !DILocation(line: 379, column: 17, scope: !266)
!286 = !DILocation(line: 379, scope: !266)
!287 = !DILocation(line: 380, column: 17, scope: !266)
!288 = !DILocation(line: 380, scope: !266)
!289 = !DILocation(line: 381, column: 17, scope: !266)
!290 = !DILocation(line: 384, column: 17, scope: !266)
!291 = !DILocation(line: 384, scope: !266)
!292 = !DILocation(line: 385, column: 17, scope: !266)
!293 = !DILocation(line: 385, scope: !266)
!294 = !DILocation(line: 386, column: 17, scope: !266)
!295 = !DILocation(line: 389, column: 17, scope: !266)
!296 = !DILocation(line: 389, scope: !266)
!297 = !DILocation(line: 390, column: 17, scope: !266)
!298 = !DILocation(line: 393, column: 17, scope: !266)
!299 = !DILocation(line: 393, scope: !266)
!300 = !DILocation(line: 394, column: 17, scope: !266)
!301 = !DILocation(line: 399, column: 17, scope: !266)
!302 = !DILocation(line: 403, column: 17, scope: !266)
!303 = !DILocation(line: 407, column: 17, scope: !266)
!304 = !DILocation(line: 407, scope: !266)
!305 = !DILocation(line: 408, column: 17, scope: !266)
!306 = !DILocation(line: 408, scope: !266)
!307 = !DILocation(line: 410, column: 17, scope: !266)
!308 = !DILocation(line: 410, scope: !266)
!309 = !DILocation(line: 413, column: 17, scope: !266)
!310 = !DILocation(line: 417, column: 17, scope: !266)
!311 = !DILocation(line: 417, scope: !266)
!312 = !DILocation(line: 418, column: 17, scope: !266)
!313 = !DILocation(line: 418, scope: !266)
!314 = distinct !DISubprogram(name: "Lowerer.build_option_match", linkageName: "Lowerer.build_option_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !315)
!315 = !{!316, !317, !318, !319, !320, !321}
!316 = !DILocalVariable(name: "val_id", scope: !314, file: !1, line: 299, type: !7)
!317 = !DILocalVariable(name: "some_inner", scope: !314, file: !1, line: 302, type: !7)
!318 = !DILocalVariable(name: "some_pat", scope: !314, file: !1, line: 304, type: !7)
!319 = !DILocalVariable(name: "some_body", scope: !314, file: !1, line: 307, type: !7)
!320 = !DILocalVariable(name: "none_pat", scope: !314, file: !1, line: 310, type: !7)
!321 = !DILocalVariable(name: "arms", scope: !314, file: !1, line: 314, type: !7)
!322 = !DILocation(line: 299, column: 9, scope: !314)
!323 = !DILocation(line: 299, scope: !314)
!324 = !DILocation(line: 302, column: 9, scope: !314)
!325 = !DILocation(line: 302, scope: !314)
!326 = !DILocation(line: 304, column: 9, scope: !314)
!327 = !DILocation(line: 304, scope: !314)
!328 = !DILocation(line: 307, column: 9, scope: !314)
!329 = !DILocation(line: 307, scope: !314)
!330 = !DILocation(line: 310, column: 9, scope: !314)
!331 = !DILocation(line: 310, scope: !314)
!332 = !DILocation(line: 314, column: 9, scope: !314)
!333 = !DILocation(line: 314, scope: !314)
!334 = !DILocation(line: 318, column: 9, scope: !314)
!335 = !DILocation(line: 324, column: 9, scope: !240)
!336 = !DILocation(line: 324, scope: !240)
!337 = !DILocation(line: 327, column: 9, scope: !240)
!338 = !DILocation(line: 327, scope: !240)
!339 = !DILocation(line: 329, column: 9, scope: !240)
!340 = !DILocation(line: 329, scope: !240)
!341 = !DILocation(line: 332, column: 9, scope: !240)
!342 = !DILocation(line: 332, scope: !240)
!343 = !DILocation(line: 335, column: 9, scope: !240)
!344 = !DILocation(line: 335, scope: !240)
!345 = !DILocation(line: 339, column: 9, scope: !240)
!346 = !DILocation(line: 339, scope: !240)
!347 = distinct !DISubprogram(name: "Lowerer.lower_variant_pattern", linkageName: "Lowerer.lower_variant_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !348)
!348 = !{!349, !350, !351, !352}
!349 = !DILocalVariable(name: "enum_name", scope: !347, file: !1, line: 427, type: !7)
!350 = !DILocalVariable(name: "variant_name", scope: !347, file: !1, line: 428, type: !7)
!351 = !DILocalVariable(name: "pos", scope: !347, file: !1, line: 429, type: !7)
!352 = !DILocalVariable(name: "inner", scope: !347, file: !1, line: 451, type: !7)
!353 = !DILocation(line: 427, column: 9, scope: !347)
!354 = !DILocation(line: 427, scope: !347)
!355 = !DILocation(line: 428, column: 9, scope: !347)
!356 = !DILocation(line: 428, scope: !347)
!357 = !DILocation(line: 429, column: 9, scope: !347)
!358 = !DILocation(line: 429, scope: !347)
!359 = !DILocation(line: 447, column: 30, scope: !347)
!360 = !DILocation(line: 451, column: 9, scope: !347)
!361 = !DILocation(line: 451, scope: !347)
!362 = !DILocation(line: 452, column: 9, scope: !347)
!363 = !DILocation(line: 433, column: 30, scope: !347)
!364 = !DILocation(line: 434, column: 21, scope: !347)
!365 = !DILocation(line: 437, column: 38, scope: !347)
!366 = !DILocation(line: 436, column: 51, scope: !347)
!367 = !DILocation(line: 442, column: 30, scope: !347)
!368 = !DILocation(line: 443, column: 21, scope: !347)
!369 = !DILocation(line: 446, column: 27, scope: !347)
!370 = !DILocation(line: 456, column: 9, scope: !347)
!371 = distinct !DISubprogram(name: "Lowerer.lower_field_pattern", linkageName: "Lowerer.lower_field_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !372)
!372 = !{!373}
!373 = !DILocalVariable(name: "enum_name", scope: !371, file: !1, line: 463, type: !7)
!374 = !DILocation(line: 463, column: 9, scope: !371)
!375 = !DILocation(line: 463, scope: !371)
!376 = !DILocation(line: 466, column: 30, scope: !371)
!377 = !DILocation(line: 468, column: 9, scope: !371)
!378 = !DILocation(line: 465, column: 43, scope: !371)
!379 = distinct !DISubprogram(name: "pattern_pos", linkageName: "pattern_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!380 = !DILocation(line: 499, column: 29, scope: !379)
!381 = !DILocation(line: 478, column: 28, scope: !379)
!382 = !DILocation(line: 479, column: 29, scope: !379)
!383 = !DILocation(line: 480, column: 31, scope: !379)
!384 = !DILocation(line: 481, column: 32, scope: !379)
!385 = !DILocation(line: 482, column: 30, scope: !379)
!386 = !DILocation(line: 483, column: 29, scope: !379)
!387 = !DILocation(line: 484, column: 28, scope: !379)
!388 = !DILocation(line: 485, column: 27, scope: !379)
!389 = !DILocation(line: 486, column: 28, scope: !379)
!390 = !DILocation(line: 487, column: 28, scope: !379)
!391 = !DILocation(line: 488, column: 32, scope: !379)
!392 = !DILocation(line: 489, column: 31, scope: !379)
!393 = !DILocation(line: 490, column: 36, scope: !379)
!394 = !DILocation(line: 491, column: 35, scope: !379)
!395 = !DILocation(line: 492, column: 25, scope: !379)
!396 = !DILocation(line: 493, column: 28, scope: !379)
!397 = !DILocation(line: 494, column: 28, scope: !379)
!398 = !DILocation(line: 495, column: 28, scope: !379)
!399 = !DILocation(line: 496, column: 30, scope: !379)
!400 = !DILocation(line: 497, column: 28, scope: !379)
!401 = !DILocation(line: 498, column: 31, scope: !379)
!402 = distinct !DISubprogram(name: "block_lb_pos", linkageName: "block_lb_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!403 = !DILocation(line: 505, column: 5, scope: !402)

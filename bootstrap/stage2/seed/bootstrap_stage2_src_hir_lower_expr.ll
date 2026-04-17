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

match.end:                                        ; preds = %match.next311
  %match.val = load i64, ptr %match.res, align 8, !dbg !10
  %ret.ptr358 = inttoptr i64 %match.val to ptr, !dbg !10
  ret ptr %ret.ptr358, !dbg !10

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %self2 = load i64, ptr %self, align 8, !dbg !11
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !11
  %a.ptr3 = inttoptr i64 %payload to ptr, !dbg !11
  %call = call i64 @Lowerer.lower_ident(ptr %a.ptr, ptr %a.ptr3), !dbg !11
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.IntLit(), !dbg !11
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !11
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !11
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !11
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !11
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !11

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !11
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !11
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !11
  %self14 = load i64, ptr %self, align 8, !dbg !12
  %a.ptr15 = inttoptr i64 %self14 to ptr, !dbg !12
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !12
  %call17 = call i64 @Lowerer.lower_int_lit(ptr %a.ptr15, ptr %a.ptr16), !dbg !12
  %ret.ptr18 = inttoptr i64 %call17 to ptr, !dbg !12
  ret ptr %ret.ptr18, !dbg !12

match.next10:                                     ; preds = %match.next
  %ctor.ptr20 = call ptr @Expr.FloatLit(), !dbg !12
  %ctag.ptr21 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr20, i32 0, i32 0, !dbg !12
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !12
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !12
  %match.cmp24 = icmp eq i64 %tag, %ctag23, !dbg !12
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !12

match.arm19:                                      ; preds = %match.next10
  %subj.ptr226 = inttoptr i64 %v.i64 to ptr, !dbg !12
  %pay.ptr27 = getelementptr inbounds nuw %Expr, ptr %subj.ptr226, i32 0, i32 1, !dbg !12
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !12
  %self29 = load i64, ptr %self, align 8, !dbg !13
  %a.ptr30 = inttoptr i64 %self29 to ptr, !dbg !13
  %a.ptr31 = inttoptr i64 %payload28 to ptr, !dbg !13
  %call32 = call i64 @Lowerer.lower_float_lit(ptr %a.ptr30, ptr %a.ptr31), !dbg !13
  %ret.ptr33 = inttoptr i64 %call32 to ptr, !dbg !13
  ret ptr %ret.ptr33, !dbg !13

match.next25:                                     ; preds = %match.next10
  %ctor.ptr35 = call ptr @Expr.StringLit(), !dbg !13
  %ctag.ptr36 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr35, i32 0, i32 0, !dbg !13
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !13
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !13
  %match.cmp39 = icmp eq i64 %tag, %ctag38, !dbg !13
  br i1 %match.cmp39, label %match.arm34, label %match.next40, !dbg !13

match.arm34:                                      ; preds = %match.next25
  %subj.ptr241 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr42 = getelementptr inbounds nuw %Expr, ptr %subj.ptr241, i32 0, i32 1, !dbg !13
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !13
  %self44 = load i64, ptr %self, align 8, !dbg !14
  %a.ptr45 = inttoptr i64 %self44 to ptr, !dbg !14
  %a.ptr46 = inttoptr i64 %payload43 to ptr, !dbg !14
  %call47 = call i64 @Lowerer.lower_string_lit(ptr %a.ptr45, ptr %a.ptr46), !dbg !14
  %ret.ptr48 = inttoptr i64 %call47 to ptr, !dbg !14
  ret ptr %ret.ptr48, !dbg !14

match.next40:                                     ; preds = %match.next25
  %ctor.ptr50 = call ptr @Expr.BoolLit(), !dbg !14
  %ctag.ptr51 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr50, i32 0, i32 0, !dbg !14
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !14
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !14
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !14
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !14

match.arm49:                                      ; preds = %match.next40
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !14
  %pay.ptr57 = getelementptr inbounds nuw %Expr, ptr %subj.ptr256, i32 0, i32 1, !dbg !14
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !14
  %self59 = load i64, ptr %self, align 8, !dbg !15
  %a.ptr60 = inttoptr i64 %self59 to ptr, !dbg !15
  %a.ptr61 = inttoptr i64 %payload58 to ptr, !dbg !15
  %call62 = call i64 @Lowerer.lower_bool_lit(ptr %a.ptr60, ptr %a.ptr61), !dbg !15
  %ret.ptr63 = inttoptr i64 %call62 to ptr, !dbg !15
  ret ptr %ret.ptr63, !dbg !15

match.next55:                                     ; preds = %match.next40
  %ctor.ptr65 = call ptr @Expr.Binary(), !dbg !15
  %ctag.ptr66 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr65, i32 0, i32 0, !dbg !15
  %ctag.i867 = load i8, ptr %ctag.ptr66, align 1, !dbg !15
  %ctag68 = zext i8 %ctag.i867 to i64, !dbg !15
  %match.cmp69 = icmp eq i64 %tag, %ctag68, !dbg !15
  br i1 %match.cmp69, label %match.arm64, label %match.next70, !dbg !15

match.arm64:                                      ; preds = %match.next55
  %subj.ptr271 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr72 = getelementptr inbounds nuw %Expr, ptr %subj.ptr271, i32 0, i32 1, !dbg !15
  %payload73 = load i64, ptr %pay.ptr72, align 8, !dbg !15
  %self74 = load i64, ptr %self, align 8, !dbg !16
  %a.ptr75 = inttoptr i64 %self74 to ptr, !dbg !16
  %a.ptr76 = inttoptr i64 %payload73 to ptr, !dbg !16
  %call77 = call i64 @Lowerer.lower_binary(ptr %a.ptr75, ptr %a.ptr76), !dbg !16
  %ret.ptr78 = inttoptr i64 %call77 to ptr, !dbg !16
  ret ptr %ret.ptr78, !dbg !16

match.next70:                                     ; preds = %match.next55
  %ctor.ptr80 = call ptr @Expr.Unary(), !dbg !16
  %ctag.ptr81 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr80, i32 0, i32 0, !dbg !16
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !16
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !16
  %match.cmp84 = icmp eq i64 %tag, %ctag83, !dbg !16
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !16

match.arm79:                                      ; preds = %match.next70
  %subj.ptr286 = inttoptr i64 %v.i64 to ptr, !dbg !16
  %pay.ptr87 = getelementptr inbounds nuw %Expr, ptr %subj.ptr286, i32 0, i32 1, !dbg !16
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !16
  %self89 = load i64, ptr %self, align 8, !dbg !17
  %a.ptr90 = inttoptr i64 %self89 to ptr, !dbg !17
  %a.ptr91 = inttoptr i64 %payload88 to ptr, !dbg !17
  %call92 = call i64 @Lowerer.lower_unary(ptr %a.ptr90, ptr %a.ptr91), !dbg !17
  %ret.ptr93 = inttoptr i64 %call92 to ptr, !dbg !17
  ret ptr %ret.ptr93, !dbg !17

match.next85:                                     ; preds = %match.next70
  %ctor.ptr95 = call ptr @Expr.Call(), !dbg !17
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !17
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !17
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !17
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !17
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !17

match.arm94:                                      ; preds = %match.next85
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !17
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !17
  %self104 = load i64, ptr %self, align 8, !dbg !18
  %a.ptr105 = inttoptr i64 %self104 to ptr, !dbg !18
  %a.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !18
  %call107 = call i64 @Lowerer.lower_call(ptr %a.ptr105, ptr %a.ptr106), !dbg !18
  %ret.ptr108 = inttoptr i64 %call107 to ptr, !dbg !18
  ret ptr %ret.ptr108, !dbg !18

match.next100:                                    ; preds = %match.next85
  %ctor.ptr110 = call ptr @Expr.Field(), !dbg !18
  %ctag.ptr111 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr110, i32 0, i32 0, !dbg !18
  %ctag.i8112 = load i8, ptr %ctag.ptr111, align 1, !dbg !18
  %ctag113 = zext i8 %ctag.i8112 to i64, !dbg !18
  %match.cmp114 = icmp eq i64 %tag, %ctag113, !dbg !18
  br i1 %match.cmp114, label %match.arm109, label %match.next115, !dbg !18

match.arm109:                                     ; preds = %match.next100
  %subj.ptr2116 = inttoptr i64 %v.i64 to ptr, !dbg !18
  %pay.ptr117 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2116, i32 0, i32 1, !dbg !18
  %payload118 = load i64, ptr %pay.ptr117, align 8, !dbg !18
  %self119 = load i64, ptr %self, align 8, !dbg !19
  %a.ptr120 = inttoptr i64 %self119 to ptr, !dbg !19
  %a.ptr121 = inttoptr i64 %payload118 to ptr, !dbg !19
  %call122 = call i64 @Lowerer.lower_field(ptr %a.ptr120, ptr %a.ptr121), !dbg !19
  %ret.ptr123 = inttoptr i64 %call122 to ptr, !dbg !19
  ret ptr %ret.ptr123, !dbg !19

match.next115:                                    ; preds = %match.next100
  %ctor.ptr125 = call ptr @Expr.Index(), !dbg !19
  %ctag.ptr126 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr125, i32 0, i32 0, !dbg !19
  %ctag.i8127 = load i8, ptr %ctag.ptr126, align 1, !dbg !19
  %ctag128 = zext i8 %ctag.i8127 to i64, !dbg !19
  %match.cmp129 = icmp eq i64 %tag, %ctag128, !dbg !19
  br i1 %match.cmp129, label %match.arm124, label %match.next130, !dbg !19

match.arm124:                                     ; preds = %match.next115
  %subj.ptr2131 = inttoptr i64 %v.i64 to ptr, !dbg !19
  %pay.ptr132 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2131, i32 0, i32 1, !dbg !19
  %payload133 = load i64, ptr %pay.ptr132, align 8, !dbg !19
  %self134 = load i64, ptr %self, align 8, !dbg !20
  %a.ptr135 = inttoptr i64 %self134 to ptr, !dbg !20
  %a.ptr136 = inttoptr i64 %payload133 to ptr, !dbg !20
  %call137 = call i64 @Lowerer.lower_index(ptr %a.ptr135, ptr %a.ptr136), !dbg !20
  %ret.ptr138 = inttoptr i64 %call137 to ptr, !dbg !20
  ret ptr %ret.ptr138, !dbg !20

match.next130:                                    ; preds = %match.next115
  %ctor.ptr140 = call ptr @Expr.Propagate(), !dbg !20
  %ctag.ptr141 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr140, i32 0, i32 0, !dbg !20
  %ctag.i8142 = load i8, ptr %ctag.ptr141, align 1, !dbg !20
  %ctag143 = zext i8 %ctag.i8142 to i64, !dbg !20
  %match.cmp144 = icmp eq i64 %tag, %ctag143, !dbg !20
  br i1 %match.cmp144, label %match.arm139, label %match.next145, !dbg !20

match.arm139:                                     ; preds = %match.next130
  %subj.ptr2146 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr147 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2146, i32 0, i32 1, !dbg !20
  %payload148 = load i64, ptr %pay.ptr147, align 8, !dbg !20
  %self149 = load i64, ptr %self, align 8, !dbg !21
  %a.ptr150 = inttoptr i64 %self149 to ptr, !dbg !21
  %a.ptr151 = inttoptr i64 %payload148 to ptr, !dbg !21
  %call152 = call i64 @Lowerer.lower_propagate(ptr %a.ptr150, ptr %a.ptr151), !dbg !21
  %ret.ptr153 = inttoptr i64 %call152 to ptr, !dbg !21
  ret ptr %ret.ptr153, !dbg !21

match.next145:                                    ; preds = %match.next130
  %ctor.ptr155 = call ptr @Expr.Fallback(), !dbg !21
  %ctag.ptr156 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr155, i32 0, i32 0, !dbg !21
  %ctag.i8157 = load i8, ptr %ctag.ptr156, align 1, !dbg !21
  %ctag158 = zext i8 %ctag.i8157 to i64, !dbg !21
  %match.cmp159 = icmp eq i64 %tag, %ctag158, !dbg !21
  br i1 %match.cmp159, label %match.arm154, label %match.next160, !dbg !21

match.arm154:                                     ; preds = %match.next145
  %subj.ptr2161 = inttoptr i64 %v.i64 to ptr, !dbg !21
  %pay.ptr162 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2161, i32 0, i32 1, !dbg !21
  %payload163 = load i64, ptr %pay.ptr162, align 8, !dbg !21
  %self164 = load i64, ptr %self, align 8, !dbg !22
  %a.ptr165 = inttoptr i64 %self164 to ptr, !dbg !22
  %a.ptr166 = inttoptr i64 %payload163 to ptr, !dbg !22
  %call167 = call i64 @Lowerer.lower_fallback(ptr %a.ptr165, ptr %a.ptr166), !dbg !22
  %ret.ptr168 = inttoptr i64 %call167 to ptr, !dbg !22
  ret ptr %ret.ptr168, !dbg !22

match.next160:                                    ; preds = %match.next145
  %ctor.ptr170 = call ptr @Expr.StructLiteral(), !dbg !22
  %ctag.ptr171 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr170, i32 0, i32 0, !dbg !22
  %ctag.i8172 = load i8, ptr %ctag.ptr171, align 1, !dbg !22
  %ctag173 = zext i8 %ctag.i8172 to i64, !dbg !22
  %match.cmp174 = icmp eq i64 %tag, %ctag173, !dbg !22
  br i1 %match.cmp174, label %match.arm169, label %match.next175, !dbg !22

match.arm169:                                     ; preds = %match.next160
  %subj.ptr2176 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %pay.ptr177 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2176, i32 0, i32 1, !dbg !22
  %payload178 = load i64, ptr %pay.ptr177, align 8, !dbg !22
  %self179 = load i64, ptr %self, align 8, !dbg !23
  %a.ptr180 = inttoptr i64 %self179 to ptr, !dbg !23
  %a.ptr181 = inttoptr i64 %payload178 to ptr, !dbg !23
  %call182 = call i64 @Lowerer.lower_struct_lit(ptr %a.ptr180, ptr %a.ptr181), !dbg !23
  %ret.ptr183 = inttoptr i64 %call182 to ptr, !dbg !23
  ret ptr %ret.ptr183, !dbg !23

match.next175:                                    ; preds = %match.next160
  %ctor.ptr185 = call ptr @Expr.ArrayLiteral(), !dbg !23
  %ctag.ptr186 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr185, i32 0, i32 0, !dbg !23
  %ctag.i8187 = load i8, ptr %ctag.ptr186, align 1, !dbg !23
  %ctag188 = zext i8 %ctag.i8187 to i64, !dbg !23
  %match.cmp189 = icmp eq i64 %tag, %ctag188, !dbg !23
  br i1 %match.cmp189, label %match.arm184, label %match.next190, !dbg !23

match.arm184:                                     ; preds = %match.next175
  %subj.ptr2191 = inttoptr i64 %v.i64 to ptr, !dbg !23
  %pay.ptr192 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2191, i32 0, i32 1, !dbg !23
  %payload193 = load i64, ptr %pay.ptr192, align 8, !dbg !23
  %self194 = load i64, ptr %self, align 8, !dbg !24
  %a.ptr195 = inttoptr i64 %self194 to ptr, !dbg !24
  %a.ptr196 = inttoptr i64 %payload193 to ptr, !dbg !24
  %call197 = call i64 @Lowerer.lower_array_lit(ptr %a.ptr195, ptr %a.ptr196), !dbg !24
  %ret.ptr198 = inttoptr i64 %call197 to ptr, !dbg !24
  ret ptr %ret.ptr198, !dbg !24

match.next190:                                    ; preds = %match.next175
  %ctor.ptr200 = call ptr @Expr.If(), !dbg !24
  %ctag.ptr201 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr200, i32 0, i32 0, !dbg !24
  %ctag.i8202 = load i8, ptr %ctag.ptr201, align 1, !dbg !24
  %ctag203 = zext i8 %ctag.i8202 to i64, !dbg !24
  %match.cmp204 = icmp eq i64 %tag, %ctag203, !dbg !24
  br i1 %match.cmp204, label %match.arm199, label %match.next205, !dbg !24

match.arm199:                                     ; preds = %match.next190
  %subj.ptr2206 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %pay.ptr207 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2206, i32 0, i32 1, !dbg !24
  %payload208 = load i64, ptr %pay.ptr207, align 8, !dbg !24
  %self209 = load i64, ptr %self, align 8, !dbg !25
  %a.ptr210 = inttoptr i64 %self209 to ptr, !dbg !25
  %a.ptr211 = inttoptr i64 %payload208 to ptr, !dbg !25
  %call212 = call i64 @Lowerer.lower_if(ptr %a.ptr210, ptr %a.ptr211), !dbg !25
  %ret.ptr213 = inttoptr i64 %call212 to ptr, !dbg !25
  ret ptr %ret.ptr213, !dbg !25

match.next205:                                    ; preds = %match.next190
  %ctor.ptr215 = call ptr @Expr.Match(), !dbg !25
  %ctag.ptr216 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr215, i32 0, i32 0, !dbg !25
  %ctag.i8217 = load i8, ptr %ctag.ptr216, align 1, !dbg !25
  %ctag218 = zext i8 %ctag.i8217 to i64, !dbg !25
  %match.cmp219 = icmp eq i64 %tag, %ctag218, !dbg !25
  br i1 %match.cmp219, label %match.arm214, label %match.next220, !dbg !25

match.arm214:                                     ; preds = %match.next205
  %subj.ptr2221 = inttoptr i64 %v.i64 to ptr, !dbg !25
  %pay.ptr222 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2221, i32 0, i32 1, !dbg !25
  %payload223 = load i64, ptr %pay.ptr222, align 8, !dbg !25
  %self224 = load i64, ptr %self, align 8, !dbg !26
  %a.ptr225 = inttoptr i64 %self224 to ptr, !dbg !26
  %a.ptr226 = inttoptr i64 %payload223 to ptr, !dbg !26
  %call227 = call i64 @Lowerer.lower_match(ptr %a.ptr225, ptr %a.ptr226), !dbg !26
  %ret.ptr228 = inttoptr i64 %call227 to ptr, !dbg !26
  ret ptr %ret.ptr228, !dbg !26

match.next220:                                    ; preds = %match.next205
  %ctor.ptr230 = call ptr @Expr.Block(), !dbg !26
  %ctag.ptr231 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr230, i32 0, i32 0, !dbg !26
  %ctag.i8232 = load i8, ptr %ctag.ptr231, align 1, !dbg !26
  %ctag233 = zext i8 %ctag.i8232 to i64, !dbg !26
  %match.cmp234 = icmp eq i64 %tag, %ctag233, !dbg !26
  br i1 %match.cmp234, label %match.arm229, label %match.next235, !dbg !26

match.arm229:                                     ; preds = %match.next220
  %subj.ptr2236 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr237 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2236, i32 0, i32 1, !dbg !26
  %payload238 = load i64, ptr %pay.ptr237, align 8, !dbg !26
  %self239 = load i64, ptr %self, align 8, !dbg !27
  %call240 = call i64 @Lowerer.lower_block(i64 %self239, i64 %payload238), !dbg !27
  %blk = alloca i64, align 8, !dbg !27
  store i64 %call240, ptr %blk, align 8, !dbg !27
    #dbg_declare(ptr %blk, !6, !DIExpression(), !28)
  %enum.ptr = call ptr @HirExpr.Block(i64 %call240), !dbg !29
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !29
  %ret.ptr241 = inttoptr i64 %enum.i64 to ptr, !dbg !29
  ret ptr %ret.ptr241, !dbg !29

match.next235:                                    ; preds = %match.next220
  %ctor.ptr243 = call ptr @Expr.Unsafe(), !dbg !29
  %ctag.ptr244 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr243, i32 0, i32 0, !dbg !29
  %ctag.i8245 = load i8, ptr %ctag.ptr244, align 1, !dbg !29
  %ctag246 = zext i8 %ctag.i8245 to i64, !dbg !29
  %match.cmp247 = icmp eq i64 %tag, %ctag246, !dbg !29
  br i1 %match.cmp247, label %match.arm242, label %match.next248, !dbg !29

match.arm242:                                     ; preds = %match.next235
  %subj.ptr2249 = inttoptr i64 %v.i64 to ptr, !dbg !29
  %pay.ptr250 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2249, i32 0, i32 1, !dbg !29
  %payload251 = load i64, ptr %pay.ptr250, align 8, !dbg !29
  %call252 = call i64 @UnsafeExpr.__field_get_body(i64 %payload251), !dbg !30
  %body = alloca i64, align 8, !dbg !30
  store i64 %call252, ptr %body, align 8, !dbg !30
    #dbg_declare(ptr %body, !8, !DIExpression(), !31)
  %self253 = load i64, ptr %self, align 8, !dbg !32
  %call254 = call i64 @Lowerer.lower_block(i64 %self253, i64 %call252), !dbg !32
  %blk255 = alloca i64, align 8, !dbg !32
  store i64 %call254, ptr %blk255, align 8, !dbg !32
    #dbg_declare(ptr %blk255, !9, !DIExpression(), !33)
  %enum.ptr256 = call ptr @HirExpr.Block(i64 %call254), !dbg !34
  %enum.i64257 = ptrtoint ptr %enum.ptr256 to i64, !dbg !34
  %ret.ptr258 = inttoptr i64 %enum.i64257 to ptr, !dbg !34
  ret ptr %ret.ptr258, !dbg !34

match.next248:                                    ; preds = %match.next235
  %ctor.ptr260 = call ptr @Expr.Range(), !dbg !34
  %ctag.ptr261 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr260, i32 0, i32 0, !dbg !34
  %ctag.i8262 = load i8, ptr %ctag.ptr261, align 1, !dbg !34
  %ctag263 = zext i8 %ctag.i8262 to i64, !dbg !34
  %match.cmp264 = icmp eq i64 %tag, %ctag263, !dbg !34
  br i1 %match.cmp264, label %match.arm259, label %match.next265, !dbg !34

match.arm259:                                     ; preds = %match.next248
  %subj.ptr2266 = inttoptr i64 %v.i64 to ptr, !dbg !34
  %pay.ptr267 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2266, i32 0, i32 1, !dbg !34
  %payload268 = load i64, ptr %pay.ptr267, align 8, !dbg !34
  %self269 = load i64, ptr %self, align 8, !dbg !35
  %a.ptr270 = inttoptr i64 %self269 to ptr, !dbg !35
  %a.ptr271 = inttoptr i64 %payload268 to ptr, !dbg !35
  %call272 = call i64 @Lowerer.lower_range(ptr %a.ptr270, ptr %a.ptr271), !dbg !35
  %ret.ptr273 = inttoptr i64 %call272 to ptr, !dbg !35
  ret ptr %ret.ptr273, !dbg !35

match.next265:                                    ; preds = %match.next248
  %ctor.ptr275 = call ptr @Expr.Closure(), !dbg !35
  %ctag.ptr276 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr275, i32 0, i32 0, !dbg !35
  %ctag.i8277 = load i8, ptr %ctag.ptr276, align 1, !dbg !35
  %ctag278 = zext i8 %ctag.i8277 to i64, !dbg !35
  %match.cmp279 = icmp eq i64 %tag, %ctag278, !dbg !35
  br i1 %match.cmp279, label %match.arm274, label %match.next280, !dbg !35

match.arm274:                                     ; preds = %match.next265
  %subj.ptr2281 = inttoptr i64 %v.i64 to ptr, !dbg !35
  %pay.ptr282 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2281, i32 0, i32 1, !dbg !35
  %payload283 = load i64, ptr %pay.ptr282, align 8, !dbg !35
  %self284 = load i64, ptr %self, align 8, !dbg !36
  %a.ptr285 = inttoptr i64 %self284 to ptr, !dbg !36
  %a.ptr286 = inttoptr i64 %payload283 to ptr, !dbg !36
  %call287 = call i64 @Lowerer.lower_closure(ptr %a.ptr285, ptr %a.ptr286), !dbg !36
  %ret.ptr288 = inttoptr i64 %call287 to ptr, !dbg !36
  ret ptr %ret.ptr288, !dbg !36

match.next280:                                    ; preds = %match.next265
  %ctor.ptr290 = call ptr @Expr.Slice(), !dbg !36
  %ctag.ptr291 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr290, i32 0, i32 0, !dbg !36
  %ctag.i8292 = load i8, ptr %ctag.ptr291, align 1, !dbg !36
  %ctag293 = zext i8 %ctag.i8292 to i64, !dbg !36
  %match.cmp294 = icmp eq i64 %tag, %ctag293, !dbg !36
  br i1 %match.cmp294, label %match.arm289, label %match.next295, !dbg !36

match.arm289:                                     ; preds = %match.next280
  %subj.ptr2296 = inttoptr i64 %v.i64 to ptr, !dbg !36
  %pay.ptr297 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2296, i32 0, i32 1, !dbg !36
  %payload298 = load i64, ptr %pay.ptr297, align 8, !dbg !36
  %self299 = load i64, ptr %self, align 8, !dbg !36
  %xm.ptr = inttoptr i64 %payload298 to ptr, !dbg !36
  %fget = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr), !dbg !36
  %call300 = call i64 @Lowerer.error(i64 %self299, i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !36
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !37
  %xm.ptr301 = inttoptr i64 %payload298 to ptr, !dbg !37
  %fget302 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr301), !dbg !37
  %call303 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64, i64 %fget302), !dbg !37
  %ret.ptr304 = inttoptr i64 %call303 to ptr, !dbg !37
  ret ptr %ret.ptr304, !dbg !37

match.next295:                                    ; preds = %match.next280
  %ctor.ptr306 = call ptr @Expr.Spread(), !dbg !37
  %ctag.ptr307 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr306, i32 0, i32 0, !dbg !37
  %ctag.i8308 = load i8, ptr %ctag.ptr307, align 1, !dbg !37
  %ctag309 = zext i8 %ctag.i8308 to i64, !dbg !37
  %match.cmp310 = icmp eq i64 %tag, %ctag309, !dbg !37
  br i1 %match.cmp310, label %match.arm305, label %match.next311, !dbg !37

match.arm305:                                     ; preds = %match.next295
  %subj.ptr2312 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr313 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2312, i32 0, i32 1, !dbg !37
  %payload314 = load i64, ptr %pay.ptr313, align 8, !dbg !37
  %self315 = load i64, ptr %self, align 8, !dbg !37
  %xm.ptr316 = inttoptr i64 %payload314 to ptr, !dbg !37
  %fget317 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr316), !dbg !37
  %call318 = call i64 @Lowerer.error(i64 %self315, i64 %fget317, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !37
  %TYPE_I64319 = load i64, ptr @TYPE_I64, align 8, !dbg !38
  %xm.ptr320 = inttoptr i64 %payload314 to ptr, !dbg !38
  %fget321 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr320), !dbg !38
  %call322 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64319, i64 %fget321), !dbg !38
  %ret.ptr323 = inttoptr i64 %call322 to ptr, !dbg !38
  ret ptr %ret.ptr323, !dbg !38

match.next311:                                    ; preds = %match.next295
  %ctor.ptr325 = call ptr @Expr.BitSlice(), !dbg !38
  %ctag.ptr326 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr325, i32 0, i32 0, !dbg !38
  %ctag.i8327 = load i8, ptr %ctag.ptr326, align 1, !dbg !38
  %ctag328 = zext i8 %ctag.i8327 to i64, !dbg !38
  %match.cmp329 = icmp eq i64 %tag, %ctag328, !dbg !38
  br i1 %match.cmp329, label %match.arm324, label %match.end, !dbg !38

match.arm324:                                     ; preds = %match.next311
  %subj.ptr2330 = inttoptr i64 %v.i64 to ptr, !dbg !38
  %pay.ptr331 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2330, i32 0, i32 1, !dbg !38
  %payload332 = load i64, ptr %pay.ptr331, align 8, !dbg !38
  %self333 = load i64, ptr %self, align 8, !dbg !38
  %xm.ptr334 = inttoptr i64 %payload332 to ptr, !dbg !38
  %fget335 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr334), !dbg !38
  %a.ptr336 = inttoptr i64 %self333 to ptr, !dbg !38
  %a.ptr337 = inttoptr i64 %fget335 to ptr, !dbg !38
  %call338 = call ptr @Lowerer.lower_expr(ptr %a.ptr336, ptr %a.ptr337), !dbg !38
  %r.nat = ptrtoint ptr %call338 to i64, !dbg !38
  %self339 = load i64, ptr %self, align 8, !dbg !38
  %xm.ptr340 = inttoptr i64 %payload332 to ptr, !dbg !38
  %fget341 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr340), !dbg !38
  %a.ptr342 = inttoptr i64 %self339 to ptr, !dbg !38
  %a.ptr343 = inttoptr i64 %fget341 to ptr, !dbg !38
  %call344 = call ptr @Lowerer.lower_expr(ptr %a.ptr342, ptr %a.ptr343), !dbg !38
  %r.nat345 = ptrtoint ptr %call344 to i64, !dbg !38
  %self346 = load i64, ptr %self, align 8, !dbg !38
  %xm.ptr347 = inttoptr i64 %payload332 to ptr, !dbg !38
  %fget348 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr347), !dbg !38
  %a.ptr349 = inttoptr i64 %self346 to ptr, !dbg !38
  %a.ptr350 = inttoptr i64 %fget348 to ptr, !dbg !38
  %call351 = call ptr @Lowerer.lower_expr(ptr %a.ptr349, ptr %a.ptr350), !dbg !38
  %r.nat352 = ptrtoint ptr %call351 to i64, !dbg !38
  %TYPE_I64353 = load i64, ptr @TYPE_I64, align 8, !dbg !10
  %xm.ptr354 = inttoptr i64 %payload332 to ptr, !dbg !10
  %fget355 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr354), !dbg !10
  %call356 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64353, i64 %fget355), !dbg !10
  %ret.ptr357 = inttoptr i64 %call356 to ptr, !dbg !10
  ret ptr %ret.ptr357, !dbg !10
}

declare i64 @Expr.Ident()

define i64 @Lowerer.lower_ident(ptr %0, ptr %1) !dbg !39 {
entry:
  %self = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %self, align 8, !dbg !10
  %e = alloca ptr, align 8, !dbg !10
  store ptr %1, ptr %e, align 8, !dbg !10
  %id = alloca i64, align 8, !dbg !42
  %self1 = load i64, ptr %self, align 8, !dbg !42
  %e2 = load i64, ptr %e, align 8, !dbg !42
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !42
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !42
  %call = call i64 @Lowerer.resolve_name(i64 %self1, i64 %fget), !dbg !42
  store i64 %call, ptr %id, align 8, !dbg !42
    #dbg_declare(ptr %id, !41, !DIExpression(), !43)
  %id3 = load i64, ptr %id, align 8, !dbg !42
  %eq = icmp eq i64 %id3, 0, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !44
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !44
  store i64 %call5, ptr %id, align 8, !dbg !44
  br label %merge, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !44
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %e6 = load i64, ptr %e, align 8, !dbg !45
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !45
  %fget8 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr7), !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %fget8, ptr %field, align 8, !dbg !45
  %id9 = load i64, ptr %id, align 8, !dbg !45
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %id9, ptr %field10, align 8, !dbg !45
  %e11 = load i64, ptr %e, align 8, !dbg !45
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !45
  %fget13 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr12), !dbg !45
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 %fget13, ptr %field14, align 8, !dbg !45
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !45
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %enum.ptr = call ptr @HirExpr.Ident(i64 %struct.i64), !dbg !45
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !45
  ret i64 %enum.i64, !dbg !45
}

declare i64 @Expr.IntLit()

define i64 @Lowerer.lower_int_lit(ptr %0, ptr %1) !dbg !46 {
entry:
  %self = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %self, align 8, !dbg !45
  %e = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %e, align 8, !dbg !45
  %e1 = load i64, ptr %e, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !49
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !49
  %call = call i64 @parse_int_literal(i64 %fget), !dbg !49
  %val = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %val, align 8, !dbg !49
    #dbg_declare(ptr %val, !48, !DIExpression(), !50)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !51
  %e2 = load i64, ptr %e, align 8, !dbg !51
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !51
  %fget4 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !51
  %call5 = call i64 @hir_int_lit(i64 %call, i64 %TYPE_I64, i64 %fget4), !dbg !51
  ret i64 %call5, !dbg !51
}

declare i64 @Expr.FloatLit()

define i64 @Lowerer.lower_float_lit(ptr %0, ptr %1) !dbg !52 {
entry:
  %self = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %self, align 8, !dbg !51
  %e = alloca ptr, align 8, !dbg !51
  store ptr %1, ptr %e, align 8, !dbg !51
  %e1 = load i64, ptr %e, align 8, !dbg !55
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !55
  %fget = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr), !dbg !55
  %call = call i64 @parse_float_literal(i64 %fget), !dbg !55
  %val = alloca i64, align 8, !dbg !55
  store i64 %call, ptr %val, align 8, !dbg !55
    #dbg_declare(ptr %val, !54, !DIExpression(), !56)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !57
  %e2 = load i64, ptr %e, align 8, !dbg !57
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !57
  %fget4 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !57
  %call5 = call i64 @hir_float_lit(i64 %call, i64 %TYPE_F64, i64 %fget4), !dbg !57
  ret i64 %call5, !dbg !57
}

declare i64 @Expr.StringLit()

define i64 @Lowerer.lower_string_lit(ptr %0, ptr %1) !dbg !58 {
entry:
  %self = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %self, align 8, !dbg !57
  %e = alloca ptr, align 8, !dbg !57
  store ptr %1, ptr %e, align 8, !dbg !57
  %e1 = load i64, ptr %e, align 8, !dbg !59
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !59
  %fget = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr), !dbg !59
  %e2 = load i64, ptr %e, align 8, !dbg !59
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !59
  %fget4 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !59
  %call = call i64 @hir_string_lit(i64 %fget, i64 %fget4), !dbg !59
  ret i64 %call, !dbg !59
}

declare i64 @Expr.BoolLit()

define i64 @Lowerer.lower_bool_lit(ptr %0, ptr %1) !dbg !60 {
entry:
  %self = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %self, align 8, !dbg !59
  %e = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %e, align 8, !dbg !59
  %e1 = load i64, ptr %e, align 8, !dbg !61
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !61
  %fget = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr), !dbg !61
  %e2 = load i64, ptr %e, align 8, !dbg !61
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !61
  %fget4 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !61
  %call = call i64 @hir_bool_lit(i64 %fget, i64 %fget4), !dbg !61
  ret i64 %call, !dbg !61
}

declare i64 @Expr.Binary()

define i64 @Lowerer.lower_binary(ptr %0, ptr %1) !dbg !62 {
entry:
  %self = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %self, align 8, !dbg !61
  %e = alloca ptr, align 8, !dbg !61
  store ptr %1, ptr %e, align 8, !dbg !61
  %self1 = load i64, ptr %self, align 8, !dbg !67
  %e2 = load i64, ptr %e, align 8, !dbg !67
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !67
  %fget = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr), !dbg !67
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !67
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !67
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !67
  %r.nat = ptrtoint ptr %call to i64, !dbg !67
  %left = alloca i64, align 8, !dbg !67
  store i64 %r.nat, ptr %left, align 8, !dbg !67
    #dbg_declare(ptr %left, !64, !DIExpression(), !68)
  %self4 = load i64, ptr %self, align 8, !dbg !69
  %e5 = load i64, ptr %e, align 8, !dbg !69
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !69
  %fget7 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr6), !dbg !69
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !69
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !69
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !69
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !69
  %right = alloca i64, align 8, !dbg !69
  store i64 %r.nat11, ptr %right, align 8, !dbg !69
    #dbg_declare(ptr %right, !65, !DIExpression(), !70)
  %call12 = call i64 @hir_expr_type(i64 %r.nat), !dbg !71
  %typ = alloca i64, align 8, !dbg !71
  store i64 %call12, ptr %typ, align 8, !dbg !71
    #dbg_declare(ptr %typ, !66, !DIExpression(), !72)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 %r.nat, ptr %field, align 8, !dbg !73
  %e13 = load i64, ptr %e, align 8, !dbg !73
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !73
  %fget15 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr14), !dbg !73
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 %fget15, ptr %field16, align 8, !dbg !73
  %e17 = load i64, ptr %e, align 8, !dbg !73
  %xm.ptr18 = inttoptr i64 %e17 to ptr, !dbg !73
  %fget19 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr18), !dbg !73
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 %fget19, ptr %field20, align 8, !dbg !73
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !73
  store i64 %r.nat11, ptr %field21, align 8, !dbg !73
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !73
  store i64 %call12, ptr %field22, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !73
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !73
  ret i64 %enum.i64, !dbg !73
}

declare i64 @Expr.Unary()

define i64 @Lowerer.lower_unary(ptr %0, ptr %1) !dbg !74 {
entry:
  %self = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %self, align 8, !dbg !73
  %e = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %e, align 8, !dbg !73
  %self1 = load i64, ptr %self, align 8, !dbg !78
  %e2 = load i64, ptr %e, align 8, !dbg !78
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !78
  %fget = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr), !dbg !78
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !78
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !78
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !78
  %r.nat = ptrtoint ptr %call to i64, !dbg !78
  %operand = alloca i64, align 8, !dbg !78
  store i64 %r.nat, ptr %operand, align 8, !dbg !78
    #dbg_declare(ptr %operand, !76, !DIExpression(), !79)
  %call4 = call i64 @hir_expr_type(i64 %r.nat), !dbg !80
  %typ = alloca i64, align 8, !dbg !80
  store i64 %call4, ptr %typ, align 8, !dbg !80
    #dbg_declare(ptr %typ, !77, !DIExpression(), !81)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %e5 = load i64, ptr %e, align 8, !dbg !82
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !82
  %fget7 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr6), !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !82
  store i64 %fget7, ptr %field, align 8, !dbg !82
  %e8 = load i64, ptr %e, align 8, !dbg !82
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !82
  %fget10 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr9), !dbg !82
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !82
  store i64 %fget10, ptr %field11, align 8, !dbg !82
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !82
  store i64 %r.nat, ptr %field12, align 8, !dbg !82
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !82
  store i64 %call4, ptr %field13, align 8, !dbg !82
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !82
  %enum.ptr = call ptr @HirExpr.Unary(i64 %struct.i64), !dbg !82
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !82
  ret i64 %enum.i64, !dbg !82
}

declare i64 @Expr.Call()

define i64 @Lowerer.lower_call(ptr %0, ptr %1) !dbg !83 {
entry:
  %self = alloca ptr, align 8, !dbg !82
  store ptr %0, ptr %self, align 8, !dbg !82
  %e = alloca ptr, align 8, !dbg !82
  store ptr %1, ptr %e, align 8, !dbg !82
  %self1 = load i64, ptr %self, align 8, !dbg !87
  %e2 = load i64, ptr %e, align 8, !dbg !87
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !87
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !87
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !87
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !87
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !87
  %r.nat = ptrtoint ptr %call to i64, !dbg !87
  %func = alloca i64, align 8, !dbg !87
  store i64 %r.nat, ptr %func, align 8, !dbg !87
    #dbg_declare(ptr %func, !85, !DIExpression(), !88)
  %args = alloca i64, align 8, !dbg !89
  %call4 = call i64 @List.new(), !dbg !89
  store i64 %call4, ptr %args, align 8, !dbg !89
    #dbg_declare(ptr %args, !86, !DIExpression(), !90)
  %e5 = load i64, ptr %e, align 8, !dbg !91
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !91
  %fget7 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr6), !dbg !91
  %len = call i64 @List.len(i64 %fget7), !dbg !91
  %__iter_i = alloca i64, align 8, !dbg !91
  %a = alloca i64, align 8, !dbg !91
  store i64 0, ptr %__iter_i, align 8, !dbg !91
  br label %iter.cond, !dbg !91

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !91
  %cmp = icmp slt i64 %i, %len, !dbg !91
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !91

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !91
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !91
  store i64 %elem, ptr %a, align 8, !dbg !91
  %args8 = load i64, ptr %args, align 8, !dbg !91
  %self9 = load i64, ptr %self, align 8, !dbg !91
  %a10 = load i64, ptr %a, align 8, !dbg !91
  %a.ptr11 = inttoptr i64 %self9 to ptr, !dbg !91
  %a.ptr12 = inttoptr i64 %a10 to ptr, !dbg !91
  %call13 = call ptr @Lowerer.lower_expr(ptr %a.ptr11, ptr %a.ptr12), !dbg !91
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !91
  %call15 = call i64 @List.push(i64 %args8, i64 %r.nat14), !dbg !91
  br label %iter.inc, !dbg !91

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !91
  %i.next = add i64 %i.inc, 1, !dbg !91
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !91
  br label %iter.cond, !dbg !91

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !92
  store i64 %r.nat, ptr %field, align 8, !dbg !92
  %e16 = load i64, ptr %e, align 8, !dbg !92
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !92
  %fget18 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr17), !dbg !92
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !92
  store i64 %fget18, ptr %field19, align 8, !dbg !92
  %args20 = load i64, ptr %args, align 8, !dbg !92
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !92
  store i64 %args20, ptr %field21, align 8, !dbg !92
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !92
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !92
  store i64 %TYPE_VOID, ptr %field22, align 8, !dbg !92
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !92
  %enum.ptr = call ptr @HirExpr.Call(i64 %struct.i64), !dbg !92
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !92
  ret i64 %enum.i64, !dbg !92
}

declare i64 @Expr.Field()

define i64 @Lowerer.lower_field(ptr %0, ptr %1) !dbg !93 {
entry:
  %self = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %self, align 8, !dbg !92
  %e = alloca ptr, align 8, !dbg !92
  store ptr %1, ptr %e, align 8, !dbg !92
  %self1 = load i64, ptr %self, align 8, !dbg !96
  %e2 = load i64, ptr %e, align 8, !dbg !96
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !96
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !96
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !96
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !96
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !96
  %r.nat = ptrtoint ptr %call to i64, !dbg !96
  %obj = alloca i64, align 8, !dbg !96
  store i64 %r.nat, ptr %obj, align 8, !dbg !96
    #dbg_declare(ptr %obj, !95, !DIExpression(), !97)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !98
  store i64 %r.nat, ptr %field, align 8, !dbg !98
  %e4 = load i64, ptr %e, align 8, !dbg !98
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !98
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !98
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !98
  store i64 %fget6, ptr %field7, align 8, !dbg !98
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !98
  store i64 0, ptr %field8, align 8, !dbg !98
  %e9 = load i64, ptr %e, align 8, !dbg !98
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !98
  %fget11 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr10), !dbg !98
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !98
  store i64 %fget11, ptr %field12, align 8, !dbg !98
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !98
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !98
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !98
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !98
  %enum.ptr = call ptr @HirExpr.FieldAccess(i64 %struct.i64), !dbg !98
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !98
  ret i64 %enum.i64, !dbg !98
}

declare i64 @Expr.Index()

define i64 @Lowerer.lower_index(ptr %0, ptr %1) !dbg !99 {
entry:
  %self = alloca ptr, align 8, !dbg !98
  store ptr %0, ptr %self, align 8, !dbg !98
  %e = alloca ptr, align 8, !dbg !98
  store ptr %1, ptr %e, align 8, !dbg !98
  %self1 = load i64, ptr %self, align 8, !dbg !103
  %e2 = load i64, ptr %e, align 8, !dbg !103
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !103
  %fget = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr), !dbg !103
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !103
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !103
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !103
  %r.nat = ptrtoint ptr %call to i64, !dbg !103
  %obj = alloca i64, align 8, !dbg !103
  store i64 %r.nat, ptr %obj, align 8, !dbg !103
    #dbg_declare(ptr %obj, !101, !DIExpression(), !104)
  %self4 = load i64, ptr %self, align 8, !dbg !105
  %e5 = load i64, ptr %e, align 8, !dbg !105
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !105
  %fget7 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr6), !dbg !105
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !105
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !105
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !105
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !105
  %idx = alloca i64, align 8, !dbg !105
  store i64 %r.nat11, ptr %idx, align 8, !dbg !105
    #dbg_declare(ptr %idx, !102, !DIExpression(), !106)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !107
  store i64 %r.nat, ptr %field, align 8, !dbg !107
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !107
  store i64 %r.nat11, ptr %field12, align 8, !dbg !107
  %e13 = load i64, ptr %e, align 8, !dbg !107
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !107
  %fget15 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr14), !dbg !107
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !107
  store i64 %fget15, ptr %field16, align 8, !dbg !107
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !107
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !107
  store i64 %TYPE_VOID, ptr %field17, align 8, !dbg !107
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !107
  %enum.ptr = call ptr @HirExpr.Index(i64 %struct.i64), !dbg !107
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !107
  ret i64 %enum.i64, !dbg !107
}

declare i64 @Expr.Propagate()

define i64 @Lowerer.lower_propagate(ptr %0, ptr %1) !dbg !108 {
entry:
  %self = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %self, align 8, !dbg !124
  %e = alloca ptr, align 8, !dbg !124
  store ptr %1, ptr %e, align 8, !dbg !124
  %self1 = load i64, ptr %self, align 8, !dbg !133
  %e2 = load i64, ptr %e, align 8, !dbg !133
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !133
  %fget = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr), !dbg !133
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !133
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !133
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !133
  %r.nat = ptrtoint ptr %call to i64, !dbg !133
  %inner = alloca i64, align 8, !dbg !133
  store i64 %r.nat, ptr %inner, align 8, !dbg !133
    #dbg_declare(ptr %inner, !110, !DIExpression(), !134)
  %self4 = load i64, ptr %self, align 8, !dbg !135
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !135
  %ok_id = alloca i64, align 8, !dbg !135
  store i64 %call5, ptr %ok_id, align 8, !dbg !135
    #dbg_declare(ptr %ok_id, !111, !DIExpression(), !136)
  %self6 = load i64, ptr %self, align 8, !dbg !137
  %call7 = call i64 @Lowerer.next_binding_id(i64 %self6), !dbg !137
  %err_id = alloca i64, align 8, !dbg !137
  store i64 %call7, ptr %err_id, align 8, !dbg !137
    #dbg_declare(ptr %err_id, !112, !DIExpression(), !138)
  %ok_inner = alloca i64, align 8, !dbg !139
  %call8 = call i64 @List.new(), !dbg !139
  store i64 %call8, ptr %ok_inner, align 8, !dbg !139
    #dbg_declare(ptr %ok_inner, !113, !DIExpression(), !140)
  %ok_inner9 = load i64, ptr %ok_inner, align 8, !dbg !139
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !139
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !139
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !139
  store i64 %call5, ptr %field10, align 8, !dbg !139
  %e11 = load i64, ptr %e, align 8, !dbg !139
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !139
  %fget13 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr12), !dbg !139
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !139
  store i64 %fget13, ptr %field14, align 8, !dbg !139
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !139
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !139
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !139
  %call15 = call i64 @List.push(i64 %ok_inner9, i64 %enum.i64), !dbg !139
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !141
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !141
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !141
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !141
  %e19 = load i64, ptr %e, align 8, !dbg !141
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !141
  %fget21 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr20), !dbg !141
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !141
  store i64 %fget21, ptr %field22, align 8, !dbg !141
  %ok_inner23 = load i64, ptr %ok_inner, align 8, !dbg !141
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !141
  store i64 %ok_inner23, ptr %field24, align 8, !dbg !141
  %struct.i6425 = ptrtoint ptr %struct16 to i64, !dbg !141
  %enum.ptr26 = call ptr @HirPattern.Variant(i64 %struct.i6425), !dbg !141
  %enum.i6427 = ptrtoint ptr %enum.ptr26 to i64, !dbg !141
  %ok_pat = alloca i64, align 8, !dbg !141
  store i64 %enum.i6427, ptr %ok_pat, align 8, !dbg !141
    #dbg_declare(ptr %ok_pat, !114, !DIExpression(), !142)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !143
  %e28 = load i64, ptr %e, align 8, !dbg !143
  %xm.ptr29 = inttoptr i64 %e28 to ptr, !dbg !143
  %fget30 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr29), !dbg !143
  %call31 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_VOID, i64 %fget30), !dbg !143
  %ok_body = alloca i64, align 8, !dbg !143
  store i64 %call31, ptr %ok_body, align 8, !dbg !143
    #dbg_declare(ptr %ok_body, !115, !DIExpression(), !144)
  %err_inner = alloca i64, align 8, !dbg !145
  %call32 = call i64 @List.new(), !dbg !145
  store i64 %call32, ptr %err_inner, align 8, !dbg !145
    #dbg_declare(ptr %err_inner, !116, !DIExpression(), !146)
  %err_inner33 = load i64, ptr %err_inner, align 8, !dbg !145
  %struct34 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 0, !dbg !145
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field35, align 8, !dbg !145
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 1, !dbg !145
  store i64 %call7, ptr %field36, align 8, !dbg !145
  %e37 = load i64, ptr %e, align 8, !dbg !145
  %xm.ptr38 = inttoptr i64 %e37 to ptr, !dbg !145
  %fget39 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr38), !dbg !145
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 2, !dbg !145
  store i64 %fget39, ptr %field40, align 8, !dbg !145
  %struct.i6441 = ptrtoint ptr %struct34 to i64, !dbg !145
  %enum.ptr42 = call ptr @HirPattern.Ident(i64 %struct.i6441), !dbg !145
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !145
  %call44 = call i64 @List.push(i64 %err_inner33, i64 %enum.i6443), !dbg !145
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !147
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field46, align 8, !dbg !147
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !147
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field47, align 8, !dbg !147
  %e48 = load i64, ptr %e, align 8, !dbg !147
  %xm.ptr49 = inttoptr i64 %e48 to ptr, !dbg !147
  %fget50 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr49), !dbg !147
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !147
  store i64 %fget50, ptr %field51, align 8, !dbg !147
  %err_inner52 = load i64, ptr %err_inner, align 8, !dbg !147
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 3, !dbg !147
  store i64 %err_inner52, ptr %field53, align 8, !dbg !147
  %struct.i6454 = ptrtoint ptr %struct45 to i64, !dbg !147
  %enum.ptr55 = call ptr @HirPattern.Variant(i64 %struct.i6454), !dbg !147
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !147
  %err_pat = alloca i64, align 8, !dbg !147
  store i64 %enum.i6456, ptr %err_pat, align 8, !dbg !147
    #dbg_declare(ptr %err_pat, !117, !DIExpression(), !148)
  %TYPE_VOID57 = load i64, ptr @TYPE_VOID, align 8, !dbg !149
  %e58 = load i64, ptr %e, align 8, !dbg !149
  %xm.ptr59 = inttoptr i64 %e58 to ptr, !dbg !149
  %fget60 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr59), !dbg !149
  %call61 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call7, i64 %TYPE_VOID57, i64 %fget60), !dbg !149
  %err_ref = alloca i64, align 8, !dbg !149
  store i64 %call61, ptr %err_ref, align 8, !dbg !149
    #dbg_declare(ptr %err_ref, !118, !DIExpression(), !150)
  %err_args = alloca i64, align 8, !dbg !151
  %call62 = call i64 @List.new(), !dbg !151
  store i64 %call62, ptr %err_args, align 8, !dbg !151
    #dbg_declare(ptr %err_args, !119, !DIExpression(), !152)
  %err_args63 = load i64, ptr %err_args, align 8, !dbg !151
  %call64 = call i64 @List.push(i64 %err_args63, i64 %call61), !dbg !151
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %TYPE_VOID66 = load i64, ptr @TYPE_VOID, align 8, !dbg !153
  %e67 = load i64, ptr %e, align 8, !dbg !153
  %xm.ptr68 = inttoptr i64 %e67 to ptr, !dbg !153
  %fget69 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr68), !dbg !153
  %call70 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 0, i64 %TYPE_VOID66, i64 %fget69), !dbg !153
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !153
  store i64 %call70, ptr %field71, align 8, !dbg !153
  %e72 = load i64, ptr %e, align 8, !dbg !153
  %xm.ptr73 = inttoptr i64 %e72 to ptr, !dbg !153
  %fget74 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr73), !dbg !153
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !153
  store i64 %fget74, ptr %field75, align 8, !dbg !153
  %err_args76 = load i64, ptr %err_args, align 8, !dbg !153
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !153
  store i64 %err_args76, ptr %field77, align 8, !dbg !153
  %TYPE_VOID78 = load i64, ptr @TYPE_VOID, align 8, !dbg !153
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !153
  store i64 %TYPE_VOID78, ptr %field79, align 8, !dbg !153
  %struct.i6480 = ptrtoint ptr %struct65 to i64, !dbg !153
  %enum.ptr81 = call ptr @HirExpr.Call(i64 %struct.i6480), !dbg !153
  %enum.i6482 = ptrtoint ptr %enum.ptr81 to i64, !dbg !153
  %err_wrap = alloca i64, align 8, !dbg !153
  store i64 %enum.i6482, ptr %err_wrap, align 8, !dbg !153
    #dbg_declare(ptr %err_wrap, !120, !DIExpression(), !154)
  %err_stmts = alloca i64, align 8, !dbg !155
  %call83 = call i64 @List.new(), !dbg !155
  store i64 %call83, ptr %err_stmts, align 8, !dbg !155
    #dbg_declare(ptr %err_stmts, !121, !DIExpression(), !156)
  %err_stmts84 = load i64, ptr %err_stmts, align 8, !dbg !155
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !155
  %e86 = load i64, ptr %e, align 8, !dbg !155
  %xm.ptr87 = inttoptr i64 %e86 to ptr, !dbg !155
  %fget88 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr87), !dbg !155
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !155
  store i64 %fget88, ptr %field89, align 8, !dbg !155
  %tag = call i64 @Option.Some(), !dbg !155
  %shl = shl i64 %enum.i6482, 8, !dbg !155
  %enum = or i64 %shl, %tag, !dbg !155
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !155
  store i64 %enum, ptr %field90, align 8, !dbg !155
  %struct.i6491 = ptrtoint ptr %struct85 to i64, !dbg !155
  %enum.ptr92 = call ptr @HirStmt.Return(i64 %struct.i6491), !dbg !155
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !155
  %call94 = call i64 @List.push(i64 %err_stmts84, i64 %enum.i6493), !dbg !155
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !157
  %e96 = load i64, ptr %e, align 8, !dbg !157
  %xm.ptr97 = inttoptr i64 %e96 to ptr, !dbg !157
  %fget98 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr97), !dbg !157
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !157
  store i64 %fget98, ptr %field99, align 8, !dbg !157
  %err_stmts100 = load i64, ptr %err_stmts, align 8, !dbg !157
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !157
  store i64 %err_stmts100, ptr %field101, align 8, !dbg !157
  %etag = call i64 @Option.None(), !dbg !157
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !157
  store i64 %etag, ptr %field102, align 8, !dbg !157
  %TYPE_VOID103 = load i64, ptr @TYPE_VOID, align 8, !dbg !157
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 3, !dbg !157
  store i64 %TYPE_VOID103, ptr %field104, align 8, !dbg !157
  %struct.i64105 = ptrtoint ptr %struct95 to i64, !dbg !157
  %enum.ptr106 = call ptr @HirExpr.Block(i64 %struct.i64105), !dbg !157
  %enum.i64107 = ptrtoint ptr %enum.ptr106 to i64, !dbg !157
  %err_body = alloca i64, align 8, !dbg !157
  store i64 %enum.i64107, ptr %err_body, align 8, !dbg !157
    #dbg_declare(ptr %err_body, !122, !DIExpression(), !158)
  %arms = alloca i64, align 8, !dbg !159
  %call108 = call i64 @List.new(), !dbg !159
  store i64 %call108, ptr %arms, align 8, !dbg !159
    #dbg_declare(ptr %arms, !123, !DIExpression(), !160)
  %arms109 = load i64, ptr %arms, align 8, !dbg !159
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !159
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !159
  store i64 %enum.i6427, ptr %field111, align 8, !dbg !159
  %e112 = load i64, ptr %e, align 8, !dbg !159
  %xm.ptr113 = inttoptr i64 %e112 to ptr, !dbg !159
  %fget114 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr113), !dbg !159
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !159
  store i64 %fget114, ptr %field115, align 8, !dbg !159
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !159
  store i64 %call31, ptr %field116, align 8, !dbg !159
  %struct.i64117 = ptrtoint ptr %struct110 to i64, !dbg !159
  %call118 = call i64 @List.push(i64 %arms109, i64 %struct.i64117), !dbg !159
  %arms119 = load i64, ptr %arms, align 8, !dbg !159
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !159
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !159
  store i64 %enum.i6456, ptr %field121, align 8, !dbg !159
  %e122 = load i64, ptr %e, align 8, !dbg !159
  %xm.ptr123 = inttoptr i64 %e122 to ptr, !dbg !159
  %fget124 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr123), !dbg !159
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !159
  store i64 %fget124, ptr %field125, align 8, !dbg !159
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !159
  store i64 %enum.i64107, ptr %field126, align 8, !dbg !159
  %struct.i64127 = ptrtoint ptr %struct120 to i64, !dbg !159
  %call128 = call i64 @List.push(i64 %arms119, i64 %struct.i64127), !dbg !159
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !161
  %e130 = load i64, ptr %e, align 8, !dbg !161
  %xm.ptr131 = inttoptr i64 %e130 to ptr, !dbg !161
  %fget132 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr131), !dbg !161
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !161
  store i64 %fget132, ptr %field133, align 8, !dbg !161
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !161
  store i64 %r.nat, ptr %field134, align 8, !dbg !161
  %arms135 = load i64, ptr %arms, align 8, !dbg !161
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 2, !dbg !161
  store i64 %arms135, ptr %field136, align 8, !dbg !161
  %TYPE_VOID137 = load i64, ptr @TYPE_VOID, align 8, !dbg !161
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 3, !dbg !161
  store i64 %TYPE_VOID137, ptr %field138, align 8, !dbg !161
  %struct.i64139 = ptrtoint ptr %struct129 to i64, !dbg !161
  %enum.ptr140 = call ptr @HirExpr.Match(i64 %struct.i64139), !dbg !161
  %enum.i64141 = ptrtoint ptr %enum.ptr140 to i64, !dbg !161
  ret i64 %enum.i64141, !dbg !161
}

declare i64 @Expr.Fallback()

define i64 @Lowerer.lower_fallback(ptr %0, ptr %1) !dbg !162 {
entry:
  %self = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %self, align 8, !dbg !161
  %e = alloca ptr, align 8, !dbg !161
  store ptr %1, ptr %e, align 8, !dbg !161
  %self1 = load i64, ptr %self, align 8, !dbg !166
  %e2 = load i64, ptr %e, align 8, !dbg !166
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !166
  %fget = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr), !dbg !166
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !166
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !166
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !166
  %r.nat = ptrtoint ptr %call to i64, !dbg !166
  %inner = alloca i64, align 8, !dbg !166
  store i64 %r.nat, ptr %inner, align 8, !dbg !166
    #dbg_declare(ptr %inner, !164, !DIExpression(), !167)
  %self4 = load i64, ptr %self, align 8, !dbg !168
  %e5 = load i64, ptr %e, align 8, !dbg !168
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !168
  %fget7 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr6), !dbg !168
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !168
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !168
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !168
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !168
  %default_expr = alloca i64, align 8, !dbg !168
  store i64 %r.nat11, ptr %default_expr, align 8, !dbg !168
    #dbg_declare(ptr %default_expr, !165, !DIExpression(), !169)
  %e12 = load i64, ptr %e, align 8, !dbg !168
  %xm.ptr13 = inttoptr i64 %e12 to ptr, !dbg !168
  %fget14 = call i64 @FallbackExpr.__field_get_is_or(ptr %xm.ptr13), !dbg !168
  %cond = trunc i64 %fget14 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !170
  %e16 = load i64, ptr %e, align 8, !dbg !170
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !170
  %fget18 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr17), !dbg !170
  %a.ptr19 = inttoptr i64 %self15 to ptr, !dbg !170
  %a.ptr20 = inttoptr i64 %r.nat to ptr, !dbg !170
  %a.ptr21 = inttoptr i64 %r.nat11 to ptr, !dbg !170
  %a.ptr22 = inttoptr i64 %fget18 to ptr, !dbg !170
  %call23 = call i64 @Lowerer.build_option_match(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !170
  ret i64 %call23, !dbg !170

else:                                             ; preds = %entry
  br label %merge, !dbg !170

merge:                                            ; preds = %else
  %self24 = load i64, ptr %self, align 8, !dbg !171
  %e25 = load i64, ptr %e, align 8, !dbg !171
  %xm.ptr26 = inttoptr i64 %e25 to ptr, !dbg !171
  %fget27 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr26), !dbg !171
  %a.ptr28 = inttoptr i64 %self24 to ptr, !dbg !171
  %a.ptr29 = inttoptr i64 %r.nat to ptr, !dbg !171
  %a.ptr30 = inttoptr i64 %r.nat11 to ptr, !dbg !171
  %a.ptr31 = inttoptr i64 %fget27 to ptr, !dbg !171
  %call32 = call i64 @Lowerer.build_result_fallback_match(ptr %a.ptr28, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !171
  ret i64 %call32, !dbg !171
}

declare i64 @Expr.StructLiteral()

define i64 @Lowerer.lower_struct_lit(ptr %0, ptr %1) !dbg !172 {
entry:
  %self = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %self, align 8, !dbg !107
  %e = alloca ptr, align 8, !dbg !107
  store ptr %1, ptr %e, align 8, !dbg !107
  %fields = alloca i64, align 8, !dbg !179
  %call = call i64 @List.new(), !dbg !179
  store i64 %call, ptr %fields, align 8, !dbg !179
    #dbg_declare(ptr %fields, !174, !DIExpression(), !180)
  %e1 = load i64, ptr %e, align 8, !dbg !181
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !181
  %fget = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr), !dbg !181
  %len = call i64 @List.len(i64 %fget), !dbg !181
  %__iter_i = alloca i64, align 8, !dbg !181
  %fi = alloca i64, align 8, !dbg !181
  store i64 0, ptr %__iter_i, align 8, !dbg !181
  br label %iter.cond, !dbg !181

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !181
  %cmp = icmp slt i64 %i, %len, !dbg !181
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !181

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !181
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !181
  store i64 %elem, ptr %fi, align 8, !dbg !181
  %fi2 = load i64, ptr %fi, align 8, !dbg !182
  %call3 = call i64 @FieldInit.__field_get_value(i64 %fi2), !dbg !182
  %fi_val = alloca i64, align 8, !dbg !182
  store i64 %call3, ptr %fi_val, align 8, !dbg !182
    #dbg_declare(ptr %fi_val, !175, !DIExpression(), !183)
  %self4 = load i64, ptr %self, align 8, !dbg !184
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !184
  %a.ptr5 = inttoptr i64 %call3 to ptr, !dbg !184
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !184
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !184
  %val = alloca i64, align 8, !dbg !184
  store i64 %r.nat, ptr %val, align 8, !dbg !184
    #dbg_declare(ptr %val, !176, !DIExpression(), !185)
  %fi7 = load i64, ptr %fi, align 8, !dbg !186
  %call8 = call i64 @FieldInit.__field_get_name(i64 %fi7), !dbg !186
  %fi_name = alloca i64, align 8, !dbg !186
  store i64 %call8, ptr %fi_name, align 8, !dbg !186
    #dbg_declare(ptr %fi_name, !177, !DIExpression(), !187)
  %fi9 = load i64, ptr %fi, align 8, !dbg !188
  %call10 = call i64 @FieldInit.__field_get_pos(i64 %fi9), !dbg !188
  %fi_pos = alloca i64, align 8, !dbg !188
  store i64 %call10, ptr %fi_pos, align 8, !dbg !188
    #dbg_declare(ptr %fi_pos, !178, !DIExpression(), !189)
  %fields11 = load i64, ptr %fields, align 8, !dbg !188
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !188
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !188
  store i64 %call8, ptr %field, align 8, !dbg !188
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !188
  store i64 %call10, ptr %field12, align 8, !dbg !188
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !188
  store i64 %r.nat, ptr %field13, align 8, !dbg !188
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !188
  %call14 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !188
  br label %iter.inc, !dbg !188

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !188
  %i.next = add i64 %i.inc, 1, !dbg !188
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !188
  br label %iter.cond, !dbg !188

iter.end:                                         ; preds = %iter.cond
  %e15 = load i64, ptr %e, align 8, !dbg !188
  %xm.ptr16 = inttoptr i64 %e15 to ptr, !dbg !188
  %fget17 = call i64 @StructLitExpr.__field_get_spread(ptr %xm.ptr16), !dbg !188
  %match.res = alloca i64, align 8, !dbg !188
  store i64 0, ptr %match.res, align 8, !dbg !188
  %tag = and i64 %fget17, 255, !dbg !188
  %tag.val = call i64 @Option.Some(), !dbg !188
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !188
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !188

match.end:                                        ; preds = %match.arm23, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !188
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !190
  %e27 = load i64, ptr %e, align 8, !dbg !190
  %xm.ptr28 = inttoptr i64 %e27 to ptr, !dbg !190
  %fget29 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr28), !dbg !190
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !190
  store i64 %fget29, ptr %field30, align 8, !dbg !190
  %e31 = load i64, ptr %e, align 8, !dbg !190
  %xm.ptr32 = inttoptr i64 %e31 to ptr, !dbg !190
  %fget33 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr32), !dbg !190
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !190
  store i64 %fget33, ptr %field34, align 8, !dbg !190
  %fields35 = load i64, ptr %fields, align 8, !dbg !190
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !190
  store i64 %fields35, ptr %field36, align 8, !dbg !190
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !190
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !190
  store i64 %TYPE_VOID, ptr %field37, align 8, !dbg !190
  %struct.i6438 = ptrtoint ptr %struct26 to i64, !dbg !190
  %enum.ptr = call ptr @HirExpr.StructLit(i64 %struct.i6438), !dbg !190
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !190
  ret i64 %enum.i64, !dbg !190

match.arm:                                        ; preds = %iter.end
  %payload = ashr i64 %fget17, 8, !dbg !188
  %self18 = load i64, ptr %self, align 8, !dbg !188
  %e19 = load i64, ptr %e, align 8, !dbg !188
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !188
  %fget21 = call i64 @StructLitExpr.__field_get_lb_pos(ptr %xm.ptr20), !dbg !188
  %call22 = call i64 @Lowerer.error(i64 %self18, i64 %fget21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !188
  store i64 %call22, ptr %match.res, align 8, !dbg !188
  br label %match.end, !dbg !188

match.next:                                       ; preds = %iter.end
  %tag.val24 = call i64 @Option.None(), !dbg !188
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !188
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !188

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !188
}

declare i64 @Expr.ArrayLiteral()

define i64 @Lowerer.lower_array_lit(ptr %0, ptr %1) !dbg !191 {
entry:
  %self = alloca ptr, align 8, !dbg !190
  store ptr %0, ptr %self, align 8, !dbg !190
  %e = alloca ptr, align 8, !dbg !190
  store ptr %1, ptr %e, align 8, !dbg !190
  %elems = alloca i64, align 8, !dbg !194
  %call = call i64 @List.new(), !dbg !194
  store i64 %call, ptr %elems, align 8, !dbg !194
    #dbg_declare(ptr %elems, !193, !DIExpression(), !195)
  %e1 = load i64, ptr %e, align 8, !dbg !196
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !196
  %fget = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr), !dbg !196
  %len = call i64 @List.len(i64 %fget), !dbg !196
  %__iter_i = alloca i64, align 8, !dbg !196
  %el = alloca i64, align 8, !dbg !196
  store i64 0, ptr %__iter_i, align 8, !dbg !196
  br label %iter.cond, !dbg !196

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !196
  %cmp = icmp slt i64 %i, %len, !dbg !196
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !196

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !196
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !196
  store i64 %elem, ptr %el, align 8, !dbg !196
  %elems2 = load i64, ptr %elems, align 8, !dbg !196
  %self3 = load i64, ptr %self, align 8, !dbg !196
  %el4 = load i64, ptr %el, align 8, !dbg !196
  %a.ptr = inttoptr i64 %self3 to ptr, !dbg !196
  %a.ptr5 = inttoptr i64 %el4 to ptr, !dbg !196
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !196
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !196
  %call7 = call i64 @List.push(i64 %elems2, i64 %r.nat), !dbg !196
  br label %iter.inc, !dbg !196

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !196
  %i.next = add i64 %i.inc, 1, !dbg !196
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !196
  br label %iter.cond, !dbg !196

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !197
  %e8 = load i64, ptr %e, align 8, !dbg !197
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !197
  %fget10 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr9), !dbg !197
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !197
  store i64 %fget10, ptr %field, align 8, !dbg !197
  %elems11 = load i64, ptr %elems, align 8, !dbg !197
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !197
  store i64 %elems11, ptr %field12, align 8, !dbg !197
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !197
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !197
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !197
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !197
  %enum.ptr = call ptr @HirExpr.ArrayLit(i64 %struct.i64), !dbg !197
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !197
  ret i64 %enum.i64, !dbg !197
}

declare i64 @Expr.If()

define i64 @Lowerer.lower_if(ptr %0, ptr %1) !dbg !198 {
entry:
  %self = alloca ptr, align 8, !dbg !197
  store ptr %0, ptr %self, align 8, !dbg !197
  %e = alloca ptr, align 8, !dbg !197
  store ptr %1, ptr %e, align 8, !dbg !197
  %self1 = load i64, ptr %self, align 8, !dbg !204
  %e2 = load i64, ptr %e, align 8, !dbg !204
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !204
  %fget = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr), !dbg !204
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !204
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !204
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !204
  %r.nat = ptrtoint ptr %call to i64, !dbg !204
  %cond = alloca i64, align 8, !dbg !204
  store i64 %r.nat, ptr %cond, align 8, !dbg !204
    #dbg_declare(ptr %cond, !200, !DIExpression(), !205)
  %self4 = load i64, ptr %self, align 8, !dbg !206
  %e5 = load i64, ptr %e, align 8, !dbg !206
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !206
  %fget7 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr6), !dbg !206
  %call8 = call i64 @Lowerer.lower_block(i64 %self4, i64 %fget7), !dbg !206
  %then_blk = alloca i64, align 8, !dbg !206
  store i64 %call8, ptr %then_blk, align 8, !dbg !206
    #dbg_declare(ptr %then_blk, !201, !DIExpression(), !207)
  %else_br = alloca i64, align 8, !dbg !208
  %etag = call i64 @Option.None(), !dbg !208
  store i64 %etag, ptr %else_br, align 8, !dbg !208
    #dbg_declare(ptr %else_br, !202, !DIExpression(), !209)
  %e9 = load i64, ptr %e, align 8, !dbg !208
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !208
  %fget11 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr10), !dbg !208
  %match.res = alloca i64, align 8, !dbg !208
  store i64 0, ptr %match.res, align 8, !dbg !208
  %tag = and i64 %fget11, 255, !dbg !208
  %tag.val = call i64 @Option.Some(), !dbg !208
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !208
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !208

match.end:                                        ; preds = %match.arm18, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !210
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !211
  %e21 = load i64, ptr %e, align 8, !dbg !211
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !211
  %fget23 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr22), !dbg !211
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !211
  store i64 %fget23, ptr %field, align 8, !dbg !211
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !211
  store i64 %r.nat, ptr %field24, align 8, !dbg !211
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !211
  store i64 %call8, ptr %field25, align 8, !dbg !211
  %else_br26 = load i64, ptr %else_br, align 8, !dbg !211
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !211
  store i64 %else_br26, ptr %field27, align 8, !dbg !211
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !211
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !211
  store i64 %TYPE_VOID, ptr %field28, align 8, !dbg !211
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !211
  %enum.ptr = call ptr @HirExpr.If(i64 %struct.i64), !dbg !211
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !211
  ret i64 %enum.i64, !dbg !211

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget11, 8, !dbg !208
  %self12 = load i64, ptr %self, align 8, !dbg !212
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !212
  %a.ptr14 = inttoptr i64 %payload to ptr, !dbg !212
  %call15 = call ptr @Lowerer.lower_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !212
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !212
  %lowered = alloca i64, align 8, !dbg !212
  store i64 %r.nat16, ptr %lowered, align 8, !dbg !212
    #dbg_declare(ptr %lowered, !203, !DIExpression(), !213)
  %tag17 = call i64 @Option.Some(), !dbg !210
  %shl = shl i64 %r.nat16, 8, !dbg !210
  %enum = or i64 %shl, %tag17, !dbg !210
  store i64 %enum, ptr %else_br, align 8, !dbg !210
  store i64 %enum, ptr %match.res, align 8, !dbg !210
  br label %match.end, !dbg !210

match.next:                                       ; preds = %entry
  %tag.val19 = call i64 @Option.None(), !dbg !210
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !210
  br i1 %match.cmp20, label %match.arm18, label %match.end, !dbg !210

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !210
}

declare i64 @Expr.Match()

define i64 @Lowerer.lower_match(ptr %0, ptr %1) !dbg !214 {
entry:
  %self = alloca ptr, align 8, !dbg !211
  store ptr %0, ptr %self, align 8, !dbg !211
  %e = alloca ptr, align 8, !dbg !211
  store ptr %1, ptr %e, align 8, !dbg !211
  %self1 = load i64, ptr %self, align 8, !dbg !224
  %e2 = load i64, ptr %e, align 8, !dbg !224
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !224
  %fget = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr), !dbg !224
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !224
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !224
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !224
  %r.nat = ptrtoint ptr %call to i64, !dbg !224
  %subject = alloca i64, align 8, !dbg !224
  store i64 %r.nat, ptr %subject, align 8, !dbg !224
    #dbg_declare(ptr %subject, !216, !DIExpression(), !225)
  %arms = alloca i64, align 8, !dbg !226
  %call4 = call i64 @List.new(), !dbg !226
  store i64 %call4, ptr %arms, align 8, !dbg !226
    #dbg_declare(ptr %arms, !217, !DIExpression(), !227)
  %e5 = load i64, ptr %e, align 8, !dbg !228
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !228
  %fget7 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr6), !dbg !228
  %len = call i64 @List.len(i64 %fget7), !dbg !228
  %__iter_i = alloca i64, align 8, !dbg !228
  %arm = alloca i64, align 8, !dbg !228
  store i64 0, ptr %__iter_i, align 8, !dbg !228
  br label %iter.cond, !dbg !228

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !228
  %cmp = icmp slt i64 %i, %len, !dbg !228
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !228

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !228
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !228
  store i64 %elem, ptr %arm, align 8, !dbg !228
  %self8 = load i64, ptr %self, align 8, !dbg !229
  %call9 = call i64 @Lowerer.save_scope(i64 %self8), !dbg !229
  %arm_depth = alloca i64, align 8, !dbg !229
  store i64 %call9, ptr %arm_depth, align 8, !dbg !229
    #dbg_declare(ptr %arm_depth, !218, !DIExpression(), !230)
  %arm10 = load i64, ptr %arm, align 8, !dbg !231
  %call11 = call i64 @MatchArm.__field_get_pattern(i64 %arm10), !dbg !231
  %arm_pat = alloca i64, align 8, !dbg !231
  store i64 %call11, ptr %arm_pat, align 8, !dbg !231
    #dbg_declare(ptr %arm_pat, !219, !DIExpression(), !232)
  %self12 = load i64, ptr %self, align 8, !dbg !233
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !233
  %a.ptr14 = inttoptr i64 %call11 to ptr, !dbg !233
  %call15 = call i64 @Lowerer.lower_pattern(ptr %a.ptr13, ptr %a.ptr14), !dbg !233
  %pat = alloca i64, align 8, !dbg !233
  store i64 %call15, ptr %pat, align 8, !dbg !233
    #dbg_declare(ptr %pat, !220, !DIExpression(), !234)
  %arm16 = load i64, ptr %arm, align 8, !dbg !235
  %call17 = call i64 @MatchArm.__field_get_body(i64 %arm16), !dbg !235
  %arm_body = alloca i64, align 8, !dbg !235
  store i64 %call17, ptr %arm_body, align 8, !dbg !235
    #dbg_declare(ptr %arm_body, !221, !DIExpression(), !236)
  %self18 = load i64, ptr %self, align 8, !dbg !237
  %a.ptr19 = inttoptr i64 %self18 to ptr, !dbg !237
  %a.ptr20 = inttoptr i64 %call17 to ptr, !dbg !237
  %call21 = call ptr @Lowerer.lower_expr(ptr %a.ptr19, ptr %a.ptr20), !dbg !237
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !237
  %body = alloca i64, align 8, !dbg !237
  store i64 %r.nat22, ptr %body, align 8, !dbg !237
    #dbg_declare(ptr %body, !222, !DIExpression(), !238)
  %arm23 = load i64, ptr %arm, align 8, !dbg !239
  %call24 = call i64 @MatchArm.__field_get_arrow_pos(i64 %arm23), !dbg !239
  %arm_pos = alloca i64, align 8, !dbg !239
  store i64 %call24, ptr %arm_pos, align 8, !dbg !239
    #dbg_declare(ptr %arm_pos, !223, !DIExpression(), !240)
  %arms25 = load i64, ptr %arms, align 8, !dbg !239
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !239
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !239
  store i64 %call15, ptr %field, align 8, !dbg !239
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !239
  store i64 %call24, ptr %field26, align 8, !dbg !239
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !239
  store i64 %r.nat22, ptr %field27, align 8, !dbg !239
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !239
  %call28 = call i64 @List.push(i64 %arms25, i64 %struct.i64), !dbg !239
  %self29 = load i64, ptr %self, align 8, !dbg !239
  %call30 = call i64 @Lowerer.restore_scope(i64 %self29, i64 %call9), !dbg !239
  br label %iter.inc, !dbg !239

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !239
  %i.next = add i64 %i.inc, 1, !dbg !239
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !239
  br label %iter.cond, !dbg !239

iter.end:                                         ; preds = %iter.cond
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !241
  %e32 = load i64, ptr %e, align 8, !dbg !241
  %xm.ptr33 = inttoptr i64 %e32 to ptr, !dbg !241
  %fget34 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr33), !dbg !241
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !241
  store i64 %fget34, ptr %field35, align 8, !dbg !241
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !241
  store i64 %r.nat, ptr %field36, align 8, !dbg !241
  %arms37 = load i64, ptr %arms, align 8, !dbg !241
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !241
  store i64 %arms37, ptr %field38, align 8, !dbg !241
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !241
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !241
  store i64 %TYPE_VOID, ptr %field39, align 8, !dbg !241
  %struct.i6440 = ptrtoint ptr %struct31 to i64, !dbg !241
  %enum.ptr = call ptr @HirExpr.Match(i64 %struct.i6440), !dbg !241
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !241
  ret i64 %enum.i64, !dbg !241
}

declare i64 @Expr.Block()

declare i64 @Lowerer.lower_block(i64, i64)

declare i64 @HirExpr.Block(i64)

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @Expr.Range()

define i64 @Lowerer.lower_range(ptr %0, ptr %1) !dbg !242 {
entry:
  %self = alloca ptr, align 8, !dbg !246
  store ptr %0, ptr %self, align 8, !dbg !246
  %e = alloca ptr, align 8, !dbg !246
  store ptr %1, ptr %e, align 8, !dbg !246
  %self1 = load i64, ptr %self, align 8, !dbg !255
  %e2 = load i64, ptr %e, align 8, !dbg !255
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !255
  %fget = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr), !dbg !255
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !255
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !255
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !255
  %r.nat = ptrtoint ptr %call to i64, !dbg !255
  %start = alloca i64, align 8, !dbg !255
  store i64 %r.nat, ptr %start, align 8, !dbg !255
    #dbg_declare(ptr %start, !244, !DIExpression(), !256)
  %self4 = load i64, ptr %self, align 8, !dbg !257
  %e5 = load i64, ptr %e, align 8, !dbg !257
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !257
  %fget7 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr6), !dbg !257
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !257
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !257
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !257
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !257
  %end = alloca i64, align 8, !dbg !257
  store i64 %r.nat11, ptr %end, align 8, !dbg !257
    #dbg_declare(ptr %end, !245, !DIExpression(), !258)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !259
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !259
  store i64 %r.nat, ptr %field, align 8, !dbg !259
  %etag = call i64 @TokenKind.DotDot(), !dbg !259
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !259
  store i64 %etag, ptr %field12, align 8, !dbg !259
  %e13 = load i64, ptr %e, align 8, !dbg !259
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !259
  %fget15 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr14), !dbg !259
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !259
  store i64 %fget15, ptr %field16, align 8, !dbg !259
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !259
  store i64 %r.nat11, ptr %field17, align 8, !dbg !259
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !259
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !259
  store i64 %TYPE_VOID, ptr %field18, align 8, !dbg !259
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !259
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !259
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !259
  ret i64 %enum.i64, !dbg !259
}

declare i64 @Expr.Closure()

define i64 @Lowerer.lower_closure(ptr %0, ptr %1) !dbg !125 {
entry:
  %self = alloca ptr, align 8, !dbg !241
  store ptr %0, ptr %self, align 8, !dbg !241
  %e = alloca ptr, align 8, !dbg !241
  store ptr %1, ptr %e, align 8, !dbg !241
  %self1 = load i64, ptr %self, align 8, !dbg !260
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !260
  %scope_depth = alloca i64, align 8, !dbg !260
  store i64 %call, ptr %scope_depth, align 8, !dbg !260
    #dbg_declare(ptr %scope_depth, !127, !DIExpression(), !261)
  %params = alloca i64, align 8, !dbg !262
  %call2 = call i64 @List.new(), !dbg !262
  store i64 %call2, ptr %params, align 8, !dbg !262
    #dbg_declare(ptr %params, !128, !DIExpression(), !263)
  %e3 = load i64, ptr %e, align 8, !dbg !264
  %xm.ptr = inttoptr i64 %e3 to ptr, !dbg !264
  %fget = call i64 @ClosureExpr.__field_get_params(ptr %xm.ptr), !dbg !264
  %len = call i64 @List.len(i64 %fget), !dbg !264
  %__iter_i = alloca i64, align 8, !dbg !264
  %p = alloca i64, align 8, !dbg !264
  store i64 0, ptr %__iter_i, align 8, !dbg !264
  br label %iter.cond, !dbg !264

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !264
  %cmp = icmp slt i64 %i, %len, !dbg !264
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !264

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !264
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !264
  store i64 %elem, ptr %p, align 8, !dbg !264
  %self4 = load i64, ptr %self, align 8, !dbg !265
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !265
  %pid = alloca i64, align 8, !dbg !265
  store i64 %call5, ptr %pid, align 8, !dbg !265
    #dbg_declare(ptr %pid, !129, !DIExpression(), !266)
  %p6 = load i64, ptr %p, align 8, !dbg !267
  %call7 = call i64 @ClosureParam.__field_get_name(i64 %p6), !dbg !267
  %pname = alloca i64, align 8, !dbg !267
  store i64 %call7, ptr %pname, align 8, !dbg !267
    #dbg_declare(ptr %pname, !130, !DIExpression(), !268)
  %p8 = load i64, ptr %p, align 8, !dbg !269
  %call9 = call i64 @ClosureParam.__field_get_pos(i64 %p8), !dbg !269
  %ppos = alloca i64, align 8, !dbg !269
  store i64 %call9, ptr %ppos, align 8, !dbg !269
    #dbg_declare(ptr %ppos, !131, !DIExpression(), !270)
  %self10 = load i64, ptr %self, align 8, !dbg !269
  %call11 = call i64 @Lowerer.register_binding(i64 %self10, i64 %call7, i64 %call5), !dbg !269
  %params12 = load i64, ptr %params, align 8, !dbg !269
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !269
  store i64 %call7, ptr %field, align 8, !dbg !269
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !269
  store i64 %call5, ptr %field13, align 8, !dbg !269
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !269
  store i64 %call9, ptr %field14, align 8, !dbg !269
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !269
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !269
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !269
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !269
  %call16 = call i64 @List.push(i64 %params12, i64 %struct.i64), !dbg !269
  br label %iter.inc, !dbg !269

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !269
  %i.next = add i64 %i.inc, 1, !dbg !269
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !269
  br label %iter.cond, !dbg !269

iter.end:                                         ; preds = %iter.cond
  %self17 = load i64, ptr %self, align 8, !dbg !271
  %e18 = load i64, ptr %e, align 8, !dbg !271
  %xm.ptr19 = inttoptr i64 %e18 to ptr, !dbg !271
  %fget20 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr19), !dbg !271
  %a.ptr = inttoptr i64 %self17 to ptr, !dbg !271
  %a.ptr21 = inttoptr i64 %fget20 to ptr, !dbg !271
  %call22 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr21), !dbg !271
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !271
  %body = alloca i64, align 8, !dbg !271
  store i64 %r.nat, ptr %body, align 8, !dbg !271
    #dbg_declare(ptr %body, !132, !DIExpression(), !272)
  %self23 = load i64, ptr %self, align 8, !dbg !271
  %call24 = call i64 @Lowerer.restore_scope(i64 %self23, i64 %call), !dbg !271
  %struct25 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !124
  %e26 = load i64, ptr %e, align 8, !dbg !124
  %xm.ptr27 = inttoptr i64 %e26 to ptr, !dbg !124
  %fget28 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr27), !dbg !124
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 0, !dbg !124
  store i64 %fget28, ptr %field29, align 8, !dbg !124
  %params30 = load i64, ptr %params, align 8, !dbg !124
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 1, !dbg !124
  store i64 %params30, ptr %field31, align 8, !dbg !124
  %TYPE_VOID32 = load i64, ptr @TYPE_VOID, align 8, !dbg !124
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 2, !dbg !124
  store i64 %TYPE_VOID32, ptr %field33, align 8, !dbg !124
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 3, !dbg !124
  store i64 %r.nat, ptr %field34, align 8, !dbg !124
  %call35 = call i64 @List.new(), !dbg !124
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 4, !dbg !124
  store i64 %call35, ptr %field36, align 8, !dbg !124
  %TYPE_VOID37 = load i64, ptr @TYPE_VOID, align 8, !dbg !124
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 5, !dbg !124
  store i64 %TYPE_VOID37, ptr %field38, align 8, !dbg !124
  %struct.i6439 = ptrtoint ptr %struct25 to i64, !dbg !124
  %enum.ptr = call ptr @HirExpr.Closure(i64 %struct.i6439), !dbg !124
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !124
  ret i64 %enum.i64, !dbg !124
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

define i64 @Lowerer.lower_pattern(ptr %0, ptr %1) !dbg !273 {
entry:
  %self = alloca ptr, align 8, !dbg !259
  store ptr %0, ptr %self, align 8, !dbg !259
  %e = alloca ptr, align 8, !dbg !259
  store ptr %1, ptr %e, align 8, !dbg !259
  %e1 = load ptr, ptr %e, align 8, !dbg !259
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !259
  %match.res = alloca i64, align 8, !dbg !259
  store i64 0, ptr %match.res, align 8, !dbg !259
  %is.null = icmp eq i64 %v.i64, 0, !dbg !259
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !259

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !259
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !259
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !259
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !259
  br label %tag.done, !dbg !259

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !259
  br label %tag.done, !dbg !259

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !259
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !259
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !259
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !259
  %ctag = zext i8 %ctag.i8 to i64, !dbg !259
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !259
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !259

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !287
  ret i64 %match.val, !dbg !287

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !259
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !259
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !259
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !259
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !259
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !259
  %cond = trunc i64 %streq to i1, !dbg !259
  br i1 %cond, label %then, label %else, !dbg !259

match.next:                                       ; preds = %tag.done
  %ctor.ptr21 = call ptr @Expr.IntLit(), !dbg !288
  %ctag.ptr22 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !288
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !288
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !288
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !288
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !288

then:                                             ; preds = %match.arm
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !289
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !289
  %fget3 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr2), !dbg !289
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !289
  store i64 %fget3, ptr %field, align 8, !dbg !289
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !289
  %enum.ptr = call ptr @HirPattern.Wildcard(i64 %struct.i64), !dbg !289
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !289
  ret i64 %enum.i64, !dbg !289

else:                                             ; preds = %match.arm
  br label %merge, !dbg !289

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !290
  %call = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !290
  %id = alloca i64, align 8, !dbg !290
  store i64 %call, ptr %id, align 8, !dbg !290
    #dbg_declare(ptr %id, !275, !DIExpression(), !291)
  %self5 = load i64, ptr %self, align 8, !dbg !290
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !290
  %fget7 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr6), !dbg !290
  %call8 = call i64 @Lowerer.register_binding(i64 %self5, i64 %fget7, i64 %call), !dbg !290
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !288
  %xm.ptr10 = inttoptr i64 %payload to ptr, !dbg !288
  %fget11 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr10), !dbg !288
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !288
  store i64 %fget11, ptr %field12, align 8, !dbg !288
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !288
  store i64 %call, ptr %field13, align 8, !dbg !288
  %xm.ptr14 = inttoptr i64 %payload to ptr, !dbg !288
  %fget15 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr14), !dbg !288
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 2, !dbg !288
  store i64 %fget15, ptr %field16, align 8, !dbg !288
  %struct.i6417 = ptrtoint ptr %struct9 to i64, !dbg !288
  %enum.ptr18 = call ptr @HirPattern.Ident(i64 %struct.i6417), !dbg !288
  %enum.i6419 = ptrtoint ptr %enum.ptr18 to i64, !dbg !288
  ret i64 %enum.i6419, !dbg !288

match.arm20:                                      ; preds = %match.next
  %subj.ptr227 = inttoptr i64 %v.i64 to ptr, !dbg !288
  %pay.ptr28 = getelementptr inbounds nuw %Expr, ptr %subj.ptr227, i32 0, i32 1, !dbg !288
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !288
  %xm.ptr30 = inttoptr i64 %payload29 to ptr, !dbg !292
  %fget31 = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr30), !dbg !292
  %call32 = call i64 @parse_int_literal(i64 %fget31), !dbg !292
  %val = alloca i64, align 8, !dbg !292
  store i64 %call32, ptr %val, align 8, !dbg !292
    #dbg_declare(ptr %val, !276, !DIExpression(), !293)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !294
  %xm.ptr33 = inttoptr i64 %payload29 to ptr, !dbg !294
  %fget34 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr33), !dbg !294
  %call35 = call i64 @hir_int_lit(i64 %call32, i64 %TYPE_I64, i64 %fget34), !dbg !294
  %lit = alloca i64, align 8, !dbg !294
  store i64 %call35, ptr %lit, align 8, !dbg !294
    #dbg_declare(ptr %lit, !277, !DIExpression(), !295)
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !296
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !296
  store i64 %call35, ptr %field37, align 8, !dbg !296
  %xm.ptr38 = inttoptr i64 %payload29 to ptr, !dbg !296
  %fget39 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr38), !dbg !296
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !296
  store i64 %fget39, ptr %field40, align 8, !dbg !296
  %struct.i6441 = ptrtoint ptr %struct36 to i64, !dbg !296
  %enum.ptr42 = call ptr @HirPattern.Literal(i64 %struct.i6441), !dbg !296
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !296
  ret i64 %enum.i6443, !dbg !296

match.next26:                                     ; preds = %match.next
  %ctor.ptr45 = call ptr @Expr.FloatLit(), !dbg !296
  %ctag.ptr46 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr45, i32 0, i32 0, !dbg !296
  %ctag.i847 = load i8, ptr %ctag.ptr46, align 1, !dbg !296
  %ctag48 = zext i8 %ctag.i847 to i64, !dbg !296
  %match.cmp49 = icmp eq i64 %tag, %ctag48, !dbg !296
  br i1 %match.cmp49, label %match.arm44, label %match.next50, !dbg !296

match.arm44:                                      ; preds = %match.next26
  %subj.ptr251 = inttoptr i64 %v.i64 to ptr, !dbg !296
  %pay.ptr52 = getelementptr inbounds nuw %Expr, ptr %subj.ptr251, i32 0, i32 1, !dbg !296
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !296
  %xm.ptr54 = inttoptr i64 %payload53 to ptr, !dbg !297
  %fget55 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr54), !dbg !297
  %call56 = call i64 @parse_float_literal(i64 %fget55), !dbg !297
  %val57 = alloca i64, align 8, !dbg !297
  store i64 %call56, ptr %val57, align 8, !dbg !297
    #dbg_declare(ptr %val57, !278, !DIExpression(), !298)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !299
  %xm.ptr58 = inttoptr i64 %payload53 to ptr, !dbg !299
  %fget59 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr58), !dbg !299
  %call60 = call i64 @hir_float_lit(i64 %call56, i64 %TYPE_F64, i64 %fget59), !dbg !299
  %lit61 = alloca i64, align 8, !dbg !299
  store i64 %call60, ptr %lit61, align 8, !dbg !299
    #dbg_declare(ptr %lit61, !279, !DIExpression(), !300)
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !301
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !301
  store i64 %call60, ptr %field63, align 8, !dbg !301
  %xm.ptr64 = inttoptr i64 %payload53 to ptr, !dbg !301
  %fget65 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr64), !dbg !301
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !301
  store i64 %fget65, ptr %field66, align 8, !dbg !301
  %struct.i6467 = ptrtoint ptr %struct62 to i64, !dbg !301
  %enum.ptr68 = call ptr @HirPattern.Literal(i64 %struct.i6467), !dbg !301
  %enum.i6469 = ptrtoint ptr %enum.ptr68 to i64, !dbg !301
  ret i64 %enum.i6469, !dbg !301

match.next50:                                     ; preds = %match.next26
  %ctor.ptr71 = call ptr @Expr.StringLit(), !dbg !301
  %ctag.ptr72 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !301
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !301
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !301
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !301
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !301

match.arm70:                                      ; preds = %match.next50
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !301
  %pay.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr277, i32 0, i32 1, !dbg !301
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !301
  %xm.ptr80 = inttoptr i64 %payload79 to ptr, !dbg !302
  %fget81 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr80), !dbg !302
  %xm.ptr82 = inttoptr i64 %payload79 to ptr, !dbg !302
  %fget83 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr82), !dbg !302
  %call84 = call i64 @hir_string_lit(i64 %fget81, i64 %fget83), !dbg !302
  %lit85 = alloca i64, align 8, !dbg !302
  store i64 %call84, ptr %lit85, align 8, !dbg !302
    #dbg_declare(ptr %lit85, !280, !DIExpression(), !303)
  %struct86 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !304
  %field87 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 0, !dbg !304
  store i64 %call84, ptr %field87, align 8, !dbg !304
  %xm.ptr88 = inttoptr i64 %payload79 to ptr, !dbg !304
  %fget89 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr88), !dbg !304
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 1, !dbg !304
  store i64 %fget89, ptr %field90, align 8, !dbg !304
  %struct.i6491 = ptrtoint ptr %struct86 to i64, !dbg !304
  %enum.ptr92 = call ptr @HirPattern.Literal(i64 %struct.i6491), !dbg !304
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !304
  ret i64 %enum.i6493, !dbg !304

match.next76:                                     ; preds = %match.next50
  %ctor.ptr95 = call ptr @Expr.BoolLit(), !dbg !304
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !304
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !304
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !304
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !304
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !304

match.arm94:                                      ; preds = %match.next76
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !304
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !304
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !304
  %xm.ptr104 = inttoptr i64 %payload103 to ptr, !dbg !305
  %fget105 = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr104), !dbg !305
  %xm.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !305
  %fget107 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr106), !dbg !305
  %call108 = call i64 @hir_bool_lit(i64 %fget105, i64 %fget107), !dbg !305
  %lit109 = alloca i64, align 8, !dbg !305
  store i64 %call108, ptr %lit109, align 8, !dbg !305
    #dbg_declare(ptr %lit109, !281, !DIExpression(), !306)
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !307
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !307
  store i64 %call108, ptr %field111, align 8, !dbg !307
  %xm.ptr112 = inttoptr i64 %payload103 to ptr, !dbg !307
  %fget113 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr112), !dbg !307
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !307
  store i64 %fget113, ptr %field114, align 8, !dbg !307
  %struct.i64115 = ptrtoint ptr %struct110 to i64, !dbg !307
  %enum.ptr116 = call ptr @HirPattern.Literal(i64 %struct.i64115), !dbg !307
  %enum.i64117 = ptrtoint ptr %enum.ptr116 to i64, !dbg !307
  ret i64 %enum.i64117, !dbg !307

match.next100:                                    ; preds = %match.next76
  %ctor.ptr119 = call ptr @Expr.Call(), !dbg !307
  %ctag.ptr120 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr119, i32 0, i32 0, !dbg !307
  %ctag.i8121 = load i8, ptr %ctag.ptr120, align 1, !dbg !307
  %ctag122 = zext i8 %ctag.i8121 to i64, !dbg !307
  %match.cmp123 = icmp eq i64 %tag, %ctag122, !dbg !307
  br i1 %match.cmp123, label %match.arm118, label %match.next124, !dbg !307

match.arm118:                                     ; preds = %match.next100
  %subj.ptr2125 = inttoptr i64 %v.i64 to ptr, !dbg !307
  %pay.ptr126 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2125, i32 0, i32 1, !dbg !307
  %payload127 = load i64, ptr %pay.ptr126, align 8, !dbg !307
  %self128 = load i64, ptr %self, align 8, !dbg !308
  %a.ptr = inttoptr i64 %self128 to ptr, !dbg !308
  %a.ptr129 = inttoptr i64 %payload127 to ptr, !dbg !308
  %call130 = call i64 @Lowerer.lower_variant_pattern(ptr %a.ptr, ptr %a.ptr129), !dbg !308
  ret i64 %call130, !dbg !308

match.next124:                                    ; preds = %match.next100
  %ctor.ptr132 = call ptr @Expr.Field(), !dbg !308
  %ctag.ptr133 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr132, i32 0, i32 0, !dbg !308
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !308
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !308
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !308
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !308

match.arm131:                                     ; preds = %match.next124
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !308
  %pay.ptr139 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2138, i32 0, i32 1, !dbg !308
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !308
  %self141 = load i64, ptr %self, align 8, !dbg !309
  %a.ptr142 = inttoptr i64 %self141 to ptr, !dbg !309
  %a.ptr143 = inttoptr i64 %payload140 to ptr, !dbg !309
  %call144 = call i64 @Lowerer.lower_field_pattern(ptr %a.ptr142, ptr %a.ptr143), !dbg !309
  ret i64 %call144, !dbg !309

match.next137:                                    ; preds = %match.next124
  %ctor.ptr146 = call ptr @Expr.Range(), !dbg !309
  %ctag.ptr147 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr146, i32 0, i32 0, !dbg !309
  %ctag.i8148 = load i8, ptr %ctag.ptr147, align 1, !dbg !309
  %ctag149 = zext i8 %ctag.i8148 to i64, !dbg !309
  %match.cmp150 = icmp eq i64 %tag, %ctag149, !dbg !309
  br i1 %match.cmp150, label %match.arm145, label %match.next151, !dbg !309

match.arm145:                                     ; preds = %match.next137
  %subj.ptr2152 = inttoptr i64 %v.i64 to ptr, !dbg !309
  %pay.ptr153 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2152, i32 0, i32 1, !dbg !309
  %payload154 = load i64, ptr %pay.ptr153, align 8, !dbg !309
  %self155 = load i64, ptr %self, align 8, !dbg !310
  %xm.ptr156 = inttoptr i64 %payload154 to ptr, !dbg !310
  %fget157 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr156), !dbg !310
  %a.ptr158 = inttoptr i64 %self155 to ptr, !dbg !310
  %a.ptr159 = inttoptr i64 %fget157 to ptr, !dbg !310
  %call160 = call ptr @Lowerer.lower_expr(ptr %a.ptr158, ptr %a.ptr159), !dbg !310
  %r.nat = ptrtoint ptr %call160 to i64, !dbg !310
  %start = alloca i64, align 8, !dbg !310
  store i64 %r.nat, ptr %start, align 8, !dbg !310
    #dbg_declare(ptr %start, !282, !DIExpression(), !311)
  %self161 = load i64, ptr %self, align 8, !dbg !312
  %xm.ptr162 = inttoptr i64 %payload154 to ptr, !dbg !312
  %fget163 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr162), !dbg !312
  %a.ptr164 = inttoptr i64 %self161 to ptr, !dbg !312
  %a.ptr165 = inttoptr i64 %fget163 to ptr, !dbg !312
  %call166 = call ptr @Lowerer.lower_expr(ptr %a.ptr164, ptr %a.ptr165), !dbg !312
  %r.nat167 = ptrtoint ptr %call166 to i64, !dbg !312
  %end = alloca i64, align 8, !dbg !312
  store i64 %r.nat167, ptr %end, align 8, !dbg !312
    #dbg_declare(ptr %end, !283, !DIExpression(), !313)
  %struct168 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !314
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 0, !dbg !314
  store i64 %r.nat, ptr %field169, align 8, !dbg !314
  %etag = call i64 @TokenKind.DotDot(), !dbg !314
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 1, !dbg !314
  store i64 %etag, ptr %field170, align 8, !dbg !314
  %xm.ptr171 = inttoptr i64 %payload154 to ptr, !dbg !314
  %fget172 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr171), !dbg !314
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 2, !dbg !314
  store i64 %fget172, ptr %field173, align 8, !dbg !314
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 3, !dbg !314
  store i64 %r.nat167, ptr %field174, align 8, !dbg !314
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !314
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 4, !dbg !314
  store i64 %TYPE_VOID, ptr %field175, align 8, !dbg !314
  %struct.i64176 = ptrtoint ptr %struct168 to i64, !dbg !314
  %enum.ptr177 = call ptr @HirExpr.Binary(i64 %struct.i64176), !dbg !314
  %enum.i64178 = ptrtoint ptr %enum.ptr177 to i64, !dbg !314
  %range_expr = alloca i64, align 8, !dbg !314
  store i64 %enum.i64178, ptr %range_expr, align 8, !dbg !314
    #dbg_declare(ptr %range_expr, !284, !DIExpression(), !315)
  %struct179 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !316
  %field180 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 0, !dbg !316
  store i64 %enum.i64178, ptr %field180, align 8, !dbg !316
  %xm.ptr181 = inttoptr i64 %payload154 to ptr, !dbg !316
  %fget182 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr181), !dbg !316
  %field183 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 1, !dbg !316
  store i64 %fget182, ptr %field183, align 8, !dbg !316
  %struct.i64184 = ptrtoint ptr %struct179 to i64, !dbg !316
  %enum.ptr185 = call ptr @HirPattern.Literal(i64 %struct.i64184), !dbg !316
  %enum.i64186 = ptrtoint ptr %enum.ptr185 to i64, !dbg !316
  ret i64 %enum.i64186, !dbg !316

match.next151:                                    ; preds = %match.next137
  br label %match.arm187, !dbg !316

match.arm187:                                     ; preds = %match.next151
  %self188 = load i64, ptr %self, align 8, !dbg !317
  %e189 = load ptr, ptr %e, align 8, !dbg !317
  %v.i64190 = ptrtoint ptr %e189 to i64, !dbg !317
  %a.ptr191 = inttoptr i64 %self188 to ptr, !dbg !317
  %a.ptr192 = inttoptr i64 %v.i64190 to ptr, !dbg !317
  %call193 = call ptr @Lowerer.lower_expr(ptr %a.ptr191, ptr %a.ptr192), !dbg !317
  %r.nat194 = ptrtoint ptr %call193 to i64, !dbg !317
  %expr = alloca i64, align 8, !dbg !317
  store i64 %r.nat194, ptr %expr, align 8, !dbg !317
    #dbg_declare(ptr %expr, !285, !DIExpression(), !318)
  %e195 = load ptr, ptr %e, align 8, !dbg !319
  %v.i64196 = ptrtoint ptr %e195 to i64, !dbg !319
  %a.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !319
  %call198 = call i64 @pattern_pos(ptr %a.ptr197), !dbg !319
  %pos = alloca i64, align 8, !dbg !319
  store i64 %call198, ptr %pos, align 8, !dbg !319
    #dbg_declare(ptr %pos, !286, !DIExpression(), !320)
  %struct199 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !287
  %field200 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 0, !dbg !287
  store i64 %r.nat194, ptr %field200, align 8, !dbg !287
  %field201 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 1, !dbg !287
  store i64 %call198, ptr %field201, align 8, !dbg !287
  %struct.i64202 = ptrtoint ptr %struct199 to i64, !dbg !287
  %enum.ptr203 = call ptr @HirPattern.Literal(i64 %struct.i64202), !dbg !287
  %enum.i64204 = ptrtoint ptr %enum.ptr203 to i64, !dbg !287
  ret i64 %enum.i64204, !dbg !287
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

define i64 @Lowerer.build_option_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !321 {
entry:
  %self = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %self, align 8, !dbg !171
  %inner = alloca ptr, align 8, !dbg !171
  store i64 %1, ptr %inner, align 8, !dbg !171
  %default_expr = alloca ptr, align 8, !dbg !171
  store i64 %2, ptr %default_expr, align 8, !dbg !171
  %pos = alloca i64, align 8, !dbg !171
  store i64 %3, ptr %pos, align 8, !dbg !171
  %self1 = load i64, ptr %self, align 8, !dbg !329
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !329
  %val_id = alloca i64, align 8, !dbg !329
  store i64 %call, ptr %val_id, align 8, !dbg !329
    #dbg_declare(ptr %val_id, !323, !DIExpression(), !330)
  %some_inner = alloca i64, align 8, !dbg !331
  %call2 = call i64 @List.new(), !dbg !331
  store i64 %call2, ptr %some_inner, align 8, !dbg !331
    #dbg_declare(ptr %some_inner, !324, !DIExpression(), !332)
  %some_inner3 = load i64, ptr %some_inner, align 8, !dbg !331
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !331
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !331
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !331
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !331
  store i64 %call, ptr %field4, align 8, !dbg !331
  %pos5 = load i64, ptr %pos, align 8, !dbg !331
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !331
  store i64 %pos5, ptr %field6, align 8, !dbg !331
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !331
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !331
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !331
  %call7 = call i64 @List.push(i64 %some_inner3, i64 %enum.i64), !dbg !331
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !333
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !333
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !333
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !333
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !333
  %pos11 = load i64, ptr %pos, align 8, !dbg !333
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !333
  store i64 %pos11, ptr %field12, align 8, !dbg !333
  %some_inner13 = load i64, ptr %some_inner, align 8, !dbg !333
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !333
  store i64 %some_inner13, ptr %field14, align 8, !dbg !333
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !333
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !333
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !333
  %some_pat = alloca i64, align 8, !dbg !333
  store i64 %enum.i6417, ptr %some_pat, align 8, !dbg !333
    #dbg_declare(ptr %some_pat, !325, !DIExpression(), !334)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !335
  %pos18 = load i64, ptr %pos, align 8, !dbg !335
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !335
  %some_body = alloca i64, align 8, !dbg !335
  store i64 %call19, ptr %some_body, align 8, !dbg !335
    #dbg_declare(ptr %some_body, !326, !DIExpression(), !336)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !337
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !337
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !337
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !337
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !337
  %pos23 = load i64, ptr %pos, align 8, !dbg !337
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !337
  store i64 %pos23, ptr %field24, align 8, !dbg !337
  %call25 = call i64 @List.new(), !dbg !337
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !337
  store i64 %call25, ptr %field26, align 8, !dbg !337
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !337
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !337
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !337
  %none_pat = alloca i64, align 8, !dbg !337
  store i64 %enum.i6429, ptr %none_pat, align 8, !dbg !337
    #dbg_declare(ptr %none_pat, !327, !DIExpression(), !338)
  %arms = alloca i64, align 8, !dbg !339
  %call30 = call i64 @List.new(), !dbg !339
  store i64 %call30, ptr %arms, align 8, !dbg !339
    #dbg_declare(ptr %arms, !328, !DIExpression(), !340)
  %arms31 = load i64, ptr %arms, align 8, !dbg !339
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !339
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !339
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !339
  %pos34 = load i64, ptr %pos, align 8, !dbg !339
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !339
  store i64 %pos34, ptr %field35, align 8, !dbg !339
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !339
  store i64 %call19, ptr %field36, align 8, !dbg !339
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !339
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !339
  %arms39 = load i64, ptr %arms, align 8, !dbg !339
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !339
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !339
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !339
  %pos42 = load i64, ptr %pos, align 8, !dbg !339
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !339
  store i64 %pos42, ptr %field43, align 8, !dbg !339
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !339
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !339
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !339
  store i64 %v.i64, ptr %field45, align 8, !dbg !339
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !339
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !339
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !341
  %pos49 = load i64, ptr %pos, align 8, !dbg !341
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !341
  store i64 %pos49, ptr %field50, align 8, !dbg !341
  %inner51 = load ptr, ptr %inner, align 8, !dbg !341
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !341
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !341
  store i64 %v.i6452, ptr %field53, align 8, !dbg !341
  %arms54 = load i64, ptr %arms, align 8, !dbg !341
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !341
  store i64 %arms54, ptr %field55, align 8, !dbg !341
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !341
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !341
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !341
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !341
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !341
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !341
  ret i64 %enum.i6460, !dbg !341
}

declare i64 @FallbackExpr.__field_get_op_pos(i64)

define i64 @Lowerer.build_result_fallback_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !247 {
entry:
  %self = alloca ptr, align 8, !dbg !341
  store ptr %0, ptr %self, align 8, !dbg !341
  %inner = alloca ptr, align 8, !dbg !341
  store i64 %1, ptr %inner, align 8, !dbg !341
  %default_expr = alloca ptr, align 8, !dbg !341
  store i64 %2, ptr %default_expr, align 8, !dbg !341
  %pos = alloca i64, align 8, !dbg !341
  store i64 %3, ptr %pos, align 8, !dbg !341
  %self1 = load i64, ptr %self, align 8, !dbg !342
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !342
  %ok_id = alloca i64, align 8, !dbg !342
  store i64 %call, ptr %ok_id, align 8, !dbg !342
    #dbg_declare(ptr %ok_id, !249, !DIExpression(), !343)
  %ok_inner = alloca i64, align 8, !dbg !344
  %call2 = call i64 @List.new(), !dbg !344
  store i64 %call2, ptr %ok_inner, align 8, !dbg !344
    #dbg_declare(ptr %ok_inner, !250, !DIExpression(), !345)
  %ok_inner3 = load i64, ptr %ok_inner, align 8, !dbg !344
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !344
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !344
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !344
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !344
  store i64 %call, ptr %field4, align 8, !dbg !344
  %pos5 = load i64, ptr %pos, align 8, !dbg !344
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !344
  store i64 %pos5, ptr %field6, align 8, !dbg !344
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !344
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !344
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !344
  %call7 = call i64 @List.push(i64 %ok_inner3, i64 %enum.i64), !dbg !344
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !346
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !346
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !346
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !346
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !346
  %pos11 = load i64, ptr %pos, align 8, !dbg !346
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !346
  store i64 %pos11, ptr %field12, align 8, !dbg !346
  %ok_inner13 = load i64, ptr %ok_inner, align 8, !dbg !346
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !346
  store i64 %ok_inner13, ptr %field14, align 8, !dbg !346
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !346
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !346
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !346
  %ok_pat = alloca i64, align 8, !dbg !346
  store i64 %enum.i6417, ptr %ok_pat, align 8, !dbg !346
    #dbg_declare(ptr %ok_pat, !251, !DIExpression(), !347)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !348
  %pos18 = load i64, ptr %pos, align 8, !dbg !348
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !348
  %ok_body = alloca i64, align 8, !dbg !348
  store i64 %call19, ptr %ok_body, align 8, !dbg !348
    #dbg_declare(ptr %ok_body, !252, !DIExpression(), !349)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !350
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !350
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !350
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !350
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !350
  %pos23 = load i64, ptr %pos, align 8, !dbg !350
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !350
  store i64 %pos23, ptr %field24, align 8, !dbg !350
  %call25 = call i64 @List.new(), !dbg !350
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !350
  store i64 %call25, ptr %field26, align 8, !dbg !350
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !350
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !350
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !350
  %err_pat = alloca i64, align 8, !dbg !350
  store i64 %enum.i6429, ptr %err_pat, align 8, !dbg !350
    #dbg_declare(ptr %err_pat, !253, !DIExpression(), !351)
  %arms = alloca i64, align 8, !dbg !352
  %call30 = call i64 @List.new(), !dbg !352
  store i64 %call30, ptr %arms, align 8, !dbg !352
    #dbg_declare(ptr %arms, !254, !DIExpression(), !353)
  %arms31 = load i64, ptr %arms, align 8, !dbg !352
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !352
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !352
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !352
  %pos34 = load i64, ptr %pos, align 8, !dbg !352
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !352
  store i64 %pos34, ptr %field35, align 8, !dbg !352
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !352
  store i64 %call19, ptr %field36, align 8, !dbg !352
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !352
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !352
  %arms39 = load i64, ptr %arms, align 8, !dbg !352
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !352
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !352
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !352
  %pos42 = load i64, ptr %pos, align 8, !dbg !352
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !352
  store i64 %pos42, ptr %field43, align 8, !dbg !352
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !352
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !352
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !352
  store i64 %v.i64, ptr %field45, align 8, !dbg !352
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !352
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !352
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !246
  %pos49 = load i64, ptr %pos, align 8, !dbg !246
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !246
  store i64 %pos49, ptr %field50, align 8, !dbg !246
  %inner51 = load ptr, ptr %inner, align 8, !dbg !246
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !246
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !246
  store i64 %v.i6452, ptr %field53, align 8, !dbg !246
  %arms54 = load i64, ptr %arms, align 8, !dbg !246
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !246
  store i64 %arms54, ptr %field55, align 8, !dbg !246
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !246
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !246
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !246
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !246
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !246
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !246
  ret i64 %enum.i6460, !dbg !246
}

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @TokenKind.DotDot()

declare i64 @RangeExpr.__field_get_pos(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @HirPattern.Wildcard(i64)

declare i64 @HirPattern.Literal(i64)

define i64 @Lowerer.lower_variant_pattern(ptr %0, ptr %1) !dbg !354 {
entry:
  %self = alloca ptr, align 8, !dbg !287
  store ptr %0, ptr %self, align 8, !dbg !287
  %c = alloca ptr, align 8, !dbg !287
  store ptr %1, ptr %c, align 8, !dbg !287
  %enum_name = alloca ptr, align 8, !dbg !360
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !360
    #dbg_declare(ptr %enum_name, !356, !DIExpression(), !361)
  %variant_name = alloca ptr, align 8, !dbg !362
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !362
    #dbg_declare(ptr %variant_name, !357, !DIExpression(), !363)
  %pos = alloca i64, align 8, !dbg !364
  %c1 = load i64, ptr %c, align 8, !dbg !364
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !364
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !364
  store i64 %fget, ptr %pos, align 8, !dbg !364
    #dbg_declare(ptr %pos, !358, !DIExpression(), !365)
  %c2 = load i64, ptr %c, align 8, !dbg !364
  %xm.ptr3 = inttoptr i64 %c2 to ptr, !dbg !364
  %fget4 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr3), !dbg !364
  %match.res = alloca i64, align 8, !dbg !364
  store i64 0, ptr %match.res, align 8, !dbg !364
  %is.null = icmp eq i64 %fget4, 0, !dbg !364
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !364

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget4 to ptr, !dbg !364
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !364
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !364
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !364
  br label %tag.done, !dbg !364

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget4, 255, !dbg !364
  br label %tag.done, !dbg !364

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !364
  %ctor.ptr = call ptr @Expr.Field(), !dbg !364
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !364
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !364
  %ctag = zext i8 %ctag.i8 to i64, !dbg !364
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !364
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !364

match.end:                                        ; preds = %match.arm50, %match.arm36, %match.end22
  %match.val51 = load i64, ptr %match.res, align 8, !dbg !366
  %inner = alloca i64, align 8, !dbg !367
  %call = call i64 @List.new(), !dbg !367
  store i64 %call, ptr %inner, align 8, !dbg !367
    #dbg_declare(ptr %inner, !359, !DIExpression(), !368)
  %c52 = load i64, ptr %c, align 8, !dbg !369
  %xm.ptr53 = inttoptr i64 %c52 to ptr, !dbg !369
  %fget54 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr53), !dbg !369
  %len = call i64 @List.len(i64 %fget54), !dbg !369
  %__iter_i = alloca i64, align 8, !dbg !369
  %arg = alloca i64, align 8, !dbg !369
  store i64 0, ptr %__iter_i, align 8, !dbg !369
  br label %iter.cond, !dbg !369

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget4 to ptr, !dbg !364
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !364
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !364
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !370
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !370
  store i64 %fget6, ptr %variant_name, align 8, !dbg !370
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !371
  %fget8 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr7), !dbg !371
  store i64 %fget8, ptr %pos, align 8, !dbg !371
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !371
  %fget10 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr9), !dbg !371
  %match.res11 = alloca i64, align 8, !dbg !371
  store i64 0, ptr %match.res11, align 8, !dbg !371
  %is.null12 = icmp eq i64 %fget10, 0, !dbg !371
  br i1 %is.null12, label %tag.null14, label %tag.gep13, !dbg !371

match.next:                                       ; preds = %tag.done
  %ctor.ptr37 = call ptr @Expr.Ident(), !dbg !372
  %ctag.ptr38 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr37, i32 0, i32 0, !dbg !372
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !372
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !372
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !372
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !372

tag.gep13:                                        ; preds = %match.arm
  %subj.ptr16 = inttoptr i64 %fget10 to ptr, !dbg !371
  %tag.ptr17 = getelementptr inbounds nuw %Expr, ptr %subj.ptr16, i32 0, i32 0, !dbg !371
  %tag.i818 = load i8, ptr %tag.ptr17, align 1, !dbg !371
  %tag.ext19 = zext i8 %tag.i818 to i64, !dbg !371
  br label %tag.done15, !dbg !371

tag.null14:                                       ; preds = %match.arm
  %tag.mask20 = and i64 %fget10, 255, !dbg !371
  br label %tag.done15, !dbg !371

tag.done15:                                       ; preds = %tag.null14, %tag.gep13
  %tag21 = phi i64 [ %tag.ext19, %tag.gep13 ], [ %tag.mask20, %tag.null14 ], !dbg !371
  %ctor.ptr24 = call ptr @Expr.Ident(), !dbg !371
  %ctag.ptr25 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr24, i32 0, i32 0, !dbg !371
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !371
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !371
  %match.cmp28 = icmp eq i64 %tag21, %ctag27, !dbg !371
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !371

match.end22:                                      ; preds = %match.arm35, %match.arm23
  %match.val = load i64, ptr %match.res11, align 8, !dbg !372
  store i64 %match.val, ptr %match.res, align 8, !dbg !372
  br label %match.end, !dbg !372

match.arm23:                                      ; preds = %tag.done15
  %subj.ptr230 = inttoptr i64 %fget10 to ptr, !dbg !371
  %pay.ptr31 = getelementptr inbounds nuw %Expr, ptr %subj.ptr230, i32 0, i32 1, !dbg !371
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !371
  %xm.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !373
  %fget34 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr33), !dbg !373
  store i64 %fget34, ptr %enum_name, align 8, !dbg !373
  store i64 %fget34, ptr %match.res11, align 8, !dbg !373
  br label %match.end22, !dbg !373

match.next29:                                     ; preds = %tag.done15
  br label %match.arm35, !dbg !373

match.arm35:                                      ; preds = %match.next29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !372
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %match.res11, align 8, !dbg !372
  br label %match.end22, !dbg !372

match.arm36:                                      ; preds = %match.next
  %subj.ptr243 = inttoptr i64 %fget4 to ptr, !dbg !372
  %pay.ptr44 = getelementptr inbounds nuw %Expr, ptr %subj.ptr243, i32 0, i32 1, !dbg !372
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !372
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !374
  %fget47 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr46), !dbg !374
  store i64 %fget47, ptr %variant_name, align 8, !dbg !374
  %xm.ptr48 = inttoptr i64 %payload45 to ptr, !dbg !375
  %fget49 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr48), !dbg !375
  store i64 %fget49, ptr %pos, align 8, !dbg !375
  store i64 %fget49, ptr %match.res, align 8, !dbg !375
  br label %match.end, !dbg !375

match.next42:                                     ; preds = %match.next
  br label %match.arm50, !dbg !375

match.arm50:                                      ; preds = %match.next42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !376
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !366
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !366
  br label %match.end, !dbg !366

iter.cond:                                        ; preds = %iter.inc, %match.end
  %i = load i64, ptr %__iter_i, align 8, !dbg !369
  %cmp = icmp slt i64 %i, %len, !dbg !369
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !369

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !369
  %elem = call i64 @List.__index(i64 %fget54, i64 %i.cur), !dbg !369
  store i64 %elem, ptr %arg, align 8, !dbg !369
  %inner55 = load i64, ptr %inner, align 8, !dbg !369
  %self56 = load i64, ptr %self, align 8, !dbg !369
  %arg57 = load i64, ptr %arg, align 8, !dbg !369
  %a.ptr = inttoptr i64 %self56 to ptr, !dbg !369
  %a.ptr58 = inttoptr i64 %arg57 to ptr, !dbg !369
  %call59 = call ptr @Lowerer.lower_pattern(ptr %a.ptr, ptr %a.ptr58), !dbg !369
  %r.nat = ptrtoint ptr %call59 to i64, !dbg !369
  %call60 = call i64 @List.push(i64 %inner55, i64 %r.nat), !dbg !369
  br label %iter.inc, !dbg !369

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !369
  %i.next = add i64 %i.inc, 1, !dbg !369
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !369
  br label %iter.cond, !dbg !369

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !377
  %enum_name61 = load ptr, ptr %enum_name, align 8, !dbg !377
  %v.i64 = ptrtoint ptr %enum_name61 to i64, !dbg !377
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !377
  store i64 %v.i64, ptr %field, align 8, !dbg !377
  %variant_name62 = load ptr, ptr %variant_name, align 8, !dbg !377
  %v.i6463 = ptrtoint ptr %variant_name62 to i64, !dbg !377
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !377
  store i64 %v.i6463, ptr %field64, align 8, !dbg !377
  %pos65 = load i64, ptr %pos, align 8, !dbg !377
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !377
  store i64 %pos65, ptr %field66, align 8, !dbg !377
  %inner67 = load i64, ptr %inner, align 8, !dbg !377
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !377
  store i64 %inner67, ptr %field68, align 8, !dbg !377
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !377
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !377
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !377
  ret i64 %enum.i64, !dbg !377
}

define i64 @Lowerer.lower_field_pattern(ptr %0, ptr %1) !dbg !378 {
entry:
  %self = alloca ptr, align 8, !dbg !377
  store ptr %0, ptr %self, align 8, !dbg !377
  %f = alloca ptr, align 8, !dbg !377
  store ptr %1, ptr %f, align 8, !dbg !377
  %enum_name = alloca ptr, align 8, !dbg !381
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !381
    #dbg_declare(ptr %enum_name, !380, !DIExpression(), !382)
  %f1 = load i64, ptr %f, align 8, !dbg !381
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !381
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !381
  %match.res = alloca i64, align 8, !dbg !381
  store i64 0, ptr %match.res, align 8, !dbg !381
  %is.null = icmp eq i64 %fget, 0, !dbg !381
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !381

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !381
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !381
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !381
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !381
  br label %tag.done, !dbg !381

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !381
  br label %tag.done, !dbg !381

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !381
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !381
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !381
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !381
  %ctag = zext i8 %ctag.i8 to i64, !dbg !381
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !381
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !381

match.end:                                        ; preds = %match.arm4, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !383
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !384
  %enum_name5 = load ptr, ptr %enum_name, align 8, !dbg !384
  %v.i64 = ptrtoint ptr %enum_name5 to i64, !dbg !384
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !384
  store i64 %v.i64, ptr %field, align 8, !dbg !384
  %f6 = load i64, ptr %f, align 8, !dbg !384
  %xm.ptr7 = inttoptr i64 %f6 to ptr, !dbg !384
  %fget8 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr7), !dbg !384
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !384
  store i64 %fget8, ptr %field9, align 8, !dbg !384
  %f10 = load i64, ptr %f, align 8, !dbg !384
  %xm.ptr11 = inttoptr i64 %f10 to ptr, !dbg !384
  %fget12 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr11), !dbg !384
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !384
  store i64 %fget12, ptr %field13, align 8, !dbg !384
  %call = call i64 @List.new(), !dbg !384
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !384
  store i64 %call, ptr %field14, align 8, !dbg !384
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !384
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !384
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !384
  ret i64 %enum.i64, !dbg !384

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !381
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !381
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !381
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !385
  %fget3 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr2), !dbg !385
  store i64 %fget3, ptr %enum_name, align 8, !dbg !385
  store i64 %fget3, ptr %match.res, align 8, !dbg !385
  br label %match.end, !dbg !385

match.next:                                       ; preds = %tag.done
  br label %match.arm4, !dbg !385

match.arm4:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !383
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !383
  br label %match.end, !dbg !383
}

define internal i64 @pattern_pos(ptr %0) !dbg !386 {
entry:
  %e = alloca ptr, align 8, !dbg !384
  store ptr %0, ptr %e, align 8, !dbg !384
  %e1 = load ptr, ptr %e, align 8, !dbg !384
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !384
  %match.res = alloca i64, align 8, !dbg !384
  store i64 0, ptr %match.res, align 8, !dbg !384
  %is.null = icmp eq i64 %v.i64, 0, !dbg !384
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !384

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !384
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !384
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !384
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !384
  br label %tag.done, !dbg !384

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !384
  br label %tag.done, !dbg !384

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !384
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !384
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !384
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !384
  %ctag = zext i8 %ctag.i8 to i64, !dbg !384
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !384
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !384

match.end:                                        ; preds = %match.next244
  %match.val = load i64, ptr %match.res, align 8, !dbg !387
  ret i64 %match.val, !dbg !387

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !384
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !384
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !384
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !388
  %fget = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr), !dbg !388
  ret i64 %fget, !dbg !388

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.IntLit(), !dbg !388
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !388
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !388
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !388
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !388
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !388

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !388
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !388
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !388
  %xm.ptr12 = inttoptr i64 %payload11 to ptr, !dbg !389
  %fget13 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr12), !dbg !389
  ret i64 %fget13, !dbg !389

match.next8:                                      ; preds = %match.next
  %ctor.ptr15 = call ptr @Expr.FloatLit(), !dbg !389
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !389
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !389
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !389
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !389
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !389

match.arm14:                                      ; preds = %match.next8
  %subj.ptr221 = inttoptr i64 %v.i64 to ptr, !dbg !389
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !389
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !389
  %xm.ptr24 = inttoptr i64 %payload23 to ptr, !dbg !390
  %fget25 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr24), !dbg !390
  ret i64 %fget25, !dbg !390

match.next20:                                     ; preds = %match.next8
  %ctor.ptr27 = call ptr @Expr.StringLit(), !dbg !390
  %ctag.ptr28 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr27, i32 0, i32 0, !dbg !390
  %ctag.i829 = load i8, ptr %ctag.ptr28, align 1, !dbg !390
  %ctag30 = zext i8 %ctag.i829 to i64, !dbg !390
  %match.cmp31 = icmp eq i64 %tag, %ctag30, !dbg !390
  br i1 %match.cmp31, label %match.arm26, label %match.next32, !dbg !390

match.arm26:                                      ; preds = %match.next20
  %subj.ptr233 = inttoptr i64 %v.i64 to ptr, !dbg !390
  %pay.ptr34 = getelementptr inbounds nuw %Expr, ptr %subj.ptr233, i32 0, i32 1, !dbg !390
  %payload35 = load i64, ptr %pay.ptr34, align 8, !dbg !390
  %xm.ptr36 = inttoptr i64 %payload35 to ptr, !dbg !391
  %fget37 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr36), !dbg !391
  ret i64 %fget37, !dbg !391

match.next32:                                     ; preds = %match.next20
  %ctor.ptr39 = call ptr @Expr.BoolLit(), !dbg !391
  %ctag.ptr40 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr39, i32 0, i32 0, !dbg !391
  %ctag.i841 = load i8, ptr %ctag.ptr40, align 1, !dbg !391
  %ctag42 = zext i8 %ctag.i841 to i64, !dbg !391
  %match.cmp43 = icmp eq i64 %tag, %ctag42, !dbg !391
  br i1 %match.cmp43, label %match.arm38, label %match.next44, !dbg !391

match.arm38:                                      ; preds = %match.next32
  %subj.ptr245 = inttoptr i64 %v.i64 to ptr, !dbg !391
  %pay.ptr46 = getelementptr inbounds nuw %Expr, ptr %subj.ptr245, i32 0, i32 1, !dbg !391
  %payload47 = load i64, ptr %pay.ptr46, align 8, !dbg !391
  %xm.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !392
  %fget49 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr48), !dbg !392
  ret i64 %fget49, !dbg !392

match.next44:                                     ; preds = %match.next32
  %ctor.ptr51 = call ptr @Expr.Binary(), !dbg !392
  %ctag.ptr52 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr51, i32 0, i32 0, !dbg !392
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !392
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !392
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !392
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !392

match.arm50:                                      ; preds = %match.next44
  %subj.ptr257 = inttoptr i64 %v.i64 to ptr, !dbg !392
  %pay.ptr58 = getelementptr inbounds nuw %Expr, ptr %subj.ptr257, i32 0, i32 1, !dbg !392
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !392
  %xm.ptr60 = inttoptr i64 %payload59 to ptr, !dbg !393
  %fget61 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr60), !dbg !393
  ret i64 %fget61, !dbg !393

match.next56:                                     ; preds = %match.next44
  %ctor.ptr63 = call ptr @Expr.Unary(), !dbg !393
  %ctag.ptr64 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !393
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !393
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !393
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !393
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !393

match.arm62:                                      ; preds = %match.next56
  %subj.ptr269 = inttoptr i64 %v.i64 to ptr, !dbg !393
  %pay.ptr70 = getelementptr inbounds nuw %Expr, ptr %subj.ptr269, i32 0, i32 1, !dbg !393
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !393
  %xm.ptr72 = inttoptr i64 %payload71 to ptr, !dbg !394
  %fget73 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr72), !dbg !394
  ret i64 %fget73, !dbg !394

match.next68:                                     ; preds = %match.next56
  %ctor.ptr75 = call ptr @Expr.Call(), !dbg !394
  %ctag.ptr76 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr75, i32 0, i32 0, !dbg !394
  %ctag.i877 = load i8, ptr %ctag.ptr76, align 1, !dbg !394
  %ctag78 = zext i8 %ctag.i877 to i64, !dbg !394
  %match.cmp79 = icmp eq i64 %tag, %ctag78, !dbg !394
  br i1 %match.cmp79, label %match.arm74, label %match.next80, !dbg !394

match.arm74:                                      ; preds = %match.next68
  %subj.ptr281 = inttoptr i64 %v.i64 to ptr, !dbg !394
  %pay.ptr82 = getelementptr inbounds nuw %Expr, ptr %subj.ptr281, i32 0, i32 1, !dbg !394
  %payload83 = load i64, ptr %pay.ptr82, align 8, !dbg !394
  %xm.ptr84 = inttoptr i64 %payload83 to ptr, !dbg !395
  %fget85 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr84), !dbg !395
  ret i64 %fget85, !dbg !395

match.next80:                                     ; preds = %match.next68
  %ctor.ptr87 = call ptr @Expr.Field(), !dbg !395
  %ctag.ptr88 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !395
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !395
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !395
  %match.cmp91 = icmp eq i64 %tag, %ctag90, !dbg !395
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !395

match.arm86:                                      ; preds = %match.next80
  %subj.ptr293 = inttoptr i64 %v.i64 to ptr, !dbg !395
  %pay.ptr94 = getelementptr inbounds nuw %Expr, ptr %subj.ptr293, i32 0, i32 1, !dbg !395
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !395
  %xm.ptr96 = inttoptr i64 %payload95 to ptr, !dbg !396
  %fget97 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr96), !dbg !396
  ret i64 %fget97, !dbg !396

match.next92:                                     ; preds = %match.next80
  %ctor.ptr99 = call ptr @Expr.Index(), !dbg !396
  %ctag.ptr100 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr99, i32 0, i32 0, !dbg !396
  %ctag.i8101 = load i8, ptr %ctag.ptr100, align 1, !dbg !396
  %ctag102 = zext i8 %ctag.i8101 to i64, !dbg !396
  %match.cmp103 = icmp eq i64 %tag, %ctag102, !dbg !396
  br i1 %match.cmp103, label %match.arm98, label %match.next104, !dbg !396

match.arm98:                                      ; preds = %match.next92
  %subj.ptr2105 = inttoptr i64 %v.i64 to ptr, !dbg !396
  %pay.ptr106 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2105, i32 0, i32 1, !dbg !396
  %payload107 = load i64, ptr %pay.ptr106, align 8, !dbg !396
  %xm.ptr108 = inttoptr i64 %payload107 to ptr, !dbg !397
  %fget109 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr108), !dbg !397
  ret i64 %fget109, !dbg !397

match.next104:                                    ; preds = %match.next92
  %ctor.ptr111 = call ptr @Expr.Propagate(), !dbg !397
  %ctag.ptr112 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr111, i32 0, i32 0, !dbg !397
  %ctag.i8113 = load i8, ptr %ctag.ptr112, align 1, !dbg !397
  %ctag114 = zext i8 %ctag.i8113 to i64, !dbg !397
  %match.cmp115 = icmp eq i64 %tag, %ctag114, !dbg !397
  br i1 %match.cmp115, label %match.arm110, label %match.next116, !dbg !397

match.arm110:                                     ; preds = %match.next104
  %subj.ptr2117 = inttoptr i64 %v.i64 to ptr, !dbg !397
  %pay.ptr118 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2117, i32 0, i32 1, !dbg !397
  %payload119 = load i64, ptr %pay.ptr118, align 8, !dbg !397
  %xm.ptr120 = inttoptr i64 %payload119 to ptr, !dbg !398
  %fget121 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr120), !dbg !398
  ret i64 %fget121, !dbg !398

match.next116:                                    ; preds = %match.next104
  %ctor.ptr123 = call ptr @Expr.Fallback(), !dbg !398
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !398
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !398
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !398
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !398
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !398

match.arm122:                                     ; preds = %match.next116
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !398
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !398
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !398
  %xm.ptr132 = inttoptr i64 %payload131 to ptr, !dbg !399
  %fget133 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr132), !dbg !399
  ret i64 %fget133, !dbg !399

match.next128:                                    ; preds = %match.next116
  %ctor.ptr135 = call ptr @Expr.StructLiteral(), !dbg !399
  %ctag.ptr136 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr135, i32 0, i32 0, !dbg !399
  %ctag.i8137 = load i8, ptr %ctag.ptr136, align 1, !dbg !399
  %ctag138 = zext i8 %ctag.i8137 to i64, !dbg !399
  %match.cmp139 = icmp eq i64 %tag, %ctag138, !dbg !399
  br i1 %match.cmp139, label %match.arm134, label %match.next140, !dbg !399

match.arm134:                                     ; preds = %match.next128
  %subj.ptr2141 = inttoptr i64 %v.i64 to ptr, !dbg !399
  %pay.ptr142 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2141, i32 0, i32 1, !dbg !399
  %payload143 = load i64, ptr %pay.ptr142, align 8, !dbg !399
  %xm.ptr144 = inttoptr i64 %payload143 to ptr, !dbg !400
  %fget145 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr144), !dbg !400
  ret i64 %fget145, !dbg !400

match.next140:                                    ; preds = %match.next128
  %ctor.ptr147 = call ptr @Expr.ArrayLiteral(), !dbg !400
  %ctag.ptr148 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr147, i32 0, i32 0, !dbg !400
  %ctag.i8149 = load i8, ptr %ctag.ptr148, align 1, !dbg !400
  %ctag150 = zext i8 %ctag.i8149 to i64, !dbg !400
  %match.cmp151 = icmp eq i64 %tag, %ctag150, !dbg !400
  br i1 %match.cmp151, label %match.arm146, label %match.next152, !dbg !400

match.arm146:                                     ; preds = %match.next140
  %subj.ptr2153 = inttoptr i64 %v.i64 to ptr, !dbg !400
  %pay.ptr154 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2153, i32 0, i32 1, !dbg !400
  %payload155 = load i64, ptr %pay.ptr154, align 8, !dbg !400
  %xm.ptr156 = inttoptr i64 %payload155 to ptr, !dbg !401
  %fget157 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr156), !dbg !401
  ret i64 %fget157, !dbg !401

match.next152:                                    ; preds = %match.next140
  %ctor.ptr159 = call ptr @Expr.If(), !dbg !401
  %ctag.ptr160 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr159, i32 0, i32 0, !dbg !401
  %ctag.i8161 = load i8, ptr %ctag.ptr160, align 1, !dbg !401
  %ctag162 = zext i8 %ctag.i8161 to i64, !dbg !401
  %match.cmp163 = icmp eq i64 %tag, %ctag162, !dbg !401
  br i1 %match.cmp163, label %match.arm158, label %match.next164, !dbg !401

match.arm158:                                     ; preds = %match.next152
  %subj.ptr2165 = inttoptr i64 %v.i64 to ptr, !dbg !401
  %pay.ptr166 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2165, i32 0, i32 1, !dbg !401
  %payload167 = load i64, ptr %pay.ptr166, align 8, !dbg !401
  %xm.ptr168 = inttoptr i64 %payload167 to ptr, !dbg !402
  %fget169 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr168), !dbg !402
  ret i64 %fget169, !dbg !402

match.next164:                                    ; preds = %match.next152
  %ctor.ptr171 = call ptr @Expr.Match(), !dbg !402
  %ctag.ptr172 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr171, i32 0, i32 0, !dbg !402
  %ctag.i8173 = load i8, ptr %ctag.ptr172, align 1, !dbg !402
  %ctag174 = zext i8 %ctag.i8173 to i64, !dbg !402
  %match.cmp175 = icmp eq i64 %tag, %ctag174, !dbg !402
  br i1 %match.cmp175, label %match.arm170, label %match.next176, !dbg !402

match.arm170:                                     ; preds = %match.next164
  %subj.ptr2177 = inttoptr i64 %v.i64 to ptr, !dbg !402
  %pay.ptr178 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2177, i32 0, i32 1, !dbg !402
  %payload179 = load i64, ptr %pay.ptr178, align 8, !dbg !402
  %xm.ptr180 = inttoptr i64 %payload179 to ptr, !dbg !403
  %fget181 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr180), !dbg !403
  ret i64 %fget181, !dbg !403

match.next176:                                    ; preds = %match.next164
  %ctor.ptr183 = call ptr @Expr.Block(), !dbg !403
  %ctag.ptr184 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr183, i32 0, i32 0, !dbg !403
  %ctag.i8185 = load i8, ptr %ctag.ptr184, align 1, !dbg !403
  %ctag186 = zext i8 %ctag.i8185 to i64, !dbg !403
  %match.cmp187 = icmp eq i64 %tag, %ctag186, !dbg !403
  br i1 %match.cmp187, label %match.arm182, label %match.next188, !dbg !403

match.arm182:                                     ; preds = %match.next176
  %subj.ptr2189 = inttoptr i64 %v.i64 to ptr, !dbg !403
  %pay.ptr190 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2189, i32 0, i32 1, !dbg !403
  %payload191 = load i64, ptr %pay.ptr190, align 8, !dbg !403
  %a.ptr = inttoptr i64 %payload191 to ptr, !dbg !404
  %call = call i64 @block_lb_pos(ptr %a.ptr), !dbg !404
  ret i64 %call, !dbg !404

match.next188:                                    ; preds = %match.next176
  %ctor.ptr193 = call ptr @Expr.Unsafe(), !dbg !404
  %ctag.ptr194 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr193, i32 0, i32 0, !dbg !404
  %ctag.i8195 = load i8, ptr %ctag.ptr194, align 1, !dbg !404
  %ctag196 = zext i8 %ctag.i8195 to i64, !dbg !404
  %match.cmp197 = icmp eq i64 %tag, %ctag196, !dbg !404
  br i1 %match.cmp197, label %match.arm192, label %match.next198, !dbg !404

match.arm192:                                     ; preds = %match.next188
  %subj.ptr2199 = inttoptr i64 %v.i64 to ptr, !dbg !404
  %pay.ptr200 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2199, i32 0, i32 1, !dbg !404
  %payload201 = load i64, ptr %pay.ptr200, align 8, !dbg !404
  ret i64 %payload201, !dbg !405

match.next198:                                    ; preds = %match.next188
  %ctor.ptr203 = call ptr @Expr.Range(), !dbg !405
  %ctag.ptr204 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr203, i32 0, i32 0, !dbg !405
  %ctag.i8205 = load i8, ptr %ctag.ptr204, align 1, !dbg !405
  %ctag206 = zext i8 %ctag.i8205 to i64, !dbg !405
  %match.cmp207 = icmp eq i64 %tag, %ctag206, !dbg !405
  br i1 %match.cmp207, label %match.arm202, label %match.next208, !dbg !405

match.arm202:                                     ; preds = %match.next198
  %subj.ptr2209 = inttoptr i64 %v.i64 to ptr, !dbg !405
  %pay.ptr210 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2209, i32 0, i32 1, !dbg !405
  %payload211 = load i64, ptr %pay.ptr210, align 8, !dbg !405
  %xm.ptr212 = inttoptr i64 %payload211 to ptr, !dbg !406
  %fget213 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr212), !dbg !406
  ret i64 %fget213, !dbg !406

match.next208:                                    ; preds = %match.next198
  %ctor.ptr215 = call ptr @Expr.Closure(), !dbg !406
  %ctag.ptr216 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr215, i32 0, i32 0, !dbg !406
  %ctag.i8217 = load i8, ptr %ctag.ptr216, align 1, !dbg !406
  %ctag218 = zext i8 %ctag.i8217 to i64, !dbg !406
  %match.cmp219 = icmp eq i64 %tag, %ctag218, !dbg !406
  br i1 %match.cmp219, label %match.arm214, label %match.next220, !dbg !406

match.arm214:                                     ; preds = %match.next208
  %subj.ptr2221 = inttoptr i64 %v.i64 to ptr, !dbg !406
  %pay.ptr222 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2221, i32 0, i32 1, !dbg !406
  %payload223 = load i64, ptr %pay.ptr222, align 8, !dbg !406
  %xm.ptr224 = inttoptr i64 %payload223 to ptr, !dbg !407
  %fget225 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr224), !dbg !407
  ret i64 %fget225, !dbg !407

match.next220:                                    ; preds = %match.next208
  %ctor.ptr227 = call ptr @Expr.Slice(), !dbg !407
  %ctag.ptr228 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr227, i32 0, i32 0, !dbg !407
  %ctag.i8229 = load i8, ptr %ctag.ptr228, align 1, !dbg !407
  %ctag230 = zext i8 %ctag.i8229 to i64, !dbg !407
  %match.cmp231 = icmp eq i64 %tag, %ctag230, !dbg !407
  br i1 %match.cmp231, label %match.arm226, label %match.next232, !dbg !407

match.arm226:                                     ; preds = %match.next220
  %subj.ptr2233 = inttoptr i64 %v.i64 to ptr, !dbg !407
  %pay.ptr234 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2233, i32 0, i32 1, !dbg !407
  %payload235 = load i64, ptr %pay.ptr234, align 8, !dbg !407
  %xm.ptr236 = inttoptr i64 %payload235 to ptr, !dbg !408
  %fget237 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr236), !dbg !408
  ret i64 %fget237, !dbg !408

match.next232:                                    ; preds = %match.next220
  %ctor.ptr239 = call ptr @Expr.BitSlice(), !dbg !408
  %ctag.ptr240 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr239, i32 0, i32 0, !dbg !408
  %ctag.i8241 = load i8, ptr %ctag.ptr240, align 1, !dbg !408
  %ctag242 = zext i8 %ctag.i8241 to i64, !dbg !408
  %match.cmp243 = icmp eq i64 %tag, %ctag242, !dbg !408
  br i1 %match.cmp243, label %match.arm238, label %match.next244, !dbg !408

match.arm238:                                     ; preds = %match.next232
  %subj.ptr2245 = inttoptr i64 %v.i64 to ptr, !dbg !408
  %pay.ptr246 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2245, i32 0, i32 1, !dbg !408
  %payload247 = load i64, ptr %pay.ptr246, align 8, !dbg !408
  %xm.ptr248 = inttoptr i64 %payload247 to ptr, !dbg !409
  %fget249 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr248), !dbg !409
  ret i64 %fget249, !dbg !409

match.next244:                                    ; preds = %match.next232
  %ctor.ptr251 = call ptr @Expr.Spread(), !dbg !409
  %ctag.ptr252 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr251, i32 0, i32 0, !dbg !409
  %ctag.i8253 = load i8, ptr %ctag.ptr252, align 1, !dbg !409
  %ctag254 = zext i8 %ctag.i8253 to i64, !dbg !409
  %match.cmp255 = icmp eq i64 %tag, %ctag254, !dbg !409
  br i1 %match.cmp255, label %match.arm250, label %match.end, !dbg !409

match.arm250:                                     ; preds = %match.next244
  %subj.ptr2256 = inttoptr i64 %v.i64 to ptr, !dbg !409
  %pay.ptr257 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2256, i32 0, i32 1, !dbg !409
  %payload258 = load i64, ptr %pay.ptr257, align 8, !dbg !409
  %xm.ptr259 = inttoptr i64 %payload258 to ptr, !dbg !387
  %fget260 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr259), !dbg !387
  ret i64 %fget260, !dbg !387
}

define internal i64 @block_lb_pos(ptr %0) !dbg !410 {
entry:
  %b = alloca ptr, align 8, !dbg !387
  store ptr %0, ptr %b, align 8, !dbg !387
  %b1 = load i64, ptr %b, align 8, !dbg !411
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !411
  %fget = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr), !dbg !411
  ret i64 %fget, !dbg !411
}

declare i64 @Block.__field_get_lb_pos(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower_expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lowerer.lower_expr", linkageName: "Lowerer.lower_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 52, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "body", scope: !2, file: !1, line: 56, type: !7)
!9 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 57, type: !7)
!10 = !DILocation(line: 76, column: 17, scope: !2)
!11 = !DILocation(line: 35, column: 32, scope: !2)
!12 = !DILocation(line: 36, column: 33, scope: !2)
!13 = !DILocation(line: 37, column: 35, scope: !2)
!14 = !DILocation(line: 38, column: 36, scope: !2)
!15 = !DILocation(line: 39, column: 34, scope: !2)
!16 = !DILocation(line: 40, column: 33, scope: !2)
!17 = !DILocation(line: 41, column: 32, scope: !2)
!18 = !DILocation(line: 42, column: 31, scope: !2)
!19 = !DILocation(line: 43, column: 32, scope: !2)
!20 = !DILocation(line: 44, column: 32, scope: !2)
!21 = !DILocation(line: 45, column: 36, scope: !2)
!22 = !DILocation(line: 46, column: 35, scope: !2)
!23 = !DILocation(line: 47, column: 40, scope: !2)
!24 = !DILocation(line: 48, column: 39, scope: !2)
!25 = !DILocation(line: 49, column: 29, scope: !2)
!26 = !DILocation(line: 50, column: 32, scope: !2)
!27 = !DILocation(line: 52, column: 17, scope: !2)
!28 = !DILocation(line: 52, scope: !2)
!29 = !DILocation(line: 53, column: 17, scope: !2)
!30 = !DILocation(line: 56, column: 17, scope: !2)
!31 = !DILocation(line: 56, scope: !2)
!32 = !DILocation(line: 57, column: 17, scope: !2)
!33 = !DILocation(line: 57, scope: !2)
!34 = !DILocation(line: 58, column: 17, scope: !2)
!35 = !DILocation(line: 60, column: 32, scope: !2)
!36 = !DILocation(line: 61, column: 34, scope: !2)
!37 = !DILocation(line: 65, column: 17, scope: !2)
!38 = !DILocation(line: 69, column: 17, scope: !2)
!39 = distinct !DISubprogram(name: "Lowerer.lower_ident", linkageName: "Lowerer.lower_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "id", scope: !39, file: !1, line: 84, type: !7)
!42 = !DILocation(line: 84, column: 9, scope: !39)
!43 = !DILocation(line: 84, scope: !39)
!44 = !DILocation(line: 86, column: 16, scope: !39)
!45 = !DILocation(line: 88, column: 9, scope: !39)
!46 = distinct !DISubprogram(name: "Lowerer.lower_int_lit", linkageName: "Lowerer.lower_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "val", scope: !46, file: !1, line: 94, type: !7)
!49 = !DILocation(line: 94, column: 9, scope: !46)
!50 = !DILocation(line: 94, scope: !46)
!51 = !DILocation(line: 95, column: 9, scope: !46)
!52 = distinct !DISubprogram(name: "Lowerer.lower_float_lit", linkageName: "Lowerer.lower_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54}
!54 = !DILocalVariable(name: "val", scope: !52, file: !1, line: 99, type: !7)
!55 = !DILocation(line: 99, column: 9, scope: !52)
!56 = !DILocation(line: 99, scope: !52)
!57 = !DILocation(line: 100, column: 9, scope: !52)
!58 = distinct !DISubprogram(name: "Lowerer.lower_string_lit", linkageName: "Lowerer.lower_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 104, column: 9, scope: !58)
!60 = distinct !DISubprogram(name: "Lowerer.lower_bool_lit", linkageName: "Lowerer.lower_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 108, column: 9, scope: !60)
!62 = distinct !DISubprogram(name: "Lowerer.lower_binary", linkageName: "Lowerer.lower_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66}
!64 = !DILocalVariable(name: "left", scope: !62, file: !1, line: 112, type: !7)
!65 = !DILocalVariable(name: "right", scope: !62, file: !1, line: 113, type: !7)
!66 = !DILocalVariable(name: "typ", scope: !62, file: !1, line: 115, type: !7)
!67 = !DILocation(line: 112, column: 9, scope: !62)
!68 = !DILocation(line: 112, scope: !62)
!69 = !DILocation(line: 113, column: 9, scope: !62)
!70 = !DILocation(line: 113, scope: !62)
!71 = !DILocation(line: 115, column: 9, scope: !62)
!72 = !DILocation(line: 115, scope: !62)
!73 = !DILocation(line: 116, column: 9, scope: !62)
!74 = distinct !DISubprogram(name: "Lowerer.lower_unary", linkageName: "Lowerer.lower_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77}
!76 = !DILocalVariable(name: "operand", scope: !74, file: !1, line: 122, type: !7)
!77 = !DILocalVariable(name: "typ", scope: !74, file: !1, line: 123, type: !7)
!78 = !DILocation(line: 122, column: 9, scope: !74)
!79 = !DILocation(line: 122, scope: !74)
!80 = !DILocation(line: 123, column: 9, scope: !74)
!81 = !DILocation(line: 123, scope: !74)
!82 = !DILocation(line: 124, column: 9, scope: !74)
!83 = distinct !DISubprogram(name: "Lowerer.lower_call", linkageName: "Lowerer.lower_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86}
!85 = !DILocalVariable(name: "func", scope: !83, file: !1, line: 130, type: !7)
!86 = !DILocalVariable(name: "args", scope: !83, file: !1, line: 131, type: !7)
!87 = !DILocation(line: 130, column: 9, scope: !83)
!88 = !DILocation(line: 130, scope: !83)
!89 = !DILocation(line: 131, column: 9, scope: !83)
!90 = !DILocation(line: 131, scope: !83)
!91 = !DILocation(line: 132, column: 9, scope: !83)
!92 = !DILocation(line: 135, column: 9, scope: !83)
!93 = distinct !DISubprogram(name: "Lowerer.lower_field", linkageName: "Lowerer.lower_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95}
!95 = !DILocalVariable(name: "obj", scope: !93, file: !1, line: 141, type: !7)
!96 = !DILocation(line: 141, column: 9, scope: !93)
!97 = !DILocation(line: 141, scope: !93)
!98 = !DILocation(line: 143, column: 9, scope: !93)
!99 = distinct !DISubprogram(name: "Lowerer.lower_index", linkageName: "Lowerer.lower_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102}
!101 = !DILocalVariable(name: "obj", scope: !99, file: !1, line: 150, type: !7)
!102 = !DILocalVariable(name: "idx", scope: !99, file: !1, line: 151, type: !7)
!103 = !DILocation(line: 150, column: 9, scope: !99)
!104 = !DILocation(line: 150, scope: !99)
!105 = !DILocation(line: 151, column: 9, scope: !99)
!106 = !DILocation(line: 151, scope: !99)
!107 = !DILocation(line: 152, column: 9, scope: !99)
!108 = distinct !DISubprogram(name: "Lowerer.lower_propagate", linkageName: "Lowerer.lower_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123}
!110 = !DILocalVariable(name: "inner", scope: !108, file: !1, line: 248, type: !7)
!111 = !DILocalVariable(name: "ok_id", scope: !108, file: !1, line: 249, type: !7)
!112 = !DILocalVariable(name: "err_id", scope: !108, file: !1, line: 250, type: !7)
!113 = !DILocalVariable(name: "ok_inner", scope: !108, file: !1, line: 253, type: !7)
!114 = !DILocalVariable(name: "ok_pat", scope: !108, file: !1, line: 255, type: !7)
!115 = !DILocalVariable(name: "ok_body", scope: !108, file: !1, line: 258, type: !7)
!116 = !DILocalVariable(name: "err_inner", scope: !108, file: !1, line: 261, type: !7)
!117 = !DILocalVariable(name: "err_pat", scope: !108, file: !1, line: 263, type: !7)
!118 = !DILocalVariable(name: "err_ref", scope: !108, file: !1, line: 267, type: !7)
!119 = !DILocalVariable(name: "err_args", scope: !108, file: !1, line: 268, type: !7)
!120 = !DILocalVariable(name: "err_wrap", scope: !108, file: !1, line: 270, type: !7)
!121 = !DILocalVariable(name: "err_stmts", scope: !108, file: !1, line: 274, type: !7)
!122 = !DILocalVariable(name: "err_body", scope: !108, file: !1, line: 278, type: !7)
!123 = !DILocalVariable(name: "arms", scope: !108, file: !1, line: 283, type: !7)
!124 = !DILocation(line: 236, column: 9, scope: !125)
!125 = distinct !DISubprogram(name: "Lowerer.lower_closure", linkageName: "Lowerer.lower_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128, !129, !130, !131, !132}
!127 = !DILocalVariable(name: "scope_depth", scope: !125, file: !1, line: 224, type: !7)
!128 = !DILocalVariable(name: "params", scope: !125, file: !1, line: 225, type: !7)
!129 = !DILocalVariable(name: "pid", scope: !125, file: !1, line: 227, type: !7)
!130 = !DILocalVariable(name: "pname", scope: !125, file: !1, line: 228, type: !7)
!131 = !DILocalVariable(name: "ppos", scope: !125, file: !1, line: 229, type: !7)
!132 = !DILocalVariable(name: "body", scope: !125, file: !1, line: 233, type: !7)
!133 = !DILocation(line: 248, column: 9, scope: !108)
!134 = !DILocation(line: 248, scope: !108)
!135 = !DILocation(line: 249, column: 9, scope: !108)
!136 = !DILocation(line: 249, scope: !108)
!137 = !DILocation(line: 250, column: 9, scope: !108)
!138 = !DILocation(line: 250, scope: !108)
!139 = !DILocation(line: 253, column: 9, scope: !108)
!140 = !DILocation(line: 253, scope: !108)
!141 = !DILocation(line: 255, column: 9, scope: !108)
!142 = !DILocation(line: 255, scope: !108)
!143 = !DILocation(line: 258, column: 9, scope: !108)
!144 = !DILocation(line: 258, scope: !108)
!145 = !DILocation(line: 261, column: 9, scope: !108)
!146 = !DILocation(line: 261, scope: !108)
!147 = !DILocation(line: 263, column: 9, scope: !108)
!148 = !DILocation(line: 263, scope: !108)
!149 = !DILocation(line: 267, column: 9, scope: !108)
!150 = !DILocation(line: 267, scope: !108)
!151 = !DILocation(line: 268, column: 9, scope: !108)
!152 = !DILocation(line: 268, scope: !108)
!153 = !DILocation(line: 270, column: 9, scope: !108)
!154 = !DILocation(line: 270, scope: !108)
!155 = !DILocation(line: 274, column: 9, scope: !108)
!156 = !DILocation(line: 274, scope: !108)
!157 = !DILocation(line: 278, column: 9, scope: !108)
!158 = !DILocation(line: 278, scope: !108)
!159 = !DILocation(line: 283, column: 9, scope: !108)
!160 = !DILocation(line: 283, scope: !108)
!161 = !DILocation(line: 287, column: 9, scope: !108)
!162 = distinct !DISubprogram(name: "Lowerer.lower_fallback", linkageName: "Lowerer.lower_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165}
!164 = !DILocalVariable(name: "inner", scope: !162, file: !1, line: 293, type: !7)
!165 = !DILocalVariable(name: "default_expr", scope: !162, file: !1, line: 294, type: !7)
!166 = !DILocation(line: 293, column: 9, scope: !162)
!167 = !DILocation(line: 293, scope: !162)
!168 = !DILocation(line: 294, column: 9, scope: !162)
!169 = !DILocation(line: 294, scope: !162)
!170 = !DILocation(line: 298, column: 13, scope: !162)
!171 = !DILocation(line: 301, column: 9, scope: !162)
!172 = distinct !DISubprogram(name: "Lowerer.lower_struct_lit", linkageName: "Lowerer.lower_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175, !176, !177, !178}
!174 = !DILocalVariable(name: "fields", scope: !172, file: !1, line: 158, type: !7)
!175 = !DILocalVariable(name: "fi_val", scope: !172, file: !1, line: 160, type: !7)
!176 = !DILocalVariable(name: "val", scope: !172, file: !1, line: 161, type: !7)
!177 = !DILocalVariable(name: "fi_name", scope: !172, file: !1, line: 162, type: !7)
!178 = !DILocalVariable(name: "fi_pos", scope: !172, file: !1, line: 163, type: !7)
!179 = !DILocation(line: 158, column: 9, scope: !172)
!180 = !DILocation(line: 158, scope: !172)
!181 = !DILocation(line: 159, column: 9, scope: !172)
!182 = !DILocation(line: 160, column: 13, scope: !172)
!183 = !DILocation(line: 160, scope: !172)
!184 = !DILocation(line: 161, column: 13, scope: !172)
!185 = !DILocation(line: 161, scope: !172)
!186 = !DILocation(line: 162, column: 13, scope: !172)
!187 = !DILocation(line: 162, scope: !172)
!188 = !DILocation(line: 163, column: 13, scope: !172)
!189 = !DILocation(line: 163, scope: !172)
!190 = !DILocation(line: 173, column: 9, scope: !172)
!191 = distinct !DISubprogram(name: "Lowerer.lower_array_lit", linkageName: "Lowerer.lower_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !192)
!192 = !{!193}
!193 = !DILocalVariable(name: "elems", scope: !191, file: !1, line: 179, type: !7)
!194 = !DILocation(line: 179, column: 9, scope: !191)
!195 = !DILocation(line: 179, scope: !191)
!196 = !DILocation(line: 180, column: 9, scope: !191)
!197 = !DILocation(line: 183, column: 9, scope: !191)
!198 = distinct !DISubprogram(name: "Lowerer.lower_if", linkageName: "Lowerer.lower_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203}
!200 = !DILocalVariable(name: "cond", scope: !198, file: !1, line: 189, type: !7)
!201 = !DILocalVariable(name: "then_blk", scope: !198, file: !1, line: 190, type: !7)
!202 = !DILocalVariable(name: "else_br", scope: !198, file: !1, line: 191, type: !7)
!203 = !DILocalVariable(name: "lowered", scope: !198, file: !1, line: 194, type: !7)
!204 = !DILocation(line: 189, column: 9, scope: !198)
!205 = !DILocation(line: 189, scope: !198)
!206 = !DILocation(line: 190, column: 9, scope: !198)
!207 = !DILocation(line: 190, scope: !198)
!208 = !DILocation(line: 191, column: 9, scope: !198)
!209 = !DILocation(line: 191, scope: !198)
!210 = !DILocation(line: 195, column: 25, scope: !198)
!211 = !DILocation(line: 199, column: 9, scope: !198)
!212 = !DILocation(line: 194, column: 17, scope: !198)
!213 = !DILocation(line: 194, scope: !198)
!214 = distinct !DISubprogram(name: "Lowerer.lower_match", linkageName: "Lowerer.lower_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !215)
!215 = !{!216, !217, !218, !219, !220, !221, !222, !223}
!216 = !DILocalVariable(name: "subject", scope: !214, file: !1, line: 206, type: !7)
!217 = !DILocalVariable(name: "arms", scope: !214, file: !1, line: 207, type: !7)
!218 = !DILocalVariable(name: "arm_depth", scope: !214, file: !1, line: 209, type: !7)
!219 = !DILocalVariable(name: "arm_pat", scope: !214, file: !1, line: 210, type: !7)
!220 = !DILocalVariable(name: "pat", scope: !214, file: !1, line: 211, type: !7)
!221 = !DILocalVariable(name: "arm_body", scope: !214, file: !1, line: 212, type: !7)
!222 = !DILocalVariable(name: "body", scope: !214, file: !1, line: 213, type: !7)
!223 = !DILocalVariable(name: "arm_pos", scope: !214, file: !1, line: 214, type: !7)
!224 = !DILocation(line: 206, column: 9, scope: !214)
!225 = !DILocation(line: 206, scope: !214)
!226 = !DILocation(line: 207, column: 9, scope: !214)
!227 = !DILocation(line: 207, scope: !214)
!228 = !DILocation(line: 208, column: 9, scope: !214)
!229 = !DILocation(line: 209, column: 13, scope: !214)
!230 = !DILocation(line: 209, scope: !214)
!231 = !DILocation(line: 210, column: 13, scope: !214)
!232 = !DILocation(line: 210, scope: !214)
!233 = !DILocation(line: 211, column: 13, scope: !214)
!234 = !DILocation(line: 211, scope: !214)
!235 = !DILocation(line: 212, column: 13, scope: !214)
!236 = !DILocation(line: 212, scope: !214)
!237 = !DILocation(line: 213, column: 13, scope: !214)
!238 = !DILocation(line: 213, scope: !214)
!239 = !DILocation(line: 214, column: 13, scope: !214)
!240 = !DILocation(line: 214, scope: !214)
!241 = !DILocation(line: 218, column: 9, scope: !214)
!242 = distinct !DISubprogram(name: "Lowerer.lower_range", linkageName: "Lowerer.lower_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !243)
!243 = !{!244, !245}
!244 = !DILocalVariable(name: "start", scope: !242, file: !1, line: 361, type: !7)
!245 = !DILocalVariable(name: "end", scope: !242, file: !1, line: 362, type: !7)
!246 = !DILocation(line: 349, column: 9, scope: !247)
!247 = distinct !DISubprogram(name: "Lowerer.build_result_fallback_match", linkageName: "Lowerer.build_result_fallback_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250, !251, !252, !253, !254}
!249 = !DILocalVariable(name: "ok_id", scope: !247, file: !1, line: 330, type: !7)
!250 = !DILocalVariable(name: "ok_inner", scope: !247, file: !1, line: 333, type: !7)
!251 = !DILocalVariable(name: "ok_pat", scope: !247, file: !1, line: 335, type: !7)
!252 = !DILocalVariable(name: "ok_body", scope: !247, file: !1, line: 338, type: !7)
!253 = !DILocalVariable(name: "err_pat", scope: !247, file: !1, line: 341, type: !7)
!254 = !DILocalVariable(name: "arms", scope: !247, file: !1, line: 345, type: !7)
!255 = !DILocation(line: 361, column: 9, scope: !242)
!256 = !DILocation(line: 361, scope: !242)
!257 = !DILocation(line: 362, column: 9, scope: !242)
!258 = !DILocation(line: 362, scope: !242)
!259 = !DILocation(line: 363, column: 9, scope: !242)
!260 = !DILocation(line: 224, column: 9, scope: !125)
!261 = !DILocation(line: 224, scope: !125)
!262 = !DILocation(line: 225, column: 9, scope: !125)
!263 = !DILocation(line: 225, scope: !125)
!264 = !DILocation(line: 226, column: 9, scope: !125)
!265 = !DILocation(line: 227, column: 13, scope: !125)
!266 = !DILocation(line: 227, scope: !125)
!267 = !DILocation(line: 228, column: 13, scope: !125)
!268 = !DILocation(line: 228, scope: !125)
!269 = !DILocation(line: 229, column: 13, scope: !125)
!270 = !DILocation(line: 229, scope: !125)
!271 = !DILocation(line: 233, column: 9, scope: !125)
!272 = !DILocation(line: 233, scope: !125)
!273 = distinct !DISubprogram(name: "Lowerer.lower_pattern", linkageName: "Lowerer.lower_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !274)
!274 = !{!275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286}
!275 = !DILocalVariable(name: "id", scope: !273, file: !1, line: 380, type: !7)
!276 = !DILocalVariable(name: "val", scope: !273, file: !1, line: 385, type: !7)
!277 = !DILocalVariable(name: "lit", scope: !273, file: !1, line: 386, type: !7)
!278 = !DILocalVariable(name: "val", scope: !273, file: !1, line: 390, type: !7)
!279 = !DILocalVariable(name: "lit", scope: !273, file: !1, line: 391, type: !7)
!280 = !DILocalVariable(name: "lit", scope: !273, file: !1, line: 395, type: !7)
!281 = !DILocalVariable(name: "lit", scope: !273, file: !1, line: 399, type: !7)
!282 = !DILocalVariable(name: "start", scope: !273, file: !1, line: 413, type: !7)
!283 = !DILocalVariable(name: "end", scope: !273, file: !1, line: 414, type: !7)
!284 = !DILocalVariable(name: "range_expr", scope: !273, file: !1, line: 416, type: !7)
!285 = !DILocalVariable(name: "expr", scope: !273, file: !1, line: 423, type: !7)
!286 = !DILocalVariable(name: "pos", scope: !273, file: !1, line: 424, type: !7)
!287 = !DILocation(line: 425, column: 17, scope: !273)
!288 = !DILocation(line: 382, column: 17, scope: !273)
!289 = !DILocation(line: 377, column: 21, scope: !273)
!290 = !DILocation(line: 380, column: 17, scope: !273)
!291 = !DILocation(line: 380, scope: !273)
!292 = !DILocation(line: 385, column: 17, scope: !273)
!293 = !DILocation(line: 385, scope: !273)
!294 = !DILocation(line: 386, column: 17, scope: !273)
!295 = !DILocation(line: 386, scope: !273)
!296 = !DILocation(line: 387, column: 17, scope: !273)
!297 = !DILocation(line: 390, column: 17, scope: !273)
!298 = !DILocation(line: 390, scope: !273)
!299 = !DILocation(line: 391, column: 17, scope: !273)
!300 = !DILocation(line: 391, scope: !273)
!301 = !DILocation(line: 392, column: 17, scope: !273)
!302 = !DILocation(line: 395, column: 17, scope: !273)
!303 = !DILocation(line: 395, scope: !273)
!304 = !DILocation(line: 396, column: 17, scope: !273)
!305 = !DILocation(line: 399, column: 17, scope: !273)
!306 = !DILocation(line: 399, scope: !273)
!307 = !DILocation(line: 400, column: 17, scope: !273)
!308 = !DILocation(line: 405, column: 17, scope: !273)
!309 = !DILocation(line: 409, column: 17, scope: !273)
!310 = !DILocation(line: 413, column: 17, scope: !273)
!311 = !DILocation(line: 413, scope: !273)
!312 = !DILocation(line: 414, column: 17, scope: !273)
!313 = !DILocation(line: 414, scope: !273)
!314 = !DILocation(line: 416, column: 17, scope: !273)
!315 = !DILocation(line: 416, scope: !273)
!316 = !DILocation(line: 419, column: 17, scope: !273)
!317 = !DILocation(line: 423, column: 17, scope: !273)
!318 = !DILocation(line: 423, scope: !273)
!319 = !DILocation(line: 424, column: 17, scope: !273)
!320 = !DILocation(line: 424, scope: !273)
!321 = distinct !DISubprogram(name: "Lowerer.build_option_match", linkageName: "Lowerer.build_option_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !322)
!322 = !{!323, !324, !325, !326, !327, !328}
!323 = !DILocalVariable(name: "val_id", scope: !321, file: !1, line: 305, type: !7)
!324 = !DILocalVariable(name: "some_inner", scope: !321, file: !1, line: 308, type: !7)
!325 = !DILocalVariable(name: "some_pat", scope: !321, file: !1, line: 310, type: !7)
!326 = !DILocalVariable(name: "some_body", scope: !321, file: !1, line: 313, type: !7)
!327 = !DILocalVariable(name: "none_pat", scope: !321, file: !1, line: 316, type: !7)
!328 = !DILocalVariable(name: "arms", scope: !321, file: !1, line: 320, type: !7)
!329 = !DILocation(line: 305, column: 9, scope: !321)
!330 = !DILocation(line: 305, scope: !321)
!331 = !DILocation(line: 308, column: 9, scope: !321)
!332 = !DILocation(line: 308, scope: !321)
!333 = !DILocation(line: 310, column: 9, scope: !321)
!334 = !DILocation(line: 310, scope: !321)
!335 = !DILocation(line: 313, column: 9, scope: !321)
!336 = !DILocation(line: 313, scope: !321)
!337 = !DILocation(line: 316, column: 9, scope: !321)
!338 = !DILocation(line: 316, scope: !321)
!339 = !DILocation(line: 320, column: 9, scope: !321)
!340 = !DILocation(line: 320, scope: !321)
!341 = !DILocation(line: 324, column: 9, scope: !321)
!342 = !DILocation(line: 330, column: 9, scope: !247)
!343 = !DILocation(line: 330, scope: !247)
!344 = !DILocation(line: 333, column: 9, scope: !247)
!345 = !DILocation(line: 333, scope: !247)
!346 = !DILocation(line: 335, column: 9, scope: !247)
!347 = !DILocation(line: 335, scope: !247)
!348 = !DILocation(line: 338, column: 9, scope: !247)
!349 = !DILocation(line: 338, scope: !247)
!350 = !DILocation(line: 341, column: 9, scope: !247)
!351 = !DILocation(line: 341, scope: !247)
!352 = !DILocation(line: 345, column: 9, scope: !247)
!353 = !DILocation(line: 345, scope: !247)
!354 = distinct !DISubprogram(name: "Lowerer.lower_variant_pattern", linkageName: "Lowerer.lower_variant_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !355)
!355 = !{!356, !357, !358, !359}
!356 = !DILocalVariable(name: "enum_name", scope: !354, file: !1, line: 433, type: !7)
!357 = !DILocalVariable(name: "variant_name", scope: !354, file: !1, line: 434, type: !7)
!358 = !DILocalVariable(name: "pos", scope: !354, file: !1, line: 435, type: !7)
!359 = !DILocalVariable(name: "inner", scope: !354, file: !1, line: 457, type: !7)
!360 = !DILocation(line: 433, column: 9, scope: !354)
!361 = !DILocation(line: 433, scope: !354)
!362 = !DILocation(line: 434, column: 9, scope: !354)
!363 = !DILocation(line: 434, scope: !354)
!364 = !DILocation(line: 435, column: 9, scope: !354)
!365 = !DILocation(line: 435, scope: !354)
!366 = !DILocation(line: 453, column: 30, scope: !354)
!367 = !DILocation(line: 457, column: 9, scope: !354)
!368 = !DILocation(line: 457, scope: !354)
!369 = !DILocation(line: 458, column: 9, scope: !354)
!370 = !DILocation(line: 439, column: 30, scope: !354)
!371 = !DILocation(line: 440, column: 21, scope: !354)
!372 = !DILocation(line: 443, column: 38, scope: !354)
!373 = !DILocation(line: 442, column: 51, scope: !354)
!374 = !DILocation(line: 448, column: 30, scope: !354)
!375 = !DILocation(line: 449, column: 21, scope: !354)
!376 = !DILocation(line: 452, column: 27, scope: !354)
!377 = !DILocation(line: 462, column: 9, scope: !354)
!378 = distinct !DISubprogram(name: "Lowerer.lower_field_pattern", linkageName: "Lowerer.lower_field_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !379)
!379 = !{!380}
!380 = !DILocalVariable(name: "enum_name", scope: !378, file: !1, line: 469, type: !7)
!381 = !DILocation(line: 469, column: 9, scope: !378)
!382 = !DILocation(line: 469, scope: !378)
!383 = !DILocation(line: 472, column: 30, scope: !378)
!384 = !DILocation(line: 474, column: 9, scope: !378)
!385 = !DILocation(line: 471, column: 43, scope: !378)
!386 = distinct !DISubprogram(name: "pattern_pos", linkageName: "pattern_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!387 = !DILocation(line: 506, column: 29, scope: !386)
!388 = !DILocation(line: 484, column: 28, scope: !386)
!389 = !DILocation(line: 485, column: 29, scope: !386)
!390 = !DILocation(line: 486, column: 31, scope: !386)
!391 = !DILocation(line: 487, column: 32, scope: !386)
!392 = !DILocation(line: 488, column: 30, scope: !386)
!393 = !DILocation(line: 489, column: 29, scope: !386)
!394 = !DILocation(line: 490, column: 28, scope: !386)
!395 = !DILocation(line: 491, column: 27, scope: !386)
!396 = !DILocation(line: 492, column: 28, scope: !386)
!397 = !DILocation(line: 493, column: 28, scope: !386)
!398 = !DILocation(line: 494, column: 32, scope: !386)
!399 = !DILocation(line: 495, column: 31, scope: !386)
!400 = !DILocation(line: 496, column: 36, scope: !386)
!401 = !DILocation(line: 497, column: 35, scope: !386)
!402 = !DILocation(line: 498, column: 25, scope: !386)
!403 = !DILocation(line: 499, column: 28, scope: !386)
!404 = !DILocation(line: 500, column: 28, scope: !386)
!405 = !DILocation(line: 501, column: 29, scope: !386)
!406 = !DILocation(line: 502, column: 28, scope: !386)
!407 = !DILocation(line: 503, column: 30, scope: !386)
!408 = !DILocation(line: 504, column: 28, scope: !386)
!409 = !DILocation(line: 505, column: 31, scope: !386)
!410 = distinct !DISubprogram(name: "block_lb_pos", linkageName: "block_lb_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!411 = !DILocation(line: 512, column: 5, scope: !410)

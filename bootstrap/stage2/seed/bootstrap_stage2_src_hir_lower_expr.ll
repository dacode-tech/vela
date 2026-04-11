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

match.end:                                        ; preds = %match.next278
  %match.val = load i64, ptr %match.res, align 8, !dbg !8
  %ret.ptr306 = inttoptr i64 %match.val to ptr, !dbg !8
  ret ptr %ret.ptr306, !dbg !8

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
  br i1 %match.cmp293, label %match.arm288, label %match.end, !dbg !30

match.arm288:                                     ; preds = %match.next278
  %subj.ptr2294 = inttoptr i64 %v.i64 to ptr, !dbg !30
  %pay.ptr295 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2294, i32 0, i32 1, !dbg !30
  %payload296 = load i64, ptr %pay.ptr295, align 8, !dbg !30
  %self297 = load i64, ptr %self, align 8, !dbg !30
  %xm.ptr298 = inttoptr i64 %payload296 to ptr, !dbg !30
  %fget299 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr298), !dbg !30
  %call300 = call i64 @Lowerer.error(i64 %self297, i64 %fget299, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !30
  %TYPE_I64301 = load i64, ptr @TYPE_I64, align 8, !dbg !8
  %xm.ptr302 = inttoptr i64 %payload296 to ptr, !dbg !8
  %fget303 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr302), !dbg !8
  %call304 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64301, i64 %fget303), !dbg !8
  %ret.ptr305 = inttoptr i64 %call304 to ptr, !dbg !8
  ret ptr %ret.ptr305, !dbg !8
}

declare i64 @Expr.Ident()

define i64 @Lowerer.lower_ident(ptr %0, ptr %1) !dbg !31 {
entry:
  %self = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %self, align 8, !dbg !8
  %e = alloca ptr, align 8, !dbg !8
  store ptr %1, ptr %e, align 8, !dbg !8
  %id = alloca i64, align 8, !dbg !34
  %self1 = load i64, ptr %self, align 8, !dbg !34
  %e2 = load i64, ptr %e, align 8, !dbg !34
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !34
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !34
  %call = call i64 @Lowerer.resolve_name(i64 %self1, i64 %fget), !dbg !34
  store i64 %call, ptr %id, align 8, !dbg !34
    #dbg_declare(ptr %id, !33, !DIExpression(), !35)
  %id3 = load i64, ptr %id, align 8, !dbg !34
  %eq = icmp eq i64 %id3, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !36
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !36
  store i64 %call5, ptr %id, align 8, !dbg !36
  br label %merge, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %e6 = load i64, ptr %e, align 8, !dbg !37
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !37
  %fget8 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr7), !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %fget8, ptr %field, align 8, !dbg !37
  %id9 = load i64, ptr %id, align 8, !dbg !37
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 %id9, ptr %field10, align 8, !dbg !37
  %e11 = load i64, ptr %e, align 8, !dbg !37
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !37
  %fget13 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr12), !dbg !37
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %fget13, ptr %field14, align 8, !dbg !37
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !37
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !37
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %enum.ptr = call ptr @HirExpr.Ident(i64 %struct.i64), !dbg !37
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !37
  ret i64 %enum.i64, !dbg !37
}

declare i64 @Expr.IntLit()

define i64 @Lowerer.lower_int_lit(ptr %0, ptr %1) !dbg !38 {
entry:
  %self = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %self, align 8, !dbg !37
  %e = alloca ptr, align 8, !dbg !37
  store ptr %1, ptr %e, align 8, !dbg !37
  %e1 = load i64, ptr %e, align 8, !dbg !41
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !41
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !41
  %call = call i64 @parse_int_literal(i64 %fget), !dbg !41
  %val = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %val, align 8, !dbg !41
    #dbg_declare(ptr %val, !40, !DIExpression(), !42)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !43
  %e2 = load i64, ptr %e, align 8, !dbg !43
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !43
  %fget4 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !43
  %call5 = call i64 @hir_int_lit(i64 %call, i64 %TYPE_I64, i64 %fget4), !dbg !43
  ret i64 %call5, !dbg !43
}

declare i64 @Expr.FloatLit()

define i64 @Lowerer.lower_float_lit(ptr %0, ptr %1) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %self, align 8, !dbg !43
  %e = alloca ptr, align 8, !dbg !43
  store ptr %1, ptr %e, align 8, !dbg !43
  %e1 = load i64, ptr %e, align 8, !dbg !47
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !47
  %fget = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr), !dbg !47
  %call = call i64 @parse_float_literal(i64 %fget), !dbg !47
  %val = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %val, align 8, !dbg !47
    #dbg_declare(ptr %val, !46, !DIExpression(), !48)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !49
  %e2 = load i64, ptr %e, align 8, !dbg !49
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !49
  %fget4 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !49
  %call5 = call i64 @hir_float_lit(i64 %call, i64 %TYPE_F64, i64 %fget4), !dbg !49
  ret i64 %call5, !dbg !49
}

declare i64 @Expr.StringLit()

define i64 @Lowerer.lower_string_lit(ptr %0, ptr %1) !dbg !50 {
entry:
  %self = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %self, align 8, !dbg !49
  %e = alloca ptr, align 8, !dbg !49
  store ptr %1, ptr %e, align 8, !dbg !49
  %e1 = load i64, ptr %e, align 8, !dbg !51
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !51
  %fget = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr), !dbg !51
  %e2 = load i64, ptr %e, align 8, !dbg !51
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !51
  %fget4 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !51
  %call = call i64 @hir_string_lit(i64 %fget, i64 %fget4), !dbg !51
  ret i64 %call, !dbg !51
}

declare i64 @Expr.BoolLit()

define i64 @Lowerer.lower_bool_lit(ptr %0, ptr %1) !dbg !52 {
entry:
  %self = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %self, align 8, !dbg !51
  %e = alloca ptr, align 8, !dbg !51
  store ptr %1, ptr %e, align 8, !dbg !51
  %e1 = load i64, ptr %e, align 8, !dbg !53
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !53
  %fget = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr), !dbg !53
  %e2 = load i64, ptr %e, align 8, !dbg !53
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !53
  %fget4 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !53
  %call = call i64 @hir_bool_lit(i64 %fget, i64 %fget4), !dbg !53
  ret i64 %call, !dbg !53
}

declare i64 @Expr.Binary()

define i64 @Lowerer.lower_binary(ptr %0, ptr %1) !dbg !54 {
entry:
  %self = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %self, align 8, !dbg !53
  %e = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %e, align 8, !dbg !53
  %self1 = load i64, ptr %self, align 8, !dbg !59
  %e2 = load i64, ptr %e, align 8, !dbg !59
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !59
  %fget = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr), !dbg !59
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !59
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !59
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !59
  %r.i64 = ptrtoint ptr %call to i64, !dbg !59
  %left = alloca i64, align 8, !dbg !59
  store i64 %r.i64, ptr %left, align 8, !dbg !59
    #dbg_declare(ptr %left, !56, !DIExpression(), !60)
  %self4 = load i64, ptr %self, align 8, !dbg !61
  %e5 = load i64, ptr %e, align 8, !dbg !61
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !61
  %fget7 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr6), !dbg !61
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !61
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !61
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !61
  %r.i6411 = ptrtoint ptr %call10 to i64, !dbg !61
  %right = alloca i64, align 8, !dbg !61
  store i64 %r.i6411, ptr %right, align 8, !dbg !61
    #dbg_declare(ptr %right, !57, !DIExpression(), !62)
  %call12 = call i64 @hir_expr_type(i64 %r.i64), !dbg !63
  %typ = alloca i64, align 8, !dbg !63
  store i64 %call12, ptr %typ, align 8, !dbg !63
    #dbg_declare(ptr %typ, !58, !DIExpression(), !64)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %r.i64, ptr %field, align 8, !dbg !65
  %e13 = load i64, ptr %e, align 8, !dbg !65
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !65
  %fget15 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr14), !dbg !65
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !65
  store i64 %fget15, ptr %field16, align 8, !dbg !65
  %e17 = load i64, ptr %e, align 8, !dbg !65
  %xm.ptr18 = inttoptr i64 %e17 to ptr, !dbg !65
  %fget19 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr18), !dbg !65
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !65
  store i64 %fget19, ptr %field20, align 8, !dbg !65
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !65
  store i64 %r.i6411, ptr %field21, align 8, !dbg !65
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !65
  store i64 %call12, ptr %field22, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !65
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !65
  ret i64 %enum.i64, !dbg !65
}

declare i64 @Expr.Unary()

define i64 @Lowerer.lower_unary(ptr %0, ptr %1) !dbg !66 {
entry:
  %self = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %self, align 8, !dbg !65
  %e = alloca ptr, align 8, !dbg !65
  store ptr %1, ptr %e, align 8, !dbg !65
  %self1 = load i64, ptr %self, align 8, !dbg !70
  %e2 = load i64, ptr %e, align 8, !dbg !70
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !70
  %fget = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr), !dbg !70
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !70
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !70
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !70
  %r.i64 = ptrtoint ptr %call to i64, !dbg !70
  %operand = alloca i64, align 8, !dbg !70
  store i64 %r.i64, ptr %operand, align 8, !dbg !70
    #dbg_declare(ptr %operand, !68, !DIExpression(), !71)
  %call4 = call i64 @hir_expr_type(i64 %r.i64), !dbg !72
  %typ = alloca i64, align 8, !dbg !72
  store i64 %call4, ptr %typ, align 8, !dbg !72
    #dbg_declare(ptr %typ, !69, !DIExpression(), !73)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %e5 = load i64, ptr %e, align 8, !dbg !74
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !74
  %fget7 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr6), !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !74
  store i64 %fget7, ptr %field, align 8, !dbg !74
  %e8 = load i64, ptr %e, align 8, !dbg !74
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !74
  %fget10 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr9), !dbg !74
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !74
  store i64 %fget10, ptr %field11, align 8, !dbg !74
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !74
  store i64 %r.i64, ptr %field12, align 8, !dbg !74
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !74
  store i64 %call4, ptr %field13, align 8, !dbg !74
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !74
  %enum.ptr = call ptr @HirExpr.Unary(i64 %struct.i64), !dbg !74
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !74
  ret i64 %enum.i64, !dbg !74
}

declare i64 @Expr.Call()

define i64 @Lowerer.lower_call(ptr %0, ptr %1) !dbg !75 {
entry:
  %self = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %self, align 8, !dbg !74
  %e = alloca ptr, align 8, !dbg !74
  store ptr %1, ptr %e, align 8, !dbg !74
  %self1 = load i64, ptr %self, align 8, !dbg !79
  %e2 = load i64, ptr %e, align 8, !dbg !79
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !79
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !79
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !79
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !79
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !79
  %r.i64 = ptrtoint ptr %call to i64, !dbg !79
  %func = alloca i64, align 8, !dbg !79
  store i64 %r.i64, ptr %func, align 8, !dbg !79
    #dbg_declare(ptr %func, !77, !DIExpression(), !80)
  %args = alloca i64, align 8, !dbg !81
  %call4 = call i64 @List.new(), !dbg !81
  store i64 %call4, ptr %args, align 8, !dbg !81
    #dbg_declare(ptr %args, !78, !DIExpression(), !82)
  %e5 = load i64, ptr %e, align 8, !dbg !83
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !83
  %fget7 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr6), !dbg !83
  %len = call i64 @List.len(i64 %fget7), !dbg !83
  %__iter_i = alloca i64, align 8, !dbg !83
  %a = alloca i64, align 8, !dbg !83
  store i64 0, ptr %__iter_i, align 8, !dbg !83
  br label %iter.cond, !dbg !83

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !83
  %cmp = icmp slt i64 %i, %len, !dbg !83
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !83

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !83
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !83
  store i64 %elem, ptr %a, align 8, !dbg !83
  %args8 = load i64, ptr %args, align 8, !dbg !83
  %self9 = load i64, ptr %self, align 8, !dbg !83
  %a10 = load i64, ptr %a, align 8, !dbg !83
  %a.ptr11 = inttoptr i64 %self9 to ptr, !dbg !83
  %a.ptr12 = inttoptr i64 %a10 to ptr, !dbg !83
  %call13 = call ptr @Lowerer.lower_expr(ptr %a.ptr11, ptr %a.ptr12), !dbg !83
  %r.i6414 = ptrtoint ptr %call13 to i64, !dbg !83
  %call15 = call i64 @List.push(i64 %args8, i64 %r.i6414), !dbg !83
  br label %iter.inc, !dbg !83

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !83
  %i.next = add i64 %i.inc, 1, !dbg !83
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !83
  br label %iter.cond, !dbg !83

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 %r.i64, ptr %field, align 8, !dbg !84
  %e16 = load i64, ptr %e, align 8, !dbg !84
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !84
  %fget18 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr17), !dbg !84
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 %fget18, ptr %field19, align 8, !dbg !84
  %args20 = load i64, ptr %args, align 8, !dbg !84
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 %args20, ptr %field21, align 8, !dbg !84
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !84
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 %TYPE_VOID, ptr %field22, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  %enum.ptr = call ptr @HirExpr.Call(i64 %struct.i64), !dbg !84
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !84
  ret i64 %enum.i64, !dbg !84
}

declare i64 @Expr.Field()

define i64 @Lowerer.lower_field(ptr %0, ptr %1) !dbg !85 {
entry:
  %self = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %self, align 8, !dbg !84
  %e = alloca ptr, align 8, !dbg !84
  store ptr %1, ptr %e, align 8, !dbg !84
  %self1 = load i64, ptr %self, align 8, !dbg !88
  %e2 = load i64, ptr %e, align 8, !dbg !88
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !88
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !88
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !88
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !88
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !88
  %r.i64 = ptrtoint ptr %call to i64, !dbg !88
  %obj = alloca i64, align 8, !dbg !88
  store i64 %r.i64, ptr %obj, align 8, !dbg !88
    #dbg_declare(ptr %obj, !87, !DIExpression(), !89)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !90
  store i64 %r.i64, ptr %field, align 8, !dbg !90
  %e4 = load i64, ptr %e, align 8, !dbg !90
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !90
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !90
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !90
  store i64 %fget6, ptr %field7, align 8, !dbg !90
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !90
  store i64 0, ptr %field8, align 8, !dbg !90
  %e9 = load i64, ptr %e, align 8, !dbg !90
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !90
  %fget11 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr10), !dbg !90
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !90
  store i64 %fget11, ptr %field12, align 8, !dbg !90
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !90
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !90
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !90
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !90
  %enum.ptr = call ptr @HirExpr.FieldAccess(i64 %struct.i64), !dbg !90
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !90
  ret i64 %enum.i64, !dbg !90
}

declare i64 @Expr.Index()

define i64 @Lowerer.lower_index(ptr %0, ptr %1) !dbg !91 {
entry:
  %self = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %self, align 8, !dbg !90
  %e = alloca ptr, align 8, !dbg !90
  store ptr %1, ptr %e, align 8, !dbg !90
  %self1 = load i64, ptr %self, align 8, !dbg !95
  %e2 = load i64, ptr %e, align 8, !dbg !95
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !95
  %fget = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr), !dbg !95
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !95
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !95
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !95
  %r.i64 = ptrtoint ptr %call to i64, !dbg !95
  %obj = alloca i64, align 8, !dbg !95
  store i64 %r.i64, ptr %obj, align 8, !dbg !95
    #dbg_declare(ptr %obj, !93, !DIExpression(), !96)
  %self4 = load i64, ptr %self, align 8, !dbg !97
  %e5 = load i64, ptr %e, align 8, !dbg !97
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !97
  %fget7 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr6), !dbg !97
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !97
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !97
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !97
  %r.i6411 = ptrtoint ptr %call10 to i64, !dbg !97
  %idx = alloca i64, align 8, !dbg !97
  store i64 %r.i6411, ptr %idx, align 8, !dbg !97
    #dbg_declare(ptr %idx, !94, !DIExpression(), !98)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !99
  store i64 %r.i64, ptr %field, align 8, !dbg !99
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !99
  store i64 %r.i6411, ptr %field12, align 8, !dbg !99
  %e13 = load i64, ptr %e, align 8, !dbg !99
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !99
  %fget15 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr14), !dbg !99
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !99
  store i64 %fget15, ptr %field16, align 8, !dbg !99
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !99
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !99
  store i64 %TYPE_VOID, ptr %field17, align 8, !dbg !99
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !99
  %enum.ptr = call ptr @HirExpr.Index(i64 %struct.i64), !dbg !99
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !99
  ret i64 %enum.i64, !dbg !99
}

declare i64 @Expr.Propagate()

define i64 @Lowerer.lower_propagate(ptr %0, ptr %1) !dbg !100 {
entry:
  %self = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %self, align 8, !dbg !116
  %e = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %e, align 8, !dbg !116
  %self1 = load i64, ptr %self, align 8, !dbg !125
  %e2 = load i64, ptr %e, align 8, !dbg !125
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !125
  %fget = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr), !dbg !125
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !125
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !125
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !125
  %r.i64 = ptrtoint ptr %call to i64, !dbg !125
  %inner = alloca i64, align 8, !dbg !125
  store i64 %r.i64, ptr %inner, align 8, !dbg !125
    #dbg_declare(ptr %inner, !102, !DIExpression(), !126)
  %self4 = load i64, ptr %self, align 8, !dbg !127
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !127
  %ok_id = alloca i64, align 8, !dbg !127
  store i64 %call5, ptr %ok_id, align 8, !dbg !127
    #dbg_declare(ptr %ok_id, !103, !DIExpression(), !128)
  %self6 = load i64, ptr %self, align 8, !dbg !129
  %call7 = call i64 @Lowerer.next_binding_id(i64 %self6), !dbg !129
  %err_id = alloca i64, align 8, !dbg !129
  store i64 %call7, ptr %err_id, align 8, !dbg !129
    #dbg_declare(ptr %err_id, !104, !DIExpression(), !130)
  %ok_inner = alloca i64, align 8, !dbg !131
  %call8 = call i64 @List.new(), !dbg !131
  store i64 %call8, ptr %ok_inner, align 8, !dbg !131
    #dbg_declare(ptr %ok_inner, !105, !DIExpression(), !132)
  %ok_inner9 = load i64, ptr %ok_inner, align 8, !dbg !131
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !131
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !131
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !131
  store i64 %call5, ptr %field10, align 8, !dbg !131
  %e11 = load i64, ptr %e, align 8, !dbg !131
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !131
  %fget13 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr12), !dbg !131
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !131
  store i64 %fget13, ptr %field14, align 8, !dbg !131
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !131
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !131
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !131
  %call15 = call i64 @List.push(i64 %ok_inner9, i64 %enum.i64), !dbg !131
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !133
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !133
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !133
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !133
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !133
  %e19 = load i64, ptr %e, align 8, !dbg !133
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !133
  %fget21 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr20), !dbg !133
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !133
  store i64 %fget21, ptr %field22, align 8, !dbg !133
  %ok_inner23 = load i64, ptr %ok_inner, align 8, !dbg !133
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !133
  store i64 %ok_inner23, ptr %field24, align 8, !dbg !133
  %struct.i6425 = ptrtoint ptr %struct16 to i64, !dbg !133
  %enum.ptr26 = call ptr @HirPattern.Variant(i64 %struct.i6425), !dbg !133
  %enum.i6427 = ptrtoint ptr %enum.ptr26 to i64, !dbg !133
  %ok_pat = alloca i64, align 8, !dbg !133
  store i64 %enum.i6427, ptr %ok_pat, align 8, !dbg !133
    #dbg_declare(ptr %ok_pat, !106, !DIExpression(), !134)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !135
  %e28 = load i64, ptr %e, align 8, !dbg !135
  %xm.ptr29 = inttoptr i64 %e28 to ptr, !dbg !135
  %fget30 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr29), !dbg !135
  %call31 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_VOID, i64 %fget30), !dbg !135
  %ok_body = alloca i64, align 8, !dbg !135
  store i64 %call31, ptr %ok_body, align 8, !dbg !135
    #dbg_declare(ptr %ok_body, !107, !DIExpression(), !136)
  %err_inner = alloca i64, align 8, !dbg !137
  %call32 = call i64 @List.new(), !dbg !137
  store i64 %call32, ptr %err_inner, align 8, !dbg !137
    #dbg_declare(ptr %err_inner, !108, !DIExpression(), !138)
  %err_inner33 = load i64, ptr %err_inner, align 8, !dbg !137
  %struct34 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !137
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 0, !dbg !137
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field35, align 8, !dbg !137
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 1, !dbg !137
  store i64 %call7, ptr %field36, align 8, !dbg !137
  %e37 = load i64, ptr %e, align 8, !dbg !137
  %xm.ptr38 = inttoptr i64 %e37 to ptr, !dbg !137
  %fget39 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr38), !dbg !137
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 2, !dbg !137
  store i64 %fget39, ptr %field40, align 8, !dbg !137
  %struct.i6441 = ptrtoint ptr %struct34 to i64, !dbg !137
  %enum.ptr42 = call ptr @HirPattern.Ident(i64 %struct.i6441), !dbg !137
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !137
  %call44 = call i64 @List.push(i64 %err_inner33, i64 %enum.i6443), !dbg !137
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !139
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !139
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field46, align 8, !dbg !139
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !139
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field47, align 8, !dbg !139
  %e48 = load i64, ptr %e, align 8, !dbg !139
  %xm.ptr49 = inttoptr i64 %e48 to ptr, !dbg !139
  %fget50 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr49), !dbg !139
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !139
  store i64 %fget50, ptr %field51, align 8, !dbg !139
  %err_inner52 = load i64, ptr %err_inner, align 8, !dbg !139
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 3, !dbg !139
  store i64 %err_inner52, ptr %field53, align 8, !dbg !139
  %struct.i6454 = ptrtoint ptr %struct45 to i64, !dbg !139
  %enum.ptr55 = call ptr @HirPattern.Variant(i64 %struct.i6454), !dbg !139
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !139
  %err_pat = alloca i64, align 8, !dbg !139
  store i64 %enum.i6456, ptr %err_pat, align 8, !dbg !139
    #dbg_declare(ptr %err_pat, !109, !DIExpression(), !140)
  %TYPE_VOID57 = load i64, ptr @TYPE_VOID, align 8, !dbg !141
  %e58 = load i64, ptr %e, align 8, !dbg !141
  %xm.ptr59 = inttoptr i64 %e58 to ptr, !dbg !141
  %fget60 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr59), !dbg !141
  %call61 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call7, i64 %TYPE_VOID57, i64 %fget60), !dbg !141
  %err_ref = alloca i64, align 8, !dbg !141
  store i64 %call61, ptr %err_ref, align 8, !dbg !141
    #dbg_declare(ptr %err_ref, !110, !DIExpression(), !142)
  %err_args = alloca i64, align 8, !dbg !143
  %call62 = call i64 @List.new(), !dbg !143
  store i64 %call62, ptr %err_args, align 8, !dbg !143
    #dbg_declare(ptr %err_args, !111, !DIExpression(), !144)
  %err_args63 = load i64, ptr %err_args, align 8, !dbg !143
  %call64 = call i64 @List.push(i64 %err_args63, i64 %call61), !dbg !143
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %TYPE_VOID66 = load i64, ptr @TYPE_VOID, align 8, !dbg !145
  %e67 = load i64, ptr %e, align 8, !dbg !145
  %xm.ptr68 = inttoptr i64 %e67 to ptr, !dbg !145
  %fget69 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr68), !dbg !145
  %call70 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 0, i64 %TYPE_VOID66, i64 %fget69), !dbg !145
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !145
  store i64 %call70, ptr %field71, align 8, !dbg !145
  %e72 = load i64, ptr %e, align 8, !dbg !145
  %xm.ptr73 = inttoptr i64 %e72 to ptr, !dbg !145
  %fget74 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr73), !dbg !145
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !145
  store i64 %fget74, ptr %field75, align 8, !dbg !145
  %err_args76 = load i64, ptr %err_args, align 8, !dbg !145
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !145
  store i64 %err_args76, ptr %field77, align 8, !dbg !145
  %TYPE_VOID78 = load i64, ptr @TYPE_VOID, align 8, !dbg !145
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !145
  store i64 %TYPE_VOID78, ptr %field79, align 8, !dbg !145
  %struct.i6480 = ptrtoint ptr %struct65 to i64, !dbg !145
  %enum.ptr81 = call ptr @HirExpr.Call(i64 %struct.i6480), !dbg !145
  %enum.i6482 = ptrtoint ptr %enum.ptr81 to i64, !dbg !145
  %err_wrap = alloca i64, align 8, !dbg !145
  store i64 %enum.i6482, ptr %err_wrap, align 8, !dbg !145
    #dbg_declare(ptr %err_wrap, !112, !DIExpression(), !146)
  %err_stmts = alloca i64, align 8, !dbg !147
  %call83 = call i64 @List.new(), !dbg !147
  store i64 %call83, ptr %err_stmts, align 8, !dbg !147
    #dbg_declare(ptr %err_stmts, !113, !DIExpression(), !148)
  %err_stmts84 = load i64, ptr %err_stmts, align 8, !dbg !147
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %e86 = load i64, ptr %e, align 8, !dbg !147
  %xm.ptr87 = inttoptr i64 %e86 to ptr, !dbg !147
  %fget88 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr87), !dbg !147
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !147
  store i64 %fget88, ptr %field89, align 8, !dbg !147
  %tag = call i64 @Option.Some(), !dbg !147
  %shl = shl i64 %enum.i6482, 8, !dbg !147
  %enum = or i64 %shl, %tag, !dbg !147
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !147
  store i64 %enum, ptr %field90, align 8, !dbg !147
  %struct.i6491 = ptrtoint ptr %struct85 to i64, !dbg !147
  %enum.ptr92 = call ptr @HirStmt.Return(i64 %struct.i6491), !dbg !147
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !147
  %call94 = call i64 @List.push(i64 %err_stmts84, i64 %enum.i6493), !dbg !147
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !149
  %e96 = load i64, ptr %e, align 8, !dbg !149
  %xm.ptr97 = inttoptr i64 %e96 to ptr, !dbg !149
  %fget98 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr97), !dbg !149
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !149
  store i64 %fget98, ptr %field99, align 8, !dbg !149
  %err_stmts100 = load i64, ptr %err_stmts, align 8, !dbg !149
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !149
  store i64 %err_stmts100, ptr %field101, align 8, !dbg !149
  %etag = call i64 @Option.None(), !dbg !149
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !149
  store i64 %etag, ptr %field102, align 8, !dbg !149
  %TYPE_VOID103 = load i64, ptr @TYPE_VOID, align 8, !dbg !149
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 3, !dbg !149
  store i64 %TYPE_VOID103, ptr %field104, align 8, !dbg !149
  %struct.i64105 = ptrtoint ptr %struct95 to i64, !dbg !149
  %enum.ptr106 = call ptr @HirExpr.Block(i64 %struct.i64105), !dbg !149
  %enum.i64107 = ptrtoint ptr %enum.ptr106 to i64, !dbg !149
  %err_body = alloca i64, align 8, !dbg !149
  store i64 %enum.i64107, ptr %err_body, align 8, !dbg !149
    #dbg_declare(ptr %err_body, !114, !DIExpression(), !150)
  %arms = alloca i64, align 8, !dbg !151
  %call108 = call i64 @List.new(), !dbg !151
  store i64 %call108, ptr %arms, align 8, !dbg !151
    #dbg_declare(ptr %arms, !115, !DIExpression(), !152)
  %arms109 = load i64, ptr %arms, align 8, !dbg !151
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !151
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !151
  store i64 %enum.i6427, ptr %field111, align 8, !dbg !151
  %e112 = load i64, ptr %e, align 8, !dbg !151
  %xm.ptr113 = inttoptr i64 %e112 to ptr, !dbg !151
  %fget114 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr113), !dbg !151
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !151
  store i64 %fget114, ptr %field115, align 8, !dbg !151
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !151
  store i64 %call31, ptr %field116, align 8, !dbg !151
  %struct.i64117 = ptrtoint ptr %struct110 to i64, !dbg !151
  %call118 = call i64 @List.push(i64 %arms109, i64 %struct.i64117), !dbg !151
  %arms119 = load i64, ptr %arms, align 8, !dbg !151
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !151
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !151
  store i64 %enum.i6456, ptr %field121, align 8, !dbg !151
  %e122 = load i64, ptr %e, align 8, !dbg !151
  %xm.ptr123 = inttoptr i64 %e122 to ptr, !dbg !151
  %fget124 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr123), !dbg !151
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !151
  store i64 %fget124, ptr %field125, align 8, !dbg !151
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !151
  store i64 %enum.i64107, ptr %field126, align 8, !dbg !151
  %struct.i64127 = ptrtoint ptr %struct120 to i64, !dbg !151
  %call128 = call i64 @List.push(i64 %arms119, i64 %struct.i64127), !dbg !151
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %e130 = load i64, ptr %e, align 8, !dbg !153
  %xm.ptr131 = inttoptr i64 %e130 to ptr, !dbg !153
  %fget132 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr131), !dbg !153
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !153
  store i64 %fget132, ptr %field133, align 8, !dbg !153
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !153
  store i64 %r.i64, ptr %field134, align 8, !dbg !153
  %arms135 = load i64, ptr %arms, align 8, !dbg !153
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 2, !dbg !153
  store i64 %arms135, ptr %field136, align 8, !dbg !153
  %TYPE_VOID137 = load i64, ptr @TYPE_VOID, align 8, !dbg !153
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 3, !dbg !153
  store i64 %TYPE_VOID137, ptr %field138, align 8, !dbg !153
  %struct.i64139 = ptrtoint ptr %struct129 to i64, !dbg !153
  %enum.ptr140 = call ptr @HirExpr.Match(i64 %struct.i64139), !dbg !153
  %enum.i64141 = ptrtoint ptr %enum.ptr140 to i64, !dbg !153
  ret i64 %enum.i64141, !dbg !153
}

declare i64 @Expr.Fallback()

define i64 @Lowerer.lower_fallback(ptr %0, ptr %1) !dbg !154 {
entry:
  %self = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %self, align 8, !dbg !153
  %e = alloca ptr, align 8, !dbg !153
  store ptr %1, ptr %e, align 8, !dbg !153
  %self1 = load i64, ptr %self, align 8, !dbg !158
  %e2 = load i64, ptr %e, align 8, !dbg !158
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !158
  %fget = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr), !dbg !158
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !158
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !158
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !158
  %r.i64 = ptrtoint ptr %call to i64, !dbg !158
  %inner = alloca i64, align 8, !dbg !158
  store i64 %r.i64, ptr %inner, align 8, !dbg !158
    #dbg_declare(ptr %inner, !156, !DIExpression(), !159)
  %self4 = load i64, ptr %self, align 8, !dbg !160
  %e5 = load i64, ptr %e, align 8, !dbg !160
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !160
  %fget7 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr6), !dbg !160
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !160
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !160
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !160
  %r.i6411 = ptrtoint ptr %call10 to i64, !dbg !160
  %default_expr = alloca i64, align 8, !dbg !160
  store i64 %r.i6411, ptr %default_expr, align 8, !dbg !160
    #dbg_declare(ptr %default_expr, !157, !DIExpression(), !161)
  %e12 = load i64, ptr %e, align 8, !dbg !160
  %xm.ptr13 = inttoptr i64 %e12 to ptr, !dbg !160
  %fget14 = call i64 @FallbackExpr.__field_get_is_or(ptr %xm.ptr13), !dbg !160
  %cond = trunc i64 %fget14 to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !162
  %e16 = load i64, ptr %e, align 8, !dbg !162
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !162
  %fget18 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr17), !dbg !162
  %a.ptr19 = inttoptr i64 %self15 to ptr, !dbg !162
  %a.ptr20 = inttoptr i64 %r.i64 to ptr, !dbg !162
  %a.ptr21 = inttoptr i64 %r.i6411 to ptr, !dbg !162
  %a.ptr22 = inttoptr i64 %fget18 to ptr, !dbg !162
  %call23 = call i64 @Lowerer.build_option_match(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !162
  ret i64 %call23, !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %self24 = load i64, ptr %self, align 8, !dbg !163
  %e25 = load i64, ptr %e, align 8, !dbg !163
  %xm.ptr26 = inttoptr i64 %e25 to ptr, !dbg !163
  %fget27 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr26), !dbg !163
  %a.ptr28 = inttoptr i64 %self24 to ptr, !dbg !163
  %a.ptr29 = inttoptr i64 %r.i64 to ptr, !dbg !163
  %a.ptr30 = inttoptr i64 %r.i6411 to ptr, !dbg !163
  %a.ptr31 = inttoptr i64 %fget27 to ptr, !dbg !163
  %call32 = call i64 @Lowerer.build_result_fallback_match(ptr %a.ptr28, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !163
  ret i64 %call32, !dbg !163
}

declare i64 @Expr.StructLiteral()

define i64 @Lowerer.lower_struct_lit(ptr %0, ptr %1) !dbg !164 {
entry:
  %self = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %self, align 8, !dbg !99
  %e = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %e, align 8, !dbg !99
  %fields = alloca i64, align 8, !dbg !171
  %call = call i64 @List.new(), !dbg !171
  store i64 %call, ptr %fields, align 8, !dbg !171
    #dbg_declare(ptr %fields, !166, !DIExpression(), !172)
  %e1 = load i64, ptr %e, align 8, !dbg !173
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !173
  %fget = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr), !dbg !173
  %len = call i64 @List.len(i64 %fget), !dbg !173
  %__iter_i = alloca i64, align 8, !dbg !173
  %fi = alloca i64, align 8, !dbg !173
  store i64 0, ptr %__iter_i, align 8, !dbg !173
  br label %iter.cond, !dbg !173

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !173
  %cmp = icmp slt i64 %i, %len, !dbg !173
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !173

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !173
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !173
  store i64 %elem, ptr %fi, align 8, !dbg !173
  %fi2 = load i64, ptr %fi, align 8, !dbg !174
  %call3 = call i64 @FieldInit.__field_get_value(i64 %fi2), !dbg !174
  %fi_val = alloca i64, align 8, !dbg !174
  store i64 %call3, ptr %fi_val, align 8, !dbg !174
    #dbg_declare(ptr %fi_val, !167, !DIExpression(), !175)
  %self4 = load i64, ptr %self, align 8, !dbg !176
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !176
  %a.ptr5 = inttoptr i64 %call3 to ptr, !dbg !176
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !176
  %r.i64 = ptrtoint ptr %call6 to i64, !dbg !176
  %val = alloca i64, align 8, !dbg !176
  store i64 %r.i64, ptr %val, align 8, !dbg !176
    #dbg_declare(ptr %val, !168, !DIExpression(), !177)
  %fi7 = load i64, ptr %fi, align 8, !dbg !178
  %call8 = call i64 @FieldInit.__field_get_name(i64 %fi7), !dbg !178
  %fi_name = alloca i64, align 8, !dbg !178
  store i64 %call8, ptr %fi_name, align 8, !dbg !178
    #dbg_declare(ptr %fi_name, !169, !DIExpression(), !179)
  %fi9 = load i64, ptr %fi, align 8, !dbg !180
  %call10 = call i64 @FieldInit.__field_get_pos(i64 %fi9), !dbg !180
  %fi_pos = alloca i64, align 8, !dbg !180
  store i64 %call10, ptr %fi_pos, align 8, !dbg !180
    #dbg_declare(ptr %fi_pos, !170, !DIExpression(), !181)
  %fields11 = load i64, ptr %fields, align 8, !dbg !180
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !180
  store i64 %call8, ptr %field, align 8, !dbg !180
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !180
  store i64 %call10, ptr %field12, align 8, !dbg !180
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !180
  store i64 %r.i64, ptr %field13, align 8, !dbg !180
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !180
  %call14 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !180
  br label %iter.inc, !dbg !180

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !180
  %i.next = add i64 %i.inc, 1, !dbg !180
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !180
  br label %iter.cond, !dbg !180

iter.end:                                         ; preds = %iter.cond
  %e15 = load i64, ptr %e, align 8, !dbg !180
  %xm.ptr16 = inttoptr i64 %e15 to ptr, !dbg !180
  %fget17 = call i64 @StructLitExpr.__field_get_spread(ptr %xm.ptr16), !dbg !180
  %match.res = alloca i64, align 8, !dbg !180
  store i64 0, ptr %match.res, align 8, !dbg !180
  %tag = and i64 %fget17, 255, !dbg !180
  %tag.val = call i64 @Option.Some(), !dbg !180
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !180
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !180

match.end:                                        ; preds = %match.arm23, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !180
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !182
  %e27 = load i64, ptr %e, align 8, !dbg !182
  %xm.ptr28 = inttoptr i64 %e27 to ptr, !dbg !182
  %fget29 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr28), !dbg !182
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !182
  store i64 %fget29, ptr %field30, align 8, !dbg !182
  %e31 = load i64, ptr %e, align 8, !dbg !182
  %xm.ptr32 = inttoptr i64 %e31 to ptr, !dbg !182
  %fget33 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr32), !dbg !182
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !182
  store i64 %fget33, ptr %field34, align 8, !dbg !182
  %fields35 = load i64, ptr %fields, align 8, !dbg !182
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !182
  store i64 %fields35, ptr %field36, align 8, !dbg !182
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !182
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !182
  store i64 %TYPE_VOID, ptr %field37, align 8, !dbg !182
  %struct.i6438 = ptrtoint ptr %struct26 to i64, !dbg !182
  %enum.ptr = call ptr @HirExpr.StructLit(i64 %struct.i6438), !dbg !182
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !182
  ret i64 %enum.i64, !dbg !182

match.arm:                                        ; preds = %iter.end
  %payload = ashr i64 %fget17, 8, !dbg !180
  %self18 = load i64, ptr %self, align 8, !dbg !180
  %e19 = load i64, ptr %e, align 8, !dbg !180
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !180
  %fget21 = call i64 @StructLitExpr.__field_get_lb_pos(ptr %xm.ptr20), !dbg !180
  %call22 = call i64 @Lowerer.error(i64 %self18, i64 %fget21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !180
  store i64 %call22, ptr %match.res, align 8, !dbg !180
  br label %match.end, !dbg !180

match.next:                                       ; preds = %iter.end
  %tag.val24 = call i64 @Option.None(), !dbg !180
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !180
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !180

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !180
}

declare i64 @Expr.ArrayLiteral()

define i64 @Lowerer.lower_array_lit(ptr %0, ptr %1) !dbg !183 {
entry:
  %self = alloca ptr, align 8, !dbg !182
  store ptr %0, ptr %self, align 8, !dbg !182
  %e = alloca ptr, align 8, !dbg !182
  store ptr %1, ptr %e, align 8, !dbg !182
  %elems = alloca i64, align 8, !dbg !186
  %call = call i64 @List.new(), !dbg !186
  store i64 %call, ptr %elems, align 8, !dbg !186
    #dbg_declare(ptr %elems, !185, !DIExpression(), !187)
  %e1 = load i64, ptr %e, align 8, !dbg !188
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !188
  %fget = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr), !dbg !188
  %len = call i64 @List.len(i64 %fget), !dbg !188
  %__iter_i = alloca i64, align 8, !dbg !188
  %el = alloca i64, align 8, !dbg !188
  store i64 0, ptr %__iter_i, align 8, !dbg !188
  br label %iter.cond, !dbg !188

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !188
  %cmp = icmp slt i64 %i, %len, !dbg !188
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !188

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !188
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !188
  store i64 %elem, ptr %el, align 8, !dbg !188
  %elems2 = load i64, ptr %elems, align 8, !dbg !188
  %self3 = load i64, ptr %self, align 8, !dbg !188
  %el4 = load i64, ptr %el, align 8, !dbg !188
  %a.ptr = inttoptr i64 %self3 to ptr, !dbg !188
  %a.ptr5 = inttoptr i64 %el4 to ptr, !dbg !188
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !188
  %r.i64 = ptrtoint ptr %call6 to i64, !dbg !188
  %call7 = call i64 @List.push(i64 %elems2, i64 %r.i64), !dbg !188
  br label %iter.inc, !dbg !188

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !188
  %i.next = add i64 %i.inc, 1, !dbg !188
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !188
  br label %iter.cond, !dbg !188

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !189
  %e8 = load i64, ptr %e, align 8, !dbg !189
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !189
  %fget10 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr9), !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !189
  store i64 %fget10, ptr %field, align 8, !dbg !189
  %elems11 = load i64, ptr %elems, align 8, !dbg !189
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !189
  store i64 %elems11, ptr %field12, align 8, !dbg !189
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !189
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !189
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !189
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !189
  %enum.ptr = call ptr @HirExpr.ArrayLit(i64 %struct.i64), !dbg !189
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !189
  ret i64 %enum.i64, !dbg !189
}

declare i64 @Expr.If()

define i64 @Lowerer.lower_if(ptr %0, ptr %1) !dbg !190 {
entry:
  %self = alloca ptr, align 8, !dbg !189
  store ptr %0, ptr %self, align 8, !dbg !189
  %e = alloca ptr, align 8, !dbg !189
  store ptr %1, ptr %e, align 8, !dbg !189
  %self1 = load i64, ptr %self, align 8, !dbg !196
  %e2 = load i64, ptr %e, align 8, !dbg !196
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !196
  %fget = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr), !dbg !196
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !196
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !196
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !196
  %r.i64 = ptrtoint ptr %call to i64, !dbg !196
  %cond = alloca i64, align 8, !dbg !196
  store i64 %r.i64, ptr %cond, align 8, !dbg !196
    #dbg_declare(ptr %cond, !192, !DIExpression(), !197)
  %self4 = load i64, ptr %self, align 8, !dbg !198
  %e5 = load i64, ptr %e, align 8, !dbg !198
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !198
  %fget7 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr6), !dbg !198
  %call8 = call i64 @Lowerer.lower_block(i64 %self4, i64 %fget7), !dbg !198
  %then_blk = alloca i64, align 8, !dbg !198
  store i64 %call8, ptr %then_blk, align 8, !dbg !198
    #dbg_declare(ptr %then_blk, !193, !DIExpression(), !199)
  %else_br = alloca i64, align 8, !dbg !200
  %etag = call i64 @Option.None(), !dbg !200
  store i64 %etag, ptr %else_br, align 8, !dbg !200
    #dbg_declare(ptr %else_br, !194, !DIExpression(), !201)
  %e9 = load i64, ptr %e, align 8, !dbg !200
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !200
  %fget11 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr10), !dbg !200
  %match.res = alloca i64, align 8, !dbg !200
  store i64 0, ptr %match.res, align 8, !dbg !200
  %tag = and i64 %fget11, 255, !dbg !200
  %tag.val = call i64 @Option.Some(), !dbg !200
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !200
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !200

match.end:                                        ; preds = %match.arm18, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !202
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !203
  %e21 = load i64, ptr %e, align 8, !dbg !203
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !203
  %fget23 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr22), !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !203
  store i64 %fget23, ptr %field, align 8, !dbg !203
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !203
  store i64 %r.i64, ptr %field24, align 8, !dbg !203
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !203
  store i64 %call8, ptr %field25, align 8, !dbg !203
  %else_br26 = load i64, ptr %else_br, align 8, !dbg !203
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !203
  store i64 %else_br26, ptr %field27, align 8, !dbg !203
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !203
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !203
  store i64 %TYPE_VOID, ptr %field28, align 8, !dbg !203
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !203
  %enum.ptr = call ptr @HirExpr.If(i64 %struct.i64), !dbg !203
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !203
  ret i64 %enum.i64, !dbg !203

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget11, 8, !dbg !200
  %self12 = load i64, ptr %self, align 8, !dbg !204
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !204
  %a.ptr14 = inttoptr i64 %payload to ptr, !dbg !204
  %call15 = call ptr @Lowerer.lower_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !204
  %r.i6416 = ptrtoint ptr %call15 to i64, !dbg !204
  %lowered = alloca i64, align 8, !dbg !204
  store i64 %r.i6416, ptr %lowered, align 8, !dbg !204
    #dbg_declare(ptr %lowered, !195, !DIExpression(), !205)
  %tag17 = call i64 @Option.Some(), !dbg !202
  %shl = shl i64 %r.i6416, 8, !dbg !202
  %enum = or i64 %shl, %tag17, !dbg !202
  store i64 %enum, ptr %else_br, align 8, !dbg !202
  store i64 %enum, ptr %match.res, align 8, !dbg !202
  br label %match.end, !dbg !202

match.next:                                       ; preds = %entry
  %tag.val19 = call i64 @Option.None(), !dbg !202
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !202
  br i1 %match.cmp20, label %match.arm18, label %match.end, !dbg !202

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !202
}

declare i64 @Expr.Match()

define i64 @Lowerer.lower_match(ptr %0, ptr %1) !dbg !206 {
entry:
  %self = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %self, align 8, !dbg !203
  %e = alloca ptr, align 8, !dbg !203
  store ptr %1, ptr %e, align 8, !dbg !203
  %self1 = load i64, ptr %self, align 8, !dbg !216
  %e2 = load i64, ptr %e, align 8, !dbg !216
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !216
  %fget = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr), !dbg !216
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !216
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !216
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !216
  %r.i64 = ptrtoint ptr %call to i64, !dbg !216
  %subject = alloca i64, align 8, !dbg !216
  store i64 %r.i64, ptr %subject, align 8, !dbg !216
    #dbg_declare(ptr %subject, !208, !DIExpression(), !217)
  %arms = alloca i64, align 8, !dbg !218
  %call4 = call i64 @List.new(), !dbg !218
  store i64 %call4, ptr %arms, align 8, !dbg !218
    #dbg_declare(ptr %arms, !209, !DIExpression(), !219)
  %e5 = load i64, ptr %e, align 8, !dbg !220
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !220
  %fget7 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr6), !dbg !220
  %len = call i64 @List.len(i64 %fget7), !dbg !220
  %__iter_i = alloca i64, align 8, !dbg !220
  %arm = alloca i64, align 8, !dbg !220
  store i64 0, ptr %__iter_i, align 8, !dbg !220
  br label %iter.cond, !dbg !220

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !220
  %cmp = icmp slt i64 %i, %len, !dbg !220
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !220

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !220
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !220
  store i64 %elem, ptr %arm, align 8, !dbg !220
  %self8 = load i64, ptr %self, align 8, !dbg !221
  %call9 = call i64 @Lowerer.save_scope(i64 %self8), !dbg !221
  %arm_depth = alloca i64, align 8, !dbg !221
  store i64 %call9, ptr %arm_depth, align 8, !dbg !221
    #dbg_declare(ptr %arm_depth, !210, !DIExpression(), !222)
  %arm10 = load i64, ptr %arm, align 8, !dbg !223
  %call11 = call i64 @MatchArm.__field_get_pattern(i64 %arm10), !dbg !223
  %arm_pat = alloca i64, align 8, !dbg !223
  store i64 %call11, ptr %arm_pat, align 8, !dbg !223
    #dbg_declare(ptr %arm_pat, !211, !DIExpression(), !224)
  %self12 = load i64, ptr %self, align 8, !dbg !225
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !225
  %a.ptr14 = inttoptr i64 %call11 to ptr, !dbg !225
  %call15 = call i64 @Lowerer.lower_pattern(ptr %a.ptr13, ptr %a.ptr14), !dbg !225
  %pat = alloca i64, align 8, !dbg !225
  store i64 %call15, ptr %pat, align 8, !dbg !225
    #dbg_declare(ptr %pat, !212, !DIExpression(), !226)
  %arm16 = load i64, ptr %arm, align 8, !dbg !227
  %call17 = call i64 @MatchArm.__field_get_body(i64 %arm16), !dbg !227
  %arm_body = alloca i64, align 8, !dbg !227
  store i64 %call17, ptr %arm_body, align 8, !dbg !227
    #dbg_declare(ptr %arm_body, !213, !DIExpression(), !228)
  %self18 = load i64, ptr %self, align 8, !dbg !229
  %a.ptr19 = inttoptr i64 %self18 to ptr, !dbg !229
  %a.ptr20 = inttoptr i64 %call17 to ptr, !dbg !229
  %call21 = call ptr @Lowerer.lower_expr(ptr %a.ptr19, ptr %a.ptr20), !dbg !229
  %r.i6422 = ptrtoint ptr %call21 to i64, !dbg !229
  %body = alloca i64, align 8, !dbg !229
  store i64 %r.i6422, ptr %body, align 8, !dbg !229
    #dbg_declare(ptr %body, !214, !DIExpression(), !230)
  %arm23 = load i64, ptr %arm, align 8, !dbg !231
  %call24 = call i64 @MatchArm.__field_get_arrow_pos(i64 %arm23), !dbg !231
  %arm_pos = alloca i64, align 8, !dbg !231
  store i64 %call24, ptr %arm_pos, align 8, !dbg !231
    #dbg_declare(ptr %arm_pos, !215, !DIExpression(), !232)
  %arms25 = load i64, ptr %arms, align 8, !dbg !231
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !231
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !231
  store i64 %call15, ptr %field, align 8, !dbg !231
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !231
  store i64 %call24, ptr %field26, align 8, !dbg !231
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !231
  store i64 %r.i6422, ptr %field27, align 8, !dbg !231
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !231
  %call28 = call i64 @List.push(i64 %arms25, i64 %struct.i64), !dbg !231
  %self29 = load i64, ptr %self, align 8, !dbg !231
  %call30 = call i64 @Lowerer.restore_scope(i64 %self29, i64 %call9), !dbg !231
  br label %iter.inc, !dbg !231

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !231
  %i.next = add i64 %i.inc, 1, !dbg !231
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !231
  br label %iter.cond, !dbg !231

iter.end:                                         ; preds = %iter.cond
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !233
  %e32 = load i64, ptr %e, align 8, !dbg !233
  %xm.ptr33 = inttoptr i64 %e32 to ptr, !dbg !233
  %fget34 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr33), !dbg !233
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !233
  store i64 %fget34, ptr %field35, align 8, !dbg !233
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !233
  store i64 %r.i64, ptr %field36, align 8, !dbg !233
  %arms37 = load i64, ptr %arms, align 8, !dbg !233
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !233
  store i64 %arms37, ptr %field38, align 8, !dbg !233
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !233
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !233
  store i64 %TYPE_VOID, ptr %field39, align 8, !dbg !233
  %struct.i6440 = ptrtoint ptr %struct31 to i64, !dbg !233
  %enum.ptr = call ptr @HirExpr.Match(i64 %struct.i6440), !dbg !233
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !233
  ret i64 %enum.i64, !dbg !233
}

declare i64 @Expr.Block()

declare i64 @Lowerer.lower_block(i64, i64)

declare i64 @HirExpr.Block(i64)

declare i64 @Expr.Range()

define i64 @Lowerer.lower_range(ptr %0, ptr %1) !dbg !234 {
entry:
  %self = alloca ptr, align 8, !dbg !238
  store ptr %0, ptr %self, align 8, !dbg !238
  %e = alloca ptr, align 8, !dbg !238
  store ptr %1, ptr %e, align 8, !dbg !238
  %self1 = load i64, ptr %self, align 8, !dbg !247
  %e2 = load i64, ptr %e, align 8, !dbg !247
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !247
  %fget = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr), !dbg !247
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !247
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !247
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !247
  %r.i64 = ptrtoint ptr %call to i64, !dbg !247
  %start = alloca i64, align 8, !dbg !247
  store i64 %r.i64, ptr %start, align 8, !dbg !247
    #dbg_declare(ptr %start, !236, !DIExpression(), !248)
  %self4 = load i64, ptr %self, align 8, !dbg !249
  %e5 = load i64, ptr %e, align 8, !dbg !249
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !249
  %fget7 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr6), !dbg !249
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !249
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !249
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !249
  %r.i6411 = ptrtoint ptr %call10 to i64, !dbg !249
  %end = alloca i64, align 8, !dbg !249
  store i64 %r.i6411, ptr %end, align 8, !dbg !249
    #dbg_declare(ptr %end, !237, !DIExpression(), !250)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !251
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !251
  store i64 %r.i64, ptr %field, align 8, !dbg !251
  %etag = call i64 @TokenKind.DotDot(), !dbg !251
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !251
  store i64 %etag, ptr %field12, align 8, !dbg !251
  %e13 = load i64, ptr %e, align 8, !dbg !251
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !251
  %fget15 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr14), !dbg !251
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !251
  store i64 %fget15, ptr %field16, align 8, !dbg !251
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !251
  store i64 %r.i6411, ptr %field17, align 8, !dbg !251
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !251
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !251
  store i64 %TYPE_VOID, ptr %field18, align 8, !dbg !251
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !251
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !251
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !251
  ret i64 %enum.i64, !dbg !251
}

declare i64 @Expr.Closure()

define i64 @Lowerer.lower_closure(ptr %0, ptr %1) !dbg !117 {
entry:
  %self = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %self, align 8, !dbg !233
  %e = alloca ptr, align 8, !dbg !233
  store ptr %1, ptr %e, align 8, !dbg !233
  %self1 = load i64, ptr %self, align 8, !dbg !252
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !252
  %scope_depth = alloca i64, align 8, !dbg !252
  store i64 %call, ptr %scope_depth, align 8, !dbg !252
    #dbg_declare(ptr %scope_depth, !119, !DIExpression(), !253)
  %params = alloca i64, align 8, !dbg !254
  %call2 = call i64 @List.new(), !dbg !254
  store i64 %call2, ptr %params, align 8, !dbg !254
    #dbg_declare(ptr %params, !120, !DIExpression(), !255)
  %e3 = load i64, ptr %e, align 8, !dbg !256
  %xm.ptr = inttoptr i64 %e3 to ptr, !dbg !256
  %fget = call i64 @ClosureExpr.__field_get_params(ptr %xm.ptr), !dbg !256
  %len = call i64 @List.len(i64 %fget), !dbg !256
  %__iter_i = alloca i64, align 8, !dbg !256
  %p = alloca i64, align 8, !dbg !256
  store i64 0, ptr %__iter_i, align 8, !dbg !256
  br label %iter.cond, !dbg !256

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !256
  %cmp = icmp slt i64 %i, %len, !dbg !256
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !256

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !256
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !256
  store i64 %elem, ptr %p, align 8, !dbg !256
  %self4 = load i64, ptr %self, align 8, !dbg !257
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !257
  %pid = alloca i64, align 8, !dbg !257
  store i64 %call5, ptr %pid, align 8, !dbg !257
    #dbg_declare(ptr %pid, !121, !DIExpression(), !258)
  %p6 = load i64, ptr %p, align 8, !dbg !259
  %call7 = call i64 @ClosureParam.__field_get_name(i64 %p6), !dbg !259
  %pname = alloca i64, align 8, !dbg !259
  store i64 %call7, ptr %pname, align 8, !dbg !259
    #dbg_declare(ptr %pname, !122, !DIExpression(), !260)
  %p8 = load i64, ptr %p, align 8, !dbg !261
  %call9 = call i64 @ClosureParam.__field_get_pos(i64 %p8), !dbg !261
  %ppos = alloca i64, align 8, !dbg !261
  store i64 %call9, ptr %ppos, align 8, !dbg !261
    #dbg_declare(ptr %ppos, !123, !DIExpression(), !262)
  %self10 = load i64, ptr %self, align 8, !dbg !261
  %call11 = call i64 @Lowerer.register_binding(i64 %self10, i64 %call7, i64 %call5), !dbg !261
  %params12 = load i64, ptr %params, align 8, !dbg !261
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !261
  store i64 %call7, ptr %field, align 8, !dbg !261
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !261
  store i64 %call5, ptr %field13, align 8, !dbg !261
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !261
  store i64 %call9, ptr %field14, align 8, !dbg !261
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !261
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !261
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !261
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !261
  %call16 = call i64 @List.push(i64 %params12, i64 %struct.i64), !dbg !261
  br label %iter.inc, !dbg !261

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !261
  %i.next = add i64 %i.inc, 1, !dbg !261
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !261
  br label %iter.cond, !dbg !261

iter.end:                                         ; preds = %iter.cond
  %self17 = load i64, ptr %self, align 8, !dbg !263
  %e18 = load i64, ptr %e, align 8, !dbg !263
  %xm.ptr19 = inttoptr i64 %e18 to ptr, !dbg !263
  %fget20 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr19), !dbg !263
  %a.ptr = inttoptr i64 %self17 to ptr, !dbg !263
  %a.ptr21 = inttoptr i64 %fget20 to ptr, !dbg !263
  %call22 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr21), !dbg !263
  %r.i64 = ptrtoint ptr %call22 to i64, !dbg !263
  %body = alloca i64, align 8, !dbg !263
  store i64 %r.i64, ptr %body, align 8, !dbg !263
    #dbg_declare(ptr %body, !124, !DIExpression(), !264)
  %self23 = load i64, ptr %self, align 8, !dbg !263
  %call24 = call i64 @Lowerer.restore_scope(i64 %self23, i64 %call), !dbg !263
  %struct25 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %e26 = load i64, ptr %e, align 8, !dbg !116
  %xm.ptr27 = inttoptr i64 %e26 to ptr, !dbg !116
  %fget28 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr27), !dbg !116
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 0, !dbg !116
  store i64 %fget28, ptr %field29, align 8, !dbg !116
  %params30 = load i64, ptr %params, align 8, !dbg !116
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 1, !dbg !116
  store i64 %params30, ptr %field31, align 8, !dbg !116
  %TYPE_VOID32 = load i64, ptr @TYPE_VOID, align 8, !dbg !116
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 2, !dbg !116
  store i64 %TYPE_VOID32, ptr %field33, align 8, !dbg !116
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 3, !dbg !116
  store i64 %r.i64, ptr %field34, align 8, !dbg !116
  %call35 = call i64 @List.new(), !dbg !116
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 4, !dbg !116
  store i64 %call35, ptr %field36, align 8, !dbg !116
  %TYPE_VOID37 = load i64, ptr @TYPE_VOID, align 8, !dbg !116
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 5, !dbg !116
  store i64 %TYPE_VOID37, ptr %field38, align 8, !dbg !116
  %struct.i6439 = ptrtoint ptr %struct25 to i64, !dbg !116
  %enum.ptr = call ptr @HirExpr.Closure(i64 %struct.i6439), !dbg !116
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !116
  ret i64 %enum.i64, !dbg !116
}

declare i64 @Expr.Slice()

declare i64 @Lowerer.error(i64, i64, i64)

declare i64 @SliceExpr.__field_get_lb_pos(i64)

declare i64 @hir_int_lit(i64, i64, i64)

declare i64 @Expr.Spread()

declare i64 @SpreadExpr.__field_get_pos(i64)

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

define i64 @Lowerer.lower_pattern(ptr %0, ptr %1) !dbg !265 {
entry:
  %self = alloca ptr, align 8, !dbg !251
  store ptr %0, ptr %self, align 8, !dbg !251
  %e = alloca ptr, align 8, !dbg !251
  store ptr %1, ptr %e, align 8, !dbg !251
  %e1 = load ptr, ptr %e, align 8, !dbg !251
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !251
  %match.res = alloca i64, align 8, !dbg !251
  store i64 0, ptr %match.res, align 8, !dbg !251
  %is.null = icmp eq i64 %v.i64, 0, !dbg !251
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !251

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !251
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !251
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !251
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !251
  br label %tag.done, !dbg !251

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !251
  br label %tag.done, !dbg !251

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !251
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !251
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !251
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !251
  %ctag = zext i8 %ctag.i8 to i64, !dbg !251
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !251
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !251

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !279
  ret i64 %match.val, !dbg !279

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !251
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !251
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !251
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !251
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !251
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !251
  %cond = trunc i64 %streq to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

match.next:                                       ; preds = %tag.done
  %ctor.ptr21 = call ptr @Expr.IntLit(), !dbg !280
  %ctag.ptr22 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !280
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !280
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !280
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !280
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !280

then:                                             ; preds = %match.arm
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !281
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !281
  %fget3 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr2), !dbg !281
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !281
  store i64 %fget3, ptr %field, align 8, !dbg !281
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !281
  %enum.ptr = call ptr @HirPattern.Wildcard(i64 %struct.i64), !dbg !281
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !281
  ret i64 %enum.i64, !dbg !281

else:                                             ; preds = %match.arm
  br label %merge, !dbg !281

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !282
  %call = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !282
  %id = alloca i64, align 8, !dbg !282
  store i64 %call, ptr %id, align 8, !dbg !282
    #dbg_declare(ptr %id, !267, !DIExpression(), !283)
  %self5 = load i64, ptr %self, align 8, !dbg !282
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !282
  %fget7 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr6), !dbg !282
  %call8 = call i64 @Lowerer.register_binding(i64 %self5, i64 %fget7, i64 %call), !dbg !282
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !280
  %xm.ptr10 = inttoptr i64 %payload to ptr, !dbg !280
  %fget11 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr10), !dbg !280
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !280
  store i64 %fget11, ptr %field12, align 8, !dbg !280
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !280
  store i64 %call, ptr %field13, align 8, !dbg !280
  %xm.ptr14 = inttoptr i64 %payload to ptr, !dbg !280
  %fget15 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr14), !dbg !280
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 2, !dbg !280
  store i64 %fget15, ptr %field16, align 8, !dbg !280
  %struct.i6417 = ptrtoint ptr %struct9 to i64, !dbg !280
  %enum.ptr18 = call ptr @HirPattern.Ident(i64 %struct.i6417), !dbg !280
  %enum.i6419 = ptrtoint ptr %enum.ptr18 to i64, !dbg !280
  ret i64 %enum.i6419, !dbg !280

match.arm20:                                      ; preds = %match.next
  %subj.ptr227 = inttoptr i64 %v.i64 to ptr, !dbg !280
  %pay.ptr28 = getelementptr inbounds nuw %Expr, ptr %subj.ptr227, i32 0, i32 1, !dbg !280
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !280
  %xm.ptr30 = inttoptr i64 %payload29 to ptr, !dbg !284
  %fget31 = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr30), !dbg !284
  %call32 = call i64 @parse_int_literal(i64 %fget31), !dbg !284
  %val = alloca i64, align 8, !dbg !284
  store i64 %call32, ptr %val, align 8, !dbg !284
    #dbg_declare(ptr %val, !268, !DIExpression(), !285)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !286
  %xm.ptr33 = inttoptr i64 %payload29 to ptr, !dbg !286
  %fget34 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr33), !dbg !286
  %call35 = call i64 @hir_int_lit(i64 %call32, i64 %TYPE_I64, i64 %fget34), !dbg !286
  %lit = alloca i64, align 8, !dbg !286
  store i64 %call35, ptr %lit, align 8, !dbg !286
    #dbg_declare(ptr %lit, !269, !DIExpression(), !287)
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !288
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !288
  store i64 %call35, ptr %field37, align 8, !dbg !288
  %xm.ptr38 = inttoptr i64 %payload29 to ptr, !dbg !288
  %fget39 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr38), !dbg !288
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !288
  store i64 %fget39, ptr %field40, align 8, !dbg !288
  %struct.i6441 = ptrtoint ptr %struct36 to i64, !dbg !288
  %enum.ptr42 = call ptr @HirPattern.Literal(i64 %struct.i6441), !dbg !288
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !288
  ret i64 %enum.i6443, !dbg !288

match.next26:                                     ; preds = %match.next
  %ctor.ptr45 = call ptr @Expr.FloatLit(), !dbg !288
  %ctag.ptr46 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr45, i32 0, i32 0, !dbg !288
  %ctag.i847 = load i8, ptr %ctag.ptr46, align 1, !dbg !288
  %ctag48 = zext i8 %ctag.i847 to i64, !dbg !288
  %match.cmp49 = icmp eq i64 %tag, %ctag48, !dbg !288
  br i1 %match.cmp49, label %match.arm44, label %match.next50, !dbg !288

match.arm44:                                      ; preds = %match.next26
  %subj.ptr251 = inttoptr i64 %v.i64 to ptr, !dbg !288
  %pay.ptr52 = getelementptr inbounds nuw %Expr, ptr %subj.ptr251, i32 0, i32 1, !dbg !288
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !288
  %xm.ptr54 = inttoptr i64 %payload53 to ptr, !dbg !289
  %fget55 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr54), !dbg !289
  %call56 = call i64 @parse_float_literal(i64 %fget55), !dbg !289
  %val57 = alloca i64, align 8, !dbg !289
  store i64 %call56, ptr %val57, align 8, !dbg !289
    #dbg_declare(ptr %val57, !270, !DIExpression(), !290)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !291
  %xm.ptr58 = inttoptr i64 %payload53 to ptr, !dbg !291
  %fget59 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr58), !dbg !291
  %call60 = call i64 @hir_float_lit(i64 %call56, i64 %TYPE_F64, i64 %fget59), !dbg !291
  %lit61 = alloca i64, align 8, !dbg !291
  store i64 %call60, ptr %lit61, align 8, !dbg !291
    #dbg_declare(ptr %lit61, !271, !DIExpression(), !292)
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !293
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !293
  store i64 %call60, ptr %field63, align 8, !dbg !293
  %xm.ptr64 = inttoptr i64 %payload53 to ptr, !dbg !293
  %fget65 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr64), !dbg !293
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !293
  store i64 %fget65, ptr %field66, align 8, !dbg !293
  %struct.i6467 = ptrtoint ptr %struct62 to i64, !dbg !293
  %enum.ptr68 = call ptr @HirPattern.Literal(i64 %struct.i6467), !dbg !293
  %enum.i6469 = ptrtoint ptr %enum.ptr68 to i64, !dbg !293
  ret i64 %enum.i6469, !dbg !293

match.next50:                                     ; preds = %match.next26
  %ctor.ptr71 = call ptr @Expr.StringLit(), !dbg !293
  %ctag.ptr72 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !293
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !293
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !293
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !293
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !293

match.arm70:                                      ; preds = %match.next50
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !293
  %pay.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr277, i32 0, i32 1, !dbg !293
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !293
  %xm.ptr80 = inttoptr i64 %payload79 to ptr, !dbg !294
  %fget81 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr80), !dbg !294
  %xm.ptr82 = inttoptr i64 %payload79 to ptr, !dbg !294
  %fget83 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr82), !dbg !294
  %call84 = call i64 @hir_string_lit(i64 %fget81, i64 %fget83), !dbg !294
  %lit85 = alloca i64, align 8, !dbg !294
  store i64 %call84, ptr %lit85, align 8, !dbg !294
    #dbg_declare(ptr %lit85, !272, !DIExpression(), !295)
  %struct86 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !296
  %field87 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 0, !dbg !296
  store i64 %call84, ptr %field87, align 8, !dbg !296
  %xm.ptr88 = inttoptr i64 %payload79 to ptr, !dbg !296
  %fget89 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr88), !dbg !296
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 1, !dbg !296
  store i64 %fget89, ptr %field90, align 8, !dbg !296
  %struct.i6491 = ptrtoint ptr %struct86 to i64, !dbg !296
  %enum.ptr92 = call ptr @HirPattern.Literal(i64 %struct.i6491), !dbg !296
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !296
  ret i64 %enum.i6493, !dbg !296

match.next76:                                     ; preds = %match.next50
  %ctor.ptr95 = call ptr @Expr.BoolLit(), !dbg !296
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !296
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !296
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !296
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !296
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !296

match.arm94:                                      ; preds = %match.next76
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !296
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !296
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !296
  %xm.ptr104 = inttoptr i64 %payload103 to ptr, !dbg !297
  %fget105 = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr104), !dbg !297
  %xm.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !297
  %fget107 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr106), !dbg !297
  %call108 = call i64 @hir_bool_lit(i64 %fget105, i64 %fget107), !dbg !297
  %lit109 = alloca i64, align 8, !dbg !297
  store i64 %call108, ptr %lit109, align 8, !dbg !297
    #dbg_declare(ptr %lit109, !273, !DIExpression(), !298)
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !299
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !299
  store i64 %call108, ptr %field111, align 8, !dbg !299
  %xm.ptr112 = inttoptr i64 %payload103 to ptr, !dbg !299
  %fget113 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr112), !dbg !299
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !299
  store i64 %fget113, ptr %field114, align 8, !dbg !299
  %struct.i64115 = ptrtoint ptr %struct110 to i64, !dbg !299
  %enum.ptr116 = call ptr @HirPattern.Literal(i64 %struct.i64115), !dbg !299
  %enum.i64117 = ptrtoint ptr %enum.ptr116 to i64, !dbg !299
  ret i64 %enum.i64117, !dbg !299

match.next100:                                    ; preds = %match.next76
  %ctor.ptr119 = call ptr @Expr.Call(), !dbg !299
  %ctag.ptr120 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr119, i32 0, i32 0, !dbg !299
  %ctag.i8121 = load i8, ptr %ctag.ptr120, align 1, !dbg !299
  %ctag122 = zext i8 %ctag.i8121 to i64, !dbg !299
  %match.cmp123 = icmp eq i64 %tag, %ctag122, !dbg !299
  br i1 %match.cmp123, label %match.arm118, label %match.next124, !dbg !299

match.arm118:                                     ; preds = %match.next100
  %subj.ptr2125 = inttoptr i64 %v.i64 to ptr, !dbg !299
  %pay.ptr126 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2125, i32 0, i32 1, !dbg !299
  %payload127 = load i64, ptr %pay.ptr126, align 8, !dbg !299
  %self128 = load i64, ptr %self, align 8, !dbg !300
  %a.ptr = inttoptr i64 %self128 to ptr, !dbg !300
  %a.ptr129 = inttoptr i64 %payload127 to ptr, !dbg !300
  %call130 = call i64 @Lowerer.lower_variant_pattern(ptr %a.ptr, ptr %a.ptr129), !dbg !300
  ret i64 %call130, !dbg !300

match.next124:                                    ; preds = %match.next100
  %ctor.ptr132 = call ptr @Expr.Field(), !dbg !300
  %ctag.ptr133 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr132, i32 0, i32 0, !dbg !300
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !300
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !300
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !300
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !300

match.arm131:                                     ; preds = %match.next124
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !300
  %pay.ptr139 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2138, i32 0, i32 1, !dbg !300
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !300
  %self141 = load i64, ptr %self, align 8, !dbg !301
  %a.ptr142 = inttoptr i64 %self141 to ptr, !dbg !301
  %a.ptr143 = inttoptr i64 %payload140 to ptr, !dbg !301
  %call144 = call i64 @Lowerer.lower_field_pattern(ptr %a.ptr142, ptr %a.ptr143), !dbg !301
  ret i64 %call144, !dbg !301

match.next137:                                    ; preds = %match.next124
  %ctor.ptr146 = call ptr @Expr.Range(), !dbg !301
  %ctag.ptr147 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr146, i32 0, i32 0, !dbg !301
  %ctag.i8148 = load i8, ptr %ctag.ptr147, align 1, !dbg !301
  %ctag149 = zext i8 %ctag.i8148 to i64, !dbg !301
  %match.cmp150 = icmp eq i64 %tag, %ctag149, !dbg !301
  br i1 %match.cmp150, label %match.arm145, label %match.next151, !dbg !301

match.arm145:                                     ; preds = %match.next137
  %subj.ptr2152 = inttoptr i64 %v.i64 to ptr, !dbg !301
  %pay.ptr153 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2152, i32 0, i32 1, !dbg !301
  %payload154 = load i64, ptr %pay.ptr153, align 8, !dbg !301
  %self155 = load i64, ptr %self, align 8, !dbg !302
  %xm.ptr156 = inttoptr i64 %payload154 to ptr, !dbg !302
  %fget157 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr156), !dbg !302
  %a.ptr158 = inttoptr i64 %self155 to ptr, !dbg !302
  %a.ptr159 = inttoptr i64 %fget157 to ptr, !dbg !302
  %call160 = call ptr @Lowerer.lower_expr(ptr %a.ptr158, ptr %a.ptr159), !dbg !302
  %r.i64 = ptrtoint ptr %call160 to i64, !dbg !302
  %start = alloca i64, align 8, !dbg !302
  store i64 %r.i64, ptr %start, align 8, !dbg !302
    #dbg_declare(ptr %start, !274, !DIExpression(), !303)
  %self161 = load i64, ptr %self, align 8, !dbg !304
  %xm.ptr162 = inttoptr i64 %payload154 to ptr, !dbg !304
  %fget163 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr162), !dbg !304
  %a.ptr164 = inttoptr i64 %self161 to ptr, !dbg !304
  %a.ptr165 = inttoptr i64 %fget163 to ptr, !dbg !304
  %call166 = call ptr @Lowerer.lower_expr(ptr %a.ptr164, ptr %a.ptr165), !dbg !304
  %r.i64167 = ptrtoint ptr %call166 to i64, !dbg !304
  %end = alloca i64, align 8, !dbg !304
  store i64 %r.i64167, ptr %end, align 8, !dbg !304
    #dbg_declare(ptr %end, !275, !DIExpression(), !305)
  %struct168 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !306
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 0, !dbg !306
  store i64 %r.i64, ptr %field169, align 8, !dbg !306
  %etag = call i64 @TokenKind.DotDot(), !dbg !306
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 1, !dbg !306
  store i64 %etag, ptr %field170, align 8, !dbg !306
  %xm.ptr171 = inttoptr i64 %payload154 to ptr, !dbg !306
  %fget172 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr171), !dbg !306
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 2, !dbg !306
  store i64 %fget172, ptr %field173, align 8, !dbg !306
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 3, !dbg !306
  store i64 %r.i64167, ptr %field174, align 8, !dbg !306
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !306
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 4, !dbg !306
  store i64 %TYPE_VOID, ptr %field175, align 8, !dbg !306
  %struct.i64176 = ptrtoint ptr %struct168 to i64, !dbg !306
  %enum.ptr177 = call ptr @HirExpr.Binary(i64 %struct.i64176), !dbg !306
  %enum.i64178 = ptrtoint ptr %enum.ptr177 to i64, !dbg !306
  %range_expr = alloca i64, align 8, !dbg !306
  store i64 %enum.i64178, ptr %range_expr, align 8, !dbg !306
    #dbg_declare(ptr %range_expr, !276, !DIExpression(), !307)
  %struct179 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !308
  %field180 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 0, !dbg !308
  store i64 %enum.i64178, ptr %field180, align 8, !dbg !308
  %xm.ptr181 = inttoptr i64 %payload154 to ptr, !dbg !308
  %fget182 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr181), !dbg !308
  %field183 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 1, !dbg !308
  store i64 %fget182, ptr %field183, align 8, !dbg !308
  %struct.i64184 = ptrtoint ptr %struct179 to i64, !dbg !308
  %enum.ptr185 = call ptr @HirPattern.Literal(i64 %struct.i64184), !dbg !308
  %enum.i64186 = ptrtoint ptr %enum.ptr185 to i64, !dbg !308
  ret i64 %enum.i64186, !dbg !308

match.next151:                                    ; preds = %match.next137
  br label %match.arm187, !dbg !308

match.arm187:                                     ; preds = %match.next151
  %self188 = load i64, ptr %self, align 8, !dbg !309
  %e189 = load ptr, ptr %e, align 8, !dbg !309
  %v.i64190 = ptrtoint ptr %e189 to i64, !dbg !309
  %a.ptr191 = inttoptr i64 %self188 to ptr, !dbg !309
  %a.ptr192 = inttoptr i64 %v.i64190 to ptr, !dbg !309
  %call193 = call ptr @Lowerer.lower_expr(ptr %a.ptr191, ptr %a.ptr192), !dbg !309
  %r.i64194 = ptrtoint ptr %call193 to i64, !dbg !309
  %expr = alloca i64, align 8, !dbg !309
  store i64 %r.i64194, ptr %expr, align 8, !dbg !309
    #dbg_declare(ptr %expr, !277, !DIExpression(), !310)
  %e195 = load ptr, ptr %e, align 8, !dbg !311
  %v.i64196 = ptrtoint ptr %e195 to i64, !dbg !311
  %a.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !311
  %call198 = call i64 @pattern_pos(ptr %a.ptr197), !dbg !311
  %pos = alloca i64, align 8, !dbg !311
  store i64 %call198, ptr %pos, align 8, !dbg !311
    #dbg_declare(ptr %pos, !278, !DIExpression(), !312)
  %struct199 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !279
  %field200 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 0, !dbg !279
  store i64 %r.i64194, ptr %field200, align 8, !dbg !279
  %field201 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 1, !dbg !279
  store i64 %call198, ptr %field201, align 8, !dbg !279
  %struct.i64202 = ptrtoint ptr %struct199 to i64, !dbg !279
  %enum.ptr203 = call ptr @HirPattern.Literal(i64 %struct.i64202), !dbg !279
  %enum.i64204 = ptrtoint ptr %enum.ptr203 to i64, !dbg !279
  ret i64 %enum.i64204, !dbg !279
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

define i64 @Lowerer.build_option_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !313 {
entry:
  %self = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %self, align 8, !dbg !163
  %inner = alloca ptr, align 8, !dbg !163
  store i64 %1, ptr %inner, align 8, !dbg !163
  %default_expr = alloca ptr, align 8, !dbg !163
  store i64 %2, ptr %default_expr, align 8, !dbg !163
  %pos = alloca i64, align 8, !dbg !163
  store i64 %3, ptr %pos, align 8, !dbg !163
  %self1 = load i64, ptr %self, align 8, !dbg !321
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !321
  %val_id = alloca i64, align 8, !dbg !321
  store i64 %call, ptr %val_id, align 8, !dbg !321
    #dbg_declare(ptr %val_id, !315, !DIExpression(), !322)
  %some_inner = alloca i64, align 8, !dbg !323
  %call2 = call i64 @List.new(), !dbg !323
  store i64 %call2, ptr %some_inner, align 8, !dbg !323
    #dbg_declare(ptr %some_inner, !316, !DIExpression(), !324)
  %some_inner3 = load i64, ptr %some_inner, align 8, !dbg !323
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !323
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !323
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !323
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !323
  store i64 %call, ptr %field4, align 8, !dbg !323
  %pos5 = load i64, ptr %pos, align 8, !dbg !323
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !323
  store i64 %pos5, ptr %field6, align 8, !dbg !323
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !323
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !323
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !323
  %call7 = call i64 @List.push(i64 %some_inner3, i64 %enum.i64), !dbg !323
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !325
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !325
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !325
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !325
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !325
  %pos11 = load i64, ptr %pos, align 8, !dbg !325
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !325
  store i64 %pos11, ptr %field12, align 8, !dbg !325
  %some_inner13 = load i64, ptr %some_inner, align 8, !dbg !325
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !325
  store i64 %some_inner13, ptr %field14, align 8, !dbg !325
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !325
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !325
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !325
  %some_pat = alloca i64, align 8, !dbg !325
  store i64 %enum.i6417, ptr %some_pat, align 8, !dbg !325
    #dbg_declare(ptr %some_pat, !317, !DIExpression(), !326)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !327
  %pos18 = load i64, ptr %pos, align 8, !dbg !327
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !327
  %some_body = alloca i64, align 8, !dbg !327
  store i64 %call19, ptr %some_body, align 8, !dbg !327
    #dbg_declare(ptr %some_body, !318, !DIExpression(), !328)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !329
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !329
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !329
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !329
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !329
  %pos23 = load i64, ptr %pos, align 8, !dbg !329
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !329
  store i64 %pos23, ptr %field24, align 8, !dbg !329
  %call25 = call i64 @List.new(), !dbg !329
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !329
  store i64 %call25, ptr %field26, align 8, !dbg !329
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !329
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !329
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !329
  %none_pat = alloca i64, align 8, !dbg !329
  store i64 %enum.i6429, ptr %none_pat, align 8, !dbg !329
    #dbg_declare(ptr %none_pat, !319, !DIExpression(), !330)
  %arms = alloca i64, align 8, !dbg !331
  %call30 = call i64 @List.new(), !dbg !331
  store i64 %call30, ptr %arms, align 8, !dbg !331
    #dbg_declare(ptr %arms, !320, !DIExpression(), !332)
  %arms31 = load i64, ptr %arms, align 8, !dbg !331
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !331
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !331
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !331
  %pos34 = load i64, ptr %pos, align 8, !dbg !331
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !331
  store i64 %pos34, ptr %field35, align 8, !dbg !331
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !331
  store i64 %call19, ptr %field36, align 8, !dbg !331
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !331
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !331
  %arms39 = load i64, ptr %arms, align 8, !dbg !331
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !331
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !331
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !331
  %pos42 = load i64, ptr %pos, align 8, !dbg !331
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !331
  store i64 %pos42, ptr %field43, align 8, !dbg !331
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !331
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !331
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !331
  store i64 %v.i64, ptr %field45, align 8, !dbg !331
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !331
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !331
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !333
  %pos49 = load i64, ptr %pos, align 8, !dbg !333
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !333
  store i64 %pos49, ptr %field50, align 8, !dbg !333
  %inner51 = load ptr, ptr %inner, align 8, !dbg !333
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !333
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !333
  store i64 %v.i6452, ptr %field53, align 8, !dbg !333
  %arms54 = load i64, ptr %arms, align 8, !dbg !333
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !333
  store i64 %arms54, ptr %field55, align 8, !dbg !333
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !333
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !333
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !333
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !333
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !333
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !333
  ret i64 %enum.i6460, !dbg !333
}

declare i64 @FallbackExpr.__field_get_op_pos(i64)

define i64 @Lowerer.build_result_fallback_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !239 {
entry:
  %self = alloca ptr, align 8, !dbg !333
  store ptr %0, ptr %self, align 8, !dbg !333
  %inner = alloca ptr, align 8, !dbg !333
  store i64 %1, ptr %inner, align 8, !dbg !333
  %default_expr = alloca ptr, align 8, !dbg !333
  store i64 %2, ptr %default_expr, align 8, !dbg !333
  %pos = alloca i64, align 8, !dbg !333
  store i64 %3, ptr %pos, align 8, !dbg !333
  %self1 = load i64, ptr %self, align 8, !dbg !334
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !334
  %ok_id = alloca i64, align 8, !dbg !334
  store i64 %call, ptr %ok_id, align 8, !dbg !334
    #dbg_declare(ptr %ok_id, !241, !DIExpression(), !335)
  %ok_inner = alloca i64, align 8, !dbg !336
  %call2 = call i64 @List.new(), !dbg !336
  store i64 %call2, ptr %ok_inner, align 8, !dbg !336
    #dbg_declare(ptr %ok_inner, !242, !DIExpression(), !337)
  %ok_inner3 = load i64, ptr %ok_inner, align 8, !dbg !336
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !336
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !336
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !336
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !336
  store i64 %call, ptr %field4, align 8, !dbg !336
  %pos5 = load i64, ptr %pos, align 8, !dbg !336
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !336
  store i64 %pos5, ptr %field6, align 8, !dbg !336
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !336
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !336
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !336
  %call7 = call i64 @List.push(i64 %ok_inner3, i64 %enum.i64), !dbg !336
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !338
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !338
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !338
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !338
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !338
  %pos11 = load i64, ptr %pos, align 8, !dbg !338
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !338
  store i64 %pos11, ptr %field12, align 8, !dbg !338
  %ok_inner13 = load i64, ptr %ok_inner, align 8, !dbg !338
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !338
  store i64 %ok_inner13, ptr %field14, align 8, !dbg !338
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !338
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !338
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !338
  %ok_pat = alloca i64, align 8, !dbg !338
  store i64 %enum.i6417, ptr %ok_pat, align 8, !dbg !338
    #dbg_declare(ptr %ok_pat, !243, !DIExpression(), !339)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !340
  %pos18 = load i64, ptr %pos, align 8, !dbg !340
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !340
  %ok_body = alloca i64, align 8, !dbg !340
  store i64 %call19, ptr %ok_body, align 8, !dbg !340
    #dbg_declare(ptr %ok_body, !244, !DIExpression(), !341)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !342
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !342
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !342
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !342
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !342
  %pos23 = load i64, ptr %pos, align 8, !dbg !342
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !342
  store i64 %pos23, ptr %field24, align 8, !dbg !342
  %call25 = call i64 @List.new(), !dbg !342
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !342
  store i64 %call25, ptr %field26, align 8, !dbg !342
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !342
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !342
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !342
  %err_pat = alloca i64, align 8, !dbg !342
  store i64 %enum.i6429, ptr %err_pat, align 8, !dbg !342
    #dbg_declare(ptr %err_pat, !245, !DIExpression(), !343)
  %arms = alloca i64, align 8, !dbg !344
  %call30 = call i64 @List.new(), !dbg !344
  store i64 %call30, ptr %arms, align 8, !dbg !344
    #dbg_declare(ptr %arms, !246, !DIExpression(), !345)
  %arms31 = load i64, ptr %arms, align 8, !dbg !344
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !344
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !344
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !344
  %pos34 = load i64, ptr %pos, align 8, !dbg !344
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !344
  store i64 %pos34, ptr %field35, align 8, !dbg !344
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !344
  store i64 %call19, ptr %field36, align 8, !dbg !344
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !344
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !344
  %arms39 = load i64, ptr %arms, align 8, !dbg !344
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !344
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !344
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !344
  %pos42 = load i64, ptr %pos, align 8, !dbg !344
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !344
  store i64 %pos42, ptr %field43, align 8, !dbg !344
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !344
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !344
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !344
  store i64 %v.i64, ptr %field45, align 8, !dbg !344
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !344
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !344
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !238
  %pos49 = load i64, ptr %pos, align 8, !dbg !238
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !238
  store i64 %pos49, ptr %field50, align 8, !dbg !238
  %inner51 = load ptr, ptr %inner, align 8, !dbg !238
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !238
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !238
  store i64 %v.i6452, ptr %field53, align 8, !dbg !238
  %arms54 = load i64, ptr %arms, align 8, !dbg !238
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !238
  store i64 %arms54, ptr %field55, align 8, !dbg !238
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !238
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !238
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !238
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !238
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !238
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !238
  ret i64 %enum.i6460, !dbg !238
}

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @TokenKind.DotDot()

declare i64 @RangeExpr.__field_get_pos(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @HirPattern.Wildcard(i64)

declare i64 @HirPattern.Literal(i64)

define i64 @Lowerer.lower_variant_pattern(ptr %0, ptr %1) !dbg !346 {
entry:
  %self = alloca ptr, align 8, !dbg !279
  store ptr %0, ptr %self, align 8, !dbg !279
  %c = alloca ptr, align 8, !dbg !279
  store ptr %1, ptr %c, align 8, !dbg !279
  %enum_name = alloca ptr, align 8, !dbg !352
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !352
    #dbg_declare(ptr %enum_name, !348, !DIExpression(), !353)
  %variant_name = alloca ptr, align 8, !dbg !354
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !354
    #dbg_declare(ptr %variant_name, !349, !DIExpression(), !355)
  %pos = alloca i64, align 8, !dbg !356
  %c1 = load i64, ptr %c, align 8, !dbg !356
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !356
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !356
  store i64 %fget, ptr %pos, align 8, !dbg !356
    #dbg_declare(ptr %pos, !350, !DIExpression(), !357)
  %c2 = load i64, ptr %c, align 8, !dbg !356
  %xm.ptr3 = inttoptr i64 %c2 to ptr, !dbg !356
  %fget4 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr3), !dbg !356
  %match.res = alloca i64, align 8, !dbg !356
  store i64 0, ptr %match.res, align 8, !dbg !356
  %is.null = icmp eq i64 %fget4, 0, !dbg !356
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !356

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget4 to ptr, !dbg !356
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !356
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !356
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !356
  br label %tag.done, !dbg !356

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget4, 255, !dbg !356
  br label %tag.done, !dbg !356

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !356
  %ctor.ptr = call ptr @Expr.Field(), !dbg !356
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !356
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !356
  %ctag = zext i8 %ctag.i8 to i64, !dbg !356
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !356
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !356

match.end:                                        ; preds = %match.arm50, %match.arm36, %match.end22
  %match.val51 = load i64, ptr %match.res, align 8, !dbg !358
  %inner = alloca i64, align 8, !dbg !359
  %call = call i64 @List.new(), !dbg !359
  store i64 %call, ptr %inner, align 8, !dbg !359
    #dbg_declare(ptr %inner, !351, !DIExpression(), !360)
  %c52 = load i64, ptr %c, align 8, !dbg !361
  %xm.ptr53 = inttoptr i64 %c52 to ptr, !dbg !361
  %fget54 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr53), !dbg !361
  %len = call i64 @List.len(i64 %fget54), !dbg !361
  %__iter_i = alloca i64, align 8, !dbg !361
  %arg = alloca i64, align 8, !dbg !361
  store i64 0, ptr %__iter_i, align 8, !dbg !361
  br label %iter.cond, !dbg !361

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget4 to ptr, !dbg !356
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !356
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !356
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !362
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !362
  store i64 %fget6, ptr %variant_name, align 8, !dbg !362
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !363
  %fget8 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr7), !dbg !363
  store i64 %fget8, ptr %pos, align 8, !dbg !363
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !363
  %fget10 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr9), !dbg !363
  %match.res11 = alloca i64, align 8, !dbg !363
  store i64 0, ptr %match.res11, align 8, !dbg !363
  %is.null12 = icmp eq i64 %fget10, 0, !dbg !363
  br i1 %is.null12, label %tag.null14, label %tag.gep13, !dbg !363

match.next:                                       ; preds = %tag.done
  %ctor.ptr37 = call ptr @Expr.Ident(), !dbg !364
  %ctag.ptr38 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr37, i32 0, i32 0, !dbg !364
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !364
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !364
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !364
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !364

tag.gep13:                                        ; preds = %match.arm
  %subj.ptr16 = inttoptr i64 %fget10 to ptr, !dbg !363
  %tag.ptr17 = getelementptr inbounds nuw %Expr, ptr %subj.ptr16, i32 0, i32 0, !dbg !363
  %tag.i818 = load i8, ptr %tag.ptr17, align 1, !dbg !363
  %tag.ext19 = zext i8 %tag.i818 to i64, !dbg !363
  br label %tag.done15, !dbg !363

tag.null14:                                       ; preds = %match.arm
  %tag.mask20 = and i64 %fget10, 255, !dbg !363
  br label %tag.done15, !dbg !363

tag.done15:                                       ; preds = %tag.null14, %tag.gep13
  %tag21 = phi i64 [ %tag.ext19, %tag.gep13 ], [ %tag.mask20, %tag.null14 ], !dbg !363
  %ctor.ptr24 = call ptr @Expr.Ident(), !dbg !363
  %ctag.ptr25 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr24, i32 0, i32 0, !dbg !363
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !363
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !363
  %match.cmp28 = icmp eq i64 %tag21, %ctag27, !dbg !363
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !363

match.end22:                                      ; preds = %match.arm35, %match.arm23
  %match.val = load i64, ptr %match.res11, align 8, !dbg !364
  store i64 %match.val, ptr %match.res, align 8, !dbg !364
  br label %match.end, !dbg !364

match.arm23:                                      ; preds = %tag.done15
  %subj.ptr230 = inttoptr i64 %fget10 to ptr, !dbg !363
  %pay.ptr31 = getelementptr inbounds nuw %Expr, ptr %subj.ptr230, i32 0, i32 1, !dbg !363
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !363
  %xm.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !365
  %fget34 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr33), !dbg !365
  store i64 %fget34, ptr %enum_name, align 8, !dbg !365
  store i64 %fget34, ptr %match.res11, align 8, !dbg !365
  br label %match.end22, !dbg !365

match.next29:                                     ; preds = %tag.done15
  br label %match.arm35, !dbg !365

match.arm35:                                      ; preds = %match.next29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !364
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %match.res11, align 8, !dbg !364
  br label %match.end22, !dbg !364

match.arm36:                                      ; preds = %match.next
  %subj.ptr243 = inttoptr i64 %fget4 to ptr, !dbg !364
  %pay.ptr44 = getelementptr inbounds nuw %Expr, ptr %subj.ptr243, i32 0, i32 1, !dbg !364
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !364
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !366
  %fget47 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr46), !dbg !366
  store i64 %fget47, ptr %variant_name, align 8, !dbg !366
  %xm.ptr48 = inttoptr i64 %payload45 to ptr, !dbg !367
  %fget49 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr48), !dbg !367
  store i64 %fget49, ptr %pos, align 8, !dbg !367
  store i64 %fget49, ptr %match.res, align 8, !dbg !367
  br label %match.end, !dbg !367

match.next42:                                     ; preds = %match.next
  br label %match.arm50, !dbg !367

match.arm50:                                      ; preds = %match.next42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !368
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !358
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !358
  br label %match.end, !dbg !358

iter.cond:                                        ; preds = %iter.inc, %match.end
  %i = load i64, ptr %__iter_i, align 8, !dbg !361
  %cmp = icmp slt i64 %i, %len, !dbg !361
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !361

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !361
  %elem = call i64 @List.__index(i64 %fget54, i64 %i.cur), !dbg !361
  store i64 %elem, ptr %arg, align 8, !dbg !361
  %inner55 = load i64, ptr %inner, align 8, !dbg !361
  %self56 = load i64, ptr %self, align 8, !dbg !361
  %arg57 = load i64, ptr %arg, align 8, !dbg !361
  %a.ptr = inttoptr i64 %self56 to ptr, !dbg !361
  %a.ptr58 = inttoptr i64 %arg57 to ptr, !dbg !361
  %call59 = call ptr @Lowerer.lower_pattern(ptr %a.ptr, ptr %a.ptr58), !dbg !361
  %r.i64 = ptrtoint ptr %call59 to i64, !dbg !361
  %call60 = call i64 @List.push(i64 %inner55, i64 %r.i64), !dbg !361
  br label %iter.inc, !dbg !361

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !361
  %i.next = add i64 %i.inc, 1, !dbg !361
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !361
  br label %iter.cond, !dbg !361

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !369
  %enum_name61 = load ptr, ptr %enum_name, align 8, !dbg !369
  %v.i64 = ptrtoint ptr %enum_name61 to i64, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !369
  store i64 %v.i64, ptr %field, align 8, !dbg !369
  %variant_name62 = load ptr, ptr %variant_name, align 8, !dbg !369
  %v.i6463 = ptrtoint ptr %variant_name62 to i64, !dbg !369
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !369
  store i64 %v.i6463, ptr %field64, align 8, !dbg !369
  %pos65 = load i64, ptr %pos, align 8, !dbg !369
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !369
  store i64 %pos65, ptr %field66, align 8, !dbg !369
  %inner67 = load i64, ptr %inner, align 8, !dbg !369
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !369
  store i64 %inner67, ptr %field68, align 8, !dbg !369
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !369
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !369
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !369
  ret i64 %enum.i64, !dbg !369
}

define i64 @Lowerer.lower_field_pattern(ptr %0, ptr %1) !dbg !370 {
entry:
  %self = alloca ptr, align 8, !dbg !369
  store ptr %0, ptr %self, align 8, !dbg !369
  %f = alloca ptr, align 8, !dbg !369
  store ptr %1, ptr %f, align 8, !dbg !369
  %enum_name = alloca ptr, align 8, !dbg !373
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !373
    #dbg_declare(ptr %enum_name, !372, !DIExpression(), !374)
  %f1 = load i64, ptr %f, align 8, !dbg !373
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !373
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !373
  %match.res = alloca i64, align 8, !dbg !373
  store i64 0, ptr %match.res, align 8, !dbg !373
  %is.null = icmp eq i64 %fget, 0, !dbg !373
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !373

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !373
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !373
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !373
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !373
  br label %tag.done, !dbg !373

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !373
  br label %tag.done, !dbg !373

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !373
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !373
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !373
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !373
  %ctag = zext i8 %ctag.i8 to i64, !dbg !373
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !373
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !373

match.end:                                        ; preds = %match.arm4, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !375
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !376
  %enum_name5 = load ptr, ptr %enum_name, align 8, !dbg !376
  %v.i64 = ptrtoint ptr %enum_name5 to i64, !dbg !376
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !376
  store i64 %v.i64, ptr %field, align 8, !dbg !376
  %f6 = load i64, ptr %f, align 8, !dbg !376
  %xm.ptr7 = inttoptr i64 %f6 to ptr, !dbg !376
  %fget8 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr7), !dbg !376
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !376
  store i64 %fget8, ptr %field9, align 8, !dbg !376
  %f10 = load i64, ptr %f, align 8, !dbg !376
  %xm.ptr11 = inttoptr i64 %f10 to ptr, !dbg !376
  %fget12 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr11), !dbg !376
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !376
  store i64 %fget12, ptr %field13, align 8, !dbg !376
  %call = call i64 @List.new(), !dbg !376
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !376
  store i64 %call, ptr %field14, align 8, !dbg !376
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !376
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !376
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !376
  ret i64 %enum.i64, !dbg !376

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !373
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !373
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !373
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !377
  %fget3 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr2), !dbg !377
  store i64 %fget3, ptr %enum_name, align 8, !dbg !377
  store i64 %fget3, ptr %match.res, align 8, !dbg !377
  br label %match.end, !dbg !377

match.next:                                       ; preds = %tag.done
  br label %match.arm4, !dbg !377

match.arm4:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !375
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !375
  br label %match.end, !dbg !375
}

define internal i64 @pattern_pos(ptr %0) !dbg !378 {
entry:
  %e = alloca ptr, align 8, !dbg !376
  store ptr %0, ptr %e, align 8, !dbg !376
  %e1 = load ptr, ptr %e, align 8, !dbg !376
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !376
  %match.res = alloca i64, align 8, !dbg !376
  store i64 0, ptr %match.res, align 8, !dbg !376
  %is.null = icmp eq i64 %v.i64, 0, !dbg !376
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !376

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !376
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !376
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !376
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !376
  br label %tag.done, !dbg !376

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !376
  br label %tag.done, !dbg !376

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !376
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !376
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !376
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !376
  %ctag = zext i8 %ctag.i8 to i64, !dbg !376
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !376
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !376

match.end:                                        ; preds = %match.next222
  %match.val = load i64, ptr %match.res, align 8, !dbg !379
  ret i64 %match.val, !dbg !379

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !376
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !376
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !376
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !380
  %fget = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr), !dbg !380
  ret i64 %fget, !dbg !380

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.IntLit(), !dbg !380
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !380
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !380
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !380
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !380
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !380

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !380
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !380
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !380
  %xm.ptr12 = inttoptr i64 %payload11 to ptr, !dbg !381
  %fget13 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr12), !dbg !381
  ret i64 %fget13, !dbg !381

match.next8:                                      ; preds = %match.next
  %ctor.ptr15 = call ptr @Expr.FloatLit(), !dbg !381
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !381
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !381
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !381
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !381
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !381

match.arm14:                                      ; preds = %match.next8
  %subj.ptr221 = inttoptr i64 %v.i64 to ptr, !dbg !381
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !381
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !381
  %xm.ptr24 = inttoptr i64 %payload23 to ptr, !dbg !382
  %fget25 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr24), !dbg !382
  ret i64 %fget25, !dbg !382

match.next20:                                     ; preds = %match.next8
  %ctor.ptr27 = call ptr @Expr.StringLit(), !dbg !382
  %ctag.ptr28 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr27, i32 0, i32 0, !dbg !382
  %ctag.i829 = load i8, ptr %ctag.ptr28, align 1, !dbg !382
  %ctag30 = zext i8 %ctag.i829 to i64, !dbg !382
  %match.cmp31 = icmp eq i64 %tag, %ctag30, !dbg !382
  br i1 %match.cmp31, label %match.arm26, label %match.next32, !dbg !382

match.arm26:                                      ; preds = %match.next20
  %subj.ptr233 = inttoptr i64 %v.i64 to ptr, !dbg !382
  %pay.ptr34 = getelementptr inbounds nuw %Expr, ptr %subj.ptr233, i32 0, i32 1, !dbg !382
  %payload35 = load i64, ptr %pay.ptr34, align 8, !dbg !382
  %xm.ptr36 = inttoptr i64 %payload35 to ptr, !dbg !383
  %fget37 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr36), !dbg !383
  ret i64 %fget37, !dbg !383

match.next32:                                     ; preds = %match.next20
  %ctor.ptr39 = call ptr @Expr.BoolLit(), !dbg !383
  %ctag.ptr40 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr39, i32 0, i32 0, !dbg !383
  %ctag.i841 = load i8, ptr %ctag.ptr40, align 1, !dbg !383
  %ctag42 = zext i8 %ctag.i841 to i64, !dbg !383
  %match.cmp43 = icmp eq i64 %tag, %ctag42, !dbg !383
  br i1 %match.cmp43, label %match.arm38, label %match.next44, !dbg !383

match.arm38:                                      ; preds = %match.next32
  %subj.ptr245 = inttoptr i64 %v.i64 to ptr, !dbg !383
  %pay.ptr46 = getelementptr inbounds nuw %Expr, ptr %subj.ptr245, i32 0, i32 1, !dbg !383
  %payload47 = load i64, ptr %pay.ptr46, align 8, !dbg !383
  %xm.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !384
  %fget49 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr48), !dbg !384
  ret i64 %fget49, !dbg !384

match.next44:                                     ; preds = %match.next32
  %ctor.ptr51 = call ptr @Expr.Binary(), !dbg !384
  %ctag.ptr52 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr51, i32 0, i32 0, !dbg !384
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !384
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !384
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !384
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !384

match.arm50:                                      ; preds = %match.next44
  %subj.ptr257 = inttoptr i64 %v.i64 to ptr, !dbg !384
  %pay.ptr58 = getelementptr inbounds nuw %Expr, ptr %subj.ptr257, i32 0, i32 1, !dbg !384
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !384
  %xm.ptr60 = inttoptr i64 %payload59 to ptr, !dbg !385
  %fget61 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr60), !dbg !385
  ret i64 %fget61, !dbg !385

match.next56:                                     ; preds = %match.next44
  %ctor.ptr63 = call ptr @Expr.Unary(), !dbg !385
  %ctag.ptr64 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !385
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !385
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !385
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !385
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !385

match.arm62:                                      ; preds = %match.next56
  %subj.ptr269 = inttoptr i64 %v.i64 to ptr, !dbg !385
  %pay.ptr70 = getelementptr inbounds nuw %Expr, ptr %subj.ptr269, i32 0, i32 1, !dbg !385
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !385
  %xm.ptr72 = inttoptr i64 %payload71 to ptr, !dbg !386
  %fget73 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr72), !dbg !386
  ret i64 %fget73, !dbg !386

match.next68:                                     ; preds = %match.next56
  %ctor.ptr75 = call ptr @Expr.Call(), !dbg !386
  %ctag.ptr76 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr75, i32 0, i32 0, !dbg !386
  %ctag.i877 = load i8, ptr %ctag.ptr76, align 1, !dbg !386
  %ctag78 = zext i8 %ctag.i877 to i64, !dbg !386
  %match.cmp79 = icmp eq i64 %tag, %ctag78, !dbg !386
  br i1 %match.cmp79, label %match.arm74, label %match.next80, !dbg !386

match.arm74:                                      ; preds = %match.next68
  %subj.ptr281 = inttoptr i64 %v.i64 to ptr, !dbg !386
  %pay.ptr82 = getelementptr inbounds nuw %Expr, ptr %subj.ptr281, i32 0, i32 1, !dbg !386
  %payload83 = load i64, ptr %pay.ptr82, align 8, !dbg !386
  %xm.ptr84 = inttoptr i64 %payload83 to ptr, !dbg !387
  %fget85 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr84), !dbg !387
  ret i64 %fget85, !dbg !387

match.next80:                                     ; preds = %match.next68
  %ctor.ptr87 = call ptr @Expr.Field(), !dbg !387
  %ctag.ptr88 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !387
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !387
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !387
  %match.cmp91 = icmp eq i64 %tag, %ctag90, !dbg !387
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !387

match.arm86:                                      ; preds = %match.next80
  %subj.ptr293 = inttoptr i64 %v.i64 to ptr, !dbg !387
  %pay.ptr94 = getelementptr inbounds nuw %Expr, ptr %subj.ptr293, i32 0, i32 1, !dbg !387
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !387
  %xm.ptr96 = inttoptr i64 %payload95 to ptr, !dbg !388
  %fget97 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr96), !dbg !388
  ret i64 %fget97, !dbg !388

match.next92:                                     ; preds = %match.next80
  %ctor.ptr99 = call ptr @Expr.Index(), !dbg !388
  %ctag.ptr100 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr99, i32 0, i32 0, !dbg !388
  %ctag.i8101 = load i8, ptr %ctag.ptr100, align 1, !dbg !388
  %ctag102 = zext i8 %ctag.i8101 to i64, !dbg !388
  %match.cmp103 = icmp eq i64 %tag, %ctag102, !dbg !388
  br i1 %match.cmp103, label %match.arm98, label %match.next104, !dbg !388

match.arm98:                                      ; preds = %match.next92
  %subj.ptr2105 = inttoptr i64 %v.i64 to ptr, !dbg !388
  %pay.ptr106 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2105, i32 0, i32 1, !dbg !388
  %payload107 = load i64, ptr %pay.ptr106, align 8, !dbg !388
  %xm.ptr108 = inttoptr i64 %payload107 to ptr, !dbg !389
  %fget109 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr108), !dbg !389
  ret i64 %fget109, !dbg !389

match.next104:                                    ; preds = %match.next92
  %ctor.ptr111 = call ptr @Expr.Propagate(), !dbg !389
  %ctag.ptr112 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr111, i32 0, i32 0, !dbg !389
  %ctag.i8113 = load i8, ptr %ctag.ptr112, align 1, !dbg !389
  %ctag114 = zext i8 %ctag.i8113 to i64, !dbg !389
  %match.cmp115 = icmp eq i64 %tag, %ctag114, !dbg !389
  br i1 %match.cmp115, label %match.arm110, label %match.next116, !dbg !389

match.arm110:                                     ; preds = %match.next104
  %subj.ptr2117 = inttoptr i64 %v.i64 to ptr, !dbg !389
  %pay.ptr118 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2117, i32 0, i32 1, !dbg !389
  %payload119 = load i64, ptr %pay.ptr118, align 8, !dbg !389
  %xm.ptr120 = inttoptr i64 %payload119 to ptr, !dbg !390
  %fget121 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr120), !dbg !390
  ret i64 %fget121, !dbg !390

match.next116:                                    ; preds = %match.next104
  %ctor.ptr123 = call ptr @Expr.Fallback(), !dbg !390
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !390
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !390
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !390
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !390
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !390

match.arm122:                                     ; preds = %match.next116
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !390
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !390
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !390
  %xm.ptr132 = inttoptr i64 %payload131 to ptr, !dbg !391
  %fget133 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr132), !dbg !391
  ret i64 %fget133, !dbg !391

match.next128:                                    ; preds = %match.next116
  %ctor.ptr135 = call ptr @Expr.StructLiteral(), !dbg !391
  %ctag.ptr136 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr135, i32 0, i32 0, !dbg !391
  %ctag.i8137 = load i8, ptr %ctag.ptr136, align 1, !dbg !391
  %ctag138 = zext i8 %ctag.i8137 to i64, !dbg !391
  %match.cmp139 = icmp eq i64 %tag, %ctag138, !dbg !391
  br i1 %match.cmp139, label %match.arm134, label %match.next140, !dbg !391

match.arm134:                                     ; preds = %match.next128
  %subj.ptr2141 = inttoptr i64 %v.i64 to ptr, !dbg !391
  %pay.ptr142 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2141, i32 0, i32 1, !dbg !391
  %payload143 = load i64, ptr %pay.ptr142, align 8, !dbg !391
  %xm.ptr144 = inttoptr i64 %payload143 to ptr, !dbg !392
  %fget145 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr144), !dbg !392
  ret i64 %fget145, !dbg !392

match.next140:                                    ; preds = %match.next128
  %ctor.ptr147 = call ptr @Expr.ArrayLiteral(), !dbg !392
  %ctag.ptr148 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr147, i32 0, i32 0, !dbg !392
  %ctag.i8149 = load i8, ptr %ctag.ptr148, align 1, !dbg !392
  %ctag150 = zext i8 %ctag.i8149 to i64, !dbg !392
  %match.cmp151 = icmp eq i64 %tag, %ctag150, !dbg !392
  br i1 %match.cmp151, label %match.arm146, label %match.next152, !dbg !392

match.arm146:                                     ; preds = %match.next140
  %subj.ptr2153 = inttoptr i64 %v.i64 to ptr, !dbg !392
  %pay.ptr154 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2153, i32 0, i32 1, !dbg !392
  %payload155 = load i64, ptr %pay.ptr154, align 8, !dbg !392
  %xm.ptr156 = inttoptr i64 %payload155 to ptr, !dbg !393
  %fget157 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr156), !dbg !393
  ret i64 %fget157, !dbg !393

match.next152:                                    ; preds = %match.next140
  %ctor.ptr159 = call ptr @Expr.If(), !dbg !393
  %ctag.ptr160 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr159, i32 0, i32 0, !dbg !393
  %ctag.i8161 = load i8, ptr %ctag.ptr160, align 1, !dbg !393
  %ctag162 = zext i8 %ctag.i8161 to i64, !dbg !393
  %match.cmp163 = icmp eq i64 %tag, %ctag162, !dbg !393
  br i1 %match.cmp163, label %match.arm158, label %match.next164, !dbg !393

match.arm158:                                     ; preds = %match.next152
  %subj.ptr2165 = inttoptr i64 %v.i64 to ptr, !dbg !393
  %pay.ptr166 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2165, i32 0, i32 1, !dbg !393
  %payload167 = load i64, ptr %pay.ptr166, align 8, !dbg !393
  %xm.ptr168 = inttoptr i64 %payload167 to ptr, !dbg !394
  %fget169 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr168), !dbg !394
  ret i64 %fget169, !dbg !394

match.next164:                                    ; preds = %match.next152
  %ctor.ptr171 = call ptr @Expr.Match(), !dbg !394
  %ctag.ptr172 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr171, i32 0, i32 0, !dbg !394
  %ctag.i8173 = load i8, ptr %ctag.ptr172, align 1, !dbg !394
  %ctag174 = zext i8 %ctag.i8173 to i64, !dbg !394
  %match.cmp175 = icmp eq i64 %tag, %ctag174, !dbg !394
  br i1 %match.cmp175, label %match.arm170, label %match.next176, !dbg !394

match.arm170:                                     ; preds = %match.next164
  %subj.ptr2177 = inttoptr i64 %v.i64 to ptr, !dbg !394
  %pay.ptr178 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2177, i32 0, i32 1, !dbg !394
  %payload179 = load i64, ptr %pay.ptr178, align 8, !dbg !394
  %xm.ptr180 = inttoptr i64 %payload179 to ptr, !dbg !395
  %fget181 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr180), !dbg !395
  ret i64 %fget181, !dbg !395

match.next176:                                    ; preds = %match.next164
  %ctor.ptr183 = call ptr @Expr.Block(), !dbg !395
  %ctag.ptr184 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr183, i32 0, i32 0, !dbg !395
  %ctag.i8185 = load i8, ptr %ctag.ptr184, align 1, !dbg !395
  %ctag186 = zext i8 %ctag.i8185 to i64, !dbg !395
  %match.cmp187 = icmp eq i64 %tag, %ctag186, !dbg !395
  br i1 %match.cmp187, label %match.arm182, label %match.next188, !dbg !395

match.arm182:                                     ; preds = %match.next176
  %subj.ptr2189 = inttoptr i64 %v.i64 to ptr, !dbg !395
  %pay.ptr190 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2189, i32 0, i32 1, !dbg !395
  %payload191 = load i64, ptr %pay.ptr190, align 8, !dbg !395
  %a.ptr = inttoptr i64 %payload191 to ptr, !dbg !396
  %call = call i64 @block_lb_pos(ptr %a.ptr), !dbg !396
  ret i64 %call, !dbg !396

match.next188:                                    ; preds = %match.next176
  %ctor.ptr193 = call ptr @Expr.Range(), !dbg !396
  %ctag.ptr194 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr193, i32 0, i32 0, !dbg !396
  %ctag.i8195 = load i8, ptr %ctag.ptr194, align 1, !dbg !396
  %ctag196 = zext i8 %ctag.i8195 to i64, !dbg !396
  %match.cmp197 = icmp eq i64 %tag, %ctag196, !dbg !396
  br i1 %match.cmp197, label %match.arm192, label %match.next198, !dbg !396

match.arm192:                                     ; preds = %match.next188
  %subj.ptr2199 = inttoptr i64 %v.i64 to ptr, !dbg !396
  %pay.ptr200 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2199, i32 0, i32 1, !dbg !396
  %payload201 = load i64, ptr %pay.ptr200, align 8, !dbg !396
  %xm.ptr202 = inttoptr i64 %payload201 to ptr, !dbg !397
  %fget203 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr202), !dbg !397
  ret i64 %fget203, !dbg !397

match.next198:                                    ; preds = %match.next188
  %ctor.ptr205 = call ptr @Expr.Closure(), !dbg !397
  %ctag.ptr206 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr205, i32 0, i32 0, !dbg !397
  %ctag.i8207 = load i8, ptr %ctag.ptr206, align 1, !dbg !397
  %ctag208 = zext i8 %ctag.i8207 to i64, !dbg !397
  %match.cmp209 = icmp eq i64 %tag, %ctag208, !dbg !397
  br i1 %match.cmp209, label %match.arm204, label %match.next210, !dbg !397

match.arm204:                                     ; preds = %match.next198
  %subj.ptr2211 = inttoptr i64 %v.i64 to ptr, !dbg !397
  %pay.ptr212 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2211, i32 0, i32 1, !dbg !397
  %payload213 = load i64, ptr %pay.ptr212, align 8, !dbg !397
  %xm.ptr214 = inttoptr i64 %payload213 to ptr, !dbg !398
  %fget215 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr214), !dbg !398
  ret i64 %fget215, !dbg !398

match.next210:                                    ; preds = %match.next198
  %ctor.ptr217 = call ptr @Expr.Slice(), !dbg !398
  %ctag.ptr218 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr217, i32 0, i32 0, !dbg !398
  %ctag.i8219 = load i8, ptr %ctag.ptr218, align 1, !dbg !398
  %ctag220 = zext i8 %ctag.i8219 to i64, !dbg !398
  %match.cmp221 = icmp eq i64 %tag, %ctag220, !dbg !398
  br i1 %match.cmp221, label %match.arm216, label %match.next222, !dbg !398

match.arm216:                                     ; preds = %match.next210
  %subj.ptr2223 = inttoptr i64 %v.i64 to ptr, !dbg !398
  %pay.ptr224 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2223, i32 0, i32 1, !dbg !398
  %payload225 = load i64, ptr %pay.ptr224, align 8, !dbg !398
  %xm.ptr226 = inttoptr i64 %payload225 to ptr, !dbg !399
  %fget227 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr226), !dbg !399
  ret i64 %fget227, !dbg !399

match.next222:                                    ; preds = %match.next210
  %ctor.ptr229 = call ptr @Expr.Spread(), !dbg !399
  %ctag.ptr230 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr229, i32 0, i32 0, !dbg !399
  %ctag.i8231 = load i8, ptr %ctag.ptr230, align 1, !dbg !399
  %ctag232 = zext i8 %ctag.i8231 to i64, !dbg !399
  %match.cmp233 = icmp eq i64 %tag, %ctag232, !dbg !399
  br i1 %match.cmp233, label %match.arm228, label %match.end, !dbg !399

match.arm228:                                     ; preds = %match.next222
  %subj.ptr2234 = inttoptr i64 %v.i64 to ptr, !dbg !399
  %pay.ptr235 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2234, i32 0, i32 1, !dbg !399
  %payload236 = load i64, ptr %pay.ptr235, align 8, !dbg !399
  %xm.ptr237 = inttoptr i64 %payload236 to ptr, !dbg !379
  %fget238 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr237), !dbg !379
  ret i64 %fget238, !dbg !379
}

define internal i64 @block_lb_pos(ptr %0) !dbg !400 {
entry:
  %b = alloca ptr, align 8, !dbg !379
  store ptr %0, ptr %b, align 8, !dbg !379
  %b1 = load i64, ptr %b, align 8, !dbg !401
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !401
  %fget = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr), !dbg !401
  ret i64 %fget, !dbg !401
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
!8 = !DILocation(line: 63, column: 17, scope: !2)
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
!31 = distinct !DISubprogram(name: "Lowerer.lower_ident", linkageName: "Lowerer.lower_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "id", scope: !31, file: !1, line: 71, type: !7)
!34 = !DILocation(line: 71, column: 9, scope: !31)
!35 = !DILocation(line: 71, scope: !31)
!36 = !DILocation(line: 73, column: 16, scope: !31)
!37 = !DILocation(line: 75, column: 9, scope: !31)
!38 = distinct !DISubprogram(name: "Lowerer.lower_int_lit", linkageName: "Lowerer.lower_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40}
!40 = !DILocalVariable(name: "val", scope: !38, file: !1, line: 81, type: !7)
!41 = !DILocation(line: 81, column: 9, scope: !38)
!42 = !DILocation(line: 81, scope: !38)
!43 = !DILocation(line: 82, column: 9, scope: !38)
!44 = distinct !DISubprogram(name: "Lowerer.lower_float_lit", linkageName: "Lowerer.lower_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "val", scope: !44, file: !1, line: 86, type: !7)
!47 = !DILocation(line: 86, column: 9, scope: !44)
!48 = !DILocation(line: 86, scope: !44)
!49 = !DILocation(line: 87, column: 9, scope: !44)
!50 = distinct !DISubprogram(name: "Lowerer.lower_string_lit", linkageName: "Lowerer.lower_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 91, column: 9, scope: !50)
!52 = distinct !DISubprogram(name: "Lowerer.lower_bool_lit", linkageName: "Lowerer.lower_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 95, column: 9, scope: !52)
!54 = distinct !DISubprogram(name: "Lowerer.lower_binary", linkageName: "Lowerer.lower_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57, !58}
!56 = !DILocalVariable(name: "left", scope: !54, file: !1, line: 99, type: !7)
!57 = !DILocalVariable(name: "right", scope: !54, file: !1, line: 100, type: !7)
!58 = !DILocalVariable(name: "typ", scope: !54, file: !1, line: 102, type: !7)
!59 = !DILocation(line: 99, column: 9, scope: !54)
!60 = !DILocation(line: 99, scope: !54)
!61 = !DILocation(line: 100, column: 9, scope: !54)
!62 = !DILocation(line: 100, scope: !54)
!63 = !DILocation(line: 102, column: 9, scope: !54)
!64 = !DILocation(line: 102, scope: !54)
!65 = !DILocation(line: 103, column: 9, scope: !54)
!66 = distinct !DISubprogram(name: "Lowerer.lower_unary", linkageName: "Lowerer.lower_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69}
!68 = !DILocalVariable(name: "operand", scope: !66, file: !1, line: 109, type: !7)
!69 = !DILocalVariable(name: "typ", scope: !66, file: !1, line: 110, type: !7)
!70 = !DILocation(line: 109, column: 9, scope: !66)
!71 = !DILocation(line: 109, scope: !66)
!72 = !DILocation(line: 110, column: 9, scope: !66)
!73 = !DILocation(line: 110, scope: !66)
!74 = !DILocation(line: 111, column: 9, scope: !66)
!75 = distinct !DISubprogram(name: "Lowerer.lower_call", linkageName: "Lowerer.lower_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "func", scope: !75, file: !1, line: 117, type: !7)
!78 = !DILocalVariable(name: "args", scope: !75, file: !1, line: 118, type: !7)
!79 = !DILocation(line: 117, column: 9, scope: !75)
!80 = !DILocation(line: 117, scope: !75)
!81 = !DILocation(line: 118, column: 9, scope: !75)
!82 = !DILocation(line: 118, scope: !75)
!83 = !DILocation(line: 119, column: 9, scope: !75)
!84 = !DILocation(line: 122, column: 9, scope: !75)
!85 = distinct !DISubprogram(name: "Lowerer.lower_field", linkageName: "Lowerer.lower_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87}
!87 = !DILocalVariable(name: "obj", scope: !85, file: !1, line: 128, type: !7)
!88 = !DILocation(line: 128, column: 9, scope: !85)
!89 = !DILocation(line: 128, scope: !85)
!90 = !DILocation(line: 130, column: 9, scope: !85)
!91 = distinct !DISubprogram(name: "Lowerer.lower_index", linkageName: "Lowerer.lower_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "obj", scope: !91, file: !1, line: 137, type: !7)
!94 = !DILocalVariable(name: "idx", scope: !91, file: !1, line: 138, type: !7)
!95 = !DILocation(line: 137, column: 9, scope: !91)
!96 = !DILocation(line: 137, scope: !91)
!97 = !DILocation(line: 138, column: 9, scope: !91)
!98 = !DILocation(line: 138, scope: !91)
!99 = !DILocation(line: 139, column: 9, scope: !91)
!100 = distinct !DISubprogram(name: "Lowerer.lower_propagate", linkageName: "Lowerer.lower_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115}
!102 = !DILocalVariable(name: "inner", scope: !100, file: !1, line: 235, type: !7)
!103 = !DILocalVariable(name: "ok_id", scope: !100, file: !1, line: 236, type: !7)
!104 = !DILocalVariable(name: "err_id", scope: !100, file: !1, line: 237, type: !7)
!105 = !DILocalVariable(name: "ok_inner", scope: !100, file: !1, line: 240, type: !7)
!106 = !DILocalVariable(name: "ok_pat", scope: !100, file: !1, line: 242, type: !7)
!107 = !DILocalVariable(name: "ok_body", scope: !100, file: !1, line: 245, type: !7)
!108 = !DILocalVariable(name: "err_inner", scope: !100, file: !1, line: 248, type: !7)
!109 = !DILocalVariable(name: "err_pat", scope: !100, file: !1, line: 250, type: !7)
!110 = !DILocalVariable(name: "err_ref", scope: !100, file: !1, line: 254, type: !7)
!111 = !DILocalVariable(name: "err_args", scope: !100, file: !1, line: 255, type: !7)
!112 = !DILocalVariable(name: "err_wrap", scope: !100, file: !1, line: 257, type: !7)
!113 = !DILocalVariable(name: "err_stmts", scope: !100, file: !1, line: 261, type: !7)
!114 = !DILocalVariable(name: "err_body", scope: !100, file: !1, line: 265, type: !7)
!115 = !DILocalVariable(name: "arms", scope: !100, file: !1, line: 270, type: !7)
!116 = !DILocation(line: 223, column: 9, scope: !117)
!117 = distinct !DISubprogram(name: "Lowerer.lower_closure", linkageName: "Lowerer.lower_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120, !121, !122, !123, !124}
!119 = !DILocalVariable(name: "scope_depth", scope: !117, file: !1, line: 211, type: !7)
!120 = !DILocalVariable(name: "params", scope: !117, file: !1, line: 212, type: !7)
!121 = !DILocalVariable(name: "pid", scope: !117, file: !1, line: 214, type: !7)
!122 = !DILocalVariable(name: "pname", scope: !117, file: !1, line: 215, type: !7)
!123 = !DILocalVariable(name: "ppos", scope: !117, file: !1, line: 216, type: !7)
!124 = !DILocalVariable(name: "body", scope: !117, file: !1, line: 220, type: !7)
!125 = !DILocation(line: 235, column: 9, scope: !100)
!126 = !DILocation(line: 235, scope: !100)
!127 = !DILocation(line: 236, column: 9, scope: !100)
!128 = !DILocation(line: 236, scope: !100)
!129 = !DILocation(line: 237, column: 9, scope: !100)
!130 = !DILocation(line: 237, scope: !100)
!131 = !DILocation(line: 240, column: 9, scope: !100)
!132 = !DILocation(line: 240, scope: !100)
!133 = !DILocation(line: 242, column: 9, scope: !100)
!134 = !DILocation(line: 242, scope: !100)
!135 = !DILocation(line: 245, column: 9, scope: !100)
!136 = !DILocation(line: 245, scope: !100)
!137 = !DILocation(line: 248, column: 9, scope: !100)
!138 = !DILocation(line: 248, scope: !100)
!139 = !DILocation(line: 250, column: 9, scope: !100)
!140 = !DILocation(line: 250, scope: !100)
!141 = !DILocation(line: 254, column: 9, scope: !100)
!142 = !DILocation(line: 254, scope: !100)
!143 = !DILocation(line: 255, column: 9, scope: !100)
!144 = !DILocation(line: 255, scope: !100)
!145 = !DILocation(line: 257, column: 9, scope: !100)
!146 = !DILocation(line: 257, scope: !100)
!147 = !DILocation(line: 261, column: 9, scope: !100)
!148 = !DILocation(line: 261, scope: !100)
!149 = !DILocation(line: 265, column: 9, scope: !100)
!150 = !DILocation(line: 265, scope: !100)
!151 = !DILocation(line: 270, column: 9, scope: !100)
!152 = !DILocation(line: 270, scope: !100)
!153 = !DILocation(line: 274, column: 9, scope: !100)
!154 = distinct !DISubprogram(name: "Lowerer.lower_fallback", linkageName: "Lowerer.lower_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156, !157}
!156 = !DILocalVariable(name: "inner", scope: !154, file: !1, line: 280, type: !7)
!157 = !DILocalVariable(name: "default_expr", scope: !154, file: !1, line: 281, type: !7)
!158 = !DILocation(line: 280, column: 9, scope: !154)
!159 = !DILocation(line: 280, scope: !154)
!160 = !DILocation(line: 281, column: 9, scope: !154)
!161 = !DILocation(line: 281, scope: !154)
!162 = !DILocation(line: 285, column: 13, scope: !154)
!163 = !DILocation(line: 288, column: 9, scope: !154)
!164 = distinct !DISubprogram(name: "Lowerer.lower_struct_lit", linkageName: "Lowerer.lower_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168, !169, !170}
!166 = !DILocalVariable(name: "fields", scope: !164, file: !1, line: 145, type: !7)
!167 = !DILocalVariable(name: "fi_val", scope: !164, file: !1, line: 147, type: !7)
!168 = !DILocalVariable(name: "val", scope: !164, file: !1, line: 148, type: !7)
!169 = !DILocalVariable(name: "fi_name", scope: !164, file: !1, line: 149, type: !7)
!170 = !DILocalVariable(name: "fi_pos", scope: !164, file: !1, line: 150, type: !7)
!171 = !DILocation(line: 145, column: 9, scope: !164)
!172 = !DILocation(line: 145, scope: !164)
!173 = !DILocation(line: 146, column: 9, scope: !164)
!174 = !DILocation(line: 147, column: 13, scope: !164)
!175 = !DILocation(line: 147, scope: !164)
!176 = !DILocation(line: 148, column: 13, scope: !164)
!177 = !DILocation(line: 148, scope: !164)
!178 = !DILocation(line: 149, column: 13, scope: !164)
!179 = !DILocation(line: 149, scope: !164)
!180 = !DILocation(line: 150, column: 13, scope: !164)
!181 = !DILocation(line: 150, scope: !164)
!182 = !DILocation(line: 160, column: 9, scope: !164)
!183 = distinct !DISubprogram(name: "Lowerer.lower_array_lit", linkageName: "Lowerer.lower_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !184)
!184 = !{!185}
!185 = !DILocalVariable(name: "elems", scope: !183, file: !1, line: 166, type: !7)
!186 = !DILocation(line: 166, column: 9, scope: !183)
!187 = !DILocation(line: 166, scope: !183)
!188 = !DILocation(line: 167, column: 9, scope: !183)
!189 = !DILocation(line: 170, column: 9, scope: !183)
!190 = distinct !DISubprogram(name: "Lowerer.lower_if", linkageName: "Lowerer.lower_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193, !194, !195}
!192 = !DILocalVariable(name: "cond", scope: !190, file: !1, line: 176, type: !7)
!193 = !DILocalVariable(name: "then_blk", scope: !190, file: !1, line: 177, type: !7)
!194 = !DILocalVariable(name: "else_br", scope: !190, file: !1, line: 178, type: !7)
!195 = !DILocalVariable(name: "lowered", scope: !190, file: !1, line: 181, type: !7)
!196 = !DILocation(line: 176, column: 9, scope: !190)
!197 = !DILocation(line: 176, scope: !190)
!198 = !DILocation(line: 177, column: 9, scope: !190)
!199 = !DILocation(line: 177, scope: !190)
!200 = !DILocation(line: 178, column: 9, scope: !190)
!201 = !DILocation(line: 178, scope: !190)
!202 = !DILocation(line: 182, column: 25, scope: !190)
!203 = !DILocation(line: 186, column: 9, scope: !190)
!204 = !DILocation(line: 181, column: 17, scope: !190)
!205 = !DILocation(line: 181, scope: !190)
!206 = distinct !DISubprogram(name: "Lowerer.lower_match", linkageName: "Lowerer.lower_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210, !211, !212, !213, !214, !215}
!208 = !DILocalVariable(name: "subject", scope: !206, file: !1, line: 193, type: !7)
!209 = !DILocalVariable(name: "arms", scope: !206, file: !1, line: 194, type: !7)
!210 = !DILocalVariable(name: "arm_depth", scope: !206, file: !1, line: 196, type: !7)
!211 = !DILocalVariable(name: "arm_pat", scope: !206, file: !1, line: 197, type: !7)
!212 = !DILocalVariable(name: "pat", scope: !206, file: !1, line: 198, type: !7)
!213 = !DILocalVariable(name: "arm_body", scope: !206, file: !1, line: 199, type: !7)
!214 = !DILocalVariable(name: "body", scope: !206, file: !1, line: 200, type: !7)
!215 = !DILocalVariable(name: "arm_pos", scope: !206, file: !1, line: 201, type: !7)
!216 = !DILocation(line: 193, column: 9, scope: !206)
!217 = !DILocation(line: 193, scope: !206)
!218 = !DILocation(line: 194, column: 9, scope: !206)
!219 = !DILocation(line: 194, scope: !206)
!220 = !DILocation(line: 195, column: 9, scope: !206)
!221 = !DILocation(line: 196, column: 13, scope: !206)
!222 = !DILocation(line: 196, scope: !206)
!223 = !DILocation(line: 197, column: 13, scope: !206)
!224 = !DILocation(line: 197, scope: !206)
!225 = !DILocation(line: 198, column: 13, scope: !206)
!226 = !DILocation(line: 198, scope: !206)
!227 = !DILocation(line: 199, column: 13, scope: !206)
!228 = !DILocation(line: 199, scope: !206)
!229 = !DILocation(line: 200, column: 13, scope: !206)
!230 = !DILocation(line: 200, scope: !206)
!231 = !DILocation(line: 201, column: 13, scope: !206)
!232 = !DILocation(line: 201, scope: !206)
!233 = !DILocation(line: 205, column: 9, scope: !206)
!234 = distinct !DISubprogram(name: "Lowerer.lower_range", linkageName: "Lowerer.lower_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !235)
!235 = !{!236, !237}
!236 = !DILocalVariable(name: "start", scope: !234, file: !1, line: 348, type: !7)
!237 = !DILocalVariable(name: "end", scope: !234, file: !1, line: 349, type: !7)
!238 = !DILocation(line: 336, column: 9, scope: !239)
!239 = distinct !DISubprogram(name: "Lowerer.build_result_fallback_match", linkageName: "Lowerer.build_result_fallback_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !240)
!240 = !{!241, !242, !243, !244, !245, !246}
!241 = !DILocalVariable(name: "ok_id", scope: !239, file: !1, line: 317, type: !7)
!242 = !DILocalVariable(name: "ok_inner", scope: !239, file: !1, line: 320, type: !7)
!243 = !DILocalVariable(name: "ok_pat", scope: !239, file: !1, line: 322, type: !7)
!244 = !DILocalVariable(name: "ok_body", scope: !239, file: !1, line: 325, type: !7)
!245 = !DILocalVariable(name: "err_pat", scope: !239, file: !1, line: 328, type: !7)
!246 = !DILocalVariable(name: "arms", scope: !239, file: !1, line: 332, type: !7)
!247 = !DILocation(line: 348, column: 9, scope: !234)
!248 = !DILocation(line: 348, scope: !234)
!249 = !DILocation(line: 349, column: 9, scope: !234)
!250 = !DILocation(line: 349, scope: !234)
!251 = !DILocation(line: 350, column: 9, scope: !234)
!252 = !DILocation(line: 211, column: 9, scope: !117)
!253 = !DILocation(line: 211, scope: !117)
!254 = !DILocation(line: 212, column: 9, scope: !117)
!255 = !DILocation(line: 212, scope: !117)
!256 = !DILocation(line: 213, column: 9, scope: !117)
!257 = !DILocation(line: 214, column: 13, scope: !117)
!258 = !DILocation(line: 214, scope: !117)
!259 = !DILocation(line: 215, column: 13, scope: !117)
!260 = !DILocation(line: 215, scope: !117)
!261 = !DILocation(line: 216, column: 13, scope: !117)
!262 = !DILocation(line: 216, scope: !117)
!263 = !DILocation(line: 220, column: 9, scope: !117)
!264 = !DILocation(line: 220, scope: !117)
!265 = distinct !DISubprogram(name: "Lowerer.lower_pattern", linkageName: "Lowerer.lower_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !266)
!266 = !{!267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278}
!267 = !DILocalVariable(name: "id", scope: !265, file: !1, line: 367, type: !7)
!268 = !DILocalVariable(name: "val", scope: !265, file: !1, line: 372, type: !7)
!269 = !DILocalVariable(name: "lit", scope: !265, file: !1, line: 373, type: !7)
!270 = !DILocalVariable(name: "val", scope: !265, file: !1, line: 377, type: !7)
!271 = !DILocalVariable(name: "lit", scope: !265, file: !1, line: 378, type: !7)
!272 = !DILocalVariable(name: "lit", scope: !265, file: !1, line: 382, type: !7)
!273 = !DILocalVariable(name: "lit", scope: !265, file: !1, line: 386, type: !7)
!274 = !DILocalVariable(name: "start", scope: !265, file: !1, line: 400, type: !7)
!275 = !DILocalVariable(name: "end", scope: !265, file: !1, line: 401, type: !7)
!276 = !DILocalVariable(name: "range_expr", scope: !265, file: !1, line: 403, type: !7)
!277 = !DILocalVariable(name: "expr", scope: !265, file: !1, line: 410, type: !7)
!278 = !DILocalVariable(name: "pos", scope: !265, file: !1, line: 411, type: !7)
!279 = !DILocation(line: 412, column: 17, scope: !265)
!280 = !DILocation(line: 369, column: 17, scope: !265)
!281 = !DILocation(line: 364, column: 21, scope: !265)
!282 = !DILocation(line: 367, column: 17, scope: !265)
!283 = !DILocation(line: 367, scope: !265)
!284 = !DILocation(line: 372, column: 17, scope: !265)
!285 = !DILocation(line: 372, scope: !265)
!286 = !DILocation(line: 373, column: 17, scope: !265)
!287 = !DILocation(line: 373, scope: !265)
!288 = !DILocation(line: 374, column: 17, scope: !265)
!289 = !DILocation(line: 377, column: 17, scope: !265)
!290 = !DILocation(line: 377, scope: !265)
!291 = !DILocation(line: 378, column: 17, scope: !265)
!292 = !DILocation(line: 378, scope: !265)
!293 = !DILocation(line: 379, column: 17, scope: !265)
!294 = !DILocation(line: 382, column: 17, scope: !265)
!295 = !DILocation(line: 382, scope: !265)
!296 = !DILocation(line: 383, column: 17, scope: !265)
!297 = !DILocation(line: 386, column: 17, scope: !265)
!298 = !DILocation(line: 386, scope: !265)
!299 = !DILocation(line: 387, column: 17, scope: !265)
!300 = !DILocation(line: 392, column: 17, scope: !265)
!301 = !DILocation(line: 396, column: 17, scope: !265)
!302 = !DILocation(line: 400, column: 17, scope: !265)
!303 = !DILocation(line: 400, scope: !265)
!304 = !DILocation(line: 401, column: 17, scope: !265)
!305 = !DILocation(line: 401, scope: !265)
!306 = !DILocation(line: 403, column: 17, scope: !265)
!307 = !DILocation(line: 403, scope: !265)
!308 = !DILocation(line: 406, column: 17, scope: !265)
!309 = !DILocation(line: 410, column: 17, scope: !265)
!310 = !DILocation(line: 410, scope: !265)
!311 = !DILocation(line: 411, column: 17, scope: !265)
!312 = !DILocation(line: 411, scope: !265)
!313 = distinct !DISubprogram(name: "Lowerer.build_option_match", linkageName: "Lowerer.build_option_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !314)
!314 = !{!315, !316, !317, !318, !319, !320}
!315 = !DILocalVariable(name: "val_id", scope: !313, file: !1, line: 292, type: !7)
!316 = !DILocalVariable(name: "some_inner", scope: !313, file: !1, line: 295, type: !7)
!317 = !DILocalVariable(name: "some_pat", scope: !313, file: !1, line: 297, type: !7)
!318 = !DILocalVariable(name: "some_body", scope: !313, file: !1, line: 300, type: !7)
!319 = !DILocalVariable(name: "none_pat", scope: !313, file: !1, line: 303, type: !7)
!320 = !DILocalVariable(name: "arms", scope: !313, file: !1, line: 307, type: !7)
!321 = !DILocation(line: 292, column: 9, scope: !313)
!322 = !DILocation(line: 292, scope: !313)
!323 = !DILocation(line: 295, column: 9, scope: !313)
!324 = !DILocation(line: 295, scope: !313)
!325 = !DILocation(line: 297, column: 9, scope: !313)
!326 = !DILocation(line: 297, scope: !313)
!327 = !DILocation(line: 300, column: 9, scope: !313)
!328 = !DILocation(line: 300, scope: !313)
!329 = !DILocation(line: 303, column: 9, scope: !313)
!330 = !DILocation(line: 303, scope: !313)
!331 = !DILocation(line: 307, column: 9, scope: !313)
!332 = !DILocation(line: 307, scope: !313)
!333 = !DILocation(line: 311, column: 9, scope: !313)
!334 = !DILocation(line: 317, column: 9, scope: !239)
!335 = !DILocation(line: 317, scope: !239)
!336 = !DILocation(line: 320, column: 9, scope: !239)
!337 = !DILocation(line: 320, scope: !239)
!338 = !DILocation(line: 322, column: 9, scope: !239)
!339 = !DILocation(line: 322, scope: !239)
!340 = !DILocation(line: 325, column: 9, scope: !239)
!341 = !DILocation(line: 325, scope: !239)
!342 = !DILocation(line: 328, column: 9, scope: !239)
!343 = !DILocation(line: 328, scope: !239)
!344 = !DILocation(line: 332, column: 9, scope: !239)
!345 = !DILocation(line: 332, scope: !239)
!346 = distinct !DISubprogram(name: "Lowerer.lower_variant_pattern", linkageName: "Lowerer.lower_variant_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !347)
!347 = !{!348, !349, !350, !351}
!348 = !DILocalVariable(name: "enum_name", scope: !346, file: !1, line: 420, type: !7)
!349 = !DILocalVariable(name: "variant_name", scope: !346, file: !1, line: 421, type: !7)
!350 = !DILocalVariable(name: "pos", scope: !346, file: !1, line: 422, type: !7)
!351 = !DILocalVariable(name: "inner", scope: !346, file: !1, line: 444, type: !7)
!352 = !DILocation(line: 420, column: 9, scope: !346)
!353 = !DILocation(line: 420, scope: !346)
!354 = !DILocation(line: 421, column: 9, scope: !346)
!355 = !DILocation(line: 421, scope: !346)
!356 = !DILocation(line: 422, column: 9, scope: !346)
!357 = !DILocation(line: 422, scope: !346)
!358 = !DILocation(line: 440, column: 30, scope: !346)
!359 = !DILocation(line: 444, column: 9, scope: !346)
!360 = !DILocation(line: 444, scope: !346)
!361 = !DILocation(line: 445, column: 9, scope: !346)
!362 = !DILocation(line: 426, column: 30, scope: !346)
!363 = !DILocation(line: 427, column: 21, scope: !346)
!364 = !DILocation(line: 430, column: 38, scope: !346)
!365 = !DILocation(line: 429, column: 51, scope: !346)
!366 = !DILocation(line: 435, column: 30, scope: !346)
!367 = !DILocation(line: 436, column: 21, scope: !346)
!368 = !DILocation(line: 439, column: 27, scope: !346)
!369 = !DILocation(line: 449, column: 9, scope: !346)
!370 = distinct !DISubprogram(name: "Lowerer.lower_field_pattern", linkageName: "Lowerer.lower_field_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !371)
!371 = !{!372}
!372 = !DILocalVariable(name: "enum_name", scope: !370, file: !1, line: 456, type: !7)
!373 = !DILocation(line: 456, column: 9, scope: !370)
!374 = !DILocation(line: 456, scope: !370)
!375 = !DILocation(line: 459, column: 30, scope: !370)
!376 = !DILocation(line: 461, column: 9, scope: !370)
!377 = !DILocation(line: 458, column: 43, scope: !370)
!378 = distinct !DISubprogram(name: "pattern_pos", linkageName: "pattern_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!379 = !DILocation(line: 491, column: 29, scope: !378)
!380 = !DILocation(line: 471, column: 28, scope: !378)
!381 = !DILocation(line: 472, column: 29, scope: !378)
!382 = !DILocation(line: 473, column: 31, scope: !378)
!383 = !DILocation(line: 474, column: 32, scope: !378)
!384 = !DILocation(line: 475, column: 30, scope: !378)
!385 = !DILocation(line: 476, column: 29, scope: !378)
!386 = !DILocation(line: 477, column: 28, scope: !378)
!387 = !DILocation(line: 478, column: 27, scope: !378)
!388 = !DILocation(line: 479, column: 28, scope: !378)
!389 = !DILocation(line: 480, column: 28, scope: !378)
!390 = !DILocation(line: 481, column: 32, scope: !378)
!391 = !DILocation(line: 482, column: 31, scope: !378)
!392 = !DILocation(line: 483, column: 36, scope: !378)
!393 = !DILocation(line: 484, column: 35, scope: !378)
!394 = !DILocation(line: 485, column: 25, scope: !378)
!395 = !DILocation(line: 486, column: 28, scope: !378)
!396 = !DILocation(line: 487, column: 28, scope: !378)
!397 = !DILocation(line: 488, column: 28, scope: !378)
!398 = !DILocation(line: 489, column: 30, scope: !378)
!399 = !DILocation(line: 490, column: 28, scope: !378)
!400 = distinct !DISubprogram(name: "block_lb_pos", linkageName: "block_lb_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!401 = !DILocation(line: 497, column: 5, scope: !400)

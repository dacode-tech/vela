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

match.end:                                        ; preds = %match.next327
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  %ret.ptr372 = inttoptr i64 %match.val to ptr, !dbg !12
  ret ptr %ret.ptr372, !dbg !12

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %self2 = load i64, ptr %self, align 8, !dbg !13
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !13
  %a.ptr3 = inttoptr i64 %payload to ptr, !dbg !13
  %call = call i64 @Lowerer.lower_ident(ptr %a.ptr, ptr %a.ptr3), !dbg !13
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.IntLit(), !dbg !13
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !13
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !13
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !13
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !13
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !13

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !13
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !13
  %self14 = load i64, ptr %self, align 8, !dbg !14
  %a.ptr15 = inttoptr i64 %self14 to ptr, !dbg !14
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !14
  %call17 = call i64 @Lowerer.lower_int_lit(ptr %a.ptr15, ptr %a.ptr16), !dbg !14
  %ret.ptr18 = inttoptr i64 %call17 to ptr, !dbg !14
  ret ptr %ret.ptr18, !dbg !14

match.next10:                                     ; preds = %match.next
  %ctor.ptr20 = call ptr @Expr.FloatLit(), !dbg !14
  %ctag.ptr21 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr20, i32 0, i32 0, !dbg !14
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !14
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !14
  %match.cmp24 = icmp eq i64 %tag, %ctag23, !dbg !14
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !14

match.arm19:                                      ; preds = %match.next10
  %subj.ptr226 = inttoptr i64 %v.i64 to ptr, !dbg !14
  %pay.ptr27 = getelementptr inbounds nuw %Expr, ptr %subj.ptr226, i32 0, i32 1, !dbg !14
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !14
  %self29 = load i64, ptr %self, align 8, !dbg !15
  %a.ptr30 = inttoptr i64 %self29 to ptr, !dbg !15
  %a.ptr31 = inttoptr i64 %payload28 to ptr, !dbg !15
  %call32 = call i64 @Lowerer.lower_float_lit(ptr %a.ptr30, ptr %a.ptr31), !dbg !15
  %ret.ptr33 = inttoptr i64 %call32 to ptr, !dbg !15
  ret ptr %ret.ptr33, !dbg !15

match.next25:                                     ; preds = %match.next10
  %ctor.ptr35 = call ptr @Expr.StringLit(), !dbg !15
  %ctag.ptr36 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr35, i32 0, i32 0, !dbg !15
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !15
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !15
  %match.cmp39 = icmp eq i64 %tag, %ctag38, !dbg !15
  br i1 %match.cmp39, label %match.arm34, label %match.next40, !dbg !15

match.arm34:                                      ; preds = %match.next25
  %subj.ptr241 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr42 = getelementptr inbounds nuw %Expr, ptr %subj.ptr241, i32 0, i32 1, !dbg !15
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !15
  %self44 = load i64, ptr %self, align 8, !dbg !16
  %a.ptr45 = inttoptr i64 %self44 to ptr, !dbg !16
  %a.ptr46 = inttoptr i64 %payload43 to ptr, !dbg !16
  %call47 = call i64 @Lowerer.lower_string_lit(ptr %a.ptr45, ptr %a.ptr46), !dbg !16
  %ret.ptr48 = inttoptr i64 %call47 to ptr, !dbg !16
  ret ptr %ret.ptr48, !dbg !16

match.next40:                                     ; preds = %match.next25
  %ctor.ptr50 = call ptr @Expr.BoolLit(), !dbg !16
  %ctag.ptr51 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr50, i32 0, i32 0, !dbg !16
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !16
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !16
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !16
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !16

match.arm49:                                      ; preds = %match.next40
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !16
  %pay.ptr57 = getelementptr inbounds nuw %Expr, ptr %subj.ptr256, i32 0, i32 1, !dbg !16
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !16
  %self59 = load i64, ptr %self, align 8, !dbg !17
  %a.ptr60 = inttoptr i64 %self59 to ptr, !dbg !17
  %a.ptr61 = inttoptr i64 %payload58 to ptr, !dbg !17
  %call62 = call i64 @Lowerer.lower_bool_lit(ptr %a.ptr60, ptr %a.ptr61), !dbg !17
  %ret.ptr63 = inttoptr i64 %call62 to ptr, !dbg !17
  ret ptr %ret.ptr63, !dbg !17

match.next55:                                     ; preds = %match.next40
  %ctor.ptr65 = call ptr @Expr.Binary(), !dbg !17
  %ctag.ptr66 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr65, i32 0, i32 0, !dbg !17
  %ctag.i867 = load i8, ptr %ctag.ptr66, align 1, !dbg !17
  %ctag68 = zext i8 %ctag.i867 to i64, !dbg !17
  %match.cmp69 = icmp eq i64 %tag, %ctag68, !dbg !17
  br i1 %match.cmp69, label %match.arm64, label %match.next70, !dbg !17

match.arm64:                                      ; preds = %match.next55
  %subj.ptr271 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr72 = getelementptr inbounds nuw %Expr, ptr %subj.ptr271, i32 0, i32 1, !dbg !17
  %payload73 = load i64, ptr %pay.ptr72, align 8, !dbg !17
  %self74 = load i64, ptr %self, align 8, !dbg !18
  %a.ptr75 = inttoptr i64 %self74 to ptr, !dbg !18
  %a.ptr76 = inttoptr i64 %payload73 to ptr, !dbg !18
  %call77 = call i64 @Lowerer.lower_binary(ptr %a.ptr75, ptr %a.ptr76), !dbg !18
  %ret.ptr78 = inttoptr i64 %call77 to ptr, !dbg !18
  ret ptr %ret.ptr78, !dbg !18

match.next70:                                     ; preds = %match.next55
  %ctor.ptr80 = call ptr @Expr.Unary(), !dbg !18
  %ctag.ptr81 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr80, i32 0, i32 0, !dbg !18
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !18
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !18
  %match.cmp84 = icmp eq i64 %tag, %ctag83, !dbg !18
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !18

match.arm79:                                      ; preds = %match.next70
  %subj.ptr286 = inttoptr i64 %v.i64 to ptr, !dbg !18
  %pay.ptr87 = getelementptr inbounds nuw %Expr, ptr %subj.ptr286, i32 0, i32 1, !dbg !18
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !18
  %self89 = load i64, ptr %self, align 8, !dbg !19
  %a.ptr90 = inttoptr i64 %self89 to ptr, !dbg !19
  %a.ptr91 = inttoptr i64 %payload88 to ptr, !dbg !19
  %call92 = call i64 @Lowerer.lower_unary(ptr %a.ptr90, ptr %a.ptr91), !dbg !19
  %ret.ptr93 = inttoptr i64 %call92 to ptr, !dbg !19
  ret ptr %ret.ptr93, !dbg !19

match.next85:                                     ; preds = %match.next70
  %ctor.ptr95 = call ptr @Expr.Call(), !dbg !19
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !19
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !19
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !19
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !19
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !19

match.arm94:                                      ; preds = %match.next85
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !19
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !19
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !19
  %self104 = load i64, ptr %self, align 8, !dbg !20
  %a.ptr105 = inttoptr i64 %self104 to ptr, !dbg !20
  %a.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !20
  %call107 = call i64 @Lowerer.lower_call(ptr %a.ptr105, ptr %a.ptr106), !dbg !20
  %ret.ptr108 = inttoptr i64 %call107 to ptr, !dbg !20
  ret ptr %ret.ptr108, !dbg !20

match.next100:                                    ; preds = %match.next85
  %ctor.ptr110 = call ptr @Expr.Field(), !dbg !20
  %ctag.ptr111 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr110, i32 0, i32 0, !dbg !20
  %ctag.i8112 = load i8, ptr %ctag.ptr111, align 1, !dbg !20
  %ctag113 = zext i8 %ctag.i8112 to i64, !dbg !20
  %match.cmp114 = icmp eq i64 %tag, %ctag113, !dbg !20
  br i1 %match.cmp114, label %match.arm109, label %match.next115, !dbg !20

match.arm109:                                     ; preds = %match.next100
  %subj.ptr2116 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr117 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2116, i32 0, i32 1, !dbg !20
  %payload118 = load i64, ptr %pay.ptr117, align 8, !dbg !20
  %self119 = load i64, ptr %self, align 8, !dbg !21
  %a.ptr120 = inttoptr i64 %self119 to ptr, !dbg !21
  %a.ptr121 = inttoptr i64 %payload118 to ptr, !dbg !21
  %call122 = call i64 @Lowerer.lower_field(ptr %a.ptr120, ptr %a.ptr121), !dbg !21
  %ret.ptr123 = inttoptr i64 %call122 to ptr, !dbg !21
  ret ptr %ret.ptr123, !dbg !21

match.next115:                                    ; preds = %match.next100
  %ctor.ptr125 = call ptr @Expr.Index(), !dbg !21
  %ctag.ptr126 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr125, i32 0, i32 0, !dbg !21
  %ctag.i8127 = load i8, ptr %ctag.ptr126, align 1, !dbg !21
  %ctag128 = zext i8 %ctag.i8127 to i64, !dbg !21
  %match.cmp129 = icmp eq i64 %tag, %ctag128, !dbg !21
  br i1 %match.cmp129, label %match.arm124, label %match.next130, !dbg !21

match.arm124:                                     ; preds = %match.next115
  %subj.ptr2131 = inttoptr i64 %v.i64 to ptr, !dbg !21
  %pay.ptr132 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2131, i32 0, i32 1, !dbg !21
  %payload133 = load i64, ptr %pay.ptr132, align 8, !dbg !21
  %self134 = load i64, ptr %self, align 8, !dbg !22
  %a.ptr135 = inttoptr i64 %self134 to ptr, !dbg !22
  %a.ptr136 = inttoptr i64 %payload133 to ptr, !dbg !22
  %call137 = call i64 @Lowerer.lower_index(ptr %a.ptr135, ptr %a.ptr136), !dbg !22
  %ret.ptr138 = inttoptr i64 %call137 to ptr, !dbg !22
  ret ptr %ret.ptr138, !dbg !22

match.next130:                                    ; preds = %match.next115
  %ctor.ptr140 = call ptr @Expr.Propagate(), !dbg !22
  %ctag.ptr141 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr140, i32 0, i32 0, !dbg !22
  %ctag.i8142 = load i8, ptr %ctag.ptr141, align 1, !dbg !22
  %ctag143 = zext i8 %ctag.i8142 to i64, !dbg !22
  %match.cmp144 = icmp eq i64 %tag, %ctag143, !dbg !22
  br i1 %match.cmp144, label %match.arm139, label %match.next145, !dbg !22

match.arm139:                                     ; preds = %match.next130
  %subj.ptr2146 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %pay.ptr147 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2146, i32 0, i32 1, !dbg !22
  %payload148 = load i64, ptr %pay.ptr147, align 8, !dbg !22
  %self149 = load i64, ptr %self, align 8, !dbg !23
  %a.ptr150 = inttoptr i64 %self149 to ptr, !dbg !23
  %a.ptr151 = inttoptr i64 %payload148 to ptr, !dbg !23
  %call152 = call i64 @Lowerer.lower_propagate(ptr %a.ptr150, ptr %a.ptr151), !dbg !23
  %ret.ptr153 = inttoptr i64 %call152 to ptr, !dbg !23
  ret ptr %ret.ptr153, !dbg !23

match.next145:                                    ; preds = %match.next130
  %ctor.ptr155 = call ptr @Expr.Fallback(), !dbg !23
  %ctag.ptr156 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr155, i32 0, i32 0, !dbg !23
  %ctag.i8157 = load i8, ptr %ctag.ptr156, align 1, !dbg !23
  %ctag158 = zext i8 %ctag.i8157 to i64, !dbg !23
  %match.cmp159 = icmp eq i64 %tag, %ctag158, !dbg !23
  br i1 %match.cmp159, label %match.arm154, label %match.next160, !dbg !23

match.arm154:                                     ; preds = %match.next145
  %subj.ptr2161 = inttoptr i64 %v.i64 to ptr, !dbg !23
  %pay.ptr162 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2161, i32 0, i32 1, !dbg !23
  %payload163 = load i64, ptr %pay.ptr162, align 8, !dbg !23
  %self164 = load i64, ptr %self, align 8, !dbg !24
  %a.ptr165 = inttoptr i64 %self164 to ptr, !dbg !24
  %a.ptr166 = inttoptr i64 %payload163 to ptr, !dbg !24
  %call167 = call i64 @Lowerer.lower_fallback(ptr %a.ptr165, ptr %a.ptr166), !dbg !24
  %ret.ptr168 = inttoptr i64 %call167 to ptr, !dbg !24
  ret ptr %ret.ptr168, !dbg !24

match.next160:                                    ; preds = %match.next145
  %ctor.ptr170 = call ptr @Expr.StructLiteral(), !dbg !24
  %ctag.ptr171 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr170, i32 0, i32 0, !dbg !24
  %ctag.i8172 = load i8, ptr %ctag.ptr171, align 1, !dbg !24
  %ctag173 = zext i8 %ctag.i8172 to i64, !dbg !24
  %match.cmp174 = icmp eq i64 %tag, %ctag173, !dbg !24
  br i1 %match.cmp174, label %match.arm169, label %match.next175, !dbg !24

match.arm169:                                     ; preds = %match.next160
  %subj.ptr2176 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %pay.ptr177 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2176, i32 0, i32 1, !dbg !24
  %payload178 = load i64, ptr %pay.ptr177, align 8, !dbg !24
  %self179 = load i64, ptr %self, align 8, !dbg !25
  %a.ptr180 = inttoptr i64 %self179 to ptr, !dbg !25
  %a.ptr181 = inttoptr i64 %payload178 to ptr, !dbg !25
  %call182 = call i64 @Lowerer.lower_struct_lit(ptr %a.ptr180, ptr %a.ptr181), !dbg !25
  %ret.ptr183 = inttoptr i64 %call182 to ptr, !dbg !25
  ret ptr %ret.ptr183, !dbg !25

match.next175:                                    ; preds = %match.next160
  %ctor.ptr185 = call ptr @Expr.ArrayLiteral(), !dbg !25
  %ctag.ptr186 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr185, i32 0, i32 0, !dbg !25
  %ctag.i8187 = load i8, ptr %ctag.ptr186, align 1, !dbg !25
  %ctag188 = zext i8 %ctag.i8187 to i64, !dbg !25
  %match.cmp189 = icmp eq i64 %tag, %ctag188, !dbg !25
  br i1 %match.cmp189, label %match.arm184, label %match.next190, !dbg !25

match.arm184:                                     ; preds = %match.next175
  %subj.ptr2191 = inttoptr i64 %v.i64 to ptr, !dbg !25
  %pay.ptr192 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2191, i32 0, i32 1, !dbg !25
  %payload193 = load i64, ptr %pay.ptr192, align 8, !dbg !25
  %self194 = load i64, ptr %self, align 8, !dbg !26
  %a.ptr195 = inttoptr i64 %self194 to ptr, !dbg !26
  %a.ptr196 = inttoptr i64 %payload193 to ptr, !dbg !26
  %call197 = call i64 @Lowerer.lower_array_lit(ptr %a.ptr195, ptr %a.ptr196), !dbg !26
  %ret.ptr198 = inttoptr i64 %call197 to ptr, !dbg !26
  ret ptr %ret.ptr198, !dbg !26

match.next190:                                    ; preds = %match.next175
  %ctor.ptr200 = call ptr @Expr.If(), !dbg !26
  %ctag.ptr201 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr200, i32 0, i32 0, !dbg !26
  %ctag.i8202 = load i8, ptr %ctag.ptr201, align 1, !dbg !26
  %ctag203 = zext i8 %ctag.i8202 to i64, !dbg !26
  %match.cmp204 = icmp eq i64 %tag, %ctag203, !dbg !26
  br i1 %match.cmp204, label %match.arm199, label %match.next205, !dbg !26

match.arm199:                                     ; preds = %match.next190
  %subj.ptr2206 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr207 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2206, i32 0, i32 1, !dbg !26
  %payload208 = load i64, ptr %pay.ptr207, align 8, !dbg !26
  %self209 = load i64, ptr %self, align 8, !dbg !27
  %a.ptr210 = inttoptr i64 %self209 to ptr, !dbg !27
  %a.ptr211 = inttoptr i64 %payload208 to ptr, !dbg !27
  %call212 = call i64 @Lowerer.lower_if(ptr %a.ptr210, ptr %a.ptr211), !dbg !27
  %ret.ptr213 = inttoptr i64 %call212 to ptr, !dbg !27
  ret ptr %ret.ptr213, !dbg !27

match.next205:                                    ; preds = %match.next190
  %ctor.ptr215 = call ptr @Expr.Match(), !dbg !27
  %ctag.ptr216 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr215, i32 0, i32 0, !dbg !27
  %ctag.i8217 = load i8, ptr %ctag.ptr216, align 1, !dbg !27
  %ctag218 = zext i8 %ctag.i8217 to i64, !dbg !27
  %match.cmp219 = icmp eq i64 %tag, %ctag218, !dbg !27
  br i1 %match.cmp219, label %match.arm214, label %match.next220, !dbg !27

match.arm214:                                     ; preds = %match.next205
  %subj.ptr2221 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr222 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2221, i32 0, i32 1, !dbg !27
  %payload223 = load i64, ptr %pay.ptr222, align 8, !dbg !27
  %self224 = load i64, ptr %self, align 8, !dbg !28
  %a.ptr225 = inttoptr i64 %self224 to ptr, !dbg !28
  %a.ptr226 = inttoptr i64 %payload223 to ptr, !dbg !28
  %call227 = call i64 @Lowerer.lower_match(ptr %a.ptr225, ptr %a.ptr226), !dbg !28
  %ret.ptr228 = inttoptr i64 %call227 to ptr, !dbg !28
  ret ptr %ret.ptr228, !dbg !28

match.next220:                                    ; preds = %match.next205
  %ctor.ptr230 = call ptr @Expr.Block(), !dbg !28
  %ctag.ptr231 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr230, i32 0, i32 0, !dbg !28
  %ctag.i8232 = load i8, ptr %ctag.ptr231, align 1, !dbg !28
  %ctag233 = zext i8 %ctag.i8232 to i64, !dbg !28
  %match.cmp234 = icmp eq i64 %tag, %ctag233, !dbg !28
  br i1 %match.cmp234, label %match.arm229, label %match.next235, !dbg !28

match.arm229:                                     ; preds = %match.next220
  %subj.ptr2236 = inttoptr i64 %v.i64 to ptr, !dbg !28
  %pay.ptr237 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2236, i32 0, i32 1, !dbg !28
  %payload238 = load i64, ptr %pay.ptr237, align 8, !dbg !28
  %self239 = load i64, ptr %self, align 8, !dbg !29
  %call240 = call i64 @Lowerer.lower_block(i64 %self239, i64 %payload238), !dbg !29
  %blk = alloca i64, align 8, !dbg !29
  store i64 %call240, ptr %blk, align 8, !dbg !29
    #dbg_declare(ptr %blk, !6, !DIExpression(), !30)
  %enum.ptr = call ptr @HirExpr.Block(i64 %call240), !dbg !31
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !31
  %ret.ptr241 = inttoptr i64 %enum.i64 to ptr, !dbg !31
  ret ptr %ret.ptr241, !dbg !31

match.next235:                                    ; preds = %match.next220
  %ctor.ptr243 = call ptr @Expr.Unsafe(), !dbg !31
  %ctag.ptr244 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr243, i32 0, i32 0, !dbg !31
  %ctag.i8245 = load i8, ptr %ctag.ptr244, align 1, !dbg !31
  %ctag246 = zext i8 %ctag.i8245 to i64, !dbg !31
  %match.cmp247 = icmp eq i64 %tag, %ctag246, !dbg !31
  br i1 %match.cmp247, label %match.arm242, label %match.next248, !dbg !31

match.arm242:                                     ; preds = %match.next235
  %subj.ptr2249 = inttoptr i64 %v.i64 to ptr, !dbg !31
  %pay.ptr250 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2249, i32 0, i32 1, !dbg !31
  %payload251 = load i64, ptr %pay.ptr250, align 8, !dbg !31
  %call252 = call i64 @UnsafeExpr.__field_get_body(i64 %payload251), !dbg !32
  %body = alloca i64, align 8, !dbg !32
  store i64 %call252, ptr %body, align 8, !dbg !32
    #dbg_declare(ptr %body, !8, !DIExpression(), !33)
  %self253 = load i64, ptr %self, align 8, !dbg !34
  %call254 = call i64 @Lowerer.lower_block(i64 %self253, i64 %call252), !dbg !34
  %blk255 = alloca i64, align 8, !dbg !34
  store i64 %call254, ptr %blk255, align 8, !dbg !34
    #dbg_declare(ptr %blk255, !9, !DIExpression(), !35)
  %enum.ptr256 = call ptr @HirExpr.Block(i64 %call254), !dbg !36
  %enum.i64257 = ptrtoint ptr %enum.ptr256 to i64, !dbg !36
  %ret.ptr258 = inttoptr i64 %enum.i64257 to ptr, !dbg !36
  ret ptr %ret.ptr258, !dbg !36

match.next248:                                    ; preds = %match.next235
  %ctor.ptr260 = call ptr @Expr.Range(), !dbg !36
  %ctag.ptr261 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr260, i32 0, i32 0, !dbg !36
  %ctag.i8262 = load i8, ptr %ctag.ptr261, align 1, !dbg !36
  %ctag263 = zext i8 %ctag.i8262 to i64, !dbg !36
  %match.cmp264 = icmp eq i64 %tag, %ctag263, !dbg !36
  br i1 %match.cmp264, label %match.arm259, label %match.next265, !dbg !36

match.arm259:                                     ; preds = %match.next248
  %subj.ptr2266 = inttoptr i64 %v.i64 to ptr, !dbg !36
  %pay.ptr267 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2266, i32 0, i32 1, !dbg !36
  %payload268 = load i64, ptr %pay.ptr267, align 8, !dbg !36
  %self269 = load i64, ptr %self, align 8, !dbg !37
  %a.ptr270 = inttoptr i64 %self269 to ptr, !dbg !37
  %a.ptr271 = inttoptr i64 %payload268 to ptr, !dbg !37
  %call272 = call i64 @Lowerer.lower_range(ptr %a.ptr270, ptr %a.ptr271), !dbg !37
  %ret.ptr273 = inttoptr i64 %call272 to ptr, !dbg !37
  ret ptr %ret.ptr273, !dbg !37

match.next265:                                    ; preds = %match.next248
  %ctor.ptr275 = call ptr @Expr.Closure(), !dbg !37
  %ctag.ptr276 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr275, i32 0, i32 0, !dbg !37
  %ctag.i8277 = load i8, ptr %ctag.ptr276, align 1, !dbg !37
  %ctag278 = zext i8 %ctag.i8277 to i64, !dbg !37
  %match.cmp279 = icmp eq i64 %tag, %ctag278, !dbg !37
  br i1 %match.cmp279, label %match.arm274, label %match.next280, !dbg !37

match.arm274:                                     ; preds = %match.next265
  %subj.ptr2281 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr282 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2281, i32 0, i32 1, !dbg !37
  %payload283 = load i64, ptr %pay.ptr282, align 8, !dbg !37
  %self284 = load i64, ptr %self, align 8, !dbg !38
  %a.ptr285 = inttoptr i64 %self284 to ptr, !dbg !38
  %a.ptr286 = inttoptr i64 %payload283 to ptr, !dbg !38
  %call287 = call i64 @Lowerer.lower_closure(ptr %a.ptr285, ptr %a.ptr286), !dbg !38
  %ret.ptr288 = inttoptr i64 %call287 to ptr, !dbg !38
  ret ptr %ret.ptr288, !dbg !38

match.next280:                                    ; preds = %match.next265
  %ctor.ptr290 = call ptr @Expr.Slice(), !dbg !38
  %ctag.ptr291 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr290, i32 0, i32 0, !dbg !38
  %ctag.i8292 = load i8, ptr %ctag.ptr291, align 1, !dbg !38
  %ctag293 = zext i8 %ctag.i8292 to i64, !dbg !38
  %match.cmp294 = icmp eq i64 %tag, %ctag293, !dbg !38
  br i1 %match.cmp294, label %match.arm289, label %match.next295, !dbg !38

match.arm289:                                     ; preds = %match.next280
  %subj.ptr2296 = inttoptr i64 %v.i64 to ptr, !dbg !38
  %pay.ptr297 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2296, i32 0, i32 1, !dbg !38
  %payload298 = load i64, ptr %pay.ptr297, align 8, !dbg !38
  %self299 = load i64, ptr %self, align 8, !dbg !38
  %xm.ptr = inttoptr i64 %payload298 to ptr, !dbg !38
  %fget = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr), !dbg !38
  %call300 = call i64 @Lowerer.error(i64 %self299, i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !38
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !39
  %xm.ptr301 = inttoptr i64 %payload298 to ptr, !dbg !39
  %fget302 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr301), !dbg !39
  %call303 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64, i64 %fget302), !dbg !39
  %ret.ptr304 = inttoptr i64 %call303 to ptr, !dbg !39
  ret ptr %ret.ptr304, !dbg !39

match.next295:                                    ; preds = %match.next280
  %ctor.ptr306 = call ptr @Expr.Spread(), !dbg !39
  %ctag.ptr307 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr306, i32 0, i32 0, !dbg !39
  %ctag.i8308 = load i8, ptr %ctag.ptr307, align 1, !dbg !39
  %ctag309 = zext i8 %ctag.i8308 to i64, !dbg !39
  %match.cmp310 = icmp eq i64 %tag, %ctag309, !dbg !39
  br i1 %match.cmp310, label %match.arm305, label %match.next311, !dbg !39

match.arm305:                                     ; preds = %match.next295
  %subj.ptr2312 = inttoptr i64 %v.i64 to ptr, !dbg !39
  %pay.ptr313 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2312, i32 0, i32 1, !dbg !39
  %payload314 = load i64, ptr %pay.ptr313, align 8, !dbg !39
  %call315 = call i64 @SpreadExpr.__field_get_pos(i64 %payload314), !dbg !40
  %x_pos = alloca i64, align 8, !dbg !40
  store i64 %call315, ptr %x_pos, align 8, !dbg !40
    #dbg_declare(ptr %x_pos, !10, !DIExpression(), !41)
  %self316 = load i64, ptr %self, align 8, !dbg !40
  %call317 = call i64 @Lowerer.error(i64 %self316, i64 %call315, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !40
  %TYPE_I64318 = load i64, ptr @TYPE_I64, align 8, !dbg !42
  %call319 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64318, i64 %call315), !dbg !42
  %ret.ptr320 = inttoptr i64 %call319 to ptr, !dbg !42
  ret ptr %ret.ptr320, !dbg !42

match.next311:                                    ; preds = %match.next295
  %ctor.ptr322 = call ptr @Expr.BitSlice(), !dbg !42
  %ctag.ptr323 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr322, i32 0, i32 0, !dbg !42
  %ctag.i8324 = load i8, ptr %ctag.ptr323, align 1, !dbg !42
  %ctag325 = zext i8 %ctag.i8324 to i64, !dbg !42
  %match.cmp326 = icmp eq i64 %tag, %ctag325, !dbg !42
  br i1 %match.cmp326, label %match.arm321, label %match.next327, !dbg !42

match.arm321:                                     ; preds = %match.next311
  %subj.ptr2328 = inttoptr i64 %v.i64 to ptr, !dbg !42
  %pay.ptr329 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2328, i32 0, i32 1, !dbg !42
  %payload330 = load i64, ptr %pay.ptr329, align 8, !dbg !42
  %self331 = load i64, ptr %self, align 8, !dbg !42
  %xm.ptr332 = inttoptr i64 %payload330 to ptr, !dbg !42
  %fget333 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr332), !dbg !42
  %a.ptr334 = inttoptr i64 %self331 to ptr, !dbg !42
  %a.ptr335 = inttoptr i64 %fget333 to ptr, !dbg !42
  %call336 = call ptr @Lowerer.lower_expr(ptr %a.ptr334, ptr %a.ptr335), !dbg !42
  %r.nat = ptrtoint ptr %call336 to i64, !dbg !42
  %self337 = load i64, ptr %self, align 8, !dbg !42
  %xm.ptr338 = inttoptr i64 %payload330 to ptr, !dbg !42
  %fget339 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr338), !dbg !42
  %a.ptr340 = inttoptr i64 %self337 to ptr, !dbg !42
  %a.ptr341 = inttoptr i64 %fget339 to ptr, !dbg !42
  %call342 = call ptr @Lowerer.lower_expr(ptr %a.ptr340, ptr %a.ptr341), !dbg !42
  %r.nat343 = ptrtoint ptr %call342 to i64, !dbg !42
  %self344 = load i64, ptr %self, align 8, !dbg !42
  %xm.ptr345 = inttoptr i64 %payload330 to ptr, !dbg !42
  %fget346 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr345), !dbg !42
  %a.ptr347 = inttoptr i64 %self344 to ptr, !dbg !42
  %a.ptr348 = inttoptr i64 %fget346 to ptr, !dbg !42
  %call349 = call ptr @Lowerer.lower_expr(ptr %a.ptr347, ptr %a.ptr348), !dbg !42
  %r.nat350 = ptrtoint ptr %call349 to i64, !dbg !42
  %TYPE_I64351 = load i64, ptr @TYPE_I64, align 8, !dbg !43
  %xm.ptr352 = inttoptr i64 %payload330 to ptr, !dbg !43
  %fget353 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr352), !dbg !43
  %call354 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64351, i64 %fget353), !dbg !43
  %ret.ptr355 = inttoptr i64 %call354 to ptr, !dbg !43
  ret ptr %ret.ptr355, !dbg !43

match.next327:                                    ; preds = %match.next311
  %ctor.ptr357 = call ptr @Expr.Await(), !dbg !43
  %ctag.ptr358 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr357, i32 0, i32 0, !dbg !43
  %ctag.i8359 = load i8, ptr %ctag.ptr358, align 1, !dbg !43
  %ctag360 = zext i8 %ctag.i8359 to i64, !dbg !43
  %match.cmp361 = icmp eq i64 %tag, %ctag360, !dbg !43
  br i1 %match.cmp361, label %match.arm356, label %match.end, !dbg !43

match.arm356:                                     ; preds = %match.next327
  %subj.ptr2362 = inttoptr i64 %v.i64 to ptr, !dbg !43
  %pay.ptr363 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2362, i32 0, i32 1, !dbg !43
  %payload364 = load i64, ptr %pay.ptr363, align 8, !dbg !43
  %call365 = call i64 @AwaitExpr.__field_get_inner(i64 %payload364), !dbg !44
  %inner = alloca i64, align 8, !dbg !44
  store i64 %call365, ptr %inner, align 8, !dbg !44
    #dbg_declare(ptr %inner, !11, !DIExpression(), !45)
  %self366 = load i64, ptr %self, align 8, !dbg !12
  %a.ptr367 = inttoptr i64 %self366 to ptr, !dbg !12
  %a.ptr368 = inttoptr i64 %call365 to ptr, !dbg !12
  %call369 = call ptr @Lowerer.lower_expr(ptr %a.ptr367, ptr %a.ptr368), !dbg !12
  %r.nat370 = ptrtoint ptr %call369 to i64, !dbg !12
  %ret.ptr371 = inttoptr i64 %r.nat370 to ptr, !dbg !12
  ret ptr %ret.ptr371, !dbg !12
}

declare ptr @Expr.Ident(i64)

define i64 @Lowerer.lower_ident(ptr %0, ptr %1) !dbg !46 {
entry:
  %self = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %self, align 8, !dbg !12
  %e = alloca ptr, align 8, !dbg !12
  store ptr %1, ptr %e, align 8, !dbg !12
  %id = alloca i64, align 8, !dbg !49
  %self1 = load i64, ptr %self, align 8, !dbg !49
  %e2 = load i64, ptr %e, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !49
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !49
  %call = call i64 @Lowerer.resolve_name(i64 %self1, i64 %fget), !dbg !49
  store i64 %call, ptr %id, align 8, !dbg !49
    #dbg_declare(ptr %id, !48, !DIExpression(), !50)
  %id3 = load i64, ptr %id, align 8, !dbg !49
  %eq = icmp eq i64 %id3, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !51
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !51
  store i64 %call5, ptr %id, align 8, !dbg !51
  br label %merge, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %e6 = load i64, ptr %e, align 8, !dbg !52
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !52
  %fget8 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr7), !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 %fget8, ptr %field, align 8, !dbg !52
  %id9 = load i64, ptr %id, align 8, !dbg !52
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 %id9, ptr %field10, align 8, !dbg !52
  %e11 = load i64, ptr %e, align 8, !dbg !52
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !52
  %fget13 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr12), !dbg !52
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 %fget13, ptr %field14, align 8, !dbg !52
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !52
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  %enum.ptr = call ptr @HirExpr.Ident(i64 %struct.i64), !dbg !52
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !52
  ret i64 %enum.i64, !dbg !52
}

declare ptr @Expr.IntLit(i64)

define i64 @Lowerer.lower_int_lit(ptr %0, ptr %1) !dbg !53 {
entry:
  %self = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %self, align 8, !dbg !52
  %e = alloca ptr, align 8, !dbg !52
  store ptr %1, ptr %e, align 8, !dbg !52
  %e1 = load i64, ptr %e, align 8, !dbg !56
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !56
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !56
  %call = call i64 @parse_int_literal(i64 %fget), !dbg !56
  %val = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %val, align 8, !dbg !56
    #dbg_declare(ptr %val, !55, !DIExpression(), !57)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !58
  %e2 = load i64, ptr %e, align 8, !dbg !58
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !58
  %fget4 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !58
  %call5 = call i64 @hir_int_lit(i64 %call, i64 %TYPE_I64, i64 %fget4), !dbg !58
  ret i64 %call5, !dbg !58
}

declare ptr @Expr.FloatLit(i64)

define i64 @Lowerer.lower_float_lit(ptr %0, ptr %1) !dbg !59 {
entry:
  %self = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %self, align 8, !dbg !58
  %e = alloca ptr, align 8, !dbg !58
  store ptr %1, ptr %e, align 8, !dbg !58
  %e1 = load i64, ptr %e, align 8, !dbg !62
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !62
  %fget = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr), !dbg !62
  %call = call i64 @parse_float_literal(i64 %fget), !dbg !62
  %val = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %val, align 8, !dbg !62
    #dbg_declare(ptr %val, !61, !DIExpression(), !63)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !64
  %e2 = load i64, ptr %e, align 8, !dbg !64
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !64
  %fget4 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !64
  %call5 = call i64 @hir_float_lit(i64 %call, i64 %TYPE_F64, i64 %fget4), !dbg !64
  ret i64 %call5, !dbg !64
}

declare ptr @Expr.StringLit(i64)

define i64 @Lowerer.lower_string_lit(ptr %0, ptr %1) !dbg !65 {
entry:
  %self = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %self, align 8, !dbg !64
  %e = alloca ptr, align 8, !dbg !64
  store ptr %1, ptr %e, align 8, !dbg !64
  %e1 = load i64, ptr %e, align 8, !dbg !66
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !66
  %fget = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr), !dbg !66
  %e2 = load i64, ptr %e, align 8, !dbg !66
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !66
  %fget4 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !66
  %call = call i64 @hir_string_lit(i64 %fget, i64 %fget4), !dbg !66
  ret i64 %call, !dbg !66
}

declare ptr @Expr.BoolLit(i64)

define i64 @Lowerer.lower_bool_lit(ptr %0, ptr %1) !dbg !67 {
entry:
  %self = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %self, align 8, !dbg !66
  %e = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %e, align 8, !dbg !66
  %e1 = load i64, ptr %e, align 8, !dbg !68
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !68
  %fget = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr), !dbg !68
  %e2 = load i64, ptr %e, align 8, !dbg !68
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !68
  %fget4 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !68
  %call = call i64 @hir_bool_lit(i64 %fget, i64 %fget4), !dbg !68
  ret i64 %call, !dbg !68
}

declare ptr @Expr.Binary(i64)

define i64 @Lowerer.lower_binary(ptr %0, ptr %1) !dbg !69 {
entry:
  %self = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %self, align 8, !dbg !68
  %e = alloca ptr, align 8, !dbg !68
  store ptr %1, ptr %e, align 8, !dbg !68
  %self1 = load i64, ptr %self, align 8, !dbg !74
  %e2 = load i64, ptr %e, align 8, !dbg !74
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !74
  %fget = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr), !dbg !74
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !74
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !74
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !74
  %r.nat = ptrtoint ptr %call to i64, !dbg !74
  %left = alloca i64, align 8, !dbg !74
  store i64 %r.nat, ptr %left, align 8, !dbg !74
    #dbg_declare(ptr %left, !71, !DIExpression(), !75)
  %self4 = load i64, ptr %self, align 8, !dbg !76
  %e5 = load i64, ptr %e, align 8, !dbg !76
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !76
  %fget7 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr6), !dbg !76
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !76
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !76
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !76
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !76
  %right = alloca i64, align 8, !dbg !76
  store i64 %r.nat11, ptr %right, align 8, !dbg !76
    #dbg_declare(ptr %right, !72, !DIExpression(), !77)
  %call12 = call i64 @hir_expr_type(i64 %r.nat), !dbg !78
  %typ = alloca i64, align 8, !dbg !78
  store i64 %call12, ptr %typ, align 8, !dbg !78
    #dbg_declare(ptr %typ, !73, !DIExpression(), !79)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !80
  store i64 %r.nat, ptr %field, align 8, !dbg !80
  %e13 = load i64, ptr %e, align 8, !dbg !80
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !80
  %fget15 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr14), !dbg !80
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !80
  store i64 %fget15, ptr %field16, align 8, !dbg !80
  %e17 = load i64, ptr %e, align 8, !dbg !80
  %xm.ptr18 = inttoptr i64 %e17 to ptr, !dbg !80
  %fget19 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr18), !dbg !80
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !80
  store i64 %fget19, ptr %field20, align 8, !dbg !80
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !80
  store i64 %r.nat11, ptr %field21, align 8, !dbg !80
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !80
  store i64 %call12, ptr %field22, align 8, !dbg !80
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !80
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !80
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !80
  ret i64 %enum.i64, !dbg !80
}

declare ptr @Expr.Unary(i64)

define i64 @Lowerer.lower_unary(ptr %0, ptr %1) !dbg !81 {
entry:
  %self = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %self, align 8, !dbg !80
  %e = alloca ptr, align 8, !dbg !80
  store ptr %1, ptr %e, align 8, !dbg !80
  %self1 = load i64, ptr %self, align 8, !dbg !85
  %e2 = load i64, ptr %e, align 8, !dbg !85
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !85
  %fget = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr), !dbg !85
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !85
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !85
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !85
  %r.nat = ptrtoint ptr %call to i64, !dbg !85
  %operand = alloca i64, align 8, !dbg !85
  store i64 %r.nat, ptr %operand, align 8, !dbg !85
    #dbg_declare(ptr %operand, !83, !DIExpression(), !86)
  %call4 = call i64 @hir_expr_type(i64 %r.nat), !dbg !87
  %typ = alloca i64, align 8, !dbg !87
  store i64 %call4, ptr %typ, align 8, !dbg !87
    #dbg_declare(ptr %typ, !84, !DIExpression(), !88)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !89
  %e5 = load i64, ptr %e, align 8, !dbg !89
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !89
  %fget7 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr6), !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !89
  store i64 %fget7, ptr %field, align 8, !dbg !89
  %e8 = load i64, ptr %e, align 8, !dbg !89
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !89
  %fget10 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr9), !dbg !89
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !89
  store i64 %fget10, ptr %field11, align 8, !dbg !89
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !89
  store i64 %r.nat, ptr %field12, align 8, !dbg !89
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !89
  store i64 %call4, ptr %field13, align 8, !dbg !89
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !89
  %enum.ptr = call ptr @HirExpr.Unary(i64 %struct.i64), !dbg !89
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !89
  ret i64 %enum.i64, !dbg !89
}

declare ptr @Expr.Call(i64)

define i64 @Lowerer.lower_call(ptr %0, ptr %1) !dbg !90 {
entry:
  %self = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %self, align 8, !dbg !89
  %e = alloca ptr, align 8, !dbg !89
  store ptr %1, ptr %e, align 8, !dbg !89
  %self1 = load i64, ptr %self, align 8, !dbg !94
  %e2 = load i64, ptr %e, align 8, !dbg !94
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !94
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !94
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !94
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !94
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !94
  %r.nat = ptrtoint ptr %call to i64, !dbg !94
  %func = alloca i64, align 8, !dbg !94
  store i64 %r.nat, ptr %func, align 8, !dbg !94
    #dbg_declare(ptr %func, !92, !DIExpression(), !95)
  %args = alloca i64, align 8, !dbg !96
  %call4 = call i64 @List.new(), !dbg !96
  store i64 %call4, ptr %args, align 8, !dbg !96
    #dbg_declare(ptr %args, !93, !DIExpression(), !97)
  %e5 = load i64, ptr %e, align 8, !dbg !98
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !98
  %fget7 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr6), !dbg !98
  %len = call i64 @List.len(i64 %fget7), !dbg !98
  %__iter_i = alloca i64, align 8, !dbg !98
  %a = alloca i64, align 8, !dbg !98
  store i64 0, ptr %__iter_i, align 8, !dbg !98
  br label %iter.cond, !dbg !98

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !98
  %cmp = icmp slt i64 %i, %len, !dbg !98
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !98

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !98
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !98
  store i64 %elem, ptr %a, align 8, !dbg !98
  %args8 = load i64, ptr %args, align 8, !dbg !98
  %self9 = load i64, ptr %self, align 8, !dbg !98
  %a10 = load i64, ptr %a, align 8, !dbg !98
  %a.ptr11 = inttoptr i64 %self9 to ptr, !dbg !98
  %a.ptr12 = inttoptr i64 %a10 to ptr, !dbg !98
  %call13 = call ptr @Lowerer.lower_expr(ptr %a.ptr11, ptr %a.ptr12), !dbg !98
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !98
  %call15 = call i64 @List.push(i64 %args8, i64 %r.nat14), !dbg !98
  br label %iter.inc, !dbg !98

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !98
  %i.next = add i64 %i.inc, 1, !dbg !98
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !98
  br label %iter.cond, !dbg !98

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !99
  store i64 %r.nat, ptr %field, align 8, !dbg !99
  %e16 = load i64, ptr %e, align 8, !dbg !99
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !99
  %fget18 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr17), !dbg !99
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !99
  store i64 %fget18, ptr %field19, align 8, !dbg !99
  %args20 = load i64, ptr %args, align 8, !dbg !99
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !99
  store i64 %args20, ptr %field21, align 8, !dbg !99
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !99
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !99
  store i64 %TYPE_VOID, ptr %field22, align 8, !dbg !99
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !99
  %enum.ptr = call ptr @HirExpr.Call(i64 %struct.i64), !dbg !99
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !99
  ret i64 %enum.i64, !dbg !99
}

declare ptr @Expr.Field(i64)

define i64 @Lowerer.lower_field(ptr %0, ptr %1) !dbg !100 {
entry:
  %self = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %self, align 8, !dbg !99
  %e = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %e, align 8, !dbg !99
  %self1 = load i64, ptr %self, align 8, !dbg !103
  %e2 = load i64, ptr %e, align 8, !dbg !103
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !103
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !103
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !103
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !103
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !103
  %r.nat = ptrtoint ptr %call to i64, !dbg !103
  %obj = alloca i64, align 8, !dbg !103
  store i64 %r.nat, ptr %obj, align 8, !dbg !103
    #dbg_declare(ptr %obj, !102, !DIExpression(), !104)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !105
  store i64 %r.nat, ptr %field, align 8, !dbg !105
  %e4 = load i64, ptr %e, align 8, !dbg !105
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !105
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !105
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !105
  store i64 %fget6, ptr %field7, align 8, !dbg !105
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !105
  store i64 0, ptr %field8, align 8, !dbg !105
  %e9 = load i64, ptr %e, align 8, !dbg !105
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !105
  %fget11 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr10), !dbg !105
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !105
  store i64 %fget11, ptr %field12, align 8, !dbg !105
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !105
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !105
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !105
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !105
  %enum.ptr = call ptr @HirExpr.FieldAccess(i64 %struct.i64), !dbg !105
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !105
  ret i64 %enum.i64, !dbg !105
}

declare ptr @Expr.Index(i64)

define i64 @Lowerer.lower_index(ptr %0, ptr %1) !dbg !106 {
entry:
  %self = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %self, align 8, !dbg !105
  %e = alloca ptr, align 8, !dbg !105
  store ptr %1, ptr %e, align 8, !dbg !105
  %self1 = load i64, ptr %self, align 8, !dbg !110
  %e2 = load i64, ptr %e, align 8, !dbg !110
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !110
  %fget = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr), !dbg !110
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !110
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !110
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !110
  %r.nat = ptrtoint ptr %call to i64, !dbg !110
  %obj = alloca i64, align 8, !dbg !110
  store i64 %r.nat, ptr %obj, align 8, !dbg !110
    #dbg_declare(ptr %obj, !108, !DIExpression(), !111)
  %self4 = load i64, ptr %self, align 8, !dbg !112
  %e5 = load i64, ptr %e, align 8, !dbg !112
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !112
  %fget7 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr6), !dbg !112
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !112
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !112
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !112
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !112
  %idx = alloca i64, align 8, !dbg !112
  store i64 %r.nat11, ptr %idx, align 8, !dbg !112
    #dbg_declare(ptr %idx, !109, !DIExpression(), !113)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !114
  store i64 %r.nat, ptr %field, align 8, !dbg !114
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !114
  store i64 %r.nat11, ptr %field12, align 8, !dbg !114
  %e13 = load i64, ptr %e, align 8, !dbg !114
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !114
  %fget15 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr14), !dbg !114
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !114
  store i64 %fget15, ptr %field16, align 8, !dbg !114
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !114
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !114
  store i64 %TYPE_VOID, ptr %field17, align 8, !dbg !114
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !114
  %enum.ptr = call ptr @HirExpr.Index(i64 %struct.i64), !dbg !114
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !114
  ret i64 %enum.i64, !dbg !114
}

declare ptr @Expr.Propagate(i64)

define i64 @Lowerer.lower_propagate(ptr %0, ptr %1) !dbg !115 {
entry:
  %self = alloca ptr, align 8, !dbg !131
  store ptr %0, ptr %self, align 8, !dbg !131
  %e = alloca ptr, align 8, !dbg !131
  store ptr %1, ptr %e, align 8, !dbg !131
  %self1 = load i64, ptr %self, align 8, !dbg !140
  %e2 = load i64, ptr %e, align 8, !dbg !140
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !140
  %fget = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr), !dbg !140
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !140
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !140
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !140
  %r.nat = ptrtoint ptr %call to i64, !dbg !140
  %inner = alloca i64, align 8, !dbg !140
  store i64 %r.nat, ptr %inner, align 8, !dbg !140
    #dbg_declare(ptr %inner, !117, !DIExpression(), !141)
  %self4 = load i64, ptr %self, align 8, !dbg !142
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !142
  %ok_id = alloca i64, align 8, !dbg !142
  store i64 %call5, ptr %ok_id, align 8, !dbg !142
    #dbg_declare(ptr %ok_id, !118, !DIExpression(), !143)
  %self6 = load i64, ptr %self, align 8, !dbg !144
  %call7 = call i64 @Lowerer.next_binding_id(i64 %self6), !dbg !144
  %err_id = alloca i64, align 8, !dbg !144
  store i64 %call7, ptr %err_id, align 8, !dbg !144
    #dbg_declare(ptr %err_id, !119, !DIExpression(), !145)
  %ok_inner = alloca i64, align 8, !dbg !146
  %call8 = call i64 @List.new(), !dbg !146
  store i64 %call8, ptr %ok_inner, align 8, !dbg !146
    #dbg_declare(ptr %ok_inner, !120, !DIExpression(), !147)
  %ok_inner9 = load i64, ptr %ok_inner, align 8, !dbg !146
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !146
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !146
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !146
  store i64 %call5, ptr %field10, align 8, !dbg !146
  %e11 = load i64, ptr %e, align 8, !dbg !146
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !146
  %fget13 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr12), !dbg !146
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !146
  store i64 %fget13, ptr %field14, align 8, !dbg !146
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !146
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !146
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !146
  %call15 = call i64 @List.push(i64 %ok_inner9, i64 %enum.i64), !dbg !146
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !148
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !148
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !148
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !148
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !148
  %e19 = load i64, ptr %e, align 8, !dbg !148
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !148
  %fget21 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr20), !dbg !148
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !148
  store i64 %fget21, ptr %field22, align 8, !dbg !148
  %ok_inner23 = load i64, ptr %ok_inner, align 8, !dbg !148
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !148
  store i64 %ok_inner23, ptr %field24, align 8, !dbg !148
  %struct.i6425 = ptrtoint ptr %struct16 to i64, !dbg !148
  %enum.ptr26 = call ptr @HirPattern.Variant(i64 %struct.i6425), !dbg !148
  %enum.i6427 = ptrtoint ptr %enum.ptr26 to i64, !dbg !148
  %ok_pat = alloca i64, align 8, !dbg !148
  store i64 %enum.i6427, ptr %ok_pat, align 8, !dbg !148
    #dbg_declare(ptr %ok_pat, !121, !DIExpression(), !149)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !150
  %e28 = load i64, ptr %e, align 8, !dbg !150
  %xm.ptr29 = inttoptr i64 %e28 to ptr, !dbg !150
  %fget30 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr29), !dbg !150
  %call31 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_VOID, i64 %fget30), !dbg !150
  %ok_body = alloca i64, align 8, !dbg !150
  store i64 %call31, ptr %ok_body, align 8, !dbg !150
    #dbg_declare(ptr %ok_body, !122, !DIExpression(), !151)
  %err_inner = alloca i64, align 8, !dbg !152
  %call32 = call i64 @List.new(), !dbg !152
  store i64 %call32, ptr %err_inner, align 8, !dbg !152
    #dbg_declare(ptr %err_inner, !123, !DIExpression(), !153)
  %err_inner33 = load i64, ptr %err_inner, align 8, !dbg !152
  %struct34 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 0, !dbg !152
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field35, align 8, !dbg !152
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 1, !dbg !152
  store i64 %call7, ptr %field36, align 8, !dbg !152
  %e37 = load i64, ptr %e, align 8, !dbg !152
  %xm.ptr38 = inttoptr i64 %e37 to ptr, !dbg !152
  %fget39 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr38), !dbg !152
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 2, !dbg !152
  store i64 %fget39, ptr %field40, align 8, !dbg !152
  %struct.i6441 = ptrtoint ptr %struct34 to i64, !dbg !152
  %enum.ptr42 = call ptr @HirPattern.Ident(i64 %struct.i6441), !dbg !152
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !152
  %call44 = call i64 @List.push(i64 %err_inner33, i64 %enum.i6443), !dbg !152
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field46, align 8, !dbg !154
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field47, align 8, !dbg !154
  %e48 = load i64, ptr %e, align 8, !dbg !154
  %xm.ptr49 = inttoptr i64 %e48 to ptr, !dbg !154
  %fget50 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr49), !dbg !154
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !154
  store i64 %fget50, ptr %field51, align 8, !dbg !154
  %err_inner52 = load i64, ptr %err_inner, align 8, !dbg !154
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 3, !dbg !154
  store i64 %err_inner52, ptr %field53, align 8, !dbg !154
  %struct.i6454 = ptrtoint ptr %struct45 to i64, !dbg !154
  %enum.ptr55 = call ptr @HirPattern.Variant(i64 %struct.i6454), !dbg !154
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !154
  %err_pat = alloca i64, align 8, !dbg !154
  store i64 %enum.i6456, ptr %err_pat, align 8, !dbg !154
    #dbg_declare(ptr %err_pat, !124, !DIExpression(), !155)
  %TYPE_VOID57 = load i64, ptr @TYPE_VOID, align 8, !dbg !156
  %e58 = load i64, ptr %e, align 8, !dbg !156
  %xm.ptr59 = inttoptr i64 %e58 to ptr, !dbg !156
  %fget60 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr59), !dbg !156
  %call61 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call7, i64 %TYPE_VOID57, i64 %fget60), !dbg !156
  %err_ref = alloca i64, align 8, !dbg !156
  store i64 %call61, ptr %err_ref, align 8, !dbg !156
    #dbg_declare(ptr %err_ref, !125, !DIExpression(), !157)
  %err_args = alloca i64, align 8, !dbg !158
  %call62 = call i64 @List.new(), !dbg !158
  store i64 %call62, ptr %err_args, align 8, !dbg !158
    #dbg_declare(ptr %err_args, !126, !DIExpression(), !159)
  %err_args63 = load i64, ptr %err_args, align 8, !dbg !158
  %call64 = call i64 @List.push(i64 %err_args63, i64 %call61), !dbg !158
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !160
  %TYPE_VOID66 = load i64, ptr @TYPE_VOID, align 8, !dbg !160
  %e67 = load i64, ptr %e, align 8, !dbg !160
  %xm.ptr68 = inttoptr i64 %e67 to ptr, !dbg !160
  %fget69 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr68), !dbg !160
  %call70 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 0, i64 %TYPE_VOID66, i64 %fget69), !dbg !160
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !160
  store i64 %call70, ptr %field71, align 8, !dbg !160
  %e72 = load i64, ptr %e, align 8, !dbg !160
  %xm.ptr73 = inttoptr i64 %e72 to ptr, !dbg !160
  %fget74 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr73), !dbg !160
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !160
  store i64 %fget74, ptr %field75, align 8, !dbg !160
  %err_args76 = load i64, ptr %err_args, align 8, !dbg !160
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !160
  store i64 %err_args76, ptr %field77, align 8, !dbg !160
  %TYPE_VOID78 = load i64, ptr @TYPE_VOID, align 8, !dbg !160
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !160
  store i64 %TYPE_VOID78, ptr %field79, align 8, !dbg !160
  %struct.i6480 = ptrtoint ptr %struct65 to i64, !dbg !160
  %enum.ptr81 = call ptr @HirExpr.Call(i64 %struct.i6480), !dbg !160
  %enum.i6482 = ptrtoint ptr %enum.ptr81 to i64, !dbg !160
  %err_wrap = alloca i64, align 8, !dbg !160
  store i64 %enum.i6482, ptr %err_wrap, align 8, !dbg !160
    #dbg_declare(ptr %err_wrap, !127, !DIExpression(), !161)
  %err_stmts = alloca i64, align 8, !dbg !162
  %call83 = call i64 @List.new(), !dbg !162
  store i64 %call83, ptr %err_stmts, align 8, !dbg !162
    #dbg_declare(ptr %err_stmts, !128, !DIExpression(), !163)
  %err_stmts84 = load i64, ptr %err_stmts, align 8, !dbg !162
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !162
  %e86 = load i64, ptr %e, align 8, !dbg !162
  %xm.ptr87 = inttoptr i64 %e86 to ptr, !dbg !162
  %fget88 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr87), !dbg !162
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !162
  store i64 %fget88, ptr %field89, align 8, !dbg !162
  %tag = call i64 @Option.Some(), !dbg !162
  %shl = shl i64 %enum.i6482, 8, !dbg !162
  %enum = or i64 %shl, %tag, !dbg !162
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !162
  store i64 %enum, ptr %field90, align 8, !dbg !162
  %struct.i6491 = ptrtoint ptr %struct85 to i64, !dbg !162
  %enum.ptr92 = call ptr @HirStmt.Return(i64 %struct.i6491), !dbg !162
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !162
  %call94 = call i64 @List.push(i64 %err_stmts84, i64 %enum.i6493), !dbg !162
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !164
  %e96 = load i64, ptr %e, align 8, !dbg !164
  %xm.ptr97 = inttoptr i64 %e96 to ptr, !dbg !164
  %fget98 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr97), !dbg !164
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !164
  store i64 %fget98, ptr %field99, align 8, !dbg !164
  %err_stmts100 = load i64, ptr %err_stmts, align 8, !dbg !164
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !164
  store i64 %err_stmts100, ptr %field101, align 8, !dbg !164
  %etag = call i64 @Option.None(), !dbg !164
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !164
  store i64 %etag, ptr %field102, align 8, !dbg !164
  %TYPE_VOID103 = load i64, ptr @TYPE_VOID, align 8, !dbg !164
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 3, !dbg !164
  store i64 %TYPE_VOID103, ptr %field104, align 8, !dbg !164
  %struct.i64105 = ptrtoint ptr %struct95 to i64, !dbg !164
  %enum.ptr106 = call ptr @HirExpr.Block(i64 %struct.i64105), !dbg !164
  %enum.i64107 = ptrtoint ptr %enum.ptr106 to i64, !dbg !164
  %err_body = alloca i64, align 8, !dbg !164
  store i64 %enum.i64107, ptr %err_body, align 8, !dbg !164
    #dbg_declare(ptr %err_body, !129, !DIExpression(), !165)
  %arms = alloca i64, align 8, !dbg !166
  %call108 = call i64 @List.new(), !dbg !166
  store i64 %call108, ptr %arms, align 8, !dbg !166
    #dbg_declare(ptr %arms, !130, !DIExpression(), !167)
  %arms109 = load i64, ptr %arms, align 8, !dbg !166
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !166
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !166
  store i64 %enum.i6427, ptr %field111, align 8, !dbg !166
  %e112 = load i64, ptr %e, align 8, !dbg !166
  %xm.ptr113 = inttoptr i64 %e112 to ptr, !dbg !166
  %fget114 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr113), !dbg !166
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !166
  store i64 %fget114, ptr %field115, align 8, !dbg !166
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !166
  store i64 %call31, ptr %field116, align 8, !dbg !166
  %struct.i64117 = ptrtoint ptr %struct110 to i64, !dbg !166
  %call118 = call i64 @List.push(i64 %arms109, i64 %struct.i64117), !dbg !166
  %arms119 = load i64, ptr %arms, align 8, !dbg !166
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !166
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !166
  store i64 %enum.i6456, ptr %field121, align 8, !dbg !166
  %e122 = load i64, ptr %e, align 8, !dbg !166
  %xm.ptr123 = inttoptr i64 %e122 to ptr, !dbg !166
  %fget124 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr123), !dbg !166
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !166
  store i64 %fget124, ptr %field125, align 8, !dbg !166
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !166
  store i64 %enum.i64107, ptr %field126, align 8, !dbg !166
  %struct.i64127 = ptrtoint ptr %struct120 to i64, !dbg !166
  %call128 = call i64 @List.push(i64 %arms119, i64 %struct.i64127), !dbg !166
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !168
  %e130 = load i64, ptr %e, align 8, !dbg !168
  %xm.ptr131 = inttoptr i64 %e130 to ptr, !dbg !168
  %fget132 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr131), !dbg !168
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !168
  store i64 %fget132, ptr %field133, align 8, !dbg !168
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !168
  store i64 %r.nat, ptr %field134, align 8, !dbg !168
  %arms135 = load i64, ptr %arms, align 8, !dbg !168
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 2, !dbg !168
  store i64 %arms135, ptr %field136, align 8, !dbg !168
  %TYPE_VOID137 = load i64, ptr @TYPE_VOID, align 8, !dbg !168
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 3, !dbg !168
  store i64 %TYPE_VOID137, ptr %field138, align 8, !dbg !168
  %struct.i64139 = ptrtoint ptr %struct129 to i64, !dbg !168
  %enum.ptr140 = call ptr @HirExpr.Match(i64 %struct.i64139), !dbg !168
  %enum.i64141 = ptrtoint ptr %enum.ptr140 to i64, !dbg !168
  ret i64 %enum.i64141, !dbg !168
}

declare ptr @Expr.Fallback(i64)

define i64 @Lowerer.lower_fallback(ptr %0, ptr %1) !dbg !169 {
entry:
  %self = alloca ptr, align 8, !dbg !168
  store ptr %0, ptr %self, align 8, !dbg !168
  %e = alloca ptr, align 8, !dbg !168
  store ptr %1, ptr %e, align 8, !dbg !168
  %self1 = load i64, ptr %self, align 8, !dbg !173
  %e2 = load i64, ptr %e, align 8, !dbg !173
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !173
  %fget = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr), !dbg !173
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !173
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !173
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !173
  %r.nat = ptrtoint ptr %call to i64, !dbg !173
  %inner = alloca i64, align 8, !dbg !173
  store i64 %r.nat, ptr %inner, align 8, !dbg !173
    #dbg_declare(ptr %inner, !171, !DIExpression(), !174)
  %self4 = load i64, ptr %self, align 8, !dbg !175
  %e5 = load i64, ptr %e, align 8, !dbg !175
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !175
  %fget7 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr6), !dbg !175
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !175
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !175
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !175
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !175
  %default_expr = alloca i64, align 8, !dbg !175
  store i64 %r.nat11, ptr %default_expr, align 8, !dbg !175
    #dbg_declare(ptr %default_expr, !172, !DIExpression(), !176)
  %e12 = load i64, ptr %e, align 8, !dbg !175
  %xm.ptr13 = inttoptr i64 %e12 to ptr, !dbg !175
  %fget14 = call i64 @FallbackExpr.__field_get_is_or(ptr %xm.ptr13), !dbg !175
  %cond = trunc i64 %fget14 to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !177
  %e16 = load i64, ptr %e, align 8, !dbg !177
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !177
  %fget18 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr17), !dbg !177
  %a.ptr19 = inttoptr i64 %self15 to ptr, !dbg !177
  %a.ptr20 = inttoptr i64 %r.nat to ptr, !dbg !177
  %a.ptr21 = inttoptr i64 %r.nat11 to ptr, !dbg !177
  %a.ptr22 = inttoptr i64 %fget18 to ptr, !dbg !177
  %call23 = call i64 @Lowerer.build_option_match(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !177
  ret i64 %call23, !dbg !177

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %self24 = load i64, ptr %self, align 8, !dbg !178
  %e25 = load i64, ptr %e, align 8, !dbg !178
  %xm.ptr26 = inttoptr i64 %e25 to ptr, !dbg !178
  %fget27 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr26), !dbg !178
  %a.ptr28 = inttoptr i64 %self24 to ptr, !dbg !178
  %a.ptr29 = inttoptr i64 %r.nat to ptr, !dbg !178
  %a.ptr30 = inttoptr i64 %r.nat11 to ptr, !dbg !178
  %a.ptr31 = inttoptr i64 %fget27 to ptr, !dbg !178
  %call32 = call i64 @Lowerer.build_result_fallback_match(ptr %a.ptr28, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !178
  ret i64 %call32, !dbg !178
}

declare ptr @Expr.StructLiteral(i64)

define i64 @Lowerer.lower_struct_lit(ptr %0, ptr %1) !dbg !179 {
entry:
  %self = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %self, align 8, !dbg !114
  %e = alloca ptr, align 8, !dbg !114
  store ptr %1, ptr %e, align 8, !dbg !114
  %fields = alloca i64, align 8, !dbg !186
  %call = call i64 @List.new(), !dbg !186
  store i64 %call, ptr %fields, align 8, !dbg !186
    #dbg_declare(ptr %fields, !181, !DIExpression(), !187)
  %e1 = load i64, ptr %e, align 8, !dbg !188
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !188
  %fget = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr), !dbg !188
  %len = call i64 @List.len(i64 %fget), !dbg !188
  %__iter_i = alloca i64, align 8, !dbg !188
  %fi = alloca i64, align 8, !dbg !188
  store i64 0, ptr %__iter_i, align 8, !dbg !188
  br label %iter.cond, !dbg !188

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !188
  %cmp = icmp slt i64 %i, %len, !dbg !188
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !188

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !188
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !188
  store i64 %elem, ptr %fi, align 8, !dbg !188
  %fi2 = load i64, ptr %fi, align 8, !dbg !189
  %call3 = call i64 @FieldInit.__field_get_value(i64 %fi2), !dbg !189
  %fi_val = alloca i64, align 8, !dbg !189
  store i64 %call3, ptr %fi_val, align 8, !dbg !189
    #dbg_declare(ptr %fi_val, !182, !DIExpression(), !190)
  %self4 = load i64, ptr %self, align 8, !dbg !191
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !191
  %a.ptr5 = inttoptr i64 %call3 to ptr, !dbg !191
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !191
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !191
  %val = alloca i64, align 8, !dbg !191
  store i64 %r.nat, ptr %val, align 8, !dbg !191
    #dbg_declare(ptr %val, !183, !DIExpression(), !192)
  %fi7 = load i64, ptr %fi, align 8, !dbg !193
  %call8 = call i64 @FieldInit.__field_get_name(i64 %fi7), !dbg !193
  %fi_name = alloca i64, align 8, !dbg !193
  store i64 %call8, ptr %fi_name, align 8, !dbg !193
    #dbg_declare(ptr %fi_name, !184, !DIExpression(), !194)
  %fi9 = load i64, ptr %fi, align 8, !dbg !195
  %call10 = call i64 @FieldInit.__field_get_pos(i64 %fi9), !dbg !195
  %fi_pos = alloca i64, align 8, !dbg !195
  store i64 %call10, ptr %fi_pos, align 8, !dbg !195
    #dbg_declare(ptr %fi_pos, !185, !DIExpression(), !196)
  %fields11 = load i64, ptr %fields, align 8, !dbg !195
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !195
  store i64 %call8, ptr %field, align 8, !dbg !195
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !195
  store i64 %call10, ptr %field12, align 8, !dbg !195
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !195
  store i64 %r.nat, ptr %field13, align 8, !dbg !195
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !195
  %call14 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !195
  br label %iter.inc, !dbg !195

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !195
  %i.next = add i64 %i.inc, 1, !dbg !195
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !195
  br label %iter.cond, !dbg !195

iter.end:                                         ; preds = %iter.cond
  %e15 = load i64, ptr %e, align 8, !dbg !195
  %xm.ptr16 = inttoptr i64 %e15 to ptr, !dbg !195
  %fget17 = call i64 @StructLitExpr.__field_get_spread(ptr %xm.ptr16), !dbg !195
  %match.res = alloca i64, align 8, !dbg !195
  store i64 0, ptr %match.res, align 8, !dbg !195
  %tag = and i64 %fget17, 255, !dbg !195
  %tag.val = call i64 @Option.Some(), !dbg !195
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !195
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !195

match.end:                                        ; preds = %match.arm23, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !195
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !197
  %e27 = load i64, ptr %e, align 8, !dbg !197
  %xm.ptr28 = inttoptr i64 %e27 to ptr, !dbg !197
  %fget29 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr28), !dbg !197
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !197
  store i64 %fget29, ptr %field30, align 8, !dbg !197
  %e31 = load i64, ptr %e, align 8, !dbg !197
  %xm.ptr32 = inttoptr i64 %e31 to ptr, !dbg !197
  %fget33 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr32), !dbg !197
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !197
  store i64 %fget33, ptr %field34, align 8, !dbg !197
  %fields35 = load i64, ptr %fields, align 8, !dbg !197
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !197
  store i64 %fields35, ptr %field36, align 8, !dbg !197
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !197
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !197
  store i64 %TYPE_VOID, ptr %field37, align 8, !dbg !197
  %struct.i6438 = ptrtoint ptr %struct26 to i64, !dbg !197
  %enum.ptr = call ptr @HirExpr.StructLit(i64 %struct.i6438), !dbg !197
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !197
  ret i64 %enum.i64, !dbg !197

match.arm:                                        ; preds = %iter.end
  %payload = ashr i64 %fget17, 8, !dbg !195
  %self18 = load i64, ptr %self, align 8, !dbg !195
  %e19 = load i64, ptr %e, align 8, !dbg !195
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !195
  %fget21 = call i64 @StructLitExpr.__field_get_lb_pos(ptr %xm.ptr20), !dbg !195
  %call22 = call i64 @Lowerer.error(i64 %self18, i64 %fget21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !195
  store i64 %call22, ptr %match.res, align 8, !dbg !195
  br label %match.end, !dbg !195

match.next:                                       ; preds = %iter.end
  %tag.val24 = call i64 @Option.None(), !dbg !195
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !195
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !195

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !195
}

declare ptr @Expr.ArrayLiteral(i64)

define i64 @Lowerer.lower_array_lit(ptr %0, ptr %1) !dbg !198 {
entry:
  %self = alloca ptr, align 8, !dbg !197
  store ptr %0, ptr %self, align 8, !dbg !197
  %e = alloca ptr, align 8, !dbg !197
  store ptr %1, ptr %e, align 8, !dbg !197
  %elems = alloca i64, align 8, !dbg !201
  %call = call i64 @List.new(), !dbg !201
  store i64 %call, ptr %elems, align 8, !dbg !201
    #dbg_declare(ptr %elems, !200, !DIExpression(), !202)
  %e1 = load i64, ptr %e, align 8, !dbg !203
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !203
  %fget = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr), !dbg !203
  %len = call i64 @List.len(i64 %fget), !dbg !203
  %__iter_i = alloca i64, align 8, !dbg !203
  %el = alloca i64, align 8, !dbg !203
  store i64 0, ptr %__iter_i, align 8, !dbg !203
  br label %iter.cond, !dbg !203

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !203
  %cmp = icmp slt i64 %i, %len, !dbg !203
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !203

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !203
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !203
  store i64 %elem, ptr %el, align 8, !dbg !203
  %elems2 = load i64, ptr %elems, align 8, !dbg !203
  %self3 = load i64, ptr %self, align 8, !dbg !203
  %el4 = load i64, ptr %el, align 8, !dbg !203
  %a.ptr = inttoptr i64 %self3 to ptr, !dbg !203
  %a.ptr5 = inttoptr i64 %el4 to ptr, !dbg !203
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !203
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !203
  %call7 = call i64 @List.push(i64 %elems2, i64 %r.nat), !dbg !203
  br label %iter.inc, !dbg !203

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !203
  %i.next = add i64 %i.inc, 1, !dbg !203
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !203
  br label %iter.cond, !dbg !203

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !204
  %e8 = load i64, ptr %e, align 8, !dbg !204
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !204
  %fget10 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr9), !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !204
  store i64 %fget10, ptr %field, align 8, !dbg !204
  %elems11 = load i64, ptr %elems, align 8, !dbg !204
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !204
  store i64 %elems11, ptr %field12, align 8, !dbg !204
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !204
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !204
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !204
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !204
  %enum.ptr = call ptr @HirExpr.ArrayLit(i64 %struct.i64), !dbg !204
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !204
  ret i64 %enum.i64, !dbg !204
}

declare ptr @Expr.If(i64)

define i64 @Lowerer.lower_if(ptr %0, ptr %1) !dbg !205 {
entry:
  %self = alloca ptr, align 8, !dbg !204
  store ptr %0, ptr %self, align 8, !dbg !204
  %e = alloca ptr, align 8, !dbg !204
  store ptr %1, ptr %e, align 8, !dbg !204
  %self1 = load i64, ptr %self, align 8, !dbg !211
  %e2 = load i64, ptr %e, align 8, !dbg !211
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !211
  %fget = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr), !dbg !211
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !211
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !211
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !211
  %r.nat = ptrtoint ptr %call to i64, !dbg !211
  %cond = alloca i64, align 8, !dbg !211
  store i64 %r.nat, ptr %cond, align 8, !dbg !211
    #dbg_declare(ptr %cond, !207, !DIExpression(), !212)
  %self4 = load i64, ptr %self, align 8, !dbg !213
  %e5 = load i64, ptr %e, align 8, !dbg !213
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !213
  %fget7 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr6), !dbg !213
  %call8 = call i64 @Lowerer.lower_block(i64 %self4, i64 %fget7), !dbg !213
  %then_blk = alloca i64, align 8, !dbg !213
  store i64 %call8, ptr %then_blk, align 8, !dbg !213
    #dbg_declare(ptr %then_blk, !208, !DIExpression(), !214)
  %else_br = alloca i64, align 8, !dbg !215
  %etag = call i64 @Option.None(), !dbg !215
  store i64 %etag, ptr %else_br, align 8, !dbg !215
    #dbg_declare(ptr %else_br, !209, !DIExpression(), !216)
  %e9 = load i64, ptr %e, align 8, !dbg !215
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !215
  %fget11 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr10), !dbg !215
  %match.res = alloca i64, align 8, !dbg !215
  store i64 0, ptr %match.res, align 8, !dbg !215
  %tag = and i64 %fget11, 255, !dbg !215
  %tag.val = call i64 @Option.Some(), !dbg !215
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !215
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !215

match.end:                                        ; preds = %match.arm18, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !217
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !218
  %e21 = load i64, ptr %e, align 8, !dbg !218
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !218
  %fget23 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr22), !dbg !218
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !218
  store i64 %fget23, ptr %field, align 8, !dbg !218
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !218
  store i64 %r.nat, ptr %field24, align 8, !dbg !218
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !218
  store i64 %call8, ptr %field25, align 8, !dbg !218
  %else_br26 = load i64, ptr %else_br, align 8, !dbg !218
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !218
  store i64 %else_br26, ptr %field27, align 8, !dbg !218
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !218
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !218
  store i64 %TYPE_VOID, ptr %field28, align 8, !dbg !218
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !218
  %enum.ptr = call ptr @HirExpr.If(i64 %struct.i64), !dbg !218
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !218
  ret i64 %enum.i64, !dbg !218

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget11, 8, !dbg !215
  %self12 = load i64, ptr %self, align 8, !dbg !219
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !219
  %a.ptr14 = inttoptr i64 %payload to ptr, !dbg !219
  %call15 = call ptr @Lowerer.lower_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !219
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !219
  %lowered = alloca i64, align 8, !dbg !219
  store i64 %r.nat16, ptr %lowered, align 8, !dbg !219
    #dbg_declare(ptr %lowered, !210, !DIExpression(), !220)
  %tag17 = call i64 @Option.Some(), !dbg !217
  %shl = shl i64 %r.nat16, 8, !dbg !217
  %enum = or i64 %shl, %tag17, !dbg !217
  store i64 %enum, ptr %else_br, align 8, !dbg !217
  store i64 %enum, ptr %match.res, align 8, !dbg !217
  br label %match.end, !dbg !217

match.next:                                       ; preds = %entry
  %tag.val19 = call i64 @Option.None(), !dbg !217
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !217
  br i1 %match.cmp20, label %match.arm18, label %match.end, !dbg !217

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !217
}

declare ptr @Expr.Match(i64)

define i64 @Lowerer.lower_match(ptr %0, ptr %1) !dbg !221 {
entry:
  %self = alloca ptr, align 8, !dbg !218
  store ptr %0, ptr %self, align 8, !dbg !218
  %e = alloca ptr, align 8, !dbg !218
  store ptr %1, ptr %e, align 8, !dbg !218
  %self1 = load i64, ptr %self, align 8, !dbg !231
  %e2 = load i64, ptr %e, align 8, !dbg !231
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !231
  %fget = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr), !dbg !231
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !231
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !231
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !231
  %r.nat = ptrtoint ptr %call to i64, !dbg !231
  %subject = alloca i64, align 8, !dbg !231
  store i64 %r.nat, ptr %subject, align 8, !dbg !231
    #dbg_declare(ptr %subject, !223, !DIExpression(), !232)
  %arms = alloca i64, align 8, !dbg !233
  %call4 = call i64 @List.new(), !dbg !233
  store i64 %call4, ptr %arms, align 8, !dbg !233
    #dbg_declare(ptr %arms, !224, !DIExpression(), !234)
  %e5 = load i64, ptr %e, align 8, !dbg !235
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !235
  %fget7 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr6), !dbg !235
  %len = call i64 @List.len(i64 %fget7), !dbg !235
  %__iter_i = alloca i64, align 8, !dbg !235
  %arm = alloca i64, align 8, !dbg !235
  store i64 0, ptr %__iter_i, align 8, !dbg !235
  br label %iter.cond, !dbg !235

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !235
  %cmp = icmp slt i64 %i, %len, !dbg !235
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !235

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !235
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !235
  store i64 %elem, ptr %arm, align 8, !dbg !235
  %self8 = load i64, ptr %self, align 8, !dbg !236
  %call9 = call i64 @Lowerer.save_scope(i64 %self8), !dbg !236
  %arm_depth = alloca i64, align 8, !dbg !236
  store i64 %call9, ptr %arm_depth, align 8, !dbg !236
    #dbg_declare(ptr %arm_depth, !225, !DIExpression(), !237)
  %arm10 = load i64, ptr %arm, align 8, !dbg !238
  %call11 = call i64 @MatchArm.__field_get_pattern(i64 %arm10), !dbg !238
  %arm_pat = alloca i64, align 8, !dbg !238
  store i64 %call11, ptr %arm_pat, align 8, !dbg !238
    #dbg_declare(ptr %arm_pat, !226, !DIExpression(), !239)
  %self12 = load i64, ptr %self, align 8, !dbg !240
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !240
  %a.ptr14 = inttoptr i64 %call11 to ptr, !dbg !240
  %call15 = call i64 @Lowerer.lower_pattern(ptr %a.ptr13, ptr %a.ptr14), !dbg !240
  %pat = alloca i64, align 8, !dbg !240
  store i64 %call15, ptr %pat, align 8, !dbg !240
    #dbg_declare(ptr %pat, !227, !DIExpression(), !241)
  %arm16 = load i64, ptr %arm, align 8, !dbg !242
  %call17 = call i64 @MatchArm.__field_get_body(i64 %arm16), !dbg !242
  %arm_body = alloca i64, align 8, !dbg !242
  store i64 %call17, ptr %arm_body, align 8, !dbg !242
    #dbg_declare(ptr %arm_body, !228, !DIExpression(), !243)
  %self18 = load i64, ptr %self, align 8, !dbg !244
  %a.ptr19 = inttoptr i64 %self18 to ptr, !dbg !244
  %a.ptr20 = inttoptr i64 %call17 to ptr, !dbg !244
  %call21 = call ptr @Lowerer.lower_expr(ptr %a.ptr19, ptr %a.ptr20), !dbg !244
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !244
  %body = alloca i64, align 8, !dbg !244
  store i64 %r.nat22, ptr %body, align 8, !dbg !244
    #dbg_declare(ptr %body, !229, !DIExpression(), !245)
  %arm23 = load i64, ptr %arm, align 8, !dbg !246
  %call24 = call i64 @MatchArm.__field_get_arrow_pos(i64 %arm23), !dbg !246
  %arm_pos = alloca i64, align 8, !dbg !246
  store i64 %call24, ptr %arm_pos, align 8, !dbg !246
    #dbg_declare(ptr %arm_pos, !230, !DIExpression(), !247)
  %arms25 = load i64, ptr %arms, align 8, !dbg !246
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !246
  store i64 %call15, ptr %field, align 8, !dbg !246
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !246
  store i64 %call24, ptr %field26, align 8, !dbg !246
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !246
  store i64 %r.nat22, ptr %field27, align 8, !dbg !246
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !246
  %call28 = call i64 @List.push(i64 %arms25, i64 %struct.i64), !dbg !246
  %self29 = load i64, ptr %self, align 8, !dbg !246
  %call30 = call i64 @Lowerer.restore_scope(i64 %self29, i64 %call9), !dbg !246
  br label %iter.inc, !dbg !246

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !246
  %i.next = add i64 %i.inc, 1, !dbg !246
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !246
  br label %iter.cond, !dbg !246

iter.end:                                         ; preds = %iter.cond
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !248
  %e32 = load i64, ptr %e, align 8, !dbg !248
  %xm.ptr33 = inttoptr i64 %e32 to ptr, !dbg !248
  %fget34 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr33), !dbg !248
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !248
  store i64 %fget34, ptr %field35, align 8, !dbg !248
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !248
  store i64 %r.nat, ptr %field36, align 8, !dbg !248
  %arms37 = load i64, ptr %arms, align 8, !dbg !248
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !248
  store i64 %arms37, ptr %field38, align 8, !dbg !248
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !248
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !248
  store i64 %TYPE_VOID, ptr %field39, align 8, !dbg !248
  %struct.i6440 = ptrtoint ptr %struct31 to i64, !dbg !248
  %enum.ptr = call ptr @HirExpr.Match(i64 %struct.i6440), !dbg !248
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !248
  ret i64 %enum.i64, !dbg !248
}

declare ptr @Expr.Block(i64)

declare i64 @Lowerer.lower_block(i64, i64)

declare ptr @HirExpr.Block(i64)

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_body(i64)

declare ptr @Expr.Range(i64)

define i64 @Lowerer.lower_range(ptr %0, ptr %1) !dbg !249 {
entry:
  %self = alloca ptr, align 8, !dbg !253
  store ptr %0, ptr %self, align 8, !dbg !253
  %e = alloca ptr, align 8, !dbg !253
  store ptr %1, ptr %e, align 8, !dbg !253
  %self1 = load i64, ptr %self, align 8, !dbg !262
  %e2 = load i64, ptr %e, align 8, !dbg !262
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !262
  %fget = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr), !dbg !262
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !262
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !262
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !262
  %r.nat = ptrtoint ptr %call to i64, !dbg !262
  %start = alloca i64, align 8, !dbg !262
  store i64 %r.nat, ptr %start, align 8, !dbg !262
    #dbg_declare(ptr %start, !251, !DIExpression(), !263)
  %self4 = load i64, ptr %self, align 8, !dbg !264
  %e5 = load i64, ptr %e, align 8, !dbg !264
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !264
  %fget7 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr6), !dbg !264
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !264
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !264
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !264
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !264
  %end = alloca i64, align 8, !dbg !264
  store i64 %r.nat11, ptr %end, align 8, !dbg !264
    #dbg_declare(ptr %end, !252, !DIExpression(), !265)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !266
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !266
  store i64 %r.nat, ptr %field, align 8, !dbg !266
  %etag = call i64 @TokenKind.DotDot(), !dbg !266
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !266
  store i64 %etag, ptr %field12, align 8, !dbg !266
  %e13 = load i64, ptr %e, align 8, !dbg !266
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !266
  %fget15 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr14), !dbg !266
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !266
  store i64 %fget15, ptr %field16, align 8, !dbg !266
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !266
  store i64 %r.nat11, ptr %field17, align 8, !dbg !266
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !266
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !266
  store i64 %TYPE_VOID, ptr %field18, align 8, !dbg !266
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !266
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !266
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !266
  ret i64 %enum.i64, !dbg !266
}

declare ptr @Expr.Closure(i64)

define i64 @Lowerer.lower_closure(ptr %0, ptr %1) !dbg !132 {
entry:
  %self = alloca ptr, align 8, !dbg !248
  store ptr %0, ptr %self, align 8, !dbg !248
  %e = alloca ptr, align 8, !dbg !248
  store ptr %1, ptr %e, align 8, !dbg !248
  %self1 = load i64, ptr %self, align 8, !dbg !267
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !267
  %scope_depth = alloca i64, align 8, !dbg !267
  store i64 %call, ptr %scope_depth, align 8, !dbg !267
    #dbg_declare(ptr %scope_depth, !134, !DIExpression(), !268)
  %params = alloca i64, align 8, !dbg !269
  %call2 = call i64 @List.new(), !dbg !269
  store i64 %call2, ptr %params, align 8, !dbg !269
    #dbg_declare(ptr %params, !135, !DIExpression(), !270)
  %e3 = load i64, ptr %e, align 8, !dbg !271
  %xm.ptr = inttoptr i64 %e3 to ptr, !dbg !271
  %fget = call i64 @ClosureExpr.__field_get_params(ptr %xm.ptr), !dbg !271
  %len = call i64 @List.len(i64 %fget), !dbg !271
  %__iter_i = alloca i64, align 8, !dbg !271
  %p = alloca i64, align 8, !dbg !271
  store i64 0, ptr %__iter_i, align 8, !dbg !271
  br label %iter.cond, !dbg !271

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !271
  %cmp = icmp slt i64 %i, %len, !dbg !271
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !271

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !271
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !271
  store i64 %elem, ptr %p, align 8, !dbg !271
  %self4 = load i64, ptr %self, align 8, !dbg !272
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !272
  %pid = alloca i64, align 8, !dbg !272
  store i64 %call5, ptr %pid, align 8, !dbg !272
    #dbg_declare(ptr %pid, !136, !DIExpression(), !273)
  %p6 = load i64, ptr %p, align 8, !dbg !274
  %call7 = call i64 @ClosureParam.__field_get_name(i64 %p6), !dbg !274
  %pname = alloca i64, align 8, !dbg !274
  store i64 %call7, ptr %pname, align 8, !dbg !274
    #dbg_declare(ptr %pname, !137, !DIExpression(), !275)
  %p8 = load i64, ptr %p, align 8, !dbg !276
  %call9 = call i64 @ClosureParam.__field_get_pos(i64 %p8), !dbg !276
  %ppos = alloca i64, align 8, !dbg !276
  store i64 %call9, ptr %ppos, align 8, !dbg !276
    #dbg_declare(ptr %ppos, !138, !DIExpression(), !277)
  %self10 = load i64, ptr %self, align 8, !dbg !276
  %call11 = call i64 @Lowerer.register_binding(i64 %self10, i64 %call7, i64 %call5), !dbg !276
  %params12 = load i64, ptr %params, align 8, !dbg !276
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !276
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !276
  store i64 %call7, ptr %field, align 8, !dbg !276
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !276
  store i64 %call5, ptr %field13, align 8, !dbg !276
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !276
  store i64 %call9, ptr %field14, align 8, !dbg !276
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !276
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !276
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !276
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !276
  %call16 = call i64 @List.push(i64 %params12, i64 %struct.i64), !dbg !276
  br label %iter.inc, !dbg !276

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !276
  %i.next = add i64 %i.inc, 1, !dbg !276
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !276
  br label %iter.cond, !dbg !276

iter.end:                                         ; preds = %iter.cond
  %self17 = load i64, ptr %self, align 8, !dbg !278
  %e18 = load i64, ptr %e, align 8, !dbg !278
  %xm.ptr19 = inttoptr i64 %e18 to ptr, !dbg !278
  %fget20 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr19), !dbg !278
  %a.ptr = inttoptr i64 %self17 to ptr, !dbg !278
  %a.ptr21 = inttoptr i64 %fget20 to ptr, !dbg !278
  %call22 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr21), !dbg !278
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !278
  %body = alloca i64, align 8, !dbg !278
  store i64 %r.nat, ptr %body, align 8, !dbg !278
    #dbg_declare(ptr %body, !139, !DIExpression(), !279)
  %self23 = load i64, ptr %self, align 8, !dbg !278
  %call24 = call i64 @Lowerer.restore_scope(i64 %self23, i64 %call), !dbg !278
  %struct25 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !131
  %e26 = load i64, ptr %e, align 8, !dbg !131
  %xm.ptr27 = inttoptr i64 %e26 to ptr, !dbg !131
  %fget28 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr27), !dbg !131
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 0, !dbg !131
  store i64 %fget28, ptr %field29, align 8, !dbg !131
  %params30 = load i64, ptr %params, align 8, !dbg !131
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 1, !dbg !131
  store i64 %params30, ptr %field31, align 8, !dbg !131
  %TYPE_VOID32 = load i64, ptr @TYPE_VOID, align 8, !dbg !131
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 2, !dbg !131
  store i64 %TYPE_VOID32, ptr %field33, align 8, !dbg !131
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 3, !dbg !131
  store i64 %r.nat, ptr %field34, align 8, !dbg !131
  %call35 = call i64 @List.new(), !dbg !131
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 4, !dbg !131
  store i64 %call35, ptr %field36, align 8, !dbg !131
  %TYPE_VOID37 = load i64, ptr @TYPE_VOID, align 8, !dbg !131
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 5, !dbg !131
  store i64 %TYPE_VOID37, ptr %field38, align 8, !dbg !131
  %struct.i6439 = ptrtoint ptr %struct25 to i64, !dbg !131
  %enum.ptr = call ptr @HirExpr.Closure(i64 %struct.i6439), !dbg !131
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !131
  ret i64 %enum.i64, !dbg !131
}

declare ptr @Expr.Slice(i64)

declare i64 @Lowerer.error(i64, i64, i64)

declare i64 @SliceExpr.__field_get_lb_pos(i64)

declare i64 @hir_int_lit(i64, i64, i64)

declare ptr @Expr.Spread(i64)

declare i64 @SpreadExpr.__field_get_pos(i64)

declare ptr @Expr.BitSlice(i64)

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare i64 @BitSliceExpr.__field_get_dot_pos(i64)

declare i64 @Expr.Await()

declare i64 @AwaitExpr.__field_get_inner(i64)

declare i64 @Lowerer.resolve_name(i64, i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @Lowerer.next_binding_id(i64)

declare ptr @HirExpr.Ident(i64)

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

declare ptr @HirExpr.Binary(i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @BinaryExpr.__field_get_op_pos(i64)

declare i64 @UnaryExpr.__field_get_x(i64)

declare ptr @HirExpr.Unary(i64)

declare i64 @UnaryExpr.__field_get_op(i64)

declare i64 @UnaryExpr.__field_get_op_pos(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @List.new()

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare ptr @HirExpr.Call(i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare ptr @HirExpr.FieldAccess(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_dot_pos(i64)

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare ptr @HirExpr.Index(i64)

declare i64 @IndexExpr.__field_get_lb_pos(i64)

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @FieldInit.__field_get_name(i64)

declare i64 @FieldInit.__field_get_pos(i64)

declare i64 @StructLitExpr.__field_get_spread(i64)

declare i64 @Option.Some()

declare i64 @StructLitExpr.__field_get_lb_pos(i64)

declare i64 @Option.None()

declare ptr @HirExpr.StructLit(i64)

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare i64 @StructLitExpr.__field_get_type_pos(i64)

declare i64 @ArrayLitExpr.__field_get_elems(i64)

declare ptr @HirExpr.ArrayLit(i64)

declare i64 @ArrayLitExpr.__field_get_lb_pos(i64)

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare ptr @HirExpr.If(i64)

declare i64 @IfExpr.__field_get_pos(i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @Lowerer.save_scope(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

define i64 @Lowerer.lower_pattern(ptr %0, ptr %1) !dbg !280 {
entry:
  %self = alloca ptr, align 8, !dbg !266
  store ptr %0, ptr %self, align 8, !dbg !266
  %e = alloca ptr, align 8, !dbg !266
  store ptr %1, ptr %e, align 8, !dbg !266
  %e1 = load ptr, ptr %e, align 8, !dbg !266
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !266
  %match.res = alloca i64, align 8, !dbg !266
  store i64 0, ptr %match.res, align 8, !dbg !266
  %is.null = icmp eq i64 %v.i64, 0, !dbg !266
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !266

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !266
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !266
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !266
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !266
  br label %tag.done, !dbg !266

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !266
  br label %tag.done, !dbg !266

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !266
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !266
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !266
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !266
  %ctag = zext i8 %ctag.i8 to i64, !dbg !266
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !266
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !266

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !294
  ret i64 %match.val, !dbg !294

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !266
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !266
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !266
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !266
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !266
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !266
  %cond = trunc i64 %streq to i1, !dbg !266
  br i1 %cond, label %then, label %else, !dbg !266

match.next:                                       ; preds = %tag.done
  %ctor.ptr21 = call ptr @Expr.IntLit(), !dbg !295
  %ctag.ptr22 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !295
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !295
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !295
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !295
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !295

then:                                             ; preds = %match.arm
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !296
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !296
  %fget3 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr2), !dbg !296
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !296
  store i64 %fget3, ptr %field, align 8, !dbg !296
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !296
  %enum.ptr = call ptr @HirPattern.Wildcard(i64 %struct.i64), !dbg !296
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !296
  ret i64 %enum.i64, !dbg !296

else:                                             ; preds = %match.arm
  br label %merge, !dbg !296

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !297
  %call = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !297
  %id = alloca i64, align 8, !dbg !297
  store i64 %call, ptr %id, align 8, !dbg !297
    #dbg_declare(ptr %id, !282, !DIExpression(), !298)
  %self5 = load i64, ptr %self, align 8, !dbg !297
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !297
  %fget7 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr6), !dbg !297
  %call8 = call i64 @Lowerer.register_binding(i64 %self5, i64 %fget7, i64 %call), !dbg !297
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !295
  %xm.ptr10 = inttoptr i64 %payload to ptr, !dbg !295
  %fget11 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr10), !dbg !295
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !295
  store i64 %fget11, ptr %field12, align 8, !dbg !295
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !295
  store i64 %call, ptr %field13, align 8, !dbg !295
  %xm.ptr14 = inttoptr i64 %payload to ptr, !dbg !295
  %fget15 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr14), !dbg !295
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 2, !dbg !295
  store i64 %fget15, ptr %field16, align 8, !dbg !295
  %struct.i6417 = ptrtoint ptr %struct9 to i64, !dbg !295
  %enum.ptr18 = call ptr @HirPattern.Ident(i64 %struct.i6417), !dbg !295
  %enum.i6419 = ptrtoint ptr %enum.ptr18 to i64, !dbg !295
  ret i64 %enum.i6419, !dbg !295

match.arm20:                                      ; preds = %match.next
  %subj.ptr227 = inttoptr i64 %v.i64 to ptr, !dbg !295
  %pay.ptr28 = getelementptr inbounds nuw %Expr, ptr %subj.ptr227, i32 0, i32 1, !dbg !295
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !295
  %xm.ptr30 = inttoptr i64 %payload29 to ptr, !dbg !299
  %fget31 = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr30), !dbg !299
  %call32 = call i64 @parse_int_literal(i64 %fget31), !dbg !299
  %val = alloca i64, align 8, !dbg !299
  store i64 %call32, ptr %val, align 8, !dbg !299
    #dbg_declare(ptr %val, !283, !DIExpression(), !300)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !301
  %xm.ptr33 = inttoptr i64 %payload29 to ptr, !dbg !301
  %fget34 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr33), !dbg !301
  %call35 = call i64 @hir_int_lit(i64 %call32, i64 %TYPE_I64, i64 %fget34), !dbg !301
  %lit = alloca i64, align 8, !dbg !301
  store i64 %call35, ptr %lit, align 8, !dbg !301
    #dbg_declare(ptr %lit, !284, !DIExpression(), !302)
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !303
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !303
  store i64 %call35, ptr %field37, align 8, !dbg !303
  %xm.ptr38 = inttoptr i64 %payload29 to ptr, !dbg !303
  %fget39 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr38), !dbg !303
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !303
  store i64 %fget39, ptr %field40, align 8, !dbg !303
  %struct.i6441 = ptrtoint ptr %struct36 to i64, !dbg !303
  %enum.ptr42 = call ptr @HirPattern.Literal(i64 %struct.i6441), !dbg !303
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !303
  ret i64 %enum.i6443, !dbg !303

match.next26:                                     ; preds = %match.next
  %ctor.ptr45 = call ptr @Expr.FloatLit(), !dbg !303
  %ctag.ptr46 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr45, i32 0, i32 0, !dbg !303
  %ctag.i847 = load i8, ptr %ctag.ptr46, align 1, !dbg !303
  %ctag48 = zext i8 %ctag.i847 to i64, !dbg !303
  %match.cmp49 = icmp eq i64 %tag, %ctag48, !dbg !303
  br i1 %match.cmp49, label %match.arm44, label %match.next50, !dbg !303

match.arm44:                                      ; preds = %match.next26
  %subj.ptr251 = inttoptr i64 %v.i64 to ptr, !dbg !303
  %pay.ptr52 = getelementptr inbounds nuw %Expr, ptr %subj.ptr251, i32 0, i32 1, !dbg !303
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !303
  %xm.ptr54 = inttoptr i64 %payload53 to ptr, !dbg !304
  %fget55 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr54), !dbg !304
  %call56 = call i64 @parse_float_literal(i64 %fget55), !dbg !304
  %val57 = alloca i64, align 8, !dbg !304
  store i64 %call56, ptr %val57, align 8, !dbg !304
    #dbg_declare(ptr %val57, !285, !DIExpression(), !305)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !306
  %xm.ptr58 = inttoptr i64 %payload53 to ptr, !dbg !306
  %fget59 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr58), !dbg !306
  %call60 = call i64 @hir_float_lit(i64 %call56, i64 %TYPE_F64, i64 %fget59), !dbg !306
  %lit61 = alloca i64, align 8, !dbg !306
  store i64 %call60, ptr %lit61, align 8, !dbg !306
    #dbg_declare(ptr %lit61, !286, !DIExpression(), !307)
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !308
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !308
  store i64 %call60, ptr %field63, align 8, !dbg !308
  %xm.ptr64 = inttoptr i64 %payload53 to ptr, !dbg !308
  %fget65 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr64), !dbg !308
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !308
  store i64 %fget65, ptr %field66, align 8, !dbg !308
  %struct.i6467 = ptrtoint ptr %struct62 to i64, !dbg !308
  %enum.ptr68 = call ptr @HirPattern.Literal(i64 %struct.i6467), !dbg !308
  %enum.i6469 = ptrtoint ptr %enum.ptr68 to i64, !dbg !308
  ret i64 %enum.i6469, !dbg !308

match.next50:                                     ; preds = %match.next26
  %ctor.ptr71 = call ptr @Expr.StringLit(), !dbg !308
  %ctag.ptr72 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !308
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !308
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !308
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !308
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !308

match.arm70:                                      ; preds = %match.next50
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !308
  %pay.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr277, i32 0, i32 1, !dbg !308
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !308
  %xm.ptr80 = inttoptr i64 %payload79 to ptr, !dbg !309
  %fget81 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr80), !dbg !309
  %xm.ptr82 = inttoptr i64 %payload79 to ptr, !dbg !309
  %fget83 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr82), !dbg !309
  %call84 = call i64 @hir_string_lit(i64 %fget81, i64 %fget83), !dbg !309
  %lit85 = alloca i64, align 8, !dbg !309
  store i64 %call84, ptr %lit85, align 8, !dbg !309
    #dbg_declare(ptr %lit85, !287, !DIExpression(), !310)
  %struct86 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !311
  %field87 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 0, !dbg !311
  store i64 %call84, ptr %field87, align 8, !dbg !311
  %xm.ptr88 = inttoptr i64 %payload79 to ptr, !dbg !311
  %fget89 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr88), !dbg !311
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 1, !dbg !311
  store i64 %fget89, ptr %field90, align 8, !dbg !311
  %struct.i6491 = ptrtoint ptr %struct86 to i64, !dbg !311
  %enum.ptr92 = call ptr @HirPattern.Literal(i64 %struct.i6491), !dbg !311
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !311
  ret i64 %enum.i6493, !dbg !311

match.next76:                                     ; preds = %match.next50
  %ctor.ptr95 = call ptr @Expr.BoolLit(), !dbg !311
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !311
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !311
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !311
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !311
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !311

match.arm94:                                      ; preds = %match.next76
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !311
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !311
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !311
  %xm.ptr104 = inttoptr i64 %payload103 to ptr, !dbg !312
  %fget105 = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr104), !dbg !312
  %xm.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !312
  %fget107 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr106), !dbg !312
  %call108 = call i64 @hir_bool_lit(i64 %fget105, i64 %fget107), !dbg !312
  %lit109 = alloca i64, align 8, !dbg !312
  store i64 %call108, ptr %lit109, align 8, !dbg !312
    #dbg_declare(ptr %lit109, !288, !DIExpression(), !313)
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !314
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !314
  store i64 %call108, ptr %field111, align 8, !dbg !314
  %xm.ptr112 = inttoptr i64 %payload103 to ptr, !dbg !314
  %fget113 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr112), !dbg !314
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !314
  store i64 %fget113, ptr %field114, align 8, !dbg !314
  %struct.i64115 = ptrtoint ptr %struct110 to i64, !dbg !314
  %enum.ptr116 = call ptr @HirPattern.Literal(i64 %struct.i64115), !dbg !314
  %enum.i64117 = ptrtoint ptr %enum.ptr116 to i64, !dbg !314
  ret i64 %enum.i64117, !dbg !314

match.next100:                                    ; preds = %match.next76
  %ctor.ptr119 = call ptr @Expr.Call(), !dbg !314
  %ctag.ptr120 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr119, i32 0, i32 0, !dbg !314
  %ctag.i8121 = load i8, ptr %ctag.ptr120, align 1, !dbg !314
  %ctag122 = zext i8 %ctag.i8121 to i64, !dbg !314
  %match.cmp123 = icmp eq i64 %tag, %ctag122, !dbg !314
  br i1 %match.cmp123, label %match.arm118, label %match.next124, !dbg !314

match.arm118:                                     ; preds = %match.next100
  %subj.ptr2125 = inttoptr i64 %v.i64 to ptr, !dbg !314
  %pay.ptr126 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2125, i32 0, i32 1, !dbg !314
  %payload127 = load i64, ptr %pay.ptr126, align 8, !dbg !314
  %self128 = load i64, ptr %self, align 8, !dbg !315
  %a.ptr = inttoptr i64 %self128 to ptr, !dbg !315
  %a.ptr129 = inttoptr i64 %payload127 to ptr, !dbg !315
  %call130 = call i64 @Lowerer.lower_variant_pattern(ptr %a.ptr, ptr %a.ptr129), !dbg !315
  ret i64 %call130, !dbg !315

match.next124:                                    ; preds = %match.next100
  %ctor.ptr132 = call ptr @Expr.Field(), !dbg !315
  %ctag.ptr133 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr132, i32 0, i32 0, !dbg !315
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !315
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !315
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !315
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !315

match.arm131:                                     ; preds = %match.next124
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !315
  %pay.ptr139 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2138, i32 0, i32 1, !dbg !315
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !315
  %self141 = load i64, ptr %self, align 8, !dbg !316
  %a.ptr142 = inttoptr i64 %self141 to ptr, !dbg !316
  %a.ptr143 = inttoptr i64 %payload140 to ptr, !dbg !316
  %call144 = call i64 @Lowerer.lower_field_pattern(ptr %a.ptr142, ptr %a.ptr143), !dbg !316
  ret i64 %call144, !dbg !316

match.next137:                                    ; preds = %match.next124
  %ctor.ptr146 = call ptr @Expr.Range(), !dbg !316
  %ctag.ptr147 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr146, i32 0, i32 0, !dbg !316
  %ctag.i8148 = load i8, ptr %ctag.ptr147, align 1, !dbg !316
  %ctag149 = zext i8 %ctag.i8148 to i64, !dbg !316
  %match.cmp150 = icmp eq i64 %tag, %ctag149, !dbg !316
  br i1 %match.cmp150, label %match.arm145, label %match.next151, !dbg !316

match.arm145:                                     ; preds = %match.next137
  %subj.ptr2152 = inttoptr i64 %v.i64 to ptr, !dbg !316
  %pay.ptr153 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2152, i32 0, i32 1, !dbg !316
  %payload154 = load i64, ptr %pay.ptr153, align 8, !dbg !316
  %self155 = load i64, ptr %self, align 8, !dbg !317
  %xm.ptr156 = inttoptr i64 %payload154 to ptr, !dbg !317
  %fget157 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr156), !dbg !317
  %a.ptr158 = inttoptr i64 %self155 to ptr, !dbg !317
  %a.ptr159 = inttoptr i64 %fget157 to ptr, !dbg !317
  %call160 = call ptr @Lowerer.lower_expr(ptr %a.ptr158, ptr %a.ptr159), !dbg !317
  %r.nat = ptrtoint ptr %call160 to i64, !dbg !317
  %start = alloca i64, align 8, !dbg !317
  store i64 %r.nat, ptr %start, align 8, !dbg !317
    #dbg_declare(ptr %start, !289, !DIExpression(), !318)
  %self161 = load i64, ptr %self, align 8, !dbg !319
  %xm.ptr162 = inttoptr i64 %payload154 to ptr, !dbg !319
  %fget163 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr162), !dbg !319
  %a.ptr164 = inttoptr i64 %self161 to ptr, !dbg !319
  %a.ptr165 = inttoptr i64 %fget163 to ptr, !dbg !319
  %call166 = call ptr @Lowerer.lower_expr(ptr %a.ptr164, ptr %a.ptr165), !dbg !319
  %r.nat167 = ptrtoint ptr %call166 to i64, !dbg !319
  %end = alloca i64, align 8, !dbg !319
  store i64 %r.nat167, ptr %end, align 8, !dbg !319
    #dbg_declare(ptr %end, !290, !DIExpression(), !320)
  %struct168 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !321
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 0, !dbg !321
  store i64 %r.nat, ptr %field169, align 8, !dbg !321
  %etag = call i64 @TokenKind.DotDot(), !dbg !321
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 1, !dbg !321
  store i64 %etag, ptr %field170, align 8, !dbg !321
  %xm.ptr171 = inttoptr i64 %payload154 to ptr, !dbg !321
  %fget172 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr171), !dbg !321
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 2, !dbg !321
  store i64 %fget172, ptr %field173, align 8, !dbg !321
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 3, !dbg !321
  store i64 %r.nat167, ptr %field174, align 8, !dbg !321
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !321
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 4, !dbg !321
  store i64 %TYPE_VOID, ptr %field175, align 8, !dbg !321
  %struct.i64176 = ptrtoint ptr %struct168 to i64, !dbg !321
  %enum.ptr177 = call ptr @HirExpr.Binary(i64 %struct.i64176), !dbg !321
  %enum.i64178 = ptrtoint ptr %enum.ptr177 to i64, !dbg !321
  %range_expr = alloca i64, align 8, !dbg !321
  store i64 %enum.i64178, ptr %range_expr, align 8, !dbg !321
    #dbg_declare(ptr %range_expr, !291, !DIExpression(), !322)
  %struct179 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !323
  %field180 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 0, !dbg !323
  store i64 %enum.i64178, ptr %field180, align 8, !dbg !323
  %xm.ptr181 = inttoptr i64 %payload154 to ptr, !dbg !323
  %fget182 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr181), !dbg !323
  %field183 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 1, !dbg !323
  store i64 %fget182, ptr %field183, align 8, !dbg !323
  %struct.i64184 = ptrtoint ptr %struct179 to i64, !dbg !323
  %enum.ptr185 = call ptr @HirPattern.Literal(i64 %struct.i64184), !dbg !323
  %enum.i64186 = ptrtoint ptr %enum.ptr185 to i64, !dbg !323
  ret i64 %enum.i64186, !dbg !323

match.next151:                                    ; preds = %match.next137
  br label %match.arm187, !dbg !323

match.arm187:                                     ; preds = %match.next151
  %self188 = load i64, ptr %self, align 8, !dbg !324
  %e189 = load ptr, ptr %e, align 8, !dbg !324
  %v.i64190 = ptrtoint ptr %e189 to i64, !dbg !324
  %a.ptr191 = inttoptr i64 %self188 to ptr, !dbg !324
  %a.ptr192 = inttoptr i64 %v.i64190 to ptr, !dbg !324
  %call193 = call ptr @Lowerer.lower_expr(ptr %a.ptr191, ptr %a.ptr192), !dbg !324
  %r.nat194 = ptrtoint ptr %call193 to i64, !dbg !324
  %expr = alloca i64, align 8, !dbg !324
  store i64 %r.nat194, ptr %expr, align 8, !dbg !324
    #dbg_declare(ptr %expr, !292, !DIExpression(), !325)
  %e195 = load ptr, ptr %e, align 8, !dbg !326
  %v.i64196 = ptrtoint ptr %e195 to i64, !dbg !326
  %a.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !326
  %call198 = call i64 @pattern_pos(ptr %a.ptr197), !dbg !326
  %pos = alloca i64, align 8, !dbg !326
  store i64 %call198, ptr %pos, align 8, !dbg !326
    #dbg_declare(ptr %pos, !293, !DIExpression(), !327)
  %struct199 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !294
  %field200 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 0, !dbg !294
  store i64 %r.nat194, ptr %field200, align 8, !dbg !294
  %field201 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 1, !dbg !294
  store i64 %call198, ptr %field201, align 8, !dbg !294
  %struct.i64202 = ptrtoint ptr %struct199 to i64, !dbg !294
  %enum.ptr203 = call ptr @HirPattern.Literal(i64 %struct.i64202), !dbg !294
  %enum.i64204 = ptrtoint ptr %enum.ptr203 to i64, !dbg !294
  ret i64 %enum.i64204, !dbg !294
}

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @MatchArm.__field_get_arrow_pos(i64)

declare i64 @Lowerer.restore_scope(i64, i64)

declare ptr @HirExpr.Match(i64)

declare i64 @MatchExpr.__field_get_pos(i64)

declare i64 @ClosureExpr.__field_get_params(i64)

declare i64 @ClosureParam.__field_get_name(i64)

declare i64 @ClosureParam.__field_get_pos(i64)

declare i64 @Lowerer.register_binding(i64, i64, i64)

declare i64 @ClosureExpr.__field_get_body(i64)

declare ptr @HirExpr.Closure(i64)

declare i64 @ClosureExpr.__field_get_pos(i64)

declare i64 @PropagateExpr.__field_get_x(i64)

declare ptr @HirPattern.Ident(i64)

declare i64 @PropagateExpr.__field_get_pos(i64)

declare ptr @HirPattern.Variant(i64)

declare i64 @hir_ident(i64, i64, i64, i64)

declare ptr @HirStmt.Return(i64)

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare i64 @FallbackExpr.__field_get_is_or(i64)

define i64 @Lowerer.build_option_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !328 {
entry:
  %self = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %self, align 8, !dbg !178
  %inner = alloca ptr, align 8, !dbg !178
  store i64 %1, ptr %inner, align 8, !dbg !178
  %default_expr = alloca ptr, align 8, !dbg !178
  store i64 %2, ptr %default_expr, align 8, !dbg !178
  %pos = alloca i64, align 8, !dbg !178
  store i64 %3, ptr %pos, align 8, !dbg !178
  %self1 = load i64, ptr %self, align 8, !dbg !336
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !336
  %val_id = alloca i64, align 8, !dbg !336
  store i64 %call, ptr %val_id, align 8, !dbg !336
    #dbg_declare(ptr %val_id, !330, !DIExpression(), !337)
  %some_inner = alloca i64, align 8, !dbg !338
  %call2 = call i64 @List.new(), !dbg !338
  store i64 %call2, ptr %some_inner, align 8, !dbg !338
    #dbg_declare(ptr %some_inner, !331, !DIExpression(), !339)
  %some_inner3 = load i64, ptr %some_inner, align 8, !dbg !338
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !338
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !338
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !338
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !338
  store i64 %call, ptr %field4, align 8, !dbg !338
  %pos5 = load i64, ptr %pos, align 8, !dbg !338
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !338
  store i64 %pos5, ptr %field6, align 8, !dbg !338
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !338
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !338
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !338
  %call7 = call i64 @List.push(i64 %some_inner3, i64 %enum.i64), !dbg !338
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !340
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !340
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !340
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !340
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !340
  %pos11 = load i64, ptr %pos, align 8, !dbg !340
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !340
  store i64 %pos11, ptr %field12, align 8, !dbg !340
  %some_inner13 = load i64, ptr %some_inner, align 8, !dbg !340
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !340
  store i64 %some_inner13, ptr %field14, align 8, !dbg !340
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !340
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !340
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !340
  %some_pat = alloca i64, align 8, !dbg !340
  store i64 %enum.i6417, ptr %some_pat, align 8, !dbg !340
    #dbg_declare(ptr %some_pat, !332, !DIExpression(), !341)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !342
  %pos18 = load i64, ptr %pos, align 8, !dbg !342
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !342
  %some_body = alloca i64, align 8, !dbg !342
  store i64 %call19, ptr %some_body, align 8, !dbg !342
    #dbg_declare(ptr %some_body, !333, !DIExpression(), !343)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !344
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !344
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !344
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !344
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !344
  %pos23 = load i64, ptr %pos, align 8, !dbg !344
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !344
  store i64 %pos23, ptr %field24, align 8, !dbg !344
  %call25 = call i64 @List.new(), !dbg !344
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !344
  store i64 %call25, ptr %field26, align 8, !dbg !344
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !344
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !344
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !344
  %none_pat = alloca i64, align 8, !dbg !344
  store i64 %enum.i6429, ptr %none_pat, align 8, !dbg !344
    #dbg_declare(ptr %none_pat, !334, !DIExpression(), !345)
  %arms = alloca i64, align 8, !dbg !346
  %call30 = call i64 @List.new(), !dbg !346
  store i64 %call30, ptr %arms, align 8, !dbg !346
    #dbg_declare(ptr %arms, !335, !DIExpression(), !347)
  %arms31 = load i64, ptr %arms, align 8, !dbg !346
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !346
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !346
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !346
  %pos34 = load i64, ptr %pos, align 8, !dbg !346
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !346
  store i64 %pos34, ptr %field35, align 8, !dbg !346
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !346
  store i64 %call19, ptr %field36, align 8, !dbg !346
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !346
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !346
  %arms39 = load i64, ptr %arms, align 8, !dbg !346
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !346
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !346
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !346
  %pos42 = load i64, ptr %pos, align 8, !dbg !346
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !346
  store i64 %pos42, ptr %field43, align 8, !dbg !346
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !346
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !346
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !346
  store i64 %v.i64, ptr %field45, align 8, !dbg !346
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !346
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !346
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !348
  %pos49 = load i64, ptr %pos, align 8, !dbg !348
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !348
  store i64 %pos49, ptr %field50, align 8, !dbg !348
  %inner51 = load ptr, ptr %inner, align 8, !dbg !348
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !348
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !348
  store i64 %v.i6452, ptr %field53, align 8, !dbg !348
  %arms54 = load i64, ptr %arms, align 8, !dbg !348
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !348
  store i64 %arms54, ptr %field55, align 8, !dbg !348
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !348
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !348
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !348
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !348
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !348
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !348
  ret i64 %enum.i6460, !dbg !348
}

declare i64 @FallbackExpr.__field_get_op_pos(i64)

define i64 @Lowerer.build_result_fallback_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !254 {
entry:
  %self = alloca ptr, align 8, !dbg !348
  store ptr %0, ptr %self, align 8, !dbg !348
  %inner = alloca ptr, align 8, !dbg !348
  store i64 %1, ptr %inner, align 8, !dbg !348
  %default_expr = alloca ptr, align 8, !dbg !348
  store i64 %2, ptr %default_expr, align 8, !dbg !348
  %pos = alloca i64, align 8, !dbg !348
  store i64 %3, ptr %pos, align 8, !dbg !348
  %self1 = load i64, ptr %self, align 8, !dbg !349
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !349
  %ok_id = alloca i64, align 8, !dbg !349
  store i64 %call, ptr %ok_id, align 8, !dbg !349
    #dbg_declare(ptr %ok_id, !256, !DIExpression(), !350)
  %ok_inner = alloca i64, align 8, !dbg !351
  %call2 = call i64 @List.new(), !dbg !351
  store i64 %call2, ptr %ok_inner, align 8, !dbg !351
    #dbg_declare(ptr %ok_inner, !257, !DIExpression(), !352)
  %ok_inner3 = load i64, ptr %ok_inner, align 8, !dbg !351
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !351
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !351
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !351
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !351
  store i64 %call, ptr %field4, align 8, !dbg !351
  %pos5 = load i64, ptr %pos, align 8, !dbg !351
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !351
  store i64 %pos5, ptr %field6, align 8, !dbg !351
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !351
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !351
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !351
  %call7 = call i64 @List.push(i64 %ok_inner3, i64 %enum.i64), !dbg !351
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !353
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !353
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !353
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !353
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !353
  %pos11 = load i64, ptr %pos, align 8, !dbg !353
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !353
  store i64 %pos11, ptr %field12, align 8, !dbg !353
  %ok_inner13 = load i64, ptr %ok_inner, align 8, !dbg !353
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !353
  store i64 %ok_inner13, ptr %field14, align 8, !dbg !353
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !353
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !353
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !353
  %ok_pat = alloca i64, align 8, !dbg !353
  store i64 %enum.i6417, ptr %ok_pat, align 8, !dbg !353
    #dbg_declare(ptr %ok_pat, !258, !DIExpression(), !354)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !355
  %pos18 = load i64, ptr %pos, align 8, !dbg !355
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !355
  %ok_body = alloca i64, align 8, !dbg !355
  store i64 %call19, ptr %ok_body, align 8, !dbg !355
    #dbg_declare(ptr %ok_body, !259, !DIExpression(), !356)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !357
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !357
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !357
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !357
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !357
  %pos23 = load i64, ptr %pos, align 8, !dbg !357
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !357
  store i64 %pos23, ptr %field24, align 8, !dbg !357
  %call25 = call i64 @List.new(), !dbg !357
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !357
  store i64 %call25, ptr %field26, align 8, !dbg !357
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !357
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !357
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !357
  %err_pat = alloca i64, align 8, !dbg !357
  store i64 %enum.i6429, ptr %err_pat, align 8, !dbg !357
    #dbg_declare(ptr %err_pat, !260, !DIExpression(), !358)
  %arms = alloca i64, align 8, !dbg !359
  %call30 = call i64 @List.new(), !dbg !359
  store i64 %call30, ptr %arms, align 8, !dbg !359
    #dbg_declare(ptr %arms, !261, !DIExpression(), !360)
  %arms31 = load i64, ptr %arms, align 8, !dbg !359
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !359
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !359
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !359
  %pos34 = load i64, ptr %pos, align 8, !dbg !359
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !359
  store i64 %pos34, ptr %field35, align 8, !dbg !359
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !359
  store i64 %call19, ptr %field36, align 8, !dbg !359
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !359
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !359
  %arms39 = load i64, ptr %arms, align 8, !dbg !359
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !359
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !359
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !359
  %pos42 = load i64, ptr %pos, align 8, !dbg !359
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !359
  store i64 %pos42, ptr %field43, align 8, !dbg !359
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !359
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !359
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !359
  store i64 %v.i64, ptr %field45, align 8, !dbg !359
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !359
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !359
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %pos49 = load i64, ptr %pos, align 8, !dbg !253
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !253
  store i64 %pos49, ptr %field50, align 8, !dbg !253
  %inner51 = load ptr, ptr %inner, align 8, !dbg !253
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !253
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !253
  store i64 %v.i6452, ptr %field53, align 8, !dbg !253
  %arms54 = load i64, ptr %arms, align 8, !dbg !253
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !253
  store i64 %arms54, ptr %field55, align 8, !dbg !253
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !253
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !253
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !253
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !253
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !253
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !253
  ret i64 %enum.i6460, !dbg !253
}

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @TokenKind.DotDot()

declare i64 @RangeExpr.__field_get_pos(i64)

declare i64 @str_eq(ptr, ptr)

declare ptr @HirPattern.Wildcard(i64)

declare ptr @HirPattern.Literal(i64)

define i64 @Lowerer.lower_variant_pattern(ptr %0, ptr %1) !dbg !361 {
entry:
  %self = alloca ptr, align 8, !dbg !294
  store ptr %0, ptr %self, align 8, !dbg !294
  %c = alloca ptr, align 8, !dbg !294
  store ptr %1, ptr %c, align 8, !dbg !294
  %enum_name = alloca ptr, align 8, !dbg !367
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !367
    #dbg_declare(ptr %enum_name, !363, !DIExpression(), !368)
  %variant_name = alloca ptr, align 8, !dbg !369
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !369
    #dbg_declare(ptr %variant_name, !364, !DIExpression(), !370)
  %pos = alloca i64, align 8, !dbg !371
  %c1 = load i64, ptr %c, align 8, !dbg !371
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !371
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !371
  store i64 %fget, ptr %pos, align 8, !dbg !371
    #dbg_declare(ptr %pos, !365, !DIExpression(), !372)
  %c2 = load i64, ptr %c, align 8, !dbg !371
  %xm.ptr3 = inttoptr i64 %c2 to ptr, !dbg !371
  %fget4 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr3), !dbg !371
  %match.res = alloca i64, align 8, !dbg !371
  store i64 0, ptr %match.res, align 8, !dbg !371
  %is.null = icmp eq i64 %fget4, 0, !dbg !371
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !371

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget4 to ptr, !dbg !371
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !371
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !371
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !371
  br label %tag.done, !dbg !371

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget4, 255, !dbg !371
  br label %tag.done, !dbg !371

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !371
  %ctor.ptr = call ptr @Expr.Field(), !dbg !371
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !371
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !371
  %ctag = zext i8 %ctag.i8 to i64, !dbg !371
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !371
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !371

match.end:                                        ; preds = %match.arm50, %match.arm36, %match.end22
  %match.val51 = load i64, ptr %match.res, align 8, !dbg !373
  %inner = alloca i64, align 8, !dbg !374
  %call = call i64 @List.new(), !dbg !374
  store i64 %call, ptr %inner, align 8, !dbg !374
    #dbg_declare(ptr %inner, !366, !DIExpression(), !375)
  %c52 = load i64, ptr %c, align 8, !dbg !376
  %xm.ptr53 = inttoptr i64 %c52 to ptr, !dbg !376
  %fget54 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr53), !dbg !376
  %len = call i64 @List.len(i64 %fget54), !dbg !376
  %__iter_i = alloca i64, align 8, !dbg !376
  %arg = alloca i64, align 8, !dbg !376
  store i64 0, ptr %__iter_i, align 8, !dbg !376
  br label %iter.cond, !dbg !376

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget4 to ptr, !dbg !371
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !371
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !371
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !377
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !377
  store i64 %fget6, ptr %variant_name, align 8, !dbg !377
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !378
  %fget8 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr7), !dbg !378
  store i64 %fget8, ptr %pos, align 8, !dbg !378
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !378
  %fget10 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr9), !dbg !378
  %match.res11 = alloca i64, align 8, !dbg !378
  store i64 0, ptr %match.res11, align 8, !dbg !378
  %is.null12 = icmp eq i64 %fget10, 0, !dbg !378
  br i1 %is.null12, label %tag.null14, label %tag.gep13, !dbg !378

match.next:                                       ; preds = %tag.done
  %ctor.ptr37 = call ptr @Expr.Ident(), !dbg !379
  %ctag.ptr38 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr37, i32 0, i32 0, !dbg !379
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !379
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !379
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !379
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !379

tag.gep13:                                        ; preds = %match.arm
  %subj.ptr16 = inttoptr i64 %fget10 to ptr, !dbg !378
  %tag.ptr17 = getelementptr inbounds nuw %Expr, ptr %subj.ptr16, i32 0, i32 0, !dbg !378
  %tag.i818 = load i8, ptr %tag.ptr17, align 1, !dbg !378
  %tag.ext19 = zext i8 %tag.i818 to i64, !dbg !378
  br label %tag.done15, !dbg !378

tag.null14:                                       ; preds = %match.arm
  %tag.mask20 = and i64 %fget10, 255, !dbg !378
  br label %tag.done15, !dbg !378

tag.done15:                                       ; preds = %tag.null14, %tag.gep13
  %tag21 = phi i64 [ %tag.ext19, %tag.gep13 ], [ %tag.mask20, %tag.null14 ], !dbg !378
  %ctor.ptr24 = call ptr @Expr.Ident(), !dbg !378
  %ctag.ptr25 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr24, i32 0, i32 0, !dbg !378
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !378
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !378
  %match.cmp28 = icmp eq i64 %tag21, %ctag27, !dbg !378
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !378

match.end22:                                      ; preds = %match.arm35, %match.arm23
  %match.val = load i64, ptr %match.res11, align 8, !dbg !379
  store i64 %match.val, ptr %match.res, align 8, !dbg !379
  br label %match.end, !dbg !379

match.arm23:                                      ; preds = %tag.done15
  %subj.ptr230 = inttoptr i64 %fget10 to ptr, !dbg !378
  %pay.ptr31 = getelementptr inbounds nuw %Expr, ptr %subj.ptr230, i32 0, i32 1, !dbg !378
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !378
  %xm.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !380
  %fget34 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr33), !dbg !380
  store i64 %fget34, ptr %enum_name, align 8, !dbg !380
  store i64 %fget34, ptr %match.res11, align 8, !dbg !380
  br label %match.end22, !dbg !380

match.next29:                                     ; preds = %tag.done15
  br label %match.arm35, !dbg !380

match.arm35:                                      ; preds = %match.next29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !379
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %match.res11, align 8, !dbg !379
  br label %match.end22, !dbg !379

match.arm36:                                      ; preds = %match.next
  %subj.ptr243 = inttoptr i64 %fget4 to ptr, !dbg !379
  %pay.ptr44 = getelementptr inbounds nuw %Expr, ptr %subj.ptr243, i32 0, i32 1, !dbg !379
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !379
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !381
  %fget47 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr46), !dbg !381
  store i64 %fget47, ptr %variant_name, align 8, !dbg !381
  %xm.ptr48 = inttoptr i64 %payload45 to ptr, !dbg !382
  %fget49 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr48), !dbg !382
  store i64 %fget49, ptr %pos, align 8, !dbg !382
  store i64 %fget49, ptr %match.res, align 8, !dbg !382
  br label %match.end, !dbg !382

match.next42:                                     ; preds = %match.next
  br label %match.arm50, !dbg !382

match.arm50:                                      ; preds = %match.next42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !383
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !373
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !373
  br label %match.end, !dbg !373

iter.cond:                                        ; preds = %iter.inc, %match.end
  %i = load i64, ptr %__iter_i, align 8, !dbg !376
  %cmp = icmp slt i64 %i, %len, !dbg !376
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !376

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !376
  %elem = call i64 @List.__index(i64 %fget54, i64 %i.cur), !dbg !376
  store i64 %elem, ptr %arg, align 8, !dbg !376
  %inner55 = load i64, ptr %inner, align 8, !dbg !376
  %self56 = load i64, ptr %self, align 8, !dbg !376
  %arg57 = load i64, ptr %arg, align 8, !dbg !376
  %a.ptr = inttoptr i64 %self56 to ptr, !dbg !376
  %a.ptr58 = inttoptr i64 %arg57 to ptr, !dbg !376
  %call59 = call ptr @Lowerer.lower_pattern(ptr %a.ptr, ptr %a.ptr58), !dbg !376
  %r.nat = ptrtoint ptr %call59 to i64, !dbg !376
  %call60 = call i64 @List.push(i64 %inner55, i64 %r.nat), !dbg !376
  br label %iter.inc, !dbg !376

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !376
  %i.next = add i64 %i.inc, 1, !dbg !376
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !376
  br label %iter.cond, !dbg !376

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !384
  %enum_name61 = load ptr, ptr %enum_name, align 8, !dbg !384
  %v.i64 = ptrtoint ptr %enum_name61 to i64, !dbg !384
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !384
  store i64 %v.i64, ptr %field, align 8, !dbg !384
  %variant_name62 = load ptr, ptr %variant_name, align 8, !dbg !384
  %v.i6463 = ptrtoint ptr %variant_name62 to i64, !dbg !384
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !384
  store i64 %v.i6463, ptr %field64, align 8, !dbg !384
  %pos65 = load i64, ptr %pos, align 8, !dbg !384
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !384
  store i64 %pos65, ptr %field66, align 8, !dbg !384
  %inner67 = load i64, ptr %inner, align 8, !dbg !384
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !384
  store i64 %inner67, ptr %field68, align 8, !dbg !384
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !384
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !384
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !384
  ret i64 %enum.i64, !dbg !384
}

define i64 @Lowerer.lower_field_pattern(ptr %0, ptr %1) !dbg !385 {
entry:
  %self = alloca ptr, align 8, !dbg !384
  store ptr %0, ptr %self, align 8, !dbg !384
  %f = alloca ptr, align 8, !dbg !384
  store ptr %1, ptr %f, align 8, !dbg !384
  %enum_name = alloca ptr, align 8, !dbg !388
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !388
    #dbg_declare(ptr %enum_name, !387, !DIExpression(), !389)
  %f1 = load i64, ptr %f, align 8, !dbg !388
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !388
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !388
  %match.res = alloca i64, align 8, !dbg !388
  store i64 0, ptr %match.res, align 8, !dbg !388
  %is.null = icmp eq i64 %fget, 0, !dbg !388
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !388

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !388
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !388
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !388
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !388
  br label %tag.done, !dbg !388

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !388
  br label %tag.done, !dbg !388

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !388
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !388
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !388
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !388
  %ctag = zext i8 %ctag.i8 to i64, !dbg !388
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !388
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !388

match.end:                                        ; preds = %match.arm4, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !390
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !391
  %enum_name5 = load ptr, ptr %enum_name, align 8, !dbg !391
  %v.i64 = ptrtoint ptr %enum_name5 to i64, !dbg !391
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !391
  store i64 %v.i64, ptr %field, align 8, !dbg !391
  %f6 = load i64, ptr %f, align 8, !dbg !391
  %xm.ptr7 = inttoptr i64 %f6 to ptr, !dbg !391
  %fget8 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr7), !dbg !391
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !391
  store i64 %fget8, ptr %field9, align 8, !dbg !391
  %f10 = load i64, ptr %f, align 8, !dbg !391
  %xm.ptr11 = inttoptr i64 %f10 to ptr, !dbg !391
  %fget12 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr11), !dbg !391
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !391
  store i64 %fget12, ptr %field13, align 8, !dbg !391
  %call = call i64 @List.new(), !dbg !391
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !391
  store i64 %call, ptr %field14, align 8, !dbg !391
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !391
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !391
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !391
  ret i64 %enum.i64, !dbg !391

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !388
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !388
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !388
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !392
  %fget3 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr2), !dbg !392
  store i64 %fget3, ptr %enum_name, align 8, !dbg !392
  store i64 %fget3, ptr %match.res, align 8, !dbg !392
  br label %match.end, !dbg !392

match.next:                                       ; preds = %tag.done
  br label %match.arm4, !dbg !392

match.arm4:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !390
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !390
  br label %match.end, !dbg !390
}

define internal i64 @pattern_pos(ptr %0) !dbg !393 {
entry:
  %e = alloca ptr, align 8, !dbg !391
  store ptr %0, ptr %e, align 8, !dbg !391
  %e1 = load ptr, ptr %e, align 8, !dbg !391
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !391
  %match.res = alloca i64, align 8, !dbg !391
  store i64 0, ptr %match.res, align 8, !dbg !391
  %is.null = icmp eq i64 %v.i64, 0, !dbg !391
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !391

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !391
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !391
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !391
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !391
  br label %tag.done, !dbg !391

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !391
  br label %tag.done, !dbg !391

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !391
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !391
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !391
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !391
  %ctag = zext i8 %ctag.i8 to i64, !dbg !391
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !391
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !391

match.end:                                        ; preds = %match.next247
  %match.val = load i64, ptr %match.res, align 8, !dbg !394
  ret i64 %match.val, !dbg !394

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !391
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !391
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !391
  %call = call i64 @IdentExpr.__field_get_pos(i64 %payload), !dbg !395
  ret i64 %call, !dbg !395

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.IntLit(), !dbg !395
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !395
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !395
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !395
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !395
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !395

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !395
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !395
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !395
  %call12 = call i64 @IntLitExpr.__field_get_pos(i64 %payload11), !dbg !396
  ret i64 %call12, !dbg !396

match.next8:                                      ; preds = %match.next
  %ctor.ptr14 = call ptr @Expr.FloatLit(), !dbg !396
  %ctag.ptr15 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr14, i32 0, i32 0, !dbg !396
  %ctag.i816 = load i8, ptr %ctag.ptr15, align 1, !dbg !396
  %ctag17 = zext i8 %ctag.i816 to i64, !dbg !396
  %match.cmp18 = icmp eq i64 %tag, %ctag17, !dbg !396
  br i1 %match.cmp18, label %match.arm13, label %match.next19, !dbg !396

match.arm13:                                      ; preds = %match.next8
  %subj.ptr220 = inttoptr i64 %v.i64 to ptr, !dbg !396
  %pay.ptr21 = getelementptr inbounds nuw %Expr, ptr %subj.ptr220, i32 0, i32 1, !dbg !396
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !396
  %call23 = call i64 @FloatLitExpr.__field_get_pos(i64 %payload22), !dbg !397
  ret i64 %call23, !dbg !397

match.next19:                                     ; preds = %match.next8
  %ctor.ptr25 = call ptr @Expr.StringLit(), !dbg !397
  %ctag.ptr26 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr25, i32 0, i32 0, !dbg !397
  %ctag.i827 = load i8, ptr %ctag.ptr26, align 1, !dbg !397
  %ctag28 = zext i8 %ctag.i827 to i64, !dbg !397
  %match.cmp29 = icmp eq i64 %tag, %ctag28, !dbg !397
  br i1 %match.cmp29, label %match.arm24, label %match.next30, !dbg !397

match.arm24:                                      ; preds = %match.next19
  %subj.ptr231 = inttoptr i64 %v.i64 to ptr, !dbg !397
  %pay.ptr32 = getelementptr inbounds nuw %Expr, ptr %subj.ptr231, i32 0, i32 1, !dbg !397
  %payload33 = load i64, ptr %pay.ptr32, align 8, !dbg !397
  %call34 = call i64 @StringLitExpr.__field_get_pos(i64 %payload33), !dbg !398
  ret i64 %call34, !dbg !398

match.next30:                                     ; preds = %match.next19
  %ctor.ptr36 = call ptr @Expr.BoolLit(), !dbg !398
  %ctag.ptr37 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr36, i32 0, i32 0, !dbg !398
  %ctag.i838 = load i8, ptr %ctag.ptr37, align 1, !dbg !398
  %ctag39 = zext i8 %ctag.i838 to i64, !dbg !398
  %match.cmp40 = icmp eq i64 %tag, %ctag39, !dbg !398
  br i1 %match.cmp40, label %match.arm35, label %match.next41, !dbg !398

match.arm35:                                      ; preds = %match.next30
  %subj.ptr242 = inttoptr i64 %v.i64 to ptr, !dbg !398
  %pay.ptr43 = getelementptr inbounds nuw %Expr, ptr %subj.ptr242, i32 0, i32 1, !dbg !398
  %payload44 = load i64, ptr %pay.ptr43, align 8, !dbg !398
  %call45 = call i64 @BoolLitExpr.__field_get_pos(i64 %payload44), !dbg !399
  ret i64 %call45, !dbg !399

match.next41:                                     ; preds = %match.next30
  %ctor.ptr47 = call ptr @Expr.Binary(), !dbg !399
  %ctag.ptr48 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr47, i32 0, i32 0, !dbg !399
  %ctag.i849 = load i8, ptr %ctag.ptr48, align 1, !dbg !399
  %ctag50 = zext i8 %ctag.i849 to i64, !dbg !399
  %match.cmp51 = icmp eq i64 %tag, %ctag50, !dbg !399
  br i1 %match.cmp51, label %match.arm46, label %match.next52, !dbg !399

match.arm46:                                      ; preds = %match.next41
  %subj.ptr253 = inttoptr i64 %v.i64 to ptr, !dbg !399
  %pay.ptr54 = getelementptr inbounds nuw %Expr, ptr %subj.ptr253, i32 0, i32 1, !dbg !399
  %payload55 = load i64, ptr %pay.ptr54, align 8, !dbg !399
  %xm.ptr = inttoptr i64 %payload55 to ptr, !dbg !400
  %fget = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr), !dbg !400
  ret i64 %fget, !dbg !400

match.next52:                                     ; preds = %match.next41
  %ctor.ptr57 = call ptr @Expr.Unary(), !dbg !400
  %ctag.ptr58 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr57, i32 0, i32 0, !dbg !400
  %ctag.i859 = load i8, ptr %ctag.ptr58, align 1, !dbg !400
  %ctag60 = zext i8 %ctag.i859 to i64, !dbg !400
  %match.cmp61 = icmp eq i64 %tag, %ctag60, !dbg !400
  br i1 %match.cmp61, label %match.arm56, label %match.next62, !dbg !400

match.arm56:                                      ; preds = %match.next52
  %subj.ptr263 = inttoptr i64 %v.i64 to ptr, !dbg !400
  %pay.ptr64 = getelementptr inbounds nuw %Expr, ptr %subj.ptr263, i32 0, i32 1, !dbg !400
  %payload65 = load i64, ptr %pay.ptr64, align 8, !dbg !400
  %xm.ptr66 = inttoptr i64 %payload65 to ptr, !dbg !401
  %fget67 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr66), !dbg !401
  ret i64 %fget67, !dbg !401

match.next62:                                     ; preds = %match.next52
  %ctor.ptr69 = call ptr @Expr.Call(), !dbg !401
  %ctag.ptr70 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr69, i32 0, i32 0, !dbg !401
  %ctag.i871 = load i8, ptr %ctag.ptr70, align 1, !dbg !401
  %ctag72 = zext i8 %ctag.i871 to i64, !dbg !401
  %match.cmp73 = icmp eq i64 %tag, %ctag72, !dbg !401
  br i1 %match.cmp73, label %match.arm68, label %match.next74, !dbg !401

match.arm68:                                      ; preds = %match.next62
  %subj.ptr275 = inttoptr i64 %v.i64 to ptr, !dbg !401
  %pay.ptr76 = getelementptr inbounds nuw %Expr, ptr %subj.ptr275, i32 0, i32 1, !dbg !401
  %payload77 = load i64, ptr %pay.ptr76, align 8, !dbg !401
  %xm.ptr78 = inttoptr i64 %payload77 to ptr, !dbg !402
  %fget79 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr78), !dbg !402
  ret i64 %fget79, !dbg !402

match.next74:                                     ; preds = %match.next62
  %ctor.ptr81 = call ptr @Expr.Field(), !dbg !402
  %ctag.ptr82 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr81, i32 0, i32 0, !dbg !402
  %ctag.i883 = load i8, ptr %ctag.ptr82, align 1, !dbg !402
  %ctag84 = zext i8 %ctag.i883 to i64, !dbg !402
  %match.cmp85 = icmp eq i64 %tag, %ctag84, !dbg !402
  br i1 %match.cmp85, label %match.arm80, label %match.next86, !dbg !402

match.arm80:                                      ; preds = %match.next74
  %subj.ptr287 = inttoptr i64 %v.i64 to ptr, !dbg !402
  %pay.ptr88 = getelementptr inbounds nuw %Expr, ptr %subj.ptr287, i32 0, i32 1, !dbg !402
  %payload89 = load i64, ptr %pay.ptr88, align 8, !dbg !402
  %xm.ptr90 = inttoptr i64 %payload89 to ptr, !dbg !403
  %fget91 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr90), !dbg !403
  ret i64 %fget91, !dbg !403

match.next86:                                     ; preds = %match.next74
  %ctor.ptr93 = call ptr @Expr.Index(), !dbg !403
  %ctag.ptr94 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr93, i32 0, i32 0, !dbg !403
  %ctag.i895 = load i8, ptr %ctag.ptr94, align 1, !dbg !403
  %ctag96 = zext i8 %ctag.i895 to i64, !dbg !403
  %match.cmp97 = icmp eq i64 %tag, %ctag96, !dbg !403
  br i1 %match.cmp97, label %match.arm92, label %match.next98, !dbg !403

match.arm92:                                      ; preds = %match.next86
  %subj.ptr299 = inttoptr i64 %v.i64 to ptr, !dbg !403
  %pay.ptr100 = getelementptr inbounds nuw %Expr, ptr %subj.ptr299, i32 0, i32 1, !dbg !403
  %payload101 = load i64, ptr %pay.ptr100, align 8, !dbg !403
  %xm.ptr102 = inttoptr i64 %payload101 to ptr, !dbg !404
  %fget103 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr102), !dbg !404
  ret i64 %fget103, !dbg !404

match.next98:                                     ; preds = %match.next86
  %ctor.ptr105 = call ptr @Expr.Propagate(), !dbg !404
  %ctag.ptr106 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr105, i32 0, i32 0, !dbg !404
  %ctag.i8107 = load i8, ptr %ctag.ptr106, align 1, !dbg !404
  %ctag108 = zext i8 %ctag.i8107 to i64, !dbg !404
  %match.cmp109 = icmp eq i64 %tag, %ctag108, !dbg !404
  br i1 %match.cmp109, label %match.arm104, label %match.next110, !dbg !404

match.arm104:                                     ; preds = %match.next98
  %subj.ptr2111 = inttoptr i64 %v.i64 to ptr, !dbg !404
  %pay.ptr112 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2111, i32 0, i32 1, !dbg !404
  %payload113 = load i64, ptr %pay.ptr112, align 8, !dbg !404
  %call114 = call i64 @PropagateExpr.__field_get_pos(i64 %payload113), !dbg !405
  ret i64 %call114, !dbg !405

match.next110:                                    ; preds = %match.next98
  %ctor.ptr116 = call ptr @Expr.Fallback(), !dbg !405
  %ctag.ptr117 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr116, i32 0, i32 0, !dbg !405
  %ctag.i8118 = load i8, ptr %ctag.ptr117, align 1, !dbg !405
  %ctag119 = zext i8 %ctag.i8118 to i64, !dbg !405
  %match.cmp120 = icmp eq i64 %tag, %ctag119, !dbg !405
  br i1 %match.cmp120, label %match.arm115, label %match.next121, !dbg !405

match.arm115:                                     ; preds = %match.next110
  %subj.ptr2122 = inttoptr i64 %v.i64 to ptr, !dbg !405
  %pay.ptr123 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2122, i32 0, i32 1, !dbg !405
  %payload124 = load i64, ptr %pay.ptr123, align 8, !dbg !405
  %xm.ptr125 = inttoptr i64 %payload124 to ptr, !dbg !406
  %fget126 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr125), !dbg !406
  ret i64 %fget126, !dbg !406

match.next121:                                    ; preds = %match.next110
  %ctor.ptr128 = call ptr @Expr.StructLiteral(), !dbg !406
  %ctag.ptr129 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr128, i32 0, i32 0, !dbg !406
  %ctag.i8130 = load i8, ptr %ctag.ptr129, align 1, !dbg !406
  %ctag131 = zext i8 %ctag.i8130 to i64, !dbg !406
  %match.cmp132 = icmp eq i64 %tag, %ctag131, !dbg !406
  br i1 %match.cmp132, label %match.arm127, label %match.next133, !dbg !406

match.arm127:                                     ; preds = %match.next121
  %subj.ptr2134 = inttoptr i64 %v.i64 to ptr, !dbg !406
  %pay.ptr135 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2134, i32 0, i32 1, !dbg !406
  %payload136 = load i64, ptr %pay.ptr135, align 8, !dbg !406
  %xm.ptr137 = inttoptr i64 %payload136 to ptr, !dbg !407
  %fget138 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr137), !dbg !407
  ret i64 %fget138, !dbg !407

match.next133:                                    ; preds = %match.next121
  %ctor.ptr140 = call ptr @Expr.ArrayLiteral(), !dbg !407
  %ctag.ptr141 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr140, i32 0, i32 0, !dbg !407
  %ctag.i8142 = load i8, ptr %ctag.ptr141, align 1, !dbg !407
  %ctag143 = zext i8 %ctag.i8142 to i64, !dbg !407
  %match.cmp144 = icmp eq i64 %tag, %ctag143, !dbg !407
  br i1 %match.cmp144, label %match.arm139, label %match.next145, !dbg !407

match.arm139:                                     ; preds = %match.next133
  %subj.ptr2146 = inttoptr i64 %v.i64 to ptr, !dbg !407
  %pay.ptr147 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2146, i32 0, i32 1, !dbg !407
  %payload148 = load i64, ptr %pay.ptr147, align 8, !dbg !407
  %xm.ptr149 = inttoptr i64 %payload148 to ptr, !dbg !408
  %fget150 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr149), !dbg !408
  ret i64 %fget150, !dbg !408

match.next145:                                    ; preds = %match.next133
  %ctor.ptr152 = call ptr @Expr.If(), !dbg !408
  %ctag.ptr153 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr152, i32 0, i32 0, !dbg !408
  %ctag.i8154 = load i8, ptr %ctag.ptr153, align 1, !dbg !408
  %ctag155 = zext i8 %ctag.i8154 to i64, !dbg !408
  %match.cmp156 = icmp eq i64 %tag, %ctag155, !dbg !408
  br i1 %match.cmp156, label %match.arm151, label %match.next157, !dbg !408

match.arm151:                                     ; preds = %match.next145
  %subj.ptr2158 = inttoptr i64 %v.i64 to ptr, !dbg !408
  %pay.ptr159 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2158, i32 0, i32 1, !dbg !408
  %payload160 = load i64, ptr %pay.ptr159, align 8, !dbg !408
  %call161 = call i64 @IfExpr.__field_get_pos(i64 %payload160), !dbg !409
  ret i64 %call161, !dbg !409

match.next157:                                    ; preds = %match.next145
  %ctor.ptr163 = call ptr @Expr.Match(), !dbg !409
  %ctag.ptr164 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr163, i32 0, i32 0, !dbg !409
  %ctag.i8165 = load i8, ptr %ctag.ptr164, align 1, !dbg !409
  %ctag166 = zext i8 %ctag.i8165 to i64, !dbg !409
  %match.cmp167 = icmp eq i64 %tag, %ctag166, !dbg !409
  br i1 %match.cmp167, label %match.arm162, label %match.next168, !dbg !409

match.arm162:                                     ; preds = %match.next157
  %subj.ptr2169 = inttoptr i64 %v.i64 to ptr, !dbg !409
  %pay.ptr170 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2169, i32 0, i32 1, !dbg !409
  %payload171 = load i64, ptr %pay.ptr170, align 8, !dbg !409
  %call172 = call i64 @MatchExpr.__field_get_pos(i64 %payload171), !dbg !410
  ret i64 %call172, !dbg !410

match.next168:                                    ; preds = %match.next157
  %ctor.ptr174 = call ptr @Expr.Block(), !dbg !410
  %ctag.ptr175 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr174, i32 0, i32 0, !dbg !410
  %ctag.i8176 = load i8, ptr %ctag.ptr175, align 1, !dbg !410
  %ctag177 = zext i8 %ctag.i8176 to i64, !dbg !410
  %match.cmp178 = icmp eq i64 %tag, %ctag177, !dbg !410
  br i1 %match.cmp178, label %match.arm173, label %match.next179, !dbg !410

match.arm173:                                     ; preds = %match.next168
  %subj.ptr2180 = inttoptr i64 %v.i64 to ptr, !dbg !410
  %pay.ptr181 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2180, i32 0, i32 1, !dbg !410
  %payload182 = load i64, ptr %pay.ptr181, align 8, !dbg !410
  %a.ptr = inttoptr i64 %payload182 to ptr, !dbg !411
  %call183 = call i64 @block_lb_pos(ptr %a.ptr), !dbg !411
  ret i64 %call183, !dbg !411

match.next179:                                    ; preds = %match.next168
  %ctor.ptr185 = call ptr @Expr.Unsafe(), !dbg !411
  %ctag.ptr186 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr185, i32 0, i32 0, !dbg !411
  %ctag.i8187 = load i8, ptr %ctag.ptr186, align 1, !dbg !411
  %ctag188 = zext i8 %ctag.i8187 to i64, !dbg !411
  %match.cmp189 = icmp eq i64 %tag, %ctag188, !dbg !411
  br i1 %match.cmp189, label %match.arm184, label %match.next190, !dbg !411

match.arm184:                                     ; preds = %match.next179
  %subj.ptr2191 = inttoptr i64 %v.i64 to ptr, !dbg !411
  %pay.ptr192 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2191, i32 0, i32 1, !dbg !411
  %payload193 = load i64, ptr %pay.ptr192, align 8, !dbg !411
  %call194 = call i64 @UnsafeExpr.__field_get_pos(i64 %payload193), !dbg !412
  ret i64 %call194, !dbg !412

match.next190:                                    ; preds = %match.next179
  %ctor.ptr196 = call ptr @Expr.Range(), !dbg !412
  %ctag.ptr197 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr196, i32 0, i32 0, !dbg !412
  %ctag.i8198 = load i8, ptr %ctag.ptr197, align 1, !dbg !412
  %ctag199 = zext i8 %ctag.i8198 to i64, !dbg !412
  %match.cmp200 = icmp eq i64 %tag, %ctag199, !dbg !412
  br i1 %match.cmp200, label %match.arm195, label %match.next201, !dbg !412

match.arm195:                                     ; preds = %match.next190
  %subj.ptr2202 = inttoptr i64 %v.i64 to ptr, !dbg !412
  %pay.ptr203 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2202, i32 0, i32 1, !dbg !412
  %payload204 = load i64, ptr %pay.ptr203, align 8, !dbg !412
  %call205 = call i64 @RangeExpr.__field_get_pos(i64 %payload204), !dbg !413
  ret i64 %call205, !dbg !413

match.next201:                                    ; preds = %match.next190
  %ctor.ptr207 = call ptr @Expr.Closure(), !dbg !413
  %ctag.ptr208 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr207, i32 0, i32 0, !dbg !413
  %ctag.i8209 = load i8, ptr %ctag.ptr208, align 1, !dbg !413
  %ctag210 = zext i8 %ctag.i8209 to i64, !dbg !413
  %match.cmp211 = icmp eq i64 %tag, %ctag210, !dbg !413
  br i1 %match.cmp211, label %match.arm206, label %match.next212, !dbg !413

match.arm206:                                     ; preds = %match.next201
  %subj.ptr2213 = inttoptr i64 %v.i64 to ptr, !dbg !413
  %pay.ptr214 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2213, i32 0, i32 1, !dbg !413
  %payload215 = load i64, ptr %pay.ptr214, align 8, !dbg !413
  %call216 = call i64 @ClosureExpr.__field_get_pos(i64 %payload215), !dbg !414
  ret i64 %call216, !dbg !414

match.next212:                                    ; preds = %match.next201
  %ctor.ptr218 = call ptr @Expr.Slice(), !dbg !414
  %ctag.ptr219 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr218, i32 0, i32 0, !dbg !414
  %ctag.i8220 = load i8, ptr %ctag.ptr219, align 1, !dbg !414
  %ctag221 = zext i8 %ctag.i8220 to i64, !dbg !414
  %match.cmp222 = icmp eq i64 %tag, %ctag221, !dbg !414
  br i1 %match.cmp222, label %match.arm217, label %match.next223, !dbg !414

match.arm217:                                     ; preds = %match.next212
  %subj.ptr2224 = inttoptr i64 %v.i64 to ptr, !dbg !414
  %pay.ptr225 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2224, i32 0, i32 1, !dbg !414
  %payload226 = load i64, ptr %pay.ptr225, align 8, !dbg !414
  %xm.ptr227 = inttoptr i64 %payload226 to ptr, !dbg !415
  %fget228 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr227), !dbg !415
  ret i64 %fget228, !dbg !415

match.next223:                                    ; preds = %match.next212
  %ctor.ptr230 = call ptr @Expr.BitSlice(), !dbg !415
  %ctag.ptr231 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr230, i32 0, i32 0, !dbg !415
  %ctag.i8232 = load i8, ptr %ctag.ptr231, align 1, !dbg !415
  %ctag233 = zext i8 %ctag.i8232 to i64, !dbg !415
  %match.cmp234 = icmp eq i64 %tag, %ctag233, !dbg !415
  br i1 %match.cmp234, label %match.arm229, label %match.next235, !dbg !415

match.arm229:                                     ; preds = %match.next223
  %subj.ptr2236 = inttoptr i64 %v.i64 to ptr, !dbg !415
  %pay.ptr237 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2236, i32 0, i32 1, !dbg !415
  %payload238 = load i64, ptr %pay.ptr237, align 8, !dbg !415
  %xm.ptr239 = inttoptr i64 %payload238 to ptr, !dbg !416
  %fget240 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr239), !dbg !416
  ret i64 %fget240, !dbg !416

match.next235:                                    ; preds = %match.next223
  %ctor.ptr242 = call ptr @Expr.Spread(), !dbg !416
  %ctag.ptr243 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr242, i32 0, i32 0, !dbg !416
  %ctag.i8244 = load i8, ptr %ctag.ptr243, align 1, !dbg !416
  %ctag245 = zext i8 %ctag.i8244 to i64, !dbg !416
  %match.cmp246 = icmp eq i64 %tag, %ctag245, !dbg !416
  br i1 %match.cmp246, label %match.arm241, label %match.next247, !dbg !416

match.arm241:                                     ; preds = %match.next235
  %subj.ptr2248 = inttoptr i64 %v.i64 to ptr, !dbg !416
  %pay.ptr249 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2248, i32 0, i32 1, !dbg !416
  %payload250 = load i64, ptr %pay.ptr249, align 8, !dbg !416
  %call251 = call i64 @SpreadExpr.__field_get_pos(i64 %payload250), !dbg !417
  ret i64 %call251, !dbg !417

match.next247:                                    ; preds = %match.next235
  %ctor.ptr253 = call ptr @Expr.Await(), !dbg !417
  %ctag.ptr254 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr253, i32 0, i32 0, !dbg !417
  %ctag.i8255 = load i8, ptr %ctag.ptr254, align 1, !dbg !417
  %ctag256 = zext i8 %ctag.i8255 to i64, !dbg !417
  %match.cmp257 = icmp eq i64 %tag, %ctag256, !dbg !417
  br i1 %match.cmp257, label %match.arm252, label %match.end, !dbg !417

match.arm252:                                     ; preds = %match.next247
  %subj.ptr2258 = inttoptr i64 %v.i64 to ptr, !dbg !417
  %pay.ptr259 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2258, i32 0, i32 1, !dbg !417
  %payload260 = load i64, ptr %pay.ptr259, align 8, !dbg !417
  %call261 = call i64 @AwaitExpr.__field_get_pos(i64 %payload260), !dbg !394
  ret i64 %call261, !dbg !394
}

define internal i64 @block_lb_pos(ptr %0) !dbg !418 {
entry:
  %b = alloca ptr, align 8, !dbg !394
  store ptr %0, ptr %b, align 8, !dbg !394
  %b1 = load i64, ptr %b, align 8, !dbg !419
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !419
  %fget = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr), !dbg !419
  ret i64 %fget, !dbg !419
}

declare i64 @UnsafeExpr.__field_get_pos(i64)

declare i64 @AwaitExpr.__field_get_pos(i64)

declare i64 @Block.__field_get_lb_pos(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower_expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lowerer.lower_expr", linkageName: "Lowerer.lower_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11}
!6 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 52, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "body", scope: !2, file: !1, line: 56, type: !7)
!9 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 57, type: !7)
!10 = !DILocalVariable(name: "x_pos", scope: !2, file: !1, line: 69, type: !7)
!11 = !DILocalVariable(name: "inner", scope: !2, file: !1, line: 91, type: !7)
!12 = !DILocation(line: 92, column: 17, scope: !2)
!13 = !DILocation(line: 35, column: 32, scope: !2)
!14 = !DILocation(line: 36, column: 33, scope: !2)
!15 = !DILocation(line: 37, column: 35, scope: !2)
!16 = !DILocation(line: 38, column: 36, scope: !2)
!17 = !DILocation(line: 39, column: 34, scope: !2)
!18 = !DILocation(line: 40, column: 33, scope: !2)
!19 = !DILocation(line: 41, column: 32, scope: !2)
!20 = !DILocation(line: 42, column: 31, scope: !2)
!21 = !DILocation(line: 43, column: 32, scope: !2)
!22 = !DILocation(line: 44, column: 32, scope: !2)
!23 = !DILocation(line: 45, column: 36, scope: !2)
!24 = !DILocation(line: 46, column: 35, scope: !2)
!25 = !DILocation(line: 47, column: 40, scope: !2)
!26 = !DILocation(line: 48, column: 39, scope: !2)
!27 = !DILocation(line: 49, column: 29, scope: !2)
!28 = !DILocation(line: 50, column: 32, scope: !2)
!29 = !DILocation(line: 52, column: 17, scope: !2)
!30 = !DILocation(line: 52, scope: !2)
!31 = !DILocation(line: 53, column: 17, scope: !2)
!32 = !DILocation(line: 56, column: 17, scope: !2)
!33 = !DILocation(line: 56, scope: !2)
!34 = !DILocation(line: 57, column: 17, scope: !2)
!35 = !DILocation(line: 57, scope: !2)
!36 = !DILocation(line: 58, column: 17, scope: !2)
!37 = !DILocation(line: 60, column: 32, scope: !2)
!38 = !DILocation(line: 61, column: 34, scope: !2)
!39 = !DILocation(line: 65, column: 17, scope: !2)
!40 = !DILocation(line: 69, column: 17, scope: !2)
!41 = !DILocation(line: 69, scope: !2)
!42 = !DILocation(line: 71, column: 17, scope: !2)
!43 = !DILocation(line: 78, column: 17, scope: !2)
!44 = !DILocation(line: 91, column: 17, scope: !2)
!45 = !DILocation(line: 91, scope: !2)
!46 = distinct !DISubprogram(name: "Lowerer.lower_ident", linkageName: "Lowerer.lower_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "id", scope: !46, file: !1, line: 100, type: !7)
!49 = !DILocation(line: 100, column: 9, scope: !46)
!50 = !DILocation(line: 100, scope: !46)
!51 = !DILocation(line: 102, column: 16, scope: !46)
!52 = !DILocation(line: 104, column: 9, scope: !46)
!53 = distinct !DISubprogram(name: "Lowerer.lower_int_lit", linkageName: "Lowerer.lower_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "val", scope: !53, file: !1, line: 110, type: !7)
!56 = !DILocation(line: 110, column: 9, scope: !53)
!57 = !DILocation(line: 110, scope: !53)
!58 = !DILocation(line: 111, column: 9, scope: !53)
!59 = distinct !DISubprogram(name: "Lowerer.lower_float_lit", linkageName: "Lowerer.lower_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "val", scope: !59, file: !1, line: 115, type: !7)
!62 = !DILocation(line: 115, column: 9, scope: !59)
!63 = !DILocation(line: 115, scope: !59)
!64 = !DILocation(line: 116, column: 9, scope: !59)
!65 = distinct !DISubprogram(name: "Lowerer.lower_string_lit", linkageName: "Lowerer.lower_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 120, column: 9, scope: !65)
!67 = distinct !DISubprogram(name: "Lowerer.lower_bool_lit", linkageName: "Lowerer.lower_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 124, column: 9, scope: !67)
!69 = distinct !DISubprogram(name: "Lowerer.lower_binary", linkageName: "Lowerer.lower_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73}
!71 = !DILocalVariable(name: "left", scope: !69, file: !1, line: 128, type: !7)
!72 = !DILocalVariable(name: "right", scope: !69, file: !1, line: 129, type: !7)
!73 = !DILocalVariable(name: "typ", scope: !69, file: !1, line: 131, type: !7)
!74 = !DILocation(line: 128, column: 9, scope: !69)
!75 = !DILocation(line: 128, scope: !69)
!76 = !DILocation(line: 129, column: 9, scope: !69)
!77 = !DILocation(line: 129, scope: !69)
!78 = !DILocation(line: 131, column: 9, scope: !69)
!79 = !DILocation(line: 131, scope: !69)
!80 = !DILocation(line: 132, column: 9, scope: !69)
!81 = distinct !DISubprogram(name: "Lowerer.lower_unary", linkageName: "Lowerer.lower_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84}
!83 = !DILocalVariable(name: "operand", scope: !81, file: !1, line: 138, type: !7)
!84 = !DILocalVariable(name: "typ", scope: !81, file: !1, line: 139, type: !7)
!85 = !DILocation(line: 138, column: 9, scope: !81)
!86 = !DILocation(line: 138, scope: !81)
!87 = !DILocation(line: 139, column: 9, scope: !81)
!88 = !DILocation(line: 139, scope: !81)
!89 = !DILocation(line: 140, column: 9, scope: !81)
!90 = distinct !DISubprogram(name: "Lowerer.lower_call", linkageName: "Lowerer.lower_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93}
!92 = !DILocalVariable(name: "func", scope: !90, file: !1, line: 146, type: !7)
!93 = !DILocalVariable(name: "args", scope: !90, file: !1, line: 147, type: !7)
!94 = !DILocation(line: 146, column: 9, scope: !90)
!95 = !DILocation(line: 146, scope: !90)
!96 = !DILocation(line: 147, column: 9, scope: !90)
!97 = !DILocation(line: 147, scope: !90)
!98 = !DILocation(line: 148, column: 9, scope: !90)
!99 = !DILocation(line: 151, column: 9, scope: !90)
!100 = distinct !DISubprogram(name: "Lowerer.lower_field", linkageName: "Lowerer.lower_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102}
!102 = !DILocalVariable(name: "obj", scope: !100, file: !1, line: 157, type: !7)
!103 = !DILocation(line: 157, column: 9, scope: !100)
!104 = !DILocation(line: 157, scope: !100)
!105 = !DILocation(line: 159, column: 9, scope: !100)
!106 = distinct !DISubprogram(name: "Lowerer.lower_index", linkageName: "Lowerer.lower_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109}
!108 = !DILocalVariable(name: "obj", scope: !106, file: !1, line: 166, type: !7)
!109 = !DILocalVariable(name: "idx", scope: !106, file: !1, line: 167, type: !7)
!110 = !DILocation(line: 166, column: 9, scope: !106)
!111 = !DILocation(line: 166, scope: !106)
!112 = !DILocation(line: 167, column: 9, scope: !106)
!113 = !DILocation(line: 167, scope: !106)
!114 = !DILocation(line: 168, column: 9, scope: !106)
!115 = distinct !DISubprogram(name: "Lowerer.lower_propagate", linkageName: "Lowerer.lower_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130}
!117 = !DILocalVariable(name: "inner", scope: !115, file: !1, line: 264, type: !7)
!118 = !DILocalVariable(name: "ok_id", scope: !115, file: !1, line: 265, type: !7)
!119 = !DILocalVariable(name: "err_id", scope: !115, file: !1, line: 266, type: !7)
!120 = !DILocalVariable(name: "ok_inner", scope: !115, file: !1, line: 269, type: !7)
!121 = !DILocalVariable(name: "ok_pat", scope: !115, file: !1, line: 271, type: !7)
!122 = !DILocalVariable(name: "ok_body", scope: !115, file: !1, line: 274, type: !7)
!123 = !DILocalVariable(name: "err_inner", scope: !115, file: !1, line: 277, type: !7)
!124 = !DILocalVariable(name: "err_pat", scope: !115, file: !1, line: 279, type: !7)
!125 = !DILocalVariable(name: "err_ref", scope: !115, file: !1, line: 283, type: !7)
!126 = !DILocalVariable(name: "err_args", scope: !115, file: !1, line: 284, type: !7)
!127 = !DILocalVariable(name: "err_wrap", scope: !115, file: !1, line: 286, type: !7)
!128 = !DILocalVariable(name: "err_stmts", scope: !115, file: !1, line: 290, type: !7)
!129 = !DILocalVariable(name: "err_body", scope: !115, file: !1, line: 294, type: !7)
!130 = !DILocalVariable(name: "arms", scope: !115, file: !1, line: 299, type: !7)
!131 = !DILocation(line: 252, column: 9, scope: !132)
!132 = distinct !DISubprogram(name: "Lowerer.lower_closure", linkageName: "Lowerer.lower_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !133)
!133 = !{!134, !135, !136, !137, !138, !139}
!134 = !DILocalVariable(name: "scope_depth", scope: !132, file: !1, line: 240, type: !7)
!135 = !DILocalVariable(name: "params", scope: !132, file: !1, line: 241, type: !7)
!136 = !DILocalVariable(name: "pid", scope: !132, file: !1, line: 243, type: !7)
!137 = !DILocalVariable(name: "pname", scope: !132, file: !1, line: 244, type: !7)
!138 = !DILocalVariable(name: "ppos", scope: !132, file: !1, line: 245, type: !7)
!139 = !DILocalVariable(name: "body", scope: !132, file: !1, line: 249, type: !7)
!140 = !DILocation(line: 264, column: 9, scope: !115)
!141 = !DILocation(line: 264, scope: !115)
!142 = !DILocation(line: 265, column: 9, scope: !115)
!143 = !DILocation(line: 265, scope: !115)
!144 = !DILocation(line: 266, column: 9, scope: !115)
!145 = !DILocation(line: 266, scope: !115)
!146 = !DILocation(line: 269, column: 9, scope: !115)
!147 = !DILocation(line: 269, scope: !115)
!148 = !DILocation(line: 271, column: 9, scope: !115)
!149 = !DILocation(line: 271, scope: !115)
!150 = !DILocation(line: 274, column: 9, scope: !115)
!151 = !DILocation(line: 274, scope: !115)
!152 = !DILocation(line: 277, column: 9, scope: !115)
!153 = !DILocation(line: 277, scope: !115)
!154 = !DILocation(line: 279, column: 9, scope: !115)
!155 = !DILocation(line: 279, scope: !115)
!156 = !DILocation(line: 283, column: 9, scope: !115)
!157 = !DILocation(line: 283, scope: !115)
!158 = !DILocation(line: 284, column: 9, scope: !115)
!159 = !DILocation(line: 284, scope: !115)
!160 = !DILocation(line: 286, column: 9, scope: !115)
!161 = !DILocation(line: 286, scope: !115)
!162 = !DILocation(line: 290, column: 9, scope: !115)
!163 = !DILocation(line: 290, scope: !115)
!164 = !DILocation(line: 294, column: 9, scope: !115)
!165 = !DILocation(line: 294, scope: !115)
!166 = !DILocation(line: 299, column: 9, scope: !115)
!167 = !DILocation(line: 299, scope: !115)
!168 = !DILocation(line: 303, column: 9, scope: !115)
!169 = distinct !DISubprogram(name: "Lowerer.lower_fallback", linkageName: "Lowerer.lower_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172}
!171 = !DILocalVariable(name: "inner", scope: !169, file: !1, line: 309, type: !7)
!172 = !DILocalVariable(name: "default_expr", scope: !169, file: !1, line: 310, type: !7)
!173 = !DILocation(line: 309, column: 9, scope: !169)
!174 = !DILocation(line: 309, scope: !169)
!175 = !DILocation(line: 310, column: 9, scope: !169)
!176 = !DILocation(line: 310, scope: !169)
!177 = !DILocation(line: 314, column: 13, scope: !169)
!178 = !DILocation(line: 317, column: 9, scope: !169)
!179 = distinct !DISubprogram(name: "Lowerer.lower_struct_lit", linkageName: "Lowerer.lower_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181, !182, !183, !184, !185}
!181 = !DILocalVariable(name: "fields", scope: !179, file: !1, line: 174, type: !7)
!182 = !DILocalVariable(name: "fi_val", scope: !179, file: !1, line: 176, type: !7)
!183 = !DILocalVariable(name: "val", scope: !179, file: !1, line: 177, type: !7)
!184 = !DILocalVariable(name: "fi_name", scope: !179, file: !1, line: 178, type: !7)
!185 = !DILocalVariable(name: "fi_pos", scope: !179, file: !1, line: 179, type: !7)
!186 = !DILocation(line: 174, column: 9, scope: !179)
!187 = !DILocation(line: 174, scope: !179)
!188 = !DILocation(line: 175, column: 9, scope: !179)
!189 = !DILocation(line: 176, column: 13, scope: !179)
!190 = !DILocation(line: 176, scope: !179)
!191 = !DILocation(line: 177, column: 13, scope: !179)
!192 = !DILocation(line: 177, scope: !179)
!193 = !DILocation(line: 178, column: 13, scope: !179)
!194 = !DILocation(line: 178, scope: !179)
!195 = !DILocation(line: 179, column: 13, scope: !179)
!196 = !DILocation(line: 179, scope: !179)
!197 = !DILocation(line: 189, column: 9, scope: !179)
!198 = distinct !DISubprogram(name: "Lowerer.lower_array_lit", linkageName: "Lowerer.lower_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200}
!200 = !DILocalVariable(name: "elems", scope: !198, file: !1, line: 195, type: !7)
!201 = !DILocation(line: 195, column: 9, scope: !198)
!202 = !DILocation(line: 195, scope: !198)
!203 = !DILocation(line: 196, column: 9, scope: !198)
!204 = !DILocation(line: 199, column: 9, scope: !198)
!205 = distinct !DISubprogram(name: "Lowerer.lower_if", linkageName: "Lowerer.lower_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209, !210}
!207 = !DILocalVariable(name: "cond", scope: !205, file: !1, line: 205, type: !7)
!208 = !DILocalVariable(name: "then_blk", scope: !205, file: !1, line: 206, type: !7)
!209 = !DILocalVariable(name: "else_br", scope: !205, file: !1, line: 207, type: !7)
!210 = !DILocalVariable(name: "lowered", scope: !205, file: !1, line: 210, type: !7)
!211 = !DILocation(line: 205, column: 9, scope: !205)
!212 = !DILocation(line: 205, scope: !205)
!213 = !DILocation(line: 206, column: 9, scope: !205)
!214 = !DILocation(line: 206, scope: !205)
!215 = !DILocation(line: 207, column: 9, scope: !205)
!216 = !DILocation(line: 207, scope: !205)
!217 = !DILocation(line: 211, column: 25, scope: !205)
!218 = !DILocation(line: 215, column: 9, scope: !205)
!219 = !DILocation(line: 210, column: 17, scope: !205)
!220 = !DILocation(line: 210, scope: !205)
!221 = distinct !DISubprogram(name: "Lowerer.lower_match", linkageName: "Lowerer.lower_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223, !224, !225, !226, !227, !228, !229, !230}
!223 = !DILocalVariable(name: "subject", scope: !221, file: !1, line: 222, type: !7)
!224 = !DILocalVariable(name: "arms", scope: !221, file: !1, line: 223, type: !7)
!225 = !DILocalVariable(name: "arm_depth", scope: !221, file: !1, line: 225, type: !7)
!226 = !DILocalVariable(name: "arm_pat", scope: !221, file: !1, line: 226, type: !7)
!227 = !DILocalVariable(name: "pat", scope: !221, file: !1, line: 227, type: !7)
!228 = !DILocalVariable(name: "arm_body", scope: !221, file: !1, line: 228, type: !7)
!229 = !DILocalVariable(name: "body", scope: !221, file: !1, line: 229, type: !7)
!230 = !DILocalVariable(name: "arm_pos", scope: !221, file: !1, line: 230, type: !7)
!231 = !DILocation(line: 222, column: 9, scope: !221)
!232 = !DILocation(line: 222, scope: !221)
!233 = !DILocation(line: 223, column: 9, scope: !221)
!234 = !DILocation(line: 223, scope: !221)
!235 = !DILocation(line: 224, column: 9, scope: !221)
!236 = !DILocation(line: 225, column: 13, scope: !221)
!237 = !DILocation(line: 225, scope: !221)
!238 = !DILocation(line: 226, column: 13, scope: !221)
!239 = !DILocation(line: 226, scope: !221)
!240 = !DILocation(line: 227, column: 13, scope: !221)
!241 = !DILocation(line: 227, scope: !221)
!242 = !DILocation(line: 228, column: 13, scope: !221)
!243 = !DILocation(line: 228, scope: !221)
!244 = !DILocation(line: 229, column: 13, scope: !221)
!245 = !DILocation(line: 229, scope: !221)
!246 = !DILocation(line: 230, column: 13, scope: !221)
!247 = !DILocation(line: 230, scope: !221)
!248 = !DILocation(line: 234, column: 9, scope: !221)
!249 = distinct !DISubprogram(name: "Lowerer.lower_range", linkageName: "Lowerer.lower_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !250)
!250 = !{!251, !252}
!251 = !DILocalVariable(name: "start", scope: !249, file: !1, line: 377, type: !7)
!252 = !DILocalVariable(name: "end", scope: !249, file: !1, line: 378, type: !7)
!253 = !DILocation(line: 365, column: 9, scope: !254)
!254 = distinct !DISubprogram(name: "Lowerer.build_result_fallback_match", linkageName: "Lowerer.build_result_fallback_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !255)
!255 = !{!256, !257, !258, !259, !260, !261}
!256 = !DILocalVariable(name: "ok_id", scope: !254, file: !1, line: 346, type: !7)
!257 = !DILocalVariable(name: "ok_inner", scope: !254, file: !1, line: 349, type: !7)
!258 = !DILocalVariable(name: "ok_pat", scope: !254, file: !1, line: 351, type: !7)
!259 = !DILocalVariable(name: "ok_body", scope: !254, file: !1, line: 354, type: !7)
!260 = !DILocalVariable(name: "err_pat", scope: !254, file: !1, line: 357, type: !7)
!261 = !DILocalVariable(name: "arms", scope: !254, file: !1, line: 361, type: !7)
!262 = !DILocation(line: 377, column: 9, scope: !249)
!263 = !DILocation(line: 377, scope: !249)
!264 = !DILocation(line: 378, column: 9, scope: !249)
!265 = !DILocation(line: 378, scope: !249)
!266 = !DILocation(line: 379, column: 9, scope: !249)
!267 = !DILocation(line: 240, column: 9, scope: !132)
!268 = !DILocation(line: 240, scope: !132)
!269 = !DILocation(line: 241, column: 9, scope: !132)
!270 = !DILocation(line: 241, scope: !132)
!271 = !DILocation(line: 242, column: 9, scope: !132)
!272 = !DILocation(line: 243, column: 13, scope: !132)
!273 = !DILocation(line: 243, scope: !132)
!274 = !DILocation(line: 244, column: 13, scope: !132)
!275 = !DILocation(line: 244, scope: !132)
!276 = !DILocation(line: 245, column: 13, scope: !132)
!277 = !DILocation(line: 245, scope: !132)
!278 = !DILocation(line: 249, column: 9, scope: !132)
!279 = !DILocation(line: 249, scope: !132)
!280 = distinct !DISubprogram(name: "Lowerer.lower_pattern", linkageName: "Lowerer.lower_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !281)
!281 = !{!282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !293}
!282 = !DILocalVariable(name: "id", scope: !280, file: !1, line: 396, type: !7)
!283 = !DILocalVariable(name: "val", scope: !280, file: !1, line: 401, type: !7)
!284 = !DILocalVariable(name: "lit", scope: !280, file: !1, line: 402, type: !7)
!285 = !DILocalVariable(name: "val", scope: !280, file: !1, line: 406, type: !7)
!286 = !DILocalVariable(name: "lit", scope: !280, file: !1, line: 407, type: !7)
!287 = !DILocalVariable(name: "lit", scope: !280, file: !1, line: 411, type: !7)
!288 = !DILocalVariable(name: "lit", scope: !280, file: !1, line: 415, type: !7)
!289 = !DILocalVariable(name: "start", scope: !280, file: !1, line: 429, type: !7)
!290 = !DILocalVariable(name: "end", scope: !280, file: !1, line: 430, type: !7)
!291 = !DILocalVariable(name: "range_expr", scope: !280, file: !1, line: 432, type: !7)
!292 = !DILocalVariable(name: "expr", scope: !280, file: !1, line: 439, type: !7)
!293 = !DILocalVariable(name: "pos", scope: !280, file: !1, line: 440, type: !7)
!294 = !DILocation(line: 441, column: 17, scope: !280)
!295 = !DILocation(line: 398, column: 17, scope: !280)
!296 = !DILocation(line: 393, column: 21, scope: !280)
!297 = !DILocation(line: 396, column: 17, scope: !280)
!298 = !DILocation(line: 396, scope: !280)
!299 = !DILocation(line: 401, column: 17, scope: !280)
!300 = !DILocation(line: 401, scope: !280)
!301 = !DILocation(line: 402, column: 17, scope: !280)
!302 = !DILocation(line: 402, scope: !280)
!303 = !DILocation(line: 403, column: 17, scope: !280)
!304 = !DILocation(line: 406, column: 17, scope: !280)
!305 = !DILocation(line: 406, scope: !280)
!306 = !DILocation(line: 407, column: 17, scope: !280)
!307 = !DILocation(line: 407, scope: !280)
!308 = !DILocation(line: 408, column: 17, scope: !280)
!309 = !DILocation(line: 411, column: 17, scope: !280)
!310 = !DILocation(line: 411, scope: !280)
!311 = !DILocation(line: 412, column: 17, scope: !280)
!312 = !DILocation(line: 415, column: 17, scope: !280)
!313 = !DILocation(line: 415, scope: !280)
!314 = !DILocation(line: 416, column: 17, scope: !280)
!315 = !DILocation(line: 421, column: 17, scope: !280)
!316 = !DILocation(line: 425, column: 17, scope: !280)
!317 = !DILocation(line: 429, column: 17, scope: !280)
!318 = !DILocation(line: 429, scope: !280)
!319 = !DILocation(line: 430, column: 17, scope: !280)
!320 = !DILocation(line: 430, scope: !280)
!321 = !DILocation(line: 432, column: 17, scope: !280)
!322 = !DILocation(line: 432, scope: !280)
!323 = !DILocation(line: 435, column: 17, scope: !280)
!324 = !DILocation(line: 439, column: 17, scope: !280)
!325 = !DILocation(line: 439, scope: !280)
!326 = !DILocation(line: 440, column: 17, scope: !280)
!327 = !DILocation(line: 440, scope: !280)
!328 = distinct !DISubprogram(name: "Lowerer.build_option_match", linkageName: "Lowerer.build_option_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !329)
!329 = !{!330, !331, !332, !333, !334, !335}
!330 = !DILocalVariable(name: "val_id", scope: !328, file: !1, line: 321, type: !7)
!331 = !DILocalVariable(name: "some_inner", scope: !328, file: !1, line: 324, type: !7)
!332 = !DILocalVariable(name: "some_pat", scope: !328, file: !1, line: 326, type: !7)
!333 = !DILocalVariable(name: "some_body", scope: !328, file: !1, line: 329, type: !7)
!334 = !DILocalVariable(name: "none_pat", scope: !328, file: !1, line: 332, type: !7)
!335 = !DILocalVariable(name: "arms", scope: !328, file: !1, line: 336, type: !7)
!336 = !DILocation(line: 321, column: 9, scope: !328)
!337 = !DILocation(line: 321, scope: !328)
!338 = !DILocation(line: 324, column: 9, scope: !328)
!339 = !DILocation(line: 324, scope: !328)
!340 = !DILocation(line: 326, column: 9, scope: !328)
!341 = !DILocation(line: 326, scope: !328)
!342 = !DILocation(line: 329, column: 9, scope: !328)
!343 = !DILocation(line: 329, scope: !328)
!344 = !DILocation(line: 332, column: 9, scope: !328)
!345 = !DILocation(line: 332, scope: !328)
!346 = !DILocation(line: 336, column: 9, scope: !328)
!347 = !DILocation(line: 336, scope: !328)
!348 = !DILocation(line: 340, column: 9, scope: !328)
!349 = !DILocation(line: 346, column: 9, scope: !254)
!350 = !DILocation(line: 346, scope: !254)
!351 = !DILocation(line: 349, column: 9, scope: !254)
!352 = !DILocation(line: 349, scope: !254)
!353 = !DILocation(line: 351, column: 9, scope: !254)
!354 = !DILocation(line: 351, scope: !254)
!355 = !DILocation(line: 354, column: 9, scope: !254)
!356 = !DILocation(line: 354, scope: !254)
!357 = !DILocation(line: 357, column: 9, scope: !254)
!358 = !DILocation(line: 357, scope: !254)
!359 = !DILocation(line: 361, column: 9, scope: !254)
!360 = !DILocation(line: 361, scope: !254)
!361 = distinct !DISubprogram(name: "Lowerer.lower_variant_pattern", linkageName: "Lowerer.lower_variant_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !362)
!362 = !{!363, !364, !365, !366}
!363 = !DILocalVariable(name: "enum_name", scope: !361, file: !1, line: 449, type: !7)
!364 = !DILocalVariable(name: "variant_name", scope: !361, file: !1, line: 450, type: !7)
!365 = !DILocalVariable(name: "pos", scope: !361, file: !1, line: 451, type: !7)
!366 = !DILocalVariable(name: "inner", scope: !361, file: !1, line: 473, type: !7)
!367 = !DILocation(line: 449, column: 9, scope: !361)
!368 = !DILocation(line: 449, scope: !361)
!369 = !DILocation(line: 450, column: 9, scope: !361)
!370 = !DILocation(line: 450, scope: !361)
!371 = !DILocation(line: 451, column: 9, scope: !361)
!372 = !DILocation(line: 451, scope: !361)
!373 = !DILocation(line: 469, column: 30, scope: !361)
!374 = !DILocation(line: 473, column: 9, scope: !361)
!375 = !DILocation(line: 473, scope: !361)
!376 = !DILocation(line: 474, column: 9, scope: !361)
!377 = !DILocation(line: 455, column: 30, scope: !361)
!378 = !DILocation(line: 456, column: 21, scope: !361)
!379 = !DILocation(line: 459, column: 38, scope: !361)
!380 = !DILocation(line: 458, column: 51, scope: !361)
!381 = !DILocation(line: 464, column: 30, scope: !361)
!382 = !DILocation(line: 465, column: 21, scope: !361)
!383 = !DILocation(line: 468, column: 27, scope: !361)
!384 = !DILocation(line: 478, column: 9, scope: !361)
!385 = distinct !DISubprogram(name: "Lowerer.lower_field_pattern", linkageName: "Lowerer.lower_field_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !386)
!386 = !{!387}
!387 = !DILocalVariable(name: "enum_name", scope: !385, file: !1, line: 485, type: !7)
!388 = !DILocation(line: 485, column: 9, scope: !385)
!389 = !DILocation(line: 485, scope: !385)
!390 = !DILocation(line: 488, column: 30, scope: !385)
!391 = !DILocation(line: 490, column: 9, scope: !385)
!392 = !DILocation(line: 487, column: 43, scope: !385)
!393 = distinct !DISubprogram(name: "pattern_pos", linkageName: "pattern_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!394 = !DILocation(line: 524, column: 28, scope: !393)
!395 = !DILocation(line: 501, column: 28, scope: !393)
!396 = !DILocation(line: 502, column: 29, scope: !393)
!397 = !DILocation(line: 503, column: 31, scope: !393)
!398 = !DILocation(line: 504, column: 32, scope: !393)
!399 = !DILocation(line: 505, column: 30, scope: !393)
!400 = !DILocation(line: 506, column: 29, scope: !393)
!401 = !DILocation(line: 507, column: 28, scope: !393)
!402 = !DILocation(line: 508, column: 27, scope: !393)
!403 = !DILocation(line: 509, column: 28, scope: !393)
!404 = !DILocation(line: 510, column: 28, scope: !393)
!405 = !DILocation(line: 511, column: 32, scope: !393)
!406 = !DILocation(line: 512, column: 31, scope: !393)
!407 = !DILocation(line: 513, column: 36, scope: !393)
!408 = !DILocation(line: 514, column: 35, scope: !393)
!409 = !DILocation(line: 515, column: 25, scope: !393)
!410 = !DILocation(line: 516, column: 28, scope: !393)
!411 = !DILocation(line: 517, column: 28, scope: !393)
!412 = !DILocation(line: 518, column: 29, scope: !393)
!413 = !DILocation(line: 519, column: 28, scope: !393)
!414 = !DILocation(line: 520, column: 30, scope: !393)
!415 = !DILocation(line: 521, column: 28, scope: !393)
!416 = !DILocation(line: 522, column: 31, scope: !393)
!417 = !DILocation(line: 523, column: 29, scope: !393)
!418 = distinct !DISubprogram(name: "block_lb_pos", linkageName: "block_lb_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!419 = !DILocation(line: 530, column: 5, scope: !418)

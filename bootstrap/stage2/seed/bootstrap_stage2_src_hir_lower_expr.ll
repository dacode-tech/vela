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

match.end:                                        ; preds = %match.next330
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  %ret.ptr375 = inttoptr i64 %match.val to ptr, !dbg !11
  ret ptr %ret.ptr375, !dbg !11

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %self2 = load i64, ptr %self, align 8, !dbg !12
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !12
  %a.ptr3 = inttoptr i64 %payload to ptr, !dbg !12
  %call = call i64 @Lowerer.lower_ident(ptr %a.ptr, ptr %a.ptr3), !dbg !12
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12

match.next:                                       ; preds = %tag.done
  %ctor.ptr5 = call ptr @Expr.IntLit(), !dbg !12
  %ctag.ptr6 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr5, i32 0, i32 0, !dbg !12
  %ctag.i87 = load i8, ptr %ctag.ptr6, align 1, !dbg !12
  %ctag8 = zext i8 %ctag.i87 to i64, !dbg !12
  %match.cmp9 = icmp eq i64 %tag, %ctag8, !dbg !12
  br i1 %match.cmp9, label %match.arm4, label %match.next10, !dbg !12

match.arm4:                                       ; preds = %match.next
  %subj.ptr211 = inttoptr i64 %v.i64 to ptr, !dbg !12
  %pay.ptr12 = getelementptr inbounds nuw %Expr, ptr %subj.ptr211, i32 0, i32 1, !dbg !12
  %payload13 = load i64, ptr %pay.ptr12, align 8, !dbg !12
  %self14 = load i64, ptr %self, align 8, !dbg !13
  %a.ptr15 = inttoptr i64 %self14 to ptr, !dbg !13
  %a.ptr16 = inttoptr i64 %payload13 to ptr, !dbg !13
  %call17 = call i64 @Lowerer.lower_int_lit(ptr %a.ptr15, ptr %a.ptr16), !dbg !13
  %ret.ptr18 = inttoptr i64 %call17 to ptr, !dbg !13
  ret ptr %ret.ptr18, !dbg !13

match.next10:                                     ; preds = %match.next
  %ctor.ptr20 = call ptr @Expr.FloatLit(), !dbg !13
  %ctag.ptr21 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr20, i32 0, i32 0, !dbg !13
  %ctag.i822 = load i8, ptr %ctag.ptr21, align 1, !dbg !13
  %ctag23 = zext i8 %ctag.i822 to i64, !dbg !13
  %match.cmp24 = icmp eq i64 %tag, %ctag23, !dbg !13
  br i1 %match.cmp24, label %match.arm19, label %match.next25, !dbg !13

match.arm19:                                      ; preds = %match.next10
  %subj.ptr226 = inttoptr i64 %v.i64 to ptr, !dbg !13
  %pay.ptr27 = getelementptr inbounds nuw %Expr, ptr %subj.ptr226, i32 0, i32 1, !dbg !13
  %payload28 = load i64, ptr %pay.ptr27, align 8, !dbg !13
  %self29 = load i64, ptr %self, align 8, !dbg !14
  %a.ptr30 = inttoptr i64 %self29 to ptr, !dbg !14
  %a.ptr31 = inttoptr i64 %payload28 to ptr, !dbg !14
  %call32 = call i64 @Lowerer.lower_float_lit(ptr %a.ptr30, ptr %a.ptr31), !dbg !14
  %ret.ptr33 = inttoptr i64 %call32 to ptr, !dbg !14
  ret ptr %ret.ptr33, !dbg !14

match.next25:                                     ; preds = %match.next10
  %ctor.ptr35 = call ptr @Expr.StringLit(), !dbg !14
  %ctag.ptr36 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr35, i32 0, i32 0, !dbg !14
  %ctag.i837 = load i8, ptr %ctag.ptr36, align 1, !dbg !14
  %ctag38 = zext i8 %ctag.i837 to i64, !dbg !14
  %match.cmp39 = icmp eq i64 %tag, %ctag38, !dbg !14
  br i1 %match.cmp39, label %match.arm34, label %match.next40, !dbg !14

match.arm34:                                      ; preds = %match.next25
  %subj.ptr241 = inttoptr i64 %v.i64 to ptr, !dbg !14
  %pay.ptr42 = getelementptr inbounds nuw %Expr, ptr %subj.ptr241, i32 0, i32 1, !dbg !14
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !14
  %self44 = load i64, ptr %self, align 8, !dbg !15
  %a.ptr45 = inttoptr i64 %self44 to ptr, !dbg !15
  %a.ptr46 = inttoptr i64 %payload43 to ptr, !dbg !15
  %call47 = call i64 @Lowerer.lower_string_lit(ptr %a.ptr45, ptr %a.ptr46), !dbg !15
  %ret.ptr48 = inttoptr i64 %call47 to ptr, !dbg !15
  ret ptr %ret.ptr48, !dbg !15

match.next40:                                     ; preds = %match.next25
  %ctor.ptr50 = call ptr @Expr.BoolLit(), !dbg !15
  %ctag.ptr51 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr50, i32 0, i32 0, !dbg !15
  %ctag.i852 = load i8, ptr %ctag.ptr51, align 1, !dbg !15
  %ctag53 = zext i8 %ctag.i852 to i64, !dbg !15
  %match.cmp54 = icmp eq i64 %tag, %ctag53, !dbg !15
  br i1 %match.cmp54, label %match.arm49, label %match.next55, !dbg !15

match.arm49:                                      ; preds = %match.next40
  %subj.ptr256 = inttoptr i64 %v.i64 to ptr, !dbg !15
  %pay.ptr57 = getelementptr inbounds nuw %Expr, ptr %subj.ptr256, i32 0, i32 1, !dbg !15
  %payload58 = load i64, ptr %pay.ptr57, align 8, !dbg !15
  %self59 = load i64, ptr %self, align 8, !dbg !16
  %a.ptr60 = inttoptr i64 %self59 to ptr, !dbg !16
  %a.ptr61 = inttoptr i64 %payload58 to ptr, !dbg !16
  %call62 = call i64 @Lowerer.lower_bool_lit(ptr %a.ptr60, ptr %a.ptr61), !dbg !16
  %ret.ptr63 = inttoptr i64 %call62 to ptr, !dbg !16
  ret ptr %ret.ptr63, !dbg !16

match.next55:                                     ; preds = %match.next40
  %ctor.ptr65 = call ptr @Expr.Binary(), !dbg !16
  %ctag.ptr66 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr65, i32 0, i32 0, !dbg !16
  %ctag.i867 = load i8, ptr %ctag.ptr66, align 1, !dbg !16
  %ctag68 = zext i8 %ctag.i867 to i64, !dbg !16
  %match.cmp69 = icmp eq i64 %tag, %ctag68, !dbg !16
  br i1 %match.cmp69, label %match.arm64, label %match.next70, !dbg !16

match.arm64:                                      ; preds = %match.next55
  %subj.ptr271 = inttoptr i64 %v.i64 to ptr, !dbg !16
  %pay.ptr72 = getelementptr inbounds nuw %Expr, ptr %subj.ptr271, i32 0, i32 1, !dbg !16
  %payload73 = load i64, ptr %pay.ptr72, align 8, !dbg !16
  %self74 = load i64, ptr %self, align 8, !dbg !17
  %a.ptr75 = inttoptr i64 %self74 to ptr, !dbg !17
  %a.ptr76 = inttoptr i64 %payload73 to ptr, !dbg !17
  %call77 = call i64 @Lowerer.lower_binary(ptr %a.ptr75, ptr %a.ptr76), !dbg !17
  %ret.ptr78 = inttoptr i64 %call77 to ptr, !dbg !17
  ret ptr %ret.ptr78, !dbg !17

match.next70:                                     ; preds = %match.next55
  %ctor.ptr80 = call ptr @Expr.Unary(), !dbg !17
  %ctag.ptr81 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr80, i32 0, i32 0, !dbg !17
  %ctag.i882 = load i8, ptr %ctag.ptr81, align 1, !dbg !17
  %ctag83 = zext i8 %ctag.i882 to i64, !dbg !17
  %match.cmp84 = icmp eq i64 %tag, %ctag83, !dbg !17
  br i1 %match.cmp84, label %match.arm79, label %match.next85, !dbg !17

match.arm79:                                      ; preds = %match.next70
  %subj.ptr286 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr87 = getelementptr inbounds nuw %Expr, ptr %subj.ptr286, i32 0, i32 1, !dbg !17
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !17
  %self89 = load i64, ptr %self, align 8, !dbg !18
  %a.ptr90 = inttoptr i64 %self89 to ptr, !dbg !18
  %a.ptr91 = inttoptr i64 %payload88 to ptr, !dbg !18
  %call92 = call i64 @Lowerer.lower_unary(ptr %a.ptr90, ptr %a.ptr91), !dbg !18
  %ret.ptr93 = inttoptr i64 %call92 to ptr, !dbg !18
  ret ptr %ret.ptr93, !dbg !18

match.next85:                                     ; preds = %match.next70
  %ctor.ptr95 = call ptr @Expr.Call(), !dbg !18
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !18
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !18
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !18
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !18
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !18

match.arm94:                                      ; preds = %match.next85
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !18
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !18
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !18
  %self104 = load i64, ptr %self, align 8, !dbg !19
  %a.ptr105 = inttoptr i64 %self104 to ptr, !dbg !19
  %a.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !19
  %call107 = call i64 @Lowerer.lower_call(ptr %a.ptr105, ptr %a.ptr106), !dbg !19
  %ret.ptr108 = inttoptr i64 %call107 to ptr, !dbg !19
  ret ptr %ret.ptr108, !dbg !19

match.next100:                                    ; preds = %match.next85
  %ctor.ptr110 = call ptr @Expr.Field(), !dbg !19
  %ctag.ptr111 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr110, i32 0, i32 0, !dbg !19
  %ctag.i8112 = load i8, ptr %ctag.ptr111, align 1, !dbg !19
  %ctag113 = zext i8 %ctag.i8112 to i64, !dbg !19
  %match.cmp114 = icmp eq i64 %tag, %ctag113, !dbg !19
  br i1 %match.cmp114, label %match.arm109, label %match.next115, !dbg !19

match.arm109:                                     ; preds = %match.next100
  %subj.ptr2116 = inttoptr i64 %v.i64 to ptr, !dbg !19
  %pay.ptr117 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2116, i32 0, i32 1, !dbg !19
  %payload118 = load i64, ptr %pay.ptr117, align 8, !dbg !19
  %self119 = load i64, ptr %self, align 8, !dbg !20
  %a.ptr120 = inttoptr i64 %self119 to ptr, !dbg !20
  %a.ptr121 = inttoptr i64 %payload118 to ptr, !dbg !20
  %call122 = call i64 @Lowerer.lower_field(ptr %a.ptr120, ptr %a.ptr121), !dbg !20
  %ret.ptr123 = inttoptr i64 %call122 to ptr, !dbg !20
  ret ptr %ret.ptr123, !dbg !20

match.next115:                                    ; preds = %match.next100
  %ctor.ptr125 = call ptr @Expr.Index(), !dbg !20
  %ctag.ptr126 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr125, i32 0, i32 0, !dbg !20
  %ctag.i8127 = load i8, ptr %ctag.ptr126, align 1, !dbg !20
  %ctag128 = zext i8 %ctag.i8127 to i64, !dbg !20
  %match.cmp129 = icmp eq i64 %tag, %ctag128, !dbg !20
  br i1 %match.cmp129, label %match.arm124, label %match.next130, !dbg !20

match.arm124:                                     ; preds = %match.next115
  %subj.ptr2131 = inttoptr i64 %v.i64 to ptr, !dbg !20
  %pay.ptr132 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2131, i32 0, i32 1, !dbg !20
  %payload133 = load i64, ptr %pay.ptr132, align 8, !dbg !20
  %self134 = load i64, ptr %self, align 8, !dbg !21
  %a.ptr135 = inttoptr i64 %self134 to ptr, !dbg !21
  %a.ptr136 = inttoptr i64 %payload133 to ptr, !dbg !21
  %call137 = call i64 @Lowerer.lower_index(ptr %a.ptr135, ptr %a.ptr136), !dbg !21
  %ret.ptr138 = inttoptr i64 %call137 to ptr, !dbg !21
  ret ptr %ret.ptr138, !dbg !21

match.next130:                                    ; preds = %match.next115
  %ctor.ptr140 = call ptr @Expr.Propagate(), !dbg !21
  %ctag.ptr141 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr140, i32 0, i32 0, !dbg !21
  %ctag.i8142 = load i8, ptr %ctag.ptr141, align 1, !dbg !21
  %ctag143 = zext i8 %ctag.i8142 to i64, !dbg !21
  %match.cmp144 = icmp eq i64 %tag, %ctag143, !dbg !21
  br i1 %match.cmp144, label %match.arm139, label %match.next145, !dbg !21

match.arm139:                                     ; preds = %match.next130
  %subj.ptr2146 = inttoptr i64 %v.i64 to ptr, !dbg !21
  %pay.ptr147 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2146, i32 0, i32 1, !dbg !21
  %payload148 = load i64, ptr %pay.ptr147, align 8, !dbg !21
  %self149 = load i64, ptr %self, align 8, !dbg !22
  %a.ptr150 = inttoptr i64 %self149 to ptr, !dbg !22
  %a.ptr151 = inttoptr i64 %payload148 to ptr, !dbg !22
  %call152 = call i64 @Lowerer.lower_propagate(ptr %a.ptr150, ptr %a.ptr151), !dbg !22
  %ret.ptr153 = inttoptr i64 %call152 to ptr, !dbg !22
  ret ptr %ret.ptr153, !dbg !22

match.next145:                                    ; preds = %match.next130
  %ctor.ptr155 = call ptr @Expr.Fallback(), !dbg !22
  %ctag.ptr156 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr155, i32 0, i32 0, !dbg !22
  %ctag.i8157 = load i8, ptr %ctag.ptr156, align 1, !dbg !22
  %ctag158 = zext i8 %ctag.i8157 to i64, !dbg !22
  %match.cmp159 = icmp eq i64 %tag, %ctag158, !dbg !22
  br i1 %match.cmp159, label %match.arm154, label %match.next160, !dbg !22

match.arm154:                                     ; preds = %match.next145
  %subj.ptr2161 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %pay.ptr162 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2161, i32 0, i32 1, !dbg !22
  %payload163 = load i64, ptr %pay.ptr162, align 8, !dbg !22
  %self164 = load i64, ptr %self, align 8, !dbg !23
  %a.ptr165 = inttoptr i64 %self164 to ptr, !dbg !23
  %a.ptr166 = inttoptr i64 %payload163 to ptr, !dbg !23
  %call167 = call i64 @Lowerer.lower_fallback(ptr %a.ptr165, ptr %a.ptr166), !dbg !23
  %ret.ptr168 = inttoptr i64 %call167 to ptr, !dbg !23
  ret ptr %ret.ptr168, !dbg !23

match.next160:                                    ; preds = %match.next145
  %ctor.ptr170 = call ptr @Expr.StructLiteral(), !dbg !23
  %ctag.ptr171 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr170, i32 0, i32 0, !dbg !23
  %ctag.i8172 = load i8, ptr %ctag.ptr171, align 1, !dbg !23
  %ctag173 = zext i8 %ctag.i8172 to i64, !dbg !23
  %match.cmp174 = icmp eq i64 %tag, %ctag173, !dbg !23
  br i1 %match.cmp174, label %match.arm169, label %match.next175, !dbg !23

match.arm169:                                     ; preds = %match.next160
  %subj.ptr2176 = inttoptr i64 %v.i64 to ptr, !dbg !23
  %pay.ptr177 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2176, i32 0, i32 1, !dbg !23
  %payload178 = load i64, ptr %pay.ptr177, align 8, !dbg !23
  %self179 = load i64, ptr %self, align 8, !dbg !24
  %a.ptr180 = inttoptr i64 %self179 to ptr, !dbg !24
  %a.ptr181 = inttoptr i64 %payload178 to ptr, !dbg !24
  %call182 = call i64 @Lowerer.lower_struct_lit(ptr %a.ptr180, ptr %a.ptr181), !dbg !24
  %ret.ptr183 = inttoptr i64 %call182 to ptr, !dbg !24
  ret ptr %ret.ptr183, !dbg !24

match.next175:                                    ; preds = %match.next160
  %ctor.ptr185 = call ptr @Expr.ArrayLiteral(), !dbg !24
  %ctag.ptr186 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr185, i32 0, i32 0, !dbg !24
  %ctag.i8187 = load i8, ptr %ctag.ptr186, align 1, !dbg !24
  %ctag188 = zext i8 %ctag.i8187 to i64, !dbg !24
  %match.cmp189 = icmp eq i64 %tag, %ctag188, !dbg !24
  br i1 %match.cmp189, label %match.arm184, label %match.next190, !dbg !24

match.arm184:                                     ; preds = %match.next175
  %subj.ptr2191 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %pay.ptr192 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2191, i32 0, i32 1, !dbg !24
  %payload193 = load i64, ptr %pay.ptr192, align 8, !dbg !24
  %self194 = load i64, ptr %self, align 8, !dbg !25
  %a.ptr195 = inttoptr i64 %self194 to ptr, !dbg !25
  %a.ptr196 = inttoptr i64 %payload193 to ptr, !dbg !25
  %call197 = call i64 @Lowerer.lower_array_lit(ptr %a.ptr195, ptr %a.ptr196), !dbg !25
  %ret.ptr198 = inttoptr i64 %call197 to ptr, !dbg !25
  ret ptr %ret.ptr198, !dbg !25

match.next190:                                    ; preds = %match.next175
  %ctor.ptr200 = call ptr @Expr.If(), !dbg !25
  %ctag.ptr201 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr200, i32 0, i32 0, !dbg !25
  %ctag.i8202 = load i8, ptr %ctag.ptr201, align 1, !dbg !25
  %ctag203 = zext i8 %ctag.i8202 to i64, !dbg !25
  %match.cmp204 = icmp eq i64 %tag, %ctag203, !dbg !25
  br i1 %match.cmp204, label %match.arm199, label %match.next205, !dbg !25

match.arm199:                                     ; preds = %match.next190
  %subj.ptr2206 = inttoptr i64 %v.i64 to ptr, !dbg !25
  %pay.ptr207 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2206, i32 0, i32 1, !dbg !25
  %payload208 = load i64, ptr %pay.ptr207, align 8, !dbg !25
  %self209 = load i64, ptr %self, align 8, !dbg !26
  %a.ptr210 = inttoptr i64 %self209 to ptr, !dbg !26
  %a.ptr211 = inttoptr i64 %payload208 to ptr, !dbg !26
  %call212 = call i64 @Lowerer.lower_if(ptr %a.ptr210, ptr %a.ptr211), !dbg !26
  %ret.ptr213 = inttoptr i64 %call212 to ptr, !dbg !26
  ret ptr %ret.ptr213, !dbg !26

match.next205:                                    ; preds = %match.next190
  %ctor.ptr215 = call ptr @Expr.Match(), !dbg !26
  %ctag.ptr216 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr215, i32 0, i32 0, !dbg !26
  %ctag.i8217 = load i8, ptr %ctag.ptr216, align 1, !dbg !26
  %ctag218 = zext i8 %ctag.i8217 to i64, !dbg !26
  %match.cmp219 = icmp eq i64 %tag, %ctag218, !dbg !26
  br i1 %match.cmp219, label %match.arm214, label %match.next220, !dbg !26

match.arm214:                                     ; preds = %match.next205
  %subj.ptr2221 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr222 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2221, i32 0, i32 1, !dbg !26
  %payload223 = load i64, ptr %pay.ptr222, align 8, !dbg !26
  %self224 = load i64, ptr %self, align 8, !dbg !27
  %a.ptr225 = inttoptr i64 %self224 to ptr, !dbg !27
  %a.ptr226 = inttoptr i64 %payload223 to ptr, !dbg !27
  %call227 = call i64 @Lowerer.lower_match(ptr %a.ptr225, ptr %a.ptr226), !dbg !27
  %ret.ptr228 = inttoptr i64 %call227 to ptr, !dbg !27
  ret ptr %ret.ptr228, !dbg !27

match.next220:                                    ; preds = %match.next205
  %ctor.ptr230 = call ptr @Expr.Block(), !dbg !27
  %ctag.ptr231 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr230, i32 0, i32 0, !dbg !27
  %ctag.i8232 = load i8, ptr %ctag.ptr231, align 1, !dbg !27
  %ctag233 = zext i8 %ctag.i8232 to i64, !dbg !27
  %match.cmp234 = icmp eq i64 %tag, %ctag233, !dbg !27
  br i1 %match.cmp234, label %match.arm229, label %match.next235, !dbg !27

match.arm229:                                     ; preds = %match.next220
  %subj.ptr2236 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr237 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2236, i32 0, i32 1, !dbg !27
  %payload238 = load i64, ptr %pay.ptr237, align 8, !dbg !27
  %self239 = load i64, ptr %self, align 8, !dbg !28
  %call240 = call i64 @Lowerer.lower_block(i64 %self239, i64 %payload238), !dbg !28
  %blk = alloca i64, align 8, !dbg !28
  store i64 %call240, ptr %blk, align 8, !dbg !28
    #dbg_declare(ptr %blk, !6, !DIExpression(), !29)
  %enum.ptr = call ptr @HirExpr.Block(i64 %call240), !dbg !30
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !30
  %ret.ptr241 = inttoptr i64 %enum.i64 to ptr, !dbg !30
  ret ptr %ret.ptr241, !dbg !30

match.next235:                                    ; preds = %match.next220
  %ctor.ptr243 = call ptr @Expr.Unsafe(), !dbg !30
  %ctag.ptr244 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr243, i32 0, i32 0, !dbg !30
  %ctag.i8245 = load i8, ptr %ctag.ptr244, align 1, !dbg !30
  %ctag246 = zext i8 %ctag.i8245 to i64, !dbg !30
  %match.cmp247 = icmp eq i64 %tag, %ctag246, !dbg !30
  br i1 %match.cmp247, label %match.arm242, label %match.next248, !dbg !30

match.arm242:                                     ; preds = %match.next235
  %subj.ptr2249 = inttoptr i64 %v.i64 to ptr, !dbg !30
  %pay.ptr250 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2249, i32 0, i32 1, !dbg !30
  %payload251 = load i64, ptr %pay.ptr250, align 8, !dbg !30
  %call252 = call i64 @UnsafeExpr.__field_get_body(i64 %payload251), !dbg !31
  %body = alloca i64, align 8, !dbg !31
  store i64 %call252, ptr %body, align 8, !dbg !31
    #dbg_declare(ptr %body, !8, !DIExpression(), !32)
  %self253 = load i64, ptr %self, align 8, !dbg !33
  %call254 = call i64 @Lowerer.lower_block(i64 %self253, i64 %call252), !dbg !33
  %blk255 = alloca i64, align 8, !dbg !33
  store i64 %call254, ptr %blk255, align 8, !dbg !33
    #dbg_declare(ptr %blk255, !9, !DIExpression(), !34)
  %enum.ptr256 = call ptr @HirExpr.Block(i64 %call254), !dbg !35
  %enum.i64257 = ptrtoint ptr %enum.ptr256 to i64, !dbg !35
  %ret.ptr258 = inttoptr i64 %enum.i64257 to ptr, !dbg !35
  ret ptr %ret.ptr258, !dbg !35

match.next248:                                    ; preds = %match.next235
  %ctor.ptr260 = call ptr @Expr.Range(), !dbg !35
  %ctag.ptr261 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr260, i32 0, i32 0, !dbg !35
  %ctag.i8262 = load i8, ptr %ctag.ptr261, align 1, !dbg !35
  %ctag263 = zext i8 %ctag.i8262 to i64, !dbg !35
  %match.cmp264 = icmp eq i64 %tag, %ctag263, !dbg !35
  br i1 %match.cmp264, label %match.arm259, label %match.next265, !dbg !35

match.arm259:                                     ; preds = %match.next248
  %subj.ptr2266 = inttoptr i64 %v.i64 to ptr, !dbg !35
  %pay.ptr267 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2266, i32 0, i32 1, !dbg !35
  %payload268 = load i64, ptr %pay.ptr267, align 8, !dbg !35
  %self269 = load i64, ptr %self, align 8, !dbg !36
  %a.ptr270 = inttoptr i64 %self269 to ptr, !dbg !36
  %a.ptr271 = inttoptr i64 %payload268 to ptr, !dbg !36
  %call272 = call i64 @Lowerer.lower_range(ptr %a.ptr270, ptr %a.ptr271), !dbg !36
  %ret.ptr273 = inttoptr i64 %call272 to ptr, !dbg !36
  ret ptr %ret.ptr273, !dbg !36

match.next265:                                    ; preds = %match.next248
  %ctor.ptr275 = call ptr @Expr.Closure(), !dbg !36
  %ctag.ptr276 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr275, i32 0, i32 0, !dbg !36
  %ctag.i8277 = load i8, ptr %ctag.ptr276, align 1, !dbg !36
  %ctag278 = zext i8 %ctag.i8277 to i64, !dbg !36
  %match.cmp279 = icmp eq i64 %tag, %ctag278, !dbg !36
  br i1 %match.cmp279, label %match.arm274, label %match.next280, !dbg !36

match.arm274:                                     ; preds = %match.next265
  %subj.ptr2281 = inttoptr i64 %v.i64 to ptr, !dbg !36
  %pay.ptr282 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2281, i32 0, i32 1, !dbg !36
  %payload283 = load i64, ptr %pay.ptr282, align 8, !dbg !36
  %self284 = load i64, ptr %self, align 8, !dbg !37
  %a.ptr285 = inttoptr i64 %self284 to ptr, !dbg !37
  %a.ptr286 = inttoptr i64 %payload283 to ptr, !dbg !37
  %call287 = call i64 @Lowerer.lower_closure(ptr %a.ptr285, ptr %a.ptr286), !dbg !37
  %ret.ptr288 = inttoptr i64 %call287 to ptr, !dbg !37
  ret ptr %ret.ptr288, !dbg !37

match.next280:                                    ; preds = %match.next265
  %ctor.ptr290 = call ptr @Expr.Slice(), !dbg !37
  %ctag.ptr291 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr290, i32 0, i32 0, !dbg !37
  %ctag.i8292 = load i8, ptr %ctag.ptr291, align 1, !dbg !37
  %ctag293 = zext i8 %ctag.i8292 to i64, !dbg !37
  %match.cmp294 = icmp eq i64 %tag, %ctag293, !dbg !37
  br i1 %match.cmp294, label %match.arm289, label %match.next295, !dbg !37

match.arm289:                                     ; preds = %match.next280
  %subj.ptr2296 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr297 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2296, i32 0, i32 1, !dbg !37
  %payload298 = load i64, ptr %pay.ptr297, align 8, !dbg !37
  %self299 = load i64, ptr %self, align 8, !dbg !37
  %xm.ptr = inttoptr i64 %payload298 to ptr, !dbg !37
  %fget = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr), !dbg !37
  %call300 = call i64 @Lowerer.error(i64 %self299, i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !37
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !38
  %xm.ptr301 = inttoptr i64 %payload298 to ptr, !dbg !38
  %fget302 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr301), !dbg !38
  %call303 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64, i64 %fget302), !dbg !38
  %ret.ptr304 = inttoptr i64 %call303 to ptr, !dbg !38
  ret ptr %ret.ptr304, !dbg !38

match.next295:                                    ; preds = %match.next280
  %ctor.ptr306 = call ptr @Expr.Spread(), !dbg !38
  %ctag.ptr307 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr306, i32 0, i32 0, !dbg !38
  %ctag.i8308 = load i8, ptr %ctag.ptr307, align 1, !dbg !38
  %ctag309 = zext i8 %ctag.i8308 to i64, !dbg !38
  %match.cmp310 = icmp eq i64 %tag, %ctag309, !dbg !38
  br i1 %match.cmp310, label %match.arm305, label %match.next311, !dbg !38

match.arm305:                                     ; preds = %match.next295
  %subj.ptr2312 = inttoptr i64 %v.i64 to ptr, !dbg !38
  %pay.ptr313 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2312, i32 0, i32 1, !dbg !38
  %payload314 = load i64, ptr %pay.ptr313, align 8, !dbg !38
  %self315 = load i64, ptr %self, align 8, !dbg !38
  %xm.ptr316 = inttoptr i64 %payload314 to ptr, !dbg !38
  %fget317 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr316), !dbg !38
  %call318 = call i64 @Lowerer.error(i64 %self315, i64 %fget317, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !38
  %TYPE_I64319 = load i64, ptr @TYPE_I64, align 8, !dbg !39
  %xm.ptr320 = inttoptr i64 %payload314 to ptr, !dbg !39
  %fget321 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr320), !dbg !39
  %call322 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64319, i64 %fget321), !dbg !39
  %ret.ptr323 = inttoptr i64 %call322 to ptr, !dbg !39
  ret ptr %ret.ptr323, !dbg !39

match.next311:                                    ; preds = %match.next295
  %ctor.ptr325 = call ptr @Expr.BitSlice(), !dbg !39
  %ctag.ptr326 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr325, i32 0, i32 0, !dbg !39
  %ctag.i8327 = load i8, ptr %ctag.ptr326, align 1, !dbg !39
  %ctag328 = zext i8 %ctag.i8327 to i64, !dbg !39
  %match.cmp329 = icmp eq i64 %tag, %ctag328, !dbg !39
  br i1 %match.cmp329, label %match.arm324, label %match.next330, !dbg !39

match.arm324:                                     ; preds = %match.next311
  %subj.ptr2331 = inttoptr i64 %v.i64 to ptr, !dbg !39
  %pay.ptr332 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2331, i32 0, i32 1, !dbg !39
  %payload333 = load i64, ptr %pay.ptr332, align 8, !dbg !39
  %self334 = load i64, ptr %self, align 8, !dbg !39
  %xm.ptr335 = inttoptr i64 %payload333 to ptr, !dbg !39
  %fget336 = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr335), !dbg !39
  %a.ptr337 = inttoptr i64 %self334 to ptr, !dbg !39
  %a.ptr338 = inttoptr i64 %fget336 to ptr, !dbg !39
  %call339 = call ptr @Lowerer.lower_expr(ptr %a.ptr337, ptr %a.ptr338), !dbg !39
  %r.nat = ptrtoint ptr %call339 to i64, !dbg !39
  %self340 = load i64, ptr %self, align 8, !dbg !39
  %xm.ptr341 = inttoptr i64 %payload333 to ptr, !dbg !39
  %fget342 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr341), !dbg !39
  %a.ptr343 = inttoptr i64 %self340 to ptr, !dbg !39
  %a.ptr344 = inttoptr i64 %fget342 to ptr, !dbg !39
  %call345 = call ptr @Lowerer.lower_expr(ptr %a.ptr343, ptr %a.ptr344), !dbg !39
  %r.nat346 = ptrtoint ptr %call345 to i64, !dbg !39
  %self347 = load i64, ptr %self, align 8, !dbg !39
  %xm.ptr348 = inttoptr i64 %payload333 to ptr, !dbg !39
  %fget349 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr348), !dbg !39
  %a.ptr350 = inttoptr i64 %self347 to ptr, !dbg !39
  %a.ptr351 = inttoptr i64 %fget349 to ptr, !dbg !39
  %call352 = call ptr @Lowerer.lower_expr(ptr %a.ptr350, ptr %a.ptr351), !dbg !39
  %r.nat353 = ptrtoint ptr %call352 to i64, !dbg !39
  %TYPE_I64354 = load i64, ptr @TYPE_I64, align 8, !dbg !40
  %xm.ptr355 = inttoptr i64 %payload333 to ptr, !dbg !40
  %fget356 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr355), !dbg !40
  %call357 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64354, i64 %fget356), !dbg !40
  %ret.ptr358 = inttoptr i64 %call357 to ptr, !dbg !40
  ret ptr %ret.ptr358, !dbg !40

match.next330:                                    ; preds = %match.next311
  %ctor.ptr360 = call ptr @Expr.Await(), !dbg !40
  %ctag.ptr361 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr360, i32 0, i32 0, !dbg !40
  %ctag.i8362 = load i8, ptr %ctag.ptr361, align 1, !dbg !40
  %ctag363 = zext i8 %ctag.i8362 to i64, !dbg !40
  %match.cmp364 = icmp eq i64 %tag, %ctag363, !dbg !40
  br i1 %match.cmp364, label %match.arm359, label %match.end, !dbg !40

match.arm359:                                     ; preds = %match.next330
  %subj.ptr2365 = inttoptr i64 %v.i64 to ptr, !dbg !40
  %pay.ptr366 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2365, i32 0, i32 1, !dbg !40
  %payload367 = load i64, ptr %pay.ptr366, align 8, !dbg !40
  %call368 = call i64 @AwaitExpr.__field_get_inner(i64 %payload367), !dbg !41
  %inner = alloca i64, align 8, !dbg !41
  store i64 %call368, ptr %inner, align 8, !dbg !41
    #dbg_declare(ptr %inner, !10, !DIExpression(), !42)
  %self369 = load i64, ptr %self, align 8, !dbg !11
  %a.ptr370 = inttoptr i64 %self369 to ptr, !dbg !11
  %a.ptr371 = inttoptr i64 %call368 to ptr, !dbg !11
  %call372 = call ptr @Lowerer.lower_expr(ptr %a.ptr370, ptr %a.ptr371), !dbg !11
  %r.nat373 = ptrtoint ptr %call372 to i64, !dbg !11
  %ret.ptr374 = inttoptr i64 %r.nat373 to ptr, !dbg !11
  ret ptr %ret.ptr374, !dbg !11
}

declare i64 @Expr.Ident()

define i64 @Lowerer.lower_ident(ptr %0, ptr %1) !dbg !43 {
entry:
  %self = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %self, align 8, !dbg !11
  %e = alloca ptr, align 8, !dbg !11
  store ptr %1, ptr %e, align 8, !dbg !11
  %id = alloca i64, align 8, !dbg !46
  %self1 = load i64, ptr %self, align 8, !dbg !46
  %e2 = load i64, ptr %e, align 8, !dbg !46
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !46
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !46
  %call = call i64 @Lowerer.resolve_name(i64 %self1, i64 %fget), !dbg !46
  store i64 %call, ptr %id, align 8, !dbg !46
    #dbg_declare(ptr %id, !45, !DIExpression(), !47)
  %id3 = load i64, ptr %id, align 8, !dbg !46
  %eq = icmp eq i64 %id3, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !48
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !48
  store i64 %call5, ptr %id, align 8, !dbg !48
  br label %merge, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !48
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %e6 = load i64, ptr %e, align 8, !dbg !49
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !49
  %fget8 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr7), !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %fget8, ptr %field, align 8, !dbg !49
  %id9 = load i64, ptr %id, align 8, !dbg !49
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %id9, ptr %field10, align 8, !dbg !49
  %e11 = load i64, ptr %e, align 8, !dbg !49
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !49
  %fget13 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr12), !dbg !49
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 %fget13, ptr %field14, align 8, !dbg !49
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !49
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %enum.ptr = call ptr @HirExpr.Ident(i64 %struct.i64), !dbg !49
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !49
  ret i64 %enum.i64, !dbg !49
}

declare i64 @Expr.IntLit()

define i64 @Lowerer.lower_int_lit(ptr %0, ptr %1) !dbg !50 {
entry:
  %self = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %self, align 8, !dbg !49
  %e = alloca ptr, align 8, !dbg !49
  store ptr %1, ptr %e, align 8, !dbg !49
  %e1 = load i64, ptr %e, align 8, !dbg !53
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !53
  %fget = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr), !dbg !53
  %call = call i64 @parse_int_literal(i64 %fget), !dbg !53
  %val = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %val, align 8, !dbg !53
    #dbg_declare(ptr %val, !52, !DIExpression(), !54)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !55
  %e2 = load i64, ptr %e, align 8, !dbg !55
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !55
  %fget4 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !55
  %call5 = call i64 @hir_int_lit(i64 %call, i64 %TYPE_I64, i64 %fget4), !dbg !55
  ret i64 %call5, !dbg !55
}

declare i64 @Expr.FloatLit()

define i64 @Lowerer.lower_float_lit(ptr %0, ptr %1) !dbg !56 {
entry:
  %self = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %self, align 8, !dbg !55
  %e = alloca ptr, align 8, !dbg !55
  store ptr %1, ptr %e, align 8, !dbg !55
  %e1 = load i64, ptr %e, align 8, !dbg !59
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !59
  %fget = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr), !dbg !59
  %call = call i64 @parse_float_literal(i64 %fget), !dbg !59
  %val = alloca i64, align 8, !dbg !59
  store i64 %call, ptr %val, align 8, !dbg !59
    #dbg_declare(ptr %val, !58, !DIExpression(), !60)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !61
  %e2 = load i64, ptr %e, align 8, !dbg !61
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !61
  %fget4 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !61
  %call5 = call i64 @hir_float_lit(i64 %call, i64 %TYPE_F64, i64 %fget4), !dbg !61
  ret i64 %call5, !dbg !61
}

declare i64 @Expr.StringLit()

define i64 @Lowerer.lower_string_lit(ptr %0, ptr %1) !dbg !62 {
entry:
  %self = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %self, align 8, !dbg !61
  %e = alloca ptr, align 8, !dbg !61
  store ptr %1, ptr %e, align 8, !dbg !61
  %e1 = load i64, ptr %e, align 8, !dbg !63
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !63
  %fget = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr), !dbg !63
  %e2 = load i64, ptr %e, align 8, !dbg !63
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !63
  %fget4 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !63
  %call = call i64 @hir_string_lit(i64 %fget, i64 %fget4), !dbg !63
  ret i64 %call, !dbg !63
}

declare i64 @Expr.BoolLit()

define i64 @Lowerer.lower_bool_lit(ptr %0, ptr %1) !dbg !64 {
entry:
  %self = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %self, align 8, !dbg !63
  %e = alloca ptr, align 8, !dbg !63
  store ptr %1, ptr %e, align 8, !dbg !63
  %e1 = load i64, ptr %e, align 8, !dbg !65
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !65
  %fget = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr), !dbg !65
  %e2 = load i64, ptr %e, align 8, !dbg !65
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !65
  %fget4 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr3), !dbg !65
  %call = call i64 @hir_bool_lit(i64 %fget, i64 %fget4), !dbg !65
  ret i64 %call, !dbg !65
}

declare i64 @Expr.Binary()

define i64 @Lowerer.lower_binary(ptr %0, ptr %1) !dbg !66 {
entry:
  %self = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %self, align 8, !dbg !65
  %e = alloca ptr, align 8, !dbg !65
  store ptr %1, ptr %e, align 8, !dbg !65
  %self1 = load i64, ptr %self, align 8, !dbg !71
  %e2 = load i64, ptr %e, align 8, !dbg !71
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !71
  %fget = call i64 @BinaryExpr.__field_get_left(ptr %xm.ptr), !dbg !71
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !71
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !71
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !71
  %r.nat = ptrtoint ptr %call to i64, !dbg !71
  %left = alloca i64, align 8, !dbg !71
  store i64 %r.nat, ptr %left, align 8, !dbg !71
    #dbg_declare(ptr %left, !68, !DIExpression(), !72)
  %self4 = load i64, ptr %self, align 8, !dbg !73
  %e5 = load i64, ptr %e, align 8, !dbg !73
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !73
  %fget7 = call i64 @BinaryExpr.__field_get_right(ptr %xm.ptr6), !dbg !73
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !73
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !73
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !73
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !73
  %right = alloca i64, align 8, !dbg !73
  store i64 %r.nat11, ptr %right, align 8, !dbg !73
    #dbg_declare(ptr %right, !69, !DIExpression(), !74)
  %call12 = call i64 @hir_expr_type(i64 %r.nat), !dbg !75
  %typ = alloca i64, align 8, !dbg !75
  store i64 %call12, ptr %typ, align 8, !dbg !75
    #dbg_declare(ptr %typ, !70, !DIExpression(), !76)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 %r.nat, ptr %field, align 8, !dbg !77
  %e13 = load i64, ptr %e, align 8, !dbg !77
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !77
  %fget15 = call i64 @BinaryExpr.__field_get_op(ptr %xm.ptr14), !dbg !77
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 %fget15, ptr %field16, align 8, !dbg !77
  %e17 = load i64, ptr %e, align 8, !dbg !77
  %xm.ptr18 = inttoptr i64 %e17 to ptr, !dbg !77
  %fget19 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr18), !dbg !77
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 %fget19, ptr %field20, align 8, !dbg !77
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !77
  store i64 %r.nat11, ptr %field21, align 8, !dbg !77
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !77
  store i64 %call12, ptr %field22, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !77
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !77
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !77
  ret i64 %enum.i64, !dbg !77
}

declare i64 @Expr.Unary()

define i64 @Lowerer.lower_unary(ptr %0, ptr %1) !dbg !78 {
entry:
  %self = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %self, align 8, !dbg !77
  %e = alloca ptr, align 8, !dbg !77
  store ptr %1, ptr %e, align 8, !dbg !77
  %self1 = load i64, ptr %self, align 8, !dbg !82
  %e2 = load i64, ptr %e, align 8, !dbg !82
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !82
  %fget = call i64 @UnaryExpr.__field_get_x(ptr %xm.ptr), !dbg !82
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !82
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !82
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !82
  %r.nat = ptrtoint ptr %call to i64, !dbg !82
  %operand = alloca i64, align 8, !dbg !82
  store i64 %r.nat, ptr %operand, align 8, !dbg !82
    #dbg_declare(ptr %operand, !80, !DIExpression(), !83)
  %call4 = call i64 @hir_expr_type(i64 %r.nat), !dbg !84
  %typ = alloca i64, align 8, !dbg !84
  store i64 %call4, ptr %typ, align 8, !dbg !84
    #dbg_declare(ptr %typ, !81, !DIExpression(), !85)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !86
  %e5 = load i64, ptr %e, align 8, !dbg !86
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !86
  %fget7 = call i64 @UnaryExpr.__field_get_op(ptr %xm.ptr6), !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !86
  store i64 %fget7, ptr %field, align 8, !dbg !86
  %e8 = load i64, ptr %e, align 8, !dbg !86
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !86
  %fget10 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr9), !dbg !86
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !86
  store i64 %fget10, ptr %field11, align 8, !dbg !86
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !86
  store i64 %r.nat, ptr %field12, align 8, !dbg !86
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !86
  store i64 %call4, ptr %field13, align 8, !dbg !86
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !86
  %enum.ptr = call ptr @HirExpr.Unary(i64 %struct.i64), !dbg !86
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !86
  ret i64 %enum.i64, !dbg !86
}

declare i64 @Expr.Call()

define i64 @Lowerer.lower_call(ptr %0, ptr %1) !dbg !87 {
entry:
  %self = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %self, align 8, !dbg !86
  %e = alloca ptr, align 8, !dbg !86
  store ptr %1, ptr %e, align 8, !dbg !86
  %self1 = load i64, ptr %self, align 8, !dbg !91
  %e2 = load i64, ptr %e, align 8, !dbg !91
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !91
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !91
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !91
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !91
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !91
  %r.nat = ptrtoint ptr %call to i64, !dbg !91
  %func = alloca i64, align 8, !dbg !91
  store i64 %r.nat, ptr %func, align 8, !dbg !91
    #dbg_declare(ptr %func, !89, !DIExpression(), !92)
  %args = alloca i64, align 8, !dbg !93
  %call4 = call i64 @List.new(), !dbg !93
  store i64 %call4, ptr %args, align 8, !dbg !93
    #dbg_declare(ptr %args, !90, !DIExpression(), !94)
  %e5 = load i64, ptr %e, align 8, !dbg !95
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !95
  %fget7 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr6), !dbg !95
  %len = call i64 @List.len(i64 %fget7), !dbg !95
  %__iter_i = alloca i64, align 8, !dbg !95
  %a = alloca i64, align 8, !dbg !95
  store i64 0, ptr %__iter_i, align 8, !dbg !95
  br label %iter.cond, !dbg !95

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !95
  %cmp = icmp slt i64 %i, %len, !dbg !95
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !95

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !95
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !95
  store i64 %elem, ptr %a, align 8, !dbg !95
  %args8 = load i64, ptr %args, align 8, !dbg !95
  %self9 = load i64, ptr %self, align 8, !dbg !95
  %a10 = load i64, ptr %a, align 8, !dbg !95
  %a.ptr11 = inttoptr i64 %self9 to ptr, !dbg !95
  %a.ptr12 = inttoptr i64 %a10 to ptr, !dbg !95
  %call13 = call ptr @Lowerer.lower_expr(ptr %a.ptr11, ptr %a.ptr12), !dbg !95
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !95
  %call15 = call i64 @List.push(i64 %args8, i64 %r.nat14), !dbg !95
  br label %iter.inc, !dbg !95

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !95
  %i.next = add i64 %i.inc, 1, !dbg !95
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !95
  br label %iter.cond, !dbg !95

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !96
  store i64 %r.nat, ptr %field, align 8, !dbg !96
  %e16 = load i64, ptr %e, align 8, !dbg !96
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !96
  %fget18 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr17), !dbg !96
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !96
  store i64 %fget18, ptr %field19, align 8, !dbg !96
  %args20 = load i64, ptr %args, align 8, !dbg !96
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !96
  store i64 %args20, ptr %field21, align 8, !dbg !96
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !96
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !96
  store i64 %TYPE_VOID, ptr %field22, align 8, !dbg !96
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !96
  %enum.ptr = call ptr @HirExpr.Call(i64 %struct.i64), !dbg !96
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !96
  ret i64 %enum.i64, !dbg !96
}

declare i64 @Expr.Field()

define i64 @Lowerer.lower_field(ptr %0, ptr %1) !dbg !97 {
entry:
  %self = alloca ptr, align 8, !dbg !96
  store ptr %0, ptr %self, align 8, !dbg !96
  %e = alloca ptr, align 8, !dbg !96
  store ptr %1, ptr %e, align 8, !dbg !96
  %self1 = load i64, ptr %self, align 8, !dbg !100
  %e2 = load i64, ptr %e, align 8, !dbg !100
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !100
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !100
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !100
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !100
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !100
  %r.nat = ptrtoint ptr %call to i64, !dbg !100
  %obj = alloca i64, align 8, !dbg !100
  store i64 %r.nat, ptr %obj, align 8, !dbg !100
    #dbg_declare(ptr %obj, !99, !DIExpression(), !101)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !102
  store i64 %r.nat, ptr %field, align 8, !dbg !102
  %e4 = load i64, ptr %e, align 8, !dbg !102
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !102
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !102
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !102
  store i64 %fget6, ptr %field7, align 8, !dbg !102
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !102
  store i64 0, ptr %field8, align 8, !dbg !102
  %e9 = load i64, ptr %e, align 8, !dbg !102
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !102
  %fget11 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr10), !dbg !102
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !102
  store i64 %fget11, ptr %field12, align 8, !dbg !102
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !102
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !102
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !102
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !102
  %enum.ptr = call ptr @HirExpr.FieldAccess(i64 %struct.i64), !dbg !102
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !102
  ret i64 %enum.i64, !dbg !102
}

declare i64 @Expr.Index()

define i64 @Lowerer.lower_index(ptr %0, ptr %1) !dbg !103 {
entry:
  %self = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %self, align 8, !dbg !102
  %e = alloca ptr, align 8, !dbg !102
  store ptr %1, ptr %e, align 8, !dbg !102
  %self1 = load i64, ptr %self, align 8, !dbg !107
  %e2 = load i64, ptr %e, align 8, !dbg !107
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !107
  %fget = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr), !dbg !107
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !107
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !107
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !107
  %r.nat = ptrtoint ptr %call to i64, !dbg !107
  %obj = alloca i64, align 8, !dbg !107
  store i64 %r.nat, ptr %obj, align 8, !dbg !107
    #dbg_declare(ptr %obj, !105, !DIExpression(), !108)
  %self4 = load i64, ptr %self, align 8, !dbg !109
  %e5 = load i64, ptr %e, align 8, !dbg !109
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !109
  %fget7 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr6), !dbg !109
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !109
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !109
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !109
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !109
  %idx = alloca i64, align 8, !dbg !109
  store i64 %r.nat11, ptr %idx, align 8, !dbg !109
    #dbg_declare(ptr %idx, !106, !DIExpression(), !110)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !111
  store i64 %r.nat, ptr %field, align 8, !dbg !111
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !111
  store i64 %r.nat11, ptr %field12, align 8, !dbg !111
  %e13 = load i64, ptr %e, align 8, !dbg !111
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !111
  %fget15 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr14), !dbg !111
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !111
  store i64 %fget15, ptr %field16, align 8, !dbg !111
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !111
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !111
  store i64 %TYPE_VOID, ptr %field17, align 8, !dbg !111
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !111
  %enum.ptr = call ptr @HirExpr.Index(i64 %struct.i64), !dbg !111
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !111
  ret i64 %enum.i64, !dbg !111
}

declare i64 @Expr.Propagate()

define i64 @Lowerer.lower_propagate(ptr %0, ptr %1) !dbg !112 {
entry:
  %self = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %self, align 8, !dbg !128
  %e = alloca ptr, align 8, !dbg !128
  store ptr %1, ptr %e, align 8, !dbg !128
  %self1 = load i64, ptr %self, align 8, !dbg !137
  %e2 = load i64, ptr %e, align 8, !dbg !137
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !137
  %fget = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr), !dbg !137
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !137
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !137
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !137
  %r.nat = ptrtoint ptr %call to i64, !dbg !137
  %inner = alloca i64, align 8, !dbg !137
  store i64 %r.nat, ptr %inner, align 8, !dbg !137
    #dbg_declare(ptr %inner, !114, !DIExpression(), !138)
  %self4 = load i64, ptr %self, align 8, !dbg !139
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !139
  %ok_id = alloca i64, align 8, !dbg !139
  store i64 %call5, ptr %ok_id, align 8, !dbg !139
    #dbg_declare(ptr %ok_id, !115, !DIExpression(), !140)
  %self6 = load i64, ptr %self, align 8, !dbg !141
  %call7 = call i64 @Lowerer.next_binding_id(i64 %self6), !dbg !141
  %err_id = alloca i64, align 8, !dbg !141
  store i64 %call7, ptr %err_id, align 8, !dbg !141
    #dbg_declare(ptr %err_id, !116, !DIExpression(), !142)
  %ok_inner = alloca i64, align 8, !dbg !143
  %call8 = call i64 @List.new(), !dbg !143
  store i64 %call8, ptr %ok_inner, align 8, !dbg !143
    #dbg_declare(ptr %ok_inner, !117, !DIExpression(), !144)
  %ok_inner9 = load i64, ptr %ok_inner, align 8, !dbg !143
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !143
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !143
  store i64 %call5, ptr %field10, align 8, !dbg !143
  %e11 = load i64, ptr %e, align 8, !dbg !143
  %xm.ptr12 = inttoptr i64 %e11 to ptr, !dbg !143
  %fget13 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr12), !dbg !143
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !143
  store i64 %fget13, ptr %field14, align 8, !dbg !143
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !143
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !143
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !143
  %call15 = call i64 @List.push(i64 %ok_inner9, i64 %enum.i64), !dbg !143
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !145
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !145
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !145
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !145
  %e19 = load i64, ptr %e, align 8, !dbg !145
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !145
  %fget21 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr20), !dbg !145
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !145
  store i64 %fget21, ptr %field22, align 8, !dbg !145
  %ok_inner23 = load i64, ptr %ok_inner, align 8, !dbg !145
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !145
  store i64 %ok_inner23, ptr %field24, align 8, !dbg !145
  %struct.i6425 = ptrtoint ptr %struct16 to i64, !dbg !145
  %enum.ptr26 = call ptr @HirPattern.Variant(i64 %struct.i6425), !dbg !145
  %enum.i6427 = ptrtoint ptr %enum.ptr26 to i64, !dbg !145
  %ok_pat = alloca i64, align 8, !dbg !145
  store i64 %enum.i6427, ptr %ok_pat, align 8, !dbg !145
    #dbg_declare(ptr %ok_pat, !118, !DIExpression(), !146)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !147
  %e28 = load i64, ptr %e, align 8, !dbg !147
  %xm.ptr29 = inttoptr i64 %e28 to ptr, !dbg !147
  %fget30 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr29), !dbg !147
  %call31 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call5, i64 %TYPE_VOID, i64 %fget30), !dbg !147
  %ok_body = alloca i64, align 8, !dbg !147
  store i64 %call31, ptr %ok_body, align 8, !dbg !147
    #dbg_declare(ptr %ok_body, !119, !DIExpression(), !148)
  %err_inner = alloca i64, align 8, !dbg !149
  %call32 = call i64 @List.new(), !dbg !149
  store i64 %call32, ptr %err_inner, align 8, !dbg !149
    #dbg_declare(ptr %err_inner, !120, !DIExpression(), !150)
  %err_inner33 = load i64, ptr %err_inner, align 8, !dbg !149
  %struct34 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !149
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 0, !dbg !149
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field35, align 8, !dbg !149
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 1, !dbg !149
  store i64 %call7, ptr %field36, align 8, !dbg !149
  %e37 = load i64, ptr %e, align 8, !dbg !149
  %xm.ptr38 = inttoptr i64 %e37 to ptr, !dbg !149
  %fget39 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr38), !dbg !149
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct34, i32 0, i32 2, !dbg !149
  store i64 %fget39, ptr %field40, align 8, !dbg !149
  %struct.i6441 = ptrtoint ptr %struct34 to i64, !dbg !149
  %enum.ptr42 = call ptr @HirPattern.Ident(i64 %struct.i6441), !dbg !149
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !149
  %call44 = call i64 @List.push(i64 %err_inner33, i64 %enum.i6443), !dbg !149
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !151
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !151
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field46, align 8, !dbg !151
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !151
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field47, align 8, !dbg !151
  %e48 = load i64, ptr %e, align 8, !dbg !151
  %xm.ptr49 = inttoptr i64 %e48 to ptr, !dbg !151
  %fget50 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr49), !dbg !151
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !151
  store i64 %fget50, ptr %field51, align 8, !dbg !151
  %err_inner52 = load i64, ptr %err_inner, align 8, !dbg !151
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 3, !dbg !151
  store i64 %err_inner52, ptr %field53, align 8, !dbg !151
  %struct.i6454 = ptrtoint ptr %struct45 to i64, !dbg !151
  %enum.ptr55 = call ptr @HirPattern.Variant(i64 %struct.i6454), !dbg !151
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !151
  %err_pat = alloca i64, align 8, !dbg !151
  store i64 %enum.i6456, ptr %err_pat, align 8, !dbg !151
    #dbg_declare(ptr %err_pat, !121, !DIExpression(), !152)
  %TYPE_VOID57 = load i64, ptr @TYPE_VOID, align 8, !dbg !153
  %e58 = load i64, ptr %e, align 8, !dbg !153
  %xm.ptr59 = inttoptr i64 %e58 to ptr, !dbg !153
  %fget60 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr59), !dbg !153
  %call61 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call7, i64 %TYPE_VOID57, i64 %fget60), !dbg !153
  %err_ref = alloca i64, align 8, !dbg !153
  store i64 %call61, ptr %err_ref, align 8, !dbg !153
    #dbg_declare(ptr %err_ref, !122, !DIExpression(), !154)
  %err_args = alloca i64, align 8, !dbg !155
  %call62 = call i64 @List.new(), !dbg !155
  store i64 %call62, ptr %err_args, align 8, !dbg !155
    #dbg_declare(ptr %err_args, !123, !DIExpression(), !156)
  %err_args63 = load i64, ptr %err_args, align 8, !dbg !155
  %call64 = call i64 @List.push(i64 %err_args63, i64 %call61), !dbg !155
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !157
  %TYPE_VOID66 = load i64, ptr @TYPE_VOID, align 8, !dbg !157
  %e67 = load i64, ptr %e, align 8, !dbg !157
  %xm.ptr68 = inttoptr i64 %e67 to ptr, !dbg !157
  %fget69 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr68), !dbg !157
  %call70 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 0, i64 %TYPE_VOID66, i64 %fget69), !dbg !157
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !157
  store i64 %call70, ptr %field71, align 8, !dbg !157
  %e72 = load i64, ptr %e, align 8, !dbg !157
  %xm.ptr73 = inttoptr i64 %e72 to ptr, !dbg !157
  %fget74 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr73), !dbg !157
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !157
  store i64 %fget74, ptr %field75, align 8, !dbg !157
  %err_args76 = load i64, ptr %err_args, align 8, !dbg !157
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !157
  store i64 %err_args76, ptr %field77, align 8, !dbg !157
  %TYPE_VOID78 = load i64, ptr @TYPE_VOID, align 8, !dbg !157
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !157
  store i64 %TYPE_VOID78, ptr %field79, align 8, !dbg !157
  %struct.i6480 = ptrtoint ptr %struct65 to i64, !dbg !157
  %enum.ptr81 = call ptr @HirExpr.Call(i64 %struct.i6480), !dbg !157
  %enum.i6482 = ptrtoint ptr %enum.ptr81 to i64, !dbg !157
  %err_wrap = alloca i64, align 8, !dbg !157
  store i64 %enum.i6482, ptr %err_wrap, align 8, !dbg !157
    #dbg_declare(ptr %err_wrap, !124, !DIExpression(), !158)
  %err_stmts = alloca i64, align 8, !dbg !159
  %call83 = call i64 @List.new(), !dbg !159
  store i64 %call83, ptr %err_stmts, align 8, !dbg !159
    #dbg_declare(ptr %err_stmts, !125, !DIExpression(), !160)
  %err_stmts84 = load i64, ptr %err_stmts, align 8, !dbg !159
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !159
  %e86 = load i64, ptr %e, align 8, !dbg !159
  %xm.ptr87 = inttoptr i64 %e86 to ptr, !dbg !159
  %fget88 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr87), !dbg !159
  %field89 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !159
  store i64 %fget88, ptr %field89, align 8, !dbg !159
  %tag = call i64 @Option.Some(), !dbg !159
  %shl = shl i64 %enum.i6482, 8, !dbg !159
  %enum = or i64 %shl, %tag, !dbg !159
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !159
  store i64 %enum, ptr %field90, align 8, !dbg !159
  %struct.i6491 = ptrtoint ptr %struct85 to i64, !dbg !159
  %enum.ptr92 = call ptr @HirStmt.Return(i64 %struct.i6491), !dbg !159
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !159
  %call94 = call i64 @List.push(i64 %err_stmts84, i64 %enum.i6493), !dbg !159
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !161
  %e96 = load i64, ptr %e, align 8, !dbg !161
  %xm.ptr97 = inttoptr i64 %e96 to ptr, !dbg !161
  %fget98 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr97), !dbg !161
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !161
  store i64 %fget98, ptr %field99, align 8, !dbg !161
  %err_stmts100 = load i64, ptr %err_stmts, align 8, !dbg !161
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !161
  store i64 %err_stmts100, ptr %field101, align 8, !dbg !161
  %etag = call i64 @Option.None(), !dbg !161
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !161
  store i64 %etag, ptr %field102, align 8, !dbg !161
  %TYPE_VOID103 = load i64, ptr @TYPE_VOID, align 8, !dbg !161
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct95, i32 0, i32 3, !dbg !161
  store i64 %TYPE_VOID103, ptr %field104, align 8, !dbg !161
  %struct.i64105 = ptrtoint ptr %struct95 to i64, !dbg !161
  %enum.ptr106 = call ptr @HirExpr.Block(i64 %struct.i64105), !dbg !161
  %enum.i64107 = ptrtoint ptr %enum.ptr106 to i64, !dbg !161
  %err_body = alloca i64, align 8, !dbg !161
  store i64 %enum.i64107, ptr %err_body, align 8, !dbg !161
    #dbg_declare(ptr %err_body, !126, !DIExpression(), !162)
  %arms = alloca i64, align 8, !dbg !163
  %call108 = call i64 @List.new(), !dbg !163
  store i64 %call108, ptr %arms, align 8, !dbg !163
    #dbg_declare(ptr %arms, !127, !DIExpression(), !164)
  %arms109 = load i64, ptr %arms, align 8, !dbg !163
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !163
  %field111 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !163
  store i64 %enum.i6427, ptr %field111, align 8, !dbg !163
  %e112 = load i64, ptr %e, align 8, !dbg !163
  %xm.ptr113 = inttoptr i64 %e112 to ptr, !dbg !163
  %fget114 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr113), !dbg !163
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !163
  store i64 %fget114, ptr %field115, align 8, !dbg !163
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !163
  store i64 %call31, ptr %field116, align 8, !dbg !163
  %struct.i64117 = ptrtoint ptr %struct110 to i64, !dbg !163
  %call118 = call i64 @List.push(i64 %arms109, i64 %struct.i64117), !dbg !163
  %arms119 = load i64, ptr %arms, align 8, !dbg !163
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !163
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !163
  store i64 %enum.i6456, ptr %field121, align 8, !dbg !163
  %e122 = load i64, ptr %e, align 8, !dbg !163
  %xm.ptr123 = inttoptr i64 %e122 to ptr, !dbg !163
  %fget124 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr123), !dbg !163
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !163
  store i64 %fget124, ptr %field125, align 8, !dbg !163
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !163
  store i64 %enum.i64107, ptr %field126, align 8, !dbg !163
  %struct.i64127 = ptrtoint ptr %struct120 to i64, !dbg !163
  %call128 = call i64 @List.push(i64 %arms119, i64 %struct.i64127), !dbg !163
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !165
  %e130 = load i64, ptr %e, align 8, !dbg !165
  %xm.ptr131 = inttoptr i64 %e130 to ptr, !dbg !165
  %fget132 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr131), !dbg !165
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !165
  store i64 %fget132, ptr %field133, align 8, !dbg !165
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !165
  store i64 %r.nat, ptr %field134, align 8, !dbg !165
  %arms135 = load i64, ptr %arms, align 8, !dbg !165
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 2, !dbg !165
  store i64 %arms135, ptr %field136, align 8, !dbg !165
  %TYPE_VOID137 = load i64, ptr @TYPE_VOID, align 8, !dbg !165
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct129, i32 0, i32 3, !dbg !165
  store i64 %TYPE_VOID137, ptr %field138, align 8, !dbg !165
  %struct.i64139 = ptrtoint ptr %struct129 to i64, !dbg !165
  %enum.ptr140 = call ptr @HirExpr.Match(i64 %struct.i64139), !dbg !165
  %enum.i64141 = ptrtoint ptr %enum.ptr140 to i64, !dbg !165
  ret i64 %enum.i64141, !dbg !165
}

declare i64 @Expr.Fallback()

define i64 @Lowerer.lower_fallback(ptr %0, ptr %1) !dbg !166 {
entry:
  %self = alloca ptr, align 8, !dbg !165
  store ptr %0, ptr %self, align 8, !dbg !165
  %e = alloca ptr, align 8, !dbg !165
  store ptr %1, ptr %e, align 8, !dbg !165
  %self1 = load i64, ptr %self, align 8, !dbg !170
  %e2 = load i64, ptr %e, align 8, !dbg !170
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !170
  %fget = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr), !dbg !170
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !170
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !170
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !170
  %r.nat = ptrtoint ptr %call to i64, !dbg !170
  %inner = alloca i64, align 8, !dbg !170
  store i64 %r.nat, ptr %inner, align 8, !dbg !170
    #dbg_declare(ptr %inner, !168, !DIExpression(), !171)
  %self4 = load i64, ptr %self, align 8, !dbg !172
  %e5 = load i64, ptr %e, align 8, !dbg !172
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !172
  %fget7 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr6), !dbg !172
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !172
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !172
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !172
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !172
  %default_expr = alloca i64, align 8, !dbg !172
  store i64 %r.nat11, ptr %default_expr, align 8, !dbg !172
    #dbg_declare(ptr %default_expr, !169, !DIExpression(), !173)
  %e12 = load i64, ptr %e, align 8, !dbg !172
  %xm.ptr13 = inttoptr i64 %e12 to ptr, !dbg !172
  %fget14 = call i64 @FallbackExpr.__field_get_is_or(ptr %xm.ptr13), !dbg !172
  %cond = trunc i64 %fget14 to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !174
  %e16 = load i64, ptr %e, align 8, !dbg !174
  %xm.ptr17 = inttoptr i64 %e16 to ptr, !dbg !174
  %fget18 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr17), !dbg !174
  %a.ptr19 = inttoptr i64 %self15 to ptr, !dbg !174
  %a.ptr20 = inttoptr i64 %r.nat to ptr, !dbg !174
  %a.ptr21 = inttoptr i64 %r.nat11 to ptr, !dbg !174
  %a.ptr22 = inttoptr i64 %fget18 to ptr, !dbg !174
  %call23 = call i64 @Lowerer.build_option_match(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22), !dbg !174
  ret i64 %call23, !dbg !174

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else
  %self24 = load i64, ptr %self, align 8, !dbg !175
  %e25 = load i64, ptr %e, align 8, !dbg !175
  %xm.ptr26 = inttoptr i64 %e25 to ptr, !dbg !175
  %fget27 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr26), !dbg !175
  %a.ptr28 = inttoptr i64 %self24 to ptr, !dbg !175
  %a.ptr29 = inttoptr i64 %r.nat to ptr, !dbg !175
  %a.ptr30 = inttoptr i64 %r.nat11 to ptr, !dbg !175
  %a.ptr31 = inttoptr i64 %fget27 to ptr, !dbg !175
  %call32 = call i64 @Lowerer.build_result_fallback_match(ptr %a.ptr28, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !175
  ret i64 %call32, !dbg !175
}

declare i64 @Expr.StructLiteral()

define i64 @Lowerer.lower_struct_lit(ptr %0, ptr %1) !dbg !176 {
entry:
  %self = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %self, align 8, !dbg !111
  %e = alloca ptr, align 8, !dbg !111
  store ptr %1, ptr %e, align 8, !dbg !111
  %fields = alloca i64, align 8, !dbg !183
  %call = call i64 @List.new(), !dbg !183
  store i64 %call, ptr %fields, align 8, !dbg !183
    #dbg_declare(ptr %fields, !178, !DIExpression(), !184)
  %e1 = load i64, ptr %e, align 8, !dbg !185
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !185
  %fget = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr), !dbg !185
  %len = call i64 @List.len(i64 %fget), !dbg !185
  %__iter_i = alloca i64, align 8, !dbg !185
  %fi = alloca i64, align 8, !dbg !185
  store i64 0, ptr %__iter_i, align 8, !dbg !185
  br label %iter.cond, !dbg !185

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !185
  %cmp = icmp slt i64 %i, %len, !dbg !185
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !185

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !185
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !185
  store i64 %elem, ptr %fi, align 8, !dbg !185
  %fi2 = load i64, ptr %fi, align 8, !dbg !186
  %call3 = call i64 @FieldInit.__field_get_value(i64 %fi2), !dbg !186
  %fi_val = alloca i64, align 8, !dbg !186
  store i64 %call3, ptr %fi_val, align 8, !dbg !186
    #dbg_declare(ptr %fi_val, !179, !DIExpression(), !187)
  %self4 = load i64, ptr %self, align 8, !dbg !188
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !188
  %a.ptr5 = inttoptr i64 %call3 to ptr, !dbg !188
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !188
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !188
  %val = alloca i64, align 8, !dbg !188
  store i64 %r.nat, ptr %val, align 8, !dbg !188
    #dbg_declare(ptr %val, !180, !DIExpression(), !189)
  %fi7 = load i64, ptr %fi, align 8, !dbg !190
  %call8 = call i64 @FieldInit.__field_get_name(i64 %fi7), !dbg !190
  %fi_name = alloca i64, align 8, !dbg !190
  store i64 %call8, ptr %fi_name, align 8, !dbg !190
    #dbg_declare(ptr %fi_name, !181, !DIExpression(), !191)
  %fi9 = load i64, ptr %fi, align 8, !dbg !192
  %call10 = call i64 @FieldInit.__field_get_pos(i64 %fi9), !dbg !192
  %fi_pos = alloca i64, align 8, !dbg !192
  store i64 %call10, ptr %fi_pos, align 8, !dbg !192
    #dbg_declare(ptr %fi_pos, !182, !DIExpression(), !193)
  %fields11 = load i64, ptr %fields, align 8, !dbg !192
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !192
  store i64 %call8, ptr %field, align 8, !dbg !192
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !192
  store i64 %call10, ptr %field12, align 8, !dbg !192
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !192
  store i64 %r.nat, ptr %field13, align 8, !dbg !192
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !192
  %call14 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !192
  br label %iter.inc, !dbg !192

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !192
  %i.next = add i64 %i.inc, 1, !dbg !192
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !192
  br label %iter.cond, !dbg !192

iter.end:                                         ; preds = %iter.cond
  %e15 = load i64, ptr %e, align 8, !dbg !192
  %xm.ptr16 = inttoptr i64 %e15 to ptr, !dbg !192
  %fget17 = call i64 @StructLitExpr.__field_get_spread(ptr %xm.ptr16), !dbg !192
  %match.res = alloca i64, align 8, !dbg !192
  store i64 0, ptr %match.res, align 8, !dbg !192
  %tag = and i64 %fget17, 255, !dbg !192
  %tag.val = call i64 @Option.Some(), !dbg !192
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !192
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !192

match.end:                                        ; preds = %match.arm23, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !192
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !194
  %e27 = load i64, ptr %e, align 8, !dbg !194
  %xm.ptr28 = inttoptr i64 %e27 to ptr, !dbg !194
  %fget29 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr28), !dbg !194
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !194
  store i64 %fget29, ptr %field30, align 8, !dbg !194
  %e31 = load i64, ptr %e, align 8, !dbg !194
  %xm.ptr32 = inttoptr i64 %e31 to ptr, !dbg !194
  %fget33 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr32), !dbg !194
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !194
  store i64 %fget33, ptr %field34, align 8, !dbg !194
  %fields35 = load i64, ptr %fields, align 8, !dbg !194
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !194
  store i64 %fields35, ptr %field36, align 8, !dbg !194
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !194
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !194
  store i64 %TYPE_VOID, ptr %field37, align 8, !dbg !194
  %struct.i6438 = ptrtoint ptr %struct26 to i64, !dbg !194
  %enum.ptr = call ptr @HirExpr.StructLit(i64 %struct.i6438), !dbg !194
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !194
  ret i64 %enum.i64, !dbg !194

match.arm:                                        ; preds = %iter.end
  %payload = ashr i64 %fget17, 8, !dbg !192
  %self18 = load i64, ptr %self, align 8, !dbg !192
  %e19 = load i64, ptr %e, align 8, !dbg !192
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !192
  %fget21 = call i64 @StructLitExpr.__field_get_lb_pos(ptr %xm.ptr20), !dbg !192
  %call22 = call i64 @Lowerer.error(i64 %self18, i64 %fget21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !192
  store i64 %call22, ptr %match.res, align 8, !dbg !192
  br label %match.end, !dbg !192

match.next:                                       ; preds = %iter.end
  %tag.val24 = call i64 @Option.None(), !dbg !192
  %match.cmp25 = icmp eq i64 %tag, %tag.val24, !dbg !192
  br i1 %match.cmp25, label %match.arm23, label %match.end, !dbg !192

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !192
}

declare i64 @Expr.ArrayLiteral()

define i64 @Lowerer.lower_array_lit(ptr %0, ptr %1) !dbg !195 {
entry:
  %self = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %self, align 8, !dbg !194
  %e = alloca ptr, align 8, !dbg !194
  store ptr %1, ptr %e, align 8, !dbg !194
  %elems = alloca i64, align 8, !dbg !198
  %call = call i64 @List.new(), !dbg !198
  store i64 %call, ptr %elems, align 8, !dbg !198
    #dbg_declare(ptr %elems, !197, !DIExpression(), !199)
  %e1 = load i64, ptr %e, align 8, !dbg !200
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !200
  %fget = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr), !dbg !200
  %len = call i64 @List.len(i64 %fget), !dbg !200
  %__iter_i = alloca i64, align 8, !dbg !200
  %el = alloca i64, align 8, !dbg !200
  store i64 0, ptr %__iter_i, align 8, !dbg !200
  br label %iter.cond, !dbg !200

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !200
  %cmp = icmp slt i64 %i, %len, !dbg !200
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !200

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !200
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !200
  store i64 %elem, ptr %el, align 8, !dbg !200
  %elems2 = load i64, ptr %elems, align 8, !dbg !200
  %self3 = load i64, ptr %self, align 8, !dbg !200
  %el4 = load i64, ptr %el, align 8, !dbg !200
  %a.ptr = inttoptr i64 %self3 to ptr, !dbg !200
  %a.ptr5 = inttoptr i64 %el4 to ptr, !dbg !200
  %call6 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr5), !dbg !200
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !200
  %call7 = call i64 @List.push(i64 %elems2, i64 %r.nat), !dbg !200
  br label %iter.inc, !dbg !200

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !200
  %i.next = add i64 %i.inc, 1, !dbg !200
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !200
  br label %iter.cond, !dbg !200

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !201
  %e8 = load i64, ptr %e, align 8, !dbg !201
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !201
  %fget10 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr9), !dbg !201
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !201
  store i64 %fget10, ptr %field, align 8, !dbg !201
  %elems11 = load i64, ptr %elems, align 8, !dbg !201
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !201
  store i64 %elems11, ptr %field12, align 8, !dbg !201
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !201
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !201
  store i64 %TYPE_VOID, ptr %field13, align 8, !dbg !201
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !201
  %enum.ptr = call ptr @HirExpr.ArrayLit(i64 %struct.i64), !dbg !201
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !201
  ret i64 %enum.i64, !dbg !201
}

declare i64 @Expr.If()

define i64 @Lowerer.lower_if(ptr %0, ptr %1) !dbg !202 {
entry:
  %self = alloca ptr, align 8, !dbg !201
  store ptr %0, ptr %self, align 8, !dbg !201
  %e = alloca ptr, align 8, !dbg !201
  store ptr %1, ptr %e, align 8, !dbg !201
  %self1 = load i64, ptr %self, align 8, !dbg !208
  %e2 = load i64, ptr %e, align 8, !dbg !208
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !208
  %fget = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr), !dbg !208
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !208
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !208
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !208
  %r.nat = ptrtoint ptr %call to i64, !dbg !208
  %cond = alloca i64, align 8, !dbg !208
  store i64 %r.nat, ptr %cond, align 8, !dbg !208
    #dbg_declare(ptr %cond, !204, !DIExpression(), !209)
  %self4 = load i64, ptr %self, align 8, !dbg !210
  %e5 = load i64, ptr %e, align 8, !dbg !210
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !210
  %fget7 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr6), !dbg !210
  %call8 = call i64 @Lowerer.lower_block(i64 %self4, i64 %fget7), !dbg !210
  %then_blk = alloca i64, align 8, !dbg !210
  store i64 %call8, ptr %then_blk, align 8, !dbg !210
    #dbg_declare(ptr %then_blk, !205, !DIExpression(), !211)
  %else_br = alloca i64, align 8, !dbg !212
  %etag = call i64 @Option.None(), !dbg !212
  store i64 %etag, ptr %else_br, align 8, !dbg !212
    #dbg_declare(ptr %else_br, !206, !DIExpression(), !213)
  %e9 = load i64, ptr %e, align 8, !dbg !212
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !212
  %fget11 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr10), !dbg !212
  %match.res = alloca i64, align 8, !dbg !212
  store i64 0, ptr %match.res, align 8, !dbg !212
  %tag = and i64 %fget11, 255, !dbg !212
  %tag.val = call i64 @Option.Some(), !dbg !212
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !212
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !212

match.end:                                        ; preds = %match.arm18, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !214
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !215
  %e21 = load i64, ptr %e, align 8, !dbg !215
  %xm.ptr22 = inttoptr i64 %e21 to ptr, !dbg !215
  %fget23 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr22), !dbg !215
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !215
  store i64 %fget23, ptr %field, align 8, !dbg !215
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !215
  store i64 %r.nat, ptr %field24, align 8, !dbg !215
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !215
  store i64 %call8, ptr %field25, align 8, !dbg !215
  %else_br26 = load i64, ptr %else_br, align 8, !dbg !215
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !215
  store i64 %else_br26, ptr %field27, align 8, !dbg !215
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !215
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !215
  store i64 %TYPE_VOID, ptr %field28, align 8, !dbg !215
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !215
  %enum.ptr = call ptr @HirExpr.If(i64 %struct.i64), !dbg !215
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !215
  ret i64 %enum.i64, !dbg !215

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget11, 8, !dbg !212
  %self12 = load i64, ptr %self, align 8, !dbg !216
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !216
  %a.ptr14 = inttoptr i64 %payload to ptr, !dbg !216
  %call15 = call ptr @Lowerer.lower_expr(ptr %a.ptr13, ptr %a.ptr14), !dbg !216
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !216
  %lowered = alloca i64, align 8, !dbg !216
  store i64 %r.nat16, ptr %lowered, align 8, !dbg !216
    #dbg_declare(ptr %lowered, !207, !DIExpression(), !217)
  %tag17 = call i64 @Option.Some(), !dbg !214
  %shl = shl i64 %r.nat16, 8, !dbg !214
  %enum = or i64 %shl, %tag17, !dbg !214
  store i64 %enum, ptr %else_br, align 8, !dbg !214
  store i64 %enum, ptr %match.res, align 8, !dbg !214
  br label %match.end, !dbg !214

match.next:                                       ; preds = %entry
  %tag.val19 = call i64 @Option.None(), !dbg !214
  %match.cmp20 = icmp eq i64 %tag, %tag.val19, !dbg !214
  br i1 %match.cmp20, label %match.arm18, label %match.end, !dbg !214

match.arm18:                                      ; preds = %match.next
  br label %match.end, !dbg !214
}

declare i64 @Expr.Match()

define i64 @Lowerer.lower_match(ptr %0, ptr %1) !dbg !218 {
entry:
  %self = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %self, align 8, !dbg !215
  %e = alloca ptr, align 8, !dbg !215
  store ptr %1, ptr %e, align 8, !dbg !215
  %self1 = load i64, ptr %self, align 8, !dbg !228
  %e2 = load i64, ptr %e, align 8, !dbg !228
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !228
  %fget = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr), !dbg !228
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !228
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !228
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !228
  %r.nat = ptrtoint ptr %call to i64, !dbg !228
  %subject = alloca i64, align 8, !dbg !228
  store i64 %r.nat, ptr %subject, align 8, !dbg !228
    #dbg_declare(ptr %subject, !220, !DIExpression(), !229)
  %arms = alloca i64, align 8, !dbg !230
  %call4 = call i64 @List.new(), !dbg !230
  store i64 %call4, ptr %arms, align 8, !dbg !230
    #dbg_declare(ptr %arms, !221, !DIExpression(), !231)
  %e5 = load i64, ptr %e, align 8, !dbg !232
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !232
  %fget7 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr6), !dbg !232
  %len = call i64 @List.len(i64 %fget7), !dbg !232
  %__iter_i = alloca i64, align 8, !dbg !232
  %arm = alloca i64, align 8, !dbg !232
  store i64 0, ptr %__iter_i, align 8, !dbg !232
  br label %iter.cond, !dbg !232

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !232
  %cmp = icmp slt i64 %i, %len, !dbg !232
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !232

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !232
  %elem = call i64 @List.__index(i64 %fget7, i64 %i.cur), !dbg !232
  store i64 %elem, ptr %arm, align 8, !dbg !232
  %self8 = load i64, ptr %self, align 8, !dbg !233
  %call9 = call i64 @Lowerer.save_scope(i64 %self8), !dbg !233
  %arm_depth = alloca i64, align 8, !dbg !233
  store i64 %call9, ptr %arm_depth, align 8, !dbg !233
    #dbg_declare(ptr %arm_depth, !222, !DIExpression(), !234)
  %arm10 = load i64, ptr %arm, align 8, !dbg !235
  %call11 = call i64 @MatchArm.__field_get_pattern(i64 %arm10), !dbg !235
  %arm_pat = alloca i64, align 8, !dbg !235
  store i64 %call11, ptr %arm_pat, align 8, !dbg !235
    #dbg_declare(ptr %arm_pat, !223, !DIExpression(), !236)
  %self12 = load i64, ptr %self, align 8, !dbg !237
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !237
  %a.ptr14 = inttoptr i64 %call11 to ptr, !dbg !237
  %call15 = call i64 @Lowerer.lower_pattern(ptr %a.ptr13, ptr %a.ptr14), !dbg !237
  %pat = alloca i64, align 8, !dbg !237
  store i64 %call15, ptr %pat, align 8, !dbg !237
    #dbg_declare(ptr %pat, !224, !DIExpression(), !238)
  %arm16 = load i64, ptr %arm, align 8, !dbg !239
  %call17 = call i64 @MatchArm.__field_get_body(i64 %arm16), !dbg !239
  %arm_body = alloca i64, align 8, !dbg !239
  store i64 %call17, ptr %arm_body, align 8, !dbg !239
    #dbg_declare(ptr %arm_body, !225, !DIExpression(), !240)
  %self18 = load i64, ptr %self, align 8, !dbg !241
  %a.ptr19 = inttoptr i64 %self18 to ptr, !dbg !241
  %a.ptr20 = inttoptr i64 %call17 to ptr, !dbg !241
  %call21 = call ptr @Lowerer.lower_expr(ptr %a.ptr19, ptr %a.ptr20), !dbg !241
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !241
  %body = alloca i64, align 8, !dbg !241
  store i64 %r.nat22, ptr %body, align 8, !dbg !241
    #dbg_declare(ptr %body, !226, !DIExpression(), !242)
  %arm23 = load i64, ptr %arm, align 8, !dbg !243
  %call24 = call i64 @MatchArm.__field_get_arrow_pos(i64 %arm23), !dbg !243
  %arm_pos = alloca i64, align 8, !dbg !243
  store i64 %call24, ptr %arm_pos, align 8, !dbg !243
    #dbg_declare(ptr %arm_pos, !227, !DIExpression(), !244)
  %arms25 = load i64, ptr %arms, align 8, !dbg !243
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !243
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !243
  store i64 %call15, ptr %field, align 8, !dbg !243
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !243
  store i64 %call24, ptr %field26, align 8, !dbg !243
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !243
  store i64 %r.nat22, ptr %field27, align 8, !dbg !243
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !243
  %call28 = call i64 @List.push(i64 %arms25, i64 %struct.i64), !dbg !243
  %self29 = load i64, ptr %self, align 8, !dbg !243
  %call30 = call i64 @Lowerer.restore_scope(i64 %self29, i64 %call9), !dbg !243
  br label %iter.inc, !dbg !243

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !243
  %i.next = add i64 %i.inc, 1, !dbg !243
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !243
  br label %iter.cond, !dbg !243

iter.end:                                         ; preds = %iter.cond
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !245
  %e32 = load i64, ptr %e, align 8, !dbg !245
  %xm.ptr33 = inttoptr i64 %e32 to ptr, !dbg !245
  %fget34 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr33), !dbg !245
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !245
  store i64 %fget34, ptr %field35, align 8, !dbg !245
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !245
  store i64 %r.nat, ptr %field36, align 8, !dbg !245
  %arms37 = load i64, ptr %arms, align 8, !dbg !245
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !245
  store i64 %arms37, ptr %field38, align 8, !dbg !245
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !245
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !245
  store i64 %TYPE_VOID, ptr %field39, align 8, !dbg !245
  %struct.i6440 = ptrtoint ptr %struct31 to i64, !dbg !245
  %enum.ptr = call ptr @HirExpr.Match(i64 %struct.i6440), !dbg !245
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !245
  ret i64 %enum.i64, !dbg !245
}

declare i64 @Expr.Block()

declare i64 @Lowerer.lower_block(i64, i64)

declare i64 @HirExpr.Block(i64)

declare i64 @Expr.Unsafe()

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @Expr.Range()

define i64 @Lowerer.lower_range(ptr %0, ptr %1) !dbg !246 {
entry:
  %self = alloca ptr, align 8, !dbg !250
  store ptr %0, ptr %self, align 8, !dbg !250
  %e = alloca ptr, align 8, !dbg !250
  store ptr %1, ptr %e, align 8, !dbg !250
  %self1 = load i64, ptr %self, align 8, !dbg !259
  %e2 = load i64, ptr %e, align 8, !dbg !259
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !259
  %fget = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr), !dbg !259
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !259
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !259
  %call = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !259
  %r.nat = ptrtoint ptr %call to i64, !dbg !259
  %start = alloca i64, align 8, !dbg !259
  store i64 %r.nat, ptr %start, align 8, !dbg !259
    #dbg_declare(ptr %start, !248, !DIExpression(), !260)
  %self4 = load i64, ptr %self, align 8, !dbg !261
  %e5 = load i64, ptr %e, align 8, !dbg !261
  %xm.ptr6 = inttoptr i64 %e5 to ptr, !dbg !261
  %fget7 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr6), !dbg !261
  %a.ptr8 = inttoptr i64 %self4 to ptr, !dbg !261
  %a.ptr9 = inttoptr i64 %fget7 to ptr, !dbg !261
  %call10 = call ptr @Lowerer.lower_expr(ptr %a.ptr8, ptr %a.ptr9), !dbg !261
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !261
  %end = alloca i64, align 8, !dbg !261
  store i64 %r.nat11, ptr %end, align 8, !dbg !261
    #dbg_declare(ptr %end, !249, !DIExpression(), !262)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !263
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !263
  store i64 %r.nat, ptr %field, align 8, !dbg !263
  %etag = call i64 @TokenKind.DotDot(), !dbg !263
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !263
  store i64 %etag, ptr %field12, align 8, !dbg !263
  %e13 = load i64, ptr %e, align 8, !dbg !263
  %xm.ptr14 = inttoptr i64 %e13 to ptr, !dbg !263
  %fget15 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr14), !dbg !263
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !263
  store i64 %fget15, ptr %field16, align 8, !dbg !263
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !263
  store i64 %r.nat11, ptr %field17, align 8, !dbg !263
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !263
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !263
  store i64 %TYPE_VOID, ptr %field18, align 8, !dbg !263
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !263
  %enum.ptr = call ptr @HirExpr.Binary(i64 %struct.i64), !dbg !263
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !263
  ret i64 %enum.i64, !dbg !263
}

declare i64 @Expr.Closure()

define i64 @Lowerer.lower_closure(ptr %0, ptr %1) !dbg !129 {
entry:
  %self = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %self, align 8, !dbg !245
  %e = alloca ptr, align 8, !dbg !245
  store ptr %1, ptr %e, align 8, !dbg !245
  %self1 = load i64, ptr %self, align 8, !dbg !264
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !264
  %scope_depth = alloca i64, align 8, !dbg !264
  store i64 %call, ptr %scope_depth, align 8, !dbg !264
    #dbg_declare(ptr %scope_depth, !131, !DIExpression(), !265)
  %params = alloca i64, align 8, !dbg !266
  %call2 = call i64 @List.new(), !dbg !266
  store i64 %call2, ptr %params, align 8, !dbg !266
    #dbg_declare(ptr %params, !132, !DIExpression(), !267)
  %e3 = load i64, ptr %e, align 8, !dbg !268
  %xm.ptr = inttoptr i64 %e3 to ptr, !dbg !268
  %fget = call i64 @ClosureExpr.__field_get_params(ptr %xm.ptr), !dbg !268
  %len = call i64 @List.len(i64 %fget), !dbg !268
  %__iter_i = alloca i64, align 8, !dbg !268
  %p = alloca i64, align 8, !dbg !268
  store i64 0, ptr %__iter_i, align 8, !dbg !268
  br label %iter.cond, !dbg !268

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !268
  %cmp = icmp slt i64 %i, %len, !dbg !268
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !268

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !268
  %elem = call i64 @List.__index(i64 %fget, i64 %i.cur), !dbg !268
  store i64 %elem, ptr %p, align 8, !dbg !268
  %self4 = load i64, ptr %self, align 8, !dbg !269
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !269
  %pid = alloca i64, align 8, !dbg !269
  store i64 %call5, ptr %pid, align 8, !dbg !269
    #dbg_declare(ptr %pid, !133, !DIExpression(), !270)
  %p6 = load i64, ptr %p, align 8, !dbg !271
  %call7 = call i64 @ClosureParam.__field_get_name(i64 %p6), !dbg !271
  %pname = alloca i64, align 8, !dbg !271
  store i64 %call7, ptr %pname, align 8, !dbg !271
    #dbg_declare(ptr %pname, !134, !DIExpression(), !272)
  %p8 = load i64, ptr %p, align 8, !dbg !273
  %call9 = call i64 @ClosureParam.__field_get_pos(i64 %p8), !dbg !273
  %ppos = alloca i64, align 8, !dbg !273
  store i64 %call9, ptr %ppos, align 8, !dbg !273
    #dbg_declare(ptr %ppos, !135, !DIExpression(), !274)
  %self10 = load i64, ptr %self, align 8, !dbg !273
  %call11 = call i64 @Lowerer.register_binding(i64 %self10, i64 %call7, i64 %call5), !dbg !273
  %params12 = load i64, ptr %params, align 8, !dbg !273
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !273
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !273
  store i64 %call7, ptr %field, align 8, !dbg !273
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !273
  store i64 %call5, ptr %field13, align 8, !dbg !273
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !273
  store i64 %call9, ptr %field14, align 8, !dbg !273
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !273
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !273
  store i64 %TYPE_VOID, ptr %field15, align 8, !dbg !273
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !273
  %call16 = call i64 @List.push(i64 %params12, i64 %struct.i64), !dbg !273
  br label %iter.inc, !dbg !273

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !273
  %i.next = add i64 %i.inc, 1, !dbg !273
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !273
  br label %iter.cond, !dbg !273

iter.end:                                         ; preds = %iter.cond
  %self17 = load i64, ptr %self, align 8, !dbg !275
  %e18 = load i64, ptr %e, align 8, !dbg !275
  %xm.ptr19 = inttoptr i64 %e18 to ptr, !dbg !275
  %fget20 = call i64 @ClosureExpr.__field_get_body(ptr %xm.ptr19), !dbg !275
  %a.ptr = inttoptr i64 %self17 to ptr, !dbg !275
  %a.ptr21 = inttoptr i64 %fget20 to ptr, !dbg !275
  %call22 = call ptr @Lowerer.lower_expr(ptr %a.ptr, ptr %a.ptr21), !dbg !275
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !275
  %body = alloca i64, align 8, !dbg !275
  store i64 %r.nat, ptr %body, align 8, !dbg !275
    #dbg_declare(ptr %body, !136, !DIExpression(), !276)
  %self23 = load i64, ptr %self, align 8, !dbg !275
  %call24 = call i64 @Lowerer.restore_scope(i64 %self23, i64 %call), !dbg !275
  %struct25 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !128
  %e26 = load i64, ptr %e, align 8, !dbg !128
  %xm.ptr27 = inttoptr i64 %e26 to ptr, !dbg !128
  %fget28 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr27), !dbg !128
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 0, !dbg !128
  store i64 %fget28, ptr %field29, align 8, !dbg !128
  %params30 = load i64, ptr %params, align 8, !dbg !128
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 1, !dbg !128
  store i64 %params30, ptr %field31, align 8, !dbg !128
  %TYPE_VOID32 = load i64, ptr @TYPE_VOID, align 8, !dbg !128
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 2, !dbg !128
  store i64 %TYPE_VOID32, ptr %field33, align 8, !dbg !128
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 3, !dbg !128
  store i64 %r.nat, ptr %field34, align 8, !dbg !128
  %call35 = call i64 @List.new(), !dbg !128
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 4, !dbg !128
  store i64 %call35, ptr %field36, align 8, !dbg !128
  %TYPE_VOID37 = load i64, ptr @TYPE_VOID, align 8, !dbg !128
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 5, !dbg !128
  store i64 %TYPE_VOID37, ptr %field38, align 8, !dbg !128
  %struct.i6439 = ptrtoint ptr %struct25 to i64, !dbg !128
  %enum.ptr = call ptr @HirExpr.Closure(i64 %struct.i6439), !dbg !128
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !128
  ret i64 %enum.i64, !dbg !128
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

declare i64 @Expr.Await()

declare i64 @AwaitExpr.__field_get_inner(i64)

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

define i64 @Lowerer.lower_pattern(ptr %0, ptr %1) !dbg !277 {
entry:
  %self = alloca ptr, align 8, !dbg !263
  store ptr %0, ptr %self, align 8, !dbg !263
  %e = alloca ptr, align 8, !dbg !263
  store ptr %1, ptr %e, align 8, !dbg !263
  %e1 = load ptr, ptr %e, align 8, !dbg !263
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !263
  %match.res = alloca i64, align 8, !dbg !263
  store i64 0, ptr %match.res, align 8, !dbg !263
  %is.null = icmp eq i64 %v.i64, 0, !dbg !263
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !263

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !263
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !263
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !263
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !263
  br label %tag.done, !dbg !263

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !263
  br label %tag.done, !dbg !263

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !263
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !263
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !263
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !263
  %ctag = zext i8 %ctag.i8 to i64, !dbg !263
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !263
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !263

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !291
  ret i64 %match.val, !dbg !291

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !263
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !263
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !263
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !263
  %fget = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr), !dbg !263
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !263
  %cond = trunc i64 %streq to i1, !dbg !263
  br i1 %cond, label %then, label %else, !dbg !263

match.next:                                       ; preds = %tag.done
  %ctor.ptr21 = call ptr @Expr.IntLit(), !dbg !292
  %ctag.ptr22 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr21, i32 0, i32 0, !dbg !292
  %ctag.i823 = load i8, ptr %ctag.ptr22, align 1, !dbg !292
  %ctag24 = zext i8 %ctag.i823 to i64, !dbg !292
  %match.cmp25 = icmp eq i64 %tag, %ctag24, !dbg !292
  br i1 %match.cmp25, label %match.arm20, label %match.next26, !dbg !292

then:                                             ; preds = %match.arm
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !293
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !293
  %fget3 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr2), !dbg !293
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !293
  store i64 %fget3, ptr %field, align 8, !dbg !293
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !293
  %enum.ptr = call ptr @HirPattern.Wildcard(i64 %struct.i64), !dbg !293
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !293
  ret i64 %enum.i64, !dbg !293

else:                                             ; preds = %match.arm
  br label %merge, !dbg !293

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !294
  %call = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !294
  %id = alloca i64, align 8, !dbg !294
  store i64 %call, ptr %id, align 8, !dbg !294
    #dbg_declare(ptr %id, !279, !DIExpression(), !295)
  %self5 = load i64, ptr %self, align 8, !dbg !294
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !294
  %fget7 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr6), !dbg !294
  %call8 = call i64 @Lowerer.register_binding(i64 %self5, i64 %fget7, i64 %call), !dbg !294
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !292
  %xm.ptr10 = inttoptr i64 %payload to ptr, !dbg !292
  %fget11 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr10), !dbg !292
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !292
  store i64 %fget11, ptr %field12, align 8, !dbg !292
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !292
  store i64 %call, ptr %field13, align 8, !dbg !292
  %xm.ptr14 = inttoptr i64 %payload to ptr, !dbg !292
  %fget15 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr14), !dbg !292
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 2, !dbg !292
  store i64 %fget15, ptr %field16, align 8, !dbg !292
  %struct.i6417 = ptrtoint ptr %struct9 to i64, !dbg !292
  %enum.ptr18 = call ptr @HirPattern.Ident(i64 %struct.i6417), !dbg !292
  %enum.i6419 = ptrtoint ptr %enum.ptr18 to i64, !dbg !292
  ret i64 %enum.i6419, !dbg !292

match.arm20:                                      ; preds = %match.next
  %subj.ptr227 = inttoptr i64 %v.i64 to ptr, !dbg !292
  %pay.ptr28 = getelementptr inbounds nuw %Expr, ptr %subj.ptr227, i32 0, i32 1, !dbg !292
  %payload29 = load i64, ptr %pay.ptr28, align 8, !dbg !292
  %xm.ptr30 = inttoptr i64 %payload29 to ptr, !dbg !296
  %fget31 = call i64 @IntLitExpr.__field_get_value(ptr %xm.ptr30), !dbg !296
  %call32 = call i64 @parse_int_literal(i64 %fget31), !dbg !296
  %val = alloca i64, align 8, !dbg !296
  store i64 %call32, ptr %val, align 8, !dbg !296
    #dbg_declare(ptr %val, !280, !DIExpression(), !297)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !298
  %xm.ptr33 = inttoptr i64 %payload29 to ptr, !dbg !298
  %fget34 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr33), !dbg !298
  %call35 = call i64 @hir_int_lit(i64 %call32, i64 %TYPE_I64, i64 %fget34), !dbg !298
  %lit = alloca i64, align 8, !dbg !298
  store i64 %call35, ptr %lit, align 8, !dbg !298
    #dbg_declare(ptr %lit, !281, !DIExpression(), !299)
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !300
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !300
  store i64 %call35, ptr %field37, align 8, !dbg !300
  %xm.ptr38 = inttoptr i64 %payload29 to ptr, !dbg !300
  %fget39 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr38), !dbg !300
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !300
  store i64 %fget39, ptr %field40, align 8, !dbg !300
  %struct.i6441 = ptrtoint ptr %struct36 to i64, !dbg !300
  %enum.ptr42 = call ptr @HirPattern.Literal(i64 %struct.i6441), !dbg !300
  %enum.i6443 = ptrtoint ptr %enum.ptr42 to i64, !dbg !300
  ret i64 %enum.i6443, !dbg !300

match.next26:                                     ; preds = %match.next
  %ctor.ptr45 = call ptr @Expr.FloatLit(), !dbg !300
  %ctag.ptr46 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr45, i32 0, i32 0, !dbg !300
  %ctag.i847 = load i8, ptr %ctag.ptr46, align 1, !dbg !300
  %ctag48 = zext i8 %ctag.i847 to i64, !dbg !300
  %match.cmp49 = icmp eq i64 %tag, %ctag48, !dbg !300
  br i1 %match.cmp49, label %match.arm44, label %match.next50, !dbg !300

match.arm44:                                      ; preds = %match.next26
  %subj.ptr251 = inttoptr i64 %v.i64 to ptr, !dbg !300
  %pay.ptr52 = getelementptr inbounds nuw %Expr, ptr %subj.ptr251, i32 0, i32 1, !dbg !300
  %payload53 = load i64, ptr %pay.ptr52, align 8, !dbg !300
  %xm.ptr54 = inttoptr i64 %payload53 to ptr, !dbg !301
  %fget55 = call i64 @FloatLitExpr.__field_get_value(ptr %xm.ptr54), !dbg !301
  %call56 = call i64 @parse_float_literal(i64 %fget55), !dbg !301
  %val57 = alloca i64, align 8, !dbg !301
  store i64 %call56, ptr %val57, align 8, !dbg !301
    #dbg_declare(ptr %val57, !282, !DIExpression(), !302)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !303
  %xm.ptr58 = inttoptr i64 %payload53 to ptr, !dbg !303
  %fget59 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr58), !dbg !303
  %call60 = call i64 @hir_float_lit(i64 %call56, i64 %TYPE_F64, i64 %fget59), !dbg !303
  %lit61 = alloca i64, align 8, !dbg !303
  store i64 %call60, ptr %lit61, align 8, !dbg !303
    #dbg_declare(ptr %lit61, !283, !DIExpression(), !304)
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !305
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !305
  store i64 %call60, ptr %field63, align 8, !dbg !305
  %xm.ptr64 = inttoptr i64 %payload53 to ptr, !dbg !305
  %fget65 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr64), !dbg !305
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !305
  store i64 %fget65, ptr %field66, align 8, !dbg !305
  %struct.i6467 = ptrtoint ptr %struct62 to i64, !dbg !305
  %enum.ptr68 = call ptr @HirPattern.Literal(i64 %struct.i6467), !dbg !305
  %enum.i6469 = ptrtoint ptr %enum.ptr68 to i64, !dbg !305
  ret i64 %enum.i6469, !dbg !305

match.next50:                                     ; preds = %match.next26
  %ctor.ptr71 = call ptr @Expr.StringLit(), !dbg !305
  %ctag.ptr72 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr71, i32 0, i32 0, !dbg !305
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !305
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !305
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !305
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !305

match.arm70:                                      ; preds = %match.next50
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !305
  %pay.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr277, i32 0, i32 1, !dbg !305
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !305
  %xm.ptr80 = inttoptr i64 %payload79 to ptr, !dbg !306
  %fget81 = call i64 @StringLitExpr.__field_get_value(ptr %xm.ptr80), !dbg !306
  %xm.ptr82 = inttoptr i64 %payload79 to ptr, !dbg !306
  %fget83 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr82), !dbg !306
  %call84 = call i64 @hir_string_lit(i64 %fget81, i64 %fget83), !dbg !306
  %lit85 = alloca i64, align 8, !dbg !306
  store i64 %call84, ptr %lit85, align 8, !dbg !306
    #dbg_declare(ptr %lit85, !284, !DIExpression(), !307)
  %struct86 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !308
  %field87 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 0, !dbg !308
  store i64 %call84, ptr %field87, align 8, !dbg !308
  %xm.ptr88 = inttoptr i64 %payload79 to ptr, !dbg !308
  %fget89 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr88), !dbg !308
  %field90 = getelementptr inbounds nuw { i64, i64 }, ptr %struct86, i32 0, i32 1, !dbg !308
  store i64 %fget89, ptr %field90, align 8, !dbg !308
  %struct.i6491 = ptrtoint ptr %struct86 to i64, !dbg !308
  %enum.ptr92 = call ptr @HirPattern.Literal(i64 %struct.i6491), !dbg !308
  %enum.i6493 = ptrtoint ptr %enum.ptr92 to i64, !dbg !308
  ret i64 %enum.i6493, !dbg !308

match.next76:                                     ; preds = %match.next50
  %ctor.ptr95 = call ptr @Expr.BoolLit(), !dbg !308
  %ctag.ptr96 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr95, i32 0, i32 0, !dbg !308
  %ctag.i897 = load i8, ptr %ctag.ptr96, align 1, !dbg !308
  %ctag98 = zext i8 %ctag.i897 to i64, !dbg !308
  %match.cmp99 = icmp eq i64 %tag, %ctag98, !dbg !308
  br i1 %match.cmp99, label %match.arm94, label %match.next100, !dbg !308

match.arm94:                                      ; preds = %match.next76
  %subj.ptr2101 = inttoptr i64 %v.i64 to ptr, !dbg !308
  %pay.ptr102 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2101, i32 0, i32 1, !dbg !308
  %payload103 = load i64, ptr %pay.ptr102, align 8, !dbg !308
  %xm.ptr104 = inttoptr i64 %payload103 to ptr, !dbg !309
  %fget105 = call i64 @BoolLitExpr.__field_get_value(ptr %xm.ptr104), !dbg !309
  %xm.ptr106 = inttoptr i64 %payload103 to ptr, !dbg !309
  %fget107 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr106), !dbg !309
  %call108 = call i64 @hir_bool_lit(i64 %fget105, i64 %fget107), !dbg !309
  %lit109 = alloca i64, align 8, !dbg !309
  store i64 %call108, ptr %lit109, align 8, !dbg !309
    #dbg_declare(ptr %lit109, !285, !DIExpression(), !310)
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !311
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !311
  store i64 %call108, ptr %field111, align 8, !dbg !311
  %xm.ptr112 = inttoptr i64 %payload103 to ptr, !dbg !311
  %fget113 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr112), !dbg !311
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !311
  store i64 %fget113, ptr %field114, align 8, !dbg !311
  %struct.i64115 = ptrtoint ptr %struct110 to i64, !dbg !311
  %enum.ptr116 = call ptr @HirPattern.Literal(i64 %struct.i64115), !dbg !311
  %enum.i64117 = ptrtoint ptr %enum.ptr116 to i64, !dbg !311
  ret i64 %enum.i64117, !dbg !311

match.next100:                                    ; preds = %match.next76
  %ctor.ptr119 = call ptr @Expr.Call(), !dbg !311
  %ctag.ptr120 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr119, i32 0, i32 0, !dbg !311
  %ctag.i8121 = load i8, ptr %ctag.ptr120, align 1, !dbg !311
  %ctag122 = zext i8 %ctag.i8121 to i64, !dbg !311
  %match.cmp123 = icmp eq i64 %tag, %ctag122, !dbg !311
  br i1 %match.cmp123, label %match.arm118, label %match.next124, !dbg !311

match.arm118:                                     ; preds = %match.next100
  %subj.ptr2125 = inttoptr i64 %v.i64 to ptr, !dbg !311
  %pay.ptr126 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2125, i32 0, i32 1, !dbg !311
  %payload127 = load i64, ptr %pay.ptr126, align 8, !dbg !311
  %self128 = load i64, ptr %self, align 8, !dbg !312
  %a.ptr = inttoptr i64 %self128 to ptr, !dbg !312
  %a.ptr129 = inttoptr i64 %payload127 to ptr, !dbg !312
  %call130 = call i64 @Lowerer.lower_variant_pattern(ptr %a.ptr, ptr %a.ptr129), !dbg !312
  ret i64 %call130, !dbg !312

match.next124:                                    ; preds = %match.next100
  %ctor.ptr132 = call ptr @Expr.Field(), !dbg !312
  %ctag.ptr133 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr132, i32 0, i32 0, !dbg !312
  %ctag.i8134 = load i8, ptr %ctag.ptr133, align 1, !dbg !312
  %ctag135 = zext i8 %ctag.i8134 to i64, !dbg !312
  %match.cmp136 = icmp eq i64 %tag, %ctag135, !dbg !312
  br i1 %match.cmp136, label %match.arm131, label %match.next137, !dbg !312

match.arm131:                                     ; preds = %match.next124
  %subj.ptr2138 = inttoptr i64 %v.i64 to ptr, !dbg !312
  %pay.ptr139 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2138, i32 0, i32 1, !dbg !312
  %payload140 = load i64, ptr %pay.ptr139, align 8, !dbg !312
  %self141 = load i64, ptr %self, align 8, !dbg !313
  %a.ptr142 = inttoptr i64 %self141 to ptr, !dbg !313
  %a.ptr143 = inttoptr i64 %payload140 to ptr, !dbg !313
  %call144 = call i64 @Lowerer.lower_field_pattern(ptr %a.ptr142, ptr %a.ptr143), !dbg !313
  ret i64 %call144, !dbg !313

match.next137:                                    ; preds = %match.next124
  %ctor.ptr146 = call ptr @Expr.Range(), !dbg !313
  %ctag.ptr147 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr146, i32 0, i32 0, !dbg !313
  %ctag.i8148 = load i8, ptr %ctag.ptr147, align 1, !dbg !313
  %ctag149 = zext i8 %ctag.i8148 to i64, !dbg !313
  %match.cmp150 = icmp eq i64 %tag, %ctag149, !dbg !313
  br i1 %match.cmp150, label %match.arm145, label %match.next151, !dbg !313

match.arm145:                                     ; preds = %match.next137
  %subj.ptr2152 = inttoptr i64 %v.i64 to ptr, !dbg !313
  %pay.ptr153 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2152, i32 0, i32 1, !dbg !313
  %payload154 = load i64, ptr %pay.ptr153, align 8, !dbg !313
  %self155 = load i64, ptr %self, align 8, !dbg !314
  %xm.ptr156 = inttoptr i64 %payload154 to ptr, !dbg !314
  %fget157 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr156), !dbg !314
  %a.ptr158 = inttoptr i64 %self155 to ptr, !dbg !314
  %a.ptr159 = inttoptr i64 %fget157 to ptr, !dbg !314
  %call160 = call ptr @Lowerer.lower_expr(ptr %a.ptr158, ptr %a.ptr159), !dbg !314
  %r.nat = ptrtoint ptr %call160 to i64, !dbg !314
  %start = alloca i64, align 8, !dbg !314
  store i64 %r.nat, ptr %start, align 8, !dbg !314
    #dbg_declare(ptr %start, !286, !DIExpression(), !315)
  %self161 = load i64, ptr %self, align 8, !dbg !316
  %xm.ptr162 = inttoptr i64 %payload154 to ptr, !dbg !316
  %fget163 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr162), !dbg !316
  %a.ptr164 = inttoptr i64 %self161 to ptr, !dbg !316
  %a.ptr165 = inttoptr i64 %fget163 to ptr, !dbg !316
  %call166 = call ptr @Lowerer.lower_expr(ptr %a.ptr164, ptr %a.ptr165), !dbg !316
  %r.nat167 = ptrtoint ptr %call166 to i64, !dbg !316
  %end = alloca i64, align 8, !dbg !316
  store i64 %r.nat167, ptr %end, align 8, !dbg !316
    #dbg_declare(ptr %end, !287, !DIExpression(), !317)
  %struct168 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !318
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 0, !dbg !318
  store i64 %r.nat, ptr %field169, align 8, !dbg !318
  %etag = call i64 @TokenKind.DotDot(), !dbg !318
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 1, !dbg !318
  store i64 %etag, ptr %field170, align 8, !dbg !318
  %xm.ptr171 = inttoptr i64 %payload154 to ptr, !dbg !318
  %fget172 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr171), !dbg !318
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 2, !dbg !318
  store i64 %fget172, ptr %field173, align 8, !dbg !318
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 3, !dbg !318
  store i64 %r.nat167, ptr %field174, align 8, !dbg !318
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !318
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct168, i32 0, i32 4, !dbg !318
  store i64 %TYPE_VOID, ptr %field175, align 8, !dbg !318
  %struct.i64176 = ptrtoint ptr %struct168 to i64, !dbg !318
  %enum.ptr177 = call ptr @HirExpr.Binary(i64 %struct.i64176), !dbg !318
  %enum.i64178 = ptrtoint ptr %enum.ptr177 to i64, !dbg !318
  %range_expr = alloca i64, align 8, !dbg !318
  store i64 %enum.i64178, ptr %range_expr, align 8, !dbg !318
    #dbg_declare(ptr %range_expr, !288, !DIExpression(), !319)
  %struct179 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !320
  %field180 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 0, !dbg !320
  store i64 %enum.i64178, ptr %field180, align 8, !dbg !320
  %xm.ptr181 = inttoptr i64 %payload154 to ptr, !dbg !320
  %fget182 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr181), !dbg !320
  %field183 = getelementptr inbounds nuw { i64, i64 }, ptr %struct179, i32 0, i32 1, !dbg !320
  store i64 %fget182, ptr %field183, align 8, !dbg !320
  %struct.i64184 = ptrtoint ptr %struct179 to i64, !dbg !320
  %enum.ptr185 = call ptr @HirPattern.Literal(i64 %struct.i64184), !dbg !320
  %enum.i64186 = ptrtoint ptr %enum.ptr185 to i64, !dbg !320
  ret i64 %enum.i64186, !dbg !320

match.next151:                                    ; preds = %match.next137
  br label %match.arm187, !dbg !320

match.arm187:                                     ; preds = %match.next151
  %self188 = load i64, ptr %self, align 8, !dbg !321
  %e189 = load ptr, ptr %e, align 8, !dbg !321
  %v.i64190 = ptrtoint ptr %e189 to i64, !dbg !321
  %a.ptr191 = inttoptr i64 %self188 to ptr, !dbg !321
  %a.ptr192 = inttoptr i64 %v.i64190 to ptr, !dbg !321
  %call193 = call ptr @Lowerer.lower_expr(ptr %a.ptr191, ptr %a.ptr192), !dbg !321
  %r.nat194 = ptrtoint ptr %call193 to i64, !dbg !321
  %expr = alloca i64, align 8, !dbg !321
  store i64 %r.nat194, ptr %expr, align 8, !dbg !321
    #dbg_declare(ptr %expr, !289, !DIExpression(), !322)
  %e195 = load ptr, ptr %e, align 8, !dbg !323
  %v.i64196 = ptrtoint ptr %e195 to i64, !dbg !323
  %a.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !323
  %call198 = call i64 @pattern_pos(ptr %a.ptr197), !dbg !323
  %pos = alloca i64, align 8, !dbg !323
  store i64 %call198, ptr %pos, align 8, !dbg !323
    #dbg_declare(ptr %pos, !290, !DIExpression(), !324)
  %struct199 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !291
  %field200 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 0, !dbg !291
  store i64 %r.nat194, ptr %field200, align 8, !dbg !291
  %field201 = getelementptr inbounds nuw { i64, i64 }, ptr %struct199, i32 0, i32 1, !dbg !291
  store i64 %call198, ptr %field201, align 8, !dbg !291
  %struct.i64202 = ptrtoint ptr %struct199 to i64, !dbg !291
  %enum.ptr203 = call ptr @HirPattern.Literal(i64 %struct.i64202), !dbg !291
  %enum.i64204 = ptrtoint ptr %enum.ptr203 to i64, !dbg !291
  ret i64 %enum.i64204, !dbg !291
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

define i64 @Lowerer.build_option_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !325 {
entry:
  %self = alloca ptr, align 8, !dbg !175
  store ptr %0, ptr %self, align 8, !dbg !175
  %inner = alloca ptr, align 8, !dbg !175
  store i64 %1, ptr %inner, align 8, !dbg !175
  %default_expr = alloca ptr, align 8, !dbg !175
  store i64 %2, ptr %default_expr, align 8, !dbg !175
  %pos = alloca i64, align 8, !dbg !175
  store i64 %3, ptr %pos, align 8, !dbg !175
  %self1 = load i64, ptr %self, align 8, !dbg !333
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !333
  %val_id = alloca i64, align 8, !dbg !333
  store i64 %call, ptr %val_id, align 8, !dbg !333
    #dbg_declare(ptr %val_id, !327, !DIExpression(), !334)
  %some_inner = alloca i64, align 8, !dbg !335
  %call2 = call i64 @List.new(), !dbg !335
  store i64 %call2, ptr %some_inner, align 8, !dbg !335
    #dbg_declare(ptr %some_inner, !328, !DIExpression(), !336)
  %some_inner3 = load i64, ptr %some_inner, align 8, !dbg !335
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !335
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !335
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !335
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !335
  store i64 %call, ptr %field4, align 8, !dbg !335
  %pos5 = load i64, ptr %pos, align 8, !dbg !335
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !335
  store i64 %pos5, ptr %field6, align 8, !dbg !335
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !335
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !335
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !335
  %call7 = call i64 @List.push(i64 %some_inner3, i64 %enum.i64), !dbg !335
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !337
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !337
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !337
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !337
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !337
  %pos11 = load i64, ptr %pos, align 8, !dbg !337
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !337
  store i64 %pos11, ptr %field12, align 8, !dbg !337
  %some_inner13 = load i64, ptr %some_inner, align 8, !dbg !337
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !337
  store i64 %some_inner13, ptr %field14, align 8, !dbg !337
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !337
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !337
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !337
  %some_pat = alloca i64, align 8, !dbg !337
  store i64 %enum.i6417, ptr %some_pat, align 8, !dbg !337
    #dbg_declare(ptr %some_pat, !329, !DIExpression(), !338)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !339
  %pos18 = load i64, ptr %pos, align 8, !dbg !339
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !339
  %some_body = alloca i64, align 8, !dbg !339
  store i64 %call19, ptr %some_body, align 8, !dbg !339
    #dbg_declare(ptr %some_body, !330, !DIExpression(), !340)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !341
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !341
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !341
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !341
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !341
  %pos23 = load i64, ptr %pos, align 8, !dbg !341
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !341
  store i64 %pos23, ptr %field24, align 8, !dbg !341
  %call25 = call i64 @List.new(), !dbg !341
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !341
  store i64 %call25, ptr %field26, align 8, !dbg !341
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !341
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !341
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !341
  %none_pat = alloca i64, align 8, !dbg !341
  store i64 %enum.i6429, ptr %none_pat, align 8, !dbg !341
    #dbg_declare(ptr %none_pat, !331, !DIExpression(), !342)
  %arms = alloca i64, align 8, !dbg !343
  %call30 = call i64 @List.new(), !dbg !343
  store i64 %call30, ptr %arms, align 8, !dbg !343
    #dbg_declare(ptr %arms, !332, !DIExpression(), !344)
  %arms31 = load i64, ptr %arms, align 8, !dbg !343
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !343
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !343
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !343
  %pos34 = load i64, ptr %pos, align 8, !dbg !343
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !343
  store i64 %pos34, ptr %field35, align 8, !dbg !343
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !343
  store i64 %call19, ptr %field36, align 8, !dbg !343
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !343
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !343
  %arms39 = load i64, ptr %arms, align 8, !dbg !343
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !343
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !343
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !343
  %pos42 = load i64, ptr %pos, align 8, !dbg !343
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !343
  store i64 %pos42, ptr %field43, align 8, !dbg !343
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !343
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !343
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !343
  store i64 %v.i64, ptr %field45, align 8, !dbg !343
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !343
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !343
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !345
  %pos49 = load i64, ptr %pos, align 8, !dbg !345
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !345
  store i64 %pos49, ptr %field50, align 8, !dbg !345
  %inner51 = load ptr, ptr %inner, align 8, !dbg !345
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !345
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !345
  store i64 %v.i6452, ptr %field53, align 8, !dbg !345
  %arms54 = load i64, ptr %arms, align 8, !dbg !345
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !345
  store i64 %arms54, ptr %field55, align 8, !dbg !345
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !345
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !345
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !345
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !345
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !345
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !345
  ret i64 %enum.i6460, !dbg !345
}

declare i64 @FallbackExpr.__field_get_op_pos(i64)

define i64 @Lowerer.build_result_fallback_match(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !251 {
entry:
  %self = alloca ptr, align 8, !dbg !345
  store ptr %0, ptr %self, align 8, !dbg !345
  %inner = alloca ptr, align 8, !dbg !345
  store i64 %1, ptr %inner, align 8, !dbg !345
  %default_expr = alloca ptr, align 8, !dbg !345
  store i64 %2, ptr %default_expr, align 8, !dbg !345
  %pos = alloca i64, align 8, !dbg !345
  store i64 %3, ptr %pos, align 8, !dbg !345
  %self1 = load i64, ptr %self, align 8, !dbg !346
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !346
  %ok_id = alloca i64, align 8, !dbg !346
  store i64 %call, ptr %ok_id, align 8, !dbg !346
    #dbg_declare(ptr %ok_id, !253, !DIExpression(), !347)
  %ok_inner = alloca i64, align 8, !dbg !348
  %call2 = call i64 @List.new(), !dbg !348
  store i64 %call2, ptr %ok_inner, align 8, !dbg !348
    #dbg_declare(ptr %ok_inner, !254, !DIExpression(), !349)
  %ok_inner3 = load i64, ptr %ok_inner, align 8, !dbg !348
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !348
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !348
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !348
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !348
  store i64 %call, ptr %field4, align 8, !dbg !348
  %pos5 = load i64, ptr %pos, align 8, !dbg !348
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !348
  store i64 %pos5, ptr %field6, align 8, !dbg !348
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !348
  %enum.ptr = call ptr @HirPattern.Ident(i64 %struct.i64), !dbg !348
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !348
  %call7 = call i64 @List.push(i64 %ok_inner3, i64 %enum.i64), !dbg !348
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !350
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !350
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !350
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !350
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !350
  %pos11 = load i64, ptr %pos, align 8, !dbg !350
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !350
  store i64 %pos11, ptr %field12, align 8, !dbg !350
  %ok_inner13 = load i64, ptr %ok_inner, align 8, !dbg !350
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !350
  store i64 %ok_inner13, ptr %field14, align 8, !dbg !350
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !350
  %enum.ptr16 = call ptr @HirPattern.Variant(i64 %struct.i6415), !dbg !350
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !350
  %ok_pat = alloca i64, align 8, !dbg !350
  store i64 %enum.i6417, ptr %ok_pat, align 8, !dbg !350
    #dbg_declare(ptr %ok_pat, !255, !DIExpression(), !351)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !352
  %pos18 = load i64, ptr %pos, align 8, !dbg !352
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !352
  %ok_body = alloca i64, align 8, !dbg !352
  store i64 %call19, ptr %ok_body, align 8, !dbg !352
    #dbg_declare(ptr %ok_body, !256, !DIExpression(), !353)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !354
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !354
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !354
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !354
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !354
  %pos23 = load i64, ptr %pos, align 8, !dbg !354
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !354
  store i64 %pos23, ptr %field24, align 8, !dbg !354
  %call25 = call i64 @List.new(), !dbg !354
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !354
  store i64 %call25, ptr %field26, align 8, !dbg !354
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !354
  %enum.ptr28 = call ptr @HirPattern.Variant(i64 %struct.i6427), !dbg !354
  %enum.i6429 = ptrtoint ptr %enum.ptr28 to i64, !dbg !354
  %err_pat = alloca i64, align 8, !dbg !354
  store i64 %enum.i6429, ptr %err_pat, align 8, !dbg !354
    #dbg_declare(ptr %err_pat, !257, !DIExpression(), !355)
  %arms = alloca i64, align 8, !dbg !356
  %call30 = call i64 @List.new(), !dbg !356
  store i64 %call30, ptr %arms, align 8, !dbg !356
    #dbg_declare(ptr %arms, !258, !DIExpression(), !357)
  %arms31 = load i64, ptr %arms, align 8, !dbg !356
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !356
  store i64 %enum.i6417, ptr %field33, align 8, !dbg !356
  %pos34 = load i64, ptr %pos, align 8, !dbg !356
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !356
  store i64 %pos34, ptr %field35, align 8, !dbg !356
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !356
  store i64 %call19, ptr %field36, align 8, !dbg !356
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !356
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !356
  %arms39 = load i64, ptr %arms, align 8, !dbg !356
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !356
  store i64 %enum.i6429, ptr %field41, align 8, !dbg !356
  %pos42 = load i64, ptr %pos, align 8, !dbg !356
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !356
  store i64 %pos42, ptr %field43, align 8, !dbg !356
  %default_expr44 = load ptr, ptr %default_expr, align 8, !dbg !356
  %v.i64 = ptrtoint ptr %default_expr44 to i64, !dbg !356
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !356
  store i64 %v.i64, ptr %field45, align 8, !dbg !356
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !356
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !356
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !250
  %pos49 = load i64, ptr %pos, align 8, !dbg !250
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !250
  store i64 %pos49, ptr %field50, align 8, !dbg !250
  %inner51 = load ptr, ptr %inner, align 8, !dbg !250
  %v.i6452 = ptrtoint ptr %inner51 to i64, !dbg !250
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !250
  store i64 %v.i6452, ptr %field53, align 8, !dbg !250
  %arms54 = load i64, ptr %arms, align 8, !dbg !250
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !250
  store i64 %arms54, ptr %field55, align 8, !dbg !250
  %TYPE_VOID56 = load i64, ptr @TYPE_VOID, align 8, !dbg !250
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !250
  store i64 %TYPE_VOID56, ptr %field57, align 8, !dbg !250
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !250
  %enum.ptr59 = call ptr @HirExpr.Match(i64 %struct.i6458), !dbg !250
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !250
  ret i64 %enum.i6460, !dbg !250
}

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @TokenKind.DotDot()

declare i64 @RangeExpr.__field_get_pos(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @HirPattern.Wildcard(i64)

declare i64 @HirPattern.Literal(i64)

define i64 @Lowerer.lower_variant_pattern(ptr %0, ptr %1) !dbg !358 {
entry:
  %self = alloca ptr, align 8, !dbg !291
  store ptr %0, ptr %self, align 8, !dbg !291
  %c = alloca ptr, align 8, !dbg !291
  store ptr %1, ptr %c, align 8, !dbg !291
  %enum_name = alloca ptr, align 8, !dbg !364
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !364
    #dbg_declare(ptr %enum_name, !360, !DIExpression(), !365)
  %variant_name = alloca ptr, align 8, !dbg !366
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !366
    #dbg_declare(ptr %variant_name, !361, !DIExpression(), !367)
  %pos = alloca i64, align 8, !dbg !368
  %c1 = load i64, ptr %c, align 8, !dbg !368
  %xm.ptr = inttoptr i64 %c1 to ptr, !dbg !368
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !368
  store i64 %fget, ptr %pos, align 8, !dbg !368
    #dbg_declare(ptr %pos, !362, !DIExpression(), !369)
  %c2 = load i64, ptr %c, align 8, !dbg !368
  %xm.ptr3 = inttoptr i64 %c2 to ptr, !dbg !368
  %fget4 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr3), !dbg !368
  %match.res = alloca i64, align 8, !dbg !368
  store i64 0, ptr %match.res, align 8, !dbg !368
  %is.null = icmp eq i64 %fget4, 0, !dbg !368
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !368

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget4 to ptr, !dbg !368
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !368
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !368
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !368
  br label %tag.done, !dbg !368

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget4, 255, !dbg !368
  br label %tag.done, !dbg !368

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !368
  %ctor.ptr = call ptr @Expr.Field(), !dbg !368
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !368
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !368
  %ctag = zext i8 %ctag.i8 to i64, !dbg !368
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !368
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !368

match.end:                                        ; preds = %match.arm50, %match.arm36, %match.end22
  %match.val51 = load i64, ptr %match.res, align 8, !dbg !370
  %inner = alloca i64, align 8, !dbg !371
  %call = call i64 @List.new(), !dbg !371
  store i64 %call, ptr %inner, align 8, !dbg !371
    #dbg_declare(ptr %inner, !363, !DIExpression(), !372)
  %c52 = load i64, ptr %c, align 8, !dbg !373
  %xm.ptr53 = inttoptr i64 %c52 to ptr, !dbg !373
  %fget54 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr53), !dbg !373
  %len = call i64 @List.len(i64 %fget54), !dbg !373
  %__iter_i = alloca i64, align 8, !dbg !373
  %arg = alloca i64, align 8, !dbg !373
  store i64 0, ptr %__iter_i, align 8, !dbg !373
  br label %iter.cond, !dbg !373

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget4 to ptr, !dbg !368
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !368
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !368
  %xm.ptr5 = inttoptr i64 %payload to ptr, !dbg !374
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !374
  store i64 %fget6, ptr %variant_name, align 8, !dbg !374
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !375
  %fget8 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr7), !dbg !375
  store i64 %fget8, ptr %pos, align 8, !dbg !375
  %xm.ptr9 = inttoptr i64 %payload to ptr, !dbg !375
  %fget10 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr9), !dbg !375
  %match.res11 = alloca i64, align 8, !dbg !375
  store i64 0, ptr %match.res11, align 8, !dbg !375
  %is.null12 = icmp eq i64 %fget10, 0, !dbg !375
  br i1 %is.null12, label %tag.null14, label %tag.gep13, !dbg !375

match.next:                                       ; preds = %tag.done
  %ctor.ptr37 = call ptr @Expr.Ident(), !dbg !376
  %ctag.ptr38 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr37, i32 0, i32 0, !dbg !376
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !376
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !376
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !376
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !376

tag.gep13:                                        ; preds = %match.arm
  %subj.ptr16 = inttoptr i64 %fget10 to ptr, !dbg !375
  %tag.ptr17 = getelementptr inbounds nuw %Expr, ptr %subj.ptr16, i32 0, i32 0, !dbg !375
  %tag.i818 = load i8, ptr %tag.ptr17, align 1, !dbg !375
  %tag.ext19 = zext i8 %tag.i818 to i64, !dbg !375
  br label %tag.done15, !dbg !375

tag.null14:                                       ; preds = %match.arm
  %tag.mask20 = and i64 %fget10, 255, !dbg !375
  br label %tag.done15, !dbg !375

tag.done15:                                       ; preds = %tag.null14, %tag.gep13
  %tag21 = phi i64 [ %tag.ext19, %tag.gep13 ], [ %tag.mask20, %tag.null14 ], !dbg !375
  %ctor.ptr24 = call ptr @Expr.Ident(), !dbg !375
  %ctag.ptr25 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr24, i32 0, i32 0, !dbg !375
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !375
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !375
  %match.cmp28 = icmp eq i64 %tag21, %ctag27, !dbg !375
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !375

match.end22:                                      ; preds = %match.arm35, %match.arm23
  %match.val = load i64, ptr %match.res11, align 8, !dbg !376
  store i64 %match.val, ptr %match.res, align 8, !dbg !376
  br label %match.end, !dbg !376

match.arm23:                                      ; preds = %tag.done15
  %subj.ptr230 = inttoptr i64 %fget10 to ptr, !dbg !375
  %pay.ptr31 = getelementptr inbounds nuw %Expr, ptr %subj.ptr230, i32 0, i32 1, !dbg !375
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !375
  %xm.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !377
  %fget34 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr33), !dbg !377
  store i64 %fget34, ptr %enum_name, align 8, !dbg !377
  store i64 %fget34, ptr %match.res11, align 8, !dbg !377
  br label %match.end22, !dbg !377

match.next29:                                     ; preds = %tag.done15
  br label %match.arm35, !dbg !377

match.arm35:                                      ; preds = %match.next29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !376
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %match.res11, align 8, !dbg !376
  br label %match.end22, !dbg !376

match.arm36:                                      ; preds = %match.next
  %subj.ptr243 = inttoptr i64 %fget4 to ptr, !dbg !376
  %pay.ptr44 = getelementptr inbounds nuw %Expr, ptr %subj.ptr243, i32 0, i32 1, !dbg !376
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !376
  %xm.ptr46 = inttoptr i64 %payload45 to ptr, !dbg !378
  %fget47 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr46), !dbg !378
  store i64 %fget47, ptr %variant_name, align 8, !dbg !378
  %xm.ptr48 = inttoptr i64 %payload45 to ptr, !dbg !379
  %fget49 = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr48), !dbg !379
  store i64 %fget49, ptr %pos, align 8, !dbg !379
  store i64 %fget49, ptr %match.res, align 8, !dbg !379
  br label %match.end, !dbg !379

match.next42:                                     ; preds = %match.next
  br label %match.arm50, !dbg !379

match.arm50:                                      ; preds = %match.next42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !380
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !370
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !370
  br label %match.end, !dbg !370

iter.cond:                                        ; preds = %iter.inc, %match.end
  %i = load i64, ptr %__iter_i, align 8, !dbg !373
  %cmp = icmp slt i64 %i, %len, !dbg !373
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !373

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !373
  %elem = call i64 @List.__index(i64 %fget54, i64 %i.cur), !dbg !373
  store i64 %elem, ptr %arg, align 8, !dbg !373
  %inner55 = load i64, ptr %inner, align 8, !dbg !373
  %self56 = load i64, ptr %self, align 8, !dbg !373
  %arg57 = load i64, ptr %arg, align 8, !dbg !373
  %a.ptr = inttoptr i64 %self56 to ptr, !dbg !373
  %a.ptr58 = inttoptr i64 %arg57 to ptr, !dbg !373
  %call59 = call ptr @Lowerer.lower_pattern(ptr %a.ptr, ptr %a.ptr58), !dbg !373
  %r.nat = ptrtoint ptr %call59 to i64, !dbg !373
  %call60 = call i64 @List.push(i64 %inner55, i64 %r.nat), !dbg !373
  br label %iter.inc, !dbg !373

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !373
  %i.next = add i64 %i.inc, 1, !dbg !373
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !373
  br label %iter.cond, !dbg !373

iter.end:                                         ; preds = %iter.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !381
  %enum_name61 = load ptr, ptr %enum_name, align 8, !dbg !381
  %v.i64 = ptrtoint ptr %enum_name61 to i64, !dbg !381
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !381
  store i64 %v.i64, ptr %field, align 8, !dbg !381
  %variant_name62 = load ptr, ptr %variant_name, align 8, !dbg !381
  %v.i6463 = ptrtoint ptr %variant_name62 to i64, !dbg !381
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !381
  store i64 %v.i6463, ptr %field64, align 8, !dbg !381
  %pos65 = load i64, ptr %pos, align 8, !dbg !381
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !381
  store i64 %pos65, ptr %field66, align 8, !dbg !381
  %inner67 = load i64, ptr %inner, align 8, !dbg !381
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !381
  store i64 %inner67, ptr %field68, align 8, !dbg !381
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !381
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !381
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !381
  ret i64 %enum.i64, !dbg !381
}

define i64 @Lowerer.lower_field_pattern(ptr %0, ptr %1) !dbg !382 {
entry:
  %self = alloca ptr, align 8, !dbg !381
  store ptr %0, ptr %self, align 8, !dbg !381
  %f = alloca ptr, align 8, !dbg !381
  store ptr %1, ptr %f, align 8, !dbg !381
  %enum_name = alloca ptr, align 8, !dbg !385
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !385
    #dbg_declare(ptr %enum_name, !384, !DIExpression(), !386)
  %f1 = load i64, ptr %f, align 8, !dbg !385
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !385
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !385
  %match.res = alloca i64, align 8, !dbg !385
  store i64 0, ptr %match.res, align 8, !dbg !385
  %is.null = icmp eq i64 %fget, 0, !dbg !385
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !385

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !385
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !385
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !385
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !385
  br label %tag.done, !dbg !385

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !385
  br label %tag.done, !dbg !385

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !385
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !385
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !385
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !385
  %ctag = zext i8 %ctag.i8 to i64, !dbg !385
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !385
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !385

match.end:                                        ; preds = %match.arm4, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !387
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !388
  %enum_name5 = load ptr, ptr %enum_name, align 8, !dbg !388
  %v.i64 = ptrtoint ptr %enum_name5 to i64, !dbg !388
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !388
  store i64 %v.i64, ptr %field, align 8, !dbg !388
  %f6 = load i64, ptr %f, align 8, !dbg !388
  %xm.ptr7 = inttoptr i64 %f6 to ptr, !dbg !388
  %fget8 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr7), !dbg !388
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !388
  store i64 %fget8, ptr %field9, align 8, !dbg !388
  %f10 = load i64, ptr %f, align 8, !dbg !388
  %xm.ptr11 = inttoptr i64 %f10 to ptr, !dbg !388
  %fget12 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr11), !dbg !388
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !388
  store i64 %fget12, ptr %field13, align 8, !dbg !388
  %call = call i64 @List.new(), !dbg !388
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !388
  store i64 %call, ptr %field14, align 8, !dbg !388
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !388
  %enum.ptr = call ptr @HirPattern.Variant(i64 %struct.i64), !dbg !388
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !388
  ret i64 %enum.i64, !dbg !388

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !385
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !385
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !385
  %xm.ptr2 = inttoptr i64 %payload to ptr, !dbg !389
  %fget3 = call i64 @IdentExpr.__field_get_name(ptr %xm.ptr2), !dbg !389
  store i64 %fget3, ptr %enum_name, align 8, !dbg !389
  store i64 %fget3, ptr %match.res, align 8, !dbg !389
  br label %match.end, !dbg !389

match.next:                                       ; preds = %tag.done
  br label %match.arm4, !dbg !389

match.arm4:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !387
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !387
  br label %match.end, !dbg !387
}

define internal i64 @pattern_pos(ptr %0) !dbg !390 {
entry:
  %e = alloca ptr, align 8, !dbg !388
  store ptr %0, ptr %e, align 8, !dbg !388
  %e1 = load ptr, ptr %e, align 8, !dbg !388
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !388
  %match.res = alloca i64, align 8, !dbg !388
  store i64 0, ptr %match.res, align 8, !dbg !388
  %is.null = icmp eq i64 %v.i64, 0, !dbg !388
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !388

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !388
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !388
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !388
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !388
  br label %tag.done, !dbg !388

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !388
  br label %tag.done, !dbg !388

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !388
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !388
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !388
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !388
  %ctag = zext i8 %ctag.i8 to i64, !dbg !388
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !388
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !388

match.end:                                        ; preds = %match.next256
  %match.val = load i64, ptr %match.res, align 8, !dbg !391
  ret i64 %match.val, !dbg !391

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !388
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !388
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !388
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !392
  %fget = call i64 @IdentExpr.__field_get_pos(ptr %xm.ptr), !dbg !392
  ret i64 %fget, !dbg !392

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @Expr.IntLit(), !dbg !392
  %ctag.ptr4 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !392
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !392
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !392
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !392
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !392

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !392
  %pay.ptr10 = getelementptr inbounds nuw %Expr, ptr %subj.ptr29, i32 0, i32 1, !dbg !392
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !392
  %xm.ptr12 = inttoptr i64 %payload11 to ptr, !dbg !393
  %fget13 = call i64 @IntLitExpr.__field_get_pos(ptr %xm.ptr12), !dbg !393
  ret i64 %fget13, !dbg !393

match.next8:                                      ; preds = %match.next
  %ctor.ptr15 = call ptr @Expr.FloatLit(), !dbg !393
  %ctag.ptr16 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr15, i32 0, i32 0, !dbg !393
  %ctag.i817 = load i8, ptr %ctag.ptr16, align 1, !dbg !393
  %ctag18 = zext i8 %ctag.i817 to i64, !dbg !393
  %match.cmp19 = icmp eq i64 %tag, %ctag18, !dbg !393
  br i1 %match.cmp19, label %match.arm14, label %match.next20, !dbg !393

match.arm14:                                      ; preds = %match.next8
  %subj.ptr221 = inttoptr i64 %v.i64 to ptr, !dbg !393
  %pay.ptr22 = getelementptr inbounds nuw %Expr, ptr %subj.ptr221, i32 0, i32 1, !dbg !393
  %payload23 = load i64, ptr %pay.ptr22, align 8, !dbg !393
  %xm.ptr24 = inttoptr i64 %payload23 to ptr, !dbg !394
  %fget25 = call i64 @FloatLitExpr.__field_get_pos(ptr %xm.ptr24), !dbg !394
  ret i64 %fget25, !dbg !394

match.next20:                                     ; preds = %match.next8
  %ctor.ptr27 = call ptr @Expr.StringLit(), !dbg !394
  %ctag.ptr28 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr27, i32 0, i32 0, !dbg !394
  %ctag.i829 = load i8, ptr %ctag.ptr28, align 1, !dbg !394
  %ctag30 = zext i8 %ctag.i829 to i64, !dbg !394
  %match.cmp31 = icmp eq i64 %tag, %ctag30, !dbg !394
  br i1 %match.cmp31, label %match.arm26, label %match.next32, !dbg !394

match.arm26:                                      ; preds = %match.next20
  %subj.ptr233 = inttoptr i64 %v.i64 to ptr, !dbg !394
  %pay.ptr34 = getelementptr inbounds nuw %Expr, ptr %subj.ptr233, i32 0, i32 1, !dbg !394
  %payload35 = load i64, ptr %pay.ptr34, align 8, !dbg !394
  %xm.ptr36 = inttoptr i64 %payload35 to ptr, !dbg !395
  %fget37 = call i64 @StringLitExpr.__field_get_pos(ptr %xm.ptr36), !dbg !395
  ret i64 %fget37, !dbg !395

match.next32:                                     ; preds = %match.next20
  %ctor.ptr39 = call ptr @Expr.BoolLit(), !dbg !395
  %ctag.ptr40 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr39, i32 0, i32 0, !dbg !395
  %ctag.i841 = load i8, ptr %ctag.ptr40, align 1, !dbg !395
  %ctag42 = zext i8 %ctag.i841 to i64, !dbg !395
  %match.cmp43 = icmp eq i64 %tag, %ctag42, !dbg !395
  br i1 %match.cmp43, label %match.arm38, label %match.next44, !dbg !395

match.arm38:                                      ; preds = %match.next32
  %subj.ptr245 = inttoptr i64 %v.i64 to ptr, !dbg !395
  %pay.ptr46 = getelementptr inbounds nuw %Expr, ptr %subj.ptr245, i32 0, i32 1, !dbg !395
  %payload47 = load i64, ptr %pay.ptr46, align 8, !dbg !395
  %xm.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !396
  %fget49 = call i64 @BoolLitExpr.__field_get_pos(ptr %xm.ptr48), !dbg !396
  ret i64 %fget49, !dbg !396

match.next44:                                     ; preds = %match.next32
  %ctor.ptr51 = call ptr @Expr.Binary(), !dbg !396
  %ctag.ptr52 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr51, i32 0, i32 0, !dbg !396
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !396
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !396
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !396
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !396

match.arm50:                                      ; preds = %match.next44
  %subj.ptr257 = inttoptr i64 %v.i64 to ptr, !dbg !396
  %pay.ptr58 = getelementptr inbounds nuw %Expr, ptr %subj.ptr257, i32 0, i32 1, !dbg !396
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !396
  %xm.ptr60 = inttoptr i64 %payload59 to ptr, !dbg !397
  %fget61 = call i64 @BinaryExpr.__field_get_op_pos(ptr %xm.ptr60), !dbg !397
  ret i64 %fget61, !dbg !397

match.next56:                                     ; preds = %match.next44
  %ctor.ptr63 = call ptr @Expr.Unary(), !dbg !397
  %ctag.ptr64 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr63, i32 0, i32 0, !dbg !397
  %ctag.i865 = load i8, ptr %ctag.ptr64, align 1, !dbg !397
  %ctag66 = zext i8 %ctag.i865 to i64, !dbg !397
  %match.cmp67 = icmp eq i64 %tag, %ctag66, !dbg !397
  br i1 %match.cmp67, label %match.arm62, label %match.next68, !dbg !397

match.arm62:                                      ; preds = %match.next56
  %subj.ptr269 = inttoptr i64 %v.i64 to ptr, !dbg !397
  %pay.ptr70 = getelementptr inbounds nuw %Expr, ptr %subj.ptr269, i32 0, i32 1, !dbg !397
  %payload71 = load i64, ptr %pay.ptr70, align 8, !dbg !397
  %xm.ptr72 = inttoptr i64 %payload71 to ptr, !dbg !398
  %fget73 = call i64 @UnaryExpr.__field_get_op_pos(ptr %xm.ptr72), !dbg !398
  ret i64 %fget73, !dbg !398

match.next68:                                     ; preds = %match.next56
  %ctor.ptr75 = call ptr @Expr.Call(), !dbg !398
  %ctag.ptr76 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr75, i32 0, i32 0, !dbg !398
  %ctag.i877 = load i8, ptr %ctag.ptr76, align 1, !dbg !398
  %ctag78 = zext i8 %ctag.i877 to i64, !dbg !398
  %match.cmp79 = icmp eq i64 %tag, %ctag78, !dbg !398
  br i1 %match.cmp79, label %match.arm74, label %match.next80, !dbg !398

match.arm74:                                      ; preds = %match.next68
  %subj.ptr281 = inttoptr i64 %v.i64 to ptr, !dbg !398
  %pay.ptr82 = getelementptr inbounds nuw %Expr, ptr %subj.ptr281, i32 0, i32 1, !dbg !398
  %payload83 = load i64, ptr %pay.ptr82, align 8, !dbg !398
  %xm.ptr84 = inttoptr i64 %payload83 to ptr, !dbg !399
  %fget85 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr84), !dbg !399
  ret i64 %fget85, !dbg !399

match.next80:                                     ; preds = %match.next68
  %ctor.ptr87 = call ptr @Expr.Field(), !dbg !399
  %ctag.ptr88 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr87, i32 0, i32 0, !dbg !399
  %ctag.i889 = load i8, ptr %ctag.ptr88, align 1, !dbg !399
  %ctag90 = zext i8 %ctag.i889 to i64, !dbg !399
  %match.cmp91 = icmp eq i64 %tag, %ctag90, !dbg !399
  br i1 %match.cmp91, label %match.arm86, label %match.next92, !dbg !399

match.arm86:                                      ; preds = %match.next80
  %subj.ptr293 = inttoptr i64 %v.i64 to ptr, !dbg !399
  %pay.ptr94 = getelementptr inbounds nuw %Expr, ptr %subj.ptr293, i32 0, i32 1, !dbg !399
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !399
  %xm.ptr96 = inttoptr i64 %payload95 to ptr, !dbg !400
  %fget97 = call i64 @FieldExpr.__field_get_dot_pos(ptr %xm.ptr96), !dbg !400
  ret i64 %fget97, !dbg !400

match.next92:                                     ; preds = %match.next80
  %ctor.ptr99 = call ptr @Expr.Index(), !dbg !400
  %ctag.ptr100 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr99, i32 0, i32 0, !dbg !400
  %ctag.i8101 = load i8, ptr %ctag.ptr100, align 1, !dbg !400
  %ctag102 = zext i8 %ctag.i8101 to i64, !dbg !400
  %match.cmp103 = icmp eq i64 %tag, %ctag102, !dbg !400
  br i1 %match.cmp103, label %match.arm98, label %match.next104, !dbg !400

match.arm98:                                      ; preds = %match.next92
  %subj.ptr2105 = inttoptr i64 %v.i64 to ptr, !dbg !400
  %pay.ptr106 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2105, i32 0, i32 1, !dbg !400
  %payload107 = load i64, ptr %pay.ptr106, align 8, !dbg !400
  %xm.ptr108 = inttoptr i64 %payload107 to ptr, !dbg !401
  %fget109 = call i64 @IndexExpr.__field_get_lb_pos(ptr %xm.ptr108), !dbg !401
  ret i64 %fget109, !dbg !401

match.next104:                                    ; preds = %match.next92
  %ctor.ptr111 = call ptr @Expr.Propagate(), !dbg !401
  %ctag.ptr112 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr111, i32 0, i32 0, !dbg !401
  %ctag.i8113 = load i8, ptr %ctag.ptr112, align 1, !dbg !401
  %ctag114 = zext i8 %ctag.i8113 to i64, !dbg !401
  %match.cmp115 = icmp eq i64 %tag, %ctag114, !dbg !401
  br i1 %match.cmp115, label %match.arm110, label %match.next116, !dbg !401

match.arm110:                                     ; preds = %match.next104
  %subj.ptr2117 = inttoptr i64 %v.i64 to ptr, !dbg !401
  %pay.ptr118 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2117, i32 0, i32 1, !dbg !401
  %payload119 = load i64, ptr %pay.ptr118, align 8, !dbg !401
  %xm.ptr120 = inttoptr i64 %payload119 to ptr, !dbg !402
  %fget121 = call i64 @PropagateExpr.__field_get_pos(ptr %xm.ptr120), !dbg !402
  ret i64 %fget121, !dbg !402

match.next116:                                    ; preds = %match.next104
  %ctor.ptr123 = call ptr @Expr.Fallback(), !dbg !402
  %ctag.ptr124 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr123, i32 0, i32 0, !dbg !402
  %ctag.i8125 = load i8, ptr %ctag.ptr124, align 1, !dbg !402
  %ctag126 = zext i8 %ctag.i8125 to i64, !dbg !402
  %match.cmp127 = icmp eq i64 %tag, %ctag126, !dbg !402
  br i1 %match.cmp127, label %match.arm122, label %match.next128, !dbg !402

match.arm122:                                     ; preds = %match.next116
  %subj.ptr2129 = inttoptr i64 %v.i64 to ptr, !dbg !402
  %pay.ptr130 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2129, i32 0, i32 1, !dbg !402
  %payload131 = load i64, ptr %pay.ptr130, align 8, !dbg !402
  %xm.ptr132 = inttoptr i64 %payload131 to ptr, !dbg !403
  %fget133 = call i64 @FallbackExpr.__field_get_op_pos(ptr %xm.ptr132), !dbg !403
  ret i64 %fget133, !dbg !403

match.next128:                                    ; preds = %match.next116
  %ctor.ptr135 = call ptr @Expr.StructLiteral(), !dbg !403
  %ctag.ptr136 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr135, i32 0, i32 0, !dbg !403
  %ctag.i8137 = load i8, ptr %ctag.ptr136, align 1, !dbg !403
  %ctag138 = zext i8 %ctag.i8137 to i64, !dbg !403
  %match.cmp139 = icmp eq i64 %tag, %ctag138, !dbg !403
  br i1 %match.cmp139, label %match.arm134, label %match.next140, !dbg !403

match.arm134:                                     ; preds = %match.next128
  %subj.ptr2141 = inttoptr i64 %v.i64 to ptr, !dbg !403
  %pay.ptr142 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2141, i32 0, i32 1, !dbg !403
  %payload143 = load i64, ptr %pay.ptr142, align 8, !dbg !403
  %xm.ptr144 = inttoptr i64 %payload143 to ptr, !dbg !404
  %fget145 = call i64 @StructLitExpr.__field_get_type_pos(ptr %xm.ptr144), !dbg !404
  ret i64 %fget145, !dbg !404

match.next140:                                    ; preds = %match.next128
  %ctor.ptr147 = call ptr @Expr.ArrayLiteral(), !dbg !404
  %ctag.ptr148 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr147, i32 0, i32 0, !dbg !404
  %ctag.i8149 = load i8, ptr %ctag.ptr148, align 1, !dbg !404
  %ctag150 = zext i8 %ctag.i8149 to i64, !dbg !404
  %match.cmp151 = icmp eq i64 %tag, %ctag150, !dbg !404
  br i1 %match.cmp151, label %match.arm146, label %match.next152, !dbg !404

match.arm146:                                     ; preds = %match.next140
  %subj.ptr2153 = inttoptr i64 %v.i64 to ptr, !dbg !404
  %pay.ptr154 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2153, i32 0, i32 1, !dbg !404
  %payload155 = load i64, ptr %pay.ptr154, align 8, !dbg !404
  %xm.ptr156 = inttoptr i64 %payload155 to ptr, !dbg !405
  %fget157 = call i64 @ArrayLitExpr.__field_get_lb_pos(ptr %xm.ptr156), !dbg !405
  ret i64 %fget157, !dbg !405

match.next152:                                    ; preds = %match.next140
  %ctor.ptr159 = call ptr @Expr.If(), !dbg !405
  %ctag.ptr160 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr159, i32 0, i32 0, !dbg !405
  %ctag.i8161 = load i8, ptr %ctag.ptr160, align 1, !dbg !405
  %ctag162 = zext i8 %ctag.i8161 to i64, !dbg !405
  %match.cmp163 = icmp eq i64 %tag, %ctag162, !dbg !405
  br i1 %match.cmp163, label %match.arm158, label %match.next164, !dbg !405

match.arm158:                                     ; preds = %match.next152
  %subj.ptr2165 = inttoptr i64 %v.i64 to ptr, !dbg !405
  %pay.ptr166 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2165, i32 0, i32 1, !dbg !405
  %payload167 = load i64, ptr %pay.ptr166, align 8, !dbg !405
  %xm.ptr168 = inttoptr i64 %payload167 to ptr, !dbg !406
  %fget169 = call i64 @IfExpr.__field_get_pos(ptr %xm.ptr168), !dbg !406
  ret i64 %fget169, !dbg !406

match.next164:                                    ; preds = %match.next152
  %ctor.ptr171 = call ptr @Expr.Match(), !dbg !406
  %ctag.ptr172 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr171, i32 0, i32 0, !dbg !406
  %ctag.i8173 = load i8, ptr %ctag.ptr172, align 1, !dbg !406
  %ctag174 = zext i8 %ctag.i8173 to i64, !dbg !406
  %match.cmp175 = icmp eq i64 %tag, %ctag174, !dbg !406
  br i1 %match.cmp175, label %match.arm170, label %match.next176, !dbg !406

match.arm170:                                     ; preds = %match.next164
  %subj.ptr2177 = inttoptr i64 %v.i64 to ptr, !dbg !406
  %pay.ptr178 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2177, i32 0, i32 1, !dbg !406
  %payload179 = load i64, ptr %pay.ptr178, align 8, !dbg !406
  %xm.ptr180 = inttoptr i64 %payload179 to ptr, !dbg !407
  %fget181 = call i64 @MatchExpr.__field_get_pos(ptr %xm.ptr180), !dbg !407
  ret i64 %fget181, !dbg !407

match.next176:                                    ; preds = %match.next164
  %ctor.ptr183 = call ptr @Expr.Block(), !dbg !407
  %ctag.ptr184 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr183, i32 0, i32 0, !dbg !407
  %ctag.i8185 = load i8, ptr %ctag.ptr184, align 1, !dbg !407
  %ctag186 = zext i8 %ctag.i8185 to i64, !dbg !407
  %match.cmp187 = icmp eq i64 %tag, %ctag186, !dbg !407
  br i1 %match.cmp187, label %match.arm182, label %match.next188, !dbg !407

match.arm182:                                     ; preds = %match.next176
  %subj.ptr2189 = inttoptr i64 %v.i64 to ptr, !dbg !407
  %pay.ptr190 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2189, i32 0, i32 1, !dbg !407
  %payload191 = load i64, ptr %pay.ptr190, align 8, !dbg !407
  %a.ptr = inttoptr i64 %payload191 to ptr, !dbg !408
  %call = call i64 @block_lb_pos(ptr %a.ptr), !dbg !408
  ret i64 %call, !dbg !408

match.next188:                                    ; preds = %match.next176
  %ctor.ptr193 = call ptr @Expr.Unsafe(), !dbg !408
  %ctag.ptr194 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr193, i32 0, i32 0, !dbg !408
  %ctag.i8195 = load i8, ptr %ctag.ptr194, align 1, !dbg !408
  %ctag196 = zext i8 %ctag.i8195 to i64, !dbg !408
  %match.cmp197 = icmp eq i64 %tag, %ctag196, !dbg !408
  br i1 %match.cmp197, label %match.arm192, label %match.next198, !dbg !408

match.arm192:                                     ; preds = %match.next188
  %subj.ptr2199 = inttoptr i64 %v.i64 to ptr, !dbg !408
  %pay.ptr200 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2199, i32 0, i32 1, !dbg !408
  %payload201 = load i64, ptr %pay.ptr200, align 8, !dbg !408
  ret i64 %payload201, !dbg !409

match.next198:                                    ; preds = %match.next188
  %ctor.ptr203 = call ptr @Expr.Range(), !dbg !409
  %ctag.ptr204 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr203, i32 0, i32 0, !dbg !409
  %ctag.i8205 = load i8, ptr %ctag.ptr204, align 1, !dbg !409
  %ctag206 = zext i8 %ctag.i8205 to i64, !dbg !409
  %match.cmp207 = icmp eq i64 %tag, %ctag206, !dbg !409
  br i1 %match.cmp207, label %match.arm202, label %match.next208, !dbg !409

match.arm202:                                     ; preds = %match.next198
  %subj.ptr2209 = inttoptr i64 %v.i64 to ptr, !dbg !409
  %pay.ptr210 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2209, i32 0, i32 1, !dbg !409
  %payload211 = load i64, ptr %pay.ptr210, align 8, !dbg !409
  %xm.ptr212 = inttoptr i64 %payload211 to ptr, !dbg !410
  %fget213 = call i64 @RangeExpr.__field_get_pos(ptr %xm.ptr212), !dbg !410
  ret i64 %fget213, !dbg !410

match.next208:                                    ; preds = %match.next198
  %ctor.ptr215 = call ptr @Expr.Closure(), !dbg !410
  %ctag.ptr216 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr215, i32 0, i32 0, !dbg !410
  %ctag.i8217 = load i8, ptr %ctag.ptr216, align 1, !dbg !410
  %ctag218 = zext i8 %ctag.i8217 to i64, !dbg !410
  %match.cmp219 = icmp eq i64 %tag, %ctag218, !dbg !410
  br i1 %match.cmp219, label %match.arm214, label %match.next220, !dbg !410

match.arm214:                                     ; preds = %match.next208
  %subj.ptr2221 = inttoptr i64 %v.i64 to ptr, !dbg !410
  %pay.ptr222 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2221, i32 0, i32 1, !dbg !410
  %payload223 = load i64, ptr %pay.ptr222, align 8, !dbg !410
  %xm.ptr224 = inttoptr i64 %payload223 to ptr, !dbg !411
  %fget225 = call i64 @ClosureExpr.__field_get_pos(ptr %xm.ptr224), !dbg !411
  ret i64 %fget225, !dbg !411

match.next220:                                    ; preds = %match.next208
  %ctor.ptr227 = call ptr @Expr.Slice(), !dbg !411
  %ctag.ptr228 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr227, i32 0, i32 0, !dbg !411
  %ctag.i8229 = load i8, ptr %ctag.ptr228, align 1, !dbg !411
  %ctag230 = zext i8 %ctag.i8229 to i64, !dbg !411
  %match.cmp231 = icmp eq i64 %tag, %ctag230, !dbg !411
  br i1 %match.cmp231, label %match.arm226, label %match.next232, !dbg !411

match.arm226:                                     ; preds = %match.next220
  %subj.ptr2233 = inttoptr i64 %v.i64 to ptr, !dbg !411
  %pay.ptr234 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2233, i32 0, i32 1, !dbg !411
  %payload235 = load i64, ptr %pay.ptr234, align 8, !dbg !411
  %xm.ptr236 = inttoptr i64 %payload235 to ptr, !dbg !412
  %fget237 = call i64 @SliceExpr.__field_get_lb_pos(ptr %xm.ptr236), !dbg !412
  ret i64 %fget237, !dbg !412

match.next232:                                    ; preds = %match.next220
  %ctor.ptr239 = call ptr @Expr.BitSlice(), !dbg !412
  %ctag.ptr240 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr239, i32 0, i32 0, !dbg !412
  %ctag.i8241 = load i8, ptr %ctag.ptr240, align 1, !dbg !412
  %ctag242 = zext i8 %ctag.i8241 to i64, !dbg !412
  %match.cmp243 = icmp eq i64 %tag, %ctag242, !dbg !412
  br i1 %match.cmp243, label %match.arm238, label %match.next244, !dbg !412

match.arm238:                                     ; preds = %match.next232
  %subj.ptr2245 = inttoptr i64 %v.i64 to ptr, !dbg !412
  %pay.ptr246 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2245, i32 0, i32 1, !dbg !412
  %payload247 = load i64, ptr %pay.ptr246, align 8, !dbg !412
  %xm.ptr248 = inttoptr i64 %payload247 to ptr, !dbg !413
  %fget249 = call i64 @BitSliceExpr.__field_get_dot_pos(ptr %xm.ptr248), !dbg !413
  ret i64 %fget249, !dbg !413

match.next244:                                    ; preds = %match.next232
  %ctor.ptr251 = call ptr @Expr.Spread(), !dbg !413
  %ctag.ptr252 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr251, i32 0, i32 0, !dbg !413
  %ctag.i8253 = load i8, ptr %ctag.ptr252, align 1, !dbg !413
  %ctag254 = zext i8 %ctag.i8253 to i64, !dbg !413
  %match.cmp255 = icmp eq i64 %tag, %ctag254, !dbg !413
  br i1 %match.cmp255, label %match.arm250, label %match.next256, !dbg !413

match.arm250:                                     ; preds = %match.next244
  %subj.ptr2257 = inttoptr i64 %v.i64 to ptr, !dbg !413
  %pay.ptr258 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2257, i32 0, i32 1, !dbg !413
  %payload259 = load i64, ptr %pay.ptr258, align 8, !dbg !413
  %xm.ptr260 = inttoptr i64 %payload259 to ptr, !dbg !414
  %fget261 = call i64 @SpreadExpr.__field_get_pos(ptr %xm.ptr260), !dbg !414
  ret i64 %fget261, !dbg !414

match.next256:                                    ; preds = %match.next244
  %ctor.ptr263 = call ptr @Expr.Await(), !dbg !414
  %ctag.ptr264 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr263, i32 0, i32 0, !dbg !414
  %ctag.i8265 = load i8, ptr %ctag.ptr264, align 1, !dbg !414
  %ctag266 = zext i8 %ctag.i8265 to i64, !dbg !414
  %match.cmp267 = icmp eq i64 %tag, %ctag266, !dbg !414
  br i1 %match.cmp267, label %match.arm262, label %match.end, !dbg !414

match.arm262:                                     ; preds = %match.next256
  %subj.ptr2268 = inttoptr i64 %v.i64 to ptr, !dbg !414
  %pay.ptr269 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2268, i32 0, i32 1, !dbg !414
  %payload270 = load i64, ptr %pay.ptr269, align 8, !dbg !414
  ret i64 %payload270, !dbg !391
}

define internal i64 @block_lb_pos(ptr %0) !dbg !415 {
entry:
  %b = alloca ptr, align 8, !dbg !391
  store ptr %0, ptr %b, align 8, !dbg !391
  %b1 = load i64, ptr %b, align 8, !dbg !416
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !416
  %fget = call i64 @Block.__field_get_lb_pos(ptr %xm.ptr), !dbg !416
  ret i64 %fget, !dbg !416
}

declare i64 @Block.__field_get_lb_pos(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower_expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lowerer.lower_expr", linkageName: "Lowerer.lower_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 52, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "body", scope: !2, file: !1, line: 56, type: !7)
!9 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 57, type: !7)
!10 = !DILocalVariable(name: "inner", scope: !2, file: !1, line: 82, type: !7)
!11 = !DILocation(line: 83, column: 17, scope: !2)
!12 = !DILocation(line: 35, column: 32, scope: !2)
!13 = !DILocation(line: 36, column: 33, scope: !2)
!14 = !DILocation(line: 37, column: 35, scope: !2)
!15 = !DILocation(line: 38, column: 36, scope: !2)
!16 = !DILocation(line: 39, column: 34, scope: !2)
!17 = !DILocation(line: 40, column: 33, scope: !2)
!18 = !DILocation(line: 41, column: 32, scope: !2)
!19 = !DILocation(line: 42, column: 31, scope: !2)
!20 = !DILocation(line: 43, column: 32, scope: !2)
!21 = !DILocation(line: 44, column: 32, scope: !2)
!22 = !DILocation(line: 45, column: 36, scope: !2)
!23 = !DILocation(line: 46, column: 35, scope: !2)
!24 = !DILocation(line: 47, column: 40, scope: !2)
!25 = !DILocation(line: 48, column: 39, scope: !2)
!26 = !DILocation(line: 49, column: 29, scope: !2)
!27 = !DILocation(line: 50, column: 32, scope: !2)
!28 = !DILocation(line: 52, column: 17, scope: !2)
!29 = !DILocation(line: 52, scope: !2)
!30 = !DILocation(line: 53, column: 17, scope: !2)
!31 = !DILocation(line: 56, column: 17, scope: !2)
!32 = !DILocation(line: 56, scope: !2)
!33 = !DILocation(line: 57, column: 17, scope: !2)
!34 = !DILocation(line: 57, scope: !2)
!35 = !DILocation(line: 58, column: 17, scope: !2)
!36 = !DILocation(line: 60, column: 32, scope: !2)
!37 = !DILocation(line: 61, column: 34, scope: !2)
!38 = !DILocation(line: 65, column: 17, scope: !2)
!39 = !DILocation(line: 69, column: 17, scope: !2)
!40 = !DILocation(line: 76, column: 17, scope: !2)
!41 = !DILocation(line: 82, column: 17, scope: !2)
!42 = !DILocation(line: 82, scope: !2)
!43 = distinct !DISubprogram(name: "Lowerer.lower_ident", linkageName: "Lowerer.lower_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "id", scope: !43, file: !1, line: 91, type: !7)
!46 = !DILocation(line: 91, column: 9, scope: !43)
!47 = !DILocation(line: 91, scope: !43)
!48 = !DILocation(line: 93, column: 16, scope: !43)
!49 = !DILocation(line: 95, column: 9, scope: !43)
!50 = distinct !DISubprogram(name: "Lowerer.lower_int_lit", linkageName: "Lowerer.lower_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "val", scope: !50, file: !1, line: 101, type: !7)
!53 = !DILocation(line: 101, column: 9, scope: !50)
!54 = !DILocation(line: 101, scope: !50)
!55 = !DILocation(line: 102, column: 9, scope: !50)
!56 = distinct !DISubprogram(name: "Lowerer.lower_float_lit", linkageName: "Lowerer.lower_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58}
!58 = !DILocalVariable(name: "val", scope: !56, file: !1, line: 106, type: !7)
!59 = !DILocation(line: 106, column: 9, scope: !56)
!60 = !DILocation(line: 106, scope: !56)
!61 = !DILocation(line: 107, column: 9, scope: !56)
!62 = distinct !DISubprogram(name: "Lowerer.lower_string_lit", linkageName: "Lowerer.lower_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 111, column: 9, scope: !62)
!64 = distinct !DISubprogram(name: "Lowerer.lower_bool_lit", linkageName: "Lowerer.lower_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 115, column: 9, scope: !64)
!66 = distinct !DISubprogram(name: "Lowerer.lower_binary", linkageName: "Lowerer.lower_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70}
!68 = !DILocalVariable(name: "left", scope: !66, file: !1, line: 119, type: !7)
!69 = !DILocalVariable(name: "right", scope: !66, file: !1, line: 120, type: !7)
!70 = !DILocalVariable(name: "typ", scope: !66, file: !1, line: 122, type: !7)
!71 = !DILocation(line: 119, column: 9, scope: !66)
!72 = !DILocation(line: 119, scope: !66)
!73 = !DILocation(line: 120, column: 9, scope: !66)
!74 = !DILocation(line: 120, scope: !66)
!75 = !DILocation(line: 122, column: 9, scope: !66)
!76 = !DILocation(line: 122, scope: !66)
!77 = !DILocation(line: 123, column: 9, scope: !66)
!78 = distinct !DISubprogram(name: "Lowerer.lower_unary", linkageName: "Lowerer.lower_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81}
!80 = !DILocalVariable(name: "operand", scope: !78, file: !1, line: 129, type: !7)
!81 = !DILocalVariable(name: "typ", scope: !78, file: !1, line: 130, type: !7)
!82 = !DILocation(line: 129, column: 9, scope: !78)
!83 = !DILocation(line: 129, scope: !78)
!84 = !DILocation(line: 130, column: 9, scope: !78)
!85 = !DILocation(line: 130, scope: !78)
!86 = !DILocation(line: 131, column: 9, scope: !78)
!87 = distinct !DISubprogram(name: "Lowerer.lower_call", linkageName: "Lowerer.lower_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90}
!89 = !DILocalVariable(name: "func", scope: !87, file: !1, line: 137, type: !7)
!90 = !DILocalVariable(name: "args", scope: !87, file: !1, line: 138, type: !7)
!91 = !DILocation(line: 137, column: 9, scope: !87)
!92 = !DILocation(line: 137, scope: !87)
!93 = !DILocation(line: 138, column: 9, scope: !87)
!94 = !DILocation(line: 138, scope: !87)
!95 = !DILocation(line: 139, column: 9, scope: !87)
!96 = !DILocation(line: 142, column: 9, scope: !87)
!97 = distinct !DISubprogram(name: "Lowerer.lower_field", linkageName: "Lowerer.lower_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "obj", scope: !97, file: !1, line: 148, type: !7)
!100 = !DILocation(line: 148, column: 9, scope: !97)
!101 = !DILocation(line: 148, scope: !97)
!102 = !DILocation(line: 150, column: 9, scope: !97)
!103 = distinct !DISubprogram(name: "Lowerer.lower_index", linkageName: "Lowerer.lower_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106}
!105 = !DILocalVariable(name: "obj", scope: !103, file: !1, line: 157, type: !7)
!106 = !DILocalVariable(name: "idx", scope: !103, file: !1, line: 158, type: !7)
!107 = !DILocation(line: 157, column: 9, scope: !103)
!108 = !DILocation(line: 157, scope: !103)
!109 = !DILocation(line: 158, column: 9, scope: !103)
!110 = !DILocation(line: 158, scope: !103)
!111 = !DILocation(line: 159, column: 9, scope: !103)
!112 = distinct !DISubprogram(name: "Lowerer.lower_propagate", linkageName: "Lowerer.lower_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127}
!114 = !DILocalVariable(name: "inner", scope: !112, file: !1, line: 255, type: !7)
!115 = !DILocalVariable(name: "ok_id", scope: !112, file: !1, line: 256, type: !7)
!116 = !DILocalVariable(name: "err_id", scope: !112, file: !1, line: 257, type: !7)
!117 = !DILocalVariable(name: "ok_inner", scope: !112, file: !1, line: 260, type: !7)
!118 = !DILocalVariable(name: "ok_pat", scope: !112, file: !1, line: 262, type: !7)
!119 = !DILocalVariable(name: "ok_body", scope: !112, file: !1, line: 265, type: !7)
!120 = !DILocalVariable(name: "err_inner", scope: !112, file: !1, line: 268, type: !7)
!121 = !DILocalVariable(name: "err_pat", scope: !112, file: !1, line: 270, type: !7)
!122 = !DILocalVariable(name: "err_ref", scope: !112, file: !1, line: 274, type: !7)
!123 = !DILocalVariable(name: "err_args", scope: !112, file: !1, line: 275, type: !7)
!124 = !DILocalVariable(name: "err_wrap", scope: !112, file: !1, line: 277, type: !7)
!125 = !DILocalVariable(name: "err_stmts", scope: !112, file: !1, line: 281, type: !7)
!126 = !DILocalVariable(name: "err_body", scope: !112, file: !1, line: 285, type: !7)
!127 = !DILocalVariable(name: "arms", scope: !112, file: !1, line: 290, type: !7)
!128 = !DILocation(line: 243, column: 9, scope: !129)
!129 = distinct !DISubprogram(name: "Lowerer.lower_closure", linkageName: "Lowerer.lower_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133, !134, !135, !136}
!131 = !DILocalVariable(name: "scope_depth", scope: !129, file: !1, line: 231, type: !7)
!132 = !DILocalVariable(name: "params", scope: !129, file: !1, line: 232, type: !7)
!133 = !DILocalVariable(name: "pid", scope: !129, file: !1, line: 234, type: !7)
!134 = !DILocalVariable(name: "pname", scope: !129, file: !1, line: 235, type: !7)
!135 = !DILocalVariable(name: "ppos", scope: !129, file: !1, line: 236, type: !7)
!136 = !DILocalVariable(name: "body", scope: !129, file: !1, line: 240, type: !7)
!137 = !DILocation(line: 255, column: 9, scope: !112)
!138 = !DILocation(line: 255, scope: !112)
!139 = !DILocation(line: 256, column: 9, scope: !112)
!140 = !DILocation(line: 256, scope: !112)
!141 = !DILocation(line: 257, column: 9, scope: !112)
!142 = !DILocation(line: 257, scope: !112)
!143 = !DILocation(line: 260, column: 9, scope: !112)
!144 = !DILocation(line: 260, scope: !112)
!145 = !DILocation(line: 262, column: 9, scope: !112)
!146 = !DILocation(line: 262, scope: !112)
!147 = !DILocation(line: 265, column: 9, scope: !112)
!148 = !DILocation(line: 265, scope: !112)
!149 = !DILocation(line: 268, column: 9, scope: !112)
!150 = !DILocation(line: 268, scope: !112)
!151 = !DILocation(line: 270, column: 9, scope: !112)
!152 = !DILocation(line: 270, scope: !112)
!153 = !DILocation(line: 274, column: 9, scope: !112)
!154 = !DILocation(line: 274, scope: !112)
!155 = !DILocation(line: 275, column: 9, scope: !112)
!156 = !DILocation(line: 275, scope: !112)
!157 = !DILocation(line: 277, column: 9, scope: !112)
!158 = !DILocation(line: 277, scope: !112)
!159 = !DILocation(line: 281, column: 9, scope: !112)
!160 = !DILocation(line: 281, scope: !112)
!161 = !DILocation(line: 285, column: 9, scope: !112)
!162 = !DILocation(line: 285, scope: !112)
!163 = !DILocation(line: 290, column: 9, scope: !112)
!164 = !DILocation(line: 290, scope: !112)
!165 = !DILocation(line: 294, column: 9, scope: !112)
!166 = distinct !DISubprogram(name: "Lowerer.lower_fallback", linkageName: "Lowerer.lower_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169}
!168 = !DILocalVariable(name: "inner", scope: !166, file: !1, line: 300, type: !7)
!169 = !DILocalVariable(name: "default_expr", scope: !166, file: !1, line: 301, type: !7)
!170 = !DILocation(line: 300, column: 9, scope: !166)
!171 = !DILocation(line: 300, scope: !166)
!172 = !DILocation(line: 301, column: 9, scope: !166)
!173 = !DILocation(line: 301, scope: !166)
!174 = !DILocation(line: 305, column: 13, scope: !166)
!175 = !DILocation(line: 308, column: 9, scope: !166)
!176 = distinct !DISubprogram(name: "Lowerer.lower_struct_lit", linkageName: "Lowerer.lower_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179, !180, !181, !182}
!178 = !DILocalVariable(name: "fields", scope: !176, file: !1, line: 165, type: !7)
!179 = !DILocalVariable(name: "fi_val", scope: !176, file: !1, line: 167, type: !7)
!180 = !DILocalVariable(name: "val", scope: !176, file: !1, line: 168, type: !7)
!181 = !DILocalVariable(name: "fi_name", scope: !176, file: !1, line: 169, type: !7)
!182 = !DILocalVariable(name: "fi_pos", scope: !176, file: !1, line: 170, type: !7)
!183 = !DILocation(line: 165, column: 9, scope: !176)
!184 = !DILocation(line: 165, scope: !176)
!185 = !DILocation(line: 166, column: 9, scope: !176)
!186 = !DILocation(line: 167, column: 13, scope: !176)
!187 = !DILocation(line: 167, scope: !176)
!188 = !DILocation(line: 168, column: 13, scope: !176)
!189 = !DILocation(line: 168, scope: !176)
!190 = !DILocation(line: 169, column: 13, scope: !176)
!191 = !DILocation(line: 169, scope: !176)
!192 = !DILocation(line: 170, column: 13, scope: !176)
!193 = !DILocation(line: 170, scope: !176)
!194 = !DILocation(line: 180, column: 9, scope: !176)
!195 = distinct !DISubprogram(name: "Lowerer.lower_array_lit", linkageName: "Lowerer.lower_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197}
!197 = !DILocalVariable(name: "elems", scope: !195, file: !1, line: 186, type: !7)
!198 = !DILocation(line: 186, column: 9, scope: !195)
!199 = !DILocation(line: 186, scope: !195)
!200 = !DILocation(line: 187, column: 9, scope: !195)
!201 = !DILocation(line: 190, column: 9, scope: !195)
!202 = distinct !DISubprogram(name: "Lowerer.lower_if", linkageName: "Lowerer.lower_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205, !206, !207}
!204 = !DILocalVariable(name: "cond", scope: !202, file: !1, line: 196, type: !7)
!205 = !DILocalVariable(name: "then_blk", scope: !202, file: !1, line: 197, type: !7)
!206 = !DILocalVariable(name: "else_br", scope: !202, file: !1, line: 198, type: !7)
!207 = !DILocalVariable(name: "lowered", scope: !202, file: !1, line: 201, type: !7)
!208 = !DILocation(line: 196, column: 9, scope: !202)
!209 = !DILocation(line: 196, scope: !202)
!210 = !DILocation(line: 197, column: 9, scope: !202)
!211 = !DILocation(line: 197, scope: !202)
!212 = !DILocation(line: 198, column: 9, scope: !202)
!213 = !DILocation(line: 198, scope: !202)
!214 = !DILocation(line: 202, column: 25, scope: !202)
!215 = !DILocation(line: 206, column: 9, scope: !202)
!216 = !DILocation(line: 201, column: 17, scope: !202)
!217 = !DILocation(line: 201, scope: !202)
!218 = distinct !DISubprogram(name: "Lowerer.lower_match", linkageName: "Lowerer.lower_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223, !224, !225, !226, !227}
!220 = !DILocalVariable(name: "subject", scope: !218, file: !1, line: 213, type: !7)
!221 = !DILocalVariable(name: "arms", scope: !218, file: !1, line: 214, type: !7)
!222 = !DILocalVariable(name: "arm_depth", scope: !218, file: !1, line: 216, type: !7)
!223 = !DILocalVariable(name: "arm_pat", scope: !218, file: !1, line: 217, type: !7)
!224 = !DILocalVariable(name: "pat", scope: !218, file: !1, line: 218, type: !7)
!225 = !DILocalVariable(name: "arm_body", scope: !218, file: !1, line: 219, type: !7)
!226 = !DILocalVariable(name: "body", scope: !218, file: !1, line: 220, type: !7)
!227 = !DILocalVariable(name: "arm_pos", scope: !218, file: !1, line: 221, type: !7)
!228 = !DILocation(line: 213, column: 9, scope: !218)
!229 = !DILocation(line: 213, scope: !218)
!230 = !DILocation(line: 214, column: 9, scope: !218)
!231 = !DILocation(line: 214, scope: !218)
!232 = !DILocation(line: 215, column: 9, scope: !218)
!233 = !DILocation(line: 216, column: 13, scope: !218)
!234 = !DILocation(line: 216, scope: !218)
!235 = !DILocation(line: 217, column: 13, scope: !218)
!236 = !DILocation(line: 217, scope: !218)
!237 = !DILocation(line: 218, column: 13, scope: !218)
!238 = !DILocation(line: 218, scope: !218)
!239 = !DILocation(line: 219, column: 13, scope: !218)
!240 = !DILocation(line: 219, scope: !218)
!241 = !DILocation(line: 220, column: 13, scope: !218)
!242 = !DILocation(line: 220, scope: !218)
!243 = !DILocation(line: 221, column: 13, scope: !218)
!244 = !DILocation(line: 221, scope: !218)
!245 = !DILocation(line: 225, column: 9, scope: !218)
!246 = distinct !DISubprogram(name: "Lowerer.lower_range", linkageName: "Lowerer.lower_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248, !249}
!248 = !DILocalVariable(name: "start", scope: !246, file: !1, line: 368, type: !7)
!249 = !DILocalVariable(name: "end", scope: !246, file: !1, line: 369, type: !7)
!250 = !DILocation(line: 356, column: 9, scope: !251)
!251 = distinct !DISubprogram(name: "Lowerer.build_result_fallback_match", linkageName: "Lowerer.build_result_fallback_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !252)
!252 = !{!253, !254, !255, !256, !257, !258}
!253 = !DILocalVariable(name: "ok_id", scope: !251, file: !1, line: 337, type: !7)
!254 = !DILocalVariable(name: "ok_inner", scope: !251, file: !1, line: 340, type: !7)
!255 = !DILocalVariable(name: "ok_pat", scope: !251, file: !1, line: 342, type: !7)
!256 = !DILocalVariable(name: "ok_body", scope: !251, file: !1, line: 345, type: !7)
!257 = !DILocalVariable(name: "err_pat", scope: !251, file: !1, line: 348, type: !7)
!258 = !DILocalVariable(name: "arms", scope: !251, file: !1, line: 352, type: !7)
!259 = !DILocation(line: 368, column: 9, scope: !246)
!260 = !DILocation(line: 368, scope: !246)
!261 = !DILocation(line: 369, column: 9, scope: !246)
!262 = !DILocation(line: 369, scope: !246)
!263 = !DILocation(line: 370, column: 9, scope: !246)
!264 = !DILocation(line: 231, column: 9, scope: !129)
!265 = !DILocation(line: 231, scope: !129)
!266 = !DILocation(line: 232, column: 9, scope: !129)
!267 = !DILocation(line: 232, scope: !129)
!268 = !DILocation(line: 233, column: 9, scope: !129)
!269 = !DILocation(line: 234, column: 13, scope: !129)
!270 = !DILocation(line: 234, scope: !129)
!271 = !DILocation(line: 235, column: 13, scope: !129)
!272 = !DILocation(line: 235, scope: !129)
!273 = !DILocation(line: 236, column: 13, scope: !129)
!274 = !DILocation(line: 236, scope: !129)
!275 = !DILocation(line: 240, column: 9, scope: !129)
!276 = !DILocation(line: 240, scope: !129)
!277 = distinct !DISubprogram(name: "Lowerer.lower_pattern", linkageName: "Lowerer.lower_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !278)
!278 = !{!279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290}
!279 = !DILocalVariable(name: "id", scope: !277, file: !1, line: 387, type: !7)
!280 = !DILocalVariable(name: "val", scope: !277, file: !1, line: 392, type: !7)
!281 = !DILocalVariable(name: "lit", scope: !277, file: !1, line: 393, type: !7)
!282 = !DILocalVariable(name: "val", scope: !277, file: !1, line: 397, type: !7)
!283 = !DILocalVariable(name: "lit", scope: !277, file: !1, line: 398, type: !7)
!284 = !DILocalVariable(name: "lit", scope: !277, file: !1, line: 402, type: !7)
!285 = !DILocalVariable(name: "lit", scope: !277, file: !1, line: 406, type: !7)
!286 = !DILocalVariable(name: "start", scope: !277, file: !1, line: 420, type: !7)
!287 = !DILocalVariable(name: "end", scope: !277, file: !1, line: 421, type: !7)
!288 = !DILocalVariable(name: "range_expr", scope: !277, file: !1, line: 423, type: !7)
!289 = !DILocalVariable(name: "expr", scope: !277, file: !1, line: 430, type: !7)
!290 = !DILocalVariable(name: "pos", scope: !277, file: !1, line: 431, type: !7)
!291 = !DILocation(line: 432, column: 17, scope: !277)
!292 = !DILocation(line: 389, column: 17, scope: !277)
!293 = !DILocation(line: 384, column: 21, scope: !277)
!294 = !DILocation(line: 387, column: 17, scope: !277)
!295 = !DILocation(line: 387, scope: !277)
!296 = !DILocation(line: 392, column: 17, scope: !277)
!297 = !DILocation(line: 392, scope: !277)
!298 = !DILocation(line: 393, column: 17, scope: !277)
!299 = !DILocation(line: 393, scope: !277)
!300 = !DILocation(line: 394, column: 17, scope: !277)
!301 = !DILocation(line: 397, column: 17, scope: !277)
!302 = !DILocation(line: 397, scope: !277)
!303 = !DILocation(line: 398, column: 17, scope: !277)
!304 = !DILocation(line: 398, scope: !277)
!305 = !DILocation(line: 399, column: 17, scope: !277)
!306 = !DILocation(line: 402, column: 17, scope: !277)
!307 = !DILocation(line: 402, scope: !277)
!308 = !DILocation(line: 403, column: 17, scope: !277)
!309 = !DILocation(line: 406, column: 17, scope: !277)
!310 = !DILocation(line: 406, scope: !277)
!311 = !DILocation(line: 407, column: 17, scope: !277)
!312 = !DILocation(line: 412, column: 17, scope: !277)
!313 = !DILocation(line: 416, column: 17, scope: !277)
!314 = !DILocation(line: 420, column: 17, scope: !277)
!315 = !DILocation(line: 420, scope: !277)
!316 = !DILocation(line: 421, column: 17, scope: !277)
!317 = !DILocation(line: 421, scope: !277)
!318 = !DILocation(line: 423, column: 17, scope: !277)
!319 = !DILocation(line: 423, scope: !277)
!320 = !DILocation(line: 426, column: 17, scope: !277)
!321 = !DILocation(line: 430, column: 17, scope: !277)
!322 = !DILocation(line: 430, scope: !277)
!323 = !DILocation(line: 431, column: 17, scope: !277)
!324 = !DILocation(line: 431, scope: !277)
!325 = distinct !DISubprogram(name: "Lowerer.build_option_match", linkageName: "Lowerer.build_option_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327, !328, !329, !330, !331, !332}
!327 = !DILocalVariable(name: "val_id", scope: !325, file: !1, line: 312, type: !7)
!328 = !DILocalVariable(name: "some_inner", scope: !325, file: !1, line: 315, type: !7)
!329 = !DILocalVariable(name: "some_pat", scope: !325, file: !1, line: 317, type: !7)
!330 = !DILocalVariable(name: "some_body", scope: !325, file: !1, line: 320, type: !7)
!331 = !DILocalVariable(name: "none_pat", scope: !325, file: !1, line: 323, type: !7)
!332 = !DILocalVariable(name: "arms", scope: !325, file: !1, line: 327, type: !7)
!333 = !DILocation(line: 312, column: 9, scope: !325)
!334 = !DILocation(line: 312, scope: !325)
!335 = !DILocation(line: 315, column: 9, scope: !325)
!336 = !DILocation(line: 315, scope: !325)
!337 = !DILocation(line: 317, column: 9, scope: !325)
!338 = !DILocation(line: 317, scope: !325)
!339 = !DILocation(line: 320, column: 9, scope: !325)
!340 = !DILocation(line: 320, scope: !325)
!341 = !DILocation(line: 323, column: 9, scope: !325)
!342 = !DILocation(line: 323, scope: !325)
!343 = !DILocation(line: 327, column: 9, scope: !325)
!344 = !DILocation(line: 327, scope: !325)
!345 = !DILocation(line: 331, column: 9, scope: !325)
!346 = !DILocation(line: 337, column: 9, scope: !251)
!347 = !DILocation(line: 337, scope: !251)
!348 = !DILocation(line: 340, column: 9, scope: !251)
!349 = !DILocation(line: 340, scope: !251)
!350 = !DILocation(line: 342, column: 9, scope: !251)
!351 = !DILocation(line: 342, scope: !251)
!352 = !DILocation(line: 345, column: 9, scope: !251)
!353 = !DILocation(line: 345, scope: !251)
!354 = !DILocation(line: 348, column: 9, scope: !251)
!355 = !DILocation(line: 348, scope: !251)
!356 = !DILocation(line: 352, column: 9, scope: !251)
!357 = !DILocation(line: 352, scope: !251)
!358 = distinct !DISubprogram(name: "Lowerer.lower_variant_pattern", linkageName: "Lowerer.lower_variant_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !359)
!359 = !{!360, !361, !362, !363}
!360 = !DILocalVariable(name: "enum_name", scope: !358, file: !1, line: 440, type: !7)
!361 = !DILocalVariable(name: "variant_name", scope: !358, file: !1, line: 441, type: !7)
!362 = !DILocalVariable(name: "pos", scope: !358, file: !1, line: 442, type: !7)
!363 = !DILocalVariable(name: "inner", scope: !358, file: !1, line: 464, type: !7)
!364 = !DILocation(line: 440, column: 9, scope: !358)
!365 = !DILocation(line: 440, scope: !358)
!366 = !DILocation(line: 441, column: 9, scope: !358)
!367 = !DILocation(line: 441, scope: !358)
!368 = !DILocation(line: 442, column: 9, scope: !358)
!369 = !DILocation(line: 442, scope: !358)
!370 = !DILocation(line: 460, column: 30, scope: !358)
!371 = !DILocation(line: 464, column: 9, scope: !358)
!372 = !DILocation(line: 464, scope: !358)
!373 = !DILocation(line: 465, column: 9, scope: !358)
!374 = !DILocation(line: 446, column: 30, scope: !358)
!375 = !DILocation(line: 447, column: 21, scope: !358)
!376 = !DILocation(line: 450, column: 38, scope: !358)
!377 = !DILocation(line: 449, column: 51, scope: !358)
!378 = !DILocation(line: 455, column: 30, scope: !358)
!379 = !DILocation(line: 456, column: 21, scope: !358)
!380 = !DILocation(line: 459, column: 27, scope: !358)
!381 = !DILocation(line: 469, column: 9, scope: !358)
!382 = distinct !DISubprogram(name: "Lowerer.lower_field_pattern", linkageName: "Lowerer.lower_field_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !383)
!383 = !{!384}
!384 = !DILocalVariable(name: "enum_name", scope: !382, file: !1, line: 476, type: !7)
!385 = !DILocation(line: 476, column: 9, scope: !382)
!386 = !DILocation(line: 476, scope: !382)
!387 = !DILocation(line: 479, column: 30, scope: !382)
!388 = !DILocation(line: 481, column: 9, scope: !382)
!389 = !DILocation(line: 478, column: 43, scope: !382)
!390 = distinct !DISubprogram(name: "pattern_pos", linkageName: "pattern_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!391 = !DILocation(line: 514, column: 28, scope: !390)
!392 = !DILocation(line: 491, column: 28, scope: !390)
!393 = !DILocation(line: 492, column: 29, scope: !390)
!394 = !DILocation(line: 493, column: 31, scope: !390)
!395 = !DILocation(line: 494, column: 32, scope: !390)
!396 = !DILocation(line: 495, column: 30, scope: !390)
!397 = !DILocation(line: 496, column: 29, scope: !390)
!398 = !DILocation(line: 497, column: 28, scope: !390)
!399 = !DILocation(line: 498, column: 27, scope: !390)
!400 = !DILocation(line: 499, column: 28, scope: !390)
!401 = !DILocation(line: 500, column: 28, scope: !390)
!402 = !DILocation(line: 501, column: 32, scope: !390)
!403 = !DILocation(line: 502, column: 31, scope: !390)
!404 = !DILocation(line: 503, column: 36, scope: !390)
!405 = !DILocation(line: 504, column: 35, scope: !390)
!406 = !DILocation(line: 505, column: 25, scope: !390)
!407 = !DILocation(line: 506, column: 28, scope: !390)
!408 = !DILocation(line: 507, column: 28, scope: !390)
!409 = !DILocation(line: 508, column: 29, scope: !390)
!410 = !DILocation(line: 509, column: 28, scope: !390)
!411 = !DILocation(line: 510, column: 30, scope: !390)
!412 = !DILocation(line: 511, column: 28, scope: !390)
!413 = !DILocation(line: 512, column: 31, scope: !390)
!414 = !DILocation(line: 513, column: 29, scope: !390)
!415 = distinct !DISubprogram(name: "block_lb_pos", linkageName: "block_lb_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!416 = !DILocation(line: 520, column: 5, scope: !415)

; ModuleID = 'bootstrap/stage2/src/hir/lower_expr.vl'
source_filename = "bootstrap/stage2/src/hir/lower_expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_I64 = external global i64
@TYPE_F64 = external global i64
@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"<interp>\00" }>
@.vstr.1 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"slice expressions not yet lowered\00" }>
@.vstr.2 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"spread expressions not supported in HIR\00" }>
@.vstr.3 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"spread in struct literals not yet supported in HIR\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"_ok_val\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Ok\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"_ok_val\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"_err_val\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Err\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"_err_val\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Err\00" }>
@.vstr.13 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"_some_val\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Some\00" }>
@.vstr.16 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"_some_val\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"None\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"_ok_val\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"Ok\00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"_ok_val\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Err\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.30 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

define i64 @Lowerer.lower_expr(i64 %0, i64 %1) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %e = alloca i64, align 8
  store i64 %1, ptr %e, align 8
  %e1 = load i64, ptr %e, align 8, !tbaa !14
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %e1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next168
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 %match.val, !dbg !18

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8
  %self2 = load i64, ptr %self, align 8, !dbg !19, !tbaa !14
  %call = call i64 @Lowerer.lower_ident(i64 %self2, i64 %payload), !dbg !19
  ret i64 %call, !dbg !19

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !19
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !19

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %e1, 8, !dbg !19
  %self7 = load i64, ptr %self, align 8, !dbg !20, !tbaa !14
  %call8 = call i64 @Lowerer.lower_int_lit(i64 %self7, i64 %payload6), !dbg !20
  ret i64 %call8, !dbg !20

match.next5:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 2, !dbg !20
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !20

match.arm9:                                       ; preds = %match.next5
  %payload12 = ashr i64 %e1, 8, !dbg !20
  %self13 = load i64, ptr %self, align 8, !dbg !21, !tbaa !14
  %call14 = call i64 @Lowerer.lower_float_lit(i64 %self13, i64 %payload12), !dbg !21
  ret i64 %call14, !dbg !21

match.next11:                                     ; preds = %match.next5
  %match.cmp16 = icmp eq i64 %tag, 3, !dbg !21
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !21

match.arm15:                                      ; preds = %match.next11
  %payload18 = ashr i64 %e1, 8, !dbg !21
  %self19 = load i64, ptr %self, align 8, !dbg !22, !tbaa !14
  %call20 = call i64 @Lowerer.lower_string_lit(i64 %self19, i64 %payload18), !dbg !22
  ret i64 %call20, !dbg !22

match.next17:                                     ; preds = %match.next11
  %match.cmp22 = icmp eq i64 %tag, 24, !dbg !22
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !22

match.arm21:                                      ; preds = %match.next17
  %payload24 = ashr i64 %e1, 8, !dbg !22
  %call25 = call i64 @InterpStrExpr.__field_get_pos(i64 %payload24), !dbg !23
  %ip = alloca i64, align 8, !dbg !23
  store i64 %call25, ptr %ip, align 8, !dbg !23
    #dbg_declare(ptr %ip, !6, !DIExpression(), !24)
  %call26 = call i64 @hir_string_lit(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call25), !dbg !25
  ret i64 %call26, !dbg !25

match.next23:                                     ; preds = %match.next17
  %match.cmp28 = icmp eq i64 %tag, 4, !dbg !25
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !25

match.arm27:                                      ; preds = %match.next23
  %payload30 = ashr i64 %e1, 8, !dbg !25
  %self31 = load i64, ptr %self, align 8, !dbg !26, !tbaa !14
  %call32 = call i64 @Lowerer.lower_bool_lit(i64 %self31, i64 %payload30), !dbg !26
  ret i64 %call32, !dbg !26

match.next29:                                     ; preds = %match.next23
  %match.cmp34 = icmp eq i64 %tag, 5, !dbg !26
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !26

match.arm33:                                      ; preds = %match.next29
  %payload36 = ashr i64 %e1, 8, !dbg !26
  %self37 = load i64, ptr %self, align 8, !dbg !27, !tbaa !14
  %call38 = call i64 @Lowerer.lower_binary(i64 %self37, i64 %payload36), !dbg !27
  ret i64 %call38, !dbg !27

match.next35:                                     ; preds = %match.next29
  %match.cmp40 = icmp eq i64 %tag, 6, !dbg !27
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !27

match.arm39:                                      ; preds = %match.next35
  %payload42 = ashr i64 %e1, 8, !dbg !27
  %self43 = load i64, ptr %self, align 8, !dbg !28, !tbaa !14
  %call44 = call i64 @Lowerer.lower_unary(i64 %self43, i64 %payload42), !dbg !28
  ret i64 %call44, !dbg !28

match.next41:                                     ; preds = %match.next35
  %match.cmp46 = icmp eq i64 %tag, 7, !dbg !28
  br i1 %match.cmp46, label %match.arm45, label %match.next47, !dbg !28

match.arm45:                                      ; preds = %match.next41
  %payload48 = ashr i64 %e1, 8, !dbg !28
  %self49 = load i64, ptr %self, align 8, !dbg !29, !tbaa !14
  %call50 = call i64 @Lowerer.lower_call(i64 %self49, i64 %payload48), !dbg !29
  ret i64 %call50, !dbg !29

match.next47:                                     ; preds = %match.next41
  %match.cmp52 = icmp eq i64 %tag, 8, !dbg !29
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !29

match.arm51:                                      ; preds = %match.next47
  %payload54 = ashr i64 %e1, 8, !dbg !29
  %self55 = load i64, ptr %self, align 8, !dbg !30, !tbaa !14
  %call56 = call i64 @Lowerer.lower_field(i64 %self55, i64 %payload54), !dbg !30
  ret i64 %call56, !dbg !30

match.next53:                                     ; preds = %match.next47
  %match.cmp58 = icmp eq i64 %tag, 9, !dbg !30
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !30

match.arm57:                                      ; preds = %match.next53
  %payload60 = ashr i64 %e1, 8, !dbg !30
  %self61 = load i64, ptr %self, align 8, !dbg !31, !tbaa !14
  %call62 = call i64 @Lowerer.lower_index(i64 %self61, i64 %payload60), !dbg !31
  ret i64 %call62, !dbg !31

match.next59:                                     ; preds = %match.next53
  %match.cmp64 = icmp eq i64 %tag, 12, !dbg !31
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !31

match.arm63:                                      ; preds = %match.next59
  %payload66 = ashr i64 %e1, 8, !dbg !31
  %self67 = load i64, ptr %self, align 8, !dbg !32, !tbaa !14
  %call68 = call i64 @Lowerer.lower_propagate(i64 %self67, i64 %payload66), !dbg !32
  ret i64 %call68, !dbg !32

match.next65:                                     ; preds = %match.next59
  %match.cmp70 = icmp eq i64 %tag, 13, !dbg !32
  br i1 %match.cmp70, label %match.arm69, label %match.next71, !dbg !32

match.arm69:                                      ; preds = %match.next65
  %payload72 = ashr i64 %e1, 8, !dbg !32
  %self73 = load i64, ptr %self, align 8, !dbg !33, !tbaa !14
  %call74 = call i64 @Lowerer.lower_fallback(i64 %self73, i64 %payload72), !dbg !33
  ret i64 %call74, !dbg !33

match.next71:                                     ; preds = %match.next65
  %match.cmp76 = icmp eq i64 %tag, 14, !dbg !33
  br i1 %match.cmp76, label %match.arm75, label %match.next77, !dbg !33

match.arm75:                                      ; preds = %match.next71
  %payload78 = ashr i64 %e1, 8, !dbg !33
  %self79 = load i64, ptr %self, align 8, !dbg !34, !tbaa !14
  %call80 = call i64 @Lowerer.lower_struct_lit(i64 %self79, i64 %payload78), !dbg !34
  ret i64 %call80, !dbg !34

match.next77:                                     ; preds = %match.next71
  %match.cmp82 = icmp eq i64 %tag, 15, !dbg !34
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !34

match.arm81:                                      ; preds = %match.next77
  %payload84 = ashr i64 %e1, 8, !dbg !34
  %self85 = load i64, ptr %self, align 8, !dbg !35, !tbaa !14
  %call86 = call i64 @Lowerer.lower_array_lit(i64 %self85, i64 %payload84), !dbg !35
  ret i64 %call86, !dbg !35

match.next83:                                     ; preds = %match.next77
  %match.cmp88 = icmp eq i64 %tag, 16, !dbg !35
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !35

match.arm87:                                      ; preds = %match.next83
  %payload90 = ashr i64 %e1, 8, !dbg !35
  %self91 = load i64, ptr %self, align 8, !dbg !36, !tbaa !14
  %call92 = call i64 @Lowerer.lower_if(i64 %self91, i64 %payload90), !dbg !36
  ret i64 %call92, !dbg !36

match.next89:                                     ; preds = %match.next83
  %match.cmp94 = icmp eq i64 %tag, 17, !dbg !36
  br i1 %match.cmp94, label %match.arm93, label %match.next95, !dbg !36

match.arm93:                                      ; preds = %match.next89
  %payload96 = ashr i64 %e1, 8, !dbg !36
  %self97 = load i64, ptr %self, align 8, !dbg !37, !tbaa !14
  %call98 = call i64 @Lowerer.lower_match(i64 %self97, i64 %payload96), !dbg !37
  ret i64 %call98, !dbg !37

match.next95:                                     ; preds = %match.next89
  %match.cmp100 = icmp eq i64 %tag, 18, !dbg !37
  br i1 %match.cmp100, label %match.arm99, label %match.next101, !dbg !37

match.arm99:                                      ; preds = %match.next95
  %payload102 = ashr i64 %e1, 8, !dbg !37
  %self103 = load i64, ptr %self, align 8, !dbg !38, !tbaa !14
  %call104 = call i64 @Lowerer.lower_block(i64 %self103, i64 %payload102), !dbg !38
  %blk = alloca i64, align 8, !dbg !38
  store i64 %call104, ptr %blk, align 8, !dbg !38
    #dbg_declare(ptr %blk, !8, !DIExpression(), !39)
  %shl = shl i64 %call104, 8, !dbg !40
  %enum = or i64 %shl, 14, !dbg !40
  ret i64 %enum, !dbg !40

match.next101:                                    ; preds = %match.next95
  %match.cmp106 = icmp eq i64 %tag, 22, !dbg !40
  br i1 %match.cmp106, label %match.arm105, label %match.next107, !dbg !40

match.arm105:                                     ; preds = %match.next101
  %payload108 = ashr i64 %e1, 8, !dbg !40
  %call109 = call i64 @UnsafeExpr.__field_get_body(i64 %payload108), !dbg !41
  %body = alloca i64, align 8, !dbg !41
  store i64 %call109, ptr %body, align 8, !dbg !41
    #dbg_declare(ptr %body, !9, !DIExpression(), !42)
  %self110 = load i64, ptr %self, align 8, !dbg !43, !tbaa !14
  %call111 = call i64 @Lowerer.lower_block(i64 %self110, i64 %call109), !dbg !43
  %blk112 = alloca i64, align 8, !dbg !43
  store i64 %call111, ptr %blk112, align 8, !dbg !43
    #dbg_declare(ptr %blk112, !10, !DIExpression(), !44)
  %shl113 = shl i64 %call111, 8, !dbg !45
  %enum114 = or i64 %shl113, 14, !dbg !45
  ret i64 %enum114, !dbg !45

match.next107:                                    ; preds = %match.next101
  %match.cmp116 = icmp eq i64 %tag, 19, !dbg !45
  br i1 %match.cmp116, label %match.arm115, label %match.next117, !dbg !45

match.arm115:                                     ; preds = %match.next107
  %payload118 = ashr i64 %e1, 8, !dbg !45
  %self119 = load i64, ptr %self, align 8, !dbg !46, !tbaa !14
  %call120 = call i64 @Lowerer.lower_range(i64 %self119, i64 %payload118), !dbg !46
  ret i64 %call120, !dbg !46

match.next117:                                    ; preds = %match.next107
  %match.cmp122 = icmp eq i64 %tag, 20, !dbg !46
  br i1 %match.cmp122, label %match.arm121, label %match.next123, !dbg !46

match.arm121:                                     ; preds = %match.next117
  %payload124 = ashr i64 %e1, 8, !dbg !46
  %self125 = load i64, ptr %self, align 8, !dbg !47, !tbaa !14
  %call126 = call i64 @Lowerer.lower_closure(i64 %self125, i64 %payload124), !dbg !47
  ret i64 %call126, !dbg !47

match.next123:                                    ; preds = %match.next117
  %match.cmp128 = icmp eq i64 %tag, 10, !dbg !47
  br i1 %match.cmp128, label %match.arm127, label %match.next129, !dbg !47

match.arm127:                                     ; preds = %match.next123
  %payload130 = ashr i64 %e1, 8, !dbg !47
  %self131 = load i64, ptr %self, align 8, !dbg !47, !tbaa !14
  %s.ptr = inttoptr i64 %payload130 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !47
  %lb_pos = load i64, ptr %field, align 8, !dbg !47
  %call132 = call i64 @Lowerer.error(i64 %self131, i64 %lb_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !47
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !48, !tbaa !14
  %s.ptr133 = inttoptr i64 %payload130 to ptr, !dbg !48
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 1, !dbg !48
  %lb_pos135 = load i64, ptr %field134, align 8, !dbg !48
  %call136 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64, i64 %lb_pos135), !dbg !48
  ret i64 %call136, !dbg !48

match.next129:                                    ; preds = %match.next123
  %match.cmp138 = icmp eq i64 %tag, 21, !dbg !48
  br i1 %match.cmp138, label %match.arm137, label %match.next139, !dbg !48

match.arm137:                                     ; preds = %match.next129
  %payload140 = ashr i64 %e1, 8, !dbg !48
  %call141 = call i64 @SpreadExpr.__field_get_pos(i64 %payload140), !dbg !49
  %x_pos = alloca i64, align 8, !dbg !49
  store i64 %call141, ptr %x_pos, align 8, !dbg !49
    #dbg_declare(ptr %x_pos, !11, !DIExpression(), !50)
  %self142 = load i64, ptr %self, align 8, !dbg !49, !tbaa !14
  %call143 = call i64 @Lowerer.error(i64 %self142, i64 %call141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !49
  %TYPE_I64144 = load i64, ptr @TYPE_I64, align 8, !dbg !51, !tbaa !14
  %call145 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64144, i64 %call141), !dbg !51
  ret i64 %call145, !dbg !51

match.next139:                                    ; preds = %match.next129
  %match.cmp147 = icmp eq i64 %tag, 11, !dbg !51
  br i1 %match.cmp147, label %match.arm146, label %match.next148, !dbg !51

match.arm146:                                     ; preds = %match.next139
  %payload149 = ashr i64 %e1, 8, !dbg !51
  %self150 = load i64, ptr %self, align 8, !dbg !51, !tbaa !14
  %s.ptr151 = inttoptr i64 %payload149 to ptr, !dbg !51
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 0, !dbg !51
  %x = load i64, ptr %field152, align 8, !dbg !51
  %call153 = call i64 @Lowerer.lower_expr(i64 %self150, i64 %x), !dbg !51
  %self154 = load i64, ptr %self, align 8, !dbg !51, !tbaa !14
  %s.ptr155 = inttoptr i64 %payload149 to ptr, !dbg !51
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 2, !dbg !51
  %hi = load i64, ptr %field156, align 8, !dbg !51
  %call157 = call i64 @Lowerer.lower_expr(i64 %self154, i64 %hi), !dbg !51
  %self158 = load i64, ptr %self, align 8, !dbg !51, !tbaa !14
  %s.ptr159 = inttoptr i64 %payload149 to ptr, !dbg !51
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 3, !dbg !51
  %lo = load i64, ptr %field160, align 8, !dbg !51
  %call161 = call i64 @Lowerer.lower_expr(i64 %self158, i64 %lo), !dbg !51
  %TYPE_I64162 = load i64, ptr @TYPE_I64, align 8, !dbg !52, !tbaa !14
  %s.ptr163 = inttoptr i64 %payload149 to ptr, !dbg !52
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 1, !dbg !52
  %dot_pos = load i64, ptr %field164, align 8, !dbg !52
  %call165 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64162, i64 %dot_pos), !dbg !52
  ret i64 %call165, !dbg !52

match.next148:                                    ; preds = %match.next139
  %match.cmp167 = icmp eq i64 %tag, 23, !dbg !52
  br i1 %match.cmp167, label %match.arm166, label %match.next168, !dbg !52

match.arm166:                                     ; preds = %match.next148
  %payload169 = ashr i64 %e1, 8, !dbg !52
  %call170 = call i64 @AwaitExpr.__field_get_inner(i64 %payload169), !dbg !53
  %inner = alloca i64, align 8, !dbg !53
  store i64 %call170, ptr %inner, align 8, !dbg !53
    #dbg_declare(ptr %inner, !12, !DIExpression(), !54)
  %self171 = load i64, ptr %self, align 8, !dbg !55, !tbaa !14
  %call172 = call i64 @Lowerer.lower_expr(i64 %self171, i64 %call170), !dbg !55
  ret i64 %call172, !dbg !55

match.next168:                                    ; preds = %match.next148
  %match.cmp174 = icmp eq i64 %tag, 25, !dbg !55
  br i1 %match.cmp174, label %match.arm173, label %match.end, !dbg !55

match.arm173:                                     ; preds = %match.next168
  %payload175 = ashr i64 %e1, 8, !dbg !55
  %call176 = call i64 @CastExpr.__field_get_pos(i64 %payload175), !dbg !56
  %cp = alloca i64, align 8, !dbg !56
  store i64 %call176, ptr %cp, align 8, !dbg !56
    #dbg_declare(ptr %cp, !13, !DIExpression(), !57)
  %TYPE_I64177 = load i64, ptr @TYPE_I64, align 8, !dbg !18, !tbaa !14
  %call178 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64177, i64 %call176), !dbg !18
  ret i64 %call178, !dbg !18
}

define i64 @Lowerer.lower_ident(i64 %0, i64 %1) !dbg !58 {
entry:
  %self = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %self, align 8, !dbg !18
  %e = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %e, align 8, !dbg !18
  %id = alloca i64, align 8, !dbg !61
  %self1 = load i64, ptr %self, align 8, !dbg !61, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !61, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %name = load i64, ptr %field, align 8, !dbg !61
  %call = call i64 @Lowerer.resolve_name(i64 %self1, i64 %name), !dbg !61
  store i64 %call, ptr %id, align 8, !dbg !61, !tbaa !14
    #dbg_declare(ptr %id, !60, !DIExpression(), !62)
  %id3 = load i64, ptr %id, align 8, !dbg !61, !tbaa !14
  %eq = icmp eq i64 %id3, 0, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !63, !tbaa !14
  %call5 = call i64 @Lowerer.next_binding_id(i64 %self4), !dbg !63
  store i64 %call5, ptr %id, align 8, !dbg !63, !tbaa !14
  br label %merge, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %e6 = load i64, ptr %e, align 8, !dbg !64, !tbaa !14
  %s.ptr7 = inttoptr i64 %e6 to ptr, !dbg !64
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !64
  %name9 = load i64, ptr %field8, align 8, !dbg !64
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 %name9, ptr %field10, align 8, !dbg !64
  %id11 = load i64, ptr %id, align 8, !dbg !64, !tbaa !14
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 %id11, ptr %field12, align 8, !dbg !64
  %e13 = load i64, ptr %e, align 8, !dbg !64, !tbaa !14
  %s.ptr14 = inttoptr i64 %e13 to ptr, !dbg !64
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !64
  %pos = load i64, ptr %field15, align 8, !dbg !64
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 %pos, ptr %field16, align 8, !dbg !64
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !64, !tbaa !14
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 %TYPE_VOID, ptr %field17, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  %shl = shl i64 %struct.i64, 8, !dbg !64
  %enum = or i64 %shl, 0, !dbg !64
  ret i64 %enum, !dbg !64
}

define i64 @Lowerer.lower_int_lit(i64 %0, i64 %1) !dbg !65 {
entry:
  %self = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %self, align 8, !dbg !64
  %e = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %e, align 8, !dbg !64
  %e1 = load i64, ptr %e, align 8, !dbg !68, !tbaa !14
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %value = load i64, ptr %field, align 8, !dbg !68
  %call = call i64 @parse_int_literal(i64 %value), !dbg !68
  %val = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %val, align 8, !dbg !68
    #dbg_declare(ptr %val, !67, !DIExpression(), !69)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !70, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !70, !tbaa !14
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !70
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !70
  %pos = load i64, ptr %field4, align 8, !dbg !70
  %call5 = call i64 @hir_int_lit(i64 %call, i64 %TYPE_I64, i64 %pos), !dbg !70
  ret i64 %call5, !dbg !70
}

define i64 @Lowerer.lower_float_lit(i64 %0, i64 %1) !dbg !71 {
entry:
  %self = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %self, align 8, !dbg !70
  %e = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %e, align 8, !dbg !70
  %e1 = load i64, ptr %e, align 8, !dbg !74, !tbaa !14
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !74
  %value = load i64, ptr %field, align 8, !dbg !74
  %call = call i64 @parse_float_literal(i64 %value), !dbg !74
  %val = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %val, align 8, !dbg !74
    #dbg_declare(ptr %val, !73, !DIExpression(), !75)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !76, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !76, !tbaa !14
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !76
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !76
  %pos = load i64, ptr %field4, align 8, !dbg !76
  %call5 = call i64 @hir_float_lit(i64 %call, i64 %TYPE_F64, i64 %pos), !dbg !76
  ret i64 %call5, !dbg !76
}

define i64 @Lowerer.lower_string_lit(i64 %0, i64 %1) !dbg !77 {
entry:
  %self = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %self, align 8, !dbg !76
  %e = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %e, align 8, !dbg !76
  %e1 = load i64, ptr %e, align 8, !dbg !78, !tbaa !14
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !78
  %value = load i64, ptr %field, align 8, !dbg !78
  %e2 = load i64, ptr %e, align 8, !dbg !78, !tbaa !14
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !78
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !78
  %pos = load i64, ptr %field4, align 8, !dbg !78
  %call = call i64 @hir_string_lit(i64 %value, i64 %pos), !dbg !78
  ret i64 %call, !dbg !78
}

declare i64 @InterpStrExpr.__field_get_pos(i64)

declare i64 @hir_string_lit(i64, i64)

define i64 @Lowerer.lower_bool_lit(i64 %0, i64 %1) !dbg !79 {
entry:
  %self = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %self, align 8, !dbg !78
  %e = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %e, align 8, !dbg !78
  %e1 = load i64, ptr %e, align 8, !dbg !80, !tbaa !14
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !80
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !80
  %value = load i64, ptr %field, align 8, !dbg !80
  %e2 = load i64, ptr %e, align 8, !dbg !80, !tbaa !14
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !80
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !80
  %pos = load i64, ptr %field4, align 8, !dbg !80
  %call = call i64 @hir_bool_lit(i64 %value, i64 %pos), !dbg !80
  ret i64 %call, !dbg !80
}

define i64 @Lowerer.lower_binary(i64 %0, i64 %1) !dbg !81 {
entry:
  %self = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %self, align 8, !dbg !80
  %e = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %e, align 8, !dbg !80
  %self1 = load i64, ptr %self, align 8, !dbg !86, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !86, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !86
  %left = load i64, ptr %field, align 8, !dbg !86
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %left), !dbg !86
  %left3 = alloca i64, align 8, !dbg !86
  store i64 %call, ptr %left3, align 8, !dbg !86
    #dbg_declare(ptr %left3, !83, !DIExpression(), !87)
  %self4 = load i64, ptr %self, align 8, !dbg !88, !tbaa !14
  %e5 = load i64, ptr %e, align 8, !dbg !88, !tbaa !14
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !88
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !88
  %right = load i64, ptr %field7, align 8, !dbg !88
  %call8 = call i64 @Lowerer.lower_expr(i64 %self4, i64 %right), !dbg !88
  %right9 = alloca i64, align 8, !dbg !88
  store i64 %call8, ptr %right9, align 8, !dbg !88
    #dbg_declare(ptr %right9, !84, !DIExpression(), !89)
  %call10 = call i64 @hir_expr_type(i64 %call), !dbg !90
  %typ = alloca i64, align 8, !dbg !90
  store i64 %call10, ptr %typ, align 8, !dbg !90
    #dbg_declare(ptr %typ, !85, !DIExpression(), !91)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !92
  store i64 %call, ptr %field11, align 8, !dbg !92
  %e12 = load i64, ptr %e, align 8, !dbg !92, !tbaa !14
  %s.ptr13 = inttoptr i64 %e12 to ptr, !dbg !92
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !92
  %op = load i64, ptr %field14, align 8, !dbg !92
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !92
  store i64 %op, ptr %field15, align 8, !dbg !92
  %e16 = load i64, ptr %e, align 8, !dbg !92, !tbaa !14
  %s.ptr17 = inttoptr i64 %e16 to ptr, !dbg !92
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !92
  %op_pos = load i64, ptr %field18, align 8, !dbg !92
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !92
  store i64 %op_pos, ptr %field19, align 8, !dbg !92
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !92
  store i64 %call8, ptr %field20, align 8, !dbg !92
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !92
  store i64 %call10, ptr %field21, align 8, !dbg !92
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !92
  %shl = shl i64 %struct.i64, 8, !dbg !92
  %enum = or i64 %shl, 5, !dbg !92
  ret i64 %enum, !dbg !92
}

define i64 @Lowerer.lower_unary(i64 %0, i64 %1) !dbg !93 {
entry:
  %self = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %self, align 8, !dbg !92
  %e = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %e, align 8, !dbg !92
  %self1 = load i64, ptr %self, align 8, !dbg !97, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !97, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !97
  %x = load i64, ptr %field, align 8, !dbg !97
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %x), !dbg !97
  %operand = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %operand, align 8, !dbg !97
    #dbg_declare(ptr %operand, !95, !DIExpression(), !98)
  %call3 = call i64 @hir_expr_type(i64 %call), !dbg !99
  %typ = alloca i64, align 8, !dbg !99
  store i64 %call3, ptr %typ, align 8, !dbg !99
    #dbg_declare(ptr %typ, !96, !DIExpression(), !100)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %e4 = load i64, ptr %e, align 8, !dbg !101, !tbaa !14
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !101
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !101
  %op = load i64, ptr %field6, align 8, !dbg !101
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !101
  store i64 %op, ptr %field7, align 8, !dbg !101
  %e8 = load i64, ptr %e, align 8, !dbg !101, !tbaa !14
  %s.ptr9 = inttoptr i64 %e8 to ptr, !dbg !101
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !101
  %op_pos = load i64, ptr %field10, align 8, !dbg !101
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !101
  store i64 %op_pos, ptr %field11, align 8, !dbg !101
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !101
  store i64 %call, ptr %field12, align 8, !dbg !101
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !101
  store i64 %call3, ptr %field13, align 8, !dbg !101
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !101
  %shl = shl i64 %struct.i64, 8, !dbg !101
  %enum = or i64 %shl, 6, !dbg !101
  ret i64 %enum, !dbg !101
}

define i64 @Lowerer.lower_call(i64 %0, i64 %1) !dbg !102 {
entry:
  %self = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %self, align 8, !dbg !101
  %e = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %e, align 8, !dbg !101
  %self1 = load i64, ptr %self, align 8, !dbg !107, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !107, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %func = load i64, ptr %field, align 8, !dbg !107
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %func), !dbg !107
  %func3 = alloca i64, align 8, !dbg !107
  store i64 %call, ptr %func3, align 8, !dbg !107
    #dbg_declare(ptr %func3, !104, !DIExpression(), !108)
  %args = alloca i64, align 8, !dbg !109
  %call4 = call i64 @List.new(), !dbg !109
  store i64 %call4, ptr %args, align 8, !dbg !109, !tbaa !14
    #dbg_declare(ptr %args, !105, !DIExpression(), !110)
  %e5 = load i64, ptr %e, align 8, !dbg !111, !tbaa !14
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !111
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !111
  %args8 = load i64, ptr %field7, align 8, !dbg !111
  %call9 = call i64 @List.len(i64 %args8), !dbg !111
  %i = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i, align 8, !dbg !111
  br label %for.cond, !dbg !111

for.cond:                                         ; preds = %for.inc, %entry
  %i10 = load i64, ptr %i, align 8, !dbg !111
  %cmp = icmp slt i64 %i10, %call9, !dbg !111
  br i1 %cmp, label %for.body, label %for.end, !dbg !111

for.body:                                         ; preds = %for.cond
  %e11 = load i64, ptr %e, align 8, !dbg !112, !tbaa !14
  %s.ptr12 = inttoptr i64 %e11 to ptr, !dbg !112
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !112
  %args14 = load i64, ptr %field13, align 8, !dbg !112
  %i15 = load i64, ptr %i, align 8, !dbg !112, !tbaa !14
  %idx = call i64 @List.__index(i64 %args14, i64 %i15), !dbg !112
  %a = alloca i64, align 8, !dbg !112
  store i64 %idx, ptr %a, align 8, !dbg !112
    #dbg_declare(ptr %a, !106, !DIExpression(), !113)
  %args16 = load i64, ptr %args, align 8, !dbg !112, !tbaa !14
  %self17 = load i64, ptr %self, align 8, !dbg !112, !tbaa !14
  %call18 = call i64 @Lowerer.lower_expr(i64 %self17, i64 %idx), !dbg !112
  %call19 = call i64 @List.push(i64 %args16, i64 %call18), !dbg !112
  br label %for.inc, !dbg !112

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !112
  %i.next = add i64 %i.cur, 1, !dbg !112
  store i64 %i.next, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !114
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !114
  store i64 %call, ptr %field20, align 8, !dbg !114
  %e21 = load i64, ptr %e, align 8, !dbg !114, !tbaa !14
  %s.ptr22 = inttoptr i64 %e21 to ptr, !dbg !114
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !114
  %lp_pos = load i64, ptr %field23, align 8, !dbg !114
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !114
  store i64 %lp_pos, ptr %field24, align 8, !dbg !114
  %args25 = load i64, ptr %args, align 8, !dbg !114, !tbaa !14
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !114
  store i64 %args25, ptr %field26, align 8, !dbg !114
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !114, !tbaa !14
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !114
  store i64 %TYPE_VOID, ptr %field27, align 8, !dbg !114
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !114
  %shl = shl i64 %struct.i64, 8, !dbg !114
  %enum = or i64 %shl, 7, !dbg !114
  ret i64 %enum, !dbg !114
}

define i64 @Lowerer.lower_field(i64 %0, i64 %1) !dbg !115 {
entry:
  %self = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %self, align 8, !dbg !114
  %e = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %e, align 8, !dbg !114
  %self1 = load i64, ptr %self, align 8, !dbg !118, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !118, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !118
  %x = load i64, ptr %field, align 8, !dbg !118
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %x), !dbg !118
  %obj = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %obj, align 8, !dbg !118
    #dbg_declare(ptr %obj, !117, !DIExpression(), !119)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !120
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !120
  store i64 %call, ptr %field3, align 8, !dbg !120
  %e4 = load i64, ptr %e, align 8, !dbg !120, !tbaa !14
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !120
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !120
  %field7 = load i64, ptr %field6, align 8, !dbg !120
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !120
  store i64 %field7, ptr %field8, align 8, !dbg !120
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !120
  store i64 0, ptr %field9, align 8, !dbg !120
  %e10 = load i64, ptr %e, align 8, !dbg !120, !tbaa !14
  %s.ptr11 = inttoptr i64 %e10 to ptr, !dbg !120
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !120
  %dot_pos = load i64, ptr %field12, align 8, !dbg !120
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !120
  store i64 %dot_pos, ptr %field13, align 8, !dbg !120
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !120, !tbaa !14
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !120
  store i64 %TYPE_VOID, ptr %field14, align 8, !dbg !120
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !120
  %shl = shl i64 %struct.i64, 8, !dbg !120
  %enum = or i64 %shl, 8, !dbg !120
  ret i64 %enum, !dbg !120
}

define i64 @Lowerer.lower_index(i64 %0, i64 %1) !dbg !121 {
entry:
  %self = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %self, align 8, !dbg !120
  %e = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %e, align 8, !dbg !120
  %self1 = load i64, ptr %self, align 8, !dbg !125, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !125, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  %x = load i64, ptr %field, align 8, !dbg !125
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %x), !dbg !125
  %obj = alloca i64, align 8, !dbg !125
  store i64 %call, ptr %obj, align 8, !dbg !125
    #dbg_declare(ptr %obj, !123, !DIExpression(), !126)
  %self3 = load i64, ptr %self, align 8, !dbg !127, !tbaa !14
  %e4 = load i64, ptr %e, align 8, !dbg !127, !tbaa !14
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !127
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !127
  %index = load i64, ptr %field6, align 8, !dbg !127
  %call7 = call i64 @Lowerer.lower_expr(i64 %self3, i64 %index), !dbg !127
  %idx = alloca i64, align 8, !dbg !127
  store i64 %call7, ptr %idx, align 8, !dbg !127
    #dbg_declare(ptr %idx, !124, !DIExpression(), !128)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !129
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !129
  store i64 %call, ptr %field8, align 8, !dbg !129
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !129
  store i64 %call7, ptr %field9, align 8, !dbg !129
  %e10 = load i64, ptr %e, align 8, !dbg !129, !tbaa !14
  %s.ptr11 = inttoptr i64 %e10 to ptr, !dbg !129
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !129
  %lb_pos = load i64, ptr %field12, align 8, !dbg !129
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !129
  store i64 %lb_pos, ptr %field13, align 8, !dbg !129
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !129, !tbaa !14
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !129
  store i64 %TYPE_VOID, ptr %field14, align 8, !dbg !129
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !129
  %shl = shl i64 %struct.i64, 8, !dbg !129
  %enum = or i64 %shl, 9, !dbg !129
  ret i64 %enum, !dbg !129
}

define i64 @Lowerer.lower_propagate(i64 %0, i64 %1) !dbg !130 {
entry:
  %self = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %self, align 8, !dbg !146
  %e = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %e, align 8, !dbg !146
  %self1 = load i64, ptr %self, align 8, !dbg !155, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !155, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !155
  %x = load i64, ptr %field, align 8, !dbg !155
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %x), !dbg !155
  %inner = alloca i64, align 8, !dbg !155
  store i64 %call, ptr %inner, align 8, !dbg !155
    #dbg_declare(ptr %inner, !132, !DIExpression(), !156)
  %self3 = load i64, ptr %self, align 8, !dbg !157, !tbaa !14
  %call4 = call i64 @Lowerer.next_binding_id(i64 %self3), !dbg !157
  %ok_id = alloca i64, align 8, !dbg !157
  store i64 %call4, ptr %ok_id, align 8, !dbg !157
    #dbg_declare(ptr %ok_id, !133, !DIExpression(), !158)
  %self5 = load i64, ptr %self, align 8, !dbg !159, !tbaa !14
  %call6 = call i64 @Lowerer.next_binding_id(i64 %self5), !dbg !159
  %err_id = alloca i64, align 8, !dbg !159
  store i64 %call6, ptr %err_id, align 8, !dbg !159
    #dbg_declare(ptr %err_id, !134, !DIExpression(), !160)
  %ok_inner = alloca i64, align 8, !dbg !161
  %call7 = call i64 @List.new(), !dbg !161
  store i64 %call7, ptr %ok_inner, align 8, !dbg !161, !tbaa !14
    #dbg_declare(ptr %ok_inner, !135, !DIExpression(), !162)
  %ok_inner8 = load i64, ptr %ok_inner, align 8, !dbg !161, !tbaa !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !161
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !161
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !161
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !161
  store i64 %call4, ptr %field10, align 8, !dbg !161
  %e11 = load i64, ptr %e, align 8, !dbg !161, !tbaa !14
  %s.ptr12 = inttoptr i64 %e11 to ptr, !dbg !161
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !161
  %pos = load i64, ptr %field13, align 8, !dbg !161
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !161
  store i64 %pos, ptr %field14, align 8, !dbg !161
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !161
  %shl = shl i64 %struct.i64, 8, !dbg !161
  %enum = or i64 %shl, 0, !dbg !161
  %call15 = call i64 @List.push(i64 %ok_inner8, i64 %enum), !dbg !161
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !163
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !163
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !163
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !163
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !163
  %e19 = load i64, ptr %e, align 8, !dbg !163, !tbaa !14
  %s.ptr20 = inttoptr i64 %e19 to ptr, !dbg !163
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !163
  %pos22 = load i64, ptr %field21, align 8, !dbg !163
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !163
  store i64 %pos22, ptr %field23, align 8, !dbg !163
  %ok_inner24 = load i64, ptr %ok_inner, align 8, !dbg !163, !tbaa !14
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !163
  store i64 %ok_inner24, ptr %field25, align 8, !dbg !163
  %struct.i6426 = ptrtoint ptr %struct16 to i64, !dbg !163
  %shl27 = shl i64 %struct.i6426, 8, !dbg !163
  %enum28 = or i64 %shl27, 1, !dbg !163
  %ok_pat = alloca i64, align 8, !dbg !163
  store i64 %enum28, ptr %ok_pat, align 8, !dbg !163
    #dbg_declare(ptr %ok_pat, !136, !DIExpression(), !164)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !165, !tbaa !14
  %e29 = load i64, ptr %e, align 8, !dbg !165, !tbaa !14
  %s.ptr30 = inttoptr i64 %e29 to ptr, !dbg !165
  %field31 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !165
  %pos32 = load i64, ptr %field31, align 8, !dbg !165
  %call33 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call4, i64 %TYPE_VOID, i64 %pos32), !dbg !165
  %ok_body = alloca i64, align 8, !dbg !165
  store i64 %call33, ptr %ok_body, align 8, !dbg !165
    #dbg_declare(ptr %ok_body, !137, !DIExpression(), !166)
  %err_inner = alloca i64, align 8, !dbg !167
  %call34 = call i64 @List.new(), !dbg !167
  store i64 %call34, ptr %err_inner, align 8, !dbg !167, !tbaa !14
    #dbg_declare(ptr %err_inner, !138, !DIExpression(), !168)
  %err_inner35 = load i64, ptr %err_inner, align 8, !dbg !167, !tbaa !14
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !167
  %field37 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !167
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !167
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !167
  store i64 %call6, ptr %field38, align 8, !dbg !167
  %e39 = load i64, ptr %e, align 8, !dbg !167, !tbaa !14
  %s.ptr40 = inttoptr i64 %e39 to ptr, !dbg !167
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !167
  %pos42 = load i64, ptr %field41, align 8, !dbg !167
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !167
  store i64 %pos42, ptr %field43, align 8, !dbg !167
  %struct.i6444 = ptrtoint ptr %struct36 to i64, !dbg !167
  %shl45 = shl i64 %struct.i6444, 8, !dbg !167
  %enum46 = or i64 %shl45, 0, !dbg !167
  %call47 = call i64 @List.push(i64 %err_inner35, i64 %enum46), !dbg !167
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !169
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !169
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field49, align 8, !dbg !169
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !169
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field50, align 8, !dbg !169
  %e51 = load i64, ptr %e, align 8, !dbg !169, !tbaa !14
  %s.ptr52 = inttoptr i64 %e51 to ptr, !dbg !169
  %field53 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !169
  %pos54 = load i64, ptr %field53, align 8, !dbg !169
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !169
  store i64 %pos54, ptr %field55, align 8, !dbg !169
  %err_inner56 = load i64, ptr %err_inner, align 8, !dbg !169, !tbaa !14
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !169
  store i64 %err_inner56, ptr %field57, align 8, !dbg !169
  %struct.i6458 = ptrtoint ptr %struct48 to i64, !dbg !169
  %shl59 = shl i64 %struct.i6458, 8, !dbg !169
  %enum60 = or i64 %shl59, 1, !dbg !169
  %err_pat = alloca i64, align 8, !dbg !169
  store i64 %enum60, ptr %err_pat, align 8, !dbg !169
    #dbg_declare(ptr %err_pat, !139, !DIExpression(), !170)
  %TYPE_VOID61 = load i64, ptr @TYPE_VOID, align 8, !dbg !171, !tbaa !14
  %e62 = load i64, ptr %e, align 8, !dbg !171, !tbaa !14
  %s.ptr63 = inttoptr i64 %e62 to ptr, !dbg !171
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !171
  %pos65 = load i64, ptr %field64, align 8, !dbg !171
  %call66 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call6, i64 %TYPE_VOID61, i64 %pos65), !dbg !171
  %err_ref = alloca i64, align 8, !dbg !171
  store i64 %call66, ptr %err_ref, align 8, !dbg !171
    #dbg_declare(ptr %err_ref, !140, !DIExpression(), !172)
  %err_args = alloca i64, align 8, !dbg !173
  %call67 = call i64 @List.new(), !dbg !173
  store i64 %call67, ptr %err_args, align 8, !dbg !173, !tbaa !14
    #dbg_declare(ptr %err_args, !141, !DIExpression(), !174)
  %err_args68 = load i64, ptr %err_args, align 8, !dbg !173, !tbaa !14
  %call69 = call i64 @List.push(i64 %err_args68, i64 %call66), !dbg !173
  %struct70 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !175
  %TYPE_VOID71 = load i64, ptr @TYPE_VOID, align 8, !dbg !175, !tbaa !14
  %e72 = load i64, ptr %e, align 8, !dbg !175, !tbaa !14
  %s.ptr73 = inttoptr i64 %e72 to ptr, !dbg !175
  %field74 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr73, i32 0, i32 1, !dbg !175
  %pos75 = load i64, ptr %field74, align 8, !dbg !175
  %call76 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 0, i64 %TYPE_VOID71, i64 %pos75), !dbg !175
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 0, !dbg !175
  store i64 %call76, ptr %field77, align 8, !dbg !175
  %e78 = load i64, ptr %e, align 8, !dbg !175, !tbaa !14
  %s.ptr79 = inttoptr i64 %e78 to ptr, !dbg !175
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr79, i32 0, i32 1, !dbg !175
  %pos81 = load i64, ptr %field80, align 8, !dbg !175
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 1, !dbg !175
  store i64 %pos81, ptr %field82, align 8, !dbg !175
  %err_args83 = load i64, ptr %err_args, align 8, !dbg !175, !tbaa !14
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 2, !dbg !175
  store i64 %err_args83, ptr %field84, align 8, !dbg !175
  %TYPE_VOID85 = load i64, ptr @TYPE_VOID, align 8, !dbg !175, !tbaa !14
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct70, i32 0, i32 3, !dbg !175
  store i64 %TYPE_VOID85, ptr %field86, align 8, !dbg !175
  %struct.i6487 = ptrtoint ptr %struct70 to i64, !dbg !175
  %shl88 = shl i64 %struct.i6487, 8, !dbg !175
  %enum89 = or i64 %shl88, 7, !dbg !175
  %err_wrap = alloca i64, align 8, !dbg !175
  store i64 %enum89, ptr %err_wrap, align 8, !dbg !175
    #dbg_declare(ptr %err_wrap, !142, !DIExpression(), !176)
  %err_stmts = alloca i64, align 8, !dbg !177
  %call90 = call i64 @List.new(), !dbg !177
  store i64 %call90, ptr %err_stmts, align 8, !dbg !177, !tbaa !14
    #dbg_declare(ptr %err_stmts, !143, !DIExpression(), !178)
  %err_stmts91 = load i64, ptr %err_stmts, align 8, !dbg !177, !tbaa !14
  %struct92 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !177
  %e93 = load i64, ptr %e, align 8, !dbg !177, !tbaa !14
  %s.ptr94 = inttoptr i64 %e93 to ptr, !dbg !177
  %field95 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr94, i32 0, i32 1, !dbg !177
  %pos96 = load i64, ptr %field95, align 8, !dbg !177
  %field97 = getelementptr inbounds nuw { i64, i64 }, ptr %struct92, i32 0, i32 0, !dbg !177
  store i64 %pos96, ptr %field97, align 8, !dbg !177
  %tag = call i64 @Option.Some(), !dbg !177
  %shl98 = shl i64 %enum89, 8, !dbg !177
  %enum99 = or i64 %shl98, %tag, !dbg !177
  %field100 = getelementptr inbounds nuw { i64, i64 }, ptr %struct92, i32 0, i32 1, !dbg !177
  store i64 %enum99, ptr %field100, align 8, !dbg !177
  %struct.i64101 = ptrtoint ptr %struct92 to i64, !dbg !177
  %shl102 = shl i64 %struct.i64101, 8, !dbg !177
  %enum103 = or i64 %shl102, 4, !dbg !177
  %call104 = call i64 @List.push(i64 %err_stmts91, i64 %enum103), !dbg !177
  %struct105 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !179
  %e106 = load i64, ptr %e, align 8, !dbg !179, !tbaa !14
  %s.ptr107 = inttoptr i64 %e106 to ptr, !dbg !179
  %field108 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr107, i32 0, i32 1, !dbg !179
  %pos109 = load i64, ptr %field108, align 8, !dbg !179
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 0, !dbg !179
  store i64 %pos109, ptr %field110, align 8, !dbg !179
  %err_stmts111 = load i64, ptr %err_stmts, align 8, !dbg !179, !tbaa !14
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 1, !dbg !179
  store i64 %err_stmts111, ptr %field112, align 8, !dbg !179
  %etag = call i64 @Option.None(), !dbg !179
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 2, !dbg !179
  store i64 %etag, ptr %field113, align 8, !dbg !179
  %TYPE_VOID114 = load i64, ptr @TYPE_VOID, align 8, !dbg !179, !tbaa !14
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 3, !dbg !179
  store i64 %TYPE_VOID114, ptr %field115, align 8, !dbg !179
  %struct.i64116 = ptrtoint ptr %struct105 to i64, !dbg !179
  %shl117 = shl i64 %struct.i64116, 8, !dbg !179
  %enum118 = or i64 %shl117, 14, !dbg !179
  %err_body = alloca i64, align 8, !dbg !179
  store i64 %enum118, ptr %err_body, align 8, !dbg !179
    #dbg_declare(ptr %err_body, !144, !DIExpression(), !180)
  %arms = alloca i64, align 8, !dbg !181
  %call119 = call i64 @List.new(), !dbg !181
  store i64 %call119, ptr %arms, align 8, !dbg !181, !tbaa !14
    #dbg_declare(ptr %arms, !145, !DIExpression(), !182)
  %arms120 = load i64, ptr %arms, align 8, !dbg !181, !tbaa !14
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %field122 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !181
  store i64 %enum28, ptr %field122, align 8, !dbg !181
  %e123 = load i64, ptr %e, align 8, !dbg !181, !tbaa !14
  %s.ptr124 = inttoptr i64 %e123 to ptr, !dbg !181
  %field125 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr124, i32 0, i32 1, !dbg !181
  %pos126 = load i64, ptr %field125, align 8, !dbg !181
  %field127 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !181
  store i64 %pos126, ptr %field127, align 8, !dbg !181
  %field128 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !181
  store i64 %call33, ptr %field128, align 8, !dbg !181
  %struct.i64129 = ptrtoint ptr %struct121 to i64, !dbg !181
  %call130 = call i64 @List.push(i64 %arms120, i64 %struct.i64129), !dbg !181
  %arms131 = load i64, ptr %arms, align 8, !dbg !181, !tbaa !14
  %struct132 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %field133 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 0, !dbg !181
  store i64 %enum60, ptr %field133, align 8, !dbg !181
  %e134 = load i64, ptr %e, align 8, !dbg !181, !tbaa !14
  %s.ptr135 = inttoptr i64 %e134 to ptr, !dbg !181
  %field136 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr135, i32 0, i32 1, !dbg !181
  %pos137 = load i64, ptr %field136, align 8, !dbg !181
  %field138 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 1, !dbg !181
  store i64 %pos137, ptr %field138, align 8, !dbg !181
  %field139 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 2, !dbg !181
  store i64 %enum118, ptr %field139, align 8, !dbg !181
  %struct.i64140 = ptrtoint ptr %struct132 to i64, !dbg !181
  %call141 = call i64 @List.push(i64 %arms131, i64 %struct.i64140), !dbg !181
  %struct142 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %e143 = load i64, ptr %e, align 8, !dbg !183, !tbaa !14
  %s.ptr144 = inttoptr i64 %e143 to ptr, !dbg !183
  %field145 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr144, i32 0, i32 1, !dbg !183
  %pos146 = load i64, ptr %field145, align 8, !dbg !183
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 0, !dbg !183
  store i64 %pos146, ptr %field147, align 8, !dbg !183
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 1, !dbg !183
  store i64 %call, ptr %field148, align 8, !dbg !183
  %arms149 = load i64, ptr %arms, align 8, !dbg !183, !tbaa !14
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 2, !dbg !183
  store i64 %arms149, ptr %field150, align 8, !dbg !183
  %TYPE_VOID151 = load i64, ptr @TYPE_VOID, align 8, !dbg !183, !tbaa !14
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 3, !dbg !183
  store i64 %TYPE_VOID151, ptr %field152, align 8, !dbg !183
  %struct.i64153 = ptrtoint ptr %struct142 to i64, !dbg !183
  %shl154 = shl i64 %struct.i64153, 8, !dbg !183
  %enum155 = or i64 %shl154, 13, !dbg !183
  ret i64 %enum155, !dbg !183
}

define i64 @Lowerer.lower_fallback(i64 %0, i64 %1) !dbg !184 {
entry:
  %self = alloca i64, align 8, !dbg !183
  store i64 %0, ptr %self, align 8, !dbg !183
  %e = alloca i64, align 8, !dbg !183
  store i64 %1, ptr %e, align 8, !dbg !183
  %self1 = load i64, ptr %self, align 8, !dbg !188, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !188, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !188
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !188
  %x = load i64, ptr %field, align 8, !dbg !188
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %x), !dbg !188
  %inner = alloca i64, align 8, !dbg !188
  store i64 %call, ptr %inner, align 8, !dbg !188
    #dbg_declare(ptr %inner, !186, !DIExpression(), !189)
  %self3 = load i64, ptr %self, align 8, !dbg !190, !tbaa !14
  %e4 = load i64, ptr %e, align 8, !dbg !190, !tbaa !14
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !190
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !190
  %default = load i64, ptr %field6, align 8, !dbg !190
  %call7 = call i64 @Lowerer.lower_expr(i64 %self3, i64 %default), !dbg !190
  %default_expr = alloca i64, align 8, !dbg !190
  store i64 %call7, ptr %default_expr, align 8, !dbg !190
    #dbg_declare(ptr %default_expr, !187, !DIExpression(), !191)
  %e8 = load i64, ptr %e, align 8, !dbg !190, !tbaa !14
  %s.ptr9 = inttoptr i64 %e8 to ptr, !dbg !190
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !190
  %is_or = load i64, ptr %field10, align 8, !dbg !190
  %cond = trunc i64 %is_or to i1, !dbg !190
  br i1 %cond, label %then, label %else, !dbg !190

then:                                             ; preds = %entry
  %self11 = load i64, ptr %self, align 8, !dbg !192, !tbaa !14
  %e12 = load i64, ptr %e, align 8, !dbg !192, !tbaa !14
  %s.ptr13 = inttoptr i64 %e12 to ptr, !dbg !192
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !192
  %op_pos = load i64, ptr %field14, align 8, !dbg !192
  %call15 = call i64 @Lowerer.build_option_match(i64 %self11, i64 %call, i64 %call7, i64 %op_pos), !dbg !192
  ret i64 %call15, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %self16 = load i64, ptr %self, align 8, !dbg !193, !tbaa !14
  %e17 = load i64, ptr %e, align 8, !dbg !193, !tbaa !14
  %s.ptr18 = inttoptr i64 %e17 to ptr, !dbg !193
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !193
  %op_pos20 = load i64, ptr %field19, align 8, !dbg !193
  %call21 = call i64 @Lowerer.build_result_fallback_match(i64 %self16, i64 %call, i64 %call7, i64 %op_pos20), !dbg !193
  ret i64 %call21, !dbg !193
}

define i64 @Lowerer.lower_struct_lit(i64 %0, i64 %1) !dbg !194 {
entry:
  %self = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %self, align 8, !dbg !129
  %e = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %e, align 8, !dbg !129
  %fields = alloca i64, align 8, !dbg !201
  %call = call i64 @List.new(), !dbg !201
  store i64 %call, ptr %fields, align 8, !dbg !201, !tbaa !14
    #dbg_declare(ptr %fields, !196, !DIExpression(), !202)
  %e1 = load i64, ptr %e, align 8, !dbg !203, !tbaa !14
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !203
  %fields2 = load i64, ptr %field, align 8, !dbg !203
  %len = call i64 @List.len(i64 %fields2), !dbg !203
  %__iter_i = alloca i64, align 8, !dbg !203
  %fi = alloca i64, align 8, !dbg !203
  store i64 0, ptr %__iter_i, align 8, !dbg !203
  br label %iter.cond, !dbg !203

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !203
  %cmp = icmp slt i64 %i, %len, !dbg !203
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !203

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !203
  %elem = call i64 @List.__index(i64 %fields2, i64 %i.cur), !dbg !203
  store i64 %elem, ptr %fi, align 8, !dbg !203
  %fi3 = load i64, ptr %fi, align 8, !dbg !204, !tbaa !14
  %call4 = call i64 @FieldInit.__field_get_value(i64 %fi3), !dbg !204
  %fi_val = alloca i64, align 8, !dbg !204
  store i64 %call4, ptr %fi_val, align 8, !dbg !204
    #dbg_declare(ptr %fi_val, !197, !DIExpression(), !205)
  %self5 = load i64, ptr %self, align 8, !dbg !206, !tbaa !14
  %call6 = call i64 @Lowerer.lower_expr(i64 %self5, i64 %call4), !dbg !206
  %val = alloca i64, align 8, !dbg !206
  store i64 %call6, ptr %val, align 8, !dbg !206
    #dbg_declare(ptr %val, !198, !DIExpression(), !207)
  %fi7 = load i64, ptr %fi, align 8, !dbg !208, !tbaa !14
  %call8 = call i64 @FieldInit.__field_get_name(i64 %fi7), !dbg !208
  %fi_name = alloca i64, align 8, !dbg !208
  store i64 %call8, ptr %fi_name, align 8, !dbg !208
    #dbg_declare(ptr %fi_name, !199, !DIExpression(), !209)
  %fi9 = load i64, ptr %fi, align 8, !dbg !210, !tbaa !14
  %call10 = call i64 @FieldInit.__field_get_pos(i64 %fi9), !dbg !210
  %fi_pos = alloca i64, align 8, !dbg !210
  store i64 %call10, ptr %fi_pos, align 8, !dbg !210
    #dbg_declare(ptr %fi_pos, !200, !DIExpression(), !211)
  %fields11 = load i64, ptr %fields, align 8, !dbg !210, !tbaa !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !210
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !210
  store i64 %call8, ptr %field12, align 8, !dbg !210
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !210
  store i64 %call10, ptr %field13, align 8, !dbg !210
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !210
  store i64 %call6, ptr %field14, align 8, !dbg !210
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !210
  %call15 = call i64 @List.push(i64 %fields11, i64 %struct.i64), !dbg !210
  br label %iter.inc, !dbg !210

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !210
  %i.next = add i64 %i.inc, 1, !dbg !210
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !210
  br label %iter.cond, !dbg !210

iter.end:                                         ; preds = %iter.cond
  %e16 = load i64, ptr %e, align 8, !dbg !210, !tbaa !14
  %s.ptr17 = inttoptr i64 %e16 to ptr, !dbg !210
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !210
  %spread = load i64, ptr %field18, align 8, !dbg !210
  %match.res = alloca i64, align 8, !dbg !210
  store i64 0, ptr %match.res, align 8, !dbg !210
  %tag = and i64 %spread, 255, !dbg !210
  %tag.val = call i64 @Option.Some(), !dbg !210
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !210
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !210

match.end:                                        ; preds = %match.arm24, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !210
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !212
  %e28 = load i64, ptr %e, align 8, !dbg !212, !tbaa !14
  %s.ptr29 = inttoptr i64 %e28 to ptr, !dbg !212
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !212
  %type_name = load i64, ptr %field30, align 8, !dbg !212
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !212
  store i64 %type_name, ptr %field31, align 8, !dbg !212
  %e32 = load i64, ptr %e, align 8, !dbg !212, !tbaa !14
  %s.ptr33 = inttoptr i64 %e32 to ptr, !dbg !212
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !212
  %type_pos = load i64, ptr %field34, align 8, !dbg !212
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !212
  store i64 %type_pos, ptr %field35, align 8, !dbg !212
  %fields36 = load i64, ptr %fields, align 8, !dbg !212, !tbaa !14
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !212
  store i64 %fields36, ptr %field37, align 8, !dbg !212
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !212, !tbaa !14
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 3, !dbg !212
  store i64 %TYPE_VOID, ptr %field38, align 8, !dbg !212
  %struct.i6439 = ptrtoint ptr %struct27 to i64, !dbg !212
  %shl = shl i64 %struct.i6439, 8, !dbg !212
  %enum = or i64 %shl, 10, !dbg !212
  ret i64 %enum, !dbg !212

match.arm:                                        ; preds = %iter.end
  %payload = ashr i64 %spread, 8, !dbg !210
  %self19 = load i64, ptr %self, align 8, !dbg !210, !tbaa !14
  %e20 = load i64, ptr %e, align 8, !dbg !210, !tbaa !14
  %s.ptr21 = inttoptr i64 %e20 to ptr, !dbg !210
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !210
  %lb_pos = load i64, ptr %field22, align 8, !dbg !210
  %call23 = call i64 @Lowerer.error(i64 %self19, i64 %lb_pos, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !210
  store i64 %call23, ptr %match.res, align 8, !dbg !210
  br label %match.end, !dbg !210

match.next:                                       ; preds = %iter.end
  %tag.val25 = call i64 @Option.None(), !dbg !210
  %match.cmp26 = icmp eq i64 %tag, %tag.val25, !dbg !210
  br i1 %match.cmp26, label %match.arm24, label %match.end, !dbg !210

match.arm24:                                      ; preds = %match.next
  br label %match.end, !dbg !210
}

define i64 @Lowerer.lower_array_lit(i64 %0, i64 %1) !dbg !213 {
entry:
  %self = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %self, align 8, !dbg !212
  %e = alloca i64, align 8, !dbg !212
  store i64 %1, ptr %e, align 8, !dbg !212
  %elems = alloca i64, align 8, !dbg !217
  %call = call i64 @List.new(), !dbg !217
  store i64 %call, ptr %elems, align 8, !dbg !217, !tbaa !14
    #dbg_declare(ptr %elems, !215, !DIExpression(), !218)
  %e1 = load i64, ptr %e, align 8, !dbg !219, !tbaa !14
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !219
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !219
  %elems2 = load i64, ptr %field, align 8, !dbg !219
  %call3 = call i64 @List.len(i64 %elems2), !dbg !219
  %i = alloca i64, align 8, !dbg !219
  store i64 0, ptr %i, align 8, !dbg !219
  br label %for.cond, !dbg !219

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !219
  %cmp = icmp slt i64 %i4, %call3, !dbg !219
  br i1 %cmp, label %for.body, label %for.end, !dbg !219

for.body:                                         ; preds = %for.cond
  %e5 = load i64, ptr %e, align 8, !dbg !220, !tbaa !14
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !220
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !220
  %elems8 = load i64, ptr %field7, align 8, !dbg !220
  %i9 = load i64, ptr %i, align 8, !dbg !220, !tbaa !14
  %idx = call i64 @List.__index(i64 %elems8, i64 %i9), !dbg !220
  %el = alloca i64, align 8, !dbg !220
  store i64 %idx, ptr %el, align 8, !dbg !220
    #dbg_declare(ptr %el, !216, !DIExpression(), !221)
  %elems10 = load i64, ptr %elems, align 8, !dbg !220, !tbaa !14
  %self11 = load i64, ptr %self, align 8, !dbg !220, !tbaa !14
  %call12 = call i64 @Lowerer.lower_expr(i64 %self11, i64 %idx), !dbg !220
  %call13 = call i64 @List.push(i64 %elems10, i64 %call12), !dbg !220
  br label %for.inc, !dbg !220

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !220
  %i.next = add i64 %i.cur, 1, !dbg !220
  store i64 %i.next, ptr %i, align 8, !dbg !220
  br label %for.cond, !dbg !220

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %e14 = load i64, ptr %e, align 8, !dbg !222, !tbaa !14
  %s.ptr15 = inttoptr i64 %e14 to ptr, !dbg !222
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !222
  %lb_pos = load i64, ptr %field16, align 8, !dbg !222
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !222
  store i64 %lb_pos, ptr %field17, align 8, !dbg !222
  %elems18 = load i64, ptr %elems, align 8, !dbg !222, !tbaa !14
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !222
  store i64 %elems18, ptr %field19, align 8, !dbg !222
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !222, !tbaa !14
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !222
  store i64 %TYPE_VOID, ptr %field20, align 8, !dbg !222
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !222
  %shl = shl i64 %struct.i64, 8, !dbg !222
  %enum = or i64 %shl, 11, !dbg !222
  ret i64 %enum, !dbg !222
}

define i64 @Lowerer.lower_if(i64 %0, i64 %1) !dbg !223 {
entry:
  %self = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %self, align 8, !dbg !222
  %e = alloca i64, align 8, !dbg !222
  store i64 %1, ptr %e, align 8, !dbg !222
  %self1 = load i64, ptr %self, align 8, !dbg !229, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !229, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !229
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !229
  %cond = load i64, ptr %field, align 8, !dbg !229
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %cond), !dbg !229
  %cond3 = alloca i64, align 8, !dbg !229
  store i64 %call, ptr %cond3, align 8, !dbg !229
    #dbg_declare(ptr %cond3, !225, !DIExpression(), !230)
  %self4 = load i64, ptr %self, align 8, !dbg !231, !tbaa !14
  %e5 = load i64, ptr %e, align 8, !dbg !231, !tbaa !14
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !231
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !231
  %then_block = load i64, ptr %field7, align 8, !dbg !231
  %call8 = call i64 @Lowerer.lower_block(i64 %self4, i64 %then_block), !dbg !231
  %then_blk = alloca i64, align 8, !dbg !231
  store i64 %call8, ptr %then_blk, align 8, !dbg !231
    #dbg_declare(ptr %then_blk, !226, !DIExpression(), !232)
  %else_br = alloca i64, align 8, !dbg !233
  %etag = call i64 @Option.None(), !dbg !233
  store i64 %etag, ptr %else_br, align 8, !dbg !233, !tbaa !14
    #dbg_declare(ptr %else_br, !227, !DIExpression(), !234)
  %e9 = load i64, ptr %e, align 8, !dbg !233, !tbaa !14
  %s.ptr10 = inttoptr i64 %e9 to ptr, !dbg !233
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !233
  %else_branch = load i64, ptr %field11, align 8, !dbg !233
  %match.res = alloca i64, align 8, !dbg !233
  store i64 0, ptr %match.res, align 8, !dbg !233
  %tag = and i64 %else_branch, 255, !dbg !233
  %tag.val = call i64 @Option.Some(), !dbg !233
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !233
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !233

match.end:                                        ; preds = %match.arm15, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !235
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !236
  %e18 = load i64, ptr %e, align 8, !dbg !236, !tbaa !14
  %s.ptr19 = inttoptr i64 %e18 to ptr, !dbg !236
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !236
  %pos = load i64, ptr %field20, align 8, !dbg !236
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !236
  store i64 %pos, ptr %field21, align 8, !dbg !236
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !236
  store i64 %call, ptr %field22, align 8, !dbg !236
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !236
  store i64 %call8, ptr %field23, align 8, !dbg !236
  %else_br24 = load i64, ptr %else_br, align 8, !dbg !236, !tbaa !14
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !236
  store i64 %else_br24, ptr %field25, align 8, !dbg !236
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !236, !tbaa !14
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !236
  store i64 %TYPE_VOID, ptr %field26, align 8, !dbg !236
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !236
  %shl27 = shl i64 %struct.i64, 8, !dbg !236
  %enum28 = or i64 %shl27, 12, !dbg !236
  ret i64 %enum28, !dbg !236

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %else_branch, 8, !dbg !233
  %self12 = load i64, ptr %self, align 8, !dbg !237, !tbaa !14
  %call13 = call i64 @Lowerer.lower_expr(i64 %self12, i64 %payload), !dbg !237
  %lowered = alloca i64, align 8, !dbg !237
  store i64 %call13, ptr %lowered, align 8, !dbg !237
    #dbg_declare(ptr %lowered, !228, !DIExpression(), !238)
  %tag14 = call i64 @Option.Some(), !dbg !235
  %shl = shl i64 %call13, 8, !dbg !235
  %enum = or i64 %shl, %tag14, !dbg !235
  store i64 %enum, ptr %else_br, align 8, !dbg !235, !tbaa !14
  store i64 %enum, ptr %match.res, align 8, !dbg !235
  br label %match.end, !dbg !235

match.next:                                       ; preds = %entry
  %tag.val16 = call i64 @Option.None(), !dbg !235
  %match.cmp17 = icmp eq i64 %tag, %tag.val16, !dbg !235
  br i1 %match.cmp17, label %match.arm15, label %match.end, !dbg !235

match.arm15:                                      ; preds = %match.next
  br label %match.end, !dbg !235
}

define i64 @Lowerer.lower_match(i64 %0, i64 %1) !dbg !239 {
entry:
  %self = alloca i64, align 8, !dbg !236
  store i64 %0, ptr %self, align 8, !dbg !236
  %e = alloca i64, align 8, !dbg !236
  store i64 %1, ptr %e, align 8, !dbg !236
  %self1 = load i64, ptr %self, align 8, !dbg !249, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !249, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !249
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !249
  %subject = load i64, ptr %field, align 8, !dbg !249
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %subject), !dbg !249
  %subject3 = alloca i64, align 8, !dbg !249
  store i64 %call, ptr %subject3, align 8, !dbg !249
    #dbg_declare(ptr %subject3, !241, !DIExpression(), !250)
  %arms = alloca i64, align 8, !dbg !251
  %call4 = call i64 @List.new(), !dbg !251
  store i64 %call4, ptr %arms, align 8, !dbg !251, !tbaa !14
    #dbg_declare(ptr %arms, !242, !DIExpression(), !252)
  %e5 = load i64, ptr %e, align 8, !dbg !253, !tbaa !14
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !253
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !253
  %arms8 = load i64, ptr %field7, align 8, !dbg !253
  %len = call i64 @List.len(i64 %arms8), !dbg !253
  %__iter_i = alloca i64, align 8, !dbg !253
  %arm = alloca i64, align 8, !dbg !253
  store i64 0, ptr %__iter_i, align 8, !dbg !253
  br label %iter.cond, !dbg !253

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !253
  %cmp = icmp slt i64 %i, %len, !dbg !253
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !253

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !253
  %elem = call i64 @List.__index(i64 %arms8, i64 %i.cur), !dbg !253
  store i64 %elem, ptr %arm, align 8, !dbg !253
  %self9 = load i64, ptr %self, align 8, !dbg !254, !tbaa !14
  %call10 = call i64 @Lowerer.save_scope(i64 %self9), !dbg !254
  %arm_depth = alloca i64, align 8, !dbg !254
  store i64 %call10, ptr %arm_depth, align 8, !dbg !254
    #dbg_declare(ptr %arm_depth, !243, !DIExpression(), !255)
  %arm11 = load i64, ptr %arm, align 8, !dbg !256, !tbaa !14
  %call12 = call i64 @MatchArm.__field_get_pattern(i64 %arm11), !dbg !256
  %arm_pat = alloca i64, align 8, !dbg !256
  store i64 %call12, ptr %arm_pat, align 8, !dbg !256
    #dbg_declare(ptr %arm_pat, !244, !DIExpression(), !257)
  %self13 = load i64, ptr %self, align 8, !dbg !258, !tbaa !14
  %call14 = call i64 @Lowerer.lower_pattern(i64 %self13, i64 %call12), !dbg !258
  %pat = alloca i64, align 8, !dbg !258
  store i64 %call14, ptr %pat, align 8, !dbg !258
    #dbg_declare(ptr %pat, !245, !DIExpression(), !259)
  %arm15 = load i64, ptr %arm, align 8, !dbg !260, !tbaa !14
  %call16 = call i64 @MatchArm.__field_get_body(i64 %arm15), !dbg !260
  %arm_body = alloca i64, align 8, !dbg !260
  store i64 %call16, ptr %arm_body, align 8, !dbg !260
    #dbg_declare(ptr %arm_body, !246, !DIExpression(), !261)
  %self17 = load i64, ptr %self, align 8, !dbg !262, !tbaa !14
  %call18 = call i64 @Lowerer.lower_expr(i64 %self17, i64 %call16), !dbg !262
  %body = alloca i64, align 8, !dbg !262
  store i64 %call18, ptr %body, align 8, !dbg !262
    #dbg_declare(ptr %body, !247, !DIExpression(), !263)
  %arm19 = load i64, ptr %arm, align 8, !dbg !264, !tbaa !14
  %call20 = call i64 @MatchArm.__field_get_arrow_pos(i64 %arm19), !dbg !264
  %arm_pos = alloca i64, align 8, !dbg !264
  store i64 %call20, ptr %arm_pos, align 8, !dbg !264
    #dbg_declare(ptr %arm_pos, !248, !DIExpression(), !265)
  %arms21 = load i64, ptr %arms, align 8, !dbg !264, !tbaa !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !264
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !264
  store i64 %call14, ptr %field22, align 8, !dbg !264
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !264
  store i64 %call20, ptr %field23, align 8, !dbg !264
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !264
  store i64 %call18, ptr %field24, align 8, !dbg !264
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !264
  %call25 = call i64 @List.push(i64 %arms21, i64 %struct.i64), !dbg !264
  %self26 = load i64, ptr %self, align 8, !dbg !264, !tbaa !14
  %call27 = call i64 @Lowerer.restore_scope(i64 %self26, i64 %call10), !dbg !264
  br label %iter.inc, !dbg !264

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !264
  %i.next = add i64 %i.inc, 1, !dbg !264
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !264
  br label %iter.cond, !dbg !264

iter.end:                                         ; preds = %iter.cond
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !266
  %e29 = load i64, ptr %e, align 8, !dbg !266, !tbaa !14
  %s.ptr30 = inttoptr i64 %e29 to ptr, !dbg !266
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !266
  %pos = load i64, ptr %field31, align 8, !dbg !266
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !266
  store i64 %pos, ptr %field32, align 8, !dbg !266
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !266
  store i64 %call, ptr %field33, align 8, !dbg !266
  %arms34 = load i64, ptr %arms, align 8, !dbg !266, !tbaa !14
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !266
  store i64 %arms34, ptr %field35, align 8, !dbg !266
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !266, !tbaa !14
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 3, !dbg !266
  store i64 %TYPE_VOID, ptr %field36, align 8, !dbg !266
  %struct.i6437 = ptrtoint ptr %struct28 to i64, !dbg !266
  %shl = shl i64 %struct.i6437, 8, !dbg !266
  %enum = or i64 %shl, 13, !dbg !266
  ret i64 %enum, !dbg !266
}

declare i64 @Lowerer.lower_block(i64, i64)

declare i64 @UnsafeExpr.__field_get_body(i64)

define i64 @Lowerer.lower_range(i64 %0, i64 %1) !dbg !267 {
entry:
  %self = alloca i64, align 8, !dbg !271
  store i64 %0, ptr %self, align 8, !dbg !271
  %e = alloca i64, align 8, !dbg !271
  store i64 %1, ptr %e, align 8, !dbg !271
  %self1 = load i64, ptr %self, align 8, !dbg !280, !tbaa !14
  %e2 = load i64, ptr %e, align 8, !dbg !280, !tbaa !14
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !280
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !280
  %start = load i64, ptr %field, align 8, !dbg !280
  %call = call i64 @Lowerer.lower_expr(i64 %self1, i64 %start), !dbg !280
  %start3 = alloca i64, align 8, !dbg !280
  store i64 %call, ptr %start3, align 8, !dbg !280
    #dbg_declare(ptr %start3, !269, !DIExpression(), !281)
  %self4 = load i64, ptr %self, align 8, !dbg !282, !tbaa !14
  %e5 = load i64, ptr %e, align 8, !dbg !282, !tbaa !14
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !282
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !282
  %end = load i64, ptr %field7, align 8, !dbg !282
  %call8 = call i64 @Lowerer.lower_expr(i64 %self4, i64 %end), !dbg !282
  %end9 = alloca i64, align 8, !dbg !282
  store i64 %call8, ptr %end9, align 8, !dbg !282
    #dbg_declare(ptr %end9, !270, !DIExpression(), !283)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !284
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !284
  store i64 %call, ptr %field10, align 8, !dbg !284
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !284
  store i64 95, ptr %field11, align 8, !dbg !284
  %e12 = load i64, ptr %e, align 8, !dbg !284, !tbaa !14
  %s.ptr13 = inttoptr i64 %e12 to ptr, !dbg !284
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !284
  %pos = load i64, ptr %field14, align 8, !dbg !284
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !284
  store i64 %pos, ptr %field15, align 8, !dbg !284
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !284
  store i64 %call8, ptr %field16, align 8, !dbg !284
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !284, !tbaa !14
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !284
  store i64 %TYPE_VOID, ptr %field17, align 8, !dbg !284
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !284
  %shl = shl i64 %struct.i64, 8, !dbg !284
  %enum = or i64 %shl, 5, !dbg !284
  ret i64 %enum, !dbg !284
}

define i64 @Lowerer.lower_closure(i64 %0, i64 %1) !dbg !147 {
entry:
  %self = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %self, align 8, !dbg !266
  %e = alloca i64, align 8, !dbg !266
  store i64 %1, ptr %e, align 8, !dbg !266
  %self1 = load i64, ptr %self, align 8, !dbg !285, !tbaa !14
  %call = call i64 @Lowerer.save_scope(i64 %self1), !dbg !285
  %scope_depth = alloca i64, align 8, !dbg !285
  store i64 %call, ptr %scope_depth, align 8, !dbg !285
    #dbg_declare(ptr %scope_depth, !149, !DIExpression(), !286)
  %params = alloca i64, align 8, !dbg !287
  %call2 = call i64 @List.new(), !dbg !287
  store i64 %call2, ptr %params, align 8, !dbg !287, !tbaa !14
    #dbg_declare(ptr %params, !150, !DIExpression(), !288)
  %e3 = load i64, ptr %e, align 8, !dbg !289, !tbaa !14
  %s.ptr = inttoptr i64 %e3 to ptr, !dbg !289
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !289
  %params4 = load i64, ptr %field, align 8, !dbg !289
  %len = call i64 @List.len(i64 %params4), !dbg !289
  %__iter_i = alloca i64, align 8, !dbg !289
  %p = alloca i64, align 8, !dbg !289
  store i64 0, ptr %__iter_i, align 8, !dbg !289
  br label %iter.cond, !dbg !289

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !289
  %cmp = icmp slt i64 %i, %len, !dbg !289
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !289

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !289
  %elem = call i64 @List.__index(i64 %params4, i64 %i.cur), !dbg !289
  store i64 %elem, ptr %p, align 8, !dbg !289
  %self5 = load i64, ptr %self, align 8, !dbg !290, !tbaa !14
  %call6 = call i64 @Lowerer.next_binding_id(i64 %self5), !dbg !290
  %pid = alloca i64, align 8, !dbg !290
  store i64 %call6, ptr %pid, align 8, !dbg !290
    #dbg_declare(ptr %pid, !151, !DIExpression(), !291)
  %p7 = load i64, ptr %p, align 8, !dbg !292, !tbaa !14
  %call8 = call i64 @ClosureParam.__field_get_name(i64 %p7), !dbg !292
  %pname = alloca i64, align 8, !dbg !292
  store i64 %call8, ptr %pname, align 8, !dbg !292
    #dbg_declare(ptr %pname, !152, !DIExpression(), !293)
  %p9 = load i64, ptr %p, align 8, !dbg !294, !tbaa !14
  %call10 = call i64 @ClosureParam.__field_get_pos(i64 %p9), !dbg !294
  %ppos = alloca i64, align 8, !dbg !294
  store i64 %call10, ptr %ppos, align 8, !dbg !294
    #dbg_declare(ptr %ppos, !153, !DIExpression(), !295)
  %self11 = load i64, ptr %self, align 8, !dbg !294, !tbaa !14
  %call12 = call i64 @Lowerer.register_binding(i64 %self11, i64 %call8, i64 %call6), !dbg !294
  %params13 = load i64, ptr %params, align 8, !dbg !294, !tbaa !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !294
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !294
  store i64 %call8, ptr %field14, align 8, !dbg !294
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !294
  store i64 %call6, ptr %field15, align 8, !dbg !294
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !294
  store i64 %call10, ptr %field16, align 8, !dbg !294
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !294, !tbaa !14
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !294
  store i64 %TYPE_VOID, ptr %field17, align 8, !dbg !294
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !294
  %call18 = call i64 @List.push(i64 %params13, i64 %struct.i64), !dbg !294
  br label %iter.inc, !dbg !294

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !294
  %i.next = add i64 %i.inc, 1, !dbg !294
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !294
  br label %iter.cond, !dbg !294

iter.end:                                         ; preds = %iter.cond
  %self19 = load i64, ptr %self, align 8, !dbg !296, !tbaa !14
  %e20 = load i64, ptr %e, align 8, !dbg !296, !tbaa !14
  %s.ptr21 = inttoptr i64 %e20 to ptr, !dbg !296
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !296
  %body = load i64, ptr %field22, align 8, !dbg !296
  %call23 = call i64 @Lowerer.lower_expr(i64 %self19, i64 %body), !dbg !296
  %body24 = alloca i64, align 8, !dbg !296
  store i64 %call23, ptr %body24, align 8, !dbg !296
    #dbg_declare(ptr %body24, !154, !DIExpression(), !297)
  %self25 = load i64, ptr %self, align 8, !dbg !296, !tbaa !14
  %call26 = call i64 @Lowerer.restore_scope(i64 %self25, i64 %call), !dbg !296
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %e28 = load i64, ptr %e, align 8, !dbg !146, !tbaa !14
  %s.ptr29 = inttoptr i64 %e28 to ptr, !dbg !146
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !146
  %pos = load i64, ptr %field30, align 8, !dbg !146
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !146
  store i64 %pos, ptr %field31, align 8, !dbg !146
  %params32 = load i64, ptr %params, align 8, !dbg !146, !tbaa !14
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !146
  store i64 %params32, ptr %field33, align 8, !dbg !146
  %TYPE_VOID34 = load i64, ptr @TYPE_VOID, align 8, !dbg !146, !tbaa !14
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !146
  store i64 %TYPE_VOID34, ptr %field35, align 8, !dbg !146
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 3, !dbg !146
  store i64 %call23, ptr %field36, align 8, !dbg !146
  %call37 = call i64 @List.new(), !dbg !146
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 4, !dbg !146
  store i64 %call37, ptr %field38, align 8, !dbg !146
  %TYPE_VOID39 = load i64, ptr @TYPE_VOID, align 8, !dbg !146, !tbaa !14
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 5, !dbg !146
  store i64 %TYPE_VOID39, ptr %field40, align 8, !dbg !146
  %struct.i6441 = ptrtoint ptr %struct27 to i64, !dbg !146
  %shl = shl i64 %struct.i6441, 8, !dbg !146
  %enum = or i64 %shl, 15, !dbg !146
  ret i64 %enum, !dbg !146
}

declare i64 @Lowerer.error(i64, i64, i64)

declare i64 @hir_int_lit(i64, i64, i64)

declare i64 @SpreadExpr.__field_get_pos(i64)

declare i64 @AwaitExpr.__field_get_inner(i64)

declare i64 @CastExpr.__field_get_pos(i64)

declare i64 @Lowerer.resolve_name(i64, i64)

declare i64 @Lowerer.next_binding_id(i64)

declare noalias ptr @malloc(i32)

declare i64 @parse_int_literal(i64)

declare i64 @parse_float_literal(i64)

declare i64 @hir_float_lit(i64, i64, i64)

declare i64 @hir_bool_lit(i64, i64)

declare i64 @hir_expr_type(i64)

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @FieldInit.__field_get_name(i64)

declare i64 @FieldInit.__field_get_pos(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @Lowerer.save_scope(i64)

declare i64 @MatchArm.__field_get_pattern(i64)

define i64 @Lowerer.lower_pattern(i64 %0, i64 %1) !dbg !298 {
entry:
  %self = alloca i64, align 8, !dbg !284
  store i64 %0, ptr %self, align 8, !dbg !284
  %e = alloca i64, align 8, !dbg !284
  store i64 %1, ptr %e, align 8, !dbg !284
  %e1 = load i64, ptr %e, align 8, !dbg !284, !tbaa !14
  %match.res = alloca i64, align 8, !dbg !284
  store i64 0, ptr %match.res, align 8, !dbg !284
  %tag = and i64 %e1, 255, !dbg !284
  %match.cmp = icmp eq i64 %tag, 0, !dbg !284
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !284

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !312
  ret i64 %match.val, !dbg !312

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !284
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !284
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !284
  %name = load i64, ptr %field, align 8, !dbg !284
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !284
  %cond = trunc i64 %streq to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

match.next:                                       ; preds = %entry
  %match.cmp25 = icmp eq i64 %tag, 1, !dbg !313
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !313

then:                                             ; preds = %match.arm
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !314
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !314
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !314
  %pos = load i64, ptr %field3, align 8, !dbg !314
  %field4 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !314
  store i64 %pos, ptr %field4, align 8, !dbg !314
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !314
  %shl = shl i64 %struct.i64, 8, !dbg !314
  %enum = or i64 %shl, 3, !dbg !314
  ret i64 %enum, !dbg !314

else:                                             ; preds = %match.arm
  br label %merge, !dbg !314

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !315, !tbaa !14
  %call = call i64 @Lowerer.next_binding_id(i64 %self5), !dbg !315
  %id = alloca i64, align 8, !dbg !315
  store i64 %call, ptr %id, align 8, !dbg !315
    #dbg_declare(ptr %id, !300, !DIExpression(), !316)
  %self6 = load i64, ptr %self, align 8, !dbg !315, !tbaa !14
  %s.ptr7 = inttoptr i64 %payload to ptr, !dbg !315
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !315
  %name9 = load i64, ptr %field8, align 8, !dbg !315
  %call10 = call i64 @Lowerer.register_binding(i64 %self6, i64 %name9, i64 %call), !dbg !315
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !313
  %s.ptr12 = inttoptr i64 %payload to ptr, !dbg !313
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !313
  %name14 = load i64, ptr %field13, align 8, !dbg !313
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !313
  store i64 %name14, ptr %field15, align 8, !dbg !313
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !313
  store i64 %call, ptr %field16, align 8, !dbg !313
  %s.ptr17 = inttoptr i64 %payload to ptr, !dbg !313
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !313
  %pos19 = load i64, ptr %field18, align 8, !dbg !313
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct11, i32 0, i32 2, !dbg !313
  store i64 %pos19, ptr %field20, align 8, !dbg !313
  %struct.i6421 = ptrtoint ptr %struct11 to i64, !dbg !313
  %shl22 = shl i64 %struct.i6421, 8, !dbg !313
  %enum23 = or i64 %shl22, 0, !dbg !313
  ret i64 %enum23, !dbg !313

match.arm24:                                      ; preds = %match.next
  %payload27 = ashr i64 %e1, 8, !dbg !313
  %s.ptr28 = inttoptr i64 %payload27 to ptr, !dbg !317
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !317
  %value = load i64, ptr %field29, align 8, !dbg !317
  %call30 = call i64 @parse_int_literal(i64 %value), !dbg !317
  %val = alloca i64, align 8, !dbg !317
  store i64 %call30, ptr %val, align 8, !dbg !317
    #dbg_declare(ptr %val, !301, !DIExpression(), !318)
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !319, !tbaa !14
  %s.ptr31 = inttoptr i64 %payload27 to ptr, !dbg !319
  %field32 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !319
  %pos33 = load i64, ptr %field32, align 8, !dbg !319
  %call34 = call i64 @hir_int_lit(i64 %call30, i64 %TYPE_I64, i64 %pos33), !dbg !319
  %lit = alloca i64, align 8, !dbg !319
  store i64 %call34, ptr %lit, align 8, !dbg !319
    #dbg_declare(ptr %lit, !302, !DIExpression(), !320)
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !321
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !321
  store i64 %call34, ptr %field36, align 8, !dbg !321
  %s.ptr37 = inttoptr i64 %payload27 to ptr, !dbg !321
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !321
  %pos39 = load i64, ptr %field38, align 8, !dbg !321
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !321
  store i64 %pos39, ptr %field40, align 8, !dbg !321
  %struct.i6441 = ptrtoint ptr %struct35 to i64, !dbg !321
  %shl42 = shl i64 %struct.i6441, 8, !dbg !321
  %enum43 = or i64 %shl42, 2, !dbg !321
  ret i64 %enum43, !dbg !321

match.next26:                                     ; preds = %match.next
  %match.cmp45 = icmp eq i64 %tag, 2, !dbg !321
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !321

match.arm44:                                      ; preds = %match.next26
  %payload47 = ashr i64 %e1, 8, !dbg !321
  %s.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !322
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !322
  %value50 = load i64, ptr %field49, align 8, !dbg !322
  %call51 = call i64 @parse_float_literal(i64 %value50), !dbg !322
  %val52 = alloca i64, align 8, !dbg !322
  store i64 %call51, ptr %val52, align 8, !dbg !322
    #dbg_declare(ptr %val52, !303, !DIExpression(), !323)
  %TYPE_F64 = load i64, ptr @TYPE_F64, align 8, !dbg !324, !tbaa !14
  %s.ptr53 = inttoptr i64 %payload47 to ptr, !dbg !324
  %field54 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !324
  %pos55 = load i64, ptr %field54, align 8, !dbg !324
  %call56 = call i64 @hir_float_lit(i64 %call51, i64 %TYPE_F64, i64 %pos55), !dbg !324
  %lit57 = alloca i64, align 8, !dbg !324
  store i64 %call56, ptr %lit57, align 8, !dbg !324
    #dbg_declare(ptr %lit57, !304, !DIExpression(), !325)
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !326
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !326
  store i64 %call56, ptr %field59, align 8, !dbg !326
  %s.ptr60 = inttoptr i64 %payload47 to ptr, !dbg !326
  %field61 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !326
  %pos62 = load i64, ptr %field61, align 8, !dbg !326
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !326
  store i64 %pos62, ptr %field63, align 8, !dbg !326
  %struct.i6464 = ptrtoint ptr %struct58 to i64, !dbg !326
  %shl65 = shl i64 %struct.i6464, 8, !dbg !326
  %enum66 = or i64 %shl65, 2, !dbg !326
  ret i64 %enum66, !dbg !326

match.next46:                                     ; preds = %match.next26
  %match.cmp68 = icmp eq i64 %tag, 3, !dbg !326
  br i1 %match.cmp68, label %match.arm67, label %match.next69, !dbg !326

match.arm67:                                      ; preds = %match.next46
  %payload70 = ashr i64 %e1, 8, !dbg !326
  %s.ptr71 = inttoptr i64 %payload70 to ptr, !dbg !327
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 0, !dbg !327
  %value73 = load i64, ptr %field72, align 8, !dbg !327
  %s.ptr74 = inttoptr i64 %payload70 to ptr, !dbg !327
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !327
  %pos76 = load i64, ptr %field75, align 8, !dbg !327
  %call77 = call i64 @hir_string_lit(i64 %value73, i64 %pos76), !dbg !327
  %lit78 = alloca i64, align 8, !dbg !327
  store i64 %call77, ptr %lit78, align 8, !dbg !327
    #dbg_declare(ptr %lit78, !305, !DIExpression(), !328)
  %struct79 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !329
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %struct79, i32 0, i32 0, !dbg !329
  store i64 %call77, ptr %field80, align 8, !dbg !329
  %s.ptr81 = inttoptr i64 %payload70 to ptr, !dbg !329
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 1, !dbg !329
  %pos83 = load i64, ptr %field82, align 8, !dbg !329
  %field84 = getelementptr inbounds nuw { i64, i64 }, ptr %struct79, i32 0, i32 1, !dbg !329
  store i64 %pos83, ptr %field84, align 8, !dbg !329
  %struct.i6485 = ptrtoint ptr %struct79 to i64, !dbg !329
  %shl86 = shl i64 %struct.i6485, 8, !dbg !329
  %enum87 = or i64 %shl86, 2, !dbg !329
  ret i64 %enum87, !dbg !329

match.next69:                                     ; preds = %match.next46
  %match.cmp89 = icmp eq i64 %tag, 4, !dbg !329
  br i1 %match.cmp89, label %match.arm88, label %match.next90, !dbg !329

match.arm88:                                      ; preds = %match.next69
  %payload91 = ashr i64 %e1, 8, !dbg !329
  %s.ptr92 = inttoptr i64 %payload91 to ptr, !dbg !330
  %field93 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr92, i32 0, i32 0, !dbg !330
  %value94 = load i64, ptr %field93, align 8, !dbg !330
  %s.ptr95 = inttoptr i64 %payload91 to ptr, !dbg !330
  %field96 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr95, i32 0, i32 1, !dbg !330
  %pos97 = load i64, ptr %field96, align 8, !dbg !330
  %call98 = call i64 @hir_bool_lit(i64 %value94, i64 %pos97), !dbg !330
  %lit99 = alloca i64, align 8, !dbg !330
  store i64 %call98, ptr %lit99, align 8, !dbg !330
    #dbg_declare(ptr %lit99, !306, !DIExpression(), !331)
  %struct100 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !332
  %field101 = getelementptr inbounds nuw { i64, i64 }, ptr %struct100, i32 0, i32 0, !dbg !332
  store i64 %call98, ptr %field101, align 8, !dbg !332
  %s.ptr102 = inttoptr i64 %payload91 to ptr, !dbg !332
  %field103 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr102, i32 0, i32 1, !dbg !332
  %pos104 = load i64, ptr %field103, align 8, !dbg !332
  %field105 = getelementptr inbounds nuw { i64, i64 }, ptr %struct100, i32 0, i32 1, !dbg !332
  store i64 %pos104, ptr %field105, align 8, !dbg !332
  %struct.i64106 = ptrtoint ptr %struct100 to i64, !dbg !332
  %shl107 = shl i64 %struct.i64106, 8, !dbg !332
  %enum108 = or i64 %shl107, 2, !dbg !332
  ret i64 %enum108, !dbg !332

match.next90:                                     ; preds = %match.next69
  %match.cmp110 = icmp eq i64 %tag, 7, !dbg !332
  br i1 %match.cmp110, label %match.arm109, label %match.next111, !dbg !332

match.arm109:                                     ; preds = %match.next90
  %payload112 = ashr i64 %e1, 8, !dbg !332
  %self113 = load i64, ptr %self, align 8, !dbg !333, !tbaa !14
  %call114 = call i64 @Lowerer.lower_variant_pattern(i64 %self113, i64 %payload112), !dbg !333
  ret i64 %call114, !dbg !333

match.next111:                                    ; preds = %match.next90
  %match.cmp116 = icmp eq i64 %tag, 8, !dbg !333
  br i1 %match.cmp116, label %match.arm115, label %match.next117, !dbg !333

match.arm115:                                     ; preds = %match.next111
  %payload118 = ashr i64 %e1, 8, !dbg !333
  %self119 = load i64, ptr %self, align 8, !dbg !334, !tbaa !14
  %call120 = call i64 @Lowerer.lower_field_pattern(i64 %self119, i64 %payload118), !dbg !334
  ret i64 %call120, !dbg !334

match.next117:                                    ; preds = %match.next111
  %match.cmp122 = icmp eq i64 %tag, 19, !dbg !334
  br i1 %match.cmp122, label %match.arm121, label %match.next123, !dbg !334

match.arm121:                                     ; preds = %match.next117
  %payload124 = ashr i64 %e1, 8, !dbg !334
  %self125 = load i64, ptr %self, align 8, !dbg !335, !tbaa !14
  %s.ptr126 = inttoptr i64 %payload124 to ptr, !dbg !335
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 0, !dbg !335
  %start = load i64, ptr %field127, align 8, !dbg !335
  %call128 = call i64 @Lowerer.lower_expr(i64 %self125, i64 %start), !dbg !335
  %start129 = alloca i64, align 8, !dbg !335
  store i64 %call128, ptr %start129, align 8, !dbg !335
    #dbg_declare(ptr %start129, !307, !DIExpression(), !336)
  %self130 = load i64, ptr %self, align 8, !dbg !337, !tbaa !14
  %s.ptr131 = inttoptr i64 %payload124 to ptr, !dbg !337
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 3, !dbg !337
  %end = load i64, ptr %field132, align 8, !dbg !337
  %call133 = call i64 @Lowerer.lower_expr(i64 %self130, i64 %end), !dbg !337
  %end134 = alloca i64, align 8, !dbg !337
  store i64 %call133, ptr %end134, align 8, !dbg !337
    #dbg_declare(ptr %end134, !308, !DIExpression(), !338)
  %struct135 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !339
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 0, !dbg !339
  store i64 %call128, ptr %field136, align 8, !dbg !339
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 1, !dbg !339
  store i64 95, ptr %field137, align 8, !dbg !339
  %s.ptr138 = inttoptr i64 %payload124 to ptr, !dbg !339
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 1, !dbg !339
  %pos140 = load i64, ptr %field139, align 8, !dbg !339
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 2, !dbg !339
  store i64 %pos140, ptr %field141, align 8, !dbg !339
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 3, !dbg !339
  store i64 %call133, ptr %field142, align 8, !dbg !339
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !339, !tbaa !14
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct135, i32 0, i32 4, !dbg !339
  store i64 %TYPE_VOID, ptr %field143, align 8, !dbg !339
  %struct.i64144 = ptrtoint ptr %struct135 to i64, !dbg !339
  %shl145 = shl i64 %struct.i64144, 8, !dbg !339
  %enum146 = or i64 %shl145, 5, !dbg !339
  %range_expr = alloca i64, align 8, !dbg !339
  store i64 %enum146, ptr %range_expr, align 8, !dbg !339
    #dbg_declare(ptr %range_expr, !309, !DIExpression(), !340)
  %struct147 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !341
  %field148 = getelementptr inbounds nuw { i64, i64 }, ptr %struct147, i32 0, i32 0, !dbg !341
  store i64 %enum146, ptr %field148, align 8, !dbg !341
  %s.ptr149 = inttoptr i64 %payload124 to ptr, !dbg !341
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 1, !dbg !341
  %pos151 = load i64, ptr %field150, align 8, !dbg !341
  %field152 = getelementptr inbounds nuw { i64, i64 }, ptr %struct147, i32 0, i32 1, !dbg !341
  store i64 %pos151, ptr %field152, align 8, !dbg !341
  %struct.i64153 = ptrtoint ptr %struct147 to i64, !dbg !341
  %shl154 = shl i64 %struct.i64153, 8, !dbg !341
  %enum155 = or i64 %shl154, 2, !dbg !341
  ret i64 %enum155, !dbg !341

match.next123:                                    ; preds = %match.next117
  br label %match.arm156, !dbg !341

match.arm156:                                     ; preds = %match.next123
  %self157 = load i64, ptr %self, align 8, !dbg !342, !tbaa !14
  %e158 = load i64, ptr %e, align 8, !dbg !342, !tbaa !14
  %call159 = call i64 @Lowerer.lower_expr(i64 %self157, i64 %e158), !dbg !342
  %expr = alloca i64, align 8, !dbg !342
  store i64 %call159, ptr %expr, align 8, !dbg !342
    #dbg_declare(ptr %expr, !310, !DIExpression(), !343)
  %e160 = load i64, ptr %e, align 8, !dbg !344, !tbaa !14
  %call161 = call i64 @pattern_pos(i64 %e160), !dbg !344
  %pos162 = alloca i64, align 8, !dbg !344
  store i64 %call161, ptr %pos162, align 8, !dbg !344
    #dbg_declare(ptr %pos162, !311, !DIExpression(), !345)
  %struct163 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !312
  %field164 = getelementptr inbounds nuw { i64, i64 }, ptr %struct163, i32 0, i32 0, !dbg !312
  store i64 %call159, ptr %field164, align 8, !dbg !312
  %field165 = getelementptr inbounds nuw { i64, i64 }, ptr %struct163, i32 0, i32 1, !dbg !312
  store i64 %call161, ptr %field165, align 8, !dbg !312
  %struct.i64166 = ptrtoint ptr %struct163 to i64, !dbg !312
  %shl167 = shl i64 %struct.i64166, 8, !dbg !312
  %enum168 = or i64 %shl167, 2, !dbg !312
  ret i64 %enum168, !dbg !312
}

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @MatchArm.__field_get_arrow_pos(i64)

declare i64 @Lowerer.restore_scope(i64, i64)

declare i64 @ClosureParam.__field_get_name(i64)

declare i64 @ClosureParam.__field_get_pos(i64)

declare i64 @Lowerer.register_binding(i64, i64, i64)

declare i64 @hir_ident(i64, i64, i64, i64)

define i64 @Lowerer.build_option_match(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !346 {
entry:
  %self = alloca i64, align 8, !dbg !193
  store i64 %0, ptr %self, align 8, !dbg !193
  %inner = alloca i64, align 8, !dbg !193
  store i64 %1, ptr %inner, align 8, !dbg !193
  %default_expr = alloca i64, align 8, !dbg !193
  store i64 %2, ptr %default_expr, align 8, !dbg !193
  %pos = alloca i64, align 8, !dbg !193
  store i64 %3, ptr %pos, align 8, !dbg !193
  %self1 = load i64, ptr %self, align 8, !dbg !354, !tbaa !14
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !354
  %val_id = alloca i64, align 8, !dbg !354
  store i64 %call, ptr %val_id, align 8, !dbg !354
    #dbg_declare(ptr %val_id, !348, !DIExpression(), !355)
  %some_inner = alloca i64, align 8, !dbg !356
  %call2 = call i64 @List.new(), !dbg !356
  store i64 %call2, ptr %some_inner, align 8, !dbg !356, !tbaa !14
    #dbg_declare(ptr %some_inner, !349, !DIExpression(), !357)
  %some_inner3 = load i64, ptr %some_inner, align 8, !dbg !356, !tbaa !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !356
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !356
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !356
  store i64 %call, ptr %field4, align 8, !dbg !356
  %pos5 = load i64, ptr %pos, align 8, !dbg !356, !tbaa !14
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !356
  store i64 %pos5, ptr %field6, align 8, !dbg !356
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !356
  %shl = shl i64 %struct.i64, 8, !dbg !356
  %enum = or i64 %shl, 0, !dbg !356
  %call7 = call i64 @List.push(i64 %some_inner3, i64 %enum), !dbg !356
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !358
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !358
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !358
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !358
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !358
  %pos11 = load i64, ptr %pos, align 8, !dbg !358, !tbaa !14
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !358
  store i64 %pos11, ptr %field12, align 8, !dbg !358
  %some_inner13 = load i64, ptr %some_inner, align 8, !dbg !358, !tbaa !14
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !358
  store i64 %some_inner13, ptr %field14, align 8, !dbg !358
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !358
  %shl16 = shl i64 %struct.i6415, 8, !dbg !358
  %enum17 = or i64 %shl16, 1, !dbg !358
  %some_pat = alloca i64, align 8, !dbg !358
  store i64 %enum17, ptr %some_pat, align 8, !dbg !358
    #dbg_declare(ptr %some_pat, !350, !DIExpression(), !359)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !360, !tbaa !14
  %pos18 = load i64, ptr %pos, align 8, !dbg !360, !tbaa !14
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !360
  %some_body = alloca i64, align 8, !dbg !360
  store i64 %call19, ptr %some_body, align 8, !dbg !360
    #dbg_declare(ptr %some_body, !351, !DIExpression(), !361)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !362
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !362
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !362
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !362
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !362
  %pos23 = load i64, ptr %pos, align 8, !dbg !362, !tbaa !14
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !362
  store i64 %pos23, ptr %field24, align 8, !dbg !362
  %call25 = call i64 @List.new(), !dbg !362
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !362
  store i64 %call25, ptr %field26, align 8, !dbg !362
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !362
  %shl28 = shl i64 %struct.i6427, 8, !dbg !362
  %enum29 = or i64 %shl28, 1, !dbg !362
  %none_pat = alloca i64, align 8, !dbg !362
  store i64 %enum29, ptr %none_pat, align 8, !dbg !362
    #dbg_declare(ptr %none_pat, !352, !DIExpression(), !363)
  %arms = alloca i64, align 8, !dbg !364
  %call30 = call i64 @List.new(), !dbg !364
  store i64 %call30, ptr %arms, align 8, !dbg !364, !tbaa !14
    #dbg_declare(ptr %arms, !353, !DIExpression(), !365)
  %arms31 = load i64, ptr %arms, align 8, !dbg !364, !tbaa !14
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !364
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !364
  store i64 %enum17, ptr %field33, align 8, !dbg !364
  %pos34 = load i64, ptr %pos, align 8, !dbg !364, !tbaa !14
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !364
  store i64 %pos34, ptr %field35, align 8, !dbg !364
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !364
  store i64 %call19, ptr %field36, align 8, !dbg !364
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !364
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !364
  %arms39 = load i64, ptr %arms, align 8, !dbg !364, !tbaa !14
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !364
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !364
  store i64 %enum29, ptr %field41, align 8, !dbg !364
  %pos42 = load i64, ptr %pos, align 8, !dbg !364, !tbaa !14
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !364
  store i64 %pos42, ptr %field43, align 8, !dbg !364
  %default_expr44 = load i64, ptr %default_expr, align 8, !dbg !364, !tbaa !14
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !364
  store i64 %default_expr44, ptr %field45, align 8, !dbg !364
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !364
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !364
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !366
  %pos49 = load i64, ptr %pos, align 8, !dbg !366, !tbaa !14
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !366
  store i64 %pos49, ptr %field50, align 8, !dbg !366
  %inner51 = load i64, ptr %inner, align 8, !dbg !366, !tbaa !14
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !366
  store i64 %inner51, ptr %field52, align 8, !dbg !366
  %arms53 = load i64, ptr %arms, align 8, !dbg !366, !tbaa !14
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !366
  store i64 %arms53, ptr %field54, align 8, !dbg !366
  %TYPE_VOID55 = load i64, ptr @TYPE_VOID, align 8, !dbg !366, !tbaa !14
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !366
  store i64 %TYPE_VOID55, ptr %field56, align 8, !dbg !366
  %struct.i6457 = ptrtoint ptr %struct48 to i64, !dbg !366
  %shl58 = shl i64 %struct.i6457, 8, !dbg !366
  %enum59 = or i64 %shl58, 13, !dbg !366
  ret i64 %enum59, !dbg !366
}

define i64 @Lowerer.build_result_fallback_match(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !272 {
entry:
  %self = alloca i64, align 8, !dbg !366
  store i64 %0, ptr %self, align 8, !dbg !366
  %inner = alloca i64, align 8, !dbg !366
  store i64 %1, ptr %inner, align 8, !dbg !366
  %default_expr = alloca i64, align 8, !dbg !366
  store i64 %2, ptr %default_expr, align 8, !dbg !366
  %pos = alloca i64, align 8, !dbg !366
  store i64 %3, ptr %pos, align 8, !dbg !366
  %self1 = load i64, ptr %self, align 8, !dbg !367, !tbaa !14
  %call = call i64 @Lowerer.next_binding_id(i64 %self1), !dbg !367
  %ok_id = alloca i64, align 8, !dbg !367
  store i64 %call, ptr %ok_id, align 8, !dbg !367
    #dbg_declare(ptr %ok_id, !274, !DIExpression(), !368)
  %ok_inner = alloca i64, align 8, !dbg !369
  %call2 = call i64 @List.new(), !dbg !369
  store i64 %call2, ptr %ok_inner, align 8, !dbg !369, !tbaa !14
    #dbg_declare(ptr %ok_inner, !275, !DIExpression(), !370)
  %ok_inner3 = load i64, ptr %ok_inner, align 8, !dbg !369, !tbaa !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !369
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !369
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !369
  store i64 %call, ptr %field4, align 8, !dbg !369
  %pos5 = load i64, ptr %pos, align 8, !dbg !369, !tbaa !14
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !369
  store i64 %pos5, ptr %field6, align 8, !dbg !369
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !369
  %shl = shl i64 %struct.i64, 8, !dbg !369
  %enum = or i64 %shl, 0, !dbg !369
  %call7 = call i64 @List.push(i64 %ok_inner3, i64 %enum), !dbg !369
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !371
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !371
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !371
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !371
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !371
  %pos11 = load i64, ptr %pos, align 8, !dbg !371, !tbaa !14
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !371
  store i64 %pos11, ptr %field12, align 8, !dbg !371
  %ok_inner13 = load i64, ptr %ok_inner, align 8, !dbg !371, !tbaa !14
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !371
  store i64 %ok_inner13, ptr %field14, align 8, !dbg !371
  %struct.i6415 = ptrtoint ptr %struct8 to i64, !dbg !371
  %shl16 = shl i64 %struct.i6415, 8, !dbg !371
  %enum17 = or i64 %shl16, 1, !dbg !371
  %ok_pat = alloca i64, align 8, !dbg !371
  store i64 %enum17, ptr %ok_pat, align 8, !dbg !371
    #dbg_declare(ptr %ok_pat, !276, !DIExpression(), !372)
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !373, !tbaa !14
  %pos18 = load i64, ptr %pos, align 8, !dbg !373, !tbaa !14
  %call19 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call, i64 %TYPE_VOID, i64 %pos18), !dbg !373
  %ok_body = alloca i64, align 8, !dbg !373
  store i64 %call19, ptr %ok_body, align 8, !dbg !373
    #dbg_declare(ptr %ok_body, !277, !DIExpression(), !374)
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !375
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !375
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !375
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !375
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !375
  %pos23 = load i64, ptr %pos, align 8, !dbg !375, !tbaa !14
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !375
  store i64 %pos23, ptr %field24, align 8, !dbg !375
  %call25 = call i64 @List.new(), !dbg !375
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !375
  store i64 %call25, ptr %field26, align 8, !dbg !375
  %struct.i6427 = ptrtoint ptr %struct20 to i64, !dbg !375
  %shl28 = shl i64 %struct.i6427, 8, !dbg !375
  %enum29 = or i64 %shl28, 1, !dbg !375
  %err_pat = alloca i64, align 8, !dbg !375
  store i64 %enum29, ptr %err_pat, align 8, !dbg !375
    #dbg_declare(ptr %err_pat, !278, !DIExpression(), !376)
  %arms = alloca i64, align 8, !dbg !377
  %call30 = call i64 @List.new(), !dbg !377
  store i64 %call30, ptr %arms, align 8, !dbg !377, !tbaa !14
    #dbg_declare(ptr %arms, !279, !DIExpression(), !378)
  %arms31 = load i64, ptr %arms, align 8, !dbg !377, !tbaa !14
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !377
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !377
  store i64 %enum17, ptr %field33, align 8, !dbg !377
  %pos34 = load i64, ptr %pos, align 8, !dbg !377, !tbaa !14
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !377
  store i64 %pos34, ptr %field35, align 8, !dbg !377
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !377
  store i64 %call19, ptr %field36, align 8, !dbg !377
  %struct.i6437 = ptrtoint ptr %struct32 to i64, !dbg !377
  %call38 = call i64 @List.push(i64 %arms31, i64 %struct.i6437), !dbg !377
  %arms39 = load i64, ptr %arms, align 8, !dbg !377, !tbaa !14
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !377
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !377
  store i64 %enum29, ptr %field41, align 8, !dbg !377
  %pos42 = load i64, ptr %pos, align 8, !dbg !377, !tbaa !14
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !377
  store i64 %pos42, ptr %field43, align 8, !dbg !377
  %default_expr44 = load i64, ptr %default_expr, align 8, !dbg !377, !tbaa !14
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !377
  store i64 %default_expr44, ptr %field45, align 8, !dbg !377
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !377
  %call47 = call i64 @List.push(i64 %arms39, i64 %struct.i6446), !dbg !377
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !271
  %pos49 = load i64, ptr %pos, align 8, !dbg !271, !tbaa !14
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !271
  store i64 %pos49, ptr %field50, align 8, !dbg !271
  %inner51 = load i64, ptr %inner, align 8, !dbg !271, !tbaa !14
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !271
  store i64 %inner51, ptr %field52, align 8, !dbg !271
  %arms53 = load i64, ptr %arms, align 8, !dbg !271, !tbaa !14
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !271
  store i64 %arms53, ptr %field54, align 8, !dbg !271
  %TYPE_VOID55 = load i64, ptr @TYPE_VOID, align 8, !dbg !271, !tbaa !14
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !271
  store i64 %TYPE_VOID55, ptr %field56, align 8, !dbg !271
  %struct.i6457 = ptrtoint ptr %struct48 to i64, !dbg !271
  %shl58 = shl i64 %struct.i6457, 8, !dbg !271
  %enum59 = or i64 %shl58, 13, !dbg !271
  ret i64 %enum59, !dbg !271
}

declare i64 @str_eq(i64, i64)

define i64 @Lowerer.lower_variant_pattern(i64 %0, i64 %1) !dbg !379 {
entry:
  %self = alloca i64, align 8, !dbg !312
  store i64 %0, ptr %self, align 8, !dbg !312
  %c = alloca i64, align 8, !dbg !312
  store i64 %1, ptr %c, align 8, !dbg !312
  %enum_name = alloca i64, align 8, !dbg !386
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !386, !tbaa !14
    #dbg_declare(ptr %enum_name, !381, !DIExpression(), !387)
  %variant_name = alloca i64, align 8, !dbg !388
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !388, !tbaa !14
    #dbg_declare(ptr %variant_name, !382, !DIExpression(), !389)
  %pos = alloca i64, align 8, !dbg !390
  %c1 = load i64, ptr %c, align 8, !dbg !390, !tbaa !14
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !390
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !390
  %lp_pos = load i64, ptr %field, align 8, !dbg !390
  store i64 %lp_pos, ptr %pos, align 8, !dbg !390, !tbaa !14
    #dbg_declare(ptr %pos, !383, !DIExpression(), !391)
  %c2 = load i64, ptr %c, align 8, !dbg !390, !tbaa !14
  %s.ptr3 = inttoptr i64 %c2 to ptr, !dbg !390
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !390
  %func = load i64, ptr %field4, align 8, !dbg !390
  %match.res = alloca i64, align 8, !dbg !390
  store i64 0, ptr %match.res, align 8, !dbg !390
  %tag = and i64 %func, 255, !dbg !390
  %match.cmp = icmp eq i64 %tag, 8, !dbg !390
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !390

match.end:                                        ; preds = %match.arm32, %match.arm22, %match.end14
  %match.val33 = load i64, ptr %match.res, align 8, !dbg !392
  %inner = alloca i64, align 8, !dbg !393
  %call = call i64 @List.new(), !dbg !393
  store i64 %call, ptr %inner, align 8, !dbg !393, !tbaa !14
    #dbg_declare(ptr %inner, !384, !DIExpression(), !394)
  %c34 = load i64, ptr %c, align 8, !dbg !395, !tbaa !14
  %s.ptr35 = inttoptr i64 %c34 to ptr, !dbg !395
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !395
  %args = load i64, ptr %field36, align 8, !dbg !395
  %call37 = call i64 @List.len(i64 %args), !dbg !395
  %i = alloca i64, align 8, !dbg !395
  store i64 0, ptr %i, align 8, !dbg !395
  br label %for.cond, !dbg !395

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %func, 8, !dbg !390
  %s.ptr5 = inttoptr i64 %payload to ptr, !dbg !396
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !396
  %field7 = load i64, ptr %field6, align 8, !dbg !396
  store i64 %field7, ptr %variant_name, align 8, !dbg !396, !tbaa !14
  %s.ptr8 = inttoptr i64 %payload to ptr, !dbg !397
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !397
  %dot_pos = load i64, ptr %field9, align 8, !dbg !397
  store i64 %dot_pos, ptr %pos, align 8, !dbg !397, !tbaa !14
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !397
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !397
  %x = load i64, ptr %field11, align 8, !dbg !397
  %match.res12 = alloca i64, align 8, !dbg !397
  store i64 0, ptr %match.res12, align 8, !dbg !397
  %tag13 = and i64 %x, 255, !dbg !397
  %match.cmp16 = icmp eq i64 %tag13, 0, !dbg !397
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !397

match.next:                                       ; preds = %entry
  %match.cmp23 = icmp eq i64 %tag, 0, !dbg !398
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !398

match.end14:                                      ; preds = %match.arm21, %match.arm15
  %match.val = load i64, ptr %match.res12, align 8, !dbg !398
  store i64 %match.val, ptr %match.res, align 8, !dbg !398
  br label %match.end, !dbg !398

match.arm15:                                      ; preds = %match.arm
  %payload18 = ashr i64 %x, 8, !dbg !397
  %s.ptr19 = inttoptr i64 %payload18 to ptr, !dbg !399
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !399
  %name = load i64, ptr %field20, align 8, !dbg !399
  store i64 %name, ptr %enum_name, align 8, !dbg !399, !tbaa !14
  store i64 %name, ptr %match.res12, align 8, !dbg !399
  br label %match.end14, !dbg !399

match.next17:                                     ; preds = %match.arm
  br label %match.arm21, !dbg !399

match.arm21:                                      ; preds = %match.next17
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !398, !tbaa !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %match.res12, align 8, !dbg !398
  br label %match.end14, !dbg !398

match.arm22:                                      ; preds = %match.next
  %payload25 = ashr i64 %func, 8, !dbg !398
  %s.ptr26 = inttoptr i64 %payload25 to ptr, !dbg !400
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !400
  %name28 = load i64, ptr %field27, align 8, !dbg !400
  store i64 %name28, ptr %variant_name, align 8, !dbg !400, !tbaa !14
  %s.ptr29 = inttoptr i64 %payload25 to ptr, !dbg !401
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !401
  %pos31 = load i64, ptr %field30, align 8, !dbg !401
  store i64 %pos31, ptr %pos, align 8, !dbg !401, !tbaa !14
  store i64 %pos31, ptr %match.res, align 8, !dbg !401
  br label %match.end, !dbg !401

match.next24:                                     ; preds = %match.next
  br label %match.arm32, !dbg !401

match.arm32:                                      ; preds = %match.next24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !402, !tbaa !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %variant_name, align 8, !dbg !392, !tbaa !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !392
  br label %match.end, !dbg !392

for.cond:                                         ; preds = %for.inc, %match.end
  %i38 = load i64, ptr %i, align 8, !dbg !395
  %cmp = icmp slt i64 %i38, %call37, !dbg !395
  br i1 %cmp, label %for.body, label %for.end, !dbg !395

for.body:                                         ; preds = %for.cond
  %c39 = load i64, ptr %c, align 8, !dbg !403, !tbaa !14
  %s.ptr40 = inttoptr i64 %c39 to ptr, !dbg !403
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !403
  %args42 = load i64, ptr %field41, align 8, !dbg !403
  %i43 = load i64, ptr %i, align 8, !dbg !403, !tbaa !14
  %idx = call i64 @List.__index(i64 %args42, i64 %i43), !dbg !403
  %arg = alloca i64, align 8, !dbg !403
  store i64 %idx, ptr %arg, align 8, !dbg !403
    #dbg_declare(ptr %arg, !385, !DIExpression(), !404)
  %inner44 = load i64, ptr %inner, align 8, !dbg !403, !tbaa !14
  %self45 = load i64, ptr %self, align 8, !dbg !403, !tbaa !14
  %call46 = call i64 @Lowerer.lower_pattern(i64 %self45, i64 %idx), !dbg !403
  %call47 = call i64 @List.push(i64 %inner44, i64 %call46), !dbg !403
  br label %for.inc, !dbg !403

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !403
  %i.next = add i64 %i.cur, 1, !dbg !403
  store i64 %i.next, ptr %i, align 8, !dbg !403
  br label %for.cond, !dbg !403

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !405
  %enum_name48 = load i64, ptr %enum_name, align 8, !dbg !405, !tbaa !14
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !405
  store i64 %enum_name48, ptr %field49, align 8, !dbg !405
  %variant_name50 = load i64, ptr %variant_name, align 8, !dbg !405, !tbaa !14
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !405
  store i64 %variant_name50, ptr %field51, align 8, !dbg !405
  %pos52 = load i64, ptr %pos, align 8, !dbg !405, !tbaa !14
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !405
  store i64 %pos52, ptr %field53, align 8, !dbg !405
  %inner54 = load i64, ptr %inner, align 8, !dbg !405, !tbaa !14
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !405
  store i64 %inner54, ptr %field55, align 8, !dbg !405
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !405
  %shl = shl i64 %struct.i64, 8, !dbg !405
  %enum = or i64 %shl, 1, !dbg !405
  ret i64 %enum, !dbg !405
}

define i64 @Lowerer.lower_field_pattern(i64 %0, i64 %1) !dbg !406 {
entry:
  %self = alloca i64, align 8, !dbg !405
  store i64 %0, ptr %self, align 8, !dbg !405
  %f = alloca i64, align 8, !dbg !405
  store i64 %1, ptr %f, align 8, !dbg !405
  %enum_name = alloca i64, align 8, !dbg !409
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !409, !tbaa !14
    #dbg_declare(ptr %enum_name, !408, !DIExpression(), !410)
  %f1 = load i64, ptr %f, align 8, !dbg !409, !tbaa !14
  %s.ptr = inttoptr i64 %f1 to ptr, !dbg !409
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !409
  %x = load i64, ptr %field, align 8, !dbg !409
  %match.res = alloca i64, align 8, !dbg !409
  store i64 0, ptr %match.res, align 8, !dbg !409
  %tag = and i64 %x, 255, !dbg !409
  %match.cmp = icmp eq i64 %tag, 0, !dbg !409
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !409

match.end:                                        ; preds = %match.arm4, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !411
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !412
  %enum_name5 = load i64, ptr %enum_name, align 8, !dbg !412, !tbaa !14
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !412
  store i64 %enum_name5, ptr %field6, align 8, !dbg !412
  %f7 = load i64, ptr %f, align 8, !dbg !412, !tbaa !14
  %s.ptr8 = inttoptr i64 %f7 to ptr, !dbg !412
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !412
  %field10 = load i64, ptr %field9, align 8, !dbg !412
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !412
  store i64 %field10, ptr %field11, align 8, !dbg !412
  %f12 = load i64, ptr %f, align 8, !dbg !412, !tbaa !14
  %s.ptr13 = inttoptr i64 %f12 to ptr, !dbg !412
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !412
  %dot_pos = load i64, ptr %field14, align 8, !dbg !412
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !412
  store i64 %dot_pos, ptr %field15, align 8, !dbg !412
  %call = call i64 @List.new(), !dbg !412
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !412
  store i64 %call, ptr %field16, align 8, !dbg !412
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !412
  %shl = shl i64 %struct.i64, 8, !dbg !412
  %enum = or i64 %shl, 1, !dbg !412
  ret i64 %enum, !dbg !412

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %x, 8, !dbg !409
  %s.ptr2 = inttoptr i64 %payload to ptr, !dbg !413
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !413
  %name = load i64, ptr %field3, align 8, !dbg !413
  store i64 %name, ptr %enum_name, align 8, !dbg !413, !tbaa !14
  store i64 %name, ptr %match.res, align 8, !dbg !413
  br label %match.end, !dbg !413

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !413

match.arm4:                                       ; preds = %match.next
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %enum_name, align 8, !dbg !411, !tbaa !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %match.res, align 8, !dbg !411
  br label %match.end, !dbg !411
}

define internal i64 @pattern_pos(i64 %0) !dbg !414 {
entry:
  %e = alloca i64, align 8, !dbg !412
  store i64 %0, ptr %e, align 8, !dbg !412
  %e1 = load i64, ptr %e, align 8, !dbg !412, !tbaa !14
  %match.res = alloca i64, align 8, !dbg !412
  store i64 0, ptr %match.res, align 8, !dbg !412
  %tag = and i64 %e1, 255, !dbg !412
  %match.cmp = icmp eq i64 %tag, 0, !dbg !412
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !412

match.end:                                        ; preds = %match.next132
  %match.val = load i64, ptr %match.res, align 8, !dbg !415
  ret i64 %match.val, !dbg !415

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !412
  %call = call i64 @IdentExpr.__field_get_pos(i64 %payload), !dbg !416
  ret i64 %call, !dbg !416

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !416
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !416

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %e1, 8, !dbg !416
  %call6 = call i64 @IntLitExpr.__field_get_pos(i64 %payload5), !dbg !417
  ret i64 %call6, !dbg !417

match.next4:                                      ; preds = %match.next
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !417
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !417

match.arm7:                                       ; preds = %match.next4
  %payload10 = ashr i64 %e1, 8, !dbg !417
  %call11 = call i64 @FloatLitExpr.__field_get_pos(i64 %payload10), !dbg !418
  ret i64 %call11, !dbg !418

match.next9:                                      ; preds = %match.next4
  %match.cmp13 = icmp eq i64 %tag, 3, !dbg !418
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !418

match.arm12:                                      ; preds = %match.next9
  %payload15 = ashr i64 %e1, 8, !dbg !418
  %call16 = call i64 @StringLitExpr.__field_get_pos(i64 %payload15), !dbg !419
  ret i64 %call16, !dbg !419

match.next14:                                     ; preds = %match.next9
  %match.cmp18 = icmp eq i64 %tag, 4, !dbg !419
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !419

match.arm17:                                      ; preds = %match.next14
  %payload20 = ashr i64 %e1, 8, !dbg !419
  %call21 = call i64 @BoolLitExpr.__field_get_pos(i64 %payload20), !dbg !420
  ret i64 %call21, !dbg !420

match.next19:                                     ; preds = %match.next14
  %match.cmp23 = icmp eq i64 %tag, 5, !dbg !420
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !420

match.arm22:                                      ; preds = %match.next19
  %payload25 = ashr i64 %e1, 8, !dbg !420
  %s.ptr = inttoptr i64 %payload25 to ptr, !dbg !421
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !421
  %op_pos = load i64, ptr %field, align 8, !dbg !421
  ret i64 %op_pos, !dbg !421

match.next24:                                     ; preds = %match.next19
  %match.cmp27 = icmp eq i64 %tag, 6, !dbg !421
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !421

match.arm26:                                      ; preds = %match.next24
  %payload29 = ashr i64 %e1, 8, !dbg !421
  %s.ptr30 = inttoptr i64 %payload29 to ptr, !dbg !422
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !422
  %op_pos32 = load i64, ptr %field31, align 8, !dbg !422
  ret i64 %op_pos32, !dbg !422

match.next28:                                     ; preds = %match.next24
  %match.cmp34 = icmp eq i64 %tag, 7, !dbg !422
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !422

match.arm33:                                      ; preds = %match.next28
  %payload36 = ashr i64 %e1, 8, !dbg !422
  %s.ptr37 = inttoptr i64 %payload36 to ptr, !dbg !423
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !423
  %lp_pos = load i64, ptr %field38, align 8, !dbg !423
  ret i64 %lp_pos, !dbg !423

match.next35:                                     ; preds = %match.next28
  %match.cmp40 = icmp eq i64 %tag, 8, !dbg !423
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !423

match.arm39:                                      ; preds = %match.next35
  %payload42 = ashr i64 %e1, 8, !dbg !423
  %s.ptr43 = inttoptr i64 %payload42 to ptr, !dbg !424
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !424
  %dot_pos = load i64, ptr %field44, align 8, !dbg !424
  ret i64 %dot_pos, !dbg !424

match.next41:                                     ; preds = %match.next35
  %match.cmp46 = icmp eq i64 %tag, 9, !dbg !424
  br i1 %match.cmp46, label %match.arm45, label %match.next47, !dbg !424

match.arm45:                                      ; preds = %match.next41
  %payload48 = ashr i64 %e1, 8, !dbg !424
  %s.ptr49 = inttoptr i64 %payload48 to ptr, !dbg !425
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 1, !dbg !425
  %lb_pos = load i64, ptr %field50, align 8, !dbg !425
  ret i64 %lb_pos, !dbg !425

match.next47:                                     ; preds = %match.next41
  %match.cmp52 = icmp eq i64 %tag, 12, !dbg !425
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !425

match.arm51:                                      ; preds = %match.next47
  %payload54 = ashr i64 %e1, 8, !dbg !425
  %call55 = call i64 @PropagateExpr.__field_get_pos(i64 %payload54), !dbg !426
  ret i64 %call55, !dbg !426

match.next53:                                     ; preds = %match.next47
  %match.cmp57 = icmp eq i64 %tag, 13, !dbg !426
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !426

match.arm56:                                      ; preds = %match.next53
  %payload59 = ashr i64 %e1, 8, !dbg !426
  %s.ptr60 = inttoptr i64 %payload59 to ptr, !dbg !427
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !427
  %op_pos62 = load i64, ptr %field61, align 8, !dbg !427
  ret i64 %op_pos62, !dbg !427

match.next58:                                     ; preds = %match.next53
  %match.cmp64 = icmp eq i64 %tag, 14, !dbg !427
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !427

match.arm63:                                      ; preds = %match.next58
  %payload66 = ashr i64 %e1, 8, !dbg !427
  %s.ptr67 = inttoptr i64 %payload66 to ptr, !dbg !428
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !428
  %type_pos = load i64, ptr %field68, align 8, !dbg !428
  ret i64 %type_pos, !dbg !428

match.next65:                                     ; preds = %match.next58
  %match.cmp70 = icmp eq i64 %tag, 15, !dbg !428
  br i1 %match.cmp70, label %match.arm69, label %match.next71, !dbg !428

match.arm69:                                      ; preds = %match.next65
  %payload72 = ashr i64 %e1, 8, !dbg !428
  %s.ptr73 = inttoptr i64 %payload72 to ptr, !dbg !429
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !429
  %lb_pos75 = load i64, ptr %field74, align 8, !dbg !429
  ret i64 %lb_pos75, !dbg !429

match.next71:                                     ; preds = %match.next65
  %match.cmp77 = icmp eq i64 %tag, 16, !dbg !429
  br i1 %match.cmp77, label %match.arm76, label %match.next78, !dbg !429

match.arm76:                                      ; preds = %match.next71
  %payload79 = ashr i64 %e1, 8, !dbg !429
  %call80 = call i64 @IfExpr.__field_get_pos(i64 %payload79), !dbg !430
  ret i64 %call80, !dbg !430

match.next78:                                     ; preds = %match.next71
  %match.cmp82 = icmp eq i64 %tag, 17, !dbg !430
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !430

match.arm81:                                      ; preds = %match.next78
  %payload84 = ashr i64 %e1, 8, !dbg !430
  %call85 = call i64 @MatchExpr.__field_get_pos(i64 %payload84), !dbg !431
  ret i64 %call85, !dbg !431

match.next83:                                     ; preds = %match.next78
  %match.cmp87 = icmp eq i64 %tag, 18, !dbg !431
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !431

match.arm86:                                      ; preds = %match.next83
  %payload89 = ashr i64 %e1, 8, !dbg !431
  %call90 = call i64 @block_lb_pos(i64 %payload89), !dbg !432
  ret i64 %call90, !dbg !432

match.next88:                                     ; preds = %match.next83
  %match.cmp92 = icmp eq i64 %tag, 22, !dbg !432
  br i1 %match.cmp92, label %match.arm91, label %match.next93, !dbg !432

match.arm91:                                      ; preds = %match.next88
  %payload94 = ashr i64 %e1, 8, !dbg !432
  %call95 = call i64 @UnsafeExpr.__field_get_pos(i64 %payload94), !dbg !433
  ret i64 %call95, !dbg !433

match.next93:                                     ; preds = %match.next88
  %match.cmp97 = icmp eq i64 %tag, 19, !dbg !433
  br i1 %match.cmp97, label %match.arm96, label %match.next98, !dbg !433

match.arm96:                                      ; preds = %match.next93
  %payload99 = ashr i64 %e1, 8, !dbg !433
  %call100 = call i64 @RangeExpr.__field_get_pos(i64 %payload99), !dbg !434
  ret i64 %call100, !dbg !434

match.next98:                                     ; preds = %match.next93
  %match.cmp102 = icmp eq i64 %tag, 20, !dbg !434
  br i1 %match.cmp102, label %match.arm101, label %match.next103, !dbg !434

match.arm101:                                     ; preds = %match.next98
  %payload104 = ashr i64 %e1, 8, !dbg !434
  %call105 = call i64 @ClosureExpr.__field_get_pos(i64 %payload104), !dbg !435
  ret i64 %call105, !dbg !435

match.next103:                                    ; preds = %match.next98
  %match.cmp107 = icmp eq i64 %tag, 10, !dbg !435
  br i1 %match.cmp107, label %match.arm106, label %match.next108, !dbg !435

match.arm106:                                     ; preds = %match.next103
  %payload109 = ashr i64 %e1, 8, !dbg !435
  %s.ptr110 = inttoptr i64 %payload109 to ptr, !dbg !436
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 1, !dbg !436
  %lb_pos112 = load i64, ptr %field111, align 8, !dbg !436
  ret i64 %lb_pos112, !dbg !436

match.next108:                                    ; preds = %match.next103
  %match.cmp114 = icmp eq i64 %tag, 11, !dbg !436
  br i1 %match.cmp114, label %match.arm113, label %match.next115, !dbg !436

match.arm113:                                     ; preds = %match.next108
  %payload116 = ashr i64 %e1, 8, !dbg !436
  %s.ptr117 = inttoptr i64 %payload116 to ptr, !dbg !437
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 1, !dbg !437
  %dot_pos119 = load i64, ptr %field118, align 8, !dbg !437
  ret i64 %dot_pos119, !dbg !437

match.next115:                                    ; preds = %match.next108
  %match.cmp121 = icmp eq i64 %tag, 21, !dbg !437
  br i1 %match.cmp121, label %match.arm120, label %match.next122, !dbg !437

match.arm120:                                     ; preds = %match.next115
  %payload123 = ashr i64 %e1, 8, !dbg !437
  %call124 = call i64 @SpreadExpr.__field_get_pos(i64 %payload123), !dbg !438
  ret i64 %call124, !dbg !438

match.next122:                                    ; preds = %match.next115
  %match.cmp126 = icmp eq i64 %tag, 23, !dbg !438
  br i1 %match.cmp126, label %match.arm125, label %match.next127, !dbg !438

match.arm125:                                     ; preds = %match.next122
  %payload128 = ashr i64 %e1, 8, !dbg !438
  %call129 = call i64 @AwaitExpr.__field_get_pos(i64 %payload128), !dbg !439
  ret i64 %call129, !dbg !439

match.next127:                                    ; preds = %match.next122
  %match.cmp131 = icmp eq i64 %tag, 24, !dbg !439
  br i1 %match.cmp131, label %match.arm130, label %match.next132, !dbg !439

match.arm130:                                     ; preds = %match.next127
  %payload133 = ashr i64 %e1, 8, !dbg !439
  %call134 = call i64 @InterpStrExpr.__field_get_pos(i64 %payload133), !dbg !440
  ret i64 %call134, !dbg !440

match.next132:                                    ; preds = %match.next127
  %match.cmp136 = icmp eq i64 %tag, 25, !dbg !440
  br i1 %match.cmp136, label %match.arm135, label %match.end, !dbg !440

match.arm135:                                     ; preds = %match.next132
  %payload137 = ashr i64 %e1, 8, !dbg !440
  %call138 = call i64 @CastExpr.__field_get_pos(i64 %payload137), !dbg !415
  ret i64 %call138, !dbg !415
}

declare i64 @IdentExpr.__field_get_pos(i64)

declare i64 @IntLitExpr.__field_get_pos(i64)

declare i64 @FloatLitExpr.__field_get_pos(i64)

declare i64 @StringLitExpr.__field_get_pos(i64)

declare i64 @BoolLitExpr.__field_get_pos(i64)

declare i64 @PropagateExpr.__field_get_pos(i64)

declare i64 @IfExpr.__field_get_pos(i64)

declare i64 @MatchExpr.__field_get_pos(i64)

define internal i64 @block_lb_pos(i64 %0) !dbg !441 {
entry:
  %b = alloca i64, align 8, !dbg !415
  store i64 %0, ptr %b, align 8, !dbg !415
  %b1 = load i64, ptr %b, align 8, !dbg !442, !tbaa !14
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !442
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !442
  %lb_pos = load i64, ptr %field, align 8, !dbg !442
  ret i64 %lb_pos, !dbg !442
}

declare i64 @UnsafeExpr.__field_get_pos(i64)

declare i64 @RangeExpr.__field_get_pos(i64)

declare i64 @ClosureExpr.__field_get_pos(i64)

declare i64 @AwaitExpr.__field_get_pos(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower_expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Lowerer.lower_expr", linkageName: "Lowerer.lower_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13}
!6 = !DILocalVariable(name: "ip", scope: !2, file: !1, line: 45, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 61, type: !7)
!9 = !DILocalVariable(name: "body", scope: !2, file: !1, line: 65, type: !7)
!10 = !DILocalVariable(name: "blk", scope: !2, file: !1, line: 66, type: !7)
!11 = !DILocalVariable(name: "x_pos", scope: !2, file: !1, line: 78, type: !7)
!12 = !DILocalVariable(name: "inner", scope: !2, file: !1, line: 100, type: !7)
!13 = !DILocalVariable(name: "cp", scope: !2, file: !1, line: 105, type: !7)
!14 = !{!15, !15, i64 0}
!15 = !{!"vela_i64", !16, i64 0}
!16 = !{!"omnipotent_char", !17, i64 0}
!17 = !{!"Vela TBAA"}
!18 = !DILocation(line: 106, column: 17, scope: !2)
!19 = !DILocation(line: 36, column: 32, scope: !2)
!20 = !DILocation(line: 37, column: 33, scope: !2)
!21 = !DILocation(line: 38, column: 35, scope: !2)
!22 = !DILocation(line: 39, column: 36, scope: !2)
!23 = !DILocation(line: 45, column: 17, scope: !2)
!24 = !DILocation(line: 45, scope: !2)
!25 = !DILocation(line: 46, column: 17, scope: !2)
!26 = !DILocation(line: 48, column: 34, scope: !2)
!27 = !DILocation(line: 49, column: 33, scope: !2)
!28 = !DILocation(line: 50, column: 32, scope: !2)
!29 = !DILocation(line: 51, column: 31, scope: !2)
!30 = !DILocation(line: 52, column: 32, scope: !2)
!31 = !DILocation(line: 53, column: 32, scope: !2)
!32 = !DILocation(line: 54, column: 36, scope: !2)
!33 = !DILocation(line: 55, column: 35, scope: !2)
!34 = !DILocation(line: 56, column: 40, scope: !2)
!35 = !DILocation(line: 57, column: 39, scope: !2)
!36 = !DILocation(line: 58, column: 29, scope: !2)
!37 = !DILocation(line: 59, column: 32, scope: !2)
!38 = !DILocation(line: 61, column: 17, scope: !2)
!39 = !DILocation(line: 61, scope: !2)
!40 = !DILocation(line: 62, column: 17, scope: !2)
!41 = !DILocation(line: 65, column: 17, scope: !2)
!42 = !DILocation(line: 65, scope: !2)
!43 = !DILocation(line: 66, column: 17, scope: !2)
!44 = !DILocation(line: 66, scope: !2)
!45 = !DILocation(line: 67, column: 17, scope: !2)
!46 = !DILocation(line: 69, column: 32, scope: !2)
!47 = !DILocation(line: 70, column: 34, scope: !2)
!48 = !DILocation(line: 74, column: 17, scope: !2)
!49 = !DILocation(line: 78, column: 17, scope: !2)
!50 = !DILocation(line: 78, scope: !2)
!51 = !DILocation(line: 80, column: 17, scope: !2)
!52 = !DILocation(line: 87, column: 17, scope: !2)
!53 = !DILocation(line: 100, column: 17, scope: !2)
!54 = !DILocation(line: 100, scope: !2)
!55 = !DILocation(line: 101, column: 17, scope: !2)
!56 = !DILocation(line: 105, column: 17, scope: !2)
!57 = !DILocation(line: 105, scope: !2)
!58 = distinct !DISubprogram(name: "Lowerer.lower_ident", linkageName: "Lowerer.lower_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60}
!60 = !DILocalVariable(name: "id", scope: !58, file: !1, line: 114, type: !7)
!61 = !DILocation(line: 114, column: 9, scope: !58)
!62 = !DILocation(line: 114, scope: !58)
!63 = !DILocation(line: 116, column: 16, scope: !58)
!64 = !DILocation(line: 118, column: 9, scope: !58)
!65 = distinct !DISubprogram(name: "Lowerer.lower_int_lit", linkageName: "Lowerer.lower_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67}
!67 = !DILocalVariable(name: "val", scope: !65, file: !1, line: 124, type: !7)
!68 = !DILocation(line: 124, column: 9, scope: !65)
!69 = !DILocation(line: 124, scope: !65)
!70 = !DILocation(line: 125, column: 9, scope: !65)
!71 = distinct !DISubprogram(name: "Lowerer.lower_float_lit", linkageName: "Lowerer.lower_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "val", scope: !71, file: !1, line: 129, type: !7)
!74 = !DILocation(line: 129, column: 9, scope: !71)
!75 = !DILocation(line: 129, scope: !71)
!76 = !DILocation(line: 130, column: 9, scope: !71)
!77 = distinct !DISubprogram(name: "Lowerer.lower_string_lit", linkageName: "Lowerer.lower_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 134, column: 9, scope: !77)
!79 = distinct !DISubprogram(name: "Lowerer.lower_bool_lit", linkageName: "Lowerer.lower_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 138, column: 9, scope: !79)
!81 = distinct !DISubprogram(name: "Lowerer.lower_binary", linkageName: "Lowerer.lower_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85}
!83 = !DILocalVariable(name: "left", scope: !81, file: !1, line: 142, type: !7)
!84 = !DILocalVariable(name: "right", scope: !81, file: !1, line: 143, type: !7)
!85 = !DILocalVariable(name: "typ", scope: !81, file: !1, line: 145, type: !7)
!86 = !DILocation(line: 142, column: 9, scope: !81)
!87 = !DILocation(line: 142, scope: !81)
!88 = !DILocation(line: 143, column: 9, scope: !81)
!89 = !DILocation(line: 143, scope: !81)
!90 = !DILocation(line: 145, column: 9, scope: !81)
!91 = !DILocation(line: 145, scope: !81)
!92 = !DILocation(line: 146, column: 9, scope: !81)
!93 = distinct !DISubprogram(name: "Lowerer.lower_unary", linkageName: "Lowerer.lower_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96}
!95 = !DILocalVariable(name: "operand", scope: !93, file: !1, line: 152, type: !7)
!96 = !DILocalVariable(name: "typ", scope: !93, file: !1, line: 153, type: !7)
!97 = !DILocation(line: 152, column: 9, scope: !93)
!98 = !DILocation(line: 152, scope: !93)
!99 = !DILocation(line: 153, column: 9, scope: !93)
!100 = !DILocation(line: 153, scope: !93)
!101 = !DILocation(line: 154, column: 9, scope: !93)
!102 = distinct !DISubprogram(name: "Lowerer.lower_call", linkageName: "Lowerer.lower_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106}
!104 = !DILocalVariable(name: "func", scope: !102, file: !1, line: 160, type: !7)
!105 = !DILocalVariable(name: "args", scope: !102, file: !1, line: 161, type: !7)
!106 = !DILocalVariable(name: "a", scope: !102, file: !1, line: 163, type: !7)
!107 = !DILocation(line: 160, column: 9, scope: !102)
!108 = !DILocation(line: 160, scope: !102)
!109 = !DILocation(line: 161, column: 9, scope: !102)
!110 = !DILocation(line: 161, scope: !102)
!111 = !DILocation(line: 162, column: 9, scope: !102)
!112 = !DILocation(line: 163, column: 13, scope: !102)
!113 = !DILocation(line: 163, scope: !102)
!114 = !DILocation(line: 166, column: 9, scope: !102)
!115 = distinct !DISubprogram(name: "Lowerer.lower_field", linkageName: "Lowerer.lower_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117}
!117 = !DILocalVariable(name: "obj", scope: !115, file: !1, line: 172, type: !7)
!118 = !DILocation(line: 172, column: 9, scope: !115)
!119 = !DILocation(line: 172, scope: !115)
!120 = !DILocation(line: 174, column: 9, scope: !115)
!121 = distinct !DISubprogram(name: "Lowerer.lower_index", linkageName: "Lowerer.lower_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124}
!123 = !DILocalVariable(name: "obj", scope: !121, file: !1, line: 181, type: !7)
!124 = !DILocalVariable(name: "idx", scope: !121, file: !1, line: 182, type: !7)
!125 = !DILocation(line: 181, column: 9, scope: !121)
!126 = !DILocation(line: 181, scope: !121)
!127 = !DILocation(line: 182, column: 9, scope: !121)
!128 = !DILocation(line: 182, scope: !121)
!129 = !DILocation(line: 183, column: 9, scope: !121)
!130 = distinct !DISubprogram(name: "Lowerer.lower_propagate", linkageName: "Lowerer.lower_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145}
!132 = !DILocalVariable(name: "inner", scope: !130, file: !1, line: 280, type: !7)
!133 = !DILocalVariable(name: "ok_id", scope: !130, file: !1, line: 281, type: !7)
!134 = !DILocalVariable(name: "err_id", scope: !130, file: !1, line: 282, type: !7)
!135 = !DILocalVariable(name: "ok_inner", scope: !130, file: !1, line: 285, type: !7)
!136 = !DILocalVariable(name: "ok_pat", scope: !130, file: !1, line: 287, type: !7)
!137 = !DILocalVariable(name: "ok_body", scope: !130, file: !1, line: 290, type: !7)
!138 = !DILocalVariable(name: "err_inner", scope: !130, file: !1, line: 293, type: !7)
!139 = !DILocalVariable(name: "err_pat", scope: !130, file: !1, line: 295, type: !7)
!140 = !DILocalVariable(name: "err_ref", scope: !130, file: !1, line: 299, type: !7)
!141 = !DILocalVariable(name: "err_args", scope: !130, file: !1, line: 300, type: !7)
!142 = !DILocalVariable(name: "err_wrap", scope: !130, file: !1, line: 302, type: !7)
!143 = !DILocalVariable(name: "err_stmts", scope: !130, file: !1, line: 306, type: !7)
!144 = !DILocalVariable(name: "err_body", scope: !130, file: !1, line: 310, type: !7)
!145 = !DILocalVariable(name: "arms", scope: !130, file: !1, line: 315, type: !7)
!146 = !DILocation(line: 268, column: 9, scope: !147)
!147 = distinct !DISubprogram(name: "Lowerer.lower_closure", linkageName: "Lowerer.lower_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152, !153, !154}
!149 = !DILocalVariable(name: "scope_depth", scope: !147, file: !1, line: 256, type: !7)
!150 = !DILocalVariable(name: "params", scope: !147, file: !1, line: 257, type: !7)
!151 = !DILocalVariable(name: "pid", scope: !147, file: !1, line: 259, type: !7)
!152 = !DILocalVariable(name: "pname", scope: !147, file: !1, line: 260, type: !7)
!153 = !DILocalVariable(name: "ppos", scope: !147, file: !1, line: 261, type: !7)
!154 = !DILocalVariable(name: "body", scope: !147, file: !1, line: 265, type: !7)
!155 = !DILocation(line: 280, column: 9, scope: !130)
!156 = !DILocation(line: 280, scope: !130)
!157 = !DILocation(line: 281, column: 9, scope: !130)
!158 = !DILocation(line: 281, scope: !130)
!159 = !DILocation(line: 282, column: 9, scope: !130)
!160 = !DILocation(line: 282, scope: !130)
!161 = !DILocation(line: 285, column: 9, scope: !130)
!162 = !DILocation(line: 285, scope: !130)
!163 = !DILocation(line: 287, column: 9, scope: !130)
!164 = !DILocation(line: 287, scope: !130)
!165 = !DILocation(line: 290, column: 9, scope: !130)
!166 = !DILocation(line: 290, scope: !130)
!167 = !DILocation(line: 293, column: 9, scope: !130)
!168 = !DILocation(line: 293, scope: !130)
!169 = !DILocation(line: 295, column: 9, scope: !130)
!170 = !DILocation(line: 295, scope: !130)
!171 = !DILocation(line: 299, column: 9, scope: !130)
!172 = !DILocation(line: 299, scope: !130)
!173 = !DILocation(line: 300, column: 9, scope: !130)
!174 = !DILocation(line: 300, scope: !130)
!175 = !DILocation(line: 302, column: 9, scope: !130)
!176 = !DILocation(line: 302, scope: !130)
!177 = !DILocation(line: 306, column: 9, scope: !130)
!178 = !DILocation(line: 306, scope: !130)
!179 = !DILocation(line: 310, column: 9, scope: !130)
!180 = !DILocation(line: 310, scope: !130)
!181 = !DILocation(line: 315, column: 9, scope: !130)
!182 = !DILocation(line: 315, scope: !130)
!183 = !DILocation(line: 319, column: 9, scope: !130)
!184 = distinct !DISubprogram(name: "Lowerer.lower_fallback", linkageName: "Lowerer.lower_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186, !187}
!186 = !DILocalVariable(name: "inner", scope: !184, file: !1, line: 325, type: !7)
!187 = !DILocalVariable(name: "default_expr", scope: !184, file: !1, line: 326, type: !7)
!188 = !DILocation(line: 325, column: 9, scope: !184)
!189 = !DILocation(line: 325, scope: !184)
!190 = !DILocation(line: 326, column: 9, scope: !184)
!191 = !DILocation(line: 326, scope: !184)
!192 = !DILocation(line: 330, column: 13, scope: !184)
!193 = !DILocation(line: 333, column: 9, scope: !184)
!194 = distinct !DISubprogram(name: "Lowerer.lower_struct_lit", linkageName: "Lowerer.lower_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !195)
!195 = !{!196, !197, !198, !199, !200}
!196 = !DILocalVariable(name: "fields", scope: !194, file: !1, line: 189, type: !7)
!197 = !DILocalVariable(name: "fi_val", scope: !194, file: !1, line: 191, type: !7)
!198 = !DILocalVariable(name: "val", scope: !194, file: !1, line: 192, type: !7)
!199 = !DILocalVariable(name: "fi_name", scope: !194, file: !1, line: 193, type: !7)
!200 = !DILocalVariable(name: "fi_pos", scope: !194, file: !1, line: 194, type: !7)
!201 = !DILocation(line: 189, column: 9, scope: !194)
!202 = !DILocation(line: 189, scope: !194)
!203 = !DILocation(line: 190, column: 9, scope: !194)
!204 = !DILocation(line: 191, column: 13, scope: !194)
!205 = !DILocation(line: 191, scope: !194)
!206 = !DILocation(line: 192, column: 13, scope: !194)
!207 = !DILocation(line: 192, scope: !194)
!208 = !DILocation(line: 193, column: 13, scope: !194)
!209 = !DILocation(line: 193, scope: !194)
!210 = !DILocation(line: 194, column: 13, scope: !194)
!211 = !DILocation(line: 194, scope: !194)
!212 = !DILocation(line: 204, column: 9, scope: !194)
!213 = distinct !DISubprogram(name: "Lowerer.lower_array_lit", linkageName: "Lowerer.lower_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216}
!215 = !DILocalVariable(name: "elems", scope: !213, file: !1, line: 210, type: !7)
!216 = !DILocalVariable(name: "el", scope: !213, file: !1, line: 212, type: !7)
!217 = !DILocation(line: 210, column: 9, scope: !213)
!218 = !DILocation(line: 210, scope: !213)
!219 = !DILocation(line: 211, column: 9, scope: !213)
!220 = !DILocation(line: 212, column: 13, scope: !213)
!221 = !DILocation(line: 212, scope: !213)
!222 = !DILocation(line: 215, column: 9, scope: !213)
!223 = distinct !DISubprogram(name: "Lowerer.lower_if", linkageName: "Lowerer.lower_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225, !226, !227, !228}
!225 = !DILocalVariable(name: "cond", scope: !223, file: !1, line: 221, type: !7)
!226 = !DILocalVariable(name: "then_blk", scope: !223, file: !1, line: 222, type: !7)
!227 = !DILocalVariable(name: "else_br", scope: !223, file: !1, line: 223, type: !7)
!228 = !DILocalVariable(name: "lowered", scope: !223, file: !1, line: 226, type: !7)
!229 = !DILocation(line: 221, column: 9, scope: !223)
!230 = !DILocation(line: 221, scope: !223)
!231 = !DILocation(line: 222, column: 9, scope: !223)
!232 = !DILocation(line: 222, scope: !223)
!233 = !DILocation(line: 223, column: 9, scope: !223)
!234 = !DILocation(line: 223, scope: !223)
!235 = !DILocation(line: 227, column: 25, scope: !223)
!236 = !DILocation(line: 231, column: 9, scope: !223)
!237 = !DILocation(line: 226, column: 17, scope: !223)
!238 = !DILocation(line: 226, scope: !223)
!239 = distinct !DISubprogram(name: "Lowerer.lower_match", linkageName: "Lowerer.lower_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !240)
!240 = !{!241, !242, !243, !244, !245, !246, !247, !248}
!241 = !DILocalVariable(name: "subject", scope: !239, file: !1, line: 238, type: !7)
!242 = !DILocalVariable(name: "arms", scope: !239, file: !1, line: 239, type: !7)
!243 = !DILocalVariable(name: "arm_depth", scope: !239, file: !1, line: 241, type: !7)
!244 = !DILocalVariable(name: "arm_pat", scope: !239, file: !1, line: 242, type: !7)
!245 = !DILocalVariable(name: "pat", scope: !239, file: !1, line: 243, type: !7)
!246 = !DILocalVariable(name: "arm_body", scope: !239, file: !1, line: 244, type: !7)
!247 = !DILocalVariable(name: "body", scope: !239, file: !1, line: 245, type: !7)
!248 = !DILocalVariable(name: "arm_pos", scope: !239, file: !1, line: 246, type: !7)
!249 = !DILocation(line: 238, column: 9, scope: !239)
!250 = !DILocation(line: 238, scope: !239)
!251 = !DILocation(line: 239, column: 9, scope: !239)
!252 = !DILocation(line: 239, scope: !239)
!253 = !DILocation(line: 240, column: 9, scope: !239)
!254 = !DILocation(line: 241, column: 13, scope: !239)
!255 = !DILocation(line: 241, scope: !239)
!256 = !DILocation(line: 242, column: 13, scope: !239)
!257 = !DILocation(line: 242, scope: !239)
!258 = !DILocation(line: 243, column: 13, scope: !239)
!259 = !DILocation(line: 243, scope: !239)
!260 = !DILocation(line: 244, column: 13, scope: !239)
!261 = !DILocation(line: 244, scope: !239)
!262 = !DILocation(line: 245, column: 13, scope: !239)
!263 = !DILocation(line: 245, scope: !239)
!264 = !DILocation(line: 246, column: 13, scope: !239)
!265 = !DILocation(line: 246, scope: !239)
!266 = !DILocation(line: 250, column: 9, scope: !239)
!267 = distinct !DISubprogram(name: "Lowerer.lower_range", linkageName: "Lowerer.lower_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !268)
!268 = !{!269, !270}
!269 = !DILocalVariable(name: "start", scope: !267, file: !1, line: 393, type: !7)
!270 = !DILocalVariable(name: "end", scope: !267, file: !1, line: 394, type: !7)
!271 = !DILocation(line: 381, column: 9, scope: !272)
!272 = distinct !DISubprogram(name: "Lowerer.build_result_fallback_match", linkageName: "Lowerer.build_result_fallback_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !273)
!273 = !{!274, !275, !276, !277, !278, !279}
!274 = !DILocalVariable(name: "ok_id", scope: !272, file: !1, line: 362, type: !7)
!275 = !DILocalVariable(name: "ok_inner", scope: !272, file: !1, line: 365, type: !7)
!276 = !DILocalVariable(name: "ok_pat", scope: !272, file: !1, line: 367, type: !7)
!277 = !DILocalVariable(name: "ok_body", scope: !272, file: !1, line: 370, type: !7)
!278 = !DILocalVariable(name: "err_pat", scope: !272, file: !1, line: 373, type: !7)
!279 = !DILocalVariable(name: "arms", scope: !272, file: !1, line: 377, type: !7)
!280 = !DILocation(line: 393, column: 9, scope: !267)
!281 = !DILocation(line: 393, scope: !267)
!282 = !DILocation(line: 394, column: 9, scope: !267)
!283 = !DILocation(line: 394, scope: !267)
!284 = !DILocation(line: 395, column: 9, scope: !267)
!285 = !DILocation(line: 256, column: 9, scope: !147)
!286 = !DILocation(line: 256, scope: !147)
!287 = !DILocation(line: 257, column: 9, scope: !147)
!288 = !DILocation(line: 257, scope: !147)
!289 = !DILocation(line: 258, column: 9, scope: !147)
!290 = !DILocation(line: 259, column: 13, scope: !147)
!291 = !DILocation(line: 259, scope: !147)
!292 = !DILocation(line: 260, column: 13, scope: !147)
!293 = !DILocation(line: 260, scope: !147)
!294 = !DILocation(line: 261, column: 13, scope: !147)
!295 = !DILocation(line: 261, scope: !147)
!296 = !DILocation(line: 265, column: 9, scope: !147)
!297 = !DILocation(line: 265, scope: !147)
!298 = distinct !DISubprogram(name: "Lowerer.lower_pattern", linkageName: "Lowerer.lower_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !299)
!299 = !{!300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311}
!300 = !DILocalVariable(name: "id", scope: !298, file: !1, line: 412, type: !7)
!301 = !DILocalVariable(name: "val", scope: !298, file: !1, line: 417, type: !7)
!302 = !DILocalVariable(name: "lit", scope: !298, file: !1, line: 418, type: !7)
!303 = !DILocalVariable(name: "val", scope: !298, file: !1, line: 422, type: !7)
!304 = !DILocalVariable(name: "lit", scope: !298, file: !1, line: 423, type: !7)
!305 = !DILocalVariable(name: "lit", scope: !298, file: !1, line: 427, type: !7)
!306 = !DILocalVariable(name: "lit", scope: !298, file: !1, line: 431, type: !7)
!307 = !DILocalVariable(name: "start", scope: !298, file: !1, line: 445, type: !7)
!308 = !DILocalVariable(name: "end", scope: !298, file: !1, line: 446, type: !7)
!309 = !DILocalVariable(name: "range_expr", scope: !298, file: !1, line: 448, type: !7)
!310 = !DILocalVariable(name: "expr", scope: !298, file: !1, line: 455, type: !7)
!311 = !DILocalVariable(name: "pos", scope: !298, file: !1, line: 456, type: !7)
!312 = !DILocation(line: 457, column: 17, scope: !298)
!313 = !DILocation(line: 414, column: 17, scope: !298)
!314 = !DILocation(line: 409, column: 21, scope: !298)
!315 = !DILocation(line: 412, column: 17, scope: !298)
!316 = !DILocation(line: 412, scope: !298)
!317 = !DILocation(line: 417, column: 17, scope: !298)
!318 = !DILocation(line: 417, scope: !298)
!319 = !DILocation(line: 418, column: 17, scope: !298)
!320 = !DILocation(line: 418, scope: !298)
!321 = !DILocation(line: 419, column: 17, scope: !298)
!322 = !DILocation(line: 422, column: 17, scope: !298)
!323 = !DILocation(line: 422, scope: !298)
!324 = !DILocation(line: 423, column: 17, scope: !298)
!325 = !DILocation(line: 423, scope: !298)
!326 = !DILocation(line: 424, column: 17, scope: !298)
!327 = !DILocation(line: 427, column: 17, scope: !298)
!328 = !DILocation(line: 427, scope: !298)
!329 = !DILocation(line: 428, column: 17, scope: !298)
!330 = !DILocation(line: 431, column: 17, scope: !298)
!331 = !DILocation(line: 431, scope: !298)
!332 = !DILocation(line: 432, column: 17, scope: !298)
!333 = !DILocation(line: 437, column: 17, scope: !298)
!334 = !DILocation(line: 441, column: 17, scope: !298)
!335 = !DILocation(line: 445, column: 17, scope: !298)
!336 = !DILocation(line: 445, scope: !298)
!337 = !DILocation(line: 446, column: 17, scope: !298)
!338 = !DILocation(line: 446, scope: !298)
!339 = !DILocation(line: 448, column: 17, scope: !298)
!340 = !DILocation(line: 448, scope: !298)
!341 = !DILocation(line: 451, column: 17, scope: !298)
!342 = !DILocation(line: 455, column: 17, scope: !298)
!343 = !DILocation(line: 455, scope: !298)
!344 = !DILocation(line: 456, column: 17, scope: !298)
!345 = !DILocation(line: 456, scope: !298)
!346 = distinct !DISubprogram(name: "Lowerer.build_option_match", linkageName: "Lowerer.build_option_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !347)
!347 = !{!348, !349, !350, !351, !352, !353}
!348 = !DILocalVariable(name: "val_id", scope: !346, file: !1, line: 337, type: !7)
!349 = !DILocalVariable(name: "some_inner", scope: !346, file: !1, line: 340, type: !7)
!350 = !DILocalVariable(name: "some_pat", scope: !346, file: !1, line: 342, type: !7)
!351 = !DILocalVariable(name: "some_body", scope: !346, file: !1, line: 345, type: !7)
!352 = !DILocalVariable(name: "none_pat", scope: !346, file: !1, line: 348, type: !7)
!353 = !DILocalVariable(name: "arms", scope: !346, file: !1, line: 352, type: !7)
!354 = !DILocation(line: 337, column: 9, scope: !346)
!355 = !DILocation(line: 337, scope: !346)
!356 = !DILocation(line: 340, column: 9, scope: !346)
!357 = !DILocation(line: 340, scope: !346)
!358 = !DILocation(line: 342, column: 9, scope: !346)
!359 = !DILocation(line: 342, scope: !346)
!360 = !DILocation(line: 345, column: 9, scope: !346)
!361 = !DILocation(line: 345, scope: !346)
!362 = !DILocation(line: 348, column: 9, scope: !346)
!363 = !DILocation(line: 348, scope: !346)
!364 = !DILocation(line: 352, column: 9, scope: !346)
!365 = !DILocation(line: 352, scope: !346)
!366 = !DILocation(line: 356, column: 9, scope: !346)
!367 = !DILocation(line: 362, column: 9, scope: !272)
!368 = !DILocation(line: 362, scope: !272)
!369 = !DILocation(line: 365, column: 9, scope: !272)
!370 = !DILocation(line: 365, scope: !272)
!371 = !DILocation(line: 367, column: 9, scope: !272)
!372 = !DILocation(line: 367, scope: !272)
!373 = !DILocation(line: 370, column: 9, scope: !272)
!374 = !DILocation(line: 370, scope: !272)
!375 = !DILocation(line: 373, column: 9, scope: !272)
!376 = !DILocation(line: 373, scope: !272)
!377 = !DILocation(line: 377, column: 9, scope: !272)
!378 = !DILocation(line: 377, scope: !272)
!379 = distinct !DISubprogram(name: "Lowerer.lower_variant_pattern", linkageName: "Lowerer.lower_variant_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !380)
!380 = !{!381, !382, !383, !384, !385}
!381 = !DILocalVariable(name: "enum_name", scope: !379, file: !1, line: 465, type: !7)
!382 = !DILocalVariable(name: "variant_name", scope: !379, file: !1, line: 466, type: !7)
!383 = !DILocalVariable(name: "pos", scope: !379, file: !1, line: 467, type: !7)
!384 = !DILocalVariable(name: "inner", scope: !379, file: !1, line: 489, type: !7)
!385 = !DILocalVariable(name: "arg", scope: !379, file: !1, line: 491, type: !7)
!386 = !DILocation(line: 465, column: 9, scope: !379)
!387 = !DILocation(line: 465, scope: !379)
!388 = !DILocation(line: 466, column: 9, scope: !379)
!389 = !DILocation(line: 466, scope: !379)
!390 = !DILocation(line: 467, column: 9, scope: !379)
!391 = !DILocation(line: 467, scope: !379)
!392 = !DILocation(line: 485, column: 30, scope: !379)
!393 = !DILocation(line: 489, column: 9, scope: !379)
!394 = !DILocation(line: 489, scope: !379)
!395 = !DILocation(line: 490, column: 9, scope: !379)
!396 = !DILocation(line: 471, column: 30, scope: !379)
!397 = !DILocation(line: 472, column: 21, scope: !379)
!398 = !DILocation(line: 475, column: 38, scope: !379)
!399 = !DILocation(line: 474, column: 51, scope: !379)
!400 = !DILocation(line: 480, column: 30, scope: !379)
!401 = !DILocation(line: 481, column: 21, scope: !379)
!402 = !DILocation(line: 484, column: 27, scope: !379)
!403 = !DILocation(line: 491, column: 13, scope: !379)
!404 = !DILocation(line: 491, scope: !379)
!405 = !DILocation(line: 495, column: 9, scope: !379)
!406 = distinct !DISubprogram(name: "Lowerer.lower_field_pattern", linkageName: "Lowerer.lower_field_pattern", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !407)
!407 = !{!408}
!408 = !DILocalVariable(name: "enum_name", scope: !406, file: !1, line: 502, type: !7)
!409 = !DILocation(line: 502, column: 9, scope: !406)
!410 = !DILocation(line: 502, scope: !406)
!411 = !DILocation(line: 505, column: 30, scope: !406)
!412 = !DILocation(line: 507, column: 9, scope: !406)
!413 = !DILocation(line: 504, column: 43, scope: !406)
!414 = distinct !DISubprogram(name: "pattern_pos", linkageName: "pattern_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!415 = !DILocation(line: 543, column: 27, scope: !414)
!416 = !DILocation(line: 518, column: 28, scope: !414)
!417 = !DILocation(line: 519, column: 29, scope: !414)
!418 = !DILocation(line: 520, column: 31, scope: !414)
!419 = !DILocation(line: 521, column: 32, scope: !414)
!420 = !DILocation(line: 522, column: 30, scope: !414)
!421 = !DILocation(line: 523, column: 29, scope: !414)
!422 = !DILocation(line: 524, column: 28, scope: !414)
!423 = !DILocation(line: 525, column: 27, scope: !414)
!424 = !DILocation(line: 526, column: 28, scope: !414)
!425 = !DILocation(line: 527, column: 28, scope: !414)
!426 = !DILocation(line: 528, column: 32, scope: !414)
!427 = !DILocation(line: 529, column: 31, scope: !414)
!428 = !DILocation(line: 530, column: 36, scope: !414)
!429 = !DILocation(line: 531, column: 35, scope: !414)
!430 = !DILocation(line: 532, column: 25, scope: !414)
!431 = !DILocation(line: 533, column: 28, scope: !414)
!432 = !DILocation(line: 534, column: 28, scope: !414)
!433 = !DILocation(line: 535, column: 29, scope: !414)
!434 = !DILocation(line: 536, column: 28, scope: !414)
!435 = !DILocation(line: 537, column: 30, scope: !414)
!436 = !DILocation(line: 538, column: 28, scope: !414)
!437 = !DILocation(line: 539, column: 31, scope: !414)
!438 = !DILocation(line: 540, column: 29, scope: !414)
!439 = !DILocation(line: 541, column: 28, scope: !414)
!440 = !DILocation(line: 542, column: 32, scope: !414)
!441 = distinct !DISubprogram(name: "block_lb_pos", linkageName: "block_lb_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!442 = !DILocation(line: 549, column: 5, scope: !441)

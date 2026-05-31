; ModuleID = 'bootstrap/stage2/src/codegen/codegen_debug.vl'
source_filename = "bootstrap/stage2/src/codegen/codegen_debug.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @vela_di_create_debug_location(i64, i64, i64, i64)

declare i64 @vela_di_set_location(i64, i64)

declare i64 @vela_di_clear_location(i64)

declare i64 @vela_di_create_auto_variable(i64, i64, i64, i64, i64)

declare i64 @vela_di_insert_declare(i64, i64, i64, i64, i64)

declare i64 @vela_di_finalize(i64)

declare i64 @LLVMGetInsertBlock(i64)

define i64 @set_debug_loc(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %line = alloca i64, align 8
  store i64 %1, ptr %line, align 8
  %col = alloca i64, align 8
  store i64 %2, ptr %col, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !tbaa !8
  %s.ptr = inttoptr i64 %ctx1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64
  %enable_debug = load i64, ptr %field, align 8
  %and.l = trunc i64 %enable_debug to i1
  br i1 %and.l, label %and.rhs, label %and.merge

and.rhs:                                          ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !tbaa !8
  %s.ptr3 = inttoptr i64 %ctx2 to ptr
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 63
  %di_scope = load i64, ptr %field4, align 8
  %ne = icmp ne i64 %di_scope, 0
  %ne.i64 = zext i1 %ne to i64
  %and.r = trunc i64 %ne.i64 to i1
  br label %and.merge

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %ne.i64, %and.rhs ]
  %cond = trunc i64 %and to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %and.merge
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !12
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !12
  %llvm_ctx = load i64, ptr %field7, align 8, !dbg !12
  %line8 = load i64, ptr %line, align 8, !dbg !12, !tbaa !8
  %col9 = load i64, ptr %col, align 8, !dbg !12, !tbaa !8
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !12
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 63, !dbg !12
  %di_scope13 = load i64, ptr %field12, align 8, !dbg !12
  %call = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line8, i64 %col9, i64 %di_scope13), !dbg !12
  %loc = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %loc, align 8, !dbg !12
    #dbg_declare(ptr %loc, !6, !DIExpression(), !13)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %s.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !12
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !12
  %builder = load i64, ptr %field16, align 8, !dbg !12
  %call17 = call i64 @vela_di_set_location(i64 %builder, i64 %call), !dbg !12
  br label %merge, !dbg !12

else:                                             ; preds = %and.merge
  br label %merge, !dbg !12

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call17, %then ], [ 0, %else ], !dbg !12
  ret i64 %ifval, !dbg !12
}

define i64 @clear_debug_loc(i64 %0) !dbg !14 {
entry:
  %ctx = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %ctx, align 8, !dbg !12
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !12
  %enable_debug = load i64, ptr %field, align 8, !dbg !12
  %cond = trunc i64 %enable_debug to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !12
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !12
  %builder = load i64, ptr %field4, align 8, !dbg !12
  %call = call i64 @vela_di_clear_location(i64 %builder), !dbg !12
  br label %merge, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !12
  ret i64 %ifval, !dbg !12
}

define i64 @emit_var_debug(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !15 {
entry:
  %ctx = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %ctx, align 8, !dbg !12
  %name = alloca i64, align 8, !dbg !12
  store i64 %1, ptr %name, align 8, !dbg !12
  %alloca = alloca i64, align 8, !dbg !12
  store i64 %2, ptr %alloca, align 8, !dbg !12
  %line = alloca i64, align 8, !dbg !12
  store i64 %3, ptr %line, align 8, !dbg !12
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !12
  %enable_debug = load i64, ptr %field, align 8, !dbg !12
  %not.cmp = icmp eq i64 %enable_debug, 0, !dbg !12
  %not = zext i1 %not.cmp to i64, !dbg !12
  %cond = trunc i64 %not to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i64 0, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !20, !tbaa !8
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !20
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 63, !dbg !20
  %di_scope = load i64, ptr %field4, align 8, !dbg !20
  %eq = icmp eq i64 %di_scope, 0, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond5, label %then6, label %else7, !dbg !20

then6:                                            ; preds = %merge
  ret i64 0, !dbg !21

else7:                                            ; preds = %merge
  br label %merge8, !dbg !21

merge8:                                           ; preds = %else7
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !8
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !22
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 60, !dbg !22
  %di_builder = load i64, ptr %field11, align 8, !dbg !22
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !8
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !22
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 63, !dbg !22
  %di_scope15 = load i64, ptr %field14, align 8, !dbg !22
  %name16 = load i64, ptr %name, align 8, !dbg !22, !tbaa !8
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !8
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !22
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 66, !dbg !22
  %di_type_i64 = load i64, ptr %field19, align 8, !dbg !22
  %line20 = load i64, ptr %line, align 8, !dbg !22, !tbaa !8
  %call = call i64 @vela_di_create_auto_variable(i64 %di_builder, i64 %di_scope15, i64 %name16, i64 %di_type_i64, i64 %line20), !dbg !22
  %di_var = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %di_var, align 8, !dbg !22
    #dbg_declare(ptr %di_var, !17, !DIExpression(), !23)
  %eq21 = icmp eq i64 %call, 0, !dbg !22
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !22
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !22
  br i1 %cond23, label %then24, label %else25, !dbg !22

then24:                                           ; preds = %merge8
  ret i64 0, !dbg !24

else25:                                           ; preds = %merge8
  br label %merge26, !dbg !24

merge26:                                          ; preds = %else25
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !25, !tbaa !8
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !25
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !25
  %llvm_ctx = load i64, ptr %field29, align 8, !dbg !25
  %line30 = load i64, ptr %line, align 8, !dbg !25, !tbaa !8
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !25, !tbaa !8
  %s.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !25
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 63, !dbg !25
  %di_scope34 = load i64, ptr %field33, align 8, !dbg !25
  %call35 = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line30, i64 0, i64 %di_scope34), !dbg !25
  %loc = alloca i64, align 8, !dbg !25
  store i64 %call35, ptr %loc, align 8, !dbg !25
    #dbg_declare(ptr %loc, !18, !DIExpression(), !26)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !8
  %s.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !27
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 2, !dbg !27
  %builder = load i64, ptr %field38, align 8, !dbg !27
  %call39 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !27
  %bb = alloca i64, align 8, !dbg !27
  store i64 %call39, ptr %bb, align 8, !dbg !27
    #dbg_declare(ptr %bb, !19, !DIExpression(), !28)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !8
  %s.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !27
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 60, !dbg !27
  %di_builder43 = load i64, ptr %field42, align 8, !dbg !27
  %alloca44 = load i64, ptr %alloca, align 8, !dbg !27, !tbaa !8
  %call45 = call i64 @vela_di_insert_declare(i64 %di_builder43, i64 %alloca44, i64 %call, i64 %call35, i64 %call39), !dbg !27
  ret i64 %call45, !dbg !27
}

define i64 @finalize_debug(i64 %0) !dbg !29 {
entry:
  %ctx = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %ctx, align 8, !dbg !27
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !8
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !27
  %enable_debug = load i64, ptr %field, align 8, !dbg !27
  %and.l = trunc i64 %enable_debug to i1, !dbg !27
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !27

and.rhs:                                          ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !8
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !27
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 65, !dbg !27
  %di_finalized = load i64, ptr %field4, align 8, !dbg !27
  %not.cmp = icmp eq i64 %di_finalized, 0, !dbg !27
  %not = zext i1 %not.cmp to i64, !dbg !27
  %and.r = trunc i64 %not to i1, !dbg !27
  br label %and.merge, !dbg !27

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %not, %and.rhs ], !dbg !27
  %cond = trunc i64 %and to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %and.merge
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !8
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !27
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 60, !dbg !27
  %di_builder = load i64, ptr %field7, align 8, !dbg !27
  %call = call i64 @vela_di_finalize(i64 %di_builder), !dbg !27
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !8
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !30
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 65, !dbg !30
  store i64 1, ptr %field10, align 8, !dbg !30
  br label %merge, !dbg !30

else:                                             ; preds = %and.merge
  br label %merge, !dbg !30

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !30
  ret i64 %ifval, !dbg !30
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen_debug.vl", directory: ".")
!2 = distinct !DISubprogram(name: "set_debug_loc", linkageName: "set_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "loc", scope: !2, file: !1, line: 26, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 26, column: 9, scope: !2)
!13 = !DILocation(line: 26, scope: !2)
!14 = distinct !DISubprogram(name: "clear_debug_loc", linkageName: "clear_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = distinct !DISubprogram(name: "emit_var_debug", linkageName: "emit_var_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17, !18, !19}
!17 = !DILocalVariable(name: "di_var", scope: !15, file: !1, line: 44, type: !7)
!18 = !DILocalVariable(name: "loc", scope: !15, file: !1, line: 46, type: !7)
!19 = !DILocalVariable(name: "bb", scope: !15, file: !1, line: 47, type: !7)
!20 = !DILocation(line: 42, column: 31, scope: !15)
!21 = !DILocation(line: 43, column: 28, scope: !15)
!22 = !DILocation(line: 44, column: 5, scope: !15)
!23 = !DILocation(line: 44, scope: !15)
!24 = !DILocation(line: 45, column: 22, scope: !15)
!25 = !DILocation(line: 46, column: 5, scope: !15)
!26 = !DILocation(line: 46, scope: !15)
!27 = !DILocation(line: 47, column: 5, scope: !15)
!28 = !DILocation(line: 47, scope: !15)
!29 = distinct !DISubprogram(name: "finalize_debug", linkageName: "finalize_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 56, column: 26, scope: !29)

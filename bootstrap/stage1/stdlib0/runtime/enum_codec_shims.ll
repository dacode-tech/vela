; runtime/enum_codec_shims.ll — decode packed enum payload/tag values
; and provide GEP-based field access for AST types used by codegen.

; target datalayout removed — LLC infers from host target

; AST struct layouts (must match stage0 codegen output)
%FnDecl = type { i1, i64, ptr, i64, i64, i64, i64, i1, i64, i64, i64 }
%Param = type { ptr, i64, i64, i64 }
%EnumDecl = type { i1, i64, ptr, i64, i64 }
%StructDecl = type { i1, i64, ptr, i64, i64, i64, i64 }
%VariantDecl = type { ptr, i64, i64 }
%List = type { ptr, i64, i64 }
%FieldDecl = type { ptr, i64, i64, i64 }
%ImplDecl = type { i64, i64, ptr, i64, i64, i64 }
%MatchExpr = type { i64, i64, i64 }
%MatchArm = type { i64, i64, i64 }
%CallExpr = type { i64, i64, i64, i64, i64 }
%FieldExprS = type { i64, ptr, i64 }
%IdentExpr = type { ptr, i64 }
%RefTypeExpr = type { i64, i64, i64 }
%LocalVar = type { ptr, ptr, i1 }
%LocalBinding = type { ptr, i64 }
%EmitScope = type { i64, i64 }

declare i64 @Option.Some()
declare i64 @Option.None()
declare i64 @List.push(i64, ptr)
declare i1 @__vela_ident_eq(ptr, ptr)
declare ptr @malloc(i64)

; --- Emitter/EmitScope helper shims ---

define i64 @__emitscope_lookup(i64 %scope_raw, ptr %name) {
entry:
  %is_zero = icmp eq i64 %scope_raw, 0
  br i1 %is_zero, label %none, label %scan

scan:
  %scope = inttoptr i64 %scope_raw to ptr
  %vars_gep = getelementptr %EmitScope, ptr %scope, i32 0, i32 1
  %vars = load i64, ptr %vars_gep
  %len = call i64 @__list_len(i64 %vars)
  %i = alloca i64
  store i64 %len, ptr %i
  br label %loop.cond

loop.cond:
  %cur = load i64, ptr %i
  %more = icmp sgt i64 %cur, 0
  br i1 %more, label %loop.body, label %check_parent

loop.body:
  %cur2 = load i64, ptr %i
  %next = sub i64 %cur2, 1
  store i64 %next, ptr %i
  %binding = call i64 @__list_get(i64 %vars, i64 %next)
  %binding_name = call ptr @__localbinding_name(i64 %binding)
  %same = call i1 @__vela_ident_eq(ptr %binding_name, ptr %name)
  br i1 %same, label %found, label %loop.cond

found:
  %binding_value = call i64 @__localbinding_value(i64 %binding)
  ret i64 %binding_value

check_parent:
  %parent_gep = getelementptr %EmitScope, ptr %scope, i32 0, i32 0
  %parent_opt = load i64, ptr %parent_gep
  %parent_tag = call i64 @__enum_tag(i64 %parent_opt)
  %some_tag = call i64 @Option.Some()
  %has_parent = icmp eq i64 %parent_tag, %some_tag
  br i1 %has_parent, label %recurse, label %none

recurse:
  %parent_raw = call i64 @__enum_payload(i64 %parent_opt)
  %parent_val = call i64 @__emitscope_lookup(i64 %parent_raw, ptr %name)
  ret i64 %parent_val

none:
  ret i64 0
}

define void @__emitscope_bind_parts(i64 %scope_raw, ptr %name, ptr %reg, ptr %ll_type, i1 %mutable) {
entry:
  %scope = inttoptr i64 %scope_raw to ptr
  %lv = call ptr @malloc(i64 24)
  %lv_reg = getelementptr %LocalVar, ptr %lv, i32 0, i32 0
  store ptr %reg, ptr %lv_reg
  %lv_type = getelementptr %LocalVar, ptr %lv, i32 0, i32 1
  store ptr %ll_type, ptr %lv_type
  %lv_mut = getelementptr %LocalVar, ptr %lv, i32 0, i32 2
  store i1 %mutable, ptr %lv_mut

  %binding = call ptr @malloc(i64 16)
  %binding_name_gep = getelementptr %LocalBinding, ptr %binding, i32 0, i32 0
  store ptr %name, ptr %binding_name_gep
  %binding_value_gep = getelementptr %LocalBinding, ptr %binding, i32 0, i32 1
  %lv_raw = ptrtoint ptr %lv to i64
  store i64 %lv_raw, ptr %binding_value_gep

  %vars_gep = getelementptr %EmitScope, ptr %scope, i32 0, i32 1
  %vars = load i64, ptr %vars_gep
  %ignored = call i64 @List.push(i64 %vars, ptr %binding)
  ret void
}

; --- Enum tag/payload extraction ---

define i64 @__decl_tag(i64 %d) {
entry:
  %tag = and i64 %d, 255
  ret i64 %tag
}

define i64 @__decl_payload(i64 %d) {
entry:
  %p = lshr i64 %d, 8
  ret i64 %p
}

; Generic enum tag/payload (works for any enum with tag-in-low-bits encoding)
define i64 @__enum_tag(i64 %d) {
entry:
  %tag = and i64 %d, 255
  ret i64 %tag
}

define i64 @__enum_payload(i64 %d) {
entry:
  %p = lshr i64 %d, 8
  ret i64 %p
}

; --- Decl payload casts ---

define i64 @__as_fndecl(i64 %raw) {
entry:
  ret i64 %raw
}

define i64 @__as_structdecl(i64 %raw) {
entry:
  ret i64 %raw
}

define i64 @__as_enumdecl(i64 %raw) {
entry:
  ret i64 %raw
}

define i64 @__as_impldecl(i64 %raw) {
entry:
  ret i64 %raw
}

; --- FnDecl field access ---

define ptr @__fndecl_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FnDecl, ptr %ptr, i32 0, i32 2
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__fndecl_params(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FnDecl, ptr %ptr, i32 0, i32 4
  %v = load i64, ptr %gep
  ret i64 %v
}

define i1 @__fndecl_has_body(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FnDecl, ptr %ptr, i32 0, i32 7
  %v = load i1, ptr %gep
  ret i1 %v
}

define i64 @__fndecl_body_block(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FnDecl, ptr %ptr, i32 0, i32 8
  %v = load i64, ptr %gep
  ret i64 %v
}

define ptr @__param_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %Param, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__param_type_expr(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %Param, ptr %ptr, i32 0, i32 2
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- StructDecl field access ---

define ptr @__structdecl_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %StructDecl, ptr %ptr, i32 0, i32 2
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__structdecl_fields(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %StructDecl, ptr %ptr, i32 0, i32 4
  %v = load i64, ptr %gep
  ret i64 %v
}

define i64 @__struct_methods(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %StructDecl, ptr %ptr, i32 0, i32 5
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- EnumDecl field access ---

define ptr @__enumdecl_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %EnumDecl, ptr %ptr, i32 0, i32 2
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__enumdecl_variants(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %EnumDecl, ptr %ptr, i32 0, i32 4
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- ImplDecl field access ---

define ptr @__impldecl_type_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %ImplDecl, ptr %ptr, i32 0, i32 2
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__impl_methods(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %ImplDecl, ptr %ptr, i32 0, i32 5
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- VariantDecl field access ---

define ptr @__variantdecl_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %VariantDecl, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__variantdecl_types(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %VariantDecl, ptr %ptr, i32 0, i32 2
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- FieldDecl field access ---

define ptr @__fielddecl_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FieldDecl, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__fielddecl_type_expr(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FieldDecl, ptr %ptr, i32 0, i32 2
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- MatchExpr field access ---

define i64 @__matchexpr_subject(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %MatchExpr, ptr %ptr, i32 0, i32 1
  %v = load i64, ptr %gep
  ret i64 %v
}

define i64 @__matchexpr_arms(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %MatchExpr, ptr %ptr, i32 0, i32 2
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- MatchArm field access ---

define i64 @__matcharm_pattern(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %MatchArm, ptr %ptr, i32 0, i32 0
  %v = load i64, ptr %gep
  ret i64 %v
}

define i64 @__matcharm_body(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %MatchArm, ptr %ptr, i32 0, i32 2
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- CallExpr field access ---

define i64 @__callexpr_func(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %CallExpr, ptr %ptr, i32 0, i32 0
  %v = load i64, ptr %gep
  ret i64 %v
}

define i64 @__callexpr_args(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %CallExpr, ptr %ptr, i32 0, i32 2
  %v = load i64, ptr %gep
  ret i64 %v
}

define i64 @__callarg_at(i64 %raw, i64 %index) {
entry:
  %args = call i64 @__callexpr_args(i64 %raw)
  %v = call i64 @__list_get(i64 %args, i64 %index)
  ret i64 %v
}

; --- LocalVar field access (for cross-module field access in expr.vl/stmt.vl) ---
; LocalVar layout: { ptr (reg), ptr (ll_type), i1 (mutable) }
; LocalBinding layout: { name(ptr), value(i64) }

define ptr @__localvar_reg(i64 %lv) {
entry:
  %ptr = inttoptr i64 %lv to ptr
  %gep = getelementptr %LocalVar, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define ptr @__localvar_ll_type(i64 %lv) {
entry:
  %ptr = inttoptr i64 %lv to ptr
  %gep = getelementptr %LocalVar, ptr %ptr, i32 0, i32 1
  %v = load ptr, ptr %gep
  ret ptr %v
}

define ptr @__localbinding_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %LocalBinding, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__localbinding_value(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %LocalBinding, ptr %ptr, i32 0, i32 1
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- FieldExpr field access ---
; FieldExpr layout: { x(i64), field(ptr), dot_pos(i64) }

define i64 @__fieldexpr_x(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FieldExprS, ptr %ptr, i32 0, i32 0
  %v = load i64, ptr %gep
  ret i64 %v
}

define ptr @__fieldexpr_field(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FieldExprS, ptr %ptr, i32 0, i32 1
  %v = load ptr, ptr %gep
  ret ptr %v
}

; --- IdentExpr / NamedTypeExpr field access (same layout: { ptr, i64 }) ---

define ptr @__identexpr_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %IdentExpr, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define ptr @__named_type_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %IdentExpr, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__reftypeexpr_elem(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %RefTypeExpr, ptr %ptr, i32 0, i32 2
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- StructLitExpr field access ---
; StructLitExpr layout: { type_name(ptr), type_pos(i64), lb_pos(i64), fields(i64), spread(i64), rb_pos(i64) }
%StructLitExpr = type { ptr, i64, i64, i64, i64, i64 }
; FieldInit layout: { name(ptr), pos(i64), value(i64) }
%FieldInit = type { ptr, i64, i64 }

define ptr @__structlit_typename(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %StructLitExpr, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__structlit_fields(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %StructLitExpr, ptr %ptr, i32 0, i32 3
  %v = load i64, ptr %gep
  ret i64 %v
}

define i64 @__structlit_field_at(i64 %raw, i64 %index) {
entry:
  %fields = call i64 @__structlit_fields(i64 %raw)
  %v = call i64 @__list_get(i64 %fields, i64 %index)
  ret i64 %v
}

define ptr @__fieldinit_name(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FieldInit, ptr %ptr, i32 0, i32 0
  %v = load ptr, ptr %gep
  ret ptr %v
}

define i64 @__fieldinit_value(i64 %raw) {
entry:
  %ptr = inttoptr i64 %raw to ptr
  %gep = getelementptr %FieldInit, ptr %ptr, i32 0, i32 2
  %v = load i64, ptr %gep
  ret i64 %v
}

; --- List access shims (bypass Option wrapping) ---

define i64 @__list_len(i64 %self_i64) {
entry:
  %self = inttoptr i64 %self_i64 to ptr
  %len_ptr = getelementptr %List, ptr %self, i32 0, i32 1
  %len = load i64, ptr %len_ptr
  ret i64 %len
}

define i64 @__list_get(i64 %self_i64, i64 %index) {
entry:
  %self = inttoptr i64 %self_i64 to ptr
  %data_ptr = getelementptr %List, ptr %self, i32 0, i32 0
  %data = load ptr, ptr %data_ptr
  %slot = getelementptr i64, ptr %data, i64 %index
  %val = load i64, ptr %slot
  ret i64 %val
}

; --- String utility shims ---

define i64 @__str_first_byte(i64 %s) {
entry:
  ; In length-prefix model, string value IS the data pointer
  %data = inttoptr i64 %s to ptr
  %byte = load i8, ptr %data
  %ext = zext i8 %byte to i64
  ret i64 %ext
}

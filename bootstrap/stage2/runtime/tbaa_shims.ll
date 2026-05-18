; tbaa_shims.ll — LLVM TBAA metadata helpers for velac2
;
; Creates a TBAA type tree and provides functions to tag Load/Store
; instructions with type-based alias analysis metadata.
;
; Tree structure:
;   root ("Vela TBAA")
;   ├── omnipotent_char (aliases all — fallback)
;   │   ├── vela_i64 (integer accesses)
;   │   ├── vela_f64 (float accesses)
;   │   └── vela_ptr (pointer/heap accesses)
;
; Access tags (base_type, access_type, offset):
;   i64_tag = {vela_i64, vela_i64, 0}
;   f64_tag = {vela_f64, vela_f64, 0}
;   ptr_tag = {vela_ptr, vela_ptr, 0}
;
; This tells LLVM that:
;   - i64 and f64 loads/stores cannot alias
;   - i64 and ptr loads/stores cannot alias
;   - f64 and ptr loads/stores cannot alias
;   - Same-type accesses MAY alias (conservative)

; ============================================================
; External LLVM C API declarations
; ============================================================

declare ptr @LLVMMDStringInContext(ptr, ptr, i32)
declare ptr @LLVMMDNodeInContext(ptr, ptr, i32)
declare i32 @LLVMGetMDKindIDInContext(ptr, ptr, i32)
declare void @LLVMSetMetadata(ptr, i32, ptr)
declare ptr @LLVMInt64TypeInContext(ptr)
declare ptr @LLVMConstInt(ptr, i64, i32)

; ============================================================
; Module-level state (initialized by vela_tbaa_init)
; ============================================================

@.tbaa_kind_id = global i32 0

; Access tags — these are the MDNode values attached to instructions
@.tbaa_tag_i64 = global ptr null
@.tbaa_tag_f64 = global ptr null
@.tbaa_tag_ptr = global ptr null

; String constants for TBAA node names
@.str_root = private unnamed_addr constant [10 x i8] c"Vela TBAA\00"
@.str_omni = private unnamed_addr constant [16 x i8] c"omnipotent_char\00"
@.str_i64 = private unnamed_addr constant [9 x i8] c"vela_i64\00"
@.str_f64 = private unnamed_addr constant [9 x i8] c"vela_f64\00"
@.str_ptr = private unnamed_addr constant [9 x i8] c"vela_ptr\00"
@.str_tbaa = private unnamed_addr constant [5 x i8] c"tbaa\00"

; ============================================================
; vela_tbaa_init(llvm_ctx) → void
;
; Builds the TBAA metadata tree and caches the access tags.
; Must be called once per module, after LLVMContextCreate.
; ============================================================

define void @vela_tbaa_init(i64 %ctx_i64) {
entry:
  %ctx = inttoptr i64 %ctx_i64 to ptr

  ; Get the "tbaa" metadata kind ID
  %kind = call i32 @LLVMGetMDKindIDInContext(ptr %ctx, ptr @.str_tbaa, i32 4)
  store i32 %kind, ptr @.tbaa_kind_id

  ; Create i64 0 constant — used as offset in type descriptors and access tags
  %i64ty = call ptr @LLVMInt64TypeInContext(ptr %ctx)
  %zero = call ptr @LLVMConstInt(ptr %i64ty, i64 0, i32 0)

  ; Create root: !{!"Vela TBAA"}
  %root_str = call ptr @LLVMMDStringInContext(ptr %ctx, ptr @.str_root, i32 9)
  %root_ops = alloca ptr, i32 1
  store ptr %root_str, ptr %root_ops
  %root = call ptr @LLVMMDNodeInContext(ptr %ctx, ptr %root_ops, i32 1)

  ; Create omnipotent_char: !{!"omnipotent_char", !root, i64 0}
  %omni_str = call ptr @LLVMMDStringInContext(ptr %ctx, ptr @.str_omni, i32 15)
  %omni_ops = alloca ptr, i32 3
  store ptr %omni_str, ptr %omni_ops
  %omni_ops1 = getelementptr ptr, ptr %omni_ops, i32 1
  store ptr %root, ptr %omni_ops1
  %omni_ops2 = getelementptr ptr, ptr %omni_ops, i32 2
  store ptr %zero, ptr %omni_ops2
  %omni = call ptr @LLVMMDNodeInContext(ptr %ctx, ptr %omni_ops, i32 3)

  ; Create vela_i64: !{!"vela_i64", !omnipotent_char, i64 0}
  %i64_str = call ptr @LLVMMDStringInContext(ptr %ctx, ptr @.str_i64, i32 8)
  %i64_ops = alloca ptr, i32 3
  store ptr %i64_str, ptr %i64_ops
  %i64_ops1 = getelementptr ptr, ptr %i64_ops, i32 1
  store ptr %omni, ptr %i64_ops1
  %i64_ops2 = getelementptr ptr, ptr %i64_ops, i32 2
  store ptr %zero, ptr %i64_ops2
  %ty_i64 = call ptr @LLVMMDNodeInContext(ptr %ctx, ptr %i64_ops, i32 3)

  ; Create vela_f64: !{!"vela_f64", !omnipotent_char, i64 0}
  %f64_str = call ptr @LLVMMDStringInContext(ptr %ctx, ptr @.str_f64, i32 8)
  %f64_ops = alloca ptr, i32 3
  store ptr %f64_str, ptr %f64_ops
  %f64_ops1 = getelementptr ptr, ptr %f64_ops, i32 1
  store ptr %omni, ptr %f64_ops1
  %f64_ops2 = getelementptr ptr, ptr %f64_ops, i32 2
  store ptr %zero, ptr %f64_ops2
  %ty_f64 = call ptr @LLVMMDNodeInContext(ptr %ctx, ptr %f64_ops, i32 3)

  ; Create vela_ptr: !{!"vela_ptr", !omnipotent_char, i64 0}
  %ptr_str = call ptr @LLVMMDStringInContext(ptr %ctx, ptr @.str_ptr, i32 8)
  %ptr_ops = alloca ptr, i32 3
  store ptr %ptr_str, ptr %ptr_ops
  %ptr_ops1 = getelementptr ptr, ptr %ptr_ops, i32 1
  store ptr %omni, ptr %ptr_ops1
  %ptr_ops2 = getelementptr ptr, ptr %ptr_ops, i32 2
  store ptr %zero, ptr %ptr_ops2
  %ty_ptr = call ptr @LLVMMDNodeInContext(ptr %ctx, ptr %ptr_ops, i32 3)

  ; Create access tags: !{!base_type, !access_type, i64 0}
  ; Scalar TBAA: base = access = type descriptor, offset = 0

  ; i64 tag: !{!vela_i64, !vela_i64, i64 0}
  %tag_i64_ops = alloca ptr, i32 3
  store ptr %ty_i64, ptr %tag_i64_ops
  %tag_i64_ops1 = getelementptr ptr, ptr %tag_i64_ops, i32 1
  store ptr %ty_i64, ptr %tag_i64_ops1
  %tag_i64_ops2 = getelementptr ptr, ptr %tag_i64_ops, i32 2
  store ptr %zero, ptr %tag_i64_ops2
  %tag_i64 = call ptr @LLVMMDNodeInContext(ptr %ctx, ptr %tag_i64_ops, i32 3)
  store ptr %tag_i64, ptr @.tbaa_tag_i64

  ; f64 tag: !{!vela_f64, !vela_f64, i64 0}
  %tag_f64_ops = alloca ptr, i32 3
  store ptr %ty_f64, ptr %tag_f64_ops
  %tag_f64_ops1 = getelementptr ptr, ptr %tag_f64_ops, i32 1
  store ptr %ty_f64, ptr %tag_f64_ops1
  %tag_f64_ops2 = getelementptr ptr, ptr %tag_f64_ops, i32 2
  store ptr %zero, ptr %tag_f64_ops2
  %tag_f64 = call ptr @LLVMMDNodeInContext(ptr %ctx, ptr %tag_f64_ops, i32 3)
  store ptr %tag_f64, ptr @.tbaa_tag_f64

  ; ptr tag: !{!vela_ptr, !vela_ptr, i64 0}
  %tag_ptr_ops = alloca ptr, i32 3
  store ptr %ty_ptr, ptr %tag_ptr_ops
  %tag_ptr_ops1 = getelementptr ptr, ptr %tag_ptr_ops, i32 1
  store ptr %ty_ptr, ptr %tag_ptr_ops1
  %tag_ptr_ops2 = getelementptr ptr, ptr %tag_ptr_ops, i32 2
  store ptr %zero, ptr %tag_ptr_ops2
  %tag_ptr = call ptr @LLVMMDNodeInContext(ptr %ctx, ptr %tag_ptr_ops, i32 3)
  store ptr %tag_ptr, ptr @.tbaa_tag_ptr

  ret void
}

; ============================================================
; vela_tbaa_tag_i64(instr) — attach !tbaa i64 access tag
; ============================================================

define void @vela_tbaa_tag_i64(i64 %instr_i64) {
entry:
  %instr = inttoptr i64 %instr_i64 to ptr
  %tag = load ptr, ptr @.tbaa_tag_i64
  %cmp = icmp eq ptr %tag, null
  br i1 %cmp, label %skip, label %apply

apply:
  %kind = load i32, ptr @.tbaa_kind_id
  call void @LLVMSetMetadata(ptr %instr, i32 %kind, ptr %tag)
  br label %skip

skip:
  ret void
}

; ============================================================
; vela_tbaa_tag_f64(instr) — attach !tbaa f64 access tag
; ============================================================

define void @vela_tbaa_tag_f64(i64 %instr_i64) {
entry:
  %instr = inttoptr i64 %instr_i64 to ptr
  %tag = load ptr, ptr @.tbaa_tag_f64
  %cmp = icmp eq ptr %tag, null
  br i1 %cmp, label %skip, label %apply

apply:
  %kind = load i32, ptr @.tbaa_kind_id
  call void @LLVMSetMetadata(ptr %instr, i32 %kind, ptr %tag)
  br label %skip

skip:
  ret void
}

; ============================================================
; vela_tbaa_tag_ptr(instr) — attach !tbaa ptr access tag
; ============================================================

define void @vela_tbaa_tag_ptr(i64 %instr_i64) {
entry:
  %instr = inttoptr i64 %instr_i64 to ptr
  %tag = load ptr, ptr @.tbaa_tag_ptr
  %cmp = icmp eq ptr %tag, null
  br i1 %cmp, label %skip, label %apply

apply:
  %kind = load i32, ptr @.tbaa_kind_id
  call void @LLVMSetMetadata(ptr %instr, i32 %kind, ptr %tag)
  br label %skip

skip:
  ret void
}

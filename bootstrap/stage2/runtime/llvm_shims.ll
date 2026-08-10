; llvm_shims.ll — C-API helper shims for velac1-compiled code
;
; velac1 passes all values as i64. LLVM C API functions expect typed pointers
; and arrays. These shims bridge the gap.

; External LLVM C API
declare ptr @LLVMFunctionType(ptr %ret, ptr %params, i32 %count, i32 %vararg)
declare ptr @LLVMBuildCall2(ptr %builder, ptr %fn_ty, ptr %callee, ptr %args, i32 %count, ptr %name)
declare ptr @LLVMAddIncoming(ptr %phi, ptr %vals, ptr %blocks, i32 %count)
declare ptr @LLVMInt64TypeInContext(ptr %ctx)
declare ptr @LLVMStructTypeInContext(ptr %ctx, ptr %elems, i32 %count, i32 %packed)
declare ptr @LLVMBuildStructGEP2(ptr %builder, ptr %ty, ptr %ptr, i32 %idx, ptr %name)

; vela_make_fn_type_i64 — Create a function type where all params are the same type.
; Args: ret_type (LLVMTypeRef), param_type (LLVMTypeRef), count, is_vararg
; Returns: LLVMTypeRef
define i64 @vela_make_fn_type_i64(i64 %ret, i64 %elem, i64 %count, i64 %vararg) {
entry:
  %ret.ptr = inttoptr i64 %ret to ptr
  %elem.ptr = inttoptr i64 %elem to ptr
  %n = trunc i64 %count to i32
  %va = trunc i64 %vararg to i32

  ; Allocate stack array for params (cap at 256 — see P-LIVE-049)
  %arr = alloca ptr, i32 256
  br label %loop

loop:
  %i = phi i32 [ 0, %entry ], [ %next, %body ]
  %cmp = icmp slt i32 %i, %n
  %inbounds = icmp slt i32 %i, 256
  %ok = and i1 %cmp, %inbounds
  br i1 %ok, label %body, label %done

body:
  %slot = getelementptr ptr, ptr %arr, i32 %i
  store ptr %elem.ptr, ptr %slot
  %next = add i32 %i, 1
  br label %loop

done:
  %ncap.cmp = icmp slt i32 %n, 256
  %ncap = select i1 %ncap.cmp, i32 %n, i32 256
  %result = call ptr @LLVMFunctionType(ptr %ret.ptr, ptr %arr, i32 %ncap, i32 %va)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; ============================================================
; TD-OPT-03: call/callee ABI reconciliation
; ============================================================
; Every direct call velac2 emits goes through @vela_build_call. Historically
; the operand types were whatever the lowering path happened to produce, while
; the callee's own `define`/`declare` said something else — most often
; `ptr` vs the native integer. Calling through a FunctionType that disagrees
; with the callee is UB in LLVM even under opaque pointers (see H-S2-009 and
; docs/stage2/TECH_DEBT.md TD-OPT-03): the interprocedural passes are entitled
; to fold the continuation to `unreachable`, and LTO — which turns every
; `declare` into a `define` — makes all of them IPO-visible.
;
; Reconciling here rather than at the ~200 individual lowering sites makes the
; invariant structural: the operands are read back out of the callee's own
; LLVMFunctionType, so they cannot disagree with it by construction. The call
; instruction is then built with a FunctionType assembled from those same
; operand types, which also keeps it self-consistent for the LLVM verifier.
;
; The callee's *return* type is deliberately NOT adopted: the rest of codegen
; assumes the native-integer result that the caller's `fn_ty` declares, and
; changing it here would retype every downstream value.
;
; TD-OPT-04 (the return side) is handled elsewhere, and deliberately not here.
; Adopting the callee's type at this chokepoint was evaluated and REJECTED: for
; several families the in-module `declare` is itself the wrong side, so adopting
; it would make the call newly disagree with the real cross-module `define`
; while turning the intra-module scanner green -- TD-OPT-03's inverted-triage
; trap with a passing test on top. Instead each family is fixed where its
; authority lies, and `ctx_call_declared` (src/codegen/typed_abi.vl) is used
; only where the declaration is known-authoritative. See
; docs/stage2/TECH_DEBT.md TD-OPT-04.

declare ptr @LLVMIsAFunction(ptr)
declare ptr @LLVMGlobalGetValueType(ptr)
declare ptr @LLVMTypeOf(ptr)
declare ptr @LLVMGetTypeContext(ptr)
declare ptr @LLVMPointerTypeInContext(ptr, i32)
declare ptr @LLVMInt1TypeInContext(ptr)
declare ptr @LLVMInt16TypeInContext(ptr)
declare ptr @LLVMInt32TypeInContext(ptr)
declare ptr @LLVMDoubleTypeInContext(ptr)
declare ptr @LLVMGetReturnType(ptr)
declare i32 @LLVMIsFunctionVarArg(ptr)
declare ptr @LLVMBuildIntToPtr(ptr, ptr, ptr, ptr)
declare ptr @LLVMBuildTrunc(ptr, ptr, ptr, ptr)
declare ptr @LLVMBuildZExt(ptr, ptr, ptr, ptr)
declare ptr @LLVMBuildBitCast(ptr, ptr, ptr, ptr)

@.abi.castnm = private unnamed_addr constant [6 x i8] c"a.abi\00"

; Width in bits of an LLVM integer type, or 0 when %ty is not one of the
; integer types velac2 can produce. Deliberately compares against the
; context's canonical types instead of LLVMGetTypeKind, whose enumerator
; values have shifted between LLVM releases.
define internal i64 @vela__abi_int_bits(ptr %ty) {
entry:
  %isnull = icmp eq ptr %ty, null
  br i1 %isnull, label %none, label %g
g:
  %c = call ptr @LLVMGetTypeContext(ptr %ty)
  %t1 = call ptr @LLVMInt1TypeInContext(ptr %c)
  %e1 = icmp eq ptr %ty, %t1
  br i1 %e1, label %r1, label %c8
c8:
  %t8 = call ptr @LLVMInt8TypeInContext(ptr %c)
  %e8 = icmp eq ptr %ty, %t8
  br i1 %e8, label %r8, label %c16
c16:
  %t16 = call ptr @LLVMInt16TypeInContext(ptr %c)
  %e16 = icmp eq ptr %ty, %t16
  br i1 %e16, label %r16, label %c32
c32:
  %t32 = call ptr @LLVMInt32TypeInContext(ptr %c)
  %e32 = icmp eq ptr %ty, %t32
  br i1 %e32, label %r32, label %c64
c64:
  %t64 = call ptr @LLVMInt64TypeInContext(ptr %c)
  %e64 = icmp eq ptr %ty, %t64
  br i1 %e64, label %r64, label %none
r1:
  ret i64 1
r8:
  ret i64 8
r16:
  ret i64 16
r32:
  ret i64 32
r64:
  ret i64 64
none:
  ret i64 0
}

define internal i1 @vela__abi_is_ptr(ptr %ty) {
entry:
  %isnull = icmp eq ptr %ty, null
  br i1 %isnull, label %no, label %g
g:
  %c = call ptr @LLVMGetTypeContext(ptr %ty)
  %p = call ptr @LLVMPointerTypeInContext(ptr %c, i32 0)
  %e = icmp eq ptr %ty, %p
  ret i1 %e
no:
  ret i1 false
}

define internal i1 @vela__abi_is_double(ptr %ty) {
entry:
  %isnull = icmp eq ptr %ty, null
  br i1 %isnull, label %no, label %g
g:
  %c = call ptr @LLVMGetTypeContext(ptr %ty)
  %d = call ptr @LLVMDoubleTypeInContext(ptr %c)
  %e = icmp eq ptr %ty, %d
  ret i1 %e
no:
  ret i1 false
}

; Coerce one argument value into the type the callee declares for that slot.
; %want == null means "no declared type for this slot" (vararg tail, or the
; call supplies more operands than the callee declares) — pass through.
;
; Only representation-preserving conversions are applied:
;   int  -> ptr    inttoptr        (velac2 carries pointers in the native int)
;   ptr  -> int    ptrtoint
;   iN   -> iM     trunc / zext    (zext, not sext: this layer has no
;                                   signedness information; i64_to_typed_arg
;                                   does the signed lowering earlier when the
;                                   Vela type name is known)
;   f64 <-> i64    bitcast         (velac2 keeps f64 bits in the native int)
; Anything else (vectors, aggregates, mismatched float widths) is left alone
; rather than mis-coerced across register classes.
define internal ptr @vela__abi_coerce(ptr %b, ptr %val, ptr %want) {
entry:
  %wnull = icmp eq ptr %want, null
  %vnull = icmp eq ptr %val, null
  %skip = or i1 %wnull, %vnull
  br i1 %skip, label %asis, label %chk
chk:
  %have = call ptr @LLVMTypeOf(ptr %val)
  %same = icmp eq ptr %have, %want
  br i1 %same, label %asis, label %work
work:
  %nm = getelementptr inbounds [6 x i8], ptr @.abi.castnm, i64 0, i64 0
  %wp = call i1 @vela__abi_is_ptr(ptr %want)
  %hp = call i1 @vela__abi_is_ptr(ptr %have)
  %wb = call i64 @vela__abi_int_bits(ptr %want)
  %hb = call i64 @vela__abi_int_bits(ptr %have)
  %hbnz = icmp ne i64 %hb, 0
  %wbnz = icmp ne i64 %wb, 0
  %i2p = and i1 %wp, %hbnz
  br i1 %i2p, label %do_i2p, label %t2
do_i2p:
  %r1 = call ptr @LLVMBuildIntToPtr(ptr %b, ptr %val, ptr %want, ptr %nm)
  ret ptr %r1
t2:
  %p2i = and i1 %hp, %wbnz
  br i1 %p2i, label %do_p2i, label %t3
do_p2i:
  %r2 = call ptr @LLVMBuildPtrToInt(ptr %b, ptr %val, ptr %want, ptr %nm)
  ret ptr %r2
t3:
  %bothint = and i1 %wbnz, %hbnz
  br i1 %bothint, label %do_int, label %t4
do_int:
  %narrow = icmp ult i64 %wb, %hb
  br i1 %narrow, label %do_trunc, label %do_zext
do_trunc:
  %r3 = call ptr @LLVMBuildTrunc(ptr %b, ptr %val, ptr %want, ptr %nm)
  ret ptr %r3
do_zext:
  %r4 = call ptr @LLVMBuildZExt(ptr %b, ptr %val, ptr %want, ptr %nm)
  ret ptr %r4
t4:
  %wd = call i1 @vela__abi_is_double(ptr %want)
  %hd = call i1 @vela__abi_is_double(ptr %have)
  %hb64 = icmp eq i64 %hb, 64
  %wb64 = icmp eq i64 %wb, 64
  %bc1 = and i1 %wd, %hb64
  %bc2 = and i1 %hd, %wb64
  %bc = or i1 %bc1, %bc2
  br i1 %bc, label %do_bc, label %asis
do_bc:
  %r5 = call ptr @LLVMBuildBitCast(ptr %b, ptr %val, ptr %want, ptr %nm)
  ret ptr %r5
asis:
  ret ptr %val
}

; vela_build_call — Build a call instruction from a List of args.
; The List is { ptr data, i64 len, i64 cap }. data points to i64[] of LLVMValueRef.
; Args: builder, fn_ty, callee, args_list_ptr (i64 ptr to List or 0), name
; Returns: LLVMValueRef
define i64 @vela_build_call(i64 %builder, i64 %fn_ty, i64 %callee, i64 %args_list, i64 %name) {
entry:
  %b = inttoptr i64 %builder to ptr
  %ft = inttoptr i64 %fn_ty to ptr
  %c = inttoptr i64 %callee to ptr
  %nm = inttoptr i64 %name to ptr

  ; Check if args_list is 0 (no args)
  %has_args = icmp ne i64 %args_list, 0
  br i1 %has_args, label %with_args, label %no_args

no_args:
  %r0 = call ptr @LLVMBuildCall2(ptr %b, ptr %ft, ptr %c, ptr null, i32 0, ptr %nm)
  %rv0 = ptrtoint ptr %r0 to i64
  ret i64 %rv0

with_args:
  ; args_list is a List pointer: { ptr data, i64 len, i64 cap }
  %list_ptr = inttoptr i64 %args_list to ptr
  %data_ptr_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 0
  %data_ptr = load ptr, ptr %data_ptr_ptr
  %len_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 1
  %len = load i64, ptr %len_ptr
  %n = trunc i64 %len to i32

  ; TD-OPT-03: if the callee is a real Function, reconcile the operands with
  ; its declared signature. Indirect calls (closure/vtable function pointers)
  ; and inline asm fall through to the historical path unchanged.
  %cnull = icmp eq ptr %c, null
  %ftnull = icmp eq ptr %ft, null
  %nofn = or i1 %cnull, %ftnull
  br i1 %nofn, label %plain, label %try_fn

try_fn:
  %fnv = call ptr @LLVMIsAFunction(ptr %c)
  %notfn = icmp eq ptr %fnv, null
  br i1 %notfn, label %plain, label %have_fn

have_fn:
  %cty = call ptr @LLVMGlobalGetValueType(ptr %fnv)
  %ctynull = icmp eq ptr %cty, null
  ; Stack arrays are capped at 256 (P-LIVE-049); bail to the plain path rather
  ; than risk a smash on a pathological signature.
  %toomany_a = icmp ugt i64 %len, 256
  %bad0 = or i1 %ctynull, %toomany_a
  br i1 %bad0, label %plain, label %count_params

count_params:
  %np32 = call i32 @LLVMCountParamTypes(ptr %cty)
  %np = zext i32 %np32 to i64
  %toomany_p = icmp ugt i64 %np, 256
  br i1 %toomany_p, label %plain, label %coerce_init

coerce_init:
  %ptys = alloca ptr, i64 256
  call void @LLVMGetParamTypes(ptr %cty, ptr %ptys)
  %cargs = alloca ptr, i64 256
  %ctys = alloca ptr, i64 256
  br label %cloop

cloop:
  %i = phi i64 [ 0, %coerce_init ], [ %inext, %cbody ]
  %more = icmp ult i64 %i, %len
  br i1 %more, label %cbody, label %cdone

cbody:
  %aslot = getelementptr ptr, ptr %data_ptr, i64 %i
  %aval = load ptr, ptr %aslot
  %inrange = icmp ult i64 %i, %np
  %pslot = getelementptr ptr, ptr %ptys, i64 %i
  %pty = load ptr, ptr %pslot
  %want = select i1 %inrange, ptr %pty, ptr null
  %cv = call ptr @vela__abi_coerce(ptr %b, ptr %aval, ptr %want)
  %oslot = getelementptr ptr, ptr %cargs, i64 %i
  store ptr %cv, ptr %oslot
  %cvty = call ptr @LLVMTypeOf(ptr %cv)
  %tslot = getelementptr ptr, ptr %ctys, i64 %i
  store ptr %cvty, ptr %tslot
  %inext = add i64 %i, 1
  br label %cloop

cdone:
  ; Keep the caller's return type; take the parameter types from the operands
  ; we just reconciled so the call is self-consistent for the verifier.
  %rty = call ptr @LLVMGetReturnType(ptr %ft)
  %va32 = call i32 @LLVMIsFunctionVarArg(ptr %cty)
  %isva = icmp ne i32 %va32, 0
  br i1 %isva, label %mk_va, label %mk_fixed

mk_va:
  %ftv = call ptr @LLVMFunctionType(ptr %rty, ptr %ptys, i32 %np32, i32 1)
  br label %emit

mk_fixed:
  %ftf = call ptr @LLVMFunctionType(ptr %rty, ptr %ctys, i32 %n, i32 0)
  br label %emit

emit:
  %callty = phi ptr [ %ftv, %mk_va ], [ %ftf, %mk_fixed ]
  %r2 = call ptr @LLVMBuildCall2(ptr %b, ptr %callty, ptr %c, ptr %cargs, i32 %n, ptr %nm)
  %rv2 = ptrtoint ptr %r2 to i64
  ret i64 %rv2

plain:
  ; data_ptr points to i64[] — each element is an LLVMValueRef as i64.
  ; LLVM expects ptr[] (LLVMValueRef*). Since on 64-bit, ptr == i64 in size,
  ; we can cast the data pointer directly.
  %r1 = call ptr @LLVMBuildCall2(ptr %b, ptr %ft, ptr %c, ptr %data_ptr, i32 %n, ptr %nm)
  %rv1 = ptrtoint ptr %r1 to i64
  ret i64 %rv1
}

; vela_phi_add_incoming — Add incoming values to a PHI node.
; Args: phi (LLVMValueRef), val1, block1, val2, block2
; Returns: void (i64 0)
define i64 @vela_phi_add_incoming2(i64 %phi, i64 %v1, i64 %b1, i64 %v2, i64 %b2) {
entry:
  %phi.ptr = inttoptr i64 %phi to ptr
  %vals = alloca ptr, i32 2
  %blocks = alloca ptr, i32 2

  %v1p = inttoptr i64 %v1 to ptr
  %v2p = inttoptr i64 %v2 to ptr
  %b1p = inttoptr i64 %b1 to ptr
  %b2p = inttoptr i64 %b2 to ptr

  %vs0 = getelementptr ptr, ptr %vals, i32 0
  store ptr %v1p, ptr %vs0
  %vs1 = getelementptr ptr, ptr %vals, i32 1
  store ptr %v2p, ptr %vs1

  %bs0 = getelementptr ptr, ptr %blocks, i32 0
  store ptr %b1p, ptr %bs0
  %bs1 = getelementptr ptr, ptr %blocks, i32 1
  store ptr %b2p, ptr %bs1

  call ptr @LLVMAddIncoming(ptr %phi.ptr, ptr %vals, ptr %blocks, i32 2)
  ret i64 0
}

; vela_make_struct_type_i64 — Create a struct type with N i64 fields.
; Args: ctx (LLVMContextRef as i64), count (number of i64 fields)
; Returns: LLVMTypeRef as i64
define i64 @vela_make_struct_type_i64(i64 %ctx, i64 %count) {
entry:
  %c = inttoptr i64 %ctx to ptr
  %ty = call ptr @LLVMInt64TypeInContext(ptr %c)
  %n = trunc i64 %count to i32
  ; Defensive: cap stack array at 256 slots. Prior 64-slot limit could be
  ; exceeded by structs with many fields, silently corrupting the caller's
  ; stack frame on Linux ARM64. See P-LIVE-049.
  %arr = alloca ptr, i32 256
  br label %loop

loop:
  %i = phi i32 [ 0, %entry ], [ %next, %body ]
  %cmp = icmp slt i32 %i, %n
  %inbounds = icmp slt i32 %i, 256
  %ok = and i1 %cmp, %inbounds
  br i1 %ok, label %body, label %done

body:
  %slot = getelementptr ptr, ptr %arr, i32 %i
  store ptr %ty, ptr %slot
  %next = add i32 %i, 1
  br label %loop

done:
  ; Cap the count passed to LLVM at 256 to match what we actually wrote.
  %ncap.cmp = icmp slt i32 %n, 256
  %ncap = select i1 %ncap.cmp, i32 %n, i32 256
  %result = call ptr @LLVMStructTypeInContext(ptr %c, ptr %arr, i32 %ncap, i32 0)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; vela_build_struct_gep — GEP into a struct field.
; Args: builder, struct_type, struct_ptr, field_index, name
; Returns: LLVMValueRef (pointer to field)
define i64 @vela_build_struct_gep(i64 %builder, i64 %ty, i64 %ptr, i64 %idx, i64 %name) {
entry:
  %b = inttoptr i64 %builder to ptr
  %t = inttoptr i64 %ty to ptr
  %p = inttoptr i64 %ptr to ptr
  %i = trunc i64 %idx to i32
  %nm = inttoptr i64 %name to ptr
  %result = call ptr @LLVMBuildStructGEP2(ptr %b, ptr %t, ptr %p, i32 %i, ptr %nm)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; vela_make_fn_type_0 — Create a function type with 0 parameters.
; Args: ret_type (LLVMTypeRef as i64)
; Returns: LLVMTypeRef as i64
define i64 @vela_make_fn_type_0(i64 %ret) {
  %rp = inttoptr i64 %ret to ptr
  %result = call ptr @LLVMFunctionType(ptr %rp, ptr null, i32 0, i32 0)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; vela_make_fn_type_typed — Create a function type from a List of param types.
; Args: ret_type (LLVMTypeRef as i64), param_types_list (ptr to List<u64>), is_vararg
; Returns: LLVMTypeRef as i64
;
; param_types_list is a pointer to List: { ptr data, i64 len, i64 cap }
; data points to i64[] where each i64 is an LLVMTypeRef.
; On 64-bit, sizeof(ptr) == sizeof(i64) so the i64[] can be passed directly
; to LLVMFunctionType which expects LLVMTypeRef* (ptr*).
define i64 @vela_make_fn_type_typed(i64 %ret, i64 %types_list, i64 %vararg) {
entry:
  %rp = inttoptr i64 %ret to ptr
  %va = trunc i64 %vararg to i32

  ; Check if types_list is 0 (no params)
  %has_types = icmp ne i64 %types_list, 0
  br i1 %has_types, label %with_types, label %no_types

no_types:
  %r0 = call ptr @LLVMFunctionType(ptr %rp, ptr null, i32 0, i32 %va)
  %rv0 = ptrtoint ptr %r0 to i64
  ret i64 %rv0

with_types:
  ; types_list is a List pointer: { ptr data, i64 len, i64 cap }
  %list_ptr = inttoptr i64 %types_list to ptr
  %data_ptr_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 0
  %data_ptr = load ptr, ptr %data_ptr_ptr
  %len_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 1
  %len = load i64, ptr %len_ptr
  %n = trunc i64 %len to i32

  ; data_ptr points to i64[] — each element is an LLVMTypeRef as i64.
  ; Since sizeof(ptr) == sizeof(i64) on 64-bit, pass data_ptr directly.
  %result = call ptr @LLVMFunctionType(ptr %rp, ptr %data_ptr, i32 %n, i32 %va)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; vela_make_struct_type_typed — Create a struct type from a List of field types.
; Args: ctx (LLVMContextRef as i64), field_types_list (ptr to List<u64>), packed (0/1)
; Returns: LLVMTypeRef as i64
;
; Same List extraction pattern as vela_make_fn_type_typed.
define i64 @vela_make_struct_type_typed(i64 %ctx, i64 %types_list, i64 %packed) {
entry:
  %cp = inttoptr i64 %ctx to ptr
  %pk = trunc i64 %packed to i32

  ; Check if types_list is 0 (no fields)
  %has_types = icmp ne i64 %types_list, 0
  br i1 %has_types, label %with_types, label %no_types

no_types:
  %r0 = call ptr @LLVMStructTypeInContext(ptr %cp, ptr null, i32 0, i32 %pk)
  %rv0 = ptrtoint ptr %r0 to i64
  ret i64 %rv0

with_types:
  ; types_list is a List pointer: { ptr data, i64 len, i64 cap }
  %list_ptr = inttoptr i64 %types_list to ptr
  %data_ptr_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 0
  %data_ptr = load ptr, ptr %data_ptr_ptr
  %len_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 1
  %len = load i64, ptr %len_ptr
  %n = trunc i64 %len to i32

  ; data_ptr points to i64[] of LLVMTypeRef — pass directly.
  %result = call ptr @LLVMStructTypeInContext(ptr %cp, ptr %data_ptr, i32 %n, i32 %pk)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; vela_make_named_struct_typed — Create a NAMED struct type from a List of field types.
; Args: ctx (LLVMContextRef as i64), name (string), field_types_list (ptr to List<u64>), packed (0/1)
; Returns: LLVMTypeRef as i64
; Used for typed ABI enum tagged unions: %enum.Name = type { i8, i64 }
declare ptr @LLVMStructCreateNamed(ptr %ctx, ptr %name)
declare void @LLVMStructSetBody(ptr %ty, ptr %elems, i32 %count, i32 %packed)

define i64 @vela_make_named_struct_typed(i64 %ctx, i64 %name, i64 %types_list, i64 %packed) {
entry:
  %cp = inttoptr i64 %ctx to ptr
  %np = inttoptr i64 %name to ptr
  %pk = trunc i64 %packed to i32

  ; Create the named struct type
  %st = call ptr @LLVMStructCreateNamed(ptr %cp, ptr %np)

  ; Check if types_list is 0 (no fields)
  %has_types = icmp ne i64 %types_list, 0
  br i1 %has_types, label %with_types, label %no_types

no_types:
  call void @LLVMStructSetBody(ptr %st, ptr null, i32 0, i32 %pk)
  %rv0 = ptrtoint ptr %st to i64
  ret i64 %rv0

with_types:
  ; types_list is a List pointer: { ptr data, i64 len, i64 cap }
  %list_ptr = inttoptr i64 %types_list to ptr
  %data_ptr_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 0
  %data_ptr = load ptr, ptr %data_ptr_ptr
  %len_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 1
  %len = load i64, ptr %len_ptr
  %n = trunc i64 %len to i32

  call void @LLVMStructSetBody(ptr %st, ptr %data_ptr, i32 %n, i32 %pk)
  %r = ptrtoint ptr %st to i64
  ret i64 %r
}

; ============================================================
; Length-prefixed string constant creation
; ============================================================

; Additional LLVM C API declarations for string constant creation
declare ptr @LLVMConstStringInContext(ptr, ptr, i32, i32)
declare ptr @LLVMConstInt(ptr, i64, i32)
declare ptr @LLVMConstStructInContext(ptr, ptr, i32, i32)
declare ptr @LLVMAddGlobal(ptr, ptr, ptr)
declare void @LLVMSetInitializer(ptr, ptr)
declare void @LLVMSetGlobalConstant(ptr, i32)
declare void @LLVMSetLinkage(ptr, i32)
declare ptr @LLVMArrayType2(ptr, i64)
declare ptr @LLVMBuildPtrToInt(ptr, ptr, ptr, ptr)
declare ptr @LLVMInt8TypeInContext(ptr)

@.vstr_name = private unnamed_addr constant [6 x i8] c".vstr\00"
@.lps_data_name = private unnamed_addr constant [9 x i8] c"str.data\00"
@.lps_i64_name = private unnamed_addr constant [8 x i8] c"str.i64\00"

; vela_make_lps_global — Create a length-prefixed string global constant.
; Layout: <{ i64 len, [len+1 x i8] data\00 }>
; Returns: i64 (ptrtoint of pointer to data portion, offset +8)
;
; Args: ctx (LLVMContextRef), mod (LLVMModuleRef), builder (LLVMBuilderRef),
;       str (char*), len (i64)
define i64 @vela_make_lps_global(i64 %ctx_i, i64 %mod_i, i64 %builder_i, i64 %str_i, i64 %len) {
entry:
  %ctx = inttoptr i64 %ctx_i to ptr
  ; Get i64 type and delegate to sized version
  %ty_i64 = call ptr @LLVMInt64TypeInContext(ptr %ctx)
  %ty_i64_i = ptrtoint ptr %ty_i64 to i64
  %r = call i64 @vela_make_lps_global_sized(i64 %ctx_i, i64 %mod_i, i64 %builder_i, i64 %str_i, i64 %len, i64 %ty_i64_i)
  ret i64 %r
}

; vela_make_lps_global_sized — Target-aware length-prefixed string constant.
; Like vela_make_lps_global but uses caller-provided integer type for the
; length field and return ptrtoint. For AVR: i16, ARM32: i32, host: i64.
;
; Args: ctx, mod, builder, str, len, ty_int (LLVMTypeRef for length field)
define i64 @vela_make_lps_global_sized(i64 %ctx_i, i64 %mod_i, i64 %builder_i, i64 %str_i, i64 %len, i64 %ty_int_i) {
entry:
  %ctx = inttoptr i64 %ctx_i to ptr
  %mod = inttoptr i64 %mod_i to ptr
  %builder = inttoptr i64 %builder_i to ptr
  %str = inttoptr i64 %str_i to ptr
  %ty_int = inttoptr i64 %ty_int_i to ptr

  ; Get LLVM types
  %ty_i8 = call ptr @LLVMInt8TypeInContext(ptr %ctx)

  ; Array type: [len+1 x i8] (includes null terminator)
  %arr_len = add i64 %len, 1
  %arr_ty = call ptr @LLVMArrayType2(ptr %ty_i8, i64 %arr_len)

  ; Packed struct type: <{ ty_int, [len+1 x i8] }>
  %types = alloca ptr, i32 2
  store ptr %ty_int, ptr %types
  %types_1 = getelementptr ptr, ptr %types, i32 1
  store ptr %arr_ty, ptr %types_1
  %struct_ty = call ptr @LLVMStructTypeInContext(ptr %ctx, ptr %types, i32 2, i32 1)

  ; Create length constant using the target integer type
  %len_const = call ptr @LLVMConstInt(ptr %ty_int, i64 %len, i32 0)

  ; Create string data constant (null-terminated)
  %len32 = trunc i64 %len to i32
  %str_const = call ptr @LLVMConstStringInContext(ptr %ctx, ptr %str, i32 %len32, i32 0)

  ; Create packed struct constant: <{ ty_int len, [len+1 x i8] data\00 }>
  %vals = alloca ptr, i32 2
  store ptr %len_const, ptr %vals
  %vals_1 = getelementptr ptr, ptr %vals, i32 1
  store ptr %str_const, ptr %vals_1
  %struct_const = call ptr @LLVMConstStructInContext(ptr %ctx, ptr %vals, i32 2, i32 1)

  ; Add as global constant with private linkage (avoid duplicate symbols across modules)
  %global = call ptr @LLVMAddGlobal(ptr %mod, ptr %struct_ty, ptr @.vstr_name)
  call void @LLVMSetInitializer(ptr %global, ptr %struct_const)
  call void @LLVMSetGlobalConstant(ptr %global, i32 1)
  call void @LLVMSetLinkage(ptr %global, i32 8)  ; 8 = LLVMPrivateLinkage

  ; GEP to data portion (field index 1 = past the length field)
  %data_gep = call ptr @LLVMBuildStructGEP2(ptr %builder, ptr %struct_ty, ptr %global, i32 1, ptr @.lps_data_name)

  ; Convert to target integer type for the ABI
  %result = call ptr @LLVMBuildPtrToInt(ptr %builder, ptr %data_gep, ptr %ty_int, ptr @.lps_i64_name)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; ============================================================
; String utilities
; ============================================================

declare ptr @malloc(i64)
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

; vela_str_concat3 — Concatenate three strings: a + b + c
; Used for method name mangling: type_name + "." + method_name
; Returns: heap-allocated length-prefixed string (pointer to data portion)
; Layout: [i64 len][data...]['\0']
define ptr @vela_str_concat3(ptr %a, ptr %b, ptr %c) {
entry:
  %la = call i64 @strlen(ptr %a)
  %lb = call i64 @strlen(ptr %b)
  %lc = call i64 @strlen(ptr %c)
  %lab = add i64 %la, %lb
  %labc = add i64 %lab, %lc
  ; Allocate: 8 (length prefix) + total_len + 1 (null terminator)
  %alloc_size = add i64 %labc, 9
  %raw = call ptr @malloc(i64 %alloc_size)
  ; Store length at offset 0
  store i64 %labc, ptr %raw
  ; Data starts at offset 8
  %data = getelementptr i8, ptr %raw, i64 8
  ; copy a
  call void @llvm.memcpy.p0.p0.i64(ptr %data, ptr %a, i64 %la, i1 false)
  ; copy b
  %p1 = getelementptr i8, ptr %data, i64 %la
  call void @llvm.memcpy.p0.p0.i64(ptr %p1, ptr %b, i64 %lb, i1 false)
  ; copy c
  %p2 = getelementptr i8, ptr %p1, i64 %lb
  call void @llvm.memcpy.p0.p0.i64(ptr %p2, ptr %c, i64 %lc, i1 false)
  ; null-terminate
  %p3 = getelementptr i8, ptr %p2, i64 %lc
  store i8 0, ptr %p3
  ; Return pointer to data portion (not the allocation start)
  ret ptr %data
}

declare i64 @strlen(ptr)

; vela_fn_type_get_param_type(fn_type, index) → param type at given index
; Uses LLVMGetParamTypes to extract all param types, then indexes.
declare void @LLVMGetParamTypes(ptr, ptr)
declare i32 @LLVMCountParamTypes(ptr)

define ptr @vela_fn_type_get_param_type(ptr %fn_ty, i64 %idx) {
  %count = call i32 @LLVMCountParamTypes(ptr %fn_ty)
  %count64 = zext i32 %count to i64
  ; Bounds check: return null if index >= param count
  %oob = icmp uge i64 %idx, %count64
  br i1 %oob, label %bad, label %ok
bad:
  ret ptr null
ok:
  ; Allocate stack array for param types (cap at 256 — see P-LIVE-049).
  ; LLVMGetParamTypes always writes %count entries unconditionally, so the
  ; alloca must be at least that large. Bail out for oversized fn types
  ; rather than risk a stack-smash.
  %too_many = icmp ugt i32 %count, 256
  br i1 %too_many, label %bad, label %do_get
do_get:
  %arr = alloca ptr, i64 256
  call void @LLVMGetParamTypes(ptr %fn_ty, ptr %arr)
  %idx_ok = icmp ult i64 %idx, 256
  br i1 %idx_ok, label %read, label %bad
read:
  %ptr = getelementptr ptr, ptr %arr, i64 %idx
  %ty = load ptr, ptr %ptr
  ret ptr %ty
}

; ============================================================
; DEC-094: Dynamic dispatch (vtable) helpers
; ============================================================

declare ptr @LLVMConstArray2(ptr, ptr, i64)
declare ptr @LLVMGetNamedGlobal(ptr, ptr)

; vela_const_array_from_list — Create a constant array from a List<u64>.
; Extracts the data pointer from the List struct and calls LLVMConstArray2.
; Args: elem_type (LLVMTypeRef as i64), list (ptr to List<u64>), count (i64)
; Returns: LLVMValueRef as i64
define i64 @vela_const_array_from_list(i64 %elem_type, i64 %list, i64 %count) {
entry:
  %tp = inttoptr i64 %elem_type to ptr
  %has_list = icmp ne i64 %list, 0
  br i1 %has_list, label %with_list, label %empty

empty:
  %r0 = call ptr @LLVMConstArray2(ptr %tp, ptr null, i64 0)
  %rv0 = ptrtoint ptr %r0 to i64
  ret i64 %rv0

with_list:
  ; List layout: { ptr data, i64 len, i64 cap }
  %list_ptr = inttoptr i64 %list to ptr
  %data_ptr_ptr = getelementptr { ptr, i64, i64 }, ptr %list_ptr, i32 0, i32 0
  %data_ptr = load ptr, ptr %data_ptr_ptr
  ; data_ptr points to i64[] where each element is an LLVMValueRef.
  ; Since sizeof(ptr) == sizeof(i64) on 64-bit, pass directly as ptr[].
  %result = call ptr @LLVMConstArray2(ptr %tp, ptr %data_ptr, i64 %count)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; vela_get_named_global — Wrapper for LLVMGetNamedGlobal.
; Args: module (LLVMModuleRef as i64), name (string/ptr)
; Returns: LLVMValueRef as i64 (0 if not found)
define i64 @vela_get_named_global(i64 %module, i64 %name) {
entry:
  %mp = inttoptr i64 %module to ptr
  %np = inttoptr i64 %name to ptr
  %result = call ptr @LLVMGetNamedGlobal(ptr %mp, ptr %np)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

; ============================================================
; M1 fixed-size arrays: element GEP with a dynamic index
; ============================================================

declare ptr @LLVMBuildInBoundsGEP2(ptr %builder, ptr %ty, ptr %ptr, ptr %indices, i32 %num, ptr %name)

; vela_build_elem_gep - GEP one element into a T* base with a runtime index.
; The LLVM C API takes LLVMValueRef* for the index list, which Vela source
; cannot construct (P-LIVE-014); this shim materialises the 1-element array.
; Args: builder, elem_type (LLVMTypeRef), base_ptr (LLVMValueRef),
;       index (LLVMValueRef), name (C string)
; Returns: LLVMValueRef (pointer to the element)
define i64 @vela_build_elem_gep(i64 %builder, i64 %elem_ty, i64 %base, i64 %idx, i64 %name) {
entry:
  %b = inttoptr i64 %builder to ptr
  %t = inttoptr i64 %elem_ty to ptr
  %p = inttoptr i64 %base to ptr
  %i = inttoptr i64 %idx to ptr
  %nm = inttoptr i64 %name to ptr
  %slot = alloca ptr, align 8
  store ptr %i, ptr %slot, align 8
  %result = call ptr @LLVMBuildInBoundsGEP2(ptr %b, ptr %t, ptr %p, ptr %slot, i32 1, ptr %nm)
  %r = ptrtoint ptr %result to i64
  ret i64 %r
}

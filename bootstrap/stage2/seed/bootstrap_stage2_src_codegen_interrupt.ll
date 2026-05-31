; ModuleID = 'bootstrap/stage2/src/codegen/interrupt.vl'
source_filename = "bootstrap/stage2/src/codegen/interrupt.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cortex-m\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm32\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"riscv\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"no_alloc\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"no_async\00" }>
@.vstr.9 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"no_blocking\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"no_panic\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"no_fpu\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"blocking\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"panic\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fpu\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"error: total_vectors must be > 0\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"error: empty handler name at vector index\00" }>
@.vstr.22 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"error: negative vector index\00" }>
@.vstr.23 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"error: vector index out of range\00" }>
@.vstr.24 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"error: duplicate vector index\00" }>
@.vstr.25 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"error: cortex-m requires stack_top_addr > 0\00" }>
@.vstr.26 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"error: cortex-m index 0 reserved for stack pointer\00" }>
@.vstr.27 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"error: cortex-m requires reset handler at index 1\00" }>
@.vstr.28 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"error: aarch64 requires at least 16 vectors\00" }>
@.vstr.29 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"error: aarch64 missing mandatory vector index\00" }>
@.vstr.30 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"error: riscv trap_mode must be 0 or 1\00" }>
@.vstr.31 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"error: riscv trap_mode must be 0 or 1\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"error: ISR name must not be empty\00" }>
@.vstr.35 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"error: stack_budget must be >= 0\00" }>
@.vstr.36 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"error: vector_index must be >= 0\00" }>
@.vstr.37 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"error: ISR must have no_panic constraint per DEC-047\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"error: ISR has \00" }>
@.vstr.41 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c" constraint but callee has '\00" }>
@.vstr.42 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"' effect\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c".isr_vector\00" }>
@.vstr.45 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c".vectors\00" }>
@.vstr.46 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c".exception_vectors\00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c".vectors\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c".trap_vector\00" }>
@.vstr.49 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".idt\00" }>
@.vstr.50 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c".vectors\00" }>
@.vstr.51 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"__vela_default_handler\00" }>
@.vstr.52 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"current_sp0\00" }>
@.vstr.53 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"current_spx\00" }>
@.vstr.54 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"lower_a64\00" }>
@.vstr.55 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"lower_a32\00" }>
@.vstr.56 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"sync\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"irq\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fiq\00" }>
@.vstr.60 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"serror\00" }>
@.vstr.61 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

define i64 @VectorTableKind.VecCortexM() {
entry:
  ret i64 0
}

define i64 @VectorTableKind.VecArm32() {
entry:
  ret i64 1
}

define i64 @VectorTableKind.VecAArch64() {
entry:
  ret i64 2
}

define i64 @VectorTableKind.VecAvr() {
entry:
  ret i64 3
}

define i64 @VectorTableKind.VecRiscV() {
entry:
  ret i64 4
}

define i64 @VectorTableKind.VecX86_64() {
entry:
  ret i64 5
}

define i64 @IsrConstraint.IsrNoAlloc() {
entry:
  ret i64 0
}

define i64 @IsrConstraint.IsrNoAsync() {
entry:
  ret i64 1
}

define i64 @IsrConstraint.IsrNoBlocking() {
entry:
  ret i64 2
}

define i64 @IsrConstraint.IsrNoPanic() {
entry:
  ret i64 3
}

define i64 @IsrConstraint.IsrNoFpu() {
entry:
  ret i64 4
}

define i64 @VectorEntry.__field_get_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %index = load i64, ptr %f.ptr, align 8
  ret i64 %index
}

define i64 @VectorEntry.__field_set_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorEntry.__field_get_handler_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %handler_name = load i64, ptr %f.ptr, align 8
  ret i64 %handler_name
}

define i64 @VectorEntry.__field_set_handler_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorEntry.__field_get_is_default(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_default = load i64, ptr %f.ptr, align 8
  ret i64 %is_default
}

define i64 @VectorEntry.__field_set_is_default(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @VectorTableDef.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_chip_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %chip_name = load i64, ptr %f.ptr, align 8
  ret i64 %chip_name
}

define i64 @VectorTableDef.__field_set_chip_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_stack_top_addr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %stack_top_addr = load i64, ptr %f.ptr, align 8
  ret i64 %stack_top_addr
}

define i64 @VectorTableDef.__field_set_stack_top_addr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @VectorTableDef.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_total_vectors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %total_vectors = load i64, ptr %f.ptr, align 8
  ret i64 %total_vectors
}

define i64 @VectorTableDef.__field_set_total_vectors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_link_section(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %link_section = load i64, ptr %f.ptr, align 8
  ret i64 %link_section
}

define i64 @VectorTableDef.__field_set_link_section(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_trap_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %trap_mode = load i64, ptr %f.ptr, align 8
  ret i64 %trap_mode
}

define i64 @VectorTableDef.__field_set_trap_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @IsrDef.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_constraints(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %constraints = load i64, ptr %f.ptr, align 8
  ret i64 %constraints
}

define i64 @IsrDef.__field_set_constraints(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_uses_fpu(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %uses_fpu = load i64, ptr %f.ptr, align 8
  ret i64 %uses_fpu
}

define i64 @IsrDef.__field_set_uses_fpu(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_stack_budget(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %stack_budget = load i64, ptr %f.ptr, align 8
  ret i64 %stack_budget
}

define i64 @IsrDef.__field_set_stack_budget(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_vector_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %vector_index = load i64, ptr %f.ptr, align 8
  ret i64 %vector_index
}

define i64 @IsrDef.__field_set_vector_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @vector_table_kind_id(i64 %0) !dbg !2 {
entry:
  %k = alloca i64, align 8
  store i64 %0, ptr %k, align 8
  %k1 = load i64, ptr %k, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %k1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 99, !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !15

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !15
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !9
}

define i64 @isr_constraint_id(i64 %0) !dbg !16 {
entry:
  %c = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %c, align 8, !dbg !10
  %c1 = load i64, ptr %c, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %c1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 99, !dbg !18

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !19

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !19
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !19

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !20

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !20
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !20

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !21

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !21
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !21

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !22

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !22
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !22

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !17
}

define i64 @vector_table_kind_name(i64 %0) !dbg !23 {
entry:
  %k = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %k, align 8, !dbg !18
  %k1 = load i64, ptr %k, align 8, !dbg !18, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res, align 8, !dbg !18
  %tag = and i64 %k1, 255, !dbg !18
  %match.cmp = icmp eq i64 %tag, 0, !dbg !18
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !18

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !25

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !27

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !27

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !28

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !28
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !28

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !29

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !29
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !29

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !30

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !30
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !30

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !24
}

define i64 @isr_constraint_name(i64 %0) !dbg !31 {
entry:
  %c = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %c, align 8, !dbg !25
  %c1 = load i64, ptr %c, align 8, !dbg !25, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !25
  store i64 0, ptr %match.res, align 8, !dbg !25
  %tag = and i64 %c1, 255, !dbg !25
  %match.cmp = icmp eq i64 %tag, 0, !dbg !25
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !25

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !33

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !34

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !34

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !35

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !35
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !35

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !36

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !36
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !36

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !37

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !37
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !37

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !32
}

define i64 @isr_constraint_effect(i64 %0) !dbg !38 {
entry:
  %c = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %c, align 8, !dbg !33
  %c1 = load i64, ptr %c, align 8, !dbg !33, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %c1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 0, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !39
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !40

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !41

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !41
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !41

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !42

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !42
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !42

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !43

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !43
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !43

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !44

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !44
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !44

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !39
}

define i64 @new_vector_entry(i64 %0, i64 %1, i64 %2) !dbg !45 {
entry:
  %index = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %index, align 8, !dbg !40
  %handler_name = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %handler_name, align 8, !dbg !40
  %is_default = alloca i64, align 8, !dbg !40
  store i64 %2, ptr %is_default, align 8, !dbg !40
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !46
  %index1 = load i64, ptr %index, align 8, !dbg !46, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !46
  store i64 %index1, ptr %field, align 8, !dbg !46
  %handler_name2 = load i64, ptr %handler_name, align 8, !dbg !46, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !46
  store i64 %handler_name2, ptr %field3, align 8, !dbg !46
  %is_default4 = load i64, ptr %is_default, align 8, !dbg !46, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !46
  store i64 %is_default4, ptr %field5, align 8, !dbg !46
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !46
  ret i64 %struct.i64, !dbg !46
}

declare noalias ptr @malloc(i32)

define i64 @new_vector_table_def(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !47 {
entry:
  %kind = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %kind, align 8, !dbg !46
  %chip_name = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %chip_name, align 8, !dbg !46
  %total_vectors = alloca i64, align 8, !dbg !46
  store i64 %2, ptr %total_vectors, align 8, !dbg !46
  %link_section = alloca i64, align 8, !dbg !46
  store i64 %3, ptr %link_section, align 8, !dbg !46
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %kind1 = load i64, ptr %kind, align 8, !dbg !48, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 %kind1, ptr %field, align 8, !dbg !48
  %chip_name2 = load i64, ptr %chip_name, align 8, !dbg !48, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 %chip_name2, ptr %field3, align 8, !dbg !48
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !48
  store i64 0, ptr %field4, align 8, !dbg !48
  %call = call i64 @List.new(), !dbg !48
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !48
  store i64 %call, ptr %field5, align 8, !dbg !48
  %total_vectors6 = load i64, ptr %total_vectors, align 8, !dbg !48, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !48
  store i64 %total_vectors6, ptr %field7, align 8, !dbg !48
  %link_section8 = load i64, ptr %link_section, align 8, !dbg !48, !tbaa !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !48
  store i64 %link_section8, ptr %field9, align 8, !dbg !48
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !48
  store i64 0, ptr %field10, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  ret i64 %struct.i64, !dbg !48
}

declare i64 @List.new()

define i64 @new_isr_def(i64 %0, i64 %1) !dbg !49 {
entry:
  %name = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %name, align 8, !dbg !48
  %vector_index = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %vector_index, align 8, !dbg !48
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !50
  %name1 = load i64, ptr %name, align 8, !dbg !50, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !50
  store i64 %name1, ptr %field, align 8, !dbg !50
  %call = call i64 @List.new(), !dbg !50
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !50
  store i64 %call, ptr %field2, align 8, !dbg !50
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !50
  store i64 0, ptr %field3, align 8, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !50
  store i64 0, ptr %field4, align 8, !dbg !50
  %vector_index5 = load i64, ptr %vector_index, align 8, !dbg !50, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !50
  store i64 %vector_index5, ptr %field6, align 8, !dbg !50
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !50
  ret i64 %struct.i64, !dbg !50
}

define i64 @vector_table_add_entry(i64 %0, i64 %1) !dbg !51 {
entry:
  %def = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %def, align 8, !dbg !50
  %entry1 = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %entry1, align 8, !dbg !50
  %def2 = load i64, ptr %def, align 8, !dbg !50, !tbaa !5
  %s.ptr = inttoptr i64 %def2 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !50
  %entries = load i64, ptr %field, align 8, !dbg !50
  %entry3 = load i64, ptr %entry1, align 8, !dbg !50, !tbaa !5
  %call = call i64 @List.push(i64 %entries, i64 %entry3), !dbg !50
  ret i64 %call, !dbg !50
}

declare i64 @List.push(i64, i64)

define i64 @vector_table_set_stack_top(i64 %0, i64 %1) !dbg !52 {
entry:
  %def = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %def, align 8, !dbg !50
  %addr = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %addr, align 8, !dbg !50
  %addr1 = load i64, ptr %addr, align 8, !dbg !53, !tbaa !5
  %def2 = load i64, ptr %def, align 8, !dbg !53, !tbaa !5
  %s.ptr = inttoptr i64 %def2 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !53
  store i64 %addr1, ptr %field, align 8, !dbg !53
  ret i64 %addr1, !dbg !53
}

define i64 @vector_table_find_entry(i64 %0, i64 %1) !dbg !54 {
entry:
  %def = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %def, align 8, !dbg !53
  %index = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %index, align 8, !dbg !53
  %pos = alloca i64, align 8, !dbg !59
  store i64 0, ptr %pos, align 8, !dbg !59, !tbaa !5
    #dbg_declare(ptr %pos, !56, !DIExpression(), !60)
  %def1 = load i64, ptr %def, align 8, !dbg !61, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !61
  %entries = load i64, ptr %field, align 8, !dbg !61
  %call = call i64 @List.len(i64 %entries), !dbg !61
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
  br label %for.cond, !dbg !61

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !61
  %cmp = icmp slt i64 %i2, %call, !dbg !61
  br i1 %cmp, label %for.body, label %for.end, !dbg !61

for.body:                                         ; preds = %for.cond
  %def3 = load i64, ptr %def, align 8, !dbg !62, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !62
  %entries6 = load i64, ptr %field5, align 8, !dbg !62
  %i7 = load i64, ptr %i, align 8, !dbg !62, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries6, i64 %i7), !dbg !62
  %e = alloca i64, align 8, !dbg !62
  store i64 %tget, ptr %e, align 8, !dbg !62
    #dbg_declare(ptr %e, !58, !DIExpression(), !63)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !62
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !62
  %index10 = load i64, ptr %field9, align 8, !dbg !62
  %index11 = load i64, ptr %index, align 8, !dbg !62, !tbaa !5
  %eq = icmp eq i64 %index10, %index11, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !64
  %i.next = add i64 %i.cur, 1, !dbg !64
  store i64 %i.next, ptr %i, align 8, !dbg !64
  br label %for.cond, !dbg !64

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !65

then:                                             ; preds = %for.body
  %pos12 = load i64, ptr %pos, align 8, !dbg !66, !tbaa !5
  ret i64 %pos12, !dbg !66

else:                                             ; preds = %for.body
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %pos13 = load i64, ptr %pos, align 8, !dbg !64, !tbaa !5
  %add = add i64 %pos13, 1, !dbg !64
  store i64 %add, ptr %pos, align 8, !dbg !64, !tbaa !5
  br label %for.inc, !dbg !64
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @vector_table_count_defaults(i64 %0) !dbg !67 {
entry:
  %def = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %def, align 8, !dbg !65
  %count = alloca i64, align 8, !dbg !71
  store i64 0, ptr %count, align 8, !dbg !71, !tbaa !5
    #dbg_declare(ptr %count, !69, !DIExpression(), !72)
  %def1 = load i64, ptr %def, align 8, !dbg !73, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !73
  %entries = load i64, ptr %field, align 8, !dbg !73
  %call = call i64 @List.len(i64 %entries), !dbg !73
  %i = alloca i64, align 8, !dbg !73
  store i64 0, ptr %i, align 8, !dbg !73
  br label %for.cond, !dbg !73

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !73
  %cmp = icmp slt i64 %i2, %call, !dbg !73
  br i1 %cmp, label %for.body, label %for.end, !dbg !73

for.body:                                         ; preds = %for.cond
  %def3 = load i64, ptr %def, align 8, !dbg !74, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !74
  %entries6 = load i64, ptr %field5, align 8, !dbg !74
  %i7 = load i64, ptr %i, align 8, !dbg !74, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries6, i64 %i7), !dbg !74
  %e = alloca i64, align 8, !dbg !74
  store i64 %tget, ptr %e, align 8, !dbg !74
    #dbg_declare(ptr %e, !70, !DIExpression(), !75)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !74
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !74
  %is_default = load i64, ptr %field9, align 8, !dbg !74
  %cond = trunc i64 %is_default to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !76
  %i.next = add i64 %i.cur, 1, !dbg !76
  store i64 %i.next, ptr %i, align 8, !dbg !76
  br label %for.cond, !dbg !76

for.end:                                          ; preds = %for.cond
  %count11 = load i64, ptr %count, align 8, !dbg !77, !tbaa !5
  ret i64 %count11, !dbg !77

then:                                             ; preds = %for.body
  %count10 = load i64, ptr %count, align 8, !dbg !76, !tbaa !5
  %add = add i64 %count10, 1, !dbg !76
  store i64 %add, ptr %count, align 8, !dbg !76, !tbaa !5
  br label %merge, !dbg !76

else:                                             ; preds = %for.body
  br label %merge, !dbg !76

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !76
  br label %for.inc, !dbg !76
}

define i64 @isr_add_constraint(i64 %0, i64 %1) !dbg !78 {
entry:
  %isr = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %isr, align 8, !dbg !77
  %constraint = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %constraint, align 8, !dbg !77
  %isr1 = load i64, ptr %isr, align 8, !dbg !77, !tbaa !5
  %s.ptr = inttoptr i64 %isr1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %constraints = load i64, ptr %field, align 8, !dbg !77
  %constraint2 = load i64, ptr %constraint, align 8, !dbg !77, !tbaa !5
  %call = call i64 @List.push(i64 %constraints, i64 %constraint2), !dbg !77
  ret i64 %call, !dbg !77
}

define i64 @isr_has_constraint(i64 %0, i64 %1) !dbg !79 {
entry:
  %isr = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %isr, align 8, !dbg !77
  %constraint = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %constraint, align 8, !dbg !77
  %constraint1 = load i64, ptr %constraint, align 8, !dbg !83, !tbaa !5
  %call = call i64 @isr_constraint_id(i64 %constraint1), !dbg !83
  %target = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %target, align 8, !dbg !83
    #dbg_declare(ptr %target, !81, !DIExpression(), !84)
  %isr2 = load i64, ptr %isr, align 8, !dbg !85, !tbaa !5
  %s.ptr = inttoptr i64 %isr2 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !85
  %constraints = load i64, ptr %field, align 8, !dbg !85
  %call3 = call i64 @List.len(i64 %constraints), !dbg !85
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85
  br label %for.cond, !dbg !85

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !85
  %cmp = icmp slt i64 %i4, %call3, !dbg !85
  br i1 %cmp, label %for.body, label %for.end, !dbg !85

for.body:                                         ; preds = %for.cond
  %isr5 = load i64, ptr %isr, align 8, !dbg !86, !tbaa !5
  %s.ptr6 = inttoptr i64 %isr5 to ptr, !dbg !86
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !86
  %constraints8 = load i64, ptr %field7, align 8, !dbg !86
  %i9 = load i64, ptr %i, align 8, !dbg !86, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %constraints8, i64 %i9), !dbg !86
  %c = alloca i64, align 8, !dbg !86
  store i64 %tget, ptr %c, align 8, !dbg !86
    #dbg_declare(ptr %c, !82, !DIExpression(), !87)
  %call10 = call i64 @isr_constraint_id(i64 %tget), !dbg !86
  %eq = icmp eq i64 %call10, %call, !dbg !86
  %eq.i64 = zext i1 %eq to i64, !dbg !86
  %cond = trunc i64 %eq.i64 to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !88
  %i.next = add i64 %i.cur, 1, !dbg !88
  store i64 %i.next, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !89

then:                                             ; preds = %for.body
  ret i64 1, !dbg !88

else:                                             ; preds = %for.body
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  br label %for.inc, !dbg !88
}

define i64 @validate_vector_table(i64 %0) !dbg !90 {
entry:
  %def = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %def, align 8, !dbg !89
  %def1 = load i64, ptr %def, align 8, !dbg !89, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !89
  %total_vectors = load i64, ptr %field, align 8, !dbg !89
  %lt = icmp slt i64 %total_vectors, 1, !dbg !89
  %lt.i64 = zext i1 %lt to i64, !dbg !89
  %cond = trunc i64 %lt.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %def2 = load i64, ptr %def, align 8, !dbg !102, !tbaa !5
  %s.ptr3 = inttoptr i64 %def2 to ptr, !dbg !102
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !102
  %kind = load i64, ptr %field4, align 8, !dbg !102
  %call = call i64 @vector_table_kind_id(i64 %kind), !dbg !102
  %kid = alloca i64, align 8, !dbg !102
  store i64 %call, ptr %kid, align 8, !dbg !102
    #dbg_declare(ptr %kid, !92, !DIExpression(), !103)
  %max_idx = alloca i64, align 8, !dbg !104
  %def5 = load i64, ptr %def, align 8, !dbg !104, !tbaa !5
  %s.ptr6 = inttoptr i64 %def5 to ptr, !dbg !104
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !104
  %total_vectors8 = load i64, ptr %field7, align 8, !dbg !104
  store i64 %total_vectors8, ptr %max_idx, align 8, !dbg !104, !tbaa !5
    #dbg_declare(ptr %max_idx, !93, !DIExpression(), !105)
  %eq = icmp eq i64 %call, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond9, label %then10, label %else11, !dbg !104

then10:                                           ; preds = %merge
  %def13 = load i64, ptr %def, align 8, !dbg !106, !tbaa !5
  %s.ptr14 = inttoptr i64 %def13 to ptr, !dbg !106
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !106
  %total_vectors16 = load i64, ptr %field15, align 8, !dbg !106
  %call17 = call i64 @cortex_m_total_entries(i64 %total_vectors16), !dbg !106
  store i64 %call17, ptr %max_idx, align 8, !dbg !106, !tbaa !5
  br label %merge12, !dbg !106

else11:                                           ; preds = %merge
  br label %merge12, !dbg !106

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call17, %then10 ], [ 0, %else11 ], !dbg !106
  %def18 = load i64, ptr %def, align 8, !dbg !107, !tbaa !5
  %s.ptr19 = inttoptr i64 %def18 to ptr, !dbg !107
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !107
  %entries = load i64, ptr %field20, align 8, !dbg !107
  %call21 = call i64 @List.len(i64 %entries), !dbg !107
  %i = alloca i64, align 8, !dbg !107
  store i64 0, ptr %i, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.cond:                                         ; preds = %for.inc, %merge12
  %i22 = load i64, ptr %i, align 8, !dbg !107
  %cmp = icmp slt i64 %i22, %call21, !dbg !107
  br i1 %cmp, label %for.body, label %for.end, !dbg !107

for.body:                                         ; preds = %for.cond
  %def23 = load i64, ptr %def, align 8, !dbg !108, !tbaa !5
  %s.ptr24 = inttoptr i64 %def23 to ptr, !dbg !108
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !108
  %entries26 = load i64, ptr %field25, align 8, !dbg !108
  %i27 = load i64, ptr %i, align 8, !dbg !108, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries26, i64 %i27), !dbg !108
  %e = alloca i64, align 8, !dbg !108
  store i64 %tget, ptr %e, align 8, !dbg !108
    #dbg_declare(ptr %e, !94, !DIExpression(), !109)
  %s.ptr28 = inttoptr i64 %tget to ptr, !dbg !108
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !108
  %handler_name = load i64, ptr %field29, align 8, !dbg !108
  %streq = call i64 @str_eq(i64 %handler_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !108
  %cond30 = trunc i64 %streq to i1, !dbg !108
  br i1 %cond30, label %then31, label %else32, !dbg !108

for.inc:                                          ; preds = %merge33
  %i.cur = load i64, ptr %i, align 8, !dbg !110
  %i.next = add i64 %i.cur, 1, !dbg !110
  store i64 %i.next, ptr %i, align 8, !dbg !110
  br label %for.cond, !dbg !110

for.end:                                          ; preds = %for.cond
  %def34 = load i64, ptr %def, align 8, !dbg !111, !tbaa !5
  %s.ptr35 = inttoptr i64 %def34 to ptr, !dbg !111
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !111
  %entries37 = load i64, ptr %field36, align 8, !dbg !111
  %call38 = call i64 @List.len(i64 %entries37), !dbg !111
  %i39 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i39, align 8, !dbg !111
  br label %for.cond40, !dbg !111

then31:                                           ; preds = %for.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !110

else32:                                           ; preds = %for.body
  br label %merge33, !dbg !110

merge33:                                          ; preds = %else32
  br label %for.inc, !dbg !110

for.cond40:                                       ; preds = %for.inc42, %for.end
  %i44 = load i64, ptr %i39, align 8, !dbg !111
  %cmp45 = icmp slt i64 %i44, %call38, !dbg !111
  br i1 %cmp45, label %for.body41, label %for.end43, !dbg !111

for.body41:                                       ; preds = %for.cond40
  %def46 = load i64, ptr %def, align 8, !dbg !112, !tbaa !5
  %s.ptr47 = inttoptr i64 %def46 to ptr, !dbg !112
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !112
  %entries49 = load i64, ptr %field48, align 8, !dbg !112
  %i50 = load i64, ptr %i39, align 8, !dbg !112, !tbaa !5
  %tget51 = call i64 @__typed_list_get_8(i64 %entries49, i64 %i50), !dbg !112
  %e52 = alloca i64, align 8, !dbg !112
  store i64 %tget51, ptr %e52, align 8, !dbg !112
    #dbg_declare(ptr %e52, !95, !DIExpression(), !113)
  %s.ptr53 = inttoptr i64 %tget51 to ptr, !dbg !112
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !112
  %index = load i64, ptr %field54, align 8, !dbg !112
  %lt55 = icmp slt i64 %index, 0, !dbg !112
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !112
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !112
  br i1 %cond57, label %then58, label %else59, !dbg !112

for.inc42:                                        ; preds = %merge68
  %i.cur69 = load i64, ptr %i39, align 8, !dbg !114
  %i.next70 = add i64 %i.cur69, 1, !dbg !114
  store i64 %i.next70, ptr %i39, align 8, !dbg !114
  br label %for.cond40, !dbg !114

for.end43:                                        ; preds = %for.cond40
  %def71 = load i64, ptr %def, align 8, !dbg !115, !tbaa !5
  %s.ptr72 = inttoptr i64 %def71 to ptr, !dbg !115
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 3, !dbg !115
  %entries74 = load i64, ptr %field73, align 8, !dbg !115
  %call75 = call i64 @List.len(i64 %entries74), !dbg !115
  %i76 = alloca i64, align 8, !dbg !115
  store i64 0, ptr %i76, align 8, !dbg !115
  br label %for.cond77, !dbg !115

then58:                                           ; preds = %for.body41
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !116

else59:                                           ; preds = %for.body41
  br label %merge60, !dbg !116

merge60:                                          ; preds = %else59
  %s.ptr61 = inttoptr i64 %tget51 to ptr, !dbg !116
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !116
  %index63 = load i64, ptr %field62, align 8, !dbg !116
  %max_idx64 = load i64, ptr %max_idx, align 8, !dbg !116, !tbaa !5
  %ge = icmp sge i64 %index63, %max_idx64, !dbg !116
  %ge.i64 = zext i1 %ge to i64, !dbg !116
  %cond65 = trunc i64 %ge.i64 to i1, !dbg !116
  br i1 %cond65, label %then66, label %else67, !dbg !116

then66:                                           ; preds = %merge60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !114

else67:                                           ; preds = %merge60
  br label %merge68, !dbg !114

merge68:                                          ; preds = %else67
  br label %for.inc42, !dbg !114

for.cond77:                                       ; preds = %for.inc79, %for.end43
  %i81 = load i64, ptr %i76, align 8, !dbg !115
  %cmp82 = icmp slt i64 %i81, %call75, !dbg !115
  br i1 %cmp82, label %for.body78, label %for.end80, !dbg !115

for.body78:                                       ; preds = %for.cond77
  %def83 = load i64, ptr %def, align 8, !dbg !117, !tbaa !5
  %s.ptr84 = inttoptr i64 %def83 to ptr, !dbg !117
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 3, !dbg !117
  %entries86 = load i64, ptr %field85, align 8, !dbg !117
  %i87 = load i64, ptr %i76, align 8, !dbg !117, !tbaa !5
  %tget88 = call i64 @__typed_list_get_8(i64 %entries86, i64 %i87), !dbg !117
  %a = alloca i64, align 8, !dbg !117
  store i64 %tget88, ptr %a, align 8, !dbg !117
    #dbg_declare(ptr %a, !96, !DIExpression(), !118)
  %dup_count = alloca i64, align 8, !dbg !119
  store i64 0, ptr %dup_count, align 8, !dbg !119, !tbaa !5
    #dbg_declare(ptr %dup_count, !97, !DIExpression(), !120)
  %def89 = load i64, ptr %def, align 8, !dbg !121, !tbaa !5
  %s.ptr90 = inttoptr i64 %def89 to ptr, !dbg !121
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 3, !dbg !121
  %entries92 = load i64, ptr %field91, align 8, !dbg !121
  %call93 = call i64 @List.len(i64 %entries92), !dbg !121
  %j = alloca i64, align 8, !dbg !121
  store i64 0, ptr %j, align 8, !dbg !121
  br label %for.cond94, !dbg !121

for.inc79:                                        ; preds = %merge126
  %i.cur127 = load i64, ptr %i76, align 8, !dbg !122
  %i.next128 = add i64 %i.cur127, 1, !dbg !122
  store i64 %i.next128, ptr %i76, align 8, !dbg !122
  br label %for.cond77, !dbg !122

for.end80:                                        ; preds = %for.cond77
  %eq129 = icmp eq i64 %call, 0, !dbg !122
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !122
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !122
  br i1 %cond131, label %then132, label %else133, !dbg !122

for.cond94:                                       ; preds = %for.inc96, %for.body78
  %i98 = load i64, ptr %j, align 8, !dbg !121
  %cmp99 = icmp slt i64 %i98, %call93, !dbg !121
  br i1 %cmp99, label %for.body95, label %for.end97, !dbg !121

for.body95:                                       ; preds = %for.cond94
  %def100 = load i64, ptr %def, align 8, !dbg !123, !tbaa !5
  %s.ptr101 = inttoptr i64 %def100 to ptr, !dbg !123
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 3, !dbg !123
  %entries103 = load i64, ptr %field102, align 8, !dbg !123
  %j104 = load i64, ptr %j, align 8, !dbg !123, !tbaa !5
  %tget105 = call i64 @__typed_list_get_8(i64 %entries103, i64 %j104), !dbg !123
  %b = alloca i64, align 8, !dbg !123
  store i64 %tget105, ptr %b, align 8, !dbg !123
    #dbg_declare(ptr %b, !98, !DIExpression(), !124)
  %s.ptr106 = inttoptr i64 %tget88 to ptr, !dbg !123
  %field107 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 0, !dbg !123
  %index108 = load i64, ptr %field107, align 8, !dbg !123
  %s.ptr109 = inttoptr i64 %tget105 to ptr, !dbg !123
  %field110 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 0, !dbg !123
  %index111 = load i64, ptr %field110, align 8, !dbg !123
  %eq112 = icmp eq i64 %index108, %index111, !dbg !123
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !123
  %cond114 = trunc i64 %eq.i64113 to i1, !dbg !123
  br i1 %cond114, label %then115, label %else116, !dbg !123

for.inc96:                                        ; preds = %merge117
  %i.cur120 = load i64, ptr %j, align 8, !dbg !125
  %i.next121 = add i64 %i.cur120, 1, !dbg !125
  store i64 %i.next121, ptr %j, align 8, !dbg !125
  br label %for.cond94, !dbg !125

for.end97:                                        ; preds = %for.cond94
  %dup_count122 = load i64, ptr %dup_count, align 8, !dbg !125, !tbaa !5
  %gt = icmp sgt i64 %dup_count122, 1, !dbg !125
  %gt.i64 = zext i1 %gt to i64, !dbg !125
  %cond123 = trunc i64 %gt.i64 to i1, !dbg !125
  br i1 %cond123, label %then124, label %else125, !dbg !125

then115:                                          ; preds = %for.body95
  %dup_count118 = load i64, ptr %dup_count, align 8, !dbg !125, !tbaa !5
  %add = add i64 %dup_count118, 1, !dbg !125
  store i64 %add, ptr %dup_count, align 8, !dbg !125, !tbaa !5
  br label %merge117, !dbg !125

else116:                                          ; preds = %for.body95
  br label %merge117, !dbg !125

merge117:                                         ; preds = %else116, %then115
  %ifval119 = phi i64 [ %add, %then115 ], [ 0, %else116 ], !dbg !125
  br label %for.inc96, !dbg !125

then124:                                          ; preds = %for.end97
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !122

else125:                                          ; preds = %for.end97
  br label %merge126, !dbg !122

merge126:                                         ; preds = %else125
  br label %for.inc79, !dbg !122

then132:                                          ; preds = %for.end80
  %def135 = load i64, ptr %def, align 8, !dbg !122, !tbaa !5
  %s.ptr136 = inttoptr i64 %def135 to ptr, !dbg !122
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 2, !dbg !122
  %stack_top_addr = load i64, ptr %field137, align 8, !dbg !122
  %lt138 = icmp slt i64 %stack_top_addr, 1, !dbg !122
  %lt.i64139 = zext i1 %lt138 to i64, !dbg !122
  %cond140 = trunc i64 %lt.i64139 to i1, !dbg !122
  br i1 %cond140, label %then141, label %else142, !dbg !122

else133:                                          ; preds = %for.end80
  br label %merge134, !dbg !126

merge134:                                         ; preds = %else133, %merge188
  %ifval189 = phi i64 [ 0, %merge188 ], [ 0, %else133 ], !dbg !126
  %eq190 = icmp eq i64 %call, 2, !dbg !126
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !126
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !126
  br i1 %cond192, label %then193, label %else194, !dbg !126

then141:                                          ; preds = %then132
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !127

else142:                                          ; preds = %then132
  br label %merge143, !dbg !127

merge143:                                         ; preds = %else142
  %has_reset = alloca i64, align 8, !dbg !128
  store i64 0, ptr %has_reset, align 8, !dbg !128, !tbaa !5
    #dbg_declare(ptr %has_reset, !99, !DIExpression(), !129)
  %def144 = load i64, ptr %def, align 8, !dbg !130, !tbaa !5
  %s.ptr145 = inttoptr i64 %def144 to ptr, !dbg !130
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 3, !dbg !130
  %entries147 = load i64, ptr %field146, align 8, !dbg !130
  %call148 = call i64 @List.len(i64 %entries147), !dbg !130
  %i149 = alloca i64, align 8, !dbg !130
  store i64 0, ptr %i149, align 8, !dbg !130
  br label %for.cond150, !dbg !130

for.cond150:                                      ; preds = %for.inc152, %merge143
  %i154 = load i64, ptr %i149, align 8, !dbg !130
  %cmp155 = icmp slt i64 %i154, %call148, !dbg !130
  br i1 %cmp155, label %for.body151, label %for.end153, !dbg !130

for.body151:                                      ; preds = %for.cond150
  %def156 = load i64, ptr %def, align 8, !dbg !131, !tbaa !5
  %s.ptr157 = inttoptr i64 %def156 to ptr, !dbg !131
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 3, !dbg !131
  %entries159 = load i64, ptr %field158, align 8, !dbg !131
  %i160 = load i64, ptr %i149, align 8, !dbg !131, !tbaa !5
  %tget161 = call i64 @__typed_list_get_8(i64 %entries159, i64 %i160), !dbg !131
  %e162 = alloca i64, align 8, !dbg !131
  store i64 %tget161, ptr %e162, align 8, !dbg !131
    #dbg_declare(ptr %e162, !100, !DIExpression(), !132)
  %s.ptr163 = inttoptr i64 %tget161 to ptr, !dbg !131
  %field164 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 0, !dbg !131
  %index165 = load i64, ptr %field164, align 8, !dbg !131
  %eq166 = icmp eq i64 %index165, 1, !dbg !131
  %eq.i64167 = zext i1 %eq166 to i64, !dbg !131
  %cond168 = trunc i64 %eq.i64167 to i1, !dbg !131
  br i1 %cond168, label %then169, label %else170, !dbg !131

for.inc152:                                       ; preds = %merge181
  %i.cur182 = load i64, ptr %i149, align 8, !dbg !133
  %i.next183 = add i64 %i.cur182, 1, !dbg !133
  store i64 %i.next183, ptr %i149, align 8, !dbg !133
  br label %for.cond150, !dbg !133

for.end153:                                       ; preds = %for.cond150
  %has_reset184 = load i64, ptr %has_reset, align 8, !dbg !133, !tbaa !5
  %not.cmp = icmp eq i64 %has_reset184, 0, !dbg !133
  %not = zext i1 %not.cmp to i64, !dbg !133
  %cond185 = trunc i64 %not to i1, !dbg !133
  br i1 %cond185, label %then186, label %else187, !dbg !133

then169:                                          ; preds = %for.body151
  store i64 1, ptr %has_reset, align 8, !dbg !134, !tbaa !5
  br label %merge171, !dbg !134

else170:                                          ; preds = %for.body151
  br label %merge171, !dbg !134

merge171:                                         ; preds = %else170, %then169
  %ifval172 = phi i64 [ 1, %then169 ], [ 0, %else170 ], !dbg !134
  %s.ptr173 = inttoptr i64 %tget161 to ptr, !dbg !134
  %field174 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 0, !dbg !134
  %index175 = load i64, ptr %field174, align 8, !dbg !134
  %eq176 = icmp eq i64 %index175, 0, !dbg !134
  %eq.i64177 = zext i1 %eq176 to i64, !dbg !134
  %cond178 = trunc i64 %eq.i64177 to i1, !dbg !134
  br i1 %cond178, label %then179, label %else180, !dbg !134

then179:                                          ; preds = %merge171
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !133

else180:                                          ; preds = %merge171
  br label %merge181, !dbg !133

merge181:                                         ; preds = %else180
  br label %for.inc152, !dbg !133

then186:                                          ; preds = %for.end153
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !126

else187:                                          ; preds = %for.end153
  br label %merge188, !dbg !126

merge188:                                         ; preds = %else187
  br label %merge134, !dbg !126

then193:                                          ; preds = %merge134
  %def196 = load i64, ptr %def, align 8, !dbg !126, !tbaa !5
  %s.ptr197 = inttoptr i64 %def196 to ptr, !dbg !126
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr197, i32 0, i32 4, !dbg !126
  %total_vectors199 = load i64, ptr %field198, align 8, !dbg !126
  %lt200 = icmp slt i64 %total_vectors199, 16, !dbg !126
  %lt.i64201 = zext i1 %lt200 to i64, !dbg !126
  %cond202 = trunc i64 %lt.i64201 to i1, !dbg !126
  br i1 %cond202, label %then203, label %else204, !dbg !126

else194:                                          ; preds = %merge134
  br label %merge195, !dbg !135

merge195:                                         ; preds = %else194, %for.end209
  %ifval223 = phi i64 [ 0, %for.end209 ], [ 0, %else194 ], !dbg !135
  %eq224 = icmp eq i64 %call, 4, !dbg !135
  %eq.i64225 = zext i1 %eq224 to i64, !dbg !135
  %cond226 = trunc i64 %eq.i64225 to i1, !dbg !135
  br i1 %cond226, label %then227, label %else228, !dbg !135

then203:                                          ; preds = %then193
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !136

else204:                                          ; preds = %then193
  br label %merge205, !dbg !136

merge205:                                         ; preds = %else204
  %idx = alloca i64, align 8, !dbg !137
  store i64 0, ptr %idx, align 8, !dbg !137
  br label %for.cond206, !dbg !137

for.cond206:                                      ; preds = %for.inc208, %merge205
  %i210 = load i64, ptr %idx, align 8, !dbg !137
  %cmp211 = icmp slt i64 %i210, 16, !dbg !137
  br i1 %cmp211, label %for.body207, label %for.end209, !dbg !137

for.body207:                                      ; preds = %for.cond206
  %def212 = load i64, ptr %def, align 8, !dbg !137, !tbaa !5
  %idx213 = load i64, ptr %idx, align 8, !dbg !137, !tbaa !5
  %call214 = call i64 @vector_table_find_entry(i64 %def212, i64 %idx213), !dbg !137
  %eq215 = icmp eq i64 %call214, -1, !dbg !137
  %eq.i64216 = zext i1 %eq215 to i64, !dbg !137
  %cond217 = trunc i64 %eq.i64216 to i1, !dbg !137
  br i1 %cond217, label %then218, label %else219, !dbg !137

for.inc208:                                       ; preds = %merge220
  %i.cur221 = load i64, ptr %idx, align 8, !dbg !135
  %i.next222 = add i64 %i.cur221, 1, !dbg !135
  store i64 %i.next222, ptr %idx, align 8, !dbg !135
  br label %for.cond206, !dbg !135

for.end209:                                       ; preds = %for.cond206
  br label %merge195, !dbg !135

then218:                                          ; preds = %for.body207
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !135

else219:                                          ; preds = %for.body207
  br label %merge220, !dbg !135

merge220:                                         ; preds = %else219
  br label %for.inc208, !dbg !135

then227:                                          ; preds = %merge195
  %def230 = load i64, ptr %def, align 8, !dbg !135, !tbaa !5
  %s.ptr231 = inttoptr i64 %def230 to ptr, !dbg !135
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr231, i32 0, i32 6, !dbg !135
  %trap_mode = load i64, ptr %field232, align 8, !dbg !135
  %lt233 = icmp slt i64 %trap_mode, 0, !dbg !135
  %lt.i64234 = zext i1 %lt233 to i64, !dbg !135
  %cond235 = trunc i64 %lt.i64234 to i1, !dbg !135
  br i1 %cond235, label %then236, label %else237, !dbg !135

else228:                                          ; preds = %merge195
  br label %merge229, !dbg !138

merge229:                                         ; preds = %else228, %merge248
  %ifval249 = phi i64 [ 0, %merge248 ], [ 0, %else228 ], !dbg !138
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !139

then236:                                          ; preds = %then227
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !140

else237:                                          ; preds = %then227
  br label %merge238, !dbg !140

merge238:                                         ; preds = %else237
  %def239 = load i64, ptr %def, align 8, !dbg !140, !tbaa !5
  %s.ptr240 = inttoptr i64 %def239 to ptr, !dbg !140
  %field241 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr240, i32 0, i32 6, !dbg !140
  %trap_mode242 = load i64, ptr %field241, align 8, !dbg !140
  %gt243 = icmp sgt i64 %trap_mode242, 1, !dbg !140
  %gt.i64244 = zext i1 %gt243 to i64, !dbg !140
  %cond245 = trunc i64 %gt.i64244 to i1, !dbg !140
  br i1 %cond245, label %then246, label %else247, !dbg !140

then246:                                          ; preds = %merge238
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !138

else247:                                          ; preds = %merge238
  br label %merge248, !dbg !138

merge248:                                         ; preds = %else247
  br label %merge229, !dbg !138
}

define i64 @cortex_m_total_entries(i64 %0) !dbg !141 {
entry:
  %device_irqs = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %device_irqs, align 8, !dbg !142
  %device_irqs1 = load i64, ptr %device_irqs, align 8, !dbg !146, !tbaa !5
  %add = add i64 16, %device_irqs1, !dbg !146
  ret i64 %add, !dbg !146
}

declare i64 @str_eq(i64, i64)

define i64 @validate_isr(i64 %0) !dbg !147 {
entry:
  %isr = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %isr, align 8, !dbg !139
  %isr1 = load i64, ptr %isr, align 8, !dbg !139, !tbaa !5
  %s.ptr = inttoptr i64 %isr1 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !139
  %name = load i64, ptr %field, align 8, !dbg !139
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !139
  %cond = trunc i64 %streq to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %isr2 = load i64, ptr %isr, align 8, !dbg !148, !tbaa !5
  %s.ptr3 = inttoptr i64 %isr2 to ptr, !dbg !148
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !148
  %stack_budget = load i64, ptr %field4, align 8, !dbg !148
  %lt = icmp slt i64 %stack_budget, 0, !dbg !148
  %lt.i64 = zext i1 %lt to i64, !dbg !148
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !148
  br i1 %cond5, label %then6, label %else7, !dbg !148

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !149

else7:                                            ; preds = %merge
  br label %merge8, !dbg !149

merge8:                                           ; preds = %else7
  %isr9 = load i64, ptr %isr, align 8, !dbg !149, !tbaa !5
  %s.ptr10 = inttoptr i64 %isr9 to ptr, !dbg !149
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !149
  %vector_index = load i64, ptr %field11, align 8, !dbg !149
  %lt12 = icmp slt i64 %vector_index, 0, !dbg !149
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !149
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !149
  br i1 %cond14, label %then15, label %else16, !dbg !149

then15:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !150

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !150

merge17:                                          ; preds = %else16
  %isr18 = load i64, ptr %isr, align 8, !dbg !150, !tbaa !5
  %call = call i64 @isr_has_constraint(i64 %isr18, i64 3), !dbg !150
  %not.cmp = icmp eq i64 %call, 0, !dbg !150
  %not = zext i1 %not.cmp to i64, !dbg !150
  %cond19 = trunc i64 %not to i1, !dbg !150
  br i1 %cond19, label %then20, label %else21, !dbg !150

then20:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !151

else21:                                           ; preds = %merge17
  br label %merge22, !dbg !151

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !152
}

define i64 @check_isr_effect_violations(i64 %0, i64 %1) !dbg !153 {
entry:
  %isr = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %isr, align 8, !dbg !152
  %callee_effects = alloca i64, align 8, !dbg !152
  store i64 %1, ptr %callee_effects, align 8, !dbg !152
  %isr1 = load i64, ptr %isr, align 8, !dbg !159, !tbaa !5
  %s.ptr = inttoptr i64 %isr1 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !159
  %constraints = load i64, ptr %field, align 8, !dbg !159
  %call = call i64 @List.len(i64 %constraints), !dbg !159
  %i = alloca i64, align 8, !dbg !159
  store i64 0, ptr %i, align 8, !dbg !159
  br label %for.cond, !dbg !159

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !159
  %cmp = icmp slt i64 %i2, %call, !dbg !159
  br i1 %cmp, label %for.body, label %for.end, !dbg !159

for.body:                                         ; preds = %for.cond
  %isr3 = load i64, ptr %isr, align 8, !dbg !160, !tbaa !5
  %s.ptr4 = inttoptr i64 %isr3 to ptr, !dbg !160
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !160
  %constraints6 = load i64, ptr %field5, align 8, !dbg !160
  %i7 = load i64, ptr %i, align 8, !dbg !160, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %constraints6, i64 %i7), !dbg !160
  %c = alloca i64, align 8, !dbg !160
  store i64 %tget, ptr %c, align 8, !dbg !160
    #dbg_declare(ptr %c, !155, !DIExpression(), !161)
  %call8 = call i64 @isr_constraint_effect(i64 %tget), !dbg !162
  %prohibited = alloca i64, align 8, !dbg !162
  store i64 %call8, ptr %prohibited, align 8, !dbg !162
    #dbg_declare(ptr %prohibited, !156, !DIExpression(), !163)
  %streq = call i64 @str_eq(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !162
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !162
  %strne = zext i1 %strne.cmp to i64, !dbg !162
  %cond = trunc i64 %strne to i1, !dbg !162
  br i1 %cond, label %then, label %else, !dbg !162

for.inc:                                          ; preds = %merge
  %i.cur28 = load i64, ptr %i, align 8, !dbg !164
  %i.next29 = add i64 %i.cur28, 1, !dbg !164
  store i64 %i.next29, ptr %i, align 8, !dbg !164
  br label %for.cond, !dbg !164

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !165

then:                                             ; preds = %for.body
  %callee_effects9 = load i64, ptr %callee_effects, align 8, !dbg !166, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %callee_effects9), !dbg !166
  %j = alloca i64, align 8, !dbg !166
  store i64 0, ptr %j, align 8, !dbg !166
  br label %for.cond10, !dbg !166

else:                                             ; preds = %for.body
  br label %merge, !dbg !164

merge:                                            ; preds = %else, %for.end13
  %ifval = phi i64 [ 0, %for.end13 ], [ 0, %else ], !dbg !164
  br label %for.inc, !dbg !164

for.cond10:                                       ; preds = %for.inc12, %then
  %i14 = load i64, ptr %j, align 8, !dbg !166
  %cmp15 = icmp slt i64 %i14, %tlen, !dbg !166
  br i1 %cmp15, label %for.body11, label %for.end13, !dbg !166

for.body11:                                       ; preds = %for.cond10
  %callee_effects16 = load i64, ptr %callee_effects, align 8, !dbg !167, !tbaa !5
  %j17 = load i64, ptr %j, align 8, !dbg !167, !tbaa !5
  %tget18 = call i64 @__typed_list_get_8(i64 %callee_effects16, i64 %j17), !dbg !167
  %eff = alloca i64, align 8, !dbg !167
  store i64 %tget18, ptr %eff, align 8, !dbg !167
    #dbg_declare(ptr %eff, !157, !DIExpression(), !168)
  %streq19 = call i64 @str_eq(i64 %tget18, i64 %call8), !dbg !167
  %cond20 = trunc i64 %streq19 to i1, !dbg !167
  br i1 %cond20, label %then21, label %else22, !dbg !167

for.inc12:                                        ; preds = %merge23
  %i.cur = load i64, ptr %j, align 8, !dbg !164
  %i.next = add i64 %i.cur, 1, !dbg !164
  store i64 %i.next, ptr %j, align 8, !dbg !164
  br label %for.cond10, !dbg !164

for.end13:                                        ; preds = %for.cond10
  br label %merge, !dbg !164

then21:                                           ; preds = %for.body11
  %call24 = call i64 @isr_constraint_name(i64 %tget), !dbg !169
  %cn = alloca i64, align 8, !dbg !169
  store i64 %call24, ptr %cn, align 8, !dbg !169
    #dbg_declare(ptr %cn, !158, !DIExpression(), !170)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 %call24), !dbg !164
  %concat25 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !164
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 %tget18), !dbg !164
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !164
  ret i64 %concat27, !dbg !164

else22:                                           ; preds = %for.body11
  br label %merge23, !dbg !164

merge23:                                          ; preds = %else22
  br label %for.inc12, !dbg !164
}

declare i64 @__typed_list_len(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @next_power_of_two(i64 %0) !dbg !143 {
entry:
  %n = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %n, align 8, !dbg !165
  %p = alloca i64, align 8, !dbg !171
  store i64 1, ptr %p, align 8, !dbg !171, !tbaa !5
    #dbg_declare(ptr %p, !145, !DIExpression(), !172)
  %_i = alloca i64, align 8, !dbg !173
  store i64 0, ptr %_i, align 8, !dbg !173
  br label %for.cond, !dbg !173

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %_i, align 8, !dbg !173
  %cmp = icmp slt i64 %i, 32, !dbg !173
  br i1 %cmp, label %for.body, label %for.end, !dbg !173

for.body:                                         ; preds = %for.cond
  %p1 = load i64, ptr %p, align 8, !dbg !173, !tbaa !5
  %n2 = load i64, ptr %n, align 8, !dbg !173, !tbaa !5
  %ge = icmp sge i64 %p1, %n2, !dbg !173
  %ge.i64 = zext i1 %ge to i64, !dbg !173
  %cond = trunc i64 %ge.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %_i, align 8, !dbg !174
  %i.next = add i64 %i.cur, 1, !dbg !174
  store i64 %i.next, ptr %_i, align 8, !dbg !174
  br label %for.cond, !dbg !174

for.end:                                          ; preds = %for.cond
  %p5 = load i64, ptr %p, align 8, !dbg !142, !tbaa !5
  ret i64 %p5, !dbg !142

then:                                             ; preds = %for.body
  %p3 = load i64, ptr %p, align 8, !dbg !175, !tbaa !5
  ret i64 %p3, !dbg !175

else:                                             ; preds = %for.body
  br label %merge, !dbg !175

merge:                                            ; preds = %else
  %p4 = load i64, ptr %p, align 8, !dbg !174, !tbaa !5
  %mul = mul i64 %p4, 2, !dbg !174
  store i64 %mul, ptr %p, align 8, !dbg !174, !tbaa !5
  br label %for.inc, !dbg !174
}

define i64 @vector_table_section(i64 %0) !dbg !176 {
entry:
  %kind = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %kind, align 8, !dbg !146
  %kind1 = load i64, ptr %kind, align 8, !dbg !146, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !146
  store i64 0, ptr %match.res, align 8, !dbg !146
  %tag = and i64 %kind1, 255, !dbg !146
  %match.cmp = icmp eq i64 %tag, 0, !dbg !146
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !146

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !177
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !178

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !179

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !179
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !179

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !180

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !180
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !180

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !181

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !181
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !181

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !182

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !182
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !182

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !183

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !183
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !183

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !177
}

define i64 @vector_entry_size(i64 %0) !dbg !184 {
entry:
  %kind = alloca i64, align 8, !dbg !178
  store i64 %0, ptr %kind, align 8, !dbg !178
  %kind1 = load i64, ptr %kind, align 8, !dbg !178, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !178
  store i64 0, ptr %match.res, align 8, !dbg !178
  %tag = and i64 %kind1, 255, !dbg !178
  %match.cmp = icmp eq i64 %tag, 0, !dbg !178
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !178

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !185
  ret i64 4, !dbg !186

match.arm:                                        ; preds = %entry
  ret i64 4, !dbg !187

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !187
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !187

match.arm2:                                       ; preds = %match.next
  ret i64 4, !dbg !188

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !188
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !188

match.arm5:                                       ; preds = %match.next4
  ret i64 128, !dbg !189

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !189
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !189

match.arm8:                                       ; preds = %match.next7
  ret i64 4, !dbg !190

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !190
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !190

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !191

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !191
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !191

match.arm14:                                      ; preds = %match.next13
  ret i64 16, !dbg !185
}

define i64 @vector_table_alignment(i64 %0, i64 %1) !dbg !192 {
entry:
  %kind = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %kind, align 8, !dbg !186
  %num_vectors = alloca i64, align 8, !dbg !186
  store i64 %1, ptr %num_vectors, align 8, !dbg !186
  %kind1 = load i64, ptr %kind, align 8, !dbg !186, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  %tag = and i64 %kind1, 255, !dbg !186
  %match.cmp = icmp eq i64 %tag, 0, !dbg !186
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !186

match.end:                                        ; preds = %match.next15
  %match.val = load i64, ptr %match.res, align 8, !dbg !193
  ret i64 4, !dbg !194

match.arm:                                        ; preds = %entry
  %num_vectors2 = load i64, ptr %num_vectors, align 8, !dbg !195, !tbaa !5
  %call = call i64 @cortex_m_total_entries(i64 %num_vectors2), !dbg !195
  %mul = mul i64 %call, 4, !dbg !195
  %call3 = call i64 @next_power_of_two(i64 %mul), !dbg !195
  ret i64 %call3, !dbg !195

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !195
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !195

match.arm4:                                       ; preds = %match.next
  ret i64 32, !dbg !196

match.next6:                                      ; preds = %match.next
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !196
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !196

match.arm7:                                       ; preds = %match.next6
  ret i64 2048, !dbg !197

match.next9:                                      ; preds = %match.next6
  %match.cmp11 = icmp eq i64 %tag, 3, !dbg !197
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !197

match.arm10:                                      ; preds = %match.next9
  ret i64 2, !dbg !198

match.next12:                                     ; preds = %match.next9
  %match.cmp14 = icmp eq i64 %tag, 4, !dbg !198
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !198

match.arm13:                                      ; preds = %match.next12
  ret i64 4, !dbg !199

match.next15:                                     ; preds = %match.next12
  %match.cmp17 = icmp eq i64 %tag, 5, !dbg !199
  br i1 %match.cmp17, label %match.arm16, label %match.end, !dbg !199

match.arm16:                                      ; preds = %match.next15
  ret i64 4096, !dbg !193
}

define i64 @default_handler_name() !dbg !200 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !201
}

define i64 @vector_table_total_size(i64 %0, i64 %1) !dbg !202 {
entry:
  %kind = alloca i64, align 8, !dbg !201
  store i64 %0, ptr %kind, align 8, !dbg !201
  %num_vectors = alloca i64, align 8, !dbg !201
  store i64 %1, ptr %num_vectors, align 8, !dbg !201
  %kind1 = load i64, ptr %kind, align 8, !dbg !205, !tbaa !5
  %call = call i64 @vector_table_kind_id(i64 %kind1), !dbg !205
  %kid = alloca i64, align 8, !dbg !205
  store i64 %call, ptr %kid, align 8, !dbg !205
    #dbg_declare(ptr %kid, !204, !DIExpression(), !206)
  %eq = icmp eq i64 %call, 0, !dbg !205
  %eq.i64 = zext i1 %eq to i64, !dbg !205
  %cond = trunc i64 %eq.i64 to i1, !dbg !205
  br i1 %cond, label %then, label %else, !dbg !205

then:                                             ; preds = %entry
  %num_vectors2 = load i64, ptr %num_vectors, align 8, !dbg !207, !tbaa !5
  %call3 = call i64 @cortex_m_total_entries(i64 %num_vectors2), !dbg !207
  %kind4 = load i64, ptr %kind, align 8, !dbg !207, !tbaa !5
  %call5 = call i64 @vector_entry_size(i64 %kind4), !dbg !207
  %mul = mul i64 %call3, %call5, !dbg !207
  ret i64 %mul, !dbg !207

else:                                             ; preds = %entry
  br label %merge, !dbg !207

merge:                                            ; preds = %else
  %kind6 = load i64, ptr %kind, align 8, !dbg !208, !tbaa !5
  %call7 = call i64 @vector_entry_size(i64 %kind6), !dbg !208
  %num_vectors8 = load i64, ptr %num_vectors, align 8, !dbg !208, !tbaa !5
  %mul9 = mul i64 %call7, %num_vectors8, !dbg !208
  ret i64 %mul9, !dbg !208
}

define i64 @aarch64_exception_class(i64 %0) !dbg !209 {
entry:
  %index = alloca i64, align 8, !dbg !208
  store i64 %0, ptr %index, align 8, !dbg !208
  %index1 = load i64, ptr %index, align 8, !dbg !208, !tbaa !5
  %eq = icmp eq i64 %index1, 0, !dbg !208
  %eq.i64 = zext i1 %eq to i64, !dbg !208
  %cond = trunc i64 %eq.i64 to i1, !dbg !208
  br i1 %cond, label %then, label %else, !dbg !208

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !210

else:                                             ; preds = %entry
  br label %merge, !dbg !210

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !210, !tbaa !5
  %eq3 = icmp eq i64 %index2, 1, !dbg !210
  %eq.i644 = zext i1 %eq3 to i64, !dbg !210
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !210
  br i1 %cond5, label %then6, label %else7, !dbg !210

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !211

else7:                                            ; preds = %merge
  br label %merge8, !dbg !211

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !211, !tbaa !5
  %eq10 = icmp eq i64 %index9, 2, !dbg !211
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !211
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !211
  br i1 %cond12, label %then13, label %else14, !dbg !211

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !212

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !212

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !212, !tbaa !5
  %eq17 = icmp eq i64 %index16, 3, !dbg !212
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !212
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !212
  br i1 %cond19, label %then20, label %else21, !dbg !212

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !213

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !213

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !214
}

define i64 @aarch64_exception_type(i64 %0) !dbg !215 {
entry:
  %sub_index = alloca i64, align 8, !dbg !214
  store i64 %0, ptr %sub_index, align 8, !dbg !214
  %sub_index1 = load i64, ptr %sub_index, align 8, !dbg !214, !tbaa !5
  %eq = icmp eq i64 %sub_index1, 0, !dbg !214
  %eq.i64 = zext i1 %eq to i64, !dbg !214
  %cond = trunc i64 %eq.i64 to i1, !dbg !214
  br i1 %cond, label %then, label %else, !dbg !214

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !216

else:                                             ; preds = %entry
  br label %merge, !dbg !216

merge:                                            ; preds = %else
  %sub_index2 = load i64, ptr %sub_index, align 8, !dbg !216, !tbaa !5
  %eq3 = icmp eq i64 %sub_index2, 1, !dbg !216
  %eq.i644 = zext i1 %eq3 to i64, !dbg !216
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !216
  br i1 %cond5, label %then6, label %else7, !dbg !216

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !217

else7:                                            ; preds = %merge
  br label %merge8, !dbg !217

merge8:                                           ; preds = %else7
  %sub_index9 = load i64, ptr %sub_index, align 8, !dbg !217, !tbaa !5
  %eq10 = icmp eq i64 %sub_index9, 2, !dbg !217
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !217
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !217
  br i1 %cond12, label %then13, label %else14, !dbg !217

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), !dbg !218

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !218

merge15:                                          ; preds = %else14
  %sub_index16 = load i64, ptr %sub_index, align 8, !dbg !218, !tbaa !5
  %eq17 = icmp eq i64 %sub_index16, 3, !dbg !218
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !218
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !218
  br i1 %cond19, label %then20, label %else21, !dbg !218

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !219

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !219

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !220
}

define i64 @aarch64_vector_index(i64 %0, i64 %1) !dbg !221 {
entry:
  %class_index = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %class_index, align 8, !dbg !220
  %type_index = alloca i64, align 8, !dbg !220
  store i64 %1, ptr %type_index, align 8, !dbg !220
  %class_index1 = load i64, ptr %class_index, align 8, !dbg !222, !tbaa !5
  %mul = mul i64 %class_index1, 4, !dbg !222
  %type_index2 = load i64, ptr %type_index, align 8, !dbg !222, !tbaa !5
  %add = add i64 %mul, %type_index2, !dbg !222
  ret i64 %add, !dbg !222
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/interrupt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "vector_table_kind_id", linkageName: "vector_table_kind_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 74, column: 40, scope: !2)
!10 = !DILocation(line: 76, column: 5, scope: !2)
!11 = !DILocation(line: 69, column: 41, scope: !2)
!12 = !DILocation(line: 70, column: 39, scope: !2)
!13 = !DILocation(line: 71, column: 41, scope: !2)
!14 = !DILocation(line: 72, column: 37, scope: !2)
!15 = !DILocation(line: 73, column: 39, scope: !2)
!16 = distinct !DISubprogram(name: "isr_constraint_id", linkageName: "isr_constraint_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 85, column: 37, scope: !16)
!18 = !DILocation(line: 87, column: 5, scope: !16)
!19 = !DILocation(line: 81, column: 39, scope: !16)
!20 = !DILocation(line: 82, column: 39, scope: !16)
!21 = !DILocation(line: 83, column: 42, scope: !16)
!22 = !DILocation(line: 84, column: 39, scope: !16)
!23 = distinct !DISubprogram(name: "vector_table_kind_name", linkageName: "vector_table_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 98, column: 40, scope: !23)
!25 = !DILocation(line: 100, column: 5, scope: !23)
!26 = !DILocation(line: 93, column: 41, scope: !23)
!27 = !DILocation(line: 94, column: 39, scope: !23)
!28 = !DILocation(line: 95, column: 41, scope: !23)
!29 = !DILocation(line: 96, column: 37, scope: !23)
!30 = !DILocation(line: 97, column: 39, scope: !23)
!31 = distinct !DISubprogram(name: "isr_constraint_name", linkageName: "isr_constraint_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 109, column: 37, scope: !31)
!33 = !DILocation(line: 111, column: 5, scope: !31)
!34 = !DILocation(line: 105, column: 39, scope: !31)
!35 = !DILocation(line: 106, column: 39, scope: !31)
!36 = !DILocation(line: 107, column: 42, scope: !31)
!37 = !DILocation(line: 108, column: 39, scope: !31)
!38 = distinct !DISubprogram(name: "isr_constraint_effect", linkageName: "isr_constraint_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 121, column: 37, scope: !38)
!40 = !DILocation(line: 123, column: 5, scope: !38)
!41 = !DILocation(line: 117, column: 39, scope: !38)
!42 = !DILocation(line: 118, column: 39, scope: !38)
!43 = !DILocation(line: 119, column: 42, scope: !38)
!44 = !DILocation(line: 120, column: 39, scope: !38)
!45 = distinct !DISubprogram(name: "new_vector_entry", linkageName: "new_vector_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 129, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "new_vector_table_def", linkageName: "new_vector_table_def", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 138, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "new_isr_def", linkageName: "new_isr_def", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 150, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "vector_table_add_entry", linkageName: "vector_table_add_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = distinct !DISubprogram(name: "vector_table_set_stack_top", linkageName: "vector_table_set_stack_top", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 167, column: 24, scope: !52)
!54 = distinct !DISubprogram(name: "vector_table_find_entry", linkageName: "vector_table_find_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !58}
!56 = !DILocalVariable(name: "pos", scope: !54, file: !1, line: 174, type: !57)
!57 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!58 = !DILocalVariable(name: "e", scope: !54, file: !1, line: 176, type: !57)
!59 = !DILocation(line: 174, column: 5, scope: !54)
!60 = !DILocation(line: 174, scope: !54)
!61 = !DILocation(line: 175, column: 5, scope: !54)
!62 = !DILocation(line: 176, column: 9, scope: !54)
!63 = !DILocation(line: 176, scope: !54)
!64 = !DILocation(line: 178, column: 13, scope: !54)
!65 = !DILocation(line: 180, column: 5, scope: !54)
!66 = !DILocation(line: 177, column: 31, scope: !54)
!67 = distinct !DISubprogram(name: "vector_table_count_defaults", linkageName: "vector_table_count_defaults", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70}
!69 = !DILocalVariable(name: "count", scope: !67, file: !1, line: 184, type: !57)
!70 = !DILocalVariable(name: "e", scope: !67, file: !1, line: 186, type: !57)
!71 = !DILocation(line: 184, column: 5, scope: !67)
!72 = !DILocation(line: 184, scope: !67)
!73 = !DILocation(line: 185, column: 5, scope: !67)
!74 = !DILocation(line: 186, column: 9, scope: !67)
!75 = !DILocation(line: 186, scope: !67)
!76 = !DILocation(line: 187, column: 33, scope: !67)
!77 = !DILocation(line: 189, column: 5, scope: !67)
!78 = distinct !DISubprogram(name: "isr_add_constraint", linkageName: "isr_add_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = distinct !DISubprogram(name: "isr_has_constraint", linkageName: "isr_has_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82}
!81 = !DILocalVariable(name: "target", scope: !79, file: !1, line: 200, type: !57)
!82 = !DILocalVariable(name: "c", scope: !79, file: !1, line: 202, type: !57)
!83 = !DILocation(line: 200, column: 5, scope: !79)
!84 = !DILocation(line: 200, scope: !79)
!85 = !DILocation(line: 201, column: 5, scope: !79)
!86 = !DILocation(line: 202, column: 9, scope: !79)
!87 = !DILocation(line: 202, scope: !79)
!88 = !DILocation(line: 203, column: 45, scope: !79)
!89 = !DILocation(line: 205, column: 5, scope: !79)
!90 = distinct !DISubprogram(name: "validate_vector_table", linkageName: "validate_vector_table", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100}
!92 = !DILocalVariable(name: "kid", scope: !90, file: !1, line: 212, type: !57)
!93 = !DILocalVariable(name: "max_idx", scope: !90, file: !1, line: 213, type: !57)
!94 = !DILocalVariable(name: "e", scope: !90, file: !1, line: 216, type: !57)
!95 = !DILocalVariable(name: "e", scope: !90, file: !1, line: 220, type: !57)
!96 = !DILocalVariable(name: "a", scope: !90, file: !1, line: 225, type: !57)
!97 = !DILocalVariable(name: "dup_count", scope: !90, file: !1, line: 226, type: !57)
!98 = !DILocalVariable(name: "b", scope: !90, file: !1, line: 228, type: !57)
!99 = !DILocalVariable(name: "has_reset", scope: !90, file: !1, line: 235, type: !57)
!100 = !DILocalVariable(name: "e", scope: !90, file: !1, line: 237, type: !57)
!101 = !DILocation(line: 211, column: 32, scope: !90)
!102 = !DILocation(line: 212, column: 5, scope: !90)
!103 = !DILocation(line: 212, scope: !90)
!104 = !DILocation(line: 213, column: 5, scope: !90)
!105 = !DILocation(line: 213, scope: !90)
!106 = !DILocation(line: 214, column: 27, scope: !90)
!107 = !DILocation(line: 215, column: 5, scope: !90)
!108 = !DILocation(line: 216, column: 9, scope: !90)
!109 = !DILocation(line: 216, scope: !90)
!110 = !DILocation(line: 217, column: 35, scope: !90)
!111 = !DILocation(line: 219, column: 5, scope: !90)
!112 = !DILocation(line: 220, column: 9, scope: !90)
!113 = !DILocation(line: 220, scope: !90)
!114 = !DILocation(line: 222, column: 33, scope: !90)
!115 = !DILocation(line: 224, column: 5, scope: !90)
!116 = !DILocation(line: 221, column: 26, scope: !90)
!117 = !DILocation(line: 225, column: 9, scope: !90)
!118 = !DILocation(line: 225, scope: !90)
!119 = !DILocation(line: 226, column: 9, scope: !90)
!120 = !DILocation(line: 226, scope: !90)
!121 = !DILocation(line: 227, column: 9, scope: !90)
!122 = !DILocation(line: 231, column: 28, scope: !90)
!123 = !DILocation(line: 228, column: 13, scope: !90)
!124 = !DILocation(line: 228, scope: !90)
!125 = !DILocation(line: 229, column: 47, scope: !90)
!126 = !DILocation(line: 241, column: 28, scope: !90)
!127 = !DILocation(line: 234, column: 37, scope: !90)
!128 = !DILocation(line: 235, column: 9, scope: !90)
!129 = !DILocation(line: 235, scope: !90)
!130 = !DILocation(line: 236, column: 9, scope: !90)
!131 = !DILocation(line: 237, column: 13, scope: !90)
!132 = !DILocation(line: 237, scope: !90)
!133 = !DILocation(line: 239, column: 31, scope: !90)
!134 = !DILocation(line: 238, column: 41, scope: !90)
!135 = !DILocation(line: 247, column: 17, scope: !90)
!136 = !DILocation(line: 244, column: 37, scope: !90)
!137 = !DILocation(line: 245, column: 9, scope: !90)
!138 = !DILocation(line: 253, column: 32, scope: !90)
!139 = !DILocation(line: 255, column: 5, scope: !90)
!140 = !DILocation(line: 252, column: 32, scope: !90)
!141 = distinct !DISubprogram(name: "cortex_m_total_entries", linkageName: "cortex_m_total_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!142 = !DILocation(line: 294, column: 5, scope: !143)
!143 = distinct !DISubprogram(name: "next_power_of_two", linkageName: "next_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "p", scope: !143, file: !1, line: 289, type: !57)
!146 = !DILocation(line: 298, column: 5, scope: !141)
!147 = distinct !DISubprogram(name: "validate_isr", linkageName: "validate_isr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 259, column: 25, scope: !147)
!149 = !DILocation(line: 260, column: 31, scope: !147)
!150 = !DILocation(line: 261, column: 31, scope: !147)
!151 = !DILocation(line: 263, column: 9, scope: !147)
!152 = !DILocation(line: 265, column: 5, scope: !147)
!153 = distinct !DISubprogram(name: "check_isr_effect_violations", linkageName: "check_isr_effect_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155, !156, !157, !158}
!155 = !DILocalVariable(name: "c", scope: !153, file: !1, line: 272, type: !57)
!156 = !DILocalVariable(name: "prohibited", scope: !153, file: !1, line: 273, type: !57)
!157 = !DILocalVariable(name: "eff", scope: !153, file: !1, line: 276, type: !57)
!158 = !DILocalVariable(name: "cn", scope: !153, file: !1, line: 278, type: !57)
!159 = !DILocation(line: 271, column: 5, scope: !153)
!160 = !DILocation(line: 272, column: 9, scope: !153)
!161 = !DILocation(line: 272, scope: !153)
!162 = !DILocation(line: 273, column: 9, scope: !153)
!163 = !DILocation(line: 273, scope: !153)
!164 = !DILocation(line: 279, column: 21, scope: !153)
!165 = !DILocation(line: 284, column: 5, scope: !153)
!166 = !DILocation(line: 275, column: 13, scope: !153)
!167 = !DILocation(line: 276, column: 17, scope: !153)
!168 = !DILocation(line: 276, scope: !153)
!169 = !DILocation(line: 278, column: 21, scope: !153)
!170 = !DILocation(line: 278, scope: !153)
!171 = !DILocation(line: 289, column: 5, scope: !143)
!172 = !DILocation(line: 289, scope: !143)
!173 = !DILocation(line: 290, column: 5, scope: !143)
!174 = !DILocation(line: 292, column: 11, scope: !143)
!175 = !DILocation(line: 291, column: 21, scope: !143)
!176 = distinct !DISubprogram(name: "vector_table_section", linkageName: "vector_table_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!177 = !DILocation(line: 308, column: 40, scope: !176)
!178 = !DILocation(line: 310, column: 5, scope: !176)
!179 = !DILocation(line: 303, column: 41, scope: !176)
!180 = !DILocation(line: 304, column: 39, scope: !176)
!181 = !DILocation(line: 305, column: 41, scope: !176)
!182 = !DILocation(line: 306, column: 37, scope: !176)
!183 = !DILocation(line: 307, column: 39, scope: !176)
!184 = distinct !DISubprogram(name: "vector_entry_size", linkageName: "vector_entry_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!185 = !DILocation(line: 320, column: 40, scope: !184)
!186 = !DILocation(line: 322, column: 5, scope: !184)
!187 = !DILocation(line: 315, column: 41, scope: !184)
!188 = !DILocation(line: 316, column: 39, scope: !184)
!189 = !DILocation(line: 317, column: 41, scope: !184)
!190 = !DILocation(line: 318, column: 37, scope: !184)
!191 = !DILocation(line: 319, column: 39, scope: !184)
!192 = distinct !DISubprogram(name: "vector_table_alignment", linkageName: "vector_table_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!193 = !DILocation(line: 333, column: 40, scope: !192)
!194 = !DILocation(line: 335, column: 5, scope: !192)
!195 = !DILocation(line: 328, column: 41, scope: !192)
!196 = !DILocation(line: 329, column: 39, scope: !192)
!197 = !DILocation(line: 330, column: 41, scope: !192)
!198 = !DILocation(line: 331, column: 37, scope: !192)
!199 = !DILocation(line: 332, column: 39, scope: !192)
!200 = distinct !DISubprogram(name: "default_handler_name", linkageName: "default_handler_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!201 = !DILocation(line: 339, column: 5, scope: !200)
!202 = distinct !DISubprogram(name: "vector_table_total_size", linkageName: "vector_table_total_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204}
!204 = !DILocalVariable(name: "kid", scope: !202, file: !1, line: 344, type: !57)
!205 = !DILocation(line: 344, column: 5, scope: !202)
!206 = !DILocation(line: 344, scope: !202)
!207 = !DILocation(line: 345, column: 19, scope: !202)
!208 = !DILocation(line: 346, column: 5, scope: !202)
!209 = distinct !DISubprogram(name: "aarch64_exception_class", linkageName: "aarch64_exception_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!210 = !DILocation(line: 351, column: 21, scope: !209)
!211 = !DILocation(line: 352, column: 21, scope: !209)
!212 = !DILocation(line: 353, column: 21, scope: !209)
!213 = !DILocation(line: 354, column: 21, scope: !209)
!214 = !DILocation(line: 355, column: 5, scope: !209)
!215 = distinct !DISubprogram(name: "aarch64_exception_type", linkageName: "aarch64_exception_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = !DILocation(line: 359, column: 25, scope: !215)
!217 = !DILocation(line: 360, column: 25, scope: !215)
!218 = !DILocation(line: 361, column: 25, scope: !215)
!219 = !DILocation(line: 362, column: 25, scope: !215)
!220 = !DILocation(line: 363, column: 5, scope: !215)
!221 = distinct !DISubprogram(name: "aarch64_vector_index", linkageName: "aarch64_vector_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 368, column: 5, scope: !221)

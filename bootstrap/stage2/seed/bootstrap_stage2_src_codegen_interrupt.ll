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

declare void @println(ptr)

declare void @eprintln(ptr)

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

define i64 @VectorEntry.__field_get_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %index = load i64, ptr %f.ptr, align 8
  ret i64 %index
}

define i64 @VectorEntry.__field_set_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorEntry.__field_get_handler_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %handler_name = load i64, ptr %f.ptr, align 8
  ret i64 %handler_name
}

define i64 @VectorEntry.__field_set_handler_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorEntry.__field_get_is_default(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_default = load i64, ptr %f.ptr, align 8
  ret i64 %is_default
}

define i64 @VectorEntry.__field_set_is_default(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @VectorTableDef.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_chip_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %chip_name = load i64, ptr %f.ptr, align 8
  ret i64 %chip_name
}

define i64 @VectorTableDef.__field_set_chip_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_stack_top_addr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %stack_top_addr = load i64, ptr %f.ptr, align 8
  ret i64 %stack_top_addr
}

define i64 @VectorTableDef.__field_set_stack_top_addr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @VectorTableDef.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_total_vectors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %total_vectors = load i64, ptr %f.ptr, align 8
  ret i64 %total_vectors
}

define i64 @VectorTableDef.__field_set_total_vectors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_link_section(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %link_section = load i64, ptr %f.ptr, align 8
  ret i64 %link_section
}

define i64 @VectorTableDef.__field_set_link_section(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VectorTableDef.__field_get_trap_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %trap_mode = load i64, ptr %f.ptr, align 8
  ret i64 %trap_mode
}

define i64 @VectorTableDef.__field_set_trap_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @IsrDef.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_constraints(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %constraints = load i64, ptr %f.ptr, align 8
  ret i64 %constraints
}

define i64 @IsrDef.__field_set_constraints(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_uses_fpu(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %uses_fpu = load i64, ptr %f.ptr, align 8
  ret i64 %uses_fpu
}

define i64 @IsrDef.__field_set_uses_fpu(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_stack_budget(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %stack_budget = load i64, ptr %f.ptr, align 8
  ret i64 %stack_budget
}

define i64 @IsrDef.__field_set_stack_budget(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsrDef.__field_get_vector_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %vector_index = load i64, ptr %f.ptr, align 8
  ret i64 %vector_index
}

define i64 @IsrDef.__field_set_vector_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i32 @vector_table_kind_id(i64 %0) !dbg !2 {
entry:
  %k = alloca i64, align 8
  store i64 %0, ptr %k, align 8
  %k1 = load i64, ptr %k, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %k1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i32 99, !dbg !6

match.arm:                                        ; preds = %entry
  ret i32 0, !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i32 1, !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret i32 2, !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret i32 3, !dbg !10

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !10
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !10

match.arm11:                                      ; preds = %match.next10
  ret i32 4, !dbg !11

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !11
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret i32 5, !dbg !5
}

define i32 @isr_constraint_id(i64 %0) !dbg !12 {
entry:
  %c = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %c, align 8, !dbg !6
  %c1 = load i64, ptr %c, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %c1, 255, !dbg !6
  %match.cmp = icmp eq i64 %tag, 0, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i32 99, !dbg !14

match.arm:                                        ; preds = %entry
  ret i32 0, !dbg !15

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !15

match.arm2:                                       ; preds = %match.next
  ret i32 1, !dbg !16

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !16
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !16

match.arm5:                                       ; preds = %match.next4
  ret i32 2, !dbg !17

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !17
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !17

match.arm8:                                       ; preds = %match.next7
  ret i32 3, !dbg !18

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !18
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !18

match.arm11:                                      ; preds = %match.next10
  ret i32 4, !dbg !13
}

define ptr @vector_table_kind_name(i64 %0) !dbg !19 {
entry:
  %k = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %k, align 8, !dbg !14
  %k1 = load i64, ptr %k, align 8, !dbg !14
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %tag = and i64 %k1, 255, !dbg !14
  %match.cmp = icmp eq i64 %tag, 0, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !21

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !25

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !25
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !25

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !26

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !26
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !26

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !20
}

define ptr @isr_constraint_name(i64 %0) !dbg !27 {
entry:
  %c = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %c, align 8, !dbg !21
  %c1 = load i64, ptr %c, align 8, !dbg !21
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %c1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !29

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !30

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !30
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !30

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !31

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !31
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !31

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !32

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !32
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !32

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !33

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !33
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !33

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !28
}

define ptr @isr_constraint_effect(i64 %0) !dbg !34 {
entry:
  %c = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %c, align 8, !dbg !29
  %c1 = load i64, ptr %c, align 8, !dbg !29
  %match.res = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res, align 8, !dbg !29
  %tag = and i64 %c1, 255, !dbg !29
  %match.cmp = icmp eq i64 %tag, 0, !dbg !29
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !29

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !36

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !37

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !37
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !37

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !38

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !38
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !38

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !39
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !39

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !40

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !40
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !40

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !35
}

define ptr @new_vector_entry(i32 %0, ptr %1, i1 %2) !dbg !41 {
entry:
  %index = alloca i64, align 8, !dbg !36
  %p.nat = sext i32 %0 to i64, !dbg !36
  store i64 %p.nat, ptr %index, align 8, !dbg !36
  %handler_name = alloca ptr, align 8, !dbg !36
  store ptr %1, ptr %handler_name, align 8, !dbg !36
  %is_default = alloca i64, align 8, !dbg !36
  %p.nat1 = zext i1 %2 to i64, !dbg !36
  store i64 %p.nat1, ptr %is_default, align 8, !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %index2 = load i64, ptr %index, align 8, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !42
  store i64 %index2, ptr %field, align 8, !dbg !42
  %handler_name3 = load ptr, ptr %handler_name, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %handler_name3 to i64, !dbg !42
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !42
  store i64 %v.i64, ptr %field4, align 8, !dbg !42
  %is_default5 = load i64, ptr %is_default, align 8, !dbg !42
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !42
  store i64 %is_default5, ptr %field6, align 8, !dbg !42
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !42
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !42
  ret ptr %ret.ptr, !dbg !42
}

declare noalias ptr @malloc(i32)

define ptr @new_vector_table_def(i64 %0, ptr %1, i32 %2, ptr %3) !dbg !43 {
entry:
  %kind = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %kind, align 8, !dbg !42
  %chip_name = alloca ptr, align 8, !dbg !42
  store ptr %1, ptr %chip_name, align 8, !dbg !42
  %total_vectors = alloca i64, align 8, !dbg !42
  %p.nat = sext i32 %2 to i64, !dbg !42
  store i64 %p.nat, ptr %total_vectors, align 8, !dbg !42
  %link_section = alloca ptr, align 8, !dbg !42
  store ptr %3, ptr %link_section, align 8, !dbg !42
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %kind1 = load i64, ptr %kind, align 8, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 %kind1, ptr %field, align 8, !dbg !44
  %chip_name2 = load ptr, ptr %chip_name, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %chip_name2 to i64, !dbg !44
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 %v.i64, ptr %field3, align 8, !dbg !44
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !44
  store i64 0, ptr %field4, align 8, !dbg !44
  %call = call i64 @List.new(), !dbg !44
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !44
  store i64 %call, ptr %field5, align 8, !dbg !44
  %total_vectors6 = load i64, ptr %total_vectors, align 8, !dbg !44
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !44
  store i64 %total_vectors6, ptr %field7, align 8, !dbg !44
  %link_section8 = load ptr, ptr %link_section, align 8, !dbg !44
  %v.i649 = ptrtoint ptr %link_section8 to i64, !dbg !44
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !44
  store i64 %v.i649, ptr %field10, align 8, !dbg !44
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !44
  store i64 0, ptr %field11, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44
}

declare i64 @List.new()

define ptr @new_isr_def(ptr %0, i32 %1) !dbg !45 {
entry:
  %name = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %name, align 8, !dbg !44
  %vector_index = alloca i64, align 8, !dbg !44
  %p.nat = sext i32 %1 to i64, !dbg !44
  store i64 %p.nat, ptr %vector_index, align 8, !dbg !44
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !46
  %name1 = load ptr, ptr %name, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !46
  store i64 %v.i64, ptr %field, align 8, !dbg !46
  %call = call i64 @List.new(), !dbg !46
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !46
  store i64 %call, ptr %field2, align 8, !dbg !46
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !46
  store i64 0, ptr %field3, align 8, !dbg !46
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !46
  store i64 0, ptr %field4, align 8, !dbg !46
  %vector_index5 = load i64, ptr %vector_index, align 8, !dbg !46
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !46
  store i64 %vector_index5, ptr %field6, align 8, !dbg !46
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !46
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46
}

define void @vector_table_add_entry(ptr %0, ptr %1) !dbg !47 {
entry:
  %def = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %def, align 8, !dbg !46
  %entry1 = alloca ptr, align 8, !dbg !46
  store ptr %1, ptr %entry1, align 8, !dbg !46
  %def2 = load ptr, ptr %def, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %def2 to i64, !dbg !46
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !46
  %entries = load i64, ptr %field, align 8, !dbg !46
  %entry3 = load ptr, ptr %entry1, align 8, !dbg !46
  %v.i644 = ptrtoint ptr %entry3 to i64, !dbg !46
  %call = call i64 @List.push(i64 %entries, i64 %v.i644), !dbg !46
  ret void, !dbg !46
}

declare i64 @List.push(i64, i64)

define void @vector_table_set_stack_top(ptr %0, i64 %1) !dbg !48 {
entry:
  %def = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %def, align 8, !dbg !46
  %addr = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %addr, align 8, !dbg !46
  %addr1 = load i64, ptr %addr, align 8, !dbg !49
  %def2 = load ptr, ptr %def, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %def2 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !49
  store i64 %addr1, ptr %field, align 8, !dbg !49
  ret void, !dbg !49
}

define i32 @vector_table_find_entry(ptr %0, i32 %1) !dbg !50 {
entry:
  %def = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %def, align 8, !dbg !49
  %index = alloca i64, align 8, !dbg !49
  %p.nat = sext i32 %1 to i64, !dbg !49
  store i64 %p.nat, ptr %index, align 8, !dbg !49
  %pos = alloca i64, align 8, !dbg !55
  store i64 0, ptr %pos, align 8, !dbg !55
    #dbg_declare(ptr %pos, !52, !DIExpression(), !56)
  %def1 = load ptr, ptr %def, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !57
  %entries = load i64, ptr %field, align 8, !dbg !57
  %call = call i64 @List.len(i64 %entries), !dbg !57
  %i = alloca i64, align 8, !dbg !57
  store i64 0, ptr %i, align 8, !dbg !57
  br label %for.cond, !dbg !57

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !57
  %cmp = icmp slt i64 %i2, %call, !dbg !57
  br i1 %cmp, label %for.body, label %for.end, !dbg !57

for.body:                                         ; preds = %for.cond
  %def3 = load ptr, ptr %def, align 8, !dbg !58
  %v.i644 = ptrtoint ptr %def3 to i64, !dbg !58
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !58
  %entries7 = load i64, ptr %field6, align 8, !dbg !58
  %i8 = load i64, ptr %i, align 8, !dbg !58
  %idx = call i64 @List.__index(i64 %entries7, i64 %i8), !dbg !58
  %e = alloca i64, align 8, !dbg !58
  store i64 %idx, ptr %e, align 8, !dbg !58
    #dbg_declare(ptr %e, !54, !DIExpression(), !59)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !58
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !58
  %index11 = load i64, ptr %field10, align 8, !dbg !58
  %index12 = load i64, ptr %index, align 8, !dbg !58
  %eq = icmp eq i64 %index11, %index12, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !60
  %i.next = add i64 %i.cur, 1, !dbg !60
  store i64 %i.next, ptr %i, align 8, !dbg !60
  br label %for.cond, !dbg !60

for.end:                                          ; preds = %for.cond
  ret i32 -1, !dbg !61

then:                                             ; preds = %for.body
  %pos13 = load i64, ptr %pos, align 8, !dbg !62
  %r.i32 = trunc i64 %pos13 to i32, !dbg !62
  ret i32 %r.i32, !dbg !62

else:                                             ; preds = %for.body
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %pos14 = load i64, ptr %pos, align 8, !dbg !60
  %add = add i64 %pos14, 1, !dbg !60
  store i64 %add, ptr %pos, align 8, !dbg !60
  br label %for.inc, !dbg !60
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i32 @vector_table_count_defaults(ptr %0) !dbg !63 {
entry:
  %def = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %def, align 8, !dbg !61
  %count = alloca i64, align 8, !dbg !67
  store i64 0, ptr %count, align 8, !dbg !67
    #dbg_declare(ptr %count, !65, !DIExpression(), !68)
  %def1 = load ptr, ptr %def, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !69
  %entries = load i64, ptr %field, align 8, !dbg !69
  %call = call i64 @List.len(i64 %entries), !dbg !69
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69
  br label %for.cond, !dbg !69

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !69
  %cmp = icmp slt i64 %i2, %call, !dbg !69
  br i1 %cmp, label %for.body, label %for.end, !dbg !69

for.body:                                         ; preds = %for.cond
  %def3 = load ptr, ptr %def, align 8, !dbg !70
  %v.i644 = ptrtoint ptr %def3 to i64, !dbg !70
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !70
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !70
  %entries7 = load i64, ptr %field6, align 8, !dbg !70
  %i8 = load i64, ptr %i, align 8, !dbg !70
  %idx = call i64 @List.__index(i64 %entries7, i64 %i8), !dbg !70
  %e = alloca i64, align 8, !dbg !70
  store i64 %idx, ptr %e, align 8, !dbg !70
    #dbg_declare(ptr %e, !66, !DIExpression(), !71)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !70
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !70
  %is_default = load i64, ptr %field10, align 8, !dbg !70
  %cond = trunc i64 %is_default to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !72
  %i.next = add i64 %i.cur, 1, !dbg !72
  store i64 %i.next, ptr %i, align 8, !dbg !72
  br label %for.cond, !dbg !72

for.end:                                          ; preds = %for.cond
  %count12 = load i64, ptr %count, align 8, !dbg !73
  %r.i32 = trunc i64 %count12 to i32, !dbg !73
  ret i32 %r.i32, !dbg !73

then:                                             ; preds = %for.body
  %count11 = load i64, ptr %count, align 8, !dbg !72
  %add = add i64 %count11, 1, !dbg !72
  store i64 %add, ptr %count, align 8, !dbg !72
  br label %merge, !dbg !72

else:                                             ; preds = %for.body
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !72
  br label %for.inc, !dbg !72
}

define void @isr_add_constraint(ptr %0, i64 %1) !dbg !74 {
entry:
  %isr = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %isr, align 8, !dbg !73
  %constraint = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %constraint, align 8, !dbg !73
  %isr1 = load ptr, ptr %isr, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %isr1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %constraints = load i64, ptr %field, align 8, !dbg !73
  %constraint2 = load i64, ptr %constraint, align 8, !dbg !73
  %call = call i64 @List.push(i64 %constraints, i64 %constraint2), !dbg !73
  ret void, !dbg !73
}

define i1 @isr_has_constraint(ptr %0, i64 %1) !dbg !75 {
entry:
  %isr = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %isr, align 8, !dbg !73
  %constraint = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %constraint, align 8, !dbg !73
  %constraint1 = load i64, ptr %constraint, align 8, !dbg !79
  %a.ptr = inttoptr i64 %constraint1 to ptr, !dbg !79
  %call = call i32 @isr_constraint_id(ptr %a.ptr), !dbg !79
  %p.nat = sext i32 %call to i64, !dbg !79
  %target = alloca i64, align 8, !dbg !79
  store i64 %p.nat, ptr %target, align 8, !dbg !79
    #dbg_declare(ptr %target, !77, !DIExpression(), !80)
  %isr2 = load ptr, ptr %isr, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %isr2 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !81
  %constraints = load i64, ptr %field, align 8, !dbg !81
  %call3 = call i64 @List.len(i64 %constraints), !dbg !81
  %i = alloca i64, align 8, !dbg !81
  store i64 0, ptr %i, align 8, !dbg !81
  br label %for.cond, !dbg !81

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !81
  %cmp = icmp slt i64 %i4, %call3, !dbg !81
  br i1 %cmp, label %for.body, label %for.end, !dbg !81

for.body:                                         ; preds = %for.cond
  %isr5 = load ptr, ptr %isr, align 8, !dbg !82
  %v.i646 = ptrtoint ptr %isr5 to i64, !dbg !82
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !82
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !82
  %constraints9 = load i64, ptr %field8, align 8, !dbg !82
  %i10 = load i64, ptr %i, align 8, !dbg !82
  %idx = call i64 @List.__index(i64 %constraints9, i64 %i10), !dbg !82
  %c = alloca i64, align 8, !dbg !82
  store i64 %idx, ptr %c, align 8, !dbg !82
    #dbg_declare(ptr %c, !78, !DIExpression(), !83)
  %a.ptr11 = inttoptr i64 %idx to ptr, !dbg !82
  %call12 = call i32 @isr_constraint_id(ptr %a.ptr11), !dbg !82
  %p.nat13 = sext i32 %call12 to i64, !dbg !82
  %eq = icmp eq i64 %p.nat13, %p.nat, !dbg !82
  %eq.i64 = zext i1 %eq to i64, !dbg !82
  %cond = trunc i64 %eq.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !84
  %i.next = add i64 %i.cur, 1, !dbg !84
  store i64 %i.next, ptr %i, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !85

then:                                             ; preds = %for.body
  ret i1 true, !dbg !84

else:                                             ; preds = %for.body
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  br label %for.inc, !dbg !84
}

define ptr @validate_vector_table(ptr %0) !dbg !86 {
entry:
  %def = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %def, align 8, !dbg !85
  %def1 = load ptr, ptr %def, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !85
  %total_vectors = load i64, ptr %field, align 8, !dbg !85
  %lt = icmp slt i64 %total_vectors, 1, !dbg !85
  %lt.i64 = zext i1 %lt to i64, !dbg !85
  %cond = trunc i64 %lt.i64 to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %def2 = load ptr, ptr %def, align 8, !dbg !98
  %v.i643 = ptrtoint ptr %def2 to i64, !dbg !98
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !98
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !98
  %kind = load i64, ptr %field5, align 8, !dbg !98
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !98
  %call = call i32 @vector_table_kind_id(ptr %a.ptr), !dbg !98
  %p.nat = sext i32 %call to i64, !dbg !98
  %kid = alloca i64, align 8, !dbg !98
  store i64 %p.nat, ptr %kid, align 8, !dbg !98
    #dbg_declare(ptr %kid, !88, !DIExpression(), !99)
  %max_idx = alloca i64, align 8, !dbg !100
  %def6 = load ptr, ptr %def, align 8, !dbg !100
  %v.i647 = ptrtoint ptr %def6 to i64, !dbg !100
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !100
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !100
  %total_vectors10 = load i64, ptr %field9, align 8, !dbg !100
  store i64 %total_vectors10, ptr %max_idx, align 8, !dbg !100
    #dbg_declare(ptr %max_idx, !89, !DIExpression(), !101)
  %eq = icmp eq i64 %p.nat, 0, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond11, label %then12, label %else13, !dbg !100

then12:                                           ; preds = %merge
  %def15 = load ptr, ptr %def, align 8, !dbg !102
  %v.i6416 = ptrtoint ptr %def15 to i64, !dbg !102
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !102
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !102
  %total_vectors19 = load i64, ptr %field18, align 8, !dbg !102
  %a.i32 = trunc i64 %total_vectors19 to i32, !dbg !102
  %call20 = call i32 @cortex_m_total_entries(i32 %a.i32), !dbg !102
  %p.nat21 = sext i32 %call20 to i64, !dbg !102
  store i64 %p.nat21, ptr %max_idx, align 8, !dbg !102
  br label %merge14, !dbg !102

else13:                                           ; preds = %merge
  br label %merge14, !dbg !102

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %p.nat21, %then12 ], [ 0, %else13 ], !dbg !102
  %def22 = load ptr, ptr %def, align 8, !dbg !103
  %v.i6423 = ptrtoint ptr %def22 to i64, !dbg !103
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !103
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !103
  %entries = load i64, ptr %field25, align 8, !dbg !103
  %call26 = call i64 @List.len(i64 %entries), !dbg !103
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.cond:                                         ; preds = %for.inc, %merge14
  %i27 = load i64, ptr %i, align 8, !dbg !103
  %cmp = icmp slt i64 %i27, %call26, !dbg !103
  br i1 %cmp, label %for.body, label %for.end, !dbg !103

for.body:                                         ; preds = %for.cond
  %def28 = load ptr, ptr %def, align 8, !dbg !104
  %v.i6429 = ptrtoint ptr %def28 to i64, !dbg !104
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !104
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !104
  %entries32 = load i64, ptr %field31, align 8, !dbg !104
  %i33 = load i64, ptr %i, align 8, !dbg !104
  %idx = call i64 @List.__index(i64 %entries32, i64 %i33), !dbg !104
  %e = alloca i64, align 8, !dbg !104
  store i64 %idx, ptr %e, align 8, !dbg !104
    #dbg_declare(ptr %e, !90, !DIExpression(), !105)
  %s.ptr34 = inttoptr i64 %idx to ptr, !dbg !104
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !104
  %handler_name = load i64, ptr %field35, align 8, !dbg !104
  %streq = call i64 @str_eq(i64 %handler_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !104
  %cond36 = trunc i64 %streq to i1, !dbg !104
  br i1 %cond36, label %then37, label %else38, !dbg !104

for.inc:                                          ; preds = %merge39
  %i.cur = load i64, ptr %i, align 8, !dbg !106
  %i.next = add i64 %i.cur, 1, !dbg !106
  store i64 %i.next, ptr %i, align 8, !dbg !106
  br label %for.cond, !dbg !106

for.end:                                          ; preds = %for.cond
  %def40 = load ptr, ptr %def, align 8, !dbg !107
  %v.i6441 = ptrtoint ptr %def40 to i64, !dbg !107
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !107
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !107
  %entries44 = load i64, ptr %field43, align 8, !dbg !107
  %call45 = call i64 @List.len(i64 %entries44), !dbg !107
  %i46 = alloca i64, align 8, !dbg !107
  store i64 0, ptr %i46, align 8, !dbg !107
  br label %for.cond47, !dbg !107

then37:                                           ; preds = %for.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !106

else38:                                           ; preds = %for.body
  br label %merge39, !dbg !106

merge39:                                          ; preds = %else38
  br label %for.inc, !dbg !106

for.cond47:                                       ; preds = %for.inc49, %for.end
  %i51 = load i64, ptr %i46, align 8, !dbg !107
  %cmp52 = icmp slt i64 %i51, %call45, !dbg !107
  br i1 %cmp52, label %for.body48, label %for.end50, !dbg !107

for.body48:                                       ; preds = %for.cond47
  %def53 = load ptr, ptr %def, align 8, !dbg !108
  %v.i6454 = ptrtoint ptr %def53 to i64, !dbg !108
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !108
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !108
  %entries57 = load i64, ptr %field56, align 8, !dbg !108
  %i58 = load i64, ptr %i46, align 8, !dbg !108
  %idx59 = call i64 @List.__index(i64 %entries57, i64 %i58), !dbg !108
  %e60 = alloca i64, align 8, !dbg !108
  store i64 %idx59, ptr %e60, align 8, !dbg !108
    #dbg_declare(ptr %e60, !91, !DIExpression(), !109)
  %s.ptr61 = inttoptr i64 %idx59 to ptr, !dbg !108
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !108
  %index = load i64, ptr %field62, align 8, !dbg !108
  %lt63 = icmp slt i64 %index, 0, !dbg !108
  %lt.i6464 = zext i1 %lt63 to i64, !dbg !108
  %cond65 = trunc i64 %lt.i6464 to i1, !dbg !108
  br i1 %cond65, label %then66, label %else67, !dbg !108

for.inc49:                                        ; preds = %merge76
  %i.cur77 = load i64, ptr %i46, align 8, !dbg !110
  %i.next78 = add i64 %i.cur77, 1, !dbg !110
  store i64 %i.next78, ptr %i46, align 8, !dbg !110
  br label %for.cond47, !dbg !110

for.end50:                                        ; preds = %for.cond47
  %def79 = load ptr, ptr %def, align 8, !dbg !111
  %v.i6480 = ptrtoint ptr %def79 to i64, !dbg !111
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !111
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 3, !dbg !111
  %entries83 = load i64, ptr %field82, align 8, !dbg !111
  %call84 = call i64 @List.len(i64 %entries83), !dbg !111
  %i85 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i85, align 8, !dbg !111
  br label %for.cond86, !dbg !111

then66:                                           ; preds = %for.body48
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !112

else67:                                           ; preds = %for.body48
  br label %merge68, !dbg !112

merge68:                                          ; preds = %else67
  %s.ptr69 = inttoptr i64 %idx59 to ptr, !dbg !112
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 0, !dbg !112
  %index71 = load i64, ptr %field70, align 8, !dbg !112
  %max_idx72 = load i64, ptr %max_idx, align 8, !dbg !112
  %ge = icmp sge i64 %index71, %max_idx72, !dbg !112
  %ge.i64 = zext i1 %ge to i64, !dbg !112
  %cond73 = trunc i64 %ge.i64 to i1, !dbg !112
  br i1 %cond73, label %then74, label %else75, !dbg !112

then74:                                           ; preds = %merge68
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !110

else75:                                           ; preds = %merge68
  br label %merge76, !dbg !110

merge76:                                          ; preds = %else75
  br label %for.inc49, !dbg !110

for.cond86:                                       ; preds = %for.inc88, %for.end50
  %i90 = load i64, ptr %i85, align 8, !dbg !111
  %cmp91 = icmp slt i64 %i90, %call84, !dbg !111
  br i1 %cmp91, label %for.body87, label %for.end89, !dbg !111

for.body87:                                       ; preds = %for.cond86
  %def92 = load ptr, ptr %def, align 8, !dbg !113
  %v.i6493 = ptrtoint ptr %def92 to i64, !dbg !113
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !113
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 3, !dbg !113
  %entries96 = load i64, ptr %field95, align 8, !dbg !113
  %i97 = load i64, ptr %i85, align 8, !dbg !113
  %idx98 = call i64 @List.__index(i64 %entries96, i64 %i97), !dbg !113
  %a = alloca i64, align 8, !dbg !113
  store i64 %idx98, ptr %a, align 8, !dbg !113
    #dbg_declare(ptr %a, !92, !DIExpression(), !114)
  %dup_count = alloca i64, align 8, !dbg !115
  store i64 0, ptr %dup_count, align 8, !dbg !115
    #dbg_declare(ptr %dup_count, !93, !DIExpression(), !116)
  %def99 = load ptr, ptr %def, align 8, !dbg !117
  %v.i64100 = ptrtoint ptr %def99 to i64, !dbg !117
  %s.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !117
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 3, !dbg !117
  %entries103 = load i64, ptr %field102, align 8, !dbg !117
  %call104 = call i64 @List.len(i64 %entries103), !dbg !117
  %j = alloca i64, align 8, !dbg !117
  store i64 0, ptr %j, align 8, !dbg !117
  br label %for.cond105, !dbg !117

for.inc88:                                        ; preds = %merge138
  %i.cur139 = load i64, ptr %i85, align 8, !dbg !118
  %i.next140 = add i64 %i.cur139, 1, !dbg !118
  store i64 %i.next140, ptr %i85, align 8, !dbg !118
  br label %for.cond86, !dbg !118

for.end89:                                        ; preds = %for.cond86
  %eq141 = icmp eq i64 %p.nat, 0, !dbg !118
  %eq.i64142 = zext i1 %eq141 to i64, !dbg !118
  %cond143 = trunc i64 %eq.i64142 to i1, !dbg !118
  br i1 %cond143, label %then144, label %else145, !dbg !118

for.cond105:                                      ; preds = %for.inc107, %for.body87
  %i109 = load i64, ptr %j, align 8, !dbg !117
  %cmp110 = icmp slt i64 %i109, %call104, !dbg !117
  br i1 %cmp110, label %for.body106, label %for.end108, !dbg !117

for.body106:                                      ; preds = %for.cond105
  %def111 = load ptr, ptr %def, align 8, !dbg !119
  %v.i64112 = ptrtoint ptr %def111 to i64, !dbg !119
  %s.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !119
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 3, !dbg !119
  %entries115 = load i64, ptr %field114, align 8, !dbg !119
  %j116 = load i64, ptr %j, align 8, !dbg !119
  %idx117 = call i64 @List.__index(i64 %entries115, i64 %j116), !dbg !119
  %b = alloca i64, align 8, !dbg !119
  store i64 %idx117, ptr %b, align 8, !dbg !119
    #dbg_declare(ptr %b, !94, !DIExpression(), !120)
  %s.ptr118 = inttoptr i64 %idx98 to ptr, !dbg !119
  %field119 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 0, !dbg !119
  %index120 = load i64, ptr %field119, align 8, !dbg !119
  %s.ptr121 = inttoptr i64 %idx117 to ptr, !dbg !119
  %field122 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 0, !dbg !119
  %index123 = load i64, ptr %field122, align 8, !dbg !119
  %eq124 = icmp eq i64 %index120, %index123, !dbg !119
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !119
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !119
  br i1 %cond126, label %then127, label %else128, !dbg !119

for.inc107:                                       ; preds = %merge129
  %i.cur132 = load i64, ptr %j, align 8, !dbg !121
  %i.next133 = add i64 %i.cur132, 1, !dbg !121
  store i64 %i.next133, ptr %j, align 8, !dbg !121
  br label %for.cond105, !dbg !121

for.end108:                                       ; preds = %for.cond105
  %dup_count134 = load i64, ptr %dup_count, align 8, !dbg !121
  %gt = icmp sgt i64 %dup_count134, 1, !dbg !121
  %gt.i64 = zext i1 %gt to i64, !dbg !121
  %cond135 = trunc i64 %gt.i64 to i1, !dbg !121
  br i1 %cond135, label %then136, label %else137, !dbg !121

then127:                                          ; preds = %for.body106
  %dup_count130 = load i64, ptr %dup_count, align 8, !dbg !121
  %add = add i64 %dup_count130, 1, !dbg !121
  store i64 %add, ptr %dup_count, align 8, !dbg !121
  br label %merge129, !dbg !121

else128:                                          ; preds = %for.body106
  br label %merge129, !dbg !121

merge129:                                         ; preds = %else128, %then127
  %ifval131 = phi i64 [ %add, %then127 ], [ 0, %else128 ], !dbg !121
  br label %for.inc107, !dbg !121

then136:                                          ; preds = %for.end108
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !118

else137:                                          ; preds = %for.end108
  br label %merge138, !dbg !118

merge138:                                         ; preds = %else137
  br label %for.inc88, !dbg !118

then144:                                          ; preds = %for.end89
  %def147 = load ptr, ptr %def, align 8, !dbg !118
  %v.i64148 = ptrtoint ptr %def147 to i64, !dbg !118
  %s.ptr149 = inttoptr i64 %v.i64148 to ptr, !dbg !118
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 2, !dbg !118
  %stack_top_addr = load i64, ptr %field150, align 8, !dbg !118
  %lt151 = icmp slt i64 %stack_top_addr, 1, !dbg !118
  %lt.i64152 = zext i1 %lt151 to i64, !dbg !118
  %cond153 = trunc i64 %lt.i64152 to i1, !dbg !118
  br i1 %cond153, label %then154, label %else155, !dbg !118

else145:                                          ; preds = %for.end89
  br label %merge146, !dbg !122

merge146:                                         ; preds = %else145, %merge203
  %ifval204 = phi i64 [ 0, %merge203 ], [ 0, %else145 ], !dbg !122
  %eq205 = icmp eq i64 %p.nat, 2, !dbg !122
  %eq.i64206 = zext i1 %eq205 to i64, !dbg !122
  %cond207 = trunc i64 %eq.i64206 to i1, !dbg !122
  br i1 %cond207, label %then208, label %else209, !dbg !122

then154:                                          ; preds = %then144
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !123

else155:                                          ; preds = %then144
  br label %merge156, !dbg !123

merge156:                                         ; preds = %else155
  %has_reset = alloca i64, align 8, !dbg !124
  store i64 0, ptr %has_reset, align 8, !dbg !124
    #dbg_declare(ptr %has_reset, !95, !DIExpression(), !125)
  %def157 = load ptr, ptr %def, align 8, !dbg !126
  %v.i64158 = ptrtoint ptr %def157 to i64, !dbg !126
  %s.ptr159 = inttoptr i64 %v.i64158 to ptr, !dbg !126
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 3, !dbg !126
  %entries161 = load i64, ptr %field160, align 8, !dbg !126
  %call162 = call i64 @List.len(i64 %entries161), !dbg !126
  %i163 = alloca i64, align 8, !dbg !126
  store i64 0, ptr %i163, align 8, !dbg !126
  br label %for.cond164, !dbg !126

for.cond164:                                      ; preds = %for.inc166, %merge156
  %i168 = load i64, ptr %i163, align 8, !dbg !126
  %cmp169 = icmp slt i64 %i168, %call162, !dbg !126
  br i1 %cmp169, label %for.body165, label %for.end167, !dbg !126

for.body165:                                      ; preds = %for.cond164
  %def170 = load ptr, ptr %def, align 8, !dbg !127
  %v.i64171 = ptrtoint ptr %def170 to i64, !dbg !127
  %s.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !127
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 3, !dbg !127
  %entries174 = load i64, ptr %field173, align 8, !dbg !127
  %i175 = load i64, ptr %i163, align 8, !dbg !127
  %idx176 = call i64 @List.__index(i64 %entries174, i64 %i175), !dbg !127
  %e177 = alloca i64, align 8, !dbg !127
  store i64 %idx176, ptr %e177, align 8, !dbg !127
    #dbg_declare(ptr %e177, !96, !DIExpression(), !128)
  %s.ptr178 = inttoptr i64 %idx176 to ptr, !dbg !127
  %field179 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 0, !dbg !127
  %index180 = load i64, ptr %field179, align 8, !dbg !127
  %eq181 = icmp eq i64 %index180, 1, !dbg !127
  %eq.i64182 = zext i1 %eq181 to i64, !dbg !127
  %cond183 = trunc i64 %eq.i64182 to i1, !dbg !127
  br i1 %cond183, label %then184, label %else185, !dbg !127

for.inc166:                                       ; preds = %merge196
  %i.cur197 = load i64, ptr %i163, align 8, !dbg !129
  %i.next198 = add i64 %i.cur197, 1, !dbg !129
  store i64 %i.next198, ptr %i163, align 8, !dbg !129
  br label %for.cond164, !dbg !129

for.end167:                                       ; preds = %for.cond164
  %has_reset199 = load i64, ptr %has_reset, align 8, !dbg !129
  %not.cmp = icmp eq i64 %has_reset199, 0, !dbg !129
  %not = zext i1 %not.cmp to i64, !dbg !129
  %cond200 = trunc i64 %not to i1, !dbg !129
  br i1 %cond200, label %then201, label %else202, !dbg !129

then184:                                          ; preds = %for.body165
  store i64 1, ptr %has_reset, align 8, !dbg !130
  br label %merge186, !dbg !130

else185:                                          ; preds = %for.body165
  br label %merge186, !dbg !130

merge186:                                         ; preds = %else185, %then184
  %ifval187 = phi i64 [ 1, %then184 ], [ 0, %else185 ], !dbg !130
  %s.ptr188 = inttoptr i64 %idx176 to ptr, !dbg !130
  %field189 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 0, !dbg !130
  %index190 = load i64, ptr %field189, align 8, !dbg !130
  %eq191 = icmp eq i64 %index190, 0, !dbg !130
  %eq.i64192 = zext i1 %eq191 to i64, !dbg !130
  %cond193 = trunc i64 %eq.i64192 to i1, !dbg !130
  br i1 %cond193, label %then194, label %else195, !dbg !130

then194:                                          ; preds = %merge186
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !129

else195:                                          ; preds = %merge186
  br label %merge196, !dbg !129

merge196:                                         ; preds = %else195
  br label %for.inc166, !dbg !129

then201:                                          ; preds = %for.end167
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !122

else202:                                          ; preds = %for.end167
  br label %merge203, !dbg !122

merge203:                                         ; preds = %else202
  br label %merge146, !dbg !122

then208:                                          ; preds = %merge146
  %def211 = load ptr, ptr %def, align 8, !dbg !122
  %v.i64212 = ptrtoint ptr %def211 to i64, !dbg !122
  %s.ptr213 = inttoptr i64 %v.i64212 to ptr, !dbg !122
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr213, i32 0, i32 4, !dbg !122
  %total_vectors215 = load i64, ptr %field214, align 8, !dbg !122
  %lt216 = icmp slt i64 %total_vectors215, 16, !dbg !122
  %lt.i64217 = zext i1 %lt216 to i64, !dbg !122
  %cond218 = trunc i64 %lt.i64217 to i1, !dbg !122
  br i1 %cond218, label %then219, label %else220, !dbg !122

else209:                                          ; preds = %merge146
  br label %merge210, !dbg !131

merge210:                                         ; preds = %else209, %for.end226
  %ifval244 = phi i64 [ 0, %for.end226 ], [ 0, %else209 ], !dbg !131
  %eq245 = icmp eq i64 %p.nat, 4, !dbg !131
  %eq.i64246 = zext i1 %eq245 to i64, !dbg !131
  %cond247 = trunc i64 %eq.i64246 to i1, !dbg !131
  br i1 %cond247, label %then248, label %else249, !dbg !131

then219:                                          ; preds = %then208
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !132

else220:                                          ; preds = %then208
  br label %merge221, !dbg !132

merge221:                                         ; preds = %else220
  %idx222 = alloca i64, align 8, !dbg !133
  store i64 0, ptr %idx222, align 8, !dbg !133
  br label %for.cond223, !dbg !133

for.cond223:                                      ; preds = %for.inc225, %merge221
  %i227 = load i64, ptr %idx222, align 8, !dbg !133
  %cmp228 = icmp slt i64 %i227, 16, !dbg !133
  br i1 %cmp228, label %for.body224, label %for.end226, !dbg !133

for.body224:                                      ; preds = %for.cond223
  %def229 = load ptr, ptr %def, align 8, !dbg !133
  %v.i64230 = ptrtoint ptr %def229 to i64, !dbg !133
  %idx231 = load i64, ptr %idx222, align 8, !dbg !133
  %a.ptr232 = inttoptr i64 %v.i64230 to ptr, !dbg !133
  %a.i32233 = trunc i64 %idx231 to i32, !dbg !133
  %call234 = call i32 @vector_table_find_entry(ptr %a.ptr232, i32 %a.i32233), !dbg !133
  %p.nat235 = sext i32 %call234 to i64, !dbg !133
  %eq236 = icmp eq i64 %p.nat235, -1, !dbg !133
  %eq.i64237 = zext i1 %eq236 to i64, !dbg !133
  %cond238 = trunc i64 %eq.i64237 to i1, !dbg !133
  br i1 %cond238, label %then239, label %else240, !dbg !133

for.inc225:                                       ; preds = %merge241
  %i.cur242 = load i64, ptr %idx222, align 8, !dbg !131
  %i.next243 = add i64 %i.cur242, 1, !dbg !131
  store i64 %i.next243, ptr %idx222, align 8, !dbg !131
  br label %for.cond223, !dbg !131

for.end226:                                       ; preds = %for.cond223
  br label %merge210, !dbg !131

then239:                                          ; preds = %for.body224
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !131

else240:                                          ; preds = %for.body224
  br label %merge241, !dbg !131

merge241:                                         ; preds = %else240
  br label %for.inc225, !dbg !131

then248:                                          ; preds = %merge210
  %def251 = load ptr, ptr %def, align 8, !dbg !131
  %v.i64252 = ptrtoint ptr %def251 to i64, !dbg !131
  %s.ptr253 = inttoptr i64 %v.i64252 to ptr, !dbg !131
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 6, !dbg !131
  %trap_mode = load i64, ptr %field254, align 8, !dbg !131
  %lt255 = icmp slt i64 %trap_mode, 0, !dbg !131
  %lt.i64256 = zext i1 %lt255 to i64, !dbg !131
  %cond257 = trunc i64 %lt.i64256 to i1, !dbg !131
  br i1 %cond257, label %then258, label %else259, !dbg !131

else249:                                          ; preds = %merge210
  br label %merge250, !dbg !134

merge250:                                         ; preds = %else249, %merge271
  %ifval272 = phi i64 [ 0, %merge271 ], [ 0, %else249 ], !dbg !134
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !135

then258:                                          ; preds = %then248
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !136

else259:                                          ; preds = %then248
  br label %merge260, !dbg !136

merge260:                                         ; preds = %else259
  %def261 = load ptr, ptr %def, align 8, !dbg !136
  %v.i64262 = ptrtoint ptr %def261 to i64, !dbg !136
  %s.ptr263 = inttoptr i64 %v.i64262 to ptr, !dbg !136
  %field264 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr263, i32 0, i32 6, !dbg !136
  %trap_mode265 = load i64, ptr %field264, align 8, !dbg !136
  %gt266 = icmp sgt i64 %trap_mode265, 1, !dbg !136
  %gt.i64267 = zext i1 %gt266 to i64, !dbg !136
  %cond268 = trunc i64 %gt.i64267 to i1, !dbg !136
  br i1 %cond268, label %then269, label %else270, !dbg !136

then269:                                          ; preds = %merge260
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !134

else270:                                          ; preds = %merge260
  br label %merge271, !dbg !134

merge271:                                         ; preds = %else270
  br label %merge250, !dbg !134
}

define i32 @cortex_m_total_entries(i32 %0) !dbg !137 {
entry:
  %device_irqs = alloca i64, align 8, !dbg !138
  %p.nat = sext i32 %0 to i64, !dbg !138
  store i64 %p.nat, ptr %device_irqs, align 8, !dbg !138
  %device_irqs1 = load i64, ptr %device_irqs, align 8, !dbg !142
  %add = add i64 16, %device_irqs1, !dbg !142
  %r.i32 = trunc i64 %add to i32, !dbg !142
  ret i32 %r.i32, !dbg !142
}

declare i64 @str_eq(ptr, ptr)

define ptr @validate_isr(ptr %0) !dbg !143 {
entry:
  %isr = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %isr, align 8, !dbg !135
  %isr1 = load ptr, ptr %isr, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %isr1 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !135
  %name = load i64, ptr %field, align 8, !dbg !135
  %streq = call i64 @str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !135
  %cond = trunc i64 %streq to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %isr2 = load ptr, ptr %isr, align 8, !dbg !144
  %v.i643 = ptrtoint ptr %isr2 to i64, !dbg !144
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !144
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !144
  %stack_budget = load i64, ptr %field5, align 8, !dbg !144
  %lt = icmp slt i64 %stack_budget, 0, !dbg !144
  %lt.i64 = zext i1 %lt to i64, !dbg !144
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !144
  br i1 %cond6, label %then7, label %else8, !dbg !144

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !145

else8:                                            ; preds = %merge
  br label %merge9, !dbg !145

merge9:                                           ; preds = %else8
  %isr10 = load ptr, ptr %isr, align 8, !dbg !145
  %v.i6411 = ptrtoint ptr %isr10 to i64, !dbg !145
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !145
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !145
  %vector_index = load i64, ptr %field13, align 8, !dbg !145
  %lt14 = icmp slt i64 %vector_index, 0, !dbg !145
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !145
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !145
  br i1 %cond16, label %then17, label %else18, !dbg !145

then17:                                           ; preds = %merge9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !146

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !146

merge19:                                          ; preds = %else18
  %isr20 = load ptr, ptr %isr, align 8, !dbg !146
  %v.i6421 = ptrtoint ptr %isr20 to i64, !dbg !146
  %a.ptr = inttoptr i64 %v.i6421 to ptr, !dbg !146
  %call = call i1 @isr_has_constraint(ptr %a.ptr, ptr inttoptr (i64 3 to ptr)), !dbg !146
  %p.nat = zext i1 %call to i64, !dbg !146
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !146
  %not = zext i1 %not.cmp to i64, !dbg !146
  %cond22 = trunc i64 %not to i1, !dbg !146
  br i1 %cond22, label %then23, label %else24, !dbg !146

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !147

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !147

merge25:                                          ; preds = %else24
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !148
}

define ptr @check_isr_effect_violations(ptr %0, ptr %1) !dbg !149 {
entry:
  %isr = alloca ptr, align 8, !dbg !148
  store ptr %0, ptr %isr, align 8, !dbg !148
  %callee_effects = alloca ptr, align 8, !dbg !148
  store ptr %1, ptr %callee_effects, align 8, !dbg !148
  %isr1 = load ptr, ptr %isr, align 8, !dbg !155
  %v.i64 = ptrtoint ptr %isr1 to i64, !dbg !155
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !155
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !155
  %constraints = load i64, ptr %field, align 8, !dbg !155
  %call = call i64 @List.len(i64 %constraints), !dbg !155
  %i = alloca i64, align 8, !dbg !155
  store i64 0, ptr %i, align 8, !dbg !155
  br label %for.cond, !dbg !155

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !155
  %cmp = icmp slt i64 %i2, %call, !dbg !155
  br i1 %cmp, label %for.body, label %for.end, !dbg !155

for.body:                                         ; preds = %for.cond
  %isr3 = load ptr, ptr %isr, align 8, !dbg !156
  %v.i644 = ptrtoint ptr %isr3 to i64, !dbg !156
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !156
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !156
  %constraints7 = load i64, ptr %field6, align 8, !dbg !156
  %i8 = load i64, ptr %i, align 8, !dbg !156
  %idx = call i64 @List.__index(i64 %constraints7, i64 %i8), !dbg !156
  %c = alloca i64, align 8, !dbg !156
  store i64 %idx, ptr %c, align 8, !dbg !156
    #dbg_declare(ptr %c, !151, !DIExpression(), !157)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !158
  %call9 = call ptr @isr_constraint_effect(ptr %a.ptr), !dbg !158
  %r.nat = ptrtoint ptr %call9 to i64, !dbg !158
  %prohibited = alloca i64, align 8, !dbg !158
  store i64 %r.nat, ptr %prohibited, align 8, !dbg !158
    #dbg_declare(ptr %prohibited, !152, !DIExpression(), !159)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !158
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !158
  %strne = zext i1 %strne.cmp to i64, !dbg !158
  %cond = trunc i64 %strne to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

for.inc:                                          ; preds = %merge
  %i.cur35 = load i64, ptr %i, align 8, !dbg !160
  %i.next36 = add i64 %i.cur35, 1, !dbg !160
  store i64 %i.next36, ptr %i, align 8, !dbg !160
  br label %for.cond, !dbg !160

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !161

then:                                             ; preds = %for.body
  %callee_effects10 = load i64, ptr %callee_effects, align 8, !dbg !162
  %call11 = call i64 @List.len(i64 %callee_effects10), !dbg !162
  %j = alloca i64, align 8, !dbg !162
  store i64 0, ptr %j, align 8, !dbg !162
  br label %for.cond12, !dbg !162

else:                                             ; preds = %for.body
  br label %merge, !dbg !160

merge:                                            ; preds = %else, %for.end15
  %ifval = phi i64 [ 0, %for.end15 ], [ 0, %else ], !dbg !160
  br label %for.inc, !dbg !160

for.cond12:                                       ; preds = %for.inc14, %then
  %i16 = load i64, ptr %j, align 8, !dbg !162
  %cmp17 = icmp slt i64 %i16, %call11, !dbg !162
  br i1 %cmp17, label %for.body13, label %for.end15, !dbg !162

for.body13:                                       ; preds = %for.cond12
  %callee_effects18 = load i64, ptr %callee_effects, align 8, !dbg !163
  %j19 = load i64, ptr %j, align 8, !dbg !163
  %idx20 = call i64 @List.__index(i64 %callee_effects18, i64 %j19), !dbg !163
  %eff = alloca i64, align 8, !dbg !163
  store i64 %idx20, ptr %eff, align 8, !dbg !163
    #dbg_declare(ptr %eff, !153, !DIExpression(), !164)
  %streq21 = call i64 @str_eq(i64 %idx20, i64 %r.nat), !dbg !163
  %cond22 = trunc i64 %streq21 to i1, !dbg !163
  br i1 %cond22, label %then23, label %else24, !dbg !163

for.inc14:                                        ; preds = %merge25
  %i.cur = load i64, ptr %j, align 8, !dbg !160
  %i.next = add i64 %i.cur, 1, !dbg !160
  store i64 %i.next, ptr %j, align 8, !dbg !160
  br label %for.cond12, !dbg !160

for.end15:                                        ; preds = %for.cond12
  br label %merge, !dbg !160

then23:                                           ; preds = %for.body13
  %a.ptr26 = inttoptr i64 %idx to ptr, !dbg !165
  %call27 = call ptr @isr_constraint_name(ptr %a.ptr26), !dbg !165
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !165
  %cn = alloca i64, align 8, !dbg !165
  store i64 %r.nat28, ptr %cn, align 8, !dbg !165
    #dbg_declare(ptr %cn, !154, !DIExpression(), !166)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 %r.nat28), !dbg !160
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !160
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !160
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %idx20), !dbg !160
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !160
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !160
  %ret.ptr = inttoptr i64 %concat.i6434 to ptr, !dbg !160
  ret ptr %ret.ptr, !dbg !160

else24:                                           ; preds = %for.body13
  br label %merge25, !dbg !160

merge25:                                          ; preds = %else24
  br label %for.inc14, !dbg !160
}

declare ptr @__vela_string_concat(ptr, ptr)

define i32 @next_power_of_two(i32 %0) !dbg !139 {
entry:
  %n = alloca i64, align 8, !dbg !161
  %p.nat = sext i32 %0 to i64, !dbg !161
  store i64 %p.nat, ptr %n, align 8, !dbg !161
  %p = alloca i64, align 8, !dbg !167
  store i64 1, ptr %p, align 8, !dbg !167
    #dbg_declare(ptr %p, !141, !DIExpression(), !168)
  %_i = alloca i64, align 8, !dbg !169
  store i64 0, ptr %_i, align 8, !dbg !169
  br label %for.cond, !dbg !169

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %_i, align 8, !dbg !169
  %cmp = icmp slt i64 %i, 32, !dbg !169
  br i1 %cmp, label %for.body, label %for.end, !dbg !169

for.body:                                         ; preds = %for.cond
  %p1 = load i64, ptr %p, align 8, !dbg !169
  %n2 = load i64, ptr %n, align 8, !dbg !169
  %ge = icmp sge i64 %p1, %n2, !dbg !169
  %ge.i64 = zext i1 %ge to i64, !dbg !169
  %cond = trunc i64 %ge.i64 to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %_i, align 8, !dbg !170
  %i.next = add i64 %i.cur, 1, !dbg !170
  store i64 %i.next, ptr %_i, align 8, !dbg !170
  br label %for.cond, !dbg !170

for.end:                                          ; preds = %for.cond
  %p5 = load i64, ptr %p, align 8, !dbg !138
  %r.i326 = trunc i64 %p5 to i32, !dbg !138
  ret i32 %r.i326, !dbg !138

then:                                             ; preds = %for.body
  %p3 = load i64, ptr %p, align 8, !dbg !171
  %r.i32 = trunc i64 %p3 to i32, !dbg !171
  ret i32 %r.i32, !dbg !171

else:                                             ; preds = %for.body
  br label %merge, !dbg !171

merge:                                            ; preds = %else
  %p4 = load i64, ptr %p, align 8, !dbg !170
  %mul = mul i64 %p4, 2, !dbg !170
  store i64 %mul, ptr %p, align 8, !dbg !170
  br label %for.inc, !dbg !170
}

define ptr @vector_table_section(i64 %0) !dbg !172 {
entry:
  %kind = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %kind, align 8, !dbg !142
  %kind1 = load i64, ptr %kind, align 8, !dbg !142
  %match.res = alloca i64, align 8, !dbg !142
  store i64 0, ptr %match.res, align 8, !dbg !142
  %tag = and i64 %kind1, 255, !dbg !142
  %match.cmp = icmp eq i64 %tag, 0, !dbg !142
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !142

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !173
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !174

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !175

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !175
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !175

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !176

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !176
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !176

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !177

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !177
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !177

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !178

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !178
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !178

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !179

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !179
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !179

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !173
}

define i32 @vector_entry_size(i64 %0) !dbg !180 {
entry:
  %kind = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %kind, align 8, !dbg !174
  %kind1 = load i64, ptr %kind, align 8, !dbg !174
  %match.res = alloca i64, align 8, !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  %tag = and i64 %kind1, 255, !dbg !174
  %match.cmp = icmp eq i64 %tag, 0, !dbg !174
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !174

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !181
  ret i32 4, !dbg !182

match.arm:                                        ; preds = %entry
  ret i32 4, !dbg !183

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !183
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !183

match.arm2:                                       ; preds = %match.next
  ret i32 4, !dbg !184

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !184
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !184

match.arm5:                                       ; preds = %match.next4
  ret i32 128, !dbg !185

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !185
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !185

match.arm8:                                       ; preds = %match.next7
  ret i32 4, !dbg !186

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !186
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !186

match.arm11:                                      ; preds = %match.next10
  ret i32 4, !dbg !187

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !187
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !187

match.arm14:                                      ; preds = %match.next13
  ret i32 16, !dbg !181
}

define i32 @vector_table_alignment(i64 %0, i32 %1) !dbg !188 {
entry:
  %kind = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %kind, align 8, !dbg !182
  %num_vectors = alloca i64, align 8, !dbg !182
  %p.nat = sext i32 %1 to i64, !dbg !182
  store i64 %p.nat, ptr %num_vectors, align 8, !dbg !182
  %kind1 = load i64, ptr %kind, align 8, !dbg !182
  %match.res = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res, align 8, !dbg !182
  %tag = and i64 %kind1, 255, !dbg !182
  %match.cmp = icmp eq i64 %tag, 0, !dbg !182
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !182

match.end:                                        ; preds = %match.next18
  %match.val = load i64, ptr %match.res, align 8, !dbg !189
  ret i32 4, !dbg !190

match.arm:                                        ; preds = %entry
  %num_vectors2 = load i64, ptr %num_vectors, align 8, !dbg !191
  %a.i32 = trunc i64 %num_vectors2 to i32, !dbg !191
  %call = call i32 @cortex_m_total_entries(i32 %a.i32), !dbg !191
  %p.nat3 = sext i32 %call to i64, !dbg !191
  %mul = mul i64 %p.nat3, 4, !dbg !191
  %a.i324 = trunc i64 %mul to i32, !dbg !191
  %call5 = call i32 @next_power_of_two(i32 %a.i324), !dbg !191
  %p.nat6 = sext i32 %call5 to i64, !dbg !191
  %r.i32 = trunc i64 %p.nat6 to i32, !dbg !191
  ret i32 %r.i32, !dbg !191

match.next:                                       ; preds = %entry
  %match.cmp8 = icmp eq i64 %tag, 1, !dbg !191
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !191

match.arm7:                                       ; preds = %match.next
  ret i32 32, !dbg !192

match.next9:                                      ; preds = %match.next
  %match.cmp11 = icmp eq i64 %tag, 2, !dbg !192
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !192

match.arm10:                                      ; preds = %match.next9
  ret i32 2048, !dbg !193

match.next12:                                     ; preds = %match.next9
  %match.cmp14 = icmp eq i64 %tag, 3, !dbg !193
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !193

match.arm13:                                      ; preds = %match.next12
  ret i32 2, !dbg !194

match.next15:                                     ; preds = %match.next12
  %match.cmp17 = icmp eq i64 %tag, 4, !dbg !194
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !194

match.arm16:                                      ; preds = %match.next15
  ret i32 4, !dbg !195

match.next18:                                     ; preds = %match.next15
  %match.cmp20 = icmp eq i64 %tag, 5, !dbg !195
  br i1 %match.cmp20, label %match.arm19, label %match.end, !dbg !195

match.arm19:                                      ; preds = %match.next18
  ret i32 4096, !dbg !189
}

define ptr @default_handler_name() !dbg !196 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !197
}

define i32 @vector_table_total_size(i64 %0, i32 %1) !dbg !198 {
entry:
  %kind = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %kind, align 8, !dbg !197
  %num_vectors = alloca i64, align 8, !dbg !197
  %p.nat = sext i32 %1 to i64, !dbg !197
  store i64 %p.nat, ptr %num_vectors, align 8, !dbg !197
  %kind1 = load i64, ptr %kind, align 8, !dbg !201
  %a.ptr = inttoptr i64 %kind1 to ptr, !dbg !201
  %call = call i32 @vector_table_kind_id(ptr %a.ptr), !dbg !201
  %p.nat2 = sext i32 %call to i64, !dbg !201
  %kid = alloca i64, align 8, !dbg !201
  store i64 %p.nat2, ptr %kid, align 8, !dbg !201
    #dbg_declare(ptr %kid, !200, !DIExpression(), !202)
  %eq = icmp eq i64 %p.nat2, 0, !dbg !201
  %eq.i64 = zext i1 %eq to i64, !dbg !201
  %cond = trunc i64 %eq.i64 to i1, !dbg !201
  br i1 %cond, label %then, label %else, !dbg !201

then:                                             ; preds = %entry
  %num_vectors3 = load i64, ptr %num_vectors, align 8, !dbg !203
  %a.i32 = trunc i64 %num_vectors3 to i32, !dbg !203
  %call4 = call i32 @cortex_m_total_entries(i32 %a.i32), !dbg !203
  %p.nat5 = sext i32 %call4 to i64, !dbg !203
  %kind6 = load i64, ptr %kind, align 8, !dbg !203
  %a.ptr7 = inttoptr i64 %kind6 to ptr, !dbg !203
  %call8 = call i32 @vector_entry_size(ptr %a.ptr7), !dbg !203
  %p.nat9 = sext i32 %call8 to i64, !dbg !203
  %mul = mul i64 %p.nat5, %p.nat9, !dbg !203
  %r.i32 = trunc i64 %mul to i32, !dbg !203
  ret i32 %r.i32, !dbg !203

else:                                             ; preds = %entry
  br label %merge, !dbg !203

merge:                                            ; preds = %else
  %kind10 = load i64, ptr %kind, align 8, !dbg !204
  %a.ptr11 = inttoptr i64 %kind10 to ptr, !dbg !204
  %call12 = call i32 @vector_entry_size(ptr %a.ptr11), !dbg !204
  %p.nat13 = sext i32 %call12 to i64, !dbg !204
  %num_vectors14 = load i64, ptr %num_vectors, align 8, !dbg !204
  %mul15 = mul i64 %p.nat13, %num_vectors14, !dbg !204
  %r.i3216 = trunc i64 %mul15 to i32, !dbg !204
  ret i32 %r.i3216, !dbg !204
}

define ptr @aarch64_exception_class(i32 %0) !dbg !205 {
entry:
  %index = alloca i64, align 8, !dbg !204
  %p.nat = sext i32 %0 to i64, !dbg !204
  store i64 %p.nat, ptr %index, align 8, !dbg !204
  %index1 = load i64, ptr %index, align 8, !dbg !204
  %eq = icmp eq i64 %index1, 0, !dbg !204
  %eq.i64 = zext i1 %eq to i64, !dbg !204
  %cond = trunc i64 %eq.i64 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !206
  %eq3 = icmp eq i64 %index2, 1, !dbg !206
  %eq.i644 = zext i1 %eq3 to i64, !dbg !206
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !206
  br i1 %cond5, label %then6, label %else7, !dbg !206

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !207

else7:                                            ; preds = %merge
  br label %merge8, !dbg !207

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !207
  %eq10 = icmp eq i64 %index9, 2, !dbg !207
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !207
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !207
  br i1 %cond12, label %then13, label %else14, !dbg !207

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !208

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !208

merge15:                                          ; preds = %else14
  %index16 = load i64, ptr %index, align 8, !dbg !208
  %eq17 = icmp eq i64 %index16, 3, !dbg !208
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !208
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !208
  br i1 %cond19, label %then20, label %else21, !dbg !208

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !209

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !209

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !210
}

define ptr @aarch64_exception_type(i32 %0) !dbg !211 {
entry:
  %sub_index = alloca i64, align 8, !dbg !210
  %p.nat = sext i32 %0 to i64, !dbg !210
  store i64 %p.nat, ptr %sub_index, align 8, !dbg !210
  %sub_index1 = load i64, ptr %sub_index, align 8, !dbg !210
  %eq = icmp eq i64 %sub_index1, 0, !dbg !210
  %eq.i64 = zext i1 %eq to i64, !dbg !210
  %cond = trunc i64 %eq.i64 to i1, !dbg !210
  br i1 %cond, label %then, label %else, !dbg !210

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !212

else:                                             ; preds = %entry
  br label %merge, !dbg !212

merge:                                            ; preds = %else
  %sub_index2 = load i64, ptr %sub_index, align 8, !dbg !212
  %eq3 = icmp eq i64 %sub_index2, 1, !dbg !212
  %eq.i644 = zext i1 %eq3 to i64, !dbg !212
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !212
  br i1 %cond5, label %then6, label %else7, !dbg !212

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !213

else7:                                            ; preds = %merge
  br label %merge8, !dbg !213

merge8:                                           ; preds = %else7
  %sub_index9 = load i64, ptr %sub_index, align 8, !dbg !213
  %eq10 = icmp eq i64 %sub_index9, 2, !dbg !213
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !213
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !213
  br i1 %cond12, label %then13, label %else14, !dbg !213

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), !dbg !214

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !214

merge15:                                          ; preds = %else14
  %sub_index16 = load i64, ptr %sub_index, align 8, !dbg !214
  %eq17 = icmp eq i64 %sub_index16, 3, !dbg !214
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !214
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !214
  br i1 %cond19, label %then20, label %else21, !dbg !214

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !215

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !215

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !216
}

define i32 @aarch64_vector_index(i32 %0, i32 %1) !dbg !217 {
entry:
  %class_index = alloca i64, align 8, !dbg !216
  %p.nat = sext i32 %0 to i64, !dbg !216
  store i64 %p.nat, ptr %class_index, align 8, !dbg !216
  %type_index = alloca i64, align 8, !dbg !216
  %p.nat1 = sext i32 %1 to i64, !dbg !216
  store i64 %p.nat1, ptr %type_index, align 8, !dbg !216
  %class_index2 = load i64, ptr %class_index, align 8, !dbg !218
  %mul = mul i64 %class_index2, 4, !dbg !218
  %type_index3 = load i64, ptr %type_index, align 8, !dbg !218
  %add = add i64 %mul, %type_index3, !dbg !218
  %r.i32 = trunc i64 %add to i32, !dbg !218
  ret i32 %r.i32, !dbg !218
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/interrupt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "vector_table_kind_id", linkageName: "vector_table_kind_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 74, column: 40, scope: !2)
!6 = !DILocation(line: 76, column: 5, scope: !2)
!7 = !DILocation(line: 69, column: 41, scope: !2)
!8 = !DILocation(line: 70, column: 39, scope: !2)
!9 = !DILocation(line: 71, column: 41, scope: !2)
!10 = !DILocation(line: 72, column: 37, scope: !2)
!11 = !DILocation(line: 73, column: 39, scope: !2)
!12 = distinct !DISubprogram(name: "isr_constraint_id", linkageName: "isr_constraint_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 85, column: 37, scope: !12)
!14 = !DILocation(line: 87, column: 5, scope: !12)
!15 = !DILocation(line: 81, column: 39, scope: !12)
!16 = !DILocation(line: 82, column: 39, scope: !12)
!17 = !DILocation(line: 83, column: 42, scope: !12)
!18 = !DILocation(line: 84, column: 39, scope: !12)
!19 = distinct !DISubprogram(name: "vector_table_kind_name", linkageName: "vector_table_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 98, column: 40, scope: !19)
!21 = !DILocation(line: 100, column: 5, scope: !19)
!22 = !DILocation(line: 93, column: 41, scope: !19)
!23 = !DILocation(line: 94, column: 39, scope: !19)
!24 = !DILocation(line: 95, column: 41, scope: !19)
!25 = !DILocation(line: 96, column: 37, scope: !19)
!26 = !DILocation(line: 97, column: 39, scope: !19)
!27 = distinct !DISubprogram(name: "isr_constraint_name", linkageName: "isr_constraint_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 109, column: 37, scope: !27)
!29 = !DILocation(line: 111, column: 5, scope: !27)
!30 = !DILocation(line: 105, column: 39, scope: !27)
!31 = !DILocation(line: 106, column: 39, scope: !27)
!32 = !DILocation(line: 107, column: 42, scope: !27)
!33 = !DILocation(line: 108, column: 39, scope: !27)
!34 = distinct !DISubprogram(name: "isr_constraint_effect", linkageName: "isr_constraint_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 121, column: 37, scope: !34)
!36 = !DILocation(line: 123, column: 5, scope: !34)
!37 = !DILocation(line: 117, column: 39, scope: !34)
!38 = !DILocation(line: 118, column: 39, scope: !34)
!39 = !DILocation(line: 119, column: 42, scope: !34)
!40 = !DILocation(line: 120, column: 39, scope: !34)
!41 = distinct !DISubprogram(name: "new_vector_entry", linkageName: "new_vector_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 129, column: 5, scope: !41)
!43 = distinct !DISubprogram(name: "new_vector_table_def", linkageName: "new_vector_table_def", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 138, column: 5, scope: !43)
!45 = distinct !DISubprogram(name: "new_isr_def", linkageName: "new_isr_def", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 150, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "vector_table_add_entry", linkageName: "vector_table_add_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = distinct !DISubprogram(name: "vector_table_set_stack_top", linkageName: "vector_table_set_stack_top", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 167, column: 24, scope: !48)
!50 = distinct !DISubprogram(name: "vector_table_find_entry", linkageName: "vector_table_find_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !54}
!52 = !DILocalVariable(name: "pos", scope: !50, file: !1, line: 174, type: !53)
!53 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!54 = !DILocalVariable(name: "e", scope: !50, file: !1, line: 176, type: !53)
!55 = !DILocation(line: 174, column: 5, scope: !50)
!56 = !DILocation(line: 174, scope: !50)
!57 = !DILocation(line: 175, column: 5, scope: !50)
!58 = !DILocation(line: 176, column: 9, scope: !50)
!59 = !DILocation(line: 176, scope: !50)
!60 = !DILocation(line: 178, column: 13, scope: !50)
!61 = !DILocation(line: 180, column: 5, scope: !50)
!62 = !DILocation(line: 177, column: 31, scope: !50)
!63 = distinct !DISubprogram(name: "vector_table_count_defaults", linkageName: "vector_table_count_defaults", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66}
!65 = !DILocalVariable(name: "count", scope: !63, file: !1, line: 184, type: !53)
!66 = !DILocalVariable(name: "e", scope: !63, file: !1, line: 186, type: !53)
!67 = !DILocation(line: 184, column: 5, scope: !63)
!68 = !DILocation(line: 184, scope: !63)
!69 = !DILocation(line: 185, column: 5, scope: !63)
!70 = !DILocation(line: 186, column: 9, scope: !63)
!71 = !DILocation(line: 186, scope: !63)
!72 = !DILocation(line: 187, column: 33, scope: !63)
!73 = !DILocation(line: 189, column: 5, scope: !63)
!74 = distinct !DISubprogram(name: "isr_add_constraint", linkageName: "isr_add_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = distinct !DISubprogram(name: "isr_has_constraint", linkageName: "isr_has_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "target", scope: !75, file: !1, line: 200, type: !53)
!78 = !DILocalVariable(name: "c", scope: !75, file: !1, line: 202, type: !53)
!79 = !DILocation(line: 200, column: 5, scope: !75)
!80 = !DILocation(line: 200, scope: !75)
!81 = !DILocation(line: 201, column: 5, scope: !75)
!82 = !DILocation(line: 202, column: 9, scope: !75)
!83 = !DILocation(line: 202, scope: !75)
!84 = !DILocation(line: 203, column: 45, scope: !75)
!85 = !DILocation(line: 205, column: 5, scope: !75)
!86 = distinct !DISubprogram(name: "validate_vector_table", linkageName: "validate_vector_table", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90, !91, !92, !93, !94, !95, !96}
!88 = !DILocalVariable(name: "kid", scope: !86, file: !1, line: 212, type: !53)
!89 = !DILocalVariable(name: "max_idx", scope: !86, file: !1, line: 213, type: !53)
!90 = !DILocalVariable(name: "e", scope: !86, file: !1, line: 216, type: !53)
!91 = !DILocalVariable(name: "e", scope: !86, file: !1, line: 220, type: !53)
!92 = !DILocalVariable(name: "a", scope: !86, file: !1, line: 225, type: !53)
!93 = !DILocalVariable(name: "dup_count", scope: !86, file: !1, line: 226, type: !53)
!94 = !DILocalVariable(name: "b", scope: !86, file: !1, line: 228, type: !53)
!95 = !DILocalVariable(name: "has_reset", scope: !86, file: !1, line: 235, type: !53)
!96 = !DILocalVariable(name: "e", scope: !86, file: !1, line: 237, type: !53)
!97 = !DILocation(line: 211, column: 32, scope: !86)
!98 = !DILocation(line: 212, column: 5, scope: !86)
!99 = !DILocation(line: 212, scope: !86)
!100 = !DILocation(line: 213, column: 5, scope: !86)
!101 = !DILocation(line: 213, scope: !86)
!102 = !DILocation(line: 214, column: 27, scope: !86)
!103 = !DILocation(line: 215, column: 5, scope: !86)
!104 = !DILocation(line: 216, column: 9, scope: !86)
!105 = !DILocation(line: 216, scope: !86)
!106 = !DILocation(line: 217, column: 35, scope: !86)
!107 = !DILocation(line: 219, column: 5, scope: !86)
!108 = !DILocation(line: 220, column: 9, scope: !86)
!109 = !DILocation(line: 220, scope: !86)
!110 = !DILocation(line: 222, column: 33, scope: !86)
!111 = !DILocation(line: 224, column: 5, scope: !86)
!112 = !DILocation(line: 221, column: 26, scope: !86)
!113 = !DILocation(line: 225, column: 9, scope: !86)
!114 = !DILocation(line: 225, scope: !86)
!115 = !DILocation(line: 226, column: 9, scope: !86)
!116 = !DILocation(line: 226, scope: !86)
!117 = !DILocation(line: 227, column: 9, scope: !86)
!118 = !DILocation(line: 231, column: 28, scope: !86)
!119 = !DILocation(line: 228, column: 13, scope: !86)
!120 = !DILocation(line: 228, scope: !86)
!121 = !DILocation(line: 229, column: 47, scope: !86)
!122 = !DILocation(line: 241, column: 28, scope: !86)
!123 = !DILocation(line: 234, column: 37, scope: !86)
!124 = !DILocation(line: 235, column: 9, scope: !86)
!125 = !DILocation(line: 235, scope: !86)
!126 = !DILocation(line: 236, column: 9, scope: !86)
!127 = !DILocation(line: 237, column: 13, scope: !86)
!128 = !DILocation(line: 237, scope: !86)
!129 = !DILocation(line: 239, column: 31, scope: !86)
!130 = !DILocation(line: 238, column: 41, scope: !86)
!131 = !DILocation(line: 247, column: 17, scope: !86)
!132 = !DILocation(line: 244, column: 37, scope: !86)
!133 = !DILocation(line: 245, column: 9, scope: !86)
!134 = !DILocation(line: 253, column: 32, scope: !86)
!135 = !DILocation(line: 255, column: 5, scope: !86)
!136 = !DILocation(line: 252, column: 32, scope: !86)
!137 = distinct !DISubprogram(name: "cortex_m_total_entries", linkageName: "cortex_m_total_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 294, column: 5, scope: !139)
!139 = distinct !DISubprogram(name: "next_power_of_two", linkageName: "next_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141}
!141 = !DILocalVariable(name: "p", scope: !139, file: !1, line: 289, type: !53)
!142 = !DILocation(line: 298, column: 5, scope: !137)
!143 = distinct !DISubprogram(name: "validate_isr", linkageName: "validate_isr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = !DILocation(line: 259, column: 25, scope: !143)
!145 = !DILocation(line: 260, column: 31, scope: !143)
!146 = !DILocation(line: 261, column: 31, scope: !143)
!147 = !DILocation(line: 263, column: 9, scope: !143)
!148 = !DILocation(line: 265, column: 5, scope: !143)
!149 = distinct !DISubprogram(name: "check_isr_effect_violations", linkageName: "check_isr_effect_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151, !152, !153, !154}
!151 = !DILocalVariable(name: "c", scope: !149, file: !1, line: 272, type: !53)
!152 = !DILocalVariable(name: "prohibited", scope: !149, file: !1, line: 273, type: !53)
!153 = !DILocalVariable(name: "eff", scope: !149, file: !1, line: 276, type: !53)
!154 = !DILocalVariable(name: "cn", scope: !149, file: !1, line: 278, type: !53)
!155 = !DILocation(line: 271, column: 5, scope: !149)
!156 = !DILocation(line: 272, column: 9, scope: !149)
!157 = !DILocation(line: 272, scope: !149)
!158 = !DILocation(line: 273, column: 9, scope: !149)
!159 = !DILocation(line: 273, scope: !149)
!160 = !DILocation(line: 279, column: 21, scope: !149)
!161 = !DILocation(line: 284, column: 5, scope: !149)
!162 = !DILocation(line: 275, column: 13, scope: !149)
!163 = !DILocation(line: 276, column: 17, scope: !149)
!164 = !DILocation(line: 276, scope: !149)
!165 = !DILocation(line: 278, column: 21, scope: !149)
!166 = !DILocation(line: 278, scope: !149)
!167 = !DILocation(line: 289, column: 5, scope: !139)
!168 = !DILocation(line: 289, scope: !139)
!169 = !DILocation(line: 290, column: 5, scope: !139)
!170 = !DILocation(line: 292, column: 11, scope: !139)
!171 = !DILocation(line: 291, column: 21, scope: !139)
!172 = distinct !DISubprogram(name: "vector_table_section", linkageName: "vector_table_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!173 = !DILocation(line: 308, column: 40, scope: !172)
!174 = !DILocation(line: 310, column: 5, scope: !172)
!175 = !DILocation(line: 303, column: 41, scope: !172)
!176 = !DILocation(line: 304, column: 39, scope: !172)
!177 = !DILocation(line: 305, column: 41, scope: !172)
!178 = !DILocation(line: 306, column: 37, scope: !172)
!179 = !DILocation(line: 307, column: 39, scope: !172)
!180 = distinct !DISubprogram(name: "vector_entry_size", linkageName: "vector_entry_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!181 = !DILocation(line: 320, column: 40, scope: !180)
!182 = !DILocation(line: 322, column: 5, scope: !180)
!183 = !DILocation(line: 315, column: 41, scope: !180)
!184 = !DILocation(line: 316, column: 39, scope: !180)
!185 = !DILocation(line: 317, column: 41, scope: !180)
!186 = !DILocation(line: 318, column: 37, scope: !180)
!187 = !DILocation(line: 319, column: 39, scope: !180)
!188 = distinct !DISubprogram(name: "vector_table_alignment", linkageName: "vector_table_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!189 = !DILocation(line: 333, column: 40, scope: !188)
!190 = !DILocation(line: 335, column: 5, scope: !188)
!191 = !DILocation(line: 328, column: 41, scope: !188)
!192 = !DILocation(line: 329, column: 39, scope: !188)
!193 = !DILocation(line: 330, column: 41, scope: !188)
!194 = !DILocation(line: 331, column: 37, scope: !188)
!195 = !DILocation(line: 332, column: 39, scope: !188)
!196 = distinct !DISubprogram(name: "default_handler_name", linkageName: "default_handler_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 339, column: 5, scope: !196)
!198 = distinct !DISubprogram(name: "vector_table_total_size", linkageName: "vector_table_total_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200}
!200 = !DILocalVariable(name: "kid", scope: !198, file: !1, line: 344, type: !53)
!201 = !DILocation(line: 344, column: 5, scope: !198)
!202 = !DILocation(line: 344, scope: !198)
!203 = !DILocation(line: 345, column: 19, scope: !198)
!204 = !DILocation(line: 346, column: 5, scope: !198)
!205 = distinct !DISubprogram(name: "aarch64_exception_class", linkageName: "aarch64_exception_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!206 = !DILocation(line: 351, column: 21, scope: !205)
!207 = !DILocation(line: 352, column: 21, scope: !205)
!208 = !DILocation(line: 353, column: 21, scope: !205)
!209 = !DILocation(line: 354, column: 21, scope: !205)
!210 = !DILocation(line: 355, column: 5, scope: !205)
!211 = distinct !DISubprogram(name: "aarch64_exception_type", linkageName: "aarch64_exception_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = !DILocation(line: 359, column: 25, scope: !211)
!213 = !DILocation(line: 360, column: 25, scope: !211)
!214 = !DILocation(line: 361, column: 25, scope: !211)
!215 = !DILocation(line: 362, column: 25, scope: !211)
!216 = !DILocation(line: 363, column: 5, scope: !211)
!217 = distinct !DISubprogram(name: "aarch64_vector_index", linkageName: "aarch64_vector_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = !DILocation(line: 368, column: 5, scope: !217)

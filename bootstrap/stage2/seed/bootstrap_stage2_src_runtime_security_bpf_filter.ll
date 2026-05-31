; ModuleID = 'bootstrap/stage2/src/runtime/security/bpf_filter.vl'
source_filename = "bootstrap/stage2/src/runtime/security/bpf_filter.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@BPF_LD_W_ABS = constant i64 32
@BPF_JMP_JEQ_K = constant i64 21
@BPF_RET_K = constant i64 6
@SECCOMP_RET_KILL_PROCESS = constant i64 2147483648
@SECCOMP_RET_TRAP = constant i64 196608
@SECCOMP_RET_ERRNO = constant i64 327680
@SECCOMP_RET_LOG = constant i64 2147221504
@SECCOMP_RET_ALLOW = constant i64 2147418112
@SECCOMP_DATA_NR_OFFSET = constant i64 0
@SECCOMP_DATA_ARCH_OFFSET = constant i64 4
@SECCOMP_DATA_INSTRUCTION_POINTER = constant i64 8
@SECCOMP_DATA_ARGS_OFFSET = constant i64 16
@AUDIT_ARCH_X86_64 = constant i64 3221225534
@AUDIT_ARCH_AARCH64 = constant i64 3221225655
@AUDIT_ARCH_RISCV64 = constant i64 3221225715

define i64 @BpfInstruction.__field_get_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %code = load i64, ptr %f.ptr, align 8
  ret i64 %code
}

define i64 @BpfInstruction.__field_set_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfInstruction.__field_get_jt(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %jt = load i64, ptr %f.ptr, align 8
  ret i64 %jt
}

define i64 @BpfInstruction.__field_set_jt(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfInstruction.__field_get_jf(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %jf = load i64, ptr %f.ptr, align 8
  ret i64 %jf
}

define i64 @BpfInstruction.__field_set_jf(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfInstruction.__field_get_k(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %k = load i64, ptr %f.ptr, align 8
  ret i64 %k
}

define i64 @BpfInstruction.__field_set_k(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfFilter.__field_get_insns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %insns = load i64, ptr %f.ptr, align 8
  ret i64 %insns
}

define i64 @BpfFilter.__field_set_insns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfFilter.__field_get_profile_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @BpfFilter.__field_set_profile_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfFilter.__field_get_platform(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @BpfFilter.__field_set_platform(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @bpf_instruction_new(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !2 {
entry:
  %code = alloca i64, align 8
  store i64 %0, ptr %code, align 8
  %jt = alloca i64, align 8
  store i64 %1, ptr %jt, align 8
  %jf = alloca i64, align 8
  store i64 %2, ptr %jf, align 8
  %k = alloca i64, align 8
  store i64 %3, ptr %k, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %code1 = load i64, ptr %code, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %code1, ptr %field, align 8, !dbg !5
  %jt2 = load i64, ptr %jt, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %jt2, ptr %field3, align 8, !dbg !5
  %jf4 = load i64, ptr %jf, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %jf4, ptr %field5, align 8, !dbg !5
  %k6 = load i64, ptr %k, align 8, !dbg !5, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %k6, ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @syscall_action_to_seccomp_ret(i64 %0) !dbg !10 {
entry:
  %action = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %action, align 8, !dbg !5
  %action1 = load i64, ptr %action, align 8, !dbg !5, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %action1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  ret i64 %match.val, !dbg !11

match.arm:                                        ; preds = %entry
  ret i64 2147418112, !dbg !12

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !12
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !12

match.arm2:                                       ; preds = %match.next
  ret i64 2147483648, !dbg !13

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !13
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !13

match.arm5:                                       ; preds = %match.next4
  ret i64 2147221504, !dbg !14

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !14
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !14

match.arm8:                                       ; preds = %match.next7
  ret i64 196608, !dbg !15

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !15
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !15

match.arm11:                                      ; preds = %match.next10
  ret i64 327680, !dbg !11
}

define i64 @platform_audit_arch(i64 %0) !dbg !16 {
entry:
  %platform = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %platform, align 8, !dbg !11
  %platform1 = load i64, ptr %platform, align 8, !dbg !11, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %platform1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 %match.val, !dbg !17

match.arm:                                        ; preds = %entry
  ret i64 3221225534, !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret i64 3221225655, !dbg !19

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !19

match.arm5:                                       ; preds = %match.next4
  ret i64 3221225715, !dbg !20

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !20
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !20

match.arm8:                                       ; preds = %match.next7
  ret i64 0, !dbg !17
}

define i64 @bpf_instruction_pack(i64 %0) !dbg !21 {
entry:
  %inst = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %inst, align 8, !dbg !17
  %inst1 = load i64, ptr %inst, align 8, !dbg !28, !tbaa !6
  %s.ptr = inttoptr i64 %inst1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !28
  %code = load i64, ptr %field, align 8, !dbg !28
  %and = and i64 %code, 65535, !dbg !28
  %code2 = alloca i64, align 8, !dbg !28
  store i64 %and, ptr %code2, align 8, !dbg !28
    #dbg_declare(ptr %code2, !23, !DIExpression(), !29)
  %inst3 = load i64, ptr %inst, align 8, !dbg !30, !tbaa !6
  %s.ptr4 = inttoptr i64 %inst3 to ptr, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !30
  %jt = load i64, ptr %field5, align 8, !dbg !30
  %and6 = and i64 %jt, 255, !dbg !30
  %shl = shl i64 %and6, 16, !dbg !30
  %jt7 = alloca i64, align 8, !dbg !30
  store i64 %shl, ptr %jt7, align 8, !dbg !30
    #dbg_declare(ptr %jt7, !25, !DIExpression(), !31)
  %inst8 = load i64, ptr %inst, align 8, !dbg !32, !tbaa !6
  %s.ptr9 = inttoptr i64 %inst8 to ptr, !dbg !32
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !32
  %jf = load i64, ptr %field10, align 8, !dbg !32
  %and11 = and i64 %jf, 255, !dbg !32
  %shl12 = shl i64 %and11, 24, !dbg !32
  %jf13 = alloca i64, align 8, !dbg !32
  store i64 %shl12, ptr %jf13, align 8, !dbg !32
    #dbg_declare(ptr %jf13, !26, !DIExpression(), !33)
  %inst14 = load i64, ptr %inst, align 8, !dbg !34, !tbaa !6
  %s.ptr15 = inttoptr i64 %inst14 to ptr, !dbg !34
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !34
  %k = load i64, ptr %field16, align 8, !dbg !34
  %and17 = and i64 %k, 4294967295, !dbg !34
  %shl18 = shl i64 %and17, 32, !dbg !34
  %k19 = alloca i64, align 8, !dbg !34
  store i64 %shl18, ptr %k19, align 8, !dbg !34
    #dbg_declare(ptr %k19, !27, !DIExpression(), !35)
  %or = or i64 %and, %shl, !dbg !36
  %or20 = or i64 %or, %shl12, !dbg !36
  %or21 = or i64 %or20, %shl18, !dbg !36
  ret i64 %or21, !dbg !36
}

define i64 @bpf_filter_pack(i64 %0) !dbg !37 {
entry:
  %filter = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %filter, align 8, !dbg !36
  %out = alloca i64, align 8, !dbg !41
  %call = call i64 @List.new(), !dbg !41
  store i64 %call, ptr %out, align 8, !dbg !41, !tbaa !6
    #dbg_declare(ptr %out, !39, !DIExpression(), !42)
  %filter1 = load i64, ptr %filter, align 8, !dbg !43, !tbaa !6
  %s.ptr = inttoptr i64 %filter1 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !43
  %insns = load i64, ptr %field, align 8, !dbg !43
  %call2 = call i64 @List.len(i64 %insns), !dbg !43
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43
  br label %for.cond, !dbg !43

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !43
  %cmp = icmp slt i64 %i3, %call2, !dbg !43
  br i1 %cmp, label %for.body, label %for.end, !dbg !43

for.body:                                         ; preds = %for.cond
  %filter4 = load i64, ptr %filter, align 8, !dbg !44, !tbaa !6
  %s.ptr5 = inttoptr i64 %filter4 to ptr, !dbg !44
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !44
  %insns7 = load i64, ptr %field6, align 8, !dbg !44
  %i8 = load i64, ptr %i, align 8, !dbg !44, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %insns7, i64 %i8), !dbg !44
  %inst = alloca i64, align 8, !dbg !44
  store i64 %tget, ptr %inst, align 8, !dbg !44
    #dbg_declare(ptr %inst, !40, !DIExpression(), !45)
  %out9 = load i64, ptr %out, align 8, !dbg !44, !tbaa !6
  %call10 = call i64 @bpf_instruction_pack(i64 %tget), !dbg !44
  %call11 = call i64 @List.push(i64 %out9, i64 %call10), !dbg !44
  br label %for.inc, !dbg !44

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !44
  %i.next = add i64 %i.cur, 1, !dbg !44
  store i64 %i.next, ptr %i, align 8, !dbg !44
  br label %for.cond, !dbg !44

for.end:                                          ; preds = %for.cond
  %out12 = load i64, ptr %out, align 8, !dbg !46, !tbaa !6
  ret i64 %out12, !dbg !46
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @bpf_encode_profile(i64 %0, i64 %1) !dbg !47 {
entry:
  %profile = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %profile, align 8, !dbg !46
  %platform = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %platform, align 8, !dbg !46
  %insns = alloca i64, align 8, !dbg !59
  %call = call i64 @List.new(), !dbg !59
  store i64 %call, ptr %insns, align 8, !dbg !59, !tbaa !6
    #dbg_declare(ptr %insns, !49, !DIExpression(), !60)
  %platform1 = load i64, ptr %platform, align 8, !dbg !61, !tbaa !6
  %call2 = call i64 @platform_audit_arch(i64 %platform1), !dbg !61
  %arch = alloca i64, align 8, !dbg !61
  store i64 %call2, ptr %arch, align 8, !dbg !61
    #dbg_declare(ptr %arch, !50, !DIExpression(), !62)
  %ne = icmp ne i64 %call2, 0, !dbg !61
  %ne.i64 = zext i1 %ne to i64, !dbg !61
  %cond = trunc i64 %ne.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  %insns3 = load i64, ptr %insns, align 8, !dbg !61, !tbaa !6
  %call4 = call i64 @bpf_instruction_new(i64 32, i64 0, i64 0, i64 4), !dbg !61
  %call5 = call i64 @List.push(i64 %insns3, i64 %call4), !dbg !61
  %insns6 = load i64, ptr %insns, align 8, !dbg !61, !tbaa !6
  %call7 = call i64 @bpf_instruction_new(i64 21, i64 1, i64 0, i64 %call2), !dbg !61
  %call8 = call i64 @List.push(i64 %insns6, i64 %call7), !dbg !61
  %insns9 = load i64, ptr %insns, align 8, !dbg !61, !tbaa !6
  %call10 = call i64 @bpf_instruction_new(i64 6, i64 0, i64 0, i64 2147483648), !dbg !61
  %call11 = call i64 @List.push(i64 %insns9, i64 %call10), !dbg !61
  br label %merge, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call11, %then ], [ 0, %else ], !dbg !61
  %profile12 = load i64, ptr %profile, align 8, !dbg !63, !tbaa !6
  %call13 = call i64 @sandbox_profile_rule_count(i64 %profile12), !dbg !63
  %rule_count = alloca i64, align 8, !dbg !63
  store i64 %call13, ptr %rule_count, align 8, !dbg !63
    #dbg_declare(ptr %rule_count, !51, !DIExpression(), !64)
  %gt = icmp sgt i64 %call13, 0, !dbg !63
  %gt.i64 = zext i1 %gt to i64, !dbg !63
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !63
  br i1 %cond14, label %then15, label %else16, !dbg !63

then15:                                           ; preds = %merge
  %insns18 = load i64, ptr %insns, align 8, !dbg !63, !tbaa !6
  %call19 = call i64 @bpf_instruction_new(i64 32, i64 0, i64 0, i64 0), !dbg !63
  %call20 = call i64 @List.push(i64 %insns18, i64 %call19), !dbg !63
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
  br label %for.cond, !dbg !65

else16:                                           ; preds = %merge
  br label %merge17, !dbg !66

merge17:                                          ; preds = %else16, %for.end
  %ifval48 = phi i64 [ 0, %for.end ], [ 0, %else16 ], !dbg !66
  %profile49 = load i64, ptr %profile, align 8, !dbg !67, !tbaa !6
  %s.ptr = inttoptr i64 %profile49 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !67
  %default_action = load i64, ptr %field, align 8, !dbg !67
  %call50 = call i64 @syscall_action_to_seccomp_ret(i64 %default_action), !dbg !67
  %default_ret = alloca i64, align 8, !dbg !67
  store i64 %call50, ptr %default_ret, align 8, !dbg !67
    #dbg_declare(ptr %default_ret, !58, !DIExpression(), !68)
  %insns51 = load i64, ptr %insns, align 8, !dbg !67, !tbaa !6
  %call52 = call i64 @bpf_instruction_new(i64 6, i64 0, i64 0, i64 %call50), !dbg !67
  %call53 = call i64 @List.push(i64 %insns51, i64 %call52), !dbg !67
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %insns54 = load i64, ptr %insns, align 8, !dbg !69, !tbaa !6
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !69
  store i64 %insns54, ptr %field55, align 8, !dbg !69
  %profile56 = load i64, ptr %profile, align 8, !dbg !69, !tbaa !6
  %s.ptr57 = inttoptr i64 %profile56 to ptr, !dbg !69
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !69
  %name = load i64, ptr %field58, align 8, !dbg !69
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !69
  store i64 %name, ptr %field59, align 8, !dbg !69
  %platform60 = load i64, ptr %platform, align 8, !dbg !69, !tbaa !6
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !69
  store i64 %platform60, ptr %field61, align 8, !dbg !69
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !69
  ret i64 %struct.i64, !dbg !69

for.cond:                                         ; preds = %for.inc, %then15
  %i21 = load i64, ptr %i, align 8, !dbg !65
  %cmp = icmp slt i64 %i21, %call13, !dbg !65
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %profile22 = load i64, ptr %profile, align 8, !dbg !70, !tbaa !6
  %i23 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %call24 = call i64 @sandbox_profile_rule_syscall_num(i64 %profile22, i64 %i23), !dbg !70
  %sn = alloca i64, align 8, !dbg !70
  store i64 %call24, ptr %sn, align 8, !dbg !70
    #dbg_declare(ptr %sn, !52, !DIExpression(), !71)
  %profile25 = load i64, ptr %profile, align 8, !dbg !72, !tbaa !6
  %i26 = load i64, ptr %i, align 8, !dbg !72, !tbaa !6
  %call27 = call i64 @sandbox_profile_rule_has_arg_filter(i64 %profile25, i64 %i26), !dbg !72
  %has_af = alloca i64, align 8, !dbg !72
  store i64 %call27, ptr %has_af, align 8, !dbg !72
    #dbg_declare(ptr %has_af, !53, !DIExpression(), !73)
  %profile28 = load i64, ptr %profile, align 8, !dbg !74, !tbaa !6
  %i29 = load i64, ptr %i, align 8, !dbg !74, !tbaa !6
  %call30 = call i64 @sandbox_profile_rule_action(i64 %profile28, i64 %i29), !dbg !74
  %action = alloca i64, align 8, !dbg !74
  store i64 %call30, ptr %action, align 8, !dbg !74
    #dbg_declare(ptr %action, !54, !DIExpression(), !75)
  %profile31 = load i64, ptr %profile, align 8, !dbg !76, !tbaa !6
  %i32 = load i64, ptr %i, align 8, !dbg !76, !tbaa !6
  %call33 = call i64 @sandbox_profile_rule_errno_value(i64 %profile31, i64 %i32), !dbg !76
  %errno = alloca i64, align 8, !dbg !76
  store i64 %call33, ptr %errno, align 8, !dbg !76
    #dbg_declare(ptr %errno, !55, !DIExpression(), !77)
  %insns34 = load i64, ptr %insns, align 8, !dbg !76, !tbaa !6
  %call35 = call i64 @bpf_instruction_new(i64 21, i64 0, i64 1, i64 %call24), !dbg !76
  %call36 = call i64 @List.push(i64 %insns34, i64 %call35), !dbg !76
  %ret_k = alloca i64, align 8, !dbg !78
  store i64 0, ptr %ret_k, align 8, !dbg !78, !tbaa !6
    #dbg_declare(ptr %ret_k, !56, !DIExpression(), !79)
  %cond37 = trunc i64 %call27 to i1, !dbg !78
  br i1 %cond37, label %then38, label %else39, !dbg !78

for.inc:                                          ; preds = %merge40
  %i.cur = load i64, ptr %i, align 8, !dbg !66
  %i.next = add i64 %i.cur, 1, !dbg !66
  store i64 %i.next, ptr %i, align 8, !dbg !66
  br label %for.cond, !dbg !66

for.end:                                          ; preds = %for.cond
  br label %merge17, !dbg !66

then38:                                           ; preds = %for.body
  store i64 2147221504, ptr %ret_k, align 8, !dbg !80, !tbaa !6
  br label %merge40, !dbg !80

else39:                                           ; preds = %for.body
  %call41 = call i64 @syscall_action_to_seccomp_ret(i64 %call30), !dbg !81
  %base = alloca i64, align 8, !dbg !81
  store i64 %call41, ptr %base, align 8, !dbg !81
    #dbg_declare(ptr %base, !57, !DIExpression(), !82)
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %tag = and i64 %call30, 255, !dbg !81
  %match.cmp = icmp eq i64 %tag, 4, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

merge40:                                          ; preds = %match.end, %then38
  %ifval43 = phi i64 [ 2147221504, %then38 ], [ %match.val, %match.end ], !dbg !66
  %insns44 = load i64, ptr %insns, align 8, !dbg !66, !tbaa !6
  %ret_k45 = load i64, ptr %ret_k, align 8, !dbg !66, !tbaa !6
  %call46 = call i64 @bpf_instruction_new(i64 6, i64 0, i64 0, i64 %ret_k45), !dbg !66
  %call47 = call i64 @List.push(i64 %insns44, i64 %call46), !dbg !66
  br label %for.inc, !dbg !66

match.end:                                        ; preds = %match.arm42, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !66
  br label %merge40, !dbg !66

match.arm:                                        ; preds = %else39
  %and = and i64 %call33, 65535, !dbg !83
  %or = or i64 %call41, %and, !dbg !83
  store i64 %or, ptr %ret_k, align 8, !dbg !83, !tbaa !6
  store i64 %or, ptr %match.res, align 8, !dbg !83
  br label %match.end, !dbg !83

match.next:                                       ; preds = %else39
  br label %match.arm42, !dbg !83

match.arm42:                                      ; preds = %match.next
  store i64 %call41, ptr %ret_k, align 8, !dbg !66, !tbaa !6
  store i64 %call41, ptr %match.res, align 8, !dbg !66
  br label %match.end, !dbg !66
}

declare i64 @sandbox_profile_rule_count(i64)

declare i64 @sandbox_profile_rule_syscall_num(i64, i64)

declare i64 @sandbox_profile_rule_has_arg_filter(i64, i64)

declare i64 @sandbox_profile_rule_action(i64, i64)

declare i64 @sandbox_profile_rule_errno_value(i64, i64)

define i64 @bpf_filter_insn_count(i64 %0) !dbg !84 {
entry:
  %filter = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %filter, align 8, !dbg !69
  %filter1 = load i64, ptr %filter, align 8, !dbg !85, !tbaa !6
  %s.ptr = inttoptr i64 %filter1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !85
  %insns = load i64, ptr %field, align 8, !dbg !85
  %call = call i64 @List.len(i64 %insns), !dbg !85
  ret i64 %call, !dbg !85
}

define i64 @bpf_filter_profile_name(i64 %0) !dbg !86 {
entry:
  %filter = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %filter, align 8, !dbg !85
  %filter1 = load i64, ptr %filter, align 8, !dbg !87, !tbaa !6
  %s.ptr = inttoptr i64 %filter1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !87
  %profile_name = load i64, ptr %field, align 8, !dbg !87
  ret i64 %profile_name, !dbg !87
}

define i64 @bpf_filter_platform(i64 %0) !dbg !88 {
entry:
  %filter = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %filter, align 8, !dbg !87
  %filter1 = load i64, ptr %filter, align 8, !dbg !89, !tbaa !6
  %s.ptr = inttoptr i64 %filter1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !89
  %platform = load i64, ptr %field, align 8, !dbg !89
  ret i64 %platform, !dbg !89
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/bpf_filter.vl", directory: ".")
!2 = distinct !DISubprogram(name: "bpf_instruction_new", linkageName: "bpf_instruction_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 71, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "syscall_action_to_seccomp_ret", linkageName: "syscall_action_to_seccomp_ret", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 80, column: 34, scope: !10)
!12 = !DILocation(line: 76, column: 34, scope: !10)
!13 = !DILocation(line: 77, column: 34, scope: !10)
!14 = !DILocation(line: 78, column: 34, scope: !10)
!15 = !DILocation(line: 79, column: 34, scope: !10)
!16 = distinct !DISubprogram(name: "platform_audit_arch", linkageName: "platform_audit_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 89, column: 45, scope: !16)
!18 = !DILocation(line: 86, column: 45, scope: !16)
!19 = !DILocation(line: 87, column: 45, scope: !16)
!20 = !DILocation(line: 88, column: 45, scope: !16)
!21 = distinct !DISubprogram(name: "bpf_instruction_pack", linkageName: "bpf_instruction_pack", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !25, !26, !27}
!23 = !DILocalVariable(name: "code", scope: !21, file: !1, line: 100, type: !24)
!24 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!25 = !DILocalVariable(name: "jt", scope: !21, file: !1, line: 101, type: !24)
!26 = !DILocalVariable(name: "jf", scope: !21, file: !1, line: 102, type: !24)
!27 = !DILocalVariable(name: "k", scope: !21, file: !1, line: 103, type: !24)
!28 = !DILocation(line: 100, column: 5, scope: !21)
!29 = !DILocation(line: 100, scope: !21)
!30 = !DILocation(line: 101, column: 5, scope: !21)
!31 = !DILocation(line: 101, scope: !21)
!32 = !DILocation(line: 102, column: 5, scope: !21)
!33 = !DILocation(line: 102, scope: !21)
!34 = !DILocation(line: 103, column: 5, scope: !21)
!35 = !DILocation(line: 103, scope: !21)
!36 = !DILocation(line: 104, column: 5, scope: !21)
!37 = distinct !DISubprogram(name: "bpf_filter_pack", linkageName: "bpf_filter_pack", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40}
!39 = !DILocalVariable(name: "out", scope: !37, file: !1, line: 108, type: !24)
!40 = !DILocalVariable(name: "inst", scope: !37, file: !1, line: 110, type: !24)
!41 = !DILocation(line: 108, column: 5, scope: !37)
!42 = !DILocation(line: 108, scope: !37)
!43 = !DILocation(line: 109, column: 5, scope: !37)
!44 = !DILocation(line: 110, column: 9, scope: !37)
!45 = !DILocation(line: 110, scope: !37)
!46 = !DILocation(line: 113, column: 5, scope: !37)
!47 = distinct !DISubprogram(name: "bpf_encode_profile", linkageName: "bpf_encode_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51, !52, !53, !54, !55, !56, !57, !58}
!49 = !DILocalVariable(name: "insns", scope: !47, file: !1, line: 135, type: !24)
!50 = !DILocalVariable(name: "arch", scope: !47, file: !1, line: 136, type: !24)
!51 = !DILocalVariable(name: "rule_count", scope: !47, file: !1, line: 142, type: !24)
!52 = !DILocalVariable(name: "sn", scope: !47, file: !1, line: 146, type: !24)
!53 = !DILocalVariable(name: "has_af", scope: !47, file: !1, line: 147, type: !24)
!54 = !DILocalVariable(name: "action", scope: !47, file: !1, line: 148, type: !24)
!55 = !DILocalVariable(name: "errno", scope: !47, file: !1, line: 149, type: !24)
!56 = !DILocalVariable(name: "ret_k", scope: !47, file: !1, line: 153, type: !24)
!57 = !DILocalVariable(name: "base", scope: !47, file: !1, line: 157, type: !24)
!58 = !DILocalVariable(name: "default_ret", scope: !47, file: !1, line: 166, type: !24)
!59 = !DILocation(line: 135, column: 5, scope: !47)
!60 = !DILocation(line: 135, scope: !47)
!61 = !DILocation(line: 136, column: 5, scope: !47)
!62 = !DILocation(line: 136, scope: !47)
!63 = !DILocation(line: 142, column: 5, scope: !47)
!64 = !DILocation(line: 142, scope: !47)
!65 = !DILocation(line: 145, column: 9, scope: !47)
!66 = !DILocation(line: 160, column: 34, scope: !47)
!67 = !DILocation(line: 166, column: 5, scope: !47)
!68 = !DILocation(line: 166, scope: !47)
!69 = !DILocation(line: 168, column: 5, scope: !47)
!70 = !DILocation(line: 146, column: 13, scope: !47)
!71 = !DILocation(line: 146, scope: !47)
!72 = !DILocation(line: 147, column: 13, scope: !47)
!73 = !DILocation(line: 147, scope: !47)
!74 = !DILocation(line: 148, column: 13, scope: !47)
!75 = !DILocation(line: 148, scope: !47)
!76 = !DILocation(line: 149, column: 13, scope: !47)
!77 = !DILocation(line: 149, scope: !47)
!78 = !DILocation(line: 153, column: 13, scope: !47)
!79 = !DILocation(line: 153, scope: !47)
!80 = !DILocation(line: 155, column: 23, scope: !47)
!81 = !DILocation(line: 157, column: 17, scope: !47)
!82 = !DILocation(line: 157, scope: !47)
!83 = !DILocation(line: 159, column: 52, scope: !47)
!84 = distinct !DISubprogram(name: "bpf_filter_insn_count", linkageName: "bpf_filter_insn_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 180, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "bpf_filter_profile_name", linkageName: "bpf_filter_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 184, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "bpf_filter_platform", linkageName: "bpf_filter_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 188, column: 5, scope: !88)

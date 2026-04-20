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

define i64 @BpfInstruction.__field_get_code(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %code = load i64, ptr %f.ptr, align 8
  ret i64 %code
}

define i64 @BpfInstruction.__field_set_code(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfInstruction.__field_get_jt(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %jt = load i64, ptr %f.ptr, align 8
  ret i64 %jt
}

define i64 @BpfInstruction.__field_set_jt(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfInstruction.__field_get_jf(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %jf = load i64, ptr %f.ptr, align 8
  ret i64 %jf
}

define i64 @BpfInstruction.__field_set_jf(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfInstruction.__field_get_k(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %k = load i64, ptr %f.ptr, align 8
  ret i64 %k
}

define i64 @BpfInstruction.__field_set_k(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfFilter.__field_get_insns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %insns = load i64, ptr %f.ptr, align 8
  ret i64 %insns
}

define i64 @BpfFilter.__field_set_insns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfFilter.__field_get_profile_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @BpfFilter.__field_set_profile_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BpfFilter.__field_get_platform(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %platform = load i64, ptr %f.ptr, align 8
  ret i64 %platform
}

define i64 @BpfFilter.__field_set_platform(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @bpf_instruction_new(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !2 {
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
  %code1 = load i64, ptr %code, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %code1, ptr %field, align 8, !dbg !5
  %jt2 = load i64, ptr %jt, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %jt2, ptr %field3, align 8, !dbg !5
  %jf4 = load i64, ptr %jf, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %jf4, ptr %field5, align 8, !dbg !5
  %k6 = load i64, ptr %k, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %k6, ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @syscall_action_to_seccomp_ret(i64 %0) !dbg !6 {
entry:
  %action = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %action, align 8, !dbg !5
  %action1 = load i64, ptr %action, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %action1, 255, !dbg !5
  %tag.val = call i64 @SyscallAction.Allow(), !dbg !5
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !7
  ret i64 %match.val, !dbg !7

match.arm:                                        ; preds = %entry
  ret i64 2147418112, !dbg !8

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @SyscallAction.Deny(), !dbg !8
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !8
  br i1 %match.cmp4, label %match.arm2, label %match.next5, !dbg !8

match.arm2:                                       ; preds = %match.next
  ret i64 2147483648, !dbg !9

match.next5:                                      ; preds = %match.next
  %tag.val7 = call i64 @SyscallAction.Log(), !dbg !9
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !9
  br i1 %match.cmp8, label %match.arm6, label %match.next9, !dbg !9

match.arm6:                                       ; preds = %match.next5
  ret i64 2147221504, !dbg !10

match.next9:                                      ; preds = %match.next5
  %tag.val11 = call i64 @SyscallAction.Trap(), !dbg !10
  %match.cmp12 = icmp eq i64 %tag, %tag.val11, !dbg !10
  br i1 %match.cmp12, label %match.arm10, label %match.next13, !dbg !10

match.arm10:                                      ; preds = %match.next9
  ret i64 196608, !dbg !11

match.next13:                                     ; preds = %match.next9
  %tag.val15 = call i64 @SyscallAction.Errno(), !dbg !11
  %match.cmp16 = icmp eq i64 %tag, %tag.val15, !dbg !11
  br i1 %match.cmp16, label %match.arm14, label %match.end, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret i64 327680, !dbg !7
}

declare i64 @SyscallAction.Allow()

declare i64 @SyscallAction.Deny()

declare i64 @SyscallAction.Log()

declare i64 @SyscallAction.Trap()

declare i64 @SyscallAction.Errno()

define i64 @platform_audit_arch(i64 %0) !dbg !12 {
entry:
  %platform = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %platform, align 8, !dbg !7
  %platform1 = load i64, ptr %platform, align 8, !dbg !7
  %match.res = alloca i64, align 8, !dbg !7
  store i64 0, ptr %match.res, align 8, !dbg !7
  %tag = and i64 %platform1, 255, !dbg !7
  %tag.val = call i64 @PlatformSyscalls.Linux_x86_64(), !dbg !7
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !7
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !7

match.end:                                        ; preds = %match.next9
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val, !dbg !13

match.arm:                                        ; preds = %entry
  ret i64 3221225534, !dbg !14

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @PlatformSyscalls.Linux_aarch64(), !dbg !14
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !14
  br i1 %match.cmp4, label %match.arm2, label %match.next5, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i64 3221225655, !dbg !15

match.next5:                                      ; preds = %match.next
  %tag.val7 = call i64 @PlatformSyscalls.Linux_riscv64(), !dbg !15
  %match.cmp8 = icmp eq i64 %tag, %tag.val7, !dbg !15
  br i1 %match.cmp8, label %match.arm6, label %match.next9, !dbg !15

match.arm6:                                       ; preds = %match.next5
  ret i64 3221225715, !dbg !16

match.next9:                                      ; preds = %match.next5
  %tag.val11 = call i64 @PlatformSyscalls.Generic(), !dbg !16
  %match.cmp12 = icmp eq i64 %tag, %tag.val11, !dbg !16
  br i1 %match.cmp12, label %match.arm10, label %match.end, !dbg !16

match.arm10:                                      ; preds = %match.next9
  ret i64 0, !dbg !13
}

declare i64 @PlatformSyscalls.Linux_x86_64()

declare i64 @PlatformSyscalls.Linux_aarch64()

declare i64 @PlatformSyscalls.Linux_riscv64()

declare i64 @PlatformSyscalls.Generic()

define i64 @bpf_instruction_pack(ptr %0) !dbg !17 {
entry:
  %inst = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %inst, align 8, !dbg !13
  %inst1 = load ptr, ptr %inst, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %inst1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %code = load i64, ptr %field, align 8, !dbg !24
  %and = and i64 %code, 65535, !dbg !24
  %code2 = alloca i64, align 8, !dbg !24
  store i64 %and, ptr %code2, align 8, !dbg !24
    #dbg_declare(ptr %code2, !19, !DIExpression(), !25)
  %inst3 = load ptr, ptr %inst, align 8, !dbg !26
  %v.i644 = ptrtoint ptr %inst3 to i64, !dbg !26
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !26
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !26
  %jt = load i64, ptr %field6, align 8, !dbg !26
  %and7 = and i64 %jt, 255, !dbg !26
  %shl = shl i64 %and7, 16, !dbg !26
  %jt8 = alloca i64, align 8, !dbg !26
  store i64 %shl, ptr %jt8, align 8, !dbg !26
    #dbg_declare(ptr %jt8, !21, !DIExpression(), !27)
  %inst9 = load ptr, ptr %inst, align 8, !dbg !28
  %v.i6410 = ptrtoint ptr %inst9 to i64, !dbg !28
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !28
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !28
  %jf = load i64, ptr %field12, align 8, !dbg !28
  %and13 = and i64 %jf, 255, !dbg !28
  %shl14 = shl i64 %and13, 24, !dbg !28
  %jf15 = alloca i64, align 8, !dbg !28
  store i64 %shl14, ptr %jf15, align 8, !dbg !28
    #dbg_declare(ptr %jf15, !22, !DIExpression(), !29)
  %inst16 = load ptr, ptr %inst, align 8, !dbg !30
  %v.i6417 = ptrtoint ptr %inst16 to i64, !dbg !30
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !30
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !30
  %k = load i64, ptr %field19, align 8, !dbg !30
  %and20 = and i64 %k, 4294967295, !dbg !30
  %shl21 = shl i64 %and20, 32, !dbg !30
  %k22 = alloca i64, align 8, !dbg !30
  store i64 %shl21, ptr %k22, align 8, !dbg !30
    #dbg_declare(ptr %k22, !23, !DIExpression(), !31)
  %or = or i64 %and, %shl, !dbg !32
  %or23 = or i64 %or, %shl14, !dbg !32
  %or24 = or i64 %or23, %shl21, !dbg !32
  ret i64 %or24, !dbg !32
}

define ptr @bpf_filter_pack(ptr %0) !dbg !33 {
entry:
  %filter = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %filter, align 8, !dbg !32
  %out = alloca i64, align 8, !dbg !37
  %call = call i64 @List.new(), !dbg !37
  store i64 %call, ptr %out, align 8, !dbg !37
    #dbg_declare(ptr %out, !35, !DIExpression(), !38)
  %filter1 = load ptr, ptr %filter, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %filter1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %insns = load i64, ptr %field, align 8, !dbg !39
  %call2 = call i64 @List.len(i64 %insns), !dbg !39
  %i = alloca i64, align 8, !dbg !39
  store i64 0, ptr %i, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !39
  %cmp = icmp slt i64 %i3, %call2, !dbg !39
  br i1 %cmp, label %for.body, label %for.end, !dbg !39

for.body:                                         ; preds = %for.cond
  %filter4 = load ptr, ptr %filter, align 8, !dbg !40
  %v.i645 = ptrtoint ptr %filter4 to i64, !dbg !40
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !40
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !40
  %insns8 = load i64, ptr %field7, align 8, !dbg !40
  %i9 = load i64, ptr %i, align 8, !dbg !40
  %idx = call i64 @List.__index(i64 %insns8, i64 %i9), !dbg !40
  %inst = alloca i64, align 8, !dbg !40
  store i64 %idx, ptr %inst, align 8, !dbg !40
    #dbg_declare(ptr %inst, !36, !DIExpression(), !41)
  %out10 = load i64, ptr %out, align 8, !dbg !40
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !40
  %call11 = call i64 @bpf_instruction_pack(ptr %a.ptr), !dbg !40
  %call12 = call i64 @List.push(i64 %out10, i64 %call11), !dbg !40
  br label %for.inc, !dbg !40

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !40
  %i.next = add i64 %i.cur, 1, !dbg !40
  store i64 %i.next, ptr %i, align 8, !dbg !40
  br label %for.cond, !dbg !40

for.end:                                          ; preds = %for.cond
  %out13 = load i64, ptr %out, align 8, !dbg !42
  %ret.ptr = inttoptr i64 %out13 to ptr, !dbg !42
  ret ptr %ret.ptr, !dbg !42
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define ptr @bpf_encode_profile(ptr %0, i64 %1) !dbg !43 {
entry:
  %profile = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %profile, align 8, !dbg !42
  %platform = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %platform, align 8, !dbg !42
  %insns = alloca i64, align 8, !dbg !55
  %call = call i64 @List.new(), !dbg !55
  store i64 %call, ptr %insns, align 8, !dbg !55
    #dbg_declare(ptr %insns, !45, !DIExpression(), !56)
  %platform1 = load i64, ptr %platform, align 8, !dbg !57
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !57
  %call2 = call i64 @platform_audit_arch(ptr %a.ptr), !dbg !57
  %arch = alloca i64, align 8, !dbg !57
  store i64 %call2, ptr %arch, align 8, !dbg !57
    #dbg_declare(ptr %arch, !46, !DIExpression(), !58)
  %ne = icmp ne i64 %call2, 0, !dbg !57
  %ne.i64 = zext i1 %ne to i64, !dbg !57
  %cond = trunc i64 %ne.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  %insns3 = load i64, ptr %insns, align 8, !dbg !57
  %call4 = call ptr @bpf_instruction_new(i64 32, i64 0, i64 0, i64 4), !dbg !57
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !57
  %call5 = call i64 @List.push(i64 %insns3, i64 %r.nat), !dbg !57
  %insns6 = load i64, ptr %insns, align 8, !dbg !57
  %call7 = call ptr @bpf_instruction_new(i64 21, i64 1, i64 0, i64 %call2), !dbg !57
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !57
  %call9 = call i64 @List.push(i64 %insns6, i64 %r.nat8), !dbg !57
  %insns10 = load i64, ptr %insns, align 8, !dbg !57
  %call11 = call ptr @bpf_instruction_new(i64 6, i64 0, i64 0, i64 2147483648), !dbg !57
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !57
  %call13 = call i64 @List.push(i64 %insns10, i64 %r.nat12), !dbg !57
  br label %merge, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ], !dbg !57
  %profile14 = load i64, ptr %profile, align 8, !dbg !59
  %call15 = call i64 @sandbox_profile_rule_count(i64 %profile14), !dbg !59
  %rule_count = alloca i64, align 8, !dbg !59
  store i64 %call15, ptr %rule_count, align 8, !dbg !59
    #dbg_declare(ptr %rule_count, !47, !DIExpression(), !60)
  %gt = icmp sgt i64 %call15, 0, !dbg !59
  %gt.i64 = zext i1 %gt to i64, !dbg !59
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !59
  br i1 %cond16, label %then17, label %else18, !dbg !59

then17:                                           ; preds = %merge
  %insns20 = load i64, ptr %insns, align 8, !dbg !59
  %call21 = call ptr @bpf_instruction_new(i64 32, i64 0, i64 0, i64 0), !dbg !59
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !59
  %call23 = call i64 @List.push(i64 %insns20, i64 %r.nat22), !dbg !59
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
  br label %for.cond, !dbg !61

else18:                                           ; preds = %merge
  br label %merge19, !dbg !62

merge19:                                          ; preds = %else18, %for.end
  %ifval54 = phi i64 [ 0, %for.end ], [ 0, %else18 ], !dbg !62
  %profile55 = load i64, ptr %profile, align 8, !dbg !63
  %xm.ptr = inttoptr i64 %profile55 to ptr, !dbg !63
  %fget = call i64 @SandboxProfile.__field_get_default_action(ptr %xm.ptr), !dbg !63
  %a.ptr56 = inttoptr i64 %fget to ptr, !dbg !63
  %call57 = call i64 @syscall_action_to_seccomp_ret(ptr %a.ptr56), !dbg !63
  %default_ret = alloca i64, align 8, !dbg !63
  store i64 %call57, ptr %default_ret, align 8, !dbg !63
    #dbg_declare(ptr %default_ret, !54, !DIExpression(), !64)
  %insns58 = load i64, ptr %insns, align 8, !dbg !63
  %call59 = call ptr @bpf_instruction_new(i64 6, i64 0, i64 0, i64 %call57), !dbg !63
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !63
  %call61 = call i64 @List.push(i64 %insns58, i64 %r.nat60), !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %insns62 = load i64, ptr %insns, align 8, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %insns62, ptr %field, align 8, !dbg !65
  %profile63 = load i64, ptr %profile, align 8, !dbg !65
  %xm.ptr64 = inttoptr i64 %profile63 to ptr, !dbg !65
  %fget65 = call i64 @SandboxProfile.__field_get_name(ptr %xm.ptr64), !dbg !65
  %field66 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !65
  store i64 %fget65, ptr %field66, align 8, !dbg !65
  %platform67 = load i64, ptr %platform, align 8, !dbg !65
  %field68 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !65
  store i64 %platform67, ptr %field68, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !65
  ret ptr %ret.ptr, !dbg !65

for.cond:                                         ; preds = %for.inc, %then17
  %i24 = load i64, ptr %i, align 8, !dbg !61
  %cmp = icmp slt i64 %i24, %call15, !dbg !61
  br i1 %cmp, label %for.body, label %for.end, !dbg !61

for.body:                                         ; preds = %for.cond
  %profile25 = load i64, ptr %profile, align 8, !dbg !66
  %i26 = load i64, ptr %i, align 8, !dbg !66
  %call27 = call i64 @sandbox_profile_rule_syscall_num(i64 %profile25, i64 %i26), !dbg !66
  %sn = alloca i64, align 8, !dbg !66
  store i64 %call27, ptr %sn, align 8, !dbg !66
    #dbg_declare(ptr %sn, !48, !DIExpression(), !67)
  %profile28 = load i64, ptr %profile, align 8, !dbg !68
  %i29 = load i64, ptr %i, align 8, !dbg !68
  %call30 = call i64 @sandbox_profile_rule_has_arg_filter(i64 %profile28, i64 %i29), !dbg !68
  %has_af = alloca i64, align 8, !dbg !68
  store i64 %call30, ptr %has_af, align 8, !dbg !68
    #dbg_declare(ptr %has_af, !49, !DIExpression(), !69)
  %profile31 = load i64, ptr %profile, align 8, !dbg !70
  %i32 = load i64, ptr %i, align 8, !dbg !70
  %call33 = call i64 @sandbox_profile_rule_action(i64 %profile31, i64 %i32), !dbg !70
  %action = alloca i64, align 8, !dbg !70
  store i64 %call33, ptr %action, align 8, !dbg !70
    #dbg_declare(ptr %action, !50, !DIExpression(), !71)
  %profile34 = load i64, ptr %profile, align 8, !dbg !72
  %i35 = load i64, ptr %i, align 8, !dbg !72
  %call36 = call i64 @sandbox_profile_rule_errno_value(i64 %profile34, i64 %i35), !dbg !72
  %errno = alloca i64, align 8, !dbg !72
  store i64 %call36, ptr %errno, align 8, !dbg !72
    #dbg_declare(ptr %errno, !51, !DIExpression(), !73)
  %insns37 = load i64, ptr %insns, align 8, !dbg !72
  %call38 = call ptr @bpf_instruction_new(i64 21, i64 0, i64 1, i64 %call27), !dbg !72
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !72
  %call40 = call i64 @List.push(i64 %insns37, i64 %r.nat39), !dbg !72
  %ret_k = alloca i64, align 8, !dbg !74
  store i64 0, ptr %ret_k, align 8, !dbg !74
    #dbg_declare(ptr %ret_k, !52, !DIExpression(), !75)
  %cond41 = trunc i64 %call30 to i1, !dbg !74
  br i1 %cond41, label %then42, label %else43, !dbg !74

for.inc:                                          ; preds = %merge44
  %i.cur = load i64, ptr %i, align 8, !dbg !62
  %i.next = add i64 %i.cur, 1, !dbg !62
  store i64 %i.next, ptr %i, align 8, !dbg !62
  br label %for.cond, !dbg !62

for.end:                                          ; preds = %for.cond
  br label %merge19, !dbg !62

then42:                                           ; preds = %for.body
  store i64 2147221504, ptr %ret_k, align 8, !dbg !76
  br label %merge44, !dbg !76

else43:                                           ; preds = %for.body
  %a.ptr45 = inttoptr i64 %call33 to ptr, !dbg !77
  %call46 = call i64 @syscall_action_to_seccomp_ret(ptr %a.ptr45), !dbg !77
  %base = alloca i64, align 8, !dbg !77
  store i64 %call46, ptr %base, align 8, !dbg !77
    #dbg_declare(ptr %base, !53, !DIExpression(), !78)
  %match.res = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res, align 8, !dbg !77
  %tag = and i64 %call33, 255, !dbg !77
  %tag.val = call i64 @SyscallAction.Errno(), !dbg !77
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !77
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !77

merge44:                                          ; preds = %match.end, %then42
  %ifval48 = phi i64 [ 2147221504, %then42 ], [ %match.val, %match.end ], !dbg !62
  %insns49 = load i64, ptr %insns, align 8, !dbg !62
  %ret_k50 = load i64, ptr %ret_k, align 8, !dbg !62
  %call51 = call ptr @bpf_instruction_new(i64 6, i64 0, i64 0, i64 %ret_k50), !dbg !62
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !62
  %call53 = call i64 @List.push(i64 %insns49, i64 %r.nat52), !dbg !62
  br label %for.inc, !dbg !62

match.end:                                        ; preds = %match.arm47, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !62
  br label %merge44, !dbg !62

match.arm:                                        ; preds = %else43
  %and = and i64 %call36, 65535, !dbg !79
  %or = or i64 %call46, %and, !dbg !79
  store i64 %or, ptr %ret_k, align 8, !dbg !79
  store i64 %or, ptr %match.res, align 8, !dbg !79
  br label %match.end, !dbg !79

match.next:                                       ; preds = %else43
  br label %match.arm47, !dbg !79

match.arm47:                                      ; preds = %match.next
  store i64 %call46, ptr %ret_k, align 8, !dbg !62
  store i64 %call46, ptr %match.res, align 8, !dbg !62
  br label %match.end, !dbg !62
}

declare i64 @sandbox_profile_rule_count(i64)

declare i64 @sandbox_profile_rule_syscall_num(i64, i64)

declare i64 @sandbox_profile_rule_has_arg_filter(i64, i64)

declare i64 @sandbox_profile_rule_action(i64, i64)

declare i64 @sandbox_profile_rule_errno_value(i64, i64)

declare i64 @SandboxProfile.__field_get_default_action(i64)

declare i64 @SandboxProfile.__field_get_name(i64)

define i64 @bpf_filter_insn_count(ptr %0) !dbg !80 {
entry:
  %filter = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %filter, align 8, !dbg !65
  %filter1 = load ptr, ptr %filter, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %filter1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !81
  %insns = load i64, ptr %field, align 8, !dbg !81
  %call = call i64 @List.len(i64 %insns), !dbg !81
  ret i64 %call, !dbg !81
}

define ptr @bpf_filter_profile_name(ptr %0) !dbg !82 {
entry:
  %filter = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %filter, align 8, !dbg !81
  %filter1 = load ptr, ptr %filter, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %filter1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !83
  %profile_name = load i64, ptr %field, align 8, !dbg !83
  %ret.ptr = inttoptr i64 %profile_name to ptr, !dbg !83
  ret ptr %ret.ptr, !dbg !83
}

define i64 @bpf_filter_platform(ptr %0) !dbg !84 {
entry:
  %filter = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %filter, align 8, !dbg !83
  %filter1 = load ptr, ptr %filter, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %filter1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !85
  %platform = load i64, ptr %field, align 8, !dbg !85
  ret i64 %platform, !dbg !85
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/bpf_filter.vl", directory: ".")
!2 = distinct !DISubprogram(name: "bpf_instruction_new", linkageName: "bpf_instruction_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 71, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "syscall_action_to_seccomp_ret", linkageName: "syscall_action_to_seccomp_ret", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 80, column: 34, scope: !6)
!8 = !DILocation(line: 76, column: 34, scope: !6)
!9 = !DILocation(line: 77, column: 34, scope: !6)
!10 = !DILocation(line: 78, column: 34, scope: !6)
!11 = !DILocation(line: 79, column: 34, scope: !6)
!12 = distinct !DISubprogram(name: "platform_audit_arch", linkageName: "platform_audit_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 89, column: 45, scope: !12)
!14 = !DILocation(line: 86, column: 45, scope: !12)
!15 = !DILocation(line: 87, column: 45, scope: !12)
!16 = !DILocation(line: 88, column: 45, scope: !12)
!17 = distinct !DISubprogram(name: "bpf_instruction_pack", linkageName: "bpf_instruction_pack", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19, !21, !22, !23}
!19 = !DILocalVariable(name: "code", scope: !17, file: !1, line: 100, type: !20)
!20 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!21 = !DILocalVariable(name: "jt", scope: !17, file: !1, line: 101, type: !20)
!22 = !DILocalVariable(name: "jf", scope: !17, file: !1, line: 102, type: !20)
!23 = !DILocalVariable(name: "k", scope: !17, file: !1, line: 103, type: !20)
!24 = !DILocation(line: 100, column: 5, scope: !17)
!25 = !DILocation(line: 100, scope: !17)
!26 = !DILocation(line: 101, column: 5, scope: !17)
!27 = !DILocation(line: 101, scope: !17)
!28 = !DILocation(line: 102, column: 5, scope: !17)
!29 = !DILocation(line: 102, scope: !17)
!30 = !DILocation(line: 103, column: 5, scope: !17)
!31 = !DILocation(line: 103, scope: !17)
!32 = !DILocation(line: 104, column: 5, scope: !17)
!33 = distinct !DISubprogram(name: "bpf_filter_pack", linkageName: "bpf_filter_pack", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36}
!35 = !DILocalVariable(name: "out", scope: !33, file: !1, line: 108, type: !20)
!36 = !DILocalVariable(name: "inst", scope: !33, file: !1, line: 110, type: !20)
!37 = !DILocation(line: 108, column: 5, scope: !33)
!38 = !DILocation(line: 108, scope: !33)
!39 = !DILocation(line: 109, column: 5, scope: !33)
!40 = !DILocation(line: 110, column: 9, scope: !33)
!41 = !DILocation(line: 110, scope: !33)
!42 = !DILocation(line: 113, column: 5, scope: !33)
!43 = distinct !DISubprogram(name: "bpf_encode_profile", linkageName: "bpf_encode_profile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47, !48, !49, !50, !51, !52, !53, !54}
!45 = !DILocalVariable(name: "insns", scope: !43, file: !1, line: 135, type: !20)
!46 = !DILocalVariable(name: "arch", scope: !43, file: !1, line: 136, type: !20)
!47 = !DILocalVariable(name: "rule_count", scope: !43, file: !1, line: 142, type: !20)
!48 = !DILocalVariable(name: "sn", scope: !43, file: !1, line: 146, type: !20)
!49 = !DILocalVariable(name: "has_af", scope: !43, file: !1, line: 147, type: !20)
!50 = !DILocalVariable(name: "action", scope: !43, file: !1, line: 148, type: !20)
!51 = !DILocalVariable(name: "errno", scope: !43, file: !1, line: 149, type: !20)
!52 = !DILocalVariable(name: "ret_k", scope: !43, file: !1, line: 153, type: !20)
!53 = !DILocalVariable(name: "base", scope: !43, file: !1, line: 157, type: !20)
!54 = !DILocalVariable(name: "default_ret", scope: !43, file: !1, line: 166, type: !20)
!55 = !DILocation(line: 135, column: 5, scope: !43)
!56 = !DILocation(line: 135, scope: !43)
!57 = !DILocation(line: 136, column: 5, scope: !43)
!58 = !DILocation(line: 136, scope: !43)
!59 = !DILocation(line: 142, column: 5, scope: !43)
!60 = !DILocation(line: 142, scope: !43)
!61 = !DILocation(line: 145, column: 9, scope: !43)
!62 = !DILocation(line: 160, column: 34, scope: !43)
!63 = !DILocation(line: 166, column: 5, scope: !43)
!64 = !DILocation(line: 166, scope: !43)
!65 = !DILocation(line: 168, column: 5, scope: !43)
!66 = !DILocation(line: 146, column: 13, scope: !43)
!67 = !DILocation(line: 146, scope: !43)
!68 = !DILocation(line: 147, column: 13, scope: !43)
!69 = !DILocation(line: 147, scope: !43)
!70 = !DILocation(line: 148, column: 13, scope: !43)
!71 = !DILocation(line: 148, scope: !43)
!72 = !DILocation(line: 149, column: 13, scope: !43)
!73 = !DILocation(line: 149, scope: !43)
!74 = !DILocation(line: 153, column: 13, scope: !43)
!75 = !DILocation(line: 153, scope: !43)
!76 = !DILocation(line: 155, column: 23, scope: !43)
!77 = !DILocation(line: 157, column: 17, scope: !43)
!78 = !DILocation(line: 157, scope: !43)
!79 = !DILocation(line: 159, column: 52, scope: !43)
!80 = distinct !DISubprogram(name: "bpf_filter_insn_count", linkageName: "bpf_filter_insn_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 180, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "bpf_filter_profile_name", linkageName: "bpf_filter_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 184, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "bpf_filter_platform", linkageName: "bpf_filter_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 188, column: 5, scope: !84)

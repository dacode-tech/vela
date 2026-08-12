# vela_multi_test: compile multiple .vl files via velac2 --emit-dir,
# link with runtime, run, check EXPECT comments.
#
# Modeled on vela_test (test.bzl). Used to exercise cross-file behaviors
# that cannot be reproduced in a single-file vela_test (e.g., per-file
# CodegenCtx state — see P-LIVE-050).
#
# EXPECT comments are read from `expect_src` (defaults to first src).

load("//bazel/rules_vela:bootstrap_target_isolation.bzl", "reject_cross_target_flag_for_bootstrap_compiler")
load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE", "LLC_TIMEOUT", "LINK_TIMEOUT", "TEST_MEMLIMIT", "TEST_TIMEOUT_RESOLVE")
load("//bazel/rules_vela:manifest_helpers.bzl", "AWK_ENUM_TYPES_EXTRACTOR", "AWK_FUNC_TYPES_EXTRACTOR", "AWK_STRUCT_TYPES_EXTRACTOR")

def _vela_multi_test_impl(ctx):
    # TD-OPT-05e phase 2b: `compiler_flags` is free-form, so `--target` can reach
    # the compiler through it. The velac1-built bridge compiler must never
    # receive one -- its Pass 1c table declares host runtime signatures with no
    # bare-metal guard and structurally cannot have one, and it hard-codes a
    # 64-bit native integer where src/ uses codegen_target_ptr_bits. Hooked for
    # symmetry with vela_ir_test rather than for a live risk: this rule takes the
    # same two attributes, so the same edit is expressible here, and an unhooked
    # rule beside hooked ones is a boundary the next author cannot infer. See
    # bazel/rules_vela/bootstrap_target_isolation.bzl.
    reject_cross_target_flag_for_bootstrap_compiler(
        ctx.label.name,
        ctx.attr.compiler.label if ctx.attr.compiler else None,
        ctx.attr.compiler_flags,
    )
    srcs = ctx.files.srcs
    if not srcs:
        fail("vela_multi_test requires at least one source file")
    compiler = ctx.file.compiler
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info
    basename = ctx.attr.name
    expect_src = ctx.file.expect_src if ctx.file.expect_src else srcs[0]
    expect_compile_fail = ctx.attr.expect_compile_fail
    expect_stderr_pat = ctx.attr.expect_compile_stderr

    # ----- Negative-compile mode (mirrors vela_check_test expect_fail) -----
    # Used for tests like P-LIVE-050 t650_xfile_list_field where the
    # whole point is that velac2 must REJECT the program. We don't run
    # llc/link/exe; we just assert the compile exits non-zero AND its
    # stderr contains the expected diagnostic substring.
    if expect_compile_fail:
        if not expect_stderr_pat:
            fail("vela_multi_test: expect_compile_fail=True requires expect_compile_stderr to be set")
        stderr_log = ctx.actions.declare_file(basename + "_compile_stderr.log")
        status_log = ctx.actions.declare_file(basename + "_compile_status")
        extra_flags = " ".join(ctx.attr.compiler_flags) if ctx.attr.compiler_flags else ""
        src_args = " ".join([s.path for s in srcs])
        # We emit into a throwaway dir under the action's tmpdir; no .ll
        # files are declared as outputs because the build is expected to
        # fail and may not produce them.
        compile_cmd = (
            'EMITDIR="./_vela_multi_emit_fail_$$"; mkdir -p "$EMITDIR"; ' +
            "set +e; " +
            '$_VELA_TMOUT {compiler} --emit-dir "$EMITDIR" {flags} {srcs} 2> {stderr}; ' +
            "rc=$?; " +
            "set -e; " +
            "echo $rc > {status}; " +
            'rm -rf "$EMITDIR"; ' +
            "exit 0"
        ).format(
            compiler = compiler.path,
            flags = extra_flags,
            srcs = src_args,
            stderr = stderr_log.path,
            status = status_log.path,
        )
        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + compile_cmd,
            inputs = srcs + [compiler],
            outputs = [stderr_log, status_log],
            mnemonic = "VelaMultiCompileFail",
            progress_message = "Multi-compile (expect-fail) %d Vela sources" % len(srcs),
        )
        runner = ctx.actions.declare_file(basename + "_runner.sh")
        ctx.actions.write(
            output = runner,
            content = """\
#!/bin/bash
set -euo pipefail
STATUS_LOG="{status_log}"
COMPILE_LOG="{compile_log}"
EXPECT_STDERR="{expect_stderr}"
NAME="{name}"
RC=$(cat "$STATUS_LOG")
if [ "$RC" = "0" ]; then
    echo "FAIL: $NAME (expected compile to fail with non-zero exit, got 0)"
    echo "--- compile stderr ---"
    cat "$COMPILE_LOG"
    exit 1
fi
if ! grep -F -- "$EXPECT_STDERR" "$COMPILE_LOG" >/dev/null 2>&1; then
    echo "FAIL: $NAME (compile failed (rc=$RC) but stderr lacks expected substring: $EXPECT_STDERR)"
    echo "--- compile stderr ---"
    cat "$COMPILE_LOG"
    exit 1
fi
echo "PASS: $NAME (compile correctly rejected with $EXPECT_STDERR; rc=$RC)"
""".format(
                status_log = status_log.short_path,
                compile_log = stderr_log.short_path,
                expect_stderr = expect_stderr_pat,
                name = basename,
            ),
            is_executable = True,
        )
        runfiles = ctx.runfiles(files = [stderr_log, status_log])
        return [DefaultInfo(executable = runner, runfiles = runfiles)]

    # ----- Normal positive-compile mode (compile + llc + link + run) -----
    # Step 1: velac2 --emit-dir emit_dir srcs...
    #
    # P-LIVE-050 Phase 1/2: when `cross_struct_types = True` and/or
    # `cross_func_types = True`, do a two-pass build:
    #   pass 1: emit pass1_*.ll (no manifests)
    #   manifest: awk over pass1 .ll's → struct-types.tsv and/or func-types.tsv
    #   pass 2: re-emit final *.ll WITH --struct-types/--func-types <tsv>
    # Both flags may be set simultaneously: a single pass-1 feeds both
    # awk extractors, and pass-2 receives both flags.
    cross_st = ctx.attr.cross_struct_types
    cross_ft = ctx.attr.cross_func_types
    cross_et = ctx.attr.cross_enum_types
    cross_any = cross_st or cross_ft or cross_et
    extra_flags = " ".join(ctx.attr.compiler_flags) if ctx.attr.compiler_flags else ""
    src_args = " ".join([s.path for s in srcs])

    pass1_ll_files = []
    if cross_any:
        for src in srcs:
            safe = src.path.replace("/", "_")
            if safe.endswith(".vl"):
                safe = safe[:-3] + ".ll"
            pass1_ll_files.append(ctx.actions.declare_file(basename + "_pass1_emit/" + safe))
        pass1_dir = pass1_ll_files[0].path.rsplit("/", 1)[0]
        pass1_stderr = ctx.actions.declare_file(basename + "_pass1_stderr.log")
        # Pass-1 may legitimately fail on the very files the manifest is
        # supposed to fix (P-LIVE-050 hard error). We capture stderr but
        # MUST NOT abort the build — the awk step swallows missing/empty
        # files, and pass 2 (with the manifest) is the real correctness
        # gate. Emitting a nonzero-byte stub when pass1 fails keeps Bazel
        # happy about declared outputs.
        pass1_cmd = (
            "set +e; " +
            "$_VELA_TMOUT {compiler} --emit-dir {dir} {flags} {srcs} 2> {stderr}; ".format(
                compiler = compiler.path, dir = pass1_dir,
                flags = extra_flags, srcs = src_args, stderr = pass1_stderr.path,
            ) +
            "set -e; " +
            # Ensure all declared outputs exist (touch missing ones with a
            # comment so awk has something to read and Bazel sees the file).
            "for f in " + " ".join([f.path for f in pass1_ll_files]) + "; do " +
            "  [ -f \"$f\" ] || echo '; pass1 failed — empty stub' > \"$f\"; " +
            "done"
        )
        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + pass1_cmd,
            inputs = srcs + [compiler],
            outputs = pass1_ll_files + [pass1_stderr],
            mnemonic = "VelaMultiCompilePass1",
            progress_message = "Pass-1 multi-compile (P-LIVE-050) %d sources" % len(srcs),
        )

    st_tsv = None
    if cross_st:
        # Manifest extraction (inline awk; canonical script lives in
        # manifest_helpers.bzl).
        st_tsv = ctx.actions.declare_file(basename + "_struct_types.tsv")
        awk_file = ctx.actions.declare_file(basename + "_extract.awk")
        # Shared awk script — see manifest_helpers.bzl. Phase 5d.5
        # retired the standalone vela_struct_types_manifest rule;
        # this in-line two-pass logic is now the sole consumer of
        # AWK_STRUCT_TYPES_EXTRACTOR.
        ctx.actions.write(
            output = awk_file,
            content = AWK_STRUCT_TYPES_EXTRACTOR,
        )
        ctx.actions.run_shell(
            command = "awk -f {awk} {inputs} > {out}".format(
                awk = awk_file.path,
                inputs = " ".join([f.path for f in pass1_ll_files]),
                out = st_tsv.path,
            ),
            inputs = pass1_ll_files + [awk_file],
            outputs = [st_tsv],
            mnemonic = "VelaMultiStructTypes",
            progress_message = "Extracting P-LIVE-050 struct-types manifest",
        )

    ft_tsv = None
    if cross_ft:
        ft_tsv = ctx.actions.declare_file(basename + "_func_types.tsv")
        awk_ft_file = ctx.actions.declare_file(basename + "_extract_func.awk")
        ctx.actions.write(
            output = awk_ft_file,
            content = AWK_FUNC_TYPES_EXTRACTOR,
        )
        ctx.actions.run_shell(
            command = "awk -f {awk} {inputs} > {out}".format(
                awk = awk_ft_file.path,
                inputs = " ".join([f.path for f in pass1_ll_files]),
                out = ft_tsv.path,
            ),
            inputs = pass1_ll_files + [awk_ft_file],
            outputs = [ft_tsv],
            mnemonic = "VelaMultiFuncTypes",
            progress_message = "Extracting P-LIVE-050 Phase 2 func-types manifest",
        )

    et_tsv = None
    if cross_et:
        et_tsv = ctx.actions.declare_file(basename + "_enum_types.tsv")
        awk_et_file = ctx.actions.declare_file(basename + "_extract_enum.awk")
        ctx.actions.write(
            output = awk_et_file,
            content = AWK_ENUM_TYPES_EXTRACTOR,
        )
        ctx.actions.run_shell(
            command = "awk -f {awk} {inputs} > {out}".format(
                awk = awk_et_file.path,
                inputs = " ".join([f.path for f in pass1_ll_files]),
                out = et_tsv.path,
            ),
            inputs = pass1_ll_files + [awk_et_file],
            outputs = [et_tsv],
            mnemonic = "VelaMultiEnumTypes",
            progress_message = "Extracting P-LIVE-050 Phase 3 enum-types manifest",
        )

    ll_files = []
    for src in srcs:
        safe = src.path.replace("/", "_")
        if safe.endswith(".vl"):
            safe = safe[:-3] + ".ll"
        ll_files.append(ctx.actions.declare_file(basename + "_emit/" + safe))
    emit_dir = ll_files[0].path.rsplit("/", 1)[0]

    stderr_log = ctx.actions.declare_file(basename + "_compile_stderr.log")
    extra_inputs = []
    manifest_flags = ""
    if cross_st:
        manifest_flags = manifest_flags + " --struct-types " + st_tsv.path
        extra_inputs.append(st_tsv)
    if cross_ft:
        manifest_flags = manifest_flags + " --func-types " + ft_tsv.path
        extra_inputs.append(ft_tsv)
    if cross_et:
        manifest_flags = manifest_flags + " --enum-types " + et_tsv.path
        extra_inputs.append(et_tsv)
    if cross_any:
        compile_cmd = "{compiler} --emit-dir {dir}{mf} {flags} {srcs} 2> {stderr}".format(
            compiler = compiler.path, dir = emit_dir, mf = manifest_flags,
            flags = extra_flags, srcs = src_args, stderr = stderr_log.path,
        )
        compile_inputs = srcs + [compiler] + extra_inputs
    else:
        compile_cmd = "{compiler} --emit-dir {dir} {flags} {srcs} 2> {stderr}".format(
            compiler = compiler.path,
            dir = emit_dir,
            flags = extra_flags,
            srcs = src_args,
            stderr = stderr_log.path,
        )
        compile_inputs = srcs + [compiler]
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + compile_cmd,
        inputs = compile_inputs,
        outputs = ll_files + [stderr_log],
        mnemonic = "VelaMultiCompile",
        progress_message = "Multi-compile %d Vela sources" % len(srcs),
    )

    # Step 2: llc each .ll → .o
    obj_files = []
    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""
    for ll in ll_files:
        oname = ll.basename
        if oname.endswith(".ll"):
            oname = oname[:-3] + ".o"
        else:
            oname = oname + ".o"
        obj_out = ctx.actions.declare_file(basename + "_obj/" + oname)
        llc_cmd = "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
            llc = llvm.llc,
            triple = triple_flag,
            out = obj_out.path,
            input = ll.path,
        )
        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + LLC_TIMEOUT + llc_cmd,
            inputs = [ll],
            outputs = [obj_out],
            mnemonic = "VelaMultiLlc",
            progress_message = "LLC %s" % ll.basename,
        )
        obj_files.append(obj_out)

    # Step 3: link
    exe_out = ctx.actions.declare_file(basename + "_bin")
    runtime_objs = []
    for rt in ctx.attr.runtime:
        runtime_objs.extend(rt[DefaultInfo].files.to_list())

    link_parts = [llvm.clang, "-o", exe_out.path, "$_VELA_GROUP_START"]
    link_parts.extend([o.path for o in obj_files])
    link_parts.extend([o.path for o in runtime_objs])
    link_parts.append("$_VELA_GROUP_END")
    link_parts.append("$_VELA_LINK_FLAGS")
    link_detect = (
        'if [ "$(uname)" = "Darwin" ]; then ' +
        '_VELA_GROUP_START="" _VELA_GROUP_END="" ' +
        '_VELA_LINK_FLAGS="-Wl,-undefined,dynamic_lookup"; ' +
        'else ' +
        '_VELA_GROUP_START="-Wl,--start-group" _VELA_GROUP_END="-Wl,--end-group" ' +
        '_VELA_LINK_FLAGS="-Wl,--unresolved-symbols=ignore-in-object-files"; ' +
        'fi; '
    )
    ctx.actions.run_shell(
        command = link_detect + LINK_TIMEOUT + " ".join(link_parts),
        inputs = obj_files + runtime_objs,
        outputs = [exe_out],
        use_default_shell_env = True,
        mnemonic = "VelaMultiLink",
        progress_message = "Link %s" % basename,
    )

    # Step 4: runner — checks EXPECT for runtime, plus optional stderr pattern
    runner = ctx.actions.declare_file(basename + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail
SRC="{src}"
EXE="{exe}"
COMPILE_LOG="{compile_log}"
EXPECT_STDERR="{expect_stderr}"
{test_memlimit}
{test_timeout_resolve}
EXPECTED=$(grep '// EXPECT:' "$SRC" | sed 's/.*EXPECT: //' || true)

# Optional: assert compile stderr contains a substring (P-LIVE-050 etc).
if [ -n "$EXPECT_STDERR" ]; then
    if ! grep -F -- "$EXPECT_STDERR" "$COMPILE_LOG" >/dev/null 2>&1; then
        echo "FAIL: {name} (expected compile stderr substring: $EXPECT_STDERR)"
        echo "--- compile stderr ---"
        cat "$COMPILE_LOG"
        exit 1
    fi
fi

if echo "$EXPECTED" | grep -q '^exit:'; then
    EXPECTED_EXIT=$(echo "$EXPECTED" | sed 's/exit://')
    set +e
    $_VELA_TMOUT "$EXE" >/dev/null 2>&1
    ACTUAL_EXIT=$?
    set -e
    if [ "$ACTUAL_EXIT" -eq 124 ]; then
        echo "FAIL: {name} (timed out)"; exit 1
    fi
    if [ "$ACTUAL_EXIT" = "$EXPECTED_EXIT" ]; then
        echo "PASS: {name}"; exit 0
    fi
    echo "FAIL: {name}"; echo "Expected exit: $EXPECTED_EXIT"; echo "Actual exit: $ACTUAL_EXIT"; exit 1
else
    set +e
    ACTUAL=$($_VELA_TMOUT "$EXE" 2>&1)
    ACTUAL_EXIT=$?
    set -e
    if [ "$ACTUAL_EXIT" -eq 124 ]; then
        echo "FAIL: {name} (timed out)"; exit 1
    fi
    if [ "$EXPECTED" = "$ACTUAL" ]; then
        echo "PASS: {name}"; exit 0
    fi
    echo "FAIL: {name}"; echo "Expected:"; echo "$EXPECTED"; echo "Actual:"; echo "$ACTUAL"; exit 1
fi
""".format(
            src = expect_src.short_path,
            exe = exe_out.short_path,
            compile_log = stderr_log.short_path,
            expect_stderr = expect_stderr_pat,
            name = basename,
            test_memlimit = TEST_MEMLIMIT,
            test_timeout_resolve = TEST_TIMEOUT_RESOLVE,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [expect_src, exe_out, stderr_log])
    return [DefaultInfo(executable = runner, runfiles = runfiles)]

vela_multi_test = rule(
    implementation = _vela_multi_test_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            allow_files = [".vl"],
            doc = "Vela source files compiled together via --emit-dir",
        ),
        "expect_src": attr.label(
            allow_single_file = [".vl"],
            doc = "Source file containing // EXPECT: lines (default: first src)",
        ),
        "expect_compile_stderr": attr.string(
            default = "",
            doc = "If non-empty, fail unless this substring appears in compile stderr",
        ),
        "expect_compile_fail": attr.bool(
            default = False,
            doc = "If True, the test asserts that compilation FAILS with non-zero exit and that expect_compile_stderr appears in stderr. llc/link/run stages are skipped.",
        ),
        "cross_struct_types": attr.bool(
            default = False,
            doc = "P-LIVE-050 Phase 1: when True, do a two-pass build: pass 1 emits .ll's, then awk extracts a struct-types manifest, then pass 2 re-emits .ll's with --struct-types <tsv>. Requires the compiler to support --struct-types (velac2 post-Phase-1).",
        ),
        "cross_func_types": attr.bool(
            default = False,
            doc = "P-LIVE-050 Phase 2: when True, do a two-pass build with a func-types TSV (--func-types <tsv>). May be combined with cross_struct_types — both manifests are extracted from a single shared pass-1.",
        ),
        "cross_enum_types": attr.bool(
            default = False,
            doc = "P-LIVE-050 Phase 3: when True, do a two-pass build with an enum-payload-types TSV (--enum-types <tsv>). May be combined with cross_struct_types and cross_func_types — all manifests are extracted from a single shared pass-1.",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
        ),
        "runtime": attr.label_list(default = []),
        "compiler_flags": attr.string_list(default = []),
    },
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)

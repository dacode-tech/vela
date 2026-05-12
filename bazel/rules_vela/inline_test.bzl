# Inline test rule — compile .vl with --test, link with test_assert, run
#
# vela_inline_test: Compiles a .vl file in test mode, which generates
# test harness code for all `test "..." { }` blocks. Links with the
# test_assert runtime and runs the resulting binary.

load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE", "LLC_TIMEOUT", "LINK_TIMEOUT", "TEST_MEMLIMIT", "TEST_TIMEOUT_RESOLVE")

def _vela_inline_test_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info
    basename = ctx.attr.name

    # Step 1: .vl → .ll (with --test flag and optional filter)
    ll_out = ctx.actions.declare_file(basename + ".ll")
    filter_args = []
    if ctx.attr.test_filter:
        filter_args = ["--test-filter", ctx.attr.test_filter]
    compile_args = [compiler.path, "--test"] + filter_args + [src.path, "-o", ll_out.path]
    compile_cmd = " ".join(["'" + a.replace("'", "'\\''") + "'" for a in compile_args])
    fallback_args = [compiler.path, "--test"] + filter_args + [src.path]
    fallback_cmd = " ".join(["'" + a.replace("'", "'\\''") + "'" for a in fallback_args])
    quoted_out = "'" + ll_out.path.replace("'", "'\\''") + "'"
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + compile_cmd + " 2>/dev/null || $_VELA_TMOUT " + fallback_cmd + " > " + quoted_out,
        inputs = [src, compiler],
        outputs = [ll_out],
        mnemonic = "VelaInlineTestCompile",
        progress_message = "Inline test compile %s" % src.short_path,
    )

    # Step 2: .ll → .o (memory-limited)
    obj_out = ctx.actions.declare_file(basename + ".o")
    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""
    llc_cmd = "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
        llc = llvm.llc,
        triple = triple_flag,
        out = obj_out.path,
        input = ll_out.path,
    )
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + LLC_TIMEOUT + llc_cmd,
        inputs = [ll_out],
        outputs = [obj_out],
        mnemonic = "VelaInlineTestLlc",
        progress_message = "Inline test LLC %s" % basename,
    )

    # Step 3: link → executable (with runtime + test_assert)
    exe_out = ctx.actions.declare_file(basename + "_bin")
    link_cmd_parts = [llvm.clang, "-o", exe_out.path]

    runtime_objs = []
    for rt in ctx.attr.runtime:
        runtime_objs.extend(rt[DefaultInfo].files.to_list())

    # Platform-specific linker flags for test binaries:
    # macOS: -Wl,-undefined,dynamic_lookup (allow unresolved LLVM-C symbols)
    # Linux: -Wl,--start-group/--end-group (rescan archives for circular deps)
    link_cmd_parts.append("$_VELA_GROUP_START")
    link_cmd_parts.append(obj_out.path)
    link_cmd_parts.extend([obj.path for obj in runtime_objs])
    link_cmd_parts.append("$_VELA_GROUP_END")
    link_cmd_parts.append("$_VELA_LINK_FLAGS")
    link_detect = \
        'if [ "$(uname)" = "Darwin" ]; then ' + \
        '_VELA_GROUP_START="" _VELA_GROUP_END="" ' + \
        '_VELA_LINK_FLAGS="-Wl,-undefined,dynamic_lookup"; ' + \
        'else ' + \
        '_VELA_GROUP_START="-Wl,--start-group" _VELA_GROUP_END="-Wl,--end-group" ' + \
        '_VELA_LINK_FLAGS="-Wl,--unresolved-symbols=ignore-in-object-files"; ' + \
        'fi; '

    ctx.actions.run_shell(
        command = link_detect + LINK_TIMEOUT + " ".join(link_cmd_parts),
        inputs = [obj_out] + runtime_objs,
        outputs = [exe_out],
        use_default_shell_env = True,
        mnemonic = "VelaInlineTestLink",
        progress_message = "Inline test link %s" % basename,
    )

    # Step 4: test runner — run binary, check exit code
    runner = ctx.actions.declare_file(basename + "_runner.sh")
    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail

EXE="{exe}"
EXPECT_FAIL="{expect_fail}"

# Memory limit: prevent compiled test binary from consuming all system RAM.
{test_memlimit}

# Resolve timeout command (portable: Linux `timeout`, macOS `gtimeout`)
{test_timeout_resolve}

echo "=== Running inline tests: {name} ==="
set +e
OUTPUT=$($_VELA_TMOUT "$EXE" 2>&1)
EXIT=$?
set -e

echo "$OUTPUT"

if [ "$EXIT" -eq 124 ]; then
    echo "=== FAIL: {name} (TIMED OUT — possible infinite loop) ==="
    exit 1
fi

if [ "$EXPECT_FAIL" = "true" ]; then
    # We expect the test binary to fail (non-zero exit)
    if [ "$EXIT" -ne 0 ]; then
        echo "=== PASS: {name} (expected failure detected) ==="
        exit 0
    else
        echo "=== FAIL: {name} (expected failure but got exit 0) ==="
        exit 1
    fi
else
    if [ "$EXIT" -eq 0 ]; then
        echo "=== PASS: {name} ==="
        exit 0
    else
        echo "=== FAIL: {name} (exit code $EXIT) ==="
        exit 1
    fi
fi
""".format(
            exe = exe_out.short_path,
            name = ctx.attr.name,
            expect_fail = "true" if ctx.attr.expect_fail else "false",
            test_memlimit = TEST_MEMLIMIT,
            test_timeout_resolve = TEST_TIMEOUT_RESOLVE,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [src, exe_out])

    return [DefaultInfo(
        executable = runner,
        runfiles = runfiles,
    )]

vela_inline_test = rule(
    implementation = _vela_inline_test_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela source file with test blocks",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary (must support --test)",
        ),
        "runtime": attr.label_list(
            default = [],
            doc = "Runtime + test_assert object files to link with",
        ),
        "expect_fail": attr.bool(
            default = False,
            doc = "If true, test passes when the binary exits non-zero",
        ),
        "test_filter": attr.string(
            default = "",
            doc = "Substring filter for test names (--test-filter)",
        ),
    },
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)

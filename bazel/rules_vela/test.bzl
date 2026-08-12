# Vela test rule for Bazel
#
# vela_test: compile, link, run a .vl test file, check EXPECT comments
#
# NOTE: LLVM tools are referenced as host paths (strings), not Bazel File
# inputs. This is a known hermeticity limitation when using system LLVM.
# A fully hermetic LLVM toolchain (with File targets) is deferred to D6.

load("//bazel/rules_vela:bootstrap_target_isolation.bzl", "reject_cross_target_flag_for_bootstrap_compiler")
load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE", "LLC_TIMEOUT", "LINK_TIMEOUT", "TEST_MEMLIMIT", "TEST_TIMEOUT_RESOLVE")

def _vela_test_impl(ctx):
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
    src = ctx.file.src
    compiler = ctx.file.compiler
    llvm = ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info

    # Build actions: compile → llc → link (all at build time)
    basename = ctx.attr.name

    # Step 1: .vl → .ll (memory-limited to prevent runaway compiler)
    ll_out = ctx.actions.declare_file(basename + ".ll")
    extra_flags = " ".join(ctx.attr.compiler_flags) if ctx.attr.compiler_flags else ""
    compile_cmd = "{compiler} {flags} {src} > {out}".format(
        compiler = compiler.path,
        flags = extra_flags,
        src = src.path,
        out = ll_out.path,
    )
    data_files = []
    for d in ctx.attr.data:
        data_files += d.files.to_list()
    ctx.actions.run_shell(
        command = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + compile_cmd + " 2>/dev/null || $_VELA_TMOUT " + compile_cmd,
        inputs = [src, compiler] + data_files,
        outputs = [ll_out],
        mnemonic = "VelaTestCompile",
        progress_message = "Test compile %s" % src.short_path,
    )

    # Step 2: .ll → .o
    # When optimize=True: merge test .ll with lto_sources via llvm-link → opt -O2 → llc
    # This enables cross-module inlining (LTO) for benchmarks and performance-critical tests.
    obj_out = ctx.actions.declare_file(basename + ".o")
    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""

    if ctx.attr.optimize and llvm.llvm_link and llvm.opt:
        # Collect .ll files from lto_sources
        lto_ll_files = []
        for lto_src in ctx.attr.lto_sources:
            lto_ll_files.extend([f for f in lto_src.files.to_list() if f.path.endswith(".ll")])

        # Step 2a: llvm-link test.ll + runtime .ll → merged.ll
        merged_ll = ctx.actions.declare_file(basename + "_merged.ll")
        all_ll = [ll_out] + lto_ll_files
        ctx.actions.run_shell(
            command = "{llvm_link} -S {inputs} -o {out}".format(
                llvm_link = llvm.llvm_link,
                inputs = " ".join([f.path for f in all_ll]),
                out = merged_ll.path,
            ),
            inputs = all_ll,
            outputs = [merged_ll],
            mnemonic = "VelaTestLlvmLink",
            progress_message = "LTO link %d modules for %s" % (len(all_ll), basename),
        )

        # Step 2b: opt -O2 (inlining + full middle-end optimization)
        opt_ll = ctx.actions.declare_file(basename + "_opt.ll")
        ctx.actions.run_shell(
            command = "{opt} -O2 -S {input} -o {out}".format(
                opt = llvm.opt,
                input = merged_ll.path,
                out = opt_ll.path,
            ),
            inputs = [merged_ll],
            outputs = [opt_ll],
            mnemonic = "VelaTestOpt",
            progress_message = "LTO opt -O2 %s" % basename,
        )

        # Step 2c: llc -O2 → .o
        llc_cmd = "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
            llc = llvm.llc,
            triple = triple_flag,
            out = obj_out.path,
            input = opt_ll.path,
        )
        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + LLC_TIMEOUT + llc_cmd,
            inputs = [opt_ll],
            outputs = [obj_out],
            mnemonic = "VelaTestLlcOpt",
            progress_message = "LTO LLC %s" % basename,
        )
    else:
        # Default: per-file LLC (no cross-module optimization)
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
            mnemonic = "VelaTestLlc",
            progress_message = "Test LLC %s" % basename,
        )

    # Step 3: link → executable
    exe_out = ctx.actions.declare_file(basename + "_bin")
    link_cmd_parts = [llvm.clang, "-o", exe_out.path]

    # Collect runtime object files
    runtime_objs = []
    for rt in ctx.attr.runtime:
        runtime_objs.extend(rt[DefaultInfo].files.to_list())

    # If llvm_libs is specified, link against real LLVM libraries (no unresolved symbols).
    # Otherwise use the permissive mode that allows undefined LLVM-C symbols.
    if ctx.attr.llvm_libs:
        for comp in ctx.attr.llvm_libs:
            for ch in comp.elems():
                if not (ch.isalpha() or ch.isdigit() or ch == "-"):
                    fail("llvm_libs component %r contains invalid character %r" % (comp, ch))
        link_cmd_parts.append("$_VELA_GROUP_START")
        link_cmd_parts.append(obj_out.path)
        link_cmd_parts.extend([obj.path for obj in runtime_objs])
        link_cmd_parts.append("$_VELA_GROUP_END")
        llvm_flags = "$({llvm_config} --ldflags --libs {components} --system-libs)".format(
            llvm_config = llvm.llvm_config,
            components = " ".join(ctx.attr.llvm_libs),
        )
        link_cmd_parts.append(llvm_flags)
        link_detect = \
            'if [ "$(uname)" = "Darwin" ]; then ' + \
            '_VELA_GROUP_START="" _VELA_GROUP_END=""; ' + \
            'else ' + \
            '_VELA_GROUP_START="-Wl,--start-group" _VELA_GROUP_END="-Wl,--end-group"; ' + \
            'fi; '
    else:
        # Platform-specific linker flags for test binaries:
        # macOS: -Wl,-undefined,dynamic_lookup (allow unresolved LLVM-C symbols)
        # Linux: -Wl,--start-group/--end-group (rescan archives for circular deps)
        link_cmd_parts.append("$_VELA_GROUP_START")
        link_cmd_parts.append(obj_out.path)
        link_cmd_parts.extend([obj.path for obj in runtime_objs])
        link_cmd_parts.append("$_VELA_GROUP_END")
        link_cmd_parts.append("$_VELA_CROSS_FLAGS")
        link_cmd_parts.append("$_VELA_LINK_FLAGS")
        link_detect = \
            'if [ "$(uname)" = "Darwin" ]; then ' + \
            '_VELA_GROUP_START="" _VELA_GROUP_END="" ' + \
            '_VELA_LINK_FLAGS="-Wl,-undefined,dynamic_lookup"; ' + \
            'else ' + \
            '_VELA_GROUP_START="-Wl,--start-group" _VELA_GROUP_END="-Wl,--end-group" ' + \
            '_VELA_LINK_FLAGS="-Wl,--unresolved-symbols=ignore-in-object-files -Wl,--gc-sections ' + ("-no-pie" if llvm.target_triple and "x86_64" in llvm.target_triple else "") + '"; ' + \
            'fi; ' + \
            'if [ -n "${VELA_CROSS_TARGET:-}" ]; then ' + \
            '_VELA_CROSS_FLAGS="--target=$VELA_CROSS_TARGET --sysroot=${VELA_CROSS_SYSROOT:-} -fuse-ld=lld"; ' + \
            'else _VELA_CROSS_FLAGS=""; fi; '

    # Append extra linker flags (e.g., -L/path -llib for FFI benchmarks)
    for opt in ctx.attr.linkopts:
        link_cmd_parts.append(opt)

    ctx.actions.run_shell(
        command = link_detect + LINK_TIMEOUT + " ".join(link_cmd_parts),
        inputs = [obj_out] + runtime_objs,
        outputs = [exe_out],
        # NOTE: Needed for system linker access (same as vela_ll_binary).
        # Deferred to D6: hermetic toolchain resolution.
        use_default_shell_env = True,
        mnemonic = "VelaTestLink",
        progress_message = "Test link %s" % basename,
    )

    # Step 4: test runner script — runs exe and checks output or exit code
    runner = ctx.actions.declare_file(basename + "_runner.sh")

    # If a tool binary is specified, export its path as VELA_TOOL_BIN so the
    # test can spawn it as a subprocess (e.g., velac2 for mod build e2e tests).
    tool_export = ""
    tool_files = []
    if ctx.attr.tool:
        tool_file = ctx.file.tool
        tool_files = [tool_file]
        tool_export = 'export VELA_TOOL_BIN="$PWD/{path}"\n'.format(path = tool_file.short_path)

    ctx.actions.write(
        output = runner,
        content = """\
#!/bin/bash
set -euo pipefail

SRC="{src}"
EXE="{exe}"
{tool_export}
# Memory limit: prevent compiled test binary from consuming all system RAM.
{test_memlimit}

# Resolve timeout command (portable: Linux `timeout`, macOS `gtimeout`)
{test_timeout_resolve}

# Extract expected output from EXPECT comments
EXPECTED=$(grep '// EXPECT:' "$SRC" | sed 's/.*EXPECT: //' || true)

# Check if this is an exit-code test (// EXPECT: exit:N)
if echo "$EXPECTED" | grep -q '^exit:'; then
    EXPECTED_EXIT=$(echo "$EXPECTED" | sed 's/exit://')
    set +e
    ACTUAL_OUTPUT=$($_VELA_TMOUT "$EXE" 2>&1)
    ACTUAL_EXIT=$?
    set -e
    # Print program output (visible for benchmarks, diagnostics)
    if [ -n "$ACTUAL_OUTPUT" ]; then
        echo "$ACTUAL_OUTPUT"
    fi
    # Exit 124 = timeout killed the process (stuck test)
    if [ "$ACTUAL_EXIT" -eq 124 ]; then
        echo "FAIL: {name} (timed out — possible infinite loop)"
        exit 1
    fi
    if [ "$ACTUAL_EXIT" = "$EXPECTED_EXIT" ]; then
        echo "PASS: {name}"
        exit 0
    else
        echo "FAIL: {name}"
        echo "Expected exit code: $EXPECTED_EXIT"
        echo "Actual exit code: $ACTUAL_EXIT"
        exit 1
    fi
else
    set +e
    ACTUAL=$($_VELA_TMOUT "$EXE" 2>&1)
    ACTUAL_EXIT=$?
    set -e
    if [ "$ACTUAL_EXIT" -eq 124 ]; then
        echo "FAIL: {name} (timed out — possible infinite loop)"
        exit 1
    fi
    if [ "$EXPECTED" = "$ACTUAL" ]; then
        echo "PASS: {name}"
        exit 0
    else
        echo "FAIL: {name}"
        echo "Expected:"
        echo "$EXPECTED"
        echo "Actual:"
        echo "$ACTUAL"
        exit 1
    fi
fi
""".format(
            src = src.short_path,
            exe = exe_out.short_path,
            name = ctx.attr.name,
            tool_export = tool_export,
            test_memlimit = TEST_MEMLIMIT,
            test_timeout_resolve = TEST_TIMEOUT_RESOLVE,
        ),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [src, exe_out] + tool_files)

    return [DefaultInfo(
        executable = runner,
        runfiles = runfiles,
    )]

vela_test = rule(
    implementation = _vela_test_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela test source file",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary",
        ),
        "runtime": attr.label_list(
            default = [],
            doc = "Runtime object files to link with",
        ),
        "compiler_flags": attr.string_list(
            default = [],
            doc = "Extra flags to pass to the compiler (e.g., --typed-abi)",
        ),
        "llvm_libs": attr.string_list(
            default = [],
            doc = "LLVM library components to link (e.g., ['core', 'target']). When set, resolves all LLVM symbols.",
        ),
        "data": attr.label_list(
            default = [],
            allow_files = True,
            doc = "Additional data files needed at compile time (e.g., .velaconfig)",
        ),
        "linkopts": attr.string_list(
            default = [],
            doc = "Extra linker flags (e.g., -L/path -llib for FFI library linking)",
        ),
        "tool": attr.label(
            default = None,
            allow_single_file = True,
            executable = True,
            cfg = "target",
            doc = "Optional tool binary available at test runtime as $VELA_TOOL_BIN (e.g., velac2 for e2e mod build tests)",
        ),
        "optimize": attr.bool(
            default = False,
            doc = "Enable whole-program LTO (llvm-link + opt -O2). Merges test .ll with lto_sources for cross-module inlining.",
        ),
        "lto_sources": attr.label_list(
            default = [],
            allow_files = [".ll"],
            doc = "LLVM IR files to merge with test .ll when optimize=True (enables cross-module inlining)",
        ),
    },
    test = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)

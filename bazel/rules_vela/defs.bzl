# Vela build rules for Bazel
#
# vela_compile: .vl → .ll (compile Vela source to LLVM IR)
# llc_object:   .ll → .o  (compile LLVM IR to object file)
# vela_library:  collection of .vl sources → .ll outputs
# vela_binary:  .o files → linked executable
#
# NOTE: LLVM tools are referenced as host paths (strings), not Bazel File
# inputs. This is a known hermeticity limitation when using system LLVM.
# A fully hermetic LLVM toolchain (with File targets) is deferred to D6.
#
# Bootstrap features (ported from build.sh):
# - Retry logic: max_retries attr for non-deterministic compilers
# - Fallback: fallback_compiler attr for bootstrap recovery
# - Seed IR: handled by Bazel action cache (no custom rule needed)

load("//bazel/toolchains/llvm:defs.bzl", "LlvmToolchainInfo", "get_llvm_toolchain")
load("//bazel/rules_vela:limits.bzl", "COMPILE_MEMLIMIT", "COMPILE_STACKLIMIT", "COMPILE_TIMEOUT_RESOLVE", "LINK_MEMLIMIT", "LINK_TIMEOUT", "LLC_TIMEOUT")
load("//bazel/rules_vela:bootstrap_target_isolation.bzl", "reject_cross_target_flag_for_bootstrap_compiler")
load("//bazel/rules_vela:manifest_helpers.bzl", "AWK_FUNC_TYPES_EXTRACTOR")

# ============================================================
# Provider: outputs from a Vela compilation
# ============================================================

VelaInfo = provider(
    "Information about compiled Vela sources",
    fields = {
        "ll_files": "depset of .ll files produced by compilation",
        "source_files": "depset of original .vl source files",
        "vlmeta_files": "depset of .vlmeta interface metadata files (P-LIVE-050 Phase 5d). Empty unless the producing rule was built with emit_meta=True.",
    },
)

# ============================================================
# P-LIVE-050 Phase 5e.3 — flag hygiene
# ============================================================
#
# `--p050-nonfatal` demotes single-file P-LIVE-050 codegen errors to
# warnings (see bootstrap/stage2/src/main.vl::p050_nonfatal). It is
# scaffolding for the chicken-and-egg of the two-pass .vlmeta pipeline
# (pass 1 PRODUCES the metas pass 2 consumes; pass 1 cannot be fatal
# on cross-file references that don't exist yet).
#
# Only TWO callers in this build system are allowed to set it:
#   1. `_vela_library_impl` pass-1 (when emit_meta=True)
#   2. `_vela_runtime_header_meta_impl`
# Anything else (user `compiler_flags=[...]`, test rules, scripts) that
# tries to slip the flag through would silently mask real cross-module
# bugs in production builds. Reject at analysis time with a hard fail.

def _reject_p050_nonfatal(target_name, compiler_flags):
    # Elements are eventually concatenated into an unquoted shell command,
    # so any shell whitespace (space, tab, newline) or quote can split a
    # single starlark string into multiple argv tokens. Substring-scan
    # each element after stripping quote characters: the flag name is
    # unique enough that a substring match is a sufficient witness.
    for raw in compiler_flags:
        stripped = raw.replace("'", " ").replace("\"", " ").replace("\t", " ").replace("\n", " ")
        for f in stripped.split(" "):
            if f == "--p050-nonfatal" or f.startswith("--p050-nonfatal="):
                fail(
                    "{name}: --p050-nonfatal is reserved for the .vlmeta two-pass ".format(name = target_name) +
                    "pipeline (see bazel/rules_vela/defs.bzl) and must not appear " +
                    "in user-supplied compiler_flags. If you have a legitimate " +
                    "case for relaxing P-LIVE-050 fatality, file a pitfall entry " +
                    "or use emit_meta=True on vela_library.",
                )

# TD-OPT-05e phase 2b — the reverse direction of the crt0 guard in
# bazel/rules_vela/bootstrap_target_isolation.bzl. `compiler_flags` is a
# free-form string list, so a host-artifact target compiled by the velac1-built
# bridge compiler could slip `--target <triple>` through it. The bridge's Pass 1c
# signature table has no bare-metal guard and structurally cannot have one, so
# that would put host runtime declarations into IR for another architecture.
# Same shape and same shell-splitting caveat as _reject_p050_nonfatal above; the
# reasoning and the measured crt0 signature split are in that .bzl file, which is
# the canonical statement -- do not re-derive it here.
#
# Applies to the three rules in THIS FILE that take both a `compiler` and
# `compiler_flags`: vela_compile, vela_library, vela_project. It is NOT the whole
# set -- `vela_ir_test`, `vela_test` and `vela_multi_test` have the same pair and
# are hooked in their own .bzl files; the census is in
# bootstrap_target_isolation.bzl and an earlier revision of it wrongly said
# "three". `//bootstrap/stage2:velac2` is unaffected and must be: passing it
# `--target` is exactly what vela_qemu_test, t338_cross_compile and the six
# `--target`-carrying vela_ir_test targets do.

def _reject_cross_target(ctx):
    # `compiler` is mandatory = True on all three rules that call this
    # (vela_compile, vela_library, vela_project), so no None branch is needed
    # here -- unlike ir_test.bzl's, where the attribute has no `mandatory`.
    reject_cross_target_flag_for_bootstrap_compiler(
        ctx.label.name,
        ctx.attr.compiler.label,
        ctx.attr.compiler_flags,
    )

# ============================================================
# Compile command generator (shared by vela_compile + vela_library)
# ============================================================

def _compile_command(compiler_path, src_path, out_path, max_retries, fallback_path = None, func_types_path = None, struct_types_path = None, enum_types_path = None, extra_flags = "", emit_meta_dir = None, dep_meta_paths = None):
    """Generate shell command with retry loop and optional fallback."""
    ft_flag = ""
    fb_ft_flag = ""
    if func_types_path:
        ft_flag = " --func-types " + func_types_path
        fb_ft_flag = ft_flag
    # P-LIVE-050 Phase 1: cross-module struct field-type manifest. Only
    # passed when the consuming compiler supports the flag (velac2 post-Phase-1);
    # velac1 / velac2_frozen would treat the flag as an input file and fail.
    # Callers gate by setting struct_types only on velac2-driven targets.
    if struct_types_path:
        ft_flag = ft_flag + " --struct-types " + struct_types_path
        fb_ft_flag = fb_ft_flag + " --struct-types " + struct_types_path
    # P-LIVE-050 Phase 3 / 5: cross-module enum-payload-type manifest.
    # Mirrors struct_types; only velac2 post-Phase-3 accepts the flag.
    if enum_types_path:
        ft_flag = ft_flag + " --enum-types " + enum_types_path
        fb_ft_flag = fb_ft_flag + " --enum-types " + enum_types_path
    # P-LIVE-050 Phase 5d: per-file .vlmeta sidecar emission (pass 1)
    # and consumption (pass 2). Only velac2 post-Phase-5a/5b accepts these
    # flags; gated by emit_meta=True on the calling rule.
    if emit_meta_dir:
        ft_flag = ft_flag + " --emit-meta-dir " + emit_meta_dir
        fb_ft_flag = fb_ft_flag + " --emit-meta-dir " + emit_meta_dir
    if dep_meta_paths:
        for p in dep_meta_paths:
            ft_flag = ft_flag + " --dep-meta " + p
            fb_ft_flag = fb_ft_flag + " --dep-meta " + p
    if extra_flags:
        ft_flag = ft_flag + " " + extra_flags
        fb_ft_flag = fb_ft_flag + " " + extra_flags

    if max_retries <= 1 and not fallback_path:
        # Simple case: single attempt, no fallback
        # Resolve timeout once, then use in both try and retry branches
        cmd = "{compiler}{ft} {src} > {out}".format(
            compiler = compiler_path, ft = ft_flag, src = src_path, out = out_path,
        )
        return COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE + "$_VELA_TMOUT " + cmd + " 2>/dev/null || $_VELA_TMOUT " + cmd

    # Retry loop with optional fallback compiler
    # Resolve timeout command once at the top (resolver only, no trailing $cmd)
    parts = [
        COMPILE_MEMLIMIT[:-1],          # memory limit (trim trailing space)
        COMPILE_STACKLIMIT[:-1],        # stack limit (trim trailing space)
        COMPILE_TIMEOUT_RESOLVE[:-1],   # resolve _VELA_TMOUT (trim trailing space)
        "RETRIES=0; MAX={max}; OK=0;".format(max = max_retries),
        "while [ $RETRIES -lt $MAX ]; do",
        "  if $_VELA_TMOUT {compiler}{ft} {src} > {out} 2>/dev/null; then".format(
            compiler = compiler_path, ft = ft_flag, src = src_path, out = out_path,
        ),
        "    if [ -s {out} ] && grep -q '^define ' {out} 2>/dev/null; then OK=1; break; fi;".format(out = out_path),
        "  fi;",
        "  RETRIES=$((RETRIES + 1));",
        "done;",
    ]
    if fallback_path:
        parts.extend([
            'if [ $OK -eq 0 ]; then',
            '  $_VELA_TMOUT {fb}{ft} {src} > {out} 2>/dev/null || $_VELA_TMOUT {fb}{ft} {src} > {out};'.format(
                fb = fallback_path, ft = fb_ft_flag, src = src_path, out = out_path,
            ),
            "fi",
        ])
    else:
        parts.extend([
            'if [ $OK -eq 0 ]; then',
            '  $_VELA_TMOUT {compiler}{ft} {src} > {out};'.format(
                compiler = compiler_path, ft = ft_flag, src = src_path, out = out_path,
            ),
            "fi",
        ])
    return " ".join(parts)

# ============================================================
# vela_compile: single .vl → .ll
# ============================================================

def _vela_compile_impl(ctx):
    _reject_p050_nonfatal(ctx.label.name, ctx.attr.compiler_flags)
    _reject_cross_target(ctx)
    src = ctx.file.src
    compiler = ctx.file.compiler
    fallback = ctx.file.fallback_compiler if ctx.attr.fallback_compiler else None
    func_types = ctx.file.func_types if ctx.attr.func_types else None
    struct_types = ctx.file.struct_types if ctx.attr.struct_types else None
    enum_types = ctx.file.enum_types if ctx.attr.enum_types else None

    basename = src.basename.replace(".vl", "")
    ll_out = ctx.actions.declare_file(basename + ".ll")

    inputs = [src, compiler]
    fb_path = None
    ft_path = None
    st_path = None
    et_path = None
    if fallback:
        inputs.append(fallback)
        fb_path = fallback.path
    if func_types:
        inputs.append(func_types)
        ft_path = func_types.path
    if struct_types:
        inputs.append(struct_types)
        st_path = struct_types.path
    if enum_types:
        inputs.append(enum_types)
        et_path = enum_types.path

    cmd = _compile_command(
        compiler.path, src.path, ll_out.path,
        ctx.attr.max_retries, fb_path, ft_path, st_path, et_path,
        extra_flags = " ".join(ctx.attr.compiler_flags),
    )

    ctx.actions.run_shell(
        command = cmd,
        inputs = inputs,
        outputs = [ll_out],
        mnemonic = "VelaCompile",
        progress_message = "Compiling %s" % src.short_path,
    )

    return [
        DefaultInfo(files = depset([ll_out])),
        VelaInfo(
            ll_files = depset([ll_out]),
            source_files = depset([src]),
            vlmeta_files = depset(),
        ),
    ]

vela_compile = rule(
    implementation = _vela_compile_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "Vela source file (.vl)",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary (velac0, velac1, or velac2)",
        ),
        "fallback_compiler": attr.label(
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Fallback compiler if primary fails after retries",
        ),
        "max_retries": attr.int(
            default = 1,
            doc = "Max compilation attempts before fallback (1 = no retry)",
        ),
        "func_types": attr.label(
            allow_single_file = [".tsv"],
            doc = "Function types manifest (.tsv) for velac0 cross-module resolution",
        ),
        "struct_types": attr.label(
            allow_single_file = [".tsv"],
            doc = "Struct field-types manifest (.tsv) for velac2 cross-module field-access (P-LIVE-050 Phase 1). Only honored by velac2 post-Phase-1; do not set for velac1/velac2_frozen.",
        ),
        "enum_types": attr.label(
            allow_single_file = [".tsv"],
            doc = "Enum payload-types manifest (.tsv) for velac2 cross-module enum-match (P-LIVE-050 Phase 3). Only honored by velac2 post-Phase-3.",
        ),
        "compiler_flags": attr.string_list(
            default = [],
            doc = "Extra flags to pass to the compiler (e.g., --typed-abi)",
        ),
    },
)
# vela_library: multiple .vl → .ll files
# ============================================================

def _mangle_meta_basename(src_path):
    """Mirror make_meta_path() in bootstrap/stage2/src/module/project.vl:
    slashes -> underscores, .vl -> .vlmeta."""
    safe = src_path.replace("/", "_")
    if safe.endswith(".vl"):
        safe = safe[:-3] + ".vlmeta"
    return safe

def _vela_library_impl(ctx):
    _reject_p050_nonfatal(ctx.label.name, ctx.attr.compiler_flags)
    _reject_cross_target(ctx)
    compiler = ctx.file.compiler
    fallback = ctx.file.fallback_compiler if ctx.attr.fallback_compiler else None
    func_types = ctx.file.func_types if ctx.attr.func_types else None
    struct_types = ctx.file.struct_types if ctx.attr.struct_types else None
    enum_types = ctx.file.enum_types if ctx.attr.enum_types else None
    emit_meta = ctx.attr.emit_meta
    target_prefix = ctx.attr.name

    # P-LIVE-050 Phase 5d: when emit_meta=True, do a two-pass build.
    # Pass 1: each src compiled with --emit-meta-dir to produce .vlmeta sidecars
    #         (the .ll output is real but discarded — only metadata matters).
    # Pass 2: each src recompiled with --dep-meta for ALL sibling .vlmeta files
    #         + runtime_meta inputs + transitive dep VelaInfo.vlmeta_files.
    # The final .ll is the pass-2 output. This eliminates cross-file silent
    # miscompiles (P-LIVE-048) by giving each compile full Vela-source-level
    # type info for all callees.

    # Collect runtime header .vlmeta inputs (pre-built)
    runtime_meta_files = []
    for rm in ctx.attr.runtime_meta:
        runtime_meta_files.extend(rm.files.to_list())

    # Collect transitive .vlmeta from deps
    transitive_meta = []
    for dep in ctx.attr.deps:
        if VelaInfo in dep:
            transitive_meta.append(dep[VelaInfo].vlmeta_files)

    # ---- Pass 1: produce .vlmeta sidecars (only when emit_meta=True) ----
    pass1_meta_files = []
    if emit_meta:
        meta_dir_root = target_prefix + "/_vlmeta_pass1"
        for src in ctx.files.srcs:
            basename = src.basename.replace(".vl", "")
            prefix = src.short_path.replace(src.basename, "").replace("/", "_").rstrip("_")
            if prefix:
                p1_ll_name = target_prefix + "/_pass1/" + prefix + "_" + basename + ".ll"
            else:
                p1_ll_name = target_prefix + "/_pass1/" + basename + ".ll"
            p1_ll = ctx.actions.declare_file(p1_ll_name)

            meta_basename = _mangle_meta_basename(src.path)
            p1_meta = ctx.actions.declare_file(meta_dir_root + "/" + meta_basename)
            # The compiler computes the meta path itself from --emit-meta-dir
            # and src.path (via make_meta_path); declare_file must match.
            meta_dir_path = p1_meta.dirname

            inputs = [src, compiler]
            fb_path = None
            if fallback:
                inputs.append(fallback)
                fb_path = fallback.path

            cmd = _compile_command(
                compiler.path, src.path, p1_ll.path,
                ctx.attr.max_retries, fb_path,
                # Pass 1 has no dep-meta yet, so cross-file struct/enum
                # field accesses cannot be resolved — but those are exactly
                # the sites that pass-2 (with full dep-meta) WILL fix.
                # --p050-nonfatal demotes them to warnings here so pass 1
                # can still emit a usable .vlmeta sidecar.
                extra_flags = (" ".join(ctx.attr.compiler_flags) + " --p050-nonfatal").strip(),
                emit_meta_dir = meta_dir_path,
            )
            # Wrap so .vlmeta file is also declared as an output (Bazel needs
            # every produced file declared). The compiler writes it as a
            # side-effect of --emit-meta-dir.
            ctx.actions.run_shell(
                command = "mkdir -p {d} && {cmd}".format(d = meta_dir_path, cmd = cmd),
                inputs = inputs,
                outputs = [p1_ll, p1_meta],
                mnemonic = "VelaCompilePass1Meta",
                progress_message = "Pass-1 (meta) %s" % src.short_path,
            )
            pass1_meta_files.append(p1_meta)

    # ---- Pass 2 (or single-pass when emit_meta=False) ----
    ll_files = []
    # Build the dep-meta list once (constant per target): pass-1 own metas +
    # runtime metas + transitive dep metas. Order: own first so local symbols
    # win over deps (matches manifest_meta loader's back-to-front lookup).
    dep_meta_list = []
    if emit_meta:
        dep_meta_list = list(pass1_meta_files) + list(runtime_meta_files)
        # Add transitive dep metas. depset iteration is fine here since we
        # only need paths (no ordering semantics required by the loader).
        for d in transitive_meta:
            dep_meta_list = dep_meta_list + d.to_list()

    for src in ctx.files.srcs:
        basename = src.basename.replace(".vl", "")
        prefix = src.short_path.replace(src.basename, "").replace("/", "_").rstrip("_")
        if prefix:
            out_name = target_prefix + "/" + prefix + "_" + basename + ".ll"
        else:
            out_name = target_prefix + "/" + basename + ".ll"

        ll_out = ctx.actions.declare_file(out_name)

        inputs = [src, compiler]
        fb_path = None
        ft_path = None
        st_path = None
        et_path = None
        if fallback:
            inputs.append(fallback)
            fb_path = fallback.path
        if func_types:
            inputs.append(func_types)
            ft_path = func_types.path
        if struct_types:
            inputs.append(struct_types)
            st_path = struct_types.path
        if enum_types:
            inputs.append(enum_types)
            et_path = enum_types.path

        dm_paths = None
        if emit_meta and dep_meta_list:
            dm_paths = [m.path for m in dep_meta_list]
            inputs = inputs + dep_meta_list

        cmd = _compile_command(
            compiler.path, src.path, ll_out.path,
            ctx.attr.max_retries, fb_path, ft_path, st_path, et_path,
            extra_flags = " ".join(ctx.attr.compiler_flags),
            dep_meta_paths = dm_paths,
        )

        ctx.actions.run_shell(
            command = cmd,
            inputs = inputs,
            outputs = [ll_out],
            mnemonic = "VelaCompilePass2" if emit_meta else "VelaCompile",
            progress_message = ("Pass-2 " if emit_meta else "Compiling ") + src.short_path,
        )

        ll_files.append(ll_out)

    # Collect transitive .ll files from deps
    transitive = []
    for dep in ctx.attr.deps:
        if VelaInfo in dep:
            transitive.append(dep[VelaInfo].ll_files)

    all_ll = depset(ll_files, transitive = transitive)
    all_meta = depset(pass1_meta_files, transitive = transitive_meta)

    return [
        DefaultInfo(files = all_ll),
        VelaInfo(
            ll_files = all_ll,
            source_files = depset(ctx.files.srcs),
            vlmeta_files = all_meta,
        ),
    ]

vela_library = rule(
    implementation = _vela_library_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            allow_files = [".vl"],
            doc = "Vela source files (.vl)",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary",
        ),
        "fallback_compiler": attr.label(
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Fallback compiler if primary fails after retries",
        ),
        "max_retries": attr.int(
            default = 1,
            doc = "Max compilation attempts before fallback (1 = no retry)",
        ),
        "func_types": attr.label(
            allow_single_file = [".tsv"],
            doc = "Function types manifest (.tsv) for velac0 cross-module resolution",
        ),
        "struct_types": attr.label(
            allow_single_file = [".tsv"],
            doc = "Struct field-types manifest (.tsv) for velac2 cross-module field-access (P-LIVE-050 Phase 1).",
        ),
        "enum_types": attr.label(
            allow_single_file = [".tsv"],
            doc = "Enum payload-types manifest (.tsv) for velac2 cross-module enum-match (P-LIVE-050 Phase 3).",
        ),
        "emit_meta": attr.bool(
            default = False,
            doc = "P-LIVE-050 Phase 5d: when True, do a two-pass build (pass 1 emits .vlmeta sidecars; pass 2 recompiles with --dep-meta for all sibling/runtime/dep metas). Requires a compiler that supports --emit-meta-dir and --dep-meta (velac2 post-Phase-5a/5b).",
        ),
        "runtime_meta": attr.label_list(
            allow_files = [".vlmeta"],
            doc = "Pre-built runtime header .vlmeta files (e.g., from vela_runtime_header_meta) to forward via --dep-meta in pass 2. Only consulted when emit_meta=True.",
        ),
        "deps": attr.label_list(
            providers = [VelaInfo],
            doc = "Dependent vela_library targets",
        ),
        "compiler_flags": attr.string_list(
            default = [],
            doc = "Extra flags to pass to the compiler (e.g., --typed-abi)",
        ),
    },
)

# ============================================================
# llc_object: .ll → .o
# ============================================================

def _llc_object_impl(ctx):
    src = ctx.file.src
    llvm = get_llvm_toolchain(ctx)

    basename = src.basename.replace(".ll", "")
    obj_out = ctx.actions.declare_file(basename + ".o")

    args = ["-filetype=obj", "-O2"]
    triple = ctx.attr.target_triple or llvm.target_triple
    if triple:
        args.append("-mtriple=" + triple)
    args.extend(ctx.attr.extra_flags)
    args.extend(["-o", obj_out.path, src.path])

    ctx.actions.run_shell(
        command = LLC_TIMEOUT + "{llc} {args}".format(
            llc = llvm.llc,
            args = " ".join(args),
        ),
        inputs = [src],
        outputs = [obj_out],
        mnemonic = "LlcCompile",
        progress_message = "LLC %s → %s" % (src.short_path, obj_out.short_path),
    )

    return [DefaultInfo(files = depset([obj_out]))]

llc_object = rule(
    implementation = _llc_object_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".ll"],
            doc = "LLVM IR file (.ll)",
        ),
        "target_triple": attr.string(
            default = "",
            doc = "Target triple for LLC (e.g., aarch64-apple-darwin)",
        ),
        "extra_flags": attr.string_list(
            default = [],
            doc = "Additional LLC flags",
        ),
    },
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)

# ============================================================
# vela_binary: link .o files into executable
# ============================================================

def _vela_binary_impl(ctx):
    llvm = get_llvm_toolchain(ctx)
    output = ctx.actions.declare_file(ctx.attr.name)

    objects = []
    for obj in ctx.attr.objects:
        objects.extend(obj[DefaultInfo].files.to_list())

    args = ["-o", output.path]
    args.extend(ctx.attr.linker_flags)
    args.extend([obj.path for obj in objects])

    ctx.actions.run_shell(
        command = "{clang} {args}".format(
            clang = llvm.clang,
            args = " ".join(args),
        ),
        inputs = objects,
        outputs = [output],
        mnemonic = "VelaLink",
        progress_message = "Linking %s" % output.short_path,
    )

    return [DefaultInfo(
        files = depset([output]),
        executable = output,
    )]

vela_binary = rule(
    implementation = _vela_binary_impl,
    attrs = {
        "objects": attr.label_list(
            mandatory = True,
            doc = "Object file targets to link",
        ),
        "linker_flags": attr.string_list(
            default = [],
            doc = "Additional linker flags (e.g., -lc, -lm)",
        ),
    },
    executable = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)

# ============================================================
# vela_ll_binary: .ll files → .o → linked executable
# Convenience rule for when you have a set of .ll files
# (e.g., from vela_inject_declarations) and want a binary.
# ============================================================

def _vela_ll_binary_impl(ctx):
    llvm = get_llvm_toolchain(ctx)

    # Collect all .ll files from srcs
    ll_files = []
    for src in ctx.attr.srcs:
        ll_files.extend(src[DefaultInfo].files.to_list())

    # Compile each .ll → .o
    obj_files = []
    obj_prefix = ctx.attr.name + "_obj"
    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""
    for ll in ll_files:
        safe_name = ll.short_path.replace("/", "_").replace(".ll", ".o")
        obj = ctx.actions.declare_file(obj_prefix + "/" + safe_name)

        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + LLC_TIMEOUT + "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
                llc = llvm.llc,
                triple = triple_flag,
                out = obj.path,
                input = ll.path,
            ),
            inputs = [ll],
            outputs = [obj],
            mnemonic = "LlcCompile",
            progress_message = "LLC %s" % ll.short_path,
        )
        obj_files.append(obj)

    # Link all .o files
    output = ctx.actions.declare_file(ctx.attr.name)
    link_args = ["-o", output.path]
    # On x86-64 Linux under QEMU, Go produces non-PIC objects that fail
    # PIE linking (R_X86_64_32S). Add -no-pie when target is x86_64.
    if llvm.target_triple and "x86_64" in llvm.target_triple:
        link_args.append("-no-pie")
    link_args.extend(ctx.attr.linker_flags)
    link_args.extend([obj.path for obj in obj_files])

    # If llvm_libs requested, append llvm-config flags via shell expansion.
    # Component names are validated: only alphanumeric + hyphen allowed.
    if ctx.attr.llvm_libs:
        for comp in ctx.attr.llvm_libs:
            for ch in comp.elems():
                if not (ch.isalpha() or ch.isdigit() or ch == "-"):
                    fail("llvm_libs component %r contains invalid character %r" % (comp, ch))
        link_cmd = "{clang} ${{VELA_CROSS_TARGET:+--target=$VELA_CROSS_TARGET --sysroot=$VELA_CROSS_SYSROOT -fuse-ld=lld}} {args} $({llvm_config} --ldflags --libs {components} --system-libs || {{ echo 'ERROR: llvm-config failed' >&2; false; }})".format(
            clang = llvm.clang,
            args = " ".join(link_args),
            llvm_config = llvm.llvm_config,
            components = " ".join(ctx.attr.llvm_libs),
        )
    else:
        link_cmd = "{clang} ${{VELA_CROSS_TARGET:+--target=$VELA_CROSS_TARGET --sysroot=$VELA_CROSS_SYSROOT -fuse-ld=lld}} {args}".format(
            clang = llvm.clang,
            args = " ".join(link_args),
        )

    ctx.actions.run_shell(
        command = LINK_MEMLIMIT + LINK_TIMEOUT + link_cmd,
        inputs = obj_files,
        outputs = [output],
        # NOTE: use_default_shell_env required because Homebrew clang needs
        # the system linker (/usr/bin/ld) which isn't visible in Bazel's
        # sandbox by default. Deferred to D6: hermetic toolchain resolution.
        use_default_shell_env = True,
        mnemonic = "VelaLink",
        progress_message = "Linking %s (%d objects)" % (output.short_path, len(obj_files)),
    )

    return [DefaultInfo(
        files = depset([output]),
        executable = output,
    )]

vela_ll_binary = rule(
    implementation = _vela_ll_binary_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            doc = ".ll file targets (from vela_inject_declarations, vela_library, etc.)",
        ),
        "linker_flags": attr.string_list(
            default = ["-lc"],
            doc = "Linker flags (default: -lc)",
        ),
        "llvm_libs": attr.string_list(
            default = [],
            doc = "LLVM library components to link via llvm-config (e.g., ['core', 'target', 'analysis'])",
        ),
    },
    executable = True,
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)

# ============================================================
# vela_archive: .ll files → static library (.a)
# Compiles each .ll to .o, then archives into .a
# Used for test linking against stage2 objects
# ============================================================

def _vela_archive_impl(ctx):
    llvm = get_llvm_toolchain(ctx)

    ll_files = []
    for src in ctx.attr.srcs:
        ll_files.extend(src[DefaultInfo].files.to_list())

    # Filter excluded files
    filtered_ll = []
    for ll in ll_files:
        skip = False
        for pattern in ctx.attr.exclude:
            if pattern in ll.short_path:
                skip = True
                break
        if not skip:
            filtered_ll.append(ll)

    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""

    # Whole-program optimization path: llvm-link → opt → llc → archive
    if ctx.attr.optimize and llvm.llvm_link and llvm.opt:
        if not filtered_ll:
            fail("vela_archive %s: no .ll files remain after exclusion" % ctx.attr.name)

        merged_ll = ctx.actions.declare_file(ctx.attr.name + "_merged.ll")
        ctx.actions.run_shell(
            command = "{llvm_link} -S {inputs} -o {out}".format(
                llvm_link = llvm.llvm_link,
                inputs = " ".join([ll.path for ll in filtered_ll]),
                out = merged_ll.path,
            ),
            inputs = filtered_ll,
            outputs = [merged_ll],
            mnemonic = "LlvmLink",
            progress_message = "Linking %d modules for %s" % (len(filtered_ll), ctx.attr.name),
        )

        opt_ll = ctx.actions.declare_file(ctx.attr.name + "_opt.ll")
        ctx.actions.run_shell(
            command = "{opt} -O2 -S {input} -o {out}".format(
                opt = llvm.opt,
                input = merged_ll.path,
                out = opt_ll.path,
            ),
            inputs = [merged_ll],
            outputs = [opt_ll],
            mnemonic = "LlvmOpt",
            progress_message = "Optimizing (O2 + inlining) %s" % ctx.attr.name,
        )

        obj = ctx.actions.declare_file(ctx.attr.name + "_opt.o")
        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + LLC_TIMEOUT + "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
                llc = llvm.llc,
                triple = triple_flag,
                out = obj.path,
                input = opt_ll.path,
            ),
            inputs = [opt_ll],
            outputs = [obj],
            mnemonic = "LlcOptObj",
            progress_message = "LLC (optimized) %s" % ctx.attr.name,
        )

        output = ctx.actions.declare_file(ctx.attr.name + ".a")
        ctx.actions.run_shell(
            command = "{ar} rcs {out} {obj}".format(
                ar = llvm.ar,
                out = output.path,
                obj = obj.path,
            ),
            inputs = [obj],
            outputs = [output],
            mnemonic = "VelaArchiveOpt",
            progress_message = "Archiving (optimized) %s" % output.short_path,
        )
        return [DefaultInfo(files = depset([output]))]

    # Per-file compilation path (default)
    obj_files = []
    for ll in filtered_ll:
        safe_name = ll.short_path.replace("/", "_").replace(".ll", ".o")
        obj = ctx.actions.declare_file(ctx.attr.name + "_obj/" + safe_name)
        ctx.actions.run_shell(
            command = COMPILE_MEMLIMIT + LLC_TIMEOUT + "{llc} -filetype=obj -O2 {triple}-o {out} {input}".format(
                llc = llvm.llc,
                triple = triple_flag,
                out = obj.path,
                input = ll.path,
            ),
            inputs = [ll],
            outputs = [obj],
            mnemonic = "LlcArchiveObj",
            progress_message = "Archive LLC %s" % ll.short_path,
        )
        obj_files.append(obj)

    output = ctx.actions.declare_file(ctx.attr.name + ".a")
    ctx.actions.run_shell(
        command = "{ar} rcs {out} {objs}".format(
            ar = llvm.ar,
            out = output.path,
            objs = " ".join([obj.path for obj in obj_files]),
        ),
        inputs = obj_files,
        outputs = [output],
        mnemonic = "VelaArchive",
        progress_message = "Archiving %s (%d objects)" % (output.short_path, len(obj_files)),
    )

    return [DefaultInfo(files = depset([output]))]

vela_archive = rule(
    implementation = _vela_archive_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            allow_files = [".ll"],
            doc = ".ll file targets to compile and archive",
        ),
        "exclude": attr.string_list(
            default = [],
            doc = "Patterns to exclude from archive (matched against short_path)",
        ),
        "optimize": attr.bool(
            default = False,
            doc = "Enable whole-program optimization (llvm-link + opt -O2 + inlining)",
        ),
    },
    toolchains = ["//bazel/toolchains/llvm:toolchain_type"],
)

# ============================================================
# vela_func_types_manifest: extract typed function signatures
# from .ll files into a TSV manifest for cross-module resolution.
# Format: fn_name<TAB>ret_type<TAB>p0_type<TAB>p1_type...
# ============================================================

def _vela_func_types_manifest_impl(ctx):
    ll_files = []
    for src in ctx.attr.srcs:
        ll_files.extend(src[DefaultInfo].files.to_list())

    output = ctx.actions.declare_file(ctx.attr.name + ".tsv")

    # Write awk script to a temp file to avoid shell escaping issues
    awk_file = ctx.actions.declare_file(ctx.attr.name + "_extract.awk")
    ctx.actions.write(
        output = awk_file,
        content = """/^define / && !/^define internal / {
    line = $0
    sub(/^define[ \\t]+/, "", line)
    sub(/^linkonce_odr[ \\t]+/, "", line)
    sub(/^weak_odr[ \\t]+/, "", line)
    sub(/^external[ \\t]+/, "", line)
    sub(/^available_externally[ \\t]+/, "", line)
    sub(/^common[ \\t]+/, "", line)
    if (match(line, /@/)) {
        ret_type = substr(line, 1, RSTART-1)
        gsub(/[ \\t]+$/, "", ret_type)
        gsub(/^[ \\t]+/, "", ret_type)
        rest = substr(line, RSTART+1)
    } else { next }
    if (match(rest, /\\(/)) {
        fn_name = substr(rest, 1, RSTART-1)
        rest = substr(rest, RSTART+1)
    } else { next }
    if (fn_name ~ /__field_get_/ || fn_name ~ /__field_set_/) next
    # str_eq is defined in the runtime (string_ops.ll) with i64 return.
    # types.vl also defines str_eq with i1 return. Filtering from the
    # manifest ensures cross-module callers use the runtime signature.
    if (fn_name == "str_eq" || fn_name == "str_eq_impl") next
    if (match(rest, /\\)/)) {
        params = substr(rest, 1, RSTART-1)
    } else { params = "" }
    all_i64 = (ret_type == "i64") ? 1 : 0
    tsv = fn_name "\\t" ret_type
    n = split(params, parr, ",")
    for (i=1; i<=n; i++) {
        p = parr[i]
        gsub(/^[ \\t]+/, "", p)
        gsub(/[ \\t]+$/, "", p)
        if (p == "" || p == "...") continue
        split(p, words, /[ \\t]+/)
        tsv = tsv "\\t" words[1]
        if (words[1] != "i64") all_i64 = 0
    }
    if (!all_i64) print tsv
}
""",
    )

    ctx.actions.run_shell(
        command = "awk -f {awk} {inputs} > {output}".format(
            awk = awk_file.path,
            inputs = " ".join([f.path for f in ll_files]),
            output = output.path,
        ),
        inputs = ll_files + [awk_file],
        outputs = [output],
        mnemonic = "VelaFuncTypes",
        progress_message = "Extracting function types manifest",
    )

    return [DefaultInfo(files = depset([output]))]

vela_func_types_manifest = rule(
    implementation = _vela_func_types_manifest_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            doc = ".ll file targets to extract function types from",
        ),
    },
)

# ============================================================
# vela_project: multi-file compilation via velac2 --emit-dir
# ============================================================

def _vela_project_output_name(src_path, target_prefix):
    """Compute output .ll filename from a .vl source path.

    Replaces '/' with '_' and '.vl' with '.ll'.
    Matches make_output_path() in module/project.vl.
    NOTE: src_path must be src.path (exec-root relative), not src.short_path,
    because velac2 receives src.path on the command line.
    """
    safe = src_path.replace("/", "_")
    if safe.endswith(".vl"):
        safe = safe[:-3] + ".ll"
    return target_prefix + "/" + safe

def _vela_project_impl(ctx):
    _reject_p050_nonfatal(ctx.label.name, ctx.attr.compiler_flags)
    _reject_cross_target(ctx)
    compiler = ctx.file.compiler
    target_prefix = ctx.attr.name

    # Collect source paths and declare output .ll files
    srcs = ctx.files.srcs
    if not srcs:
        fail("vela_project requires at least one source file")

    ll_files = []
    src_paths = []
    for src in srcs:
        out_name = _vela_project_output_name(src.path, target_prefix)
        ll_out = ctx.actions.declare_file(out_name)
        ll_files.append(ll_out)
        src_paths.append(src.path)

    # Build the output directory path (all outputs share the same dir)
    # Use the first output's dirname
    emit_dir = ll_files[0].path.rsplit("/", 1)[0] if ll_files else ""

    # Build the command: velac2 --emit-dir <dir> [flags] file1.vl file2.vl ...
    extra = " ".join(ctx.attr.compiler_flags)
    extra_flag = ""
    if extra:
        extra_flag = " " + extra

    # P-LIVE-050 Phase 1: --struct-types <tsv> for cross-module field-access
    st_flag = ""
    inputs = srcs + [compiler]
    if ctx.attr.struct_types:
        st_file = ctx.file.struct_types
        st_flag = " --struct-types " + st_file.path
        inputs = inputs + [st_file]

    cmd = COMPILE_MEMLIMIT + COMPILE_STACKLIMIT + COMPILE_TIMEOUT_RESOLVE
    cmd += "$_VELA_TMOUT {compiler} --emit-dir {emit_dir}{st}{extra} {srcs}".format(
        compiler = compiler.path,
        emit_dir = emit_dir,
        st = st_flag,
        extra = extra_flag,
        srcs = " ".join(src_paths),
    )

    ctx.actions.run_shell(
        command = cmd,
        inputs = inputs,
        outputs = ll_files,
        mnemonic = "VelaProject",
        progress_message = "Compiling %d Vela sources (project)" % len(srcs),
    )

    # Collect transitive .ll files from deps
    transitive = []
    for dep in ctx.attr.deps:
        if VelaInfo in dep:
            transitive.append(dep[VelaInfo].ll_files)

    all_ll = depset(ll_files, transitive = transitive)

    return [
        DefaultInfo(files = all_ll),
        VelaInfo(
            ll_files = all_ll,
            source_files = depset(ctx.files.srcs),
            vlmeta_files = depset(),
        ),
    ]

# ============================================================
# vela_runtime_header_meta: compile a single .vl header → .vlmeta only
# ------------------------------------------------------------
# P-LIVE-050 Phase 5d.4: produces just the .vlmeta sidecar for a
# hand-authored runtime header (declarations matching a companion
# *.ll shim). The .ll output is real but discarded — only metadata
# matters. Used to feed `runtime_meta` on `vela_library(emit_meta=True)`.
# ============================================================

def _vela_runtime_header_meta_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler

    basename = src.basename.replace(".vl", "")
    discard_ll = ctx.actions.declare_file(ctx.attr.name + "/" + basename + ".discard.ll")
    meta_basename = _mangle_meta_basename(src.path)
    meta_out = ctx.actions.declare_file(ctx.attr.name + "/_meta/" + meta_basename)
    meta_dir_path = meta_out.dirname

    cmd = _compile_command(
        compiler.path, src.path, discard_ll.path,
        max_retries = 1, fallback_path = None,
        extra_flags = "--p050-nonfatal",
        emit_meta_dir = meta_dir_path,
    )
    ctx.actions.run_shell(
        command = "mkdir -p {d} && {cmd}".format(d = meta_dir_path, cmd = cmd),
        inputs = [src, compiler],
        outputs = [discard_ll, meta_out],
        mnemonic = "VelaHeaderMeta",
        progress_message = "Header-meta %s" % src.short_path,
    )
    return [DefaultInfo(files = depset([meta_out]))]

vela_runtime_header_meta = rule(
    implementation = _vela_runtime_header_meta_impl,
    attrs = {
        "src": attr.label(
            mandatory = True,
            allow_single_file = [".vl"],
            doc = "The .vl runtime header (declarations only).",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler that supports --emit-meta-dir (velac2 post-Phase-5a).",
        ),
    },
)

vela_project = rule(
    implementation = _vela_project_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            allow_files = [".vl"],
            doc = "Vela source files (.vl) to compile as a project",
        ),
        "compiler": attr.label(
            mandatory = True,
            allow_single_file = True,
            executable = True,
            cfg = "exec",
            doc = "Vela compiler binary (must support --emit-dir)",
        ),
        "deps": attr.label_list(
            providers = [VelaInfo],
            doc = "Dependent vela_library targets",
        ),
        "struct_types": attr.label(
            allow_single_file = [".tsv"],
            doc = "Struct field-types manifest (.tsv) for cross-module field-access (P-LIVE-050 Phase 1).",
        ),
        "compiler_flags": attr.string_list(
            default = [],
            doc = "Extra flags to pass to the compiler (e.g., --typed-abi)",
        ),
    },
)

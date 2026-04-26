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
load("//bazel/rules_vela:manifest_helpers.bzl", "AWK_ENUM_TYPES_EXTRACTOR", "AWK_FUNC_TYPES_EXTRACTOR", "AWK_STRUCT_TYPES_EXTRACTOR")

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
    link_args.extend(ctx.attr.linker_flags)
    link_args.extend([obj.path for obj in obj_files])

    # If llvm_libs requested, append llvm-config flags via shell expansion.
    # Component names are validated: only alphanumeric + hyphen allowed.
    if ctx.attr.llvm_libs:
        for comp in ctx.attr.llvm_libs:
            for ch in comp.elems():
                if not (ch.isalpha() or ch.isdigit() or ch == "-"):
                    fail("llvm_libs component %r contains invalid character %r" % (comp, ch))
        link_cmd = "{clang} {args} $({llvm_config} --ldflags --libs {components} --system-libs || {{ echo 'ERROR: llvm-config failed' >&2; false; }})".format(
            clang = llvm.clang,
            args = " ".join(link_args),
            llvm_config = llvm.llvm_config,
            components = " ".join(ctx.attr.llvm_libs),
        )
    else:
        link_cmd = "{clang} {args}".format(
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

    obj_files = []
    triple_flag = ("-mtriple=" + llvm.target_triple + " ") if llvm.target_triple else ""
    for ll in ll_files:
        skip = False
        for pattern in ctx.attr.exclude:
            if pattern in ll.short_path:
                skip = True
                break
        if skip:
            continue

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
            doc = ".ll file targets to compile and archive",
        ),
        "exclude": attr.string_list(
            default = [],
            doc = "Patterns to exclude from archive (matched against short_path)",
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
# vela_struct_types_manifest: P-LIVE-050 Phase 1.
# Extract `__field_get_<F>` getter signatures from .ll files into a
# TSV manifest so that velac2 can resolve cross-module struct fields
# in a second compilation pass.
#
# TSV format (TAB-separated, one record per line, '#' = comment):
#   Type<TAB>Field<TAB>FieldType<TAB>Index
#
# Where:
#   Type      = struct type name preceding ".__field_get_"
#   Field     = field name following "__field_get_"
#   FieldType = LLVM return type of the getter (i64 for typed-ABI scalars
#               and pointer-as-int values; "ptr" if a true ptr is returned).
#               Stage2 codegen only requires (Type, Field, Index, Count) for
#               the typed-GEP path; FieldType is recorded for diagnostics
#               and future use.
#   Index     = ordinal of this field among the same Type's getters,
#               assigned in the order they are seen in source order across
#               all input .ll files. velac2 codegen_struct_decl emits
#               getters in struct field declaration order
#               (decl_types.vl), and this awk preserves that order.
# ============================================================

def _vela_struct_types_manifest_impl(ctx):
    ll_files = []
    for src in ctx.attr.srcs:
        ll_files.extend(src[DefaultInfo].files.to_list())

    output = ctx.actions.declare_file(ctx.attr.name + ".tsv")

    awk_file = ctx.actions.declare_file(ctx.attr.name + "_extract.awk")
    # Match: define <ret_type> @<Type>.__field_get_<Field>(...)
    # The getter is always emitted as the canonical entry-point for
    # cross-module struct field reads. Awk source is shared with the
    # in-line two-pass logic in multi_test.bzl / vela_library to avoid
    # drift (manifest_helpers.bzl).
    ctx.actions.write(
        output = awk_file,
        content = AWK_STRUCT_TYPES_EXTRACTOR,
    )

    ctx.actions.run_shell(
        command = "awk -f {awk} {inputs} > {output}".format(
            awk = awk_file.path,
            inputs = " ".join([f.path for f in ll_files]),
            output = output.path,
        ),
        inputs = ll_files + [awk_file],
        outputs = [output],
        mnemonic = "VelaStructTypes",
        progress_message = "Extracting struct field-types manifest (P-LIVE-050 Phase 1)",
    )

    return [DefaultInfo(files = depset([output]))]

vela_struct_types_manifest = rule(
    implementation = _vela_struct_types_manifest_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            doc = ".ll file targets to extract __field_get_* getters from",
        ),
    },
)

# ============================================================
# vela_enum_types_manifest: P-LIVE-050 Phase 3 / Phase 5 production wiring.
# Extract enum-variant constructor signatures from .ll files into a TSV
# manifest so that velac2 can resolve cross-module enum payload types in
# a second compilation pass. Mirrors vela_struct_types_manifest /
# vela_func_types_manifest.
#
# TSV format (TAB-separated, one record per line, '#' = comment):
#   EnumType<TAB>Variant<TAB>PayloadType
#
# Shared awk extractor lives in manifest_helpers.bzl
# (AWK_ENUM_TYPES_EXTRACTOR) so the in-line two-pass logic in
# multi_test.bzl matches the rule output byte-for-byte.
# ============================================================

def _vela_enum_types_manifest_impl(ctx):
    ll_files = []
    for src in ctx.attr.srcs:
        ll_files.extend(src[DefaultInfo].files.to_list())

    output = ctx.actions.declare_file(ctx.attr.name + ".tsv")

    awk_file = ctx.actions.declare_file(ctx.attr.name + "_extract.awk")
    ctx.actions.write(
        output = awk_file,
        content = AWK_ENUM_TYPES_EXTRACTOR,
    )

    ctx.actions.run_shell(
        command = "awk -f {awk} {inputs} > {output}".format(
            awk = awk_file.path,
            inputs = " ".join([f.path for f in ll_files]),
            output = output.path,
        ),
        inputs = ll_files + [awk_file],
        outputs = [output],
        mnemonic = "VelaEnumTypes",
        progress_message = "Extracting enum payload-types manifest (P-LIVE-050 Phase 3)",
    )

    return [DefaultInfo(files = depset([output]))]

vela_enum_types_manifest = rule(
    implementation = _vela_enum_types_manifest_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            doc = ".ll file targets to extract enum-variant constructors from",
        ),
    },
)

# ============================================================
# vela_library_xstruct: P-LIVE-050 Phase 5 production wiring.
#
# Two-pass macro around `vela_library` + the three manifest rules
# (struct / func / enum) for stage2 self-builds (compiler_ll,
# selfcompile_ll, v3_ll). Single-pass is insufficient because each .vl
# is compiled in its own velac2 CodegenCtx — cross-file `obj.field`,
# `fn_call().field`, and match-arm enum-payload accesses fall through
# to the P-LIVE-050 hard-error path.
#
# Pass 1: compile every src into `<name>_pass1` (private). Callers that
#         use a FATAL velac2 must set `pass1_nonfatal = True` so pass-1
#         goes through the `--p050-nonfatal` gate — otherwise the exact
#         sites the manifest is supposed to fix would abort the build.
# Manifests: three parallel extractors over pass-1 .ll files produce
#         `<name>_struct_types.tsv`, `<name>_func_types.tsv`,
#         `<name>_enum_types.tsv`.
# Pass 2: re-compile all srcs with `--struct-types`, `--func-types`,
#         `--enum-types`. Each per-file CodegenCtx is pre-populated
#         with foreign struct fields, fn-return types and enum-payload
#         types so cross-module references lower to the typed paths.
#
# Downstream targets (vela_inject_declarations, vela_ll_binary, ...)
# consume pass-2 outputs transparently via the standard VelaInfo.
#
# Restriction: `compiler` must understand `--struct-types`,
# `--func-types`, `--enum-types` and (when pass1_nonfatal=True) also
# `--p050-nonfatal`. velac1 / early velac2_frozen snapshots reject
# unknown flags — use plain `vela_library` there.
# ============================================================

def vela_library_xstruct(name, srcs, compiler, deps = [], visibility = None,
                         tags = None, pass1_nonfatal = True,
                         compiler_flags = [], **kwargs):
    """Two-pass vela_library that pre-resolves cross-module struct
    fields, fn return-types and enum payload-types (P-LIVE-050 Phase 5).

    Forwards all extra attributes (max_retries, fallback_compiler, ...)
    to both passes. `compiler_flags` is forwarded to pass-2 verbatim;
    pass-1 additionally receives `--p050-nonfatal` when
    `pass1_nonfatal = True` (the default)."""
    pass1 = name + "_pass1"
    struct_tsv = name + "_struct_types"
    func_tsv = name + "_func_types"
    enum_tsv = name + "_enum_types"
    private_vis = ["//visibility:private"]
    pass_tags = (tags or []) + ["manual"]
    pass1_flags = list(compiler_flags)
    if pass1_nonfatal:
        pass1_flags = pass1_flags + ["--p050-nonfatal"]
    vela_library(
        name = pass1,
        srcs = srcs,
        compiler = compiler,
        deps = deps,
        compiler_flags = pass1_flags,
        visibility = private_vis,
        tags = pass_tags,
        **kwargs
    )
    vela_struct_types_manifest(
        name = struct_tsv,
        srcs = [":" + pass1],
        visibility = private_vis,
        tags = pass_tags,
    )
    vela_func_types_manifest(
        name = func_tsv,
        srcs = [":" + pass1],
        visibility = private_vis,
        tags = pass_tags,
    )
    vela_enum_types_manifest(
        name = enum_tsv,
        srcs = [":" + pass1],
        visibility = private_vis,
        tags = pass_tags,
    )
    vela_library(
        name = name,
        srcs = srcs,
        compiler = compiler,
        deps = deps,
        struct_types = ":" + struct_tsv,
        func_types = ":" + func_tsv,
        enum_types = ":" + enum_tsv,
        compiler_flags = compiler_flags,
        visibility = visibility,
        tags = tags,
        **kwargs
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

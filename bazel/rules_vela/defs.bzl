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

load("//bazel/toolchains/llvm:defs.bzl", "LlvmToolchainInfo", "get_llvm_toolchain")

# ============================================================
# Provider: outputs from a Vela compilation
# ============================================================

VelaInfo = provider(
    "Information about compiled Vela sources",
    fields = {
        "ll_files": "depset of .ll files produced by compilation",
        "source_files": "depset of original .vl source files",
    },
)

# ============================================================
# vela_compile: single .vl → .ll
# ============================================================

def _vela_compile_impl(ctx):
    src = ctx.file.src
    compiler = ctx.file.compiler

    # Output .ll file named after the source
    basename = src.basename.replace(".vl", "")
    ll_out = ctx.actions.declare_file(basename + ".ll")

    ctx.actions.run_shell(
        command = "{compiler} {src} > {out} 2>/dev/null || {compiler} {src} > {out}".format(
            compiler = compiler.path,
            src = src.path,
            out = ll_out.path,
        ),
        inputs = [src, compiler],
        outputs = [ll_out],
        mnemonic = "VelaCompile",
        progress_message = "Compiling %s" % src.short_path,
    )

    return [
        DefaultInfo(files = depset([ll_out])),
        VelaInfo(
            ll_files = depset([ll_out]),
            source_files = depset([src]),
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
    },
)

# ============================================================
# vela_library: multiple .vl → .ll files
# ============================================================

def _vela_library_impl(ctx):
    compiler = ctx.file.compiler
    ll_files = []
    target_prefix = ctx.attr.name

    for src in ctx.files.srcs:
        basename = src.basename.replace(".vl", "")
        # Prefix with package-relative dir to avoid collisions
        prefix = src.short_path.replace(src.basename, "").replace("/", "_").rstrip("_")
        if prefix:
            out_name = target_prefix + "/" + prefix + "_" + basename + ".ll"
        else:
            out_name = target_prefix + "/" + basename + ".ll"

        ll_out = ctx.actions.declare_file(out_name)

        ctx.actions.run_shell(
            command = "{compiler} {src} > {out} 2>/dev/null || {compiler} {src} > {out}".format(
                compiler = compiler.path,
                src = src.path,
                out = ll_out.path,
            ),
            inputs = [src, compiler],
            outputs = [ll_out],
            mnemonic = "VelaCompile",
            progress_message = "Compiling %s" % src.short_path,
        )

        ll_files.append(ll_out)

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
        "deps": attr.label_list(
            providers = [VelaInfo],
            doc = "Dependent vela_library targets",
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
    if ctx.attr.target_triple:
        args.append("-mtriple=" + ctx.attr.target_triple)
    args.extend(ctx.attr.extra_flags)
    args.extend(["-o", obj_out.path, src.path])

    ctx.actions.run_shell(
        command = "{llc} {args}".format(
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
    for ll in ll_files:
        safe_name = ll.short_path.replace("/", "_").replace(".ll", ".o")
        obj = ctx.actions.declare_file(obj_prefix + "/" + safe_name)

        ctx.actions.run_shell(
            command = "{llc} -filetype=obj -O2 -o {out} {input}".format(
                llc = llvm.llc,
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
        command = link_cmd,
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
            command = "{llc} -filetype=obj -O2 -o {out} {input}".format(
                llc = llvm.llc,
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

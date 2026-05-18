# LLVM toolchain definitions for Vela compiler

LlvmToolchainInfo = provider(
    "Information about LLVM toolchain",
    fields = {
        "llc": "Path to llc (LLVM compiler)",
        "clang": "Path to clang",
        "llvm_config": "Path to llvm-config",
        "lld": "Path to lld linker",
        "ar": "Path to ar archiver",
        "llvm_link": "Path to llvm-link (module linker for whole-program opt)",
        "opt": "Path to opt (LLVM optimizer)",
        "libdir": "LLVM library directory",
        "includedir": "LLVM include directory",
        "version": "LLVM version string",
        "target_triple": "Host target triple (e.g., aarch64-unknown-linux-gnu)",
    },
)

def _llvm_paths_target_impl(ctx):
    """Rule that wraps string attributes into LlvmToolchainInfo provider."""
    return [LlvmToolchainInfo(
        llc = ctx.attr.llc,
        clang = ctx.attr.clang,
        llvm_config = ctx.attr.llvm_config,
        lld = ctx.attr.lld,
        ar = ctx.attr.ar,
        llvm_link = ctx.attr.llvm_link,
        opt = ctx.attr.opt,
        libdir = ctx.attr.libdir,
        includedir = ctx.attr.includedir,
        version = ctx.attr.version,
        target_triple = ctx.attr.target_triple,
    )]

llvm_paths_target = rule(
    implementation = _llvm_paths_target_impl,
    attrs = {
        "llc": attr.string(mandatory = True),
        "clang": attr.string(mandatory = True),
        "llvm_config": attr.string(mandatory = True),
        "lld": attr.string(mandatory = True),
        "ar": attr.string(mandatory = True),
        "llvm_link": attr.string(default = "", doc = "Path to llvm-link"),
        "opt": attr.string(default = "", doc = "Path to opt"),
        "libdir": attr.string(mandatory = True),
        "includedir": attr.string(mandatory = True),
        "version": attr.string(mandatory = True),
        "target_triple": attr.string(default = "", doc = "Host target triple"),
    },
)

def _llvm_toolchain_impl(ctx):
    """Toolchain rule that wraps the LLVM paths provider."""
    llvm_info = ctx.attr._llvm_tools[LlvmToolchainInfo]
    return [platform_common.ToolchainInfo(
        llvm_info = llvm_info,
    )]

llvm_toolchain = rule(
    implementation = _llvm_toolchain_impl,
    attrs = {
        "_llvm_tools": attr.label(
            default = "@llvm//:toolchain_info",
            providers = [LlvmToolchainInfo],
        ),
    },
)

def get_llvm_toolchain(ctx):
    """Get LLVM toolchain from context."""
    return ctx.toolchains["//bazel/toolchains/llvm:toolchain_type"].llvm_info

def llvm_compile_action(ctx, src, output, extra_args = []):
    """Helper to compile LLVM IR to object file."""
    llvm = get_llvm_toolchain(ctx)
    triple_args = ["-mtriple=" + llvm.target_triple] if llvm.target_triple else []
    args = ["-filetype=obj", "-O2"] + triple_args + extra_args + ["-o", output.path, src.path]

    ctx.actions.run_shell(
        command = "{llc} {args}".format(
            llc = llvm.llc,
            args = " ".join(args),
        ),
        inputs = [src],
        outputs = [output],
        mnemonic = "LlvmCompile",
        progress_message = "Compiling %s with LLC" % src.short_path,
    )

def llvm_link_action(ctx, objects, output, extra_args = []):
    """Helper to link object files with clang."""
    llvm = get_llvm_toolchain(ctx)
    args = ["-o", output.path] + extra_args + [obj.path for obj in objects]

    ctx.actions.run_shell(
        command = "{clang} {args}".format(
            clang = llvm.clang,
            args = " ".join(args),
        ),
        inputs = objects,
        outputs = [output],
        mnemonic = "LlvmLink",
        progress_message = "Linking %s" % output.short_path,
    )
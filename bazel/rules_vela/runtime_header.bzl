# P-LIVE-050 Phase 5c — runtime header to .vlmeta + ABI verifier rule.
#
# A "runtime header" is a .vl file containing forward declarations
# (no bodies) of symbols defined in a companion .ll runtime shim.
# This rule:
#   (a) Compiles the .vl with --emit-meta-dir to produce a .vlmeta sidecar.
#   (b) Verifies that every `define` symbol in the .ll has a matching
#       fn record in the .vlmeta (same name and same arity).
#
# Type compatibility is NOT checked here (Vela source types vs. LLVM types
# require a full ABI mapping to compare); name + arity catches the common
# drift pattern of forgetting to update the header when the .ll changes.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_runtime_header_meta_impl(ctx):
    compiler = ctx.file.compiler
    header = ctx.file.header

    # Same path-mangling as project.vl::make_meta_path: replace '/' with '_',
    # strip the leading "bazel-out/.../bin/" workspace prefix.
    short = header.short_path
    mangled = short.replace("/", "_")
    if mangled.endswith(".vl"):
        mangled = mangled[:-3] + ".vlmeta"

    out_dir = ctx.actions.declare_directory(ctx.attr.name + "_meta")
    out_ll = ctx.actions.declare_file(ctx.attr.name + "_header.ll")

    ctx.actions.run_shell(
        inputs = [compiler, header],
        outputs = [out_dir, out_ll],
        command = """
set -eu
mkdir -p "{out_dir}"
"{compiler}" "{header}" --emit-meta-dir "{out_dir}" -o "{out_ll}"
if [ ! -f "{out_dir}/{mangled}" ]; then
    echo "ERROR: expected vlmeta not produced: {out_dir}/{mangled}" >&2
    ls -la "{out_dir}" >&2
    exit 1
fi
""".format(
            compiler = compiler.path,
            header = header.path,
            out_dir = out_dir.path,
            out_ll = out_ll.path,
            mangled = mangled,
        ),
        mnemonic = "VelaRuntimeHeaderMeta",
        progress_message = "Emitting .vlmeta for runtime header %s" % header.short_path,
    )

    return [DefaultInfo(files = depset([out_dir, out_ll]))]

vela_runtime_header_meta = rule(
    implementation = _vela_runtime_header_meta_impl,
    attrs = {
        "compiler": attr.label(mandatory = True, allow_single_file = True),
        "header": attr.label(mandatory = True, allow_single_file = [".vl"]),
    },
)

def _vela_runtime_header_verify_impl(ctx):
    compiler = ctx.file.compiler
    header = ctx.file.header
    impl_ll = ctx.file.impl_ll

    short = header.short_path
    mangled = short.replace("/", "_")
    if mangled.endswith(".vl"):
        mangled = mangled[:-3] + ".vlmeta"

    script = ctx.actions.declare_file(ctx.attr.name + "_verify.sh")
    content = """#!/bin/sh
set -eu
{tmout_resolve}
VELAC2="{compiler}"
HEADER="{header}"
IMPL_LL="{impl_ll}"
WORK="${{TEST_TMPDIR:-./_runtime_header_work}}"
mkdir -p "$WORK"

# Step (a): emit .vlmeta from the header.
$_VELA_TMOUT "$VELAC2" "$HEADER" --emit-meta-dir "$WORK" -o "$WORK/header.ll" \\
    > "$WORK/stdout.log" 2> "$WORK/stderr.log" || {{
    echo "FAIL: header compile exited non-zero" >&2
    cat "$WORK/stderr.log" >&2
    exit 1
}}
META="$WORK/{mangled}"
if [ ! -f "$META" ]; then
    echo "FAIL: expected sidecar not produced: $META" >&2
    ls -la "$WORK" >&2
    exit 1
fi

# Step (b): extract fn names+arity from .vlmeta, compare against define
# names+arity from the .ll. Awk is fine here — this is a build-time check.
META_LIST="$WORK/meta.txt"
LL_LIST="$WORK/ll.txt"

# vlmeta:  fn<TAB>name<TAB>ret<TAB>p0<TAB>p1...
#   arity = (NF - 3) parameters
awk -F"\\t" '
$1 == "fn" {{
    arity = NF - 3
    print $2 "\\t" arity
}}' "$META" | sort > "$META_LIST"

# .ll: define <ret> @<name>(<param0>, <param1>, ...)
#   ret + name + comma-separated params; empty parens => 0 args.
# We strip "addrspace(N)" tokens and split params on commas.
# Multi-line defines (param list wrapped across lines) are joined first
# by tracking parenthesis depth across newlines.
awk '
function process(line,    n, name, rest, depth, i, c, plist, arity, sub_depth) {{
    sub(/^[^@]*@/, "", line)
    n = index(line, "(")
    if (n == 0) return
    name = substr(line, 1, n - 1)
    gsub(/"/, "", name)
    rest = substr(line, n + 1)
    depth = 1
    plist = ""
    for (i = 1; i <= length(rest); i++) {{
        c = substr(rest, i, 1)
        if (c == "(") depth++
        else if (c == ")") {{
            depth--
            if (depth == 0) break
        }}
        plist = plist c
    }}
    if (length(plist) == 0) {{
        arity = 0
    }} else {{
        # Count top-level commas only; commas inside nested parens
        # ((), [], {{}}, <>) belong to compound type operands like
        # byval({{i64,i64}}) or <4 x i32> and must not be counted as
        # parameter separators (vlmeta-verifier-byval-arity).
        arity = 1
        sub_depth = 0
        for (i = 1; i <= length(plist); i++) {{
            c = substr(plist, i, 1)
            if (c == "(" || c == "[" || c == "{{" || c == "<") sub_depth++
            else if (c == ")" || c == "]" || c == "}}" || c == ">") sub_depth--
            else if (c == "," && sub_depth == 0) arity++
        }}
    }}
    print name "\\t" arity
}}
{{
    if (acc != "") {{
        acc = acc " " $0
        for (j = 1; j <= length($0); j++) {{
            cc = substr($0, j, 1)
            if (cc == "(") pdepth++
            else if (cc == ")") pdepth--
        }}
        if (pdepth <= 0) {{
            process(acc)
            acc = ""
            pdepth = 0
        }}
        next
    }}
}}
/^define / {{
    pdepth = 0
    for (j = 1; j <= length($0); j++) {{
        cc = substr($0, j, 1)
        if (cc == "(") pdepth++
        else if (cc == ")") pdepth--
    }}
    if (pdepth > 0) {{
        acc = $0
    }} else {{
        process($0)
    }}
}}' "$IMPL_LL" | sort -u > "$LL_LIST"

# Step (c): every .ll define must appear in .vlmeta with same arity.
DRIFT=0
while IFS=$(printf "\\t") read -r ll_name ll_arity; do
    meta_arity=$(awk -F"\\t" -v n="$ll_name" '$1 == n {{ print $2; exit }}' "$META_LIST")
    if [ -z "$meta_arity" ]; then
        echo "DRIFT: .ll defines @$ll_name but header omits it (arity=$ll_arity)" >&2
        DRIFT=1
    elif [ "$meta_arity" != "$ll_arity" ]; then
        echo "DRIFT: $ll_name arity mismatch (.ll=$ll_arity vs header=$meta_arity)" >&2
        DRIFT=1
    fi
done < "$LL_LIST"

if [ "$DRIFT" -ne 0 ]; then
    echo "--- expected .vlmeta entries (from $IMPL_LL) ---" >&2
    cat "$LL_LIST" >&2
    echo "--- actual .vlmeta entries (from $META) ---" >&2
    cat "$META_LIST" >&2
    exit 1
fi

echo "PASS: runtime header {name} matches .ll ($(wc -l < "$LL_LIST") symbols)"
exit 0
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        compiler = compiler.short_path,
        header = header.short_path,
        impl_ll = impl_ll.short_path,
        mangled = mangled,
        name = ctx.attr.name,
    )
    ctx.actions.write(script, content, is_executable = True)
    runfiles = ctx.runfiles(files = [compiler, header, impl_ll])
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_runtime_header_verify_test = rule(
    implementation = _vela_runtime_header_verify_impl,
    test = True,
    attrs = {
        "compiler": attr.label(mandatory = True, allow_single_file = True),
        "header": attr.label(mandatory = True, allow_single_file = [".vl"]),
        "impl_ll": attr.label(mandatory = True, allow_single_file = [".ll"]),
    },
)

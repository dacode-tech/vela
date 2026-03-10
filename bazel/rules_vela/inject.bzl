# Cross-module declaration injection for Vela LLVM IR
#
# Replicates build.sh Phase 3 + 3.5:
# - Extract all `define` from .ll files → convert to `declare`
# - Inject missing declarations into each .ll file
# - Convert duplicate `define` to `linkonce_odr`

def _vela_inject_declarations_impl(ctx):
    """Inject cross-module declarations into LLVM IR files.

    For each input .ll file:
    1. Collect all public `define` across ALL .ll files → manifest of `declare`
    2. For each file, inject declarations it needs but doesn't have
    3. Convert duplicate defines to linkonce_odr linkage
    """
    input_lls = []
    for src in ctx.attr.srcs:
        input_lls.extend(src[DefaultInfo].files.to_list())

    output_lls = []
    for ll in input_lls:
        # Use short_path-based naming to avoid basename collisions
        safe_name = ll.short_path.replace("/", "_")
        out = ctx.actions.declare_file("injected/" + safe_name)
        output_lls.append(out)

    # Manifest file listing all declares
    manifest = ctx.actions.declare_file("_manifest.txt")

    # Map of input → output for the script
    file_map = ctx.actions.declare_file("_file_map.txt")
    map_content = "\n".join([
        input_lls[i].path + "\t" + output_lls[i].path
        for i in range(len(input_lls))
    ])
    ctx.actions.write(file_map, map_content)

    # Single action that processes all files (portable — no grep -P)
    ctx.actions.run_shell(
        command = """\
set -euo pipefail

MANIFEST="{manifest}"
FILE_MAP="{file_map}"

# Phase 3: Build manifest of all public function declarations
> "$MANIFEST"
for ll in {ll_paths}; do
    grep -E '^define ' "$ll" 2>/dev/null | \
        grep -v '^define internal ' | \
        grep -v '^define private ' | \
        sed 's/^define linkonce_odr /define /' | \
        sed 's/^define weak /define /' | \
        sed 's/^define /declare /' | \
        sed 's/ {{$//' | \
        sed 's/ #[0-9]*//' \
        >> "$MANIFEST" || true
done
sort -u "$MANIFEST" -o "$MANIFEST"

# Phase 3 cont: Inject declarations into each file
while IFS=$'\\t' read -r input output; do
    # Start with original content
    cp "$input" "$output"

    # Find declarations this file needs (calls but doesn't define/declare)
    needed=""
    while IFS= read -r decl; do
        fname=$(echo "$decl" | grep -oE '@[a-zA-Z_.][a-zA-Z0-9_.]*' | head -1 | sed 's/@//')
        if [ -n "$fname" ]; then
            # Escape dots for regex and anchor with \( to avoid prefix false-matches
            escaped=$(echo "$fname" | sed 's/\\./\\\\./g')
            if ! grep -qE "^(define|declare) .* @${{escaped}}\\(" "$input" 2>/dev/null; then
                if grep -qF "@$fname" "$input" 2>/dev/null; then
                    needed="$needed$decl\\n"
                fi
            fi
        fi
    done < "$MANIFEST"

    if [ -n "$needed" ]; then
        # Inject after the first line (module header)
        tmpf="${{output}}.tmp"
        head -1 "$output" > "$tmpf"
        echo "" >> "$tmpf"
        echo "; --- injected cross-module declarations ---" >> "$tmpf"
        printf "%b" "$needed" >> "$tmpf"
        echo "; --- end injected declarations ---" >> "$tmpf"
        echo "" >> "$tmpf"
        tail -n +2 "$output" >> "$tmpf"
        mv "$tmpf" "$output"
    fi
done < "$FILE_MAP"

# Phase 3.5: Mark duplicate defines as linkonce_odr
# Extract function names from all public defines, find duplicates
DUP_FNS=$(cat {ll_paths_space} 2>/dev/null | \
    grep -E '^define ' | \
    grep -v '^define internal ' | \
    grep -v '^define private ' | \
    grep -oE '@[a-zA-Z_.][a-zA-Z0-9_.]*' | \
    sed 's/@//' | \
    sort | uniq -d) || true

if [ -n "$DUP_FNS" ]; then
    while IFS=$'\\t' read -r input output; do
        for dup_fn in $DUP_FNS; do
            # Escape dots for awk regex
            escaped_dup=$(echo "$dup_fn" | sed 's/\\./\\\\./g')
            # Only convert plain `define` — skip internal, private, already linkonce_odr
            awk '
                /^define / && /@'"$escaped_dup"'\\(/ && !/^define internal / && !/^define private / && !/^define linkonce_odr / {{
                    sub(/^define /, "define linkonce_odr ")
                }}
                {{ print }}
            ' "$output" > "${{output}}.tmp" && mv "${{output}}.tmp" "$output"
        done
    done < "$FILE_MAP"
fi
""".format(
            manifest = manifest.path,
            file_map = file_map.path,
            ll_paths = " ".join([ll.path for ll in input_lls]),
            ll_paths_space = " ".join([ll.path for ll in input_lls]),
        ),
        inputs = input_lls + [file_map],
        outputs = output_lls + [manifest],
        mnemonic = "VelaInjectDecl",
        progress_message = "Injecting cross-module declarations (%d files)" % len(input_lls),
    )

    return [DefaultInfo(files = depset(output_lls))]

vela_inject_declarations = rule(
    implementation = _vela_inject_declarations_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            doc = "Targets providing .ll files (from vela_compile/vela_library or filegroup)",
        ),
    },
)

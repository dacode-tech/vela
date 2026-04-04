# Cross-module declaration injection for Vela LLVM IR
#
# Replicates build.sh Phase 3 + 3.5:
# - Extract all `define` from .ll files -> convert to `declare`
# - Inject missing declarations into each .ll file (single-pass awk)
# - Convert duplicate `define` to `linkonce_odr`
#
# Uses env dict instead of .format() to avoid brace-escaping in awk code.
# Starlark escaping: \\t = literal \t, \\\\ = literal \\

def _vela_inject_declarations_impl(ctx):
    """Inject cross-module declarations into LLVM IR files.

    For each input .ll file:
    1. Collect all public `define` across ALL .ll files -> manifest of `declare`
    2. For each file, inject declarations it needs but doesn't have (single-pass awk)
    3. Convert duplicate defines to linkonce_odr (compiled files ONLY, not runtime)
    """
    # Separate compiled sources from runtime sources
    compiled_lls = []
    for src in ctx.attr.srcs:
        compiled_lls.extend(src[DefaultInfo].files.to_list())

    runtime_lls = []
    for src in ctx.attr.runtime:
        runtime_lls.extend(src[DefaultInfo].files.to_list())

    # All input files (compiled + runtime)
    input_lls = compiled_lls + runtime_lls
    target_prefix = ctx.attr.name

    output_lls = []
    for ll in input_lls:
        # Use short_path-based naming to avoid basename collisions
        safe_name = ll.short_path.replace("/", "_")
        out = ctx.actions.declare_file(target_prefix + "/injected/" + safe_name)
        output_lls.append(out)

    # Manifest file (symbol<TAB>declaration TSV)
    manifest = ctx.actions.declare_file(target_prefix + "/_manifest.tsv")

    # Map of input -> output for ALL files (Phase 3 injection)
    file_map = ctx.actions.declare_file(target_prefix + "/_file_map.tsv")
    map_content = "\n".join([
        input_lls[i].path + "\t" + output_lls[i].path
        for i in range(len(input_lls))
    ]) + "\n"
    ctx.actions.write(file_map, map_content)

    # Map of input -> output for compiled files only (Phase 3.5 dedup)
    compiled_map = ctx.actions.declare_file(target_prefix + "/_compiled_map.tsv")
    compiled_map_content = "\n".join([
        compiled_lls[i].path + "\t" + output_lls[i].path
        for i in range(len(compiled_lls))
    ]) + "\n"
    ctx.actions.write(compiled_map, compiled_map_content)

    # NOTE: LLVM tools are not hermetic (resolved from host, not Bazel toolchain).
    # Deferred to D6: full hermeticity via toolchain-provided executables.
    ctx.actions.run_shell(
        command = _INJECT_SCRIPT,
        inputs = input_lls + [file_map, compiled_map],
        outputs = output_lls + [manifest],
        env = {
            "MANIFEST": manifest.path,
            "FILE_MAP": file_map.path,
            "COMPILED_MAP": compiled_map.path,
            "LL_PATHS": " ".join([ll.path for ll in input_lls]),
        },
        mnemonic = "VelaInjectDecl",
        progress_message = "Injecting cross-module declarations (%d files)" % len(input_lls),
    )

    return [DefaultInfo(files = depset(output_lls))]

# Shell script for cross-module declaration injection.
# Paths are passed via env vars: MANIFEST, FILE_MAP, LL_PATHS.
# Performance: single-pass awk per file (O(manifest + file)), not O(manifest * file).
_INJECT_SCRIPT = """\
set -euo pipefail
export LC_ALL=C
export LANG=C

# ---- Phase 3: Build manifest of all public function declarations ----
# Output: TSV file with symbol<TAB>declaration
> "$MANIFEST"
for ll in $LL_PATHS; do
    awk '
    /^define / && !/^define internal / && !/^define private / {
        decl = $0
        sub(/^define linkonce_odr /, "define ", decl)
        sub(/^define weak /, "define ", decl)
        sub(/^define /, "declare ", decl)
        sub(/ [{]$/, "", decl)
        sub(/ #[0-9]+/, "", decl)
        gsub(/ !dbg ![0-9]+/, "", decl)
        gsub(/ !prof ![0-9]+/, "", decl)
        if (match(decl, /@[a-zA-Z_][a-zA-Z0-9_.]*[(]/)) {
            sym = substr(decl, RSTART + 1, RLENGTH - 2)
            print sym "\\t" decl
        }
    }
    ' "$ll" >> "$MANIFEST" || true
done

# Sort and dedup by symbol name.
# Runtime entries must take priority over compiled entries for the same symbol
# (e.g., runtime str_eq returns i64; compiled str_eq returns i1). Since
# LL_PATHS lists compiled files first, we derive the runtime file list and
# build a runtime-priority manifest.
_RT_MAP="${MANIFEST}.rt_map_early"
comm -23 <(sort "$FILE_MAP") <(sort "$COMPILED_MAP") > "$_RT_MAP" 2>/dev/null || true

> "${MANIFEST}.rt_only"
while IFS=$'\t' read -r input output; do
    awk '
    /^define / && !/^define internal / && !/^define private / {
        decl = $0
        sub(/^define linkonce_odr /, "define ", decl)
        sub(/^define weak /, "define ", decl)
        sub(/^define /, "declare ", decl)
        sub(/ [{]$/, "", decl)
        sub(/ #[0-9]+/, "", decl)
        gsub(/ !dbg ![0-9]+/, "", decl)
        gsub(/ !prof ![0-9]+/, "", decl)
        if (match(decl, /@[a-zA-Z_][a-zA-Z0-9_.]*[(]/)) {
            sym = substr(decl, RSTART + 1, RLENGTH - 2)
            print sym "\t" decl
        }
    }
    ' "$input" >> "${MANIFEST}.rt_only" || true
done < "$_RT_MAP"

# Dedup: runtime entries first (take priority), then all entries
{
    sort -t "$(printf '\t')" -k1,1 "${MANIFEST}.rt_only" | awk -F '\t' '!seen[$1]++ { print }'
    sort -t "$(printf '\t')" -k1,1 "$MANIFEST"
} | awk -F '\t' '!seen[$1]++ { print }' > "${MANIFEST}.dedup"
mv "${MANIFEST}.dedup" "$MANIFEST"

# ---- Phase 3 cont: Inject declarations (single-pass awk per file) ----
# For each file: read manifest into memory, process file line-by-line,
# track defines/declares, inject missing declarations at END.
while IFS=$'\\t' read -r input output; do
    awk -v manifestfile="$MANIFEST" '
    BEGIN {
        n = 0
        while ((getline mline < manifestfile) > 0) {
            idx = index(mline, "\\t")
            if (idx > 0) {
                msym = substr(mline, 1, idx - 1)
                mdecl = substr(mline, idx + 1)
                manifest_sym[n] = msym
                manifest_decl[n] = mdecl
                manifest_by_sym[msym] = mdecl
                n++
            }
        }
        n_manifest = n
    }

    # Pass 1 (first file arg): collect all defined symbols
    NR == FNR {
        if (/^define[[:space:]]/) {
            if (match($0, /@[^ (]+[(]/)) {
                sym = substr($0, RSTART + 1, RLENGTH - 2)
                has_define[sym] = 1
            }
        }
        next
    }

    # Pass 2 (second file arg): output with injection
    /^define[[:space:]]/ {
        if (match($0, /@[^ (]+[(]/)) {
            sym = substr($0, RSTART + 1, RLENGTH - 2)
            defined[sym] = 1
            seen[sym] = 1
        }
        print
        next
    }

    /^declare[[:space:]]/ {
        if (match($0, /@[^ (]+[(]/)) {
            sym = substr($0, RSTART + 1, RLENGTH - 2)
            # Drop declares for symbols defined in this file (velac1 forward-declare bug)
            if (sym in has_define) next
            if (sym in seen) next
            # Keep original declaration to match call sites in this file.
            # Under typed ABI, the manifest may have ptr types but call sites use i64.
            # Replacing creates type mismatch → UB. Linker resolves symbols regardless.
            print
            seen[sym] = 1
        } else {
            print
        }
        next
    }

    { print }

    END {
        for (i = 0; i < n_manifest; i++) {
            s = manifest_sym[i]
            if (!(s in seen)) {
                print manifest_decl[i]
            }
        }
    }
    ' "$input" "$input" > "$output"
done < "$FILE_MAP"

# ---- Phase 3.5: Mark duplicate defines as linkonce_odr ----
# Two categories of duplicates:
# 1. Compiled symbols that also exist in runtime .ll → compiled gets linkonce_odr
#    (runtime shims have the correct implementation, e.g. Pos.new allocates)
# 2. Compiled symbols that appear in multiple compiled files → later gets linkonce_odr
#
# Runtime files are NEVER modified by Phase 3.5.

# First: collect all defines from runtime files
RUNTIME_DEFS="${MANIFEST}.runtime_defs"
> "$RUNTIME_DEFS"

# Read runtime files from the full file_map minus compiled_map
# Runtime files = FILE_MAP entries not in COMPILED_MAP
comm -23 <(sort "$FILE_MAP") <(sort "$COMPILED_MAP") > "${MANIFEST}.runtime_map" 2>/dev/null || true

while IFS=$'\\t' read -r input output; do
    grep -E '^define ' "$output" 2>/dev/null | grep -v -e '^define internal ' -e '^define private ' -e '^define weak ' -e '^define linkonce_odr ' -e '^define weak_odr ' | grep -oE '@[a-zA-Z_][a-zA-Z0-9_.]*' >> "$RUNTIME_DEFS" || true
done < "${MANIFEST}.runtime_map"

if [ -s "$RUNTIME_DEFS" ]; then
    sort -u "$RUNTIME_DEFS" > "${RUNTIME_DEFS}.tmp" && mv "${RUNTIME_DEFS}.tmp" "$RUNTIME_DEFS"
fi

# Now process compiled files
SEEN_FILE="${MANIFEST}.seen_defs"
> "$SEEN_FILE"

while IFS=$'\\t' read -r input output; do
    grep -E '^define ' "$output" 2>/dev/null | grep -v -e '^define internal ' -e '^define private ' | grep -oE '@[a-zA-Z_][a-zA-Z0-9_.]*' | sort -u > "${MANIFEST}.cur_defs" || true

    # Duplicates = symbols seen in previous compiled files OR in runtime files
    DUPES=""
    if [ -s "${MANIFEST}.cur_defs" ]; then
        # Merge seen_defs + runtime_defs for comparison
        sort -u "$SEEN_FILE" "$RUNTIME_DEFS" > "${MANIFEST}.all_prior" 2>/dev/null || true
        if [ -s "${MANIFEST}.all_prior" ]; then
            DUPES=$(comm -12 "${MANIFEST}.all_prior" "${MANIFEST}.cur_defs" 2>/dev/null || true)
        fi
    fi

    if [ -s "${MANIFEST}.cur_defs" ]; then
        sort -u "$SEEN_FILE" "${MANIFEST}.cur_defs" > "${SEEN_FILE}.tmp" && mv "${SEEN_FILE}.tmp" "$SEEN_FILE"
    fi

    if [ -n "$DUPES" ]; then
        echo "$DUPES" > "${MANIFEST}.dupes"
        awk -v dupefile="${MANIFEST}.dupes" '
        BEGIN {
            while ((getline sym < dupefile) > 0) dupes[sym] = 1
        }
        /^define [a-z]/ && !/^define linkonce_odr / && !/^define internal / && !/^define private / && !/^define weak / {
            if (match($0, /@[a-zA-Z_][a-zA-Z0-9_.]*/)) {
                sym = substr($0, RSTART, RLENGTH)
                if (sym in dupes) sub(/^define /, "define linkonce_odr ")
            }
        }
        { print }
        ' "$output" > "${output}.tmp" && mv "${output}.tmp" "$output"
    fi
done < "$COMPILED_MAP"

# ── Phase 3.5b: Privatize compiled linkonce_odr that conflict with runtime ──
# When a compiled file defines a linkonce_odr function that also exists in
# runtime .ll with a DIFFERENT return type, downgrade the compiled version
# to internal. This prevents LLVM UB from mismatched linkonce_odr signatures.
# (e.g., types.vl defines str_eq → i1, runtime defines str_eq → i64)

# Collect runtime linkonce_odr signatures: symbol<TAB>ret_type
RUNTIME_LOD="${MANIFEST}.runtime_lod"
PHASE35B_MISMATCHES="${MANIFEST}.phase35b_mismatches"
> "$RUNTIME_LOD"
> "$PHASE35B_MISMATCHES"
while IFS=$'\\t' read -r input output; do
    awk '/^define linkonce_odr / {
        line = $0
        sub(/^define linkonce_odr /, "", line)
        if (match(line, /@[a-zA-Z_][a-zA-Z0-9_.]*/)) {
            sym = substr(line, RSTART+1, RLENGTH-1)
            ret = substr(line, 1, RSTART-1)
            gsub(/[ \t]+$/, "", ret)
            print sym "\t" ret
        }
    }' "$output" >> "$RUNTIME_LOD" || true
done < "${MANIFEST}.runtime_map"

if [ -s "$RUNTIME_LOD" ]; then
    while IFS=$'\\t' read -r input output; do
        awk -v rtfile="$RUNTIME_LOD" -v diagfile="$PHASE35B_MISMATCHES" '
        BEGIN {
            while ((getline line < rtfile) > 0) {
                idx = index(line, "\t")
                if (idx > 0) {
                    s = substr(line, 1, idx-1)
                    rt = substr(line, idx+1)
                    rt_ret["@" s] = rt
                }
            }
        }
        /^define linkonce_odr / {
            if (match($0, /@[a-zA-Z_][a-zA-Z0-9_.]*/)) {
                sym = substr($0, RSTART, RLENGTH)
                if (sym in rt_ret) {
                    hdr = $0
                    sub(/^define linkonce_odr /, "", hdr)
                    # Extract return type: everything before @symbol
                    if (match(hdr, /@[a-zA-Z_][a-zA-Z0-9_.]*/)) {
                        ret = substr(hdr, 1, RSTART - 1)
                        gsub(/[ \t]+$/, "", ret)
                    } else { ret = "" }
                    if (ret != rt_ret[sym]) {
                        print sym "\t" rt_ret[sym] "\t" ret "\t" FILENAME >> diagfile
                        sub(/^define linkonce_odr /, "define internal ")
                    }
                }
            }
        }
        { print }
        ' "$output" > "${output}.tmp" && mv "${output}.tmp" "$output"
    done < "$COMPILED_MAP"

    if [ -s "$PHASE35B_MISMATCHES" ]; then
        sort -u "$PHASE35B_MISMATCHES" > "${PHASE35B_MISMATCHES}.tmp" && mv "${PHASE35B_MISMATCHES}.tmp" "$PHASE35B_MISMATCHES"
        awk -F '\t' '$1 != "@str_eq" && $1 != "@str_eq_impl" { print }' "$PHASE35B_MISMATCHES" > "${PHASE35B_MISMATCHES}.unexpected"
        if [ -s "${PHASE35B_MISMATCHES}.unexpected" ]; then
            {
                echo "ERROR: unexpected runtime-vs-compiled linkonce_odr return-type mismatches detected in inject pipeline:"
                awk -F '\t' '{ printf("  %s: runtime=%s compiled=%s file=%s\\n", $1, $2, $3, $4) }' "${PHASE35B_MISMATCHES}.unexpected"
                echo "Known allowlist: @str_eq @str_eq_impl"
            } >&2
            exit 1
        fi
    fi
fi

# ── Phase 3.6: Privatize string constants & dedup global constants ──
# String constants (@.str, @.str.1, ...) are always module-local: make them private.
# Named global constants (e.g. @OPT_NONE) duplicated across modules: linkonce_odr.

SEEN_GLOBALS="${MANIFEST}.seen_globals"
> "$SEEN_GLOBALS"

while IFS=$'\\t' read -r input output; do
    # Phase 3.6a: Make @.str* constants private
    if grep -qE '^@[.]str' "$output" 2>/dev/null; then
        sed -E 's/^(@[.]str[0-9.]*) = constant /\\1 = private unnamed_addr constant /' "$output" > "${output}.tmp" && mv "${output}.tmp" "$output"
    fi

    # Phase 3.6b: Dedup named global constants across compiled files
    grep -E '^@[A-Z_][A-Z_0-9]* = constant ' "$output" 2>/dev/null | grep -oE '^@[A-Z_][A-Z_0-9]*' | sort -u > "${MANIFEST}.cur_globals" || true

    if [ -s "${MANIFEST}.cur_globals" ] && [ -s "$SEEN_GLOBALS" ]; then
        DUP_GLOBALS=$(comm -12 "$SEEN_GLOBALS" "${MANIFEST}.cur_globals" 2>/dev/null || true)
        if [ -n "$DUP_GLOBALS" ]; then
            echo "$DUP_GLOBALS" > "${MANIFEST}.dup_globals"
            awk -v dupefile="${MANIFEST}.dup_globals" '
            BEGIN {
                while ((getline sym < dupefile) > 0) dupes[sym] = 1
            }
            /^@[A-Z_][A-Z_0-9]* = constant / {
                if (match($0, /^@[A-Z_][A-Z_0-9]*/)) {
                    sym = substr($0, RSTART, RLENGTH)
                    if (sym in dupes) sub(/ = constant /, " = linkonce_odr constant ")
                }
            }
            { print }
            ' "$output" > "${output}.tmp" && mv "${output}.tmp" "$output"
        fi
    fi

    if [ -s "${MANIFEST}.cur_globals" ]; then
        sort -u "$SEEN_GLOBALS" "${MANIFEST}.cur_globals" > "${SEEN_GLOBALS}.tmp" && mv "${SEEN_GLOBALS}.tmp" "$SEEN_GLOBALS"
    fi
done < "$COMPILED_MAP"
"""

vela_inject_declarations = rule(
    implementation = _vela_inject_declarations_impl,
    attrs = {
        "srcs": attr.label_list(
            mandatory = True,
            doc = "Compiled .ll files (from vela_compile/vela_library) — get Phase 3 + 3.5",
        ),
        "runtime": attr.label_list(
            default = [],
            doc = "Runtime .ll files (hand-written) — get Phase 3 inject only, no Phase 3.5 dedup",
        ),
    },
)

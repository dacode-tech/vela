# P-LIVE-050 Phase 1 — shared awk script for the cross-module struct
# field-types manifest.
#
# Both `vela_struct_types_manifest` (defs.bzl) and the in-line two-pass
# logic in `vela_multi_test` / `vela_library` (multi_test.bzl, defs.bzl)
# need to extract `__field_get_<F>` getter signatures from .ll files
# into a TSV. Keeping the awk in one place avoids drift if the canonical
# format ever changes.
#
# TSV format (TAB-separated, '#' = comment line, blank = skipped):
#   Type<TAB>Field<TAB>FieldType<TAB>Index
#
# Index is the 0-based ordinal of (Type, Field) seen across input files.
# velac2 codegen emits getters in struct-field declaration order, so the
# awk's first-seen ordering matches the source-level field index.

# Note: Starlark string literals don't support raw-string syntax, so the
# backslashes in this awk are intentionally double-escaped.
AWK_STRUCT_TYPES_EXTRACTOR = """BEGIN { print "# P-LIVE-050 Phase 1 struct-types manifest"; print "# Type\\tField\\tFieldType\\tIndex" }
/^define / {
    line = $0
    sub(/^define[ \\t]+/, "", line)
    sub(/^linkonce_odr[ \\t]+/, "", line)
    sub(/^weak_odr[ \\t]+/, "", line)
    sub(/^external[ \\t]+/, "", line)
    sub(/^available_externally[ \\t]+/, "", line)
    sub(/^common[ \\t]+/, "", line)
    sub(/^internal[ \\t]+/, "", line)
    if (!match(line, /@/)) next
    ret_type = substr(line, 1, RSTART-1)
    gsub(/[ \\t]+$/, "", ret_type)
    gsub(/^[ \\t]+/, "", ret_type)
    rest = substr(line, RSTART+1)
    if (!match(rest, /\\(/)) next
    fn_name = substr(rest, 1, RSTART-1)
    sep = index(fn_name, ".__field_get_")
    if (sep == 0) next
    ty = substr(fn_name, 1, sep-1)
    fld = substr(fn_name, sep + length(".__field_get_"))
    if (ty == "" || fld == "") next
    key = ty SUBSEP fld
    if (key in seen) next
    seen[key] = 1
    if (!(ty in count)) count[ty] = 0
    idx = count[ty]
    count[ty] = idx + 1
    print ty "\\t" fld "\\t" ret_type "\\t" idx
}
"""

# P-LIVE-050 Phase 2 — shared awk script for the cross-module
# function-types manifest. Mirrors `vela_func_types_manifest` in
# defs.bzl so that vela_multi_test's two-pass pipeline produces an
# identical TSV. TSV format:
#   fn_name<TAB>ret_llvm_type<TAB>p0_llvm_type<TAB>p1_llvm_type...
# Only rows where some type is non-i64 are emitted (the all-i64 case
# requires no special handling on the consumer side).
AWK_FUNC_TYPES_EXTRACTOR = """/^define / && !/^define internal / {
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
"""

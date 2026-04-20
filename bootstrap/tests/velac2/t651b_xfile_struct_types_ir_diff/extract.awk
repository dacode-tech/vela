BEGIN { print "# t651b struct-types manifest" }
/^define / {
    line = $0
    sub(/^define[ \t]+/, "", line)
    sub(/^linkonce_odr[ \t]+/, "", line)
    sub(/^weak_odr[ \t]+/, "", line)
    sub(/^external[ \t]+/, "", line)
    sub(/^available_externally[ \t]+/, "", line)
    sub(/^common[ \t]+/, "", line)
    sub(/^internal[ \t]+/, "", line)
    if (!match(line, /@/)) next
    ret_type = substr(line, 1, RSTART-1)
    gsub(/[ \t]+$/, "", ret_type)
    gsub(/^[ \t]+/, "", ret_type)
    rest = substr(line, RSTART+1)
    if (!match(rest, /\(/)) next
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
    print ty "\t" fld "\t" ret_type "\t" idx
}

# TD-STORE-WIDTH-01 guard: `*p = 0` lowers from the type of the RHS, never from
# the pointee, so a NUL terminator written through a `&u8` is a `store i64` --
# EIGHT bytes (src/codegen/stmt.vl, `LLVMBuildStore(ctx.builder, effective_rhs,
# ptr_val)`). Every file-reading path in the compiler buys its buffer from
# `__vela_page_alloc`, which is a bare anonymous `mmap` of exactly the requested
# size (bootstrap/stage1/stdlib0/runtime/platform.ll), so the mapping is
# `round_up(request, P)` and an 8-byte write at `buf + bytes_read` leaves it
# whenever `bytes_read mod P` is one of the top SEVEN residues. Allocating
# `+ 8` instead of `+ 1` puts `[n, n+8)` inside the request unconditionally.
#
# THIS IS A REGRESSION TEST FOR A CRASH THAT WAS MEASURED, NOT DERIVED. On
# macOS ARM64 (P = 16384) the pre-`+ 8` `velac2_self` -- the binary
# `//bootstrap/stage2:vela` copies -- exits 139 on inputs of 16377..16383 bytes
# and 0 on 16376 and 16384, i.e. exactly the seven residues and no others, and
# the `lsp` subcommand dies on a `Content-Length` in the same window. The
# window is expressed here as `N - 1 .. N - 7` for an `N` that every plausible
# page size divides, so the same file sizes are on the edge at 4 KiB, 16 KiB and
# 64 KiB pages and the test needs no per-platform table.
#
# WHAT THIS TEST CANNOT PROMISE, MEASURED: an out-of-bounds store faults only if
# the page after the mapping is unmapped, and that is a kernel layout question,
# not a language one. A C probe under Linux ARM64 (P = 4096) faulted for two
# freshly placed mappings and did NOT fault for one that reused a hole freed
# earlier in the process. So this test can be green on a broken tree on some
# host, and it can never be red on a correct one -- it has no false-failure
# mode, which is the property a build gate has to have. That asymmetry is why
# the seven sizes are all exercised rather than one, and why the fail-closed
# checks below matter more than usual: on a host where the fault does not
# happen, the only thing standing between "PASS" and "measured nothing" is them.
#
# FAIL-CLOSED (rc 2, distinct from a real finding at rc 1):
#   * the page size must be derivable and must divide the window base, so a
#     `getconf` that returns junk cannot silently pick an off-edge size;
#   * every generated input is re-measured with `wc -c` and must be EXACTLY the
#     intended byte count, because an input one byte off the edge is an input
#     that proves nothing;
#   * every compile must emit a `define`, and every `lsp` exchange must produce
#     a `Content-Length` reply, so "exit 0 because it did nothing" is not a pass.
#
# See scripts/check_stmt_continuation.py and
# bazel/rules_vela/stmt_continuation_test.bzl for the SEPARATE defect at the
# same eight sites (P-LIVE-079, the mis-parse that hid this one by deleting the
# store) and docs/stage2/TECH_DEBT.md for both rows.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

_SCRIPT = """#!/bin/sh
set -eu
%s
C="%s"
T="${TEST_TMPDIR:-/tmp}"
fail=0

P=$(getconf PAGE_SIZE 2>/dev/null || getconf PAGESIZE 2>/dev/null || echo x)
case "$P" in '' | *[!0-9]*) P=0 ;; esac
if [ "$P" -lt 4096 ]; then
    echo "FAIL: could not derive a page size (got '$P')" >&2
    exit 2
fi
N=65536
while [ "$N" -lt "$P" ]; do N=$((N * 2)); done
if [ $((N %% P)) -ne 0 ]; then
    echo "FAIL: page size $P does not divide the window base $N" >&2
    exit 2
fi
echo "page size $P; edge window $((N - 7))..$((N - 1)); control $((N - 8))"

# Exactly $1 bytes of compilable Vela: a 33-byte program, a comment filler, a
# newline. Re-measured, because an input off the edge tests nothing.
gen() {
    printf 'fn main() void {\\n    return\\n}\\n// ' > "$2"
    head -c $(($1 - 34)) /dev/zero | tr '\\0' x >> "$2"
    printf '\\n' >> "$2"
    got=$(wc -c < "$2" | tr -d ' ')
    if [ "$got" -ne "$1" ]; then
        echo "FAIL: generated $got bytes, wanted $1 -- input is off the page edge" >&2
        exit 2
    fi
}

compile_at() {
    src="$T/edge_$1.vl"
    out="$T/edge_$1.ll"
    gen "$1" "$src"
    rc=0
    $_VELA_TMOUT "$C" "$src" -o "$out" > /dev/null 2>&1 || rc=$?
    if [ "$rc" -ne 0 ]; then
        echo "  FAIL compile size=$1 rc=$rc ($2) -- 139 is the 8-byte NUL store leaving the mapping"
        fail=1
        return 0
    fi
    if ! grep -q '^define' "$out" 2>/dev/null; then
        echo "  FAIL compile size=$1 rc=0 but no 'define' in the output -- nothing was compiled"
        fail=1
        return 0
    fi
    echo "  ok   compile size=$1 ($2)"
}

# The externally driven path: `length` here is a client's Content-Length, so
# this window is reachable by anything that can talk to the language server.
LH='{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"pad":"'
LT='"}}'
lsp_at() {
    body="$T/lsp_$1.body"
    msg="$T/lsp_$1.txt"
    out="$T/lsp_$1.out"
    pad=$(($1 - ${#LH} - ${#LT}))
    {
        printf '%%s' "$LH"
        head -c "$pad" /dev/zero | tr '\\0' x
        printf '%%s' "$LT"
    } > "$body"
    got=$(wc -c < "$body" | tr -d ' ')
    if [ "$got" -ne "$1" ]; then
        echo "FAIL: lsp body is $got bytes, wanted $1 -- off the page edge" >&2
        exit 2
    fi
    { printf 'Content-Length: %%d\\r\\n\\r\\n' "$1"; cat "$body"; } > "$msg"
    rc=0
    $_VELA_TMOUT "$C" lsp < "$msg" > "$out" 2>/dev/null || rc=$?
    if [ "$rc" -ne 0 ]; then
        echo "  FAIL lsp    length=$1 rc=$rc ($2)"
        fail=1
        return 0
    fi
    if ! grep -q 'Content-Length' "$out" 2>/dev/null; then
        echo "  FAIL lsp    length=$1 rc=0 but no reply -- the exchange did not happen"
        fail=1
        return 0
    fi
    echo "  ok   lsp    length=$1 ($2)"
}

j=1
while [ "$j" -le 7 ]; do
    compile_at $((N - j)) "edge -$j"
    lsp_at $((N - j)) "edge -$j"
    j=$((j + 1))
done
compile_at $((N - 8)) "control, just outside"
lsp_at $((N - 8)) "control, just outside"

if [ "$fail" -ne 0 ]; then
    echo "" >&2
    echo "FAIL: allocate '+ 8', not '+ 1', beside every '*nul_at = 0'." >&2
    echo "      The store lowers from the RHS type and writes 8 bytes." >&2
    echo "      TD-STORE-WIDTH-01." >&2
    exit 1
fi
echo "PASS: 16 exchanges over the 7-residue window and its control"
"""

def _vela_page_edge_test_impl(ctx):
    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(
        script,
        _SCRIPT % (TEST_TIMEOUT_RESOLVE, ctx.file.compiler.short_path),
        is_executable = True,
    )
    return [DefaultInfo(
        executable = script,
        runfiles = ctx.runfiles(files = [ctx.file.compiler]),
    )]

vela_page_edge_test = rule(
    implementation = _vela_page_edge_test_impl,
    test = True,
    attrs = {
        "compiler": attr.label(
            allow_single_file = True,
            mandatory = True,
            doc = "The compiler to drive. It must be one built from `src/**` " +
                  "-- the defect is only reachable in a binary that actually " +
                  "EMITS the deref store, and neither velac1 nor the bridge " +
                  "compiler does (see stmt_continuation_test.bzl).",
        ),
    },
)

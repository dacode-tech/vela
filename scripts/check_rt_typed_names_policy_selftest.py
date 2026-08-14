#!/usr/bin/env python3
"""Self-test for the Pass 1c gate END TO END -- criterion (c)'s spelling policy.

TD-OPT-05u. Split out of `check_rt_typed_names_selftest.py`, which went over the
700-LOC cap when item 1's whitespace-position, multi-line and phantom fixtures
were added to it. The seam is the one the file already had: the sibling runner
asserts on the PARSE, by calling `parse_registrations` in-process and comparing
the dict; every case here RUNS THE GATE as a subprocess and matches its report.
Nothing here calls the parser directly and nothing there spawns a process.

WHAT IS ASSERTED HERE, AND WHY IT IS A DIFFERENT LAYER

  * criterion (c) -- a declaration of a registered name whose return-type
    SPELLING is not one its kind allows. `_KIND_RETURN_SPELLINGS` is the policy;
    P-LIVE-074 is why it is a set of spellings and not a type comparison
    (`byte_at`'s 45 `u64` / 8 `i64` was filed as a criterion-(c) failure three
    times and is not one, because both resolve to `ty_i64`);
  * criterion (a)'s REPORTING -- that a bodied definition becomes rc 1 with a
    message naming the file, the line and the registered kind. The classifier
    that FINDS it is `vela_vl_fn_classify.py` and its own fixtures are in
    `vela_vl_fn_classify_selftest.py`, asserting the exact triple `scan_sources`
    returns; what this file adds is that the gate acts on it;
  * the two fail-closed pins that can only be seen from outside -- `--expect-names`
    tripping, and an unknown return kind being rejected by NAME rather than being
    reported as a count mismatch (which would send the reader to the BUILD file
    instead of to `_KIND_RETURN_SPELLINGS`).

`//bootstrap/stage2:rt_typed_names_test` is a threshold-0 gate over ordinary Vela
source, so it has both failure directions:

  * a FALSE POSITIVE breaks the build on innocent code;
  * a FALSE NEGATIVE is worse and quieter -- the gate reports PASS while the
    compiler emits `define void @f` ending in `ret i64 0`.

Fixtures are inline rather than a testdata/ tree, following
`check_return_abi_selftest.py`. Each case is (name, {filename: source}, expected
rc, expected substrings in the output).

Run directly, or via
`bazel test //bootstrap/tests:check_rt_typed_names_policy_selftest`.
"""

import os
import shutil
import subprocess
import sys
import tempfile

# The minimal stand-in for bridge/codegen/typed_abi_rt.vl. THREE COPIES OF THIS
# TABLE EXIST, one per runner that needs one (here, the parse runner and the
# evidence runner), and the duplication is safe for a mechanical reason rather
# than a hopeful one: every case that MUTATES it asserts the substitution
# applied and fails loudly as "TABLE changed shape and this case is now vacuous"
# if it did not. A shared copy would need this file in the other runners'
# runfiles, which is a BUILD edge for a fixture; the vacuity guard is the
# cheaper answer and it is the one already in the tree.
TABLE = '''
fn register_rt_ptr1(ctx: &mut CodegenCtx, name: string, p0: u64,
                    local_defs: &List<string>) void {}
fn register_rt_void1(ctx: &mut CodegenCtx, name: string, p0: u64,
                     local_defs: &List<string>) void {}
fn register_rt_i64_2(ctx: &mut CodegenCtx, name: string, p0: u64, p1: u64,
                     local_defs: &List<string>) void {}

pub fn register_runtime_typed_fns_bridge(ctx: &mut CodegenCtx) void {
    register_rt_ptr1(ctx, "__vela_i64_to_string", ctx.ty_i64, local_defs)
    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)
    register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64, local_defs)
    // register_rt_void1(ctx, "commented_out_name", ctx.ty_ptr, local_defs)
}
'''


# Every case is scanned against TABLE, whose registered set is exactly
# {__vela_i64_to_string: ptr, println: void, byte_at: i64}.
CASES = [
    # ---------------- clean baseline ----------------
    ('clean', {
        'a.vl': ('fn println(s: string) void\n'
                 'fn __vela_i64_to_string(v: i64) string\n'
                 'fn byte_at(s: string, i: i64) i64\n'),
    }, 0, ['PASS', '0 unparsed']),

    # THE GATE'S DEFINITION-REPORTING PATH, end to end. The classifier's own
    # fixtures moved to vela_vl_fn_classify_selftest.py in TD-OPT-05u, where they
    # assert the exact (path, line, name) triple rather than a substring of this
    # report; what stays here is the layer they cannot reach -- that a `def`
    # becomes rc 1 with a message naming the file, the line and the kind.
    ('bodied_same_line', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': 'pub fn println(s: string) void {\n    emit(s)\n}\n',
    }, 1, ['DEFINITION', 'b.vl:1']),

    # A ptr-registered name is guarded for definitions too, even though its
    # return type is deliberately not compared.
    ('bodied_ptr_name', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': 'pub fn __vela_i64_to_string(v: i64) string {\n    return ""\n}\n',
    }, 1, ['DEFINITION', '__vela_i64_to_string']),

    # ---------------- the return-type rot mode ----------------
    ('void_name_declared_i64', {
        'a.vl': 'fn println(s: string) i64\n',
    }, 1, ['disagree', 'a.vl:1', 'i64']),

    ('void_name_declared_u64', {
        'a.vl': 'fn println(s: string) u64\n',
    }, 1, ['disagree', 'u64']),

    # A ptr name declared `u64` is NOT a finding: under the all-i64 bridge ABI
    # the source spelling of a ptr return is not evidence (P-LIVE-059), which
    # is why `ptr` is the one kind with no spelling policy.
    ('ptr_name_declared_u64_is_ok', {
        'a.vl': 'fn println(s: string) void\nfn __vela_i64_to_string(v: i64) u64\n',
    }, 0, ['PASS']),

    # ---------------- the i64 kind (TD-OPT-05e phase 2b) ----------------
    # `i64` is the third return kind and the first whose LLVM type has more than
    # one Vela spelling. Widening to a new kind has TWO fail-open halves, the
    # regex and the spelling policy; the u64/i64 case below is phase 2b's finding.
    ('i64_name_declared_i64', {
        'a.vl': 'fn println(s: string) void\nfn byte_at(s: string, i: i64) i64\n',
    }, 0, ['PASS']),

    # THE PHASE-2B FINDING, as a fixture. `byte_at` is declared `-> u64` in 45
    # of the tree's 53 declarations and `-> i64` in 8, and that split was filed
    # as a criterion-(c) failure three times. resolve_vela_to_llvm_type maps
    # both spellings to ty_i64, so it is not a disagreement at all. If someone
    # later "tightens" _KIND_RETURN_SPELLINGS['i64'] to {'i64'}, the real gate
    # goes red on 45 innocent declarations -- this case is what stops that
    # landing.
    ('i64_name_declared_u64_is_ok', {
        'a.vl': 'fn println(s: string) void\nfn byte_at(s: string, i: u64) u64\n',
    }, 0, ['PASS']),

    ('i64_name_declared_both_spellings_is_ok', {
        'a.vl': 'fn println(s: string) void\nfn byte_at(s: string, i: u64) u64\n',
        'b.vl': 'fn byte_at(s: string, i: i64) i64\n',
    }, 0, ['PASS']),

    # `bool` is ctx.ty_i1, a genuinely different LLVM type -- this is the
    # `str_eq` 11-`bool`/17-`i64` shape, and it MUST be a finding. It is the
    # case that proves the u64 acceptance above is a normalisation and not a
    # hole.
    ('i64_name_declared_bool_disagrees', {
        'a.vl': 'fn println(s: string) void\nfn byte_at(s: string, i: i64) bool\n',
    }, 1, ['disagree', 'a.vl:2', 'table says i64', 'allowed: i64/u64']),

    # `string` resolves to ty_ptr.
    ('i64_name_declared_string_disagrees', {
        'a.vl': 'fn println(s: string) void\n'
                'fn byte_at(s: string, i: i64) string\n',
    }, 1, ['disagree', 'table says i64']),

    # resolve_vela_to_llvm_type's LAST line sends an unrecognised type name to
    # ty_i64, so the compiler would in fact treat this as i64. It is still a
    # finding, deliberately: the spelling set is explicit and excludes the
    # fallback, so a type nobody anticipated gets reported rather than accepted.
    # Deriving the set from the fallback is the fail-open version of this check.
    ('i64_name_declared_unknown_type_is_still_a_finding', {
        'a.vl': 'fn println(s: string) void\n'
                'fn byte_at(s: string, i: i64) Whatever\n',
    }, 1, ['disagree', 'Whatever', 'table says i64']),

    # No return annotation means VOID (build_and_register_typed_fn_type:
    # `var typed_ret = ctx.ty_void`), so an unannotated declaration of an i64
    # name is a real disagreement. `vela_vl_fn_classify.classify_fn` already
    # reports '' as 'void' (its `unannotated_declaration_is_void` case pins
    # that), which is what makes this work for the void kind; it must not read
    # as "unspecified, therefore fine" for i64.
    ('i64_name_unannotated_disagrees', {
        'a.vl': 'fn println(s: string) void\nfn byte_at(s: string, i: i64)\n',
    }, 1, ['disagree', 'table says i64', 'void']),

    # The definition scan covers the new kind too.
    ('bodied_i64_name', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': 'pub fn byte_at(s: string, i: i64) i64 {\n    return 0\n}\n',
    }, 1, ['DEFINITION', 'byte_at', 'registered as i64']),

    # A registration whose helper name ends in a digit-bearing kind infix must
    # still have its NAME read from the right offset. `register_rt_i64_2`'s
    # `_2` is matched by the regex's `\\w*` tail; if the tail were dropped the
    # match would end mid-identifier and _NAME_AT_RE would not find the literal,
    # which parse_table turns into a hard failure rather than a miss.
    ('i64_registration_name_is_read_at_the_right_offset', {
        'a.vl': 'fn println(s: string) void\nfn byte_at(s: string, i: u64) u64\n',
    }, 0, ['PASS', '3 names', '1 i64']),

    # A commented-out registration must not enter the table; if it did,
    # --expect-names would trip and this case would fail for the wrong reason.
    ('commented_registration_not_in_table', {
        'a.vl': 'fn println(s: string) void\nfn commented_out_name(x: i64) i64\n',
    }, 0, ['PASS', '3 names']),

    ('zero_declarations_is_a_failure', {
        'a.vl': 'const x: i64 = 1\n',
    }, 1, ['zero declarations']),
]


def run_case(checker_path, table_text, files, expect_names):
    tmp = tempfile.mkdtemp(prefix='rt_typed_names_selftest_')
    try:
        table_path = os.path.join(tmp, 'typed_abi_rt.vl')
        with open(table_path, 'w', encoding='utf-8') as fh:
            fh.write(table_text)
        listing = os.path.join(tmp, 'files.txt')
        paths = []
        for name, text in sorted(files.items()):
            p = os.path.join(tmp, name)
            # newline='' so a fixture's lone `\r` reaches the checker as a
            # `\r`; the default would rewrite it to `\n` and the fixture
            # would silently test a different construct.
            with open(p, 'w', encoding='utf-8', newline='') as fh:
                fh.write(text)
            paths.append(p)
        with open(listing, 'w', encoding='utf-8') as fh:
            fh.write('\n'.join(paths) + '\n')
        proc = subprocess.run(
            [sys.executable, checker_path,
             '--table', table_path, '--file-list', listing,
             '--expect-names', str(expect_names)],
            capture_output=True, text=True,
        )
        # Report paths relative to tmp so fixtures can assert on `b.vl:1`.
        return (proc.returncode,
                (proc.stdout + proc.stderr).replace(tmp + os.sep, ''))
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    checker = sys.argv[1] if len(sys.argv) > 1 else \
        os.path.join(here, 'check_rt_typed_names.py')
    if not os.path.exists(checker):
        print("FAIL: checker not found: %s" % checker)
        return 1

    # The registered set this file's cases are written against. Asserted rather
    # than assumed: if TABLE ever stops registering exactly these three, every
    # case below is measuring something other than what its name says.
    table = {'__vela_i64_to_string': 'ptr', 'println': 'void', 'byte_at': 'i64'}

    failures = 0
    for name, files, want_rc, want_substrings in CASES:
        rc, out = run_case(checker, TABLE, files, len(table))
        problems = []
        if rc != want_rc:
            problems.append("rc %d, expected %d" % (rc, want_rc))
        for s in want_substrings:
            if s not in out:
                problems.append("missing %r in output" % s)
        if problems:
            failures += 1
            print("FAIL %s: %s" % (name, '; '.join(problems)))
            print('\n'.join('       | ' + ln for ln in out.splitlines()))
        else:
            print("ok   %s" % name)

    # --expect-names is the fail-closed pin; verify it actually trips.
    rc, out = run_case(checker, TABLE, {'a.vl': 'fn println(s: string) void\n'},
                       len(table) + 1)
    if rc != 1 or 'expected %d' % (len(table) + 1) not in out:
        failures += 1
        print("FAIL expect_names_mismatch: rc %d\n%s" % (rc, out))
    else:
        print("ok   expect_names_mismatch")

    # END-TO-END for the hole review found, and it needs its own TABLE because
    # the whole point is a table this script's kind policy does not cover.
    #
    # A NEW KIND SWAPPED FOR AN OLD ENTRY KEEPS THE COUNT CONSTANT, which is why
    # `--expect-names` is passed the UNCHANGED `len(table)` here: with an
    # alternation-based pattern this exact input printed `PASS` at rc 0 while
    # registering `str_eq` -- a name with a real bodied definition -- over it.
    # The run must now fail on the KIND, before any scanning happens, and must
    # say so rather than reporting a count mismatch, which would send the reader
    # to the BUILD file instead of to _KIND_RETURN_SPELLINGS.
    unknown_kind_table = TABLE.replace(
        '    register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64, '
        'local_defs)\n',
        '    register_rt_i32_2(ctx, "str_eq", ctx.ty_ptr, ctx.ty_ptr, '
        'local_defs)\n',
    )
    if unknown_kind_table == TABLE:
        failures += 1
        print("FAIL unknown_kind_rejected: the fixture's substitution did not "
              "apply; TABLE changed shape and this case is now vacuous")
    else:
        rc, out = run_case(checker, unknown_kind_table,
                           {'a.vl': 'fn println(s: string) void\n'}, len(table))
        problems = []
        if rc != 1:
            problems.append("rc %d, expected 1" % rc)
        for s in ('register_rt_i32_2', 'not one of', '_KIND_RETURN_SPELLINGS'):
            if s not in out:
                problems.append("missing %r" % s)
        # Must NOT be reported as a count problem: the count is unchanged.
        if 'expected' in out and 'names, expected' in out:
            problems.append("reported as an --expect-names mismatch, but the "
                            "count did not move; the kind is the finding")
        if problems:
            failures += 1
            print("FAIL unknown_kind_rejected: %s" % '; '.join(problems))
            print('\n'.join('       | ' + ln for ln in out.splitlines()))
        else:
            print("ok   unknown_kind_rejected")

    # ONE total for this suite. `+ 2` for the runs that need their own
    # arguments rather than the shared TABLE/expect pair -- the --expect-names
    # trip and the unknown-kind rejection. Every case here goes through
    # `run_case`, so the denominator is the whole file and there is no second
    # class of check to account for separately; the direct assertions on the
    # parse are in the sibling runner and carry their own counter. Printing two
    # different totals for one suite is the defect this counter replaced.
    total = len(CASES) + 2
    print()
    if failures:
        print("%d of %d countable case(s) FAILED" % (failures, total))
        return 1
    print("PASS: %d countable cases" % total)
    return 0


if __name__ == '__main__':
    sys.exit(main())

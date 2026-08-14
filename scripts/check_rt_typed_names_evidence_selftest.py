#!/usr/bin/env python3
"""Self-test for criterion (b) -- `check_rt_typed_names.py --evidence`.

TD-OPT-05p phase 1. Split out of `check_rt_typed_names_selftest.py`, which was
over the 700-LOC cap once the parameter-comparison fixtures review demanded were
added to it, at the seam both reviewers named: the `EVIDENCE_*` fixtures,
`_GOOD_TSV`, `EVIDENCE_CASES` and `run_evidence_case` are the whole `--evidence`
surface and nothing in the other runners references them. Re-derive the sizes
with `wc -l scripts/check_rt_typed_names*.py`; the figure this paragraph used to
carry ("reached exactly 700/700") described an intermediate development state
present in NO commit, so measurement could neither confirm nor refute it while it
justified a structural decision. TD-OPT-05u item 5.

Every case runs against the SAME clean `.vl` corpus, so criteria (a) and (c) are
silent and any failure reported is a (b) one -- asserted in the loop, because a
fixture that starts also reporting a DEFINITION has drifted off what its name
claims. `scripts/vela_rt_evidence.py` is canonical for what (b) covers.

Every negative fixture here was demonstrated load-bearing by removing the check
it names from `scripts/vela_rt_evidence.py` (or `check_rt_typed_names.py`, for
the registration-side ones) and watching exactly that fixture, and only that
fixture, go red. `register_rt_zzz9` in the sibling runner is the precedent for
wanting the demonstration rather than assuming it.

THE PARAMETER CASES ARE THE POINT OF THIS FILE EXISTING. Phase 1 landed with
`parse_table` discarding the helper's arity suffix and `check_evidence` comparing
only the return type, so the TSV's parameter list was checked against the `.ll` it
had been generated from -- circular -- and against nothing else. Both reviewers
independently demonstrated two registrations that flatly contradict the `define`
the TSV cites and passed both gates green. `evidence_registered_params_disagree`,
`evidence_registered_ret_disagree` and `evidence_arity_disagrees_with_args` are
those mutations, plus the arity cross-check that catches the shape neither of
them does.

Run directly, or via `bazel test //bootstrap/tests:check_rt_typed_names_evidence_selftest`.
"""

import os
import shutil
import subprocess
import sys
import tempfile

# The same minimal stand-in for bridge/codegen/typed_abi_rt.vl the sibling runner
# uses -- three names, one per kind -- but with the `local_defs` terminator the
# real helpers all take, because since review that terminator is REQUIRED and its
# absence is a hard failure. A fixture table that omitted it would test a shape
# the gate refuses.
#
# `register_rt_i64_2` (TD-OPT-05e phase 2b) is spelled with the `_` separator the
# real helper uses, so the `\\w*` tail of `_REGISTER_CALL_RE` is exercised on a
# kind whose infix ends in a digit, and `resolve_arity` on a suffix that needs the
# separator stripped.
#
# The helper DEFINITIONS are wrapped at the parameter list, as the real file
# writes them; the sibling runner asserts that a definition broken across lines
# is still not a registration.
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

EVIDENCE_VL = {'a.vl': ('fn println(s: string) void\n'
                        'fn __vela_i64_to_string(v: i64) string\n'
                        'fn byte_at(s: string, i: i64) i64\n')}

# `byte_at` carries `weak` deliberately: linkage keywords between `define` and
# the return type are 7025 of `//bootstrap/stage2:injected_ll`'s 13224 headers,
# and a parser that mistook one for the return type would go unnoticed by every
# other fixture here.
EVIDENCE_LL = {
    'rt.ll': ('define ptr @__vela_i64_to_string(i64 %val) {\n'   # line 1
              '  ret ptr null\n'
              '}\n'
              '\n'
              'define void @println(ptr %s) {\n'                  # line 5
              '  ret void\n'
              '}\n'
              '\n'
              'define weak i64 @byte_at(ptr %self, i64 %index) {\n'  # line 9
              '  ret i64 0\n'
              '}\n'),
    # A second, DISAGREEING definition of a table name, for the multi-row case.
    # The real table has three such names (__vela_page_alloc, __vela_free,
    # __vela_eventfd_signal_fd) because a BUILD `select()` picks one branch.
    'rt2.ll': 'define void @println(i64 %s) {\n  ret void\n}\n',
    # TWO `define`s ON ONE LINE, which is valid IR and became reachable for these
    # gates in this same phase, when vela_ll_defines stopped anchoring on
    # `^[ \t]*define`. `check_evidence` keyed its per-file cache `{line: entry}`
    # and so kept only the LAST of them; the three fixtures using this file pin
    # both list elements and the not-found message. Latent rather than live
    # before the fix -- three other checks catch a real occurrence -- but the
    # collapse was in the one check whose whole job is "the cited line really
    # holds this `define`".
    'rt3.ll': ('define void @println(ptr %s) { ret void }'
               ' define weak ptr @__vela_i64_to_string(i64 %v)'
               ' { ret ptr null }\n'),
    # THE SAME NAME TWICE ON ONE LINE, with DIFFERENT signatures. Distinct from
    # rt3.ll, which holds two different names on one line: this is the shape
    # `check_evidence`'s `len(mine) > 1` branch exists for, and a `file:line`
    # citation cannot pick between them. Reachable only because
    # `vela_ll_defines` stopped anchoring on `^[ \t]*define` in TD-OPT-05p phase
    # 1 -- that same phase made the shape findable and left the branch
    # unfixtured, which is TD-OPT-05u item 3. `llvm-as` rejects the pair outright
    # as an invalid redefinition, so this is malformed IR the gate must REPORT
    # rather than silently resolve by taking one of them.
    'rt4.ll': ('define void @println(ptr %s) { ret void }'
               ' define weak void @println(i64 %s) { ret void }\n'),
}

_GOOD_TSV = ('__vela_i64_to_string\tptr\trt.ll\t1\tptr (i64)\n'
             'byte_at\ti64\trt.ll\t9\ti64 (ptr, i64)\n'
             'println\tvoid\trt.ll\t5\tvoid (ptr)\n')

# (name, tsv text, --expect-evidence-rows, expected rc, expected substrings).
EVIDENCE_CASES = [
    ('evidence_clean', _GOOD_TSV, 3, 0,
     ['PASS: criterion (b)', '3 rows', 'RETURN TYPE AND THE PARAMETERS',
      'the linked artifact']),

    # SET EQUALITY, both directions -- the checks that stop the TSV rotting into
    # decoration, which is a data file's only interesting failure mode.
    ('evidence_missing_row',
     _GOOD_TSV.replace('println\tvoid\trt.ll\t5\tvoid (ptr)\n', ''), 2, 1,
     ['criterion-(b) problem', 'println', 'NO row']),

    ('evidence_extra_row',
     _GOOD_TSV + 'strlen\tvoid\trt.ll\t5\tvoid (ptr)\n', 4, 1,
     ['strlen', 'NOT registered by the table']),

    # Also trips the signature/kind check, correctly: a row wrong in two places
    # should say so twice.
    ('evidence_kind_mismatch',
     _GOOD_TSV.replace('println\tvoid\t', 'println\tptr\t'), 3, 1,
     ['TSV says kind ptr, the table registers it as void']),

    # Kind agrees with the table but not with its own signature: a `void` row
    # whose signature returns `ptr` must not pass by being internally split.
    ('evidence_signature_kind_inconsistent',
     _GOOD_TSV.replace('void\trt.ll\t5\tvoid (ptr)',
                       'void\trt.ll\t5\tptr (ptr)'), 3, 1,
     ['TSV kind void but its signature returns ptr']),

    # THE PARAMETER HALF, from the TSV side. A row whose parameter list is not
    # what the table registers is a finding even though its return type is.
    # Before review this passed: the parameters were compared against the `.ll`
    # the row was generated from and against nothing else.
    ('evidence_row_params_not_what_table_registers',
     _GOOD_TSV.replace('void (ptr)', 'void (i64)'), 3, 1,
     ['the table registers `void (ptr)`, the TSV row says `void (i64)`']),

    ('evidence_row_param_count_short',
     _GOOD_TSV.replace('i64 (ptr, i64)', 'i64 (ptr)'), 3, 1,
     ['the table registers `i64 (ptr, i64)`, the TSV row says `i64 (ptr)`']),

    # OFF BY ONE -- the specific thing a hand-carried `file:line` comment could
    # never be held to, and the reason a row cites a line at all.
    ('evidence_line_off_by_one',
     _GOOD_TSV.replace('rt.ll\t5\t', 'rt.ll\t6\t'), 3, 1,
     ['rt.ll:6 holds no `define` at all', 'defined at line(s) 5']),

    # A line that DOES hold a define, of a different function.
    ('evidence_line_points_at_another_define',
     _GOOD_TSV.replace('println\tvoid\trt.ll\t5', 'println\tvoid\trt.ll\t1'),
     3, 1, ['defines @__vela_i64_to_string, not @println']),

    # A `select()`-shaped pair that does NOT agree -- exactly the claim the table
    # made in prose ("all four platform variants carry the identical signature
    # (checked)") and could not back.
    ('evidence_duplicate_rows_disagree',
     _GOOD_TSV + 'println\tvoid\trt2.ll\t1\tvoid (i64)\n', 4, 1,
     ['its 2 rows disagree', 'select()']),

    # A kind the checker has no policy for is reported, not skipped -- the same
    # backstop parse_registrations has, for the same P-LIVE-075 reason.
    ('evidence_unknown_kind',
     _GOOD_TSV.replace('println\tvoid\t', 'println\ti32\t'), 3, 1,
     ['is not one of', '_KIND_RETURN_SPELLINGS']),

    # FAIL-CLOSED. The pin is passed 0 so it CANNOT be what fires: an empty TSV
    # satisfies every per-row check vacuously, so emptiness is its own failure.
    ('evidence_empty_is_fail_closed', '', 0, 1, ['holds no rows']),
    ('evidence_blank_lines_only_is_fail_closed', '\n\n\n', 0, 1,
     ['holds no rows']),

    # The row-count pin: set equality pins the name SET, and only this sees a
    # lost duplicate row -- 5 of the real TSV's 56. Asserted NOT to restate an
    # expected literal pair: the message that fires because the count is not N
    # must not itself claim what N is.
    ('evidence_row_count_pin_trips', _GOOD_TSV, 4, 1,
     ['holds 3 rows for 3 name(s), expected 4 rows']),

    # No skipped lines: a malformed row is a hard failure, never ignored. This
    # is also what makes a `#` comment line a hard failure, which is why the
    # AUTO-GENERATED notice is in the filename instead -- see the
    # `evidence_hash_comment_is_a_hard_failure` case below.
    ('evidence_malformed_row',
     _GOOD_TSV + 'oops\tvoid\trt.ll\t5\n', 4, 1,
     ['is not `name<TAB>kind']),

    ('evidence_non_numeric_line',
     _GOOD_TSV.replace('rt.ll\t5\t', 'rt.ll\tfive\t'), 3, 1,
     ['is not a number']),

    # REVIEW ASKED FOR THIS ONE EXPLICITLY, as the price of a `#` notice line if
    # one were added. It is not added -- the notice is in the filename
    # (`rt_typed_names.generated.tsv`) -- and this fixture is what keeps the
    # parser's "no lines I did not understand" property honest either way: a `#`
    # line anywhere, including the first, is a hard failure and not a skip.
    ('evidence_hash_comment_is_a_hard_failure',
     '# AUTO-GENERATED -- DO NOT EDIT\n' + _GOOD_TSV, 3, 1,
     ['is not `name<TAB>kind', 'AUTO-GENERATED']),

    ('evidence_hash_comment_mid_body_is_a_hard_failure',
     _GOOD_TSV.replace('byte_at\t', '# byte_at was here\nbyte_at\t'), 3, 1,
     ['is not `name<TAB>kind']),

    # TWO `define`s SHARING A LINE (rt3.ll). Both must be findable at that line;
    # keying the cache `{line: entry}` kept only the second, so a row citing the
    # FIRST was reported as "defines @__vela_i64_to_string, not @println" -- a
    # false finding on correct evidence.
    ('evidence_midline_first_define_on_the_line_resolves',
     _GOOD_TSV.replace('println\tvoid\trt.ll\t5\t',
                       'println\tvoid\trt3.ll\t1\t'), 3, 0,
     ['PASS: criterion (b)']),

    # The SECOND one on the same line, so both list elements are exercised and a
    # "keep the first instead" fix would fail here.
    ('evidence_midline_second_define_on_the_line_resolves',
     _GOOD_TSV.replace('__vela_i64_to_string\tptr\trt.ll\t1\t',
                       '__vela_i64_to_string\tptr\trt3.ll\t1\t'), 3, 0,
     ['PASS: criterion (b)']),

    # And the not-found message over a shared line names EVERY define on it,
    # rather than whichever one the cache happened to keep.
    ('evidence_midline_wrong_name_lists_both',
     _GOOD_TSV.replace('byte_at\ti64\trt.ll\t9\t',
                       'byte_at\ti64\trt3.ll\t1\t'), 3, 1,
     ['defines @println, @__vela_i64_to_string, not @byte_at']),

    # THE SAME NAME TWICE ON ONE LINE (rt4.ll) -- `check_evidence`'s
    # `len(mine) > 1` branch, which was reachable and correct when invoked
    # directly but had no fixture until TD-OPT-05u. The row itself is perfectly
    # well-formed and agrees with the table, so nothing else here fires: the
    # finding is that the EVIDENCE is ambiguous, not that the table is wrong.
    # Both signatures must appear in the message, because "which of these did
    # you mean" is the only thing the reader can act on.
    ('evidence_same_name_twice_on_one_line',
     _GOOD_TSV.replace('println\tvoid\trt.ll\t5\t',
                       'println\tvoid\trt4.ll\t1\t'), 3, 1,
     ['defines @println more than once', '`void (ptr)`', '`void (i64)`',
      'invalid redefinition']),
]

# Mutations of the TABLE rather than of the TSV. Each is a registration that
# contradicts the `define` its (unchanged, correct) row cites, and each passed
# GREEN before review. (name, table text, --expect-evidence-rows, rc, substrings)
REGISTRATION_CASES = [
    # BOTH REVIEWERS' MUTATION, at fixture scale: the parameter types are wrong
    # and the return type is right.
    ('evidence_registered_params_disagree',
     TABLE.replace('register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64,',
                   'register_rt_i64_2(ctx, "byte_at", ctx.ty_i64, ctx.ty_i64,'),
     3, 1, ['the table registers `i64 (i64, i64)`',
            'the TSV row says `i64 (ptr, i64)`']),

    ('evidence_registered_void_params_disagree',
     TABLE.replace('register_rt_void1(ctx, "println", ctx.ty_ptr,',
                   'register_rt_void1(ctx, "println", ctx.ty_i64,'),
     3, 1, ['the table registers `void (i64)`',
            'the TSV row says `void (ptr)`']),

    # The return half, which phase 1 did check -- kept so the two halves are
    # visibly both live and a future "simplification" cannot drop one silently.
    ('evidence_registered_ret_disagree',
     TABLE.replace('register_rt_void1(ctx, "println", ctx.ty_ptr,',
                   'register_rt_ptr1(ctx, "println", ctx.ty_ptr,'),
     3, 1, ['TSV says kind void, the table registers it as ptr']),

    # THE ARITY CROSS-CHECK, which neither of the above reaches. A helper whose
    # suffix says 2 called with one type argument is a defect in the table
    # whatever the `.ll` says: without this it would assemble the one-parameter
    # signature and merely fail to match, and if some `define` had that shape it
    # would be called correct.
    ('evidence_arity_disagrees_with_args',
     TABLE.replace('register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64,',
                   'register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr,'),
     3, 1, ['arity 2', 'passes 1 ctx.ty_* argument']),

    ('evidence_arity_too_low',
     TABLE.replace('register_rt_ptr1(ctx, "__vela_i64_to_string", ctx.ty_i64,',
                   'register_rt_ptr1(ctx, "__vela_i64_to_string", ctx.ty_i64, '
                   'ctx.ty_i64,'),
     3, 1, ['arity 1', 'passes 2 ctx.ty_* argument']),

    # FAIL CLOSED ON THE MAPPING, one level down from resolve_kind. An
    # unrecognised ctx.ty_* spelling must NAME the token, never be skipped: a
    # signature assembled from a subset of its arguments is internally
    # consistent and would compare equal to a short row.
    ('evidence_unknown_ctx_ty_is_named',
     TABLE.replace('register_rt_void1(ctx, "println", ctx.ty_ptr,',
                   'register_rt_void1(ctx, "println", ctx.ty_f64,'),
     3, 1, ["passes 'ctx.ty_f64'", '_TY_TO_LLVM']),

    # A non-type argument is equally a hard failure, not a dropped parameter.
    ('evidence_non_ctx_ty_argument_is_named',
     TABLE.replace('register_rt_void1(ctx, "println", ctx.ty_ptr,',
                   'register_rt_void1(ctx, "println", some_ty,'),
     3, 1, ["passes 'some_ty'", '_TY_TO_LLVM']),

    # The terminator is REQUIRED. Dropping it would otherwise make the last
    # `ctx.ty_*`-shaped argument ambiguous, and a future helper losing it must be
    # a decision somebody makes rather than an off-by-one signature.
    ('evidence_missing_local_defs_terminator',
     TABLE.replace('register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)',
                   'register_rt_void1(ctx, "println", ctx.ty_ptr)'),
     3, 1, ['does not end in `local_defs`']),
]


def run_evidence_case(checker_path, tsv_text, expect_rows, omit_evidence=False,
                      table_text=None):
    """Run the checker with --evidence over the shared clean corpus.

    Runs with cwd=tmp because the TSV's `define_file` is resolved relative to
    the CWD -- which is what the real gate does too: its rows are repo-relative
    and it runs from the runfiles root.

    `omit_evidence` passes `--expect-evidence-rows` ALONE, to check the two are
    co-required. A row count nobody chose is not a pin, and argparse rejecting
    the pair is what stops the BUILD rule half-enabling criterion (b).

    `table_text` overrides the TABLE, for the registration-side mutations: those
    keep the TSV correct and break the thing it is checked against.
    """
    tmp = tempfile.mkdtemp(prefix='rt_typed_names_evidence_')
    try:
        table_path = os.path.join(tmp, 'typed_abi_rt.vl')
        with open(table_path, 'w', encoding='utf-8') as fh:
            fh.write(TABLE if table_text is None else table_text)
        paths = []
        for name, text in sorted(list(EVIDENCE_VL.items())
                                 + list(EVIDENCE_LL.items())):
            p = os.path.join(tmp, name)
            with open(p, 'w', encoding='utf-8', newline='') as fh:
                fh.write(text)
            if name.endswith('.vl'):
                paths.append(p)
        listing = os.path.join(tmp, 'files.txt')
        with open(listing, 'w', encoding='utf-8') as fh:
            fh.write('\n'.join(paths) + '\n')
        tsv = os.path.join(tmp, 'rt_typed_names.generated.tsv')
        with open(tsv, 'w', encoding='utf-8') as fh:
            fh.write(tsv_text)
        proc = subprocess.run(
            # abspath: under bazel `checker_path` is RUNFILES-RELATIVE and
            # cwd=tmp would make it unresolvable. Only the bazel run shows this.
            [sys.executable, os.path.abspath(checker_path),
             '--table', table_path, '--file-list', listing,
             '--expect-names', '3', '--expect-evidence-rows',
             str(expect_rows)] + ([] if omit_evidence else ['--evidence', tsv]),
            capture_output=True, text=True, cwd=tmp,
        )
        return proc.returncode, (proc.stdout + proc.stderr).replace(
            tmp + os.sep, '')
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def _check(name, rc, out, want_rc, want_substrings, allow_stray=False):
    """Returns a list of problems, empty when the case passed."""
    problems = []
    if rc != want_rc:
        problems.append("rc %d, expected %d" % (rc, want_rc))
    for s in want_substrings:
        if s not in out:
            problems.append("missing %r in output" % s)
    if not allow_stray:
        # A (b) fixture that also trips (a)/(c) has drifted off its own name.
        for stray in ('DEFINITION', 'disagree with its table kind'):
            if stray in out:
                problems.append("also reported %r; the shared corpus is "
                                "supposed to be clean for (a) and (c)" % stray)
    return problems


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    checker = sys.argv[1] if len(sys.argv) > 1 else \
        os.path.join(here, 'check_rt_typed_names.py')
    if not os.path.exists(checker):
        print("FAIL: checker not found: %s" % checker)
        return 1

    failures = 0
    for name, tsv, expect_rows, want_rc, want_substrings in EVIDENCE_CASES:
        rc, out = run_evidence_case(checker, tsv, expect_rows)
        problems = _check(name, rc, out, want_rc, want_substrings)
        if problems:
            failures += 1
            print("FAIL %s: %s" % (name, '; '.join(problems)))
            print('\n'.join('       | ' + ln for ln in out.splitlines()))
        else:
            print("ok   %s" % name)

    # The registration-side mutations. The TSV stays correct in every one, so a
    # green result here would mean the table's claim is unchecked -- which is
    # exactly the state phase 1 shipped in.
    for name, table, expect_rows, want_rc, want_substrings in REGISTRATION_CASES:
        if table == TABLE:
            failures += 1
            print("FAIL %s: the fixture's substitution did not apply; TABLE "
                  "changed shape and this case is now vacuous" % name)
            continue
        rc, out = run_evidence_case(checker, _GOOD_TSV, expect_rows,
                                    table_text=table)
        # `allow_stray`: the arity/mapping/terminator cases raise out of
        # parse_registrations before any scan, and the ret-kind case changes what
        # criterion (c) compares, so the (a)/(c)-silence assertion does not apply.
        problems = _check(name, rc, out, want_rc, want_substrings,
                          allow_stray=True)
        if problems:
            failures += 1
            print("FAIL %s: %s" % (name, '; '.join(problems)))
            print('\n'.join('       | ' + ln for ln in out.splitlines()))
        else:
            print("ok   %s" % name)

    rc, out = run_evidence_case(checker, _GOOD_TSV, 3, omit_evidence=True)
    if rc == 0 or 'must be given' not in out:
        failures += 1
        print("FAIL evidence_co_required: --expect-evidence-rows without "
              "--evidence was accepted (rc %d)\n%s" % (rc, out))
    else:
        print("ok   evidence_co_required")

    # `+ 1` for the co-requirement run, which needs its own arguments rather
    # than the shared (tsv, rows) pair. ONE total for the suite: printing two
    # different denominators for one file is the defect this counter replaced in
    # the sibling runner.
    total = len(EVIDENCE_CASES) + len(REGISTRATION_CASES) + 1
    print()
    if failures:
        print("%d of %d countable case(s) FAILED" % (failures, total))
        return 1
    print("PASS: %d countable cases" % total)
    return 0


if __name__ == '__main__':
    sys.exit(main())

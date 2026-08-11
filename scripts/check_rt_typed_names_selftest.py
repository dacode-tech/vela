#!/usr/bin/env python3
"""Self-test for scripts/check_rt_typed_names.py.

`//bootstrap/stage2:rt_typed_names_test` is a threshold-0 gate over ordinary
Vela source, so it has both failure directions:

  * a FALSE POSITIVE breaks the build on innocent code -- a `//` comment, a
    string literal or a block comment that happens to contain
    `fn println(..) {`;
  * a FALSE NEGATIVE is worse and quieter. The gate's whole job is to notice a
    definition shadowing a Pass 1c registered name; a scanner that misfiles one
    as a declaration reports PASS while the compiler emits `define void @f`
    ending in `ret i64 0`.

The first version of this checker had TWO false negatives, both found in
review, both fixtured below: `brace on the next line` and `generic signature`.
`check_field_getter`'s rule comment records that its own first version shipped
with the same class of defect. This file is the response.

Fixtures are inline rather than a testdata/ tree, following
`check_return_abi_selftest.py`: every case is a handful of lines and keeping
the expected verdict beside the source that produces it is the point. Run
directly, or via `bazel test //bootstrap/tests:check_rt_typed_names_selftest`.

Each case is (name, table text, {filename: source}, expected rc, expected
substrings in the output).
"""

import importlib.util
import os
import shutil
import subprocess
import sys
import tempfile

# A minimal stand-in for bridge/codegen/typed_abi_rt.vl. Two names is enough to
# exercise both kinds; the real table's size is pinned separately by
# --expect-names in the BUILD rule.
TABLE = '''
fn register_rt_ptr1(ctx: &mut CodegenCtx, name: string, p0: u64) void {}
fn register_rt_void1(ctx: &mut CodegenCtx, name: string, p0: u64) void {}

pub fn register_runtime_typed_fns_bridge(ctx: &mut CodegenCtx) void {
    register_rt_ptr1(ctx, "__vela_i64_to_string", ctx.ty_i64)
    register_rt_void1(ctx, "println", ctx.ty_ptr)
    // register_rt_void1(ctx, "commented_out_name", ctx.ty_ptr)
}
'''

# Every case is scanned against TABLE, whose registered set is exactly
# {__vela_i64_to_string: ptr, println: void}.
CASES = [
    # ---------------- clean baseline ----------------
    ('clean', {
        'a.vl': 'fn println(s: string) void\nfn __vela_i64_to_string(v: i64) string\n',
    }, 0, ['PASS', '0 unparsed']),

    # ---------------- the two false negatives review found -------------
    # `{` on the next line. Classified as a DECLARATION by the first version,
    # so a bodied shadow passed the gate. The tree already writes signatures
    # this way (src/tools/mod/namespace.vl).
    ('bodied_brace_next_line', {
        'a.vl': 'fn println(s: string) void\nfn __vela_i64_to_string(v: i64) string\n',
        'b.vl': 'pub fn println(s: string) void\n{\n    write(1, s.ptr, s.len)\n}\n',
    }, 1, ['DEFINITION', 'b.vl:1']),

    # Generic parameter list. Matched by nothing in the first version, so it
    # was invisible rather than misfiled.
    ('bodied_generic', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': 'pub fn println<T>(s: T) void {\n    emit(s)\n}\n',
    }, 1, ['DEFINITION', 'b.vl:1']),

    # `\r` is whitespace to the lexer (skip_whitespace_and_comments,
    # src/lexer/lexer.vl:366) but was not to the head regex, which made this
    # the last INVISIBLE shape rather than merely UNPARSED. Theoretical -- no
    # such line exists -- but the stated invariant is "never invisible".
    ('bodied_cr_between_fn_and_name', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': 'pub fn\rprintln(s: string) void {\n}\n',
    }, 1, ['DEFINITION', 'b.vl:1']),

    # The ordinary form, for completeness.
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
    # is why only `void` entries are compared.
    ('ptr_name_declared_u64_is_ok', {
        'a.vl': 'fn println(s: string) void\nfn __vela_i64_to_string(v: i64) u64\n',
    }, 0, ['PASS']),

    # ---------------- modifiers before `fn` (the THIRD false negative) -----
    # `src/parser/decl.vl` accepts a DEC-011 effect ident before `fn`
    # (`is_effect_ident`, src/parser/parser.vl:107-136), and annotations need
    # not be on their own line. The second version of the checker anchored its
    # head match on `^[ \t]*(?:pub[ \t]+)?fn` and so could not see any of
    # these -- not misfiled, INVISIBLE, with --max-unparsed unable to help.
    ('bodied_async_fn', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': 'async fn println(s: string) void {\n    emit(s)\n}\n',
    }, 1, ['DEFINITION', 'b.vl:1']),

    ('bodied_pub_effect_fn', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': 'pub io fn println(s: string) void {\n    emit(s)\n}\n',
    }, 1, ['DEFINITION', 'b.vl:1']),

    ('bodied_annotated_same_line', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': '@inline pub fn println(s: string) void {\n    emit(s)\n}\n',
    }, 1, ['DEFINITION', 'b.vl:1']),

    ('annotation_on_previous_line_still_works', {
        'a.vl': '@inline\nfn println(s: string) void\n',
    }, 0, ['PASS', '0 unparsed']),

    # An unrecognised prefix must be UNPARSED, not silently benign: this is the
    # branch that stops the next unanticipated modifier becoming hole number
    # four.
    # Assert on 'could not be classified', NOT the bare word 'unparsed': the
    # summary line always contains "N unparsed", so a bare substring assertion
    # passes even when the prefix check is made fail-open and this reclassifies
    # as a DEFINITION. Review caught exactly that.
    ('unknown_prefix_is_unparsed', {
        'a.vl': 'fn println(s: string) void\n',
        'b.vl': 'weird_modifier fn println(s: string) void {\n}\n',
    }, 1, ['could not be classified', '1 unparsed', 'b.vl:1']),

    # ---------------- false-positive class: lexical masking ----------------
    # Review caught these two being VACUOUS against the `^`-anchored head regex
    # the second version used: a shadow buried mid-line never matched, masked
    # or not. The third version matches `fn <name>` anywhere and validates the
    # prefix, so a mid-line `// pub fn println..` now reaches the classifier
    # and is stopped by masking alone -- each was re-verified load-bearing by
    # replacing mask_code with the identity and watching it fail.
    ('masked_line_comment', {
        'a.vl': ('fn println(s: string) void\n'
                 '// pub fn println(s: string) i64 { }\n'),
    }, 0, ['PASS']),

    ('masked_block_comment', {
        'a.vl': ('fn println(s: string) void\n'
                 '/* superseded:\npub fn println(s: string) i64 {\n    return 0\n}\n*/\n'),
    }, 0, ['PASS']),

    ('masked_block_comment_one_liner', {
        'a.vl': ('fn println(s: string) void\n'
                 '/*\nasync fn println(s: string) i64 {\n}\n*/\n'),
    }, 0, ['PASS']),

    # DEC-041 triple-quoted string. `vela_source_mask.py` handles this form
    # specially (it was the masker's own last hole); nothing else here reaches
    # that branch.
    ('masked_triple_quoted_string', {
        'a.vl': ('fn println(s: string) void\n'
                 'const doc = """\npub fn println(s: string) i64 {\n}\n"""\n'),
    }, 0, ['PASS']),

    ('masked_string_literal', {
        'a.vl': ('fn println(s: string) void\n'
                 'const msg = "pub fn println(s: string) i64 {"\n'),
    }, 0, ['PASS']),

    # A commented-out registration must not enter the table; if it did,
    # --expect-names would trip and this case would fail for the wrong reason.
    ('commented_registration_not_in_table', {
        'a.vl': 'fn println(s: string) void\nfn commented_out_name(x: i64) i64\n',
    }, 0, ['PASS', '2 names']),

    # ---------------- shapes that must classify, not become UNPARSED -------
    ('multiline_signature', {
        'a.vl': 'fn println(\n    s: string\n) void\n',
    }, 0, ['PASS', '0 unparsed']),

    ('trailing_comment_after_decl', {
        'a.vl': 'fn println(s: string) void  // stdlib0/io/io.ll:38\n',
    }, 0, ['PASS']),

    ('indented_and_pub', {
        'a.vl': '    pub fn println(s: string) void\n',
    }, 0, ['PASS']),

    # A name that merely STARTS with a table name is a different function.
    ('prefix_is_not_a_match', {
        'a.vl': 'fn println(s: string) void\npub fn println_all(xs: List<string>) void {\n}\n',
    }, 0, ['PASS']),

    # ---------------- fail-closed counters ----------------
    ('unparsed_unclosed_paren', {
        'a.vl': 'fn println(s: string) void\nfn println\n',
    }, 1, ['unparsed', 'could not be classified']),

    # A generic BOUND containing parens. Fail-closed (UNPARSED) rather than
    # misfiled; pinned so the behaviour is deliberate and not accidental.
    ('unparsed_generic_bound_with_parens', {
        'a.vl': ('fn println(s: string) void\n'
                 'pub fn println<F: Fn(i64)->i64>(f: F) void {\n}\n'),
    }, 1, ['could not be classified', '1 unparsed']),

    ('zero_declarations_is_a_failure', {
        'a.vl': 'const x: i64 = 1\n',
    }, 1, ['zero declarations']),
]


def _load_checker(path):
    spec = importlib.util.spec_from_file_location('check_rt_typed_names', path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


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
        return proc.returncode, (proc.stdout + proc.stderr).replace(tmp + os.sep, '')
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    checker = sys.argv[1] if len(sys.argv) > 1 else \
        os.path.join(here, 'check_rt_typed_names.py')
    if not os.path.exists(checker):
        print("FAIL: checker not found: %s" % checker)
        return 1

    # The parser itself, exercised directly: the table is the one input whose
    # misparse would make every other case vacuous.
    mod = _load_checker(checker)
    tmp = tempfile.mkdtemp(prefix='rt_typed_names_table_')
    try:
        tp = os.path.join(tmp, 't.vl')
        with open(tp, 'w', encoding='utf-8') as fh:
            fh.write(TABLE)
        table = mod.parse_table(tp)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    if table != {'__vela_i64_to_string': 'ptr', 'println': 'void'}:
        print("FAIL: parse_table returned %r" % (table,))
        return 1
    print("ok   parse_table (commented-out registration excluded)")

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

    # ONE total, used by both branches. `len(CASES) + 1` for the
    # --expect-names trip run just above; the parse_table check `return 1`s on
    # failure and so can never reach this counter, which is why it is not in
    # the denominator -- and why it is not in the PASS count either. Printing
    # two different totals for one suite is the defect this replaced.
    total = len(CASES) + 1
    print()
    if failures:
        print("%d of %d countable case(s) FAILED" % (failures, total))
        return 1
    print("PASS: %d countable cases (+ the parse_table assertion above)" % total)
    return 0


if __name__ == '__main__':
    sys.exit(main())

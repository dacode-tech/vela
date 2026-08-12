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
import re
import shutil
import subprocess
import sys
import tempfile

# A minimal stand-in for bridge/codegen/typed_abi_rt.vl. Three names, one per
# kind; the real table's size is pinned separately by --expect-names in the
# BUILD rule.
#
# `register_rt_i64_2` (TD-OPT-05e phase 2b) is spelled with the `_` separator
# the real helper uses, so the `\\w*` tail of _REGISTER_CALL_RE is exercised on a
# kind whose infix ends in a digit. If the checker's kind alternation ever loses
# `i64`, this name silently leaves the table -- which is precisely the fail-open
# state phase 2b found, and `test_kind_alternation_covers_table` below asserts
# against it directly rather than relying on a fixture's side effects.
TABLE = '''
fn register_rt_ptr1(ctx: &mut CodegenCtx, name: string, p0: u64) void {}
fn register_rt_void1(ctx: &mut CodegenCtx, name: string, p0: u64) void {}
fn register_rt_i64_2(ctx: &mut CodegenCtx, name: string, p0: u64, p1: u64) void {}

pub fn register_runtime_typed_fns_bridge(ctx: &mut CodegenCtx) void {
    register_rt_ptr1(ctx, "__vela_i64_to_string", ctx.ty_i64)
    register_rt_void1(ctx, "println", ctx.ty_ptr)
    register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64)
    // register_rt_void1(ctx, "commented_out_name", ctx.ty_ptr)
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
    # is why `ptr` is the one kind with no spelling policy.
    ('ptr_name_declared_u64_is_ok', {
        'a.vl': 'fn println(s: string) void\nfn __vela_i64_to_string(v: i64) u64\n',
    }, 0, ['PASS']),

    # ---------------- the i64 kind (TD-OPT-05e phase 2b) ----------------
    # `i64` is the third return kind and the first whose LLVM type has more than
    # one Vela spelling. These cases exist because widening the checker to a new
    # kind has TWO fail-open halves -- the regex and the spelling policy -- and
    # because the u64/i64 case below is the substance of the phase-2b finding.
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
        'a.vl': 'fn println(s: string) void\nfn byte_at(s: string, i: i64) string\n',
    }, 1, ['disagree', 'table says i64']),

    # resolve_vela_to_llvm_type's LAST line sends an unrecognised type name to
    # ty_i64, so the compiler would in fact treat this as i64. It is still a
    # finding, deliberately: the spelling set is explicit and excludes the
    # fallback, so a type nobody anticipated gets reported rather than accepted.
    # Deriving the set from the fallback is the fail-open version of this check.
    ('i64_name_declared_unknown_type_is_still_a_finding', {
        'a.vl': 'fn println(s: string) void\nfn byte_at(s: string, i: i64) Whatever\n',
    }, 1, ['disagree', 'Whatever', 'table says i64']),

    # No return annotation means VOID (build_and_register_typed_fn_type:
    # `var typed_ret = ctx.ty_void`), so an unannotated declaration of an i64
    # name is a real disagreement. classify_fn already reports '' as 'void',
    # which is what makes this work for the void kind; it must not read as
    # "unspecified, therefore fine" for i64.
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
    }, 0, ['PASS', '3 names']),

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
    if table != {'__vela_i64_to_string': 'ptr', 'println': 'void',
                 'byte_at': 'i64'}:
        print("FAIL: parse_table returned %r" % (table,))
        return 1
    print("ok   parse_table (3 kinds; commented-out registration excluded)")

    # STRUCTURAL, and the single most important assertion in this file:
    # _REGISTER_CALL_RE MUST NOT ENUMERATE THE KINDS IT KNOWS.
    #
    # An earlier version of this block compared the pattern's kind alternation
    # against _KIND_RETURN_SPELLINGS's keys -- two INTERNAL lists. Review showed
    # that misses the hole entirely: the gap is between the regex and **the file
    # being scanned**. With an alternation, adding
    # `register_rt_i32_2(ctx, "str_eq", ..)` alongside `byte_at` leaves the
    # parsed count at 51 (one entry invisible, one new), so `--expect-names 51`
    # passes UNCHANGED and `str_eq` is registered over its real bodied
    # definition in silence. `--expect-names` reacts to a count change; a new
    # kind need not change the count.
    #
    # So the property to assert is not "the two lists agree" but "the pattern
    # matches a kind it has never heard of", which is what makes the hard
    # failure in parse_table reachable at all. Asserted by matching a nonsense
    # kind against the live pattern -- if someone re-narrows it to an
    # alternation, this fails immediately.
    probe = 'register_rt_zzz9(ctx, "n", a)'
    if not mod._REGISTER_CALL_RE.search(probe):
        print("FAIL: _REGISTER_CALL_RE does not match an UNKNOWN return kind "
              "(%r). It has been narrowed to an alternation of the kinds this "
              "script already knows, which is fail-open against the table: a "
              "new kind becomes invisible and --expect-names cannot see it "
              "because the count need not move. Pattern: %r"
              % (probe, mod._REGISTER_CALL_RE.pattern))
        return 1
    # ...and that the unknown kind is then REJECTED rather than guessed at.
    if mod.resolve_kind('zzz9') is not None:
        print("FAIL: resolve_kind('zzz9') resolved to %r; an unknown kind must "
              "be None so parse_table can fail closed"
              % (mod.resolve_kind('zzz9'),))
        return 1
    # And that the real suffixes still resolve, arity and separator included.
    for raw, want in (('ptr0', 'ptr'), ('ptr3', 'ptr'), ('void1', 'void'),
                      ('i64_2', 'i64'), ('i642', 'i64')):
        if mod.resolve_kind(raw) != want:
            print("FAIL: resolve_kind(%r) = %r, expected %r"
                  % (raw, mod.resolve_kind(raw), want))
            return 1
    print("ok   _REGISTER_CALL_RE matches ANY kind; unknown kinds resolve to "
          "None")

    # And the policy's own content, for the one kind whose LLVM type has two
    # Vela spellings. Asserted directly so a "tightening" of the set is a
    # deliberate edit to this file, not a silent 45-declaration gate failure.
    if mod._KIND_RETURN_SPELLINGS['i64'] != frozenset({'i64', 'u64'}):
        print("FAIL: _KIND_RETURN_SPELLINGS['i64'] is %r; both spellings "
              "resolve to ty_i64 (resolve_vela_to_llvm_type) and the tree "
              "declares byte_at 45 `u64` / 8 `i64`"
              % (mod._KIND_RETURN_SPELLINGS['i64'],))
        return 1
    if mod._KIND_RETURN_SPELLINGS['ptr'] is not None:
        print("FAIL: `ptr` must have NO spelling policy (P-LIVE-059)")
        return 1
    print("ok   i64 accepts {i64,u64}; ptr is uncompared")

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
        '    register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64)\n',
        '    register_rt_i32_2(ctx, "str_eq", ctx.ty_ptr, ctx.ty_ptr)\n',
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

    # ONE total, used by both branches. `len(CASES) + 2` for the two runs that
    # need their own arguments rather than the shared TABLE/expect pair -- the
    # --expect-names trip and the unknown-kind rejection just above. The
    # parse_table, regex-generality and spelling-policy checks `return 1` on
    # failure and so can never reach this counter, which is why they are not in
    # the denominator -- and why they are not in the PASS count either. Printing
    # two different totals for one suite is the defect this replaced.
    total = len(CASES) + 2
    print()
    if failures:
        print("%d of %d countable case(s) FAILED" % (failures, total))
        return 1
    print("PASS: %d countable cases (+ the 3 direct assertions above)" % total)
    return 0


if __name__ == '__main__':
    sys.exit(main())

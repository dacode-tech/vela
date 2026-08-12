#!/usr/bin/env python3
"""Self-test for scripts/check_struct_lit.py.

`check_struct_lit.py` is a threshold-0 build gate, so a false positive breaks
the build on innocent code and a silent skip turns the ratchet into a no-op.
Both happened: the outer scan ran the literal regex over raw source, so a
struct literal named inside a `//` comment, a string or a `/* */` block comment
was reported as a real truncation; a `')'` / `'}'` char literal desynchronised
the depth walks; and a foreign `P{}`, which registers a zero-field layout and
is the worst case the gate exists for, was dropped by an uncounted
`if not keys: continue`. Every case below is a regression pin for one of those.

Each fixture directory under scripts/testdata/check_struct_lit/ is scanned in
isolation and the exact violation kinds, ambiguity count, unparsed-declaration
count and *exempting* skip count are asserted. The exempting skips matter as
much as the violations: each one silently removes a real literal from the
scan, and since MAJOR 4 they feed the exit status via `--max-unparsed`.

Run directly, or via `bazel test //bootstrap/tests:check_struct_lit_selftest`.
It must stay reachable from `//bootstrap/...`: that is the canonical test
command, and an orphan self-test is worse than none because it looks like
coverage.
"""

import collections
import importlib.util
import io
import contextlib
import os
import sys

# (fixture dir, expected {kind: count}, expected ambiguous,
#  expected unparsed struct declarations, expected EXEMPTING skips)
#
# "Exempting" excludes `return-type positions`, which is a correctly-classified
# non-literal rather than a literal removed from the scan. Every other skip
# class is an exemption and must be 0 unless the case is specifically about it.
CASES = [
    ('clean', {}, 0, 0, 0),
    ('missing_field', {'missing-field': 1}, 0, 0, 0),
    ('field_order', {'field-order': 1}, 0, 0, 0),
    ('unknown_field', {'unknown-field': 1}, 0, 0, 0),
    # The false-positive classes MAJOR 1 was about: a literal mentioned in a
    # `//` comment, in a string, in a nested `/* */` block comment, and a
    # declaration header that is not a literal at all.
    ('comment_mention', {}, 0, 0, 0),
    ('string_mention', {}, 0, 0, 0),
    ('block_comment', {}, 0, 0, 0),
    ('impl_for_header', {}, 0, 0, 0),
    ('unmatched_quote', {}, 0, 0, 0),
    ('char_value', {}, 0, 0, 0),
    # DEC-041 triple-quoted and `r"""` raw multi-line strings. Their bodies were
    # left in the code stream because the masker read the opener as an empty
    # string plus an unterminated quote, so it masked only to end of line. Two
    # fixtures because a phantom declaration makes every literal of that struct
    # ambiguous, which would mask the missing-field findings in the other.
    ('multiline_string', {}, 0, 0, 0),
    ('multiline_string_decl', {}, 0, 0, 0),
    # Masking must not cost detection power: these two pin masking
    # *correctness*, not the absence of a finding.
    ('escaped_backslash', {'missing-field': 1}, 0, 0, 0),
    ('char_value_bad', {'missing-field': 2}, 0, 0, 0),
    # Declaration forms that used to parse as field-less, silently exempting
    # every literal of the struct.
    ('tab_decl', {'missing-field': 1}, 0, 0, 0),
    ('single_line_decl', {'missing-field': 1}, 0, 0, 0),
    # Explicitly-parameterised literals used never to match at all.
    ('generic_lit', {'missing-field': 1}, 0, 0, 0),
    # Same-file literals are exempt (Pass 1g pre-registers them) but a typo is
    # still a hard error.
    ('same_file', {'unknown-field': 1}, 0, 0, 0),
    # A duplicated struct name with differing layouts is unresolvable and must
    # count toward the threshold.
    ('ambiguous', {}, 1, 0, 0),
    # TD-GUARD-02: a same-file literal ABOVE its declaration. Exempt by default
    # (velac2 Pass 1g registers it first); a finding in the two stricter modes.
    ('same_file_above', {}, 0, 0, 0),
    # A struct body that does not parse as fields must be counted twice over:
    # once as an unparsed declaration, and once per literal it exempts.
    ('zero_field_decl', {}, 0, 1, 1),
    # TD-STRUCT-01 residual gap: when *every* literal in a file omits the same
    # field, codegen never sees a literal naming it and emits no diagnostic at
    # all. This checker is the only guard for that shape.
    ('uniform_trunc', {'missing-field': 2}, 0, 0, 0),
    # MAJOR 3: a foreign literal naming NO field registers a zero-field layout.
    # Worst case of all, and it used to be an uncounted silent skip.
    ('empty_literal', {'missing-field': 1}, 0, 0, 0),
]

FIXTURES = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                        'testdata', 'check_struct_lit')

# `--same-file` (TD-GUARD-02). The three modes encode three different claims
# about the SCANNED UNIT's compiler, so what this table has to pin is that they
# are actually DIFFERENT -- a mode that collapses onto `exempt` would leave the
# bridge unit exactly as unguarded as it was while looking guarded, and one that
# collapses onto `check` would turn a threshold-0 gate red on a partial
# same-file literal that is correct in both units. Two fixtures are enough to
# separate all three, and both directions are needed:
#
#   fixture           exempt        decl-above          check
#   same_file_above   {}            missing-field 1     missing-field 1
#   same_file         unknown 1     unknown 1           unknown 1 + missing 1
#
# (fixture, mode, expected {kind: count}, expected same-file stats)
MODE_CASES = [
    ('same_file_above', 'exempt', {}, {'total': 2, 'decl_below': 1}),
    ('same_file_above', 'decl-above', {'missing-field': 1},
     {'total': 2, 'decl_below': 1}),
    ('same_file_above', 'check', {'missing-field': 1},
     {'total': 2, 'decl_below': 1}),
    ('same_file', 'exempt', {'unknown-field': 1},
     {'total': 2, 'decl_below': 0}),
    ('same_file', 'decl-above', {'unknown-field': 1},
     {'total': 2, 'decl_below': 0}),
    ('same_file', 'check', {'missing-field': 1, 'unknown-field': 1},
     {'total': 2, 'decl_below': 0}),
]


def load_checker(path):
    spec = importlib.util.spec_from_file_location('check_struct_lit', path)
    if spec is None or spec.loader is None:
        raise SystemExit('cannot load checker from %s' % path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def run(C, path, same_file='exempt'):
    """Scan one fixture directory.

    Returns (kinds, ambiguous, exempting skips, unparsed decls, all skips,
    same-file stats). `exempting` excludes `RET_TY_SKIP`; `all_skips` includes
    it, so a case can assert that nothing at all was skipped.
    """
    files = C.collect_files([path])
    assert files, 'fixture %s has no .vl files' % path
    masked = {}
    for p in files:
        with open(p, errors='replace') as fh:
            masked[p] = C.mask_code(fh.read()).split('\n')
    decls, unparsed = C.parse_decls(files, masked)
    with contextlib.redirect_stdout(io.StringIO()):
        violations, ambiguous, skipped, _generic, stats = C.scan(
            files, masked, decls, same_file)
    kinds = dict(collections.Counter(v[0] for v in violations))
    exempting = sum(n for k, n in skipped.items() if k != C.RET_TY_SKIP)
    return (kinds, len(ambiguous), exempting, len(unparsed),
            sum(skipped.values()), stats)


def main(argv):
    checker = argv[1] if len(argv) > 1 else os.path.join(
        os.path.dirname(os.path.abspath(__file__)), 'check_struct_lit.py')
    fixtures = argv[2] if len(argv) > 2 else FIXTURES
    C = load_checker(checker)

    failures = []
    for name, want_kinds, want_amb, want_unparsed, want_skip in CASES:
        path = os.path.join(fixtures, name)
        kinds, amb, exempting, unparsed, all_skips, _st = run(C, path)
        got = (kinds, amb, unparsed, exempting)
        want = (want_kinds, want_amb, want_unparsed, want_skip)
        status = 'ok  ' if got == want else 'FAIL'
        print('%s %-20s violations=%-24s ambiguous=%d unparsed=%d skipped=%d'
              % (status, name, kinds, amb, unparsed, exempting))
        if got != want:
            failures.append('%s: expected %s, got %s' % (name, want, got))
        # `impl Trait for S {` must be excluded outright, not merely classified:
        # it is not a literal, not a return type, and not unparseable.
        if name == 'impl_for_header' and all_skips != 0:
            failures.append('impl_for_header: expected every skip counter to '
                            'be 0, got %d in total' % all_skips)

    # `--same-file` modes (TD-GUARD-02). See MODE_CASES for why both fixtures
    # are needed: this must fail if any mode collapses onto another.
    for name, mode, want_kinds, want_stats in MODE_CASES:
        path = os.path.join(fixtures, name)
        kinds, _amb, _sk, _un, _all, stats = run(C, path, mode)
        got = (kinds, stats)
        want = (want_kinds, want_stats)
        status = 'ok  ' if got == want else 'FAIL'
        print('%s %-20s --same-file=%-11s violations=%-26s same-file=%s'
              % (status, name, mode, kinds, stats))
        if got != want:
            failures.append('%s --same-file=%s: expected %s, got %s'
                            % (name, mode, want, got))

    # An unknown mode must be a hard error, not a silent fall-through to the
    # permissive branch -- the P-LIVE-075 shape: a gate that reports PASS over
    # something it never checked.
    try:
        run(C, os.path.join(fixtures, 'same_file_above'), 'no-such-mode')
        failures.append('scan() accepted --same-file=no-such-mode instead of '
                        'raising; an unrecognised mode must fail closed')
    except ValueError:
        print('ok   same-file mode      unknown mode raises')
    if list(getattr(C, 'SAME_FILE_MODES')) != ['exempt', 'decl-above', 'check']:
        failures.append('SAME_FILE_MODES changed: %s. The bridge gate passes '
                        '"decl-above" by name from struct_lit_test.bzl.'
                        % (getattr(C, 'SAME_FILE_MODES'),))

    # LIT_SPAN cutoff: a literal taller than the window must be counted and
    # printed, not silently dropped. Below the window it is a real violation.
    long_dir = os.path.join(fixtures, 'long_literal')
    kinds, _amb, _sk, _un, _all, _st = run(C, long_dir)
    span = getattr(C, 'LIT_SPAN')
    if kinds != {'missing-field': 1}:
        failures.append('long_literal (LIT_SPAN=%d): expected the truncation '
                        'to be caught, got %s' % (span, kinds))
    else:
        print('ok   long_literal        detected at LIT_SPAN=%d' % span)
    setattr(C, 'LIT_SPAN', 3)
    try:
        kinds, _amb, skipped, _un, _all, _st = run(C, long_dir)
    finally:
        setattr(C, 'LIT_SPAN', span)
    if kinds or skipped < 1:
        failures.append('long_literal with LIT_SPAN=3: expected 0 violations '
                        'and a counted skip, got violations=%s skipped=%d'
                        % (kinds, skipped))
    else:
        print('ok   long_literal        skip counted when taller than LIT_SPAN')

    # End-to-end exit status, and `--file-list` isolation: the hard-coded
    # default must be a fallback, not an addend, or a one-file scan silently
    # pulls in the whole tree.
    # `missing_field` is expected to fail, so its FAIL line goes to stderr;
    # swallow both streams or the log looks like the self-test itself failed.
    with contextlib.redirect_stdout(io.StringIO()), \
            contextlib.redirect_stderr(io.StringIO()):
        rc_clean = C.main([os.path.join(fixtures, 'clean')])
        rc_bad = C.main([os.path.join(fixtures, 'missing_field')])
    if rc_clean != 0 or rc_bad != 1:
        failures.append('exit status: clean=%d (want 0) missing_field=%d '
                        '(want 1)' % (rc_clean, rc_bad))
    else:
        print('ok   exit status         clean=0 missing_field=1')

    listing = os.path.join(os.environ.get('TEST_TMPDIR', '/tmp'),
                           'struct_lit_selftest_files.txt')
    with open(listing, 'w') as fh:
        fh.write(os.path.join(fixtures, 'clean') + '\n')
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        rc = C.main(['--file-list', listing])
    scanned = [l for l in buf.getvalue().split('\n') if 'files scanned' in l]
    if rc != 0 or not scanned or 'files scanned: 2' not in scanned[0]:
        failures.append('--file-list isolation: rc=%d %s (want rc=0 and '
                        'exactly the 2 files in the listing)' % (rc, scanned))
    else:
        print('ok   --file-list         scans only the listed paths')

    if failures:
        print('\nFAIL: %d self-test failure(s)' % len(failures),
              file=sys.stderr)
        for f in failures:
            print('  ' + f, file=sys.stderr)
        return 1
    # CASES + MODE_CASES + the 2 LIT_SPAN cases + exit status + --file-list +
    # the unknown-mode case. Spelled as a sum so adding a table updates it.
    print('\nPASS: %d cases' % (len(CASES) + len(MODE_CASES) + 5))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))

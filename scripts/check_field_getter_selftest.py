#!/usr/bin/env python3
"""Self-test for scripts/check_field_getter.py.

`check_field_getter.py` is a threshold-0 build gate that regex-parses raw `.vl`
to learn declared return types, so a false positive breaks the build on
innocent code and a silent drop turns the ratchet into a no-op. It shipped with
zero fixtures and two MAJOR defects of exactly those two shapes, both of which
these cases would have caught:

  * `braceless_decl` -- the signature-join loop had no terminator for a
    brace-less `fn f(..) T` declaration, so it ran on to the *next* function's
    `{` and attributed that function's return type. 686 fabricated return types
    over src + bridge, 18 of which parsed as a real struct name.
  * `block_comment_fn` -- `SRC_FN_RE` was matched against raw source, so an
    indented `pub fn` inside a `/* */` block comment supplied a return type the
    compiler never sees.

The remaining cases pin the detection power that the fixes must not cost:
`multiline_sig` (a wrapped signature must still resolve), `overloaded_name` (an
H-S2-001 bare-name collision must stay silent rather than guess), `method_key`
(the mangled `Type.method` key, which is the only way 868 of compiler_ll's
getter sites are reachable at all), and `true_finding` (one real mode-1
finding, so a masking bug that blinds the scanner shows up here).

Each fixture directory under scripts/testdata/check_field_getter/ holds
`mod.ll` plus its `.vl` sources and is scanned in isolation. Run directly, or
via `bazel test //bootstrap/tests:check_field_getter_selftest`.
"""

import collections
import contextlib
import glob as globmod
import importlib.util
import io
import os
import sys

# (fixture dir, expected findings, expected {coverage class: count})
CASES = [
    # MAJOR 2: a brace-less declaration must not inherit the next fn's type.
    ('braceless_decl', 0, {'total': 1, 'callee does not return a struct': 1}),
    # MAJOR 1b: a `pub fn` inside a nested block comment is invisible.
    ('block_comment_fn', 0,
     {'total': 1, 'callee return type not found in source': 1}),
    # The same defect via a DEC-041 multi-line string body. Here the phantom
    # signature does not break the build -- it makes the bare name look
    # overloaded and silently drops a real site -- so this asserts `compared`,
    # not merely the absence of a finding.
    ('multiline_string_fn', 0, {'total': 1, 'compared': 1}),
    # Masking must not cost detection power.
    ('multiline_sig', 1, {'total': 1, 'compared': 1}),
    # An overloaded bare name must stay silent, not guess.
    ('overloaded_name', 0,
     {'total': 1, 'overloaded name (>1 declared return type)': 1}),
    # A real mode-1 finding.
    ('true_finding', 1, {'total': 1, 'compared': 1}),
    # The mangled `Type.method` key.
    ('method_key', 1, {'total': 1, 'compared': 1}),
]

FIXTURES = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                        'testdata', 'check_field_getter')


def load_scanner(path):
    spec = importlib.util.spec_from_file_location('check_field_getter', path)
    if spec is None or spec.loader is None:
        raise SystemExit('cannot load the scanner from %s' % path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def run(S, path):
    """Scan one fixture directory; return (findings, coverage counter)."""
    lls = sorted(globmod.glob(os.path.join(path, '*.ll')))
    assert lls, 'fixture %s has no .ll files' % path
    rets, structs = S.source_facts([path])
    assert structs, 'fixture %s declares no structs' % path
    cov = collections.Counter()
    findings = []
    for ll in lls:
        findings.extend(S.scan_module(ll, rets, structs, cov))
    return findings, cov


def main(argv):
    scanner = argv[1] if len(argv) > 1 else os.path.join(
        os.path.dirname(os.path.abspath(__file__)), 'check_field_getter.py')
    fixtures = argv[2] if len(argv) > 2 else FIXTURES
    S = load_scanner(scanner)

    failures = []
    for name, want_n, want_cov in CASES:
        path = os.path.join(fixtures, name)
        findings, cov = run(S, path)
        got_cov = {k: v for k, v in cov.items() if not k.startswith('  ')}
        ok = len(findings) == want_n and got_cov == want_cov
        print('%s %-18s findings=%d coverage=%s'
              % ('ok  ' if ok else 'FAIL', name, len(findings),
                 dict(sorted(got_cov.items()))))
        if not ok:
            failures.append('%s: expected findings=%d coverage=%s, got %d %s'
                            % (name, want_n, want_cov, len(findings),
                               dict(sorted(got_cov.items()))))
        for f in findings:
            print('        %s' % (f,))

    # End-to-end exit status through main(), including --ll-list (the interface
    # the Bazel rule uses, so it must not rot) and the coverage line.
    clean = os.path.join(fixtures, 'braceless_decl')
    bad = os.path.join(fixtures, 'true_finding')
    listing = os.path.join(os.environ.get('TEST_TMPDIR', '/tmp'),
                           'field_getter_selftest_lls.txt')
    with open(listing, 'w') as fh:
        fh.write(os.path.join(bad, 'mod.ll') + '\n')
    buf, err = io.StringIO(), io.StringIO()
    with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(err):
        rc_clean = S.main(['--glob', os.path.join(clean, '*.ll'),
                           '--src', clean])
        rc_bad = S.main(['--ll-list', listing, '--src', bad])
    if rc_clean != 0 or rc_bad != 1:
        failures.append('exit status: braceless_decl=%d (want 0) '
                        'true_finding=%d (want 1)' % (rc_clean, rc_bad))
    else:
        print('ok   exit status       braceless_decl=0 true_finding=1 '
              '(--ll-list)')
    if 'getter sites:' not in buf.getvalue():
        failures.append('the coverage line is missing: this gate compares ~2% '
                        'of the tree, and hiding that behind "modules scanned" '
                        'is how it gets mistaken for a general invariant')
    else:
        print('ok   coverage line     reported')

    # `--glob`/`--ll-list` are both optional but at least one is required, and
    # the scanner must refuse rather than silently scan nothing.
    try:
        with contextlib.redirect_stderr(io.StringIO()):
            S.main(['--src', clean])
        failures.append('no --glob/--ll-list: expected SystemExit')
    except SystemExit:
        print('ok   arg validation    no --glob/--ll-list is an error')

    if failures:
        print('\nFAIL: %d self-test failure(s)' % len(failures),
              file=sys.stderr)
        for f in failures:
            print('  ' + f, file=sys.stderr)
        return 1
    print('\nPASS: %d cases' % (len(CASES) + 3))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))

#!/usr/bin/env python3
"""Self-test for scripts/check_stmt_continuation.py.

That gate is threshold-0 over every `.vl` file in the tree, so it has both
failure modes at once: a false positive breaks the build on innocent code, and
a false negative silently re-opens TD-MISCOMPILE-01, whose whole character is
that neither compiler diagnoses it. The fixtures under
scripts/testdata/check_stmt_continuation/ cover both directions -- six shapes
that MUST be caught and eight that must NOT. One of the eight,
`closure_in_cond`, is a KNOWN MISS rather than a correct answer: the shape IS a
live defect and the classifier lets it through. It is here so that the blind
spot is recorded and so that closing it shows up as a self-test failure to be
updated rather than as a silent behaviour change.

EVERY FIXTURE IS SHOWN LOAD-BEARING, WHICH IS THE PART THAT IS USUALLY MISSING.
A fixture that passes under a broken checker pins nothing. So each one is also
run against a named MUTATION of the checker and required to FLIP:

    fixture              mutation                       flips to
    deref_after_brace    triggers = ()                  not caught
    paren_after_brace    triggers = ('*',)              not caught
    same_line            the same-line regex disabled   not caught
    gap_between          masking disabled               not caught
    elseif_no_else       the classifier blind to `if`   not caught
    one_line_guard       the classifier blind to `if`   not caught
    if_else              classifier forced to "hazard"  CAUGHT
    loop_end             classifier forced to "hazard"  CAUGHT
    match_end            classifier forced to "hazard"  CAUGHT
    bound_local          `const` added as a trigger     CAUGHT
    block_comment_end    masking disabled               CAUGHT
    string_mention       masking disabled               CAUGHT
    closure_in_cond      classifier forced to "hazard"  CAUGHT  (known miss)
    string_times         raw-prefix guard disabled      CAUGHT

The two directions say different things. A positive fixture that flips proves
the rule it names is the one doing the work. A negative fixture that flips
proves the fixture really CONTAINS the adjacency -- `bound_local` is saved only
by the bound local standing between the `}` and the `*`, so adding `const` to
the trigger set must make it fire, and `if_else` / `loop_end` / `match_end` are
saved only by the brace classifier. For `closure_in_cond` the same flip says
something sharper: the ONLY reason that live defect is not reported is the
classifier's cut, which is what makes it a miss and not a design choice.

The fail-closed behaviour is exercised end to end as well: a stale allowlist
entry, an allowlist entry with no reason, a collapsed file list, a classifier
that discriminates nothing, and an unreadable path.

Run directly, or via `bazel test //bootstrap/tests:check_stmt_continuation_selftest`.
It must stay reachable from `//bootstrap/...`: that is the canonical test
command, and an orphan self-test is worse than none because it looks like
coverage.
"""

import contextlib
import importlib.util
import io
import os
import re
import sys

FIXTURES = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                        'testdata', 'check_stmt_continuation')

# (fixture, expected {kind: count})
CASES = [
    ('deref_after_brace', {'stmt-continuation': 1}),
    ('elseif_no_else', {'stmt-continuation': 1}),
    ('gap_between', {'stmt-continuation': 1}),
    ('one_line_guard', {'stmt-continuation': 1}),
    ('paren_after_brace', {'stmt-continuation': 1}),
    ('same_line', {'stmt-continuation-same-line': 1}),
    ('if_else', {}),
    ('bound_local', {}),
    ('loop_end', {}),
    ('match_end', {}),
    ('block_comment_end', {}),
    ('string_mention', {}),
    ('closure_in_cond', {}),
    ('string_times', {}),
]

# Fixtures in CASES whose expected result is WRONG, and known to be. Listed
# separately so the run says so out loud instead of printing them as passes.
KNOWN_MISSES = {
    'closure_in_cond': 'fail-open: a brace group in the `if` condition hides '
                       'the `if` from the head cut',
}

_NEVER = re.compile(r'(?!x)x')

_STAT_KEYS = ['code lines', 'brace-terminated lines',
              'statements after a `}` line', 'trigger-initial lines',
              'closes an `if` chain w/o trailing `else`',
              'closes something safe', 'unbalanced from the `}`']


def _mut_no_triggers(C):
    C.CONTINUATION_STARTS = ()


def _mut_star_only(C):
    C.CONTINUATION_STARTS = ('*',)


def _mut_trigger_const(C):
    C.CONTINUATION_STARTS = C.CONTINUATION_STARTS + ('c',)


def _mut_no_same_line(C):
    C.SAME_LINE_RE = _NEVER


def _mut_no_mask(C):
    C.mask_code = lambda s, **_kw: s


def _mut_blind_to_if(C):
    C._IF_RE = _NEVER


def _mut_always_hazard(C):
    C.closes_elseless_if = lambda *_a: True


def _mut_no_raw_guard(C):
    C.raw_trigger_ok = lambda *_a: True


# (fixture, mutation name, mutation, expected finding count after mutating)
LOAD_BEARING = [
    ('deref_after_brace', 'triggers = ()', _mut_no_triggers, 0),
    ('paren_after_brace', "triggers = ('*',)", _mut_star_only, 0),
    ('same_line', 'same-line regex disabled', _mut_no_same_line, 0),
    ('gap_between', 'masking disabled', _mut_no_mask, 0),
    ('elseif_no_else', 'classifier blind to `if`', _mut_blind_to_if, 0),
    ('one_line_guard', 'classifier blind to `if`', _mut_blind_to_if, 0),
    ('if_else', 'classifier forced to hazard', _mut_always_hazard, 1),
    ('loop_end', 'classifier forced to hazard', _mut_always_hazard, 1),
    ('match_end', 'classifier forced to hazard', _mut_always_hazard, 1),
    ('bound_local', '`const` added as a trigger', _mut_trigger_const, 1),
    ('block_comment_end', 'masking disabled', _mut_no_mask, 1),
    ('string_mention', 'masking disabled', _mut_no_mask, 1),
    ('closure_in_cond', 'classifier forced to hazard', _mut_always_hazard, 1),
    ('string_times', 'raw-prefix guard disabled', _mut_no_raw_guard, 1),
]


def load_checker(path):
    spec = importlib.util.spec_from_file_location('check_stmt_continuation',
                                                  path)
    if spec is None or spec.loader is None:
        raise SystemExit('cannot load checker from %s' % path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def scan(C, path):
    """Scan one fixture directory in process. Returns ({kind: n}, stats)."""
    files = C.collect_vl([path])
    assert files, 'fixture %s has no .vl files' % path
    stats = dict.fromkeys(_STAT_KEYS, 0)
    kinds = {}
    for f in files:
        for rec in C.scan_file(f, stats):
            kinds[rec[0]] = kinds.get(rec[0], 0) + 1
    return kinds, stats


@contextlib.contextmanager
def mutated(checker_path, mutate):
    """A freshly loaded checker with one property broken, then discarded."""
    C = load_checker(checker_path)
    mutate(C)
    yield C


def run_main(C, argv):
    """C.main(argv) with both streams captured. Returns (rc, stdout+stderr)."""
    out, err = io.StringIO(), io.StringIO()
    with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
        rc = C.main(argv)
    return rc, out.getvalue() + err.getvalue()


def main(argv):
    checker = argv[1] if len(argv) > 1 else os.path.join(
        os.path.dirname(os.path.abspath(__file__)),
        'check_stmt_continuation.py')
    fixtures = argv[2] if len(argv) > 2 else FIXTURES
    C = load_checker(checker)
    failures = []

    for name, want in CASES:
        got, stats = scan(C, os.path.join(fixtures, name))
        status = 'ok  ' if got == want else 'FAIL'
        if name in KNOWN_MISSES:
            status = 'MISS' if got == want else 'FAIL'
        print('%s %-20s findings=%-32s classified=%d/%d/%d'
              % (status, name, got, stats['closes an `if` chain w/o trailing `else`'],
                 stats['closes something safe'],
                 stats['unbalanced from the `}`']))
        if got != want:
            failures.append('%s: expected %s, got %s' % (name, want, got))
        # A fixture whose braces do not balance would classify as UNBALANCED
        # and be "caught" for the wrong reason.
        if stats['unbalanced from the `}`']:
            failures.append('%s: %d unbalanced `}` -- the fixture itself is '
                            'malformed' % (name, stats['unbalanced from the `}`']))

    for name, label, mutate, want_n in LOAD_BEARING:
        with mutated(checker, mutate) as M:
            got, _stats = scan(M, os.path.join(fixtures, name))
        n = sum(got.values())
        status = 'ok  ' if n == want_n else 'FAIL'
        print('%s %-20s under [%-28s] findings=%d (want %d)'
              % (status, name, label, n, want_n))
        if n != want_n:
            failures.append('%s under %s: expected %d findings, got %d (%s)'
                            % (name, label, want_n, n, got))

    # End-to-end exit status. `--min-elseless 0` because a single fixture
    # directory is far below the census a whole-tree run asserts.
    rc, _ = run_main(C, ['--min-elseless', '0',
                         os.path.join(fixtures, 'bound_local')])
    rc_bad, _ = run_main(C, ['--min-elseless', '0',
                            os.path.join(fixtures, 'deref_after_brace')])
    if (rc, rc_bad) != (0, 1):
        failures.append('exit status: clean=%d (want 0) shape=%d (want 1)'
                        % (rc, rc_bad))
    else:
        print('ok   exit status         clean=0 shape=1')

    # Allowlist: a reason is mandatory, an exemption clears the finding, and a
    # stale entry fails rather than lingering.
    site = os.path.join(fixtures, 'deref_after_brace', 'src.vl')
    # Derived, not hard-coded: editing that fixture's header comment used to
    # move the shape and break this check for a reason it does not test.
    hit = [r for r in C.scan_file(site, dict.fromkeys(_STAT_KEYS, 0))]
    site_line = hit[0][2] if hit else 0
    rc, _ = run_main(C, ['--min-elseless', '0', '--allow',
                         '%s:%d=fixture' % (site, site_line), site])
    if rc != 0:
        failures.append('allowlist: an exempted site should pass, got rc=%d'
                        % rc)
    else:
        print('ok   allowlist            an exempted site passes')
    rc, txt = run_main(C, ['--min-elseless', '0', '--allow',
                           '%s:999=stale' % site, site])
    if rc != 1 or 'matched nothing' not in txt:
        failures.append('allowlist: a stale entry must fail, got rc=%d' % rc)
    else:
        print('ok   allowlist            a stale entry fails')
    try:
        C.parse_allow(['%s:11' % site])
        failures.append('allowlist: an entry with no reason was accepted')
    except SystemExit:
        print('ok   allowlist            an entry with no reason is rejected')

    # Fail-closed: a collapsed file list and a classifier that discriminates
    # nothing must both be rc 2, not a green "0 findings" (P-LIVE-075).
    rc, txt = run_main(C, ['--min-files', '99', '--min-elseless', '0',
                           os.path.join(fixtures, 'bound_local')])
    if rc != 2 or 'at least 99' not in txt:
        failures.append('--min-files: a short file list must be rc 2, got %d'
                        % rc)
    else:
        print('ok   fail-closed          a short file list is rc 2')
    rc, txt = run_main(C, ['--min-elseless', '1',
                           os.path.join(fixtures, 'loop_end')])
    if rc != 2 or 'cannot have checked anything' not in txt:
        failures.append('--min-elseless: a corpus with no `if` chain with no trailing `else` '
                        'must be rc 2, got %d' % rc)
    else:
        print('ok   fail-closed          an unclassifying corpus is rc 2')
    # And the one break no other counter sees. Over `deref_after_brace` with an
    # EMPTY trigger set every other counter stays healthy and the run reports 0
    # findings -- rc 0 with the counter DISABLED, rc 2 with it on. That pair is
    # the whole argument for the counter, so both halves are asserted.
    #
    # The blind arm passes `--min-triggers 0` EXPLICITLY rather than omitting the
    # flag: the default is 1 (fail-closed, so a hand run cannot silently lose the
    # counter), and omitting it would assert nothing but the default's value.
    with mutated(checker, _mut_no_triggers) as M:
        rc_blind, _ = run_main(M, ['--min-elseless', '0', '--min-triggers', '0',
                                   os.path.join(fixtures, 'deref_after_brace')])
        rc, txt = run_main(M, ['--min-elseless', '0', '--min-triggers', '1',
                               os.path.join(fixtures, 'deref_after_brace')])
    if rc_blind != 0 or rc != 2 or 'empty trigger set' not in txt:
        failures.append('--min-triggers: an empty trigger set must be rc 0 '
                        'with the counter disabled and rc 2 with it on, got %d/%d'
                        % (rc_blind, rc))
    else:
        print('ok   fail-closed          an empty trigger set is rc 2')

    # An unreadable path is a FINDING, not a skip.
    missing = os.path.join(fixtures, 'no_such_case', 'src.vl')
    stats = dict.fromkeys(_STAT_KEYS, 0)
    recs = list(C.scan_file(missing, stats))
    if [r[0] for r in recs] != [C.UNREADABLE]:
        failures.append('an unreadable path must yield one %r finding, got %s'
                        % (C.UNREADABLE, recs))
    else:
        print('ok   fail-closed          an unreadable path is a finding')

    if failures:
        print('\nFAIL: %d self-test failure(s)' % len(failures),
              file=sys.stderr)
        for f in failures:
            print('  ' + f, file=sys.stderr)
        return 1
    # CASES + LOAD_BEARING + exit status + 3 allowlist + 2 fail-closed +
    # unreadable. Spelled as a sum so adding a table updates it.
    for name, why in sorted(KNOWN_MISSES.items()):
        print('KNOWN MISS: %s -- %s' % (name, why))
    print('\nPASS: %d cases (known misses: %d)'
          % (len(CASES) + len(LOAD_BEARING) + 8, len(KNOWN_MISSES)))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))

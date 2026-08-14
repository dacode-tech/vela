#!/usr/bin/env python3
"""Generate the Pass 1c evidence TSV. TD-OPT-05p phase 1.

Criterion (b) of the three that license a name into the bridge's Pass 1c
signature table (`bootstrap/stage2/bridge/codegen/typed_abi_rt.vl`) is "the real
`define`'s signature is what the table states". The list of three, and what each
is checked by, is in `scripts/vela_rt_evidence.py` and is not repeated here.

(b) was HAND-CARRIED: one `file:line` plus one signature per registration
group, transcribed into a comment. This script measures it instead and writes
`bootstrap/stage2/bridge/codegen/rt_typed_names.generated.tsv`, which
`//bootstrap/stage2:rt_typed_names_test --evidence` then re-checks against the
cited files and against the table's own name/kind/parameter set.

    name <TAB> kind <TAB> define_file <TAB> define_line <TAB> signature

No header row. Every non-blank line is a row with exactly five fields, so
there is no "skip the first line" branch -- and no branch that could silently
skip a real one. Sorted by (name, file, line): deterministic, groups a name's
rows together for the `select()` cases below, and does not churn when the
registrations are reordered in the `.vl` (which is IR-neutral).

**`scripts/vela_rt_evidence.py` is canonical for the row format and for exactly
what criterion (b) does and does not cover** -- in particular that the evidence
is the hand-written `.ll` and not the linked artifact. Read it there rather than
here; this file's remit is the CORPUS.

THE CORPUS IS AN EXPLICIT ALLOWLIST OF TWO ROOTS, NOT A GLOB
------------------------------------------------------------
A recursive `.ll` walk from the repo root finds 1086 files on a working tree
(excluding the `bazel-*` symlinks; following those takes it past 20000) against
108 git-tracked ones. The difference is not inert -- it is two classes of decoy
that produce a TSV which is wrong but self-consistent:

  1. `bootstrap/stage1/build/` (36 `.ll`, zero of them git-tracked) holds stale
     pre-typed-ABI copies. Measured, and stated precisely because an overstated
     census is the thing P-LIVE-075 exists to make trustworthy: **14** of the
     table's 51 names have a copy there; **12** of those copies are
     byte-identical to the real signature; **2** differ -- `slice`
     (`build/stdlib0_string_string_shims.ll:50 define i64 @slice(i64, i64,
     i64)` against the real `stdlib0/string/string_shims.ll:66 define ptr
     @slice(ptr, i64, i64)`) and `byte_at` (`i64 (i64, i64)` against
     `i64 (ptr, i64)`) -- and of those **1**, `slice`, differs in its RETURN
     type. So the class is real and one member of it would flip criterion (b)'s
     verdict, which is enough; it is not "14 differing signatures", which is
     what an earlier draft of this comment said.
     `bootstrap/tests/.build*` and `tmp/` are the same class.
     `bootstrap/stage2/build/` (135 `.ll`) is the same class by construction but
     holds **0** copies of a table name today -- it is out of the corpus because
     it is not under a root, not because it was measured dangerous.
  2. The five bare-metal crt0s under `bootstrap/stage2/runtime/platform/`
     define `byte_at`, `println` and `eprintln` at THREE widths (`i16` avr,
     `i32` arm32, `i64` aarch64/x86_64/riscv64). They are never in a host link.
     The invariant is enforced at analysis time by
     `bazel/rules_vela/bootstrap_target_isolation.bzl`, which is canonical --
     P-LIVE-076 is the lesson, and a restatement of it here is exactly how two
     false absolutes in it survived review once.

Both exclusions are DECLARED, and class 2 is scanned anyway so the generator
can say what it dropped (`--report-excluded`, on by default, to stderr). The
reason is P-LIVE-075's: a scanner that silently omits something reports PASS
over what it never looked at. "I found `define i16 @byte_at` in a crt0 and
excluded it because ..." is a different statement from not seeing it.

A THIRD CLASS IS DELIBERATELY *INCLUDED*: NARROWER-LINK WEAK STUBS
------------------------------------------------------------------
`bootstrap/stage2/runtime/inline_test_stubs.ll` is hand-written runtime IR, is
git-tracked, and is under a corpus root -- but its own header says it is for
"inline test binaries ONLY", that its functions "are never called", and that it
is "NOT included in stage2_runtime_objs". So its link scope is narrower than
every other file here, and review was right that this is a distinct class rather
than an instance of "hand-written runtime IR, and nothing else".

It is INCLUDED, not excluded, and the reason is the same one that makes the
exclusions loud: it is real IR that is really linked into real binaries, so a
`define` of a table name appearing there is a genuine hazard for those binaries,
and excluding the file would make that hazard invisible to the disagreement check
below. Concretely -- this is the must-fix that review found in this phase --
appending `define weak i64 @slice(i64,i64,i64)` here has to make this generator
hard-fail, and it does. Its three current `define`s (`@"List.__index"`,
`@"List.len"`, `@"Token.__field_get_kind"`) are not table names, so it
contributes no rows today; `List.len` is one line away from TD-OPT-05t's remit.
It is also the file whose QUOTED names showed `vela_ll_defines` was reading a run
of spaces as a function name, which is why it is named here.

FAIL CLOSED, in five places:
  * a table name with ZERO `define`s in the corpus is a hard error, never an
    omitted row. `strlen`, `free` and `puts` are real names with no `define`
    in the link at all (P-LIVE-064, P-LIVE-074); none is in the table today and
    a future one must not slip in as a missing row;
  * two rows for one name that DISAGREE on the signature is a hard error;
  * the table's kind must equal the measured return type -- that IS criterion
    (b), and this is where it is measured;
  * a corpus root that does not exist, or holds no `.ll`, is a hard error;
  * an unreadable `define` header raises out of `vela_ll_defines`.
"""

import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# The table parser is IMPORTED, not reimplemented. `_REGISTER_CALL_RE` and
# `resolve_kind` have one copy in the tree and it is now
# `scripts/vela_rt_registrations.py`'s, because P-LIVE-075 is precisely about a
# table parser that silently stopped matching: a second copy here could stop
# matching on its own schedule and the two gates would disagree about what the
# table says.
#
# THIS NOTE USED TO ARGUE AGAINST FACTORING IT INTO A THIRD MODULE -- "the ~180
# lines of comment around that regex are cited by path from TECH_DEBT.md and
# BUILD.bazel, and phase 2b established that relocating prose is the wrong pass."
# That was reversed in TD-OPT-05u iteration 2, after both reviewers named the
# seam and check_rt_typed_names.py hit its 700-LOC cap for the second time in
# one task. The citation cost turned out to be one line-numbered reference in the
# whole tree (`check_rt_typed_names.py:366`, in a struck-through TECH_DEBT row,
# and already stale); the rest are by PATH and were updated. The import here
# still resolves through the checker, which re-exports `parse_table` bound to its
# kind policy, so nothing in this file changed. `main()` there is behind an
# `if __name__` guard, so the import has no side effect beyond a duplicate
# `sys.path` entry.
from check_rt_typed_names import parse_table  # noqa: E402
# The row format is `vela_rt_evidence`'s, not this file's: the consumer
# (`check_rt_typed_names.py --evidence`) imports the same module, so a change to
# the column order cannot be made on one side only.
from vela_rt_evidence import format_row  # noqa: E402
from vela_ll_defines import scan_defines  # noqa: E402

_TABLE = 'bootstrap/stage2/bridge/codegen/typed_abi_rt.vl'

# Hand-written runtime IR. Both trees are git-tracked in full (23 + 64 = 87
# `.ll`), and `inline_test_stubs.ll` is one of the 64 on purpose -- see the
# docstring's third-class section.
_CORPUS_ROOTS = ('bootstrap/stage1/stdlib0', 'bootstrap/stage2/runtime')

# (subtree, must_exist, reason). `must_exist` asymmetry is deliberate:
# `platform/` is tracked, so its absence means the corpus moved and the
# exclusion has become a statement about nothing; `stage1/build/` is untracked
# build output, absent under bazel and present on a developer's tree, and
# neither is an error.
_EXCLUDED = (
    ('bootstrap/stage2/runtime/platform', True,
     'bare-metal crt0s: define byte_at/println/eprintln at i16/i32/i64 and are '
     'never in a host link. bazel/rules_vela/bootstrap_target_isolation.bzl '
     'enforces that at analysis time and is canonical (P-LIVE-076).'),
    ('bootstrap/stage1/build', False,
     'untracked stale pre-typed-ABI build output. Measured: 14 table names have '
     'a copy here, 12 of them byte-identical; 2 differ (slice: '
     'i64 (i64, i64, i64) vs ptr (ptr, i64, i64); byte_at: i64 (i64, i64) vs '
     'i64 (ptr, i64)) and 1 of those, slice, differs in its RETURN type.'),
)


def _excluded_reason(rel):
    for subtree, _must_exist, reason in _EXCLUDED:
        if rel == subtree or rel.startswith(subtree + '/'):
            return reason
    return None


def _walk_ll(root, base):
    """Repo-relative `.ll` paths under `base`, `/`-separated, sorted."""
    out = []
    abs_base = os.path.join(root, base)
    for dirpath, dirnames, filenames in os.walk(abs_base):
        dirnames.sort()
        for fn in sorted(filenames):
            if fn.endswith('.ll'):
                p = os.path.join(dirpath, fn)
                out.append(os.path.relpath(p, root).replace(os.sep, '/'))
    return sorted(out)


def collect_corpus(root):
    """(included, excluded) repo-relative `.ll` paths.

    `excluded` is walked separately rather than filtered out of the roots,
    because only one of the two excluded subtrees is under a corpus root at
    all: `bootstrap/stage1/build/` is a sibling of `stdlib0/` and a
    root-filtered walk would never have looked at it. Not looking is exactly
    what must not be indistinguishable from excluding.
    """
    included = []
    for base in _CORPUS_ROOTS:
        if not os.path.isdir(os.path.join(root, base)):
            raise SystemExit(
                "FAIL: corpus root %s does not exist under --root %s.\n"
                "  This is a hard error, not an empty scan: every table name "
                "would then have zero\n"
                "  evidence and the TSV would be empty rather than wrong, "
                "which is the failure mode\n"
                "  P-LIVE-075 warns reports PASS over what it never looked at."
                % (base, root))
        found = _walk_ll(root, base)
        if not found:
            raise SystemExit("FAIL: corpus root %s holds no .ll files" % base)
        included.extend(rel for rel in found if not _excluded_reason(rel))

    excluded = []
    for subtree, must_exist, _reason in _EXCLUDED:
        if not os.path.isdir(os.path.join(root, subtree)):
            if must_exist:
                raise SystemExit(
                    "FAIL: excluded subtree %s is missing. It is git-tracked, "
                    "so its absence means\n  the corpus moved and this "
                    "exclusion now excludes nothing -- re-derive it rather\n"
                    "  than deleting the entry." % subtree)
            continue
        excluded.extend(_walk_ll(root, subtree))
    return sorted(included), sorted(excluded)


def rows_for(root, table, included):
    """{name: [(file, line, signature)]} over the included corpus."""
    hits = {}
    for rel in included:
        for line, name, sig in scan_defines(os.path.join(root, rel)):
            if name in table:
                hits.setdefault(name, []).append((rel, line, sig))
    return hits


def report_excluded(root, table, excluded, stream):
    """Say what was dropped, per P-LIVE-075. Never affects the TSV."""
    dropped = []
    for rel in excluded:
        for line, name, sig in scan_defines(os.path.join(root, rel)):
            if name in table:
                dropped.append((name, rel, line, sig))
    print("excluded from the corpus: %d .ll file(s), holding %d `define`(s) of "
          "a table name" % (len(excluded), len(dropped)), file=stream)
    for subtree, _must, reason in _EXCLUDED:
        print("  %s/ -- %s" % (subtree, reason), file=stream)
    for name, rel, line, sig in sorted(dropped):
        print("  DROPPED  %-24s %s:%d  %s" % (name, rel, line, sig),
              file=stream)


def build_tsv(root, report_stream=None):
    table = parse_table(os.path.join(root, _TABLE))
    if not table:
        raise SystemExit("FAIL: %s registered no names; the table parse broke"
                         % _TABLE)
    included, excluded = collect_corpus(root)
    hits = rows_for(root, table, included)
    if report_stream is not None:
        report_excluded(root, table, excluded, report_stream)

    missing = sorted(set(table) - set(hits))
    if missing:
        raise SystemExit(
            "FAIL: %d table name(s) have NO `define` in the %d-file corpus: "
            "%s\n"
            "  A missing row is not an option: it would leave the name with no "
            "evidence at all\n"
            "  while both gates stayed green. Either the name has no `define` "
            "anywhere -- as `strlen`,\n"
            "  `free` and `puts` do not (P-LIVE-064), which disqualifies it "
            "from the table -- or its\n"
            "  `.ll` lives outside _CORPUS_ROOTS and the corpus is what needs "
            "widening."
            % (len(missing), len(included), ', '.join(missing)))

    lines = []
    for name in sorted(table):
        sigs = sorted({h[2] for h in hits[name]})
        if len(sigs) != 1:
            raise SystemExit(
                "FAIL: '%s' has %d disagreeing `define`s in the corpus:\n%s\n"
                "  The table states ONE signature for this name and emits it "
                "into every module, so a\n"
                "  disagreement means at least one link is being told the "
                "wrong thing. Settle which\n"
                "  definition survives the link -- with its LINKAGE, "
                "P-LIVE-063 / P-LIVE-077 -- before\n"
                "  touching the table."
                % (name, len(sigs),
                   '\n'.join("    %s:%d  %s" % h for h in sorted(hits[name]))))
        sig = sigs[0]
        ret = sig.split(' (', 1)[0]
        if ret != table[name]:
            raise SystemExit(
                "FAIL: CRITERION (b) VIOLATED for '%s': the table registers it "
                "as %s, the real\n  `define` returns %s (%s).\n"
                "    %s\n"
                "  This is the check TD-OPT-05p exists to make. Fix the table "
                "or drop the name; do\n"
                "  not adjust the TSV."
                % (name, table[name], ret, sig,
                   '\n    '.join("%s:%d" % (h[0], h[1])
                                 for h in sorted(hits[name]))))
        for rel, line, _s in sorted(hits[name]):
            lines.append(format_row(name, table[name], rel, line, sig))
    return lines


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--root', default='.',
                    help='repository root (or bazel execution root). Required '
                         'by vela_generated_src_test, which passes ".".')
    ap.add_argument('--no-report-excluded', action='store_true',
                    help='suppress the stderr census of `define`s dropped by '
                         'the corpus exclusions. It is on by default because a '
                         'silent omission is the failure mode; the TSV on '
                         'stdout is unaffected either way.')
    args = ap.parse_args()
    root = os.path.normpath(args.root)
    stream = None if args.no_report_excluded else sys.stderr
    for line in build_tsv(root, stream):
        print(line)
    return 0


if __name__ == '__main__':
    sys.exit(main())

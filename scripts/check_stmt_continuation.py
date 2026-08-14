#!/usr/bin/env python3
r'''Detect the statement shape velac1 and velac2 both silently miscompile.

TD-MISCOMPILE-01 / P-LIVE-079 is canonical for the defect; this is the gate that
keeps it from coming back. In one line: a statement that BEGINS with a token
which can also CONTINUE the preceding expression, directly after a line ending
in `}`, is absorbed into that expression instead of being a statement.

    if bytes_read < 0 {
        eprintln("vela: error: failed to read file")
        __libc_exit(1)
    }
    *(buf + bytes_read) = 0

Both parsers consume the `}` and the `*` as a multiplication with the `if` as
its left operand. `parse_if_expr` calls `skip_newlines()` before testing for
`else` (stage1 src/parser/expr.vl:532, stage2 src/parser/expr.vl:534), so with
no `else` the Newline the lexer emitted after `}` -- `ends_stmt(RBrace)` is true
in both token.vl -- is already gone by the time `parse_mul_div` looks for a
`Star`. **That is why a TRAILING `else` BLOCK is the discriminator** -- see
`closes_elseless_if` for why plain "`else` appears" is not -- and why a blank
line between the two makes no difference.

THE TWO COMPILERS LOSE DIFFERENT HALVES, AND BOTH ARE SILENT (rc 0)
-------------------------------------------------------------------
  * **velac1** drops the whole statement: `Stmt.Assign` with a non-Ident,
    non-Field target falls into the `_ =>` arm of
    bootstrap/stage1/src/codegen/stmt.vl:462, which emits only the RHS -- so the
    `if` that was folded into the target goes with it. Guard, branch, condition
    and message string all vanish from the `.ll`.
  * **velac2** keeps the guard (it is a live operand) and drops the STORE,
    leaving a dead `%mul = mul i64 %ifval, %add` where the write should be.

Do NOT read that pair as "velac1 loses the guard, velac2 loses the store", which
is what the fixed sites' comments used to say. velac1 has NO deref-store path at
all: the `_ =>` arm is reached for `*p = v` however the statement parsed, so the
store is dropped with an `else` present, on its own line, in every spelling.
Measured with an explicit `} else { }` between the two -- so no mis-parse is
possible -- velac1 emits 4 stores in the probe, all local-variable `alloca`
binds, and zero deref stores. The whole-tree artefacts agree: no `%store.p`
appears anywhere in `bazel-bin/bootstrap/stage2/seed_ll/` (velac1 compiles
`bridge/**`) or in `compiler_ll/` (velac2_bootstrap, built from `bridge/**`,
compiles `src/**`); the seven live stores appear only in `selfcompile_ll/`,
which is what `velac2_self` and therefore `//bootstrap/stage2:vela` are built
from. So the fix wins `bridge/**` its read-failure GUARD back -- a real gain,
since a failed `__libc_read` now exits instead of building a `string` with a
negative length -- and wins it no NUL terminator, because it never had one.

So "the guard is present in the IR" does NOT mean the site is well compiled, and
neither does "the store is present". Measured on the tree before the fix: all
seven `src/**` sites reached `compiler_ll` with their guard intact and their
NUL-terminator write replaced by a dead `mul`. That signature is the state at
HEAD and is NOT visible on a fixed tree -- to see it,
`git stash push --include-untracked`, `bazel build //bootstrap/stage2:compiler_ll`,
then grep for `mul i64 %ifval` and `mul i64 0, %add`. The post-fix delta over those same 316
modules is exactly those seven lines deleted plus seven `add i64 %x, 1` becoming
`add i64 %x, 8`, and nothing added.

WHY `(` IS IN THE TRIGGER SET AND `.`, `+`, `==`, `and` ... ARE NOT
------------------------------------------------------------------
The hazard needs a token that can do BOTH jobs: continue the previous
expression, and begin a statement. Most continuation tokens can only do the
first, so a line starting with one of those after a `}` is a continuation the
author *meant* -- flagging it would be a false positive on a threshold-0 gate.
Only two spellings do both in Vela:

  * `*` -- `*p = v`, a dereference assignment, versus multiplication.
  * `(` -- `(expr).m()`, a parenthesised expression statement, versus a call.

`(` is measured, not assumed: `if x != 7 { .. }` + newline + `(take(1, 2))`
gives velac1 rc 0 with the guard gone (`icmp` count 0) and velac2 **rc 139, a
segfault**. Both go away with an `else` or with the value bound to a local.
`-`, `&`, `[`, `.`, `?`, `as`, `and`, `or` and the comparison and shift
spellings were all scanned at the same time as `*`, matched as TOKENS at line
start rather than as first characters: they add **0** hits after an else-less
`if` closer on either tree -- 9 with the base set and 9 with the wide one at
HEAD, 1 and 1 on the tree this change leaves behind. Widening the set costs
nothing today and buys nothing but false positives tomorrow.

Every whole-tree figure in this file is measured over THE 1281 `.vl` THIS CHANGE
LEAVES BEHIND, i.e. the 1295 tracked afterwards minus the 14 fixtures under
`scripts/testdata/check_stmt_continuation/`, whose whole purpose is to contain
the shape or to record a blind spot. Where a figure is a HEAD figure it says so.

THE FIX IS TO BIND THE ADDRESS, NOT TO ADD AN `else`
-----------------------------------------------------
    const nul_at = buf + bytes_read
    *nul_at = 0

An empty `else` also suppresses it and is strictly worse to leave behind: a
future reader deletes it as dead and the guard silently disappears again. The
bound local is inert (it costs one `alloca` velac2's own passes drop) and it
reads as deliberate. Every fixed site carries a two-line comment naming
P-LIVE-079 and this gate, for the same reason: it carries the imperative and
where the check lives, and no fact that can rot.

FAIL-CLOSED, WHICH FOR A SCANNER MEANS THREE DIFFERENT THINGS (P-LIVE-075)
--------------------------------------------------------------------------
  1. **Nothing scanned is not a pass.** Three minimums, each dying to a
     different break: `--min-files` (a collapsed filegroup), `--min-elseless`
     (a brace classifier stuck on one answer) and `--min-triggers` (an empty or
     mis-spelled `CONTINUATION_STARTS` -- nothing else here notices that, since
     files are still read and `}`s still classified). This gate would otherwise
     be trivially green: its normal state is 0 findings.
  2. **A construct this scanner cannot DECIDE is a finding, not a skip.** Two
     of them. A file whose bytes do not decode is one: a file the gate cannot
     read is a file it cannot clear. The other is the blind spot of being
     line-oriented against a token-oriented parser --

         if bytes_read <= 0 { return "" } *(buf + n) = 0

     is the same defect on one line, and the look-back rule cannot see it.
     Measured: velac1 rc 0 with the guard gone, velac2 rc 0 with the store
     gone, and **0 occurrences in the 1281**, so counting it is free today and is the half a reformatter would introduce. `mask_code`
     breaking its own length contract is a hard error rather than a finding,
     because every line number here would be wrong.
  3. **An allowlist entry must carry a reason and must still match.** A stale
     entry -- one whose site has been fixed or moved -- fails the run rather than
     lingering as an unexplained exemption.

Masking is `scripts/vela_source_mask.py`'s `mask_code`, shared with
`check_struct_lit.py` / `check_field_getter.py` / `check_rt_typed_names.py` and
oracle-checked against the real lexer by `//bootstrap/tests:mask_lexer_oracle`.
Do not write a second masker. It is load-bearing ON THE REAL TREE, not only in a
fixture: with `mask_code` replaced by the identity over the same 1281 files this
gate reports **3 findings instead of 1**, and the two extra are both the shape
written out inside a `//` comment -- one in `src/lsp/resolve.vl` (a comment that
says "both { and } (single-line use)") and one in `tests/tools/token_dump.vl`
(the P-LIVE-079 repro, quoted at the site it bit). The identity masker also
moves the CENSUS bucket `unbalanced from the `}`` off zero -- 18 when this was
written, and it tracks however many braces the tree's comments happen to hold,
so do not pin it. That is a BUCKET, not findings: the classifier answers `None`
there and the finding it would produce is suppressed because those `}` have no
trigger after them. `UNBALANCED` is a real finding kind in this checker, so a
sentence like "26 unbalanced-brace findings" describes findings that do not
exist.

THE BRACE CLASSIFIER SUPPRESSES NOTHING ON THIS TREE, AND THAT IS THE HONEST
CASE FOR IT. Measured with the real masker: 1 finding with the classifier and 1
without. Its whole live effect shows up only once masking is ALSO removed, where
it takes 111 findings down to 3 -- 108 suppressed, of which 5 are under
`scripts/testdata/` and 4 of those are `*/` block-comment ends. So its evidence
today is prospective plus the `if_else` / `loop_end` / `match_end` selftest
fixtures, which is a good reason to keep it. It is NOT the case that a
classifier-free gate would break the build on "a `for` loop that fills a buffer
then NUL-terminates it": that shape is a real hazard-free construct and the
right one to name, but it has **0 instances** in the tree, and a hypothetical
dressed as a measurement is this workstream's recorded failure mode.

Exit status is 1 when the finding count exceeds `--max` (the invariant is 0) and
2 when the scan itself could not be trusted.
'''

import argparse
import importlib.util
import os
import re
import sys


def _load_mask():
    """Load the shared masker by path, so this runs from any cwd or runfiles."""
    here = os.path.dirname(os.path.abspath(__file__))
    src = os.path.join(here, 'vela_source_mask.py')
    spec = importlib.util.spec_from_file_location('vela_source_mask', src)
    if spec is None or spec.loader is None:
        raise SystemExit('cannot load the shared masker from %s' % src)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


mask_code = _load_mask().mask_code

# Statement-initial spellings that are also expression continuations. See the
# module docstring for the derivation and for why the rest of the operator set
# is deliberately absent.
CONTINUATION_STARTS = ('*', '(')

# The same shape with both halves on one line, which the look-back rule below
# cannot see. Built from CONTINUATION_STARTS so the two can never drift.
SAME_LINE_RE = re.compile(r'\}[ \t]*(%s)'
                          % '|'.join(re.escape(t) for t in CONTINUATION_STARTS))

# Finding kinds. `stmt-continuation` is the defect; the rest are the fail-closed
# classes, counted toward the same threshold on purpose.
SHAPE = 'stmt-continuation'
SAME_LINE = 'stmt-continuation-same-line'
UNBALANCED = 'unbalanced-brace'
UNREADABLE = 'unreadable'

_IF_RE = re.compile(r'\bif\b')


def match_open_brace(mlines, li, col):
    """Walk back from the `}` at `mlines[li][col]` to its `{`, or None.

    Depth-counted over MASKED lines, so a brace inside a string, a char literal
    or a comment is already a space and cannot desynchronise the walk. None
    means the file's braces do not balance from here, which this gate reports
    rather than assuming.
    """
    depth, i, j = 0, li, col
    while i >= 0:
        line = mlines[i]
        while j >= 0:
            if j < len(line):
                if line[j] == '}':
                    depth += 1
                elif line[j] == '{':
                    depth -= 1
                    if depth == 0:
                        return (i, j)
            j -= 1
        i -= 1
        j = len(mlines[i]) - 1 if i >= 0 else -1
    return None


def closes_elseless_if(mlines, li, col):
    """Does the `}` at (li, col) close an `if` branch with no trailing `else`?

    True is the hazard; False is safe; None means the braces do not balance.

    ONLY THIS SHAPE IS DANGEROUS, AND THAT IS MEASURED RATHER THAN ASSUMED.
    Probes over `if x != 7 { .. }` + newline + `*(p + 1) = 0`, reading velac1's
    guard string and velac2's `%store.p` deref-store:

        closer                              velac1 guard   velac2 store
        `if` chain with no trailing `else`                          GONE           GONE
        `} else if b { .. }`, no final else     GONE           GONE
        `if .. { } else { }`                    present        present
        `match x { _ => { } }`                  present        present
        `while` / `for` / `for .. in ..`        present        present
        a struct literal, a closure body        present        present

    Gating on "the previous line ends in `}`" alone would flag a `for` loop that
    fills a buffer and then NUL-terminates it, which is idiomatic and correct --
    though on this tree that costs nothing, because the shape has 0 instances;
    see the module docstring for what the classifier does and does not buy today.
    **And `else` alone is NOT the discriminator**: `} else if b { .. }` with no
    trailing `else` recurses into `parse_if_expr`, hits the same
    `skip_newlines()` before ITS `else` test, and loses the statement. The
    discriminator is a TRAILING `else` BLOCK.

    The classification is therefore: find the matching `{`, take the text before
    it on that line, cut at the last brace character, and ask whether an `if`
    survives. `} else if b {` cuts to ` else if b ` (hazard); `} else {` cuts to
    ` else ` (safe); `const y = if a { 1 } else {` cuts to ` else ` (safe);
    `for x in xs {` and `match x {` have no `if` (safe).

    KNOWN IMPRECISION, ONE DIRECTION, AND IT IS FAIL-OPEN: an `if` whose
    condition ENDS in a brace group on the same line cuts past the `if` and reads
    safe. Deciding it needs the parser, not a cut. The spelling that actually
    occurs in this codebase is a CLOSURE, not the struct literal an earlier draft
    named: `if xs.any(|x| { x > 0 }) {` cuts to `) ` and is not flagged, verified
    against `scripts/testdata/check_stmt_continuation/closure_in_cond/`, which is
    a KNOWN MISS and is pinned as one by the self-test.

    Measured over the 1281 `.vl`: of 50043 opening braces, **105** have a head
    that mentions `if` and a cut segment that does not; 100 of those are
    one-liners of the form `if a { x } else { y }`, where the cut segment holds
    `else` and "safe" is the right answer. Adding "and the cut segment holds no
    `else` either" leaves **5**, and all 5 are the OPPOSITE case --
    `if end <= start { return CgiU64{` and four like it, where the brace is a
    struct literal inside an `if` BODY and "safe" is again right. So the
    imprecision has 0 instances today under either reading, and the 5 is only
    meaningful with the `else` clause stated. The whole-tree classification is
    reported per run so the balance between the buckets is visible rather than
    assumed.
    """
    open_pos = match_open_brace(mlines, li, col)
    if open_pos is None:
        return None
    oi, oj = open_pos
    head = mlines[oi][:oj]
    cut = max(head.rfind('{'), head.rfind('}'))
    return _IF_RE.search(head[cut + 1:]) is not None


def collect_vl(paths):
    out = []
    for p in paths:
        if os.path.isdir(p):
            for root, _d, names in os.walk(p):
                for n in names:
                    if n.endswith('.vl'):
                        out.append(os.path.join(root, n))
        elif p.endswith('.vl'):
            out.append(p)
    return sorted(set(out))


def raw_trigger_ok(rline, col):
    """Is the trigger at masked column `col` really statement-initial?

    The look-back rule reads the first LIVE character of a masked line, and a
    leading string or char literal masks to spaces -- so `"abc" * 2` after an
    `if` block presents `*` as its first live character and would be reported as
    a deref store. It is a multiplication, the author meant it, and on a
    threshold-0 gate a false positive breaks the build with a wrong diagnosis.

    So the trigger must also be first on the RAW line. The one exception is a
    `/* .. */` comment, which is the only thing that can legally precede a
    statement on its own line; letting it through keeps
    `/* note */ *(buf + n) = 0` a finding. Both directions have 0 instances in
    the tree today -- this is prospective, like the brace classifier, and the
    `string_times` fixture is what makes it load-bearing.
    """
    pre = rline[:col]
    return not pre.strip() or pre.rstrip().endswith('*/')


def scan_text(path, text, stats):
    """Yield findings for one already-decoded file, updating `stats`.

    The whole rule is: over MASKED text, for every line whose first live
    character is a `CONTINUATION_STARTS` spelling and is first on the raw line
    too (`raw_trigger_ok`), look back to the nearest preceding line that is not
    blank after masking -- a comment-only line masks to spaces, so this skips
    comments and blank lines exactly as the lexer's newline handling does, and
    P-LIVE-079's own site 9 has a blank line -- and if that line ends in `}`, ask
    `closes_elseless_if` whether that `}` is the dangerous kind.
    """
    masked = mask_code(text)
    if len(masked) != len(text):
        # The masker's contract is length preservation; a violation would move
        # every line number this reports. Hard error, not a finding.
        raise ValueError('%s: mask_code changed the buffer length (%d -> %d)'
                         % (path, len(text), len(masked)))
    mlines = masked.split('\n')
    rlines = text.split('\n')

    live = [i for i, l in enumerate(mlines) if l.strip()]
    stats['code lines'] += len(live)

    def verdict(li, col):
        """Classify one `}` and count the bucket it lands in."""
        v = closes_elseless_if(mlines, li, col)
        stats[{True: 'closes an `if` chain w/o trailing `else`',
               False: 'closes something safe',
               None: 'unbalanced from the `}`'}[v]] += 1
        return v

    prev = None
    for i in live:
        s = mlines[i].strip()
        col = len(mlines[i]) - len(mlines[i].lstrip())
        # Counted regardless of what precedes the line, so this census dies if
        # the trigger set empties or the raw-prefix guard starts rejecting
        # everything -- neither of which any other counter here notices.
        trigger_here = (s[0] in CONTINUATION_STARTS and
                        raw_trigger_ok(rlines[i], col))
        if trigger_here:
            stats['trigger-initial lines'] += 1
        if mlines[i].rstrip().endswith('}'):
            # Classified whether or not a trigger follows, so the census below
            # is over every LINE-TERMINAL `}` in the tree and not over the nine
            # sites. A classifier that answered `False` unconditionally would
            # still report PASS on the findings and is caught only by this
            # census.
            stats['brace-terminated lines'] += 1
            verdict(i, mlines[i].rstrip().rindex('}'))
        if prev is not None and mlines[prev].rstrip().endswith('}'):
            stats['statements after a `}` line'] += 1
            if trigger_here:
                v = closes_elseless_if(mlines, prev,
                                       mlines[prev].rstrip().rindex('}'))
                if v is not False:
                    yield (SHAPE if v else UNBALANCED, path, i + 1,
                           rlines[prev].strip(), rlines[i].strip())
        # Fail-closed 2: the same shape with both halves on one line. The
        # look-back rule above is blind to it by construction.
        for m in SAME_LINE_RE.finditer(mlines[i]):
            v = verdict(i, m.start())
            if v is not False:
                yield (SAME_LINE if v else UNBALANCED, path, i + 1,
                       'column %d, %r' % (m.start() + 1, m.group(1)),
                       rlines[i].strip())
        prev = i


def scan_file(path, stats):
    try:
        with open(path, encoding='utf-8') as fh:
            text = fh.read()
    except (OSError, UnicodeDecodeError) as exc:
        # Not a skip: a file this gate cannot read is a file it cannot clear.
        yield (UNREADABLE, path, 1, '', str(exc))
        return
    for f in scan_text(path, text, stats):
        yield f


def parse_allow(specs):
    """`path:line=reason` -> {(suffix, line): reason}, reason mandatory.

    An entry without a reason is rejected outright. An unexplained exemption is
    how an allowlist rots into a second, invisible threshold.
    """
    out = {}
    for spec in specs:
        site, sep, reason = spec.partition('=')
        if not sep or not reason.strip():
            raise SystemExit('check_stmt_continuation: allowlist entry %r has '
                             'no reason; spell it `path:line=why`' % spec)
        path, csep, line = site.rpartition(':')
        if not csep or not line.isdigit():
            raise SystemExit('check_stmt_continuation: allowlist entry %r is '
                             'not `path:line=why`' % spec)
        out[(path, int(line))] = reason.strip()
    return out


def match_allow(allow, path, line):
    for (apath, aline), reason in allow.items():
        if aline == line and (path == apath or path.endswith('/' + apath)):
            return (apath, aline), reason
    return None, None


def main(argv=None):
    ap = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('paths', nargs='*', help='.vl files or directories')
    ap.add_argument('--file-list', default=None,
                    help='file with one .vl path per line. Preferred from '
                         'Bazel: the runfiles paths are already known.')
    ap.add_argument('--allow', action='append', default=[],
                    help='`path:line=reason` exemption (repeatable). The '
                         'reason is mandatory and a stale entry fails the run.')
    ap.add_argument('--max', type=int, default=0,
                    help='fail if the finding count exceeds this (invariant 0)')
    ap.add_argument('--min-files', type=int, default=1,
                    help='fail if fewer than this many .vl files were scanned')
    ap.add_argument('--min-elseless', type=int, default=1,
                    help='fail if the brace classifier found fewer than this '
                         'many `if`-chain-without-trailing-`else` closers. All '
                         'three minimums are fail-closed defaults; a hand run '
                         'over one fixture directory wants them at 0.')
    ap.add_argument('--min-triggers', type=int, default=1,
                    help='fail if fewer than this many lines began with a '
                         'CONTINUATION_STARTS spelling. Nothing else here dies '
                         'when the trigger set empties.')
    ap.add_argument('--top', type=int, default=25,
                    help='how many findings to print (0 = all)')
    args = ap.parse_args(argv)

    paths = list(args.paths)
    if args.file_list:
        with open(args.file_list) as fh:
            paths.extend(p.strip() for p in fh if p.strip())
    if not paths:
        ap.error('at least one path or --file-list is required')
    files = collect_vl(paths)

    allow = parse_allow(args.allow)
    stats = {'code lines': 0, 'brace-terminated lines': 0,
             'statements after a `}` line': 0, 'trigger-initial lines': 0,
             'closes an `if` chain w/o trailing `else`': 0, 'closes something safe': 0,
             'unbalanced from the `}`': 0}
    findings, exempt, used = [], [], set()
    for path in files:
        for rec in scan_file(path, stats):
            key, reason = match_allow(allow, rec[1], rec[2])
            if key is not None:
                used.add(key)
                exempt.append((rec, reason))
                continue
            findings.append(rec)

    print('files scanned: %d   triggers: %s'
          % (len(files), ' '.join(repr(t) for t in CONTINUATION_STARTS)))
    for k in sorted(stats):
        print('    %-32s %d' % (k, stats[k]))
    print('allowlisted: %d' % len(exempt))
    for (kind, path, line, prev, cur), reason in exempt:
        print('    %s:%d  %s' % (path, line, reason))
        print('        %s | %s ... %s' % (kind, prev, cur))
    print('TOTAL findings: %d' % len(findings))

    if findings:
        cap = args.top if args.top else None
        print('\nfindings (bind the address to a local -- `const nul_at = buf + '
              'n` then `*nul_at = 0`. NOT an empty `else`. See P-LIVE-079):')
        for kind, path, line, prev, cur in findings[:cap]:
            print('  %s:%d  [%s]' % (path, line, kind))
            if prev or cur:
                print('      %s\n      %s' % (prev, cur))
        if cap and len(findings) > cap:
            print('  ... %d more (raise --top)' % (len(findings) - cap))

    # Fail-closed 1: a scan that measured nothing is not a pass. Each counter
    # below is on the path from "a file was read" to "a finding could have been
    # emitted", so a break anywhere along it is caught here rather than
    # reported as green. See P-LIVE-075.
    if len(files) < args.min_files:
        print('\nFAIL: scanned %d .vl files, expected at least %d -- a '
              'collapsed file list cannot report PASS'
              % (len(files), args.min_files), file=sys.stderr)
        return 2
    # `closes an if chain w/o trailing else` is the counter that bites, and it is a census
    # over every LINE-TERMINAL `}` in the corpus rather than over the findings:
    # it is non-zero only if the file list reached the scanner, the masker left
    # live code, the lines split, the brace walk balanced AND the classifier
    # discriminates. A classifier stuck on "safe" would report 0 findings with
    # every other counter healthy, which is the P-LIVE-075 shape exactly.
    if stats['closes an `if` chain w/o trailing `else`'] < args.min_elseless:
        print('\nFAIL: the brace classifier found %d `if`-chain-without-trailing-`else` closers '
              'over %d files, expected at least %d -- this gate cannot have '
              'checked anything.'
              % (stats['closes an `if` chain w/o trailing `else`'], len(files),
                 args.min_elseless), file=sys.stderr)
        return 2
    # And the counter that dies when the TRIGGER SET does. Every other counter
    # above survives `CONTINUATION_STARTS = ()` intact -- files are still
    # scanned, lines still split, `}`s still classified -- and only the
    # self-test would notice. This one is the whole-tree census of lines that
    # begin with a trigger, wherever they are.
    if stats['trigger-initial lines'] < args.min_triggers:
        print('\nFAIL: %d lines began with one of %s over %d files, expected at '
              'least %d -- an empty trigger set reports 0 findings with every '
              'other counter healthy.'
              % (stats['trigger-initial lines'],
                 ' '.join(repr(t) for t in CONTINUATION_STARTS), len(files),
                 args.min_triggers), file=sys.stderr)
        return 2

    # Fail-closed 3: an allowlist entry that no longer matches is stale.
    stale = sorted(set(allow) - used)
    if stale:
        print('\nFAIL: %d allowlist entr%s matched nothing -- the site was '
              'fixed or moved, so delete the entry:'
              % (len(stale), 'y' if len(stale) == 1 else 'ies'),
              file=sys.stderr)
        for key in stale:
            print('  %s:%d = %s' % (key[0], key[1], allow[key]),
                  file=sys.stderr)
        return 1

    if len(findings) > args.max:
        print('\nFAIL: %d findings exceeds threshold %d'
              % (len(findings), args.max), file=sys.stderr)
        return 1
    if len(findings) < args.max:
        print('\nNOTE: %d findings is below threshold %d — ratchet it down.'
              % (len(findings), args.max))
    return 0


if __name__ == '__main__':
    sys.exit(main())

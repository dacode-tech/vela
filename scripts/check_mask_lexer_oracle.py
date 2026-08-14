#!/usr/bin/env python3
r"""DIFFERENTIAL ORACLE: `mask_code` against the REAL stage2 lexer.

`scripts/vela_source_mask.py` is a Python transcription of
`bootstrap/stage2/src/lexer/lexer.vl`, and three threshold-0 build gates run
their patterns over its output. NINE fail-open holes have been found in that
family of parsers -- three of them in the masker itself. **Eight were found by
review and NONE by the suite**: five reading `_REGISTER_CALL_RE`, one reading
`_FN_HEAD_TEMPLATE`, and two -- holes 7 and 8 -- reading the masker against the
lexer. Shape-by-shape closure is therefore the wrong mechanism: the next hole is
a shape nobody has thought of, and a fixture list can only hold shapes somebody
has. This makes the disagreement machine-detectable instead -- and **the NINTH
hole is this file's**, found on its first run over the generated grid: hundreds
of files of char-literal shapes, `''` and `'ab'` and `'\x41'` among them, none of
which four rounds of review had named, and reachable end to end on the real
table. The exact count is deliberately not written down anywhere -- it moves
whenever the grid grows, and the two counts that were written down had both
re-measured wrong within one round. Revert the branch and run the target.

`bootstrap/tests/tools/token_dump.vl` drives `Lexer.next_token` over a file and
prints one record per token; that file is canonical for the output format, for
why it is a test fixture rather than a compiler flag, and for how a token's
source extent is derived. This script consumes it.

THE PROPERTY, AND WHY IT IS THIS DIRECTION
------------------------------------------
    Every byte inside a real CODE token is LIVE in the masked buffer.

That is exactly what `vela_rt_registrations._account_for_every_token` depends
on. Its input IS the masked buffer, so a token the masker blanked is not
unaccounted -- it does not exist -- and the backstop cannot be its own
backstop. Holes 7 and 8 are both violations of this property and nothing else:

  * hole 7, a single-line `r"a\"` scanned WITH escape processing, blanked
    `register_rt_ptr1(ctx,` out of the buffer;
  * hole 8, a `\`-escaped newline inside an ordinary string that the masker
    refused to cross, ended the literal one delimiter early and blanked a whole
    live line from column 1.

Both are RED here, demonstrated by reverting each fix. The converse direction --
the masker leaving live something the lexer calls a literal or a comment -- is
reported as a CENSUS rather than asserted, because it is the phantom/additive
direction `vela_rt_registrations.py`'s phantom paragraph licenses. It is
reported for both corpora and PINNED for the grid (`--expect-grid-census`)
because a CHANGE in it is worth seeing even though its current value is not a
defect. It is deliberately not pinned for the tree, where it moves whenever any
`.vl` gains or loses a raw string: on this tree it is exactly the `r` prefixes
the masker leaves un-blanked on purpose -- 196 over all 1281 tracked `.vl`, and
the 193 a reader of the Bazel target sees, because that target's four package
globs reach 1257 of them -- and a pin on that number would fail the gate on
innocent code, which is the false-positive class this workstream keeps paying
for. **A census is a REPORT and not an assertion, which is why it cannot be the
thing that notices a truncated input; see FAIL-CLOSED below.**

WHAT COUNTS AS A CODE TOKEN. The four literal kinds `token_name` spells
`string`, `raw string`, `multiline string` and `raw multiline string`, plus a
char literal, are what the masker is FOR; asserting their bytes are live would
assert the opposite of the property. A char literal is not distinguishable by
kind -- `scan_char_literal` returns `IntLit`, the same kind as a number -- so it
is identified by the source byte at its offset being a `'`. `EOF` and any
zero-length record are skipped. Everything else is code.

THE EXTENT DERIVATION IS CHECKED, NOT TRUSTED. `<len>` is `strlen(lexeme)`,
which equals the source extent only for the non-literal kinds -- see the
dumper's header. For every code token this script also asserts that the span
does not reach the next token's offset and that it contains no newline unless it
IS the `newline` token. A failure there is reported as a DERIVATION failure with
its own message, not as a masker bug, because the two have different fixes.

THE CORPUS IS THE TREE PLUS A GENERATED ADVERSARIAL GRID
--------------------------------------------------------
`--file-list` is the tree's `.vl` (the Bazel target passes its runfiles). The
grid is generated here, not checked in: a systematic cross of the delimiters,
escape runs, newline placements and comment forms at the boundaries the
registration parser cares about. That is the difference between "25 shapes were
probed once" and a mechanism -- `generate_grid` is the enumeration, and it grows
by editing a list rather than by remembering to add a file.

ITS AUTHORITY STOPS AT STAGE2'S LEXER. `bridge/**` is compiled by velac1, and
where the two disagree the compiler that runs decides.
`scripts/vela_source_mask.py`'s docstring carries the divergence register (ONE
surviving row, plus two it refutes) and is canonical for it. **This oracle does
not cover that gap and nothing mechanical does**: it compiles nothing with
velac1, and the grid is a corpus for stage2's lexer only. What covers the velac1
side is one hand-run probe per shape, recorded in that register. Said plainly
because "the grid's velac1 probes" would be a claim this file cannot support.

FAIL-CLOSED ABOUT ITS OWN INPUT, WHICH IS THE HALF THAT SHIPPED MISSING
------------------------------------------------------------------------
FOUR things are checked about every single dumper invocation -- about the
invocation, not about the tokens it returns: the exit status, the presence of the
`F` header, that the header names the path that was asked for, and **that the
record stream TERMINATES**, i.e. that the last record is the `EOF` token and that
its offset equals the file's byte length. `bootstrap/tests/tools/token_dump.vl`
documents that terminator as the output contract; nothing used to assert it, and
the consequence was that this file reported PASS over a truncated token stream.
Turning the dumper's runaway guard down to 50 tokens per file -- i.e. truncating
every file in the corpus to its first 50 tokens -- moved the tree census from 193
to 4160888, a 20000x move, and PASSED. Two live routes reach that state:

  * the guard being EXCEEDED. The dumper detects it, prints it on stderr, and
    exits 0 about it;
  * a SHORT `read(2)`, which is legal on a regular file. The dumper used to
    neither loop nor compare `nread` against the file size, so this one produced
    no message at all. It now compares, so the diagnosis lands at the end that
    knows the two numbers.

The terminator check closes both, and any future truncation shape, on both
corpora and under `--no-grid`. It is FREE: over all 3655 paths of both corpora
every dump already satisfies it, 0 exceptions. The grid census pin happens to
trip on truncation as well, but a census is a report rather than an assertion, it
is absent for the tree half -- 1257 files including `lexer.vl` and all 16
`bridge/` files -- and it is absent under `--no-grid`, which the help text
advertises for bisecting a tree hit. `--min-files` pins separately that the
corpus did not COLLAPSE, which is the other half of the same class (P-LIVE-075).

ONE PROCESS PER PATH, so that the exit status and the `F` header are per-FILE
rather than per-batch -- which is what makes the four checks above worth
anything. Batching was tried and abandoned: a crash mid-batch loses the rest of
the batch while `xargs` carries on to the next one, which is a silently short
scan whatever the crash threshold is. **No threshold is recorded here, because
the one previously recorded does not reproduce.** This paragraph used to state as
measured that 20 paths per process is clean and 50 segfaults partway through;
review re-ran 20/50/100/200/400 over the 1257-file Bazel corpus and
50/200/800/2000 over the whole tree, plus 50 and 200 largest-file-first, and got
1257/1257 and 1281/1281 `F` headers at rc 0 every time.

THE DUMPER'S STDERR IS KEPT, AND REPORTED ON FAILURE. It carries the lexer's own
diagnostics for some inputs (an `&&`, for instance), which are not defects and
not this program's output, so a non-empty stderr cannot itself be a failure. What
it ALSO carries is the dumper's own report that it truncated itself -- and that
used to be routed to `DEVNULL`, which discarded by design the one message the
reader most needed.
"""

import argparse
import concurrent.futures
import os
import shutil
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from vela_source_mask import mask_code  # noqa: E402

# `token_name`'s spellings for the four kinds whose lexeme is the literal's
# CONTENT rather than its source text (src/token/token.vl:293-304 -- the two
# multi-line spellings are the last two lines of that match). A char literal is
# NOT here -- it comes back as `integer`; see `_classify`.
_LITERAL_KINDS = frozenset(
    ['string', 'raw string', 'multiline string', 'raw multiline string'])

_HELP_VIOLATION = """
  A byte the lexer says is part of a CODE token is a SPACE in the masked buffer.
  That is the fail-open direction for scripts/vela_rt_registrations.py: its
  backstop asserts the complement of a match over this buffer, so a token inside
  a blanked span is not unaccounted -- it does not exist. Fix the masker, not
  this test. scripts/vela_source_mask.py's docstring is canonical for where each
  literal ends; the usual cause is a literal END POSITION that disagrees with
  the lexer's, which resynchronises the two scanners one delimiter out of phase
  and inverts the code/literal polarity for the rest of the region."""

_HELP_UNREADABLE = """
  The dumper did not produce a readable and COMPLETE token stream for these
  paths, so the oracle looked at less than it was told to. There is no
  measurement here to interpret and nothing about the masker to conclude -- this
  is the instrument, not the subject, and it is reported in its own bucket for
  exactly that reason. A TRUNCATED stream is the dangerous shape: the bytes past
  the last record are simply unexamined, so every check over them passes over
  nothing at all (P-LIVE-075). bootstrap/tests/tools/token_dump.vl is canonical
  for the output contract that was broken; `run_dumper` above is canonical for
  what is checked about each invocation."""

_HELP_DERIVATION = """
  The oracle's own extent derivation is wrong for this token, which is a defect
  in the ORACLE and not in the masker. `len` is strlen(lexeme) and is only the
  source extent for non-literal kinds (see bootstrap/tests/tools/token_dump.vl).
  Either a kind that carries a decoded lexeme is being treated as code -- add it
  to _LITERAL_KINDS or to _classify -- or the dumper and this reader disagree
  about the format. NOT the masker: a kind-classification defect here shows up as
  hundreds of live-byte VIOLATIONs if it is allowed to reach the property, which
  is why `check_file` routes a code token that STARTS WITH A QUOTE here instead
  -- by construction that is a literal this file failed to classify."""


def _classify(kind, raw, off):
    """'code', 'literal' or 'skip' for one record."""
    if kind == 'EOF':
        return 'skip'
    if kind in _LITERAL_KINDS:
        return 'literal'
    if kind == 'integer' and off < len(raw) and raw[off] == "'":
        return 'literal'          # scan_char_literal returns IntLit
    return 'code'


def read_source(path):
    """The file as a str whose indices ARE byte offsets.

    latin-1, not utf-8: `Pos.offset` is a byte offset, and utf-8 with
    `errors='replace'` collapses a multi-byte sequence to one character, which
    would shift every offset after it. Only ASCII delimiters matter to
    `mask_code`, so the masking decision is identical either way -- this
    decoding just keeps the two coordinate systems the same one."""
    with open(path, 'rb') as fh:
        return fh.read().decode('latin-1')


def _dumper_failed(reason, stderr):
    """A (None, reason) failure, with the dumper's own stderr appended.

    Only on failure. A non-empty stderr is not itself a defect -- the lexer
    diagnoses some inputs there -- but the dumper's report that it truncated
    itself goes to the same stream, and discarding it is discarding the one
    message that explains the failure being reported here."""
    said = stderr.decode('latin-1', 'replace').strip().replace('\n', ' | ')
    if not said:
        return None, reason
    return None, "%s\n        the dumper said: %s" % (
        reason, said if len(said) <= 300 else said[:297] + '...')


def run_dumper(dumper, path):
    """[(offset, len, kind)] for one path, or a (None, reason) on failure.

    One process per path, and FOUR things checked about the invocation itself:
    exit status, the `F` header, the path it names, and that the record stream
    terminates with the `EOF` token at the end of the file. The last one is what
    makes a TRUNCATED stream a failure rather than a smaller corpus nobody
    notices; see the module docstring, which is canonical for both."""
    try:
        nbytes = os.path.getsize(path)
    except OSError as exc:
        return None, "could not size the path: %s" % exc
    try:
        proc = subprocess.run([dumper, path], stdout=subprocess.PIPE,
                              stderr=subprocess.PIPE, timeout=120)
    except (OSError, subprocess.SubprocessError) as exc:
        return None, "could not run the dumper: %s" % exc
    if proc.returncode != 0:
        return _dumper_failed("the dumper exited %d" % proc.returncode,
                              proc.stderr)
    lines = proc.stdout.decode('latin-1').split('\n')
    if not lines or not lines[0].startswith('F '):
        return _dumper_failed(
            "the dumper printed no `F` header (first line %r) -- it could not "
            "read the file, or it crashed before any output"
            % (lines[0] if lines else ''), proc.stderr)
    if lines[0][2:] != path:
        return _dumper_failed(
            "the dumper's `F` header names %r, not the path it was given"
            % lines[0][2:], proc.stderr)
    tokens = []
    for line in lines[1:]:
        if not line:
            continue
        if not line.startswith('T '):
            return _dumper_failed("unreadable dumper record %r" % line,
                                  proc.stderr)
        parts = line[2:].split(' ', 2)
        if len(parts) != 3:
            return _dumper_failed("unreadable dumper record %r" % line,
                                  proc.stderr)
        try:
            tokens.append((int(parts[0]), int(parts[1]), parts[2]))
        except ValueError:
            return _dumper_failed("unreadable dumper record %r" % line,
                                  proc.stderr)
    if not tokens:
        return _dumper_failed("the dumper printed no token records",
                              proc.stderr)
    # THE STREAM MUST TERMINATE. `os.path.getsize` is the right comparand
    # because `read_source` decodes latin-1, so len(source) IS the byte length.
    # Anything short of the whole file here -- the runaway guard tripping, a
    # short read, a crash after some output -- means every byte past this offset
    # was never looked at, and a scanner that reports PASS over what it never
    # looked at is the failure this file exists to stop (P-LIVE-075).
    off, ln, kind = tokens[-1]
    if kind != 'EOF':
        return _dumper_failed(
            "the dumper's last record is a `%s` at offset %d, not the `EOF` "
            "token the output contract ends with: the TOKEN STREAM IS "
            "TRUNCATED and the %d byte(s) from there to the end of the file "
            "were never checked" % (kind, off, nbytes - off), proc.stderr)
    if off != nbytes or ln != 0:
        return _dumper_failed(
            "the dumper's `EOF` record is at offset %d with len %d, but the "
            "file is %d bytes: the TOKEN STREAM IS TRUNCATED and the %d "
            "byte(s) after that offset were never checked"
            % (off, ln, nbytes, nbytes - off), proc.stderr)
    return tokens, None


def check_file(path, raw, tokens):
    """(violations, derivation_failures, census) for one file.

    `census` counts non-whitespace bytes OUTSIDE every code token that the
    masker left live -- the phantom/additive direction. Both mask modes are
    checked: the flag folds a block comment's own newlines, which are never
    Newline TOKENS, so the property is identical in both and a caller using the
    flag gets the same guarantee."""
    modes = (('default', mask_code(raw)),
             ('fold', mask_code(raw, fold_block_comment_newlines=True)))
    violations, derivation = [], []
    covered = bytearray(len(raw))
    for idx, (off, ln, kind) in enumerate(tokens):
        what = _classify(kind, raw, off)
        if what != 'code' or ln <= 0:
            continue
        end = off + ln
        if off < len(raw) and raw[off] in '"\'':
            # A CODE token cannot begin with a quote: every kind that can is a
            # literal, and for a literal `len` is not the source extent. So this
            # is a defect in `_LITERAL_KINDS`/`_classify` -- in the ORACLE --
            # and reporting it as a live-byte violation would point the reader
            # at the masker for the oracle's own mistake, which is precisely
            # what `_HELP_DERIVATION` tells them not to do. Measured over the
            # tree corpus, dropping `'string'` from `_LITERAL_KINDS`: without
            # this branch, 34166 VIOLATIONs across 902 files and 0 derivation
            # failures; with it, 0 and 34166.
            derivation.append(
                "%s:%d: `%s` is classified as CODE but its first source byte is "
                "%r, so its lexeme is a decoded literal and not its source "
                "extent" % (path, off, kind, raw[off]))
            continue
        if end > len(raw):
            derivation.append("%s:%d: `%s` spans [%d,%d) past end of file (%d)"
                              % (path, off, kind, off, end, len(raw)))
            continue
        nxt = tokens[idx + 1][0] if idx + 1 < len(tokens) else len(raw)
        if end > nxt:
            derivation.append(
                "%s:%d: `%s` spans [%d,%d) and the next token starts at %d"
                % (path, off, kind, off, end, nxt))
            continue
        if kind != 'newline' and '\n' in raw[off:end]:
            derivation.append("%s:%d: `%s` spans a newline: %r"
                              % (path, off, kind, raw[off:end]))
            continue
        covered[off:end] = b'\x01' * (end - off)
        # One message per TOKEN, not per byte or per mode: a blanked span
        # produces a violation for every byte in it, and the offset of the first
        # is what locates the bug. `hit` rather than `if violations` -- testing
        # the accumulated list here silently stopped checking `fold` mode for
        # every token after the first failure anywhere in the file.
        #
        # The slice compare is a fast path and nothing more: if the two slices
        # are equal then masked[k] == raw[k] at every k, so the per-byte test
        # below cannot fire for any of them, whatever `mask_code` writes. It is
        # here because this loop was half of the checker's own CPU time and the
        # separation axis doubled the number of files it runs over.
        hit = False
        for mode, masked in modes:
            if masked[off:end] == raw[off:end]:
                continue
            for k in range(off, end):
                if masked[k] == ' ' and raw[k] != ' ':
                    violations.append(
                        "%s: offset %d (line %d, col %d) is inside the `%s` "
                        "token %r at offset %d, and the %s-mode mask blanked "
                        "it.\n        line: %s"
                        % (path, k, raw.count('\n', 0, k) + 1,
                           k - (raw.rfind('\n', 0, k) + 1) + 1,
                           kind, raw[off:end], off, mode,
                           _line_at(raw, k)))
                    hit = True
                    break
            if hit:
                break
    default = modes[0][1]
    census = sum(1 for c, ch, dh in zip(covered, raw, default)
                 if not c and ch not in ' \t\r\n' and dh == ch)
    return violations, derivation, census


def _line_at(raw, offset):
    bol = raw.rfind('\n', 0, offset) + 1
    eol = raw.find('\n', offset)
    text = raw[bol:eol if eol >= 0 else len(raw)].strip()
    return text if len(text) <= 100 else text[:97] + '...'


# ---------------------------------------------------------------------------
# THE ADVERSARIAL GRID
# ---------------------------------------------------------------------------
# AND THE SPLIT SEAM, PRE-FILED. This file is 639 lines against a 500 target and
# a 700 hard cap. The seam is HERE, at this banner: everything below it generates
# a corpus and knows nothing about tokens, masking or the property, everything
# above it consumes a corpus and does not care where it came from, and `main`
# touches the boundary in exactly one call. `scripts/vela_mask_lexer_grid.py`
# would take ~135 of the 252 lines below with it (the axis lists, `_TAIL`,
# `_closer_for` and `generate_grid`) and leave this file near 500. Take it when
# the next axis lands rather than when the cap is hit -- separation is the second
# axis this cross has grown, and the argument for a cross rather than a fixture
# list is that there will be a third.
# A systematic cross rather than a list of shapes somebody remembered. Every
# generated file puts the shape at the boundaries the registration parser reads
# -- immediately before a `register_rt_ptr1(ctx, "str_eq", ..)` call and a
# `P{ a: 1 }` literal -- so a masker that ends a literal in the wrong place
# blanks something a gate needs. The whole point of the cross is that it
# contains combinations nobody chose.
#
# SEPARATION IS AN AXIS AND NOT A CONSTANT, because +-1 byte is the MINIMUM
# magnitude of the defect class this grid exists to catch and the grid used to be
# blind to exactly that. Every body was `' ' + shape + _TAIL` with `_TAIL`
# starting on a space, so in all 1199 files the byte on each side of the probe
# was a SPACE -- and neither half of this file can see a blanked space. The
# property tests `masked[k] == ' ' and raw[k] != ' '`, and the census excludes
# ` \t\r\n`. So a masker whose literal ended one byte late ate a space and
# reported PASS. Measured, on hole 9's own branch: dropping the `!= "'"` guard
# from the masker's char-literal branch -- the guard that makes `''` ONE token --
# was 0 violations over both corpora, while the differing shape is an odd run of
# >=3 quotes ABUTTING code (`''''register_rt_ptr1` masks to `      egister_rt_ptr1`,
# one byte from being hole 7 again). Crossing `('', ' ')` over every generated
# body removes the class rather than eight instances of it, which is the argument
# the grid is built on. The same value is used on BOTH sides of the probe rather
# than crossed with itself: one abutting file catches a literal that ends one
# byte late (it eats the `r` of `register_rt_ptr1`) AND one that starts one byte
# early (it eats the `=` of `const g =`), so the second dimension would only add
# files where both defects are present at once.
_GRID_SEPARATORS = ['', ' ']

# Openers, with the escape-processing rule each one has.
_GRID_OPENERS = ['"', "'", 'r"', '"""', 'r"""']
# What precedes the opener. The last six exist for the raw-prefix predicate:
# `2`, `0xFF`, `1e2` and `0x` are number tokens `scan_number` stops at, so a
# following `r"` IS raw; `a2` and `foo` make the run a longer identifier, so it
# is not; `_` is an identifier-start byte, so `_r` is not either.
_GRID_PREFIXES = ['', 'a', 'foo', '_', '2', '0xFF', '1e2', '0x', 'a2']
# Backslash runs, 0 to 3. Odd runs are the interesting ones: they escape the
# next character in an ordinary string and are content in a raw one.
_GRID_ESCAPES = ['', '\\', '\\\\', '\\\\\\']
# Where the newline goes relative to the escape run.
_GRID_PLACEMENTS = ['none', 'after_escapes', 'after_opener']
# Whether the literal is closed on the shape's own line.
_GRID_CLOSERS = [True, False]
# Comment forms, crossed with the same tail.
_GRID_COMMENTS = [
    '// c',
    '/* c */',
    '/* c\n   */',
    '/* a /* b */ c */',
    '/* unterminated',
    '/* "*/" */',
    '// c /*',
    '/**/',
]

# No leading space: the byte before `register_rt_ptr1` is _GRID_SEPARATORS' job.
_TAIL = ('register_rt_ptr1(ctx, "str_eq", ctx.ty_ptr, local_defs)\n'
         '    const p = P{ a: 1 }\n')

# Shapes the cross above cannot reach, because they are not "opener + escape run
# + optional newline + optional closer". Each one is a place where the lexer's
# extent is surprising, so each one is a place a transcription goes wrong:
# `'ab'` is `'a` then `b`; `'\x41'` and `'\u{41}'` are `'\x` / `'\u` then a
# number, because scan_char_literal has no such branch; four and five quotes are
# the triple-quote branch's edges; `/*/` and `/*/*/` are unterminated block
# comments the depth counter must not close early; `r""` is an empty raw string.
_GRID_EXTRAS = [
    "'ab'", "'abc'", "'\\x41'", "'\\u{41}'", "''''", "'\\''",
    '""""', '"""""', '""""""', 'r""', 'r"""', '""',
    '/*/', '/*/*/', '/* /*/', '/*\n*/', '"""a\nb"""', 'r"""a\nb"""',
    '"a\\\nb"', "'\\\n'", "'\n'", '"\\\\\n"', 'r"\\\n"',
]


def _closer_for(opener):
    return '"""' if opener.endswith('"""') else opener[-1]


def generate_grid(root):
    """Write the grid under `root`; return the list of paths, sorted."""
    paths = []

    def emit(name, body):
        p = os.path.join(root, name + '.vl')
        with open(p, 'w', encoding='utf-8', newline='') as fh:
            fh.write('fn main() void {\n    const g =' + body + '}\n')
        paths.append(p)

    n = 0
    for opener in _GRID_OPENERS:
        closer = _closer_for(opener)
        for prefix in _GRID_PREFIXES:
            for esc in _GRID_ESCAPES:
                for placement in _GRID_PLACEMENTS:
                    for closed in _GRID_CLOSERS:
                        for sep in _GRID_SEPARATORS:
                            mid = esc
                            if placement == 'after_escapes':
                                mid = esc + '\n'
                            elif placement == 'after_opener':
                                mid = '\n' + esc
                            body = sep + prefix + opener + mid
                            if closed:
                                body += closer
                            emit('g%04d' % n, body + sep + _TAIL)
                            n += 1
    for ci, comment in enumerate(_GRID_COMMENTS):
        for pi, prefix in enumerate(('', 'a', 'r')):
            for oi, opener in enumerate(('', '"x', "'x", 'r"x')):
                for si, sep in enumerate(_GRID_SEPARATORS):
                    emit('c%02d_%d_%d_%d' % (ci, pi, oi, si),
                         sep + prefix + opener + sep + comment + sep + _TAIL)
    for xi, shape in enumerate(_GRID_EXTRAS):
        for si, sep in enumerate(_GRID_SEPARATORS):
            emit('x%02d_%d' % (xi, si), sep + shape + sep + _TAIL)
    # Distinct by construction, and asserted: two shapes sharing a filename
    # means one silently replaced the other and the grid is smaller than it
    # reports. That happened once -- `len(prefix)` in a name where two prefixes
    # had the same length -- and cost 32 of 96 comment shapes.
    if len(set(paths)) != len(paths):
        raise SystemExit("FAIL: generate_grid produced %d paths but only %d "
                         "distinct names" % (len(paths), len(set(paths))))
    return sorted(paths)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--dumper', required=True,
                    help='the token_dump binary')
    ap.add_argument('--file-list', default=None,
                    help='newline-separated .vl paths: the tree corpus')
    ap.add_argument('--min-files', type=int, default=0,
                    help='fail if the tree corpus is smaller than this. A '
                         'MINIMUM rather than an exact count: a filegroup '
                         'collapsing must fail, and adding a test .vl must not '
                         'need a BUILD edit.')
    ap.add_argument('--expect-grid-census', type=int, default=None,
                    help='exact number of non-whitespace bytes outside every '
                         'code token that the masker leaves live, over the '
                         'GENERATED GRID. The phantom/additive direction -- not '
                         'a defect, but a MOVE means the masker\'s or the '
                         "lexer's idea of a literal's extent changed. Pinned "
                         'for the grid and only reported for the tree: the grid '
                         'is generated by this file, so its census depends on '
                         'nothing else in the repo, while the tree census moves '
                         'whenever any .vl gains or loses a raw string and '
                         'pinning it would fail the gate on innocent code.')
    ap.add_argument('--jobs', type=int, default=os.cpu_count() or 4)
    ap.add_argument('--no-grid', action='store_true',
                    help='skip the generated grid (for bisecting a tree hit)')
    args = ap.parse_args()

    corpus = []
    if args.file_list:
        with open(args.file_list) as fh:
            corpus = [ln.strip() for ln in fh if ln.strip()]
    if len(corpus) < args.min_files:
        print("FAIL: the corpus is %d files, fewer than the --min-files %d "
              "pin.\n  A scanner that silently looks at less than it was meant "
              "to reports PASS over\n  whatever it stopped seeing "
              "(P-LIVE-075)." % (len(corpus), args.min_files))
        return 1

    tmp = None
    grid = []
    if not args.no_grid:
        tmp = tempfile.mkdtemp(prefix='mask_lexer_oracle_grid_')
        grid = generate_grid(tmp)
    try:
        rc = 0
        # `not measured` rather than 0: without `--file-list` there is no tree
        # corpus, and printing a number there reads as a measurement of one.
        tree_census = 'not measured (no --file-list)'
        for label, paths, want_census in (('tree', corpus, None),
                                          ('grid', grid,
                                           args.expect_grid_census)):
            if not paths:
                continue
            # THREE buckets, not one, because they have three different fixes
            # and two of them are not about the masker at all. Truncated dumps
            # used to be counted as live-byte violations and printed under
            # _HELP_VIOLATION's "Fix the masker, not this test" -- i.e. the
            # instrument's own failure was reported as the subject's.
            bad, deriv, unread, census, n = [], [], [], 0, 0
            with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
                futures = {pool.submit(run_dumper, args.dumper, p): p
                           for p in paths}
                for fut in concurrent.futures.as_completed(futures):
                    p = futures[fut]
                    tokens, err = fut.result()
                    if err is not None:
                        unread.append("%s: %s" % (p, err))
                        continue
                    n += 1
                    v, d, c = check_file(p, read_source(p), tokens)
                    bad.extend(v)
                    deriv.extend(d)
                    census += c
            print("%s corpus: %d of %d files dumped, %d unreadable or "
                  "truncated, %d live-byte violation(s), %d derivation "
                  "failure(s), census %d"
                  % (label, n, len(paths), len(unread), len(bad), len(deriv),
                     census))
            for msg in sorted(unread)[:10]:
                print("  UNREADABLE %s" % msg)
            if unread:
                print(_HELP_UNREADABLE)
                print("FAIL: %d of %d %s files produced no readable, complete "
                      "token dump." % (len(unread), len(paths), label))
                rc = 1
            for msg in sorted(deriv)[:10]:
                print("  DERIVATION %s" % msg)
            if deriv:
                print(_HELP_DERIVATION)
                rc = 1
            for msg in sorted(bad)[:10]:
                print("  FAIL %s" % msg)
            if bad:
                print(_HELP_VIOLATION)
                rc = 1
            if label == 'tree':
                tree_census = census
            if want_census is not None and census != want_census:
                print("FAIL: the %s census is %d, not the %d it is pinned at.\n"
                      "  Not a defect either way -- these are bytes the lexer "
                      "does not call code and the\n  masker did not blank, "
                      "which today is exactly the `r` of each raw string "
                      "(left\n  un-blanked on purpose; see "
                      "scripts/vela_source_mask.py). A MOVE means the masker's "
                      "or\n  the lexer's idea of a literal's extent changed, "
                      "so re-derive it rather than\n  editing the pin."
                      % (label, census, want_census))
                rc = 1
        if rc == 0:
            print("PASS: every byte of every code token is live in the masked "
                  "buffer (tree census %s)" % tree_census)
        return rc
    finally:
        if tmp:
            shutil.rmtree(tmp, ignore_errors=True)


if __name__ == '__main__':
    sys.exit(main())

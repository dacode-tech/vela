#!/usr/bin/env python3
"""Detect call/callee LLVM *return*-type mismatches. TD-OPT-04.

`check_call_abi.py` is the parameter-side twin of this script; it shares the
tokenising helpers, which are imported from it rather than copied. Read its
docstring first — the UB argument is identical and is not repeated here.

Three independent things are measured, because they need different fixes:

  intra  (default, gated by --max)
        Within one module: every direct `call` whose result type disagrees
        with the callee's own `define`/`declare` in that same module.
        `declare ptr @f()` called as `%x = call i64 @f()` is UB exactly as a
        parameter mismatch is.

  decl-vs-def  (gated by --max-declvsdef)
        **Within one module**: a name that has BOTH a `declare` and a `define`
        *in that same file* with different return types. Rare but unambiguous.
        This is NOT a cross-module check and must not be described as one: in
        compiler_ll, `@Type.Void` has 12 `declare ptr` and 1 `define weak ptr`
        with no module carrying both (361 declares over the post-injection
        set), so this count is structurally unable to see the very family
        TD-OPT-04 closed. Use --max-xmodule-wrong for that.

  xmodule  (printed by --xmodule, gated by --max-xmodule-wrong)
        Across every scanned module: for each name, the set of return types
        its real `define`s use vs. the set its `declare`s use. This is the
        ONLY view that can say *which side is authoritative*, and TD-OPT-03
        was mistriaged precisely because an intra-module scanner cannot.
        See docs/stage2/TECH_DEBT.md TD-OPT-03 "the original triage was
        INVERTED".

        `--max-xmodule-wrong N` gates the number of names whose verdict is
        DECLARATION WRONG. NO-DEFINITION is never counted: it means the
        definition is outside the scanned set, which is a property of the file
        list rather than of the tree. AMBIGUOUS (two `define`s of one name that
        disagree) is also not counted today because it is 0 over every corpus
        here -- but under the single-program precondition it WOULD be a real
        tree property, invisible to both this and the intra-module count. If it
        ever becomes non-zero, gate it too rather than explaining it away. It is
        only meaningful when the scanned set is ONE program: over a directory
        of independent test files, unrelated definitions of `fail` / `add` /
        `check` collide and the verdict is noise.

Scope: only `call` is scanned. `invoke` and `callbr` are NOT -- Vela emits
neither today (the sole `invoke` in the tree sits inside a comment), and a
half-supported unwinding path is worse than an absent one. If Vela ever gains
unwinding, widen CALL_RE and re-baseline every threshold; until then a ratchet
at 0 says nothing about invoke sites.

Per-module and whole-program are different questions. Linking replaces a
self-consistent wrong `declare` with the real `define`, so a corpus that scans
0 per module can be badly wrong once linked -- which is what an LTO build sees.
`vela_return_abi_test(link = True)` measures that. Never present a per-module 0
as "this program's return ABI is clean"; see TECH_DEBT.md TD-OPT-04.

Mismatches are bucketed by whether a representation-preserving coercion of
the *result* exists (`ptr_vs_int`, `int_width`, `float_int`) or does not
(`void_vs_value`, `aggregate`). Only the first group can be closed
structurally in `vela_build_call`; the rest need a declaration fix.

Typed pointers are normalised to `ptr`. LLVM 22 parses `i8*` and prints it
back as `ptr` (verified with llvm-as/llvm-dis), so `declare i8* @malloc` vs
`call ptr @malloc` is NOT a mismatch, and counting it as one overstates the
problem — the malloc "family" in early TD-OPT-04 notes was this artifact.

Exit status is 1 when a gated count exceeds its threshold, so this can be
wired as a ratcheting Bazel test target.
"""

import argparse
import collections
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from check_call_abi import (  # noqa: E402  (path shim must precede import)
    CALL_RE,
    DEF_RE,
    strip_attrs,
    strip_ir_noise,
)

# The scalar/named types that can appear as an LLVM return type. Aggregates,
# vectors and typed pointers are recognised structurally below instead, since
# they cannot be anchored with a simple right-hand match.
_RET_TAIL_RE = re.compile(
    r'(ptr|void|double|float|half|bfloat|fp128|x86_fp80|ppc_fp128'
    r'|i\d+|%[\w\.\$]+)\s*$'
)

_INT_RE = re.compile(r'^i(\d+)$')
_FLOATS = {'double', 'float', 'half', 'bfloat', 'fp128', 'x86_fp80',
           'ppc_fp128'}
_FLOAT_BITS = {'half': 16, 'bfloat': 16, 'float': 32, 'double': 64,
               'x86_fp80': 80, 'fp128': 128, 'ppc_fp128': 128}

# Belt-and-braces only. None of these can currently reach the `tok in
# _NOT_A_TYPE` check, because none of them matches _RET_TAIL_RE -- verified for
# every member. Kept so that widening _RET_TAIL_RE (e.g. to accept a bare
# identifier) cannot silently start reading a linkage word or calling
# convention as a return type. Do not describe this as an active guard.
_NOT_A_TYPE = {'call', 'tail', 'musttail', 'notail', 'define', 'declare',
               'invoke', 'fastcc', 'coldcc', 'ghccc', 'cc'}


def _cut_trailing_group(s, close, open_):
    """`s` ends with `close`; drop the balanced group, return the prefix.

    Returns None when the group is unbalanced (truncated line, or a `)` that
    belongs to something we do not understand) so callers can skip rather
    than guess.
    """
    depth = 0
    for j in range(len(s) - 1, -1, -1):
        if s[j] == close:
            depth += 1
        elif s[j] == open_:
            depth -= 1
            if depth == 0:
                return s[:j]
    return None


def ret_ty(text):
    """Parse the LLVM return type that immediately precedes `@name`.

    `text` is everything on the line to the left of the callee's `@`. The
    return type is always the last type token there, which makes this robust
    against linkage words, attributes and calling conventions without having
    to enumerate them:

        'define internal i64 '                          -> 'i64'
        'declare noalias noundef ptr '                  -> 'ptr'
        '  %x = tail call ptr '                         -> 'ptr'
        '  %n = call i32 (ptr, i64, ptr, ...) '         -> 'i32'
        'declare i8* '                                  -> 'ptr'
        '  %p = call {i64, ptr} '                        -> 'struct'

    Returns None when nothing type-like is there, so the caller skips the
    line instead of inventing a comparison.
    """
    s = strip_attrs(text).rstrip()

    # Explicit function-signature form: `call <ret> (<params>) @f(...)`.
    # Emitted for varargs callees. Drop the parenthesised parameter list;
    # what remains ends with the real return type.
    if s.endswith(')'):
        s = _cut_trailing_group(s, ')', '(')
        if s is None:
            return None
        s = s.rstrip()

    # Legacy typed pointer (`i8*`, `%struct.S**`). LLVM 22 normalises these
    # to `ptr` on parse, so they are not a mismatch against `ptr`.
    if s.endswith('*'):
        return 'ptr'
    if s.endswith('}'):
        return 'struct' if _cut_trailing_group(s, '}', '{') is not None else None
    if s.endswith(']'):
        return 'array' if _cut_trailing_group(s, ']', '[') is not None else None
    if s.endswith('>'):
        return 'vector' if _cut_trailing_group(s, '>', '<') is not None else None

    m = _RET_TAIL_RE.search(s)
    if not m:
        return None
    tok = m.group(1)
    return None if tok in _NOT_A_TYPE else tok


def _int_bits(t):
    m = _INT_RE.match(t)
    return int(m.group(1)) if m else None


def bucket(declared, actual):
    """Classify a return-type mismatch by whether the RESULT is coercible.

    `vela_build_call` can only reconcile the return side structurally when a
    representation-preserving cast of the call's result exists. Everything
    else has to be fixed at the declaration.
    """
    if 'void' in (declared, actual):
        return 'void_vs_value'
    if declared in ('struct', 'array', 'vector') or \
       actual in ('struct', 'array', 'vector'):
        return 'aggregate'

    db, ab = _int_bits(declared), _int_bits(actual)
    dp, ap = declared == 'ptr', actual == 'ptr'
    df, af = declared in _FLOATS, actual in _FLOATS

    if (dp and ab is not None) or (ap and db is not None):
        return 'ptr_vs_int'
    if db is not None and ab is not None:
        return 'int_width'
    if (df and ab is not None and _FLOAT_BITS[declared] == ab) or \
       (af and db is not None and _FLOAT_BITS[actual] == db):
        return 'float_int'
    if df and af:
        return 'float_width'
    if declared.startswith('%') or actual.startswith('%'):
        return 'named_type'
    return 'other'


def scan_module(path):
    """Parse one module.

    Returns (sig, decl_vs_def, calls) where

      sig[name]        = (kind, ret_ty)   'define' preferred over 'declare'
      decl_vs_def[name] = (declare_ret, define_ret)  when they disagree
      calls            = [(name, call_ret), ...]     direct calls only
    """
    with open(path, errors='ignore') as fh:
        lines = [strip_ir_noise(ln) for ln in fh]

    sig = {}
    seen = collections.defaultdict(dict)   # name -> {kind: ret}
    for line in lines:
        m = DEF_RE.match(line)
        if not m:
            continue
        kind, name = m.group(1), m.group(2)
        at = line.find('@' + name)
        r = ret_ty(line[:at])
        if r is None:
            continue
        # First occurrence of each kind wins; a `define` always outranks a
        # `declare` for the authoritative signature.
        seen[name].setdefault(kind, r)
        if name not in sig or (kind == 'define' and sig[name][0] == 'declare'):
            sig[name] = (kind, r)

    decl_vs_def = {}
    for name, kinds in seen.items():
        if 'declare' in kinds and 'define' in kinds and \
           kinds['declare'] != kinds['define']:
            decl_vs_def[name] = (kinds['declare'], kinds['define'])

    calls = []
    for line in lines:
        m = CALL_RE.search(line)
        if not m:
            continue
        name = m.group(1)
        at = line.find('@' + name, 0, m.end())
        if at < 0:
            continue
        r = ret_ty(line[:at])
        if r is not None:
            calls.append((name, r))
    return sig, decl_vs_def, calls


def scan_intra(path):
    """Yield (name, declared_ret, call_ret, callee_kind, bucket)."""
    sig, _, calls = scan_module(path)
    for name, cret in calls:
        if name not in sig:
            continue
        kind, dret = sig[name]
        if dret != cret:
            yield (name, dret, cret, kind, bucket(dret, cret))


def collect_xmodule(files):
    """name -> {'define': Counter, 'declare': Counter, 'call': Counter}."""
    tab = collections.defaultdict(
        lambda: {'define': collections.Counter(),
                 'declare': collections.Counter(),
                 'call': collections.Counter()})
    for f in files:
        with open(f, errors='ignore') as fh:
            lines = [strip_ir_noise(ln) for ln in fh]
        for line in lines:
            m = DEF_RE.match(line)
            if not m:
                continue
            kind, name = m.group(1), m.group(2)
            r = ret_ty(line[:line.find('@' + name)])
            if r is not None:
                tab[name][kind][r] += 1
        for line in lines:
            m = CALL_RE.search(line)
            if not m:
                continue
            name = m.group(1)
            at = line.find('@' + name, 0, m.end())
            if at < 0:
                continue
            r = ret_ty(line[:at])
            if r is not None:
                tab[name]['call'][r] += 1
    return tab


def _verdict(defs, decls):
    """Which side is authoritative, given the cross-module evidence."""
    if not defs:
        return 'NO-DEFINITION (declaration unverifiable here)'
    if len(defs) > 1:
        return 'AMBIGUOUS (%d definitions disagree)' % len(defs)
    real = next(iter(defs))
    if not decls:
        return 'define-only'
    if set(decls) == {real}:
        return 'agree'
    return 'DECLARATION WRONG (real define returns %s)' % real


def xmodule_wrong(tab):
    """Names whose `declare`s contradict their one real `define`.

    Only DECLARATION WRONG counts. AMBIGUOUS (two disagreeing definitions) and
    NO-DEFINITION (the definition is outside the scanned set) are properties of
    the file list, not of the tree, so gating on them would make the threshold
    depend on which files happened to be passed.
    """
    out = []
    for name, d in tab.items():
        v = _verdict(d['define'], d['declare'])
        if v.startswith('DECLARATION WRONG'):
            out.append((name, v, sum(d['call'].values())))
    out.sort(key=lambda r: (-r[2], r[0]))
    return out


def report_xmodule(tab, top, gated):
    print('\n' + '=' * 72)
    print('CROSS-MODULE return-type view (%s)'
          % ('GATED by --max-xmodule-wrong' if gated else 'report only'))
    print('=' * 72)
    print('For each name: what its real `define`s return, what `declare`s')
    print('claim, and what call sites assume. Use the verdict column to pick')
    print('a fix direction; do NOT trust the intra-module count for that.')
    rows = []
    for name, d in tab.items():
        defs, decls, calls = d['define'], d['declare'], d['call']
        types = set(defs) | set(decls) | set(calls)
        if len(types) < 2:
            continue
        rows.append((sum(calls.values()), name, defs, decls, calls))
    rows.sort(reverse=True, key=lambda r: (r[0], r[1]))
    if not rows:
        print('\n  (no name disagrees across the scanned set)')
        return
    print('\n%6s  %-34s %s' % ('calls', 'name', 'define / declare / call'))
    for n, name, defs, decls, calls in (rows[:top] if top else rows):
        print('%6d  %-34s def=%-18s decl=%-18s call=%s'
              % (n, name[:34], dict(defs) or '-', dict(decls) or '-',
                 dict(calls) or '-'))
        print('%6s  -> %s' % ('', _verdict(defs, decls)))


def main(argv=None):
    ap = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--glob', action='append', required=True,
                    help='glob of .ll files to scan (repeatable)')
    ap.add_argument('--max', type=int, default=0,
                    help='fail if the intra-module mismatch count exceeds this')
    ap.add_argument('--max-declvsdef', type=int, default=None,
                    help='fail if same-module declare/define disagreements '
                         'exceed this (default: not gated). NOT cross-module.')
    ap.add_argument('--max-xmodule-wrong', type=int, default=None,
                    help='fail if the number of names whose `declare`s '
                         'contradict their real `define` exceeds this. Only '
                         'meaningful when the corpus is one program.')
    ap.add_argument('--xmodule', action='store_true',
                    help='print the cross-module view')
    ap.add_argument('--top', type=int, default=25,
                    help='how many families to print (0 = all)')
    ap.add_argument('--quiet', action='store_true',
                    help='print only the totals')
    args = ap.parse_args(argv)

    files = []
    for g in args.glob:
        files.extend(glob.glob(g))
    files = sorted(set(files))
    if not files:
        print('check_return_abi: no .ll files matched %s' % args.glob,
              file=sys.stderr)
        return 2

    mismatch = collections.Counter()
    buckets = collections.Counter()
    bykind = collections.Counter()
    permod = collections.Counter()
    dvd = collections.Counter()
    for f in files:
        for rec in scan_intra(f):
            mismatch[rec] += 1
            buckets[rec[4]] += 1
            bykind[rec[3]] += 1
            permod[os.path.basename(f)] += 1
        _, decl_vs_def, _ = scan_module(f)
        for name, (dr, fr) in decl_vs_def.items():
            dvd[(name, dr, fr)] += 1

    total = sum(mismatch.values())
    dvd_total = sum(dvd.values())
    print('modules scanned: %d' % len(files))
    print('TOTAL intra-module return mismatches: %d' % total)
    print('TOTAL declare/define return disagreements: %d' % dvd_total)

    if not args.quiet:
        print('\nby coercibility bucket: %s' % dict(buckets))
        print('  coercible at the call    : %d'
              % sum(buckets[b] for b in
                    ('ptr_vs_int', 'int_width', 'float_int')))
        print('  needs a declaration fix  : %d'
              % sum(buckets[b] for b in
                    ('void_vs_value', 'aggregate', 'float_width',
                     'named_type', 'other')))
        print('by callee kind: %s' % dict(bykind))
        if total:
            print('\ntop families:')
            for (name, d, a, kind, b), c in \
                    mismatch.most_common(args.top or None):
                print('  %5d  %-34s declared=%-8s called=%-8s [%s, %s]'
                      % (c, name[:34], d, a, kind, b))
            print('\ntop modules:')
            for mod, c in permod.most_common(args.top or None):
                print('  %5d  %s' % (c, mod))
        if dvd_total:
            print('\ndeclare/define disagreements:')
            for (name, dr, fr), c in dvd.most_common(args.top or None):
                print('  %5d  %-34s declare=%-8s define=%-8s'
                      % (c, name[:34], dr, fr))

    xwrong = None
    if args.xmodule or args.max_xmodule_wrong is not None:
        tab = collect_xmodule(files)
        xwrong = xmodule_wrong(tab)
        print('\nTOTAL cross-module DECLARATION WRONG families: %d'
              % len(xwrong))
        for name, v, ncalls in (xwrong[:args.top] if args.top else xwrong):
            print('  %-34s %s  (%d calls)' % (name[:34], v, ncalls))
        if args.xmodule:
            report_xmodule(tab, args.top,
                           args.max_xmodule_wrong is not None)

    rc = 0
    if total > args.max:
        print('\nFAIL: %d return mismatches exceeds threshold %d'
              % (total, args.max), file=sys.stderr)
        rc = 1
    elif total < args.max:
        print('\nNOTE: %d return mismatches is below threshold %d — ratchet '
              'it down.' % (total, args.max))
    if args.max_xmodule_wrong is not None:
        n = len(xwrong)
        if n > args.max_xmodule_wrong:
            print('\nFAIL: %d cross-module DECLARATION WRONG families '
                  'exceeds threshold %d' % (n, args.max_xmodule_wrong),
                  file=sys.stderr)
            rc = 1
        elif n < args.max_xmodule_wrong:
            print('\nNOTE: %d cross-module DECLARATION WRONG families is '
                  'below threshold %d — ratchet it down.'
                  % (n, args.max_xmodule_wrong))
    if args.max_declvsdef is not None:
        if dvd_total > args.max_declvsdef:
            print('\nFAIL: %d declare/define disagreements exceeds threshold %d'
                  % (dvd_total, args.max_declvsdef), file=sys.stderr)
            rc = 1
        elif dvd_total < args.max_declvsdef:
            print('\nNOTE: %d declare/define disagreements is below threshold '
                  '%d — ratchet it down.' % (dvd_total, args.max_declvsdef))
    return rc


if __name__ == '__main__':
    sys.exit(main())

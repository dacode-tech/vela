#!/usr/bin/env python3
"""Detect call/callee LLVM type mismatches inside a single module.

For every `.ll` file matched by --glob, parse every `define`/`declare`
signature, walk every direct `call`, and compare operand types positionally
against the callee's *own* declared signature in the *same* module.

A mismatch (e.g. `declare i64 @f(i64)` called as `call i64 @f(ptr %x)`) is
undefined behaviour in LLVM: calling through a FunctionType that disagrees
with the callee is UB even under opaque pointers, and interprocedural passes
(IPSCCP, ArgumentPromotion, DeadArgElim) are entitled to miscompile it.
See docs/stage2/TECH_DEBT.md TD-OPT-03.

Exit status is 1 when the mismatch count exceeds --max, so this can be wired
as a ratcheting Bazel test target.
"""

import argparse
import collections
import glob
import os
import re
import sys

ATTRS = {
    'noundef', 'nonnull', 'readonly', 'writeonly', 'signext', 'zeroext',
    'nocapture', 'inreg', 'returned', 'immarg', 'nofree', 'noalias', 'byval',
    'sret', 'tail', 'musttail', 'notail',
}

_ALIGN_RE = re.compile(r'\b(align|dereferenceable)\s*\(?\d*\)?')
_CAPTURES_RE = re.compile(r'captures\([^)]*\)')
_RANGE_RE = re.compile(r'range\([^)]*\)')

TYPE_RE = re.compile(
    r'^\s*(ptr|void|double|float|half|i\d+|%[\w\.\$]+|\{[^}]*\}|\[[^\]]*\]|<[^>]*>)\s*(\**)'
)

DEF_RE = re.compile(r'^(define|declare)\b.*?@([\w\.\$]+)\s*\(')
CALL_RE = re.compile(r'\bcall\b.*?@([\w\.\$]+)\s*\(')

# The `c` must not be the tail of an identifier: `@"Foo.alloc"` ends in `c`,
# and without the lookbehind this matches from that `c` through the NEXT
# quoted operand, deleting a real argument. Found in review; latent only
# because no corpus currently contains a quoted identifier.
_CSTR_RE = re.compile(r'(?<![\w$.])c"(?:[^"\\]|\\.)*"')
_MDSTR_RE = re.compile(r'!"(?:[^"\\]|\\.)*"')


def strip_ir_noise(line):
    """Remove the three places `.ll` text can *look* like an instruction.

    All three are real false positives on a threshold-0 gate, and all three
    were reproduced against this scanner:

        @.s = private constant [24 x i8] c"  %x = call i64 @f(ptr)\\00"
        ; %z = call i64 @f()
        !0 = !{!"  %x = call i64 @f()"}

    The first is a string constant whose payload happens to contain IR, the
    second an ordinary comment, the third a metadata string. Any of them
    invents a call site against a real `declare`, which fails the build on
    innocent code. That is the same failure class as the `/* */` block comment
    that broke check_field_getter, recorded in NEXT_SESSION.md.

    The metadata case is not hypothetical for long: TBAA emission is written
    but not yet switched on, and `--emit-debug` already produces `!DI*` nodes.

    Handled in this order:
      1. blank the payload of every `c"..."` string constant and `!"..."`
         metadata string;
      2. truncate at the first `;` that is not inside a quoted identifier
         (LLVM permits `@"Type.Void"` / `%"my var"`, so quote state matters --
         a naive `line.split(';')[0]` would corrupt those).
    """
    line = _CSTR_RE.sub('c""', line)
    line = _MDSTR_RE.sub('!""', line)
    out, inq, esc = [], False, False
    for ch in line:
        if esc:
            esc = False
        elif ch == '\\' and inq:
            esc = True
        elif ch == '"':
            inq = not inq
        elif ch == ';' and not inq:
            break
        out.append(ch)
    return ''.join(out)


def strip_attrs(p):
    p = _ALIGN_RE.sub(' ', p)
    p = _CAPTURES_RE.sub(' ', p)
    p = _RANGE_RE.sub(' ', p)
    return ' '.join(t for t in p.split() if t not in ATTRS)


def basety(p):
    m = TYPE_RE.match(strip_attrs(p))
    return (m.group(1) + m.group(2)).strip() if m else None


def split_top(s):
    """Split on commas that are not nested inside <>, [], {} or ()."""
    out, depth, cur = [], 0, ''
    for ch in s:
        if ch in '<[{(':
            depth += 1
        elif ch in '>]})':
            depth -= 1
        if ch == ',' and depth == 0:
            out.append(cur)
            cur = ''
        else:
            cur += ch
    if cur.strip():
        out.append(cur)
    return out


def paren_span(line, open_idx):
    depth, j = 0, open_idx
    while j < len(line):
        if line[j] == '(':
            depth += 1
        elif line[j] == ')':
            depth -= 1
            if depth == 0:
                return line[open_idx + 1:j]
        j += 1
    return ''


def scan_module(path):
    """Yield (callee, param_index, declared_ty, passed_ty, callee_kind)."""
    with open(path, errors='ignore') as fh:
        lines = [strip_ir_noise(ln) for ln in fh]
    sig = {}
    for line in lines:
        m = DEF_RE.match(line)
        if not m:
            continue
        kind, name = m.group(1), m.group(2)
        ps = paren_span(line, line.find('(', line.find('@' + name)))
        tys = [basety(x) for x in split_top(ps)
               if x.strip() and x.strip() != '...']
        if name not in sig or (kind == 'define' and sig[name][0] == 'declare'):
            sig[name] = (kind, tys)
    for line in lines:
        m = CALL_RE.search(line)
        if not m:
            continue
        name = m.group(1)
        if name not in sig:
            continue
        atys = [basety(x) for x in split_top(paren_span(line, m.end() - 1))
                if x.strip()]
        kind, ptys = sig[name]
        for i, (a, p) in enumerate(zip(atys, ptys)):
            if a and p and a != p:
                yield (name, i, p, a, kind)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--glob', action='append', required=True,
                    help='glob of .ll files to scan (repeatable)')
    ap.add_argument('--max', type=int, default=0,
                    help='fail if the mismatch count exceeds this threshold')
    ap.add_argument('--top', type=int, default=25,
                    help='how many families to print (0 = all)')
    ap.add_argument('--quiet', action='store_true',
                    help='print only the total')
    args = ap.parse_args(argv)

    files = []
    for g in args.glob:
        files.extend(glob.glob(g))
    files = sorted(set(files))
    if not files:
        print('check_call_abi: no .ll files matched %s' % args.glob,
              file=sys.stderr)
        return 2

    mismatch = collections.Counter()
    bykind = collections.Counter()
    permod = collections.Counter()
    for f in files:
        for rec in scan_module(f):
            mismatch[rec] += 1
            bykind[rec[4]] += 1
            permod[os.path.basename(f)] += 1

    total = sum(mismatch.values())
    print('modules scanned: %d' % len(files))
    print('TOTAL intra-module mismatches: %d' % total)
    if not args.quiet:
        print('by callee kind: %s' % dict(bykind))
        if total:
            print('\ntop families:')
            fams = mismatch.most_common(args.top if args.top else None)
            for (name, i, p, a, kind), c in fams:
                print('  %5d  %s p%d: declared=%-8s passed=%-8s [%s]'
                      % (c, name, i, p, a, kind))
            print('\ntop modules:')
            for mod, c in permod.most_common(args.top if args.top else None):
                print('  %5d  %s' % (c, mod))

    if total > args.max:
        print('\nFAIL: %d mismatches exceeds threshold %d' % (total, args.max),
              file=sys.stderr)
        return 1
    if total < args.max:
        print('\nNOTE: %d mismatches is below threshold %d — ratchet it down.'
              % (total, args.max))
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Detect field reads that go through the WRONG struct's accessor (H-S2-011).

When velac1 lowers `r.field` it needs the static type of `r`. If the value came
from a call to a function defined *later in the same file*, that type is not yet
known, and `codegen_field` in bootstrap/stage2/bridge/codegen/expr_compound.vl
falls back to a name-based search: it scans the struct registry for *any* struct
that has a field of that name whose `T.__field_get_<field>` accessor has already
been emitted, preferring the one with the fewest fields, and calls that. If no
struct supplies the name it returns the receiver pointer unchanged.

Accessors are emitted by `codegen_struct_decl` in file order, so the winner
depends purely on source layout. Two things go wrong:

  1. a *different* struct's accessor is used -- it GEPs its own field index into
     its own LLVM struct type, so the read either returns a different field or
     runs off the end of the allocation (mir/analysis.vl read bytes 16..32 of a
     16-byte malloc this way);
  2. no struct supplies the name, so the receiver *pointer* is returned as if it
     were the field value (`if r.esc_changed` became `trunc <ptr> to i1`).

This script catches (1). For every `%r = call @f(..)` in a `define`, followed by
`@S.__field_get_k(%r)` in the same function, it flags any case where `f`'s
source-declared return type is a struct and is not `S`. Case (2) is not
*reliably* detectable from the IR -- a receiver pointer and a field value are
both `i64` -- so it is not covered here; the guard against it is keeping
declarations above their uses. One subset of it *is* mechanically visible:
`trunc i64 %<result of a struct-returning call> to i1` is a bool field read of
a value that was never narrowed, which is exactly the pattern used by hand to
find the structurally-dead escape fixed point in mir/escape.vl. Bool fields are
the highest-value half of mode 2, so that subset is a filed follow-up under
TD-FIELD-01 rather than an impossibility.

A finding is NOT presumed benign. Two of the nine sites found on the first run
(the `gen`/`kill` pair in mir/analysis.vl) were a live heap over-read: the read
went 16 bytes past a 16-byte allocation and made the liveness sets garbage for
every basic block. The remaining seven were benign only by coincidence -- the
wrong struct happened to place that field at the same index -- and that
coincidence breaks silently the moment either struct gains or reorders a field.
Triage every finding as a real bug until the two field indices are shown equal.

COVERAGE -- read this before treating a pass as an invariant
------------------------------------------------------------
This gate compares roughly **2%** of the field reads in the tree, so a pass is
evidence, not proof. Measured over `compiler_ll` + `src/`: 5,471 `__field_get_`
call sites exist; 979 have a receiver that came from a tracked `%r = call`; 111
(2.0%) are actually compared. The rest are dropped because

  * the receiver is not the result of a call at all -- a load, a parameter, a
    phi (4,497 sites, the large majority; closing this needs real def-use
    tracking, not a per-function `%r = call` map);
  * the callee's declared return type cannot be found in the source list (868
    sites, every one of them a mangled `Type.method`);
  * the name resolves to more than one declared return type across the tree, so
    it is skipped rather than guessed.

The per-run `getter sites:` line prints this breakdown, so the real coverage is
never hidden behind the much larger `modules scanned` figure. Keep the gate --
it is cheap and it found nine real sites -- but do not cite it as a general
invariant.

Method returns are keyed both ways: `fn m` inside `impl T { .. }` /
`struct T { .. }` registers under `T.m` as well as the bare `m`. That is what
lifted the comparable set from 60 sites (1.1%, bare names only) to 111, with
**0** additional findings -- so the extra key is sound as well as useful.

Exit status is 1 when the finding count exceeds --max, so this can be wired as a
ratcheting Bazel test target. The invariant is 0. See docs/stage2/TECH_DEBT.md
TD-FIELD-01 and .agents/knowledge/patterns/velac2-source-hazards.md H-S2-011
(and H-S2-003, the adjacent field-access discipline rule).
"""

import argparse
import collections
import glob
import importlib.util
import os
import re
import sys


# The lexical masker is shared with check_struct_lit.py; see
# scripts/vela_source_mask.py. Both gates are threshold-0 and both recognise
# declarations with line regexes, so both must run over masked text: an
# indented `pub fn` inside a `/* */` block comment matches `SRC_FN_RE` and, if
# it is the only signature for that bare name, silently supplies a wrong return
# type to a threshold-0 gate.
#
# SINCE TD-OPT-05u THERE IS A THIRD CALLER AND IT READS THE BUFFER THE OTHER WAY
# ROUND. `scripts/vela_rt_registrations._account_for_every_token` asserts the
# COMPLEMENT of a match over the masked text -- every live `register_rt_*` token
# is a matched registration or a helper definition, anything else raises -- so a
# token inside a wrongly-blanked span is not unaccounted, it does not EXIST:
# fail-**OPEN** there, where it is merely a lost finding here. THREE of that task's
# nine fail-open holes were in the masker for exactly that reason, and the third
# was found by that oracle rather than by a reader. Its docstring
# is canonical: the axis is whether its literal END POSITION is the lexer's, in
# EITHER direction, and //bootstrap/tests:mask_lexer_oracle checks that against
# the real lexer instead of by hand.
#
# Loaded by path so it works from any working
# directory and from a Bazel runfiles tree.
def _load_mask():
    here = os.path.dirname(os.path.abspath(__file__))
    src = os.path.join(here, 'vela_source_mask.py')
    spec = importlib.util.spec_from_file_location('vela_source_mask', src)
    if spec is None or spec.loader is None:
        raise SystemExit('cannot load the shared masker from %s' % src)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


mask_code = _load_mask().mask_code

SRC_FN_RE = re.compile(r'^\s*(?:pub\s+)?fn\s+(\w+)\s*\(')
SRC_STRUCT_RE = re.compile(r'^\s*(?:pub\s+)?struct\s+(\w+)\s*\{')
# `impl T {`, `impl T<..> {` and `impl Trait for T {`: the owner of any `fn`
# declared inside is `T`, which is how velac mangles the symbol.
SRC_IMPL_RE = re.compile(
    r'^\s*impl\s+(?:\w+(?:<[^<>]*>)?\s+for\s+)?(\w+)(?:<[^<>]*>)?\s*\{')

DEFINE_RE = re.compile(r'^define\b.*?@([\w\.\$]+)\s*\(')
ASSIGN_CALL_RE = re.compile(
    r'^\s*(%[\w\.]+)\s*=\s*(?:tail\s+|musttail\s+)?call\s+\S+\s+@([\w\.\$]+)\s*\(')
GETTER_RE = re.compile(
    r'call\s+\S+\s+@(\w+)\.__field_get_(\w+)\s*\(\s*\S+\s+(%[\w\.]+)\s*\)')

# How many signature continuation lines to join for a multi-line `fn`. This is
# only a safety net now: `join_signature` terminates on the real end of the
# signature (a `{`, a balanced parameter list, a blank line, or the next
# `fn`/`struct`), so the cap can be generous. It has to be: the widest
# one-parameter-per-line signature in the tree, `run_mod_build`, is 12 lines,
# and at the old cap of 8 it was dropped -- losing a real `ModBuildResult`
# return type rather than fabricating one, but losing it all the same.
SIG_LINES = 24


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


def _paren_balance(s):
    d = 0
    for c in s:
        if c == '(':
            d += 1
        elif c == ')':
            d -= 1
    return d


def join_signature(lines, i):
    """Join the `fn` signature starting at `lines[i]`, or None if unparseable.

    A signature may be wrapped inside its parameter list, so continuation lines
    have to be joined -- but the loop MUST have a terminator for a brace-less
    *declaration* (`fn f(v: i64) u64`, of which there are several: shims
    implemented in .ll). Extending until the next `{` walked into the following
    function and then read *its* return type as if it were this one's: over the
    src+bridge list that fabricated 686 return types, 18 of which parsed as a
    real struct name. Straight into a threshold-0 gate.

    So the join stops at the first of:
      * a `{` (the body opens: the signature is complete);
      * a balanced parameter list with nothing dangling (a declaration);
      * a blank line, another `fn`, or a `struct` (we have overrun);
      * SIG_LINES continuation lines.

    A signature whose return type sits on a line after a *closed* `)` is
    therefore read as returning void. That is deliberate: recording no return
    type skips the callee, whereas guessing one can break the build. No such
    formatting exists in the tree.
    """
    sig, j = lines[i].rstrip(), i
    while True:
        if '{' in sig:
            break
        if _paren_balance(sig) <= 0 and not sig.endswith((',', '(')):
            break                      # brace-less declaration: complete
        if j - i >= SIG_LINES or j + 1 >= len(lines):
            return None
        nxt = lines[j + 1]
        if not nxt.strip() or SRC_FN_RE.match(nxt) or SRC_STRUCT_RE.match(nxt):
            return None                # overran the signature
        j += 1
        sig += ' ' + nxt.strip()
    head = sig[:sig.index('{')] if '{' in sig else sig
    if ')' not in head:
        return None
    return head


def source_facts(paths):
    """(fn name -> set of declared return type names, set of struct names).

    Keys are the bare `fn` name and, for a `fn` inside `impl T {` / `struct T {`,
    also `T.m` -- velac mangles methods that way, and 883 of the getter sites in
    `compiler_ll` call a mangled name, so a bare-name-only table cannot see any
    of them. The `T.m` key recovers 15 of those 883; the remaining 868 are
    `List.*` / `Map.*` builtins and other callees with no `.vl` declaration to
    read a return type from, which is why the skip counter reports 868 and not
    883.

    A name that resolves to more than one return type across the tree is kept as
    a set and skipped by the scanner, so an overloaded name can never produce a
    false positive.

    Runs over *masked* source (see `mask_code`), so a `fn` or `struct` inside a
    comment or a string is invisible here exactly as it is to the compiler.
    """
    rets = collections.defaultdict(set)
    structs = set()
    for path in collect_vl(paths):
        with open(path, errors='replace') as fh:
            lines = mask_code(fh.read()).split('\n')
        # Owner of the innermost enclosing `impl`/`struct` body, by brace depth,
        # so a `fn` nested in a function body is not attributed to the type.
        owners = []
        depth = 0
        for i, line in enumerate(lines):
            ms = SRC_STRUCT_RE.match(line)
            if ms:
                structs.add(ms.group(1))
            mi = SRC_IMPL_RE.match(line)
            owner = None
            if ms:
                owner = ms.group(1)
            elif mi:
                owner = mi.group(1)
            m = SRC_FN_RE.match(line)
            if m:
                head = join_signature(lines, i)
                if head is not None:
                    # Everything after the parameter list's closing paren is
                    # the declared return type (empty for a void function).
                    ret = head[head.rindex(')') + 1:].strip()
                    ret = ret.split('<')[0].strip().lstrip('&')
                    ret = ret.replace('mut ', '').strip()
                    if ret:
                        rets[m.group(1)].add(ret)
                        if owners and owners[-1][1] == depth:
                            rets['%s.%s' % (owners[-1][0], m.group(1))].add(ret)
            if owner is not None:
                owners.append((owner, depth + 1))
            depth += line.count('{') - line.count('}')
            while owners and owners[-1][1] > depth:
                owners.pop()
    return rets, structs


def scan_module(path, rets, structs, cov):
    """Yield (module, enclosing fn, callee, declared ret struct, getter struct, field).

    `cov` is a Counter of coverage classes, so the fraction of getter sites this
    gate actually compares is reported rather than implied. See COVERAGE in the
    module docstring: it is ~2%, and every `continue` below is a site the
    gate is blind to.
    """
    fn = None
    origin = {}
    with open(path, errors='ignore') as fh:
        for line in fh:
            d = DEFINE_RE.match(line)
            if d:
                # Registers are function-scoped, so the origin map resets here.
                fn, origin = d.group(1), {}
                continue
            a = ASSIGN_CALL_RE.match(line)
            if a:
                origin[a.group(1)] = a.group(2)
            for g in GETTER_RE.finditer(line):
                getter_struct, field, reg = g.group(1), g.group(2), g.group(3)
                cov['total'] += 1
                callee = origin.get(reg)
                if callee is None:
                    cov['receiver not from a call'] += 1
                    continue
                declared = rets.get(callee)
                if not declared:
                    cov['callee return type not found in source'] += 1
                    if '.' in callee:
                        cov['  ... of those, a mangled Type.method'] += 1
                    continue
                if len(declared) != 1:
                    cov['overloaded name (>1 declared return type)'] += 1
                    continue          # stay silent: cannot pick one soundly
                ret = next(iter(declared))
                if ret not in structs:
                    cov['callee does not return a struct'] += 1
                    continue
                cov['compared'] += 1
                if ret != getter_struct:
                    yield (os.path.basename(path), fn, callee, ret,
                           getter_struct, field)


def main(argv=None):
    ap = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--glob', action='append', default=[],
                    help='glob of .ll files to scan (repeatable)')
    ap.add_argument('--ll-list', default=None,
                    help='file with one .ll path per line, added to --glob. '
                         'Preferred over --glob from Bazel: the runfiles paths '
                         'are already known, so nothing has to be staged into '
                         'a scratch directory under a name the findings then '
                         'report.')
    ap.add_argument('--src', action='append', default=[],
                    help='.vl root providing declared return types (repeatable)')
    ap.add_argument('--src-list', default=None,
                    help='file with one .vl path per line, added to --src')
    ap.add_argument('--max', type=int, default=0,
                    help='fail if the finding count exceeds this threshold')
    ap.add_argument('--top', type=int, default=25,
                    help='how many findings to print (0 = all)')
    ap.add_argument('--quiet', action='store_true',
                    help='print only the total')
    args = ap.parse_args(argv)

    if not args.glob and not args.ll_list:
        ap.error('at least one of --glob / --ll-list is required')
    files = []
    for g in args.glob:
        files.extend(glob.glob(g))
    if args.ll_list:
        with open(args.ll_list) as fh:
            files.extend(p.strip() for p in fh if p.strip())
    files = sorted(set(files))
    if not files:
        print('check_field_getter: no .ll files matched %s'
              % (args.glob or args.ll_list), file=sys.stderr)
        return 2

    srcs = list(args.src)
    if args.src_list:
        with open(args.src_list) as fh:
            srcs.extend(p.strip() for p in fh if p.strip())
    if not srcs:
        ap.error('at least one of --src / --src-list is required')
    rets, structs = source_facts(srcs)
    if not structs:
        print('check_field_getter: no struct declarations found under %s'
              % srcs, file=sys.stderr)
        return 2

    findings = []
    permod = collections.Counter()
    cov = collections.Counter()
    for f in files:
        for rec in scan_module(f, rets, structs, cov):
            findings.append(rec)
            permod[rec[0]] += 1

    total = len(findings)
    print('modules scanned: %d   fns with a known struct return: %d'
          % (len(files), sum(1 for v in rets.values()
                             if len(v) == 1 and next(iter(v)) in structs)))
    # Report real coverage, not just the scan size: this gate compares ~2% of
    # the getter sites in the tree, so a pass is evidence and not proof. See
    # COVERAGE in the module docstring.
    n_total, n_cmp = cov['total'], cov['compared']
    pct = (100.0 * n_cmp / n_total) if n_total else 0.0
    print('getter sites: %d total / %d compared (%.1f%%) / %d skipped'
          % (n_total, n_cmp, pct, n_total - n_cmp))
    for why, n in sorted(cov.items()):
        if why in ('total', 'compared'):
            continue
        print('    skipped: %-45s %d' % (why, n))
    print('TOTAL wrong-getter field reads: %d' % total)
    if total and not args.quiet:
        cap = args.top if args.top else None
        print('\nfindings (a call\'s result read through another struct\'s '
              'accessor -- move the callee, or the struct it returns, above '
              'the use, or call the accessor explicitly):')
        for (mod, fn, callee, ret, got, field) in findings[:cap]:
            print('  %s\n      in @%s: %s() -> %s, but read via '
                  '%s.__field_get_%s' % (mod, fn, callee, ret, got, field))
        if cap and total > cap:
            print('  ... %d more (raise --top)' % (total - cap))
        print('\ntop modules:')
        for mod, c in permod.most_common(cap):
            print('  %5d  %s' % (c, mod))

    if total > args.max:
        print('\nFAIL: %d wrong-getter field reads exceeds threshold %d'
              % (total, args.max), file=sys.stderr)
        return 1
    if total < args.max:
        print('\nNOTE: %d findings is below threshold %d — ratchet it down.'
              % (total, args.max))
    return 0


if __name__ == '__main__':
    sys.exit(main())

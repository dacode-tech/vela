#!/usr/bin/env python3
"""Detect cross-module struct literals that would auto-register a bad layout.

`CodegenCtx` is created per *source file* (`codegen_file()` in
`bootstrap/stage2/src/codegen/codegen_helpers.vl`) and `compiler_ll` ships
`emit_meta = False`, so no `.vlmeta` manifest is loaded. A struct declared in
another file is therefore never registered from its declaration: codegen
*guesses* the layout from the first struct literal it happens to see in the
file being compiled (`codegen_struct_lit` in
`bootstrap/stage2/src/codegen/expr_compound.vl`), assigning
`field index = literal position` and sizing the `malloc` to the literal's
field count.

The declaring module's `T.__field_get_f` / `T.__field_set_f` accessors GEP the
*declared* index of the *declared* type, so any disagreement between the
literal and the declaration is a silent miscompile:

  1. omitting a declared field  -> undersized malloc; the declaring module's
     accessor reads/writes past the allocation (TD-STRUCT-01, the `&mut`
     `UnaryExpr.is_mut` bug), and a later literal in the same file that *does*
     name the omitted field gets index -1;
  2. listing the common fields out of declaration order -> every index after
     the first divergence is wrong, so reads return a different field;
  3. naming a field that the declaration does not have -> index -1.

This checker flags all three. It is a ratchet: `--max N` (default 0) is the
tolerated violation count and the exit status is 1 when it is exceeded, so it
can be wired as a Bazel test target. See docs/stage2/TECH_DEBT.md
TD-STRUCT-01 and .agents/knowledge/patterns/velac2-source-hazards.md.

LOAD-BEARING PREMISE for the same-file exemption
------------------------------------------------
`pick_decl` exempts a literal whose struct is declared in the *same* file,
because the declaration is guaranteed to be registered before any literal in
that file is lowered. That is only true because `codegen_file` runs a
dedicated pre-pass: Pass 1g (`codegen_helpers.vl:127-135`) walks every
`Decl.Struct` and calls `pre_register_struct_fields` *before* Pass 2 lowers
any expression, so same-file layouts are always complete and correctly
ordered no matter where in the file the declaration sits. No file under
`bootstrap/stage2/bridge/` overrides `codegen_helpers.vl`, so the bridge
inherits the same pre-pass. If that pre-pass is ever removed or made
order-dependent, this checker's same-file exemption becomes unsound and every
same-file literal must be checked too.

Note that Pass 1g populates the *field registry* only; it does not emit the
`T.__field_get_f` accessor functions, which are emitted by
`codegen_struct_decl` in Pass 2 in file order. That distinction is what makes
H-S2-011 (wrong-getter / receiver-pointer field access) position-dependent
even though struct *literals* are not. See
.agents/knowledge/patterns/velac2-source-hazards.md.

FAIL-CLOSED POLICY
------------------
Every construct this checker cannot parse is counted, printed *and counted
toward the exit status*, never silently skipped. Each one exempts real
literals from checking: a struct whose body yields no fields exempts *every*
literal of that struct via the `if not declared` guard, an unclosed literal
exempts itself, and so on -- so a skip that cannot fail the gate turns the
ratchet into a no-op on exactly the code it was meant to cover.

`--max` therefore covers real violations plus ambiguous duplicate-name
resolutions. `--max-unparsed` (also 0) covers the unparsed-construct classes.
Relying on the counters merely being *printed* was not enough: `.bazelrc`
sets `test --test_output=errors`, so on PASS the only consumer that matters
never shows the log.

`return-type positions (not literals)` is the one class that does NOT feed
the exit status: it is a correctly-classified non-literal (788 of them), not
an exemption, so it is reported as informational noise.
"""

import argparse
import collections
import importlib.util
import os
import re
import sys

# The lexical masker is shared with check_field_getter.py; see
# scripts/vela_source_mask.py. Loaded by path rather than by `import` so that
# it works identically when run from the repo root, from another directory, and
# from a Bazel runfiles tree (where both files sit side by side under
# `scripts/`), and when this file is itself loaded by path from the self-test.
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

STRUCT_RE = re.compile(r'^\s*(?:pub\s+)?struct\s+(\w+)\s*\{')
FN_RE = re.compile(r'^\s*(?:pub\s+)?fn\s')
# A field declaration inside a struct body: `name:` at the start of the field,
# i.e. at start-of-line/segment or after whitespace. No indentation width is
# required (a tab- or 2-space-indented struct must not parse as field-less),
# and several fields may share one line (`struct Q { x: u64  y: u64 }`).
FIELD_RE = re.compile(r'(?:^|\s)(?:pub\s+)?(\w+)\s*:')
# `Name{` or `Name<...>{`. Explicitly-parameterised literals must be seen too,
# otherwise every `Foo<T>{ .. }` is exempt.
LIT_RE = re.compile(r'\b([A-Z]\w*)\s*(<[^<>{}]*>)?\s*\{')
KEY_RE = re.compile(r'\s*(\w+)\s*:')

# `Name {` in these positions opens a declaration body, not a literal. The
# optional `<..>` covers `impl<T> Wrapper<T> {`, where the keyword is not
# adjacent to the name. `impl Trait for S {` needs its own alternative for the
# same reason -- without it the *trait* name is skipped and the *struct* name
# matches `LIT_RE`, yielding a keyless "literal" (12 such headers in
# src + bridge, 2 of which name a struct the checker knows).
NOT_A_LITERAL = re.compile(
    r'\b(?:struct|enum|trait|impl|union)(?:\s*<[^<>]*>)?\s+$'
    r'|\bimpl\b.*\bfor\s+$')
# `fn f(..) LivenessInfo {` / `fn f(..) List<string> {` is a return type
# followed by the function body, not a literal. The return type always sits
# directly after the closing `)` of the parameter list, possibly on a
# continuation line of a multi-line signature, so both tests are needed.
RET_TY_BEFORE = re.compile(r'(?:\)|->)\s*$')

# How many following lines a single literal may span. The largest literal in
# the tree is the ~100-field `CodegenCtx{` in codegen.vl, so this must clear
# it; anything beyond is counted and printed rather than silently skipped.
LIT_SPAN = 200

# A generic type argument list, e.g. `Map<string, Type>` or `List<u64>`. The
# `<` must be *adjacent* to the head identifier: that is what distinguishes a
# generic head (`Map<`, `alloc<`) from a comparison (`a < b`), and it matters
# because the only thing this is used for is blanking commas, so a mis-detected
# span with no comma in it is a harmless no-op.
GENERIC_HEAD = re.compile(r'\w<')
GENERIC_BODY_OK = re.compile(r'^[\w\s,&\[\]<>]*$')

# Skip classes. Every one of these EXEMPTS A REAL LITERAL from checking, so all
# three feed the exit status via `--max-unparsed` (see FAIL-CLOSED POLICY).
UNCLOSED = 'literals unclosed within LIT_SPAN=%d' % LIT_SPAN
UNPARSEABLE = 'literals with an unparseable field list'
NO_FIELDS = 'literals of a struct with no declared fields'
# The one class that does not exempt anything: a correctly-classified
# non-literal. Informational only.
RET_TY_SKIP = 'return-type positions (not literals)'


def collect_files(paths):
    out = []
    for p in paths:
        if os.path.isdir(p):
            for root, _dirs, names in os.walk(p):
                for n in names:
                    if n.endswith('.vl'):
                        out.append(os.path.join(root, n))
        elif p.endswith('.vl'):
            out.append(p)
    return sorted(set(out))


def brace_span(buf, start):
    """Index of the `}` closing the group opening at buf[start], or None.

    `buf` must already be masked, so no string/char/comment awareness is
    needed here.
    """
    depth, off = 0, start
    while off < len(buf):
        c = buf[off]
        if c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
            if depth == 0:
                return off
        off += 1
    return None


def blank_generic_commas(body):
    """Blank commas inside generic type argument lists, preserving length.

    `types: Map<string, Type>.new(),` otherwise splits at the comma inside
    `Map<string, Type>`, producing a chunk (` Type>.new()`) that does not look
    like `name:`. That makes the whole literal unparseable and skips it, which
    is a false negative on `Checker{` in checker/checker.vl today and on any
    cross-module literal holding a two-parameter generic.
    """
    out = list(body)
    for m in GENERIC_HEAD.finditer(body):
        start = m.end() - 1          # index of '<'
        d, j = 0, start
        while j < len(body):
            c = body[j]
            if c == '<':
                d += 1
            elif c == '>':
                d -= 1
                if d == 0:
                    break
            elif c in '{}();\n':
                j = len(body)        # not a type list; bail out
                break
            j += 1
        if j >= len(body) or d != 0:
            continue
        if not GENERIC_BODY_OK.match(body[start + 1:j]):
            continue
        for k in range(start + 1, j):
            if out[k] == ',':
                out[k] = ' '
    return ''.join(out)


def split_top(body):
    """Split a masked literal/struct body on commas at bracket depth 0."""
    body = blank_generic_commas(body)
    d, tok, parts = 0, '', []
    for c in body:
        if c in '{[(':
            d += 1
        elif c in '}])':
            d -= 1
        elif c == ',' and d == 0:
            parts.append(tok)
            tok = ''
            continue
        tok += c
    parts.append(tok)
    return parts


def parse_fields(body):
    """Declared field names, in order, from a masked struct body.

    Handles both the one-field-per-line form and the single-line form
    (`struct Q { x: u64  y: u64 }`). Only depth-0 positions of `body` count,
    so `f: fn(a: u64) u64` contributes `f` and not `a`, and a nested brace
    group contributes nothing.
    """
    # Bracket depth of every column, tracked across the whole body so that a
    # nested multi-line group cannot leak its contents in as fields.
    # Only `{}[]()` are tracked. `<`/`>` must NOT be, because struct bodies may
    # contain methods (`pub fn new(..)` inside `struct Lexer`) whose bodies are
    # full of `<` / `>` comparisons; treating those as brackets desynchronises
    # the depth and leaks method locals in as fields. Generic type arguments
    # never contain a `name:` pair, so `<>` needs no tracking here.
    depth, col_depth = 0, []
    for c in body:
        if c in '{[(':
            col_depth.append(depth)
            depth += 1
        elif c in '}])':
            depth -= 1
            col_depth.append(depth)
        else:
            col_depth.append(depth)

    fields, base = [], 0
    for seg in body.split('\n'):
        if not FN_RE.match(seg):
            for m in FIELD_RE.finditer(seg):
                if col_depth[base + m.start(1)] == 0:
                    fields.append(m.group(1))
        base += len(seg) + 1
    return fields


def line_index(mlines):
    """(full masked text, [offset of each line start], [line no of each offset])."""
    full = '\n'.join(mlines)
    starts, off = [], 0
    for ln in mlines:
        starts.append(off)
        off += len(ln) + 1
    return full, starts


def line_of(starts, off):
    """1-based line number containing byte offset `off`."""
    lo, hi = 0, len(starts) - 1
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if starts[mid] <= off:
            lo = mid
        else:
            hi = mid - 1
    return lo + 1


def parse_decls(files, masked_of):
    """name -> [(file, line, [declared field names in declaration order])].

    Also returns the list of declarations whose body was non-empty but yielded
    no fields: those are parse failures, and because `scan` skips any struct
    with no declared fields they would silently exempt every literal of that
    struct. An genuinely empty `struct Unit {}` is not a parse failure.
    """
    decls = collections.defaultdict(list)
    unparsed = []
    for path in files:
        mlines = masked_of[path]
        # Struct declarations are NOT windowed: `CodegenCtx` alone is ~100
        # fields, and a windowed scan would fail to parse it and thereby
        # exempt every one of its literals.
        full, starts = line_index(mlines)
        i = 0
        while i < len(mlines):
            m = STRUCT_RE.match(mlines[i])
            if not m:
                i += 1
                continue
            open_at = starts[i] + m.end() - 1
            end = brace_span(full, open_at)
            if end is None:
                unparsed.append((path, i + 1, m.group(1), 'body never closes'))
                i += 1
                continue
            body = full[open_at + 1:end]
            fields = parse_fields(body)
            if not fields and body.strip():
                unparsed.append((path, i + 1, m.group(1),
                                 'body did not parse as fields'))
            decls[m.group(1)].append((path, i + 1, fields))
            i = line_of(starts, end)
    return decls, unparsed


def literal_keys(buf, start, end):
    """Field keys of the brace group buf[start] .. buf[end].

    Returns (keys, well_formed).

    `well_formed` is False when some top-level chunk did not look like
    `name:`. That happens when a value contained an unbracketed comma, so the
    chunk list is a *subset* of the real keys: a real key was consumed into a
    neighbouring chunk and dropped. Every check that can be fooled by a
    missing key is therefore gated on `well_formed`:

      * `unknown-field` needs the key list to be exactly the literal's keys;
      * `missing-field` needs it to be complete, otherwise a key that was
        merged into another chunk looks omitted -- a false positive on a
        threshold-0 gate;
      * `field-order` needs both.

    So `well_formed=False` disables all three and the literal is counted as
    unparsed instead of silently ignored. (The previous docstring claimed the
    list was a superset and that `missing-field` was the safe check; both
    halves were backwards.)
    """
    keys, well_formed = [], True
    for p in split_top(buf[start + 1:end]):
        if not p.strip():
            continue
        km = KEY_RE.match(p)
        if km:
            keys.append(km.group(1))
        else:
            well_formed = False
    return keys, well_formed


def pick_decl(cands, path):
    """Resolve a struct name to one declaration.

    Hazard resolution is per *file*: a declaration in the same file as the
    literal registers the full layout before any literal is codegen'd (see the
    load-bearing premise in the module docstring), so it is safe. Duplicate
    struct names prefer the same-file declaration.
    Returns (decl, same_file, ambiguous).
    """
    local = [d for d in cands if d[0] == path]
    if local:
        return local[0], True, False
    if len(cands) == 1:
        return cands[0], False, False
    layouts = set(tuple(d[2]) for d in cands)
    # Several foreign declarations with the same layout are indistinguishable
    # but harmless. Differing layouts are unresolvable statically.
    return cands[0], False, len(layouts) > 1


def order_ok(declared, keys):
    """True when keys, restricted to declared fields, follow declaration order."""
    seen = [k for k in keys if k in declared]
    return seen == sorted(seen, key=declared.index)


def scan(files, masked_of, decls):
    violations = []
    ambiguous = []
    skipped = collections.Counter()
    generic = 0
    for path in files:
        mlines = masked_of[path]
        full, starts = line_index(mlines)
        for lineno, line in enumerate(mlines, 1):
            if STRUCT_RE.match(line):
                continue
            for m in LIT_RE.finditer(line):
                name = m.group(1)
                if name not in decls:
                    continue
                before = line[:m.start()]
                if NOT_A_LITERAL.search(before):
                    continue
                if FN_RE.match(line) or RET_TY_BEFORE.search(before):
                    # A function's declared return type, not a literal. The
                    # body that follows is not a field list, so it must be
                    # skipped before the span/well-formedness accounting or
                    # every non-trivial function shows up as an unparsed
                    # literal.
                    skipped[RET_TY_SKIP] += 1
                    continue
                open_at = starts[lineno - 1] + m.end() - 1
                close_at = brace_span(full, open_at)
                if close_at is None or \
                        line_of(starts, close_at) - lineno > LIT_SPAN:
                    skipped[UNCLOSED] += 1
                    print('  NOTE: %s:%d  %s{ does not close within %d lines'
                          % (path, lineno, name, LIT_SPAN))
                    continue
                keys, well_formed = literal_keys(full, open_at, close_at)
                if not well_formed:
                    # Some top-level chunk did not look like `name:`, so the
                    # key list is a *subset* of the real keys (a value held an
                    # unbracketed comma) or this is not a literal at all. No
                    # check is sound either way.
                    skipped[UNPARSEABLE] += 1
                    print('  NOTE: %s:%d  %s{ field list did not parse (bare '
                          'comma in a value, or not a literal); keys not '
                          'recoverable' % (path, lineno, name))
                    continue
                # `keys == []` is NOT skipped. A foreign literal that names no
                # field at all registers a zero-field layout, which is the
                # worst case this gate exists for: the malloc is sized 0 and
                # *every* access the declaring module makes runs off the end.
                # It falls through to the `missing` check below with
                # `missing == declared`. (`well_formed` above guarantees the
                # brace body really was empty rather than unparsed.)
                if m.group(2):
                    generic += 1
                decl, same_file, amb = pick_decl(decls[name], path)
                if amb:
                    ambiguous.append((path, lineno, name,
                                      [d[0] for d in decls[name]]))
                    continue
                declared = decl[2]
                if not declared:
                    # parse_decls already reported this as unparsed unless the
                    # struct really is empty, in which case any key is unknown.
                    skipped[NO_FIELDS] += 1
                    print('  NOTE: %s:%d  %s{ -- declaration at %s:%d has no '
                          'parsed fields' % (path, lineno, name,
                                             decl[0], decl[1]))
                    continue
                origin = '%s:%d' % (decl[0], decl[1])
                # 3. field named by the literal but absent from the declaration
                unknown = [k for k in keys if k not in declared]
                if unknown:
                    violations.append(('unknown-field', path, lineno, name,
                                       declared, keys, unknown, origin))
                if same_file:
                    # The declaration registers the full layout first.
                    continue
                # 1. foreign literal omitting a declared field
                missing = [f for f in declared if f not in keys]
                if missing:
                    violations.append(('missing-field', path, lineno, name,
                                       declared, keys, missing, origin))
                # 2. foreign literal whose common fields are misordered
                if not order_ok(declared, keys):
                    violations.append(('field-order', path, lineno, name,
                                       declared, keys, [], origin))
    return violations, ambiguous, skipped, generic


KIND_HELP = {
    'missing-field':
        'omits a declared field: malloc is undersized and the declaring '
        'module\'s accessors read past it. Add the field at its '
        'DECLARATION-ORDER position (index = literal position).',
    'field-order':
        'lists its fields out of declaration order: auto-registration assigns '
        'index = literal position, so every index after the divergence is '
        'wrong. Reorder the literal to match the declaration.',
    'unknown-field':
        'names a field the declaration does not have: the index lookup returns '
        '-1 and codegen raises a hard error (TD-STRUCT-01).',
}


def main(argv=None):
    ap = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('paths', nargs='*', default=[],
                    help='.vl files or directories to scan '
                         '(default: bootstrap/stage2/src)')
    ap.add_argument('--file-list', default=None,
                    help='file containing one path per line, added to paths')
    ap.add_argument('--max', type=int, default=0,
                    help='fail if the violation count exceeds this threshold')
    ap.add_argument('--max-unparsed', type=int, default=0,
                    help='fail if the number of constructs that could not be '
                         'parsed -- and therefore EXEMPT a real literal or a '
                         'whole struct from checking -- exceeds this '
                         'threshold. The invariant is 0: a skip that cannot '
                         'fail the gate turns the ratchet into a no-op.')
    ap.add_argument('--top', type=int, default=25,
                    help='how many findings to print per kind (0 = all)')
    ap.add_argument('--quiet', action='store_true',
                    help='print only the totals')
    args = ap.parse_args(argv)

    paths = list(args.paths)
    if args.file_list:
        with open(args.file_list) as fh:
            paths.extend(p.strip() for p in fh if p.strip())
    # The default is a *fallback*, not an addition: `--file-list one.txt` must
    # scan one file, not one file plus the whole tree.
    if not paths:
        paths = ['bootstrap/stage2/src']
    files = collect_files(paths)
    if not files:
        print('check_struct_lit: no .vl files matched %s' % paths,
              file=sys.stderr)
        return 2

    masked_of = {}
    for path in files:
        with open(path, errors='replace') as fh:
            masked_of[path] = mask_code(fh.read()).split('\n')

    decls, unparsed = parse_decls(files, masked_of)
    violations, ambiguous, skipped, generic = scan(files, masked_of, decls)

    # Everything that exempts a real literal (or a whole struct) from checking.
    # `RET_TY_SKIP` is excluded: it is a correctly-classified non-literal, not
    # an exemption.
    exempting = sum(n for k, n in skipped.items() if k != RET_TY_SKIP)
    unparsed_total = len(unparsed) + exempting

    print('files scanned: %d   structs declared: %d' % (len(files), len(decls)))
    print('generic literals checked: %d' % generic)
    print('structs parsed with 0 fields: %d' % len(unparsed))
    for kind, n in sorted(skipped.items()):
        print('%s: %d' % (kind, n))
    bykind = collections.Counter(v[0] for v in violations)
    print('violations: %d  %s' % (len(violations), dict(bykind)))
    print('unparsed (exempts a real literal): %d' % unparsed_total)

    if unparsed:
        print('\nstruct declarations that did not parse as fields (%d) -- each '
              'one exempts every literal of that struct, so this must be 0'
              % len(unparsed))
        for (path, lineno, name, why) in sorted(unparsed):
            print('  %s:%d  %s: %s' % (path, lineno, name, why))

    cap = args.top if args.top else None
    if violations and not args.quiet:
        for kind in ('missing-field', 'field-order', 'unknown-field'):
            group = [v for v in violations if v[0] == kind]
            if not group:
                continue
            print('\n%s (%d) -- a cross-module literal %s'
                  % (kind, len(group), KIND_HELP[kind]))
            group.sort(key=lambda v: (v[3], v[1], v[2]))
            for (_k, path, lineno, name, declared, keys, extra,
                 origin) in group[:cap]:
                print('  %s:%d  %s' % (path, lineno, name))
                print('      declared @ %s: %s' % (origin, declared))
                print('      literal:       %s' % (keys,))
                if kind == 'missing-field':
                    print('      missing:       %s' % (extra,))
                elif kind == 'unknown-field':
                    print('      not declared:  %s' % (extra,))
            if cap and len(group) > cap:
                print('  ... %d more (raise --top)' % (len(group) - cap))

    if ambiguous and not args.quiet:
        print('\nunresolved: duplicated struct name with differing layouts '
              'and no same-file declaration (%d)' % len(ambiguous))
        for (path, lineno, name, cands) in sorted(ambiguous)[:cap]:
            print('  %s:%d  %s -> %s' % (path, lineno, name, cands))

    # `ambiguous` counts toward the threshold: a duplicated struct name with
    # differing layouts is exactly the hazard this gate exists for, and the
    # checker cannot tell which layout wins. Leaving it uncounted made the
    # gate structurally unable to fail on it.
    rc = 0
    total = len(violations) + len(ambiguous)
    if total > args.max:
        print('\nFAIL: %d struct-literal layout violations (%d checked + %d '
              'ambiguous) exceeds threshold %d'
              % (total, len(violations), len(ambiguous), args.max),
              file=sys.stderr)
        rc = 1
    elif total < args.max:
        print('\nNOTE: %d violations is below threshold %d — ratchet it down.'
              % (total, args.max))

    # The same argument applies verbatim to the unparsed classes: each one
    # exempts a real literal from checking, so a gate that cannot fail on them
    # gives false confidence about the code it silently declined to check.
    # Printing them is not enough -- `.bazelrc` sets `test
    # --test_output=errors`, so the log is invisible on PASS.
    if unparsed_total > args.max_unparsed:
        print('\nFAIL: %d unparsed construct(s) exempted a real literal or '
              'struct from checking (%d struct bodies + %d literals) which '
              'exceeds --max-unparsed %d'
              % (unparsed_total, len(unparsed), exempting, args.max_unparsed),
              file=sys.stderr)
        rc = 1
    elif unparsed_total < args.max_unparsed:
        print('\nNOTE: %d unparsed is below --max-unparsed %d — ratchet it '
              'down.' % (unparsed_total, args.max_unparsed))
    return rc


if __name__ == '__main__':
    sys.exit(main())

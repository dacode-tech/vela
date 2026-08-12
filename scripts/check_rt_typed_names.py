#!/usr/bin/env python3
"""Guard the bridge's Pass 1c runtime-signature table. TD-OPT-05 / TD-OPT-05c.

`bootstrap/stage2/bridge/codegen/typed_abi_rt.vl` hands the bridge compiler a
hand-written table of runtime function signatures and, crucially, EMITS the
declaration eagerly (`LLVMAddFunction`) so that `codegen_fn_decl`'s
`existing != 0` path keeps it instead of rebuilding it with
`make_fn_type_all_i64`. That is what closes the cross-module return-ABI
mismatches measured by `//bootstrap/stage2:t941_return_abi_linked`.

It is also the one place in the bridge where a *name* is asserted to mean a
particular signature with no reference to the source being compiled. Two ways
that assertion can rot, both silent in review and neither visible to any
per-module scan:

  1. A registered name gains a real DEFINITION (`fn f(..) { .. }`) in the
     bridge compiler's own compilation set. Pass 1c runs first, so
     `codegen_fn_decl` finds the function already declared, keeps the table's
     return type, and then emits the body's `LLVMBuildRet i64 0` into a
     function declared `void` (or `ptr`). llc rejects that, so the failure is
     loud -- but it is loud in a 900-action build of unrelated IR, hours from
     the edit that caused it. This gate names the file and the symbol.

  2. A registered VOID or I64 name is DECLARED with a different return type
     somewhere in that set. `print` / `println` / `eprint` / `eprintln` and
     `byte_at` are the registered names that are not prefix-reserved
     (`__vela_*`, `__libc_*`, `vela_*`, `fmt_*_str`), so unlike the rest they
     could plausibly be re-declared by a future stdlib module. A disagreement
     here means the table is describing a different function than the source
     thinks it is calling.

WHAT IS **NOT** CHECKED, AND WHY
--------------------------------
The return type of a registered *ptr* name is deliberately NOT compared against
its Vela declarations. Under the all-i64 bridge ABI a source-level
`fn f(..) u64` and a real `define ptr @f(..)` are both correct statements about
different things, and P-LIVE-059 is the standing warning that the source-level
spelling points the *opposite* way from the artifact: a source-level
`fn f(..) string` produces `declare ptr @f(ptr)`, while a Vela function
*returning* string compiles to `define i64`. The authority for a ptr entry is
the hand-written runtime `.ll`, which is cited per group in the table's own
comments and cannot be checked from `.vl` sources.

`void` and `i64` are different: nothing in the ABI makes a void return look like
anything else, and the bridge's native integer is the fixed `i64`, so for those
two kinds a table entry and a `.vl` declaration are the same claim and can be
compared.

COMPARE LLVM TYPES, NOT SPELLINGS -- and this is the whole reason `i64` joined
the check rather than being waved through (TD-OPT-05e phase 2b).
`byte_at` is declared `-> u64` in 45 files and `-> i64` in 8, and that 45/8 was
filed as a criterion-(c) failure three times. It is not one.
`CodegenCtx.resolve_vela_to_llvm_type` (`bridge/codegen/codegen.vl`) maps `i64`
and `u64` to the *same* `ty_i64`, so the two spellings are one LLVM type; every
`declare` the bridge emits for the name is byte-identical. Same class as
P-LIVE-062 (`i8*` normalises to `ptr`), one level up. So the comparison is
against a per-kind set of ALLOWED SOURCE SPELLINGS, not against the kind's own
name.

The sets are written out explicitly and are deliberately NOT derived from
`resolve_vela_to_llvm_type`'s behaviour, which sends every *unrecognised* type
name to `ty_i64` as a fallback. Deriving from it would make `fn byte_at(..)
SomeType` pass silently. Fail-closed: an unanticipated spelling is reported and
whoever added it decides whether it belongs in the set.

Parameter types are still not compared, so a kind describes a return type only
-- even for `byte_at`, whose table entry exists entirely for its *parameter*.
`vela_build_call` (`bootstrap/stage2/runtime/llvm_shims.ll`, TD-OPT-03)
reconciles every argument against the callee's own signature, and Pass 1c EMITS
its declaration so `ptr` wins on p0 whatever a source-level declaration spells.
A parameter disagreement is therefore closed structurally rather than being a
defect. (All 53 `byte_at` declarations happen to spell p0 `s: string` anyway;
`__vela_store_byte` is the precedent where two of six spell an emitted `ptr` as
`i64` and it is not a finding.)

FAIL-CLOSED
-----------
Every count this script derives is asserted to be non-zero before any verdict
is reported. A regex that stops matching -- because the table gains a new
`register_rt_*` helper, or the `.vl` declaration syntax moves -- would
otherwise scan nothing and pass. `--expect-names` pins the table size for the
same reason: it makes *shrinking* the table a deliberate edit rather than a
silent parse failure.
"""

import argparse
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from vela_source_mask import mask_code  # noqa: E402  (path shim precedes it)

# `register_rt_ptr0(ctx, "name")`, `register_rt_void2(ctx, "name", a, b)`,
# `register_rt_ptr3(ctx, "name", a, b, c)`, `register_rt_i64_2(ctx, "name", a, b)`.
# Only the helper's *kind* infix is read; the arity suffix is irrelevant here
# because parameters are not compared.
#
# THE SUFFIX IS CAPTURED WHOLE AND THE KIND IS RESOLVED AFTERWARDS. It must not
# be an alternation of the kinds this script knows, and that is the single most
# important line in this file. An alternation is fail-open against **the file
# being scanned** -- not against a sibling data structure, against the artifact:
#
#   * TD-OPT-05e phase 2b added `register_rt_i64_2`. The pattern at the time was
#     `register_rt_(ptr|void)\w*`, so the entry matched NOTHING: absent from the
#     table dict, unchecked for a bodied definition, unchecked for declaration
#     agreement. `--expect-names` noticed only because the *count* fell 51 -> 50.
#   * Then review demonstrated the worse case, which is the general one. Add a
#     `register_rt_i32_2(ctx, "str_eq", ..)` alongside `byte_at` and an
#     alternation-based pattern parses **51** names -- the count does NOT move,
#     because one entry is invisible and one is new. `--expect-names 51` passes
#     unchanged, so the author never sees a number to bump, and `str_eq` (which
#     has a real bodied definition at src/types/types.vl:85 and 11 `bool` / 17
#     `i64` declarations) is registered over it in silence. Reproduced: `PASS`,
#     rc 0.
#
# So `--expect-names` is NOT the backstop for a new kind. It reacts to a count
# change; a new kind need not change the count. The backstop is that an
# unrecognised kind is a HARD FAILURE here (see parse_table), which is only
# possible because the pattern matches every `register_rt_*` call rather than
# the ones it already understands. Adding a kind therefore requires adding it to
# _KIND_RETURN_SPELLINGS below -- there is no way to add one silently.
#
# `[ \t]*ctx[ \t]*,` is what keeps the widened pattern precise, and it is load
# bearing in two places: the `fn register_rt_ptr0(ctx: &mut CodegenCtx, ..)`
# DEFINITIONS have `ctx:` and cannot match, and the three in-comment mentions of
# helper names are not followed by `(ctx,` either. Measured over the real table:
# 51 matches, 0 unrecognised kinds, no false hits.
#
# Matched against MASKED text so a commented-out registration is not read as a
# live one, then the name itself is taken from the RAW text at the same offset
# -- mask_code replaces string literals with spaces, so the name is not in the
# masked buffer at all. mask_code guarantees the two buffers have identical
# length, which is what makes the offset transfer exact.
#
# The match deliberately STOPS at the comma. `\s*` past it would run straight
# through the masked name -- mask_code turns the whole literal, quotes
# included, into spaces -- and land on whatever follows.
_REGISTER_CALL_RE = re.compile(
    r'\bregister_rt_(\w+)[ \t]*\([ \t]*ctx[ \t]*,'
)
_NAME_AT_RE = re.compile(r'[ \t]*"([^"\n]+)"')

# Per-kind policy for criterion (c): the set of Vela return-type SPELLINGS a
# declaration of a name of this kind may carry, or None to skip the comparison.
#
#   'ptr'  -- None, and only for the P-LIVE-059 reason in the docstring. Do not
#             "complete the table" by inventing a set here; the source spelling
#             of a ptr return is not evidence in either direction.
#   'void' -- exactly {'void'}. `classify_fn` returns 'void' for an absent
#             return type too, which is correct: `fn f(..)` with no annotation
#             IS a void return (build_and_register_typed_fn_type,
#             bridge/codegen/decl.vl: `var typed_ret = ctx.ty_void`).
#   'i64'  -- {'i64', 'u64'}: the two spellings resolve_vela_to_llvm_type maps
#             to ty_i64 EXPLICITLY. Its unrecognised-name fallback also lands on
#             ty_i64 and is deliberately excluded, so an unknown type name is
#             reported rather than accepted. Note '' (no annotation) is NOT in
#             the set: an unannotated declaration of an i64 name is a real
#             finding, because it means void.
_KIND_RETURN_SPELLINGS = {
    'ptr': None,
    'void': frozenset({'void'}),
    'i64': frozenset({'i64', 'u64'}),
}


def resolve_kind(raw):
    """`'ptr3'`/`'void1'`/`'i64_2'` -> `'ptr'`/`'void'`/`'i64'`; None if unknown.

    `raw` is the whole suffix of `register_rt_<raw>`, kind infix and arity
    together, because the pattern cannot know where one ends and the other
    begins without enumerating the kinds -- which is the thing it must not do.

    Longest key first, so a future kind whose name extends another (`i64` vs a
    hypothetical `i6`) resolves to the more specific one rather than to
    whichever `dict` order happened to yield.
    """
    for kind in sorted(_KIND_RETURN_SPELLINGS, key=len, reverse=True):
        if raw.startswith(kind):
            return kind
    return None

# Finding a `fn` and CLASSIFYING it are separate steps on purpose, and this is
# the whole reason the first version of this checker was wrong.
#
# The obvious single regex --
#     ^[ \t]*(?:pub[ \t]+)?fn[ \t]+(\w+)[ \t]*\(([^)]*)\)[ \t]*([^\n{]*?)[ \t]*(\{?)[ \t]*$
# -- is fail-OPEN twice over, and both holes hide a DEFINITION, which is the
# one thing this gate exists to find:
#
#   * `pub fn println(s: string) void` with the `{` on the NEXT line matches
#     with an empty brace group, so a bodied shadow of a table name is
#     classified as a harmless extern declaration and the gate passes. The tree
#     already contains lone-`{` lines (`src/tools/mod/namespace.vl`).
#   * `pub fn println<T>(s: T) void {` does not match at all -- `\w+[ \t]*\(`
#     rejects the `<T>` -- so it is invisible rather than merely misfiled.
#
# `check_field_getter`'s rule comment records that ITS first version shipped
# with the same class of defect. So: anchor on the NAME -- a table name cannot
# be missed unless `fn <name>` itself is absent -- then classify BOTH sides with
# real parsers, and count anything unclassifiable as UNPARSED rather than
# assuming it is a declaration. `--max-unparsed` defaults to 0 for the same
# reason `check_struct_lit.py`'s does: an unparsed construct is an unmeasured
# hole.
#
# The head match is deliberately NOT `^[ \t]*(?:pub[ \t]+)?fn`. That spelling
# was the SECOND version's hole, found in review after the first two were
# fixed: it silently drops every modifier the grammar allows before `fn`, and
# `src/parser/decl.vl` accepts a DEC-011 effect ident there -- `is_effect_ident`
# (`src/parser/parser.vl:107-136`) returns true for `io`, `async`, `alloc` and
# `blocking` -- as well as annotations, which `parse_decl` does not require to
# be on their own line. So
#     async fn println(s: string) void { .. }
# matched nothing at all and a bodied shadow of a registered name went
# unreported. Match on `fn <name>` anywhere, then validate what precedes it on
# the line; an unrecognised prefix is UNPARSED, never invisible.
# `[ \t\r]` and not `[ \t]`: `\r` is whitespace to the lexer too
# (skip_whitespace_and_comments, src/lexer/lexer.vl:366), and `fn\rprintln`
# was the last shape that came out INVISIBLE rather than UNPARSED. `\n` is NOT
# whitespace here -- Newline is a real token and parse_fn_decl rejects it.
_FN_HEAD_TEMPLATE = r'\bfn[ \t\r]+(%s)\b'

# Everything the grammar allows between the start of a line and `fn`: any
# number of annotations, then `pub`, then one DEC-011 effect ident. Anything
# else -- including a `fn` appearing mid-expression -- is UNPARSED rather than
# assumed benign.
_FN_PREFIX_RE = re.compile(
    r'^[ \t\r]*(?:@\w+(?:\([^)\n]*\))?[ \t\r]+)*(?:pub[ \t\r]+)?'
    r'(?:(?:io|async|alloc|blocking)[ \t\r]+)?$'
)


def parse_table(path):
    """Return {name: 'ptr'|'void'|'i64'} for every name Pass 1c registers."""
    # newline='' -- do NOT let Python's universal-newline translation rewrite
    # `\r` to `\n`. A lone `\r` is whitespace to the lexer
    # (skip_whitespace_and_comments, src/lexer/lexer.vl:366) but a NEWLINE token
    # is not, so `fn\rprintln(..) {}` is a valid definition while
    # `fn\nprintln(..)` is a parse error. Translating one into the other is how
    # a definition becomes invisible to a scanner that is otherwise correct.
    with open(path, encoding='utf-8', errors='replace', newline='') as fh:
        raw = fh.read()
    masked = mask_code(raw)
    if len(masked) != len(raw):
        raise SystemExit("FAIL: masker changed the length of %s" % path)
    table = {}
    for call in _REGISTER_CALL_RE.finditer(masked):
        m = _NAME_AT_RE.match(raw, call.end())
        if m is None:
            raise SystemExit(
                "FAIL: %s: register_rt_* at offset %d is not followed by a "
                "string literal name" % (path, call.end())
            )
        raw_kind, name = call.group(1), m.group(1)
        kind = resolve_kind(raw_kind)
        if kind is None:
            # THE BACKSTOP. Reached whenever the table grows a return kind this
            # script has no policy for -- which is exactly the case
            # `--expect-names` cannot see, because a new kind need not change the
            # name count. Fail rather than skip: a name registered under an
            # unknown kind is a name the gate cannot judge, and skipping it
            # silently re-opens both rot modes at once (a definition shadow AND a
            # declaration disagreement) for the newest, least-reviewed entry.
            raise SystemExit(
                "FAIL: %s registers '%s' via register_rt_%s, whose return kind "
                "is not one of %s.\n"
                "  Add it to _KIND_RETURN_SPELLINGS with the set of Vela return-"
                "type spellings\n"
                "  that resolve to its LLVM type (see "
                "CodegenCtx.resolve_vela_to_llvm_type), or None to\n"
                "  skip criterion (c) for it WITH A REASON -- `ptr` is the only "
                "such entry today and\n"
                "  P-LIVE-059 is its reason. Then add a selftest fixture. There "
                "is deliberately no\n"
                "  way to add a kind without touching this file."
                % (path, name, raw_kind,
                   '/'.join(sorted(_KIND_RETURN_SPELLINGS)))
            )
        prev = table.get(name)
        if prev is not None and prev != kind:
            # One name registered twice with different return types is a bug in
            # the table itself, and the "last one wins" resolution would depend
            # on registration order. Report rather than pick.
            raise SystemExit(
                "FAIL: %s registers '%s' as both %s and %s"
                % (path, name, prev, kind)
            )
        table[name] = kind
    return table


def _skip_balanced(text, i, open_c, close_c):
    """`text[i]` is `open_c`; return the index just past the matching close.

    Spans newlines, so a signature broken across lines classifies correctly.
    Returns None when the group never closes, which the caller turns into an
    UNPARSED finding rather than a guess.
    """
    depth = 0
    while i < len(text):
        c = text[i]
        if c == open_c:
            depth += 1
        elif c == close_c:
            depth -= 1
            if depth == 0:
                return i + 1
        i += 1
    return None


def classify_fn(masked, start):
    """Classify the `fn` whose NAME ends at `start`.

    Returns ('def', None), ('decl', return_type) or None when the signature
    cannot be parsed. Operates on masked text, so a `{` inside a comment or a
    string cannot be mistaken for a body.
    """
    i = start
    n = len(masked)
    while i < n and masked[i] in ' \t':
        i += 1
    # Optional generic parameter list. Skipped, not rejected: `fn println<T>()`
    # is a definition of a table name whether or not this checker understands
    # its type parameters.
    if i < n and masked[i] == '<':
        i = _skip_balanced(masked, i, '<', '>')
        if i is None:
            return None
        while i < n and masked[i] in ' \t':
            i += 1
    if i >= n or masked[i] != '(':
        return None
    i = _skip_balanced(masked, i, '(', ')')
    if i is None:
        return None

    # From here to the body brace (or end of the signature) is the return type.
    j = i
    while j < n and masked[j] not in '{\n':
        j += 1
    ret = masked[i:j].strip()
    if j < n and masked[j] == '{':
        return ('def', None)

    # No brace on the signature line. A body may still open on the next
    # non-blank line -- `src/tools/mod/namespace.vl` already writes it that way.
    # Anything else (including EOF) is an extern declaration.
    k = j
    while k < n:
        eol = masked.find('\n', k)
        if eol < 0:
            eol = n
        stripped = masked[k:eol].strip()
        if stripped:
            return ('def', None) if stripped[0] == '{' else ('decl', ret or 'void')
        k = eol + 1
    return ('decl', ret or 'void')


def scan_sources(paths, names):
    """Collect definitions and declarations of `names` across `paths`.

    Returns (defs, decls, unparsed, files_read). `defs` is a list of
    (path, line, name), `decls` a list of (path, line, name, ret), and
    `unparsed` a list of (path, line, name) for a `fn <table name>` whose
    signature could not be classified at all -- fail-closed, because a
    construct this cannot read is a construct it cannot clear.
    """
    head_re = re.compile(
        _FN_HEAD_TEMPLATE % '|'.join(re.escape(n) for n in sorted(names)),
        re.M,
    )
    defs, decls, unparsed = [], [], []
    files_read = 0
    for path in paths:
        try:
            # newline='' for the same reason as parse_table -- see there.
            with open(path, encoding='utf-8', errors='replace',
                      newline='') as fh:
                raw = fh.read()
        except OSError as exc:
            raise SystemExit("FAIL: cannot read %s: %s" % (path, exc))
        files_read += 1
        masked = mask_code(raw)
        for m in head_re.finditer(masked):
            name = m.group(1)
            line = masked.count('\n', 0, m.start()) + 1
            bol = masked.rfind('\n', 0, m.start()) + 1
            verdict = None
            if _FN_PREFIX_RE.match(masked[bol:m.start()]):
                verdict = classify_fn(masked, m.end())
            if verdict is None:
                unparsed.append((path, line, name))
            elif verdict[0] == 'def':
                defs.append((path, line, name))
            else:
                decls.append((path, line, name, verdict[1]))
    return defs, decls, unparsed, files_read


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--table', required=True,
                    help='bridge/codegen/typed_abi_rt.vl')
    ap.add_argument('--file-list', required=True,
                    help='newline-separated .vl paths: the compilation set')
    ap.add_argument('--expect-names', type=int, required=True,
                    help='exact number of names the table must register')
    ap.add_argument('--max-unparsed', type=int, default=0,
                    help='`fn <table name>` signatures this could not classify. '
                         'Defaults to 0 and should stay there: an unparsed '
                         'construct is an unmeasured hole, not a clean one.')
    args = ap.parse_args()

    table = parse_table(args.table)
    if len(table) != args.expect_names:
        print("FAIL: %s registers %d names, expected %d."
              % (args.table, len(table), args.expect_names))
        print("  If the table really changed, update --expect-names in the")
        print("  BUILD rule in the same commit. If it did not, the parse")
        print("  broke and this gate was about to pass without scanning.")
        return 1

    with open(args.file_list, encoding='utf-8') as fh:
        paths = [ln.strip() for ln in fh if ln.strip()]
    if not paths:
        print("FAIL: --file-list is empty; nothing would be scanned")
        return 1

    defs, decls, unparsed, files_read = scan_sources(paths, set(table))
    # Every kind is printed, including one with zero entries: a kind silently
    # dropping to 0 is a table edit worth seeing in the log.
    print("table: %s (%d names: %s)"
          % (args.table, len(table),
             ', '.join("%d %s" % (sum(1 for k in table.values() if k == kind),
                                  kind)
                       for kind in sorted(_KIND_RETURN_SPELLINGS))))
    print("scanned %d .vl files; %d declarations, %d definitions, "
          "%d unparsed, of table names"
          % (files_read, len(decls), len(defs), len(unparsed)))

    rc = 0
    # Reported but NOT returned on early: a corpus that also contains a real
    # definition should say so, and an early return here hid exactly that in
    # the selftest's own `bodied_brace_next_line` case.
    if not decls:
        print()
        print("FAIL: zero declarations of any table name were found.")
        print("  The compilation set declares these functions in the dozens;")
        print("  finding none means the scan matched nothing (fail-closed).")
        rc = 1

    if len(unparsed) > args.max_unparsed:
        print()
        print("FAIL: %d `fn <table name>` signature(s) could not be classified "
              "(max %d):" % (len(unparsed), args.max_unparsed))
        for path, line, name in sorted(unparsed):
            print("  %s:%d  fn %s ...   [unbalanced `(`/`<`, or no `(` at all]"
                  % (path, line, name))
        print()
        print("  Not classified means not cleared: this could be the very")
        print("  definition the gate exists to find. Teach classify_fn the")
        print("  construct and add a fixture to check_rt_typed_names_selftest.")
        rc = 1
    if defs:
        print()
        print("FAIL: %d DEFINITION(s) of a Pass 1c registered name:" % len(defs))
        for path, line, name in sorted(defs):
            print("  %s:%d  fn %s(..) { .. }  [registered as %s]"
                  % (path, line, name, table[name]))
        print()
        print("  Pass 1c declares these names before Pass 2 runs, so")
        print("  codegen_fn_decl takes its `existing != 0` path and emits the")
        print("  body into a function whose declared return type comes from")
        print("  the table -- `define void @f` ending in `ret i64 0`.")
        print("  Fix: rename the Vela function, or drop the name from")
        print("  register_runtime_typed_fns_bridge / register_runtime_void_fns.")
        print()
        print("  EXCEPTION -- a METHOD is a false positive here. `impl W { fn")
        print("  println(..) {} }` mangles to @W.println and cannot shadow")
        print("  @println, but this scanner has no block context and will")
        print("  report it. Zero such methods exist today. If you are looking")
        print("  at one, neither fix above applies: teach the scanner impl")
        print("  context, do not rename the method.")
        rc = 1

    # Criterion (c), for every kind that has a spelling policy. `ptr` has None
    # and is skipped; see _KIND_RETURN_SPELLINGS.
    checked_kinds = sorted(k for k, v in _KIND_RETURN_SPELLINGS.items()
                           if v is not None)
    bad = [d for d in decls
           if _KIND_RETURN_SPELLINGS[table[d[2]]] is not None
           and d[3] not in _KIND_RETURN_SPELLINGS[table[d[2]]]]
    if bad:
        print()
        print("FAIL: %d declaration(s) of a registered name disagree with its "
              "table kind:" % len(bad))
        for path, line, name, ret in sorted(bad):
            kind = table[name]
            print("  %s:%d  fn %s(..) %s   [table says %s; allowed: %s]"
                  % (path, line, name, ret, kind,
                     '/'.join(sorted(_KIND_RETURN_SPELLINGS[kind]))))
        print()
        print("  The table declares this symbol with its kind's LLVM type in")
        print("  every module, including the ones the source thinks return")
        print("  something else. Reconcile the declaration with the real")
        print("  `define` in the runtime .ll, then update whichever side is")
        print("  wrong.")
        print()
        print("  If the spelling is merely a SYNONYM of the kind's LLVM type --")
        print("  the way `u64` and `i64` both resolve to ty_i64 -- the fix is to")
        print("  add it to _KIND_RETURN_SPELLINGS with the resolution as the")
        print("  reason, not to rename the declaration. Check")
        print("  CodegenCtx.resolve_vela_to_llvm_type before deciding, and note")
        print("  its unrecognised-name fallback is NOT such a synonym.")
        rc = 1

    if rc == 0:
        print()
        print("PASS: no definition shadows the table, and all %d declarations "
              "of its %d %s names agree"
              % (sum(1 for d in decls
                     if _KIND_RETURN_SPELLINGS[table[d[2]]] is not None),
                 sum(1 for k in table.values() if k in checked_kinds),
                 '/'.join(checked_kinds)))
    return rc


if __name__ == '__main__':
    sys.exit(main())

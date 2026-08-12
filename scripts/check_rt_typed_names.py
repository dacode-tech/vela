#!/usr/bin/env python3
"""Guard the bridge's Pass 1c runtime-signature table. TD-OPT-05 / TD-OPT-05c.

`bootstrap/stage2/bridge/codegen/typed_abi_rt.vl` hands the bridge compiler a
hand-written table of runtime function signatures and, crucially, EMITS the
declaration eagerly (`LLVMAddFunction`) so `codegen_fn_decl`'s `existing != 0`
path keeps it instead of rebuilding it with `make_fn_type_all_i64`. That is what
closes the cross-module return-ABI mismatches `:t941_return_abi_linked` counts.

It is also the one place in the bridge where a *name* is asserted to mean a
particular signature with no reference to the source being compiled. The two ways
that assertion rots -- a bodied DEFINITION of a registered name (criterion a) and
a DECLARATION of one with another return type (criterion c) -- are enumerated with
their costs in `bazel/rules_vela/rt_typed_names_test.bzl`, the gate's rule
comment.

CRITERION (c): WHAT THE `.vl` SCAN DOES NOT COMPARE, AND WHY
------------------------------------------------------------
The return type of a registered *ptr* name is deliberately NOT compared against
its Vela declarations. Under the all-i64 bridge ABI `fn f(..) u64` and a real
`define ptr @f(..)` are both correct statements about different things, and
P-LIVE-059 is the standing warning that the source spelling points the OPPOSITE
way from the artifact: `fn f(..) string` produces `declare ptr @f(ptr)` while a
Vela function *returning* string compiles to `define i64`. A ptr entry's authority
is the hand-written runtime `.ll`, unreadable from `.vl` -- and since TD-OPT-05p
phase 1 it IS read, from that `.ll`, by `--evidence` below. So a `ptr` entry is not
unchecked; it is checked against a different artifact, whose limits
`scripts/vela_rt_evidence.py` states. `void` and `i64` are different: nothing in
the ABI makes a void return look otherwise and the bridge's native integer is the
fixed `i64`, so for those two a table entry and a `.vl` declaration are one claim.

COMPARE LLVM TYPES, NOT SPELLINGS -- P-LIVE-074 is canonical (in brief:
`byte_at`'s 45 `-> u64` / 8 `-> i64` was filed as a criterion-(c) failure three
times and is not one, because `resolve_vela_to_llvm_type` maps both to `ty_i64`).
Hence the per-kind sets of ALLOWED SOURCE SPELLINGS in _KIND_RETURN_SPELLINGS.

AND IT IS A RETURN-TYPE CHECK ONLY, which is a statement about the `.vl` scan
rather than about the gate. A parameter disagreement between a table entry and a
`.vl` declaration is closed structurally: `vela_build_call`
(`bootstrap/stage2/runtime/llvm_shims.ll`, TD-OPT-03) reconciles every argument
against the callee's own signature, and Pass 1c EMITS the declaration so `ptr`
wins on p0 whatever the source spells (`__vela_store_byte` is the precedent: two
of six declarations spell an emitted `ptr` as `i64`, and it is not a finding). The
table's parameter types ARE checked -- against the real `define`, i.e. (b).

CRITERION (b), SINCE TD-OPT-05p PHASE 1 -- `--evidence`
-------------------------------------------------------
This replaces the paragraph that said (b) "cannot be checked at all, because its
evidence is a hand-written .ll", which was false as stated: a hand-written `.ll`
is a reason not to look at a `.vl` declaration (P-LIVE-059), not a reason not to
look at anything. `--evidence <tsv>` reads
`bootstrap/stage2/bridge/codegen/rt_typed_names.generated.tsv` -- one row per
`name / kind / define_file / define_line / signature` -- and checks the table's
FULL signature, return type AND parameters, against the `define`s it cites.
`scripts/gen_rt_typed_names_tsv.py` generates it;
`//bootstrap/stage2:rt_typed_names_tsv_regen_test` diffs it.

**`scripts/vela_rt_evidence.py` is canonical for the format, every check (b)
performs, and the precise limits of what it covers.** Deliberately not restated
here.

FAIL-CLOSED
-----------
Every count this script derives is asserted non-zero before any verdict is
reported: a regex that stops matching would otherwise scan nothing and pass. The
two `--expect-*` pins exist for the same reason and are documented on the rule
attributes that supply them (bazel/rules_vela/rt_typed_names_test.bzl).
"""

import argparse
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from vela_source_mask import mask_code  # noqa: E402  (path shim precedes it)
# Criterion (b) lives in its own module and is imported by the GENERATOR too,
# so the TSV has one definition of its format and one implementation of the
# `.ll` header parse underneath it. Splitting it out is also what keeps this file
# inside the 700-LOC cap -- it is AT 700/700 now, so the next addition splits.
from vela_rt_evidence import check_evidence, parse_evidence  # noqa: E402
# The one spelling of `<ret> (<p0>, <p1>)`, shared with the `.ll` header parser
# so the registration side and the `define` side cannot drift apart on the
# formatting of the thing they are compared by.
from vela_ll_defines import format_signature  # noqa: E402

# `register_rt_ptr0(ctx, "n", local_defs)`, `register_rt_i64_2(ctx, "n",
# ctx.ty_ptr, ctx.ty_i64, local_defs)`.
#
# BOTH HALVES OF THE SIGNATURE ARE READ: the kind infix is the return type, the
# arity suffix is the parameter COUNT, and the `ctx.ty_*` arguments between the
# name literal and the `local_defs` terminator are the parameter TYPES. Until
# review of TD-OPT-05p phase 1 only the kind was read and this comment said the
# arity suffix was "irrelevant because parameters are not compared", which made
# criterion (b) return-type-only while four carriers claimed otherwise. Both
# reviewers demonstrated the same mutations passing green -- `slice` registered
# `(i64, i64, i64)` against a real `ptr (ptr, i64, i64)`, and
# `__vela_eventfd_signal_fd` registered `(ptr, ptr)` against a real
# `void (i32, i64)`. That was the task's own premise failing: the class 05p exists
# to mechanise (TD-OPT-05e phase 2b) was a PARAMETER entry, `byte_at` p0 `i64` ->
# `ptr`, 1036 sites. Both are RED now; see parse_registrations.
#
# THE SUFFIX IS CAPTURED WHOLE AND THE KIND IS RESOLVED AFTERWARDS. It must not
# be an alternation of the kinds this script knows, and that is the single most
# important line in this file. An alternation is fail-open against **the file
# being scanned**, and P-LIVE-075 is canonical for the two demonstrations: phase
# 2b's `register_rt_i64_2` matching nothing at all, and the worse general case
# where a SWAPPED kind leaves the count at 51 so `--expect-names` says nothing
# while `str_eq` is registered over its real bodied definition (rc 0, reproduced).
#
# So `--expect-names` is NOT the backstop for a new kind: it reacts to a count
# change, and a new kind need not change the count. The backstop is that an
# unrecognised kind HARD-FAILS in parse_registrations, which is only possible
# because the pattern matches every `register_rt_*` call rather than the ones it
# already understands -- so adding a kind means adding it to
# _KIND_RETURN_SPELLINGS, and there is no silent way. _TY_TO_LLVM applies the
# identical rule one level down, to the PARAMETERS.
#
# THE REQUIRED COMMA after `ctx` keeps the widened pattern precise: helper
# DEFINITIONS (`fn register_rt_ptr0(ctx: &mut CodegenCtx, ..)`) have `ctx:` and
# cannot match, and in-comment mentions are not followed by `(ctx,`. And it is
# `\(\s*ctx` AND NOT `\([ \t]*ctx`, WHICH WAS A LIVE FAIL-OPEN: `[ \t]*` cannot
# cross a newline, so `register_rt_ptr3(\n    ctx, "slice", ..)` parsed to NO
# registration -- a 52nd name written that way left the count at 51, so
# `--expect-names 51` still passed while the name went unchecked by (a), (b) and
# (c) alike and needed no TSV row. P-LIVE-075, in the gate whose whole subject is
# fail-open paths (review of TD-OPT-05p phase 1; the regex predates the task).
# MEASURED on the real table: 51 matches before, 51 after, 0 hits on the 9 helper
# definitions either way -- the comma excludes `ctx:` whatever precedes it, and
# dropping it would hit all 9. The match still STOPS at the comma: `\s*` PAST it
# would run through the masked name, so a NAME on the next line is not matched by
# `_NAME_AT_RE` -- fail-CLOSED, it raises. All three boundaries are `multiline_*`
# fixtures in check_rt_typed_names_selftest.py.
# Matched against MASKED text so a commented-out registration is not read as
# live, then the name taken from RAW at the same offset -- mask_code blanks string
# literals and preserves length, which makes the transfer exact.
_REGISTER_CALL_RE = re.compile(
    r'\bregister_rt_(\w+)[ \t]*\(\s*ctx[ \t]*,'
)
_NAME_AT_RE = re.compile(r'[ \t]*"([^"\n]+)"')
_TY_ARG_RE = re.compile(r'\Actx\.ty_(\w+)\Z')

# The parameter half of criterion (b): the `CodegenCtx` type field a registration
# passes, mapped to the LLVM spelling the TSV uses. None is speculative -- measured
# over the 64 `ctx.ty_*` arguments the 51 registrations pass: `ty_i64` 45,
# `ty_ptr` 14, `ty_i32` 4 (__vela_get_arg_cstr, __libc_exit,
# __vela_eventfd_signal_fd, __vela_proc_exit), `ty_i1` 1 (__vela_bool_to_string,
# whose real `define` is `ptr (i1)`). `ty_void` is mapped for completeness: it is
# not a legal parameter type anywhere, so using it is a defect -- but one this gate
# should NAME rather than raise on.
#
# FAIL CLOSED, exactly as resolve_kind does: an unrecognised `ctx.ty_*` spelling is
# a hard error quoting the token, never a dropped parameter. Dropping one turns
# `ptr (ptr, i64, i64)` into `ptr (ptr, i64)`, a DIFFERENT wrong claim that is
# internally consistent and would compare EQUAL to a short TSV row. P-LIVE-075 one
# level down.
_TY_TO_LLVM = {
    'ty_ptr': 'ptr',
    'ty_i64': 'i64',
    'ty_i32': 'i32',
    'ty_i1': 'i1',
    'ty_void': 'void',
}

# The last argument of every `register_rt_*` helper -- the Pass 1b bodied-symbol
# list `rt_declare` consults, not part of the signature. REQUIRED: if a future
# helper drops it the parse hard-fails and somebody decides what the new shape
# means, instead of the last argument silently becoming a parameter.
_ARGS_TERMINATOR = 'local_defs'

# Per-kind policy for criterion (c): the set of Vela return-type SPELLINGS a
# declaration of a name of this kind may carry, or None to skip the comparison.
#
#   'ptr'  -- None, and only for the P-LIVE-059 reason in the docstring. Do not
#             "complete the table" by inventing a set here.
#   'void' -- exactly {'void'}. `classify_fn` returns 'void' for an absent return
#             type too, which is correct: `fn f(..)` unannotated IS a void return
#             (build_and_register_typed_fn_type, bridge/codegen/decl.vl).
#   'i64'  -- {'i64', 'u64'}: what resolve_vela_to_llvm_type maps to ty_i64
#             EXPLICITLY. Its unrecognised-name fallback lands there too and is
#             excluded; '' is excluded because unannotated means VOID.
_KIND_RETURN_SPELLINGS = {
    'ptr': None,
    'void': frozenset({'void'}),
    'i64': frozenset({'i64', 'u64'}),
}


def resolve_kind(raw):
    """`'ptr3'`/`'void1'`/`'i64_2'` -> `'ptr'`/`'void'`/`'i64'`; None if unknown.

    `raw` is the WHOLE suffix of `register_rt_<raw>`, kind infix and arity together,
    because the pattern cannot know where one ends without enumerating the kinds --
    the thing it must not do. Longest key first, so a future kind extending another
    (`i64` vs a hypothetical `i6`) resolves to the more specific one.
    """
    for kind in sorted(_KIND_RETURN_SPELLINGS, key=len, reverse=True):
        if raw.startswith(kind):
            return kind
    return None


def resolve_arity(raw, kind):
    """The declared parameter count in `register_rt_<kind><arity>`; None if unread.

    `'ptr3'` -> 3, `'i64_2'` -> 2 (the `_` exists so the helper does not read as
    arity 642), `'ptr0'` -> 0. Cross-checked against the `ctx.ty_*` arguments
    passed: `register_rt_ptr3` with two of them is a defect whatever the `.ll` says.
    None -- not a guess -- for any other suffix."""
    m = re.match(r'\A_?(\d+)\Z', raw[len(kind):])
    return int(m.group(1)) if m else None

# Finding a `fn` and CLASSIFYING it are separate steps, and that is the whole
# reason the first two versions of this checker were wrong. All three holes are
# FIXTURES in check_rt_typed_names_selftest.py, named with the construct each one
# hid; read them there. Only the rules they produced are here.
#
#   * ANCHOR ON THE NAME, never on `^[ \t]*(?:pub[ \t]+)?fn`, which drops every
#     modifier the grammar allows before `fn` -- `src/parser/decl.vl` accepts a
#     DEC-011 effect ident (`is_effect_ident`, `src/parser/parser.vl:107-136`:
#     `io`, `async`, `alloc`, `blocking`) plus annotations, not necessarily on
#     their own line, so `async fn println(..) void { .. }` matched NOTHING.
#   * CLASSIFY WITH A REAL PARSER, not the same regex: `\(([^)]*)\)...(\{?)$`
#     misfiles a next-line `{` as an extern declaration and cannot see
#     `fn println<T>(..)` at all.
#   * ANYTHING UNCLASSIFIABLE IS UNPARSED, never assumed benign; see
#     `--max-unparsed`. (`check_field_getter`'s first version had this defect too.)
#
# `[ \t\r]` and not `[ \t]`: `\r` is whitespace to the lexer too
# (skip_whitespace_and_comments, src/lexer/lexer.vl:366), and `fn\rprintln` was
# the last shape that came out INVISIBLE rather than UNPARSED. `\n` is NOT
# whitespace here -- Newline is a real token and parse_fn_decl rejects it.
_FN_HEAD_TEMPLATE = r'\bfn[ \t\r]+(%s)\b'

# Everything the grammar allows between the start of a line and `fn`: any number
# of annotations, then `pub`, then one DEC-011 effect ident. Anything else --
# including a `fn` mid-expression -- is UNPARSED, not assumed benign.
_FN_PREFIX_RE = re.compile(
    r'^[ \t\r]*(?:@\w+(?:\([^)\n]*\))?[ \t\r]+)*(?:pub[ \t\r]+)?'
    r'(?:(?:io|async|alloc|blocking)[ \t\r]+)?$'
)


def _param_types(masked, path, name, raw_kind, kind, arity, after_name):
    """The LLVM parameter types of one registration, fail-closed on every token.

    `after_name` is the offset just past the name literal's closing quote; from
    there to the call's `)` is `, <ctx.ty_*>, ..., local_defs`. Balanced from the
    call's `(` so the ARGUMENT LIST may span lines, over MASKED text so a `)` in a
    comment cannot close the call early. (Being FOUND at all is
    `_REGISTER_CALL_RE`'s job, and is line-sensitive at one boundary -- see there.)
    """
    open_paren = masked.rfind('(', 0, after_name)
    depth, close = 0, None
    for i in range(open_paren, len(masked)):
        if masked[i] == '(':
            depth += 1
        elif masked[i] == ')':
            depth -= 1
            if depth == 0:
                close = i
                break
    if close is None:
        raise SystemExit("FAIL: %s: the register_rt_%s(ctx, '%s', ..) argument "
                         "list never closes" % (path, raw_kind, name))
    # The name literal is spaces in `masked`, so slicing by offset is exact
    # (mask_code preserves length).
    args = [a.strip() for a in masked[after_name:close].split(',')]
    if args and not args[0]:
        args.pop(0)          # the comma that ended the name literal
    if not args or args[-1] != _ARGS_TERMINATOR:
        raise SystemExit(
            "FAIL: %s: register_rt_%s(ctx, '%s', ..) does not end in `%s`; its "
            "last argument is %r.\n"
            "  See _ARGS_TERMINATOR -- without it the last argument silently "
            "becomes a PARAMETER."
            % (path, raw_kind, name, _ARGS_TERMINATOR,
               args[-1] if args else None))
    params = []
    for arg in args[:-1]:
        m = _TY_ARG_RE.match(arg)
        spelling = 'ty_' + m.group(1) if m else None
        if spelling not in _TY_TO_LLVM:
            raise SystemExit(
                "FAIL: %s: register_rt_%s(ctx, '%s', ..) passes %r, which is not "
                "one of %s.\n"
                "  Reported, not skipped -- see _TY_TO_LLVM. Add the spelling "
                "with the CodegenCtx field it\n"
                "  names, plus a fixture in "
                "scripts/check_rt_typed_names_evidence_selftest.py."
                % (path, raw_kind, name, arg,
                   '/'.join('ctx.%s' % s for s in sorted(_TY_TO_LLVM))))
        params.append(_TY_TO_LLVM[spelling])
    if arity is None:
        raise SystemExit(
            "FAIL: %s registers '%s' via register_rt_%s, whose suffix past the "
            "kind %r is not a parameter\n"
            "  count. It is cross-checked against the arguments passed, so it "
            "has to be readable; see resolve_arity."
            % (path, name, raw_kind, kind))
    if arity != len(params):
        raise SystemExit(
            "FAIL: %s registers '%s' via register_rt_%s -- arity %d -- but "
            "passes %d ctx.ty_* argument(s): %s.\n"
            "  A defect in the table regardless of what the runtime `.ll` says, "
            "so it is reported here and\n"
            "  not left to surface as a signature mismatch: the call emits an "
            "N-parameter declaration\n"
            "  under an M-parameter name, and if some `define` has the short "
            "shape then comparing only\n"
            "  the assembled signature would call it correct."
            % (path, name, raw_kind, arity, len(params), ', '.join(params)))
    return tuple(params)


def parse_registrations(path):
    """{name: (kind, (param, ...))} for every name Pass 1c registers.

    Both halves of the signature the table asserts, which is what criterion (b)
    compares against the real `define`. `parse_table` below is the kind-only view
    of the same parse -- one regex, one offset transfer, no fork.
    """
    # newline='' -- a lone `\r` is whitespace to the lexer but a NEWLINE token is
    # not, so `fn\rprintln(..) {}` is a definition while `fn\nprintln(..)` is a
    # parse error; translating one into the other makes a definition invisible.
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
            # script has no policy for -- exactly the case `--expect-names` cannot
            # see, because a new kind need not change the count. Fail rather than
            # skip: skipping silently re-opens both rot modes at once for the
            # newest, least-reviewed entry.
            raise SystemExit(
                "FAIL: %s registers '%s' via register_rt_%s, whose return kind "
                "is not one of %s.\n"
                "  Add it to _KIND_RETURN_SPELLINGS with the set of Vela "
                "return-type spellings that resolve\n"
                "  to its LLVM type (see CodegenCtx.resolve_vela_to_llvm_type), "
                "or None to skip criterion (c)\n"
                "  for it WITH A REASON -- `ptr` is the only such entry today and "
                "P-LIVE-059 is its reason.\n"
                "  Then add a selftest fixture. There is deliberately no way to "
                "add a kind without\n"
                "  touching this file."
                % (path, name, raw_kind,
                   '/'.join(sorted(_KIND_RETURN_SPELLINGS)))
            )
        entry = (kind, _param_types(masked, path, name, raw_kind, kind,
                                    resolve_arity(raw_kind, kind), m.end()))
        prev = table.get(name)
        if prev is not None and prev != entry:
            # One name registered twice with a different SIGNATURE is a bug in the
            # table itself, and "last one wins" would depend on registration
            # order. Report rather than pick. Widened from return-kind-only with
            # the rest of must-fix 2: agreeing on the return type and disagreeing
            # on the parameters is just as unresolvable.
            raise SystemExit(
                "FAIL: %s registers '%s' as both %s and %s"
                % (path, name,
                   format_signature(prev[0], list(prev[1])),
                   format_signature(entry[0], list(entry[1])))
            )
        table[name] = entry
    return table


def parse_table(path):
    """{name: 'ptr'|'void'|'i64'} -- the kind-only VIEW of parse_registrations, not
    a second parse. Kept because (a)/(c) are return-type claims and the generator
    imports exactly this."""
    return {name: entry[0]
            for name, entry in parse_registrations(path).items()}


def _skip_balanced(text, i, open_c, close_c):
    """`text[i]` is `open_c`; the index just past the matching close, or None.

    Spans newlines, so a signature broken across lines classifies; None becomes an
    UNPARSED finding in the caller rather than a guess."""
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

    ('def', None), ('decl', return_type), or None when unparseable. Masked text, so
    a `{` in a comment or string is not a body."""
    i = start
    n = len(masked)
    while i < n and masked[i] in ' \t':
        i += 1
    # Optional generic parameter list. Skipped, not rejected: `fn println<T>()` is
    # a definition whether or not this checker understands its type parameters.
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

    # No brace on the signature line. A body may still open on the next non-blank
    # line (src/tools/mod/namespace.vl already does); anything else, EOF included,
    # is an extern declaration.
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

    (defs, decls, unparsed, files_read): (path, line, name) triples, plus `ret` for
    decls. `unparsed` holds a `fn <table name>` whose signature could not be
    classified -- fail-closed: a construct this cannot read it cannot clear.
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
                         'construct is an unmeasured hole.')
    ap.add_argument('--evidence', default=None,
                    help='bridge/codegen/rt_typed_names.generated.tsv -- '
                         'criterion (b), source side. Optional HERE so the '
                         'self-test can exercise the pre-TD-OPT-05p behaviour; '
                         'MANDATORY on the vela_rt_typed_names_test rule, where '
                         'an optional attribute would let (b) be dropped by '
                         'deleting a line.')
    ap.add_argument('--expect-evidence-rows', type=int, default=None,
                    help='exact number of rows the TSV must hold. Required with '
                         '--evidence: set equality pins the name set and cannot '
                         'see a lost duplicate row.')
    args = ap.parse_args()
    if (args.evidence is None) != (args.expect_evidence_rows is None):
        ap.error('--evidence and --expect-evidence-rows must be given '
                 'together; a row count nobody chose is not a pin')

    # The FULL registrations -- `{name: (kind, params)}` -- because criterion (b)
    # compares both halves. `table` is the kind-only view the (a)/(c) scans want.
    registrations = parse_registrations(args.table)
    table = {name: entry[0] for name, entry in registrations.items()}
    if len(table) != args.expect_names:
        print("FAIL: %s registers %d names, expected %d.\n"
              "  If the table really changed, update --expect-names in the "
              "BUILD rule in the same\n"
              "  commit. If it did not, the parse broke and this gate was about "
              "to pass without scanning."
              % (args.table, len(table), args.expect_names))
        return 1

    with open(args.file_list, encoding='utf-8') as fh:
        paths = [ln.strip() for ln in fh if ln.strip()]
    if not paths:
        print("FAIL: --file-list is empty; nothing would be scanned")
        return 1

    defs, decls, unparsed, files_read = scan_sources(paths, set(table))
    # Every kind is printed, zero-entry ones included: a kind silently dropping
    # to 0 is a table edit worth seeing in the log.
    print("table: %s (%d names: %s)"
          % (args.table, len(table),
             ', '.join("%d %s" % (sum(1 for k in table.values() if k == kind),
                                  kind)
                       for kind in sorted(_KIND_RETURN_SPELLINGS))))
    print("scanned %d .vl files; %d declarations, %d definitions, %d unparsed, "
          "of table names"
          % (files_read, len(decls), len(defs), len(unparsed)))

    rc = 0
    # Reported but NOT returned on early: a corpus that also holds a real
    # definition should say so, and an early return hid exactly that in the
    # selftest's `bodied_brace_next_line` case.
    if not decls:
        print()
        print("FAIL: zero declarations of any table name were found.\n"
              "  The compilation set declares these functions in the dozens; "
              "finding none means the\n"
              "  scan matched nothing (fail-closed).")
        rc = 1

    if len(unparsed) > args.max_unparsed:
        print()
        print("FAIL: %d `fn <table name>` signature(s) could not be classified "
              "(max %d):" % (len(unparsed), args.max_unparsed))
        for path, line, name in sorted(unparsed):
            print("  %s:%d  fn %s ...   [unbalanced `(`/`<`, or no `(` at all]"
                  % (path, line, name))
        print("\n"
              "  Not classified means not cleared: this could be the very "
              "definition the gate exists to\n"
              "  find. Teach classify_fn the construct and add a fixture to "
              "check_rt_typed_names_selftest.")
        rc = 1
    if defs:
        print()
        print("FAIL: %d DEFINITION(s) of a Pass 1c registered name:" % len(defs))
        for path, line, name in sorted(defs):
            print("  %s:%d  fn %s(..) { .. }  [registered as %s]"
                  % (path, line, name, table[name]))
        print(
            "\n"
            "  Pass 1c declares these names before Pass 2 runs, so "
            "codegen_fn_decl takes its\n"
            "  `existing != 0` path and emits the body into a function whose "
            "declared return type comes\n"
            "  from the table -- `define void @f` ending in `ret i64 0`. Fix: "
            "rename the Vela function,\n"
            "  or drop the name from register_runtime_typed_fns_bridge / "
            "register_runtime_void_fns.\n"
            "\n"
            "  EXCEPTION -- a METHOD is a false positive here. `impl W { fn "
            "println(..) {} }` mangles to\n"
            "  @W.println and cannot shadow @println, but this scanner has no "
            "block context and will\n"
            "  report it. Zero such methods exist today. If you are looking at "
            "one, neither fix above\n"
            "  applies: teach the scanner impl context, do not rename the "
            "method.")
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
        print(
            "\n"
            "  The table declares this symbol with its kind's LLVM type in every "
            "module, including the\n"
            "  ones the source thinks return something else. Reconcile the "
            "declaration with the real\n"
            "  `define` in the runtime .ll, then update whichever side is wrong.\n"
            "  But if the spelling is merely a SYNONYM of the kind's LLVM type -- "
            "the way `u64` and `i64`\n"
            "  both resolve to ty_i64 -- the fix is to add it to "
            "_KIND_RETURN_SPELLINGS with the\n"
            "  resolution as the reason, not to rename the declaration. Its "
            "comment has the rule.")
        rc = 1

    # Criterion (b), source side. Runs after (a) and (c) so a table edit breaking
    # several criteria reports all of them; TD-OPT-05r is the worked example of a
    # first message sending the reader to the wrong file.
    evidence_rows = 0
    if args.evidence is not None:
        rows = parse_evidence(args.evidence, args.expect_evidence_rows)
        evidence_rows = len(rows)
        print("evidence: %s (%d rows for %d names)"
              % (args.evidence, len(rows), len({r[0] for r in rows})))
        problems = check_evidence(rows, registrations, args.evidence,
                                  frozenset(_KIND_RETURN_SPELLINGS))
        if problems:
            print()
            print("FAIL: %d criterion-(b) problem(s) -- the table's claim about "
                  "a name does not match the\n"
                  "      hand-written `define` the TSV cites for it:"
                  % len(problems))
            for p in problems:
                print("  %s" % p)
            print()
            print(
                "  Criterion (b) is 'the real `define`'s signature -- return "
                "type AND parameters -- is\n"
                "  what the table states'. Fix the table's kind infix, or the "
                "registration's ctx.ty_*\n"
                "  arguments, or -- if the `.ll` genuinely moved -- regenerate "
                "the TSV with\n"
                "  scripts/gen_rt_typed_names_tsv.py and review the diff.\n"
                "  Do not hand-edit the TSV to make this pass: "
                "//bootstrap/stage2:rt_typed_names_tsv_regen_test\n"
                "  regenerates it and will disagree.\n"
                "\n"
                "  EXCEPTION -- a `cannot read <file>` finding above is NOT a "
                "stale TSV, and regenerating\n"
                "  cannot help: the regen test has its own `srcs` and would still "
                "see the file. It means the\n"
                "  cited `.ll` is missing from //bootstrap/stage2:"
                "rt_typed_names_test's `evidence_srcs`, hence\n"
                "  from this test's runfiles. Add it there -- in practice, grow "
                "_RT_EVIDENCE_LL in\n"
                "  bootstrap/stage2/BUILD.bazel, which is both gates' corpus.")
            rc = 1

    if rc == 0:
        if args.evidence is not None:
            print()
            print("PASS: criterion (b) -- all %d names have evidence, %d rows; "
                  "every cited `define` agrees with\n"
                  "      the table on the RETURN TYPE AND THE PARAMETERS. "
                  "Against the hand-written .ll, NOT\n"
                  "      the linked artifact: that is TD-OPT-05p phase 2, and "
                  "scripts/vela_rt_evidence.py is\n"
                  "      canonical for the rest of the limits."
                  % (len(table), evidence_rows))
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

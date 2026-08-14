#!/usr/bin/env python3
r"""The Pass 1c REGISTRATION PARSE: which names `typed_abi_rt.vl` registers.

`bootstrap/stage2/bridge/codegen/typed_abi_rt.vl` hands the bridge compiler a
hand-written table of runtime function signatures by calling nine
`register_rt_<kind><arity>(ctx, "<name>", <ctx.ty_*>..., local_defs)` helpers.
This module reads those calls and nothing else. `scripts/check_rt_typed_names.py`
owns the POLICY -- which kinds exist, which source spellings each admits, and
the report -- and imports this for the parse.

THE THIRD MEMBER OF THE PARSER FAMILY, AND THE SPLIT IS THE SAME ONE TWICE OVER:

    `.ll`  `define` headers        -> scripts/vela_ll_defines.py
    `.vl`  `fn` headers            -> scripts/vela_vl_fn_classify.py
    `.vl`  registration calls      -> THIS FILE

Each has its own self-test, because each is a parser a threshold-0 gate's
verdict rests on and a parser that silently stops matching reports PASS over
whatever it stopped seeing. `//bootstrap/tests:check_rt_typed_names_selftest` is
this module's: every case there calls `parse_registrations` in-process and
compares the dict it returns.

NINE FAIL-OPEN HOLES HAVE BEEN FOUND IN THIS GATE'S REGISTRATION
DETERMINATION, ACROSS THREE MODULES, ALL SILENT, AND THIS IS THE CANONICAL LIST
------------------------------------------------------------------------------
"In this parse" is what this heading said and it was too narrow twice over:
holes 6, 7 and 8 are in `vela_vl_fn_classify` and `vela_source_mask`, not in the
pattern below. What the list is really about is everything that decides WHICH
NAMES THE TABLE REGISTERS, and that spans three modules -- this one, the masker
whose buffer it reads, and the `fn`-header parser the resulting names are then
applied to.

Everything downstream -- the definition scan, criterion (c), criterion (b)'s set
equality, the TSV -- is applied to whatever this produces, so a name it drops is
checked by NOTHING and needs no TSV row; and `--expect-names` cannot see a drop,
because a drop and an addition leave the count unmoved.

  1. an ENUMERATED kind alternation (`register_rt_(ptr|void)\w*`), so
     `register_rt_i64_2` matched nothing -- P-LIVE-075, TD-OPT-05e phase 2b;
  2. `\([ \t]*ctx`, which cannot cross a newline, so `register_rt_ptr3(` + a
     newline + `ctx, ..)` parsed to nothing -- TD-OPT-05p phase 1 review;
  3. `ctx[ \t]*,`, the same hole one position over -- TD-OPT-05u;
  4. `\r` between the helper name and its `(`, found by auditing all four
     whitespace positions rather than only the reported one -- TD-OPT-05u;
  5. a `/* */` COMMENT spanning a newline before the `(`. The lexer consumes a
     block comment's own newlines inside `skip_whitespace_and_comments`, BEFORE
     the ASI check, so `register_rt_ptr1 /* smuggled\n */ (ctx, "str_eq", ..)`
     IS a call and `[ \t\r]*` over an unfolded mask could not cross it --
     TD-OPT-05u review, reproduced on the real table: 51 names, `str_eq` absent,
     PASS, `--expect-names 51` untouched;
  6. the same lexer fact one file over, in `vela_vl_fn_classify`'s
     `_FN_HEAD_TEMPLATE` -- `KwFn` is not in `ends_stmt`, so `pub fn` + a
     newline + `str_eq(..) bool { .. }` is a real definition and was INVISIBLE;
  7. and it was not even this pattern: `vela_source_mask.mask_code` scanned a
     single-line RAW string with escape processing, which the lexer does not, so
     `if slen(r"\") > 0 { register_rt_ptr1(ctx, "str_eq", ..) }` had
     `register_rt_ptr1(ctx,` blanked out of the buffer entirely. Not a missed
     match -- a token that did not EXIST, which is why `_account_for_every_token`
     counted 60 and reported 0 unaccounted. TD-OPT-05u iteration-2 review;
  8. the masker again, one branch over: a `\` immediately before a newline
     inside an ORDINARY string, which both lexers swallow and it refused to
     cross, so the literal ended one delimiter early and a WHOLE LIVE LINE was
     blanked from column 1. Same end-to-end result -- 51 names, `str_eq` absent,
     60 tokens, 0 unaccounted, PASS. TD-OPT-05u iteration-3 review;
  9. the masker's CHAR-LITERAL branch, an anchored regex where the lexer has a
     five-line function -- so `''`, `'` + newline + `'`, `'\` + newline + `'`,
     `'ab'` and `'\x41'` are each ONE token it refused, and it fell back to
     blanking the rest of the LINE. Same end-to-end result again: 51 names,
     `str_eq` absent, 60 tokens, 0 unaccounted, PASS. **FOUND BY MACHINE, not by
     review** -- `//bootstrap/tests:mask_lexer_oracle`, on its first run, across
     hundreds of generated grid files. TD-OPT-05u iteration 4.

FIVE of the nine are one lexer misunderstanding: **whether a `\n` between two
tokens is a Newline token is a property of the PRECEDING TOKEN, not of the
whitespace** (`ends_stmt`, src/token/token.vl:395-421). **EIGHT of the nine were
not reachable on the tree when they were found** -- only hole 1 was, and
`vela_source_mask.py` carries the per-hole measurement. Reachability is
therefore not why any of them mattered, and it says nothing about the next one.

Holes 7, 8 and 9 are why `_account_for_every_token` is not sufficient on its own
and why `scripts/vela_source_mask.py` is load-bearing for this gate's
fail-closedness: the backstop's input is the masked buffer, so the masker cannot
be backstopped by it. What backstops the masker is
`//bootstrap/tests:mask_lexer_oracle`, which drives the real lexer rather than
re-deriving it. The first eight were found by hand; the ninth was that target's,
on its first run, which is the only evidence that matters about whether the
mechanism works.
"""

import re

# The masker is not a convenience here. `_account_for_every_token` asserts the
# COMPLEMENT of a match, over this buffer, so a mask that removes a live token is
# fail-OPEN for this module specifically -- holes 7, 8 and 9. That module's docstring
# is canonical for the rule that follows: the axis is whether the masker's
# LITERAL END POSITION is the lexer's, not whether it masks more or less.
from vela_source_mask import mask_code  # noqa: E402
# The one spelling of `<ret> (<p0>, <p1>)`, shared with the `.ll` header parser
# so the registration side and the `define` side cannot drift apart on the
# formatting of the thing they are compared by.
from vela_ll_defines import format_signature  # noqa: E402

# THE MULTI-LINE REPORTS, as constants rather than literals concatenated at the
# raise/print sites. Same content, wrapped to the column these scripts use; a
# triple-quoted block is one source line per printed line where the concatenated
# form was closer to two, which is what keeps this file inside the 700-LOC cap
# without deleting a diagnostic.
_UNKNOWN_KIND_HELP = """
  Add it to _KIND_RETURN_SPELLINGS in scripts/check_rt_typed_names.py -- which
  owns the kind policy and passes its keys in here -- with the set of Vela
  return-type spellings that resolve to its LLVM type (see
  CodegenCtx.resolve_vela_to_llvm_type), or None to skip criterion (c) for it
  WITH A REASON -- `ptr` is the only such entry today and P-LIVE-059 is its
  reason. Then add a selftest fixture: there is deliberately no way to add a
  kind without touching that file."""

_UNACCOUNTED_HELP = """
  The fail-CLOSED backstop, and deliberately not a statement about any shape:
  NINE fail-open holes have been found in this gate's registration
  determination, across three modules, all silent -- so the invariant is
  'nothing here uses the token for a third purpose' rather than a list of
  spellings. If the construct IS a call the compiler makes, the pattern is wrong
  -- settle it against THE COMPILER THAT BUILDS THE FILE, which for bridge/ is
  bootstrap/stage1/velac1 and not the stage2 sources this module cites as the
  specification; compile a probe of the shape and look for the call. Then widen
  the pattern and add a fixture in check_rt_typed_names_selftest.py. If it is not
  a call, write it so it does not look like one; do not silence this by narrowing
  the token pattern."""

_NO_NAME_HELP = """
  The name must be the next thing after `ctx,` with only whitespace between --
  a COMMENT there is legal Vela and is deliberately not read, because `\\s*"`
  cannot cross a `/*`, and guessing the offset is how a phantom name gets
  registered. Write the literal without one."""

_ARITY_HELP = """
  A defect in the table regardless of what the runtime `.ll` says, so it is
  reported here and not left to surface as a signature mismatch: the call emits
  an N-parameter declaration under an M-parameter name, and if some `define` has
  the short shape then comparing the assembled signature would call it correct."""

# `register_rt_ptr0(ctx, "n", local_defs)`, `register_rt_i64_2(ctx, "n",
# ctx.ty_ptr, ctx.ty_i64, local_defs)`.
#
# BOTH HALVES OF THE SIGNATURE ARE READ: the kind infix is the return type, the
# arity suffix is the parameter COUNT, and the `ctx.ty_*` arguments between the
# name literal and the `local_defs` terminator are the parameter TYPES. Until
# review of TD-OPT-05p phase 1 only the kind was read, which made criterion (b)
# return-type-only while four carriers claimed otherwise and let both reviewers
# demonstrate mutations passing green (`slice` registered `(i64, i64, i64)`
# against a real `ptr (ptr, i64, i64)`). The class 05p exists to mechanise was
# itself a PARAMETER entry, `byte_at` p0 `i64` -> `ptr`, 1036 sites. RED now.
#
# THE SUFFIX IS CAPTURED WHOLE AND THE KIND IS RESOLVED AFTERWARDS. It must not be
# an alternation of the kinds this script knows, and that is the single most
# important line in this file. An alternation is fail-open against **the file
# being scanned**; P-LIVE-075 is canonical for the two demonstrations: phase 2b's
# `register_rt_i64_2` matching nothing at all, and the worse general case where a
# SWAPPED kind leaves the count at 51 so `--expect-names` says nothing while
# `str_eq` is registered over its real bodied definition (rc 0, reproduced). So
# `--expect-names` is NOT the backstop for a new kind: it reacts to a count
# change, and a new kind need not change the count. What is, is that an
# unrecognised kind HARD-FAILS in parse_registrations, possible only because the
# pattern matches every `register_rt_*` call. _TY_TO_LLVM does the same for the
# PARAMETERS.
#
# THE REQUIRED COMMA after `ctx` IS THE DISCRIMINATOR, NOT THE WHITESPACE CLASS:
# helper DEFINITIONS have `ctx:`, and no whitespace class admits `:`. MEASURED on
# the real table over its 9 definitions, `\(\s*ctx\s*,` gives 51 matches and 0
# hits on the 9; `\(\s*ctx\b` gives 60 and 9. Phase 1 said the whitespace class
# did the excluding and was corrected in review.
#
# THE LEXER RULE, STATED ONCE, BECAUSE FIVE SEPARATE HOLES CAME OUT OF GETTING IT
# WRONG; every boundary below is settled by it plus `parse_postfix`
# (src/parser/expr.vl:169-215). `\r` is whitespace and never a token
# (skip_whitespace_and_comments, src/lexer/lexer.vl:364-398). A `\n` is a Newline
# token only when `ends_stmt(previous token)` holds (src/token/token.vl:395-421);
# otherwise `next_token` consumes it and recurses (lexer.vl:87-95). And a `/* */`
# comment's OWN newlines are consumed inside skip_whitespace_and_comments BEFORE
# that check runs, so a block comment spanning lines is inline whitespace, while
# a `//` comment stops AT its newline and hands it over. Compiled: `take /* x
# \ny */ (1, 2)` emits the call, `take /* c */\n(1, 2)` and `take // c\n(1, 2)`
# do not. The token before boundary 1 is an Ident, for which `ends_stmt` is true.
#
# THE TABLE IS COMPILED BY velac1, NOT BY THE COMPILER THOSE FILES DESCRIBE, AND
# THE CITATIONS ABOVE ARE THE SPECIFICATION RATHER THAN THE IMPLEMENTATION.
# `bridge/**` is built by `bootstrap/stage1/velac1` (rt_typed_names_test.bzl's
# false-positive tally says so: "under bridge/ (velac1 compiles those, not
# velac2_bootstrap)"). `src/lexer/lexer.vl` and `src/parser/expr.vl` are the
# stage2 SELF-HOSTED compiler -- cited because they are the readable statement of
# the rule both implement, not because they are what runs. MEASURED against
# velac1, one probe per shape, `const y = take(..)` with the boundary broken:
# position 1 agrees on all EIGHT of its shapes (space, tab, `\r`, a block comment
# on one line, a block comment spanning a newline -> all rc 0 with a real
# `call i64 @take`; a bare newline, `/* c */` then a newline, and `// c` then a
# newline -> all rc 1, no call), and so do positions 2 and 4. **Position 3
# DIVERGES**, and it is THE ONE SURVIVING ROW of that register: WHERE THE CITED
# SPECIFICATION AND THE COMPILER THAT RUNS DISAGREE IS TABULATED ONCE, IN
# `scripts/vela_source_mask.py`'s DOCSTRING, which is canonical for the lexer
# rules and for where `//bootstrap/tests:mask_lexer_oracle`'s authority stops.
# The register carries three rows and REFUTES two of them, so do not read "three
# divergences" out of it: row 2 is same-extent and same-outcome under both, and
# row 3 (`''`) is rc 0 WITH A REAL CALL under velac1, which is not a rejection at
# all. What survives is position 3's row alone, and THAT one is permissive-side
# -- the cited spec accepts, velac1 rejects -- which is why the phantom paragraph
# below is the argument that licenses positions 2 and 3 to be permissive and
# position 1 not to be. Do not "fix" position 3 by narrowing it: that reopens
# hole 3, and stage2's own parser (expr.vl:209) does accept it.
#
#   1. name -> `(`   `[ \t\r]*` over a buffer masked with
#      `fold_block_comment_newlines=True`. NOT `\s`: a bare newline here ends the
#      statement, so widening would invent a registration the compiler does not
#      make (pinned by `newline_between_helper_name_and_paren_is_not_a_call`).
#      But a block comment IS crossable and the masker preserved its newlines, so
#      `register_rt_ptr1 /* smuggled\n */ (ctx, "str_eq", ..)` parsed to NOTHING:
#      on the real table 51 names, `str_eq` absent, the gate PASSED and
#      `--expect-names 51` untouched -- HOLE 5 in the docstring list, admitting the
#      one name P-LIVE-077 says must never be registered. Folding the comment's
#      newlines (and ONLY a block comment's -- vela_source_mask is canonical for
#      the asymmetry) makes this position mean what the lexer means.
#   2. `(` -> `ctx`  `\s*`  skip_newlines() runs right after the LParen is
#      consumed (advance_pos() at expr.vl:192, skip_newlines() at :194). Widened
#      by TD-OPT-05p phase 1;
#      `register_rt_ptr3(\n    ctx, "slice", ..)` had parsed to nothing.
#   3. `ctx` -> `,`  `\s*`  skip_newlines() runs after each parsed argument
#      (expr.vl:209). Widened by TD-OPT-05u, the residual half of that hole --
#      `register_rt_ptr1(ctx\n , "x", ..)` had parsed to ZERO registrations.
#   4. `,` -> name   `\s*` in `_NAME_AT_RE`, which matches the RAW buffer.
#      skip_newlines() runs after `expect(Comma)` (expr.vl:202-203), so
#      `register_rt_ptr1(ctx,\n    "name", ..)` is legal and idiomatic, and
#      `[ \t\r]*` here HARD-FAILED it: fail-closed, but on innocent code. The
#      lexer/parser justification beside it is the whole reason and is sufficient
#      alone; a clause here used to add that "position 2 was widened in
#      TD-OPT-05p because a real registration was already wrapped that way",
#      which is FALSE -- no registration has ever been wrapped at any boundary in
#      any of the table's 10 revisions. It was a shape a review constructed.
#      The rationale that stood here (`\s*`
#      "would run through the MASKED name literal") was wrong; this pattern
#      matches `raw`, where the literal is intact. It stays fail-closed against
#      a comment: `\s*"` cannot cross a `/*`, and that RAISES with a line:col.
#
# NO NEXT SHAPE IS BEING ENUMERATED HERE. Nine holes across five reviews is the
# evidence that widening one more position is the wrong move (P-LIVE-075 is
# canonical for closing the CLASS), so `_account_for_every_token` is the
# shape-independent backstop: every live `register_rt_*` token must be a matched
# registration or a helper definition, anything else raises. Holes 7, 8 and 9 got
# past it, one level down, and are the module docstring's last three entries; what
# backstops THAT level is //bootstrap/tests:mask_lexer_oracle -- which is where
# hole 9 came from.
#
# Matched against MASKED text so a commented-out registration is not read as
# live, then the name taken from RAW at the same offset -- mask_code blanks string
# literals and preserves length, which makes the transfer exact. It cannot
# manufacture a PHANTOM registration: all three anchors -- `register_rt_`, `ctx`
# and the comma -- must survive masking, i.e. must be live code, and mask_code
# blanks comment and string bytes to spaces, which no anchor matches. MEASURED
# over 25 shapes for TD-OPT-05u (`//`, `/* */`, a NESTED `/* /* */ */` and an
# unterminated block comment spanning the newline, a DEC-041 triple-quoted
# string, a single-line string, head-in-comment with a live tail and the
# reverse, at the helper-name, `(`->`ctx` and `ctx`->`,` boundaries): every one
# either agrees with the compiler or raises. The load-bearing ones are fixtures.
# ONE RESIDUAL FALSE POSITIVE, since "cannot manufacture a phantom" would
# otherwise overstate it: `register_rt_ptr1("x"\n ctx, "n", ..)` IS read as a
# registration, because the blanked bytes are an extra ARGUMENT rather than an
# anchor. Position 3's velac1 divergence above is the same thing.
#
# WHY A PHANTOM IS TOLERABLE AND A DROPPED NAME IS NOT -- the whole asymmetry
# between positions 2/3 and position 1. A phantom can only ADD a name. That
# moves `len(table)`, so `--expect-names` fails loudly; it adds checks rather
# than removing them (the new name is scanned for definitions, compared against
# its spellings, and demanded a TSV row); and colliding with a real entry at a
# different signature raises `registers 'x' as both`. There is NO phantom that
# subtracts a name or silences a finding. A missed match is the exact opposite
# on every count, which is why position 1 may not be widened.
#
# THIS ARGUMENT IS ABOUT THIS PATTERN'S WHITESPACE POSITIONS AND DOES NOT EXTEND
# TO THE MASKER, WHICH IS WHERE ITS EARLIER FORM WAS WRONG. It used to be stated
# as monotonicity -- "a permissive reading is additive, and additive is safe" --
# and applied to `vela_source_mask` as well, where it is FALSE. Monotonicity
# holds only while the masker's literal END POSITION agrees with the lexer's.
# When it does not, the two scanners resynchronise one delimiter out of phase and
# the code/literal polarity INVERTS for the rest of the region: additive on one
# side of the resync, SUBTRACTIVE on the other, and the subtractive half deletes
# live code from the buffer this pattern is matched against. Hole 8 is exactly
# that, and it is fail-open. `scripts/vela_source_mask.py` is canonical; over-
# versus under-mask is not the axis and must not be reintroduced as one.
#
# DO NOT REST THIS ON "IT IS A PARSE ERROR SO IT DOES NOT BUILD", which is what
# stood here. True of that one shape -- measured, rc 1 and zero `define`s -- and
# false as a rule: velac1 RECOVERS from other parse errors and still emits.
# `pub fn str_eq` + a newline + `(a: string, b: string) bool { .. }` is rc 0 with
# a real `define linkonce_odr i64 @str_eq`, measured. "The compiler rejects it"
# is not available as a safety argument in this file.
_REGISTER_CALL_RE = re.compile(r'\bregister_rt_(\w+)[ \t\r]*\(\s*ctx\s*,')
# Every `register_rt_*` token, whatever follows it: the input to the backstop.
_REGISTER_TOKEN_RE = re.compile(r'\bregister_rt_\w+')
# A helper DEFINITION, which is the one legitimate non-registration use of the
# token. `fn` then the name: `\s+` because `KwFn` is NOT in `ends_stmt`, so a
# newline after `fn` is not a token at all (the same lexer fact that made three
# shapes invisible to vela_vl_fn_classify -- see its `_FN_HEAD_TEMPLATE`).
_HELPER_DEF_RE = re.compile(r'\bfn\s+(?=register_rt_\w)')
_NAME_AT_RE = re.compile(r'\s*"([^"\n]+)"')
_TY_ARG_RE = re.compile(r'\Actx\.ty_(\w+)\Z')

# The parameter half of criterion (b): the `CodegenCtx` type field a registration
# passes, mapped to the LLVM spelling the TSV uses. None is speculative -- measured
# over the 64 `ctx.ty_*` arguments the 51 registrations pass: `ty_i64` 45,
# `ty_ptr` 14, `ty_i32` 4 (__vela_get_arg_cstr, __libc_exit,
# __vela_eventfd_signal_fd, __vela_proc_exit), `ty_i1` 1 (__vela_bool_to_string,
# whose real `define` is `ptr (i1)`). `ty_void` is mapped for completeness: not a
# legal parameter type anywhere, so using it is a defect -- but one this gate
# should NAME rather than raise on. FAIL CLOSED, exactly as resolve_kind does: an
# unrecognised `ctx.ty_*` spelling is a hard error quoting the token, never a
# dropped parameter. Dropping one turns `ptr (ptr, i64, i64)` into
# `ptr (ptr, i64)`, a DIFFERENT wrong claim that is internally consistent and
# compares EQUAL to a short TSV row. P-LIVE-075 one level down.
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
# means, instead of the last argument becoming a parameter.
_ARGS_TERMINATOR = 'local_defs'


def resolve_kind(raw, kinds):
    """`'ptr3'`/`'void1'`/`'i64_2'` -> `'ptr'`/`'void'`/`'i64'`; None if unknown.

    `raw` is the WHOLE suffix of `register_rt_<raw>`, kind infix and arity together,
    because the pattern cannot know where one ends without enumerating the kinds --
    the thing it must not do. Longest key first, so a future kind extending another
    (`i64` vs a hypothetical `i6`) resolves to the more specific one.

    `kinds` is the caller's kind policy -- `check_rt_typed_names.py`'s
    `_KIND_RETURN_SPELLINGS` keys, passed in for the same reason
    `vela_rt_evidence.check_evidence` takes them: this module is imported BY that
    one, so it is the same list and not a second copy."""
    for kind in sorted(kinds, key=len, reverse=True):
        if raw.startswith(kind):
            return kind
    return None


def resolve_arity(raw, kind):
    """The declared parameter count in `register_rt_<kind><arity>`; None if unread.

    `'ptr3'` -> 3, `'i64_2'` -> 2 (the `_` exists so the helper does not read as
    arity 642), `'ptr0'` -> 0. Cross-checked against the `ctx.ty_*` arguments
    passed: `register_rt_ptr3` with two of them is a defect whatever the `.ll`
    says. None -- not a guess -- for any other suffix."""
    m = re.match(r'\A_?(\d+)\Z', raw[len(kind):])
    return int(m.group(1)) if m else None


def _param_types(masked, path, name, raw_kind, kind, arity, after_name):
    """The LLVM parameter types of one registration, fail-closed on every token.

    `after_name` is the offset just past the name literal's closing quote; from
    there to the call's `)` is `, <ctx.ty_*>, ..., local_defs`. Balanced from the
    call's `(` so the ARGUMENT LIST may span lines, over MASKED text so a `)` in a
    comment cannot close the call early. (Being FOUND at all is
    `_REGISTER_CALL_RE`'s job, line-sensitive at one boundary.)"""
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
    # The name literal is spaces in `masked`; mask_code preserves length, so
    # slicing by offset is exact.
    args = [a.strip() for a in masked[after_name:close].split(',')]
    if args and not args[0]:
        args.pop(0)          # the comma that ended the name literal
    if not args or args[-1] != _ARGS_TERMINATOR:
        raise SystemExit(
            "FAIL: %s: register_rt_%s(ctx, '%s', ..) does not end in `%s`; its "
            "last argument is %r.\n  See _ARGS_TERMINATOR -- without it the last "
            "argument silently becomes a PARAMETER."
            % (path, raw_kind, name, _ARGS_TERMINATOR,
               args[-1] if args else None))
    params = []
    for arg in args[:-1]:
        m = _TY_ARG_RE.match(arg)
        spelling = 'ty_' + m.group(1) if m else None
        if spelling not in _TY_TO_LLVM:
            raise SystemExit(
                "FAIL: %s: register_rt_%s(ctx, '%s', ..) passes %r, which is not "
                "one of %s.\n  Reported, not skipped -- see _TY_TO_LLVM. Add the "
                "spelling with the CodegenCtx field it\n  names, plus a fixture "
                "in scripts/check_rt_typed_names_evidence_selftest.py."
                % (path, raw_kind, name, arg,
                   '/'.join('ctx.%s' % s for s in sorted(_TY_TO_LLVM))))
        params.append(_TY_TO_LLVM[spelling])
    if arity is None:
        raise SystemExit(
            "FAIL: %s registers '%s' via register_rt_%s, whose suffix past the "
            "kind %r is not a parameter\n  count. It is cross-checked against "
            "the arguments passed, so it has to be readable; see resolve_arity."
            % (path, name, raw_kind, kind))
    if arity != len(params):
        raise SystemExit(
            "FAIL: %s registers '%s' via register_rt_%s -- arity %d -- but "
            "passes %d ctx.ty_* argument(s): %s."
            % (path, name, raw_kind, arity, len(params), ', '.join(params))
            + _ARITY_HELP)
    return tuple(params)


def _at(raw, offset):
    """(line, col, source line) for an offset into RAW, 1-based.

    A byte offset is not an actionable diagnostic; every failure below that can
    name a position names it this way. The whole LINE and not a window from the
    offset, because `const smuggle = register_rt_ptr1` only reads as a third use
    of the token if what precedes it is shown -- the backstop's own case."""
    bol = raw.rfind('\n', 0, offset) + 1
    eol = raw.find('\n', offset)
    text = raw[bol:eol if eol >= 0 else len(raw)].strip()
    return (raw.count('\n', 0, offset) + 1, offset - bol + 1,
            text if len(text) <= 76 else text[:73] + '...')


def _account_for_every_token(masked, raw, path, calls):
    """Every live `register_rt_*` token is a registration or a helper definition.

    THE BACKSTOP FOR THE CLASS, AND IT IS SHAPE-INDEPENDENT ON PURPOSE. The
    module docstring enumerates the nine fail-open holes; five of them were
    spellings the compiler reads as a call and `_REGISTER_CALL_RE` did not, and
    every one was SILENT -- the name left the table, and `--expect-names` cannot
    see a dropped name because a drop and an addition leave the count unmoved.
    Widening position N+1 fixes the reported shape and leaves N+2; P-LIVE-075 is
    canonical for closing the class instead. So instead of asking "which
    spellings are a call", this asks the complement. The token `register_rt_` is
    written in this table for no other purpose, so ANY occurrence that is neither
    a matched registration nor a `fn register_rt_*` helper definition is
    something this parser did not understand, whatever it looks like. Measured:
    60 tokens = 51 registrations + 9 definitions, 0 unaccounted. Returns
    `(tokens, definitions)` to report.

    QUALIFIED, BECAUSE HOLE 7 DEFEATED EXACTLY THIS: "any occurrence" is any
    occurrence THE MASKER LEAVES LIVE. The input is `masked`, so a token inside
    an over-masked span is not unaccounted -- it does not exist, and the count
    above is a sum of three numbers all taken after the over-mask. A masker bug
    is therefore invisible here BY CONSTRUCTION and `scripts/vela_source_mask.py`
    is where that is guarded; this cannot be its own backstop.

    WHAT CONFINES REGISTRATIONS TO THE ONE FILE THIS RUNS OVER, WHICH WAS AN
    UNSTATED INVARIANT. The gate calls this on `--table` only. What makes that
    sufficient is that `rt_declare` and the nine `register_rt_*` helpers are
    declared `fn`, not `pub fn` (typed_abi_rt.vl:296 and :329-439) -- Pass 1c's
    only exported entry points are `register_runtime_typed_fns_bridge` and
    `register_runtime_void_fns`, so a registration cannot be WRITTEN anywhere
    else. Measured: 0 `register_rt_*` tokens anywhere under `bridge/` outside
    the table. That is a property of the table, not of this parser: **making any
    helper `pub` means this backstop's corpus has to grow to every file that
    could then call it**, and nothing else in the build would notice.

    The token is not globally reserved, which is the reason to say `bridge/` and
    not "the tree": `src/codegen/typed_abi.vl` has an unrelated 5-call
    `register_rt_ret(ctx, "List.len", "i64")` family in the SELF-HOSTED
    compiler. Running this over that file hard-fails on the unknown kind `ret`
    rather than inventing entries -- the fail-closed direction, and the reason a
    widened corpus would be an edit somebody has to think about."""
    call_at = {m.start() for m in calls}
    def_at = {m.end() for m in _HELPER_DEF_RE.finditer(masked)}
    tokens = list(_REGISTER_TOKEN_RE.finditer(masked))
    both = sorted(call_at & def_at)
    if both:
        line, col, text = _at(raw, both[0])
        raise SystemExit(
            "FAIL: %s:%d:%d: `%s` reads as a helper DEFINITION and a "
            "registration at once.\n  The two are meant to be disjoint (a "
            "definition has `ctx:`, a registration `ctx,`),\n  so one pattern "
            "has been loosened past the other; fix that, not the count."
            % (path, line, col, text))
    unaccounted = [m for m in tokens
                   if m.start() not in call_at and m.start() not in def_at]
    if unaccounted:
        line, col, text = _at(raw, unaccounted[0].start())
        raise SystemExit(
            "FAIL: %s: %d live `register_rt_*` token(s) are neither a "
            "registration this parser\n"
            "      matched nor a `fn register_rt_*` helper definition. First at "
            "%d:%d --\n"
            "        %s\n"
            "      %d token(s) total, %d matched as registrations, %d as "
            "definitions."
            % (path, len(unaccounted), line, col, text,
               len(tokens), len(call_at), len(def_at))
            + _UNACCOUNTED_HELP)
    return len(tokens), len(def_at)


def parse_registrations(path, kinds, stats=None):
    """{name: (kind, (param, ...))} for every name Pass 1c registers.

    Both halves of the signature the table asserts, which is what criterion (b)
    compares against the real `define`. `parse_table` below is the kind-only view
    of the same parse -- one regex, one offset transfer, no fork. `kinds` is the
    caller's kind policy; see `resolve_kind`. `stats`, if given, is a dict this
    fills with the token accounting -- an out-parameter rather than a print,
    because the TSV GENERATOR imports this function and anything written to
    stdout here lands in the generated file."""
    # newline='' -- a lone `\r` is whitespace to the lexer, and translating it to
    # `\n` would move a boundary this parser reads as significant.
    with open(path, encoding='utf-8', errors='replace', newline='') as fh:
        raw = fh.read()
    # fold_block_comment_newlines: boundary 1 is `[ \t\r]*`, and the lexer treats
    # a block comment's own newlines as inline whitespace. See the pattern above.
    masked = mask_code(raw, fold_block_comment_newlines=True)
    if len(masked) != len(raw):
        raise SystemExit("FAIL: masker changed the length of %s" % path)
    calls = list(_REGISTER_CALL_RE.finditer(masked))
    tokens, defs = _account_for_every_token(masked, raw, path, calls)
    if stats is not None:
        stats.update(tokens=tokens, registrations=len(calls), definitions=defs)
    table = {}
    for call in calls:
        m = _NAME_AT_RE.match(raw, call.end())
        if m is None:
            line, col = _at(raw, call.end())[:2]
            raise SystemExit(
                "FAIL: %s:%d:%d: register_rt_%s(ctx, ..) is not followed by a "
                "string literal name." % (path, line, col, call.group(1))
                + _NO_NAME_HELP)
        raw_kind, name = call.group(1), m.group(1)
        kind = resolve_kind(raw_kind, kinds)
        if kind is None:
            # Reached whenever the table grows a return kind this script has no
            # policy for -- the case `--expect-names` cannot see, because a new
            # kind need not change the count. Fail rather than skip: skipping
            # re-opens both rot modes at once for the least-reviewed entry.
            raise SystemExit(
                "FAIL: %s registers '%s' via register_rt_%s, whose return kind "
                "is not one of %s." % (path, name, raw_kind,
                                       '/'.join(sorted(kinds)))
                + _UNKNOWN_KIND_HELP)
        entry = (kind, _param_types(masked, path, name, raw_kind, kind,
                                    resolve_arity(raw_kind, kind), m.end()))
        prev = table.get(name)
        if prev is not None and prev != entry:
            # One name registered twice with a different SIGNATURE is a bug in
            # the table, and "last one wins" would depend on registration order.
            # Report rather than pick. Widened from return-kind-only in 05p:
            # agreeing on the return type and disagreeing on the parameters is
            # just as unresolvable.
            raise SystemExit(
                "FAIL: %s registers '%s' as both %s and %s"
                % (path, name,
                   format_signature(prev[0], list(prev[1])),
                   format_signature(entry[0], list(entry[1])))
            )
        table[name] = entry
    return table


def parse_table(path, kinds):
    """{name: 'ptr'|'void'|'i64'} -- the kind-only VIEW of parse_registrations.

    THE ONLY IMPLEMENTATION OF IT, which it was not until TD-OPT-05u iteration 4.
    `check_rt_typed_names.parse_table` had its own identical comprehension and
    this one had ZERO callers, so the docstring that stood here ("the generator
    imports exactly this") was false, and the self-test's `parse_table must stay a
    VIEW of the one parse` guard covered the checker's copy only -- an unguarded
    second copy of exactly the function whose duplication produced TD-OPT-05p's
    return-type-only criterion (b). The checker now binds its kind policy and
    calls this."""
    return {name: entry[0]
            for name, entry in parse_registrations(path, kinds).items()}

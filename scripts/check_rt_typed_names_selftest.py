#!/usr/bin/env python3
r"""Self-test for the Pass 1c REGISTRATION PARSE -- `parse_registrations`.

Every check here calls the checker's parser IN-PROCESS and compares the dict it
returns. Nothing here spawns a process; the end-to-end half -- criterion (c)'s
spelling policy and the gate's reporting -- is
`check_rt_typed_names_policy_selftest.py`, and that boundary is what the two
files are split on.

WHAT THE PARSE HAS TO GET RIGHT, AND WHY IT HAS ITS OWN RUNNER. The registration
parse decides WHICH NAMES EXIST. Everything downstream -- the definition scan,
criterion (c), criterion (b)'s set equality, the TSV -- is applied to whatever
this produces, so a name it silently drops is checked by NOTHING and needs no
TSV row, and `--expect-names` cannot see it because a dropped name and an added
one leave the count unmoved. That is not hypothetical: NINE fail-open holes have
been found in this gate's registration determination, across three modules, all
of the same class and all silent -- five here, one in the `fn`-header parser,
three in the masker. Eight were found by review; the ninth by
`//bootstrap/tests:mask_lexer_oracle`, on its first run.

**`scripts/vela_rt_registrations.py`'s docstring enumerates the nine and is
canonical.** The list used to stand here in full as well, and it had already
rotted exactly as a duplicate does -- it said FOUR after the sixth was found, in
the round whose job was re-measuring counts, the same defect review flagged at
five other sites in this change. Holes 1-6 are FIXTURES below, named for the
construct each hid; holes 7, 8 and 9 are `vela_source_mask_selftest.py`'s,
because they were the MASKER and not this pattern, and their fixtures have to be
able to substitute a broken masker to mean anything.

WHY THE NEXT ONE IS NOT BEING WAITED FOR -- AND SINCE TD-OPT-05u ITERATION 4 IT
IS NOT BEING WAITED FOR BY A MACHINE EITHER. `//bootstrap/tests:mask_lexer_oracle`
drives the real stage2 `Lexer` over the tree plus a generated adversarial grid and
asserts that every byte of every code token survives masking, which is the
property this runner's backstop rests on and cannot check for itself. That is what
holes 7 and 8 were, and it is RED with either fix reverted. The fixes here are
lexer-faithfulness -- `fold_block_comment_newlines`, and a masker that takes no
escapes inside a raw string -- rather than an nth whitespace class, backed by
`_account_for_every_token`, which is shape-INDEPENDENT: every live
`register_rt_*` token must be a matched registration or a `fn register_rt_*`
helper definition, anything else raises naming the text. Both halves have their
own fixtures and both are demonstrated load-bearing -- the alias case is one no
whitespace widening could ever have caught. The rest cover every boundary in
BOTH directions (each shape the compiler accepts must be SEEN, and the one it
does not must not be). **The phantom probes are NOT here any more** -- all six
moved to `vela_source_mask_selftest.py` in TD-OPT-05u iteration 2, because every
one of them asserts what the MASKER leaves live rather than what this pattern
matches. This sentence still said "plus the phantom probes" after the move, which
is the class of stale cross-reference TD-OPT-05u item 5 is about; it survived
because a pointer to cases in another file reads correctly whether or not the
cases are still there.

THIS IS ONE OF SEVERAL RUNNERS FOR ONE GATE. Which they are, what each owns and
why the split is forced is stated ONCE, in bootstrap/tests/BUILD.bazel beside
the targets; a SECOND copy of that list here is what TD-OPT-05u item 5 is about.
The figure behind the split is a command, not a number, and so is the count:

    wc -l scripts/check_rt_typed_names*.py scripts/vela_ll_defines*.py \
          scripts/vela_vl_fn_classify*.py scripts/vela_rt_registrations.py \
          scripts/vela_rt_evidence.py scripts/vela_source_mask*.py

Run directly, or via
`bazel test //bootstrap/tests:check_rt_typed_names_selftest`.
The NEXT seam is pre-filed there too -- here it would spend the headroom it is
about.
"""

import importlib.util
import os
import shutil
import sys
import tempfile

# A minimal stand-in for bridge/codegen/typed_abi_rt.vl. Three names, one per
# kind; the real table's size is pinned separately by --expect-names in the
# BUILD rule.
#
# `register_rt_i64_2` (TD-OPT-05e phase 2b) is spelled with the `_` separator
# the real helper uses, so the `\\w*` tail of _REGISTER_CALL_RE is exercised on a
# kind whose infix ends in a digit. If the pattern ever regains a kind
# alternation this name silently leaves the table -- the fail-open state phase 2b
# found -- and the structural check below asserts against that directly rather
# than relying on a fixture's side effects. The `local_defs` terminator is
# present because `_param_types` hard-fails without it, so a fixture table
# omitting it would test a shape the gate refuses.
#
# The three helper DEFINITIONS are wrapped at the parameter list, which is both
# how the real file writes them and a shape worth having: a definition broken
# across lines is still not a registration, because `ctx:` is not `ctx,`. See
# `multiline_helper_definition_is_not_a_registration`.
TABLE = '''
fn register_rt_ptr1(ctx: &mut CodegenCtx, name: string, p0: u64,
                    local_defs: &List<string>) void {}
fn register_rt_void1(ctx: &mut CodegenCtx, name: string, p0: u64,
                     local_defs: &List<string>) void {}
fn register_rt_i64_2(ctx: &mut CodegenCtx, name: string, p0: u64, p1: u64,
                     local_defs: &List<string>) void {}

pub fn register_runtime_typed_fns_bridge(ctx: &mut CodegenCtx) void {
    register_rt_ptr1(ctx, "__vela_i64_to_string", ctx.ty_i64, local_defs)
    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)
    register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64, local_defs)
    // register_rt_void1(ctx, "commented_out_name", ctx.ty_ptr, local_defs)
}
'''

# Every check below `return 1` on failure, so reaching the end means all passed
# and there is no failure count to report -- but the NUMBER of checks must still
# be printed, and must not be a literal. `ok()` counts them as it prints them, so
# the total is derived from the checks that ran; a hardcoded "18 direct
# assertions" is the unreproducible-figure defect TD-OPT-05u item 5 removes.
_CHECKS = [0]


def ok(msg):
    _CHECKS[0] += 1
    print("ok   %s" % msg)


def _load_checker(path, name='check_rt_typed_names'):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def _load_sibling(anchor, name):
    """`<name>.py` from the CHECKER's own directory, or None -- the
    vela_ll_defines_selftest arrangement, so this exercises the file the GATE
    runs rather than whatever sys.path resolves to."""
    target = os.path.join(os.path.dirname(os.path.abspath(anchor)),
                          name + '.py')
    return _load_checker(target, name) if os.path.exists(target) else None


def _line_col_of(text, needle, offset=0):
    """1-based (line, col) of `needle` in `text`, plus `offset` characters.

    Fixtures assert that a diagnostic carries a position; deriving the expected
    one from the fixture text keeps the assertion honest when TABLE changes
    shape. A literal `11:27` goes stale the moment TABLE grows a line, and a
    stale expectation in a message assertion is how a diagnostic silently stops
    carrying the position at all."""
    i = text.index(needle) + offset
    return text.count('\n', 0, i) + 1, i - (text.rfind('\n', 0, i) + 1) + 1


def parse_table_text(mod, text):
    """`parse_registrations` over an in-memory table; raises as it does."""
    tmp = tempfile.mkdtemp(prefix='rt_typed_names_table_')
    try:
        p = os.path.join(tmp, 't.vl')
        with open(p, 'w', encoding='utf-8') as fh:
            fh.write(text)
        return mod.parse_registrations(p)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    checker = sys.argv[1] if len(sys.argv) > 1 else \
        os.path.join(here, 'check_rt_typed_names.py')
    if not os.path.exists(checker):
        print("FAIL: checker not found: %s" % checker)
        return 1

    # The parser itself, exercised directly: the table is the one input whose
    # misparse would make every other case vacuous. TWO modules since TD-OPT-05u
    # split them -- `R` is vela_rt_registrations.py (every pattern and offset
    # transfer below), `mod` is the checker (the KIND POLICY, and the parse
    # re-exported bound to it). Each case calls the one that OWNS what it
    # asserts, so a future move surfaces as an AttributeError here.
    mod = _load_checker(checker)
    R = _load_sibling(checker, 'vela_rt_registrations')
    if R is None:
        print("FAIL: vela_rt_registrations.py not found beside %s" % checker)
        return 1
    KINDS = frozenset(mod._KIND_RETURN_SPELLINGS)
    tmp = tempfile.mkdtemp(prefix='rt_typed_names_table_')
    try:
        tp = os.path.join(tmp, 't.vl')
        with open(tp, 'w', encoding='utf-8') as fh:
            fh.write(TABLE)
        table = mod.parse_table(tp)
        regs = mod.parse_registrations(tp)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    if table != {'__vela_i64_to_string': 'ptr', 'println': 'void',
                 'byte_at': 'i64'}:
        print("FAIL: parse_table returned %r" % (table,))
        return 1
    ok("parse_table (3 kinds; commented-out registration excluded)")

    # BOTH HALVES OF THE SIGNATURE, asserted on the parse rather than only
    # end-to-end. `parse_table` is the kind-only VIEW of this, so if the two stop
    # agreeing the wrapper has been reimplemented -- the fork to avoid.
    want_regs = {
        '__vela_i64_to_string': ('ptr', ('i64',)),
        'println': ('void', ('ptr',)),
        'byte_at': ('i64', ('ptr', 'i64')),
    }
    if regs != want_regs:
        print("FAIL: parse_registrations returned %r, expected %r.\n"
              "  The PARAMETER half of criterion (b) reads these; phase 1 "
              "shipped without it and both\n"
              "  reviewers demonstrated a registration contradicting its own "
              "cited `define` passing green."
              % (regs, want_regs))
        return 1
    if {n: e[0] for n, e in regs.items()} != table:
        print("FAIL: parse_table and parse_registrations disagree on the "
              "kinds (%r vs %r); parse_table must stay a VIEW of the one parse"
              % (table, regs))
        return 1
    ok("parse_registrations (return type AND parameters; parse_table "
          "agrees)")

    # The arity suffix is READ, not discarded -- the comment saying it was
    # "irrelevant here because parameters are not compared" is what made 05p's
    # must-fix 2 possible. `i64_2`'s separator and `i642`'s absence of one must
    # both resolve, and an unreadable suffix must be None.
    for raw, kind, want in (('ptr0', 'ptr', 0), ('ptr3', 'ptr', 3),
                            ('void1', 'void', 1), ('i64_2', 'i64', 2),
                            ('i642', 'i64', 2), ('i64_12', 'i64', 12),
                            ('ptr', 'ptr', None), ('ptrX', 'ptr', None),
                            ('ptr2x', 'ptr', None)):
        if R.resolve_arity(raw, kind) != want:
            print("FAIL: resolve_arity(%r, %r) = %r, expected %r"
                  % (raw, kind, R.resolve_arity(raw, kind), want))
            return 1
    ok("resolve_arity reads the suffix; an unreadable one is None")

    # The parameter mapping is FAIL-CLOSED by being a closed dict _param_types
    # checks membership against, exactly as resolve_kind is. Pinned so "just
    # default unknown spellings to i64" cannot land quietly: the bridge's own
    # resolve_vela_to_llvm_type has that fallback, which is why criterion (c)'s
    # spelling sets are written by hand.
    for spelling, llvm in (('ty_ptr', 'ptr'), ('ty_i64', 'i64'),
                           ('ty_i32', 'i32'), ('ty_i1', 'i1'),
                           ('ty_void', 'void')):
        if R._TY_TO_LLVM.get(spelling) != llvm:
            print("FAIL: _TY_TO_LLVM[%r] is %r, expected %r"
                  % (spelling, R._TY_TO_LLVM.get(spelling), llvm))
            return 1
    if 'ty_f64' in R._TY_TO_LLVM:
        print("FAIL: _TY_TO_LLVM has grown a spelling with no CodegenCtx field "
              "behind it; every entry must name a real ctx.ty_* the table uses")
        return 1
    ok("_TY_TO_LLVM covers the 5 live spellings and nothing else")

    # STRUCTURAL, and the single most important assertion in this file:
    # _REGISTER_CALL_RE MUST NOT ENUMERATE THE KINDS IT KNOWS.
    #
    # An earlier version compared the pattern's kind alternation against
    # _KIND_RETURN_SPELLINGS's keys -- two INTERNAL lists. Review showed that
    # misses the hole entirely: the gap is between the regex and **the file being
    # scanned**. With an alternation, adding `register_rt_i32_2(ctx, "str_eq",
    # ..)` alongside `byte_at` leaves the parsed count at 51 (one entry
    # invisible, one new), so `--expect-names 51` passes UNCHANGED and `str_eq`
    # is registered over its real bodied definition in silence. So the property
    # to assert is not "the two lists agree" but "the pattern matches a kind it
    # has never heard of", which is what makes the hard failure reachable at all.
    probe = 'register_rt_zzz9(ctx, "n", a)'
    if not R._REGISTER_CALL_RE.search(probe):
        print("FAIL: _REGISTER_CALL_RE does not match an UNKNOWN return kind "
              "(%r). It has been narrowed to an alternation of the kinds this "
              "script already knows, which is fail-open against the table: a "
              "new kind becomes invisible and --expect-names cannot see it "
              "because the count need not move. Pattern: %r"
              % (probe, R._REGISTER_CALL_RE.pattern))
        return 1
    # ...and that the unknown kind is then REJECTED rather than guessed at.
    if R.resolve_kind('zzz9', KINDS) is not None:
        print("FAIL: resolve_kind('zzz9') resolved to %r; an unknown kind must "
              "be None so parse_table can fail closed"
              % (R.resolve_kind('zzz9', KINDS),))
        return 1
    # And that the real suffixes still resolve, arity and separator included.
    for raw, want in (('ptr0', 'ptr'), ('ptr3', 'ptr'), ('void1', 'void'),
                      ('i64_2', 'i64'), ('i642', 'i64')):
        if R.resolve_kind(raw, KINDS) != want:
            print("FAIL: resolve_kind(%r) = %r, expected %r"
                  % (raw, R.resolve_kind(raw, KINDS), want))
            return 1
    ok("_REGISTER_CALL_RE matches ANY kind; unknown kinds "
       "resolve to None")

    # A REGISTRATION WITH `ctx` ON THE NEXT LINE MUST BE SEEN. `[ \t]*` between
    # the `(` and `ctx` cannot cross a newline, so this shape parsed to NOTHING:
    # a 52nd registration written this way left the count at 51, `--expect-names
    # 51` still passed, and the new name was checked by none of (a), (b) or (c).
    # Asserted on the PARSE rather than end-to-end, because the defect was
    # invisibility, not a wrong verdict. TD-OPT-05p phase 1 review.
    multiline_table = TABLE.replace(
        '    register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64, '
        'local_defs)\n',
        '    register_rt_i64_2(\n'
        '        ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64, local_defs)\n',
    )
    if multiline_table == TABLE:
        print("FAIL multiline_registration_is_seen: the substitution did not "
              "apply; TABLE changed shape and this case is now vacuous")
        return 1
    got = parse_table_text(mod, multiline_table)
    if got != want_regs:
        print("FAIL multiline_registration_is_seen: returned %r, expected %r.\n"
              "  `register_rt_i64_2(` with `ctx` on the NEXT line is a real "
              "registration; if it parsed\n  to 3 entries, _REGISTER_CALL_RE "
              "has been narrowed back to `\\([ \\t]*ctx`, which is\n"
              "  fail-OPEN -- the 52nd name is invisible and the count never "
              "moves." % (got, want_regs))
        return 1
    ok("multiline_registration_is_seen (ctx on the next line)")

    # THE RESIDUAL HALF OF THE SAME HOLE, closed by TD-OPT-05u. Phase 1 widened
    # the `(` -> `ctx` position; `ctx` -> `,` stayed `[ \t]*`, which cannot cross
    # a newline either, so THIS shape also parsed to ZERO registrations,
    # silently, with the count at 51. Reproduced before the fix: a table with one
    # ordinary registration and one of these parsed to `['a']`. It is a real
    # call, not a curiosity -- parse_postfix calls skip_newlines() after each
    # parsed argument (src/parser/expr.vl:209).
    ctx_then_comma_table = TABLE.replace(
        '    register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64, '
        'local_defs)\n',
        '    register_rt_i64_2(ctx\n'
        '        , "byte_at", ctx.ty_ptr, ctx.ty_i64, local_defs)\n',
    )
    if ctx_then_comma_table == TABLE:
        print("FAIL multiline_ctx_then_comma_is_seen: the substitution did not "
              "apply; TABLE changed shape and this case is now vacuous")
        return 1
    got = parse_table_text(mod, ctx_then_comma_table)
    if got != want_regs:
        print("FAIL multiline_ctx_then_comma_is_seen: returned %r, expected "
              "%r.\n  `register_rt_i64_2(ctx` with the COMMA on the next line "
              "is a real registration; if it\n  parsed to 2 entries, the `ctx` "
              "-> `,` position has been narrowed back to `[ \\t]*`, which\n"
              "  is fail-OPEN -- the 52nd name is invisible and --expect-names "
              "cannot see it." % (got, want_regs))
        return 1
    ok("multiline_ctx_then_comma_is_seen (comma on the next line)")

    # BOTH `\s` POSITIONS AT ONCE, which is the shape neither single widening
    # catches on its own.
    both_table = TABLE.replace(
        '    register_rt_i64_2(ctx, "byte_at", ctx.ty_ptr, ctx.ty_i64, '
        'local_defs)\n',
        '    register_rt_i64_2(\n        ctx\n'
        '        , "byte_at", ctx.ty_ptr, ctx.ty_i64, local_defs)\n',
    )
    got = parse_table_text(mod, both_table)
    if both_table == TABLE or got != want_regs:
        print("FAIL multiline_both_positions_is_seen: returned %r, expected %r"
              % (got, want_regs))
        return 1
    ok("multiline_both_positions_is_seen")

    # `\r` BETWEEN THE HELPER NAME AND THE `(`. Found by auditing all four
    # whitespace positions rather than only the one that was reported: `\r` is
    # whitespace to the lexer and is NOT a Newline token
    # (skip_whitespace_and_comments, src/lexer/lexer.vl:366), so this IS a call
    # the compiler makes, and `[ \t]*` there dropped it silently -- the same
    # class as the two above, in a third position. `_FN_HEAD_TEMPLATE` had
    # already been widened to `[ \t\r]` for exactly this reason on the `fn` side;
    # the registration side had not.
    cr_table = TABLE.replace(
        '    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)\n',
        '    register_rt_void1\r(ctx, "println", ctx.ty_ptr, local_defs)\n',
    )
    got = parse_table_text(mod, cr_table)
    if cr_table == TABLE or got != want_regs:
        print("FAIL cr_between_helper_name_and_paren_is_seen: returned %r, "
              "expected %r. `\\r` is lexer whitespace and not a Newline token, "
              "so this is a real call." % (got, want_regs))
        return 1
    ok("cr_between_helper_name_and_paren_is_seen")

    # THE FALSE-POSITIVE DIRECTION, and the reason that position is `[ \t\r]`
    # and NOT `\s`. parse_postfix checks LParen immediately after parse_primary
    # with NO skip_newlines (src/parser/expr.vl:169-191), and the token before
    # the newline is an Ident, for which ends_stmt IS true -- so a Newline token
    # is emitted and there is no call at all. Widening this position would invent
    # a registration the compiler does not make, which would put a name in the
    # table that nothing registers and make criterion (b)'s set equality demand a
    # TSV row for a function that is never declared.
    #
    # WHAT IT MUST DO INSTEAD IS RAISE, and that is new in TD-OPT-05u. The token
    # is live and is neither a call nor a helper definition, so it is a third use
    # and `_account_for_every_token` reports it. Before the backstop this shape
    # was correctly not-a-registration but SILENTLY so, which is the same
    # not-looked-at state every one of the seven holes produced; the two
    # properties are asserted separately here because only the first is about the
    # regex.
    newline_table = TABLE.replace(
        '    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)\n',
        '    register_rt_void1\n(ctx, "println", ctx.ty_ptr, local_defs)\n',
    )
    if newline_table == TABLE:
        print("FAIL newline_between_helper_name_and_paren_is_not_a_call: the "
              "substitution did not apply")
        return 1
    at = newline_table.index('register_rt_void1\n')
    if R._REGISTER_CALL_RE.match(
            R.mask_code(newline_table, fold_block_comment_newlines=True), at):
        print("FAIL newline_between_helper_name_and_paren_is_not_a_call: "
              "_REGISTER_CALL_RE matched across the newline. A NEWLINE between "
              "the helper name and its `(` is not a call -- parse_postfix has no "
              "skip_newlines there -- so matching one is a registration the "
              "compiler never makes. That position must stay `[ \\t\\r]`, never "
              "`\\s`. Pattern: %r" % (R._REGISTER_CALL_RE.pattern,))
        return 1
    try:
        got = parse_table_text(mod, newline_table)
    except SystemExit as exc:
        if 'neither a registration' not in str(exc):
            print("FAIL newline_between_helper_name_and_paren_is_not_a_call: "
                  "raised, but not from the token accounting: %s" % exc)
            return 1
        ok("newline_between_helper_name_and_paren_is_not_a_call "
           "(and is REPORTED, not dropped)")
    else:
        print("FAIL newline_between_helper_name_and_paren_is_not_a_call: "
              "returned quietly. Not matching is right; returning quietly is "
              "not -- the token is live and is neither a registration nor a "
              "helper definition, so _account_for_every_token must name it.")
        return 1

    # A DEFINITION SPLIT AT THE SAME POSITION IS STILL NOT A REGISTRATION. The
    # `ctx` -> `,` widening's other direction: what excludes
    # `fn register_rt_ptr1(ctx: &mut CodegenCtx, ..)` is the required COMMA, and
    # no whitespace class admits `:`. Measured on the real table: 0 hits on its 9
    # helper definitions before and after, against 9 if the comma is dropped.
    split_defs = (
        'fn register_rt_ptr1(ctx\n    : &mut CodegenCtx, name: string, p0: u64,\n'
        '                    local_defs: &List<string>) void {}\n'
        'fn register_rt_void1(\n    ctx\n    : &mut CodegenCtx, name: string,\n'
        '    local_defs: &List<string>) void {}\n'
    )
    got = parse_table_text(mod, split_defs)
    if got != {}:
        print("FAIL multiline_definition_at_the_ctx_comma_position: "
              "parse_registrations returned %r over a file holding only helper "
              "DEFINITIONS split at the very position the pattern was widened "
              "at. The COMMA is the discriminator, not the whitespace class."
              % (got,))
        return 1
    ok("multiline_definition_at_the_ctx_comma_position")

    # THE SIX `phantom_*` CASES USED TO BE HERE and are now in
    # scripts/vela_source_mask_selftest.py, with hole 7. Every one of them
    # asserts what the MASKER leaves live rather than what this pattern matches,
    # which is a seam hole 7 made visible; the coverage moved, none of it went.

    # THE OTHER DIRECTION: widening to `\s*` after the `(` must not start
    # matching the nine helper DEFINITIONS. What excludes them is the REQUIRED
    # COMMA -- `ctx:`, not `ctx,` -- so neither the one-line nor the
    # broken-across-lines spelling of a definition is a registration. Measured:
    # 0 hits over the two below before and after the widening, and 0 over the 9
    # real definitions in bridge/codegen/typed_abi_rt.vl.
    defs_only = (
        'fn register_rt_ptr1(ctx: &mut CodegenCtx, name: string, p0: u64,\n'
        '                    local_defs: &List<string>) void {}\n'
        'fn register_rt_void1(\n'
        '    ctx: &mut CodegenCtx, name: string, p0: u64,\n'
        '    local_defs: &List<string>) void {}\n'
    )
    got = parse_table_text(mod, defs_only)
    if got != {}:
        print("FAIL multiline_helper_definition_is_not_a_registration: returned "
              "%r over a file holding only\n  `fn register_rt_*(ctx: ..)` "
              "DEFINITIONS, one broken across lines. The REQUIRED COMMA is\n"
              "  what excludes `ctx:`; dropping it (`\\(\\s*ctx\\b`) makes both "
              "match -- 9 false hits on\n  the real table." % (got,))
        return 1
    ok("multiline_helper_definition_is_not_a_registration")

    # THE NAME LITERAL ON THE NEXT LINE MUST BE SEEN. `_NAME_AT_RE` was
    # `[ \t\r]*"..."` and HARD-FAILED this, which review showed is a legal and
    # idiomatic registration: parse_postfix calls skip_newlines() straight after
    # `expect(Comma)` (src/parser/expr.vl:202-203) and the equivalent compiles to
    # a real call. Fail-CLOSED, so not the class of the seven above -- but
    # it breaks the build on innocent code, and position 2 was widened in
    # TD-OPT-05p because a real registration was already wrapped that way.
    name_next_line = TABLE.replace(
        '    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)\n',
        '    register_rt_void1(ctx,\n'
        '        "println", ctx.ty_ptr, local_defs)\n',
    )
    if name_next_line == TABLE:
        print("FAIL multiline_name_on_next_line_is_seen: the substitution did "
              "not apply; this case is now vacuous")
        return 1
    got = parse_table_text(mod, name_next_line)
    if got != want_regs:
        print("FAIL multiline_name_on_next_line_is_seen: returned %r, expected "
              "%r.\n  `register_rt_void1(ctx,` with the NAME on the next line "
              "is a real registration; if\n  this raises, `_NAME_AT_RE` is back "
              "to `[ \\t\\r]*`." % (got, want_regs))
        return 1
    ok("multiline_name_on_next_line_is_seen")

    # ...and a COMMENT there is still a hard failure -- the fail-closed half of
    # that widening, since `\s*"` cannot cross a `/*`, so the name is never read
    # from a guessed offset. The message must carry a `line:col`, not the byte
    # offset review called unactionable.
    name_after_comment = TABLE.replace(
        '    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)\n',
        '    register_rt_void1(ctx, /* c */ "println", ctx.ty_ptr, local_defs)\n',
    )
    # The expected position is DERIVED from the fixture, not written down.
    want_at = ':%d:%d:' % _line_col_of(name_after_comment, '(ctx, /* c */', 5)
    try:
        got = parse_table_text(mod, name_after_comment)
    except SystemExit as exc:
        msg = str(exc)
        if 'not followed by a string literal name' not in msg:
            print("FAIL name_after_a_comment_is_a_hard_failure: raised without "
                  "the name message: %s" % msg)
            return 1
        if want_at not in msg:
            print("FAIL name_after_a_comment_is_a_hard_failure: message lacks "
                  "%r, so it is not reporting a line:col. A byte offset is not "
                  "actionable -- that was the review finding. Message: %s"
                  % (want_at, msg))
            return 1
        ok("name_after_a_comment_is_a_hard_failure (reported at line:col)")
    else:
        print("FAIL name_after_a_comment_is_a_hard_failure: returned %r instead "
              "of failing. A name this parser cannot read must be REPORTED, "
              "never dropped." % (got,))
        return 1

    # HOLE 5 AS A FIXTURE: a `/* */` comment spanning a newline between the
    # helper name and its `(` IS inline whitespace to the lexer, so this is a
    # registration the compiler MAKES and `[ \t\r]*` over an unfolded mask parsed
    # it to nothing, silently, count unmoved. vela_source_mask.py is canonical
    # for the `/*` vs `//` asymmetry and vela_rt_registrations.py for the hole.
    # Closed by `fold_block_comment_newlines=True`, NOT by widening the position:
    # a bare newline there is still not a call (the case below).
    for case, sep in (
        ('block_comment_spanning_a_newline', ' /* smuggled\n       */ '),
        ('nested_block_comment_spanning_a_newline', ' /* a /* b\n  */ c */ '),
        ('two_block_comments_and_a_cr', ' /*x\n*/\t/*y\n*/\r'),
    ):
        comment_table = TABLE.replace(
            '    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)\n',
            '    register_rt_void1%s(ctx, "println", ctx.ty_ptr, local_defs)\n'
            % sep,
        )
        if comment_table == TABLE:
            print("FAIL %s: the substitution did not apply" % case)
            return 1
        got = parse_table_text(mod, comment_table)
        if got != want_regs:
            print("FAIL %s: returned %r, expected %r.\n"
                  "  A block comment between the helper name and its `(` is "
                  "inline whitespace to the lexer,\n"
                  "  newlines included, so this IS a call. If `println` is "
                  "missing the masker has stopped\n"
                  "  folding block-comment newlines and hole 5 is "
                  "back: a 52nd name written\n"
                  "  this way is invisible and --expect-names cannot see it."
                  % (case, got, want_regs))
            return 1
        ok("%s_is_seen" % case)

    # AND THE `//` ASYMMETRY, which is why the fold is block-comment-ONLY: a line
    # comment hands its newline to the ASI check and the preceding token is an
    # Ident, so there is no call. Compiled to confirm, under velac1: `take // c`
    # + newline + `(1, 2)` is rc 1 with no call.
    line_comment_table = TABLE.replace(
        '    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)\n',
        '    register_rt_void1 // c\n(ctx, "println", ctx.ty_ptr, local_defs)\n',
    )
    at = line_comment_table.index('register_rt_void1 // c')
    if line_comment_table == TABLE or R._REGISTER_CALL_RE.match(
            R.mask_code(line_comment_table,
                          fold_block_comment_newlines=True), at):
        print("FAIL line_comment_before_the_paren_is_not_a_call: matched. A "
              "`//` comment's newline IS a Newline token (unlike a block "
              "comment's), so this is two statements. Matching it would invent a "
              "registration -- the false-POSITIVE direction, and the reason "
              "vela_source_mask folds ONLY `/* */` newlines. If this fires, the "
              "fold has been applied to `//` as well.")
        return 1
    try:
        parse_table_text(mod, line_comment_table)
    except SystemExit as exc:
        if 'neither a registration' not in str(exc):
            print("FAIL line_comment_before_the_paren_is_not_a_call: raised, "
                  "but not from the token accounting: %s" % exc)
            return 1
        ok("line_comment_before_the_paren_is_not_a_call (and is REPORTED)")
    else:
        print("FAIL line_comment_before_the_paren_is_not_a_call: returned "
              "quietly; the token is live and unaccounted for.")
        return 1

    # THE SHAPE-INDEPENDENT BACKSTOP, and the case that shows why it is not just
    # a fifth whitespace fix. `const smuggle = register_rt_ptr1` followed by
    # `smuggle(ctx, "x", ..)` is a `register_rt_*` token used for a THIRD
    # purpose: no widening of any boundary could ever match it, and the
    # registration count does not move, so `--expect-names` says nothing. It
    # must raise, naming the offending text and a line:col.
    alias_table = TABLE.replace(
        '    register_rt_void1(ctx, "println", ctx.ty_ptr, local_defs)\n',
        '    const smuggle = register_rt_void1\n'
        '    smuggle(ctx, "println", ctx.ty_ptr, local_defs)\n',
    )
    try:
        parse_table_text(mod, alias_table)
    except SystemExit as exc:
        msg = str(exc)
        for want in ('neither a registration', 'const smuggle',
                     '%d:%d' % _line_col_of(alias_table,
                                            'register_rt_void1\n    smuggle')):
            if want not in msg:
                print("FAIL aliased_helper_is_unaccounted: raised, but %r is "
                      "not in the message: %s" % (want, msg))
                return 1
        ok("aliased_helper_is_unaccounted (named, with line:col)")
    else:
        print("FAIL aliased_helper_is_unaccounted: parse_registrations "
              "returned instead of failing. Every live `register_rt_*` token "
              "must be a matched registration or a `fn register_rt_*` helper "
              "definition; a third use is a construct this parser did not "
              "understand and it must not be skipped.")
        return 1

    # ...and it must NOT fire on the two accounted shapes -- the false-positive
    # direction, and why it counts rather than greps. Measured on the real
    # table: 60 tokens = 51 registrations + 9 helper definitions, 0 unaccounted.
    stats = {}
    tmp2 = tempfile.mkdtemp(prefix='rt_typed_names_table_')
    try:
        tp2 = os.path.join(tmp2, 't.vl')
        with open(tp2, 'w', encoding='utf-8') as fh:
            fh.write(TABLE)
        mod.parse_registrations(tp2, stats)
    finally:
        shutil.rmtree(tmp2, ignore_errors=True)
    if stats != {'tokens': 6, 'registrations': 3, 'definitions': 3}:
        print("FAIL token_accounting_totals: %r. The stand-in TABLE holds 3 "
              "helper definitions and 3 registrations; if the totals disagree "
              "the accounting is counting something else and its 0-unaccounted "
              "verdict means nothing." % (stats,))
        return 1
    ok("token_accounting_totals (3 registrations + 3 definitions = 6 tokens)")

    # The policy's own content, for the one kind whose LLVM type has two Vela
    # spellings, so a "tightening" is a deliberate edit here rather than a silent
    # 45-declaration gate failure.
    if mod._KIND_RETURN_SPELLINGS['i64'] != frozenset({'i64', 'u64'}):
        print("FAIL: _KIND_RETURN_SPELLINGS['i64'] is %r; both spellings "
              "resolve to ty_i64 (resolve_vela_to_llvm_type) and the tree "
              "declares byte_at 45 `u64` / 8 `i64`"
              % (mod._KIND_RETURN_SPELLINGS['i64'],))
        return 1
    if mod._KIND_RETURN_SPELLINGS['ptr'] is not None:
        print("FAIL: `ptr` must have NO spelling policy (P-LIVE-059)")
        return 1
    ok("i64 accepts {i64,u64}; ptr is uncompared")

    print()
    print("PASS: %d countable checks" % _CHECKS[0])
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
r"""Self-test for `scripts/vela_source_mask.py`, the shared lexical masker.

THE MODULE THREE THRESHOLD-0 GATES SIT ON, AND IT HAD ZERO DIRECT TESTS UNTIL
TD-OPT-05u ITERATION 2 -- WHICH IS EXACTLY WHY THE SEVENTH FAIL-OPEN SURVIVED TO
REVIEW. `check_struct_lit`, `check_field_getter` and `check_rt_typed_names` all
run their patterns over `mask_code`'s output. `vela_ll_defines_selftest` exists
for the same reason one file over -- an untested shared parser under two gates
turned out to be reading a quoted `.ll` name as a run of spaces -- and this is
that argument with one more gate on it.

WHAT MAKES AN OVER-MASK DIFFERENT FOR DIFFERENT CALLERS, WHICH IS THE FINDING
THIS RUNNER WAS CREATED BY
-----------------------------------------------------------------------------
The module used to say that masking MORE is always the safe direction. For a
FINDING-EMITTING caller it is: an over-mask costs `check_struct_lit` a report on
a tree already at 0. For a TOKEN-ACCOUNTING caller it is fail-**OPEN**:
`vela_rt_registrations._account_for_every_token` asserts that every live
`register_rt_*` token is a matched registration or a helper definition, and its
input IS the masked buffer -- so a token inside an over-masked span is not
unaccounted, it does not exist. The backstop cannot be its own backstop, so the
coupling is asserted HERE, in `raw_string_over_mask_is_fail_open_downstream`,
by substituting a deliberately over-masking masker and watching the gate's own
parse go quiet.

Every case is a construct measured against the lexer that compiles the file:
`bootstrap/stage1/velac1` for `bridge/**`, one probe per shape, `const y =
take(1, 2)` guarded by the construct, looking for `call i64 @take` in the
emitted IR. `bootstrap/stage2/src/lexer/lexer.vl` is cited as the readable
statement of the rule, not as the implementation that runs.

Run directly, or `bazel test //bootstrap/tests:vela_source_mask_selftest`.
"""

import importlib.util
import os
import shutil
import sys
import tempfile

# The stand-in table, deliberately the same shape as
# check_rt_typed_names_selftest.py's: three names, one per kind, three helper
# DEFINITIONS, and one commented-out registration for the phantom cases to
# substitute into. Kept a separate copy rather than imported, because a fixture
# that changes when another runner's fixture changes is a fixture whose failures
# point at the wrong file.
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

WANT = {
    '__vela_i64_to_string': ('ptr', ('i64',)),
    'println': ('void', ('ptr',)),
    'byte_at': ('i64', ('ptr', 'i64')),
}

# The seventh fail-open, verbatim. `scan_raw_string` has no `\` branch
# (lexer.vl:472-481), so this closes at the quote after the backslash and
# everything to its right is live code; velac1 compiles the equivalent to a real
# call. The masker processed escapes anyway, ran past the close, and blanked
# `register_rt_ptr1(ctx,` out of the buffer entirely.
EXPLOIT = ('    if slen(r"\\") > 0 { register_rt_ptr1(ctx, "str_eq", '
           'ctx.ty_ptr, local_defs) }\n')

# The EIGHTH, verbatim, and it is the one that refuted the argument the seventh's
# fix rested on. The `\` before the newline is an escape both lexers swallow, so
# the literal ends at the `"` in COLUMN 1 OF LINE 2 -- and the masker, refusing
# to cross, ended it at the newline instead. One delimiter out of phase: line 1
# is under-masked (harmless, additive) and line 2 is masked from column 1 to its
# `}` (fail-OPEN, subtractive), which is the whole line velac1 compiles. Verified
# on the real table: 51 names, `str_eq` absent, 60 tokens / 0 unaccounted, PASS,
# `--expect-names 51` untouched.
EXPLOIT8 = ('    if slen("abc\\\n") > 0 { register_rt_ptr1(ctx, "str_eq", '
            'ctx.ty_ptr, local_defs) }\n')

# The NINTH, and the first one a machine found -- //bootstrap/tests:mask_lexer_oracle
# flagged hundreds of generated grid files in the char-literal branch on its run,
# none of them named by any of four review rounds. `scan_char_literal` treats the
# byte after a `\` as the value whatever it is, newline included, so this is ONE
# token ending at the `'` in column 1 of line 2; the anchored regex the masker
# used refused it and fell back to blanking the rest of the LINE -- and then line
# 2's leading `'` is not a char literal either, so that line went as well. Same
# end-to-end result as 7 and 8 on the real table (51 names, `str_eq` absent, 60
# tokens, 0 unaccounted, PASS, rc 0), and velac1 compiles the line to a real call.
EXPLOIT9 = ("    if x == '\\\n' { register_rt_ptr1(ctx, \"str_eq\", "
            'ctx.ty_ptr, local_defs) }\n')

_CHECKS = [0]


def ok(msg):
    _CHECKS[0] += 1
    print("ok   %s" % msg)


def _load(anchor, name):
    """`<name>.py` from the CHECKER's own directory, or None.

    argv[1] is the checker, per the shared bazel rule, and the modules under
    test land beside it in the runfiles tree. Same arrangement as
    vela_ll_defines_selftest: this exercises the files the GATE runs."""
    target = os.path.join(os.path.dirname(os.path.abspath(anchor)),
                          name + '.py')
    if not os.path.exists(target):
        return None
    spec = importlib.util.spec_from_file_location(name, target)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def parse_table_text(R, kinds, text):
    """`parse_registrations` over an in-memory table; raises as it does."""
    tmp = tempfile.mkdtemp(prefix='vela_source_mask_')
    try:
        p = os.path.join(tmp, 't.vl')
        with open(p, 'w', encoding='utf-8', newline='') as fh:
            fh.write(text)
        return R.parse_registrations(p, kinds)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


# One probe carrying all three newline classes at once: a `/* */` that spans a
# newline, a `//` whose newline follows it, and two ordinary statement newlines.
# The offsets below are read off THIS string, so it is a module constant rather
# than a literal inside the check.
_FOLD_PROBE = ('a = 1 /* one\n'
               'two */ b = 2\n'
               'c = 3 // tail\n'
               'd = 4\n')
# The newline INSIDE the block comment, and the one the `//` comment ends at.
_NL_IN_BLOCK = _FOLD_PROBE.index('\n')
_NL_AFTER_LINE_COMMENT = _FOLD_PROBE.index('// tail') + len('// tail')


def fold_newline_policy(mask):
    """`fold_block_comment_newlines` pinned in all THREE directions.

    UNPINNED TREE-WIDE UNTIL TD-OPT-05u ITERATION 4, which is why this exists as
    its own check with its own three messages. The flag was touched in exactly
    one place -- a length assertion, which both modes satisfy -- and mutating the
    fold condition to `if True:` (i.e. folding in DEFAULT mode too) passed
    `vela_source_mask_selftest`, `check_rt_typed_names_selftest`,
    `check_struct_lit_selftest`, `check_field_getter_selftest` AND
    `//bootstrap/stage2:struct_lit_layout_test`. The harm is concrete rather than
    theoretical: `check_struct_lit.py` and `check_field_getter.py` both do
    `mask_code(t).split('\\n')` and index by line, so folding in default mode
    reports every finding after a multi-line block comment two lines early.

    Which mutation each property catches, measured:
      * `always fold` (the fold condition to `if True`)  -> (1), and (3) too,
        because a `//` comment's newline is not a block comment's;
      * `never fold` (drop the `or fold_block_comment_newlines`)  -> (2);
      * `fold //` (blank the newline in the `//` branch)  -> (3), and (1).
    All three are reported rather than short-circuited, so a mutation that trips
    two of them says so."""
    bad = []
    plain = mask(_FOLD_PROBE)
    folded = mask(_FOLD_PROBE, fold_block_comment_newlines=True)

    # (1) DEFAULT MODE PRESERVES EVERY NEWLINE. The whole line/column contract
    # of the two finding-emitting callers rests on this and nothing asserted it.
    kept = [k for k, ch in enumerate(_FOLD_PROBE)
            if ch == '\n' and plain[k] != '\n']
    if kept:
        bad.append("default mode blanked the newline(s) at %s. Every caller "
                   "that reports a line:col derives it from this buffer; "
                   "`fold_block_comment_newlines` is the ONE documented "
                   "exception and it is opt-in." % kept)

    # (2) THE FLAG FOLDS A BLOCK COMMENT'S OWN NEWLINES...
    if folded[_NL_IN_BLOCK] != ' ':
        bad.append("under fold the newline INSIDE `/* */` (offset %d) is still "
                   "a newline. That is the flag's entire purpose: the lexer "
                   "consumes it in skip_whitespace_and_comments, before the ASI "
                   "check, so a caller's `[ \\t\\r]*` must cross it."
                   % _NL_IN_BLOCK)

    # (3) ...AND ONLY A BLOCK COMMENT'S. The asymmetry with `//` is this
    # module's own argument for why the flag is lexer-faithful and not just
    # convenient, and it was the half with no test at all.
    for mode, buf in (('default', plain), ('fold', folded)):
        if buf[_NL_AFTER_LINE_COMMENT] != '\n':
            bad.append("in %s mode the newline ending a `//` comment (offset "
                       "%d) was blanked. `//` stops AT its newline and hands it "
                       "to the ASI check (lexer.vl:372-377), so `take // c` + a "
                       "newline + `(1, 2)` is NOT a call -- folding it would "
                       "make this module claim the opposite."
                       % (mode, _NL_AFTER_LINE_COMMENT))
    also = [k for k, ch in enumerate(_FOLD_PROBE)
            if ch == '\n' and k != _NL_IN_BLOCK and folded[k] != '\n']
    if also:
        bad.append("under fold the newline(s) at %s were blanked and none of "
                   "them is inside a `/* */`. The flag is scoped to a block "
                   "comment's OWN newlines; widening it silently moves every "
                   "line number a caller reports." % also)

    for msg in bad:
        print("FAIL fold_newline_policy: %s" % msg)
    if bad:
        return 1
    ok("fold_newline_policy (default keeps all 4; fold folds only the "
       "block-comment one; `//`'s survives both)")
    return 0


def literal_end_positions(mask):
    """WHERE EACH LITERAL ENDS, asserted as exact output, one row per rule.

    The axis this module's docstring is about: a masker whose literal END
    disagrees with the lexer's resynchronises one delimiter out of phase, and
    from the resync point the code/literal polarity is INVERTED. Holes 7 and 8
    are both that, so these rows are written as exact buffers rather than as
    properties -- the extent IS the finding.

    Every row is `scan_string` / `scan_raw_string` / `scan_char_literal`
    transcribed (bootstrap/stage2/src/lexer/lexer.vl:434-446, 472-481, 540-562).
    They are pinned against the REAL lexer, over these very shapes, by
    `//bootstrap/tests:mask_lexer_oracle`; this runner is the readable statement
    of the same facts and fails with the buffer in the message."""
    for case, src, want in (
        # HOLE 8. `scan_string` tests `!= '\n'` at the LOOP TOP and the
        # backslash branch advances twice, so the newline is swallowed and the
        # literal ends at the `"` on the NEXT line. stage1's scan_string
        # (src/lexer/string.vl:9-24) is identical in structure.
        ('ordinary_string_escapes_the_newline_and_crosses',
         'a = "x\\\ny" ; b = 1\n',
         'a =    \n   ; b = 1\n'),
        # The escape is one character, so an EVEN run does not reach the newline
        # and the literal is unterminated on line 1. The half that stops hole
        # 8's fix from being "let a string swallow any newline".
        ('two_backslashes_do_not_escape_the_newline',
         'a = "x\\\\\ny" ; b = 1\n',
         'a =     \ny         \n'),
        # HOLE 7's rule, at the newline instead of at the quote: a raw string
        # has no `\` branch at all, so it cannot cross.
        ('raw_string_never_crosses_a_newline',
         'a = r"x\\\ny" ; b = 1\n',
         'a = r   \ny         \n'),
        ('escaped_quote_does_not_close',
         'a = "x\\" ; b = 1\n',
         'a =             \n'),
        # THE CHAR-LITERAL FAMILY, four shapes an anchored regex refused and
        # `scan_char_literal` accepts. The first three ended the literal in the
        # wrong place and inverted the polarity of the rest of the line.
        ('empty_char_literal_is_two_characters',
         "a = '' ; b = 1\n",
         'a =    ; b = 1\n'),
        ('char_literal_escapes_the_newline_and_crosses',
         "a = '\\\n' ; b = 1\n",
         'a =   \n  ; b = 1\n'),
        ('bare_newline_is_a_char_literal_value',
         "a = '\n' ; b = 1\n",
         'a =  \n  ; b = 1\n'),
        ('multi_byte_char_literal_stops_after_one',
         "a = 'ab' ; b = 1\n",
         'a =   b  ; b = 1\n'),
        # `scan_char_literal` has NO `\x` or `\u{}` branch, so `41` is a live
        # number token and the `'` after it opens a new literal. 0 occurrences
        # in the 1281 tracked `.vl` files, so recognising them was pure
        # over-mask; it is still a lexer disagreement.
        ('no_hex_escape_branch_in_the_lexer',
         "a = '\\x41' ; b = 1\n",
         'a =    41  ; b = 1\n'),
        ('escaped_quote_char_literal',
         "a = '\\'' ; b = 1\n",
         'a =      ; b = 1\n'),
        # The case the old anchored regex existed for, still correct and now for
        # the lexer's reason: the literal is `' `, the scan resumes at the `/`,
        # and the `//` masks the apostrophe in `don't` along with the brace.
        ('stray_quote_does_not_unmask_the_comment',
         "a = foo' // don't P{ a: 1 }\n",
         'a = foo                    \n'),
        # THE RAW PREFIX IS A RUN, NOT A CHARACTER. `scan_number` stops at `r`
        # (it is not a digit, `_`, or a hex digit) and `scan_ident` then yields a
        # one-character `r` with `self.ch == '"'`, so all three of these are raw
        # strings to BOTH lexers -- stage1 fires on the two bytes `r"` directly.
        ('numeric_prefix_is_a_raw_string',
         'a = 2r"\\" ; b = 1\n',
         'a = 2r    ; b = 1\n'),
        ('hex_prefix_is_a_raw_string',
         'a = 0xFFr"\\" ; b = 1\n',
         'a = 0xFFr    ; b = 1\n'),
        ('exponent_prefix_is_a_raw_string',
         'a = 1e2r"\\" ; b = 1\n',
         'a = 1e2r    ; b = 1\n'),
        # ...and the other direction, which is what a one-character lookbehind
        # with `0-9` dropped would get wrong: `a2r` is one identifier.
        ('ident_then_digit_then_r_is_not_a_raw_string',
         'a = a2r"\\" ; b = 1\n',
         'a = a2r           \n'),
    ):
        got = mask(src)
        if got != want:
            print("FAIL literal_end_%s:\n  src  %r\n  got  %r\n  want %r\n"
                  "  The masker's literal END must be the lexer's. When it is "
                  "not, the two scanners\n  resynchronise one delimiter out of "
                  "phase and the code/literal polarity inverts for\n  the rest "
                  "of the region -- additive on one side of the resync, "
                  "SUBTRACTIVE on the\n  other, and the subtractive half "
                  "deletes live code. See vela_source_mask.py's\n  docstring, "
                  "and //bootstrap/tests:mask_lexer_oracle for the same fact "
                  "checked against\n  the real lexer rather than against this "
                  "table." % (case, src, got, want))
            return 1
        ok("literal_end_%s" % case)
    return 0


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    anchor = sys.argv[1] if len(sys.argv) > 1 else \
        os.path.join(here, 'check_rt_typed_names.py')
    M = _load(anchor, 'vela_source_mask')
    R = _load(anchor, 'vela_rt_registrations')
    C = _load(anchor, 'check_rt_typed_names')
    if M is None or R is None or C is None:
        print("FAIL: vela_source_mask.py / vela_rt_registrations.py / the "
              "checker not all found beside %s" % anchor)
        return 1
    kinds = frozenset(C._KIND_RETURN_SPELLINGS)
    mask = M.mask_code

    # THE LENGTH CONTRACT, which is what makes every caller's raw/masked offset
    # transfer legal -- `check_rt_typed_names` reads the registered NAME out of
    # the raw buffer at an offset the pattern found in the masked one. Asserted
    # over the awkward shapes rather than the easy ones.
    for probe in ('a = "bc" // d\n', "a = 'x' /* y */\n", 'a = """m\nn"""\n',
                  'a = r"\\"\n', 'a = "unterminated\n', 'a = /* unterminated\n',
                  "a = foo' don't\n", 'a = r"""m\nn"""\n', '', '"', "'", '/*',
                  '"\\', "'\\", "''", 'a = "x\\\ny"\n'):
        if len(mask(probe)) != len(probe):
            print("FAIL length contract broken on %r" % probe)
            return 1
        if len(mask(probe, fold_block_comment_newlines=True)) != len(probe):
            print("FAIL length contract broken under fold on %r" % probe)
            return 1
    ok("mask_code is length-preserving in both modes")

    if fold_newline_policy(mask) != 0:
        return 1
    if literal_end_positions(mask) != 0:
        return 1

    # THE RAW-STRING FAMILY. Each row is (label, source, expected masked text).
    # Written out in full rather than asserted by property, because the exact
    # extent of the blanking IS the finding: `r"\"` closing at its quote leaves
    # everything after it as CODE, and the pre-fix masker blanked to end of line.
    #
    # Every one of the eight is measured against velac1, one probe each -- a
    # single-file `const y = take(1, 2)` guarded by the construct, compiled with
    # `bootstrap/stage1/velac1` and grepped for `call i64 @take`. Rows marked LIVE
    # emit the call; the DEAD ones do not.
    #
    # THE EXIT STATUS IS DELIBERATELY NOT RECORDED PER ROW. It used to be, and it
    # was wrong: this comment said `_r"\"` was "rc 0 with no call" and review
    # measured rc 1, no call. The rc of a one-off probe is a property of the
    # PROBE HARNESS -- which surrounding statements it has, whether velac1
    # recovered far enough to emit anything -- and not of the shape, so it cannot
    # be re-derived from what is written here and does not belong here. What is a
    # property of the shape is whether the call appears, which is what each row
    # says. `//bootstrap/tests:mask_lexer_oracle` checks the same rows against
    # stage2's real lexer, and vela_source_mask.py's divergence register is
    # canonical for where velac1 and that lexer disagree -- `_r"\"` is one of its
    # rows, and what it actually is there is a token-KIND difference at the SAME
    # extent (stage1 calls an unterminated string `Illegal`), not a disagreement
    # this masker could act on.
    for case, src, want in (
        # LIVE. The seventh hole in miniature.
        ('odd_backslash_closes_at_the_quote',
         'a = r"\\" ; b = 1\n', 'a = r    ; b = 1\n'),
        # LIVE. Three backslashes is still odd; escape processing would pair the
        # first two and then run past the close on the third.
        ('three_backslashes_close_at_the_quote',
         'a = r"\\\\\\" ; b = 1\n', 'a = r      ; b = 1\n'),
        # LIVE, and UNCHANGED by the fix -- the half that stops it from being
        # "special-case raw strings entirely". An even run closes at the same
        # quote under both readings, so this is what the tree already contains
        # (`bootstrap/stage1/src/codegen/codegen.vl:2119` is `r"\\"`).
        ('even_backslash_run_is_unmoved',
         'a = r"\\\\" ; b = 1\n', 'a = r     ; b = 1\n'),
        # DEAD. An ORDINARY string DOES take escapes, so the lexer's literal
        # really does swallow the rest of the line. Unchanged, and it must be.
        ('ordinary_string_still_takes_escapes',
         'a = "\\" ; b = 1\n', 'a =            \n'),
        # DEAD. `strlen(lex) == 1` (lexer.vl:343-348): the identifier here is
        # `foor`, so the quote opens an ordinary string.
        ('longer_identifier_is_not_a_raw_prefix',
         'a = foor"\\" ; b = 1\n', 'a = foor           \n'),
        ('underscore_r_is_not_a_raw_prefix',
         'a = _r"\\" ; b = 1\n', 'a = _r           \n'),
        # LIVE. Empty raw string; the closing quote is the very next character.
        ('empty_raw_string', 'a = r"" ; b = 1\n', 'a = r   ; b = 1\n'),
        # DEAD. A raw TRIPLE quote reaches the triple branch first, which is
        # correct: `scan_raw_string` tests for the triple opener before anything
        # else, and that branch takes no escapes either.
        ('raw_triple_quote_reaches_the_triple_branch',
         'a = r"""x\\""" ; b = 1\n', 'a = r         ; b = 1\n'),
    ):
        got = mask(src)
        if got != want:
            print("FAIL raw_string_%s:\n  src  %r\n  got  %r\n  want %r\n"
                  "  A single-line `r\"..\"` takes NO escapes and closes at the "
                  "first quote; an\n  ordinary one does take them. Masking "
                  "either like the other is a lexer\n  disagreement, and in the "
                  "over-masking direction it is FAIL-OPEN for the\n  "
                  "token-accounting caller -- see this module's docstring."
                  % (case, src, got, want))
            return 1
        ok("raw_string_%s" % case)

    # THE COUPLING, AND WHY THIS RUNNER EXISTS. The gate's own parse over a table
    # holding the exploit line must SEE the smuggled registration. Both holes
    # smuggle the SAME name -- the one P-LIVE-077 says must never be registered
    # -- and both were demonstrated end-to-end on the real table at 51 names,
    # `str_eq` absent, 60 tokens / 0 unaccounted, PASS.
    exploit_table = None
    for case, line, why in (
        ('raw_string', EXPLOIT,
         '`r"\\"` closes at its quote, so the rest of that line is code and '
         'velac1 emits the\n  call. If `str_eq` is missing the masker is '
         'processing escapes inside a RAW string\n  again -- the seventh '
         'fail-open.'),
        ('escaped_newline', EXPLOIT8,
         'the `\\` escapes the newline, so the literal ends at the `"` in '
         'column 1 of line 2\n  and the REST of that line is code. If `str_eq` '
         'is missing the masker is ending the\n  literal at the newline again '
         '-- the eighth fail-open, whose second half blanks a\n  whole live '
         'line.'),
        ('escaped_newline_char_literal', EXPLOIT9,
         "`scan_char_literal` takes the byte after a `\\` as the value whatever "
         'it is, newline\n  included, so this is ONE token ending at the `\'` in '
         "column 1 of line 2. If `str_eq` is\n  missing the masker is "
         'approximating that function with an anchored regex again --\n  the '
         'ninth fail-open, and the one the oracle found rather than a reader.'),
    ):
        exploit_table = TABLE.replace(
            '    // register_rt_void1(ctx, "commented_out_name", ctx.ty_ptr, '
            'local_defs)\n', line)
        if exploit_table == TABLE:
            print("FAIL %s_registration_is_seen: substitution did not apply"
                  % case)
            return 1
        got = parse_table_text(R, kinds, exploit_table)
        want = dict(WANT, str_eq=('ptr', ('ptr',)))
        if got != want:
            print("FAIL %s_registration_is_seen: returned %r, expected %r.\n"
                  "  %s" % (case, got, want, why))
            return 1
        ok("%s_registration_is_seen (str_eq enters the table)" % case)

    # ...AND THE BACKSTOP CANNOT NOTICE WHEN IT DOES NOT. Substitute a masker
    # that over-masks exactly as the pre-fix one did -- blank from the `r"` to
    # end of line -- and the parse does not raise, does not count an unaccounted
    # token, and quietly loses the name. That is the fail-OPEN direction stated
    # as an executable fact rather than as a claim in a comment; it is also what
    # makes the cases above load-bearing rather than decorative. Written against
    # the RAW-STRING exploit specifically, because the substituted masker is the
    # pre-fix one for that shape; the loop above left `exploit_table` holding the
    # last case, so it is rebuilt here rather than reused.
    exploit_table = TABLE.replace(
        '    // register_rt_void1(ctx, "commented_out_name", ctx.ty_ptr, '
        'local_defs)\n', EXPLOIT)

    def over_masking(s, fold_block_comment_newlines=False):
        out = list(mask(s, fold_block_comment_newlines))
        i = s.find('r"')
        while 0 <= i < len(s) and s[i] != '\n':
            out[i] = ' '
            i += 1
        return ''.join(out)

    real, stats = R.mask_code, {}
    try:
        R.mask_code = over_masking
        blind = parse_table_text(R, kinds, exploit_table)
        tmp = tempfile.mkdtemp(prefix='vela_source_mask_')
        try:
            p = os.path.join(tmp, 't.vl')
            with open(p, 'w', encoding='utf-8', newline='') as fh:
                fh.write(exploit_table)
            R.parse_registrations(p, kinds, stats)
        finally:
            shutil.rmtree(tmp, ignore_errors=True)
    except SystemExit as exc:
        R.mask_code = real
        print("FAIL raw_string_over_mask_is_fail_open_downstream: the "
              "over-masking masker RAISED (%s).\n  It must not: the whole point "
              "is that the backstop cannot see a token the masker\n  removed. "
              "If this fires the fixture has stopped demonstrating what it "
              "names." % exc)
        return 1
    finally:
        R.mask_code = real
    if 'str_eq' in blind or blind != WANT or stats.get('tokens') != 6:
        print("FAIL raw_string_over_mask_is_fail_open_downstream: got %r with "
              "stats %r.\n  Expected the smuggled name to VANISH silently (3 "
              "registrations, 3 definitions,\n  6 tokens, 0 unaccounted) under "
              "an over-masking masker. If it did not, this\n  fixture no longer "
              "shows why vela_source_mask is load-bearing for\n  "
              "_account_for_every_token." % (blind, stats))
        return 1
    ok("raw_string_over_mask_is_fail_open_downstream (silent, 0 unaccounted)")

    # PHANTOM REGISTRATIONS: can a commented-out or stringified registration
    # spanning lines be read as live? It cannot, and vela_rt_registrations.py's
    # pattern block is canonical for why (all three anchors must survive
    # masking). Moved here from check_rt_typed_names_selftest.py in TD-OPT-05u
    # iteration 2 because every one of them asserts what the MASKER leaves live,
    # not what the pattern matches -- the seam hole 7 made visible.
    #
    # MEASURED OVER 25 SHAPES for TD-OPT-05u at the helper-name, `(`->`ctx` and
    # `ctx`->`,` boundaries. The two carriers that stated this disagreed (12 in
    # the checker, 14 in the runner) and one also cited a phase-1 probe count
    # that exists nowhere -- `git grep` over d72e614 finds none -- so 25 is the
    # number measured; TD-OPT-05u item 5. These six are the load-bearing ones,
    # one per masking branch that can span a newline. The one shape read as a
    # registration that should not be -- `register_rt_ptr1("x"\n ctx, ..)` -- is
    # tolerated because a phantom can only ADD a name, which `--expect-names`
    # sees loudly; NOT because the compiler rejects it, which is true of that
    # shape and false of the class (velac1 recovers from other parse errors and
    # still emits). vela_rt_registrations.py carries the argument that holds.
    for case, body in (
        ('line_comment',
         '    // register_rt_ptr1(ctx\n'
         '    //     , "phantom", ctx.ty_ptr, local_defs)\n'),
        ('line_comment_with_a_live_comma_line',
         '    // register_rt_ptr1(ctx\n'
         '    , "phantom", ctx.ty_ptr, local_defs)\n'),
        ('block_comment',
         '    /* register_rt_ptr1(ctx\n'
         '       , "phantom", ctx.ty_ptr, local_defs) */\n'),
        ('nested_block_comment',
         '    /* a /* register_rt_ptr1(ctx\n'
         '       , "phantom", ctx.ty_ptr, local_defs) */ b */\n'),
        ('unterminated_block_comment',
         '    /* register_rt_ptr1(ctx\n'
         '       , "phantom", ctx.ty_ptr, local_defs)\n'),
        ('triple_quoted_string',
         '    const doc = """\nregister_rt_ptr1(ctx\n'
         '    , "phantom", ctx.ty_ptr, local_defs)\n"""\n'),
    ):
        phantom_table = TABLE.replace(
            '    // register_rt_void1(ctx, "commented_out_name", ctx.ty_ptr, '
            'local_defs)\n', body)
        if phantom_table == TABLE:
            print("FAIL phantom_%s: the substitution did not apply" % case)
            return 1
        got = parse_table_text(R, kinds, phantom_table)
        if got != WANT:
            print("FAIL phantom_%s: returned %r, expected %r.\n  A "
                  "registration inside a comment or a string is NOT a "
                  "registration, however it is\n  broken across lines. If "
                  "`phantom` appears, the raw/masked offset transfer is broken "
                  "--\n  the pattern must match on MASKED text."
                  % (case, got, WANT))
            return 1
        ok("phantom_%s_is_not_a_registration" % case)

    print()
    print("PASS: %d countable checks" % _CHECKS[0])
    return 0


if __name__ == '__main__':
    sys.exit(main())

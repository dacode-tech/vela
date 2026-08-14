#!/usr/bin/env python3
r'''Lexical masking for Vela source, shared by the .vl-scanning build gates.

`check_struct_lit.py` and `check_field_getter.py` are both threshold-0 build
gates that recognise declarations and literals with line-oriented regexes. A
regex has no lexical state, so running one over raw source reports constructs
that the compiler never sees:

    const x: u64 = 1 // historical form was P{ a: 1 }
    const msg = "expected P{ a: 1, b: 2 }"
    /* superseded:
    pub struct P { a: u64  b: u64  c: u64 }
    */
    const p = P{ a: ')', b: 1 }     // unbalances paren depth
    const p = P{ a: '}', b: 1 }     // ends the brace group early

Each of those is a build-breaking false positive on innocent code, so both
gates must run over masked text. `check_rt_typed_names.py` is the third caller
and reads this buffer the OTHER way round -- see "THE AXIS" below. This is the
one masking primitive: keep it here rather than duplicating it, because a
divergence between the copies is exactly the failure mode that shipped a
`//`-only masker to one script and none at all to the other.

`mask_code` returns a buffer of *exactly* the same length as its input with
every character belonging to a string literal, a char literal or a comment
replaced by a space (delimiters included). Newlines are preserved, so line
numbers and column offsets are identical in both buffers and the original text
can be indexed for reporting.

`fold_block_comment_newlines=True` IS THE ONE DEVIATION FROM THAT, AND IT IS
LEXER-FAITHFUL RATHER THAN CONVENIENT
--------------------------------------------------------------------------
Under that flag the newlines *inside* a `/* */` comment are blanked to spaces
too, which makes a caller's `[ \\t\\r]*` -- "lexer whitespace that is not a
Newline token" -- cross a block comment exactly as the lexer does. It is still
length-preserving; what it costs is line numbering after such a comment, so it
is opt-in and every caller that reports a line stays on the default.

The asymmetry with `//` is the whole point and is NOT a rounding error. In
`skip_whitespace_and_comments` (bootstrap/stage2/src/lexer/lexer.vl:364-398)
the block-comment branch consumes its own newlines via `consume_newline()`,
which advances without emitting a token, and it runs BEFORE `next_token`'s
`if self.ch == '\\n'` ASI check (lexer.vl:87-95). The `//` branch stops AT the
newline and leaves it for that check. So

    take /* spans
    a newline */ (1, 2)   IS a call -- compiled: `call i64 @take(i64 1, i64 2)`
    take /* c */
    (1, 2)                is NOT    -- the newline is outside the comment
    take // c
    (1, 2)                is NOT    -- `//` never swallows its newline

Hence only the bytes strictly inside `/*` .. `*/` fold. TD-OPT-05u: reading the
first shape as two statements is how a `register_rt_ptr1 /* smuggled\\n */ (ctx,
"str_eq", ..)` registration was demonstrated invisible to a threshold-0 gate
that reported PASS. All THREE properties -- the default mode preserving every
newline, the flag folding a block comment's and only a block comment's, and a
`//` comment's newline surviving BOTH -- are pinned in
`scripts/vela_source_mask_selftest.py`; each was unpinned until TD-OPT-05u
iteration 4, and mutating the fold condition to `if True:` passed the whole
tree.

THE AXIS IS THE LITERAL'S END POSITION, NOT "MORE MASKING VS LESS"
-----------------------------------------------------------------
This module used to say that every ambiguity is resolved by masking *more*,
never less -- an over-mask being only a missed finding on a tree already at 0,
an under-mask breaking the build -- and then, when a token-accounting caller
arrived, that an over-mask is fail-OPEN for that one and an under-mask still
cheap for both. **Both framings are wrong, and the second one was refuted by
the eighth fail-open.** The only thing that classifies a masker bug is whether
its LITERAL END POSITION agrees with the lexer's:

  * agree, and the two scanners stay in phase -- any difference in what is
    blanked *inside* the literal is confined to that literal;
  * disagree, and the two scanners **resynchronise one delimiter out of
    phase**, so from the resync point the code/literal polarity is INVERTED
    for the rest of the region. A single disagreement is therefore additive on
    one side of the resync and SUBTRACTIVE on the other, and the subtractive
    half deletes live code from the buffer.

That is not a refinement of "over- vs under-mask", it replaces it: hole 8 below
is an *under*-mask at the opening quote (a `\\`-escaped newline the masker
refused to cross) whose second half blanks an entire live line. So there is no
safe direction to round towards, and every branch here is settled against the
lexer position by position rather than against which direction feels safer.

WHY THAT MATTERS MORE FOR ONE CALLER THAN THE OTHER TWO. `check_struct_lit` and
`check_field_getter` report a construct they recognise, so a mask that removes
one costs them a finding: fail-closed. `check_rt_typed_names._account_for_
every_token` asserts the complement -- every live `register_rt_*` token is a
matched registration or a helper definition, anything else raises -- and its
input IS the masked buffer, so a token inside a wrongly-blanked span is not
unaccounted, it does not EXIST. That is fail-**OPEN**, and the backstop cannot
be its own backstop. Hence this module is load-bearing for that gate's
fail-closedness. `scripts/vela_rt_registrations.py` is canonical for that
gate's own rules and points here for these.

WHERE EACH LITERAL ENDS, WHICH IS THE WHOLE SPECIFICATION OF THIS FILE
----------------------------------------------------------------------
  * `//`             at the newline, which is NOT consumed (lexer.vl:372-377).
  * `/* */`          at the matching `*/` counting nesting, or at EOF; inside
                     it only `/*` and `*/` mean anything, so `/* "*/" */`
                     closes at the FIRST `*/` (lexer.vl:379-395).
  * `"""` / `r"""`   at the next `"""`, or at EOF. Newlines are ordinary
                     content and there is NO escape processing in either
                     spelling (lexer.vl:411-433, 450-471).
  * `r"..."`         at the FIRST `"`, at a `\\n`, or at EOF. NO escape
                     processing at all (lexer.vl:472-481).
  * `"..."`          at the first UNESCAPED `"`, at a `\\n` that is not itself
                     escaped, or at EOF. A `\\` consumes the next character
                     UNCONDITIONALLY, `\\n` included (lexer.vl:434-446).
  * `'..'`           `scan_char_literal` transcribed, not approximated
                     (lexer.vl:540-562): one `\\`-escape or one plain byte --
                     `\\n` included in both cases -- then a closing `'` if one
                     is there. `''` is a complete two-character token, `'ab'`
                     is the two-character token `'a` followed by `b`, and
                     `'\\x41'` is `'\\x` followed by the number `41`, because
                     that function has no `\\x` or `\\u{}` branch.

"AN UNTERMINATED LITERAL MASKS TO END OF LINE" IS RE-DERIVED, NOT INHERITED.
It is still exactly right for the RAW and CHAR branches and for a `//`
comment, because those literals cannot cross a newline at all. It is right for
a block comment and a triple-quoted string only in the sense that they run to
END OF FILE, which is what this does. It is WRONG for an ordinary `"` string,
which crosses every newline a `\\` escapes, and asserting it there was hole 8.
What is uniform is the rule underneath: **blank exactly to where the lexer's
literal ends, and resume as code at that byte.**

EVERY STRING FORM THE LEXER ACCEPTS IS HANDLED -- single-quoted char literals,
ordinary double-quoted strings, DEC-041 triple-quoted multi-line strings, and
the `r`-prefixed raw spellings of both. The triple-quoted form was an early
hole: because the masker read a raw triple-quote opener as an empty string
followed by an unterminated quote, it masked only to end of line and left the
*body* of every multi-line string in the code stream. That leaked a bare brace
from `tools/mod/namespace.vl:431-436` and reported a `Point{ x: 1 }` mentioned
inside a multi-line string as a truncated literal.

THE `r` PREFIX IS A BACKSCAN OVER THE WHOLE IDENTIFIER RUN, AND A ONE-CHARACTER
LOOKBEHIND WAS WRONG IN BOTH DIRECTIONS
------------------------------------------------------------------------------
The lexer reads `r"` as a raw string when the IDENTIFIER TOKEN immediately
before the quote is exactly `r` -- `strlen(lex) == 1` at lexer.vl:344-348 --
which `foor"x"` fails (the identifier is `foor`, and the quote opens an
ordinary string). A lookbehind of "the previous byte is `r` and the one before
it is not an identifier character" gets that right and gets NUMBERS wrong:
`2r"\\"`, `1e2r"\\"` and `0xFFr"\\"` are raw strings to BOTH lexers, because
`scan_number` (lexer.vl:484-534) stops at the `r` -- `r` is not a digit, not
`_`, and not a hex digit -- and `scan_ident` then produces a one-character `r`
with `self.ch == '"'`. stage1 is even more direct: `lexer.vl:385` fires on the
two bytes `r"` with no lookbehind at all. Dropping `0-9` from the lookbehind
"fixes" those three and breaks `a2r"`, which is the identifier `a2r` and an
ordinary string to both lexers.

So the rule here is the lexer's rule: take the maximal `[A-Za-z0-9_]` run
ending at the quote and ask whether the lexer's LAST TOKEN in it is a
one-character `r`. That is true iff the run is `r`, or the run is
`<something scan_number consumes whole>` + `r` -- `_NUMBER_RUN_RE` is that
"something", read off scan_number's three paths. A run that starts with a digit
begins a number token by construction (a maximal run's first byte is a token
start unless a preceding `scan_number` ate into it, and scan_number's extra
bytes -- `.`, `e`, `+`, `-` -- all break the run, which is why looking only at
the run is enough: `1.5r"` backscans to `5r` and answers the same).

A raw TRIPLE quote never reaches this predicate: the `"""` branch runs first,
which is correct -- `scan_raw_string` tests for the triple opener before
anything else, and neither triple spelling processes escapes, so the two agree
on the extent regardless.

THE NINE FAIL-OPEN HOLES OF TD-OPT-05u ARE COUNTED ONCE, IN
`scripts/vela_rt_registrations.py`'s DOCSTRING. THREE of them are in this file,
and the third was found by the oracle rather than by a reader:

  7. a single-line RAW string scanned WITH escape processing, which the lexer
     does not do (lexer.vl:472-481 is a bare
     `for self.ch != '"' and self.ch != -1 and self.ch != '\\n'`), so `r"a\\"`
     CLOSES at that quote while this masker ran past it and blanked to the next
     `"` or end of line. On

         if slen(r"\\") > 0 { register_rt_ptr1(ctx, "str_eq", ctx.ty_ptr, local_defs) }

     it returned `    if slen(r` + spaces + `str_eq` + spaces: `register_rt_ptr1
     (ctx,` was blanked ENTIRELY, so the token-accounting backstop saw 60 tokens
     and 0 unaccounted, the gate printed PASS with `--expect-names 51`
     untouched, and velac1 compiles that line to a real call.

  8. a `\\` immediately before a newline inside an ORDINARY string, refused by a
     `s[j + 1] != '\\n'` guard. Both lexers swallow that newline: stage2's
     `scan_string` tests `self.ch != '\\n'` at the LOOP TOP (lexer.vl:436) and
     the `if self.ch == '\\\\' { self.advance() }` branch advances TWICE
     (lexer.vl:437-440), stepping over it without the guard seeing it, and
     stage1's `scan_string` (bootstrap/stage1/src/lexer/string.vl:9-24) is
     identical in structure. Injected into the real table,

         if slen("abc\\
         ") > 0 { register_rt_ptr1(ctx, "str_eq", ctx.ty_ptr, local_defs) }

     masked to `    if slen(     ` and a SECOND line blanked from column 1 to
     its `}` -- the whole line velac1 compiles -- so the gate reported 51
     names with `str_eq` absent, 60 tokens, 0 unaccounted, PASS. This is the
     hole that refuted the monotonicity argument: the first line is
     under-masked and additive, the second is subtractive, and the subtractive
     half is fail-open.

  9. the CHAR-LITERAL branch, the same defect a third time and THE FIRST ONE
     FOUND BY MACHINE. `CHAR_LIT_RE` was an anchored regex approximating
     `scan_char_literal`, and `//bootstrap/tests:mask_lexer_oracle` flagged
     hundreds of generated grid files it gets wrong -- `''`, `'` + newline + `'`, `'\` +
     newline + `'`, `'ab'`, `'abc'`, four bare quotes, `'\x41'`, `'\u{41}'`, and each of
     those after a numeric or identifier prefix. The first six are each ONE
     token to `scan_char_literal` and the regex refused every one, so the masker
     fell to `blank_to_eol` and the polarity inverted for the rest of the line
     -- worse than hole 8, because a lone `'` at the head of the NEXT line is
     not a char literal either and that line went too. The `\x`/`\u{}` branches
     are the other direction: that function has no such branch, so `'\x41'` is
     the token `'\x` followed by the LIVE number `41`, which the masker blanked.
     Reachable end to end, unlike the suspicion it was filed as: injecting
     `if x == '\` + newline + `' { register_rt_ptr1(ctx, "str_eq", ..) }` into
     the real table gives 51 names with `str_eq` absent, 60 tokens, 0
     unaccounted, PASS, rc 0 -- and velac1 compiles that line to a real call
     (rc 0 with `call i64 @take` in a probe; the single probe this was filed
     against reported rc 1 and was measuring its harness). Closed by
     transcribing `scan_char_literal` instead of approximating it.

REACHABILITY, RE-DERIVED FOR NINE HOLES. **One of the nine was reachable on
the tree when it was found** -- hole 1 (`register_rt_i64_2`, an entry the table
really held). The other eight were not: holes 2-5's shapes appear in none of
the table's 10 revisions and there are 0 `register_rt_*` tokens elsewhere under
`bridge/`; hole 6's `pub fn` + newline + name appears nowhere; hole 7 needs a
single-line raw string containing an odd backslash run before its closing
quote, and the nearest thing in the tree is `r"\\\\"` at
`bootstrap/stage1/src/codegen/codegen.vl:2119`, an EVEN run both readings close
at the same place; hole 8 needs a `\\` at end of line inside a string, and all
FIVE lines in the 1281 tracked `.vl` files that end in a backslash are inside
`//` comments (`bootstrap/stage1/src/lexer/lexer.vl:477`,
`bootstrap/stage2/src/lexer/lexer.vl:550`,
`bootstrap/tests/velac2/t438_binary_tree.vl:97` and `:99`,
`bootstrap/tests/velac2/t858_json_bench_prof.vl:15`); and hole 9's shapes are
absent too -- the pre-fix masker and this one produce BYTE-IDENTICAL output over
all 1281 tracked `.vl`, the 11 `''` occurrences are all inside a string or a `//`
comment, and `'\x` and `'\u{` occur 0 times. Reachability is therefore not the
reason any of them mattered, and it is not evidence about the next one: the
backstop's whole premise is that shape does not matter.

WHAT NOW CHECKS THIS FILE BY MACHINE, AND WHERE ITS AUTHORITY STOPS
--------------------------------------------------------------------
Eight holes across five reviews, every one found by a human reading this file
against `src/lexer/lexer.vl` and none by the suite, is the evidence that
hand-derivation is the wrong mechanism. **The ninth was found by the oracle, on
its first run, in a branch nobody had reported.** `//bootstrap/tests:mask_lexer_oracle`
drives the REAL stage2 `Lexer` over a corpus and asserts the load-bearing
direction directly: **every byte inside a real code token is live in the masked
buffer.** See `scripts/check_mask_lexer_oracle.py` for the property, the corpus
and the derivation of a token's source extent.

THE ORACLE'S AUTHORITY STOPS AT STAGE2'S LEXER, AND THE TABLE IT PROVES THINGS
ABOUT IS COMPILED BY velac1. `bridge/**` is built by `bootstrap/stage1/velac1`;
`src/lexer/lexer.vl` is the SELF-HOSTED compiler, cited throughout this file
because it is the readable statement of the rule, and driven by the oracle
because it is the one that can be driven. Where the two disagree, the compiler
that runs decides. THE REGISTER IS HERE AND NOWHERE ELSE -- it was being kept ad
hoc across three files, and two of its three inherited rows do not survive
measurement. Every row below is a velac1 probe: a single-file `const y =
take(1, 2)` guarded by the shape, compiled with `bootstrap/stage1/velac1`,
grepped for `call i64 @take`.

  | shape             | stage2 (this spec, oracle-checked) | velac1 (runs)      |
  |-------------------|------------------------------------|--------------------|
  | `f(a` NL `, b)`   | ACCEPTED. `parse_postfix` calls    | rc 1, no call, no  |
  |                   | `skip_newlines()` after each       | IR at all          |
  |                   | argument (src/parser/expr.vl:209)  |                    |
  |                   | -- a PARSER row, not a lexer one:  |                    |
  |                   | the two LEXERS agree here          |                    |
  | an UNTERMINATED   | `StringLit` / `RawStringLit`       | `Illegal`          |
  | `"` or `r"`       | (lexer.vl:442-446, 477-481)        | (stage1 string.vl: |
  |                   |                                    | 13-15, 31-33)      |
  |                   | SAME EXTENT in both -- the literal ends at the newline  |
  |                   | either way, so this masker agrees with both and the     |
  |                   | outcome agrees too (no call, both). A token-KIND row,   |
  |                   | recorded because `_r"\\"` was filed as a divergence and  |
  |                   | this is what it actually is                            |
  | `''`              | one `IntLit`, value 0              | rc 0, REAL CALL    |
  |                   | (lexer.vl:554-560 consumes         | -- NOT a           |
  |                   | neither quote as a value)          | divergence         |

**The `''` row was filed as "rc 1 under velac1" and is REFUTED**: measured rc 0
with a real `call i64 @take`, in both `const c = ''` and `if x == '' { .. }`
placements. So is the `'\` + newline + `'` shape that was filed as "a single
velac1 probe was rc 1, so no live exploit was demonstrated" -- rc 0 with a real
call, as are `'` + newline + `'` and `'ab'`. All four were reachable end to end:
with the anchored char-literal regex this file used to carry, injecting
`if x == '\` + newline + `' { register_rt_ptr1(ctx, "str_eq", ..) }` into the real
table gives 51 names with `str_eq` absent, 60 tokens, 0 unaccounted, PASS, rc 0
-- the ninth fail-open, and the first one a machine found.

So the surviving divergence is ONE row, it is permissive-side (the cited spec
accepts, velac1 rejects), and that direction is the tolerable one for
`vela_rt_registrations` -- its phantom paragraph is canonical for why. It is NOT
a safety argument: velac1 recovers from other parse errors and still emits, and
that module's `DO NOT REST THIS ON "IT IS A PARSE ERROR"` note is canonical.

AND THE GAP IS COVERED BY HAND, WHICH IS STATED PLAINLY RATHER THAN GLOSSED. The
oracle does not compile anything with velac1 -- it drives stage2's lexer, and its
grid is a corpus for THAT. What covers the velac1 side is the probes in the table
above and in `vela_source_mask_selftest.py`'s raw-string rows, one per shape, run
by a person. So: the masker-vs-stage2-lexer half is mechanised and the
stage2-vs-velac1 half is not, and the honest reading of this file is that the
class it closes is the first half.
'''

import re

# `is_ident_cont` (lexer.vl:578-580), used by the raw-prefix backscan. ASCII
# only, because that function is: `str.isalnum()` would accept letters the lexer
# does not treat as identifier characters at all.
_IDENT_CONT_RE = re.compile(r'[0-9A-Za-z_]')

# Exactly the strings `scan_number` (lexer.vl:484-534) consumes IN FULL, given
# that the input is a run of `[A-Za-z0-9_]` starting with a digit -- so no `.`,
# `+` or `-` can appear in it. Its three paths, in its order: `0x`/`0X` then hex
# digits and `_`; `0b`/`0B` then binary digits and `_`; otherwise digits and `_`,
# then an optional `e`/`E` exponent whose own digits are also digits and `_`.
# `0x` and `0b` with an EMPTY tail are deliberately included: the lexer advances
# past both bytes unconditionally before it looks at what follows.
_NUMBER_RUN_RE = re.compile(
    r'\A(?:0[xX][0-9A-Fa-f_]*|0[bB][01_]*|[0-9][0-9_]*(?:[eE][0-9_]*)?)\Z')


def _is_raw_string_open(s, i):
    """`s[i]` is a `"`; True iff the lexer reads it as a raw-string opener.

    The lexer's test is on the identifier TOKEN before the quote, so this
    backscans the maximal identifier run and asks whether that run's last token
    is a one-character `r`. See the module docstring for why a one-character
    lookbehind is wrong for `2r"..."` in one direction and for `a2r"..."` in the
    other, and for why looking only at the run is sufficient."""
    j = i
    while j > 0 and _IDENT_CONT_RE.match(s, j - 1):
        j -= 1
    run = s[j:i]
    if run == 'r':
        return True
    return (len(run) > 1 and run[-1] == 'r'
            and _NUMBER_RUN_RE.match(run[:-1]) is not None)


def mask_code(s, fold_block_comment_newlines=False):
    """Blank string bodies, char literals, `//` comments and `/* */` comments.

    Returns a string of `len(s)` characters. With
    `fold_block_comment_newlines`, the newlines inside a `/* */` comment become
    spaces as well -- the lexer swallows them without emitting a Newline token,
    so a caller matching "inline whitespace" must be able to cross them. Line
    numbers derived from the result are then wrong by construction; derive them
    from the raw text, or leave the flag off. See the module docstring.
    """
    out = list(s)
    i, n = 0, len(s)

    def blank_span(start, end):
        """Blank `[start, end)` except newlines, which line numbering needs.

        A literal that crosses a newline (a `\\`-escaped one in an ordinary
        string, or the byte after a `'\\`) keeps it, exactly as a triple-quoted
        body already did: what the callers need is the FILE's line numbering,
        and `fold_block_comment_newlines` is the one documented exception."""
        for k in range(start, end):
            if s[k] != '\n':
                out[k] = ' '

    while i < n:
        c = s[i]
        if c == '/' and i + 1 < n and s[i + 1] == '/':
            # Ends AT the newline, which stays code -- the ASI check sees it.
            j = i
            while j < n and s[j] != '\n':
                out[j] = ' '
                j += 1
            i = j
            continue
        if c == '/' and i + 1 < n and s[i + 1] == '*':
            # Depth-counted to match the lexer, which recognises only `/*` and
            # `*/` in here. An unterminated block comment runs to end of file
            # there, so it does here too.
            depth, j = 0, i
            while j < n:
                if s[j] == '/' and j + 1 < n and s[j + 1] == '*':
                    depth += 1
                    out[j] = out[j + 1] = ' '
                    j += 2
                    continue
                if s[j] == '*' and j + 1 < n and s[j + 1] == '/':
                    depth -= 1
                    out[j] = out[j + 1] = ' '
                    j += 2
                    if depth == 0:
                        break
                    continue
                if s[j] != '\n' or fold_block_comment_newlines:
                    out[j] = ' '
                j += 1
            i = j
            continue
        if s.startswith('"""', i):
            # DEC-041 multi-line string, and the `r"""` raw spelling: the `r`
            # lexes as an identifier character and never reaches this branch.
            # Both branches scan for the closing `"""` only -- newlines are
            # ordinary content, there is no escape processing in either, and an
            # unterminated one runs to EOF -- so the extent does not depend on
            # which of the two the lexer took.
            j = s.find('"""', i + 3)
            end = n if j < 0 else j + 3
            blank_span(i, end)
            i = end
            continue
        if c == '"':
            # The literal ends at an unescaped `"`, at a `\n` not preceded by an
            # escaping `\`, or at EOF. In a RAW string `\` is content and the
            # first `"` closes it (hole 7); in an ordinary one `\` consumes the
            # next byte unconditionally, `\n` INCLUDED (hole 8). The `r` prefix
            # is decided by `_is_raw_string_open`, and left un-blanked, as the
            # `r` of a raw triple quote already is -- a bare `r` in the code
            # stream is an identifier no caller's pattern can anchor on, and
            # blanking it would move this module's output on files that do hold
            # raw strings.
            raw_str = i > 0 and s[i - 1] == 'r' and _is_raw_string_open(s, i)
            j = i + 1
            while j < n and s[j] != '"':
                if not raw_str and s[j] == '\\':
                    j += 2
                    continue
                if s[j] == '\n':
                    break
                j += 1
            # `j` may have stepped one past a trailing `\` at EOF; the lexer
            # ends the literal at EOF there too.
            j = min(j, n)
            end = j + 1 if j < n and s[j] == '"' else j
            blank_span(i, end)
            i = end
            continue
        if c == "'":
            # `scan_char_literal` (lexer.vl:540-562) transcribed. One `\`-escape
            # or one plain byte -- a newline is an ordinary byte in both cases --
            # then a closing `'` if one is there. No `\x`/`\u{}` branch, because
            # that function has none; `''` is a complete token; `'ab'` is `'a`
            # followed by `b`. The anchored regex this replaces refused three of
            # those and fell through to blanking the rest of the LINE, which
            # ended the literal in a different place from the lexer -- the axis
            # the module docstring is about.
            j = i + 1
            if j < n and s[j] == '\\':
                j += 1
                if j < n:
                    j += 1
            elif j < n and s[j] != "'":
                j += 1
            if j < n and s[j] == "'":
                j += 1
            blank_span(i, j)
            i = j
            continue
        i += 1
    return ''.join(out)

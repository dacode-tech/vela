#!/usr/bin/env python3
"""Lexical masking for Vela source, shared by the .vl-scanning build gates.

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
gates must run over masked text. This is the one masking primitive: keep it
here rather than duplicating it, because a divergence between the two copies
is exactly the failure mode that shipped a `//`-only masker to one script and
none at all to the other.

`mask_code` returns a buffer of *exactly* the same length as its input with
every character belonging to a string literal, a char literal or a comment
replaced by a space (delimiters included). Newlines are preserved, so line
numbers and column offsets are identical in both buffers and the original text
can be indexed for reporting.

FAIL-CLOSED
-----------
Every ambiguity is resolved by masking *more*, never less, because an
over-masked construct is a missed finding on a tree that is already at 0 while
an under-masked one breaks the build. Concretely: an unterminated string, char
literal or block comment masks to end of line (end of file for a block comment
or a triple-quoted string, which is what the lexer does). A stray unmatched `'`
used to fail *open* -- it masked nothing, so a following `//` could be
re-exposed as code and `let x = foo' // don't use P{ a: 1 }` was reported as a
truncation.

Every string form the lexer accepts is handled: single-quoted char literals,
ordinary double-quoted strings, DEC-041 triple-quoted multi-line strings, and
the `r`-prefixed raw spellings of both. The triple-quoted form was the last
hole: because the masker read a raw triple-quote opener as an empty string
followed by an unterminated quote, it masked only to end of line and left the
*body* of every multi-line string in the code stream. That leaked a bare brace
from `tools/mod/namespace.vl:431-436` and reported a `Point{ x: 1 }` mentioned
inside a multi-line string as a truncated literal.

The one deliberate over-mask: single-line raw strings (`r"..."`) are scanned
with escape processing even though the lexer does not, so `r"a\"` masks to end
of line where the lexer would close at the quote. That is the fail-closed
direction and costs nothing on the current tree.
"""

# Block comments nest, and the nesting is depth-counted, per
# `skip_whitespace_and_comments` in bootstrap/stage2/src/lexer/lexer.vl:375-395.
# Inside a block comment the lexer recognises *only* `/*` and `*/`: quotes have
# no meaning there, so `/* "*/" */` closes at the first `*/`. This masker
# mirrors that exactly -- a masker that honoured quotes inside a comment would
# disagree with the compiler about where the comment ends.

import re

# A char literal is exactly one code point: a plain character, a `\`-escape, or
# a `\x`/`\u{}` escape. Anchored *and* exhaustive on purpose. A window-based
# scan ("mask up to the next `'` within N characters") is not good enough: it
# fails open on
#
#     let x = foo' // don't use P{ a: 1 }
#
# by pairing the stray `'` with the apostrophe in `don't`, which unmasks the
# rest of the comment and re-exposes `P{ a: 1 }` as code. Anything that is not
# a complete char literal is treated as a lexical error and masked to end of
# line instead.
CHAR_LIT_RE = re.compile(
    r"'(?:[^'\\\n]|\\u\{[0-9A-Fa-f]{1,6}\}|\\x[0-9A-Fa-f]{2}|\\[^\n])'")


def mask_code(s):
    """Blank string bodies, char literals, `//` comments and `/* */` comments.

    Returns a string of `len(s)` characters. See the module docstring.
    """
    out = list(s)
    i, n = 0, len(s)

    def blank_to_eol(start):
        j = start
        while j < n and s[j] != '\n':
            out[j] = ' '
            j += 1
        return j

    while i < n:
        c = s[i]
        if c == '/' and i + 1 < n and s[i + 1] == '/':
            i = blank_to_eol(i)
            continue
        if c == '/' and i + 1 < n and s[i + 1] == '*':
            # Depth-counted to match the lexer. An unterminated block comment
            # runs to end of file there, so it does here too.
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
                if s[j] != '\n':
                    out[j] = ' '
                j += 1
            i = j
            continue
        if s.startswith('"""', i):
            # DEC-041 multi-line string, and the `r"""` raw spelling: the `r`
            # lexes as an identifier character and never reaches this branch.
            # `scan_string` / `scan_raw_string` (lexer.vl:410-471) scan for the
            # closing `"""` only -- newlines are ordinary content and there is
            # no escape processing -- and an unterminated one runs to EOF.
            j = s.find('"""', i + 3)
            end = n if j < 0 else j + 3
            for k in range(i, end):
                if s[k] != '\n':
                    out[k] = ' '
            i = end
            continue
        if c == '"':
            j = i + 1
            while j < n and s[j] != '"' and s[j] != '\n':
                if s[j] == '\\' and j + 1 < n and s[j + 1] != '\n':
                    out[j] = out[j + 1] = ' '
                    j += 2
                    continue
                out[j] = ' '
                j += 1
            if j < n and s[j] == '"':
                out[i] = out[j] = ' '
                i = j + 1
            else:
                # Unterminated on this line. Fail closed: mask the rest of the
                # line rather than resuming as code (which would re-expose a
                # trailing comment) or swallowing the rest of the file.
                i = blank_to_eol(i)
            continue
        if c == "'":
            cm = CHAR_LIT_RE.match(s, i)
            if cm:
                for k in range(cm.start(), cm.end()):
                    out[k] = ' '
                i = cm.end()
            else:
                # Not a char literal. Fail closed, as for strings.
                i = blank_to_eol(i)
            continue
        i += 1
    return ''.join(out)

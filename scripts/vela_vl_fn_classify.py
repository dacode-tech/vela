#!/usr/bin/env python3
"""Find `fn` declarations and definitions in Vela source, fail-closed.

The criteria-(a)/(c) half of `scripts/check_rt_typed_names.py`: given a set of
names and a list of `.vl` paths, report every `fn <name>` in them and whether it
is a bodied DEFINITION or an extern DECLARATION. Criterion (a) is "no bodied
`.vl` definition of a registered name anywhere" and criterion (c) is "every
declaration of one agrees with the table's return type"; both rest entirely on
this classification. `check_rt_typed_names.py` owns the POLICY (which kinds are
compared against which spellings) and this module owns the PARSE.

THE EXACT MIRROR OF `scripts/vela_ll_defines.py`, AND THAT SYMMETRY IS WHY THE
SEAM IS REAL
------------------------------------------------------------------------------
That module is the `.ll` `define`-HEADER parser the same gate's criterion (b)
rests on; this one is the `.vl` `fn`-HEADER parser criteria (a) and (c) rest on.
The two are the same shape at every point that matters:

  * both read only a HEADER and never a body, so P-LIVE-057's `\\{([^}]*)\\}`
    trap -- a "body matcher" truncating at the first `}` -- has nothing to
    truncate in either;
  * both take their bracket groups by BALANCE (`_skip_balanced` here,
    `scan_defines`' paren walk there), so a signature broken across lines parses;
  * both run over a length-preserving MASKED buffer (`vela_source_mask.mask_code`
    here, `vela_ll_defines.mask_ll` there) so a construct inside a comment or a
    string is not read as code;
  * both REPORT what they cannot read instead of guessing -- `unparsed` here,
    a raised `ValueError` there.

TD-OPT-05p phase 1 extracted the `.ll` side; TD-OPT-05u extracts this one, at the
seam that phase recorded. The MOVE was behaviour-preserving by construction --
nothing moved here was edited, and the gate's full stdout+stderr over the
389-file corpus was byte-identical across it. Review of TD-OPT-05u then found
three further fail-open shapes in `_FN_HEAD_TEMPLATE` and widened it; that is a
behaviour change, deliberately made after the move rather than inside it, and
the corpus figures are unmoved by it too (0 defs / 691 decls / 0 unparsed).

FINDING A `fn` AND CLASSIFYING IT ARE SEPARATE STEPS
-----------------------------------------------------
That is the whole reason the first two versions of this scanner were wrong. All
SIX holes -- these three, plus the three `_FN_HEAD_TEMPLATE` ones stated beside
it -- are FIXTURES in `scripts/vela_vl_fn_classify_selftest.py`, named with the
construct each one hid; read them there. Only the rules they produced are here.

  * ANCHOR ON THE NAME, never on `^[ \\t]*(?:pub[ \\t]+)?fn`, which drops every
    modifier the grammar allows before `fn` -- `src/parser/decl.vl` accepts a
    DEC-011 effect ident (`is_effect_ident`, `src/parser/parser.vl:107-136`:
    `io`, `async`, `alloc`, `blocking`) plus annotations, not necessarily on
    their own line, so `async fn println(..) void { .. }` matched NOTHING.
  * CLASSIFY WITH A REAL PARSER, not the same regex: `\\(([^)]*)\\)...(\\{?)$`
    misfiles a next-line `{` as an extern declaration and cannot see
    `fn println<T>(..)` at all.
  * ANYTHING UNCLASSIFIABLE IS UNPARSED, never assumed benign; see the caller's
    `--max-unparsed`. (`check_field_getter`'s first version had this defect too.)
"""

import re

from vela_source_mask import mask_code

# `\s+`, AND THE `[ \t\r]+` IT REPLACES WAS FAIL-OPEN ON THREE SHAPES. Review of
# TD-OPT-05u found the same class in `_REGISTER_CALL_RE`; auditing this template
# against the same lexer facts found it here too, and here it is worse -- a
# missed registration adds an unchecked name, a missed `fn` header hides a
# criterion-(a) DEFINITION, which is the thing the gate exists to find.
#
# "Is a `\n` between these two tokens a Newline token?" is NOT a property of the
# whitespace. It is `ends_stmt(previous token)` (src/token/token.vl:395-421):
# `next_token` only synthesises a Newline when `self.prev_ends` is set, and
# otherwise takes `consume_newline(); return self.next_token()` -- i.e. the
# newline vanishes (src/lexer/lexer.vl:87-95; skip_whitespace_and_comments, which
# runs first, is :364-398). **`KwFn` is not in `ends_stmt`.**
# So after the `fn` keyword a newline is not a token at all, and
#
#     pub fn
#     str_eq(a: string, b: string) bool { return true }
#
# is a real definition. Compiled: `define linkonce_odr i64 @str_eq(..)`. This
# scanner returned `([], [], [], 1)` for it -- not UNPARSED, INVISIBLE, over the
# one name P-LIVE-077 says must never be shadowed. Two more shapes, same cause:
# `fn /* c\n */ str_eq(..)` (the block-comment branch swallows its own newlines
# before the ASI check) and `fn // c\n str_eq(..)` (the newline is reached with
# `prev_ends` false). All three compile to a real `define`; all three were
# invisible. `\s` covers every one of them and, since `masked` blanks comment
# bytes to spaces, covers any comment shape between the two tokens.
#
# The contrast with `_REGISTER_CALL_RE` position 1 is the point, not an
# inconsistency: THERE the preceding token is an Ident, `ends_stmt` is true, and
# a newline IS a token -- so that position must stay `[ \t\r]` and gets its
# lexer-faithfulness from `fold_block_comment_newlines` instead. Same lexer
# rule, opposite answer, because the preceding token differs.
#
# Measured over the 389-file corpus: 0 defs / 691 decls / 0 unparsed, identical
# before and after the widening. It closes a hole and moves nothing.
_FN_HEAD_TEMPLATE = r'\bfn\s+(%s)\b'

# Everything the grammar allows between the start of a line and `fn`: any number
# of annotations, then `pub`, then one DEC-011 effect ident. Anything else --
# including a `fn` mid-expression -- is UNPARSED, not assumed benign.
_FN_PREFIX_RE = re.compile(
    r'^[ \t\r]*(?:@\w+(?:\([^)\n]*\))?[ \t\r]+)*(?:pub[ \t\r]+)?'
    r'(?:(?:io|async|alloc|blocking)[ \t\r]+)?$'
)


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
    # ` ` and `\t` ONLY, and the omission of `\n` is deliberate rather than an
    # oversight of the same class as `_FN_HEAD_TEMPLATE`'s. `pub fn str_eq` +
    # newline + `(a: string, b: string) bool { .. }` compiles under velac1 (rc 0,
    # `define linkonce_odr i64 @str_eq`) and lands in `unparsed` here -- which is
    # fail-CLOSED, `--max-unparsed 0` making it rc 1. Widening to `\s` would fix
    # that shape and simultaneously reclassify the extern DECLARATION form
    # (`pub fn f` + newline + `(..) u64` with no body) from unparsed to a
    # silently-cleared `decl`, which is the worse trade. The gate's report names
    # the shape so the reader is not sent looking for an unbalanced bracket.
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
            # newline='' keeps the raw byte offsets and the `\n` count equal to
            # the file on disk, so the masked/raw offset transfer is exact and a
            # reported line number is the one an editor shows. It is NOT the
            # `\r`-is-not-a-Newline-token reason any more: that was true while
            # this template was `[ \t\r]+` and `\s` now matches both (measured
            # -- removing it here fails 0 of the runners, while the same mutation
            # on parse_registrations, still `[ \t\r]`, fails 1 fixture).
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

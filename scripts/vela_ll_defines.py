#!/usr/bin/env python3
"""Read `define` HEADERS out of hand-written LLVM IR, fail-closed.

Shared by `scripts/gen_rt_typed_names_tsv.py` (which writes the Pass 1c
evidence TSV) and `scripts/check_rt_typed_names.py --evidence` (which re-checks
it). TD-OPT-05p phase 1.

ONE COPY, ON PURPOSE. The generator and the checker must agree on the
normalised spelling of a signature to the byte, or the checker reports a
disagreement that only exists between two parsers. Two implementations of
"what does `define weak ptr @f(ptr noalias %p)` mean" would drift apart on
their own schedules, and each gate would then be measuring its own parser
rather than the tree, so there is exactly one. (This is a DUPLICATION hazard,
not P-LIVE-075's -- that one is about an enumerated classification being
fail-open, and it is cited for that, correctly, in the next section.)

WHAT IS PARSED, AND WHY THIS IS NOT A BODY MATCHER
--------------------------------------------------
Only the header: `define <keywords> <ret> @<name> ( <params> )`. The body is
never read, so P-LIVE-057's `\\{([^}]*)\\}` trap -- a "body matcher" that
truncates at the first `}` -- is not merely avoided, it has nothing to
truncate. The argument list is taken by paren BALANCE, so a header broken
across lines parses.

WHERE A `define` IS LOOKED FOR, AND WHY IT IS NOT `^[ \\t]*define`
-----------------------------------------------------------------
It was, until review demonstrated the hole: `} define weak i64 @slice(..) {
ret i64 0 }` is valid IR that a line-initial anchor never sees, so a competing
definition of a table name could be appended mid-line and leave the evidence
TSV byte-identical.

Dropping the anchor outright is NOT the fix, and was measured before being
rejected: `\\bdefine\\b` also matches inside `@Scope.define(..)` -- a Vela method
named `define`, mangled -- for **374** false hits. So the anchor is replaced by a
lookbehind that rejects exactly the identifier context: `define` preceded by a
word character, `.`, `$`, `@`, `%` or `!` is part of a name; anything else is the
keyword. Over a NAMED corpus of **765 modules / 26851 `define` headers** -- 87
hand-written (`bootstrap/stage1/stdlib0` + `bootstrap/stage2/runtime`) + 362
`//bootstrap/stage2:injected_ll` + 316 `:compiler_ll` -- it yields EXACTLY the
anchored pattern's match set, 0 extra and 0 parse errors, plus the mid-line
shape. The corpus is named because an unnamed one gets re-derived over a
different set of built `*_ll` outputs and the figure then reads as stale; an
earlier draft of this paragraph said "2068 modules / 80913 headers", which was
this same measurement over whatever `bazel-bin/bootstrap/stage2/*_ll*` happened
to exist at the time and is not reproducible from a command.

FAIL CLOSED ON A SHAPE IT DOES NOT KNOW
---------------------------------------
The prefix between `define` and the return type can carry linkage, preemption,
visibility, DLL storage, a calling convention and return attributes -- and
these are not hypothetical. The first-token histogram, NAMED to its corpus
because an unnamed figure in this workstream gets re-derived over the wrong one
and called stale (review measured `compiler_ll` and reported these as not
reproducible): over **`//bootstrap/stage2:injected_ll`, 362 modules, 13224
`define` headers**, it is `weak` 7025 / no keyword at all 4696 / `internal`
1494 / `linkonce_odr` 9. Recipe:

    bazel build //bootstrap/stage2:injected_ll
    grep -h '^define ' bazel-bin/bootstrap/stage2/injected_ll/injected/*.ll \\
        | awk '{print $2}' | sort | uniq -c | sort -rn

counting a first token that is a TYPE (`i64`, `void`, `ptr`, ...) as "no
keyword". `:compiler_ll` is a different corpus and gives different numbers --
316 modules, 12735 headers, `weak` 7018 / none 4239 / `internal` 1478 /
`linkonce_odr` **0** -- because it is the 316 `src/**` modules without the
stdlib and runtime IR that `injected_ll` adds.

Those keywords are ENUMERATED here, which would be fail-open on its own
(P-LIVE-075). It is fail-closed because of what happens to a keyword NOT in the
list: it survives into the return-type position and raises. Which of the two
raises fires depends on the shape, and BOTH messages name the way out:

  * one unknown token before the type (`define frobnicate i64 @f()`) leaves two
    tokens where one is expected, so `_return_type`'s "cannot tell where the
    return type ends" branch fires -- the common case, and its message points at
    `_HEADER_KEYWORDS` explicitly for that reason;
  * an unknown token in the type POSITION with nothing after it (`define
    frobnicate @f()`) reaches `_normalise_type` and gets "cannot read %r as an
    LLVM type".

Either way an unknown attribute is reported by name rather than silently
absorbed into a signature. The same holds for a return type this module has no
spelling for (an aggregate, a vector): raise, do not guess.

Parameter ATTRIBUTES are ignored rather than enumerated, and that is correct
rather than lax: LangRef puts the parameter type FIRST (`<type> [attrs]
[name]`), so everything after the type is by construction not the type. Only
`addrspace(N)`, which is part of a `ptr` type and follows it, is read.

`i8*` normalises to `ptr` (P-LIVE-062: `llvm-as` accepts the legacy spelling
and `llvm-dis` prints it back as `ptr`, so they are one type and comparing the
spellings is a measurement artifact).

A QUOTED NAME IS THE SAME SYMBOL AS A BARE ONE, so it is read from the RAW
buffer
---------------------------------------------------------------------------
`mask_ll` blanks string CONTENTS, and `define i64 @"List.len"(i64)` has its
function name inside a string. Matching the name group on the masked buffer
therefore yielded a run of SPACES -- silently, with nothing raised. Reproduced
before the fix on a tracked file: `scan_defines` on
`bootstrap/stage2/runtime/inline_test_stubs.ll` returned three entries whose
names were `'            '`, `'        '` and `'                      '` instead
of `List.__index`, `List.len` and `Token.__field_get_kind`.

That is not cosmetic. LLVM treats `@"slice"` and `@slice` as ONE symbol --
`llvm-as` rejects the pair with `invalid redefinition of function` -- so a
competing definition of a table name written in the quoted style is a real link
hazard, and both gates were blind to it: appending
`define weak i64 @slice(i64,i64,i64)` makes the generator hard-fail on the
signature disagreement, while the identical line written `@"slice"` left both
gates green with a byte-identical TSV. `mask_ll` is length-preserving (asserted
below), so the fix is the same raw/masked offset transfer
`check_rt_typed_names.py::parse_table` uses: find the span on the masked buffer,
re-read it from the raw one. An empty or whitespace-only resolved name raises
rather than being reported.

ESCAPES IN A QUOTED NAME RAISE. LLVM spells a byte in a quoted identifier as
`\\41`, so `@"a\\20b"` is the symbol `a b` and the raw text is not the name.
Decoding it is not implemented because no such name exists in the corpus, and
guessing is the one thing this module does not do: a backslash in a quoted name
is reported. (`TD-OPT-05t` is directly downstream of all of this -- that task is
`len`, and `@"List.len"` is one of the three lines above.)
"""

import re

# Everything LangRef allows between `define` and the result type. See the
# module docstring for why enumerating this is fail-CLOSED here: a keyword
# missing from this set does not get skipped, it gets reported as a bad return
# type. Add to it only after checking the artifact.
_HEADER_KEYWORDS = frozenset("""
private internal available_externally linkonce weak common appending
extern_weak linkonce_odr weak_odr external
dso_local dso_preemptable
default hidden protected
dllimport dllexport
ccc fastcc coldcc ghccc anyregcc preserve_mostcc preserve_allcc
preserve_nonecc cxx_fast_tlscc tailcc swiftcc swifttailcc cfguard_checkcc
webkit_jscc x86_stdcallcc x86_fastcallcc x86_thiscallcc x86_vectorcallcc
x86_regcallcc x86_64_sysvcc win64cc arm_apcscc arm_aapcscc arm_aapcs_vfpcc
aarch64_vector_pcs aarch64_sve_vector_pcs amdgpu_kernel spir_func spir_kernel
zeroext signext inreg noalias nonnull nofree noundef returned writable
dead_on_unwind dead_on_return allocalign allocptr readnone readonly writeonly
immarg nest
""".split())

# Two-token forms: the keyword plus one operand. `align 8`, `cc 11`.
_HEADER_KEYWORDS_WITH_OPERAND = frozenset({'align', 'cc'})

# Return types this module can spell. Anything else raises rather than being
# guessed at -- an aggregate or vector return in a runtime shim is a shape
# whose normalisation nobody has thought about yet.
_TYPE_RE = re.compile(
    r'\A(?:void|ptr(?: addrspace\(\d+\))?|i\d+'
    r'|half|bfloat|float|double|fp128|x86_fp80|ppc_fp128|x86_amx)\Z'
)

# NOT `^[ \t]*define` and NOT a bare `\bdefine\b` -- see the module docstring
# for the measurement that rejected both. The lookbehind excludes exactly the
# identifier context (`@Scope.define`, `%x.define`, `!define`, `a_define`,
# `@foo-define`); a `define` after `}` on the same line is the keyword and is now
# found.
#
# `-` IS IN THE SET BECAUSE `_FN_NAME_RE` BELOW ADMITS IT IN A BARE NAME, and the
# two must agree on what a name character is or the disagreement is
# build-BREAKING rather than merely fail-open: `@foo-define(` would match the
# keyword, then search forward for the next `@name(` and either mis-attribute a
# signature or raise on innocent IR. 0 of the 13224 `injected_ll` names contain
# `-` today, so it is theoretical -- but it is the direction that hard-fails, and
# `a_hyphenated_name_ending_in_define` is the fixture.
_DEFINE_RE = re.compile(r'(?<![\w.$@%!-])define\b')
# `@name(` or `@"quoted name"(`, with the newline allowed so a header split
# across lines still finds its argument list. Group 1 is the quoted spelling's
# CONTENT and group 2 the bare one; both are read back out of the raw buffer at
# the matched offset, because the masked buffer holds spaces for group 1.
_FN_NAME_RE = re.compile(r'@(?:"([^"\n]*)"|([-\w.$]+))\s*\(')


def mask_ll(raw):
    """Blank out `;` comments and string CONTENTS, preserving length exactly.

    Length preservation is what makes an offset in the masked buffer a valid
    offset in the raw one, the same contract `vela_source_mask.mask_code` has.
    Newlines survive so line numbers are unaffected.

    Both maskings are load bearing. A `;` inside a `section "a;b"` operand
    would otherwise blank the rest of a real header, and a `define` inside a
    `c"..."` initialiser would otherwise be read as a definition.
    """
    out = []
    i, n = 0, len(raw)
    while i < n:
        c = raw[i]
        if c == ';':
            eol = raw.find('\n', i)
            eol = n if eol < 0 else eol
            out.append(' ' * (eol - i))
            i = eol
        elif c == '"':
            out.append('"')
            i += 1
            while i < n and raw[i] != '"':
                # An escaped byte in LLVM IR is `\41`, never `\"`, so a
                # backslash needs no lookahead -- but blank it anyway so the
                # masked buffer holds no quote-like character.
                out.append('\n' if raw[i] == '\n' else ' ')
                i += 1
            if i < n:
                out.append('"')
                i += 1
        else:
            out.append(c)
            i += 1
    masked = ''.join(out)
    if len(masked) != len(raw):
        raise ValueError("mask_ll changed the length of its input")
    return masked


def _split_top_level(text, sep):
    """Split on `sep` at bracket depth 0. `(`/`[`/`{`/`<` all nest."""
    parts, depth, start = [], 0, 0
    for i, c in enumerate(text):
        if c in '([{<':
            depth += 1
        elif c in ')]}>':
            depth -= 1
        elif c == sep and depth == 0:
            parts.append(text[start:i])
            start = i + 1
    parts.append(text[start:])
    return parts


def _tokenise(text):
    """Whitespace-split, but keep a balanced bracket group attached to its token.

    `dereferenceable(8)` is one token; so is `range(i32 0, 10)`, which contains
    both a space and a comma and would otherwise split into three. `{ i64, i64 }`
    and `<4 x i32>` are one token for the same reason -- this module has no
    spelling for either, and one token gets the "cannot read %r as an LLVM type"
    message rather than the vaguer "cannot tell where the return type ends".
    """
    toks, buf, depth = [], [], 0
    for c in text:
        if c in '([{<':
            depth += 1
        elif c in ')]}>':
            depth -= 1
        if c.isspace() and depth == 0:
            if buf:
                toks.append(''.join(buf))
                buf = []
        else:
            buf.append(c)
    if buf:
        toks.append(''.join(buf))
    return toks


def _normalise_type(text, where):
    """Validate one LLVM type and return its canonical spelling."""
    t = ' '.join(text.split())
    if t.endswith('*'):
        # P-LIVE-062: `i8*` and `ptr` are one type to LLVM 22.
        t = 'ptr'
    if not _TYPE_RE.match(t):
        raise ValueError(
            "%s: cannot read %r as an LLVM type.\n"
            "  If it is a return/parameter ATTRIBUTE, add it to "
            "_HEADER_KEYWORDS in scripts/vela_ll_defines.py.\n"
            "  If it is a real type this module has no spelling for, add it to "
            "_TYPE_RE and decide how it normalises.\n"
            "  It is reported rather than skipped on purpose: a signature "
            "assembled around an unread token\n"
            "  would be a wrong claim about the ABI, which is what the "
            "evidence TSV exists to prevent." % (where, t)
        )
    return t


def _return_type(prefix, where):
    """Strip the header keywords off `prefix`; what is left is the type."""
    toks = _tokenise(prefix)
    i = 0
    while i < len(toks):
        t = toks[i]
        if t in _HEADER_KEYWORDS or (t.endswith(')') and '(' in t
                                     and t.split('(', 1)[0] in
                                     ('dereferenceable',
                                      'dereferenceable_or_null', 'range',
                                      'align', 'byval', 'sret', 'byref',
                                      'elementtype', 'preallocated',
                                      'inalloca', 'captures', 'initializes')):
            i += 1
        elif t in _HEADER_KEYWORDS_WITH_OPERAND and i + 1 < len(toks):
            i += 2
        else:
            break
    rest = toks[i:]
    if not rest:
        raise ValueError("%s: `define` header has no return type" % where)
    # `ptr addrspace(1)` is two tokens and one type; nothing else is.
    if len(rest) == 2 and rest[0] == 'ptr' and rest[1].startswith('addrspace('):
        return _normalise_type(' '.join(rest), where)
    if len(rest) != 1:
        raise ValueError(
            "%s: cannot tell where the return type ends in %r (%d tokens left "
            "after the known header keywords).\n"
            "  This is the branch an UNKNOWN linkage/visibility/calling-"
            "convention/return-attribute keyword\n"
            "  reaches: it is not skipped, it survives into the return-type "
            "position and lands here. Add it\n"
            "  to _HEADER_KEYWORDS (or _HEADER_KEYWORDS_WITH_OPERAND, if it "
            "takes one operand) in\n"
            "  scripts/vela_ll_defines.py after checking the artifact -- do not "
            "widen _TYPE_RE for it."
            % (where, ' '.join(rest), len(rest)))
    return _normalise_type(rest[0], where)


def _param_types(args, where):
    """Normalised parameter types of an argument list, names/attrs stripped."""
    if not args.strip():
        return []
    out = []
    for raw in _split_top_level(args, ','):
        piece = raw.strip()
        if piece == '...':
            out.append('...')
            continue
        if not piece:
            raise ValueError("%s: empty parameter in %r" % (where, args))
        toks = _tokenise(piece)
        if len(toks) >= 2 and toks[0] == 'ptr' \
                and toks[1].startswith('addrspace('):
            out.append(_normalise_type('%s %s' % (toks[0], toks[1]), where))
        else:
            # LangRef: `<type> [parameter Attrs] [name]`. The type is first, so
            # everything after it is definitionally not the type.
            out.append(_normalise_type(toks[0], where))
    return out


def format_signature(ret, params):
    """`('ptr', ['ptr', 'i64'])` -> `'ptr (ptr, i64)'`. The TSV's spelling."""
    return '%s (%s)' % (ret, ', '.join(params))


def _resolve_name(raw, masked, nm, where):
    """The function name of a `_FN_NAME_RE` match, read from the RAW buffer.

    `mask_ll` blanks string contents, so a quoted name (`@"List.len"`) is a run
    of spaces in `masked`. Length preservation makes the masked span a valid raw
    span, which is the same offset transfer `check_rt_typed_names.py::parse_table`
    uses for the registration name literals.
    """
    quoted = nm.group(1) is not None
    lo, hi = nm.span(1) if quoted else nm.span(2)
    name = raw[lo:hi]
    if not name.strip():
        raise ValueError(
            "%s: `define` has an empty or blank function name (%r).\n"
            "  If this fired on a quoted name, the raw/masked offset transfer "
            "in _resolve_name is broken:\n"
            "  mask_ll blanks string CONTENTS, so the name must be re-read from "
            "the raw buffer." % (where, name))
    if quoted and '\\' in name:
        raise ValueError(
            "%s: quoted function name %r contains a backslash escape.\n"
            "  LLVM spells a byte in a quoted identifier as `\\\\41`, so the raw "
            "text is NOT the symbol name\n"
            "  and comparing it against a table entry would be a wrong claim. "
            "Decode it in _resolve_name\n"
            "  (scripts/vela_ll_defines.py) and add a selftest fixture rather "
            "than skipping the define."
            % (where, name))
    return name


def scan_defines(path, raw=None):
    """Every `define` in one `.ll`: [(line, name, signature)], file order.

    `line` is 1-based and is the line the `define` KEYWORD is on, so an
    off-by-one in a hand-written citation is a mismatch rather than a near
    miss. Raises ValueError, tagged with `path:line`, on any header it cannot
    read -- see the module docstring.
    """
    if raw is None:
        # newline='' so a lone `\r` is not rewritten; length preservation in
        # mask_ll depends on the buffer being what is on disk.
        with open(path, encoding='utf-8', errors='replace', newline='') as fh:
            raw = fh.read()
    masked = mask_ll(raw)
    out = []
    for dm in _DEFINE_RE.finditer(masked):
        line = masked.count('\n', 0, dm.start()) + 1
        where = '%s:%d' % (path, line)
        nm = _FN_NAME_RE.search(masked, dm.end())
        if nm is None:
            raise ValueError("%s: `define` with no `@name(` after it" % where)
        # RAW, not masked: a quoted name is spaces in `masked`. See _resolve_name
        # and the module docstring -- this is where must-fix 1 lived.
        name = _resolve_name(raw, masked, nm, where)
        # Balance from the `(` the name match ended on.
        i, depth = nm.end() - 1, 0
        while i < len(masked):
            if masked[i] == '(':
                depth += 1
            elif masked[i] == ')':
                depth -= 1
                if depth == 0:
                    break
            i += 1
        else:
            raise ValueError("%s: argument list of @%s never closes"
                             % (where, name))
        ret = _return_type(masked[dm.end():nm.start()], where)
        # MASKED, not raw: a `;` comment inside a multi-line argument list
        # would otherwise be read as a parameter.
        params = _param_types(masked[nm.end():i], where)
        out.append((line, name, format_signature(ret, params)))
    return out

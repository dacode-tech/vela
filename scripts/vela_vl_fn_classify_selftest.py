#!/usr/bin/env python3
"""Self-test for scripts/vela_vl_fn_classify.py -- the `.vl` `fn`-header parser.

TD-OPT-05u. This is a SPLIT, not new coverage: every case below was an
end-to-end fixture in `check_rt_typed_names_selftest.py` before that runner and
the checker it tests both hit the 700-LOC cap. What changed is the LAYER each
case is asserted at. They ran the whole gate as a subprocess and matched
substrings of its report (`'DEFINITION'`, `'b.vl:1'`); they now call
`scan_sources` directly and assert the exact triple it returns, which is strictly
more precise -- a case that expects a DEFINITION at `b.vl:1` now fails if the
classifier finds it at the right line with the wrong verdict, or the right
verdict at the wrong line. The gate's REPORTING path is a different layer and
stays pinned end-to-end in the sibling runner, which keeps `bodied_same_line`,
`bodied_ptr_name` and `bodied_i64_name` for exactly that reason.

WHY THIS MODULE NEEDS ITS OWN RUNNER AT ALL. It is the criteria-(a)/(c) parse
that `//bootstrap/stage2:rt_typed_names_test` rests on, and its history is SIX
FALSE NEGATIVES, each of which reported PASS while a definition shadowed a Pass
1c registered name:

  * `brace on the next line` -- misfiled as an extern declaration;
  * `generic signature` -- matched by nothing, so INVISIBLE rather than misfiled;
  * `async fn` and every other DEC-011 modifier -- the `^[ \\t]*(?:pub[ \\t]+)?fn`
    anchor could not see them, also invisible.

The last three were found while auditing this module against the lexer during
review of TD-OPT-05u, after review found the same class in the REGISTRATION
regex, and all three are one fact: **`KwFn` is not in `ends_stmt`**
(src/token/token.vl:395-421), so `next_token` does not synthesise a Newline
after `fn` -- it consumes the newline and recurses (src/lexer/lexer.vl:87-95).
`_FN_HEAD_TEMPLATE` was `\\bfn[ \\t\\r]+(name)\\b`, and the module comment beside
it asserted the opposite ("`\\n` is NOT whitespace here -- Newline is a real
token and parse_fn_decl rejects it"), which is simply false:

  * `pub fn\\nstr_eq(..) bool { .. }`          -- compiles to `define @str_eq`;
  * `pub fn /* c\\n */ str_eq(..) bool { .. }` -- block-comment newlines are
    swallowed inside skip_whitespace_and_comments, before the ASI check;
  * `pub fn // c\\nstr_eq(..) bool { .. }`     -- the newline is reached with
    `prev_ends` false, so it vanishes too.

All three were compiled and all three emit `define linkonce_odr i64 @str_eq`,
the one name P-LIVE-077 says must never be shadowed. `scan_sources` returned
`([], [], [], 1)` for every one -- not UNPARSED, INVISIBLE. Closed by widening
the template to `\\s+`, which is what the lexer means at THAT boundary; measured
over the 389-file corpus the widening moves nothing (0 defs / 691 decls /
0 unparsed, identical before and after).

The sibling `vela_ll_defines_selftest.py` records the other half of that lesson:
that module had ZERO direct tests while both gates rested on it, and a live
defect survived to review as a result. This runner exists so the `.vl` side never
gets into that state. Fixtures are inline, following the sibling runners.

Run directly, or via `bazel test //bootstrap/tests:vela_vl_fn_classify_selftest`.

`argv[1]` is the CHECKER path, as for the sibling runners; this file uses it only
to locate the directory the module sits in, which is what the bazel rule's
`helpers` attribute populates.
"""

import importlib.util
import os
import shutil
import sys
import tempfile

# The registered names every case is scanned for -- the same three the sibling
# runners' stand-in table registers, one per return kind.
NAMES = frozenset({'println', '__vela_i64_to_string', 'byte_at'})

# (name, {filename: source}, expected defs, expected decls, expected unparsed).
# defs/unparsed are (file, line, name); decls are (file, line, name, ret).
CASES = [
    # ---------------- clean baseline: three ordinary declarations ----------
    ('clean',
     {'a.vl': ('fn println(s: string) void\n'
               'fn __vela_i64_to_string(v: i64) string\n'
               'fn byte_at(s: string, i: i64) i64\n')},
     [],
     [('a.vl', 1, 'println', 'void'),
      ('a.vl', 2, '__vela_i64_to_string', 'string'),
      ('a.vl', 3, 'byte_at', 'i64')],
     []),

    # ---------------- the two false negatives review found -------------
    # `{` on the next line. Classified as a DECLARATION by the first version,
    # so a bodied shadow passed the gate. The tree already writes signatures
    # this way (src/tools/mod/namespace.vl).
    ('bodied_brace_next_line',
     {'b.vl': 'pub fn println(s: string) void\n{\n    write(1, s.ptr, s.len)\n}\n'},
     [('b.vl', 1, 'println')], [], []),

    # Generic parameter list. Matched by nothing in the first version, so it
    # was invisible rather than misfiled.
    ('bodied_generic',
     {'b.vl': 'pub fn println<T>(s: T) void {\n    emit(s)\n}\n'},
     [('b.vl', 1, 'println')], [], []),

    # `\r` is whitespace to the lexer (skip_whitespace_and_comments,
    # src/lexer/lexer.vl:366) but was not to the head regex, which made this
    # the last INVISIBLE shape rather than merely UNPARSED. Theoretical -- no
    # such line exists -- but the stated invariant is "never invisible".
    ('bodied_cr_between_fn_and_name',
     {'b.vl': 'pub fn\rprintln(s: string) void {\n}\n'},
     [('b.vl', 1, 'println')], [], []),

    # -------- the three TD-OPT-05u found: `\n` after `fn` is not a token ----
    # `KwFn` is not in `ends_stmt` (src/token/token.vl:395-421), so `next_token`
    # consumes a newline after `fn` and recurses rather than emitting one
    # (src/lexer/lexer.vl:87-95). Each of these compiles to a real
    # `define @str_eq`; each was INVISIBLE to `[ \t\r]+`. `byte_at` is used here
    # rather than `str_eq` only because the fixture name set is the three the
    # sibling runners register.
    ('bodied_newline_between_fn_and_name',
     {'b.vl': 'pub fn\nbyte_at(s: string, i: i64) i64 {\n    return 0\n}\n'},
     [('b.vl', 1, 'byte_at')], [], []),

    ('bodied_block_comment_between_fn_and_name',
     {'b.vl': 'pub fn /* smuggled\n  */ byte_at(s: string, i: i64) i64 {\n'
              '    return 0\n}\n'},
     [('b.vl', 1, 'byte_at')], [], []),

    ('bodied_line_comment_between_fn_and_name',
     {'b.vl': 'pub fn // hidden\nbyte_at(s: string, i: i64) i64 {\n'
              '    return 0\n}\n'},
     [('b.vl', 1, 'byte_at')], [], []),

    # The DECLARATION direction of the same widening: the return type must still
    # be read, and the line reported is the `fn`, not the name.
    ('declaration_newline_between_fn_and_name',
     {'a.vl': 'fn\nprintln(s: string) void\n'},
     [], [('a.vl', 1, 'println', 'void')], []),

    # ---------------- modifiers before `fn` (the THIRD false negative) -----
    # `src/parser/decl.vl` accepts a DEC-011 effect ident before `fn`
    # (`is_effect_ident`, src/parser/parser.vl:107-136), and annotations need
    # not be on their own line. The second version of the checker anchored its
    # head match on `^[ \t]*(?:pub[ \t]+)?fn` and so could not see any of
    # these -- not misfiled, INVISIBLE, with --max-unparsed unable to help.
    ('bodied_async_fn',
     {'b.vl': 'async fn println(s: string) void {\n    emit(s)\n}\n'},
     [('b.vl', 1, 'println')], [], []),

    ('bodied_pub_effect_fn',
     {'b.vl': 'pub io fn println(s: string) void {\n    emit(s)\n}\n'},
     [('b.vl', 1, 'println')], [], []),

    ('bodied_annotated_same_line',
     {'b.vl': '@inline pub fn println(s: string) void {\n    emit(s)\n}\n'},
     [('b.vl', 1, 'println')], [], []),

    ('annotation_on_previous_line_still_works',
     {'a.vl': '@inline\nfn println(s: string) void\n'},
     [], [('a.vl', 2, 'println', 'void')], []),

    # An unrecognised prefix must be UNPARSED, not silently benign: this is the
    # branch that stops the next unanticipated modifier becoming hole number
    # four. Asserted as an exact `unparsed` triple -- the end-to-end form of this
    # case had to assert on 'could not be classified' rather than the bare word
    # 'unparsed', because the summary line always contains "N unparsed" and a
    # bare substring passed even when the prefix check was made fail-open and
    # this reclassified as a DEFINITION. Review caught exactly that; at this
    # layer the shape cannot recur, because `defs` and `unparsed` are different
    # lists rather than different words in one report.
    ('unknown_prefix_is_unparsed',
     {'b.vl': 'weird_modifier fn println(s: string) void {\n}\n'},
     [], [], [('b.vl', 1, 'println')]),

    # ---------------- false-positive class: lexical masking ----------------
    # Review caught these being VACUOUS against the `^`-anchored head regex the
    # second version used: a shadow buried mid-line never matched, masked or
    # not. The third version matches `fn <name>` anywhere and validates the
    # prefix, so a mid-line `// pub fn println..` now reaches the classifier and
    # is stopped by masking alone -- each was re-verified load-bearing by
    # replacing mask_code with the identity and watching it fail.
    ('masked_line_comment',
     {'a.vl': ('fn println(s: string) void\n'
               '// pub fn println(s: string) i64 { }\n')},
     [], [('a.vl', 1, 'println', 'void')], []),

    ('masked_block_comment',
     {'a.vl': ('fn println(s: string) void\n'
               '/* superseded:\npub fn println(s: string) i64 {\n'
               '    return 0\n}\n*/\n')},
     [], [('a.vl', 1, 'println', 'void')], []),

    ('masked_block_comment_one_liner',
     {'a.vl': ('fn println(s: string) void\n'
               '/*\nasync fn println(s: string) i64 {\n}\n*/\n')},
     [], [('a.vl', 1, 'println', 'void')], []),

    # DEC-041 triple-quoted string. `vela_source_mask.py` handles this form
    # specially (it was the masker's own last hole); nothing else here reaches
    # that branch.
    ('masked_triple_quoted_string',
     {'a.vl': ('fn println(s: string) void\n'
               'const doc = """\npub fn println(s: string) i64 {\n}\n"""\n')},
     [], [('a.vl', 1, 'println', 'void')], []),

    ('masked_string_literal',
     {'a.vl': ('fn println(s: string) void\n'
               'const msg = "pub fn println(s: string) i64 {"\n')},
     [], [('a.vl', 1, 'println', 'void')], []),

    # ---------------- shapes that must classify, not become UNPARSED -------
    ('multiline_signature',
     {'a.vl': 'fn println(\n    s: string\n) void\n'},
     [], [('a.vl', 1, 'println', 'void')], []),

    ('trailing_comment_after_decl',
     {'a.vl': 'fn println(s: string) void  // stdlib0/io/io.ll:38\n'},
     [], [('a.vl', 1, 'println', 'void')], []),

    ('indented_and_pub',
     {'a.vl': '    pub fn println(s: string) void\n'},
     [], [('a.vl', 1, 'println', 'void')], []),

    # A name that merely STARTS with a table name is a different function, and
    # the `\b` after the name group is what makes that true.
    ('prefix_is_not_a_match',
     {'a.vl': ('fn println(s: string) void\n'
               'pub fn println_all(xs: List<string>) void {\n}\n')},
     [], [('a.vl', 1, 'println', 'void')], []),

    # An unannotated declaration reports 'void', which is correct rather than a
    # placeholder: `fn f(..)` with no return type IS a void return
    # (build_and_register_typed_fn_type, bridge/codegen/decl.vl). The sibling
    # runner's `i64_name_unannotated_disagrees` is the policy half of this.
    ('unannotated_declaration_is_void',
     {'a.vl': 'fn byte_at(s: string, i: i64)\n'},
     [], [('a.vl', 1, 'byte_at', 'void')], []),

    # ---------------- fail-closed counters ----------------
    ('unparsed_unclosed_paren',
     {'a.vl': 'fn println(s: string) void\nfn println\n'},
     [], [('a.vl', 1, 'println', 'void')], [('a.vl', 2, 'println')]),

    # A generic BOUND containing parens. Fail-closed (UNPARSED) rather than
    # misfiled; pinned so the behaviour is deliberate and not accidental.
    ('unparsed_generic_bound_with_parens',
     {'a.vl': ('fn println(s: string) void\n'
               'pub fn println<F: Fn(i64)->i64>(f: F) void {\n}\n')},
     [], [('a.vl', 1, 'println', 'void')], [('a.vl', 2, 'println')]),

    # Nothing to find is not an error at THIS layer -- "zero declarations is a
    # failure" is the gate's policy and is pinned in the sibling runner. Here it
    # must simply come back empty, with the file still counted as read.
    ('no_table_name_present',
     {'a.vl': 'const x: i64 = 1\nfn unrelated(a: i64) i64 {\n    return a\n}\n'},
     [], [], []),
]


# The direct assertions are printed in GROUPS, one `ok` line per group, and the
# count is derived here rather than written into the summary. It was written
# there, as "3", and review measured 2: there are four assertion blocks folded
# into two printed groups, so "3" was neither number. A literal that is neither
# of the two things it could be describing is the exact defect TD-OPT-05u item 5
# removes, and the fix is to count instead of remembering.
_GROUPS = [0]


def group_ok(msg):
    _GROUPS[0] += 1
    print("ok   %s" % msg)


def _load(anchor):
    """Import `vela_vl_fn_classify` from the directory `anchor` sits in.

    Returns `(module, path)`, with `module` None if the path does not exist so
    the caller can report the path it actually looked at. THE DERIVATION LIVES
    HERE AND NOWHERE ELSE, following `vela_ll_defines_selftest._load`: a second
    spelling of it purely to existence-check the file is two derivations that can
    drift onto different files.
    """
    here = os.path.dirname(os.path.abspath(anchor))
    target = os.path.join(here, 'vela_vl_fn_classify.py')
    if not os.path.exists(target):
        return None, target
    # The module imports `vela_source_mask` from its own directory, exactly as
    # the checker does; the checker installs that path shim itself, so this
    # runner installs it when loading the module alone.
    if here not in sys.path:
        sys.path.insert(0, here)
    spec = importlib.util.spec_from_file_location('vela_vl_fn_classify', target)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod, target


def run_scan(mod, files):
    """`scan_sources` over an in-memory file set, with paths relative to the tmp.

    Real paths are unavoidable -- `scan_sources` takes a path list, because the
    gate's input is a file list -- so the fixture writes them and strips the
    prefix back off, which is what lets a case assert on `b.vl:1`.
    """
    tmp = tempfile.mkdtemp(prefix='vela_vl_fn_classify_')
    try:
        paths = []
        for name, text in sorted(files.items()):
            p = os.path.join(tmp, name)
            # newline='' so a fixture's lone `\r` reaches the parser as a `\r`;
            # the default would rewrite it to `\n` and the fixture would
            # silently test a different construct.
            with open(p, 'w', encoding='utf-8', newline='') as fh:
                fh.write(text)
            paths.append(p)
        defs, decls, unparsed, files_read = mod.scan_sources(paths, NAMES)

        def strip(rows):
            return [(r[0].replace(tmp + os.sep, ''),) + tuple(r[1:])
                    for r in rows]

        return strip(defs), strip(decls), strip(unparsed), files_read
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    # argv[1] is the CHECKER, per the shared bazel rule; the module under test
    # sits beside it (and beside this file) in the runfiles tree.
    anchor = sys.argv[1] if len(sys.argv) > 1 else \
        os.path.join(here, 'check_rt_typed_names.py')
    mod, target = _load(anchor)
    if mod is None:
        print("FAIL: vela_vl_fn_classify.py not found at %s (derived from the "
              "checker path %s)" % (target, anchor))
        return 1

    # TWO COUNTERS, and the split is deliberate. `failures` counts COUNTABLE
    # CASES and is the numerator of the "N of M" line; `structural` counts the
    # direct assertions below, which are not cases and are not in M. Folding them
    # into one counter prints "24 of 23" the moment a structural assertion fires
    # -- a numerator larger than its own denominator, which is the same class of
    # defect as the two-different-totals bug the sibling runners' counters
    # replaced. Measured: reverting `_skip_balanced` fires 4 structural
    # assertions and 20 cases, and that is what produced the 24/23 above.
    failures = 0
    structural = 0

    # STRUCTURAL, and the reason the head match is a TEMPLATE rather than a
    # literal: it must admit every modifier the grammar allows before `fn`, and
    # `\r` between `fn` and the name. Asserted against the live pattern so a
    # re-narrowing to `^[ \t]*(?:pub[ \t]+)?fn` -- which is what made three
    # shapes INVISIBLE -- fails here immediately rather than only via a fixture.
    # `r'[ \t\r]'`, with BACKSLASH-t and BACKSLASH-r: the template is a raw
    # string, so its `\t` is two characters and comparing against a real tab
    # silently never matches. (It did, on the first run of this assertion.)
    before = structural
    if r'\s+' not in mod._FN_HEAD_TEMPLATE:
        structural += 1
        print("FAIL: _FN_HEAD_TEMPLATE (%r) has been narrowed from `\\s+`. The "
              "separator between `fn` and the name must admit a NEWLINE: `KwFn` "
              "is not in `ends_stmt` (src/token/token.vl:395-421), so the lexer "
              "consumes a newline there without emitting a token and "
              "`pub fn\\nstr_eq(..) {}` is a real definition -- it compiles to "
              "`define @str_eq`. `[ \\t\\r]+` made that shape, and the two "
              "comment shapes beside it, INVISIBLE rather than UNPARSED."
              % mod._FN_HEAD_TEMPLATE)
    for prefix in ('', 'pub ', 'async ', 'io ', 'alloc ', 'blocking ',
                   'pub io ', '@inline ', '@inline pub ', '@cfg(x) pub ',
                   '    pub ', '\tpub '):
        if not mod._FN_PREFIX_RE.match(prefix):
            structural += 1
            print("FAIL: _FN_PREFIX_RE rejects %r, which the grammar allows "
                  "before `fn`; a rejected prefix makes the `fn` UNPARSED"
                  % prefix)
    for prefix in ('weird_modifier ', 'x = ', 'const f = '):
        if mod._FN_PREFIX_RE.match(prefix):
            structural += 1
            print("FAIL: _FN_PREFIX_RE accepts %r. An unrecognised prefix must "
                  "be UNPARSED, never silently classified -- that is the branch "
                  "stopping the next unanticipated modifier from becoming hole "
                  "number four." % prefix)
    if structural == before:
        group_ok("_FN_HEAD_TEMPLATE separator is `\\s+`; _FN_PREFIX_RE admits "
                 "the grammar's prefixes and nothing else")

    # `_skip_balanced` is what makes a multi-line signature and a generic
    # parameter list classify at all, and its None return is what makes an
    # unbalanced one UNPARSED rather than a guess.
    before = structural
    for text, i, oc, cc, want in (('(a)', 0, '(', ')', 3),
                                  ('(a(b))c', 0, '(', ')', 6),
                                  ('(a\nb)', 0, '(', ')', 5),
                                  ('<T>', 0, '<', '>', 3),
                                  ('(a', 0, '(', ')', None)):
        got = mod._skip_balanced(text, i, oc, cc)
        if got != want:
            structural += 1
            print("FAIL: _skip_balanced(%r, %d, %r, %r) = %r, expected %r"
                  % (text, i, oc, cc, got, want))
    if structural == before:
        group_ok("_skip_balanced spans newlines and returns None when "
                 "unbalanced")

    for name, files, want_defs, want_decls, want_unparsed in CASES:
        try:
            defs, decls, unparsed, files_read = run_scan(mod, files)
        except SystemExit as exc:
            failures += 1
            print("FAIL %s: raised SystemExit: %s" % (name, exc))
            continue
        problems = []
        if sorted(defs) != sorted(want_defs):
            problems.append("defs %r, expected %r" % (defs, want_defs))
        if sorted(decls) != sorted(want_decls):
            problems.append("decls %r, expected %r" % (decls, want_decls))
        if sorted(unparsed) != sorted(want_unparsed):
            problems.append("unparsed %r, expected %r"
                            % (unparsed, want_unparsed))
        if files_read != len(files):
            problems.append("files_read %d, expected %d"
                            % (files_read, len(files)))
        if problems:
            failures += 1
            print("FAIL %s: %s" % (name, '; '.join(problems)))
        else:
            print("ok   %s" % name)

    # An unreadable path is a hard failure, not a file quietly skipped. A scan
    # that silently reads fewer files than it was given reports PASS over what it
    # never looked at, which is the P-LIVE-075 shape one layer down.
    try:
        mod.scan_sources(['/nonexistent/definitely_not_here.vl'], NAMES)
    except SystemExit as exc:
        if 'cannot read' in str(exc):
            print("ok   unreadable_path_is_a_hard_failure")
        else:
            failures += 1
            print("FAIL unreadable_path_is_a_hard_failure: raised, but not with "
                  "the read message: %s" % exc)
    else:
        failures += 1
        print("FAIL unreadable_path_is_a_hard_failure: returned instead of "
              "failing. A file the scan cannot open must be REPORTED -- "
              "skipping it is a gate reporting PASS over an unscanned file.")

    # `+ 1` for the unreadable-path run, which takes its own argument rather than
    # the shared fixture shape. ONE total for the suite; the direct assertions
    # above are not in the denominator because they are not per-case, so they are
    # reported on their own line rather than inflating the numerator past it.
    total = len(CASES) + 1
    print()
    if structural:
        print("%d direct assertion(s) FAILED (not countable cases)" % structural)
    if failures:
        print("%d of %d countable case(s) FAILED" % (failures, total))
    if failures or structural:
        return 1
    print("PASS: %d countable cases (+ the %d direct assertion groups above)"
          % (total, _GROUPS[0]))
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Self-test for scripts/vela_ll_defines.py -- the `.ll` `define`-header parser.

NEW IN TD-OPT-05p PHASE 1 REVIEW, and it is not a split: this module had **zero**
direct tests while being the parser BOTH gates
(`//bootstrap/stage2:rt_typed_names_test --evidence` and
`:rt_typed_names_tsv_regen_test`) rest on, and that is precisely why a live defect
survived to review.

THE DEFECT, as the first fixture below. `mask_ll` blanks string CONTENTS, and
`define i64 @"List.len"(i64)` has its function name inside a string, so matching
the name group on the MASKED buffer yielded a run of spaces -- silently, with
nothing raised. Reproduced on a tracked file before the fix:

    $ python3 -c "import sys;sys.path.insert(0,'scripts');\\
        import vela_ll_defines as V;\\
        print(V.scan_defines('bootstrap/stage2/runtime/inline_test_stubs.ll'))"
    [(12, '            ', 'i64 (i64, i64)'),
     (16, '        ', 'i64 (i64)'),
     (20, '                      ', 'i64 (i64)')]

LLVM treats `@"slice"` and `@slice` as ONE symbol (`llvm-as` rejects the pair as
`invalid redefinition of function`), so a competing definition of a table name in
the quoted style was a real link hazard both gates were blind to.

Fixtures are inline, following the sibling runners. Every case is a construct
either observed in the corpus or demonstrated broken; none is speculative. Run
directly, or via `bazel test //bootstrap/tests:vela_ll_defines_selftest`.

`argv[1]` is the CHECKER path, as for the sibling runners; this file does not use
it beyond locating the directory the module sits in, which is what the bazel rule's
`helpers` attribute populates.
"""

import importlib.util
import os
import sys

# (name, `.ll` text, expected [(line, name, signature)]).
CASES = [
    # ---------------- must-fix 1: quoted names ----------------
    # The three real lines from bootstrap/stage2/runtime/inline_test_stubs.ll.
    ('quoted_names_are_read_from_raw',
     'define weak i64 @"List.__index"(i64 %list, i64 %idx) {\n'
     '    ret i64 0\n'
     '}\n'
     '\n'
     'define weak i64 @"List.len"(i64 %list) {\n'
     '    ret i64 0\n'
     '}\n',
     [(1, 'List.__index', 'i64 (i64, i64)'),
      (5, 'List.len', 'i64 (i64)')]),

    # A quoted name that CANNOT be spelled bare -- the reason the quoted form
    # exists at all. Read exactly, spaces included.
    ('quoted_name_with_a_space',
     'define void @"a b"(ptr %p) {\n  ret void\n}\n',
     [(1, 'a b', 'void (ptr)')]),

    # THE LINK HAZARD, as a fixture. A quoted spelling of a name that also
    # appears bare must produce the SAME name, or the generator's
    # disagreement check cannot see the pair.
    ('quoted_and_bare_are_the_same_name',
     'define ptr @slice(ptr %s, i64 %a, i64 %b) {\n  ret ptr null\n}\n'
     'define weak i64 @"slice"(i64 %s, i64 %a, i64 %b) {\n  ret i64 0\n}\n',
     [(1, 'slice', 'ptr (ptr, i64, i64)'),
      (4, 'slice', 'i64 (i64, i64, i64)')]),

    ('bare_name_with_dots_and_dollars',
     'define i64 @Token.__field_get_kind$1(i64 %t) {\n  ret i64 0\n}\n',
     [(1, 'Token.__field_get_kind$1', 'i64 (i64)')]),

    # ---------------- P-LIVE-062: i8* is ptr ----------------
    ('legacy_typed_pointer_normalises_to_ptr',
     'define i8* @f(i8* %p, i64 %n) {\n  ret i8* null\n}\n',
     [(1, 'ptr (ptr, i64)')]),

    # ---------------- return attributes and keyword prefixes ----------------
    ('return_attribute_with_an_operand_group',
     'define dereferenceable(8) ptr @f(ptr %p) {\n  ret ptr %p\n}\n',
     [(1, 'ptr (ptr)')]),

    # `range(i32 0, 10)` holds both a space and a comma and would split into
    # three tokens without _tokenise's bracket tracking.
    ('return_attribute_range_with_comma',
     'define range(i32 0, 10) i32 @f() {\n  ret i32 0\n}\n',
     [(1, 'i32 ()')]),

    ('two_token_keyword_align',
     'define align 8 ptr @f() {\n  ret ptr null\n}\n',
     [(1, 'ptr ()')]),

    ('two_token_keyword_cc',
     'define cc 11 void @f(i64 %x) {\n  ret void\n}\n',
     [(1, 'void (i64)')]),

    ('linkage_and_visibility_and_attrs',
     'define linkonce_odr dso_local hidden noalias ptr @f(ptr %p) {\n'
     '  ret ptr %p\n}\n',
     [(1, 'ptr (ptr)')]),

    ('addrspace_return_is_one_type',
     'define ptr addrspace(1) @f(ptr addrspace(1) %p) {\n  ret ptr %p\n}\n',
     [(1, 'ptr addrspace(1) (ptr addrspace(1))')]),

    # ---------------- parameter shapes ----------------
    ('parameter_attributes_after_the_type_are_ignored',
     'define void @f(ptr noalias nonnull align 8 %p, i64 zeroext %n) {\n'
     '  ret void\n}\n',
     [(1, 'void (ptr, i64)')]),

    ('varargs',
     'define i32 @f(ptr %fmt, ...) {\n  ret i32 0\n}\n',
     [(1, 'i32 (ptr, ...)')]),

    ('no_parameters',
     'define ptr @fmt_newline_str() {\n  ret ptr null\n}\n',
     [(1, 'ptr ()')]),

    # ---------------- multi-line headers and masking ----------------
    # The argument list is taken by paren BALANCE, not by line, so this parses
    # and the reported line is the one `define` is on.
    ('multiline_header',
     'define void @f(\n'
     '    ptr %p,\n'
     '    i64 %n\n'
     ') {\n  ret void\n}\n',
     [(1, 'void (ptr, i64)')]),

    # A `;` comment inside the argument list would otherwise be read as a
    # parameter -- which is why the parameters are taken from the MASKED buffer
    # even though the NAME is taken from the raw one.
    ('semicolon_comment_inside_the_arg_list',
     'define void @f(ptr %p, ; the buffer\n'
     '               i64 %n) {\n  ret void\n}\n',
     [(1, 'void (ptr, i64)')]),

    ('semicolon_comment_before_a_define_is_not_one',
     '; define void @not_a_function(ptr)\n'
     'define void @f(ptr %p) {\n  ret void\n}\n',
     [(2, 'f', 'void (ptr)')]),

    # A `define` inside a `c"..."` initialiser is not a definition. This is the
    # other half of why mask_ll masks strings, and it is what makes the raw
    # re-read of the NAME a narrow exception rather than a retreat from masking.
    ('define_inside_a_string_constant',
     '@msg = private constant [22 x i8] c"define void @nope()\\0A\\00"\n'
     'define void @f(ptr %p) {\n  ret void\n}\n',
     [(2, 'f', 'void (ptr)')]),

    # A `;` inside a string operand must not blank the rest of a real header.
    ('semicolon_inside_a_string_operand',
     'define void @f(ptr %p) section "a;b" {\n  ret void\n}\n',
     [(1, 'f', 'void (ptr)')]),

    # ---------------- item 7: where a `define` is looked for ----------------
    # Valid IR that the old `^[ \t]*define` anchor never saw. Review demonstrated
    # a mid-line competing `define` of a table name leaving the TSV
    # byte-identical.
    ('mid_line_define_after_a_close_brace',
     'define void @f() {\n  ret void\n}'
     ' define weak i64 @slice(i64 %a, i64 %b, i64 %c) { ret i64 0 }\n',
     [(1, 'f', 'void ()'),
      (3, 'slice', 'i64 (i64, i64, i64)')]),

    ('indented_define',
     '  define void @f(ptr %p) {\n  ret void\n}\n',
     [(1, 'f', 'void (ptr)')]),

    # THE REASON THE ANCHOR WAS NOT SIMPLY DROPPED. `\bdefine\b` also matches
    # inside `@Scope.define(..)` -- a Vela method named `define`, mangled -- which
    # is 374 false hits over the 765-module corpus the module docstring names.
    # Neither the `declare` nor the `call` here is a definition.
    ('a_function_named_define_is_not_the_keyword',
     'declare i64 @Scope.define(i64, i64, i64)\n'
     'define i64 @g(i64 %s) {\n'
     '  %c = call i64 @Scope.define(i64 %s, i64 0, i64 0)\n'
     '  ret i64 %c\n'
     '}\n',
     [(2, 'g', 'i64 (i64)')]),

    ('a_bare_global_named_define_is_not_the_keyword',
     '@define = private constant i64 0\n'
     'define void @f() {\n  ret void\n}\n',
     [(2, 'f', 'void ()')]),

    ('a_word_ending_in_define_is_not_the_keyword',
     'define void @predefine_hook() {\n  ret void\n}\n'
     '; x_define y\n',
     [(1, 'predefine_hook', 'void ()')]),

    # THE LOOKBEHIND AND `_FN_NAME_RE` MUST AGREE ON WHAT A NAME CHARACTER IS.
    # `_FN_NAME_RE` admits `-` in a bare name, so the `-` has to be in the
    # lookbehind's exclusion set too. Without it `@foo-define(` matched the
    # KEYWORD, and this file then hard-failed on innocent IR (`no `@name(` after
    # it`, or a signature mis-attributed to the following define) -- the
    # build-BREAKING direction, unlike a fail-open miss. 0 of the 13224
    # `//bootstrap/stage2:injected_ll` names contain `-` today, so it is
    # theoretical, which is exactly why it needs a fixture rather than a comment.
    ('a_hyphenated_name_ending_in_define_is_not_the_keyword',
     'define void @foo-define(ptr %p) {\n  ret void\n}\n',
     [(1, 'foo-define', 'void (ptr)')]),

    # The same disagreement one step removed: a hyphenated name that only
    # CONTAINS `define`, in a call rather than a definition.
    ('a_hyphenated_call_target_containing_define_is_not_the_keyword',
     'declare i64 @x-define-y(i64)\n'
     'define i64 @g(i64 %a) {\n'
     '  %c = call i64 @x-define-y(i64 %a)\n'
     '  ret i64 %c\n'
     '}\n',
     [(2, 'g', 'i64 (i64)')]),

    # ---------------- ordinary shapes, for the floor ----------------
    ('several_defines_report_the_keyword_line',
     'define ptr @a(i64 %x) {\n  ret ptr null\n}\n'
     '\n'
     'define weak i64 @b(ptr %p, i64 %n) {\n  ret i64 0\n}\n',
     [(1, 'a', 'ptr (i64)'), (5, 'b', 'i64 (ptr, i64)')]),

    ('declare_is_not_a_define',
     'declare ptr @a(i64)\ndeclare void @b(ptr)\n', []),
]

# (name, `.ll` text, substring the raised ValueError must contain).
RAISE_CASES = [
    # FAIL CLOSED ON A KEYWORD IT DOES NOT KNOW. The common shape: the unknown
    # token survives into the return-type position and leaves two tokens where
    # one belongs, so the message must point at _HEADER_KEYWORDS -- which is the
    # nit review raised about the docstring describing the wrong raise path.
    ('unknown_keyword_before_the_type',
     'define frobnicate i64 @f() {\n  ret i64 0\n}\n',
     '_HEADER_KEYWORDS'),

    # The other shape: nothing follows the unknown token, so it IS the type
    # position and _normalise_type reports it.
    ('unknown_keyword_in_the_type_position',
     'define frobnicate @f() {\n  ret i64 0\n}\n',
     'cannot read'),

    ('unknown_return_type_aggregate',
     'define { i64, i64 } @f() {\n  ret i64 0\n}\n',
     'cannot read'),

    ('unknown_return_type_vector',
     'define <4 x i32> @f() {\n  ret i64 0\n}\n',
     'cannot read'),

    ('unknown_parameter_type',
     'define void @f({ i64, i64 } %agg) {\n  ret void\n}\n',
     'cannot read'),

    ('no_return_type_at_all',
     'define weak @f() {\n  ret void\n}\n',
     'no return type'),

    ('unclosed_argument_list',
     'define void @f(ptr %p {\n  ret void\n}\n',
     'never closes'),

    ('define_with_no_name',
     'define void ()\n',
     'no `@name(`'),

    # An escape in a quoted name means the raw text is NOT the symbol, so
    # comparing it against a table entry would be a wrong claim. Reported rather
    # than guessed at; no such name exists in the corpus.
    ('escaped_byte_in_a_quoted_name',
     'define void @"a\\20b"(ptr %p) {\n  ret void\n}\n',
     'backslash escape'),

    ('empty_quoted_name',
     'define void @""(ptr %p) {\n  ret void\n}\n',
     'empty or blank function name'),
]


def _load(anchor):
    """Import `vela_ll_defines` from the directory `anchor` sits in.

    Returns `(module, path)`, with `module` None if the path does not exist so
    the caller can report the path it actually looked at. THE DERIVATION LIVES
    HERE AND NOWHERE ELSE: `main` used to recompute it purely to existence-check
    it, which is two spellings of one derivation -- the thing this whole change
    enforces everywhere else, and a shape where the check and the load can drift
    onto different files.
    """
    target = os.path.join(os.path.dirname(os.path.abspath(anchor)),
                          'vela_ll_defines.py')
    if not os.path.exists(target):
        return None, target
    spec = importlib.util.spec_from_file_location('vela_ll_defines', target)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod, target


def _expected(want):
    """Allow a case to omit the name when only the signature is interesting."""
    out = []
    for item in want:
        out.append(item if len(item) == 3 else (item[0], None, item[1]))
    return out


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    # argv[1] is the CHECKER, per the shared bazel rule; the module under test
    # sits beside it (and beside this file) in the runfiles tree.
    anchor = sys.argv[1] if len(sys.argv) > 1 else \
        os.path.join(here, 'check_rt_typed_names.py')
    mod, target = _load(anchor)
    if mod is None:
        print("FAIL: vela_ll_defines.py not found at %s (derived from the "
              "checker path %s)" % (target, anchor))
        return 1

    failures = 0

    # mask_ll's length contract is what makes every offset transfer in the module
    # legal, including the raw name re-read that fixes must-fix 1. It is asserted
    # inside mask_ll too; asserted here so a fixture cannot be the only thing
    # that notices.
    for probe in ('define void @"a b"(ptr %p) ; c\n',
                  '@s = constant [4 x i8] c"a;b\\00"\n',
                  'define void @f() { ; unterminated "quote\n',
                  'x "unterminated\n'):
        if len(mod.mask_ll(probe)) != len(probe):
            failures += 1
            print("FAIL mask_ll length contract broken on %r" % probe)
    if mod.mask_ll('a "bc" d') != 'a "  " d':
        failures += 1
        print("FAIL mask_ll did not blank a string's contents: %r"
              % mod.mask_ll('a "bc" d'))
    if not failures:
        print("ok   mask_ll preserves length and blanks string contents")

    for name, text, want in CASES:
        want = _expected(want)
        try:
            got = mod.scan_defines('t.ll', raw=text)
        except (ValueError, OSError) as exc:
            failures += 1
            print("FAIL %s: raised %s" % (name, exc))
            continue
        problems = []
        if len(got) != len(want):
            problems.append("%d define(s), expected %d" % (len(got), len(want)))
        else:
            for (gl, gn, gs), (wl, wn, ws) in zip(got, want):
                if gl != wl:
                    problems.append("line %d, expected %d" % (gl, wl))
                if wn is not None and gn != wn:
                    problems.append("name %r, expected %r" % (gn, wn))
                if gs != ws:
                    problems.append("signature %r, expected %r" % (gs, ws))
        if problems:
            failures += 1
            print("FAIL %s: %s" % (name, '; '.join(problems)))
            print("       | got %r" % (got,))
        else:
            print("ok   %s" % name)

    for name, text, want_substring in RAISE_CASES:
        try:
            got = mod.scan_defines('t.ll', raw=text)
        except ValueError as exc:
            if want_substring in str(exc):
                print("ok   %s" % name)
            else:
                failures += 1
                print("FAIL %s: raised, but the message does not contain %r:\n"
                      "       | %s" % (name, want_substring, exc))
            continue
        failures += 1
        print("FAIL %s: did NOT raise; returned %r.\n"
              "       This module's declared property is that a shape it cannot "
              "read is REPORTED, never\n"
              "       guessed at -- a signature assembled around an unread token "
              "is a wrong claim about\n"
              "       the ABI, which is what the evidence TSV exists to prevent."
              % (name, got))

    total = len(CASES) + len(RAISE_CASES)
    print()
    if failures:
        print("%d of %d countable case(s) FAILED" % (failures, total))
        return 1
    print("PASS: %d countable cases (+ the mask_ll assertions above)" % total)
    return 0


if __name__ == '__main__':
    sys.exit(main())

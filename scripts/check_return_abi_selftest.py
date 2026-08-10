#!/usr/bin/env python3
"""Self-test for scripts/check_return_abi.py.

`//bootstrap/stage2:t941_return_abi_compiler_ll` runs the scanner at
threshold 0 over ordinary compiler IR, so a false positive breaks the build on
innocent code and a silent drop turns the ratchet into a no-op. Both shapes
have already happened in this repo: a `/* */` block comment broke
check_field_getter, and this scanner reported 2 phantom mismatches from a `;`
comment and a `c"..."` string constant before `strip_ir_noise` was added.

Fixtures are inline rather than a testdata/ tree: every case is a handful of
`.ll` lines, and keeping the expected verdict next to the IR that produces it
is the whole point. Run directly, or via
`bazel test //bootstrap/tests:check_return_abi_selftest`.

Each case is (name, module text, expected intra count, expected bucket dict,
expected declare/define-disagreement count).
"""

import contextlib
import importlib.util
import io
import os
import sys

CASES = [
    # ---- the false-positive class that fails the build on innocent IR ------
    # A `;` comment and a string-constant payload that both parse as a call
    # against a real `declare`. Reproduced as 2 phantom mismatches before
    # strip_ir_noise existed.
    ('noise_comment_and_cstr', '''
@.s = private constant [24 x i8] c"  %x = call i64 @f(ptr)\\00"
declare ptr @f()
define void @g() {
entry:
  ; %z = call i64 @f()
  %y = call ptr @f()
  ret void
}
''', 0, {}, 0),

    # Metadata string: the third noise shape. TBAA emission is written but
    # not yet enabled and --emit-debug already produces !DI* nodes, so this
    # will become reachable. Produced a phantom ptr_vs_int before _MDSTR_RE.
    ('noise_metadata_string', '''
declare ptr @f()
define void @g() {
entry:
  %a = call ptr @f()
  ret void
}
!0 = !{!"  %x = call i64 @f()"}
''', 0, {}, 0),

    # A quoted LOCAL name containing `;`. This is the ONLY shape that
    # distinguishes the quote-state walk in strip_ir_noise from a naive
    # `line.split(';')[0]`: the naive version truncates before the call and
    # reports 0, so it would pass a fixture built on a quoted *callee*
    # (DEF_RE/CALL_RE are `@([\w.$]+)` and cannot match `@"Type.Void"` at all,
    # which is why the original version of this case asserted nothing).
    ('quoted_local_with_semicolon', '''
declare ptr @f()
define void @g() {
entry:
  %"a;b" = call i64 @f()
  ret void
}
''', 1, {'ptr_vs_int': 1}, 0),

    # A quoted identifier ending in `c` must not be eaten by _CSTR_RE. Without
    # the lookbehind, `@"Foo.alloc"` matched from its trailing `c` through the
    # next quoted operand and deleted a real argument.
    ('quoted_identifier_ending_in_c', '''
@"g" = private constant i64 0
declare ptr @f(ptr)
define void @"Foo.alloc"() {
entry:
  %a = call ptr @f(ptr @"g")
  ret void
}
''', 0, {}, 0),

    # ---- typed pointers are NOT a mismatch --------------------------------
    # LLVM 22 parses `i8*` and prints it back as `ptr` (verified with
    # llvm-as/llvm-dis). Counting this cost TD-OPT-04's first triage a
    # 15-site phantom `malloc` family. If this case ever reports 1, the
    # normalisation regressed and the numbers are inflated again.
    ('typed_ptr_is_ptr', '''
declare i8* @malloc(i64) nounwind
define ptr @g() {
entry:
  %p = call ptr @malloc(i64 8)
  ret ptr %p
}
''', 0, {}, 0),

    # ---- real mismatches, one per bucket ----------------------------------
    # The TD-OPT-04 headline shape: declaration says ptr, call says the
    # native int. Coercible at the call.
    ('ptr_vs_int', '''
declare ptr @f(ptr, i64)
define void @g() {
entry:
  %a = call i64 @f(ptr null, i64 0)
  ret void
}
''', 1, {'ptr_vs_int': 1}, 0),

    # i1 vs i64 -- the str_eq / Vec2.eq family.
    ('int_width', '''
declare i1 @str_eq(ptr, ptr)
define void @g() {
entry:
  %a = call i64 @str_eq(ptr null, ptr null)
  ret void
}
''', 1, {'int_width': 1}, 0),

    # `define void` called as a value -- NOT coercible, so it must land in a
    # bucket that the "needs a declaration fix" total counts. This is the
    # log_a/log_b/log_c residual family; if it were ever silently bucketed as
    # coercible, a chokepoint "fix" would look applicable and produce invalid
    # IR (a void value has no representation to cast).
    ('void_vs_value', '''
define void @log_a(ptr %m) {
entry:
  ret void
}
define void @g() {
entry:
  %a = call i64 @log_a(ptr null)
  ret void
}
''', 1, {'void_vs_value': 1}, 0),

    # Aggregate returns cannot be coerced either.
    ('aggregate', '''
declare {i64, ptr} @f()
define void @g() {
entry:
  %a = call i64 @f()
  ret void
}
''', 1, {'aggregate': 1}, 0),

    # The remaining buckets. The scanner prints a "coercible at the call" vs
    # "needs a declaration fix" split that decides whether a chokepoint fix is
    # even applicable, and only void_vs_value pinned the non-coercible side.
    # If named_type or float_width silently moved into the coercible list,
    # nothing would fail and a wrong fix would look applicable.
    ('float_int', '''
declare double @f()
define void @g() {
entry:
  %a = call i64 @f()
  ret void
}
''', 1, {'float_int': 1}, 0),

    ('float_width', '''
declare double @f()
define void @g() {
entry:
  %a = call float @f()
  ret void
}
''', 1, {'float_width': 1}, 0),

    ('named_type', '''
%struct.S = type { i64 }
declare %struct.S @f()
define void @g() {
entry:
  %a = call i64 @f()
  ret void
}
''', 1, {'named_type': 1}, 0),

    ('other_float_narrow', '''
declare double @f()
define void @g() {
entry:
  %a = call i32 @f()
  ret void
}
''', 1, {'other': 1}, 0),

    ('vector_and_array', '''
declare <4 x i32> @f()
declare [4 x i8] @h()
define void @g() {
entry:
  %a = call i64 @f()
  %b = call i64 @h()
  ret void
}
''', 2, {'aggregate': 2}, 0),

    # ---- parsing forms that must not be misread ---------------------------
    # Explicit function-signature form, emitted for varargs callees. The
    # return type is i32, NOT whatever the trailing `)` looks like.
    ('vararg_explicit_sig', '''
declare i32 @snprintf(ptr, i64, ptr, ...)
define void @g() {
entry:
  %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr null, i64 0, ptr null)
  ret void
}
''', 0, {}, 0),

    # Same form, but genuinely mismatched -- proves the parse above is
    # extracting a type rather than merely failing to compare.
    ('vararg_explicit_sig_bad', '''
declare ptr @snprintf(ptr, i64, ptr, ...)
define void @g() {
entry:
  %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr null, i64 0, ptr null)
  ret void
}
''', 1, {'ptr_vs_int': 1}, 0),

    # Linkage words, attributes, calling conventions and `tail` all sit
    # between the keyword and the type. Right-anchored parsing means none of
    # them needs enumerating -- this pins that.
    ('attrs_and_cconv', '''
declare noalias noundef ptr @f()
define internal fastcc ptr @h() {
entry:
  %a = tail call ptr @f()
  ret ptr %a
}
''', 0, {}, 0),

    # ---- authority: `define` outranks `declare` ---------------------------
    # A module holding both must compare calls against the DEFINE. Here the
    # call agrees with the define, so intra is 0 -- but the declare/define
    # disagreement must still be reported, because that is the only signal
    # that says "the declaration is the wrong side" (TD-OPT-03's inverted
    # triage). Both halves are asserted.
    ('declare_vs_define', '''
declare i64 @f()
define ptr @f() {
entry:
  ret ptr null
}
define void @g() {
entry:
  %a = call ptr @f()
  ret void
}
''', 0, {}, 1),

    # `invoke` is deliberately NOT scanned (see check_return_abi.py "Scope").
    # Pinned so the decision is explicit: if Vela gains unwinding and someone
    # widens CALL_RE, this case fails and forces a re-baseline rather than
    # silently changing every threshold.
    ('invoke_out_of_scope', '''
declare ptr @f()
define void @g() personality ptr null {
entry:
  %a = invoke i64 @f() to label %ok unwind label %bad
ok:
  ret void
bad:
  %l = landingpad { ptr, i32 } cleanup
  ret void
}
''', 0, {}, 0),

    # ---- an unknown callee must be skipped, not guessed -------------------
    ('no_signature', '''
define void @g() {
entry:
  %a = call i64 @nowhere_declared()
  ret void
}
''', 0, {}, 0),
]

# (name, module texts, callee, expected verdict substring)
XMODULE_CASES = [
    # The enum-ctor shape: one real define says ptr, declares say i64, calls
    # already say ptr. The verdict must name the declaration as wrong.
    ('declaration_wrong',
     ['define ptr @Type.Void() {\nentry:\n  ret ptr null\n}\n',
      'declare i64 @Type.Void()\ndefine void @g() {\nentry:\n'
      '  %a = call ptr @Type.Void()\n  ret void\n}\n'],
     'Type.Void', 'DECLARATION WRONG'),
    # Two definitions that disagree -- must refuse to pick a side.
    ('ambiguous',
     ['define i64 @str_eq(ptr, ptr) {\nentry:\n  ret i64 0\n}\n',
      'define ptr @str_eq(ptr, ptr) {\nentry:\n  ret ptr null\n}\n',
      'declare i64 @str_eq(ptr, ptr)\ndefine void @g() {\nentry:\n'
      '  %a = call ptr @str_eq(ptr null, ptr null)\n  ret void\n}\n'],
     'str_eq', 'AMBIGUOUS'),
    # No definition in the scanned set -- the verdict must say so rather than
    # implying the declaration is wrong. This is a property of the file list,
    # which is exactly why the xmodule view is report-only.
    ('no_definition',
     ['declare void @println(ptr)\ndefine void @g() {\nentry:\n'
      '  %a = call i64 @println(ptr null)\n  ret void\n}\n',
      'declare i64 @println(ptr)\n'],
     'println', 'NO-DEFINITION'),
]


def load_scanner(path):
    spec = importlib.util.spec_from_file_location('check_return_abi', path)
    if spec is None or spec.loader is None:
        raise SystemExit('cannot load the scanner from %s' % path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def write_mod(tmp, name, text, idx=0):
    path = os.path.join(tmp, '%s_%d.ll' % (name, idx))
    with open(path, 'w') as fh:
        fh.write(text)
    return path


def main(argv):
    here = os.path.dirname(os.path.abspath(__file__))
    scanner = argv[1] if len(argv) > 1 else os.path.join(
        here, 'check_return_abi.py')
    tmp = os.environ.get('TEST_TMPDIR', '/tmp')
    tmp = os.path.join(tmp, 'return_abi_selftest')
    os.makedirs(tmp, exist_ok=True)
    S = load_scanner(scanner)

    failures = []

    for name, text, want_n, want_buckets, want_dvd in CASES:
        path = write_mod(tmp, name, text)
        recs = list(S.scan_intra(path))
        buckets = {}
        for r in recs:
            buckets[r[4]] = buckets.get(r[4], 0) + 1
        _, dvd, _ = S.scan_module(path)
        ok = (len(recs) == want_n and buckets == want_buckets and
              len(dvd) == want_dvd)
        print('%s %-24s intra=%d buckets=%s declvsdef=%d'
              % ('ok  ' if ok else 'FAIL', name, len(recs),
                 dict(sorted(buckets.items())), len(dvd)))
        if not ok:
            failures.append(
                '%s: want intra=%d buckets=%s declvsdef=%d, got %d %s %d'
                % (name, want_n, want_buckets, want_dvd, len(recs),
                   dict(sorted(buckets.items())), len(dvd)))
        for r in recs:
            print('        %s' % (r,))

    # ---- cross-module verdicts -------------------------------------------
    for name, texts, callee, want in XMODULE_CASES:
        sub = os.path.join(tmp, 'xm_' + name)
        os.makedirs(sub, exist_ok=True)
        files = [write_mod(sub, name, t, i) for i, t in enumerate(texts)]
        tab = S.collect_xmodule(files)
        d = tab.get(callee)
        got = S._verdict(d['define'], d['declare']) if d else '<callee absent>'
        ok = want in got
        print('%s xmodule/%-15s %s -> %s'
              % ('ok  ' if ok else 'FAIL', name, callee, got))
        if not ok:
            failures.append('xmodule/%s: want %r in verdict, got %r'
                            % (name, want, got))

    # ---- exit status, both ratchets --------------------------------------
    # A gate that cannot fail is worthless, and a gate that cannot pass is
    # worse. Both directions, for both thresholds, through main().
    def case(name):
        for c in CASES:
            if c[0] == name:
                return c[1]
        raise SystemExit('no such case: %s' % name)

    # Looked up by name, not index: an index drifts silently when a case is
    # inserted, and this self-test's first run did exactly that -- it pointed
    # at `no_signature` (0 disagreements) and reported a scanner bug that did
    # not exist.
    bad = write_mod(tmp, 'exit_bad', case('ptr_vs_int'))
    clean = write_mod(tmp, 'exit_clean', case('noise_comment_and_cstr'))
    dvd_mod = write_mod(tmp, 'exit_dvd', case('declare_vs_define'))

    def run(args):
        with contextlib.redirect_stdout(io.StringIO()) as out, \
             contextlib.redirect_stderr(io.StringIO()):
            rc = S.main(args)
        return rc, out.getvalue()

    checks = [
        ('mismatch over threshold fails', [bad, '--max', '0'], 1),
        ('mismatch at threshold passes', [bad, '--max', '1'], 0),
        ('clean module passes', [clean, '--max', '0'], 0),
        ('declvsdef over threshold fails',
         [dvd_mod, '--max', '0', '--max-declvsdef', '0'], 1),
        ('declvsdef ungated by default', [dvd_mod, '--max', '0'], 0),
    ]
    for label, argset, want_rc in checks:
        rc, _ = run(['--glob', argset[0]] + argset[1:])
        ok = rc == want_rc
        print('%s exit/%-32s rc=%d (want %d)'
              % ('ok  ' if ok else 'FAIL', label, rc, want_rc))
        if not ok:
            failures.append('exit/%s: rc=%d want %d' % (label, rc, want_rc))

    # ---- the cross-module threshold --------------------------------------
    # This is the only check that can catch "the declaration is the wrong
    # side", so both directions matter. Two files: one real `define ptr`, one
    # `declare i64`, which is the TD-OPT-04 enum-ctor shape.
    xm = os.path.join(tmp, 'xm_gate')
    os.makedirs(xm, exist_ok=True)
    write_mod(xm, 'def', 'define weak ptr @Type.Void() {\nentry:\n'
                         '  ret ptr null\n}\n', 0)
    write_mod(xm, 'use', 'declare i64 @Type.Void()\ndefine void @g() {\n'
                         'entry:\n  %a = call i64 @Type.Void()\n'
                         '  ret void\n}\n', 1)
    xm_glob = os.path.join(xm, '*.ll')
    for label, extra, want_rc in [
        ('xmodule-wrong over threshold fails', ['--max-xmodule-wrong', '0'], 1),
        ('xmodule-wrong at threshold passes', ['--max-xmodule-wrong', '1'], 0),
        ('xmodule-wrong ungated by default', [], 0),
    ]:
        rc, _ = run(['--glob', xm_glob, '--max', '0'] + extra)
        ok = rc == want_rc
        print('%s exit/%-32s rc=%d (want %d)'
              % ('ok  ' if ok else 'FAIL', label, rc, want_rc))
        if not ok:
            failures.append('exit/%s: rc=%d want %d' % (label, rc, want_rc))

    # And confirm the intra-module thresholds are blind to it -- if they ever
    # start catching this, the comments in return_abi_test.bzl and the two
    # BUILD.bazel files need updating, because they say these cannot.
    rc, _ = run(['--glob', xm_glob, '--max', '0', '--max-declvsdef', '0'])
    if rc != 0:
        failures.append('intra thresholds unexpectedly caught a cross-module '
                        'declaration disagreement (rc=%d): the "not a '
                        'cross-module check" docs are now wrong' % rc)
    else:
        print('ok   xmodule/intra thresholds are blind to it (documented)')

    # ---- strip_ir_noise, asserted directly -------------------------------
    # The fixtures above go through DEF_RE/CALL_RE, which cannot match a quoted
    # callee at all, so they cannot on their own pin the quote-state walk.
    # These assert the stripper itself, and the last one is the case a naive
    # `line.split(';')[0]` gets wrong.
    import importlib.util as _ilu
    _cspec = _ilu.spec_from_file_location(
        'check_call_abi', os.path.join(os.path.dirname(scanner),
                                       'check_call_abi.py'))
    _cca = _ilu.module_from_spec(_cspec)
    _cspec.loader.exec_module(_cca)
    strip = _cca.strip_ir_noise
    strip_cases = [
        # (input, must still contain, must NOT contain)
        ('  %"a;b" = call i64 @f()\n', 'call i64 @f()', None),
        ('  %1 = call i64 @"Foo.alloc"(ptr @"g")\n', 'ptr @"g"', None),
        ('!0 = !{!"  %x = call i64 @f()"}\n', None, 'call i64 @f()'),
        ('@.s = constant [4 x i8] c";call i64 @g("\n', None, 'call i64 @g('),
        ('  %y = call ptr @f() ; call i64 @nope()\n', 'call ptr @f()',
         '@nope'),
    ]
    for src, must, mustnot in strip_cases:
        got = strip(src)
        ok = (must is None or must in got) and \
             (mustnot is None or mustnot not in got)
        print('%s strip %-42s -> %s'
              % ('ok  ' if ok else 'FAIL', src.strip()[:42], got.strip()[:44]))
        if not ok:
            failures.append('strip_ir_noise(%r) = %r' % (src, got))

    # Meta-assertion: a naive stripper must FAIL the quoted-local case. This is
    # what stops someone "simplifying" strip_ir_noise back into the bug.
    naive = 'call i64 @f()' in '  %"a;b" = call i64 @f()\n'.split(';')[0]
    if naive:
        failures.append('the quoted-local fixture no longer distinguishes the '
                        'quote-state walk from line.split(";")')
    else:
        print('ok   strip/naive line.split(";") provably fails that case')

    # Below-threshold must report the ratchet, not silently pass: a stale
    # threshold is how a closed family stops being guarded.
    rc, out = run(['--glob', clean, '--max', '5'])
    if rc != 0 or 'ratchet it down' not in out:
        failures.append('a count below --max must print "ratchet it down" '
                        '(rc=%d)' % rc)
    else:
        print('ok   exit/below threshold reports ratchet')

    # No files matched must be an error, not a silent pass over nothing.
    rc, _ = run(['--glob', os.path.join(tmp, 'no_such_*.ll'), '--max', '0'])
    if rc != 2:
        failures.append('no .ll files matched: rc=%d, want 2' % rc)
    else:
        print('ok   exit/no files matched is an error')

    total = (len(CASES) + len(XMODULE_CASES) + len(checks) + 3 +
             1 + len(strip_cases) + 1 + 2)
    if failures:
        print('\nFAIL: %d self-test failure(s)' % len(failures),
              file=sys.stderr)
        for f in failures:
            print('  ' + f, file=sys.stderr)
        return 1
    print('\nPASS: %d cases' % total)
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))

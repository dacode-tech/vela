#!/usr/bin/env python3
"""Guard the bridge's Pass 1c runtime-signature table. TD-OPT-05 / TD-OPT-05c.

`bootstrap/stage2/bridge/codegen/typed_abi_rt.vl` hands the bridge compiler a
hand-written table of runtime function signatures and, crucially, EMITS the
declaration eagerly (`LLVMAddFunction`) so `codegen_fn_decl`'s `existing != 0`
path keeps it instead of rebuilding it with `make_fn_type_all_i64`. That is what
closes the cross-module return-ABI mismatches `:t941_return_abi_linked` counts.
It is also the one place in the bridge where a *name* is asserted to mean a
particular signature with no reference to the source being compiled. The two ways
that assertion rots -- a bodied DEFINITION of a registered name (criterion a) and
a DECLARATION with another return type (c) -- are enumerated with their costs in
`bazel/rules_vela/rt_typed_names_test.bzl`.

THIS FILE OWNS THE POLICY, NOT THE PARSE. The `.vl` `fn`-header scan that (a) and
(c) both rest on is `scripts/vela_vl_fn_classify.py`, and the `.ll`
`define`-header scan (b) rests on is `scripts/vela_ll_defines.py`. Each is
canonical for its own half; what is left here is which registrations exist, which
kinds are compared against which source spellings, and the reporting.

CRITERION (c): WHAT THE `.vl` SCAN DOES NOT COMPARE, AND WHY
------------------------------------------------------------
The return type of a registered *ptr* name is deliberately NOT compared against
its Vela declarations. Under the all-i64 bridge ABI `fn f(..) u64` and a real
`define ptr @f(..)` are both correct statements about different things, and
P-LIVE-059 is the standing warning that the source spelling points the OPPOSITE
way from the artifact: `fn f(..) string` produces `declare ptr @f(ptr)` while a
Vela function *returning* string compiles to `define i64`. A ptr entry's
authority is the hand-written runtime `.ll`, unreadable from `.vl` -- and since
TD-OPT-05p phase 1 it IS read, from that `.ll`, by `--evidence` below. So a `ptr`
entry is checked against a different artifact, whose limits
`scripts/vela_rt_evidence.py` states. `void` and `i64` are different: nothing in
the ABI makes a void return look otherwise and the bridge's native integer is the
fixed `i64`, so for those two a table entry and a `.vl` declaration are one claim.

COMPARE LLVM TYPES, NOT SPELLINGS -- P-LIVE-074 is canonical (in brief:
`byte_at`'s 45 `-> u64` / 8 `-> i64` was filed as a criterion-(c) failure three
times and is not one, because `resolve_vela_to_llvm_type` maps both to `ty_i64`),
hence the per-kind ALLOWED SOURCE SPELLINGS in _KIND_RETURN_SPELLINGS.

AND IT IS A RETURN-TYPE CHECK ONLY, which is a statement about the `.vl` scan
rather than about the gate. A parameter disagreement between a table entry and a
`.vl` declaration is closed structurally: `vela_build_call`
(`bootstrap/stage2/runtime/llvm_shims.ll`, TD-OPT-03) reconciles every argument
against the callee's own signature, and Pass 1c EMITS the declaration so `ptr`
wins on p0 whatever the source spells (`__vela_store_byte`: two of SEVEN
declarations spell an emitted `ptr` as `i64` -- src/stdlib/dual_buffer.vl:17 and
src/stdlib/encoding/json/emit_v2.vl:186, against five spelling it `&u8` -- and it
is not a finding. Re-measured over the 389-file corpus with this gate's own
scanner; `six` stood here through the round whose task was re-measuring counts,
which is what a hand-carried denominator does). The table's parameter types ARE
checked -- against the real `define`, i.e. (b).

CRITERION (b), SINCE TD-OPT-05p PHASE 1 -- `--evidence`
-------------------------------------------------------
`--evidence <tsv>` reads
`bootstrap/stage2/bridge/codegen/rt_typed_names.generated.tsv` -- one row per
`name / kind / define_file / define_line / signature` -- and checks the table's
FULL signature, return type AND parameters, against the `define`s it cites.
`scripts/gen_rt_typed_names_tsv.py` generates it;
`//bootstrap/stage2:rt_typed_names_tsv_regen_test` diffs it. That replaced a
paragraph saying (b) "cannot be checked at all, because its evidence is a
hand-written .ll", which was false as stated: that is a reason not to look at a
`.vl` declaration (P-LIVE-059), not a reason not to look at anything.

**`scripts/vela_rt_evidence.py` is canonical for the format, every check (b)
performs, and the precise limits of what it covers.** Deliberately not restated
here.

FAIL-CLOSED
-----------
Every count this script derives is asserted non-zero before any verdict is
reported: a regex that stops matching would otherwise scan nothing and pass. The
two `--expect-*` pins exist for the same reason, documented on the rule
attributes that supply them (bazel/rules_vela/rt_typed_names_test.bzl)."""

import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# Criterion (b) lives in its own module and is imported by the GENERATOR too,
# so the TSV has one definition of its format and one implementation of the
# `.ll` header parse underneath it.
from vela_rt_evidence import check_evidence, parse_evidence  # noqa: E402
# THE THREE PARSERS THIS FILE'S THREE CRITERIA REST ON, NONE OF THEM HERE.
# `vela_ll_defines` reads `.ll` `define` headers -- criterion (b);
# `vela_vl_fn_classify` reads `.vl` `fn` headers -- criteria (a) and (c);
# `vela_rt_registrations` reads the `.vl` registration CALLS -- which names
# exist at all, i.e. what the other two are applied to. Each is canonical for
# its own parse and for the false negatives that produced its rules;
# deliberately not restated here. What is left in this file is the POLICY (which
# kinds are compared against which source spellings) and the REPORT.
#
# TD-OPT-05u IS THE CHANGE WHERE THIS FILE'S OWN LOC CONTRACT FIRED TWICE.
# `git show d72e614:scripts/check_rt_typed_names.py | wc -l` is 700; extracting
# the (a)/(c) scanner bought headroom that the whitespace audit then spent back
# to the cap in ONE round, and iteration-2 review required more prose again. So
# the registration parse came out too, at the seam BOTH reviewers had already
# recorded. **"Spent back to the cap" and not a figure, deliberately.** This
# sentence used to carry a `699`, which described a working-tree state present in
# no commit -- unconfirmable and unrefutable by measurement while being the stated
# justification for the second extraction. That is TD-OPT-05u item 5 verbatim, in
# the file item 5 is about, recurring in the round whose job was removing it: the
# only re-derivable numbers here are the `d72e614` one above and the `wc -l`
# below. Both moves were proved INERT before anything was layered on top --
# doing a move and a behaviour change at once is how a "pure move" hides one.
# `wc -l` across scripts/check_rt_typed_names*.py, vela_ll_defines*.py,
# vela_vl_fn_classify*.py, vela_rt_registrations.py, vela_rt_evidence.py and
# vela_source_mask*.py is the current figure; do not carry a number for it.
from vela_vl_fn_classify import scan_sources  # noqa: E402
from vela_rt_registrations import parse_registrations as _parse_registrations
from vela_rt_registrations import parse_table as _parse_table  # noqa: E402

_UNPARSED_HELP = """
  Not classified means not cleared: this could be the very definition the gate
  exists to find. Teach classify_fn the construct and add a fixture, both in
  scripts/vela_vl_fn_classify{,_selftest}.py -- they own the `fn`-header parse.

  THE THIRD BRACKETED CASE IS THE ONE THAT LOOKS LIKE A BUG AND IS NOT.
  `classify_fn` skips only ` ` and `\\t` between the name and its `(`, so
  `pub fn f` + a NEWLINE + `(a: string) bool { .. }` -- which velac1 ACCEPTS,
  measured: rc 0 and a real `define linkonce_odr i64 @f` -- lands here rather
  than as a definition. That is fail-CLOSED and deliberate: `\\s` there would
  also reclassify the extern DECLARATION spelling of the same shape from
  unparsed to a silently-cleared `decl`, which is the worse trade. Report it,
  do not widen it."""

_DEFS_HELP = """
  Pass 1c declares these names before Pass 2 runs, so codegen_fn_decl takes its
  `existing != 0` path and emits the body into a function whose declared return
  type comes from the table -- `define void @f` ending in `ret i64 0`. Fix:
  rename the Vela function, or drop the name from
  register_runtime_typed_fns_bridge / register_runtime_void_fns.

  EXCEPTION -- a METHOD is a false positive here. `impl W { fn println(..) {} }`
  mangles to @W.println and cannot shadow @println, but this scanner has no block
  context and will report it. Zero such methods exist today. If you are looking
  at one, neither fix above applies: teach the scanner impl context, do not
  rename the method."""

_SPELLING_HELP = """
  The table declares this symbol with its kind's LLVM type in every module,
  including the ones the source thinks return something else. Reconcile the
  declaration with the real `define` in the runtime .ll, then update whichever
  side is wrong. But if the spelling is merely a SYNONYM of the kind's LLVM
  type -- the way `u64` and `i64` both resolve to ty_i64 -- the fix is to add it
  to _KIND_RETURN_SPELLINGS with the resolution as the reason. Its comment
  has the rule."""

_EVIDENCE_HELP = """\
  Criterion (b) is 'the real `define`'s signature -- return type AND parameters
  -- is what the table states'. Fix the table's kind infix, or the
  registration's ctx.ty_* arguments, or -- if the `.ll` genuinely moved --
  regenerate the TSV with scripts/gen_rt_typed_names_tsv.py and review the diff.
  Do not hand-edit the TSV to make this pass:
  //bootstrap/stage2:rt_typed_names_tsv_regen_test regenerates it and disagrees.

  EXCEPTION -- a `cannot read <file>` finding above is NOT a stale TSV, and
  regenerating cannot help: the regen test has its own `srcs` and would still see
  the file. It means the cited `.ll` is missing from
  //bootstrap/stage2:rt_typed_names_test's `evidence_srcs`, hence from this
  test's runfiles. Add it there -- grow _RT_EVIDENCE_LL in
  bootstrap/stage2/BUILD.bazel, which is both gates' corpus."""

# Per-kind policy for criterion (c): the set of Vela return-type SPELLINGS a
# declaration of a name of this kind may carry, or None to skip the comparison.
#
#   'ptr'  -- None, and only for the P-LIVE-059 reason in the docstring. Do not
#             "complete the table" by inventing a set here.
#   'void' -- exactly {'void'}. `vela_vl_fn_classify.classify_fn` returns 'void'
#             for an absent return type too, which is correct: `fn f(..)`
#             unannotated IS a void return (build_and_register_typed_fn_type,
#             bridge/codegen/decl.vl).
#   'i64'  -- {'i64', 'u64'}: what resolve_vela_to_llvm_type maps to ty_i64
#             EXPLICITLY. Its unrecognised-name fallback lands there too and is
#             excluded; '' is excluded because unannotated means VOID.
_KIND_RETURN_SPELLINGS = {
    'ptr': None,
    'void': frozenset({'void'}),
    'i64': frozenset({'i64', 'u64'}),
}


def parse_registrations(path, stats=None):
    """`vela_rt_registrations.parse_registrations` bound to the kind policy above.

    The parse is that module's; the KINDS are this file's, for the reason its
    comment gives -- there is deliberately no way to add a return kind without
    editing the policy here. Threading them rather than duplicating the list is
    the same arrangement `vela_rt_evidence.check_evidence` already uses.

    Kept as a name in THIS module because the TSV generator and the self-test
    both import it from here, and a re-export is cheaper than two callers each
    having to know the policy. It is a binding, not a second parse."""
    return _parse_registrations(path, frozenset(_KIND_RETURN_SPELLINGS), stats)


def parse_table(path):
    """{name: kind} -- the kind-only VIEW of parse_registrations, not a fork.

    DELEGATES rather than re-deriving, and that is a review finding rather than
    tidiness. This used to be its own dict comprehension while
    `vela_rt_registrations.parse_table` did the identical thing with ZERO
    callers, so that module's docstring claim that "the generator imports exactly
    this" was false and the self-test's `parse_table must stay a VIEW` guard
    covered only this copy -- leaving the other an unguarded duplicate of the
    very function whose duplication caused TD-OPT-05p's return-type-only bug."""
    return _parse_table(path, frozenset(_KIND_RETURN_SPELLINGS))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--table', required=True,
                    help='bridge/codegen/typed_abi_rt.vl')
    ap.add_argument('--file-list', required=True,
                    help='newline-separated .vl paths: the compilation set')
    ap.add_argument('--expect-names', type=int, required=True,
                    help='exact number of names the table must register')
    ap.add_argument('--max-unparsed', type=int, default=0,
                    help='`fn <table name>` signatures this could not classify. '
                         'Defaults to 0 and should stay there: an unparsed '
                         'construct is an unmeasured hole.')
    ap.add_argument('--evidence', default=None,
                    help='bridge/codegen/rt_typed_names.generated.tsv -- '
                         'criterion (b), source side. Optional HERE so the '
                         'self-test can exercise the pre-05p behaviour; '
                         'MANDATORY on the rule, where an optional attribute '
                         'would let (b) be dropped by deleting a line.')
    ap.add_argument('--expect-evidence-rows', type=int, default=None,
                    help='exact number of rows the TSV must hold. Required '
                         'with --evidence: set equality pins the name set and '
                         'cannot see a lost duplicate row.')
    args = ap.parse_args()
    if (args.evidence is None) != (args.expect_evidence_rows is None):
        ap.error('--evidence and --expect-evidence-rows must be given '
                 'together; a row count nobody chose is not a pin')

    # The FULL registrations -- `{name: (kind, params)}` -- because criterion (b)
    # compares both halves. `table` is the kind-only view the (a)/(c) scans want.
    stats = {}
    registrations = parse_registrations(args.table, stats)
    table = {name: entry[0] for name, entry in registrations.items()}
    if len(table) != args.expect_names:
        print("FAIL: %s registers %d names, expected %d.\n"
              "  If the table really changed, update --expect-names in the "
              "BUILD rule in the same\n"
              "  commit. If it did not, the parse broke and this gate was about "
              "to pass without scanning."
              % (args.table, len(table), args.expect_names))
        return 1

    with open(args.file_list, encoding='utf-8') as fh:
        paths = [ln.strip() for ln in fh if ln.strip()]
    if not paths:
        print("FAIL: --file-list is empty; nothing would be scanned")
        return 1

    defs, decls, unparsed, files_read = scan_sources(paths, set(table))
    # Zero-entry kinds included: a kind dropping to 0 is an edit worth logging.
    print("table: %s (%d names: %s)"
          % (args.table, len(table),
             ', '.join("%d %s" % (sum(1 for k in table.values() if k == kind),
                                  kind)
                       for kind in sorted(_KIND_RETURN_SPELLINGS))))
    # The token accounting, printed because a backstop whose output nobody sees
    # is one nobody notices going vacuous. _account_for_every_token raises unless
    # `tokens` equals the sum, so the line is a tautology only while it holds.
    print("tokens: %d register_rt_* = %d registration(s) + %d helper "
          "definition(s), 0 unaccounted"
          % (stats['tokens'], stats['registrations'], stats['definitions']))
    print("scanned %d .vl files; %d declarations, %d definitions, %d unparsed, "
          "of table names"
          % (files_read, len(decls), len(defs), len(unparsed)))

    rc = 0
    # Reported but NOT returned on early: a corpus that also holds a real
    # definition should say so, and an early return hid exactly that.
    # `bodied_same_line` in check_rt_typed_names_policy_selftest.py is what
    # exercises this end to end -- the classifier's own fixtures call
    # scan_sources directly and never reach this path.
    if not decls:
        print()
        print("FAIL: zero declarations of any table name were found.\n"
              "  The compilation set declares these functions in the dozens; "
              "finding none means the\n"
              "  scan matched nothing (fail-closed).")
        rc = 1

    if len(unparsed) > args.max_unparsed:
        print()
        print("FAIL: %d `fn <table name>` signature(s) could not be classified "
              "(max %d):" % (len(unparsed), args.max_unparsed))
        for path, line, name in sorted(unparsed):
            print("  %s:%d  fn %s ...   [unbalanced `(`/`<`, no `(` at all, "
                  "or a NEWLINE before it]" % (path, line, name))
        print(_UNPARSED_HELP)
        rc = 1
    if defs:
        print()
        print("FAIL: %d DEFINITION(s) of a Pass 1c registered name:" % len(defs))
        for path, line, name in sorted(defs):
            print("  %s:%d  fn %s(..) { .. }  [registered as %s]"
                  % (path, line, name, table[name]))
        print(_DEFS_HELP)
        rc = 1

    # Criterion (c), for every kind with a spelling policy; `ptr` has None.
    checked_kinds = sorted(k for k, v in _KIND_RETURN_SPELLINGS.items()
                           if v is not None)
    bad = [d for d in decls
           if _KIND_RETURN_SPELLINGS[table[d[2]]] is not None
           and d[3] not in _KIND_RETURN_SPELLINGS[table[d[2]]]]
    if bad:
        print()
        print("FAIL: %d declaration(s) of a registered name disagree with its "
              "table kind:" % len(bad))
        for path, line, name, ret in sorted(bad):
            kind = table[name]
            print("  %s:%d  fn %s(..) %s   [table says %s; allowed: %s]"
                  % (path, line, name, ret, kind,
                     '/'.join(sorted(_KIND_RETURN_SPELLINGS[kind]))))
        print(_SPELLING_HELP)
        rc = 1

    # Criterion (b), source side. Runs after (a) and (c) so a table edit breaking
    # several criteria reports all of them; TD-OPT-05r is the worked example.
    evidence_rows = 0
    if args.evidence is not None:
        rows = parse_evidence(args.evidence, args.expect_evidence_rows)
        evidence_rows = len(rows)
        print("evidence: %s (%d rows for %d names)"
              % (args.evidence, len(rows), len({r[0] for r in rows})))
        problems = check_evidence(rows, registrations, args.evidence,
                                  frozenset(_KIND_RETURN_SPELLINGS))
        if problems:
            print()
            print("FAIL: %d criterion-(b) problem(s) -- the table's claim about "
                  "a name does not match the\n"
                  "      hand-written `define` the TSV cites for it:"
                  % len(problems))
            for p in problems:
                print("  %s" % p)
            print()
            print(_EVIDENCE_HELP)
            rc = 1

    if rc == 0:
        if args.evidence is not None:
            print()
            print("PASS: criterion (b) -- all %d names have evidence, %d rows; "
                  "every cited `define` agrees with\n      the table on the "
                  "RETURN TYPE AND THE PARAMETERS. Against the hand-written .ll, "
                  "NOT\n      the linked artifact: that is TD-OPT-05p phase 2, "
                  "and scripts/vela_rt_evidence.py is\n      canonical for the "
                  "rest of the limits." % (len(table), evidence_rows))
        print()
        print("PASS: no definition shadows the table, and all %d declarations "
              "of its %d %s names agree"
              % (sum(1 for d in decls
                     if _KIND_RETURN_SPELLINGS[table[d[2]]] is not None),
                 sum(1 for k in table.values() if k in checked_kinds),
                 '/'.join(checked_kinds)))
    return rc


if __name__ == '__main__':
    sys.exit(main())

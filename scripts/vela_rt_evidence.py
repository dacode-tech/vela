#!/usr/bin/env python3
"""The Pass 1c evidence TSV: its format, and criterion (b) over it.

TD-OPT-05p phase 1. Imported by BOTH ends so the format has one definition:
`scripts/gen_rt_typed_names_tsv.py` writes rows with `format_row`, and
`scripts/check_rt_typed_names.py --evidence` reads them with `parse_evidence`
and judges them with `check_evidence`.

    name <TAB> kind <TAB> define_file <TAB> define_line <TAB> signature

THIS FILE IS CANONICAL FOR WHAT CRITERION (b) IS AND IS NOT. That is deliberate
and is the TD-OPT-05e phase 2b lesson applied to this change: the statement below
stood in four full copies plus a runtime message, three of which named this file
as canonical and then restated it anyway, and duplicated prose is the direct
cause of the four-copy stale figures that review has now found in this workstream
three times.

TWO restatements are kept, and the count is exactly two -- an earlier revision of
this paragraph said ONE while a second one stood in the tree, which is the same
false-count defect, in the block that declares itself canonical. Both kept copies
reach a reader who CANNOT follow a pointer from where they are standing:

  * `check_rt_typed_names.py`'s runtime PASS line -- what a green log shows. A
    reader of CI output has no file to open;
  * `bridge/codegen/typed_abi_rt.vl`'s header clause (its "(b) IS
    MACHINE-CHECKED ..." paragraph) -- the file where the next table entry gets
    added, so the limits have to be legible without leaving it.

Every OTHER carrier holds a one-line pointer here and nothing more:
`bootstrap/stage2/BUILD.bazel`, `bazel/rules_vela/rt_typed_names_test.bzl`,
`check_rt_typed_names.py`'s docstring, and the generator's. Grep-checkable, and
checked: `grep -rn 'linked artifact' scripts bazel bootstrap docs` outside this
file finds exactly five lines -- the two kept restatements
(`check_rt_typed_names.py`'s PASS line, `typed_abi_rt.vl`'s header clause), two
pointer lines that name the headline limit in one clause and then say explicitly
that they are not restating it (`gen_rt_typed_names_tsv.py`,
`rt_typed_names_test.bzl`), and one self-test asserting the PASS line's wording
(`check_rt_typed_names_evidence_selftest.py`). Nothing else restates any of it.

Three criteria license a name into the bridge's Pass 1c signature table
(`bootstrap/stage2/bridge/codegen/typed_abi_rt.vl`): (a) no bodied `.vl`
definition anywhere, machine-checked since TD-OPT-05c; (b) the real `define`'s
signature is what the table states; (c) every `.vl` declaration agrees,
machine-checked since TD-OPT-05e phase 2b for every kind except `ptr`
(P-LIVE-059). (b) was HAND-CARRIED -- one `file:line` plus one signature per
registration group, transcribed into a comment above it -- and this file is
what replaced the transcription with a measurement.

NO HEADER ROW, AND NO SKIPPED LINES. Every non-blank line is a row with exactly
five non-empty fields; anything else is a hard failure. A parser with an "input
I did not understand" branch can report PASS over a row it dropped, and that is
the class this whole workstream keeps rediscovering (P-LIVE-075: a gate that
reports PASS over what it never scanned). The column names therefore live here
and in the generator's docstring rather than in a line the parser must learn to
ignore -- and that is also why the AUTO-GENERATED notice review asked for is in
the FILENAME (`rt_typed_names.generated.tsv`) rather than in a `#` line: a
comment branch is exactly the "input I did not understand" branch this paragraph
refuses, and it would have to exist purely to carry a notice. `enum_registry.vl`
carries its marker in the file because a `.vl` cannot carry it in the name.

WHAT (b) COVERS AFTER PHASE 1, AND WHAT IT DOES NOT
---------------------------------------------------
Covered:

  * the cited `define_file:define_line` really holds `define ... @<name>(..)`;
  * its FULL normalised signature -- return type AND parameter list -- is the
    row's `signature`;
  * the row's `signature` is what the TABLE asserts, both halves: the return type
    against the registration's kind infix, and the parameter list against the
    `ctx.ty_*` arguments it passes. The parameter half arrived in review of this
    phase; before it, `parse_table` discarded the arity suffix and the parameter
    list was compared only against the `.ll` it had been generated FROM, which is
    circular, and against nothing else. Both reviewers independently demonstrated
    `register_rt_ptr3(ctx, "slice", ctx.ty_i64, ctx.ty_i64, ctx.ty_i64, ..)` and
    `register_rt_void2(ctx, "__vela_eventfd_signal_fd", ctx.ty_ptr, ctx.ty_ptr,
    ..)` passing GREEN against real `define`s of `ptr (ptr, i64, i64)` and
    `void (i32, i64)`. Both are red now, and so is a helper arity that disagrees
    with its own argument count;
  * the TSV's kind is the table's kind AND is its own signature's return type;
  * the TSV's name set and the table's are equal in BOTH directions;
  * rows sharing a name agree with each other.

NOT covered, and a green run must not be read as covering it:

  * THE EVIDENCE IS THE HAND-WRITTEN `.ll`, NOT THE LINKED ARTIFACT. A name whose
    `.ll` `define` loses the link to a competing definition -- `len`'s
    `.ll`-vs-`.ll` pair, `str_eq`'s `.vl`-vs-`.ll` one (P-LIVE-077) -- passes and
    is still wrong about what runs. Phase 2 adds the check against
    `//bootstrap/stage2:injected_ll`, where linkage is visible;
  * a `define` of a table name in a file the corpus EXCLUDES. The two exclusions
    are declared in the generator, which reports every `define` it dropped;
  * whether the parameter types are the RIGHT ones for the call sites. (b) is
    "the table agrees with the real definition", not "the definition is the one
    the callers want" -- that is TD-OPT-05t's problem for `len`, where the
    winning `define` is a string-only read.

WHY SET EQUALITY IS THE LOAD-BEARING CHECK
------------------------------------------
A data file added beside a gate has exactly one interesting failure mode: it
stops describing the thing and nobody notices. A registered name with no row
means a name with no evidence; a row for an unregistered name means the TSV is
documenting something the compiler does not do. Both are failures here, which
is what keeps the file from becoming decoration.

WHY THE ROW COUNT IS PINNED SEPARATELY
--------------------------------------
Set equality pins the name SET and cannot see a lost DUPLICATE row. Three names
legitimately have several rows because `bootstrap/stage2/BUILD.bazel` `select()`s
exactly one of each set into `:runtime_ll`: `__vela_page_alloc` and `__vela_free`
(`platform.ll` / `platform_linux.ll`), and `__vela_eventfd_signal_fd` (four
`process_ffi_shims_*`). Delete the `platform_linux.ll` row and the name set is
still identical -- so `--expect-evidence-rows` is required whenever `--evidence`
is given. The expected pair is pinned at the BUILD rule and nowhere else -- not
even here, because a figure written in the module that reports a mismatch against
it is the one line guaranteed to be stale at the moment it is read. Every message
below prints the number it was GIVEN.
"""

# The checker and the generator both put scripts/ on sys.path before importing
# this, so the `.ll` header parser resolves; see vela_ll_defines' docstring for
# why there is exactly one of it.
from vela_ll_defines import format_signature, scan_defines

FIELDS = ('name', 'kind', 'define_file', 'define_line', 'signature')


def format_row(name, kind, define_file, define_line, signature):
    """One TSV line, without its newline. The single definition of the format."""
    return '\t'.join((name, kind, define_file, str(define_line), signature))


def parse_evidence(path, expect_rows):
    """Read the evidence TSV. Returns [(name, kind, file, line, signature)].

    No header row, five tab-separated fields on every non-blank line, and any
    other shape is a hard failure rather than a skipped line. A parser with a
    "lines I did not understand" branch is a parser that can report PASS over a
    row it dropped, which is the whole class this file's docstring is about.
    """
    try:
        with open(path, encoding='utf-8') as fh:
            raw = fh.read()
    except OSError as exc:
        raise SystemExit("FAIL: cannot read --evidence %s: %s" % (path, exc))
    rows = []
    for lineno, text in enumerate(raw.splitlines(), 1):
        if not text.strip():
            continue
        fields = text.split('\t')
        if len(fields) != 5 or not all(f.strip() for f in fields):
            raise SystemExit(
                "FAIL: %s:%d is not `name<TAB>kind<TAB>file<TAB>line<TAB>"
                "signature`:\n  %r\n"
                "  Regenerate with scripts/gen_rt_typed_names_tsv.py; do not "
                "hand-edit." % (path, lineno, text))
        name, kind, define_file, define_line, sig = fields
        if not define_line.isdigit():
            raise SystemExit("FAIL: %s:%d line number %r is not a number"
                             % (path, lineno, define_line))
        rows.append((name, kind, define_file, int(define_line), sig))
    if not rows:
        raise SystemExit(
            "FAIL: --evidence %s holds no rows.\n"
            "  Fail-closed: an empty TSV would satisfy every per-row check "
            "below and criterion (b)\n"
            "  would be reported as PASS over nothing at all." % path)
    if len(rows) != expect_rows:
        # The counts are the ones MEASURED and the one PASSED; no literal pair is
        # spelled here. A message that fires because the count is not N must not
        # itself assert what N is -- it would be the one line guaranteed to go
        # stale at the exact moment it is read.
        raise SystemExit(
            "FAIL: --evidence %s holds %d rows for %d name(s), expected %d "
            "rows.\n"
            "  Set equality against the table pins the name SET; it cannot see "
            "a lost duplicate row.\n"
            "  Three names are `select()`-dependent and legitimately have "
            "several rows\n"
            "  (__vela_page_alloc, __vela_free, __vela_eventfd_signal_fd), so "
            "rows > names is expected.\n"
            "  If the table really changed, update --expect-evidence-rows in "
            "the BUILD rule in the same\n"
            "  commit -- that pin is the single place the expected pair is "
            "written down."
            % (path, len(rows), len({r[0] for r in rows}), expect_rows))
    return rows


def check_evidence(rows, registrations, path, known_kinds):
    """Criterion (b), source side. Returns a list of failure strings.

    `registrations` is `check_rt_typed_names.parse_registrations`'s output --
    `{name: (kind, (param, ...))}`, i.e. the FULL signature the table asserts for
    each name. It was `{name: kind}` until review; comparing only the kind made
    (b) a return-type check while four carriers claimed otherwise.

    `known_kinds` is the caller's kind policy -- `check_rt_typed_names.py`'s
    `_KIND_RETURN_SPELLINGS` keys. Passed in rather than imported: this module
    is imported BY that one and by the generator, and re-importing it here would
    be a cycle. It is not a duplicate list, it is the same one.

    Returns findings instead of raising so a table edit that breaks several
    names at once reports all of them; TD-OPT-05r is the worked example of a
    first message sending the reader to the wrong file.
    """
    bad = []
    table = {name: entry[0] for name, entry in registrations.items()}
    by_name = {}
    for name, kind, define_file, define_line, sig in rows:
        by_name.setdefault(name, []).append((kind, define_file, define_line,
                                             sig))

    # SET EQUALITY, BOTH WAYS. Either direction alone lets the TSV rot into
    # decoration: a missing row means a registered name has no evidence, an
    # extra row means the TSV describes something the compiler does not
    # register and nobody will notice when it stops being true.
    for name in sorted(set(table) - set(by_name)):
        bad.append("%s: registered as %s by the table, but has NO row in %s"
                   % (name, table[name], path))
    for name in sorted(set(by_name) - set(table)):
        bad.append("%s: has a row in %s but is NOT registered by the table"
                   % (name, path))

    # `define`s are read once per file and cached: fmt_helpers.ll alone is
    # cited by 13 rows.
    cache = {}
    for name in sorted(set(by_name) & set(table)):
        entries = by_name[name]
        kinds = sorted({e[0] for e in entries})
        sigs = sorted({e[3] for e in entries})
        if len(kinds) != 1 or len(sigs) != 1:
            bad.append("%s: its %d rows disagree -- kinds %s, signatures %s. "
                       "A `select()` picks ONE of them; they must be "
                       "interchangeable."
                       % (name, len(entries), '/'.join(kinds),
                          ' | '.join(sigs)))
            continue
        kind, sig = kinds[0], sigs[0]
        if kind != table[name]:
            bad.append("%s: TSV says kind %s, the table registers it as %s"
                       % (name, kind, table[name]))
        if kind not in known_kinds:
            # Same backstop as parse_table's: a kind with no policy is a kind
            # this script cannot judge, so it is reported rather than skipped.
            bad.append("%s: TSV kind %r is not one of %s -- add it to "
                       "_KIND_RETURN_SPELLINGS in check_rt_typed_names.py"
                       % (name, kind, '/'.join(sorted(known_kinds))))
            continue
        # The kind IS the LLVM return type, so signature-vs-kind is a direct
        # comparison. Checked separately from kind-vs-table so a row that is
        # wrong in both places says so twice rather than cancelling out.
        if ' (' not in sig or not sig.endswith(')'):
            bad.append("%s: signature %r is not `<ret> (<params>)`"
                       % (name, sig))
            continue
        if sig.split(' (', 1)[0] != kind:
            bad.append("%s: TSV kind %s but its signature returns %s (%r)"
                       % (name, kind, sig.split(' (', 1)[0], sig))
        # THE PARAMETER HALF. `format_signature` is the one spelling of
        # `<ret> (<params>)` and both sides use it, so this is a byte comparison
        # between "what the registration says" and "what the cited `define`
        # says" -- not between two formatters. Without it the parameter list was
        # only ever compared against the `.ll` it was generated from, which is
        # circular; see the docstring for the two mutations that passed.
        registered = format_signature(table[name],
                                      list(registrations[name][1]))
        if registered != sig:
            bad.append("%s: the table registers `%s`, the TSV row says `%s` "
                       "(and the cited `define` is checked against the TSV "
                       "below). Reconcile the registration's ctx.ty_* arguments "
                       "with the real `define`."
                       % (name, registered, sig))
        for _k, define_file, define_line, _s in sorted(entries):
            if define_file not in cache:
                try:
                    # A dict of LISTS keyed by line, not one entry per line.
                    # `{ln: (nm, s)}` silently kept the LAST of two `define`s
                    # sharing a line -- `} define weak i64 @slice(..) { .. }` --
                    # which is exactly the shape `vela_ll_defines`' mid-line
                    # support made reachable in this same phase. Every
                    # downstream direction happens to be fail-closed anyway (the
                    # generator's own disagreement check, --expect-evidence-rows,
                    # and the regen diff each catch it), so it was latent rather
                    # than live; "latent" was a property of three OTHER checks
                    # and not of this one, which is not a property to rest on.
                    by_line = {}
                    for ln, nm, s in scan_defines(define_file):
                        by_line.setdefault(ln, []).append((nm, s))
                    cache[define_file] = by_line
                except (OSError, ValueError) as exc:
                    cache[define_file] = None
                    bad.append("%s: cannot read %s: %s"
                               % (name, define_file, exc))
            found = cache[define_file]
            if found is None:
                continue
            at = found.get(define_line)
            if at is None:
                near = sorted(ln for ln, defs in found.items()
                              if any(nm == name for nm, _s in defs))
                bad.append("%s: %s:%d holds no `define` at all%s"
                           % (name, define_file, define_line,
                              ("; @%s is defined at line(s) %s"
                               % (name, ', '.join(str(n) for n in near)))
                              if near else ""))
                continue
            mine = sorted({s for nm, s in at if nm == name})
            if not mine:
                bad.append("%s: %s:%d defines %s, not @%s"
                           % (name, define_file, define_line,
                              ', '.join('@' + nm for nm, _s in at), name))
            elif len(mine) > 1:
                # Two `define`s of the SAME name on one line, with different
                # signatures. Unresolvable from a `file:line` citation, so it is
                # reported rather than resolved by picking one.
                bad.append("%s: %s:%d defines @%s more than once, as %s. A "
                           "`file:line` citation cannot pick between them; "
                           "llvm-as rejects the pair as an invalid "
                           "redefinition."
                           % (name, define_file, define_line, name,
                              ' | '.join('`%s`' % s for s in mine)))
            elif mine[0] != sig:
                bad.append("%s: %s:%d is `%s`, the TSV says `%s`"
                           % (name, define_file, define_line, mine[0], sig))
    return bad

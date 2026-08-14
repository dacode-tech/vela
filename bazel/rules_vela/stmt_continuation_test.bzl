# TD-MISCOMPILE-01 / P-LIVE-079 guard: a statement may not begin with a token
# that the parser will read as a continuation of the `}` on the line above.
#
#     if bytes_read < 0 { eprintln("..") __libc_exit(1) }
#     *(buf + bytes_read) = 0
#
# `parse_if_expr` calls `skip_newlines()` before testing for `else` -- stage1
# src/parser/expr.vl:532, stage2 src/parser/expr.vl:534, the same line in both --
# so with no trailing `else` the Newline the lexer emitted after `}` is already
# consumed when `parse_mul_div` looks for a `Star`. The `if` becomes the left
# operand of a multiplication. **Neither compiler diagnoses it and both exit 0**,
# and they lose DIFFERENT halves: velac1 drops the whole statement (a non-Ident,
# non-Field assignment target falls into the `_ =>` arm of
# bootstrap/stage1/src/codegen/stmt.vl:462), so guard, branch and message string
# all vanish; velac2 keeps the guard as a live operand and drops the STORE,
# leaving a dead `%mul = mul i64 %ifval, %add` where the write should be. That
# dead multiply is the HEAD signature and is gone on a fixed tree -- to see it,
# stash the change, rebuild `//bootstrap/stage2:compiler_ll` and grep.
#
# DO NOT COMPRESS THAT TO "velac1 loses the guard, velac2 loses the store".
# velac1 loses the store too, in every spelling, because it has no deref-store
# path at all -- the same `_ =>` arm swallows `*p = v` with an explicit
# `} else { }` in the way. The mis-parse is what costs it the GUARD. So fixing
# these sites wins `bridge/**` its read-failure guard back and does not win it a
# NUL terminator; the checker's docstring carries the measurement.
#
# So neither "the guard is in the IR" nor "the store is in the IR" is evidence
# on its own. This is a SOURCE-SHAPE gate for that reason: the two IR-level
# symptoms are different and a per-artefact check would only ever catch one.
#
# The invariant is 0 and `max_findings` is not `mandatory`: 0 is the only
# correct value. Raising it is a bug, not a ratchet step. `min_files`,
# `min_elseless` and `min_triggers` are MINIMUMS and all three are fail-closed,
# each dying to a different break -- see the checker's docstring for why a
# threshold-0 gate whose normal state is "0 findings" has to prove it looked at
# something (P-LIVE-075).
#
# `allowlist` is `path:line=reason`, the reason is mandatory, and a stale entry
# FAILS the run. The attribute is spelled after the one precedent in this
# directory, `pub_fn_dup_test.bzl`'s `allowlist`, but the MECHANISM here is
# strictly stronger and the shared name should not hide that: that one takes
# bare names, needs no reason, and reports a stale entry as a non-failing
# `NOTE:`. There is exactly one entry here, it is `bootstrap/stage1/`, and it
# exempts a frozen-source TRAP rather than a live miscompile -- the target's
# comment in bootstrap/tests/BUILD.bazel carries the measurement and is
# canonical for it.
#
# `vela_stmt_continuation_checker_test` covers the checker itself, with fixtures
# in both directions and each one shown load-bearing under a named mutation.
# Same argument as its struct-literal and field-getter siblings: a threshold-0
# gate over ordinary source breaks the build on innocent code if it is wrong in
# the false-positive direction, and silently re-opens a miscompile if it is
# wrong in the other. Keep both wired and keep them reachable from
# `//bootstrap/...` -- that is the canonical test command, and this project has
# already paid for an orphan suite once (STATUS.md:148).
#
# See scripts/check_stmt_continuation.py, scripts/vela_source_mask.py,
# docs/stage2/TECH_DEBT.md TD-MISCOMPILE-01 and
# .agents/stage2/pitfalls-live.md P-LIVE-079.

load("//bazel/rules_vela:limits.bzl", "TEST_TIMEOUT_RESOLVE")

def _vela_stmt_continuation_test_impl(ctx):
    checker = ctx.file.checker
    if not ctx.files.srcs:
        fail("vela_stmt_continuation_test needs at least one .vl in srcs")

    # An explicit listing rather than a directory walk: the runfiles tree is not
    # a directory that can be handed to a portable recursive scan, and a listing
    # makes the findings report the real source path.
    listing = ctx.actions.declare_file(ctx.attr.name + "_vls.txt")
    ctx.actions.write(
        listing,
        "\n".join([f.short_path for f in ctx.files.srcs]) + "\n",
    )

    # Single-quote each entry and escape any embedded quote the POSIX way
    # (`'` -> `'\''`). The reasons are prose, so they hold apostrophes and
    # backticks; an unescaped one turns the reason into shell WORDS and a
    # backticked phrase into COMMAND SUBSTITUTION. Measured on the first run
    # here: `velac1's OWN ... \`if bytes_read < 0\`` reached the checker
    # truncated at the apostrophe, and the backticked text was executed.
    allow_args = " ".join([
        "--allow '%s'" % a.replace("'", "'\\''")
        for a in ctx.attr.allowlist
    ])

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{checker}" --file-list "{listing}" \
    --max {max} --top {top} --min-files {min_files} \
    --min-elseless {min_elseless} --min-triggers {min_triggers} {allow}
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        checker = checker.short_path,
        listing = listing.short_path,
        max = ctx.attr.max_findings,
        top = ctx.attr.top,
        min_files = ctx.attr.min_files,
        min_elseless = ctx.attr.min_elseless,
        min_triggers = ctx.attr.min_triggers,
        allow = allow_args,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [checker, listing] + ctx.files.masker + ctx.files.srcs,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_stmt_continuation_test = rule(
    implementation = _vela_stmt_continuation_test_impl,
    test = True,
    attrs = {
        "srcs": attr.label_list(
            allow_files = [".vl"],
            mandatory = True,
            doc = "Vela sources to scan. Pass everything either compiler " +
                  "could be handed: the defect is in BOTH parsers, so a " +
                  "src/-only or bridge/-only list checks half the tree.",
        ),
        "max_findings": attr.int(
            default = 0,
            doc = "Ratchet threshold. The invariant is 0; raising it above 0 " +
                  "is always a bug, which is why this is not mandatory.",
        ),
        "min_files": attr.int(
            default = 1,
            doc = "Fail if fewer than this many .vl files were scanned. A " +
                  "MINIMUM, so adding a test .vl needs no edit here, and " +
                  "fail-closed: a collapsed filegroup must not report PASS " +
                  "over an empty scan. Derive the value beside the instance.",
        ),
        "min_elseless": attr.int(
            default = 1,
            doc = "Fail if the brace classifier found fewer than this many " +
                  "`if`-chain-without-trailing-`else` closers. This is the counter that bites: " +
                  "it is non-zero only if the file list arrived, the masker " +
                  "left live code, the lines split, the brace walk balanced " +
                  "AND the classifier discriminates. A classifier stuck on " +
                  "\"safe\" reports 0 findings with every other counter " +
                  "healthy, which is exactly the P-LIVE-075 shape.",
        ),
        "min_triggers": attr.int(
            default = 1,
            doc = "Fail if fewer than this many lines in the corpus BEGAN " +
                  "with a trigger spelling, wherever they are. The only " +
                  "counter that dies when `CONTINUATION_STARTS` empties: " +
                  "files are still scanned and `}` still classified, so " +
                  "every other minimum stays healthy and the run reports 0 " +
                  "findings. Derive the value beside the instance.",
        ),
        "allowlist": attr.string_list(
            default = [],
            doc = "`path:line=reason` exemptions. The reason is MANDATORY and " +
                  "an entry that matches nothing FAILS the run, so a fixed " +
                  "site cannot leave a silent exemption behind. Both are " +
                  "stronger than `pub_fn_dup_test.bzl`'s same-named attribute, " +
                  "which takes bare names and only NOTEs a stale entry.",
        ),
        "top": attr.int(default = 25),
        "checker": attr.label(
            allow_single_file = True,
            default = "//scripts:check_stmt_continuation.py",
        ),
        # The checker loads the shared lexical masker from its own directory,
        # so it has to be in the runfiles tree beside it.
        "masker": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
)

def _vela_stmt_continuation_checker_test_impl(ctx):
    # Fixtures are `<root>/<case>/<file>.vl`, so the root is the fixture path
    # minus its last two components. Derived rather than hard-coded so the
    # directory can move without editing the rule.
    parts = ctx.files.fixtures[0].short_path.split("/")
    if len(parts) < 3:
        fail("fixtures must live in <root>/<case>/<file>.vl, got %s" %
             ctx.files.fixtures[0].short_path)
    root = "/".join(parts[:-2])

    script = ctx.actions.declare_file(ctx.attr.name + ".sh")
    ctx.actions.write(script, """#!/bin/sh
set -eu
{tmout_resolve}
$_VELA_TMOUT python3 "{runner}" "{checker}" "{root}"
""".format(
        tmout_resolve = TEST_TIMEOUT_RESOLVE,
        runner = ctx.file.runner.short_path,
        checker = ctx.file.checker.short_path,
        root = root,
    ), is_executable = True)

    runfiles = ctx.runfiles(
        files = [ctx.file.runner, ctx.file.checker] + ctx.files.masker +
                ctx.files.fixtures,
    )
    return [DefaultInfo(executable = script, runfiles = runfiles)]

vela_stmt_continuation_checker_test = rule(
    implementation = _vela_stmt_continuation_checker_test_impl,
    test = True,
    attrs = {
        "runner": attr.label(
            allow_single_file = True,
            default = "//scripts:check_stmt_continuation_selftest.py",
        ),
        "checker": attr.label(
            allow_single_file = True,
            default = "//scripts:check_stmt_continuation.py",
        ),
        "fixtures": attr.label_list(
            allow_files = [".vl"],
            mandatory = True,
            doc = "Fixture .vl under scripts/testdata/check_stmt_continuation/.",
        ),
        "masker": attr.label_list(
            allow_files = [".py"],
            default = ["//scripts:vela_source_mask.py"],
        ),
    },
)

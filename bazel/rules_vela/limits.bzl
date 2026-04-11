# Memory and resource limits for Vela build rules
#
# Prevents runaway compiler or test processes from consuming all system
# memory. Uses `ulimit -v` to set RLIMIT_AS (virtual address space limit).
# Exceeding the limit causes mmap/brk to return ENOMEM.
#
# Also provides compilation timeouts via the `timeout` command to detect
# stuck processes (e.g., infinite loops in codegen). The timeout command
# is resolved at shell time: prefers `timeout` (Linux, macOS 15+), falls
# back to `gtimeout` (Homebrew coreutils), or skips if neither is found.
#
# Platform notes:
#   Linux: ulimit -v is enforced reliably.
#   macOS: ulimit -v may be a no-op on recent versions (silently ignored).
#          Primary macOS protection is JVM heap cap + parallelism reduction
#          in .bazelrc, not per-process ulimit.
#
# Usage: command = COMPILE_MEMLIMIT + "actual_command args..."

# Default limits in KB (ulimit -v uses KB)
# NOTE: On Linux, ulimit -v limits virtual address space (RLIMIT_AS), which
# includes ALL mappings (heap, stack, mmap, shared libs). This is typically
# 3-5x larger than actual RSS. Set limits accordingly.
# On macOS, ulimit -v is a no-op on recent versions.
_COMPILE_LIMIT_KB = 64 * 1024 * 1024  # 64 GB for compiler actions (LLVM needs large VA space)
_TEST_LIMIT_KB = 4 * 1024 * 1024      # 4 GB for test binaries
_LINK_LIMIT_KB = 12 * 1024 * 1024     # 12 GB for linker (LLVM libs are large)

# Stack size in KB (ulimit -s uses KB)
# MIR build_preds() overflows the default 8MB stack on files with 700+ CFG blocks
# (e.g., token.vl has 724 blocks from chained if-else). 32MB is sufficient.
_COMPILE_STACK_KB = 32 * 1024  # 32 MB

# Default timeouts in seconds
_COMPILE_TIMEOUT_SECS = 120    # 2 min per file (velac2 compiles ~170 files in 15s total)
_LLC_TIMEOUT_SECS = 60         # 1 min for LLVM IR → object
_LINK_TIMEOUT_SECS = 120       # 2 min for linking
_TEST_TIMEOUT_SECS = 60        # 1 min for test binary execution

def memlimit_prefix(limit_kb):
    """Returns a shell prefix that sets virtual memory limit before a command.

    Uses ulimit -v (RLIMIT_AS) which is supported on macOS and Linux.
    The limit applies to the shell and all child processes.
    Skipped entirely when VELA_ULIMIT_VMEM=0 (e.g., inside Docker where
    container --memory already provides protection).

    Args:
        limit_kb: Maximum virtual memory in kilobytes.

    Returns:
        A string to prepend to shell commands.
    """
    return "[ \"${{VELA_ULIMIT_VMEM:-}}\" = 0 ] || {{ ulimit -v {limit} 2>/dev/null || true; }}; ".format(limit = limit_kb)

def stacklimit_prefix(limit_kb):
    """Returns a shell prefix that raises the stack size soft limit.

    Uses ulimit -s (RLIMIT_STACK). The Vela MIR pass build_preds() uses
    O(n^2) iteration over CFG blocks; files with 700+ blocks overflow the
    default 8MB stack. This raises it to a safe level.

    Applied unconditionally (not gated by VELA_ULIMIT_VMEM) because raising
    the stack soft limit is always safe and costs nothing. If the hard limit
    is lower, the command fails silently.

    Args:
        limit_kb: Stack size in kilobytes.

    Returns:
        A string to prepend to shell commands.
    """
    return "ulimit -s {limit} 2>/dev/null || true; ".format(limit = limit_kb)

def timeout_prefix(seconds):
    """Returns a shell prefix that resolves and invokes a timeout command.

    Resolves the timeout command at shell time for portability:
    - Linux: uses `timeout` (coreutils, always available)
    - macOS 15+: uses `timeout` (built-in)
    - macOS <15: uses `gtimeout` (Homebrew coreutils)
    - Fallback: runs without timeout if neither is found

    Skipped entirely when VELA_NO_TIMEOUT=1 (e.g., for debugging).

    The prefix both resolves `_VELA_TMOUT` AND prepends `$_VELA_TMOUT`
    to the next command. Use `timeout_resolve(seconds)` if you need
    only the resolution part (e.g., before an `||` chain).

    Args:
        seconds: Maximum time in seconds before the process is killed.

    Returns:
        A string to prepend to shell commands.
    """
    return timeout_resolve(seconds) + "$_VELA_TMOUT "

def timeout_resolve(seconds):
    """Returns a shell snippet that resolves `_VELA_TMOUT` without invoking it.

    After this snippet executes, `$_VELA_TMOUT` is set to either
    `timeout N` / `gtimeout N` or empty string (no timeout available).

    Use this before `||` chains, retry loops, or test scripts where
    `$_VELA_TMOUT` will be referenced multiple times. Then use bare
    `$_VELA_TMOUT command args` at each invocation point.

    Args:
        seconds: Maximum time in seconds before the process is killed.

    Returns:
        A shell snippet ending with `; ` that sets `_VELA_TMOUT`.
    """
    template = (
        "if [ \"${{VELA_NO_TIMEOUT:-}}\" != 1 ]; then " +
        "_VELA_TMOUT=$(command -v timeout 2>/dev/null || command -v gtimeout 2>/dev/null || echo \"\"); " +
        "else _VELA_TMOUT=\"\"; fi; " +
        "if [ -n \"$_VELA_TMOUT\" ]; then _VELA_TMOUT=\"$_VELA_TMOUT {secs}\"; fi; "
    )
    return template.format(secs = seconds)

# Pre-built prefixes for common use cases
COMPILE_MEMLIMIT = memlimit_prefix(_COMPILE_LIMIT_KB)
COMPILE_STACKLIMIT = stacklimit_prefix(_COMPILE_STACK_KB)
TEST_MEMLIMIT = memlimit_prefix(_TEST_LIMIT_KB)
LINK_MEMLIMIT = memlimit_prefix(_LINK_LIMIT_KB)

# Timeout prefixes: resolve + invoke (for single-command use)
COMPILE_TIMEOUT = timeout_prefix(_COMPILE_TIMEOUT_SECS)
LLC_TIMEOUT = timeout_prefix(_LLC_TIMEOUT_SECS)
LINK_TIMEOUT = timeout_prefix(_LINK_TIMEOUT_SECS)
TEST_TIMEOUT = timeout_prefix(_TEST_TIMEOUT_SECS)

# Timeout resolvers: resolve only (for || chains, retry loops, test scripts)
# After this snippet, use bare `$_VELA_TMOUT command args` at each call site.
COMPILE_TIMEOUT_RESOLVE = timeout_resolve(_COMPILE_TIMEOUT_SECS)
LLC_TIMEOUT_RESOLVE = timeout_resolve(_LLC_TIMEOUT_SECS)
LINK_TIMEOUT_RESOLVE = timeout_resolve(_LINK_TIMEOUT_SECS)
TEST_TIMEOUT_RESOLVE = timeout_resolve(_TEST_TIMEOUT_SECS)

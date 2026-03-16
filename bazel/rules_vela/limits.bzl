# Memory and resource limits for Vela build rules
#
# Prevents runaway compiler or test processes from consuming all system
# memory. Uses `ulimit -v` to set RLIMIT_AS (virtual address space limit).
# Exceeding the limit causes mmap/brk to return ENOMEM.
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
_COMPILE_LIMIT_KB = 8 * 1024 * 1024   # 8 GB for compiler actions
_TEST_LIMIT_KB = 4 * 1024 * 1024      # 4 GB for test binaries
_LINK_LIMIT_KB = 12 * 1024 * 1024     # 12 GB for linker (LLVM libs are large)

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

# Pre-built prefixes for common use cases
COMPILE_MEMLIMIT = memlimit_prefix(_COMPILE_LIMIT_KB)
TEST_MEMLIMIT = memlimit_prefix(_TEST_LIMIT_KB)
LINK_MEMLIMIT = memlimit_prefix(_LINK_LIMIT_KB)



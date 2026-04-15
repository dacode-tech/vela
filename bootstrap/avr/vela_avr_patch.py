#!/usr/bin/env python3
"""Vela IR → AVR IR patcher.

Transforms velac2's host-targeted (64-bit) LLVM IR into AVR-compatible IR.
This is a temporary bridge until velac2 gains native cross-compilation.
See docs/stage2/AVR_CROSS_COMPILATION.md for the elimination roadmap.

Key transformations:
  - Replace target triple with avr-atmel-none
  - Strip host-only declarations (printf, malloc, fork, etc.)
  - Rewrite i64 → i16 for pointers (AVR is 16-bit)
  - Rename __vela_user_main → main
  - Add addrspace(1) to all function definitions (AVR program space)
  - Replace println(i64) calls with println(ptr) calls
  - Keep string constants, adjust types
"""

import sys
import re


AVR_HEADER = '''\
; Patched for AVR bare-metal by vela_avr_patch.py
target datalayout = "e-P1-p:16:8-i8:8-i16:8-i32:8-i64:8-f32:8-f64:8-n8-a:8"
target triple = "avr-atmel-none"

; AVR runtime (provided by uart.ll)
declare void @println(ptr) addrspace(1)
declare void @print_i16(i16) addrspace(1)
declare void @uart_init() addrspace(1)

'''

# Host declarations to strip (not available on bare-metal)
STRIP_DECLARES = {
    'printf', 'puts', 'exit', 'malloc', 'free', 'strlen', 'memcpy',
    'memcmp', 'open', 'read', 'write', 'close', 'lseek', '_exit',
    'getcwd', 'getenv', 'pipe', 'fork', 'execvp', 'waitpid', 'dup2',
    'byte_at', 'slice', 'set', 'get', 'push', 'len',
    '__vela_string_concat', '__vela_string_from_ptr_len',
    '__vela_i64_to_string', '__vela_bool_to_string',
    'llvm.memset.p0.i64',
    'List.new', 'List.with_capacity', 'List.push', 'List.get',
    'List.__index', 'List.len',
    'Map.new', 'Map.set', 'Map.get', 'Map.contains', 'Map.len',
    'Pos.new', 'Token.new',
}


def should_strip_declare(line):
    """Check if a declare line should be stripped."""
    for name in STRIP_DECLARES:
        if f'@{name}(' in line or f'@{name} ' in line:
            return True
    # Strip all TokenKind.* declarations
    if '@TokenKind.' in line:
        return True
    return False


def patch_ir(input_text):
    """Transform host IR to AVR IR."""
    lines = input_text.split('\n')
    output = [AVR_HEADER]

    in_function = False
    current_func = None
    func_lines = []

    i = 0
    while i < len(lines):
        line = lines[i]

        # Skip target lines (replaced by header)
        if line.startswith('target '):
            i += 1
            continue

        # Skip host declarations
        if line.startswith('declare '):
            if should_strip_declare(line) or '@println' in line or '@print_i16' in line:
                i += 1
                continue

        # String constants: keep but fix types
        if line.startswith('@.str.') or line.startswith('@str.'):
            output.append(line)
            i += 1
            continue

        # Function definitions
        if line.startswith('define '):
            in_function = True
            func_lines = []
            # Rename __vela_user_main → main
            func_line = line.replace('@__vela_user_main', '@main')
            # Add addrspace(1) if not present
            if 'addrspace' not in func_line:
                func_line = func_line.replace(') {', ') addrspace(1) {', 1)
            # Rewrite return type for main: i64 → i16
            if '@main' in func_line:
                func_line = func_line.replace('define void @main', 'define i16 @main')
            func_lines.append(func_line)
            current_func = func_line
            i += 1
            continue

        if in_function:
            if line.strip() == '}':
                # End of function
                func_lines.append(line)
                in_function = False
                # Emit patched function
                patched = patch_function(func_lines, '@main' in (current_func or ''))
                output.extend(patched)
                output.append('')
                i += 1
                continue
            func_lines.append(line)
            i += 1
            continue

        # Pass through other lines (globals, etc.)
        if line.strip():
            output.append(line)
        i += 1

    return '\n'.join(output)


def patch_function(func_lines, is_main):
    """Patch a single function's body for AVR."""
    # First pass: build a map of ptrtoint results → original pointer regs
    # e.g., %r1003 = ptrtoint ptr %r1002 to i64 → ptr_origin[%r1003] = %r1002
    ptr_origin = {}
    for line in func_lines:
        m = re.search(r'(%r\d+)\s*=\s*ptrtoint\s+ptr\s+(%r\d+)\s+to\s+i64', line)
        if m:
            ptr_origin[m.group(1)] = m.group(2)

    result = []
    for line in func_lines:
        patched = line

        # Skip ptrtoint lines that feed into println (dead after rewrite)
        m = re.search(r'(%r\d+)\s*=\s*ptrtoint\s+ptr\s+(%r\d+)\s+to\s+i64', patched)
        if m and m.group(1) in ptr_origin:
            # Keep these as i16 versions in case other code uses them
            patched = patched.replace('to i64', 'to i16')
            patched = re.sub(r'\bi64\b', 'i16', patched)
            result.append(patched)
            continue

        # println calls: call i64 @println(i64 %rNNNN) → call addrspace(1) void @println(ptr %rORIG)
        m = re.search(r'(%r\d+)\s*=\s*call\s+i64\s+@println\(i64\s+(%r\d+)\)', patched)
        if m:
            reg_arg = m.group(2)
            # Resolve to original pointer if possible
            orig_ptr = ptr_origin.get(reg_arg, reg_arg)
            if orig_ptr != reg_arg:
                patched = f'  call addrspace(1) void @println(ptr {orig_ptr})'
            else:
                # Can't use inttoptr as constant expression with local SSA value;
                # emit a separate inttoptr instruction instead.
                patched = (
                    f'  %{reg_arg[1:]}_ptr = inttoptr i16 {reg_arg} to ptr\n'
                    f'  call addrspace(1) void @println(ptr %{reg_arg[1:]}_ptr)'
                )
            result.append(patched)
            continue

        # print_i16 calls: %rN = call i64 @print_i16(i64 %rM) → call void ...
        m = re.search(r'(%r\d+)\s*=\s*call\s+i64\s+@print_i16\(i64\s+(%r\d+)\)', patched)
        if m:
            reg_arg = m.group(2)
            patched = f'  call addrspace(1) void @print_i16(i16 {reg_arg})'
            result.append(patched)
            continue

        # uart_init calls
        patched = patched.replace('call i64 @uart_init()', 'call addrspace(1) void @uart_init()')

        # Replace i64 with i16 for local variables (AVR word size)
        patched = re.sub(r'\bi64\b', 'i16', patched)

        # Add addrspace(1) to all user function calls (AVR program space)
        patched = re.sub(
            r'\bcall (i\d+|void) @(?!llvm\.)',
            r'call addrspace(1) \1 @',
            patched,
        )

        # For main: change 'ret void' to 'ret i16 0' at end
        if is_main and patched.strip() == 'ret void':
            patched = '  ret i16 0'

        result.append(patched)

    return result


def main():
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <input.ll> <output.ll>", file=sys.stderr)
        sys.exit(1)

    with open(sys.argv[1]) as f:
        input_text = f.read()

    output = patch_ir(input_text)

    with open(sys.argv[2], 'w') as f:
        f.write(output)


if __name__ == '__main__':
    main()

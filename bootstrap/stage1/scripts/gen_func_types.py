#!/usr/bin/env python3
"""Extract function signatures from Vela source files and output a TSV of
funcName<TAB>llvmReturnType for cross-module type resolution.

Also generates accessor function types (__field_get_*, __field_set_*) and
struct allocator types (__alloc) for struct definitions."""

import re
import sys

VELA_TO_LLVM = {
    "i8": "i64", "u8": "i64", "byte": "i64",
    "i16": "i64", "u16": "i64",
    "i32": "i64", "u32": "i64",
    "i64": "i64", "u64": "i64",
    "f64": "i64",
    "bool": "i64",
    "string": "ptr",
    "void": "void",
}

def vela_type_to_llvm(t: str) -> str:
    t = t.strip()
    if t.startswith("&"):
        return "ptr"
    if t.startswith("List<") or t.startswith("Option<") or t.startswith("Result<"):
        return "i64"
    return VELA_TO_LLVM.get(t, "i64")

# Match fn declarations: optional pub, fn name(params) returnType
FN_RE = re.compile(
    r'^(?:pub\s+)?fn\s+(\w+)\s*(?:<[^>]*>)?\s*\([^)]*\)\s*(\S+)?'
)

# Match struct field declarations: name: Type
FIELD_RE = re.compile(
    r'^(?:pub\s+)?(\w+)\s*:\s*(\S+)'
)

def extract_funcs(filepath: str) -> tuple:
    """Return (funcs, struct_fields) where:
    - funcs: list of (funcName, llvmRetType)
    - struct_fields: dict of structName -> [(fieldName, llvmType)]"""
    funcs = []
    struct_fields = {}
    current_struct = None
    current_struct_is_struct = False  # True for struct, False for impl
    current_struct_fields = []
    brace_depth = 0
    in_block = False

    with open(filepath) as f:
        for line in f:
            stripped = line.strip()

            # Track struct/impl context for method mangling
            struct_match = re.match(r'^(?:pub\s+)?struct\s+(\w+)', stripped)
            impl_match = None
            if not struct_match:
                impl_match = re.match(r'^impl\s+(\w+)', stripped)
            m = struct_match or impl_match
            if m and '{' in stripped:
                if current_struct_is_struct and current_struct and current_struct_fields:
                    struct_fields[current_struct] = current_struct_fields
                current_struct = m.group(1)
                current_struct_is_struct = bool(struct_match)
                current_struct_fields = []
                in_block = True
                brace_depth = 1
                continue

            if in_block:
                brace_depth += stripped.count('{') - stripped.count('}')
                if brace_depth <= 0:
                    if current_struct_is_struct and current_struct and current_struct_fields:
                        struct_fields[current_struct] = current_struct_fields
                    in_block = False
                    current_struct = None
                    current_struct_is_struct = False
                    current_struct_fields = []
                    continue

            # Match struct field declarations (only at depth 1 in struct blocks)
            if in_block and current_struct_is_struct and brace_depth == 1:
                fm = FIELD_RE.match(stripped)
                if fm and not stripped.startswith("fn ") and not stripped.startswith("pub fn "):
                    field_name = fm.group(1)
                    field_type = fm.group(2)
                    llvm_type = vela_type_to_llvm(field_type)
                    current_struct_fields.append((field_name, llvm_type))

            # Match fn declarations
            m = FN_RE.match(stripped)
            if m:
                name = m.group(1)
                ret = m.group(2) if m.group(2) else "void"
                if ret == '{':
                    ret = "void"
                llvm_ret = vela_type_to_llvm(ret)
                if current_struct:
                    mangled = f"{current_struct}.{name}"
                else:
                    mangled = name
                funcs.append((mangled, llvm_ret))

    # Handle last struct if file ends without closing
    if current_struct_is_struct and current_struct and current_struct_fields:
        struct_fields[current_struct] = current_struct_fields

    return funcs, struct_fields


def main():
    all_funcs = {}
    all_struct_fields = {}
    for filepath in sys.argv[1:]:
        funcs, sfields = extract_funcs(filepath)
        for name, ret in funcs:
            all_funcs[name] = ret
        for sname, fields in sfields.items():
            if sname not in all_struct_fields:
                all_struct_fields[sname] = fields

    # Generate accessor function types from struct fields
    for sname, fields in all_struct_fields.items():
        # __alloc returns i64 (opaque pointer)
        all_funcs[f"{sname}.__alloc"] = "i64"
        for fname, ftype in fields:
            # Getter returns the field type
            all_funcs[f"{sname}.__field_get_{fname}"] = ftype
            # Setter returns void
            all_funcs[f"{sname}.__field_set_{fname}"] = "void"

    for name in sorted(all_funcs):
        print(f"{name}\t{all_funcs[name]}")


if __name__ == "__main__":
    main()

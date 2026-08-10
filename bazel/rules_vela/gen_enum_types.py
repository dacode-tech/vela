#!/usr/bin/env python3
"""Generate enum_registry.vl from all stage2 .vl source files.

Scans enum declarations for payload type mappings and generates a Vela
source file that pre-registers them in CodegenCtx. This enables correct
cross-module field access in match arm payloads during self-compilation.

TD-OPT-04: the registry also has to cover the *no-payload* variants of a
payload enum. `codegen_enum_decl` (codegen/decl_types.vl) emits **every**
variant of a payload enum as a ptr-returning constructor -- `ptr (word)` for
a payload-bearing variant, `ptr ()` for a bare one. Only listing the
payload-bearing variants left `Type.Void`, `Type.Error`,
`MirTermKind.Unreachable`, ... absent from the fn-type registry, so
`auto_declare_fn` fell back to `declare i64 @Type.Void()` against a real
`define weak ptr @Type.Void()`. Emitting all variants of a payload enum
makes `pre_register_payload_enum_types` register the true ctor signature.

Deliberately unchanged: which enums count as "payload enums". That is still
"has at least one variant whose payload is a single PascalCase type name
other than List/T". Widening it (e.g. to enums whose only payloads are
primitives, such as `MirConstKind`) would flip those enums from tag-only to
ptr-represented for every cross-module user, which is an ABI change, not a
declaration fix. See H-S2-009 for why that must not be done casually.

Usage:
    python3 bazel/rules_vela/gen_enum_types.py > bootstrap/stage2/src/codegen/enum_registry.vl
"""

import argparse
import glob
import os
import re
import sys

# `Foo(Bar)` where Bar is a single PascalCase token: a struct payload the
# registry can name. `List`/`T` are excluded because they are not concrete
# struct names (generic container / type parameter).
_NAMED_PAYLOAD = re.compile(r'\w+$')
_ENUM_HEADER = re.compile(r'\bpub\s+enum\s+(\w+)\s*(?:<[^>]*>)?\s*\{')
_BARE_VARIANT = re.compile(r'[A-Z]\w*$')
_PAYLOAD_VARIANT = re.compile(r'([A-Z]\w*)\((.+)\)$')


def _is_named_payload(payload):
    """True when `payload` is a concrete PascalCase struct name."""
    if not _NAMED_PAYLOAD.match(payload):
        return False
    return payload[0].isupper() and payload not in ('List', 'T')


def _enum_bodies(text):
    """Yield (enum_name, body) for each `pub enum` with a brace-balanced body.

    The previous `\\{([^}]*)\\}` regex silently truncated any body containing
    a nested brace, which is how variants added later went missing.
    """
    for m in _ENUM_HEADER.finditer(text):
        depth = 1
        i = m.end()
        while i < len(text) and depth > 0:
            if text[i] == '{':
                depth += 1
            elif text[i] == '}':
                depth -= 1
            i += 1
        if depth == 0:
            yield m.group(1), text[m.end():i - 1]


def _variants(body):
    """Yield (variant_name, payload_token) for an enum body.

    payload_token is '' for a bare variant. Only lines that are exactly a
    variant declaration are accepted, so method bodies (should an enum ever
    grow one) and comments cannot contribute spurious entries.
    """
    for raw in body.split('\n'):
        line = raw.split('//')[0].strip()
        if not line:
            continue
        # Vela enum variants are newline-separated, but tolerate a trailing
        # comma: the patterns below are `$`-anchored, so `Void,` would be
        # SILENTLY DROPPED -- the same silent-drop class as the `\{([^}]*)\}`
        # body matcher this function replaced. Currently 0 variants in the tree
        # use one; that is not a reason to depend on it.
        line = line.rstrip(',').strip()
        if not line:
            continue
        if _BARE_VARIANT.match(line):
            yield line, ''
            continue
        m = _PAYLOAD_VARIANT.match(line)
        if m:
            # A ctor takes at most one payload word; decl_types.vl resolves
            # vtypes[0] only, so mirror that here.
            yield m.group(1), m.group(2).split(',')[0].strip()


def extract_enum_payloads(root_dir):
    """Extract (enum_name, variant_name, payload_type) for all payload enums.

    Every variant of every payload enum is emitted, bare ones with an empty
    payload type. Enums with no named payload variant are skipped entirely --
    they are tag-only as far as codegen is concerned.
    """
    files = sorted(glob.glob(os.path.join(root_dir, '**/*.vl'), recursive=True))
    all_variants = []
    payload_enums = set()

    for f in files:
        # Skip generated files
        if 'enum_registry.vl' in f:
            continue
        with open(f) as fp:
            text = fp.read()

        for enum_name, body in _enum_bodies(text):
            for variant, payload in _variants(body):
                all_variants.append((enum_name, variant, payload))
                if payload and _is_named_payload(payload):
                    payload_enums.add(enum_name)

    return sorted(set(
        v for v in all_variants if v[0] in payload_enums
    )), payload_enums


def generate_vl(mappings):
    """Generate the Vela source file content."""
    lines = [
        '// enum_registry.vl — Cross-module enum payload type registry',
        '// AUTO-GENERATED by bazel/rules_vela/gen_enum_types.py',
        '// DO NOT EDIT — regenerate with:',
        '//   python3 bazel/rules_vela/gen_enum_types.py > bootstrap/stage2/src/codegen/enum_registry.vl',
        '',
        '// Pre-registers every variant of every payload enum so that',
        '// cross-module match arms resolve field access correctly AND',
        '// pre_register_payload_enum_types can register the true ctor',
        '// signature (`ptr (word)` / `ptr ()`) instead of letting',
        '// auto_declare_fn fall back to all-i64 (TD-OPT-04).',
        '// A bare variant is registered with an empty payload type; that is',
        '// what makes it a `ptr ()` ctor rather than a `ptr (word)` one.',
        '// Called from main.vl after CodegenCtx creation.',
        '',
        'pub fn register_all_enum_types(ctx: &mut CodegenCtx) void {',
    ]

    for enum_name, variant, payload in mappings:
        lines.append(f'    CodegenCtx.register_enum_payload(ctx, "{enum_name}", "{variant}", "{payload}")')

    lines.append('}')
    lines.append('')

    return '\n'.join(lines)


def main():
    # --root is required by the regeneration guard
    # (//bootstrap/stage2:enum_registry_regen_test): under Bazel runfiles the
    # `__file__`-relative default does not point at the source tree.
    ap = argparse.ArgumentParser(description='Generate enum_registry.vl')
    ap.add_argument('--root', default=None,
                    help='bootstrap/stage2/src directory to scan '
                         '(default: derived from this script\'s location)')
    args = ap.parse_args()

    root_dir = args.root
    if root_dir is None:
        root_dir = os.path.join(os.path.dirname(__file__), '..', '..',
                                'bootstrap', 'stage2', 'src')
    root_dir = os.path.normpath(root_dir)

    if not os.path.isdir(root_dir):
        print(f"Error: source directory not found: {root_dir}", file=sys.stderr)
        sys.exit(1)

    mappings, payload_enums = extract_enum_payloads(root_dir)
    print(generate_vl(mappings))
    bare = sum(1 for _, _, p in mappings if not p)
    print(
        f"// {len(mappings)} variant mappings across {len(payload_enums)} payload enums "
        f"({bare} no-payload)",
        file=sys.stderr,
    )


if __name__ == '__main__':
    main()

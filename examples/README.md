# Multi-Module Examples

These examples demonstrate `vela mod build` with path-override dependencies.
Each directory contains a complete multi-module project that can be built
using only the Vela compiler — no Bazel, no external build system.

## Examples

### `mod_simple/` — Single Path Dependency

```
app/ → mathlib/   (app depends on mathlib via path = "../mathlib")
```

The simplest case: one app depending on one library.

### `mod_transitive/` — Transitive Path Dependencies

```
app/ → weblib/ → codec/
```

Three-level chain. The app depends on weblib, which itself depends on codec.
The build system recursively resolves weblib's `vela.mod` to discover codec.

### `mod_diamond/` — Diamond Dependencies

```
app/ → lib_render/ → ui_core/
app/ → lib_layout/ → ui_core/
```

Both lib_render and lib_layout depend on ui_core. The build system
resolves ui_core once (deduplication via canonical path).

## Running

From any `app/` directory:

```sh
# Dry-run (shows build plan without compiling):
velac2 mod build --dry-run

# Build (compiles all units in dependency order):
velac2 mod build --velac /path/to/velac2
```

## How It Works

1. `vela.mod` declares dependencies with `path = "../<dep>"`
2. `vela mod build` reads the manifest, resolves path deps recursively
3. Each dep's `vela.mod` is read to get its `module_path` and own deps
4. Packages are discovered by walking each dep's `src/` tree
5. A topo-sorted build plan compiles deps before consumers
6. Each unit receives `--dep-meta` flags for upstream `.vlmeta` files

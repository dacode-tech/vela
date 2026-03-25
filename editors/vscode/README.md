# Vela Language — VS Code Extension

Syntax highlighting, LSP integration, and inline test support for the
[Vela programming language](https://github.com/user/vela).

## Features

- **Syntax Highlighting** — Full TextMate grammar for `.vl` files including
  string interpolation, raw strings, test blocks, and annotations
- **Language Server** — Connects to `vela lsp` for completions, hover,
  go-to-definition, and diagnostics
- **Inline Tests** — Run `test "..." { ... }` blocks via command palette

## Requirements

- [Vela compiler](https://github.com/user/vela) installed and on `$PATH`
  (or set `vela.lsp.path` in settings)
- VS Code 1.85+

## Settings

| Setting | Default | Description |
|---------|---------|-------------|
| `vela.lsp.enabled` | `true` | Enable the language server |
| `vela.lsp.path` | `"vela"` | Path to the Vela binary |
| `vela.lsp.args` | `["lsp"]` | Args to start LSP mode |
| `vela.lsp.trace` | `"off"` | Trace LSP communication |

## Commands

- **Vela: Restart Language Server** — Restart the LSP connection
- **Vela: Run Inline Tests** — Run tests in the active `.vl` file

## Development

```bash
cd editors/vscode
npm install
npm run compile
# Press F5 in VS Code to launch Extension Development Host
```

## Building VSIX

```bash
npm run package
# Produces vela-lang-0.1.0.vsix
```

## License

MIT OR Apache-2.0

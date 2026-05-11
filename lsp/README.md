# Fluxa LSP — Language Server Protocol

> **Status: planned**

The Fluxa LSP server will implement the Language Server Protocol,
enabling rich editor support for `.flx` files in any LSP-compatible editor
(VS Code, Neovim, Emacs, Zed, etc.).

## Planned features

| Feature | Source in runtime |
|---|---|
| go-to-definition | `resolved_offset` + `line` per AST node |
| hover (type info) | type annotations from resolver |
| diagnostics | lexer/parser/resolver errors |
| completion | Block methods, prst vars, stdlib imports |
| rename symbol | resolver scope table |
| document symbols | `fluxa dis` AST output |

## Architecture

```
Editor (LSP client)
    ↕ JSON-RPC over stdio
fluxa lsp          ← new CLI command
    ↕
Lexer → Parser → Resolver   (existing pipeline, reused)
```

`fluxa lsp` will start a long-running process, receive
`textDocument/*` notifications, re-parse on change, and
serve responses from the resolved AST.

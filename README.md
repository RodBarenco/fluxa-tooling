# fluxa-tooling

Developer tooling for the [Fluxa programming language](https://github.com/RodBarenco/fluxa-lang).

## Contents

```
fluxa-tooling/
├── highlighter/
│   ├── neovim/          ← Neovim syntax highlighting
│   └── vs-code/         ← VS Code extension (.vsix + source)
└── lsp/                 ← Language Server Protocol (coming soon)
```

---

## Syntax Highlighting

### VS Code

**Install from .vsix (manual):**

```bash
code --install-extension highlighter/vs-code/fluxa-lang-0.1.0.vsix
```

Supports: keywords, types, Block declarations, function declarations,
function calls, strings, comments, constants, operators.

**To publish to the Marketplace:**

```bash
npm install -g @vscode/vsce
cd highlighter/vs-code
vsce publish
```

Requires a registered publisher at marketplace.visualstudio.com.
Update `"publisher"` in `package.json` to match your account name.

---

### Neovim

**Manual install:**

```bash
# Copy to your Neovim config
cp highlighter/neovim/ftdetect/fluxa.vim ~/.config/nvim/ftdetect/
cp highlighter/neovim/syntax/fluxa.vim   ~/.config/nvim/syntax/
```

**Via lazy.nvim (once published):**

```lua
{
    "RodBarenco/fluxa-tooling",
    ft = "fluxa",
    config = function()
        vim.opt.rtp:append(vim.fn.stdpath("data") .. "/lazy/fluxa-tooling/highlighter/neovim")
    end
}
```

**Via vim-plug:**

```vim
Plug 'RodBarenco/fluxa-tooling'
" Add to rtp manually or use the ftdetect/syntax path
```

---

## LSP — Language Server Protocol

Coming in a future release. Planned features:

- `go-to-definition` — powered by the resolver's `resolved_offset`
- `hover` — type info from the AST node
- `diagnostics` — parse and resolve errors in real-time
- `completion` — Block methods, prst vars, stdlib functions

The Fluxa runtime already computes all information the LSP needs
(`resolved_offset`, `warm_local`, `line` per node, `fluxa dis` static
analysis). The LSP server will reuse these directly.

---

## Language

`.flx` files. See [fluxa-lang](https://github.com/RodBarenco/fluxa-lang)
for the language reference, spec, and runtime.

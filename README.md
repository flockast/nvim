# Neovim config

LazyVim-based config for frontend (Vue, React, SCSS) and backend (Node.js, Rust, PHP).
Formatting is **manual only**: nothing is rewritten when you save.

## Requirements

- Neovim >= 0.11.2
- git, ripgrep (`rg`), fd
- Node.js (for TypeScript/Vue/ESLint/Prettier language servers)
- Rust toolchain with `rust-analyzer` (`rustup component add rust-analyzer`)
- A Nerd Font in the terminal (icons)
- PHP is optional: `intelephense` works without it. Laravel LSP project indexing needs a
  PHP runtime (Herd/Valet/Sail/Docker are auto-detected); phpcs, Pint and PHPUnit are not included.

## Layout

```text
.
├── init.lua                  # starts lazy.nvim
├── lazyvim.json              # enabled LazyVim extras
├── stylua.toml
└── lua/
    ├── config/
    │   ├── lazy.lua          # bootstrap + lazy.nvim setup
    │   └── options.lua       # manual formatting, editor options
    └── plugins/
        ├── lsp/
        │   ├── init.lua      # imports web/php LSP files
        │   ├── web.lua       # TS/Vue/SCSS/CSS/HTML/Emmet/Stylelint
        │   └── php.lua       # Intelephense + Laravel LSP
        ├── formatting.lua    # rustfmt; Prettier comes from the extra
        ├── rust.lua          # rustaceanvim pinned for Neovim 0.11
        ├── treesitter.lua    # parsers, including Blade
        └── testing.lua       # Neotest: Vitest, Jest
```

## Common keys

Most keys are LazyVim defaults. The important ones:

| Key | Action |
|---|---|
| `<leader>cf` | Format buffer/selection (manual, even with autoformat off) |
| `:LazyFormat` | Same as `<leader>cf` |
| `:Format` | Short alias for `<leader>cf` |
| `<leader>uf` / `<leader>uF` | Toggle autoformat globally / per buffer (off by default) |
| `<leader>ca` | Code action |
| `<leader>cr` | Rename |
| `<leader>tt` | Run current test file (Neotest) |
| `<leader>tr` | Run nearest test |
| `<leader>ts` | Toggle test summary |
| `<leader>db` | Toggle breakpoint |
| `<leader>dc` | Start/continue debugger |
| `<leader>du` | Toggle debugger UI |
| `<leader>ff` | Find files |
| `<leader>sg` | Search project |
| `<leader>gg` | Lazygit |

## Formatting

Autoformat is disabled with `vim.g.autoformat = false` and ESLint fix-on-save is
disabled with `vim.g.lazyvim_eslint_auto_format = false`.

| Language | Formatter |
|---|---|
| JS/TS/TSX, Vue, SCSS, CSS, HTML, JSON, YAML | Prettier |
| Rust | rustfmt |
| PHP | Intelephense via LSP fallback |
| Blade | none (syntax only) |

## Tests and debugging

- Neotest adapters: Vitest, Jest, and Rust (via `rustaceanvim.neotest`, runs `cargo test`).
- DAP: `js-debug-adapter` for Node/React/Vue, `codelldb` for Rust.
- PHP/Pest tests and PHP DAP are not configured.

## Notes

- `blade` is a tier‑2 treesitter parser. If its build ever fails, remove it from
  `lua/plugins/treesitter.lua`; Blade files still open as `blade` with basic support.
- `rustaceanvim` is pinned to v8.0.5 because v9 requires Neovim 0.12. Remove the
  pin in `lua/plugins/rust.lua` after upgrading Neovim.
- Laravel LSP is installed from Mason and starts only when an `artisan` file is found.
  Without PHP it may only provide partial Laravel completion.
- To change the target PHP version for Intelephense, add
  `environment = { phpVersion = "8.4" }` to `intelephense.settings.intelephense`
  in `lua/plugins/lsp/php.lua`.
- To enable an extra, run `:LazyExtras` or edit `lazyvim.json`.

## Update

```sh
nvim --headless "+Lazy! sync" +qa
# inside Neovim:
:Lazy update
:TSUpdate
:Mason
```

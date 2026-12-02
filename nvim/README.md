# nvim

Neovim config based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) (MIT, see `LICENSE.md`), split into modules and managed with [lazy.nvim](https://github.com/folke/lazy.nvim). Requires Neovim 0.12+.

## Layout

| Path | Purpose |
| --- | --- |
| `init.lua` | Entry point: loads options, autocmds, keymaps, then lazy |
| `lua/config/options.lua` | Editor options |
| `lua/config/autocmds.lua` | Autocommands |
| `lua/config/lazy.lua` | Bootstraps lazy.nvim and imports `lua/plugins/*` |
| `lua/keymaps/` | Keymaps (`general.lua`, `copy-path.lua`) |
| `lua/plugins/` | One spec per plugin: telescope, lsp, completion, treesitter, formatting, colorscheme, gitsigns, mini, which-key, todo-comments, guess-indent, copy-path |
| `lua/kickstart/plugins/neo-tree.lua` | File tree, taken from kickstart |
| `lazy-lock.json` | Pinned plugin versions |

## Install

```sh
ln -s "$PWD" ~/.config/nvim
nvim   # lazy.nvim bootstraps itself and installs plugins on first start
```

Plugins, Mason packages and parsers live in `~/.local/share/nvim`, not in this repo.

Handy commands: `:Lazy` (plugin status/update), `:Mason` (LSP servers and tools), `:checkhealth`.

## Kickstart sync

Last synced with upstream kickstart `3338d39`. Upstream has since moved to `vim.pack` and a single `init.lua`, so updates are cherry-picked rather than merged.

# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Neovim configuration based on kickstart.nvim - a minimal, single-file starter configuration designed to be a teaching tool and starting point for personal customization. Unlike full Neovim distributions, this config emphasizes simplicity, documentation, and extensibility.

## Code Formatting

### Lua Formatting with StyLua

All Lua code must be formatted with StyLua according to `.stylua.toml`:
- 2 spaces indentation
- Unix line endings
- Single quotes preferred (auto)
- No call parentheses
- 160 character column width

**Format command:**
```bash
stylua .
```

**Check formatting (what CI runs):**
```bash
stylua --check .
```

## Architecture

### Plugin Manager: lazy.nvim

The configuration uses [lazy.nvim](https://github.com/folke/lazy.nvim) for plugin management. It auto-installs on first launch and supports lazy-loading plugins.

**Manage plugins:**
- `:Lazy` - Open plugin manager UI
- `:Lazy update` - Update all plugins
- `?` in Lazy UI - Show help

### Configuration Structure

1. **`init.lua`** (main entry point):
   - Sources `core.set` (settings) and `core.remap` (keymaps)
   - Bootstraps lazy.nvim
   - Defines plugin specifications inline
   - Configures LSP, completion, formatting, and core plugins

2. **`lua/core/`**:
   - `set.lua` - Neovim options (leader key, indentation, UI settings)
   - `remap.lua` - Basic keymaps (window navigation, diagnostics)

3. **`lua/plugins/`**:
   - `mini-files.lua` - File explorer plugin configuration (mini.files)
   - Additional custom plugins can be added here

4. **`lua/kickstart/`**:
   - Optional example plugins (debug, autopairs, lint, etc.) that can be uncommented in `init.lua`

### Key Plugin Systems

**LSP (Language Server Protocol):**
- Managed via `nvim-lspconfig` + `mason.nvim`
- LSP servers auto-installed via `mason-tool-installer`
- Configured in `init.lua` starting around line 276
- Currently configured: `lua_ls` (Lua language server)

**Python LSP - ty (Recommended):**
- Use [ty](https://astral.sh/blog/ty) by Astral - extremely fast Python type checker and language server written in Rust
- 10-60x faster than mypy/Pyright for type checking
- Advanced type system with intersection types, superior type narrowing, and reachability analysis
- Best-in-class diagnostics inspired by Rust compiler errors
- Install: `uv tool install ty@latest` (requires uv)
- Add to LSP config in `init.lua` servers table:
  ```lua
  ty = {},  -- Python type checker (via ty LSP)
  ```
- Note: ty is currently in Beta but production-ready for most use cases

**Completion:**
- Uses `blink.cmp` (not nvim-cmp)
- Integrated with `LuaSnip` for snippets
- Default keymap preset: `<c-y>` to accept, `<c-space>` to open/docs, `<c-n>/<c-p>` to navigate

**Formatting:**
- `conform.nvim` handles formatting
- Format on save enabled (except for C/C++)
- Manual format: `<leader>f`
- StyLua configured for Lua files

**Fuzzy Finding:**
- `telescope.nvim` for fuzzy finding files, grep, LSP symbols, etc.
- Extensions: `telescope-fzf-native`, `telescope-ui-select`

**File Explorer:**
- `mini.files` for lightweight file system navigation
- Toggle with `<leader>e` (at current file location) or `<leader>E` (at project root)
- Navigate with `hjkl`, open files with `l/L`, close with `q`

**Git Integration:**
- `gitsigns.nvim` adds git signs in gutter

**Syntax Highlighting:**
- `nvim-treesitter` with auto-install enabled
- Languages: bash, c, diff, html, lua, markdown, vim, and auto-installs others as needed

### Leader Key Configuration

Leader is `<space>`. Key groups:
- `<leader>s` - Search (Telescope)
- `<leader>t` - Toggle
- `<leader>h` - Git hunks
- `<leader>f` - Format buffer

### Important Behavioral Notes

1. **Single-file philosophy**: The original kickstart design uses a single `init.lua`. This config maintains that approach while modularizing settings into `core/` and `plugins/`.

2. **Auto-installation**: First launch will auto-install lazy.nvim and all plugins. Mason will auto-install configured LSP servers and tools.

3. **Transparency**: Custom colorscheme setup with transparent background (monokai-pro octagon filter).

4. **Format on save**: Automatically formats files on save using conform.nvim (fallback to LSP formatter if no formatter configured).

5. **LSP keymaps**: LSP mappings use the `gr` prefix (e.g., `grn` rename, `grd` definition, `grr` references) set up in the `LspAttach` autocmd.

## Development Commands

### Mason (LSP/Tool Management)
```vim
:Mason          " Open Mason UI to install/manage LSP servers and tools
:MasonUpdate    " Update Mason itself
```

To add a new LSP server:
1. Add it to the `servers` table in `init.lua` (around line 470)
2. Add to `ensure_installed` if needed
3. Restart Neovim or run `:Lazy reload nvim-lspconfig`

### Treesitter
```vim
:TSUpdate       " Update all installed parsers
:TSInstall <lang>  " Install parser for a specific language
```

### Health Check
```vim
:checkhealth    " Check Neovim health and plugin status
```

## Adding New Plugins

Add plugin specs to the `require('lazy').setup({ ... })` table in `init.lua`:

```lua
{
  'author/plugin-name',
  dependencies = { 'other/plugin' },
  opts = { },  -- Calls setup() automatically
  -- OR
  config = function()
    require('plugin-name').setup({ ... })
  end,
}
```

Alternatively, create a new file in `lua/plugins/` and require it in the lazy.setup call.

## External Dependencies

Required tools (see README.md for installation):
- `git`, `make`, `unzip`, C compiler (`gcc`)
- `ripgrep` (for Telescope grep)
- `fd-find` (optional, for better file finding)
- Clipboard tool (xclip/xsel/win32yank depending on platform)
- Nerd Font (optional but recommended, enabled via `vim.g.have_nerd_font`)

For Python development:
- `uv` - Astral's Python package manager (for installing ty and other tools)
- `ty` - Python LSP server: `uv tool install ty@latest`

## CI/CD

GitHub Actions workflow (`.github/workflows/stylua.yml`) runs on pull requests to check Lua formatting with StyLua.

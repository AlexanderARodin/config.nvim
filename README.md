# config.nvim (feat. Gemini)


Modular, lightweight Neovim (`v0.10.4+`) configuration with lazy-loaded Rust tooling, Git diff review workflow, Vifm integration, and OpenCode popup support.

## Directory Structure

```text
~/.config/nvim/
├── init.lua                    # Entry point: sets <Space> leader & loads modules
├── README.md                   # Configuration overview, dependencies & cheatsheet
├── lua/
│   ├── config/
│   │   ├── options.lua         # Editor options, undofile, autoread & diagnostic signs
│   │   ├── keymaps.lua         # Core keybindings, jk escape, splits, README & OpenCode popup
│   │   ├── autocmds.lua        # Yank highlight & external file change sync (checktime)
│   │   └── lazy.lua            # Plugin manager (lazy.nvim) bootstrap
│   └── plugins/
│       ├── gitsigns.lua        # Git hunk markers, inline diff preview & stage/reset
│       ├── fzf.lua             # Fuzzy file finder, live grep & live keymaps search
│       ├── vifm.lua            # Vifm file manager integration
│       ├── treesitter.lua      # Syntax highlighting & indentation (Rust, Lua, TOML, Bash)
│       ├── completion.lua      # Fast completion engine (blink.cmp)
│       └── rust.lua            # rustaceanvim, fidget.nvim & crates.nvim (Rust/Cargo only)
└── after/
    └── ftplugin/
        └── rust.lua            # Buffer-local Rust keymaps, cargo runners & format-on-save
```

## Installation

```shell
git clone https://github.com ~/.config/nvim --depth 1
```

or via SSH:

```shell
git clone git@github.com:AlexanderARodin/config.nvim.git ~/.config/nvim --depth 1
```

## System Dependencies

### Core CLI tools (Debian / Ubuntu)
Required for `fzf-lua`, `nvim-treesitter` parser compilation, and file navigation:

```shell
sudo apt update && sudo apt install -y fzf ripgrep fd-find build-essential vifm
```

### Rust toolchain
Required for `rustaceanvim` (`rust-analyzer`) and auto-formatting (`rustfmt`):

```shell
rustup component add rust-analyzer rustfmt clippy
```

### OpenCode (optional AI assistant)
Ensure `opencode` is installed and available in `$PATH`.

---

## Keybindings Cheatsheet (`<Leader>` = `<Space>`)

### General & Navigation

| Key | Mode | Action |
| :--- | :--- | :--- |
| `jk` | Insert | Exit Insert mode (`<Esc>`) |
| `<Esc>` | Normal | Clear search highlights |
| `<Space>w` | Normal | Save file |
| `<Space>q` | Normal | Quit window |
| `<Space>?` | Normal | Open this `README.md` in a split |
| `<C-h/j/k/l>` | Normal | Move between splits |
| `<S-h>` / `<S-l>` | Normal | Previous / Next buffer |
| `<` / `>` | Visual | Indent left / right without losing selection |

### Search & Files (`fzf-lua` & `Vifm`)

| Key | Action |
| :--- | :--- |
| `<Space>ff` | Find files in project |
| `<Space>fg` | Live grep across project |
| `<Space>fb` | Switch open buffers |
| `<Space>fr` | Recent files |
| `<Space>fk` | Search all active keymaps (live cheatsheet) |
| `<Space>fh` | Search Neovim help tags |
| `<Space>e` | Open Vifm in current window |
| `<Space>v` | Open Vifm in vertical split |

### Git & OpenCode Review (`gitsigns.nvim`)

| Key | Action |
| :--- | :--- |
| `<Space>oc` | Toggle floating OpenCode terminal (`Prefix + o` in Tmux) |
| `]c` / `[c` | Jump to next / previous Git hunk |
| `<Space>hp` | Preview Git hunk diff inline |
| `<Space>hs` | Stage (accept) Git hunk |
| `<Space>hr` | Reset (revert) Git hunk |
| `<Space>hb` | Show Git blame for current line |

### Rust (`after/ftplugin/rust.lua`, `.rs` buffers only)

| Key | Action |
| :--- | :--- |
| `K` | Show hover docs / type info / actions |
| `gd` | Go to definition (`<C-o>` to jump back) |
| `gr` | Find references |
| `<Space>ca` | Code actions (quick fix / auto-import) |
| `<Space>em` | Expand macro recursively |
| `<Space>ee` | Explain compiler error |
| `<Space>t` | Run `cargo test -- --show-output` in split |
| `<Space>c` | Run `cargo check` in split |

---

## OpenCode Review Workflow
1. Commit or `git add` your own work before prompting OpenCode so `gitsigns` highlights only AI changes.
2. Open OpenCode (`<Space>oc` in Neovim or `Prefix + o` in Tmux) and apply edits.
3. Close/hide OpenCode — Neovim auto-reloads modified buffers (`autoread` + `checktime`).
4. Review changes with `]c` / `[c` + `<Space>hp`, accept with `<Space>hs`, or revert with `<Space>hr`.


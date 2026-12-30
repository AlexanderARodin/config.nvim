# config.nvim (feat. Gemini)


Modular, lightweight Neovim (`v0.10.4+`) configuration with lazy-loaded Rust tooling, Git diff review workflow, Vifm integration, and OpenCode popup support.

## Directory Structure

```text
~/.config/nvim/
├── init.lua                    # Entry point: sets <Space> leader & loads modules
├── README.md                   # Configuration overview, dependencies & cheatsheet
├── lua/
│   ├── config/
│   │   ├── options.lua         # Editor options, statusline, undofile, autoread & diagnostic signs
│   │   ├── keymaps.lua         # Core keybindings, jk escape & OpenCode popup
│   │   ├── autocmds.lua        # Yank/delete/change highlight & external file change sync
│   │   └── lazy.lua            # Plugin manager (lazy.nvim) bootstrap
│   └── plugins/
│       ├── init.lua            # Placeholder for Lazy's plugins import
│       ├── gitsigns.lua        # Git hunk markers, inline diff preview & stage/reset
│       ├── fzf.lua             # Fuzzy file finder, live grep & live keymaps search
│       ├── vifm.lua            # Vifm file manager integration
│       ├── treesitter.lua      # Tree-sitter syntax highlighting
│       ├── completion.lua      # Fast completion engine (blink.cmp)
│       ├── fidget.lua          # General LSP progress notifications
│       └── rust.lua            # rustaceanvim & crates.nvim (Rust/Cargo only)
└── after/
    └── ftplugin/
        └── rust.lua            # Buffer-local Rust keymaps, cargo runners & format-on-save
```

## Installation

```shell
git clone --depth 1 https://github.com/AlexanderARodin/config.nvim ~/.config/nvim
```

or via SSH:

```shell
git clone --depth 1 git@github.com:AlexanderARodin/config.nvim.git ~/.config/nvim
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

## Keybindings Cheatsheet (`<Leader>` and `<LocalLeader>` = `<Space>`)

### General & Navigation

| Key | Mode | Action |
| :--- | :--- | :--- |
| `jk` | Insert | Exit Insert mode (`<Esc>`) |
| `<Esc>` | Normal | Clear search highlights |
| `<` / `>` | Visual | Indent left / right without losing selection |
| `ZZ` | Normal | Save file and close window (built-in) |
| `ZQ` | Normal | Close window without saving (built-in) |
| `<C-w>h/j/k/l` | Normal | Move between splits (built-in) |
| `:bnext` / `:bprevious` | Normal | Next / previous buffer |
| `<C-^>` | Normal | Switch to alternate buffer |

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

### Git & OpenCode Review (`gitsigns.nvim` & OpenCode popup)

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<Space>oc` | Normal, Terminal | Toggle floating OpenCode terminal |
| `]c` / `[c` | Normal | Jump to next / previous Git hunk |
| `<Space>hp` | Normal | Preview Git hunk diff inline |
| `<Space>hs` | Normal | Stage (accept) Git hunk |
| `<Space>hr` | Normal | Reset (revert) Git hunk |
| `<Space>hb` | Normal | Show Git blame for current line |

### Completion (`blink.cmp`, Insert & Command-line modes)

Completion menu opens automatically as you type. Menu items come from LSP
(Rust, `Cargo.toml`), the current buffer, and file paths — other languages
need an LSP server configured to get semantic completion.

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<Tab>` | Insert | Accept completion / jump to next snippet placeholder (normal Tab when nothing to do) |
| `<S-Tab>` | Insert | Jump to previous snippet placeholder |
| `<C-n>` / `<C-p>` | Insert | Select next / previous item |
| `<C-y>` | Insert | Accept selected item (or first item if none selected) |
| `<C-e>` | Insert | Cancel / close menu |
| `<C-Space>` | Insert | Open menu / show docs / hide |
| `<C-b>` / `<C-f>` | Insert | Scroll docs popup up / down |
| `<C-k>` | Insert | Toggle signature help |
| `<Tab>` / `<S-Tab>` | Command | Cycle command-line completions |
| `<C-y>` / `<C-e>` | Command | Accept / cancel command-line completion |

### Rust (`after/ftplugin/rust.lua`, `.rs` buffers only)

| Key | Action |
| :--- | :--- |
| `K` | Show hover docs / type info / actions |
| `gd` | Go to definition (`<C-o>` to jump back) |
| `gr` | Find references |
| `<Space>ca` | Code actions (quick fix / auto-import) |
| `<Space>em` | Expand macro recursively |
| `<Space>ee` | Explain compiler error |
| `<LocalLeader>t` | Run `cargo test -- --show-output` in split |
| `<LocalLeader>c` | Run `cargo check` in split |

---

## OpenCode Review Workflow
1. Commit or `git add` your own work before prompting OpenCode so `gitsigns` highlights only AI changes.
2. Open OpenCode (`<Space>oc` in Neovim) and apply edits.
3. Close or hide the OpenCode float. Unmodified buffers reload automatically through `autoread` and `checktime`; buffers with local edits are checked on focus or buffer entry and prompt for action.
4. Review changes with `]c` / `[c` + `<Space>hp`, accept with `<Space>hs`, or revert with `<Space>hr`.

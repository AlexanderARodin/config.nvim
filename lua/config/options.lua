local opt = vim.opt

-- Statusline mode indicator
local mode_labels = {
    n = "NORMAL",
    i = "INSERT",
    v = "VISUAL",
    V = "V-LINE",
    ["\22"] = "V-BLOCK",
    c = "COMMAND",
    t = "TERMINAL",
    R = "REPLACE",
    s = "SELECT",
    S = "S-LINE",
}
function _G.UserStatuslineMode()
    local mode = vim.api.nvim_get_mode().mode
    return mode_labels[mode] or mode_labels[mode:sub(1, 1)] or mode:upper()
end
opt.showmode = false         -- Mode is shown in the statusline
opt.statusline = " %{v:lua.UserStatuslineMode()} | %<%f%m%r%h%w | %y | %l:%c "


-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation defaults (matching system Vim configuration)
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = false
opt.smartindent = false
opt.autoindent = false

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

-- UI & layout (optimized for compact screens)
opt.signcolumn = "yes"       -- Keep sign column always visible to prevent text shifting
opt.wrap = false             -- Disable line wrapping
opt.scrolloff = 5            -- Minimal number of screen lines to keep above/below cursor
opt.termguicolors = true     -- Enable 24-bit RGB colors
opt.showmode = false         -- Don't show mode in command line (statusline handles it)

-- Splits
opt.splitright = true        -- Vertical splits open to the right
opt.splitbelow = true        -- Horizontal splits open below

-- Files, history & external sync
opt.swapfile = false         -- Disable swap files
opt.undofile = true          -- Persistent undo history across sessions
opt.clipboard = "unnamedplus"-- Sync with system clipboard
opt.autoread = true          -- Reload files changed outside Neovim (crucial for OpenCode/git)
opt.updatetime = 250         -- Faster CursorHold trigger (ms) for diagnostics & git signs


-- Key-code timeouts (fast <Esc> in terminal/tmux, comfortable leader/jk sequence)
opt.timeoutlen = 400
opt.ttimeoutlen = 10

-- Visualize whitespace and horizontal overflow (useful with wrap = false)
opt.list = true
opt.listchars = {
    tab = "» ",
    trail = "·",
    nbsp = "␣",
    extends = "▶",
    precedes = "◀",
}

-- Visual guides (cursor crosshair and line length ruler)
opt.cursorline = true
opt.cursorcolumn = true
opt.colorcolumn = "80"


-- Diagnostic signs (clean ASCII/Unicode symbols without Nerd Font dependency)
vim.diagnostic.config({
    virtual_text = true,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "E",
            [vim.diagnostic.severity.WARN] = "W",
            [vim.diagnostic.severity.HINT] = "H",
            [vim.diagnostic.severity.INFO] = "I",
        },
    },
})


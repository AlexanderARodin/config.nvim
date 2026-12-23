local map = vim.keymap.set

-- Fast exit from Insert mode
map("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- Clear search highlights on <Esc>
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Quick save and quit
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit window" })

-- Split navigation (Ctrl + h/j/k/l)
map("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower split" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper split" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })

-- Buffer navigation
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })

-- Stay in visual mode when indenting
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })


--
--
-- Toggle floating OpenCode terminal inside Neovim (<leader>oc)
local opencode_buf = nil
local opencode_win = nil

map("n", "<leader>oc", function()
    if opencode_win and vim.api.nvim_win_is_valid(opencode_win) then
        vim.api.nvim_win_close(opencode_win, true)
        opencode_win = nil
        return
    end

    if not opencode_buf or not vim.api.nvim_buf_is_valid(opencode_buf) then
        opencode_buf = vim.api.nvim_create_buf(false, true)
    end

    local width = math.floor(vim.o.columns * 0.85)
    local height = math.floor(vim.o.lines * 0.85)
    opencode_win = vim.api.nvim_open_win(opencode_buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
        style = "minimal",
        border = "rounded",
    })

    if vim.bo[opencode_buf].buftype ~= "terminal" then
        vim.fn.termopen("opencode")
    end
    vim.cmd("startinsert")
end, { desc = "Toggle floating OpenCode" })


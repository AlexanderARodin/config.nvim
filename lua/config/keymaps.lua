local map = vim.keymap.set

-- Fast exit from Insert mode
map("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- Clear search highlights on <Esc>
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Stay in visual mode when indenting
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })


-- Toggle floating OpenCode terminal inside Neovim (<leader>oc)
local opencode_buf
local opencode_win
local opencode_job

local function opencode_running()
    return opencode_job ~= nil
        and opencode_job > 0
        and vim.fn.jobwait({ opencode_job }, 0)[1] == -1
end

local function toggle_opencode()
    if opencode_win and vim.api.nvim_win_is_valid(opencode_win) then
        vim.api.nvim_win_close(opencode_win, true)
        opencode_win = nil
        return
    end

    if opencode_buf
        and vim.api.nvim_buf_is_valid(opencode_buf)
        and not opencode_running()
    then
        vim.api.nvim_buf_delete(opencode_buf, { force = true })
        opencode_buf = nil
        opencode_job = nil
    end

    if not opencode_buf or not vim.api.nvim_buf_is_valid(opencode_buf) then
        if vim.fn.executable("opencode") ~= 1 then
            vim.notify("opencode is not in PATH", vim.log.levels.ERROR)
            return
        end
        opencode_buf = vim.api.nvim_create_buf(false, true)
    end

    local usable_height = vim.o.lines - vim.o.cmdheight
    local width = math.max(
        1,
        math.min(vim.o.columns - 4, math.floor(vim.o.columns * 0.85) - 2)
    )
    local height = math.max(
        1,
        math.min(usable_height - 4, math.floor(usable_height * 0.85) - 2)
    )
    local row = math.max(0, math.floor((usable_height - height - 2) / 2))
    local col = math.max(0, math.floor((vim.o.columns - width - 2) / 2))

    opencode_win = vim.api.nvim_open_win(opencode_buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
    })

    if not opencode_running() then
        opencode_job = vim.fn.termopen("opencode")
    end
    vim.cmd("startinsert")
end

map({ "n", "t" }, "<leader>oc", toggle_opencode, {
    desc = "Toggle floating OpenCode",
})


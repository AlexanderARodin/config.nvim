local augroup = vim.api.nvim_create_augroup("UserBaseAutocmds", { clear = true })

-- Briefly highlight yanked text for visual feedback
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,
    callback = function()
        vim.highlight.on_yank({ timeout = 150 })
    end,
})

-- Check if file was modified outside Neovim when regaining focus or switching buffers
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
    group = augroup,
    command = "checktime",
})


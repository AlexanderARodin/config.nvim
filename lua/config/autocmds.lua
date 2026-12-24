local augroup = vim.api.nvim_create_augroup("UserBaseAutocmds", { clear = true })

-- Briefly highlight yanked, deleted, or changed text for visual feedback
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,
    callback = function()
        vim.highlight.on_yank({ timeout = 150 })
    end,
})


-- Always check when regaining focus or switching buffers
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
    group = augroup,
    command = "checktime",
})
-- While idle, only check buffers without local modifications
vim.api.nvim_create_autocmd("CursorHold", {
    group = augroup,
    callback = function()
        if not vim.bo.modified then
            vim.cmd("checktime")
        end
    end,
})

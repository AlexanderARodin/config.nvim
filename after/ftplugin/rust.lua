local bufnr = vim.api.nvim_get_current_buf()

local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
end

-- Use 100-column ruler matching standard rustfmt max_width
vim.opt_local.colorcolumn = "100"

-- LSP & Rustaceanvim actions
map("n", "K", "<cmd>RustLsp hover actions<CR>", "Rust hover actions / docs")
map("n", "gd", vim.lsp.buf.definition, "Go to definition")
map("n", "gr", vim.lsp.buf.references, "Find references")
map("n", "<leader>ca", "<cmd>RustLsp codeAction<CR>", "Rust code actions (quick fix)")
map("n", "<leader>em", "<cmd>RustLsp expandMacro<CR>", "Expand macro recursively")
map("n", "<leader>ee", "<cmd>RustLsp explainError<CR>", "Explain compiler error")

-- Quick cargo runs in a split terminal (replacing old <C-y> / <C-l> bindings)
map("n", "<localleader>t", "<cmd>split | terminal cargo test -- --show-output<CR>", "Run cargo test")
map("n", "<localleader>c", "<cmd>split | terminal cargo check<CR>", "Run cargo check")

-- Format on save via LSP (rustfmt)
vim.api.nvim_create_autocmd("BufWritePre", {
    buffer = bufnr,
    callback = function()
        if next(vim.lsp.get_clients({ bufnr = bufnr })) then
            vim.lsp.buf.format({ async = false })
        end
    end,
})

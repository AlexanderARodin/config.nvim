return {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    keys = {
        { "<leader>ff", "<cmd>FzfLua files<CR>", desc = "Find files" },
        { "<leader>fg", "<cmd>FzfLua live_grep<CR>", desc = "Search text in project (grep)" },
        { "<leader>fb", "<cmd>FzfLua buffers<CR>", desc = "Switch open buffers" },
        { "<leader>fr", "<cmd>FzfLua oldfiles<CR>", desc = "Recent files" },
        { "<leader>fk", "<cmd>FzfLua keymaps<CR>", desc = "Find keymaps (cheatsheet)" },
        { "<leader>fh", "<cmd>FzfLua help_tags<CR>", desc = "Search Neovim help" },
    },
    opts = {
        winopts = {
            -- Compact layout suited for smaller screens
            height = 0.85,
            width = 0.90,
            preview = {
                layout = "vertical",
                vertical = "down:45%",
            },
        },
        files = {
            -- Prevent symlink path mismatch (/home/coder vs /home/.userData/...)
            cwd_prompt = false,
            follow = true,
        },
    },
}


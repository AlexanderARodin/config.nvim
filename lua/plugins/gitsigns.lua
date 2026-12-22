return {
    "lewis6991/gitsigns.nvim",
    tag = "v0.9.0", -- Compatible with Neovim 0.10.x
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        on_attach = function(bufnr)
            local gs = require("gitsigns")

            local function map(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
            end

            -- Navigate between hunks
            map("n", "]c", function()
                if vim.wo.diff then
                    vim.cmd.normal({ "]c", bang = true })
                else
                    gs.nav_hunk("next")
                end
            end, "Next Git hunk")

            map("n", "[c", function()
                if vim.wo.diff then
                    vim.cmd.normal({ "[c", bang = true })
                else
                    gs.nav_hunk("prev")
                end
            end, "Previous Git hunk")

            -- Inspect, stage, or revert changes (great for reviewing OpenCode edits)
            map("n", "<leader>hp", gs.preview_hunk, "Preview Git hunk")
            map("n", "<leader>hs", gs.stage_hunk, "Stage Git hunk")
            map("n", "<leader>hr", gs.reset_hunk, "Reset Git hunk")
            map("n", "<leader>hb", function()
                gs.blame_line({ full = true })
            end, "Blame line")
        end,
    },
}


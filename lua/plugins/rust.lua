return {
    -- Progress indicator for rust-analyzer indexing/checking
    {
        "j-hui/fidget.nvim",
        ft = { "rust" },
        opts = {},
    },

    -- Core Rust integration (manages rust-analyzer automatically)
    {
        "mrcjkb/rustaceanvim",
        version = "^5", -- Compatible with Neovim 0.10.x
        ft = { "rust" },
        init = function()
            vim.g.rustaceanvim = {
                server = {
                    default_settings = {
                        ["rust-analyzer"] = {
                            cargo = {
                                allFeatures = true,
                            },
                            check = {
                                command = "clippy",
                            },
                        },
                    },
                },
            }
        end,
    },

    -- Crate version hints & completion inside Cargo.toml
    {
        "saecki/crates.nvim",
        event = { "BufRead Cargo.toml" },
        opts = {
            lsp = {
                enabled = true,
                actions = true,
                completion = true,
                hover = true,
            },
        },
    },
}


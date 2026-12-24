return {
    "nvim-treesitter/nvim-treesitter",
    branch = "master", -- Required for Neovim 0.10.x compatibility
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
        require("nvim-treesitter.configs").setup({
            -- Automatically install parsers for core languages
            ensure_installed = {
                "lua",
                "vim",
                "vimdoc",
                "rust",
                "toml",
                "bash",
                "markdown",
                "markdown_inline",
                "json",
                "yaml",
            },
            auto_install = true,
            highlight = {
                enable = true,
            },
            indent = {
                enable = false,
            },
        })
    end,
}


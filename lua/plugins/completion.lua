return {
    "saghen/blink.cmp",
    version = "0.*", -- Stable v0.x release compatible with Neovim 0.10.4
    event = { "InsertEnter", "CmdlineEnter" },
    opts = {
        -- 'default' preset: <C-y> to accept, <C-n>/<C-p> to navigate, <C-space> to open
        keymap = { preset = "default" },
        appearance = {
            use_nvim_cmp_as_default = true,
            nerd_font_variant = "mono",
        },
        sources = {
            default = { "lsp", "path", "buffer" },
        },
        completion = {
            list = { selection = { preselect = false } },
        },
    },
}


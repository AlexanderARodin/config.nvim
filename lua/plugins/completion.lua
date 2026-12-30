return {
    "saghen/blink.cmp",
    version = "0.*", -- Stable v0.x release compatible with Neovim 0.10.4
    event = { "InsertEnter", "CmdlineEnter" },
    opts = {
        -- 'super-tab' preset: <Tab> accepts completion (or jumps snippets) and
        -- falls back to normal Tab; <C-n>/<C-p> navigate, <C-y> accept, <C-space> open
        keymap = { preset = "super-tab" },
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


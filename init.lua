-- Set <Space> as the leader key (must happen before plugins/keymaps are loaded)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load core configuration modules
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Load plugin manager
require("config.lazy")

-- Set default colorscheme (built-in: koehler, zaibatsu, habamax, retrobox)
--
-- TODO: needs to select later
-- vim.cmd.colorscheme("koehler")
-- vim.cmd.colorscheme("zaibatsu")


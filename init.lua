-- Set leaders before local mappings or plugins
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Nvim already searches within ./lua/ so this finds our config
require("config")

-- Load plugin manager
require("config.lazy")

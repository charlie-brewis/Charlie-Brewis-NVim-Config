-- Bootstrap lazy.nvim

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.ub or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"

    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath,
    })

    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
        }, true, {})

        os.exit(1)
    end
end

vim.opt.rtp:prepend(lazypath)


-- Setup lazy.nvim
require("lazy").setup({

    spec = {
        { import = "plugins" },
    },

    rocks = {
        enabled = true,
        hererocks = true,  -- makes lazy use its own luarocks environment. No system dependency
    },

    -- Default colourscheme if none is installed
    install = {
        colorscheme = { "habamax" },
    },

    -- Automatically check for plugin updates
    checker = {
        enabled = true,
    },
})

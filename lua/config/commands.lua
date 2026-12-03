-- This is for my own commands (not autocommands)

-- Reload the config
vim.api.nvim_create_user_command("ReloadConfig", function()
    for name, _ in pairs(package.loaded) do
        if name:match("^config") then
            package.loaded[name] = nil
        end
    end

    dofile(vim.fn.stdpath("config") .. "/init.lua")
    vim.notify("Configuration reloaded")
end, {
    desc = "Reload Neovim Configuration"
})

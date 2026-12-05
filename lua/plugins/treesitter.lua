local languages = require("config.languages")

-- Build a list of tree-sitter parser names from languages
local parsers = {}
for _, language in pairs(languages) do
    if language.treesitter then
        table.insert(parsers, language.treesitter)
    end
end

return {
    {
        "nvim-treesitter/nvim-treesitter",

        branch = "main",
        lazy = false,
        build = ":TSUpdate",

        config = function()
            require("nvim-treesitter").setup({})

            -- Install the configured parsers
            -- Installing an already installed parser is a noop so this is safe
            require("nvim-treesitter").install(parsers)

            -- Enable tree-sitter highlighting for supported filetypes
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup(
                    "TreeSitterHighlight",
                    { clear = true }
                ),

                callback = function(args)
                    local filetype = vim.bo[args.buf].filetype
                    local lang = vim.treesitter.language.get_lang(filetype)
                    if not lang and not vim.list_contains(parsers, lang) then
                        return
                    end

                    local ok, err = pcall(vim.treesitter.start, args.buf, lang)
                    if not ok then
                        vim.notify(
                            "Tree-sitter failed for " .. filetype .. ": " .. err,
                            vim.log.levels.WARN
                        )
                    end
                end,
            })
        end,
    }
}

-- Autocommands and editor events go in here

-- Briefly highlight text when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("HighlightYank", {
        clear = true
    }),
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- Restore cursor position when opening files
vim.api.nvim_create_autocmd("BufReadPost", {
    group = vim.api.nvim_create_augroup("RestoreCursor", {
        clear = true
    }),
    callback = function(args)
        local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
        local line_count = vim.api.nvim_buf_line_count(args.buf)
        if mark[1] > 0 and mark[1] <= line_count then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end
})

-- Enable spelling for some filetypes
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("EnableSpellCheck", {
        clear = true
    }),
    pattern = { "markdown", "text", "json", "yaml" },
    callback = function()
        vim.opt_local.spell = true
    end,
})

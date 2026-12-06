-- Custom Keybinds go in here
-- shape: vim.keymap.set(mode, lhs, rhs, opts)
-- lhs: key combination pressed
-- rhs: action performed
-- Options:
--     * silent: prevents mapped command being echoed
--     * noremap: prevents recursive mapping expansion (defaults to true)
--     * desc: adds description to a mapping
--     * buffer: Restricts the mapping to a particular buffer
--     * nowait: Executes without waiting for longer mapping sequences
--     * expr: treats the mapping result as an expression
--     * remap: allows the rhs to be remapped

-- Window Navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", {
    desc = "Move to left window"
})
vim.keymap.set("n", "<C-j>", "<C-w>j", {
    desc = "Move to lower window"
})
vim.keymap.set("n", "<C-k>", "<C-w>k", {
    desc = "Move to upper window"
})
vim.keymap.set("n", "<C-l>", "<C-w>l", {
    desc = "Move to right window"
})

-- Creating splits
vim.keymap.set("n", "<leader>sh", "<cmd>split<cr>", {
    desc = "Split horizontally"
})
vim.keymap.set("n", "<leader>sv", "<cmd>vsplit<cr>", {
    desc = "Split vertically"
})
vim.keymap.set("n", "<leader>sx", "<cmd>close<cr>", {
    desc = "Close split"
})

-- Buffer Navigation
vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", {
    desc = "Next buffer"
})
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", {
    desc = "Previous buffer"
})
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<cr>", {
    desc = "Delete buffer"
})

-- Better visual mode movement
vim.keymap.set("v", "J", ":m '>+1<cr>gv=gv", {
    desc = "Move selection down"
})
vim.keymap.set("v", "K", ":m '<-2<cr>gv=gv", {
    desc = "Move selection up"
})

-- Indent block
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- Keep cursor position when joining lines (moves line below up without moving cursor)
vim.keymap.set("n", "J", "mzJ`z", {
    desc = "Join lines and keep cursor position"
})

-- Toggle line wrapping
vim.keymap.set("n", "<C-w>", "<cmd>:set wrap!<CR>")

-- Searching
vim.keymap.set("n", "n", "nzzzv", {
    desc = "Next search result (centered)"
})
vim.keymap.set("n", "N", "Nzzzv", {
    desc = "Previous search result centered search result (centered)"
})

vim.keymap.set("n", "<C-d>", "<C-d>zz", {
    desc = "Scroll down centered"
})
vim.keymap.set("n", "<C-u>", "<C-u>zz", {
    desc = "Scroll up centered"
})

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", {
    desc = "Clear search highlighting"
})

-- Paste doesn't override clipboard
vim.keymap.set("x", "p", '"_dP')

-- File navigation
vim.keymap.set("n", "<leader>pv", "<cmd>Ex<cr>", {
    desc = "Exit to directory"
})

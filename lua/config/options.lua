-- General editor options go in here

-- Relative line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Alignment of left + highlight current line number
vim.opt.signcolumn = "yes"
vim.opt.cursorlineopt = "number"

-- Vertical and horizontal padding
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Tabs, indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.shiftround = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Showing whitespace chars
vim.opt.list = true
vim.opt.listchars = {
    tab = "» ",
    trail = "·",
    nbsp = "␣",  -- Non-breaking spaces
    extends = "›",
    precedes = "‹",
}

vim.opt.wrap = false

-- Search Behaviour
vim.opt.ignorecase = true
vim.opt.smartcase = true  -- Overrides case-insensitivity if search contains uppercase
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.wrapscan = true  -- Search from begining of file

-- Window and split behaviour
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.equalalways = true
vim.opt.winminwidth = 5
vim.opt.winminheight = 1

-- Clipboard and mouse
vim.opt.clipboard = "unnamedplus"  -- Integrates the system clipboard with NVim's register
vim.opt.mouse = "a"

-- Appearance & interface
vim.opt.termguicolors = true
vim.opt.showmode = true
vim.opt.ruler = true  -- cursor info bottom right
vim.opt.laststatus = 2
vim.opt.cmdheight = 3

-- File handling and persistence
vim.opt.undofile = true  -- Undo history persistent between sessions
vim.opt.swapfile = true  -- Maintains recovery file after crashes
vim.opt.backup = false   -- Creates backup file before overwriting
vim.opt.writebackup = true  -- Creates a temporary backup during writing, then removes after success
vim.opt.autoread = true  -- Allows externally changes files to be reloaded under certain conditions

-- Completion and command-line behaviour
-- for ctrl+n / ctrl+p
-- menu shows completion menu; menuone shows even if one option; noselect doesn't automatically select the first item
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.opt.wildmenu = true  -- Enables CLI autocomplete
vim.opt.wildmode = "longest:full,full"

-- Editing behaviour
vim.opt.backspace = { "indent", "eol", "start" }
vim.opt.virtualedit = "block"  -- Allows cursor to move past eol in visual block mode
vim.opt.confirm = true  -- Enables confirmation for some commands

-- Spelling
-- Default spelling to False, autocommand overwrites to true for some file types
-- todo: spelling for just comments
-- `]s` and `[s` to traverse between spellchecked words
-- `zg` adds word to dictionary
-- `z=` to see suggested alternatives
vim.opt.spell = false
vim.opt.spelllang = { "en_us" }  -- use US spelling because I'm a responsible programmer

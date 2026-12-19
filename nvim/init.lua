-- NvimTree requirements
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true

-- Package Installation
vim.pack.add ({ 
  { src = 'https://github.com/catppuccin/nvim' },
  { src = 'https://github.com/neovim/nvim-lspconfig' },
  { src = 'https://github.com/mason-org/mason.nvim' },
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
  { src = 'https://github.com/nvim-tree/nvim-tree.lua' },
  { src = 'https://github.com/nvim-lualine/lualine.nvim' },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
})

-- Require files & package set-ups
require("mason").setup()
require("nvim-tree").setup()
require("telescope").setup({
    defaults = {
        file_ignore_patterns = {
            "node_modules",
            ".git/",
        },
    },
})
local builtin = require("telescope.builtin")

-- Configure filetypes to resolve warnings in vim.lsp
vim.filetype.add({
  extension = {
    gotmpl = "gotmpl",
    tpl = "helm",
  },
  pattern = {
    ["docker%-bake.*%.hcl"] = "hcl.docker-bake",
    ["values%.ya?ml"] = "yaml.helm-values",
    ["compose%.ya?ml"] = "yaml.docker-compose",
    ["docker%-compose%.ya?ml"] = "yaml.docker-compose",
    ["%.gitlab%-ci%.ya?ml"] = "yaml.gitlab",
    ["Chart.yaml"] = "yaml",
    ["values.*%.yaml"] = "yaml",
  },
})

-- Language Servers
vim.lsp.enable({
  'bashls',
  'docker_language_server',
  'gopls',
  'lua_ls',
  'pyright',
  'yamlls',
  'terraformls',
  'gitlab_ci_ls',
  'helm_ls',
  'jsonls',
  'awk_ls',
})

-- Customization
vim.cmd.colorscheme 'catppuccin-mocha'

vim.cmd [[set encoding=UTF-8]]

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.ruler = true -- line & column indicator
vim.opt.cursorline = true -- highlight line of cursor
vim.opt.showmatch = true -- show matching brackets

vim.opt.linebreak = true -- enable line breaking
vim.opt.wrap = true -- text wrapping 
vim.bo.textwidth = 90 -- maximum line length before wrapping the text

vim.opt.hlsearch = true
vim.opt.incsearch = true -- incremental searching
vim.opt.smartcase = true -- smart text casing
vim.opt.expandtab = true -- tabs are replaced by spaces
vim.opt.ignorecase = true -- ignores text casing

vim.opt.autoindent = true -- auto text indenting
vim.opt.smartindent = true -- smart indenting
vim.opt.smarttab = true -- smart tabbing
vim.bo.shiftwidth = 2 -- number of spaces to indent the code

vim.opt.whichwrap:append("<,>,h,l") -- Move to next/previous line using normal commands

-- Key bindings

-- Generic mappings
vim.g.mapleader = ' ' -- New leader (space)

vim.keymap.set('n', '<leader>s', ':w<CR>') -- Save
vim.keymap.set('n', '<leader>q', ':q<CR>') -- Quit

-- Buffer control
vim.keymap.set('n', '<leader>o', ':enew<CR>') -- Open new empty buffer
vim.keymap.set('n', '<leader>d', ':vnew<CR>') -- New empty vertical buffer
vim.keymap.set('n', '<leader><S-d>', ':new<CR>') -- New empty horizontal buffer
vim.keymap.set('n', '<leader>w', ':bd<CR>') -- Delete current buffer
vim.keymap.set('n', '<leader>a', ':bfirst<CR>') -- Jump to first buffer
vim.keymap.set('n', '<leader>e', ':blast<CR>') -- Jump to last buffer

-- Window control
vim.keymap.set('n', '<leader>h', '<C-w>h<CR>') -- Jump to left window
vim.keymap.set('n', '<leader>k', '<C-w>k<CR>') -- Jump to upper window
vim.keymap.set('n', '<leader>j', '<C-w>j<CR>') -- Jump to lower window
vim.keymap.set('n', '<leader>l', '<C-w>l<CR>') -- Jump to right window
vim.keymap.set('n', '<leader><tab>', '<C-w>w<CR>') -- Iterate windows

vim.keymap.set('n', '<S-Up>', ':resize +2<CR>') -- Increase window size 
vim.keymap.set('n', '<S-Down>', ':resize -2<CR>') -- Decrease window size
vim.keymap.set('n', '<S-Left>', ':vertical resize -2<CR>') -- Decrease window vertical size
vim.keymap.set('n', '<S-Right>', ':vertical resize +2<CR>') -- Increase window vertical size
vim.keymap.set("n", "<leader>we", function() vim.cmd("wincmd =") end ) -- Make all windows equal size

-- File Tree
vim.keymap.set('n', '<leader>b', ':NvimTreeToggle<CR>') -- Toogle filetree
vim.keymap.set('n', '<leader>r', ':NvimTreeFocus<CR>') -- Focus on filetree

-- Terminal
vim.keymap.set('n', '<leader>th', function()
  vim.cmd('belowright split') 
  vim.cmd("lcd " .. vim.fn.fnameescape(vim.fn.expand("%:p:h"))) 
  vim.cmd('terminal') end ) -- Create horizontal terminal in current buffer's path
vim.keymap.set('n', '<leader>tv', function()
  vim.cmd('belowright vertical split') 
  vim.cmd("lcd " .. vim.fn.fnameescape(vim.fn.expand("%:p:h"))) 
  vim.cmd('terminal') end ) -- Create vertical terminal in current buffer's path
vim.keymap.set('n', '<leader>tk', function() vim.cmd('bd!') end ) -- Kill the terminal
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]]) -- Escape while in terminal mode

-- Telescope
vim.keymap.set("n", "<leader>ff", builtin.find_files) -- File search
vim.keymap.set("n", "<leader>fg", builtin.live_grep) -- Word search across files
vim.keymap.set("n", "<leader>fb", builtin.buffers) -- Find buffers
vim.keymap.set("n", "<leader>fh", builtin.help_tags) -- Show help documentation
vim.keymap.set("n", "<leader>fr", builtin.oldfiles) -- Show previously opened files


-- Lualine bubbles setup (status bar)
local colors = {
    blue = '#80a0ff',
    cyan = '#79dac8',
    black = '#080808',
    white = '#c6c6c6',
    red = '#ff5189',
    violet = '#d183e8',
    grey = '#303030',
}

local bubbles_theme = {
    normal = {
        a = { fg = colors.black, bg = colors.violet },
        b = { fg = colors.white, bg = colors.grey },
        c = { fg = colors.white },
    },

    insert = {
        a = { fg = colors.black, bg = colors.blue },
    },

    visual = {
        a = { fg = colors.black, bg = colors.cyan },
    },

    replace = {
        a = { fg = colors.black, bg = colors.red },
    },

    inactive = {
        a = { fg = colors.white, bg = colors.black },
        b = { fg = colors.white, bg = colors.black },
        c = { fg = colors.white },
    },
}

require('lualine').setup {
    options = {
        theme = bubbles_theme,
        component_separators = '',
        section_separators = { left = '', right = '' },
    },

    sections = {
        lualine_a = {
            { 'mode', separator = { left = '' }, right_padding = 2 },
        },
        lualine_b = { 'filename', 'branch' },
        lualine_c = {
            '%=', -- Center alignment
        },
        lualine_x = {},
        lualine_y = { 'filetype', 'progress' },
        lualine_z = {
            { 'location', separator = { right = '' }, left_padding = 2 },
        },
    },

    inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { 'filename' },
        lualine_x = { 'location' },
        lualine_y = {},
        lualine_z = {},
    },

    tabline = {},
    extensions = {},
}


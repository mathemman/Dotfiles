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
})

-- Require files & package set-ups
require("mason").setup()
require("nvim-tree").setup()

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

vim.opt.whichwrap:append("<,>,h,l")

-- Key bindings
vim.g.mapleader = ' ' -- New leader (space)

vim.keymap.set('n', '<leader>s', ':w<CR>') -- Save
vim.keymap.set('n', '<leader>q', ':q<CR>') -- Quit

vim.keymap.set('n', '<leader>o', ':enew<CR>') -- Open new empty buffer
vim.keymap.set('n', '<leader>w', ':bd<CR>') -- Delete current buffer
vim.keymap.set('n', '<leader>a', ':bfirst<CR>') -- Jump to first buffer
vim.keymap.set('n', '<leader>e', ':blast<CR>') -- Jump to last buffer
vim.keymap.set('n', '<leader>d', ':vnew<CR>') -- New empty vertical buffer
vim.keymap.set('n', '<leader><S-d>', ':new<CR>') -- New empty horizontal buffer

vim.keymap.set('n', '<leader>h', '<C-w>h<CR>') -- Jump to left window
vim.keymap.set('n', '<leader>j', '<C-w>j<CR>') -- Jump to upper window
vim.keymap.set('n', '<leader>k', '<C-w>k<CR>') -- Jump to lower window
vim.keymap.set('n', '<leader>l', '<C-w>l<CR>') -- Jump to right window
vim.keymap.set('n', '<leader><tab>', '<C-w>w<CR>') -- Iterate windows


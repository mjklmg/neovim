local vim = vim

vim.g.mapleader = " "
vim.opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
-- opt.wrap = false
vim.opt.cursorcolumn = false
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.undofile = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.swapfile = false
vim.opt.cursorline = true
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.o.winborder = "rounded"

vim.pack.add({
	{src="https://github.com/neovim/nvim-lspconfig"},
	{src="https://github.com/mason-org/mason.nvim"},
	{src="https://github.com/nvim-treesitter/nvim-treesitter"},
	{src="https://github.com/nvim-mini/mini.nvim"},
})

require("nvim-treesitter").setup()
require("nvim-treesitter").install({'lua', 'c'})

-- no treesitter highlight
-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = { 'lua', 'c' },
--   callback = function() vim.treesitter.start() end,
-- })

vim.cmd.colorscheme("habamax")
-- tansparency
vim.cmd [[
  highlight Normal guibg=none
  highlight NonText guibg=none
  highlight Normal ctermbg=none
  highlight NonText ctermbg=none
]]

require("mason").setup({})
vim.lsp.enable({"lua_ls", "clangd"}) -- :MasonInstall lua-language-server clangd

require("mini.pick").setup({});
vim.keymap.set("n", "<leader>ff", "<CMD>Pick files<CR>")
vim.keymap.set("n", "<leader>fg", "<CMD>Pick grep_live<CR>")
vim.keymap.set("n", "<leader>fh", "<CMD>Pick help<CR>")
vim.keymap.set("n", "<leader>fb", "<CMD>Pick buffers<CR>")

vim.keymap.set("n", "<leader>q", "<CMD>:bd!<CR>")
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)
vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<Tab>", '<C-w>w')
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")
vim.keymap.set("n", "<ESC>", "<CMD>nohls<CR>");
vim.keymap.set("n", "-", "<CMD>Lexplore<CR>");

-- bultin autocompletion, its kinda limited but works
vim.opt.autocomplete = true
vim.opt.complete:append('o')
vim.opt.completeopt = {'menuone', 'noselect'}

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(e)
    local client = assert(vim.lsp.get_client_by_id(e.data.client_id))
	client.server_capabilities.semanticTokensProvider = nil -- disables lsp colorization
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, e.buf, { autotrigger = true})
    end
  end
})

-- file tree builtin
vim.g.netrw_liststyle = 3
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 16

if vim.fn.has('nvim-0.13') == 0 then
	vim.notify(
		'LazySoares precisa do Neovim >= 0.13 (treesitter, LSP nativo)',
		vim.log.levels.WARN
	)
end

vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

require('soares.config.options')
require('soares.config.keymaps')
require('soares.config.autocmds')
require('soares.config.lazy')

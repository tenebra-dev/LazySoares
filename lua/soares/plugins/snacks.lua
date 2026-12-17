-- snacks.nvim: um plugin só no lugar de telescope, dashboard-nvim,
-- nvim-notify, dressing, lazygit.nvim, indent-blankline e icon-picker.
local LOGO = [[
  ▗       ▌        ▌
  ▜▘█▌▛▌█▌▛▌▛▘▀▌  ▛▌█▌▌▌
  ▐▖▙▖▌▌▙▖▙▌▌ █▌▗ ▙▌▙▖▚▘]]

local function pick(source, opts)
	return function() Snacks.picker[source](opts) end
end

return {
	'folke/snacks.nvim',
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			preset = { header = LOGO },
			sections = {
				{ section = 'header' },
				{ section = 'keys', gap = 1, padding = 1 },
				{ section = 'startup' },
			},
		},
		explorer = { enabled = true },
		indent = { enabled = true, animate = { enabled = false } },
		input = { enabled = true },
		notifier = { enabled = true, timeout = 3000 },
		picker = { enabled = true },
		quickfile = { enabled = true },
		words = { enabled = true },
	},
	keys = {
		-- Busca (mesmos atalhos que você tinha no Telescope)
		{ '<leader><space>', pick('smart'), desc = 'Smart find' },
		{ '<leader>ff', pick('files'), desc = 'Arquivos' },
		{ '<leader>fr', pick('recent'), desc = 'Recentes' },
		{ '<leader>fs', pick('grep'), desc = 'Grep no projeto' },
		{
			'<leader>fc',
			pick('grep_word'),
			mode = { 'n', 'x' },
			desc = 'Grep da palavra/seleção',
		},
		{ '<leader>fb', pick('buffers'), desc = 'Buffers' },
		{ '<leader>fh', pick('help'), desc = 'Help' },
		{ '<leader>fk', pick('keymaps'), desc = 'Keymaps' },
		{ '<leader>fi', pick('icons'), desc = 'Ícones/emoji' },
		{ '<leader>fd', pick('diagnostics'), desc = 'Diagnósticos' },
		{ '<leader>fn', pick('notifications'), desc = 'Notificações' },
		{ '<leader>f.', pick('resume'), desc = 'Retomar última busca' },
		{
			'<leader>fC',
			pick('files', { cwd = vim.fn.stdpath('config') }),
			desc = 'Arquivos da config',
		},

		-- Explorer / git
		{ '<leader>e', function() Snacks.explorer() end, desc = 'Explorer' },
		{ '<leader>lg', function() Snacks.lazygit() end, desc = 'LazyGit' },
		{ '<leader>gl', pick('git_log'), desc = 'Git log' },
		{ '<leader>gs', pick('git_status'), desc = 'Git status' },
		{
			'<leader>gB',
			function() Snacks.gitbrowse() end,
			mode = { 'n', 'x' },
			desc = 'Abrir no GitHub',
		},

		-- Utilidades
		{
			'<leader>un',
			function() Snacks.notifier.hide() end,
			desc = 'Fechar notificações',
		},
		{ '<leader>bd', function() Snacks.bufdelete() end, desc = 'Fechar buffer' },
		{
			'<leader>sm',
			function() Snacks.zen.zoom() end,
			desc = 'Maximizar split',
		},
		{
			']]',
			function() Snacks.words.jump(1, true) end,
			desc = 'Próxima referência',
		},
		{
			'[[',
			function() Snacks.words.jump(-1, true) end,
			desc = 'Referência anterior',
		},
	},
}

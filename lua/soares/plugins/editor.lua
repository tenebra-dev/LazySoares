return {
	-- mini.nvim: pairs + surround + textobjects + ícones num repositório só
	{
		'nvim-mini/mini.nvim',
		version = false,
		event = 'VeryLazy',
		init = function()
			-- Plugins que pedem nvim-web-devicons passam a usar mini.icons
			package.preload['nvim-web-devicons'] = function()
				require('mini.icons').mock_nvim_web_devicons()
				return package.loaded['nvim-web-devicons']
			end
		end,
		config = function()
			require('mini.icons').setup()
			require('mini.ai').setup()
			require('mini.pairs').setup()
			require('mini.surround').setup()
		end,
	},

	-- `gc` nativo já comenta; isso só corrige o commentstring em JSX/TSX
	{ 'folke/ts-comments.nvim', event = 'VeryLazy', opts = {} },

	-- <C-h/j/k/l> entre splits do Neovim e panes do tmux
	{
		'christoomey/vim-tmux-navigator',
		cmd = {
			'TmuxNavigateLeft',
			'TmuxNavigateDown',
			'TmuxNavigateUp',
			'TmuxNavigateRight',
		},
		keys = {
			{ '<C-h>', '<Cmd>TmuxNavigateLeft<CR>' },
			{ '<C-j>', '<Cmd>TmuxNavigateDown<CR>' },
			{ '<C-k>', '<Cmd>TmuxNavigateUp<CR>' },
			{ '<C-l>', '<Cmd>TmuxNavigateRight<CR>' },
		},
	},
}

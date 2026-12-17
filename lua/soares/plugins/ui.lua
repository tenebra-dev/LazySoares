return {
	{
		'folke/tokyonight.nvim',
		lazy = false,
		priority = 1000,
		opts = {
			style = 'night',
			-- Troca o transparent.nvim: `transparent = true` aqui resolve
			transparent = false,
			on_colors = function(colors)
				colors.bg = '#011628'
				colors.bg_dark = '#011423'
				colors.bg_float = '#011423'
				colors.bg_highlight = '#143652'
				colors.bg_popup = '#011423'
				colors.bg_search = '#0A64AC'
				colors.bg_sidebar = '#011423'
				colors.bg_statusline = '#011423'
				colors.bg_visual = '#275378'
				colors.border = '#547998'
				colors.fg = '#CBE0F0'
				colors.fg_dark = '#B4D0E9'
				colors.fg_float = '#CBE0F0'
				colors.fg_gutter = '#627E97'
				colors.fg_sidebar = '#B4D0E9'
			end,
		},
		config = function(_, opts)
			require('tokyonight').setup(opts)
			vim.cmd.colorscheme('tokyonight')
		end,
	},

	{
		'nvim-lualine/lualine.nvim',
		event = 'VeryLazy',
		opts = {
			options = {
				theme = 'tokyonight',
				globalstatus = true,
				section_separators = '',
				component_separators = '│',
			},
			sections = {
				lualine_c = { { 'filename', path = 1 } },
				lualine_x = { 'diagnostics', 'filetype' },
			},
		},
	},

	{
		'folke/which-key.nvim',
		event = 'VeryLazy',
		opts = {
			preset = 'helix',
			spec = {
				{ '<leader>a', group = 'AI (Claude)' },
				{ '<leader>b', group = 'buffer' },
				{ '<leader>c', group = 'code' },
				{ '<leader>f', group = 'find' },
				{ '<leader>g', group = 'git' },
				{ '<leader>h', group = 'hunks' },
				{ '<leader>m', group = 'format' },
				{ '<leader>s', group = 'splits' },
				{ '<leader>t', group = 'tabs' },
				{ '<leader>u', group = 'ui' },
			},
		},
	},
}

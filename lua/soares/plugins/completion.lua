-- blink.cmp: substitui nvim-cmp + cmp-buffer + cmp-path + cmp-nvim-lsp +
-- cmp_luasnip + LuaSnip + lspkind. Snippets usam o `vim.snippet` nativo.
return {
	'saghen/blink.cmp',
	-- `1.*` baixa o binário pronto (sem Rust). A 2.0 ainda não tem release
	version = '1.*',
	event = { 'InsertEnter', 'CmdlineEnter' },
	dependencies = { 'rafamadriz/friendly-snippets' },
	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		-- Mesmo comportamento do seu nvim-cmp: <C-j>/<C-k> navegam e <CR> só
		-- confirma se você tiver selecionado algo
		keymap = {
			preset = 'default',
			['<C-j>'] = { 'select_next', 'fallback' },
			['<C-k>'] = { 'select_prev', 'fallback' },
			['<CR>'] = { 'accept', 'fallback' },
		},
		completion = {
			list = { selection = { preselect = false } },
			documentation = { auto_show = true, auto_show_delay_ms = 300 },
		},
		signature = { enabled = true },
		sources = {
			default = { 'lazydev', 'lsp', 'path', 'snippets', 'buffer' },
			providers = {
				lazydev = {
					name = 'LazyDev',
					module = 'lazydev.integrations.blink',
					score_offset = 100,
				},
			},
		},
		fuzzy = { implementation = 'prefer_rust_with_warning' },
	},
}

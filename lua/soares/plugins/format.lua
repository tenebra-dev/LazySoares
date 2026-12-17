-- conform.nvim: formatação (substitui o none-ls). Lint de JS/TS agora vem
-- do servidor `eslint` (plugins/lsp.lua), sem nvim-lint + eslint_d.
local PRETTIER = { 'prettierd', 'prettier', stop_after_first = true }

local function notifyFormatState(scope, isDisabled)
	local state = isDisabled and 'desligado' or 'ligado'
	vim.notify(('Format on save %s (%s)'):format(state, scope))
end

local function toggleGlobal()
	vim.g.disable_autoformat = not vim.g.disable_autoformat
	notifyFormatState('global', vim.g.disable_autoformat)
end

local function toggleBuffer()
	vim.b.disable_autoformat = not vim.b.disable_autoformat
	notifyFormatState('buffer', vim.b.disable_autoformat)
end

return {
	'stevearc/conform.nvim',
	event = 'BufWritePre',
	cmd = 'ConformInfo',
	keys = {
		{
			'<leader>mp',
			function() require('conform').format({ async = true }) end,
			mode = { 'n', 'x' },
			desc = 'Formatar arquivo/seleção',
		},
		{ '<leader>mf', toggleGlobal, desc = 'Toggle format on save (global)' },
		{ '<leader>mF', toggleBuffer, desc = 'Toggle format on save (buffer)' },
	},
	---@module 'conform'
	---@type conform.setupOpts
	opts = {
		formatters_by_ft = {
			javascript = PRETTIER,
			javascriptreact = PRETTIER,
			typescript = PRETTIER,
			typescriptreact = PRETTIER,
			css = PRETTIER,
			html = PRETTIER,
			json = PRETTIER,
			jsonc = PRETTIER,
			yaml = PRETTIER,
			markdown = PRETTIER,
			graphql = PRETTIER,
			lua = { 'stylua' },
		},
		default_format_opts = { lsp_format = 'fallback' },
		format_on_save = function(buf)
			if vim.g.disable_autoformat or vim.b[buf].disable_autoformat then
				return
			end
			return { timeout_ms = 1000 }
		end,
	},
}

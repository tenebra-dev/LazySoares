-- LSP 100% nativo (`vim.lsp.config` / `vim.lsp.enable`, Neovim 0.11+).
-- nvim-lspconfig só fornece os configs prontos em `lsp/<server>.lua`;
-- mason só instala os binários. Para adicionar uma linguagem: uma linha em
-- SERVERS (nome do lspconfig = nome do pacote no `:Mason`).
local SERVERS = {
	ts_ls = 'typescript-language-server',
	eslint = 'eslint-lsp',
	lua_ls = 'lua-language-server',
	html = 'html-lsp',
	cssls = 'css-lsp',
	jsonls = 'json-lsp',
	tailwindcss = 'tailwindcss-language-server',
	copilot = 'copilot-language-server',
}

-- Formatters usados pelo conform (plugins/format.lua)
local TOOLS = { 'prettier', 'stylua' }

local function ensureInstalled(packages)
	local registry = require('mason-registry')

	registry.refresh(function()
		for _, name in ipairs(packages) do
			local isAvailable, pkg = pcall(registry.get_package, name)
			if isAvailable and not pkg:is_installed() then
				pkg:install()
			end
		end
	end)
end

local function pick(source)
	return function() Snacks.picker[source]() end
end

local function handleLspAttach(args)
	local buf = args.buf
	local client = assert(vim.lsp.get_client_by_id(args.data.client_id))

	local function map(mode, lhs, rhs, desc)
		vim.keymap.set(mode, lhs, rhs, { buf = buf, desc = desc })
	end

	-- Padrões do Neovim que continuam valendo: K (hover), grn (rename),
	-- gra (code action), grr (references), gri, grt, gO, [d / ]d, <C-s> insert
	map('n', 'gd', pick('lsp_definitions'), 'Definição')
	map('n', 'gD', vim.lsp.buf.declaration, 'Declaração')
	map('n', 'gR', pick('lsp_references'), 'Referências')
	map('n', 'gi', pick('lsp_implementations'), 'Implementações')
	map('n', 'gt', pick('lsp_type_definitions'), 'Tipo')
	map('n', '<leader>cs', pick('lsp_symbols'), 'Símbolos do arquivo')
	map({ 'n', 'x' }, '<leader>ca', vim.lsp.buf.code_action, 'Code action')
	map('n', '<leader>rn', vim.lsp.buf.rename, 'Renomear')
	map('n', '<leader>D', pick('diagnostics_buffer'), 'Diagnósticos do buffer')
	map('n', '<leader>rs', '<Cmd>lsp restart<CR>', 'Reiniciar LSP')

	if client:supports_method('textDocument/inlayHint', buf) then
		map('n', '<leader>uh', function()
			local isEnabled = vim.lsp.inlay_hint.is_enabled({ bufnr = buf })
			vim.lsp.inlay_hint.enable(not isEnabled, { bufnr = buf })
		end, 'Toggle inlay hints')
	end

	-- Copilot (ghost text) via LSP nativo, sem copilot.vim/copilot.lua
	if client:supports_method('textDocument/inlineCompletion', buf) then
		vim.lsp.inline_completion.enable(true, { bufnr = buf })
		map('i', '<C-l>', vim.lsp.inline_completion.get, 'Aceitar Copilot')
		map('i', '<M-]>', vim.lsp.inline_completion.select, 'Próxima sugestão')
	end
end

return {
	{
		'mason-org/mason.nvim',
		build = ':MasonUpdate',
		-- Carrega cedo para o PATH dos binários existir antes do LSP subir
		lazy = false,
		opts = {},
		config = function(_, opts)
			require('mason').setup(opts)
			ensureInstalled(vim.list_extend(vim.tbl_values(SERVERS), TOOLS))
		end,
	},

	{
		'neovim/nvim-lspconfig',
		event = { 'BufReadPre', 'BufNewFile' },
		-- blink.cmp precisa carregar antes: ele registra as capabilities de
		-- completion em `vim.lsp.config('*')` sozinho
		dependencies = { 'mason-org/mason.nvim', 'saghen/blink.cmp' },
		config = function()
			vim.api.nvim_create_autocmd('LspAttach', {
				group = vim.api.nvim_create_augroup('soares-lsp', {}),
				callback = handleLspAttach,
			})

			vim.lsp.enable(vim.tbl_keys(SERVERS))
		end,
	},

	-- Tipos da API do Neovim/plugins no lua_ls (substitui o neodev, arquivado)
	{
		'folke/lazydev.nvim',
		ft = 'lua',
		opts = {
			library = {
				{ path = '${3rd}/luv/library', words = { 'vim%.uv' } },
				{ path = 'snacks.nvim', words = { 'Snacks' } },
			},
		},
	},
}

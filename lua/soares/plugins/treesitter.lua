-- nvim-treesitter (branch `main`): reescrita que só instala parsers/queries.
-- Highlight e folds são do próprio Neovim; aqui só ligamos por filetype.
-- Requer `tree-sitter` CLI (>= 0.26.1) + compilador C no PATH.
local PARSERS = {
	'bash',
	'css',
	'diff',
	'dockerfile',
	'gitcommit',
	'gitignore',
	'graphql',
	'html',
	'javascript',
	'jsdoc',
	'json',
	'lua',
	'luadoc',
	'markdown',
	'markdown_inline',
	'prisma',
	'query',
	'regex',
	'tsx',
	'typescript',
	'vim',
	'vimdoc',
	'yaml',
}

local function startTreesitter(args)
	local lang = vim.treesitter.language.get_lang(args.match)
	if not lang or not vim.treesitter.language.add(lang) then
		return
	end

	vim.treesitter.start(args.buf, lang)
	vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
end

return {
	'nvim-treesitter/nvim-treesitter',
	branch = 'main',
	lazy = false,
	build = ':TSUpdate',
	config = function()
		require('nvim-treesitter').install(PARSERS)

		vim.api.nvim_create_autocmd('FileType', {
			group = vim.api.nvim_create_augroup('soares-treesitter', {}),
			desc = 'Ligar treesitter quando houver parser',
			callback = startTreesitter,
		})
	end,
}

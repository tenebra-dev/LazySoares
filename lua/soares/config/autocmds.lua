local group = vim.api.nvim_create_augroup('soares', { clear = true })

-- Destaca o texto copiado/colado. `hl_op` + `TextPutPost` chegaram no 0.13 e
-- substituem o `on_yank`, que ficou deprecated
local hasHlOp = vim.hl.hl_op ~= nil
local highlightOp = hasHlOp and vim.hl.hl_op or vim.hl.on_yank
local highlightEvents = hasHlOp and { 'TextYankPost', 'TextPutPost' }
	or { 'TextYankPost' }

vim.api.nvim_create_autocmd(highlightEvents, {
	group = group,
	desc = 'Destacar yank/put',
	callback = function() highlightOp({ timeout = 200 }) end,
})

-- Volta para a última posição do cursor ao reabrir um arquivo
vim.api.nvim_create_autocmd('BufReadPost', {
	group = group,
	desc = 'Restaurar posição do cursor',
	callback = function(args)
		local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
		local lineCount = vim.api.nvim_buf_line_count(args.buf)
		if mark[1] > 0 and mark[1] <= lineCount then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

vim.diagnostic.config({
	severity_sort = true,
	virtual_text = { spacing = 2, prefix = '●' },
	float = { source = 'if_many' },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = ' ',
			[vim.diagnostic.severity.WARN] = ' ',
			[vim.diagnostic.severity.HINT] = '󰠠 ',
			[vim.diagnostic.severity.INFO] = ' ',
		},
	},
})

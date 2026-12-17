-- LazyGit, git log/status e "abrir no GitHub" ficam no snacks.lua
local function handleAttach(buf)
	local gs = require('gitsigns')

	local function map(mode, lhs, rhs, desc)
		vim.keymap.set(mode, lhs, rhs, { buf = buf, desc = desc })
	end

	local function visualRange() return { vim.fn.line('.'), vim.fn.line('v') } end

	map('n', ']h', function() gs.nav_hunk('next') end, 'Próximo hunk')
	map('n', '[h', function() gs.nav_hunk('prev') end, 'Hunk anterior')

	map('n', '<leader>hs', gs.stage_hunk, 'Stage hunk')
	map('n', '<leader>hr', gs.reset_hunk, 'Reset hunk')
	map('x', '<leader>hs', function() gs.stage_hunk(visualRange()) end, 'Stage')
	map('x', '<leader>hr', function() gs.reset_hunk(visualRange()) end, 'Reset')
	map('n', '<leader>hS', gs.stage_buffer, 'Stage buffer')
	map('n', '<leader>hR', gs.reset_buffer, 'Reset buffer')
	map('n', '<leader>hp', gs.preview_hunk_inline, 'Preview hunk')
	map('n', '<leader>hb', function() gs.blame_line({ full = true }) end, 'Blame')
	map('n', '<leader>hB', gs.toggle_current_line_blame, 'Toggle blame inline')
	map('n', '<leader>hd', gs.diffthis, 'Diff')

	map({ 'o', 'x' }, 'ih', gs.select_hunk, 'Hunk (textobject)')
end

return {
	'lewis6991/gitsigns.nvim',
	event = { 'BufReadPre', 'BufNewFile' },
	opts = { on_attach = handleAttach },
}

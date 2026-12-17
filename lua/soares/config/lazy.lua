local lazyPath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'

if not vim.uv.fs_stat(lazyPath) then
	local result = vim
		.system({
			'git',
			'clone',
			'--filter=blob:none',
			'--branch=stable',
			'https://github.com/folke/lazy.nvim.git',
			lazyPath,
		})
		:wait()

	if result.code ~= 0 then
		error('Falha ao clonar lazy.nvim:\n' .. result.stderr)
	end
end

vim.opt.rtp:prepend(lazyPath)

require('lazy').setup({
	spec = { { import = 'soares.plugins' } },
	install = { colorscheme = { 'tokyonight' } },
	checker = { enabled = true, notify = false },
	change_detection = { notify = false },
	rocks = { enabled = false },
	performance = {
		rtp = {
			disabled_plugins = {
				'gzip',
				'netrwPlugin',
				'tarPlugin',
				'tohtml',
				'tutor',
				'zipPlugin',
			},
		},
	},
})

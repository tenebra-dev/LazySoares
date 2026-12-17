-- Claude Code dentro do Neovim. O plugin sobe o mesmo servidor
-- WebSocket/MCP que as extensões oficiais de VS Code/JetBrains usam, então
-- o `claude` enxerga seleção, buffers abertos e diagnósticos, e propõe
-- edições como diff nativo do Neovim.
--
-- Copilot (ghost text) fica no LSP nativo: veja `copilot` em plugins/lsp.lua.
return {
	'coder/claudecode.nvim',
	dependencies = { 'folke/snacks.nvim' },
	cmd = {
		'ClaudeCode',
		'ClaudeCodeFocus',
		'ClaudeCodeSelectModel',
		'ClaudeCodeAdd',
		'ClaudeCodeSend',
		'ClaudeCodeTreeAdd',
		'ClaudeCodeStatus',
		'ClaudeCodeDiffAccept',
		'ClaudeCodeDiffDeny',
	},
	opts = {
		terminal = {
			split_side = 'right',
			split_width_percentage = 0.4,
		},
	},
	keys = {
		{ '<leader>ac', '<Cmd>ClaudeCode<CR>', desc = 'Toggle Claude' },
		{ '<leader>af', '<Cmd>ClaudeCodeFocus<CR>', desc = 'Focar Claude' },
		{ '<leader>ar', '<Cmd>ClaudeCode --resume<CR>', desc = 'Resume sessão' },
		{ '<leader>aC', '<Cmd>ClaudeCode --continue<CR>', desc = 'Continuar' },
		{ '<leader>am', '<Cmd>ClaudeCodeSelectModel<CR>', desc = 'Modelo' },
		{ '<leader>ab', '<Cmd>ClaudeCodeAdd %<CR>', desc = 'Adicionar buffer' },
		{
			'<leader>as',
			'<Cmd>ClaudeCodeSend<CR>',
			mode = 'x',
			desc = 'Enviar seleção',
		},
		{
			'<leader>as',
			'<Cmd>ClaudeCodeTreeAdd<CR>',
			desc = 'Adicionar arquivo',
			ft = { 'snacks_picker_list', 'netrw' },
		},
		{ '<leader>aa', '<Cmd>ClaudeCodeDiffAccept<CR>', desc = 'Aceitar diff' },
		{ '<leader>ad', '<Cmd>ClaudeCodeDiffDeny<CR>', desc = 'Rejeitar diff' },
	},
}

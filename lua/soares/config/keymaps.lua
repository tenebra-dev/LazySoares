-- Keymaps globais. Os de plugin ficam no `keys` de cada spec, e os de LSP
-- em `plugins/lsp.lua` (só existem com um servidor anexado).
local map = vim.keymap.set

map('i', 'jk', '<Esc>', { desc = 'Sair do insert' })
map('n', '<Esc>', '<Cmd>nohlsearch<CR>', { desc = 'Limpar busca' })
map('n', '<leader>nh', '<Cmd>nohlsearch<CR>', { desc = 'Limpar busca' })

-- Salvar
map({ 'n', 'i', 'x' }, '<C-s>', '<Cmd>write<CR><Esc>', { desc = 'Salvar' })

-- Números
map('n', '<leader>+', '<C-a>', { desc = 'Incrementar número' })
map('n', '<leader>-', '<C-x>', { desc = 'Decrementar número' })

-- Splits
map('n', '<leader>sv', '<C-w>v', { desc = 'Split vertical' })
map('n', '<leader>sh', '<C-w>s', { desc = 'Split horizontal' })
map('n', '<leader>se', '<C-w>=', { desc = 'Igualar splits' })
map('n', '<leader>sx', '<Cmd>close<CR>', { desc = 'Fechar split' })

-- Tabs
map('n', '<leader>to', '<Cmd>tabnew<CR>', { desc = 'Nova tab' })
map('n', '<leader>tx', '<Cmd>tabclose<CR>', { desc = 'Fechar tab' })
map('n', '<leader>tn', '<Cmd>tabnext<CR>', { desc = 'Próxima tab' })
map('n', '<leader>tp', '<Cmd>tabprevious<CR>', { desc = 'Tab anterior' })
map('n', '<leader>tf', '<Cmd>tabnew %<CR>', { desc = 'Buffer em nova tab' })

-- Mover linhas selecionadas
map('x', 'J', ":move '>+1<CR>gv=gv", { desc = 'Mover seleção p/ baixo' })
map('x', 'K', ":move '<-2<CR>gv=gv", { desc = 'Mover seleção p/ cima' })

-- Diagnósticos ([d e ]d já são padrão do Neovim)
map('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Diagnóstico' })

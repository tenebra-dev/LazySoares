# 💤 LazySoares

Config pessoal de Neovim: minimalista, feita do zero com
[lazy.nvim](https://github.com/folke/lazy.nvim), focada em JS/TS, LSP nativo
e Claude Code integrado.

## Requisitos

- **Neovim >= 0.13**
- `git`, `curl`, `tar`, compilador C (`cc`/`gcc`/`clang`)
- [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter) >= 0.26.1
  (pelo gerenciador de pacotes do sistema, **não** pelo npm). O
  nvim-treesitter (branch `main`) usa ela para compilar os parsers
- `ripgrep` e `fd` (picker/grep)
- `lazygit` (opcional)
- [Claude Code](https://docs.claude.com/en/docs/claude-code) (`claude` no PATH)
- Node (para os language servers de JS/TS e o Copilot)

## Instalação

Linux/macOS:

```bash
git clone https://github.com/tenebra-dev/LazySoares.git ~/.config/nvim
```

Windows (PowerShell):

```powershell
git clone https://github.com/tenebra-dev/LazySoares.git $env:LOCALAPPDATA\nvim
```

Ao abrir, o lazy.nvim instala os plugins, o mason instala os LSPs/formatters
e o nvim-treesitter compila os parsers. Depois rode `:checkhealth`.

## Estrutura

```
init.lua
lua/soares/
├── config/
│   ├── options.lua    -- vim.opt
│   ├── keymaps.lua    -- keymaps globais
│   ├── autocmds.lua   -- yank highlight, cursor, diagnósticos
│   └── lazy.lua       -- bootstrap do lazy.nvim
└── plugins/           -- um arquivo por responsabilidade
    ├── ai.lua         -- claudecode.nvim
    ├── completion.lua -- blink.cmp
    ├── editor.lua     -- mini.nvim, ts-comments, tmux-navigator
    ├── format.lua     -- conform.nvim
    ├── git.lua        -- gitsigns
    ├── lsp.lua        -- mason + vim.lsp.enable + Copilot inline
    ├── snacks.lua     -- picker, explorer, dashboard, notifier, lazygit...
    ├── treesitter.lua -- nvim-treesitter (main)
    └── ui.lua         -- tokyonight, lualine, which-key
```

## Plugins (16)

| Plugin | Para quê |
| --- | --- |
| snacks.nvim | picker, explorer, dashboard, notificações, input, lazygit, indent |
| nvim-treesitter | instala parsers (highlight/folds são do Neovim) |
| nvim-lspconfig | só os configs prontos em `lsp/*.lua` |
| mason.nvim | instala LSPs e formatters |
| lazydev.nvim | tipos da API do Neovim no `lua_ls` |
| blink.cmp + friendly-snippets | completion |
| conform.nvim | formatação (prettier, stylua) |
| gitsigns.nvim | hunks, blame |
| mini.nvim | pairs, surround, textobjects, ícones |
| ts-comments.nvim | `gc` correto em JSX/TSX |
| claudecode.nvim | Claude Code integrado |
| tokyonight, lualine, which-key | UI |
| vim-tmux-navigator | `<C-h/j/k/l>` entre splits e panes do tmux |

## Adicionar uma linguagem

Uma linha em `SERVERS` (`plugins/lsp.lua`), no formato
`nome_no_lspconfig = 'pacote-no-mason'`. Formatter: `formatters_by_ft` em
`plugins/format.lua` (e `TOOLS` em `lsp.lua` para o mason instalar). Parser:
`PARSERS` em `plugins/treesitter.lua`.

## IA

- **Claude Code** (`<leader>a`): abre o `claude` num split. Ele enxerga
  seleção, buffers e diagnósticos, e as edições aparecem como diff, que você
  aceita (`<leader>aa`) ou rejeita (`<leader>ad`).
- **Copilot** (ghost text): pelo LSP nativo (`vim.lsp.inline_completion`),
  sem plugin. Primeira vez: `:LspCopilotSignIn`. `<C-l>` aceita, `<M-]>`
  troca de sugestão. Para desligar, remova `copilot` de `SERVERS`.

## Keymaps principais

Leader = `<Space>`. `<Space>` sozinho abre o which-key com o resto.

| Tecla | Ação |
| --- | --- |
| `<leader><space>` | smart find |
| `<leader>ff` / `fr` / `fs` / `fc` | arquivos / recentes / grep / palavra |
| `<leader>fb` / `fk` / `fi` | buffers / keymaps / ícones |
| `<leader>e` | explorer |
| `<leader>lg` | LazyGit |
| `gd` `gR` `gi` `gt` `gD` | definição, refs, impl, tipo, declaração |
| `K` / `<leader>ca` / `<leader>rn` | hover / code action / rename |
| `<leader>d` / `<leader>D` / `[d` `]d` | diagnósticos |
| `<leader>mp` / `mf` / `mF` | formatar / toggle format on save |
| `]h` `[h` / `<leader>h*` | git hunks |
| `<leader>ac` / `as` / `ab` | Claude: toggle / enviar seleção / buffer |
| `<C-s>` | salvar |
| `jk` | sair do insert |

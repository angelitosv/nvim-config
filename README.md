# nvim-config

Configuración personal de Neovim (0.11+), basada en [lazy.nvim](https://github.com/folke/lazy.nvim).

## Estructura

```
init.lua                     -- entrypoint
lua/config/
  init.lua                   -- carga settings, keymaps, autocmds y lazy
  settings.lua               -- opciones de Neovim y diagnóstico
  keymaps.lua                -- atajos globales
  autocmds.lua               -- autocmds y keymaps LSP (LspAttach)
  lazy.lua                   -- bootstrap y configuración de lazy.nvim
  plugins/                   -- módulos de setup de plugins (main = "config.plugins.x")
lua/plugins/                 -- specs de lazy.nvim (un archivo por plugin/grupo)
```

## Requisitos

- Neovim >= 0.11
- `git`, `make`, `cc` (para parsers de treesitter y `telescope-fzf-native`)
- `ripgrep` (búsquedas de Telescope)
- Un proveedor de portapapeles (`xclip`, `wl-copy`…)

## Instalación

```sh
git clone <repo> ~/.config/nvim
nvim
```

Al arrancar, lazy.nvim se instala solo y Mason instala los servidores LSP y
formateadores declarados en `lua/plugins/mason-tool-installer.lua`.

## Plugins principales

| Área | Plugin |
| --- | --- |
| Gestor | lazy.nvim |
| Tema | onedark.nvim |
| LSP | nvim-lspconfig (API `vim.lsp.config` / `vim.lsp.enable`) |
| Instalación de herramientas | mason.nvim + mason-tool-installer |
| Autocompletado | nvim-cmp + LuaSnip + nvim-autopairs |
| Treesitter | nvim-treesitter (rama `main`) |
| Formateo | conform.nvim (stylua, prettierd, clang-format, php-cs-fixer) |
| Búsqueda | Telescope (+ fzf-native, file-browser) |
| Estado | lualine.nvim |
| Debug | nvim-dap + nvim-dap-ui + nvim-dap-go |
| Go | go.nvim |
| Extras | which-key.nvim, trouble.nvim, nvim-notify, dashboard-nvim |

## Atajos destacados

Leader: `<Space>`

| Atajo | Acción |
| --- | --- |
| `<leader>w` / `<leader>q` | Guardar / cerrar ventana |
| `<leader>pf` / `<leader>pp` | Buscar archivos / archivos git |
| `<leader><space>` / `<leader>/` | Buscar archivos / grep |
| `<leader>bb` / `<leader>e` | Explorador de archivos (Telescope) |
| `<leader>gs` / `<leader>gb` / `<leader>gc` | Git status / branches / commits |
| `<leader>f` | Formatear buffer |
| `<leader>xx` | Diagnósticos (Trouble) |
| `gd` / `gr` / `gi` / `K` | Definición / referencias / implementación / hover |
| `<leader>rn` / `<leader>ca` | Renombrar / code action |
| `<leader>db` / `<leader>du` | Breakpoint / toggle DAP UI |
| `<F5>` / `<F10>` / `<F11>` / `<F12>` | Continuar / step over / into / out |
| `<C-h/j/k/l>` | Navegar ventanas |
| `<S-h>` / `<S-l>` | Buffer anterior / siguiente |

Los atajos de Go (`:GoTest`, `:GoRun`, `:GoBuild`, etc.) los aporta `go.nvim`
al abrir un archivo `.go`.

## Mantenimiento

```vim
:Lazy          " estado de plugins
:Mason         " estado de servidores/formateadores
:checkhealth   " diagnóstico general
```

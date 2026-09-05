return {
  "neovim/nvim-lspconfig",
  --- Cargar cmp-nvim-lsp antes que lspconfig para construir capabilities
  --- sin forzar `require` al arrancar (desacopla el setup LSP de nvim-cmp).
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    local servers = {
      -- Servidor para Lua, usando la config completa de lsp/lua_ls.lua
      lua_ls = {
        cmd = { "lua-language-server" },
        filetypes = { "lua" },
        root_markers = { ".luarc.json", ".git" },
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostic = { globals = { "vim" } },
            telemetry = { enable = false },
            hint = { enable = true, semicolon = "Disable" },
            codeLens = { enable = true },
            workspace = { library = vim.api.nvim_get_runtime_file("", true) },
          },
        },
      },
      html = {
        cmd = { "vscode-html-language-server", "--stdio" },
        filetypes = { "html", "htmldjango" },
        root_markers = { "package.json", ".git" },
      },
      cssls = {
        cmd = { "vscode-css-language-server", "--stdio" },
        filetypes = { "css", "scss", "less" },
        root_markers = { "package.json", ".git" },
      },
      clangd = {
        cmd = { "clangd" },
        filetypes = { "c", "cpp", "objc", "objcpp" },
        root_markers = { "compile_commands.json", "compile_flags.txt", ".git" },
      },
      tailwindcss = {
        cmd = { "tailwindcss-language-server", "--stdio" },
        filetypes = { "html", "css", "javascript", "javascriptreact", "typescript", "typescriptreact", "vue", "svelte" },
        root_markers = { "tailwind.config.js", "tailwind.config.ts", "package.json" },
      },
      eslint = {
        cmd = { "vscode-eslint-language-server", "--stdio" },
        filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
        root_markers = { ".eslintrc", ".eslintrc.json", ".eslintrc.js", "package.json" },
      },
      phpactor = {
        cmd = { "phpactor", "language-server" },
        filetypes = { "php" },
        root_markers = { "composer.json", ".git" },
      },
      laravel_lsp = {
        cmd = { "laravel-lsp" },
        filetypes = { "php", "blade" },
        root_markers = { "artisan", "composer.json", ".git" },
      },
      postgres_lsp = {
        -- El binario instalado por mason es "postgres-language-server"
        cmd = { "postgres-language-server" },
        filetypes = { "sql" },
        root_markers = { ".git" },
      },
      rust_analyzer = {
        cmd = { "rust-analyzer" },
        filetypes = { "rust" },
        root_markers = { "Cargo.toml", ".git" },
      },
      jsonls = {
        cmd = { "vscode-json-language-server", "--stdio" },
        filetypes = { "json", "jsonc" },
        root_markers = { "package.json", ".git" },
      },
      gopls = {
        cmd = { "gopls" },
        filetypes = { "go", "gomod", "gowork", "gotmpl" },
        root_markers = { "go.mod", "go.work", ".git" },
      },
    }

    -- Añade capabilities de cmp a cada servidor
    for server_name, conf in pairs(servers) do
      conf.capabilities = capabilities
      vim.lsp.config(server_name, conf)
    end

    vim.lsp.enable(vim.tbl_keys(servers))
  end,
}

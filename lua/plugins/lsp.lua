-- LSP is configured with the Neovim 0.11+ API (vim.lsp.config / vim.lsp.enable).
-- nvim-lspconfig ships a default config for every server below, so we only
-- override what we actually need. Keymaps live in lua/config/autocmds.lua.
return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        -- Apply the completion capabilities to every server
        vim.lsp.config("*", { capabilities = capabilities })

        local servers = {
            lua_ls = {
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
            gopls = {
                root_markers = { "go.work", "go.mod", ".git" },
                settings = {
                    gopls = {
                        analyses = {
                            unusedparams = true,
                            shadow = true,
                        },
                        staticcheck = true,
                        gofumpt = true,
                    },
                },
            },
            html = {
                filetypes = { "html", "htmldjango" },
            },
            cssls = {
                filetypes = { "css", "scss", "less" },
            },
            clangd = {
                filetypes = { "c", "cpp", "objc", "objcpp" },
                root_markers = { "compile_commands.json", "compile_flags.txt", ".git" },
            },
            tailwindcss = {
                filetypes = {
                    "html",
                    "css",
                    "javascript",
                    "javascriptreact",
                    "typescript",
                    "typescriptreact",
                    "vue",
                    "svelte",
                },
            },
            eslint = {
                filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
            },
            phpactor = {
                filetypes = { "php" },
                root_markers = { "composer.json", ".git" },
            },
            -- Mason installs the "laravel-ls" binary, so use the laravel_ls config.
            laravel_ls = {
                filetypes = { "php", "blade" },
                root_markers = { "artisan", "composer.json", ".git" },
            },
            postgres_lsp = {
                filetypes = { "sql" },
                root_markers = { ".git" },
            },
            rust_analyzer = {
                root_markers = { "Cargo.toml", ".git" },
            },
            jsonls = {
                filetypes = { "json", "jsonc" },
                root_markers = { "package.json", ".git" },
            },
        }

        for name, conf in pairs(servers) do
            vim.lsp.config(name, conf)
        end

        vim.lsp.enable(vim.tbl_keys(servers))
    end,
}

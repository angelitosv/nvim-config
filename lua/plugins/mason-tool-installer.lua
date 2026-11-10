return {
    "williamboman/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    event = "VeryLazy",
    config = function()
        require("mason-tool-installer").setup({
            ensure_installed = {
                -- LSP servers
                "lua-language-server",
                "gopls",
                "html-lsp",
                "css-lsp",
                "clangd",
                "tailwindcss-language-server",
                "eslint-lsp",
                "phpactor",
                "laravel-ls",
                "postgres-language-server",
                "rust-analyzer",
                "json-lsp",
                -- Formatters used by conform.nvim
                "stylua",
                "prettierd",
                "prettier",
                "clang-format",
                "php-cs-fixer",
                "gofumpt",
            },
            run_on_start = true,
        })
    end,
}

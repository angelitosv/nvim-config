return {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    config = function ()
        require("mason-tool-installer").setup({
            ensure_installed = {
                "html-lsp",
                "css-lsp",
                "clangd",
                "tailwindcss-language-server",
                "lua-language-server",
                "eslint-lsp",
                "phpactor",
                "laravel-ls",
                "vim-language-server",
                "postgres-language-server",
                "rust-analyzer",
                "json-lsp",
                "gopls",
            },
        })
    end
}

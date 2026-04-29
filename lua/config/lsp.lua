local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("lua-language-server", { capabilities = capabilities })

vim.lsp.enable({
    "html",
    "lua_ls",
    "cssls",
    "clangd",
    "tailwindcss",
    "eslint",
    "phpactor",
    "laravel_ls",
    "postgres_lsp",
    "rust_analyzer",
    "jsonls",
})

return {
  -- Core LSP Configuration plugin
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      -- Optional: Package manager for language servers, linters, and debuggers
      { "williamboman/mason.nvim", config = true },
      { "williamboman/mason-lspconfig.nvim" },
    },
    config = function()
      -- If using mason, ensure gopls is automatically installed
      require("mason-lspconfig").setup({
        ensure_installed = { "gopls" },
      })

      local lspconfig = require("lspconfig")

      -- Configure gopls
      lspconfig.gopls.setup({
        settings = {
          gopls = {
            analyses = {
              unusedparams = true, -- Warn about unused function parameters
              shadow = true,       -- Warn about variable shadowing
            },
            staticcheck = true,   -- Enables comprehensive static analysis
            gofumpt = true,       -- Uses a stricter, standardized formatter
          },
        },
      })

      -- Global LSP Keymaps (runs when any LSP attaches)
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('UserLspConfig', {}),
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)     -- Go to definition
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)           -- Hover documentation
          vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts) -- Go to implementation
          vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts) -- Smart Rename
          vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts) -- Code actions
        end,
      })
    end,
  },
}

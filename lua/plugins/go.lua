return {
    -- Go development: tags, tests, tooling, etc.
    {
        "ray-x/go.nvim",
        dependencies = {
            "ray-x/guihua.lua",
            "neovim/nvim-lspconfig",
            "nvim-treesitter/nvim-treesitter",
        },
        ft = { "go", "gomod", "gowork", "gosum" },
        build = ':lua require("go.install").update_all_sync()',
        config = function()
            require("go").setup({
                lsp_cfg = false, -- gopls is configured in lua/plugins/lsp.lua
                lsp_keymaps = false, -- keymaps live in lua/config/autocmds.lua
                dap_debug = true,
                dap_debug_keymap = false, -- keymaps live in lua/plugins/dap.lua
                test_runner = "go",
                run_in_floaterm = true,
                trouble = true,
                luasnip = true,
            })
        end,
    },
}

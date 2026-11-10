return {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("dashboard").setup({
            theme = "hyper",
            config = {
                week_header = {
                    enable = true,
                },
                shortcut = {
                    {
                        desc = "  Update",
                        group = "@property",
                        action = "Lazy update",
                        key = "u",
                    },
                    {
                        icon = "  ",
                        icon_hl = "@variable",
                        desc = "Files",
                        group = "Label",
                        action = function()
                            require("telescope.builtin").find_files()
                        end,
                        key = "f",
                    },
                    {
                        desc = "  dotfiles",
                        group = "Number",
                        action = function()
                            require("telescope.builtin").find_files({ hidden = true })
                        end,
                        key = "d",
                    },
                },
            },
        })
    end,
}

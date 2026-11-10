local function plugin_dir()
    return vim.fn.stdpath("config") .. "/lua/plugins"
end

return {
    "nvim-telescope/telescope.nvim",
    event = "VeryLazy",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope-file-browser.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    opts = {
        extensions = {
            fzf = {
                fuzzy = true,
                override_generic_sorter = true,
                override_file_sorter = true,
                case_mode = "smart_case",
            },
        },
    },
    config = function(opts)
        local telescope = require("telescope")
        telescope.setup(opts)
        telescope.load_extension("fzf")
        telescope.load_extension("file_browser")
    end,
    keys = {
        {
            "<leader><space>",
            function()
                require("telescope.builtin").find_files()
            end,
            desc = "Find files",
        },
        {
            "<leader>,",
            function()
                require("telescope.builtin").buffers()
            end,
            desc = "Buffers",
        },
        {
            "<leader>/",
            function()
                require("telescope.builtin").live_grep()
            end,
            desc = "Grep",
        },
        {
            "<leader>e",
            function()
                require("telescope").extensions.file_browser.file_browser()
            end,
            desc = "File Explorer",
        },
        {
            "<leader>pp",
            function()
                require("telescope.builtin").git_files({ show_untracked = true })
            end,
            desc = "Telescope Git Files",
        },
        {
            "<leader>pe",
            function()
                require("telescope.builtin").buffers()
            end,
            desc = "Telescope Buffers",
        },
        {
            "<leader>gs",
            function()
                require("telescope.builtin").git_status()
            end,
            desc = "Telescope Git Status",
        },
        {
            "<leader>gc",
            function()
                require("telescope.builtin").git_bcommits()
            end,
            desc = "Telescope Git Commits",
        },
        {
            "<leader>gb",
            function()
                require("telescope.builtin").git_branches()
            end,
            desc = "Telescope Git Branches",
        },
        {
            "<leader>rp",
            function()
                require("telescope.builtin").find_files({
                    prompt_title = "Plugins",
                    cwd = plugin_dir(),
                    attach_mappings = function(_, map)
                        local actions = require("telescope.actions")
                        local action_state = require("telescope.actions.state")
                        map("i", "<c-y>", function(prompt_bufnr)
                            local new_plugin = action_state.get_current_line()
                            actions.close(prompt_bufnr)
                            local path = plugin_dir() .. "/" .. new_plugin .. ".lua"
                            vim.cmd.edit(vim.fn.fnameescape(path))
                        end)
                        return true
                    end,
                })
            end,
            desc = "Telescope Plugins",
        },
        {
            "<leader>pf",
            function()
                require("telescope.builtin").find_files()
            end,
            desc = "Telescope Find Files",
        },
        {
            "<leader>ph",
            function()
                require("telescope.builtin").help_tags()
            end,
            desc = "Telescope Help",
        },
        {
            "<leader>bb",
            function()
                require("telescope").extensions.file_browser.file_browser({ path = "%:h:p", select_buffer = true })
            end,
            desc = "Telescope File Browser",
        },
    },
}

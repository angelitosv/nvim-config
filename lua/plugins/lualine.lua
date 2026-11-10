return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        options = {
            globalstatus = true,
        },
        sections = {
            lualine_c = { { "filename", file_status = true, path = 1 } },
            lualine_x = { "diagnostics", "encoding", "fileformat", "filetype" },
        },
        inactive_winbar = {
            lualine_c = { "filename" },
        },
        tabline = {
            lualine_a = { "buffers" },
            lualine_b = { "branch" },
            lualine_c = {},
            lualine_x = {},
            lualine_y = {},
            lualine_z = { "tabs" },
        },
    },
}

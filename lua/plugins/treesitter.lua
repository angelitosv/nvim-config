-- nvim-treesitter is on the `main` branch, which no longer provides
-- `nvim-treesitter.config`. Parsers are installed explicitly and highlighting
-- is started per buffer.
return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install({
            "blade",
            "c",
            "cpp",
            "css",
            "go",
            "gomod",
            "gowork",
            "gosum",
            "html",
            "java",
            "javadoc",
            "javascript",
            "jsdoc",
            "json",
            "lua",
            "luadoc",
            "markdown",
            "markdown_inline",
            "php",
            "phpdoc",
            "python",
            "query",
            "rust",
            "sql",
            "typescript",
            "vim",
            "vimdoc",
            "xml",
            "yaml",
        })

        vim.api.nvim_create_autocmd("FileType", {
            desc = "Start treesitter highlighting and indentation",
            callback = function(ev)
                local ok = pcall(vim.treesitter.start, ev.buf)
                if ok then
                    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}

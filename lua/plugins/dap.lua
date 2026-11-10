return {
    "mfussenegger/nvim-dap",
    dependencies = {
        {
            "rcarriga/nvim-dap-ui",
            dependencies = { "nvim-neotest/nvim-nio" },
            config = function()
                require("dapui").setup()
            end,
        },
        {
            "leoluz/nvim-dap-go",
            ft = "go",
            config = function()
                require("dap-go").setup()
            end,
        },
    },
    keys = {
        {
            "<F5>",
            function()
                require("dap").continue()
            end,
            desc = "Debug: start/continue",
        },
        {
            "<F10>",
            function()
                require("dap").step_over()
            end,
            desc = "Debug: step over",
        },
        {
            "<F11>",
            function()
                require("dap").step_into()
            end,
            desc = "Debug: step into",
        },
        {
            "<F12>",
            function()
                require("dap").step_out()
            end,
            desc = "Debug: step out",
        },
        {
            "<leader>db",
            function()
                require("dap").toggle_breakpoint()
            end,
            desc = "Debug: toggle breakpoint",
        },
        {
            "<leader>dB",
            function()
                require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end,
            desc = "Debug: conditional breakpoint",
        },
        {
            "<leader>du",
            function()
                require("dapui").toggle()
            end,
            desc = "Debug: toggle UI",
        },
        {
            "<leader>de",
            function()
                require("dapui").eval()
            end,
            desc = "Debug: eval expression",
            mode = { "n", "v" },
        },
        {
            "<leader>dr",
            function()
                require("dap").restart()
            end,
            desc = "Debug: restart",
        },
        {
            "<leader>dt",
            function()
                require("dap").terminate()
            end,
            desc = "Debug: terminate",
        },
    },
    config = function()
        local dap = require("dap")
        local dapui = require("dapui")

        dap.listeners.after.event_initialized["dapui_config"] = function()
            dapui.open()
        end
        dap.listeners.before.event_terminated["dapui_config"] = function()
            dapui.close()
        end
        dap.listeners.before.event_exited["dapui_config"] = function()
            dapui.close()
        end

        vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
        vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
        vim.fn.sign_define("DapBreakpointRejected", { text = "●", texthl = "DiagnosticHint" })
        vim.fn.sign_define("DapLogPoint", { text = "◆", texthl = "DiagnosticInfo" })
        vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticInfo", linehl = "Visual" })
    end,
}

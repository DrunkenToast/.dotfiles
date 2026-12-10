local function js_debug_adapter()
    return {
        type = "server",
        host = "localhost",
        port = "${port}",
        executable = {
            command = "js-debug-adapter",
            args = { "${port}" },
        },
    }
end

return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "nvim-neotest/nvim-nio",
        {
            "rcarriga/nvim-dap-ui",
            keys = {
                { "<leader>du", function() require("dapui").toggle({}) end, desc = "Dap UI" },
                { "<leader>de", function() require("dapui").eval() end, desc = "Eval", mode = { "n", "v" } },
            },
            opts = {},
        },
        {
            "theHamsta/nvim-dap-virtual-text",
            opts = {},
        },
        {
            "jay-babu/mason-nvim-dap.nvim",
            dependencies = "mason-org/mason.nvim",
            cmd = { "DapInstall", "DapUninstall" },
            opts = {
                automatic_installation = true,
                handlers = {},
                ensure_installed = {},
            },
        },
    },

    keys = {
        {
            "<leader>dB",
            function() require("dap").set_breakpoint(vim.fn.input('Breakpoint condition: ')) end,
            desc =
            "Breakpoint Condition"
        },
        {
            "<leader>db",
            function() require("dap").toggle_breakpoint() end,
            desc =
            "Toggle Breakpoint"
        },
        {
            "<leader>dc",
            function() require("dap").continue() end,
            desc =
            "Continue"
        },
        {
            "<leader>dC",
            function() require("dap").run_to_cursor() end,
            desc =
            "Run to Cursor"
        },
        {
            "<leader>dg",
            function() require("dap").goto_() end,
            desc =
            "Go to line (no execute)"
        },
        {
            "<leader>di",
            function() require("dap").step_into() end,
            desc =
            "Step Into"
        },
        {
            "<leader>dj",
            function() require("dap").down() end,
            desc =
            "Down"
        },
        { "<leader>dk", function() require("dap").up() end, desc = "Up" },
        {
            "<leader>dl",
            function() require("dap").run_last() end,
            desc =
            "Run Last"
        },
        {
            "<leader>do",
            function() require("dap").step_out() end,
            desc =
            "Step Out"
        },
        {
            "<leader>dO",
            function() require("dap").step_over() end,
            desc =
            "Step Over"
        },
        {
            "<leader>dp",
            function() require("dap").pause() end,
            desc =
            "Pause"
        },
        {
            "<leader>dr",
            function() require("dap").repl.toggle() end,
            desc =
            "Toggle REPL"
        },
        {
            "<leader>ds",
            function() require("dap").session() end,
            desc =
            "Session"
        },
        {
            "<leader>dt",
            function() require("dap").terminate() end,
            desc =
            "Terminate"
        },
        {
            "<leader>dw",
            function() require("dap.ui.widgets").hover() end,
            desc =
            "Widgets"
        },
    },

    config = function()
        local dap = require("dap")
        local dapui = require("dapui")

        vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "Visual" })
        local icons = {
            Stopped = { "󰁕 ", "DiagnosticWarn", "DapStoppedLine" },
            Breakpoint = " ",
            BreakpointCondition = " ",
            BreakpointRejected = { " ", "DiagnosticError" },
            LogPoint = ".>",
        }
        for name, sign in pairs(icons) do
            sign = type(sign) == "table" and sign or { sign }
            vim.fn.sign_define(
                "Dap" .. name,
                { text = sign[1], texthl = sign[2] or "DiagnosticInfo", linehl = sign[3], numhl = sign[3] }
            )
        end

        dap.adapters["pwa-node"] = js_debug_adapter()
        dap.adapters["pwa-chrome"] = js_debug_adapter()

        for _, language in ipairs({ "typescript", "javascript", "svelte" }) do
            dap.configurations[language] = {
                {
                    type = "pwa-node",
                    request = "attach",
                    processId = function()
                        return require('dap.utils').pick_process({
                            filter = function(proc) return string.match(proc.name, ".*node.*") end })
                    end,
                    name = "Attach debugger to existing `node --inspect` process",
                    sourceMaps = true,
                    resolveSourceMapLocations = {
                        "${workspaceFolder}/**",
                        "!**/node_modules/**" },
                    cwd = "${workspaceFolder}/src",
                    skipFiles = { "${workspaceFolder}/node_modules/**/*.js" },
                },
                {
                    type = "pwa-chrome",
                    name = "Launch Chrome to debug client",
                    request = "launch",
                    url = "http://localhost:5173",
                    sourceMaps = true,
                    protocol = "inspector",
                    port = 9222,
                    webRoot = "${workspaceFolder}/src",
                    skipFiles = { "**/node_modules/**/*", "**/@vite/*", "**/src/client/*", "**/src/*" },
                },
                language == "javascript" and {
                    type = "pwa-node",
                    request = "launch",
                    name = "Launch file in new node process",
                    program = "${file}",
                    cwd = "${workspaceFolder}",
                } or nil,
            }
        end

        dap.adapters.coreclr = {
            type = 'executable',
            command = 'netcoredbg',
            args = { '--interpreter=vscode' }
        }

        dap.configurations.cs = {
            {
                type = "coreclr",
                name = "Attach - netcoredbg",
                request = "attach",
                processId = function()
                    return require('dap.utils').pick_process()
                end,
            },
            {
                type = "coreclr",
                name = "launch - netcoredbg",
                request = "launch",
                program = function()
                    return vim.fn.input('Path to dll', vim.fn.getcwd() .. '/bin/Debug/', 'file')
                end,
            },
        }

        dap.listeners.after.event_initialized["dapui_config"] = dapui.open
        dap.listeners.before.event_terminated["dapui_config"] = dapui.close
        dap.listeners.before.event_exited["dapui_config"] = dapui.close
    end,
}

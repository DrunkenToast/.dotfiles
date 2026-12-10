return {
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {
            check_ts = true,
        },
    },

    {
        "folke/todo-comments.nvim",
        event = "VeryLazy",
        cmd = { "TodoTrouble", "TodoTelescope" },
        dependencies = {
            "nvim-lua/plenary.nvim",
            "folke/trouble.nvim",
        },
        opts = {
            highlight = {
                pattern = [[.*<(KEYWORDS)\s*[:@]\s*]],
            },
            search = {
                pattern = [[\b(KEYWORDS)(:?:|\s+@\w+)]],
            },
        },
        keys = {
            { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "Open todos in Trouble", silent = true },
        },
    },

    {
        "folke/twilight.nvim",
        opts = {},
        keys = {
            { "<leader>z", "<cmd>Twilight<cr>", desc = "Twilight, dim inactive portions of code you're editing", silent = true },
        },
    },

    {
        "NvChad/nvim-colorizer.lua",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            filetypes = {
                "javascript",
                "typescript",
                "vue",
                "lua",
                "json",
                "toml",
                "svelte",
                "sass",
                "scss",
                css = { css = true },
                html = { names = false },
            },
            user_default_options = {
                tailwind = true,
                sass = { enable = false, parsers = { "css" } },
                names = false,
            },
        },
    },
}

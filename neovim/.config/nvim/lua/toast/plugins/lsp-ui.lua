return {
    {
        "nvimdev/lspsaga.nvim",
        event = "LspAttach",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
            "nvim-treesitter/nvim-treesitter",
        },
        opts = {
            symbol_in_winbar = {
                enable = false,
            },
        },
    },

    {
        "chrisgrieser/nvim-lsp-endhints",
        event = "LspAttach",
        opts = {
            icons = {
                type = "󰠱 ",
                parameter = "󰀫 ",
            },
        },
    },

    {
        "aznhe21/actions-preview.nvim",
        commit = "2b604b2",
        keys = {
            {
                "<leader>ca",
                function()
                    require("actions-preview").code_actions()
                end,
                desc = "Open code action menu",
                silent = true,
            },
        },
    },

    {
        "folke/trouble.nvim",
        cmd = "Trouble",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
            "folke/todo-comments.nvim",
        },
        opts = {
            focus = true,
            pinned = true,
            preview = {
                type = "split",
                relative = "win",
                position = "right",
                size = 0.3,
            },
        },
        keys = {
            { "<leader>xw", "<cmd>Trouble diagnostics toggle<cr>", desc = "Trouble. Workspace LSP diagnostics.", silent = true },
            { "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Trouble. Document/buffer LSP diagnostics.", silent = true },
            { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Trouble. Quickfix.", silent = true },
        },
    },
}

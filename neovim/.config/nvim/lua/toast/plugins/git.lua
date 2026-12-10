return {
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {},
    },

    {
        "sindrets/diffview.nvim",
        event = "VeryLazy",
        opts = {
            enhanced_diff_hl = true,
        },
    },

    {
        "f-person/git-blame.nvim",
        opts = {
            enabled = false,
            set_extmark_options = {
                priority = 10,
            },
        },
        keys = {
            { "<leader>tb", "<cmd>GitBlameToggle<cr>", desc = "Toggle git blame" },
        },
    },
}

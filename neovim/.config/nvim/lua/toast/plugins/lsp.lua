return {
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        dependencies = {
            {
                "mason-org/mason.nvim",
                build = function()
                    pcall(vim.cmd, "MasonUpdate")
                end,
            },
            "mason-org/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
            "Hoffs/omnisharp-extended-lsp.nvim",
        },
        config = function()
            local lsp = require("toast.lsp")
            require("mason").setup()
            require("mason-lspconfig").setup({
                ensure_installed = lsp.ensure_installed,
                automatic_enable = false,
            })
            lsp.setup()
        end,
    },

    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },
}

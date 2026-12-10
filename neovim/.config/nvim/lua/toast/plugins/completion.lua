local function path_cwd(params)
    local name = vim.api.nvim_buf_get_name(params.context.bufnr)
    if name == "" then
        return vim.fn.getcwd()
    end
    local dir = vim.fn.resolve(vim.fn.fnamemodify(name, ":p:h"))
    for _, tmp in ipairs({ vim.env.TMPDIR, "/tmp" }) do
        if tmp then
            local root = vim.fn.resolve(tmp):gsub("/$", "")
            if dir == root or vim.startswith(dir, root .. "/") then
                return vim.fn.getcwd()
            end
        end
    end
    return vim.fn.fnamemodify(name, ":p:h")
end

return {
    {
        "hrsh7th/nvim-cmp",
        event = { "InsertEnter", "CmdlineEnter" },
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-nvim-lua",
            "hrsh7th/cmp-cmdline",
            "saadparwaiz1/cmp_luasnip",
            "onsails/lspkind-nvim",
            {
                "L3MON4D3/LuaSnip",
                build = "make install_jsregexp",
                dependencies = { "rafamadriz/friendly-snippets" },
                config = function()
                    local loader = require("luasnip.loaders.from_vscode")
                    loader.lazy_load()
                    loader.lazy_load({ paths = { vim.fn.stdpath("config") .. "/snippets" } })
                end,
            },
        },
        config = function()
            local cmp = require("cmp")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<CR>"] = cmp.mapping.confirm({ select = false }),
                }),
                formatting = {
                    format = require("lspkind").cmp_format({
                        mode = "symbol",
                        menu = "",
                    }),
                },
                sources = cmp.config.sources({
                    { name = "lazydev", group_index = 0 },
                    { name = "luasnip" },
                    { name = "nvim_lsp" },
                    { name = "nvim_lua" },
                    { name = "buffer" },
                    { name = "path", option = { get_cwd = path_cwd } },
                    { name = "crates" },
                }),
                window = {
                    documentation = cmp.config.window.bordered(),
                },
            })

            local cmdline_completion = { completeopt = "menu,menuone,noinsert,noselect" }

            cmp.setup.cmdline("/", {
                completion = cmdline_completion,
                mapping = cmp.mapping.preset.cmdline(),
                sources = {
                    { name = "buffer" },
                },
            })

            cmp.setup.cmdline(":", {
                completion = cmdline_completion,
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({
                    { name = "path" },
                }, {
                    { name = "cmdline" },
                }),
            })
        end,
    },
}

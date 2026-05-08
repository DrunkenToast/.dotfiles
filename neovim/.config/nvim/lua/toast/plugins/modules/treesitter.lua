return {
    {
        'nvim-treesitter/nvim-treesitter',
        event = { "BufReadPost", "BufNewFile" },
        build = ':TSUpdate',
        dependencies = {
            'JoosepAlviste/nvim-ts-context-commentstring',
            'nvim-treesitter/nvim-treesitter-context',
        },
        config = function()
            vim.g.skip_ts_context_commentstring_module = true
            require('ts_context_commentstring').setup {}

            -- Set up mdx
            vim.filetype.add({ extension = { mdx = 'mdx' } })
            vim.treesitter.language.register('markdown', 'mdx')

            -- Treesitter context
            require('treesitter-context').setup({})

            -- Ensure core parsers are installed
            require('nvim-treesitter').install({ 'c', 'lua', 'vim', 'markdown', 'markdown_inline' })

            local hl_disabled = { c = true, cpp = true }

            -- Highlighting (replaces highlight.enable + disable list)
            vim.api.nvim_create_autocmd('FileType', {
                callback = function(args)
                    if not hl_disabled[vim.bo[args.buf].filetype] then
                        pcall(vim.treesitter.start, args.buf)
                    end
                end,
            })

            -- Indentation
            vim.api.nvim_create_autocmd('FileType', {
                callback = function()
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end,
            })

            -- Auto-install parser for current filetype (replaces auto_install)
            vim.api.nvim_create_autocmd('FileType', {
                callback = function(args)
                    local ft = vim.bo[args.buf].filetype
                    if ft and ft ~= '' then
                        pcall(require('nvim-treesitter').install, { ft })
                    end
                end,
            })
        end
    },
}

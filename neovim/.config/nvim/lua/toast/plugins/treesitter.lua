local highlight_disabled = { c = true, cpp = true }

local function attach(buf, lang)
    if not vim.api.nvim_buf_is_valid(buf) then
        return
    end
    if not highlight_disabled[lang] then
        pcall(vim.treesitter.start, buf, lang)
    end
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
end

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        event = { "BufReadPost", "BufNewFile" },
        build = ":TSUpdate",
        dependencies = {
            "JoosepAlviste/nvim-ts-context-commentstring",
            "nvim-treesitter/nvim-treesitter-context",
        },
        config = function()
            local ts = require("nvim-treesitter")

            vim.g.skip_ts_context_commentstring_module = true
            require("ts_context_commentstring").setup({ enable_autocmd = false })
            local get_option = vim.filetype.get_option
            vim.filetype.get_option = function(filetype, option)
                return option == "commentstring"
                    and require("ts_context_commentstring.internal").calculate_commentstring()
                    or get_option(filetype, option)
            end

            require("treesitter-context").setup({})

            ts.install({ "c", "lua", "vim", "markdown", "markdown_inline" })

            local available = {}
            for _, lang in ipairs(ts.get_available()) do
                available[lang] = true
            end

            local function on_filetype(buf, filetype)
                local lang = vim.treesitter.language.get_lang(filetype)
                if not lang or not available[lang] then
                    return
                end
                if vim.list_contains(ts.get_installed(), lang) then
                    attach(buf, lang)
                else
                    ts.install({ lang }):await(function()
                        vim.schedule(function()
                            attach(buf, lang)
                        end)
                    end)
                end
            end

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("toast_treesitter", { clear = true }),
                callback = function(args)
                    on_filetype(args.buf, args.match)
                end,
            })

            for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype ~= "" then
                    on_filetype(buf, vim.bo[buf].filetype)
                end
            end
        end,
    },
}

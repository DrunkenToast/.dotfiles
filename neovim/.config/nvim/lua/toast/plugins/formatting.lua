return {
    {
        "stevearc/conform.nvim",
        event = { "BufReadPost", "BufNewFile" },
        cmd = { "ConformInfo", "Format" },
        config = function()
            local conform = require("conform")

            local function first(bufnr, ...)
                for i = 1, select("#", ...) do
                    local formatter = select(i, ...)
                    if conform.get_formatter_info(formatter, bufnr).available then
                        return formatter
                    end
                end
                return select(1, ...)
            end

            local function js(bufnr)
                return { first(bufnr, "oxfmt", "prettier", "prettierd"), "oxlint" }
            end

            conform.setup({
                formatters_by_ft = {
                    cs = { "csharpier" },
                    javascript = js,
                    vue = js,
                    typescript = js,
                    typescriptreact = js,
                    astro = js,
                    json = js,
                    html = js,
                    css = js,
                    scss = js,
                    sass = js,
                    gdscript = { "gdformat" },
                    nix = { "nixpkgs_fmt" },
                },
                format_on_save = {
                    timeout_ms = 500,
                    lsp_format = "fallback",
                    quiet = true,
                },
            })

            vim.api.nvim_create_user_command("Format", function(args)
                local range = nil
                if args.count ~= -1 then
                    local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
                    range = {
                        start = { args.line1, 0 },
                        ["end"] = { args.line2, end_line:len() },
                    }
                end
                conform.format({ async = true, lsp_format = "fallback", range = range })
            end, { range = true })
        end,
    },
}

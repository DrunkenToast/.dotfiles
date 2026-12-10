local M = {}

M.servers = {
    "angularls",
    "astro",
    "css_variables",
    "cssls",
    "emmet_language_server",
    "eslint",
    "gdscript",
    "html",
    "kotlin_language_server",
    "lua_ls",
    "marksman",
    "nil_ls",
    "omnisharp",
    "oxfmt",
    "oxlint",
    "pylsp",
    "sourcekit",
    "tailwindcss",
    "vtsls",
    "vue_ls",
}

M.ensure_installed = {
    "eslint",
    "lua_ls",
    "marksman",
    "rust_analyzer",
    "vtsls",
    "vue_ls",
}

local function diagnostics()
    local sev = vim.diagnostic.severity
    vim.diagnostic.config({
        signs = {
            text = {
                [sev.ERROR] = "",
                [sev.WARN] = "",
                [sev.INFO] = "",
                [sev.HINT] = "",
            },
            numhl = {
                [sev.ERROR] = "WarningMsg",
            },
        },
        underline = true,
        update_in_insert = true,
        severity_sort = true,
        virtual_text = true,
        virtual_lines = false,
    })
end

M.toggle_virtual_lines = function()
    local lines = not vim.diagnostic.config().virtual_lines
    vim.diagnostic.config({ virtual_lines = lines, virtual_text = not lines })
end

local function keymaps(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    local buf = event.buf
    local function map(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { buffer = buf, silent = true, desc = desc })
    end

    map("gd", vim.lsp.buf.definition, "LSP definition")
    map("gD", vim.lsp.buf.declaration, "LSP declaration")
    map("gi", vim.lsp.buf.implementation, "LSP implementation")
    map("go", vim.lsp.buf.type_definition, "LSP type definition")
    map("gs", vim.lsp.buf.signature_help, "LSP signature help")
    map("gr", "<cmd>Trouble lsp_references<cr>", "LSP references in Trouble")
    map("<leader>e", vim.diagnostic.open_float, "Line diagnostics")
    map("<leader>bf", function() vim.lsp.buf.format({ async = true }) end, "LSP format buffer")
    map("<leader>i", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
    end, "Toggle inlay hints")
    map("<leader>r", "<cmd>Lspsaga rename<cr>", "LSP rename")

    if vim.bo[buf].filetype == "rust" then
        map("K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Rust hover actions")
    else
        map("K", "<cmd>Lspsaga hover_doc<cr>", "LSP hover")
    end

    if client and client.name == "eslint" then
        vim.api.nvim_create_autocmd("BufWritePre", {
            group = vim.api.nvim_create_augroup("toast_eslint_fix_" .. buf, { clear = true }),
            buffer = buf,
            command = "LspEslintFixAll",
        })
    end
end

M.setup = function()
    diagnostics()
    vim.lsp.log.set_level(vim.log.levels.ERROR)

    vim.lsp.config("*", {
        detached = false,
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("toast_lsp_attach", { clear = true }),
        callback = function(event)
            vim.lsp.inlay_hint.enable(true)
            keymaps(event)
        end,
    })

    vim.lsp.enable(M.servers)
end

return M

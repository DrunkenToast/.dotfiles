return {
    on_attach = function(_, bufnr)
        local ext = require("omnisharp_extended")
        local opts = { buffer = bufnr, silent = true }
        vim.keymap.set("n", "gd", ext.lsp_definition, opts)
        vim.keymap.set("n", "gi", ext.lsp_implementation, opts)
        vim.keymap.set("n", "go", ext.lsp_type_definition, opts)
    end,
}

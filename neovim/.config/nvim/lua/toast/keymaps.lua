vim.keymap.set("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("v", "<C-C>", [["+y]], { desc = "Copy to system clipboard", silent = true })

vim.keymap.set("n", "<leader>tl", function()
    require("toast.lsp").toggle_virtual_lines()
end, { desc = "Toggle diagnostic virtual lines", silent = true })

for _, lhs in ipairs({ "grn", "gra", "grr", "gri", "grt", "grx" }) do
    pcall(vim.keymap.del, "n", lhs)
    pcall(vim.keymap.del, "x", lhs)
end

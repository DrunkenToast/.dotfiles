vim.filetype.add({
    extension = {
        mdx = "mdx",
    },
    filename = {
        ["Appfile"] = "ruby",
        ["Deliverfile"] = "ruby",
        ["Fastfile"] = "ruby",
        ["Gymfile"] = "ruby",
        ["Matchfile"] = "ruby",
        ["Snapfile"] = "ruby",
        ["Scanfile"] = "ruby",
    },
})

vim.treesitter.language.register("markdown", "mdx")

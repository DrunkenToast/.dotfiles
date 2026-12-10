local function ollama_status()
    if not package.loaded.ollama then
        return ""
    end
    local status = require("ollama").status()
    if status == "IDLE" then
        return "💤"
    elseif status == "WORKING" then
        return "⚡️"
    end
    return ""
end

return {
    {
        "nvim-lualine/lualine.nvim",
        event = "VimEnter",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                theme = "gruvbox",
                component_separators = "|",
                section_separators = { left = "", right = "" },
            },
            sections = {
                lualine_b = { "filename" },
                lualine_c = { "branch", "diff", "diagnostics" },
                lualine_x = { "filetype", ollama_status },
            },
        },
    },

    {
        "sphamba/smear-cursor.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            stiffness = 0.8,
            trailing_stiffness = 0.6,
            stiffness_insert_mode = 0.7,
            trailing_stiffness_insert_mode = 0.7,
            damping = 0.95,
            damping_insert_mode = 0.95,
            distance_stop_animating = 0.5,
        },
    },
}

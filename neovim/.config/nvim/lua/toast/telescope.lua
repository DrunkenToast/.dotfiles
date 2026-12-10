local M = {}

M.project_files = function()
    local builtin = require("telescope.builtin")
    local ok = pcall(builtin.git_files, { use_git_root = true, show_untracked = true })
    if not ok then
        builtin.find_files()
    end
end

M.project_live_grep = function()
    require("telescope.builtin").live_grep()
end

return M

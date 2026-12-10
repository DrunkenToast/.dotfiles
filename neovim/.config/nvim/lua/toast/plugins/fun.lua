return {
    {
        "nomnivore/ollama.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        cmd = { "Ollama", "OllamaModel", "OllamaServe", "OllamaServeStop" },
        keys = {
            {
                "<leader>or",
                ":<c-u>lua require('ollama').prompt('Replace_Code')<cr>",
                desc = "ollama prompt",
                mode = { "n", "v" },
            },
            {
                "<leader>og",
                ":<c-u>lua require('ollama').prompt('Generate_Code')<cr>",
                desc = "ollama Generate Code",
                mode = { "n", "v" },
            },
        },
        opts = {
            model = "gpt-oss:20b",
            url = "http://127.0.0.1:11434",
            serve = {
                on_start = false,
                command = "ollama",
                args = { "serve" },
                stop_command = "pkill",
                stop_args = { "-SIGTERM", "ollama" },
            },
            prompts = {
                Replace_Code = {
                    prompt = "Modify this $ftype code in the following way: $input\n\n"
                        .. "Respond EXACTLY in this format:\n```$ftype\n<your code>\n```"
                        .. "\n\n```$ftype\n$sel```",
                    action = "replace",
                },
                Generate_Code = {
                    prompt = "Generate $ftype code that does the following: $input\n\n"
                        .. "Respond EXACTLY in this format:\n```$ftype\n<your code>\n```",
                    action = "insert",
                },
            },
        },
    },

    {
        "eandrju/cellular-automaton.nvim",
        keys = {
            { "<leader>gol", "<cmd>CellularAutomaton game_of_life<cr>", desc = "Well, fml. Let it rain", silent = true },
            { "<leader>fml", "<cmd>CellularAutomaton make_it_rain<cr>", desc = "Well, fml. Let it rain", silent = true },
        },
    },

    {
        "Febri-i/snake.nvim",
        dependencies = { "Febri-i/fscreen.nvim" },
        cmd = "SnakeStart",
        opts = {},
    },

    {
        "andweeb/presence.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            auto_update = true,
            neovim_image_text = "Wasted more time on the editor itself",
            main_image = "neovim",
            client_id = "793271441293967371",
            debounce_timeout = 10,
            enable_line_number = false,
            blacklist = {},
            buttons = false,
            file_assets = {},
            editing_text = "Editing madness",
            file_explorer_text = "Browsing %s",
            git_commit_text = "Committing changes",
            plugin_manager_text = "Managing plugins",
            reading_text = "Reading %s",
            workspace_text = "Working on %s",
            line_number_text = "Line %s out of %s",
        },
    },
}

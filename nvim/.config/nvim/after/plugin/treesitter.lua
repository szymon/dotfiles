require("nvim-treesitter").setup({
    indent = {
        enable = true,
        -- disable = { "javascript" },
    },

    ensure_installed = {
        "html",
        "javascript",
        "json",
        "markdown",
        "python",
        "query",
        "rust",
        "toml",
        "yaml",
        "nix",
        "lua",
        "css",
        "bash",
        "dockerfile",
        "templ",
        "zig",
        "go",
        "sql"
    },

    highlight = {
        enable = true,
        additional_vim_regex_highlighting = true,
    },

    refactor = {
        highlight_definitions = { enable = true },
        highlight_current_scope = { enable = false },
    },

    incremental_selection = { enable = false },

    playground = {
        enable = true,
        updatetime = 25,
    },

    textobjects = {
        enable = true,
        lookahead = true,
        keymaps = {},
    },
})

-- vim.treesitter.language.register("sql", { "sql", "psql" })
-- vim.treesitter.language.add("sql", { path = "/Users/srams/code/tree-sitter-sql/sql.so" })

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "*" },
    callback = function()
        local filetype = vim.bo.filetype
        if filetype and filetype ~= "" then
            local success = pcall(function()
                vim.treesitter.start()
            end)
            if not success then
                return
            end
        end
    end,
})

vim.api.nvim_create_autocmd("User", {
    pattern = "TSUpdate",
    callback = function()
        local parsers = require("nvim-treesitter.parsers")

        parsers.go.install_info = {
            path = "~/code/tree-sitter-go/", -- your checkout on the PR #193 branch
            generate = true,        -- regenerate parser.c from grammar.js
        }
        parsers.sql.install_info = {
            path = "~/code/tree-sitter-sql/",
            generate = true,
        }
    end,
})

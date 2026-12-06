require('telescope').setup({
    defaults = {
        path_display = { "filename_first" },
        mappings = {
            i = {
                -- macOS-style prompt editing: Option+Backspace deletes a word, Cmd+Backspace the whole line.
                -- Terminals send Cmd+Backspace as <C-u> or <D-BS>; free <C-u> from preview scrolling.
                ["<M-BS>"] = { "<C-S-w>", type = "command" },
                ["<D-BS>"] = { "<C-u>", type = "command" },
                ["<C-u>"] = false,
            },
        },
    },
    pickers = {
        -- Include dotfiles (.github, .env.example) but not .git internals; still respects .gitignore.
        find_files = { find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" } },
    },
})
require('telescope').load_extension('fzf')

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set('n', '<leader>ps', function()
        builtin.grep_string({ search = vim.fn.input("Grep > ") });
end)
vim.keymap.set('n', '<leader>pg', builtin.live_grep, { desc = "Live grep" })

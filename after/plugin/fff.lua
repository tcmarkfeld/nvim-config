vim.keymap.set('n', '<leader>pf', function() require('fff').find_files() end, { desc = "Find files" })
vim.keymap.set('n', '<leader>pg', function() require('fff').live_grep() end, { desc = "Live grep" })
vim.keymap.set({ 'n', 'x' }, '<leader>pw', function() require('fff').live_grep_under_cursor() end, { desc = "Grep word / selection" })

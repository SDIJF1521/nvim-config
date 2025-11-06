local builtin = require('telescope.builtin')

-- 进入telescope页面会是插入模式，回到正常模式就可以用j和k来移动了

vim.keymap.set('n', '<leader>ee', builtin.find_files, {})
vim.keymap.set('n', '<leader>eg', builtin.live_grep, {})  -- 环境里要安装ripgrep
vim.keymap.set('n', '<leader>eb', builtin.buffers, {})
vim.keymap.set('n', '<leader>eh', builtin.help_tags, {})

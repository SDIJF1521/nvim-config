local dap = require('dap')
local dapui = require('dapui')
vim.g.mapleader = " "
local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- 插入模式
keymap.set("i","jk","<ESC>")

-- 视觉模式
keymap.set("v","J",":m '>+1<CR>gv=gv'")
keymap.set("v","K",":m '<-2<CR>gv=gv'")

-- 窗口
keymap.set("n","<leader>sv","<C-w>v")
keymap.set("n","<leader>sh","<C-w>s")

-- 调出终端
keymap.set("n", "<C-S>", function()
  -- 水平分割窗口 + 限制高度为 20 行 + 打开终端
  vim.cmd("split | resize 12 | terminal")
end)
-- 取消高亮
keymap.set("n","<leader>nh",":nohl<CR>")

-- 切换buffer
keymap.set("n", "<C-L>", ":bnext<CR>")
keymap.set("n", "<C-H>", ":bprevious<CR>")
-- 目录树
keymap.set("n", "<leader>f", ":NvimTreeToggle<CR>")

-- ========================= 基础调试控制 =========================
keymap.set('n', '<F5>', dap.continue, opts)          -- 启动/继续调试
keymap.set('n', '<F10>', dap.step_over, opts)        -- 单步跳过
keymap.set('n', '<F11>', dap.step_into, opts)        -- 单步进入
keymap.set('n', '<F12>', dap.step_out, opts)         -- 单步退出
keymap.set('n', '<Leader>db', dap.toggle_breakpoint, opts) -- 切换断点
keymap.set('n', '<Leader>dB', function()             -- 条件断点
  dap.set_breakpoint(vim.fn.input('断点条件: '))
end, opts)
keymap.set('n', '<Leader>dl', dap.run_last, opts)     -- 重新运行上次调试

-- ======================== 调试面板控制 ========================
-- 1. 切换 dap-ui 显示
keymap.set('n', '<Leader>du', dapui.toggle, opts)

-- 2. 添加监视表达式
keymap.set('n', '<Leader>dw', function()
  dapui.elements.watches.add(vim.fn.input('监视表达式: '))
end, opts)

-- ========================= Telescope 集成 =========================
keymap.set('n', '<Leader>ds', '<Cmd>Telescope dap frames<CR>', opts)      -- 查看栈帧
keymap.set('n', '<Leader>dc', '<Cmd>Telescope dap commands<CR>', opts)     -- 调试命令
keymap.set('n', '<Leader>dC', '<Cmd>Telescope dap configurations<CR>', opts) -- 选择配置


-- 设置 LSP 快捷键和悬停等配置
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(ev)
    -- 启用悬停、跳转等快捷键
    local opts = { buffer = ev.buf }
    
    -- 悬停显示文档
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    
    -- 跳转到定义
    vim.keymap.set('n', 'td', vim.lsp.buf.definition, opts)
    
    -- 跳转到类型定义
    vim.keymap.set('n', 'tD', vim.lsp.buf.type_definition, opts)
    
    -- 显示引用
    vim.keymap.set('n', 'tr', vim.lsp.buf.references, opts)
    
    -- 跳转到声明
    vim.keymap.set('n', 'tI', vim.lsp.buf.implementation, opts)
    
    -- 显示代码操作
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
    
    -- 重命名符号
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    
    -- 格式化代码
    vim.keymap.set('n', '<leader>g', function()
      vim.lsp.buf.format { async = true }
    end, opts)
    
    -- 显示参数信息
    vim.keymap.set('i', '<C-h>', vim.lsp.buf.signature_help, opts)
    
    -- 诊断相关
    vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)
    vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)
    vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, opts)
    
    -- 显示行诊断信息
    vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, opts)
  end,
})
keymap.set("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Toggle MD Preview" })

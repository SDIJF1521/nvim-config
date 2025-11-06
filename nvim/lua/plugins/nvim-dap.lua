-- 导入核心模块
local dap = require('dap')
local dapui = require('dapui')
local virtual_text = require('nvim-dap-virtual-text')
local vim = vim
-- ========================= 基础配置 =========================
-- 调试图标设置（需要 nerdfont 字体）
vim.fn.sign_define('DapBreakpoint', { text = '🔴', texthl = '', linehl = '', numhl = '' })
vim.fn.sign_define('DapBreakpointCondition', { text = '🟡', texthl = '', linehl = '', numhl = '' })
vim.fn.sign_define('DapLogPoint', { text = '🔵', texthl = '', linehl = '', numhl = '' })
vim.fn.sign_define('DapStopped', { text = '▶️', texthl = '', linehl = 'debugPC', numhl = '' })
vim.fn.sign_define('DapBreakpointRejected', { text = '❌', texthl = '', linehl = '', numhl = '' })

-- ========================= 语言适配器配置 =========================
-- 1. Python 调试（依赖 debugpy）
require('dap-python').setup('python')  -- 虚拟环境路径可替换
dap.configurations.python = {
  {
    type = 'python',
    request = 'launch',
    name = '运行当前文件',
    program = '${file}',
    pythonPath = function()
      local venv = vim.fn.getcwd() .. '/venv/bin/python'
      return vim.fn.filereadable(venv) == 1 and venv or 'python'
    end,
    console = "integratedTerminal", -- 启用终端输入
  },
}

-- 2. C/C++/Rust 调试（依赖 codelldb）
dap.adapters.codelldb = {
  type = 'server',
  port = '${port}',
  executable = {
    command = '/home/kali/.local/share/nvim/mason/packages/codelldb/extension/adapter/codelldb',  -- 替换为实际路径
    args = { '--port', '${port}' },
  },
}
dap.configurations.cpp = {
  {
    name = '启动可执行文件',
    type = 'codelldb',
    request = 'launch',
    program = function()
      return vim.fn.input('可执行文件路径: ', vim.fn.getcwd() .. '/', 'file')
    end,
    cwd = '${workspaceFolder}',
    stopOnEntry = false,
  },
}
dap.configurations.c = dap.configurations.cpp
dap.configurations.rust = dap.configurations.cpp

-- 3. JavaScript/TypeScript 调试（依赖 node-debug2-adapter）
dap.adapters.node2 = {
  type = 'executable',
  command = 'node',
  args = { os.getenv('HOME') .. '/path/to/node-debug2-adapter/out/src/nodeDebug.js' },
}
dap.configurations.javascript = {
  {
    name = '启动 Node.js',
    type = 'node2',
    request = 'launch',
    program = '${file}',
    cwd = vim.fn.getcwd(),
  },
}
dap.configurations.typescript = dap.configurations.javascript

-- ========================= 增强 UI 配置 =========================
-- dap-ui 布局
dapui.setup({
  layouts = {
    {
      elements = { 'scopes', 'breakpoints', 'stacks', 'watches' },
      size = 40,
      position = 'left',
    },
    {
      elements = { 'repl', 'console' },
      size = 15,
      position = 'bottom',
    },
  },
})

-- 虚拟文本
virtual_text.setup({
  enabled = true,
  highlight_changed_variables = true,
  show_stop_reason = true,
})

-- 自动联动 dap-ui
dap.listeners.after.event_initialized['dapui_config'] = function() dapui.open() end
dap.listeners.before.event_terminated['dapui_config'] = function() dapui.close() end
dap.listeners.before.event_exited['dapui_config'] = function() dapui.close() end

-- 加载 telescope-dap 扩展（如果安装）
pcall(require('telescope').load_extension, 'dap')

-- 引入快捷键配置（关键：加载单独的键位文件）
require('core.keymaps')


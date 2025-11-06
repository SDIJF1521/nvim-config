local opt = vim.opt

-- 行号
opt.relativenumber = true
opt.number = true

-- 缩进
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

-- 防止包裹
opt.wrap = false

-- 光标行
opt.cursorline = true

-- 其用鼠标
opt.mouse:append("a")

-- 系统粘贴板
opt.clipboard:append("unnamedplus")

-- 默认新出口右和下
opt.splitright = true
opt.splitbelow = true

-- 搜索
opt.ignorecase = true
opt.smartcase = true

-- 外观
opt.termguicolors = true
opt.signcolumn = "yes"
opt.termguicolors = true
vim.cmd[[colorscheme tokyonight-moon]]

vim.diagnostic.config({
  virtual_text = true,  -- 显示虚拟文本
  signs = true,         -- 显示诊断符号
  underline = true,     -- 在错误下方显示下划线
  update_in_insert = false, -- 不在插入模式更新诊断
  severity_sort = true, -- 按严重程度排序
})

-- 设置诊断符号
local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

-- 悬停窗口配置
vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
  vim.lsp.handlers.hover, {
    border = "rounded",  -- 圆角边框
  }
)

-- 签名帮助配置
vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(
  vim.lsp.handlers.signature_help, {
    border = "rounded",
  }
)

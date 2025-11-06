require('nvim-treesitter.configs').setup {
  ensure_installed = { "vim", "bash", "c", "cpp", "javascript", "json", "lua", "python" },
  auto_install = true,
  indent = { enable = true },
  highlight = { enable = true }, -- 语法高亮是彩虹括号的基础
}

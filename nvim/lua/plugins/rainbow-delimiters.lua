-- 导入 rainbow-delimiters 核心模块
local rainbow_delimiters = require 'rainbow-delimiters'

-- 配置彩虹括号的核心规则
vim.g.rainbow_delimiters = {
  -- 策略配置：定义不同文件类型的彩虹括号应用策略
  strategy = {
    -- 全局策略：所有未单独配置的文件类型都使用此策略
    [''] = rainbow_delimiters.strategy['global'],
    -- 可针对特定文件类型单独设置策略（示例）
    -- lua = rainbow_delimiters.strategy['local'],  -- 局部策略（仅对当前作用域生效）
  },

  -- 查询配置：指定不同文件类型使用的语法查询规则
  query = {
    -- 全局查询规则：适用于大多数编程语言
    [''] = 'rainbow-delimiters',
    -- 针对特定文件类型的查询规则（插件已内置，按需添加）
    lua = 'rainbow-blocks',  -- Lua 语言的特殊查询（支持代码块）
    -- python = 'rainbow-parens',  -- Python 可使用默认括号查询
  },

  -- 高亮配置：定义不同层级括号的颜色
  highlight = {
    'RainbowDelimiterRed',    -- 第 1 层：红色
    'RainbowDelimiterGreen',  -- 第 2 层：绿色
    'RainbowDelimiterBlue',   -- 第 3 层：蓝色
    'RainbowDelimiterYellow', -- 第 4 层：黄色
    'RainbowDelimiterMagenta',-- 第 5 层：品红
    'RainbowDelimiterCyan',   -- 第 6 层：青色
  },

  -- 黑/白名单配置（可选）
  -- blacklist = { 'c', 'cpp' },  -- 禁止在这些文件类型中启用
  -- whitelist = { 'lua', 'python' },  -- 仅在这些文件类型中启用
}

-- 可选：手动定义高亮组颜色（覆盖主题默认值，确保颜色可见）
local function setup_highlights()
  local colors = {
    '#ff6b6b',  -- 红色（较柔和）
    '#4ec9b0',  -- 绿色
    '#569cd6',  -- 蓝色
    '#ffd700',  -- 黄色
    '#c586c0',  -- 品红
    '#9cdcfe',  -- 青色
  }

  for i, color in ipairs(colors) do
    vim.cmd(string.format(
      'hi RainbowDelimiter%s guifg=%s ctermfg=%s',
      i == 1 and 'Red' or
      i == 2 and 'Green' or
      i == 3 and 'Blue' or
      i == 4 and 'Yellow' or
      i == 5 and 'Magenta' or
      i == 6 and 'Cyan',
      color,  -- GUI 颜色（真彩色终端）
      i + 9   -- 终端 256 色（10-15 对应红-青）
    ))
  end
end

-- 初始化时设置高亮
setup_highlights()


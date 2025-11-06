# Neovim 配置使用文档

## 🚀 快速开始

### 系统要求
- **Neovim**: v0.11.4 或更高版本
- **操作系统**: Windows/Linux/macOS
- **Git**: 用于插件管理
- **Python 3**: 用于某些插件支持

### 安装步骤
1. **克隆配置到配置目录**
   ```bash
   # Windows
   git clone https://github.com/SDIJF1521/nvim-config.git %USERPROFILE%\AppData\Local\nvim
   
   # Linux/Mac
   git clone https://github.com/SDIJF1521/nvim-config.git ~/.config/nvim
   ```

2. **安装插件管理器**
   进入 Neovim 后执行：
   ```vim
   :PackerInstall
   ```

3. **安装 LSP 支持**
   - 进入 Neovim 执行：`:Mason`
   - 安装 `codelldb`（用于调试）
   - 安装相应语言的 LSP 服务器

4. **安装调试支持**
   ```bash
   # Python 调试支持
   pip3 install debugpy
   
   # 安装 clang 支持 C/C++ LSP
   # Windows: 下载 LLVM
   # Linux: sudo apt install clang
   ```

5. **重启 Neovim**
   所有配置将自动加载

## 📁 目录结构

```
nvim/
├── init.lua                    # 主入口文件
├── lua/
│   ├── core/
│   │   ├── keymaps.lua        # 快捷键配置
│   │   └── options.lua        # 编辑器选项
│   ├── language-code/
│   │   └── c_c++.lua          # C/C++ 语言支持
│   └── plugins/               # 插件配置
│       ├── alpha-nvim.lua     # 启动界面
│       ├── autopairs.lua      # 自动括号配对
│       ├── bufferline.lua     # 缓冲区标签
│       ├── cmp.lua           # 自动补全
│       ├── comment.lua       # 注释功能
│       ├── gitsigns.lua      # Git 集成
│       ├── lsp.lua           # LSP 配置
│       ├── lualine.lua       # 状态栏
│       ├── markdown-preview.lua # Markdown 预览
│       ├── nvim-dap.lua      # 调试器
│       ├── nvim-tree.lua     # 文件树
│       ├── plugins-setup.lua # 插件管理
│       ├── rainbow-delimiters.lua # 彩虹括号
│       ├── telescope.lua     # 模糊搜索
│       └── treesitter.lua    # 语法高亮
└── plugin/
    └── packer_compiled.lua    # 插件编译文件
```

## ⚙️ 核心功能

### 编辑器设置
- **主题**: Tokyo Night Moon
- **行号**: 相对行号 + 绝对行号
- **缩进**: 2 空格缩进，自动缩进
- **鼠标**: 完全支持鼠标操作
- **剪贴板**: 系统集成剪贴板
- **分屏**: 默认右侧和下方分屏

### 快捷键速查

#### 基础操作
| 快捷键 | 功能 |
|--------|------|
| `jk` | 退出插入模式 |
| `<leader>sv` | 垂直分屏 |
| `<leader>sh` | 水平分屏 |
| `<C-S>` | 打开终端（12行高度） |
| `<leader>nh` | 取消搜索高亮 |
| `<leader>f` | 开关文件树 |

#### 缓冲区操作
| 快捷键 | 功能 |
|--------|------|
| `<C-L>` | 下一个缓冲区 |
| `<C-H>` | 上一个缓冲区 |

#### 视觉模式
| 快捷键 | 功能 |
|--------|------|
| `J` | 向下移动选中行 |
| `K` | 向上移动选中行 |

#### Telescope 搜索
| 快捷键 | 功能 |
|--------|------|
| `<leader>ee` | 查找文件 |
| `<leader>eg` | 实时搜索（需要 ripgrep） |
| `<leader>eb` | 查看缓冲区 |
| `<leader>eh` | 查看帮助标签 |

#### LSP 功能
| 快捷键 | 功能 |
|--------|------|
| `K` | 悬停文档 |
| `td` | 跳转到定义 |
| `tD` | 跳转到类型定义 |
| `tr` | 查看引用 |
| `tI` | 跳转到实现 |
| `<leader>ca` | 代码操作 |
| `<leader>rn` | 重命名符号 |
| `<leader>g` | 格式化代码 |
| `<C-h>` | 参数信息（插入模式） |
| `[d` | 上一个诊断 |
| `]d` | 下一个诊断 |
| `<leader>q` | 诊断列表 |
| `<leader>e` | 显示行诊断 |

#### 调试功能
| 快捷键 | 功能 |
|--------|------|
| `<F5>` | 启动/继续调试 |
| `<F10>` | 单步跳过 |
| `<F11>` | 单步进入 |
| `<F12>` | 单步退出 |
| `<leader>db` | 切换断点 |
| `<leader>dB` | 条件断点 |
| `<leader>dl` | 重新运行调试 |
| `<leader>du` | 开关调试面板 |
| `<leader>dw` | 添加监视表达式 |
| `<leader>ds` | 查看栈帧 |
| `<leader>dc` | 调试命令 |
| `<leader>dC` | 选择调试配置 |

#### Markdown
| 快捷键 | 功能 |
|--------|------|
| `<leader>mp` | Markdown 预览开关 |

## 🛠️ 插件功能详解

### 1. 文件管理
- **nvim-tree**: 文件树浏览器
- **telescope**: 模糊搜索神器
- **bufferline**: 缓冲区标签管理

### 2. 代码编辑
- **nvim-treesitter**: 语法高亮和解析
- **nvim-cmp**: 自动补全
- **autopairs**: 自动括号配对
- **comment**: 快速注释/取消注释
- **rainbow-delimiters**: 彩虹括号

### 3. 代码导航
- **LSP**: 语言服务器协议支持
- **telescope**: 符号搜索、定义跳转

### 4. 版本控制
- **gitsigns**: Git 集成，显示修改标记

### 5. 调试支持
- **nvim-dap**: 调试适配器协议
- **debugpy**: Python 调试支持
- **codelldb**: C/C++/Rust 调试支持

### 6. UI 美化
- **lualine**: 状态栏
- **alpha-nvim**: 启动界面
- **tokyonight**: 主题配色

## 🔧 语言支持

### C/C++
- LSP: clangd
- 调试: codelldb
- 构建: 自动编译支持

### Python
- LSP: pyright
- 调试: debugpy
- 格式化: black

### 其他语言
通过 Mason 安装对应的 LSP 服务器即可支持更多语言

## 📋 常用命令

### Packer 插件管理
```vim
:PackerInstall    # 安装插件
:PackerUpdate     # 更新插件
:PackerSync       # 同步插件
:PackerClean      # 清理插件
```

### Mason LSP 管理
```vim
:Mason             # 打开 Mason 界面
:MasonInstall      # 安装 LSP 服务器
:MasonUninstall    # 卸载 LSP 服务器
```

### 调试命令
```vim
:DapContinue       # 继续调试
:DapToggleBreakpoint # 切换断点
:DapStepOver       # 单步跳过
:DapStepInto       # 单步进入
```

## 🔍 故障排除

### 常见问题

1. **插件无法安装**
   - 检查网络连接
   - 确保 Git 已安装
   - 手动运行 `:PackerInstall`

2. **LSP 无法工作**
   - 检查 Mason 中是否安装了对应语言的 LSP
   - 确保语言运行时已安装（如 Python、Node.js）

3. **调试器无法启动**
   - 确认已安装对应语言的调试适配器
   - 检查调试配置文件

4. **颜色主题显示异常**
   - 确保终端支持真彩色
   - 检查 `TERM` 环境变量

## 📚 推荐学习资源

- [Neovim 官方文档](https://neovim.io/doc/)
- [Lua 配置指南](https://github.com/nanotee/nvim-lua-guide)
- [Telescope 文档](https://github.com/nvim-telescope/telescope.nvim)
- [LSP 配置指南](https://github.com/neovim/nvim-lspconfig)

## 📝 更新日志

- **v1.0**: 基础配置完成，支持 C/C++ 和 Python
- **后续**: 根据使用体验持续优化

---

**注意**: 这是一个个人配置，欢迎根据需要进行修改和定制。如有问题，请提交 Issue 或 Pull Request。

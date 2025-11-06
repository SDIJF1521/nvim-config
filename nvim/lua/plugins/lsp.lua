vim.deprecate = function() end
require("mason").setup({
  ui = {
      icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗"
      }
  }
})

require("mason-lspconfig").setup({
  -- 确保安装Python LSP服务器（pyright）和Lua服务器
  ensure_installed = {
    "lua_ls",
    "pyright" , -- 添加Python LSP服务器
    "clangd",
  },
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Lua语言服务器配置
require("lspconfig").lua_ls.setup {
  capabilities = capabilities,
}

-- Python语言服务器配置（pyright）
require("lspconfig").pyright.setup {
  capabilities = capabilities,
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",  -- 只检查打开的文件，提高性能
      }
    }
  }
}

-- 统一编译函数：自动识别 C(.c)/C++(.cpp)，按下 <C-r> 触发
local cc_compile = function()
  local current_file = vim.fn.expand("%")  -- 当前文件路径
  local file_ext = vim.fn.expand("%:e")   -- 文件后缀（.c 或 .cpp）
  local exe_file = vim.fn.expand("%:r")   -- 可执行文件名（去掉后缀）

  -- 1. 校验文件类型（仅支持 .c/.cpp）
  if not vim.tbl_contains({"c", "cpp"}, file_ext) then
    vim.notify("❌ 仅支持 .c/.cpp 文件编译！", vim.log.levels.WARN)
    return
  end

  -- 2. 根据文件类型选择编译器和参数
  local compiler, compile_cmd
  if file_ext == "c" then
    -- C 语言：gcc + 调试信息 + 警告
    compiler = "gcc"
    compile_cmd = string.format(
      "%s -g -Wall -Wextra %s -o %s 2>&1",
      compiler,
      vim.fn.shellescape(current_file),
      vim.fn.shellescape(exe_file)
    )
  else  -- .cpp 文件
    -- C++ 语言：g++ + 调试信息 + 警告
    compiler = "g++"
    compile_cmd = string.format(
      "%s -g -Wall -Wextra -std=c++11 %s -o %s 2>&1",  -- -std=c++11 兼容 C++11+ 语法
      compiler,
      vim.fn.shellescape(current_file),
      vim.fn.shellescape(exe_file)
    )
  end

  -- 3. 执行编译并捕获结果
  local compile_output = vim.fn.system(compile_cmd)
  local exit_code = vim.v.shell_error  -- 0=成功，非0=失败

  -- 4. 处理编译结果
  if exit_code == 0 then
    local lang = file_ext == "c" and "C 语言" or "C++"
    vim.notify(string.format("✅ %s 编译成功！可执行文件：./%s", lang, exe_file), vim.log.levels.INFO)
  else
    local lang = file_ext == "c" and "C 语言" or "C++"
    -- 错误写入 quickfix，支持点击跳转到错误行
    vim.fn.setqflist({}, " ", {
      title = string.format("%s 编译错误", lang),
      lines = vim.split(compile_output, "\n"),
      efm = "%f:%l:%c: %m"  -- 匹配 gcc/g++ 错误格式（文件:行:列: 错误信息）
    })
    vim.cmd("copen 8")  -- 打开 quickfix 窗口（高度 8 行）
    vim.notify(string.format("❌ %s 编译失败，查看 quickfix 窗口", lang), vim.log.levels.ERROR)
  end
end

-- 绑定 <C-r> 快捷键（normal 模式全局生效）
vim.keymap.set("n", "<C-r>", cc_compile, {
  desc = "自动识别 C/C++ 文件，按下 <C-r> 触发编译（带调试信息）"
})

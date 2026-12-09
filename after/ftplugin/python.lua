-- 用语法树识别代码块的缩进，避免把续行和多行字符串中的对齐空格算进去。
local parser = vim.treesitter.get_parser(0, 'python')
local tree = parser and parser:parse()[1]
if not tree then
    return
end

local blocks = vim.treesitter.query.parse('python', '(block) @body')
local uses_tabs = false
for _, block in blocks:iter_captures(tree:root(), 0) do
    local row, col = block:start()
    local indent = vim.api.nvim_buf_get_text(0, row, 0, row, col, {})[1]
    if indent:match('^ +$') then
        return
    end
    uses_tabs = uses_tabs or indent:match('^\t+$') ~= nil
end

if uses_tabs then
    vim.opt_local.expandtab = false
    vim.opt_local.shiftwidth = 0
    vim.opt_local.softtabstop = 0
end

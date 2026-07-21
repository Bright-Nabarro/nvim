local treesitter = require('nvim-treesitter')
local parsers = { 'bash', 'c', 'cpp', 'go', 'lua', 'markdown', 'python', 'rust', 'vim', 'vimdoc' }

if vim.fn.executable('tree-sitter') == 1 then
  treesitter.install(parsers)
end

vim.api.nvim_create_autocmd('FileType', {
  pattern = parsers,
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

local setting_servers = {
    'clangd',
	'rust',
	'go',
	'python',
}

vim.lsp.config('*', {
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    require('keymap').lsp(args.buf)
  end,
})

--使用手动设置，手动设置文件在lsp/lsp_name中
for _, lsp in ipairs(setting_servers) do
    require('plugins.lsp.lang.'..lsp)
end

-- 签名边框
local _hover = vim.lsp.buf.hover
vim.lsp.buf.hover = function(opts)
  opts = opts or {}
  opts.border = opts.border or 'rounded'
  return _hover(opts)
end


vim.diagnostic.config({
  float = {
    border = "rounded", -- 设置诊断浮动窗口的边框样式
  }
})

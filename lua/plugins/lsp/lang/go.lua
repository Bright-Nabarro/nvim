vim.lsp.config('gopls', {
  cmd = { "gopls" },
  filetypes = { "go", "gotmpl", "gowork", "gomod" },
  root_markers = { "go.work", "go.mod", ".git" },
  settings = {
    gopls = {
      completeUnimported = true,
      usePlaceholders = true,
      analyses = {
        unusedparams = true,
      },
      ["ui.inlayhint.hints"] = {
        compositeLiteralFields = true,
        constantValues = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
})
if vim.fn.executable("gopls") == 1 then
  vim.lsp.enable("gopls")
end

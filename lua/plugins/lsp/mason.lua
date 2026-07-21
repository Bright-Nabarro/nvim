require("mason").setup({
  ui = {
    border = "rounded" -- 边框样式，可选项包括 "none", "single", "double", "rounded", "solid", "shadow"
  }
})

require("mason-tool-installer").setup({
  ensure_installed = { "tree-sitter-cli" },
})

local ensure_installed = { "rust_analyzer", "basedpyright" }
if vim.fn.executable("go") == 1 then
  table.insert(ensure_installed, "gopls")
end

require("mason-lspconfig").setup({
  ensure_installed = ensure_installed,
  automatic_enable = false,
})

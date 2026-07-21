vim.lsp.config('rust_analyzer', {
	filetypes = {"rust"},
	cmd = { "rust-analyzer" },
	root_markers = { "Cargo.toml", "rust-project.json", ".git" },
  	settings = {
  	  ["rust-analyzer"] = {
  	    check = {
  	      command = "clippy",
  	    },
  	  },
	},
})

vim.lsp.enable("rust_analyzer")

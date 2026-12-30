require("nvchad.configs.lspconfig").defaults()

local servers = {
  "rust_analyzer",
  "pyright",
  "clangd",
  "yamlls",
  "autotools_ls",
  "neocmake",
  "bashls",
  "starpls",
  "lua_ls",
  "jsonls",
}

-- Enable bashls for zsh as well
vim.lsp.config("bashls", {
  filetypes = { "sh", "bash", "zsh" },
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 

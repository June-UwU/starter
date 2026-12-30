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

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      hint = {
        enable = true,
        paramName = "All",
      },
    },
  },
})

vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      analysis = {
        inlayHints = {
          callArgumentNames = true,
          variableTypes = true,
          functionReturnTypes = true,
        },
      },
    },
  },
})

-- Enable bashls for zsh as well
vim.lsp.config("bashls", {
  filetypes = { "sh", "bash", "zsh" },
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 

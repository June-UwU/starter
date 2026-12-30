local options = {
  formatters_by_ft = {
    rust = { "rustfmt" },
    python = { "ruff_format" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    yaml = { "yamlfmt" },
    make = { "bake" },
    cmake = { "cmake_format" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    zsh = { "shfmt" },
    bzl = { "buildifier" },
    lua = { "stylua" },
    json = { "prettier" },
    jsonc = { "prettier" },
  },

  format_on_save = {
    timeout_ms = 1000,
    lsp_fallback = true,
  },
}
  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options

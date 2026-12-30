-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "dark_horizon",

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

M.mason = {
  pkgs = {
    -- LSPs
    "rust-analyzer",
    "pyright",
    "clangd",
    "yaml-language-server",
    "autotools-language-server",
    "neocmakelsp",
    "bash-language-server",
    "starpls",
    "lua-language-server",
    "json-lsp",

    -- DAPs
    "codelldb",
    "debugpy",
    "bash-debug-adapter",

    -- Linters & Formatters
    "ruff",
    "clang-format",
    "yamllint",
    "yamlfmt",
    "checkmake",
    "mbake",
    "cmakelang", -- provides cmake-format and cmake-lint
    "shellcheck",
    "shfmt",
    "buildifier",
    "luacheck",
    "stylua",
    "jsonlint",
    "prettier",
  },
}
-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M

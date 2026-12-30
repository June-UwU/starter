return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "NeogitOrg/neogit",
    dependencies = {
      "sindrets/diffview.nvim",
      "nvim-telescope/telescope.nvim",
      "m00qek/baleia.nvim",
    },

    config = function()
      require("neogit").setup({
        integrations = {
          diffview = true,
          telescope = true,
        },
      })
    end,
  },
   -- Linting
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require "lint"
      lint.linters_by_ft = {
        python = { "ruff" },
        c = { "clangtidy" },
        cpp = { "clangtidy" },
        yaml = { "yamllint" },
        make = { "checkmake" },
        cmake = { "cmake_lint" },
        sh = { "shellcheck" },
        bash = { "shellcheck" },
        zsh = { "zsh" },
        bzl = { "buildifier" },
        lua = { "luacheck" },
        json = { "jsonlint" },
      }

      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },

  -- Debugging (DAP)
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "mfussenegger/nvim-dap-python",
    },
    keys = {
      { "<leader>db", "<cmd>DapToggleBreakpoint<cr>", desc = "DAP Toggle Breakpoint" },
      { "<leader>dc", "<cmd>DapContinue<cr>", desc = "DAP Continue" },
      { "<leader>di", "<cmd>DapStepInto<cr>", desc = "DAP Step Into" },
      { "<leader>do", "<cmd>DapStepOver<cr>", desc = "DAP Step Over" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "DAP Toggle UI" },
    },
    config = function()
      require "configs.dap"
    end,
  }, 
  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}

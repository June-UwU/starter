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
    cmd = "Neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "CoreyKaylor/diffbandit.nvim",
      "nvim-telescope/telescope.nvim",
      "m00qek/baleia.nvim",
    },

    config = function()
      require("neogit").setup({
        diff_viewer = "diffbandit",
        integrations = {
          diffbandit = true,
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
  {
    "dhananjaylatkar/cscope_maps.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    ft = { "c", "cpp", "h", "hpp" },
    opts = {
      disable_maps = false, -- enables <leader>c* keybindings
      skip_input_prompt = true, -- immediately searches word under cursor without prompting
      prefix = "<leader>c",
      cscope = {
        db_file = "./cscope.out",
        exec = "cscope",
        picker = "telescope", -- opens results in Telescope
        skip_picker_for_single_result = true,
        db_build_cmd = { script = "default", args = { "-bqkv" } },
        project_rooter = {
          enable = true, -- searches parent directories for cscope.out
          change_cwd = false,
        },
        tag = {
          keymap = true, -- binds <C-]> to :Cstag (tries cscope first, then ctags)
          order = { "cs", "tag_picker", "tag" },
          tag_cmd = "tjump",
        },
      },
    },
  },

  -- Optional: Auto-generate/update ctags in the background (disable for massive repos)
  {
    "ludovicchabant/vim-gutentags",
    ft = { "c", "cpp", "h", "hpp" },
    init = function()
      vim.g.gutentags_add_default_project_roots = 0
      vim.g.gutentags_project_root = { ".git", "cscope.out", "Makefile", "CMakeLists.txt" }
      vim.g.gutentags_cache_dir = vim.fn.stdpath "cache" .. "/tags"
      vim.g.gutentags_generate_on_write = 1
      vim.g.gutentags_generate_on_missing = 1
      vim.g.gutentags_generate_on_new = 1
      vim.g.gutentags_generate_on_empty_buffer = 0
      -- Set to 0 if working on huge codebases (like the Linux kernel) to avoid slow auto-reindexing
      vim.g.gutentags_enabled = 1
    end,
  },
   {
    "DrKJeff16/project.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    opts = function()
      return require "configs.project"
    end,
    config = function(_, opts)
      require("project").setup(opts)
      require("telescope").load_extension "projects"
    end,
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      update_focused_file = {
        enable = true,
        update_root = true,
      },
    },
  },
  {
    "cljoly/telescope-repo.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
    },
    config = function()
      require("configs.repo").setup()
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

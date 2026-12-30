local M = {}

function M.setup()
  vim.g.rooter_cd_cmd = "tcd"
  require("telescope").load_extension "repo"
end

function M.find_subrepos()
  -- Walk up to find the top-level .repo workspace root, or fall back to current directory
  local repo_dir = vim.fs.find(".repo", { upward = true, type = "directory" })[1]
  local root = repo_dir and vim.fs.dirname(repo_dir) or vim.fn.getcwd()

  require("telescope").extensions.repo.list {
    search_dirs = { root },
    auto_lcd = true,
  }
end

return M

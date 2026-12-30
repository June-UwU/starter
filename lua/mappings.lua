require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Neogit (new tab)" })
map("n", "<leader>gd", "<cmd>tab DiffviewOpen<cr>", { desc = "Diffview Open (new tab)" })
map("n", "<leader>gh", "<cmd>tab DiffviewFileHistory<cr>", { desc = "Diffview File History (new tab)" })
map("n", "<leader>gD", "<cmd>DiffviewClose<cr>", { desc = "Diffview Close" })
map("n", "<leader>fp", "<cmd>Telescope projects<cr>", { desc = "Find recent projects" })
map("n", "<leader>fm", function()
  require("configs.repo").find_subrepos()
end, { desc = "Find git sub-repos in workspace" })

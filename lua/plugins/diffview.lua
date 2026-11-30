return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
  keys = {
    { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diff view (all changes)" },
    { "<leader>gH", "<cmd>DiffviewFileHistory %<cr>", desc = "File history (diff view)" },
    { "<leader>gV", "<cmd>DiffviewClose<cr>", desc = "Close diff view" },
  },
}

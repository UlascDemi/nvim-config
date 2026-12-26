return {
  {
    "mfussenegger/nvim-dap-python",
    config = function()
      local base = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/"
      local python = vim.fn.has("win32") == 1 and base .. "Scripts/python.exe" or base .. "bin/python"
      require("dap-python").setup(python)
    end,
  },
  -- stop mason-nvim-dap from defining its own (broken) Python adapter
  {
    "jay-babu/mason-nvim-dap.nvim",
    optional = true,
    opts = { handlers = { python = function() end } },
  },
}

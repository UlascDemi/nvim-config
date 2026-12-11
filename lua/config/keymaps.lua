-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set({ "n", "x" }, "<S-Down>", "30<C-e>", { desc = "Scroll down 30 lines" })
vim.keymap.set({ "n", "x" }, "<S-Up>", "30<C-y>", { desc = "Scroll up 30 lines" })

if vim.g.neovide then
  vim.keymap.set({ "i", "c" }, "<C-S-v>", "<C-r>+", { desc = "Paste" })
  vim.keymap.set("n", "<C-S-v>", '"+p', { desc = "Paste" })
  vim.keymap.set("x", "<C-S-v>", '"+P', { desc = "Paste over selection" })
  vim.keymap.set("t", "<C-S-v>", [[<C-\><C-n>"+pi]], { desc = "Paste" })
end

-- insert the inlay type hints on the current line into the code (like VS Code's double-click)
vim.keymap.set("n", "<leader>ci", function()
  local bufnr = vim.api.nvim_get_current_buf()
  local row = vim.api.nvim_win_get_cursor(0)[1] - 1
  local hints = vim.lsp.inlay_hint.get({
    bufnr = bufnr,
    range = { start = { line = row, character = 0 }, ["end"] = { line = row + 1, character = 0 } },
  })
  local edits, encoding = {}, "utf-16"
  for _, h in ipairs(hints) do
    for _, edit in ipairs(h.inlay_hint.textEdits or {}) do
      table.insert(edits, edit)
      encoding = vim.lsp.get_client_by_id(h.client_id).offset_encoding
    end
  end
  if #edits == 0 then
    vim.notify("No insertable hints on this line")
    return
  end
  vim.lsp.util.apply_text_edits(edits, bufnr, encoding)
end, { desc = "Insert inlay hints on this line" })

-- mouse back/forward buttons: jump back/forward like Ctrl+O / Ctrl+I
vim.keymap.set("n", "<X1Mouse>", "<C-o>", { desc = "Go back" })
vim.keymap.set("n", "<X2Mouse>", "<C-i>", { desc = "Go forward" })

-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options below

vim.g.lazyvim_python_lsp = "basedpyright"

if vim.fn.has("win32") == 1 then
  LazyVim.terminal.setup("pwsh")
end

vim.opt.title = true
vim.opt.titlestring = "nvim · %{fnamemodify(getcwd(), ':t')} · %t"

-- Theme
if vim.g.neovide then
  vim.g.neovide_theme = "dark" -- don't follow the OS light/dark setting
  vim.o.background = "dark"
  vim.o.guifont = "Hack Nerd Font Mono:h11"
end

-- Animations
if vim.g.neovide then
  local scroll_len = 0.3 -- smooth scrolling for keyboard (Ctrl+D / Page Down)
  vim.g.neovide_scroll_animation_length = scroll_len

  -- no animation when switching files
  vim.api.nvim_create_autocmd({ "BufLeave", "TabLeave" }, {
    callback = function()
      vim.g.neovide_scroll_animation_length = 0
      vim.defer_fn(function()
        vim.g.neovide_scroll_animation_length = scroll_len
      end, 100)
    end,
  })

  -- mouse wheel: scroll instantly, in the window under the mouse
  local function wheel(key)
    return function()
      vim.g.neovide_scroll_animation_length = 0
      local win = vim.fn.getmousepos().winid
      vim.fn.win_execute(win ~= 0 and win or vim.api.nvim_get_current_win(), "normal! 5" .. key)
      vim.defer_fn(function()
        vim.g.neovide_scroll_animation_length = scroll_len
      end, 50)
    end
  end
  vim.keymap.set({ "n", "x" }, "<ScrollWheelDown>", wheel("\5"), { desc = "Scroll down (instant)" }) -- \5 = Ctrl+E
  vim.keymap.set({ "n", "x" }, "<ScrollWheelUp>", wheel("\25"), { desc = "Scroll up (instant)" }) -- \25 = Ctrl+Y

  vim.g.snacks_scroll = false -- only Neovide animates, no double animation

  vim.g.neovide_cursor_animation_length = 0
  vim.g.neovide_cursor_trail_size = 0
  vim.g.neovide_cursor_vfx_mode = ""
end

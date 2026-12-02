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
  local scroll_len = 0.3 -- your normal value (0.3 is the default)
  vim.g.neovide_scroll_animation_length = scroll_len

  vim.api.nvim_create_autocmd({ "BufLeave", "TabLeave" }, {
    callback = function()
      vim.g.neovide_scroll_animation_length = 0
      vim.defer_fn(function()
        vim.g.neovide_scroll_animation_length = scroll_len
      end, 100)
    end,
  })

  vim.g.neovide_cursor_trail_size = 0 -- no trail / drag lines
  vim.g.neovide_cursor_vfx_mode = "" -- no particle effects
end

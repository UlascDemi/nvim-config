-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options below

vim.g.lazyvim_python_lsp = "basedpyright"

if vim.fn.has("win32") == 1 then
  LazyVim.terminal.setup("pwsh")
end

vim.opt.title = true
vim.opt.titlestring = "nvim · %{fnamemodify(getcwd(), ':t')} · %t"

if vim.g.neovide then
  vim.g.neovide_theme = "dark" -- don't follow the OS light/dark setting
  vim.o.background = "dark"
  vim.o.guifont = "Hack Nerd Font Mono:h11"

  vim.g.neovide_cursor_animation_length = 0 -- cursor jumps instantly, no gliding
  vim.g.neovide_cursor_trail_size = 0 -- no trail / drag lines
  vim.g.neovide_cursor_vfx_mode = "" -- no particle effects
end
